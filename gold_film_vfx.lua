-- Gold Film VFX - state-triggered custom weapon effects (REFramework / MH Wilds)
-- Purely ADDITIVE: spawns only its own GameObjects under the weapon transform;
-- hooks nothing, replaces no vanilla effect slot -> coexists with everything.
--
-- State machine (hcl_ryujin pattern) + custom-lifecycle LIGHT PILLAR:
--   the weapon's own red-gauge aura plays on the blade during the iai stance
--   entered by sheathing (from the guard flash onward), survives while the
--   stance is held, dies the moment the weapon is stowed (收刀), and lingers
--   1s after an iai draw (小居合/大居合).
--
-- Trigger policy (decided 2026-11-18, timing firmed 2026-11-19): ANY sheathe
-- fires the aura, whatever the blade color (white/yellow/red). The trigger
-- frame is the end of the sheathe motion (iai stance entry), not the start.

local TITLE  = "Gold Film VFX"
local PREFIX = TITLE .. " - "
local LOG    = "[GoldFilmVFX] "
local SCRIPT_VERSION = "0.20"

local function log_info(message)
    if log and log.info then pcall(log.info, LOG .. tostring(message)) end
end

log_info("script loaded v" .. SCRIPT_VERSION)

-- Asset: EFX playback (via.effect.EffectPlayer). The old via.render.Mesh path
-- is parked: setMesh throws for EFX-only meshes (Abigail000 / collab beam) and
-- repeatedly spawning them crashed the game. EffectPlayer is the path already
-- proven in this install (MotionVfxLive).
-- The red-gauge "flowing light" the weapon itself shows: a byte-identical copy
-- of the installed weapon aura efx (11_it03_000, the file the player's own
-- sword glows from at red spirit gauge). Replayed as our own instance under
-- the weapon part so the same look appears on sheathe.
-- Do NOT use 11_it03_000.efx directly (the game drives that instance itself);
-- 11_it03_002.efx is the 登龙 move effect.
local EFX_PILLAR = "Art/vfx/effecteditor/GoldFilmVFX/red_flow_00.efx"

-- Per-weapon gate: equipped weapon model name under Wp_Parent / WpSub_Parent.
-- Trailing part index (_0 / _1) is stripped before comparing, so one entry
-- covers all parts of the weapon. nil = any weapon.
local GATE_WEAPON = "it0300_0025_0"

-- ==========================================================================
-- 1. MOUNTS per state (film shell / star cross etc.)
-- ==========================================================================
-- Mesh-object mounts parked (see EFX_PILLAR note): via.render.Mesh setMesh
-- throws for EFX-only meshes and crashed the game; rebuild these as EFX.
local MOUNTS = {
    sheathed = {},
    drawn = {},
}

-- ==========================================================================
-- 2. RED-GAUGE AURA - shown during the iai stance entered by sheathing.
--    Sequence observed in-game: bank20/249 (sheathe motion) -> iai stance
--    (still _IsWeaponOn = true, the white guard flash fires here) -> stowed
--    (_IsWeaponOn flips false = 收刀). So:
--      a) trigger = first motion change after 249 while still drawn (stance
--         entry), with a 0.9s timer after 249 as the tuned fallback (UI
--         "appear delay"); 0.9s matches the guard flash in practice;
--      b) visible while the stance holds (no motion change);
--      c) 收刀 (state flips to sheathed) -> hide immediately;
--      d) iai draw / any other motion leaving the stance -> hide 1s later.
-- ==========================================================================
local SHEATHE_MOTIONS = { ["249"] = true }
-- bank 20 iai draws (小居合 243, 大居合 252/263/264/265) - logging only, the
-- hide window now keys off "motion left the stance", not a whitelist
local IAI_DRAW_MOTIONS = { ["243"] = true, ["252"] = true, ["263"] = true, ["264"] = true, ["265"] = true }

local PILLAR = {
    efx = EFX_PILLAR,
    -- Mount = character:get_Weapon() (verified: correct orientation with an
    -- explicit identity rotation). Wp_Parent is NOT equivalent: it sits ~0.5m
    -- away, is oriented differently and pulls in an extra mesh.
    part = "Wp_Parent", joint = nil,
    -- No scale animation at all: the native aura never shrinks. The instance
    -- loops; we only toggle rendering, so replay needs no re-create.
    stance_delay = 0.90, -- 249 之后多久出（护手白闪时刻；0.90 实机调定，UI 可调）
    end_delay = 1.00,    -- 居合拔刀/离开姿态后再保留的时间（小居合消失延迟，UI 可调）
    cooldown = 1.00,     -- 两次触发最小间隔
    -- 校准用：武器空间内的平移（米）与旋转（度）。identity 旋转已对正刀身。
    -- 0.20 实机校准值（2026-11-19 用户 UI 调定）；+Z 指向刀尖。
    offset = { x = 0, y = 0, z = 0.20 },
    rot = { x = 0, y = 0, z = 0 },
}
local pillar = nil       -- { entry, phase, t0, end_at, cooldown_until, stance_key }

-- ==========================================================================
-- 3. HELPERS (API patterns verified in blade_prop.lua / hcl_ryujin.lua /
--    VFX Unleashed.lua motion polling)
-- ==========================================================================
local function call(object, method, ...)
    if not object then return nil end
    local args = {...}
    local ok, value = pcall(function()
        return object:call(method, table.unpack(args))
    end)
    if ok then return value end
end

local function hunter_character()
    local ok, hunter = pcall(function()
        local manager = sdk.get_managed_singleton("app.PlayerManager")
        if not manager then return nil end
        local master = manager:call("getMasterPlayer")
        local character = master and master:call("get_Character")
        if character then return character end
        local list = manager:get_field("_PlayerList")
        local player = list and list[0]
        local info = player and player:get_field("_PlayerInfo")
        return info and info:get_field("<Character>k__BackingField")
    end)
    if ok then return hunter end
end

local weapon_on_field
do
    local hunter_td = sdk.find_type_definition("app.HunterCharacter")
    if hunter_td then
        local ok, field = pcall(function() return hunter_td:get_field("_IsWeaponOn") end)
        if ok then weapon_on_field = field end
    end
end

local weapon_field_logged = false
local last_motion_key = nil
local sheathe_armed, armed_at = false, 0
local function weapon_is_drawn()
    local hunter = hunter_character()
    if not hunter then return nil end
    if not weapon_on_field then
        if not weapon_field_logged then
            weapon_field_logged = true
            log_info("missing field app.HunterCharacter._IsWeaponOn")
        end
        return nil
    end
    local value = weapon_on_field:get_data(hunter)
    if value == nil then return nil end
    return value == true
end

local motion_component, motion_hunter = nil, nil
local function current_motion()
    local hunter = hunter_character()
    local object = hunter and call(hunter, "get_GameObject")
    if not object then return nil end
    local hid = tostring(object)
    if hid ~= motion_hunter then
        motion_component, motion_hunter = nil, hid
    end
    if not motion_component then
        motion_component = object:call("getComponent(System.Type)",
            sdk.typeof("via.motion.Motion"))
    end
    local layer = motion_component and motion_component:call("getLayer", 0)
    if not layer then return nil end
    return tostring(layer:call("get_MotionBankID")),
        tostring(layer:call("get_MotionID"))
end

local function find_weapon_part(part_name)
    local hunter = hunter_character()
    local object = hunter and call(hunter, "get_GameObject")
    local root = object and call(object, "get_Transform")
    if not root then return nil end
    local stack, visited = {root}, {}
    while #stack > 0 do
        local transform = table.remove(stack)
        local key = tostring(transform)
        if not visited[key] then
            visited[key] = true
            local child_object = call(transform, "get_GameObject")
            if tostring(call(child_object, "get_Name") or "") == part_name then
                return transform
            end
            local child = call(transform, "get_Child")
            while child do
                stack[#stack + 1] = child
                child = call(child, "get_Next")
            end
        end
    end
end

-- Authoritative weapon object: the same GameObject MotionVfxLive attaches
-- previews to (character:get_Weapon()). Unlike a name search it is exactly the
-- equipped weapon the game animates between hand and back.
local function equipped_weapon_transform()
    local hunter = hunter_character()
    if not hunter then return nil end
    local weapon = call(hunter, "get_Weapon")
    if not weapon then return nil end
    local object = call(weapon, "get_GameObject")
    return object and call(object, "get_Transform") or nil
end

local function world_pos(transform)
    if not transform then return "nil" end
    local ok, m = pcall(function() return transform:call("get_WorldMatrix") end)
    if ok and m then
        local ok2, p = pcall(function()
            return { m[3].x, m[3].y, m[3].z }
        end)
        if ok2 and p then
            return string.format("(%.2f,%.2f,%.2f)", p[1], p[2], p[3])
        end
    end
    local ok3, p = pcall(function() return transform:call("get_Position") end)
    if ok3 and p then
        return string.format("(%.2f,%.2f,%.2f)", p.x, p.y, p.z)
    end
    return "(?)"
end

-- Returns true (our weapon), false (other weapon) or nil (parts/bones not
-- ready, or the call failed). nil must stay permissive: the gate may never
-- suppress the effect just because reflection was not ready yet.
-- Name of the equipped weapon model under Wp_Parent / WpSub_Parent.
-- Depth-limited search: the equipped weapon node is usually a direct child of
-- Wp_Parent / WpSub_Parent, but modded/updated hierarchies can nest it.
local function find_weapon_node_name(part, max_depth)
    local queue = { { part, 0 } }
    local index = 1
    while index <= #queue do
        local transform, level = queue[index][1], queue[index][2]
        index = index + 1
        local child = call(transform, "get_Child")
        while child do
            local child_object = call(child, "get_GameObject")
            local name = tostring(call(child_object, "get_Name") or "")
            if name:match("^it%d%d%d%d") then return name end
            if level < max_depth then
                queue[#queue + 1] = { child, level + 1 }
            end
            child = call(child, "get_Next")
        end
    end
end

local function probe_weapon_name()
    for _, part_name in ipairs({ "Wp_Parent", "WpSub_Parent" }) do
        local part = find_weapon_part(part_name)
        local name = part and find_weapon_node_name(part, 3)
        if name then return name end
    end
end

local function weapon_base(name)
    if not name then return nil end
    return (name:gsub("_%d+$", ""))
end

-- true = target weapon, false = other weapon, nil = unknown (permissive).
local function check_weapon_gate(name)
    if not GATE_WEAPON then return true end
    if not name then return nil end
    return weapon_base(name) == weapon_base(GATE_WEAPON)
end

local player_action_type = sdk.find_type_definition("via.effect.PlayerAction")
local function action_value(name)
    local field = player_action_type and player_action_type:get_field(name)
    local value = field and tonumber(field:get_data(nil))
    return value
end

local function create_game_object(name, parent_transform)
    local td = sdk.find_type_definition("via.GameObject")
    if not td then return nil end
    local parent_object = call(parent_transform, "get_GameObject")
    local folder = parent_object and call(parent_object, "get_Folder")
    local object
    if folder then
        local ok, created = pcall(function()
            return sdk.call_native_func(nil, td, "create(System.String, via.Folder)",
                name, folder)
        end)
        if ok then object = created end
    end
    if not object then
        local ok, created = pcall(function()
            return sdk.call_native_func(nil, td, "create(System.String)", name)
        end)
        if ok then object = created end
    end
    return object
end

local function joint_exists(parent_transform, joint)
    local ok, found = pcall(function()
        return parent_transform:call("getJointByName", joint)
    end)
    return ok and found ~= nil
end

local efx_cache = {}
local function efx_holder(path)
    if efx_cache[path] then return efx_cache[path] end
    local raw
    local ok = pcall(function()
        raw = sdk.create_resource("via.effect.EffectResource", path)
    end)
    if not ok or not raw then
        log_info("efx unavailable: " .. path)
        return nil
    end
    raw:add_ref()
    local holder = raw:create_holder("via.effect.EffectResourceHolder")
    if not holder then
        log_info("efx holder failed: " .. path)
        return nil
    end
    holder:add_ref()
    efx_cache[path] = holder
    return holder
end

local function spawn_efx(name, path, parent_transform, part_name, joint)
    local holder = efx_holder(path)
    if not holder then return nil end
    local object = create_game_object(PREFIX .. name, parent_transform)
    if not object then
        log_info("efx spawn failed: GameObject create nil: " .. name)
        return nil
    end
    local player = object:call("createComponent(System.Type)",
        sdk.typeof("via.effect.EffectPlayer"))
    if not player then
        log_info("efx spawn failed: EffectPlayer nil: " .. name)
        pcall(function() object:call("destroy", object) end)
        return nil
    end
    local transform = object:call("get_Transform")
    transform:call("set_Parent(via.Transform)", parent_transform)
    if joint then
        if joint_exists(parent_transform, joint) then
            pcall(function()
                transform:call("set_ParentJoint(System.String)", joint)
            end)
        else
            log_info("joint missing: " .. part_name .. ":" .. joint
                .. " -> part origin")
        end
    end
    -- Sequence copied from the verified MotionVfxLive runtime: explicit local
    -- position/scale (a fresh GameObject is not guaranteed unit scale, and
    -- ParticleIgnoreScale=0 effects collapse to zero when it is not) plus an
    -- explicit play speed (0 freezes the effect on frame 0 -> invisible).
    local ok, err = pcall(function()
        transform:call("set_LocalPosition(via.vec3)", Vector3f.new(0, 0, 0))
        transform:call("set_LocalScale(via.vec3)", Vector3f.new(1, 1, 1))
        player:call("set_AutoStart", false)
        player:call("set_Resource", holder)
        player:call("set_PlaySpeed", 1.0)
        local start = action_value("Start")
        if start == nil then error("via.effect.PlayerAction.Start unavailable") end
        player:call("set_Action(via.effect.PlayerAction)", start)
    end)
    if not ok then
        log_info("efx start failed: " .. name .. ": " .. tostring(err))
        pcall(function() object:call("destroy", object) end)
        return nil
    end
    pcall(function()
        local speed = tonumber(player:call("get_PlaySpeed")) or -1
        local bound = player:call("get_Resource") ~= nil
        local scale = transform:call("get_LocalScale")
        local pos = transform:call("get_Position")
        log_info(string.format(
            "efx spawned %s @ %s%s -> %s [speed=%.2f res=%s scale=(%.2f,%.2f,%.2f) pos=(%.2f,%.2f,%.2f)]",
            name, part_name, (joint and (":" .. joint) or ""), path, speed,
            tostring(bound),
            scale and scale.x or -1, scale and scale.y or -1, scale and scale.z or -1,
            pos and pos.x or 0, pos and pos.y or 0, pos and pos.z or 0))
    end)
    return { object = object, player = player }
end

-- ==========================================================================
-- 4. PILLAR LIFECYCLE
-- ==========================================================================
local function pillar_destroy()
    if pillar then
        local kill = action_value("Kill")
        pcall(function()
            if kill ~= nil then
                pillar.entry.player:call("set_Action(via.effect.PlayerAction)", kill)
            end
        end)
        pcall(function() pillar.entry.object:call("destroy", pillar.entry.object) end)
        pillar = nil
    end
end

local function pillar_show(entry)
    pcall(function() entry.object:call("set_DrawSelf", true) end)
    local start = action_value("Start")
    if start ~= nil then
        pcall(function()
            entry.player:call("set_Action(via.effect.PlayerAction)", start)
        end)
    end
end

local function pillar_hide()
    if not pillar then return end
    -- Kill can leave a frozen mesh behind and may not survive a later Start;
    -- DrawSelf(false) is the reversible hide used for weapons and EFX alike.
    pcall(function() pillar.entry.object:call("set_DrawSelf", false) end)
    pillar.phase = "idle"
    log_info("pillar end (hidden, instance kept)")
end

local last_rot_log = 0
local function euler_to_quat(rx, ry, rz)   -- degrees
    local hx, hy, hz = math.rad(rx) / 2, math.rad(ry) / 2, math.rad(rz) / 2
    local cx, sx = math.cos(hx), math.sin(hx)
    local cy, sy = math.cos(hy), math.sin(hy)
    local cz, sz = math.cos(hz), math.sin(hz)
    local qx = sx * cy * cz + cx * sy * sz
    local qy = cx * sy * cz - sx * cy * sz
    local qz = cx * cy * sz - sx * sy * cz
    local qw = cx * cy * cz + sx * sy * sz
    return Quaternion.new(qx, qy, qz, qw)
end

local function pillar_apply_transform()
    if not pillar then return end
    local ok = pcall(function()
        local transform = pillar.entry.object:call("get_Transform")
        transform:call("set_LocalPosition(via.vec3)",
            Vector3f.new(PILLAR.offset.x, PILLAR.offset.y, PILLAR.offset.z))
        transform:call("set_LocalRotation(via.Quaternion)",
            euler_to_quat(PILLAR.rot.x, PILLAR.rot.y, PILLAR.rot.z))
    end)
    if not ok then log_info("pillar transform failed") end
end

local function pillar_spawn()
    if pillar then
        -- Reuse the live instance: destroying/creating EFX players on every
        -- sheathe is the sequence that correlated with crashes.
        pillar_show(pillar.entry)
        pillar_apply_transform()
        pillar.phase, pillar.t0, pillar.end_at = "play", os.clock(), nil
        log_info("pillar replay (existing instance)")
        return
    end
    -- get_Weapon is the verified mount (correct orientation with an explicit
    -- identity rotation); the name search is only a fallback.
    local mount = equipped_weapon_transform()
    local mount_name = "get_Weapon"
    if not mount then
        mount = find_weapon_part(PILLAR.part)
        mount_name = PILLAR.part
    end
    if not mount then
        log_info("part not found: " .. PILLAR.part)
        return
    end
    log_info("pillar mount=" .. mount_name .. " pos=" .. world_pos(mount)
        .. " Wp_Parent=" .. world_pos(find_weapon_part("Wp_Parent"))
        .. " WpSub_Parent=" .. world_pos(find_weapon_part("WpSub_Parent")))
    local entry = spawn_efx("light_pillar", PILLAR.efx, mount,
        mount_name, PILLAR.joint)
    if entry then
        pillar = { entry = entry, phase = "play", t0 = os.clock() }
        pillar_apply_transform()
    else
        log_info("pillar spawn failed")
    end
end

local function pillar_update(now, trigger, stowed, motion_key)
    if trigger and (not pillar or now >= (pillar.cooldown_until or 0)) then
        log_info("iai stance -> pillar spawn")
        pillar_spawn()
        if pillar then
            pillar.cooldown_until = now + PILLAR.cooldown
            pillar.stance_key = motion_key
        end
        return
    end
    if not pillar or pillar.phase ~= "play" then return end
    -- 收刀（姿态结束、武器归鞘）→ 立即消失
    if stowed then
        log_info("stowed -> pillar hide (immediate)")
        pillar_hide()
        return
    end
    -- 离开姿态（居合拔刀/翻滚取消等）→ end_delay 秒后消失
    if motion_key and pillar.stance_key and motion_key ~= pillar.stance_key then
        if not pillar.end_at then
            pillar.end_at = now + PILLAR.end_delay
            log_info("stance left at " .. motion_key
                .. " -> pillar end scheduled (+" .. PILLAR.end_delay .. "s)")
        end
    end
    if pillar.end_at and now >= pillar.end_at then pillar_hide() end
end

-- ==========================================================================
-- 5. STATE MACHINE + FRAME LOOP
-- ==========================================================================
local enabled = true         -- auto-on: testing build, gate still protects other weapons
local gate_enabled = true  -- per-weapon gate (GATE_WEAPON model name)
local gate = nil           -- true = our weapon, false = other, nil = unknown
local gate_checked = -1
local weapon_name = nil    -- equipped weapon model name (UI only)
local state = nil          -- "sheathed" | "drawn" | nil
local live = {}
local hunter_id = nil
local hunter_logged = false
local last_weapon_logged, last_gate_logged, last_state_logged = "?", "?", "?"
local POLL_SECONDS = 0     -- every frame: snappy transitions, cheap field read

local function despawn_all()
    local kill = action_value("Kill")
    for _, entry in pairs(live) do
        pcall(function()
            if kill ~= nil then
                entry.player:call("set_Action(via.effect.PlayerAction)", kill)
            end
        end)
        pcall(function() entry.object:call("destroy", entry.object) end)
    end
    live = {}
end

local function remove_stale()
    local hunter = hunter_character()
    local object = hunter and call(hunter, "get_GameObject")
    local root = object and call(object, "get_Transform")
    if not root then return end
    local stack, visited, stale = {root}, {}, {}
    while #stack > 0 do
        local transform = table.remove(stack)
        local key = tostring(transform)
        if not visited[key] then
            visited[key] = true
            local child_object = call(transform, "get_GameObject")
            local name = tostring(call(child_object, "get_Name") or "")
            if name:sub(1, #PREFIX) == PREFIX then
                stale[#stale + 1] = child_object
            end
            local child = call(transform, "get_Child")
            while child do
                stack[#stack + 1] = child
                child = call(child, "get_Next")
            end
        end
    end
    for _, stale_object in ipairs(stale) do
        pcall(function() stale_object:call("destroy", stale_object) end)
    end
end

local function apply_state(new_state)
    if new_state ~= last_state_logged then
        last_state_logged = new_state
        log_info("state -> " .. tostring(new_state))
    end
    despawn_all()
    for _, mount in ipairs(MOUNTS[new_state] or {}) do
        local part = find_weapon_part(mount.part)
        if part then
            local entry = spawn_efx(mount.name, mount.efx, part,
                mount.part, mount.joint)
            if entry then live[mount.name] = entry end
        else
            log_info("part not found: " .. mount.part)
        end
    end
    state = new_state
end

re.on_frame(function()
    if not enabled then return end
    local now = os.clock()

    local hunter = hunter_character()
    if not hunter then return end
    if not hunter_logged then
        hunter_logged = true
        log_info("hunter acquired")
    end
    local current_id = tostring(call(call(hunter, "get_GameObject"), "get_Address")
        or tostring(hunter))
    if current_id ~= hunter_id then       -- hunter rebuilt (zone change etc.)
        hunter_id = current_id
        state = nil
        last_state_logged = "?"
        gate, gate_checked = nil, -1
        pillar_destroy()
        remove_stale()
    end

    if now - gate_checked >= 1.0 then
        gate_checked = now
        weapon_name = probe_weapon_name()
        if weapon_name ~= last_weapon_logged then
            last_weapon_logged = weapon_name
            log_info("weapon=" .. tostring(weapon_name))
        end
        if gate_enabled then
            local checked = check_weapon_gate(weapon_name)
            if checked ~= nil then gate = checked end
        end
    end
    local gate_shown = not gate_enabled and "off"
        or (gate == nil and "unknown" or (gate and "own" or "blocked"))
    if gate_shown ~= last_gate_logged then
        last_gate_logged = gate_shown
        log_info("gate=" .. gate_shown)
    end
    if gate_enabled and gate == false then
        if state ~= nil or next(live) ~= nil then
            despawn_all()
            state = nil
        end
        pillar_destroy()
        return
    end

    local drawn = weapon_is_drawn()
    if drawn == nil then return end
    local want = drawn and "drawn" or "sheathed"
    local sheathe_edge = (want == "sheathed" and state ~= nil
        and state ~= "sheathed")
    if want ~= state then apply_state(want) end

    -- 触发 = 纳刀动作(249)结束进入居合姿态的瞬间（护手白闪），不是动作开始；
    -- 收刀 = 姿态结束、状态翻到 sheathed → 立即隐藏。姿态内一直显示。
    local trigger = false
    local bank, mid = current_motion()
    local key = tostring(bank) .. "/" .. tostring(mid)
    if key ~= last_motion_key then
        last_motion_key = key
        if bank == "20" and SHEATHE_MOTIONS[mid] then
            sheathe_armed, armed_at = true, now
            log_info("sheathe motion " .. key .. " (armed, waiting for iai stance)")
        elseif sheathe_armed and state == "drawn" then
            -- 249 之后的第一次动作切换 = 进入居合姿态（白闪时刻）
            sheathe_armed = false
            trigger = true
            log_info("iai stance entered at " .. key .. " -> pillar trigger")
        elseif bank == "20" and IAI_DRAW_MOTIONS[mid] then
            log_info("iai draw motion " .. key)
        elseif pillar and pillar.phase == "play" then
            -- 姿态内动作变化：若当前记录的还是 249，则这是姿态本体，记录下来；
            -- 否则就是离开了姿态（居合拔刀/取消），交给 pillar_update 收尾。
            if pillar.stance_key == "20/249" then
                pillar.stance_key = key
                log_info("stance key -> " .. key)
            else
                log_info("motion " .. key .. " (pillar playing)")
            end
        end
    end
    if sheathe_edge then sheathe_armed = false end
    -- 备用：249 之后等不到动作切换（姿态动作同 ID）时，按计时出
    if sheathe_armed and state == "drawn"
        and (now - armed_at) >= PILLAR.stance_delay then
        sheathe_armed = false
        trigger = true
        log_info("stance timer -> pillar trigger")
    end
    pillar_update(now, trigger, want == "sheathed", key)
end)

-- ==========================================================================
-- 6. UI + lifecycle
-- ==========================================================================
local function list_joint_names(transform, limit)
    if not transform then return "nil" end
    local ok, joints = pcall(function() return transform:call("get_Joints") end)
    if not ok or not joints then return "none" end
    local items = {}
    local ok2, arr = pcall(function() return joints:get_elements() end)
    if ok2 and type(arr) == "table" then
        for i = 1, math.min(#arr, limit) do items[i] = arr[i] end
    else
        local ok3, n = pcall(function() return tonumber(joints:call("get_Count")) end)
        if not ok3 or not n then return "unreadable" end
        for i = 0, math.min(n, limit) - 1 do
            local ok4, item = pcall(function() return joints:call("get_Item", i) end)
            if ok4 and item then items[#items + 1] = item end
        end
    end
    local names = {}
    for _, joint in ipairs(items) do
        local ok5, name = pcall(function() return joint:call("get_Name") end)
        if ok5 and type(name) == "string" and name ~= "" then
            names[#names + 1] = name
        end
    end
    return #names > 0 and table.concat(names, ",") or "empty"
end

local function log_weapon_parts()
    log_info("weapon=" .. tostring(probe_weapon_name()))
    local weapon = equipped_weapon_transform()
    log_info("get_Weapon transform=" .. tostring(weapon ~= nil)
        .. " pos=" .. world_pos(weapon))
    if weapon then
        local go = call(weapon, "get_GameObject")
        log_info("get_Weapon name=" .. tostring(call(go, "get_Name")))
        log_info("get_Weapon basis: " .. world_basis(weapon))
        log_info("get_Weapon joints: " .. list_joint_names(weapon, 64))
    end
    for _, part_name in ipairs({ "Wp_Parent", "WpSub_Parent" }) do
        local part = find_weapon_part(part_name)
        log_info("part " .. part_name .. " found=" .. tostring(part ~= nil)
            .. " pos=" .. world_pos(part))
        if part then
            local child = call(part, "get_Child")
            local names = {}
            while child do
                names[#names + 1] = tostring(call(call(child, "get_GameObject"),
                    "get_Name") or "?") .. world_pos(child)
                child = call(child, "get_Next")
            end
            log_info("children(" .. part_name .. "): " .. table.concat(names, ", "))
        end
    end
end

local function world_basis(transform)
    if not transform then return "nil" end
    local ok, m = pcall(function() return transform:call("get_WorldMatrix") end)
    if not ok or not m then return "(?)" end
    local ok2, s = pcall(function()
        return string.format(
            "X=(%.2f,%.2f,%.2f) Y=(%.2f,%.2f,%.2f) Z=(%.2f,%.2f,%.2f)",
            m[0].x, m[0].y, m[0].z, m[1].x, m[1].y, m[1].z,
            m[2].x, m[2].y, m[2].z)
    end)
    return ok2 and s or "(?)"
end

-- Read-only diagnostic: list every live EffectPlayer under the hunter (the
-- game's own weapon aura instance is one of them when it is active), with its
-- world position and resource path. Used to copy the native mount verbatim.
local function dump_live_fx()
    local hunter = hunter_character()
    local object = hunter and call(hunter, "get_GameObject")
    local root = object and call(object, "get_Transform")
    if not root then log_info("dump fx: hunter not ready") return end
    local ep_type = sdk.typeof("via.effect.EffectPlayer")
    local stack, visited, count = { root }, {}, 0
    while #stack > 0 and count < 4000 do
        local transform = table.remove(stack)
        count = count + 1
        local key = tostring(transform)
        if not visited[key] then
            visited[key] = true
            local go = call(transform, "get_GameObject")
            if go then
                local ok, ep = pcall(function()
                    return go:call("getComponent(System.Type)", ep_type)
                end)
                if ok and ep then
                    local path = "?"
                    pcall(function()
                        local holder = ep:call("get_Resource()")
                        if holder then path = tostring(holder:call("get_ResourcePath")) end
                    end)
                    log_info("fx node " .. tostring(call(go, "get_Name"))
                        .. " pos=" .. world_pos(transform) .. " res=" .. path
                        .. " " .. world_basis(transform))
                end
            end
            local child = call(transform, "get_Child")
            while child do
                stack[#stack + 1] = child
                child = call(child, "get_Next")
            end
        end
    end
    log_info("dump fx done (" .. count .. " nodes)")
end

re.on_script_reset(function()
    despawn_all()
    pillar_destroy()
end)

re.on_draw_ui(function()
    if imgui.tree_node(TITLE) then
        local changed, requested = imgui.checkbox(
            "Enable (attach to equipped weapon)", enabled)
        if changed then
            enabled = requested == true
            if not enabled then
                despawn_all()
                pillar_destroy()
                state = nil
                hunter_id = nil
            else
                remove_stale()   -- clear leftovers before (re)enabling
            end
        end
        local gate_changed, gate_requested = imgui.checkbox(
            "Only own weapon (" .. (GATE_WEAPON or "any") .. ")", gate_enabled)
        if gate_changed then
            gate_enabled = gate_requested == true
            if not gate_enabled then gate, gate_checked = nil, -1 end
        end
        imgui.text("Weapon: " .. (weapon_name or "?"))
        imgui.text("State: " .. (state or
            (enabled and "waiting for local hunter..." or "disabled")))
        imgui.text("Gate: " .. (not gate_enabled and "off"
            or (gate == nil and "unknown (allowed)"
                or (gate and "own weapon" or "other weapon (blocked)"))))
        if pillar then
            imgui.text("Pillar: " .. pillar.phase)
        end
        if imgui.button("Test: spawn light pillar") then
            pillar_spawn()
        end
        imgui.same_line()
        if imgui.button("Log weapon parts") then
            log_weapon_parts()
        end
        imgui.same_line()
        if imgui.button("Dump live FX") then
            dump_live_fx()
        end
        local tf_changed = false
        local rc
        rc, PILLAR.stance_delay = imgui.drag_float(
            "appear delay", PILLAR.stance_delay, 0.02, 0, 3, "%.2f")
        rc, PILLAR.end_delay = imgui.drag_float(
            "hide delay (iai draw)", PILLAR.end_delay, 0.02, 0, 5, "%.2f")
        if rc == true then
            log_info(string.format("pillar end_delay = %.2fs", PILLAR.end_delay))
        end
        rc, PILLAR.offset.x = imgui.drag_float("off X", PILLAR.offset.x, 0.01, -2, 2, "%.2f")
        tf_changed = tf_changed or rc == true
        rc, PILLAR.offset.y = imgui.drag_float("off Y", PILLAR.offset.y, 0.01, -2, 2, "%.2f")
        tf_changed = tf_changed or rc == true
        rc, PILLAR.offset.z = imgui.drag_float("off Z", PILLAR.offset.z, 0.01, -2, 2, "%.2f")
        tf_changed = tf_changed or rc == true
        rc, PILLAR.rot.x = imgui.slider_float("rot X", PILLAR.rot.x, -180, 180, "%.0f")
        tf_changed = tf_changed or rc == true
        rc, PILLAR.rot.y = imgui.slider_float("rot Y", PILLAR.rot.y, -180, 180, "%.0f")
        tf_changed = tf_changed or rc == true
        rc, PILLAR.rot.z = imgui.slider_float("rot Z", PILLAR.rot.z, -180, 180, "%.0f")
        tf_changed = tf_changed or rc == true
        if tf_changed then
            pillar_apply_transform()
            local now = os.clock()
            if now - last_rot_log > 0.5 then
                last_rot_log = now
                log_info(string.format(
                    "pillar tf off=(%.2f,%.2f,%.2f) rot=(%.0f,%.0f,%.0f)",
                    PILLAR.offset.x, PILLAR.offset.y, PILLAR.offset.z,
                    PILLAR.rot.x, PILLAR.rot.y, PILLAR.rot.z))
            end
        end
        imgui.tree_pop()
    end
end)

-- TODO before shipping (plan doc):
--  * UV scroll driver for gold_film (mdf2 flow params / script pulse);
--  * blade film / star cross rebuilt as EFX into MOUNTS.
