;
; Note: shader requires additional functionality:
;       Minimum-precision data types
;       Wave level operations
;       64-Bit integer
;
;
; Input signature:
;
; Name                 Index   Mask Register SysValue  Format   Used
; -------------------- ----- ------ -------- -------- ------- ------
; SV_Position              0   xyzw        0      POS   float   xy  
;
;
; Output signature:
;
; Name                 Index   Mask Register SysValue  Format   Used
; -------------------- ----- ------ -------- -------- ------- ------
; SV_Target                0   xyzw        0   TARGET   float   xyzw
;
; shader hash: ffc150c10e0c99415b2123b80211246a
;
; Pipeline Runtime Information: 
;
;PSVRuntimeInfo:
; Pixel Shader
; DepthOutput=0
; SampleFrequency=0
; MinimumExpectedWaveLaneCount: 0
; MaximumExpectedWaveLaneCount: 4294967295
; UsesViewID: false
; SigInputElements: 1
; SigOutputElements: 1
; SigPatchConstOrPrimElements: 0
; SigInputVectors: 1
; SigOutputVectors[0]: 1
; SigOutputVectors[1]: 0
; SigOutputVectors[2]: 0
; SigOutputVectors[3]: 0
; EntryFunctionName: PS_VisibleForward
;
;
; Input signature:
;
; Name                 Index             InterpMode DynIdx
; -------------------- ----- ---------------------- ------
; SV_Position              0          noperspective       
;
; Output signature:
;
; Name                 Index             InterpMode DynIdx
; -------------------- ----- ---------------------- ------
; SV_Target                0                              
;
; Buffer Definitions:
;
; cbuffer SceneInfo
; {
;
;   struct hostlayout.SceneInfo
;   {
;
;       row_major float4x4 viewProjMat;               ; Offset:    0
;       row_major float3x4 transposeViewMat;          ; Offset:   64
;       row_major float3x4 transposeViewInvMat;       ; Offset:  112
;       float4 projElement[2];                        ; Offset:  160
;       float4 projInvElements[2];                    ; Offset:  192
;       row_major float4x4 viewProjInvMat;            ; Offset:  224
;       row_major float4x4 prevViewProjMat;           ; Offset:  288
;       float3 ZToLinear;                             ; Offset:  352
;       float subdivisionLevel;                       ; Offset:  364
;       float2 screenSize;                            ; Offset:  368
;       float2 screenInverseSize;                     ; Offset:  376
;       float2 cullingHelper;                         ; Offset:  384
;       float cameraNearPlane;                        ; Offset:  392
;       float cameraFarPlane;                         ; Offset:  396
;       float4 viewFrustum[8];                        ; Offset:  400
;       float4 clipplane;                             ; Offset:  528
;       float2 vrsVelocityThreshold;                  ; Offset:  544
;       uint GPUVisibleMask;                          ; Offset:  552
;       uint resolutionRatioPacked;                   ; Offset:  556
;       float3 worldOffset;                           ; Offset:  560
;       float SceneInfo_Reserve0;                     ; Offset:  572
;       uint4 rayTracingParams;                       ; Offset:  576
;       float4 sceneExtendedData;                     ; Offset:  592
;       float2 projectionSpaceJitterOffset;           ; Offset:  608
;       uint blueNoiseJitterIndex;                    ; Offset:  616
;       float2 SceneInfo_Reserve2;                    ; Offset:  624
;   
;   } SceneInfo;                                      ; Offset:    0 Size:   632
;
; }
;
; cbuffer EnvironmentInfo
; {
;
;   struct EnvironmentInfo
;   {
;
;       uint timeMillisecond;                         ; Offset:    0
;       uint frameCount;                              ; Offset:    4
;       uint isOddFrame;                              ; Offset:    8
;       uint reserveEnvironmentInfo;                  ; Offset:   12
;       float breakingPBRSpecularIntensity;           ; Offset:   16
;       float breakingPBRIBLReflectanceBias;          ; Offset:   20
;       float breakingPBRIBLIntensity;                ; Offset:   24
;       float breakingPBRCubemapReflectionScale;      ; Offset:   28
;       uint vrsTier2Enable;                          ; Offset:   32
;       uint dynamicTextureTableNullBlackHandle;      ; Offset:   36
;       uint prevTimeMillisecond;                     ; Offset:   40
;       uint bindlessMaterialMaxNum;                  ; Offset:   44
;       float rtLightRadius;                          ; Offset:   48
;       float accurateVelocityDistanceSq;             ; Offset:   52
;       uint texture1DDummyHandle;                    ; Offset:   56
;       uint texture1DArrayDummyHandle;               ; Offset:   60
;       uint texture2DDummyHandle;                    ; Offset:   64
;       uint texture2DArrayDummyHandle;               ; Offset:   68
;       uint texture3DDummyHandle;                    ; Offset:   72
;       uint textureCubeDummyHandle;                  ; Offset:   76
;       uint textureCubeArrayDummyHandle;             ; Offset:   80
;       uint byteAddressBufferDummyHandle;            ; Offset:   84
;       float EnvironmentInfoReserved1;               ; Offset:   88
;       float EnvironmentInfoReserved2;               ; Offset:   92
;       float4 userGlobalParams[32];                  ; Offset:   96
;       uint4 dynamicTextureTableHandles[256];        ; Offset:  608
;       uint4 bakedResourceSharedTablesHandles[32];   ; Offset: 4704
;   
;   } EnvironmentInfo;                                ; Offset:    0 Size:  5216
;
; }
;
; cbuffer RangeCompressInfo
; {
;
;   struct RangeCompressInfo
;   {
;
;       float rangeCompress;                          ; Offset:    0
;       float rangeDecompress;                        ; Offset:    4
;       float prevRangeCompress;                      ; Offset:    8
;       float prevRangeDecompress;                    ; Offset:   12
;       float rangeCompressForResource;               ; Offset:   16
;       float rangeDecompressForResource;             ; Offset:   20
;       float rangeCompressForCommon;                 ; Offset:   24
;       float rangeDecompressForCommon;               ; Offset:   28
;   
;   } RangeCompressInfo;                              ; Offset:    0 Size:    32
;
; }
;
; cbuffer RootConstant
; {
;
;   struct RootConstant
;   {
;
;       uint constant32Bits;                          ; Offset:    0
;   
;   } RootConstant;                                   ; Offset:    0 Size:     4
;
; }
;
; cbuffer Tonemap
; {
;
;   struct Tonemap
;   {
;
;       float exposureAdjustment;                     ; Offset:    0
;       float tonemapRange;                           ; Offset:    4
;       float specularSuppression;                    ; Offset:    8
;       float sharpness;                              ; Offset:   12
;       float preTonemapRange;                        ; Offset:   16
;       int useAutoExposure;                          ; Offset:   20
;       float echoBlend;                              ; Offset:   24
;       float AABlend;                                ; Offset:   28
;       float AASubPixel;                             ; Offset:   32
;       float ResponsiveAARate;                       ; Offset:   36
;       float VelocityWeightRate;                     ; Offset:   40
;       float DepthRejectionRate;                     ; Offset:   44
;       float ContrastTrackingRate;                   ; Offset:   48
;       float ContrastTrackingThreshold;              ; Offset:   52
;       float LEHighlightContrast;                    ; Offset:   56
;       float LEShadowContrast;                       ; Offset:   60
;       float LEDetailStrength;                       ; Offset:   64
;       float LEMiddleGreyLog;                        ; Offset:   68
;       float LEBilateralGridScale;                   ; Offset:   72
;       float LEBilateralGridBias;                    ; Offset:   76
;       float LEPreExposureLog;                       ; Offset:   80
;       int LEBlurredLogDownsampleMip;                ; Offset:   84
;       int2 LELuminanceTextureSize;                  ; Offset:   88
;   
;   } Tonemap;                                        ; Offset:    0 Size:    96
;
; }
;
; cbuffer CheckerBoardInfo
; {
;
;   struct CheckerBoardInfo
;   {
;
;       float2 cbr;                                   ; Offset:    0
;       float cbr_scale;                              ; Offset:    8
;       float cbr_using;                              ; Offset:   12
;   
;   } CheckerBoardInfo;                               ; Offset:    0 Size:    16
;
; }
;
; cbuffer LightInfo
; {
;
;   struct hostlayout.LightInfo
;   {
;
;       uint PunctualLightCount;                      ; Offset:    0
;       uint AreaLightCount;                          ; Offset:    4
;       uint PunctualLightFowardCount;                ; Offset:    8
;       uint AreaLightFowardCount;                    ; Offset:   12
;       float2 LightCullingScreenSize;                ; Offset:   16
;       float2 InverseLightCullingScreenSize;         ; Offset:   24
;       float LightCullingOffsetScale;                ; Offset:   32
;       uint RT_PunctualLightCount;                   ; Offset:   36
;       uint RT_AreaLightCount;                       ; Offset:   40
;       uint CubemapArrayCount;                       ; Offset:   44
;       uint CapsuleLightCount;                       ; Offset:   48
;       uint RT_CapsuleLightCount;                    ; Offset:   52
;       float ContactShadowThicknessHalf;             ; Offset:   56
;       uint DisableContactShadowMask;                ; Offset:   60
;       float2 ShadowMapRes;                          ; Offset:   64
;       float2 InverseShadowMapRes;                   ; Offset:   72
;       float3 DL_Direction;                          ; Offset:   80
;       uint DL_Enable;                               ; Offset:   92
;       float3 DL_Color;                              ; Offset:   96
;       float DL_SpecularControl;                     ; Offset:  108
;       float3 DL_VolumetricScatteringColor;          ; Offset:  112
;       float DL_PCSS_KERNEL;                         ; Offset:  124
;       row_major float4x4 DL_TextureProjection;      ; Offset:  128
;       uint DL_TextureBindlessIndex;                 ; Offset:  192
;       float DL_ReceiverSlopeBiasScale;              ; Offset:  196
;       float DL_ContactShadow;                       ; Offset:  200
;       float DL_Unused;                              ; Offset:  204
;       uint DL_CalcTranslucency;                     ; Offset:  208
;       uint DL_ShadowCasterCulling;                  ; Offset:  212
;       uint DL_TextureProjectionOnly;                ; Offset:  216
;       float DL_Variance;                            ; Offset:  220
;       float DL_unused;                              ; Offset:  224
;       uint DL_SSTScreenShadowEnable;                ; Offset:  228
;       float DL_SSTScreenShadowScale;                ; Offset:  232
;       float DL_SSTBias;                             ; Offset:  236
;       row_major float4x4 DL_SSTMatrix;              ; Offset:  240
;       row_major float4x4 DL_ViewProjection;         ; Offset:  304
;       uint DL_ArrayIndex;                           ; Offset:  368
;       uint DL_TranslucentArrayIndex;                ; Offset:  372
;       float DL_Bias;                                ; Offset:  376
;       float DL_NormalClipAngle;                     ; Offset:  380
;       float4 DL_ZToLinear;                          ; Offset:  384
;       uint2 DL_Option;                              ; Offset:  400
;       uint2 DL_IntensityScale;                      ; Offset:  408
;       float3 Cascade_Translate1;                    ; Offset:  416
;       float Cascade_Bias1;                          ; Offset:  428
;       float3 Cascade_Translate2;                    ; Offset:  432
;       float Cascade_Bias2;                          ; Offset:  444
;       float3 Cascade_Translate3;                    ; Offset:  448
;       float Cascade_Bias3;                          ; Offset:  460
;       float2 Cascade_Scale1;                        ; Offset:  464
;       float2 Cascade_Scale2;                        ; Offset:  472
;       float2 Cascade_Scale3;                        ; Offset:  480
;       float Cascade_FadeBorder;                     ; Offset:  488
;       uint Cascade_Flag;                            ; Offset:  492
;       float4 Cascade_Distance;                      ; Offset:  496
;       float Cascade_ExtensionRange;                 ; Offset:  512
;       float DL_TextureProjectionFadeDistSquared;    ; Offset:  516
;       float DL_TextureProjectionFadeRangeSquared;   ; Offset:  520
;       float DL_TextureProjectionFadeMaxRate;        ; Offset:  524
;       float3 Atmopshere_Reserved;                   ; Offset:  528
;       uint Atmosphere_Flags;                        ; Offset:  540
;       float3 SDFShadowTranslate;                    ; Offset:  544
;       float SDFShadowNearFarRatio;                  ; Offset:  556
;       float SDFShadowStartDistance;                 ; Offset:  560
;       float SDFShadowFadeDistance;                  ; Offset:  564
;       float SDFShadowEndDistance;                   ; Offset:  568
;       uint SDFShadowFlags;                          ; Offset:  572
;       uint lightProbeOffset;                        ; Offset:  576
;       uint sparseLightProbeAreaNum;                 ; Offset:  580
;       uint tetNumMinus1;                            ; Offset:  584
;       uint sparseTetNumMinus1;                      ; Offset:  588
;       float smoothStepRateMinus;                    ; Offset:  592
;       float smoothStepRateRcp;                      ; Offset:  596
;       float worldPositionOffsetBias;                ; Offset:  600
;       uint depthBlockerSize;                        ; Offset:  604
;       float3 AOTint;                                ; Offset:  608
;       uint AO_Unused;                               ; Offset:  620
;       float3 LightProbe_WorldOffset;                ; Offset:  624
;       float ReflectionProbeBoost;                   ; Offset:  636
;       float4 ShadowSamplePoints[8];                 ; Offset:  640
;       uint DPGIMaterial;                            ; Offset:  768
;       uint3 Padding;                                ; Offset:  772
;   
;   } LightInfo;                                      ; Offset:    0 Size:   784
;
; }
;
; cbuffer VolumetricParams
; {
;
;   struct hostlayout.VolumetricParams
;   {
;
;       float3 SunColor;                              ; Offset:    0
;       uint NumIntegrationSteps;                     ; Offset:   12
;       float MieScatteringCoefficient;               ; Offset:   16
;       float MieExtinctionCoefficient;               ; Offset:   20
;       float MieMeanCosine;                          ; Offset:   24
;       float MieScaleHeight;                         ; Offset:   28
;       float3 RayleighScatteringCoefficient;         ; Offset:   32
;       float RayleighScaleHeight;                    ; Offset:   44
;       float3 OzoneAbsorptionCoefficient;            ; Offset:   48
;       float PlanetRadius;                           ; Offset:   60
;       float AerialPerspectiveStartDepth;            ; Offset:   64
;       float AtmosphereBlendTextureAlphaScale;       ; Offset:   68
;       float PrecomputationLerpWeight;               ; Offset:   72
;       float OuterAtmosphereRadius;                  ; Offset:   76
;       float3 SunDirection;                          ; Offset:   80
;       float CosSunAngularRadius;                    ; Offset:   92
;       float4 AtmosphereFrustumRays[4];              ; Offset:   96
;       uint3 AerialPerspectiveTextureSize;           ; Offset:  160
;       float DistanceScale;                          ; Offset:  172
;       float3 InvAerialPerspectiveTextureSize;       ; Offset:  176
;       float AtmosphereLerpWeight;                   ; Offset:  188
;       float4 AtmosphereDepthEncodingParams;         ; Offset:  192
;       float4 AtmosphereDepthDecodingParams;         ; Offset:  208
;       float3 AtmosphereBlendTextureColor;           ; Offset:  224
;       float CosViewZenithAngleOffset;               ; Offset:  236
;       float3 ZenithDirection;                       ; Offset:  240
;       float HorizonAngle;                           ; Offset:  252
;       float Height;                                 ; Offset:  256
;       float TexcoordForHeight;                      ; Offset:  260
;       float CosSunZenithAngle;                      ; Offset:  264
;       float TexcoordForCosSunZenithAngle;           ; Offset:  268
;       float3 CameraPosition;                        ; Offset:  272
;       uint AtmosphereFlags;                         ; Offset:  284
;       float3 AtmospherePad;                         ; Offset:  288
;       float AerialPerspectiveIntensity;             ; Offset:  300
;       uint2 CloudscapePad;                          ; Offset:  304
;       float CloudscapeShadowBoostMultiplier;        ; Offset:  312
;       uint CloudscapeShadowMapIDPlus1;              ; Offset:  316
;       row_major float4x4 CloudscapeShadowVPMatrix;  ; Offset:  320
;       float4 FrustumCornerRays[4];                  ; Offset:  384
;       float4 DepthEncodingParams;                   ; Offset:  448
;       float4 DepthDecodingParams;                   ; Offset:  464
;       uint3 FrustumVolumeTextureSize;               ; Offset:  480
;       uint FrustumVolumeFlags;                      ; Offset:  492
;       float3 InvFrustumVolumeTextureSize;           ; Offset:  496
;       float VFogCullingDistance;                    ; Offset:  508
;       float2 VFogSampleOffset;                      ; Offset:  512
;       float2 FrustumVolumePadding2;                 ; Offset:  520
;       uint FogParamsFlags;                          ; Offset:  528
;       uint FogParamsHeightFogAlbedo;                ; Offset:  532
;       float FogParamsHeightFogDensity;              ; Offset:  536
;       float FogParamsHeightFogEccentricity;         ; Offset:  540
;       uint FogParamsHeightFogEmissiveColor;         ; Offset:  544
;       float FogParamsHeightFogEmissiveIntensity;    ; Offset:  548
;       float FogParamsHeightFogAttenuationByHeight;  ; Offset:  552
;       float FogParamsHeightFogReferenceAltitude;    ; Offset:  556
;       float2 FogParamsHeightFogPadding;             ; Offset:  560
;       float FogParamsHeightFogCutoffDistance;       ; Offset:  568
;       float FogParamsHeightFogTransitionFactor;     ; Offset:  572
;       float4 FogParamsHeightFogIntegratedHermiteCoefs;; Offset:  576
;       float4 FogParamsHeightFogIntegratedHermiteCoefsA;; Offset:  592
;       float3 FogParamsHeightFogIntegratedHermiteCoefsB;; Offset:  608
;       float FogParamsHeightFogIntegratedHermiteCoefsD;; Offset:  620
;       float2 FogParamsHeightFogIntegratedHermiteCoefsC;; Offset:  624
;       float2 FogParamsHeightFogHermiteCurveRange;   ; Offset:  632
;       float2 FogParamsHeightFogHermiteCurveMadd;    ; Offset:  640
;       float2 FogParamsHeightFogDensityOfCurveStartEnd;; Offset:  648
;       float4 FogParamsHeightFogIntegratedHermiteCoefsAForTaylor[3];; Offset:  656
;       float3 FogParamsHeightFogCommonCoefsForTaylor;; Offset:  704
;       float FogParamsPadding;                       ; Offset:  716
;   
;   } VolumetricParams;                               ; Offset:    0 Size:   720
;
; }
;
; cbuffer FogParam
; {
;
;   struct FogParam
;   {
;
;       float3 fogInscatteringColor;                  ; Offset:    0
;       float fogDensity;                             ; Offset:   12
;       float fogHeightFalloff;                       ; Offset:   16
;       float fogMaxOpacity;                          ; Offset:   20
;       float fogStartDistance;                       ; Offset:   24
;       float fogHeightStartDistance;                 ; Offset:   28
;       float3 fogBlendInscatteringColor;             ; Offset:   32
;       float fogBlendEndDistance;                    ; Offset:   44
;       float fogBlendInvRange;                       ; Offset:   48
;       float fogSkyMaxOpacity;                       ; Offset:   52
;       float fogSkyHeightFalloff;                    ; Offset:   56
;       float fogSkyHeightStartDistance;              ; Offset:   60
;       float3 FMTInscatteringColor;                  ; Offset:   64
;       float FMTDensity;                             ; Offset:   76
;       float FMTHeightFalloff;                       ; Offset:   80
;       float FMTMaxOpacity;                          ; Offset:   84
;       float FMTStartDistance;                       ; Offset:   88
;       float FMTHeightStartDistance;                 ; Offset:   92
;       float3 maskPlanePos1;                         ; Offset:   96
;       float maskPlaneBlendRate;                     ; Offset:  108
;       float3 maskPlanePos2;                         ; Offset:  112
;       float maskDistanceFalloff;                    ; Offset:  124
;       float FMTMaxDistance;                         ; Offset:  128
;       float FSSunMaskDetectSize;                    ; Offset:  132
;       float FSBlendRate;                            ; Offset:  136
;       float FSRayleigh;                             ; Offset:  140
;       float3 FSSunScreenPos;                        ; Offset:  144
;       float FSMie;                                  ; Offset:  156
;       float3 FSBetaR;                               ; Offset:  160
;       float FSAsymmetryFactor;                      ; Offset:  172
;       float3 FSBetaM;                               ; Offset:  176
;       float FSAspectRatio;                          ; Offset:  188
;       float2 FogReserved;                           ; Offset:  192
;       float FSFovArFactor;                          ; Offset:  200
;       float FSRcpSunMaskDistance;                   ; Offset:  204
;   
;   } FogParam;                                       ; Offset:    0 Size:   208
;
; }
;
; cbuffer DPGIForwardCB
; {
;
;   struct DPGIForwardCB
;   {
;
;       uint DPGIForwardCB_Enable;                    ; Offset:    0
;       uint DPGIForwardCB_UpSample;                  ; Offset:    4
;   
;   } DPGIForwardCB;                                  ; Offset:    0 Size:     8
;
; }
;
; Resource bind info for BindlessBuffer
; {
;
;   struct struct.MemoryBlock
;   {
;
;       uint4 block[1];                               ; Offset:    0
;   
;   } $Element;                                       ; Offset:    0 Size:    16
;
; }
;
; Resource bind info for LightParameterSRV
; {
;
;   struct struct.LightParameter
;   {
;
;       float3 position;                              ; Offset:    0
;       float boundingRadius;                         ; Offset:   12
;       float3 direction;                             ; Offset:   16
;       float falloff;                                ; Offset:   28
;       float4 attenuation;                           ; Offset:   32
;       float3 color;                                 ; Offset:   48
;       float tolerance;                              ; Offset:   60
;       uint shadowIndex;                             ; Offset:   64
;       uint iesId;                                   ; Offset:   68
;       uint2 reserved;                               ; Offset:   72
;       float4 ext;                                   ; Offset:   80
;       uint2 intensityScale;                         ; Offset:   96
;       uint2 reserved2;                              ; Offset:  104
;   
;   } $Element;                                       ; Offset:    0 Size:   112
;
; }
;
; Resource bind info for ShadowParameterSRV
; {
;
;   struct hostlayout.struct.ShadowParameter
;   {
;
;       row_major float4x4 viewProjection;            ; Offset:    0
;       float variance;                               ; Offset:   64
;       uint arrayIndex;                              ; Offset:   68
;       uint translucentArrayIndex;                   ; Offset:   72
;       float bias;                                   ; Offset:   76
;       float2 renderClipPlane;                       ; Offset:   80
;       uint flag;                                    ; Offset:   88
;       float reserved;                               ; Offset:   92
;       float4 zToLinear;                             ; Offset:   96
;   
;   } $Element;                                       ; Offset:    0 Size:   112
;
; }
;
; Resource bind info for SSSProfiles
; {
;
;   struct struct.SSSProfile
;   {
;
;       float3 wideBlur;                              ; Offset:    0
;       float globalRadius;                           ; Offset:   12
;       float3 polyParam1;                            ; Offset:   16
;       float polyParam2;                             ; Offset:   28
;       float3 scatterDistance;                       ; Offset:   32
;       float roughnessBlend;                         ; Offset:   44
;       float2 roughness;                             ; Offset:   48
;       float translucencyControl;                    ; Offset:   56
;       float translucencyScatter;                    ; Offset:   60
;       uint sss_flags;                               ; Offset:   64
;       uint reserved0;                               ; Offset:   68
;       uint reserved1;                               ; Offset:   72
;       uint reserved2;                               ; Offset:   76
;   
;   } $Element;                                       ; Offset:    0 Size:    80
;
; }
;
; Resource bind info for Instances
; {
;
;   struct hostlayout.struct.BindlessMeshInstance
;   {
;
;       row_major float3x4 world;                     ; Offset:    0
;       int geometry;                                 ; Offset:   48
;       int material;                                 ; Offset:   52
;       uint userParam;                               ; Offset:   56
;       uint visibleFlag;                             ; Offset:   60
;       uint partsTableIndex;                         ; Offset:   64
;       uint extendedBindlessIndex;                   ; Offset:   68
;       uint miscParams;                              ; Offset:   72
;       uint reserve2;                                ; Offset:   76
;   
;   } $Element;                                       ; Offset:    0 Size:    80
;
; }
;
; Resource bind info for CulledMeshlet
; {
;
;   struct struct.CulledMeshletInfo
;   {
;
;       uint BindlessMeshInstanceIndex;               ; Offset:    0
;       uint MeshletOffsetBytes;                      ; Offset:    4
;   
;   } $Element;                                       ; Offset:    0 Size:     8
;
; }
;
;
; Resource Bindings:
;
; Name                                 Type  Format         Dim      ID      HLSL Bind  Count
; ------------------------------ ---------- ------- ----------- ------- -------------- ------
; SceneInfo                         cbuffer      NA          NA     CB0            cb0     1
; EnvironmentInfo                   cbuffer      NA          NA     CB1            cb1     1
; RangeCompressInfo                 cbuffer      NA          NA     CB2            cb2     1
; RootConstant                      cbuffer      NA          NA     CB3            cb3     1
; Tonemap                           cbuffer      NA          NA     CB4            cb4     1
; CheckerBoardInfo                  cbuffer      NA          NA     CB5            cb5     1
; LightInfo                         cbuffer      NA          NA     CB6            cb6     1
; VolumetricParams                  cbuffer      NA          NA     CB7            cb7     1
; FogParam                          cbuffer      NA          NA     CB8            cb8     1
; DPGIForwardCB                     cbuffer      NA          NA     CB9            cb9     1
; PointWrap                         sampler      NA          NA      S0     s0,space32     1
; PointClamp                        sampler      NA          NA      S1     s1,space32     1
; BilinearWrap                      sampler      NA          NA      S2     s4,space32     1
; BilinearClamp                     sampler      NA          NA      S3     s5,space32     1
; TrilinearClamp                    sampler      NA          NA      S4     s9,space32     1
; TrilinearMirror                   sampler      NA          NA      S5    s11,space32     1
; AutomaticWrap                     sampler      NA          NA      S6             s0     1
; AutomaticBorder                   sampler      NA          NA      S7             s1     1
; BlueNoise32                       texture     f32     2darray      T0             t0     1
; BlueNoise16                       texture     f32     2darray      T1             t1     1
; ReadonlyDepth                     texture     f32          2d      T2             t2     1
; BindlessBuffer                    texture  struct         r/o      T3             t3     1
; bindlessBuffer                    texture    byte         r/o      T4      t0,space1unbounded
; bindlessTexture1D                 texture     f32          1d      T5      t0,space2unbounded
; bindlessTexture2D                 texture     f32          2d      T6      t0,space4unbounded
; bindlessTexture2DArray            texture     f32     2darray      T7      t0,space5unbounded
; bindlessTexture3D                 texture     f32          3d      T8      t0,space6unbounded
; bindlessTextureCube               texture     f32        cube      T9      t0,space7unbounded
; WhitePtSrv                        texture    byte         r/o     T10             t4     1
; SolidGBufferNormalRoughnessSRV    texture     f32          2d     T11             t5     1
; LightParameterSRV                 texture  struct         r/o     T12             t6     1
; ShadowParameterSRV                texture  struct         r/o     T13             t7     1
; LightCullingVolumeSRV             texture     u32          3d     T14             t8     1
; LightCullingListSRV               texture    byte         r/o     T15             t9     1
; AmbientBRDF                       texture     f32          2d     T16            t10     1
; StaticShadowMapSRV                texture     f32     2darray     T17            t11     1
; ShadowMapSRV                      texture     f32     2darray     T18            t12     1
; SSSProfiles                       texture  struct         r/o     T19            t13     1
; IESLightTableSRV                  texture     f32     1darray     T20            t14     1
; AerialPerspectiveTexture          texture     f32          3d     T21            t15     1
; AtmosphereTransmittanceCopiedTexture   texture     f32          2d     T22            t16     1
; BlurredSolid                      texture     f32          2d     T23            t17     1
; VolumetricFogTexture              texture     f32          3d     T24            t18     1
; DPGIGIDSRV3                       texture     f32          2d     T25            t19     1
; DPGIGISSRV3                       texture     f32          2d     T26            t20     1
; RE_SceneColorTex                  texture     f32          2d     T27            t21     1
; DeferredTexturingTransformedBufferSRV   texture    byte         r/o     T28            t22     1
; Instances                         texture  struct         r/o     T29            t23     1
; CulledMeshlet                     texture  struct         r/o     T30            t24     1
; VisibilityBuffer                  texture     u32          2d     T31            t25     1
; MaterialID                        texture     f32          2d     T32            t26     1
; DeferredIndexSRV                  texture     u32          2d     T33            t27     1
; RWBindlessReportBuffer                UAV    byte         r/w      U0             u0     1
;
;
; ViewId state:
;
; Number of inputs: 4, outputs: 4
; Outputs dependent on ViewId: {  }
; Inputs contributing to computation of Outputs:
;   output 0 depends on inputs: { 0, 1 }
;   output 1 depends on inputs: { 0, 1 }
;   output 2 depends on inputs: { 0, 1 }
;   output 3 depends on inputs: { 0, 1 }
;
target datalayout = "e-m:e-p:32:32-i1:32-i8:32-i16:32-i32:32-i64:64-f16:32-f32:32-f64:64-n8:16:32:64"
target triple = "dxil-ms-dx"

%dx.types.Handle = type { i8* }
%dx.types.CBufRet.f32 = type { float, float, float, float }
%dx.types.ResRet.i32 = type { i32, i32, i32, i32, i32 }
%dx.types.ResRet.f32 = type { float, float, float, float, i32 }
%dx.types.CBufRet.i32 = type { i32, i32, i32, i32 }
%"class.Texture2DArray<float>" = type { float, %"class.Texture2DArray<float>::mips_type" }
%"class.Texture2DArray<float>::mips_type" = type { i32 }
%"class.Texture2DArray<vector<float, 2> >" = type { <2 x float>, %"class.Texture2DArray<vector<float, 2> >::mips_type" }
%"class.Texture2DArray<vector<float, 2> >::mips_type" = type { i32 }
%"class.Texture2D<float>" = type { float, %"class.Texture2D<float>::mips_type" }
%"class.Texture2D<float>::mips_type" = type { i32 }
%"class.StructuredBuffer<MemoryBlock>" = type { %struct.MemoryBlock }
%struct.MemoryBlock = type { [1 x <4 x i32>] }
%struct.ByteAddressBuffer = type { i32 }
%"class.Texture1D<vector<float, 4> >" = type { <4 x float>, %"class.Texture1D<vector<float, 4> >::mips_type" }
%"class.Texture1D<vector<float, 4> >::mips_type" = type { i32 }
%"class.Texture2D<vector<float, 4> >" = type { <4 x float>, %"class.Texture2D<vector<float, 4> >::mips_type" }
%"class.Texture2D<vector<float, 4> >::mips_type" = type { i32 }
%"class.Texture2DArray<vector<float, 4> >" = type { <4 x float>, %"class.Texture2DArray<vector<float, 4> >::mips_type" }
%"class.Texture2DArray<vector<float, 4> >::mips_type" = type { i32 }
%"class.Texture3D<vector<float, 4> >" = type { <4 x float>, %"class.Texture3D<vector<float, 4> >::mips_type" }
%"class.Texture3D<vector<float, 4> >::mips_type" = type { i32 }
%"class.TextureCube<vector<float, 4> >" = type { <4 x float> }
%"class.StructuredBuffer<LightParameter>" = type { %struct.LightParameter }
%struct.LightParameter = type { <3 x float>, float, <3 x float>, float, <4 x float>, <3 x float>, float, i32, i32, <2 x i32>, <4 x float>, <2 x i32>, <2 x i32> }
%"hostlayout.class.StructuredBuffer<ShadowParameter>" = type { %hostlayout.struct.ShadowParameter }
%hostlayout.struct.ShadowParameter = type { [4 x <4 x float>], float, i32, i32, float, <2 x float>, i32, float, <4 x float> }
%"class.Texture3D<unsigned int>" = type { i32, %"class.Texture3D<unsigned int>::mips_type" }
%"class.Texture3D<unsigned int>::mips_type" = type { i32 }
%"class.Texture2D<vector<float, 3> >" = type { <3 x float>, %"class.Texture2D<vector<float, 3> >::mips_type" }
%"class.Texture2D<vector<float, 3> >::mips_type" = type { i32 }
%"class.StructuredBuffer<SSSProfile>" = type { %struct.SSSProfile }
%struct.SSSProfile = type { <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, float, float, i32, i32, i32, i32 }
%"class.Texture1DArray<float>" = type { float, %"class.Texture1DArray<float>::mips_type" }
%"class.Texture1DArray<float>::mips_type" = type { i32 }
%"hostlayout.class.StructuredBuffer<BindlessMeshInstance>" = type { %hostlayout.struct.BindlessMeshInstance }
%hostlayout.struct.BindlessMeshInstance = type { [3 x <4 x float>], i32, i32, i32, i32, i32, i32, i32, i32 }
%"class.StructuredBuffer<CulledMeshletInfo>" = type { %struct.CulledMeshletInfo }
%struct.CulledMeshletInfo = type { i32, i32 }
%"class.Texture2D<vector<unsigned int, 2> >" = type { <2 x i32>, %"class.Texture2D<vector<unsigned int, 2> >::mips_type" }
%"class.Texture2D<vector<unsigned int, 2> >::mips_type" = type { i32 }
%"class.Texture2D<unsigned int>" = type { i32, %"class.Texture2D<unsigned int>::mips_type" }
%"class.Texture2D<unsigned int>::mips_type" = type { i32 }
%struct.RWByteAddressBuffer = type { i32 }
%hostlayout.SceneInfo = type { [4 x <4 x float>], [3 x <4 x float>], [3 x <4 x float>], [2 x <4 x float>], [2 x <4 x float>], [4 x <4 x float>], [4 x <4 x float>], <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, float, float, [8 x <4 x float>], <4 x float>, <2 x float>, i32, i32, <3 x float>, float, <4 x i32>, <4 x float>, <2 x float>, i32, <2 x float> }
%EnvironmentInfo = type { i32, i32, i32, i32, float, float, float, float, i32, i32, i32, i32, float, float, i32, i32, i32, i32, i32, i32, i32, i32, float, float, [32 x <4 x float>], [256 x <4 x i32>], [32 x <4 x i32>] }
%RangeCompressInfo = type { float, float, float, float, float, float, float, float }
%RootConstant = type { i32 }
%Tonemap = type { float, float, float, float, float, i32, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, i32, <2 x i32> }
%CheckerBoardInfo = type { <2 x float>, float, float }
%hostlayout.LightInfo = type { i32, i32, i32, i32, <2 x float>, <2 x float>, float, i32, i32, i32, i32, i32, float, i32, <2 x float>, <2 x float>, <3 x float>, i32, <3 x float>, float, <3 x float>, float, [4 x <4 x float>], i32, float, float, float, i32, i32, i32, float, float, i32, float, float, [4 x <4 x float>], [4 x <4 x float>], i32, i32, float, float, <4 x float>, <2 x i32>, <2 x i32>, <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, float, i32, <4 x float>, float, float, float, float, <3 x float>, i32, <3 x float>, float, float, float, float, i32, i32, i32, i32, i32, float, float, float, i32, <3 x float>, i32, <3 x float>, float, [8 x <4 x float>], i32, <3 x i32> }
%hostlayout.VolumetricParams = type { <3 x float>, i32, float, float, float, float, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, float, [4 x <4 x float>], <3 x i32>, float, <3 x float>, float, <4 x float>, <4 x float>, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, i32, <3 x float>, float, <2 x i32>, float, i32, [4 x <4 x float>], [4 x <4 x float>], <4 x float>, <4 x float>, <3 x i32>, i32, <3 x float>, float, <2 x float>, <2 x float>, i32, i32, float, float, i32, float, float, float, <2 x float>, float, float, <4 x float>, <4 x float>, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, <2 x float>, [3 x <4 x float>], <3 x float>, float }
%FogParam = type { <3 x float>, float, float, float, float, float, <3 x float>, float, float, float, float, float, <3 x float>, float, float, float, float, float, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, float, float }
%DPGIForwardCB = type { i32, i32 }
%struct.SamplerState = type { i32 }

define void @PS_VisibleForward() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 1, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %2 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 33, i32 27, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %3 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 32, i32 26, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %4 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 31, i32 25, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %5 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 30, i32 24, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %6 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 29, i32 23, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %7 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 28, i32 22, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %8 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 27, i32 21, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %9 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 26, i32 20, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %10 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 25, i32 19, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %11 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 24, i32 18, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %12 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 23, i32 17, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %13 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 22, i32 16, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %14 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 21, i32 15, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %15 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 20, i32 14, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %16 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 19, i32 13, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %17 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 18, i32 12, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %18 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 17, i32 11, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %19 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 16, i32 10, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %20 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 15, i32 9, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %21 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 14, i32 8, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %22 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 13, i32 7, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %23 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 12, i32 6, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %24 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 11, i32 5, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %25 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 10, i32 4, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %26 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 3, i32 3, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %27 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 2, i32 2, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %28 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 1, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %29 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %30 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 7, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %31 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 6, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %32 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 5, i32 11, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %33 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 4, i32 9, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %34 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 3, i32 5, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %35 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 2, i32 4, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %36 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 1, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %37 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %38 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 9, i32 9, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %39 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 8, i32 8, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %40 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 7, i32 7, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %41 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 6, i32 6, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %42 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 5, i32 5, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %43 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 4, i32 4, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %44 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 3, i32 3, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %45 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 2, i32 2, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %46 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 1, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %47 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %48 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %49 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %50 = alloca [4 x i32], align 4
  %51 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %52 = extractvalue %dx.types.CBufRet.f32 %51, 0
  %53 = extractvalue %dx.types.CBufRet.f32 %51, 1
  %54 = fadd fast float %52, -1.000000e+00
  %55 = fadd fast float %53, -1.000000e+00
  %56 = call float @dx.op.binary.f32(i32 36, float %48, float %54)  ; FMin(a,b)
  %57 = call float @dx.op.binary.f32(i32 36, float %49, float %55)  ; FMin(a,b)
  %58 = fptosi float %56 to i32
  %59 = fptosi float %57 to i32
  %60 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %4, i32 0, i32 %58, i32 %59, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %61 = extractvalue %dx.types.ResRet.i32 %60, 0
  %62 = extractvalue %dx.types.ResRet.i32 %60, 1
  %63 = fptosi float %48 to i32
  %64 = fptosi float %49 to i32
  %65 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %2, i32 0, i32 %63, i32 %64, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %66 = extractvalue %dx.types.ResRet.i32 %65, 0
  %67 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %3, i32 0, i32 %58, i32 %59, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %68 = extractvalue %dx.types.ResRet.f32 %67, 0
  %69 = fmul fast float %68, 6.553500e+04
  %70 = call float @dx.op.unary.f32(i32 26, float %69)  ; Round_ne(value)
  %71 = fptoui float %70 to i32
  %72 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %44, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %73 = extractvalue %dx.types.CBufRet.i32 %72, 0
  %74 = icmp ne i32 %71, %73
  %75 = select i1 %74, i32 -1, i32 %61
  %76 = call i32 @dx.op.quadOp.i32(i32 123, i32 %75, i8 2)  ; QuadOp(value,op)
  %77 = call i32 @dx.op.quadOp.i32(i32 123, i32 %75, i8 1)  ; QuadOp(value,op)
  %78 = call i32 @dx.op.quadOp.i32(i32 123, i32 %75, i8 0)  ; QuadOp(value,op)
  %79 = call i32 @dx.op.binary.i32(i32 40, i32 %78, i32 %77)  ; UMin(a,b)
  %80 = call i32 @dx.op.binary.i32(i32 40, i32 %79, i32 %76)  ; UMin(a,b)
  %81 = call i32 @dx.op.quadOp.i32(i32 123, i32 %66, i8 2)  ; QuadOp(value,op)
  %82 = call i32 @dx.op.quadOp.i32(i32 123, i32 %66, i8 1)  ; QuadOp(value,op)
  %83 = call i32 @dx.op.quadOp.i32(i32 123, i32 %66, i8 0)  ; QuadOp(value,op)
  %84 = call i32 @dx.op.binary.i32(i32 40, i32 %83, i32 %82)  ; UMin(a,b)
  %85 = call i32 @dx.op.binary.i32(i32 40, i32 %84, i32 %81)  ; UMin(a,b)
  %86 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %75, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %87 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %66, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %88 = icmp eq i32 %75, -1
  %89 = select i1 %88, i32 %80, i32 %75
  %90 = select i1 %88, i32 %85, i32 %66
  %91 = icmp eq i32 %89, -1
  %92 = select i1 %91, i32 %86, i32 %89
  %93 = select i1 %91, i32 %87, i32 %90
  %94 = lshr i32 %92, 7
  %95 = and i32 %92, 127
  %96 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %5, i32 %94, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %97 = extractvalue %dx.types.ResRet.i32 %96, 0
  %98 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %5, i32 %94, i32 4, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %99 = extractvalue %dx.types.ResRet.i32 %98, 0
  %100 = and i32 %97, 16777215
  %101 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %100, i32 48, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %102 = extractvalue %dx.types.ResRet.i32 %101, 0
  %103 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %100, i32 52, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %104 = extractvalue %dx.types.ResRet.i32 %103, 0
  %105 = add i32 %102, 0
  %106 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 4, i32 %105, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %107 = shl i32 %99, 2
  %108 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %107, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %109 = extractvalue %dx.types.ResRet.i32 %108, 3
  %110 = lshr i32 %109, 16
  %111 = and i32 %110, 255
  %112 = add nuw nsw i32 %111, 1
  %113 = lshr i32 %112, 1
  %114 = shl nuw nsw i32 %113, 4
  %115 = add i32 %114, %104
  %116 = lshr i32 %115, 4
  %117 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %116, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %118 = extractvalue %dx.types.ResRet.i32 %117, 0
  %119 = extractvalue %dx.types.ResRet.i32 %117, 2
  %120 = and i32 %110, 1
  %121 = icmp ne i32 %120, 0
  %122 = select i1 %121, i32 %118, i32 %119
  %123 = bitcast i32 %62 to float
  %124 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %125 = extractvalue %dx.types.CBufRet.f32 %124, 2
  %126 = extractvalue %dx.types.CBufRet.f32 %124, 3
  %127 = fmul fast float %48, 2.000000e+00
  %128 = fmul fast float %127, %125
  %129 = fmul fast float %49, 2.000000e+00
  %130 = fmul fast float %129, %126
  %131 = fadd fast float %128, -1.000000e+00
  %132 = fsub fast float 1.000000e+00, %130
  %133 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %134 = extractvalue %dx.types.CBufRet.f32 %133, 0
  %135 = extractvalue %dx.types.CBufRet.f32 %133, 1
  %136 = extractvalue %dx.types.CBufRet.f32 %133, 2
  %137 = extractvalue %dx.types.CBufRet.f32 %133, 3
  %138 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %139 = extractvalue %dx.types.CBufRet.f32 %138, 0
  %140 = extractvalue %dx.types.CBufRet.f32 %138, 1
  %141 = extractvalue %dx.types.CBufRet.f32 %138, 2
  %142 = extractvalue %dx.types.CBufRet.f32 %138, 3
  %143 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %144 = extractvalue %dx.types.CBufRet.f32 %143, 0
  %145 = extractvalue %dx.types.CBufRet.f32 %143, 1
  %146 = extractvalue %dx.types.CBufRet.f32 %143, 2
  %147 = extractvalue %dx.types.CBufRet.f32 %143, 3
  %148 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %149 = extractvalue %dx.types.CBufRet.f32 %148, 0
  %150 = extractvalue %dx.types.CBufRet.f32 %148, 1
  %151 = extractvalue %dx.types.CBufRet.f32 %148, 2
  %152 = extractvalue %dx.types.CBufRet.f32 %148, 3
  %153 = fmul fast float %131, %134
  %154 = call float @dx.op.tertiary.f32(i32 46, float %132, float %139, float %153)  ; FMad(a,b,c)
  %155 = call float @dx.op.tertiary.f32(i32 46, float %123, float %144, float %154)  ; FMad(a,b,c)
  %156 = fadd fast float %155, %149
  %157 = fmul fast float %131, %135
  %158 = call float @dx.op.tertiary.f32(i32 46, float %132, float %140, float %157)  ; FMad(a,b,c)
  %159 = call float @dx.op.tertiary.f32(i32 46, float %123, float %145, float %158)  ; FMad(a,b,c)
  %160 = fadd fast float %159, %150
  %161 = fmul fast float %131, %136
  %162 = call float @dx.op.tertiary.f32(i32 46, float %132, float %141, float %161)  ; FMad(a,b,c)
  %163 = call float @dx.op.tertiary.f32(i32 46, float %123, float %146, float %162)  ; FMad(a,b,c)
  %164 = fadd fast float %163, %151
  %165 = fmul fast float %131, %137
  %166 = call float @dx.op.tertiary.f32(i32 46, float %132, float %142, float %165)  ; FMad(a,b,c)
  %167 = call float @dx.op.tertiary.f32(i32 46, float %123, float %147, float %166)  ; FMad(a,b,c)
  %168 = fadd fast float %167, %152
  %169 = fdiv fast float 1.000000e+00, %168
  %170 = fmul fast float %169, %156
  %171 = fmul fast float %169, %160
  %172 = fmul fast float %169, %164
  %173 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %174 = extractvalue %dx.types.CBufRet.f32 %173, 3
  %175 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %176 = extractvalue %dx.types.CBufRet.f32 %175, 3
  %177 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %178 = extractvalue %dx.types.CBufRet.f32 %177, 3
  %179 = fsub fast float %170, %174
  %180 = fsub fast float %171, %176
  %181 = fsub fast float %172, %178
  %182 = call float @dx.op.dot3.f32(i32 55, float %179, float %180, float %181, float %179, float %180, float %181)  ; Dot3(ax,ay,az,bx,by,bz)
  %183 = call float @dx.op.unary.f32(i32 25, float %182)  ; Rsqrt(value)
  %184 = fmul fast float %183, %179
  %185 = fmul fast float %183, %180
  %186 = fmul fast float %181, %183
  %187 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %107, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %188 = extractvalue %dx.types.ResRet.i32 %187, 3
  %189 = add i32 %107, 16
  %190 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %189, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %191 = extractvalue %dx.types.ResRet.i32 %190, 3
  %192 = and i32 %188, 255
  %193 = lshr i32 %188, 8
  %194 = and i32 %193, 255
  %195 = add i32 %107, 32
  %196 = mul nuw nsw i32 %95, 3
  %197 = add i32 %195, %196
  %198 = and i32 %197, -4
  %199 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %198, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %200 = extractvalue %dx.types.ResRet.i32 %199, 0
  %201 = extractvalue %dx.types.ResRet.i32 %199, 1
  %202 = shl i32 %197, 3
  %203 = and i32 %202, 24
  %204 = lshr i32 %200, %203
  %205 = and i32 %204, 127
  %206 = add i32 %197, 1
  %207 = and i32 %206, 3
  %208 = icmp eq i32 %207, 0
  %209 = select i1 %208, i32 %201, i32 %200
  %210 = shl nuw nsw i32 %207, 3
  %211 = lshr i32 %209, %210
  %212 = and i32 %211, 127
  %213 = add i32 %197, 2
  %214 = and i32 %213, 3
  %215 = icmp eq i32 %214, 0
  %216 = select i1 %215, i32 %201, i32 %209
  %217 = shl nuw nsw i32 %214, 3
  %218 = lshr i32 %216, %217
  %219 = and i32 %218, 127
  %220 = mul nuw nsw i32 %194, 3
  %221 = add nuw nsw i32 %220, 3
  %222 = and i32 %221, 2044
  %223 = add i32 %222, %195
  %224 = mul i32 %93, 48
  %225 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7, i32 %224, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %226 = extractvalue %dx.types.ResRet.i32 %225, 0
  %227 = extractvalue %dx.types.ResRet.i32 %225, 1
  %228 = extractvalue %dx.types.ResRet.i32 %225, 3
  %229 = and i32 %226, 65535
  %230 = call float @dx.op.legacyF16ToF32(i32 131, i32 %229)  ; LegacyF16ToF32(value)
  %231 = lshr i32 %226, 16
  %232 = call float @dx.op.legacyF16ToF32(i32 131, i32 %231)  ; LegacyF16ToF32(value)
  %233 = bitcast i32 %227 to float
  %234 = and i32 %228, 1023
  %235 = uitofp i32 %234 to float
  %236 = lshr i32 %228, 10
  %237 = and i32 %236, 1023
  %238 = uitofp i32 %237 to float
  %239 = lshr i32 %228, 20
  %240 = uitofp i32 %239 to float
  %241 = fadd fast float %235, -5.120000e+02
  %242 = fadd fast float %238, -5.120000e+02
  %243 = fadd fast float %240, -5.120000e+02
  %244 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %245 = extractvalue %dx.types.CBufRet.f32 %244, 3
  %246 = fsub fast float %233, %245
  %247 = extractvalue %dx.types.CBufRet.f32 %244, 1
  %248 = fdiv fast float %246, %247
  %249 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %250 = extractvalue %dx.types.CBufRet.f32 %249, 2
  %251 = fmul fast float %250, %248
  %252 = fsub fast float %230, %251
  %253 = extractvalue %dx.types.CBufRet.f32 %249, 0
  %254 = fdiv fast float %252, %253
  %255 = extractvalue %dx.types.CBufRet.f32 %249, 3
  %256 = fmul fast float %255, %248
  %257 = fsub fast float %232, %256
  %258 = extractvalue %dx.types.CBufRet.f32 %249, 1
  %259 = fdiv fast float %257, %258
  %260 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %261 = extractvalue %dx.types.CBufRet.f32 %260, 0
  %262 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %263 = extractvalue %dx.types.CBufRet.f32 %262, 0
  %264 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %265 = extractvalue %dx.types.CBufRet.f32 %264, 0
  %266 = extractvalue %dx.types.CBufRet.f32 %260, 1
  %267 = extractvalue %dx.types.CBufRet.f32 %262, 1
  %268 = extractvalue %dx.types.CBufRet.f32 %264, 1
  %269 = extractvalue %dx.types.CBufRet.f32 %260, 2
  %270 = extractvalue %dx.types.CBufRet.f32 %262, 2
  %271 = extractvalue %dx.types.CBufRet.f32 %264, 2
  %272 = extractvalue %dx.types.CBufRet.f32 %260, 3
  %273 = extractvalue %dx.types.CBufRet.f32 %262, 3
  %274 = extractvalue %dx.types.CBufRet.f32 %264, 3
  %275 = fmul fast float %261, %254
  %276 = call float @dx.op.tertiary.f32(i32 46, float %259, float %266, float %275)  ; FMad(a,b,c)
  %277 = call float @dx.op.tertiary.f32(i32 46, float %248, float %269, float %276)  ; FMad(a,b,c)
  %278 = fadd fast float %277, %272
  %279 = fmul fast float %263, %254
  %280 = call float @dx.op.tertiary.f32(i32 46, float %259, float %267, float %279)  ; FMad(a,b,c)
  %281 = call float @dx.op.tertiary.f32(i32 46, float %248, float %270, float %280)  ; FMad(a,b,c)
  %282 = fadd fast float %281, %273
  %283 = fmul fast float %265, %254
  %284 = call float @dx.op.tertiary.f32(i32 46, float %259, float %268, float %283)  ; FMad(a,b,c)
  %285 = call float @dx.op.tertiary.f32(i32 46, float %248, float %271, float %284)  ; FMad(a,b,c)
  %286 = fadd fast float %285, %274
  %287 = add i32 %224, 16
  %288 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7, i32 %287, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %289 = extractvalue %dx.types.ResRet.i32 %288, 0
  %290 = extractvalue %dx.types.ResRet.i32 %288, 1
  %291 = extractvalue %dx.types.ResRet.i32 %288, 3
  %292 = and i32 %289, 65535
  %293 = call float @dx.op.legacyF16ToF32(i32 131, i32 %292)  ; LegacyF16ToF32(value)
  %294 = lshr i32 %289, 16
  %295 = call float @dx.op.legacyF16ToF32(i32 131, i32 %294)  ; LegacyF16ToF32(value)
  %296 = bitcast i32 %290 to float
  %297 = and i32 %291, 1023
  %298 = uitofp i32 %297 to float
  %299 = lshr i32 %291, 10
  %300 = and i32 %299, 1023
  %301 = uitofp i32 %300 to float
  %302 = lshr i32 %291, 20
  %303 = uitofp i32 %302 to float
  %304 = fadd fast float %298, -5.120000e+02
  %305 = fadd fast float %301, -5.120000e+02
  %306 = fadd fast float %303, -5.120000e+02
  %307 = fsub fast float %296, %245
  %308 = fdiv fast float %307, %247
  %309 = fmul fast float %250, %308
  %310 = fsub fast float %293, %309
  %311 = fdiv fast float %310, %253
  %312 = fmul fast float %255, %308
  %313 = fsub fast float %295, %312
  %314 = fdiv fast float %313, %258
  %315 = fmul fast float %261, %311
  %316 = call float @dx.op.tertiary.f32(i32 46, float %314, float %266, float %315)  ; FMad(a,b,c)
  %317 = call float @dx.op.tertiary.f32(i32 46, float %308, float %269, float %316)  ; FMad(a,b,c)
  %318 = fadd fast float %317, %272
  %319 = fmul fast float %263, %311
  %320 = call float @dx.op.tertiary.f32(i32 46, float %314, float %267, float %319)  ; FMad(a,b,c)
  %321 = call float @dx.op.tertiary.f32(i32 46, float %308, float %270, float %320)  ; FMad(a,b,c)
  %322 = fadd fast float %321, %273
  %323 = fmul fast float %265, %311
  %324 = call float @dx.op.tertiary.f32(i32 46, float %314, float %268, float %323)  ; FMad(a,b,c)
  %325 = call float @dx.op.tertiary.f32(i32 46, float %308, float %271, float %324)  ; FMad(a,b,c)
  %326 = fadd fast float %325, %274
  %327 = add i32 %224, 32
  %328 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7, i32 %327, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %329 = extractvalue %dx.types.ResRet.i32 %328, 0
  %330 = extractvalue %dx.types.ResRet.i32 %328, 1
  %331 = extractvalue %dx.types.ResRet.i32 %328, 3
  %332 = and i32 %329, 65535
  %333 = call float @dx.op.legacyF16ToF32(i32 131, i32 %332)  ; LegacyF16ToF32(value)
  %334 = lshr i32 %329, 16
  %335 = call float @dx.op.legacyF16ToF32(i32 131, i32 %334)  ; LegacyF16ToF32(value)
  %336 = bitcast i32 %330 to float
  %337 = and i32 %331, 1023
  %338 = uitofp i32 %337 to float
  %339 = lshr i32 %331, 10
  %340 = and i32 %339, 1023
  %341 = uitofp i32 %340 to float
  %342 = lshr i32 %331, 20
  %343 = uitofp i32 %342 to float
  %344 = fadd fast float %338, -5.120000e+02
  %345 = fadd fast float %341, -5.120000e+02
  %346 = fadd fast float %343, -5.120000e+02
  %347 = fsub fast float %336, %245
  %348 = fdiv fast float %347, %247
  %349 = fmul fast float %250, %348
  %350 = fsub fast float %333, %349
  %351 = fdiv fast float %350, %253
  %352 = fmul fast float %255, %348
  %353 = fsub fast float %335, %352
  %354 = fdiv fast float %353, %258
  %355 = fmul fast float %261, %351
  %356 = call float @dx.op.tertiary.f32(i32 46, float %354, float %266, float %355)  ; FMad(a,b,c)
  %357 = call float @dx.op.tertiary.f32(i32 46, float %348, float %269, float %356)  ; FMad(a,b,c)
  %358 = fadd fast float %357, %272
  %359 = fmul fast float %263, %351
  %360 = call float @dx.op.tertiary.f32(i32 46, float %354, float %267, float %359)  ; FMad(a,b,c)
  %361 = call float @dx.op.tertiary.f32(i32 46, float %348, float %270, float %360)  ; FMad(a,b,c)
  %362 = fadd fast float %361, %273
  %363 = fmul fast float %265, %351
  %364 = call float @dx.op.tertiary.f32(i32 46, float %354, float %268, float %363)  ; FMad(a,b,c)
  %365 = call float @dx.op.tertiary.f32(i32 46, float %348, float %271, float %364)  ; FMad(a,b,c)
  %366 = fadd fast float %365, %274
  %367 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %368 = extractvalue %dx.types.CBufRet.f32 %367, 2
  %369 = extractvalue %dx.types.CBufRet.f32 %367, 3
  %370 = fmul fast float %127, %368
  %371 = fmul fast float %129, %369
  %372 = fadd fast float %370, -1.000000e+00
  %373 = fsub fast float 1.000000e+00, %371
  %374 = fdiv fast float 1.000000e+00, %233
  %375 = fdiv fast float 1.000000e+00, %296
  %376 = fdiv fast float 1.000000e+00, %336
  %377 = fmul fast float %374, %230
  %378 = fmul fast float %374, %232
  %379 = fmul fast float %375, %293
  %380 = fmul fast float %375, %295
  %381 = fmul fast float %376, %333
  %382 = fmul fast float %376, %335
  %383 = fsub fast float %381, %379
  %384 = fsub fast float %382, %380
  %385 = fsub fast float %377, %379
  %386 = fsub fast float %378, %380
  %387 = fmul fast float %383, %386
  %388 = fmul fast float %384, %385
  %389 = fsub fast float %387, %388
  %390 = fdiv fast float 1.000000e+00, %389
  %391 = fsub fast float %380, %382
  %392 = fsub fast float %382, %378
  %393 = fmul fast float %390, %374
  %394 = fmul fast float %393, %391
  %395 = fmul fast float %390, %375
  %396 = fmul fast float %395, %392
  %397 = fmul fast float %390, %376
  %398 = fmul fast float %397, %386
  %399 = fsub fast float %377, %381
  %400 = fsub fast float %379, %377
  %401 = fmul fast float %393, %383
  %402 = fmul fast float %395, %399
  %403 = fmul fast float %397, %400
  %404 = call float @dx.op.dot3.f32(i32 55, float %394, float %396, float %398, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %405 = call float @dx.op.dot3.f32(i32 55, float %401, float %402, float %403, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %406 = fsub fast float %372, %377
  %407 = fsub fast float %373, %378
  %408 = fsub fast float %372, %379
  %409 = fsub fast float %373, %380
  %410 = fsub fast float %372, %381
  %411 = fsub fast float %373, %382
  %412 = call float @dx.op.unary.f32(i32 6, float %406)  ; FAbs(value)
  %413 = call float @dx.op.unary.f32(i32 6, float %407)  ; FAbs(value)
  %414 = fadd fast float %413, %412
  %415 = call float @dx.op.unary.f32(i32 6, float %408)  ; FAbs(value)
  %416 = call float @dx.op.unary.f32(i32 6, float %409)  ; FAbs(value)
  %417 = fadd fast float %416, %415
  %418 = call float @dx.op.unary.f32(i32 6, float %410)  ; FAbs(value)
  %419 = call float @dx.op.unary.f32(i32 6, float %411)  ; FAbs(value)
  %420 = fadd fast float %419, %418
  %421 = fcmp fast olt float %414, %417
  %422 = fcmp fast olt float %414, %420
  %423 = and i1 %421, %422
  br i1 %423, label %427, label %424

; <label>:424                                     ; preds = %0
  %425 = fcmp fast olt float %417, %420
  br i1 %425, label %427, label %426

; <label>:426                                     ; preds = %424
  br label %427

; <label>:427                                     ; preds = %426, %424, %0
  %428 = phi float [ 0.000000e+00, %426 ], [ %374, %0 ], [ 0.000000e+00, %424 ]
  %429 = phi float [ 0.000000e+00, %426 ], [ 0.000000e+00, %0 ], [ %375, %424 ]
  %430 = phi float [ %376, %426 ], [ 0.000000e+00, %0 ], [ 0.000000e+00, %424 ]
  %431 = phi float [ %381, %426 ], [ %377, %0 ], [ %379, %424 ]
  %432 = phi float [ %382, %426 ], [ %378, %0 ], [ %380, %424 ]
  %433 = fsub float %373, %432
  %434 = fsub float %372, %431
  %435 = call float @dx.op.dot3.f32(i32 55, float %428, float %429, float %430, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %436 = fmul fast float %434, %404
  %437 = fadd fast float %435, %436
  %438 = fmul fast float %433, %405
  %439 = fadd fast float %437, %438
  %440 = fdiv fast float 1.000000e+00, %439
  %441 = fmul fast float %434, %394
  %442 = fadd fast float %441, %428
  %443 = fmul fast float %433, %401
  %444 = fadd fast float %442, %443
  %445 = fmul fast float %444, %440
  %446 = fmul fast float %434, %396
  %447 = fadd fast float %446, %429
  %448 = fmul fast float %433, %402
  %449 = fadd fast float %447, %448
  %450 = fmul fast float %449, %440
  %451 = fmul fast float %434, %398
  %452 = fadd fast float %451, %430
  %453 = fmul fast float %433, %403
  %454 = fadd fast float %452, %453
  %455 = fmul fast float %454, %440
  %456 = fsub fast float %317, %277
  %457 = fsub fast float %321, %281
  %458 = fsub fast float %325, %285
  %459 = fptrunc float %456 to half
  %460 = fptrunc float %457 to half
  %461 = fptrunc float %458 to half
  %462 = fsub fast float %357, %277
  %463 = fsub fast float %361, %281
  %464 = fsub fast float %365, %285
  %465 = fptrunc float %462 to half
  %466 = fptrunc float %463 to half
  %467 = fptrunc float %464 to half
  %468 = call float @dx.op.dot3.f32(i32 55, float %278, float %318, float %358, float %445, float %450, float %455)  ; Dot3(ax,ay,az,bx,by,bz)
  %469 = call float @dx.op.dot3.f32(i32 55, float %282, float %322, float %362, float %445, float %450, float %455)  ; Dot3(ax,ay,az,bx,by,bz)
  %470 = call float @dx.op.dot3.f32(i32 55, float %286, float %326, float %366, float %445, float %450, float %455)  ; Dot3(ax,ay,az,bx,by,bz)
  %471 = and i32 %191, 12288
  %472 = icmp eq i32 %471, 0
  br i1 %472, label %473, label %477

; <label>:473                                     ; preds = %427
  %474 = mul nuw nsw i32 %192, 6
  %475 = add nuw nsw i32 %474, 2
  %476 = and i32 %475, 4092
  br label %485

; <label>:477                                     ; preds = %427
  %478 = icmp eq i32 %471, 4096
  br i1 %478, label %479, label %481

; <label>:479                                     ; preds = %477
  %480 = shl nuw nsw i32 %192, 2
  br label %485

; <label>:481                                     ; preds = %477
  %482 = mul nuw nsw i32 %192, 3
  %483 = add nuw nsw i32 %482, 3
  %484 = and i32 %483, 2044
  br label %485

; <label>:485                                     ; preds = %481, %479, %473
  %486 = phi i32 [ %476, %473 ], [ %480, %479 ], [ %484, %481 ]
  %487 = fmul fast float %445, %241
  %488 = fmul fast float %445, %242
  %489 = fmul fast float %445, %243
  %490 = fmul fast float %450, %304
  %491 = fmul fast float %450, %305
  %492 = fmul fast float %450, %306
  %493 = fmul fast float %455, %344
  %494 = fmul fast float %455, %345
  %495 = fmul fast float %455, %346
  %496 = fadd fast float %493, %487
  %497 = fadd fast float %496, %490
  %498 = fmul fast float %497, 0x3F60080400000000
  %499 = fadd fast float %494, %488
  %500 = fadd fast float %499, %491
  %501 = fmul fast float %500, 0x3F60080400000000
  %502 = fadd fast float %495, %489
  %503 = fadd fast float %502, %492
  %504 = fmul fast float %503, 0x3F60080400000000
  %505 = and i32 %191, 1
  %506 = icmp ne i32 %505, 0
  %507 = shl nuw nsw i32 %192, 2
  %508 = select i1 %506, i32 4, i32 %507
  %509 = add i32 %223, %508
  %510 = add i32 %509, %486
  %511 = and i32 %191, 49152
  %512 = icmp eq i32 %511, 32768
  br i1 %512, label %513, label %556

; <label>:513                                     ; preds = %485
  %514 = add nuw nsw i32 %192, 31
  %515 = lshr i32 %514, 5
  %516 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %510, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %517 = extractvalue %dx.types.ResRet.i32 %516, 0
  %518 = extractvalue %dx.types.ResRet.i32 %516, 1
  %519 = extractvalue %dx.types.ResRet.i32 %516, 2
  %520 = extractvalue %dx.types.ResRet.i32 %516, 3
  %521 = getelementptr inbounds [4 x i32], [4 x i32]* %50, i32 0, i32 0
  store i32 %517, i32* %521, align 4
  %522 = getelementptr inbounds [4 x i32], [4 x i32]* %50, i32 0, i32 1
  store i32 %518, i32* %522, align 4
  %523 = getelementptr inbounds [4 x i32], [4 x i32]* %50, i32 0, i32 2
  store i32 %519, i32* %523, align 4
  %524 = getelementptr inbounds [4 x i32], [4 x i32]* %50, i32 0, i32 3
  store i32 %520, i32* %524, align 4
  %525 = lshr i32 %205, 5
  %526 = getelementptr [4 x i32], [4 x i32]* %50, i32 0, i32 %525
  %527 = load i32, i32* %526, align 4, !tbaa !78, !noalias !82
  %528 = and i32 %204, 31
  %529 = shl i32 1, %528
  %530 = and i32 %527, %529
  %531 = icmp ne i32 %530, 0
  %532 = fsub fast float -0.000000e+00, %445
  %533 = select i1 %531, float %532, float %445
  %534 = lshr i32 %212, 5
  %535 = getelementptr [4 x i32], [4 x i32]* %50, i32 0, i32 %534
  %536 = load i32, i32* %535, align 4, !tbaa !78, !noalias !82
  %537 = and i32 %211, 31
  %538 = shl i32 1, %537
  %539 = and i32 %536, %538
  %540 = icmp ne i32 %539, 0
  %541 = fsub fast float -0.000000e+00, %450
  %542 = select i1 %540, float %541, float %450
  %543 = fadd fast float %542, %533
  %544 = lshr i32 %219, 5
  %545 = getelementptr [4 x i32], [4 x i32]* %50, i32 0, i32 %544
  %546 = load i32, i32* %545, align 4, !tbaa !78, !noalias !82
  %547 = and i32 %218, 31
  %548 = shl i32 1, %547
  %549 = and i32 %546, %548
  %550 = icmp ne i32 %549, 0
  %551 = fsub fast float -0.000000e+00, %455
  %552 = select i1 %550, float %551, float %455
  %553 = fadd fast float %543, %552
  %554 = shl nuw nsw i32 %515, 2
  %555 = add i32 %510, %554
  br label %559

; <label>:556                                     ; preds = %485
  %557 = icmp ne i32 %511, 0
  %558 = select i1 %557, float -1.000000e+00, float 1.000000e+00
  br label %559

; <label>:559                                     ; preds = %556, %513
  %560 = phi i32 [ %555, %513 ], [ %510, %556 ]
  %561 = phi float [ %553, %513 ], [ %558, %556 ]
  %562 = fpext half %459 to float
  %563 = fpext half %460 to float
  %564 = fpext half %461 to float
  %565 = and i32 %191, 2
  %566 = icmp eq i32 %565, 0
  br i1 %566, label %575, label %567

; <label>:567                                     ; preds = %559
  %568 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %560, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %569 = extractvalue %dx.types.ResRet.i32 %568, 0
  %570 = and i32 %569, 65535
  %571 = call float @dx.op.legacyF16ToF32(i32 131, i32 %570)  ; LegacyF16ToF32(value)
  %572 = lshr i32 %569, 16
  %573 = call float @dx.op.legacyF16ToF32(i32 131, i32 %572)  ; LegacyF16ToF32(value)
  %574 = add i32 %560, 4
  br label %643

; <label>:575                                     ; preds = %559
  %576 = shl nuw nsw i32 %205, 2
  %577 = add i32 %560, %576
  %578 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %577, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %579 = extractvalue %dx.types.ResRet.i32 %578, 0
  %580 = and i32 %579, 65535
  %581 = call float @dx.op.legacyF16ToF32(i32 131, i32 %580)  ; LegacyF16ToF32(value)
  %582 = lshr i32 %579, 16
  %583 = call float @dx.op.legacyF16ToF32(i32 131, i32 %582)  ; LegacyF16ToF32(value)
  %584 = shl nuw nsw i32 %212, 2
  %585 = add i32 %560, %584
  %586 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %585, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %587 = extractvalue %dx.types.ResRet.i32 %586, 0
  %588 = and i32 %587, 65535
  %589 = call float @dx.op.legacyF16ToF32(i32 131, i32 %588)  ; LegacyF16ToF32(value)
  %590 = lshr i32 %587, 16
  %591 = call float @dx.op.legacyF16ToF32(i32 131, i32 %590)  ; LegacyF16ToF32(value)
  %592 = shl nuw nsw i32 %219, 2
  %593 = add i32 %560, %592
  %594 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %593, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %595 = extractvalue %dx.types.ResRet.i32 %594, 0
  %596 = and i32 %595, 65535
  %597 = call float @dx.op.legacyF16ToF32(i32 131, i32 %596)  ; LegacyF16ToF32(value)
  %598 = lshr i32 %595, 16
  %599 = call float @dx.op.legacyF16ToF32(i32 131, i32 %598)  ; LegacyF16ToF32(value)
  %600 = fsub fast float %589, %581
  %601 = fsub fast float %597, %581
  %602 = fsub fast float %591, %583
  %603 = fsub fast float %599, %583
  %604 = fmul fast float %603, %600
  %605 = fmul fast float %601, %602
  %606 = fsub fast float %604, %605
  %607 = fdiv fast float 1.000000e+00, %606
  %608 = fmul fast float %603, %607
  %609 = fmul fast float %602, %607
  %610 = fsub fast float -0.000000e+00, %609
  %611 = call float @dx.op.unary.f32(i32 6, float %610)  ; FAbs(value)
  %612 = call float @dx.op.unary.f32(i32 6, float %608)  ; FAbs(value)
  %613 = call float @dx.op.binary.f32(i32 35, float %612, float %611)  ; FMax(a,b)
  %614 = fcmp fast ogt float %613, 0x3F50624DE0000000
  br i1 %614, label %615, label %628

; <label>:615                                     ; preds = %575
  %616 = fpext half %465 to float
  %617 = fpext half %466 to float
  %618 = fpext half %467 to float
  %619 = fmul fast float %616, %610
  %620 = fmul fast float %617, %610
  %621 = fmul fast float %618, %610
  %622 = fmul fast float %608, %562
  %623 = fmul fast float %608, %563
  %624 = fmul fast float %608, %564
  %625 = fadd fast float %622, %619
  %626 = fadd fast float %623, %620
  %627 = fadd fast float %624, %621
  br label %628

; <label>:628                                     ; preds = %615, %575
  %629 = phi float [ %625, %615 ], [ %562, %575 ]
  %630 = phi float [ %626, %615 ], [ %563, %575 ]
  %631 = phi float [ %627, %615 ], [ %564, %575 ]
  %632 = fmul fast float %581, %445
  %633 = fmul fast float %583, %445
  %634 = fmul fast float %589, %450
  %635 = fmul fast float %591, %450
  %636 = fadd fast float %634, %632
  %637 = fadd fast float %635, %633
  %638 = fmul fast float %597, %455
  %639 = fmul fast float %599, %455
  %640 = fadd fast float %636, %638
  %641 = fadd fast float %637, %639
  %642 = add i32 %560, %507
  br label %643

; <label>:643                                     ; preds = %628, %567
  %644 = phi i32 [ %574, %567 ], [ %642, %628 ]
  %645 = phi float [ %562, %567 ], [ %629, %628 ]
  %646 = phi float [ %563, %567 ], [ %630, %628 ]
  %647 = phi float [ %564, %567 ], [ %631, %628 ]
  %648 = phi float [ %571, %567 ], [ %640, %628 ]
  %649 = phi float [ %573, %567 ], [ %641, %628 ]
  %650 = and i32 %191, 512
  %651 = icmp eq i32 %650, 0
  br i1 %651, label %697, label %652

; <label>:652                                     ; preds = %643
  %653 = and i32 %191, 4
  %654 = icmp eq i32 %653, 0
  br i1 %654, label %662, label %655

; <label>:655                                     ; preds = %652
  %656 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %644, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %657 = extractvalue %dx.types.ResRet.i32 %656, 0
  %658 = and i32 %657, 65535
  %659 = call float @dx.op.legacyF16ToF32(i32 131, i32 %658)  ; LegacyF16ToF32(value)
  %660 = lshr i32 %657, 16
  %661 = call float @dx.op.legacyF16ToF32(i32 131, i32 %660)  ; LegacyF16ToF32(value)
  br label %697

; <label>:662                                     ; preds = %652
  %663 = shl nuw nsw i32 %205, 2
  %664 = add i32 %644, %663
  %665 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %664, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %666 = extractvalue %dx.types.ResRet.i32 %665, 0
  %667 = and i32 %666, 65535
  %668 = call float @dx.op.legacyF16ToF32(i32 131, i32 %667)  ; LegacyF16ToF32(value)
  %669 = lshr i32 %666, 16
  %670 = call float @dx.op.legacyF16ToF32(i32 131, i32 %669)  ; LegacyF16ToF32(value)
  %671 = shl nuw nsw i32 %212, 2
  %672 = add i32 %644, %671
  %673 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %672, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %674 = extractvalue %dx.types.ResRet.i32 %673, 0
  %675 = and i32 %674, 65535
  %676 = call float @dx.op.legacyF16ToF32(i32 131, i32 %675)  ; LegacyF16ToF32(value)
  %677 = lshr i32 %674, 16
  %678 = call float @dx.op.legacyF16ToF32(i32 131, i32 %677)  ; LegacyF16ToF32(value)
  %679 = shl nuw nsw i32 %219, 2
  %680 = add i32 %644, %679
  %681 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %106, i32 %680, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %682 = extractvalue %dx.types.ResRet.i32 %681, 0
  %683 = and i32 %682, 65535
  %684 = call float @dx.op.legacyF16ToF32(i32 131, i32 %683)  ; LegacyF16ToF32(value)
  %685 = lshr i32 %682, 16
  %686 = call float @dx.op.legacyF16ToF32(i32 131, i32 %685)  ; LegacyF16ToF32(value)
  %687 = fmul fast float %668, %445
  %688 = fmul fast float %670, %445
  %689 = fmul fast float %676, %450
  %690 = fmul fast float %678, %450
  %691 = fadd fast float %689, %687
  %692 = fadd fast float %690, %688
  %693 = fmul fast float %684, %455
  %694 = fmul fast float %686, %455
  %695 = fadd fast float %691, %693
  %696 = fadd fast float %692, %694
  br label %697

; <label>:697                                     ; preds = %662, %655, %643
  %698 = phi float [ %659, %655 ], [ %695, %662 ], [ %648, %643 ]
  %699 = phi float [ %661, %655 ], [ %696, %662 ], [ %649, %643 ]
  %700 = call float @dx.op.dot3.f32(i32 55, float %498, float %501, float %504, float %498, float %501, float %504)  ; Dot3(ax,ay,az,bx,by,bz)
  %701 = call float @dx.op.unary.f32(i32 25, float %700)  ; Rsqrt(value)
  %702 = fmul fast float %701, %498
  %703 = fmul fast float %701, %501
  %704 = fmul fast float %701, %504
  %705 = call float @dx.op.dot3.f32(i32 55, float %645, float %646, float %647, float %645, float %646, float %647)  ; Dot3(ax,ay,az,bx,by,bz)
  %706 = call float @dx.op.unary.f32(i32 25, float %705)  ; Rsqrt(value)
  %707 = fmul fast float %706, %645
  %708 = fmul fast float %706, %646
  %709 = fmul fast float %706, %647
  %710 = fmul fast float %709, %703
  %711 = fmul fast float %708, %704
  %712 = fsub fast float %710, %711
  %713 = fmul fast float %707, %704
  %714 = fmul fast float %709, %702
  %715 = fsub fast float %713, %714
  %716 = fmul fast float %708, %702
  %717 = fmul fast float %707, %703
  %718 = fsub fast float %716, %717
  %719 = fcmp fast olt float %561, 0.000000e+00
  %720 = fsub fast float -0.000000e+00, %712
  %721 = fsub fast float -0.000000e+00, %715
  %722 = fsub fast float -0.000000e+00, %718
  %723 = select i1 %719, float %720, float %712
  %724 = select i1 %719, float %721, float %715
  %725 = select i1 %719, float %722, float %718
  %726 = fmul fast float %464, %457
  %727 = fmul fast float %463, %458
  %728 = fsub fast float %726, %727
  %729 = fmul fast float %462, %458
  %730 = fmul fast float %464, %456
  %731 = fsub fast float %729, %730
  %732 = fmul fast float %463, %456
  %733 = fmul fast float %462, %457
  %734 = fsub fast float %732, %733
  %735 = call float @dx.op.dot3.f32(i32 55, float %728, float %731, float %734, float %728, float %731, float %734)  ; Dot3(ax,ay,az,bx,by,bz)
  %736 = call float @dx.op.unary.f32(i32 25, float %735)  ; Rsqrt(value)
  %737 = fmul fast float %736, %728
  %738 = fmul fast float %736, %731
  %739 = fmul fast float %736, %734
  %740 = call float @dx.op.dot3.f32(i32 55, float %737, float %738, float %739, float %184, float %185, float %186)  ; Dot3(ax,ay,az,bx,by,bz)
  %741 = fcmp fast ogt float %740, 0.000000e+00
  %742 = select i1 %741, float -1.000000e+00, float 1.000000e+00
  %743 = fmul fast float %742, %702
  %744 = fmul fast float %742, %703
  %745 = fmul fast float %742, %704
  %746 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %747 = extractvalue %dx.types.CBufRet.f32 %746, 3
  %748 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %749 = extractvalue %dx.types.CBufRet.f32 %748, 3
  %750 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %751 = extractvalue %dx.types.CBufRet.f32 %750, 3
  %752 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %753 = extractvalue %dx.types.CBufRet.f32 %752, 3
  %754 = fmul fast float %747, %468
  %755 = call float @dx.op.tertiary.f32(i32 46, float %469, float %749, float %754)  ; FMad(a,b,c)
  %756 = call float @dx.op.tertiary.f32(i32 46, float %470, float %751, float %755)  ; FMad(a,b,c)
  %757 = fadd fast float %756, %753
  %758 = fptoui float %48 to i32
  %759 = fptoui float %49 to i32
  %760 = and i32 %758, 15
  %761 = shl i32 %759, 4
  %762 = or i32 %761, %760
  %763 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %46, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %764 = extractvalue %dx.types.CBufRet.i32 %763, 1
  %765 = add i32 %764, %762
  %766 = lshr i32 %122, 4
  %767 = add nuw nsw i32 %766, 89
  %768 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %767, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %769 = extractvalue %dx.types.ResRet.i32 %768, 0
  %770 = icmp eq i32 %769, 1073415
  %771 = select i1 %770, i32 %122, i32 -1
  %772 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %771, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %773 = icmp eq i32 %771, -1
  %774 = select i1 %773, i32 %772, i32 %771
  %775 = icmp eq i32 %774, -1
  br i1 %775, label %776, label %777

; <label>:776                                     ; preds = %697
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %8527

; <label>:777                                     ; preds = %697
  %778 = shl i32 %765, 24
  %779 = lshr i32 %774, 4
  %780 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %779, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %781 = extractvalue %dx.types.ResRet.i32 %780, 0
  %782 = extractvalue %dx.types.ResRet.i32 %780, 1
  %783 = extractvalue %dx.types.ResRet.i32 %780, 2
  %784 = add nuw nsw i32 %779, 1
  %785 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %784, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %786 = extractvalue %dx.types.ResRet.i32 %785, 0
  %787 = extractvalue %dx.types.ResRet.i32 %785, 1
  %788 = extractvalue %dx.types.ResRet.i32 %785, 2
  %789 = add nuw nsw i32 %779, 2
  %790 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %789, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %791 = extractvalue %dx.types.ResRet.i32 %790, 0
  %792 = extractvalue %dx.types.ResRet.i32 %790, 1
  %793 = extractvalue %dx.types.ResRet.i32 %790, 2
  %794 = add nuw nsw i32 %779, 3
  %795 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %794, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %796 = extractvalue %dx.types.ResRet.i32 %795, 0
  %797 = extractvalue %dx.types.ResRet.i32 %795, 1
  %798 = extractvalue %dx.types.ResRet.i32 %795, 2
  %799 = extractvalue %dx.types.ResRet.i32 %795, 3
  %800 = add nuw nsw i32 %779, 4
  %801 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %800, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %802 = extractvalue %dx.types.ResRet.i32 %801, 0
  %803 = extractvalue %dx.types.ResRet.i32 %801, 1
  %804 = extractvalue %dx.types.ResRet.i32 %801, 2
  %805 = extractvalue %dx.types.ResRet.i32 %801, 3
  %806 = add nuw nsw i32 %779, 5
  %807 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %806, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %808 = extractvalue %dx.types.ResRet.i32 %807, 0
  %809 = extractvalue %dx.types.ResRet.i32 %807, 1
  %810 = extractvalue %dx.types.ResRet.i32 %807, 2
  %811 = add nuw nsw i32 %779, 7
  %812 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %811, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %813 = extractvalue %dx.types.ResRet.i32 %812, 0
  %814 = extractvalue %dx.types.ResRet.i32 %812, 1
  %815 = extractvalue %dx.types.ResRet.i32 %812, 2
  %816 = add nuw nsw i32 %779, 9
  %817 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %816, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %818 = extractvalue %dx.types.ResRet.i32 %817, 0
  %819 = extractvalue %dx.types.ResRet.i32 %817, 1
  %820 = extractvalue %dx.types.ResRet.i32 %817, 2
  %821 = extractvalue %dx.types.ResRet.i32 %817, 3
  %822 = add nuw nsw i32 %779, 10
  %823 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %822, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %824 = extractvalue %dx.types.ResRet.i32 %823, 0
  %825 = extractvalue %dx.types.ResRet.i32 %823, 1
  %826 = extractvalue %dx.types.ResRet.i32 %823, 2
  %827 = extractvalue %dx.types.ResRet.i32 %823, 3
  %828 = add nuw nsw i32 %779, 11
  %829 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %828, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %830 = extractvalue %dx.types.ResRet.i32 %829, 0
  %831 = extractvalue %dx.types.ResRet.i32 %829, 1
  %832 = extractvalue %dx.types.ResRet.i32 %829, 2
  %833 = extractvalue %dx.types.ResRet.i32 %829, 3
  %834 = add nuw nsw i32 %779, 12
  %835 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %834, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %836 = extractvalue %dx.types.ResRet.i32 %835, 0
  %837 = extractvalue %dx.types.ResRet.i32 %835, 1
  %838 = extractvalue %dx.types.ResRet.i32 %835, 2
  %839 = extractvalue %dx.types.ResRet.i32 %835, 3
  %840 = add nuw nsw i32 %779, 13
  %841 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %840, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %842 = extractvalue %dx.types.ResRet.i32 %841, 0
  %843 = extractvalue %dx.types.ResRet.i32 %841, 1
  %844 = extractvalue %dx.types.ResRet.i32 %841, 2
  %845 = extractvalue %dx.types.ResRet.i32 %841, 3
  %846 = add nuw nsw i32 %779, 14
  %847 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %846, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %848 = extractvalue %dx.types.ResRet.i32 %847, 0
  %849 = extractvalue %dx.types.ResRet.i32 %847, 1
  %850 = extractvalue %dx.types.ResRet.i32 %847, 2
  %851 = extractvalue %dx.types.ResRet.i32 %847, 3
  %852 = add nuw nsw i32 %779, 15
  %853 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %852, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %854 = extractvalue %dx.types.ResRet.i32 %853, 0
  %855 = extractvalue %dx.types.ResRet.i32 %853, 1
  %856 = extractvalue %dx.types.ResRet.i32 %853, 2
  %857 = extractvalue %dx.types.ResRet.i32 %853, 3
  %858 = add nuw nsw i32 %779, 16
  %859 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %858, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %860 = extractvalue %dx.types.ResRet.i32 %859, 0
  %861 = extractvalue %dx.types.ResRet.i32 %859, 1
  %862 = extractvalue %dx.types.ResRet.i32 %859, 2
  %863 = extractvalue %dx.types.ResRet.i32 %859, 3
  %864 = add nuw nsw i32 %779, 17
  %865 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %864, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %866 = extractvalue %dx.types.ResRet.i32 %865, 0
  %867 = extractvalue %dx.types.ResRet.i32 %865, 1
  %868 = extractvalue %dx.types.ResRet.i32 %865, 2
  %869 = extractvalue %dx.types.ResRet.i32 %865, 3
  %870 = add nuw nsw i32 %779, 18
  %871 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %870, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %872 = extractvalue %dx.types.ResRet.i32 %871, 0
  %873 = extractvalue %dx.types.ResRet.i32 %871, 1
  %874 = extractvalue %dx.types.ResRet.i32 %871, 2
  %875 = add nuw nsw i32 %779, 19
  %876 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %875, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %877 = extractvalue %dx.types.ResRet.i32 %876, 0
  %878 = extractvalue %dx.types.ResRet.i32 %876, 1
  %879 = extractvalue %dx.types.ResRet.i32 %876, 2
  %880 = add nuw nsw i32 %779, 20
  %881 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %880, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %882 = extractvalue %dx.types.ResRet.i32 %881, 0
  %883 = extractvalue %dx.types.ResRet.i32 %881, 1
  %884 = extractvalue %dx.types.ResRet.i32 %881, 2
  %885 = extractvalue %dx.types.ResRet.i32 %881, 3
  %886 = add nuw nsw i32 %779, 21
  %887 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %886, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %888 = extractvalue %dx.types.ResRet.i32 %887, 0
  %889 = extractvalue %dx.types.ResRet.i32 %887, 1
  %890 = extractvalue %dx.types.ResRet.i32 %887, 2
  %891 = extractvalue %dx.types.ResRet.i32 %887, 3
  %892 = add nuw nsw i32 %779, 22
  %893 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %892, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %894 = extractvalue %dx.types.ResRet.i32 %893, 0
  %895 = extractvalue %dx.types.ResRet.i32 %893, 3
  %896 = add nuw nsw i32 %779, 23
  %897 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %896, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %898 = extractvalue %dx.types.ResRet.i32 %897, 2
  %899 = add nuw nsw i32 %779, 24
  %900 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %899, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %901 = extractvalue %dx.types.ResRet.i32 %900, 1
  %902 = add nuw nsw i32 %779, 25
  %903 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %902, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %904 = extractvalue %dx.types.ResRet.i32 %903, 0
  %905 = extractvalue %dx.types.ResRet.i32 %903, 1
  %906 = extractvalue %dx.types.ResRet.i32 %903, 2
  %907 = extractvalue %dx.types.ResRet.i32 %903, 3
  %908 = add nuw nsw i32 %779, 26
  %909 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %908, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %910 = extractvalue %dx.types.ResRet.i32 %909, 0
  %911 = extractvalue %dx.types.ResRet.i32 %909, 1
  %912 = extractvalue %dx.types.ResRet.i32 %909, 2
  %913 = extractvalue %dx.types.ResRet.i32 %909, 3
  %914 = add nuw nsw i32 %779, 27
  %915 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %914, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %916 = extractvalue %dx.types.ResRet.i32 %915, 0
  %917 = extractvalue %dx.types.ResRet.i32 %915, 1
  %918 = extractvalue %dx.types.ResRet.i32 %915, 2
  %919 = extractvalue %dx.types.ResRet.i32 %915, 3
  %920 = add nuw nsw i32 %779, 28
  %921 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %920, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %922 = extractvalue %dx.types.ResRet.i32 %921, 0
  %923 = extractvalue %dx.types.ResRet.i32 %921, 1
  %924 = extractvalue %dx.types.ResRet.i32 %921, 2
  %925 = extractvalue %dx.types.ResRet.i32 %921, 3
  %926 = add nuw nsw i32 %779, 29
  %927 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %926, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %928 = extractvalue %dx.types.ResRet.i32 %927, 0
  %929 = extractvalue %dx.types.ResRet.i32 %927, 1
  %930 = extractvalue %dx.types.ResRet.i32 %927, 2
  %931 = extractvalue %dx.types.ResRet.i32 %927, 3
  %932 = add nuw nsw i32 %779, 30
  %933 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %932, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %934 = extractvalue %dx.types.ResRet.i32 %933, 0
  %935 = extractvalue %dx.types.ResRet.i32 %933, 1
  %936 = extractvalue %dx.types.ResRet.i32 %933, 2
  %937 = extractvalue %dx.types.ResRet.i32 %933, 3
  %938 = add nuw nsw i32 %779, 31
  %939 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %938, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %940 = extractvalue %dx.types.ResRet.i32 %939, 0
  %941 = extractvalue %dx.types.ResRet.i32 %939, 1
  %942 = extractvalue %dx.types.ResRet.i32 %939, 2
  %943 = extractvalue %dx.types.ResRet.i32 %939, 3
  %944 = add nuw nsw i32 %779, 32
  %945 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %944, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %946 = extractvalue %dx.types.ResRet.i32 %945, 0
  %947 = extractvalue %dx.types.ResRet.i32 %945, 1
  %948 = extractvalue %dx.types.ResRet.i32 %945, 2
  %949 = extractvalue %dx.types.ResRet.i32 %945, 3
  %950 = add nuw nsw i32 %779, 33
  %951 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %950, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %952 = extractvalue %dx.types.ResRet.i32 %951, 0
  %953 = extractvalue %dx.types.ResRet.i32 %951, 1
  %954 = extractvalue %dx.types.ResRet.i32 %951, 2
  %955 = extractvalue %dx.types.ResRet.i32 %951, 3
  %956 = add nuw nsw i32 %779, 34
  %957 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %956, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %958 = extractvalue %dx.types.ResRet.i32 %957, 2
  %959 = extractvalue %dx.types.ResRet.i32 %957, 3
  %960 = add nuw nsw i32 %779, 35
  %961 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %960, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %962 = extractvalue %dx.types.ResRet.i32 %961, 0
  %963 = extractvalue %dx.types.ResRet.i32 %961, 2
  %964 = extractvalue %dx.types.ResRet.i32 %961, 3
  %965 = add nuw nsw i32 %779, 36
  %966 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %965, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %967 = extractvalue %dx.types.ResRet.i32 %966, 0
  %968 = extractvalue %dx.types.ResRet.i32 %966, 1
  %969 = extractvalue %dx.types.ResRet.i32 %966, 2
  %970 = extractvalue %dx.types.ResRet.i32 %966, 3
  %971 = add nuw nsw i32 %779, 37
  %972 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %971, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %973 = extractvalue %dx.types.ResRet.i32 %972, 0
  %974 = extractvalue %dx.types.ResRet.i32 %972, 1
  %975 = extractvalue %dx.types.ResRet.i32 %972, 2
  %976 = extractvalue %dx.types.ResRet.i32 %972, 3
  %977 = add nuw nsw i32 %779, 38
  %978 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %977, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %979 = extractvalue %dx.types.ResRet.i32 %978, 0
  %980 = extractvalue %dx.types.ResRet.i32 %978, 1
  %981 = extractvalue %dx.types.ResRet.i32 %978, 3
  %982 = add nuw nsw i32 %779, 39
  %983 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %982, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %984 = extractvalue %dx.types.ResRet.i32 %983, 0
  %985 = extractvalue %dx.types.ResRet.i32 %983, 1
  %986 = extractvalue %dx.types.ResRet.i32 %983, 2
  %987 = extractvalue %dx.types.ResRet.i32 %983, 3
  %988 = add nuw nsw i32 %779, 40
  %989 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %988, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %990 = extractvalue %dx.types.ResRet.i32 %989, 0
  %991 = extractvalue %dx.types.ResRet.i32 %989, 1
  %992 = extractvalue %dx.types.ResRet.i32 %989, 2
  %993 = extractvalue %dx.types.ResRet.i32 %989, 3
  %994 = add nuw nsw i32 %779, 41
  %995 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %994, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %996 = extractvalue %dx.types.ResRet.i32 %995, 0
  %997 = extractvalue %dx.types.ResRet.i32 %995, 1
  %998 = extractvalue %dx.types.ResRet.i32 %995, 2
  %999 = extractvalue %dx.types.ResRet.i32 %995, 3
  %1000 = add nuw nsw i32 %779, 42
  %1001 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1000, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1002 = extractvalue %dx.types.ResRet.i32 %1001, 0
  %1003 = extractvalue %dx.types.ResRet.i32 %1001, 1
  %1004 = extractvalue %dx.types.ResRet.i32 %1001, 2
  %1005 = extractvalue %dx.types.ResRet.i32 %1001, 3
  %1006 = add nuw nsw i32 %779, 43
  %1007 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1006, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1008 = extractvalue %dx.types.ResRet.i32 %1007, 0
  %1009 = extractvalue %dx.types.ResRet.i32 %1007, 1
  %1010 = extractvalue %dx.types.ResRet.i32 %1007, 2
  %1011 = extractvalue %dx.types.ResRet.i32 %1007, 3
  %1012 = add nuw nsw i32 %779, 44
  %1013 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1012, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1014 = extractvalue %dx.types.ResRet.i32 %1013, 0
  %1015 = extractvalue %dx.types.ResRet.i32 %1013, 1
  %1016 = extractvalue %dx.types.ResRet.i32 %1013, 2
  %1017 = extractvalue %dx.types.ResRet.i32 %1013, 3
  %1018 = add nuw nsw i32 %779, 45
  %1019 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1018, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1020 = extractvalue %dx.types.ResRet.i32 %1019, 0
  %1021 = extractvalue %dx.types.ResRet.i32 %1019, 1
  %1022 = extractvalue %dx.types.ResRet.i32 %1019, 2
  %1023 = extractvalue %dx.types.ResRet.i32 %1019, 3
  %1024 = add nuw nsw i32 %779, 46
  %1025 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1024, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1026 = extractvalue %dx.types.ResRet.i32 %1025, 0
  %1027 = extractvalue %dx.types.ResRet.i32 %1025, 1
  %1028 = extractvalue %dx.types.ResRet.i32 %1025, 2
  %1029 = extractvalue %dx.types.ResRet.i32 %1025, 3
  %1030 = add nuw nsw i32 %779, 47
  %1031 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1030, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1032 = extractvalue %dx.types.ResRet.i32 %1031, 0
  %1033 = extractvalue %dx.types.ResRet.i32 %1031, 1
  %1034 = extractvalue %dx.types.ResRet.i32 %1031, 2
  %1035 = extractvalue %dx.types.ResRet.i32 %1031, 3
  %1036 = add nuw nsw i32 %779, 48
  %1037 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1036, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1038 = extractvalue %dx.types.ResRet.i32 %1037, 0
  %1039 = extractvalue %dx.types.ResRet.i32 %1037, 1
  %1040 = extractvalue %dx.types.ResRet.i32 %1037, 2
  %1041 = extractvalue %dx.types.ResRet.i32 %1037, 3
  %1042 = add nuw nsw i32 %779, 49
  %1043 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1042, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1044 = extractvalue %dx.types.ResRet.i32 %1043, 0
  %1045 = extractvalue %dx.types.ResRet.i32 %1043, 1
  %1046 = extractvalue %dx.types.ResRet.i32 %1043, 2
  %1047 = extractvalue %dx.types.ResRet.i32 %1043, 3
  %1048 = add nuw nsw i32 %779, 50
  %1049 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1048, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1050 = extractvalue %dx.types.ResRet.i32 %1049, 0
  %1051 = extractvalue %dx.types.ResRet.i32 %1049, 1
  %1052 = extractvalue %dx.types.ResRet.i32 %1049, 2
  %1053 = extractvalue %dx.types.ResRet.i32 %1049, 3
  %1054 = add nuw nsw i32 %779, 51
  %1055 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1054, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1056 = extractvalue %dx.types.ResRet.i32 %1055, 0
  %1057 = extractvalue %dx.types.ResRet.i32 %1055, 1
  %1058 = extractvalue %dx.types.ResRet.i32 %1055, 2
  %1059 = extractvalue %dx.types.ResRet.i32 %1055, 3
  %1060 = add nuw nsw i32 %779, 52
  %1061 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1060, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1062 = extractvalue %dx.types.ResRet.i32 %1061, 0
  %1063 = extractvalue %dx.types.ResRet.i32 %1061, 1
  %1064 = extractvalue %dx.types.ResRet.i32 %1061, 2
  %1065 = extractvalue %dx.types.ResRet.i32 %1061, 3
  %1066 = add nuw nsw i32 %779, 53
  %1067 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1066, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1068 = extractvalue %dx.types.ResRet.i32 %1067, 0
  %1069 = extractvalue %dx.types.ResRet.i32 %1067, 1
  %1070 = extractvalue %dx.types.ResRet.i32 %1067, 2
  %1071 = extractvalue %dx.types.ResRet.i32 %1067, 3
  %1072 = add nuw nsw i32 %779, 54
  %1073 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1072, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1074 = extractvalue %dx.types.ResRet.i32 %1073, 0
  %1075 = extractvalue %dx.types.ResRet.i32 %1073, 1
  %1076 = extractvalue %dx.types.ResRet.i32 %1073, 2
  %1077 = extractvalue %dx.types.ResRet.i32 %1073, 3
  %1078 = add nuw nsw i32 %779, 55
  %1079 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1078, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1080 = extractvalue %dx.types.ResRet.i32 %1079, 0
  %1081 = extractvalue %dx.types.ResRet.i32 %1079, 1
  %1082 = extractvalue %dx.types.ResRet.i32 %1079, 2
  %1083 = extractvalue %dx.types.ResRet.i32 %1079, 3
  %1084 = add nuw nsw i32 %779, 56
  %1085 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1084, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1086 = extractvalue %dx.types.ResRet.i32 %1085, 0
  %1087 = extractvalue %dx.types.ResRet.i32 %1085, 1
  %1088 = extractvalue %dx.types.ResRet.i32 %1085, 2
  %1089 = extractvalue %dx.types.ResRet.i32 %1085, 3
  %1090 = add nuw nsw i32 %779, 57
  %1091 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1090, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1092 = extractvalue %dx.types.ResRet.i32 %1091, 0
  %1093 = extractvalue %dx.types.ResRet.i32 %1091, 1
  %1094 = extractvalue %dx.types.ResRet.i32 %1091, 2
  %1095 = extractvalue %dx.types.ResRet.i32 %1091, 3
  %1096 = add nuw nsw i32 %779, 58
  %1097 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1096, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1098 = extractvalue %dx.types.ResRet.i32 %1097, 0
  %1099 = bitcast i32 %781 to float
  %1100 = bitcast i32 %782 to float
  %1101 = bitcast i32 %783 to float
  %1102 = bitcast i32 %786 to float
  %1103 = bitcast i32 %787 to float
  %1104 = bitcast i32 %788 to float
  %1105 = bitcast i32 %791 to float
  %1106 = bitcast i32 %792 to float
  %1107 = bitcast i32 %793 to float
  %1108 = bitcast i32 %796 to float
  %1109 = bitcast i32 %797 to float
  %1110 = bitcast i32 %798 to float
  %1111 = bitcast i32 %799 to float
  %1112 = bitcast i32 %802 to float
  %1113 = bitcast i32 %803 to float
  %1114 = bitcast i32 %804 to float
  %1115 = bitcast i32 %805 to float
  %1116 = bitcast i32 %808 to float
  %1117 = bitcast i32 %809 to float
  %1118 = bitcast i32 %810 to float
  %1119 = bitcast i32 %813 to float
  %1120 = bitcast i32 %814 to float
  %1121 = bitcast i32 %815 to float
  %1122 = bitcast i32 %818 to float
  %1123 = bitcast i32 %819 to float
  %1124 = bitcast i32 %820 to float
  %1125 = bitcast i32 %821 to float
  %1126 = bitcast i32 %824 to float
  %1127 = bitcast i32 %825 to float
  %1128 = bitcast i32 %826 to float
  %1129 = bitcast i32 %827 to float
  %1130 = bitcast i32 %830 to float
  %1131 = bitcast i32 %831 to float
  %1132 = bitcast i32 %832 to float
  %1133 = bitcast i32 %833 to float
  %1134 = bitcast i32 %836 to float
  %1135 = bitcast i32 %837 to float
  %1136 = bitcast i32 %838 to float
  %1137 = bitcast i32 %839 to float
  %1138 = bitcast i32 %842 to float
  %1139 = bitcast i32 %843 to float
  %1140 = bitcast i32 %844 to float
  %1141 = bitcast i32 %845 to float
  %1142 = bitcast i32 %848 to float
  %1143 = bitcast i32 %849 to float
  %1144 = bitcast i32 %850 to float
  %1145 = bitcast i32 %851 to float
  %1146 = bitcast i32 %854 to float
  %1147 = bitcast i32 %855 to float
  %1148 = bitcast i32 %856 to float
  %1149 = bitcast i32 %857 to float
  %1150 = bitcast i32 %860 to float
  %1151 = bitcast i32 %861 to float
  %1152 = bitcast i32 %862 to float
  %1153 = bitcast i32 %863 to float
  %1154 = bitcast i32 %866 to float
  %1155 = bitcast i32 %867 to float
  %1156 = bitcast i32 %868 to float
  %1157 = bitcast i32 %869 to float
  %1158 = bitcast i32 %872 to float
  %1159 = bitcast i32 %873 to float
  %1160 = bitcast i32 %874 to float
  %1161 = bitcast i32 %877 to float
  %1162 = bitcast i32 %878 to float
  %1163 = bitcast i32 %879 to float
  %1164 = bitcast i32 %882 to float
  %1165 = bitcast i32 %883 to float
  %1166 = bitcast i32 %884 to float
  %1167 = bitcast i32 %885 to float
  %1168 = bitcast i32 %888 to float
  %1169 = bitcast i32 %889 to float
  %1170 = bitcast i32 %890 to float
  %1171 = bitcast i32 %891 to float
  %1172 = bitcast i32 %894 to float
  %1173 = bitcast i32 %895 to float
  %1174 = bitcast i32 %898 to float
  %1175 = bitcast i32 %901 to float
  %1176 = bitcast i32 %904 to float
  %1177 = bitcast i32 %905 to float
  %1178 = bitcast i32 %906 to float
  %1179 = bitcast i32 %907 to float
  %1180 = bitcast i32 %910 to float
  %1181 = bitcast i32 %911 to float
  %1182 = bitcast i32 %912 to float
  %1183 = bitcast i32 %913 to float
  %1184 = bitcast i32 %916 to float
  %1185 = bitcast i32 %917 to float
  %1186 = bitcast i32 %918 to float
  %1187 = bitcast i32 %919 to float
  %1188 = bitcast i32 %922 to float
  %1189 = bitcast i32 %923 to float
  %1190 = bitcast i32 %924 to float
  %1191 = bitcast i32 %925 to float
  %1192 = bitcast i32 %928 to float
  %1193 = bitcast i32 %929 to float
  %1194 = bitcast i32 %930 to float
  %1195 = bitcast i32 %931 to float
  %1196 = bitcast i32 %934 to float
  %1197 = bitcast i32 %935 to float
  %1198 = bitcast i32 %936 to float
  %1199 = bitcast i32 %937 to float
  %1200 = bitcast i32 %940 to float
  %1201 = bitcast i32 %941 to float
  %1202 = bitcast i32 %942 to float
  %1203 = bitcast i32 %943 to float
  %1204 = bitcast i32 %946 to float
  %1205 = bitcast i32 %947 to float
  %1206 = bitcast i32 %948 to float
  %1207 = bitcast i32 %949 to float
  %1208 = bitcast i32 %952 to float
  %1209 = bitcast i32 %953 to float
  %1210 = bitcast i32 %954 to float
  %1211 = bitcast i32 %955 to float
  %1212 = bitcast i32 %958 to float
  %1213 = bitcast i32 %959 to float
  %1214 = bitcast i32 %962 to float
  %1215 = bitcast i32 %963 to float
  %1216 = bitcast i32 %964 to float
  %1217 = bitcast i32 %967 to float
  %1218 = bitcast i32 %968 to float
  %1219 = bitcast i32 %969 to float
  %1220 = bitcast i32 %970 to float
  %1221 = bitcast i32 %973 to float
  %1222 = bitcast i32 %974 to float
  %1223 = bitcast i32 %975 to float
  %1224 = bitcast i32 %976 to float
  %1225 = bitcast i32 %979 to float
  %1226 = bitcast i32 %980 to float
  %1227 = bitcast i32 %981 to float
  %1228 = bitcast i32 %984 to float
  %1229 = bitcast i32 %985 to float
  %1230 = bitcast i32 %986 to float
  %1231 = bitcast i32 %987 to float
  %1232 = bitcast i32 %990 to float
  %1233 = bitcast i32 %991 to float
  %1234 = bitcast i32 %992 to float
  %1235 = bitcast i32 %993 to float
  %1236 = bitcast i32 %996 to float
  %1237 = bitcast i32 %997 to float
  %1238 = bitcast i32 %998 to float
  %1239 = bitcast i32 %999 to float
  %1240 = bitcast i32 %1002 to float
  %1241 = bitcast i32 %1003 to float
  %1242 = bitcast i32 %1004 to float
  %1243 = bitcast i32 %1005 to float
  %1244 = bitcast i32 %1008 to float
  %1245 = bitcast i32 %1009 to float
  %1246 = bitcast i32 %1010 to float
  %1247 = bitcast i32 %1011 to float
  %1248 = bitcast i32 %1014 to float
  %1249 = bitcast i32 %1015 to float
  %1250 = bitcast i32 %1016 to float
  %1251 = bitcast i32 %1017 to float
  %1252 = bitcast i32 %1020 to float
  %1253 = bitcast i32 %1021 to float
  %1254 = bitcast i32 %1022 to float
  %1255 = bitcast i32 %1023 to float
  %1256 = bitcast i32 %1026 to float
  %1257 = bitcast i32 %1027 to float
  %1258 = bitcast i32 %1028 to float
  %1259 = bitcast i32 %1029 to float
  %1260 = bitcast i32 %1032 to float
  %1261 = bitcast i32 %1033 to float
  %1262 = bitcast i32 %1034 to float
  %1263 = bitcast i32 %1035 to float
  %1264 = bitcast i32 %1038 to float
  %1265 = bitcast i32 %1039 to float
  %1266 = bitcast i32 %1040 to float
  %1267 = bitcast i32 %1041 to float
  %1268 = bitcast i32 %1044 to float
  %1269 = bitcast i32 %1045 to float
  %1270 = bitcast i32 %1046 to float
  %1271 = bitcast i32 %1047 to float
  %1272 = bitcast i32 %1050 to float
  %1273 = bitcast i32 %1051 to float
  %1274 = bitcast i32 %1052 to float
  %1275 = bitcast i32 %1053 to float
  %1276 = bitcast i32 %1056 to float
  %1277 = bitcast i32 %1057 to float
  %1278 = bitcast i32 %1058 to float
  %1279 = bitcast i32 %1059 to float
  %1280 = bitcast i32 %1062 to float
  %1281 = bitcast i32 %1063 to float
  %1282 = bitcast i32 %1064 to float
  %1283 = bitcast i32 %1065 to float
  %1284 = bitcast i32 %1068 to float
  %1285 = bitcast i32 %1069 to float
  %1286 = bitcast i32 %1070 to float
  %1287 = bitcast i32 %1071 to float
  %1288 = bitcast i32 %1074 to float
  %1289 = bitcast i32 %1075 to float
  %1290 = bitcast i32 %1076 to float
  %1291 = bitcast i32 %1077 to float
  %1292 = bitcast i32 %1080 to float
  %1293 = bitcast i32 %1081 to float
  %1294 = bitcast i32 %1082 to float
  %1295 = bitcast i32 %1083 to float
  %1296 = bitcast i32 %1086 to float
  %1297 = bitcast i32 %1087 to float
  %1298 = bitcast i32 %1088 to float
  %1299 = bitcast i32 %1089 to float
  %1300 = bitcast i32 %1092 to float
  %1301 = bitcast i32 %1093 to float
  %1302 = bitcast i32 %1094 to float
  %1303 = bitcast i32 %1095 to float
  %1304 = bitcast i32 %1098 to float
  %1305 = add nuw nsw i32 %779, 59
  %1306 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1305, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1307 = add i32 %779, 82
  %1308 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1307, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1309 = extractvalue %dx.types.ResRet.i32 %1308, 0
  %1310 = extractvalue %dx.types.ResRet.i32 %1308, 1
  %1311 = extractvalue %dx.types.ResRet.i32 %1308, 2
  %1312 = extractvalue %dx.types.ResRet.i32 %1308, 3
  %1313 = add nuw nsw i32 %779, 60
  %1314 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1313, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1315 = add i32 %779, 83
  %1316 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1315, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1317 = extractvalue %dx.types.ResRet.i32 %1316, 0
  %1318 = extractvalue %dx.types.ResRet.i32 %1316, 1
  %1319 = extractvalue %dx.types.ResRet.i32 %1316, 2
  %1320 = extractvalue %dx.types.ResRet.i32 %1316, 3
  %1321 = add nuw nsw i32 %779, 61
  %1322 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1321, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1323 = add i32 %779, 84
  %1324 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1323, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1325 = extractvalue %dx.types.ResRet.i32 %1324, 0
  %1326 = extractvalue %dx.types.ResRet.i32 %1324, 1
  %1327 = extractvalue %dx.types.ResRet.i32 %1324, 2
  %1328 = extractvalue %dx.types.ResRet.i32 %1324, 3
  %1329 = add nuw nsw i32 %779, 62
  %1330 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1329, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1331 = add i32 %779, 85
  %1332 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1331, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1333 = extractvalue %dx.types.ResRet.i32 %1332, 0
  %1334 = extractvalue %dx.types.ResRet.i32 %1332, 1
  %1335 = extractvalue %dx.types.ResRet.i32 %1332, 2
  %1336 = extractvalue %dx.types.ResRet.i32 %1332, 3
  %1337 = add nuw nsw i32 %779, 63
  %1338 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1337, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1339 = add i32 %779, 86
  %1340 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1339, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1341 = extractvalue %dx.types.ResRet.i32 %1340, 0
  %1342 = extractvalue %dx.types.ResRet.i32 %1340, 1
  %1343 = extractvalue %dx.types.ResRet.i32 %1340, 2
  %1344 = extractvalue %dx.types.ResRet.i32 %1340, 3
  %1345 = add nuw nsw i32 %779, 64
  %1346 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1345, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1347 = add i32 %779, 87
  %1348 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1347, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1349 = add i32 %779, 88
  %1350 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1349, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1351 = extractvalue %dx.types.ResRet.i32 %1348, 0
  %1352 = extractvalue %dx.types.ResRet.i32 %1350, 0
  %1353 = extractvalue %dx.types.ResRet.i32 %1350, 1
  %1354 = extractvalue %dx.types.ResRet.i32 %1350, 2
  %1355 = add nuw nsw i32 %779, 65
  %1356 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1355, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1357 = add i32 %779, 88
  %1358 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %26, i32 %1357, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1359 = extractvalue %dx.types.ResRet.i32 %1358, 3
  %1360 = add i32 %1309, 0
  %1361 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1360, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1362 = and i32 %765, 255
  %1363 = icmp eq i32 %1362, 0
  %1364 = and i32 %1309, 65535
  %1365 = select i1 %1363, i32 %1364, i32 0
  %1366 = or i32 %778, %1365
  %1367 = or i32 %1366, 16711680
  %1368 = add i32 %1310, 0
  %1369 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1368, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1370 = icmp eq i32 %1362, 1
  br i1 %1370, label %1371, label %1375

; <label>:1371                                    ; preds = %777
  %1372 = and i32 %1310, 65535
  %1373 = and i32 %1367, -65536
  %1374 = or i32 %1373, %1372
  br label %1375

; <label>:1375                                    ; preds = %1371, %777
  %1376 = phi i32 [ %1374, %1371 ], [ %1367, %777 ]
  %1377 = add i32 %1311, 0
  %1378 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 7, i32 %1377, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1379 = and i32 %1376, -16777216
  %1380 = icmp eq i32 %1379, 33554432
  br i1 %1380, label %1381, label %1385

; <label>:1381                                    ; preds = %1375
  %1382 = and i32 %1311, 65535
  %1383 = and i32 %1376, -65536
  %1384 = or i32 %1383, %1382
  br label %1385

; <label>:1385                                    ; preds = %1381, %1375
  %1386 = phi i32 [ %1384, %1381 ], [ %1376, %1375 ]
  %1387 = add i32 %1312, 0
  %1388 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1387, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1389 = and i32 %1386, -16777216
  %1390 = icmp eq i32 %1389, 50331648
  br i1 %1390, label %1391, label %1395

; <label>:1391                                    ; preds = %1385
  %1392 = and i32 %1312, 65535
  %1393 = and i32 %1386, -65536
  %1394 = or i32 %1393, %1392
  br label %1395

; <label>:1395                                    ; preds = %1391, %1385
  %1396 = phi i32 [ %1394, %1391 ], [ %1386, %1385 ]
  %1397 = add i32 %1317, 0
  %1398 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1397, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1399 = and i32 %1396, -16777216
  %1400 = icmp eq i32 %1399, 67108864
  br i1 %1400, label %1401, label %1405

; <label>:1401                                    ; preds = %1395
  %1402 = and i32 %1317, 65535
  %1403 = and i32 %1396, -65536
  %1404 = or i32 %1403, %1402
  br label %1405

; <label>:1405                                    ; preds = %1401, %1395
  %1406 = phi i32 [ %1404, %1401 ], [ %1396, %1395 ]
  %1407 = add i32 %1318, 0
  %1408 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1407, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1409 = and i32 %1406, -16777216
  %1410 = icmp eq i32 %1409, 83886080
  br i1 %1410, label %1411, label %1415

; <label>:1411                                    ; preds = %1405
  %1412 = and i32 %1318, 65535
  %1413 = and i32 %1406, -65536
  %1414 = or i32 %1413, %1412
  br label %1415

; <label>:1415                                    ; preds = %1411, %1405
  %1416 = phi i32 [ %1414, %1411 ], [ %1406, %1405 ]
  %1417 = add i32 %1319, 0
  %1418 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1417, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1419 = and i32 %1416, -16777216
  %1420 = icmp eq i32 %1419, 100663296
  br i1 %1420, label %1421, label %1425

; <label>:1421                                    ; preds = %1415
  %1422 = and i32 %1319, 65535
  %1423 = and i32 %1416, -65536
  %1424 = or i32 %1423, %1422
  br label %1425

; <label>:1425                                    ; preds = %1421, %1415
  %1426 = phi i32 [ %1424, %1421 ], [ %1416, %1415 ]
  %1427 = add i32 %1320, 0
  %1428 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1427, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1429 = and i32 %1426, -16777216
  %1430 = icmp eq i32 %1429, 117440512
  br i1 %1430, label %1431, label %1435

; <label>:1431                                    ; preds = %1425
  %1432 = and i32 %1320, 65535
  %1433 = and i32 %1426, -65536
  %1434 = or i32 %1433, %1432
  br label %1435

; <label>:1435                                    ; preds = %1431, %1425
  %1436 = phi i32 [ %1434, %1431 ], [ %1426, %1425 ]
  %1437 = add i32 %1325, 0
  %1438 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1437, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1439 = and i32 %1436, -16777216
  %1440 = icmp eq i32 %1439, 134217728
  br i1 %1440, label %1441, label %1445

; <label>:1441                                    ; preds = %1435
  %1442 = and i32 %1325, 65535
  %1443 = and i32 %1436, -65536
  %1444 = or i32 %1443, %1442
  br label %1445

; <label>:1445                                    ; preds = %1441, %1435
  %1446 = phi i32 [ %1444, %1441 ], [ %1436, %1435 ]
  %1447 = add i32 %1326, 0
  %1448 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1447, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1449 = and i32 %1446, -16777216
  %1450 = icmp eq i32 %1449, 150994944
  br i1 %1450, label %1451, label %1455

; <label>:1451                                    ; preds = %1445
  %1452 = and i32 %1326, 65535
  %1453 = and i32 %1446, -65536
  %1454 = or i32 %1453, %1452
  br label %1455

; <label>:1455                                    ; preds = %1451, %1445
  %1456 = phi i32 [ %1454, %1451 ], [ %1446, %1445 ]
  %1457 = add i32 %1327, 0
  %1458 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1457, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1459 = and i32 %1456, -16777216
  %1460 = icmp eq i32 %1459, 167772160
  br i1 %1460, label %1461, label %1465

; <label>:1461                                    ; preds = %1455
  %1462 = and i32 %1327, 65535
  %1463 = and i32 %1456, -65536
  %1464 = or i32 %1463, %1462
  br label %1465

; <label>:1465                                    ; preds = %1461, %1455
  %1466 = phi i32 [ %1464, %1461 ], [ %1456, %1455 ]
  %1467 = add i32 %1328, 0
  %1468 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1467, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1469 = and i32 %1466, -16777216
  %1470 = icmp eq i32 %1469, 184549376
  br i1 %1470, label %1471, label %1475

; <label>:1471                                    ; preds = %1465
  %1472 = and i32 %1328, 65535
  %1473 = and i32 %1466, -65536
  %1474 = or i32 %1473, %1472
  br label %1475

; <label>:1475                                    ; preds = %1471, %1465
  %1476 = phi i32 [ %1474, %1471 ], [ %1466, %1465 ]
  %1477 = add i32 %1333, 0
  %1478 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1477, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1479 = and i32 %1476, -16777216
  %1480 = icmp eq i32 %1479, 201326592
  br i1 %1480, label %1481, label %1485

; <label>:1481                                    ; preds = %1475
  %1482 = and i32 %1333, 65535
  %1483 = and i32 %1476, -65536
  %1484 = or i32 %1483, %1482
  br label %1485

; <label>:1485                                    ; preds = %1481, %1475
  %1486 = phi i32 [ %1484, %1481 ], [ %1476, %1475 ]
  %1487 = add i32 %1334, 0
  %1488 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1487, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1489 = and i32 %1486, -16777216
  %1490 = icmp eq i32 %1489, 218103808
  br i1 %1490, label %1491, label %1495

; <label>:1491                                    ; preds = %1485
  %1492 = and i32 %1334, 65535
  %1493 = and i32 %1486, -65536
  %1494 = or i32 %1493, %1492
  br label %1495

; <label>:1495                                    ; preds = %1491, %1485
  %1496 = phi i32 [ %1494, %1491 ], [ %1486, %1485 ]
  %1497 = add i32 %1335, 0
  %1498 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1497, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1499 = and i32 %1496, -16777216
  %1500 = icmp eq i32 %1499, 234881024
  br i1 %1500, label %1501, label %1505

; <label>:1501                                    ; preds = %1495
  %1502 = and i32 %1335, 65535
  %1503 = and i32 %1496, -65536
  %1504 = or i32 %1503, %1502
  br label %1505

; <label>:1505                                    ; preds = %1501, %1495
  %1506 = phi i32 [ %1504, %1501 ], [ %1496, %1495 ]
  %1507 = add i32 %1336, 0
  %1508 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1507, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1509 = and i32 %1506, -16777216
  %1510 = icmp eq i32 %1509, 251658240
  br i1 %1510, label %1511, label %1515

; <label>:1511                                    ; preds = %1505
  %1512 = and i32 %1336, 65535
  %1513 = and i32 %1506, -65536
  %1514 = or i32 %1513, %1512
  br label %1515

; <label>:1515                                    ; preds = %1511, %1505
  %1516 = phi i32 [ %1514, %1511 ], [ %1506, %1505 ]
  %1517 = add i32 %1341, 0
  %1518 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1517, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1519 = and i32 %1516, -16777216
  %1520 = icmp eq i32 %1519, 268435456
  br i1 %1520, label %1521, label %1525

; <label>:1521                                    ; preds = %1515
  %1522 = and i32 %1341, 65535
  %1523 = and i32 %1516, -65536
  %1524 = or i32 %1523, %1522
  br label %1525

; <label>:1525                                    ; preds = %1521, %1515
  %1526 = phi i32 [ %1524, %1521 ], [ %1516, %1515 ]
  %1527 = add i32 %1342, 0
  %1528 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1527, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1529 = and i32 %1526, -16777216
  %1530 = icmp eq i32 %1529, 285212672
  br i1 %1530, label %1531, label %1535

; <label>:1531                                    ; preds = %1525
  %1532 = and i32 %1342, 65535
  %1533 = and i32 %1526, -65536
  %1534 = or i32 %1533, %1532
  br label %1535

; <label>:1535                                    ; preds = %1531, %1525
  %1536 = phi i32 [ %1534, %1531 ], [ %1526, %1525 ]
  %1537 = add i32 %1343, 0
  %1538 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1537, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1539 = and i32 %1536, -16777216
  %1540 = icmp eq i32 %1539, 301989888
  br i1 %1540, label %1541, label %1545

; <label>:1541                                    ; preds = %1535
  %1542 = and i32 %1343, 65535
  %1543 = and i32 %1536, -65536
  %1544 = or i32 %1543, %1542
  br label %1545

; <label>:1545                                    ; preds = %1541, %1535
  %1546 = phi i32 [ %1544, %1541 ], [ %1536, %1535 ]
  %1547 = add i32 %1344, 0
  %1548 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1547, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1549 = and i32 %1546, -16777216
  %1550 = icmp eq i32 %1549, 318767104
  br i1 %1550, label %1551, label %1555

; <label>:1551                                    ; preds = %1545
  %1552 = and i32 %1344, 65535
  %1553 = and i32 %1546, -65536
  %1554 = or i32 %1553, %1552
  br label %1555

; <label>:1555                                    ; preds = %1551, %1545
  %1556 = phi i32 [ %1554, %1551 ], [ %1546, %1545 ]
  %1557 = add i32 %1351, 0
  %1558 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 8, i32 %1557, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1559 = and i32 %1556, -16777216
  %1560 = icmp eq i32 %1559, 335544320
  br i1 %1560, label %1561, label %1565

; <label>:1561                                    ; preds = %1555
  %1562 = and i32 %1351, 65535
  %1563 = and i32 %1556, -65536
  %1564 = or i32 %1563, %1562
  br label %1565

; <label>:1565                                    ; preds = %1561, %1555
  %1566 = phi i32 [ %1564, %1561 ], [ %1556, %1555 ]
  %1567 = add i32 %1352, 0
  %1568 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 4, i32 %1567, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1569 = add i32 %1353, 0
  %1570 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 4, i32 %1569, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1571 = add i32 %1354, 0
  %1572 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 4, i32 %1571, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1573 = add i32 %1359, 0
  %1574 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 4, i32 %1573, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1575 = fcmp fast ogt float %1215, 0.000000e+00
  %1576 = select i1 %1575, float %698, float %648
  %1577 = select i1 %1575, float %699, float %649
  %1578 = fmul fast float %1576, %1122
  %1579 = fmul fast float %1578, %1232
  %1580 = fmul fast float %1577, %1123
  %1581 = fmul fast float %1580, %1232
  %1582 = fadd fast float %1579, %1124
  %1583 = fadd fast float %1581, %1125
  %1584 = call float @dx.op.unary.f32(i32 84, float %1582)  ; DerivCoarseY(value)
  %1585 = call float @dx.op.unary.f32(i32 84, float %1583)  ; DerivCoarseY(value)
  %1586 = call float @dx.op.unary.f32(i32 83, float %1582)  ; DerivCoarseX(value)
  %1587 = call float @dx.op.unary.f32(i32 83, float %1583)  ; DerivCoarseX(value)
  %1588 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1589 = extractvalue %dx.types.CBufRet.f32 %1588, 0
  %1590 = fmul fast float %1589, %1586
  %1591 = fmul fast float %1589, %1587
  %1592 = extractvalue %dx.types.CBufRet.f32 %1588, 1
  %1593 = fmul fast float %1592, %1584
  %1594 = fmul fast float %1592, %1585
  %1595 = icmp ne i32 %1320, -1
  %1596 = and i32 %1566, 65535
  %1597 = icmp eq i32 %1320, %1596
  %1598 = and i1 %1595, %1597
  br i1 %1598, label %1599, label %1617

; <label>:1599                                    ; preds = %1565
  %1600 = call float @dx.op.dot2.f32(i32 54, float %1590, float %1591, float %1590, float %1591)  ; Dot2(ax,ay,bx,by)
  %1601 = call float @dx.op.dot2.f32(i32 54, float %1593, float %1594, float %1593, float %1594)  ; Dot2(ax,ay,bx,by)
  %1602 = call float @dx.op.unary.f32(i32 24, float %1600)  ; Sqrt(value)
  %1603 = call float @dx.op.unary.f32(i32 24, float %1601)  ; Sqrt(value)
  %1604 = call float @dx.op.binary.f32(i32 35, float %1602, float %1603)  ; FMax(a,b)
  %1605 = call float @dx.op.binary.f32(i32 36, float %1602, float %1603)  ; FMin(a,b)
  %1606 = fdiv fast float %1604, %1605
  %1607 = call float @dx.op.unary.f32(i32 28, float %1606)  ; Round_pi(value)
  %1608 = call float @dx.op.binary.f32(i32 36, float %1607, float 4.000000e+00)  ; FMin(a,b)
  %1609 = fmul fast float %1604, 8.192000e+03
  %1610 = fdiv fast float %1609, %1608
  %1611 = call float @dx.op.unary.f32(i32 23, float %1610)  ; Log(value)
  %1612 = fptoui float %1611 to i32
  %1613 = shl i32 %1612, 20
  %1614 = and i32 %1613, 15728640
  %1615 = and i32 %1566, -15728641
  %1616 = or i32 %1614, %1615
  br label %1617

; <label>:1617                                    ; preds = %1599, %1565
  %1618 = phi i32 [ %1616, %1599 ], [ %1566, %1565 ]
  %1619 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1428, %dx.types.Handle %31, float %1582, float %1583, float undef, float undef, i32 0, i32 0, i32 undef, float %1590, float %1591, float undef, float %1593, float %1594, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1620 = extractvalue %dx.types.ResRet.f32 %1619, 0
  %1621 = extractvalue %dx.types.ResRet.f32 %1619, 1
  %1622 = extractvalue %dx.types.ResRet.f32 %1619, 2
  %1623 = extractvalue %dx.types.ResRet.f32 %1619, 3
  %1624 = icmp ne i32 %1317, -1
  %1625 = and i32 %1618, 65535
  %1626 = icmp eq i32 %1317, %1625
  %1627 = and i1 %1624, %1626
  br i1 %1627, label %1628, label %1646

; <label>:1628                                    ; preds = %1617
  %1629 = call float @dx.op.dot2.f32(i32 54, float %1590, float %1591, float %1590, float %1591)  ; Dot2(ax,ay,bx,by)
  %1630 = call float @dx.op.dot2.f32(i32 54, float %1593, float %1594, float %1593, float %1594)  ; Dot2(ax,ay,bx,by)
  %1631 = call float @dx.op.unary.f32(i32 24, float %1629)  ; Sqrt(value)
  %1632 = call float @dx.op.unary.f32(i32 24, float %1630)  ; Sqrt(value)
  %1633 = call float @dx.op.binary.f32(i32 35, float %1631, float %1632)  ; FMax(a,b)
  %1634 = call float @dx.op.binary.f32(i32 36, float %1631, float %1632)  ; FMin(a,b)
  %1635 = fdiv fast float %1633, %1634
  %1636 = call float @dx.op.unary.f32(i32 28, float %1635)  ; Round_pi(value)
  %1637 = call float @dx.op.binary.f32(i32 36, float %1636, float 4.000000e+00)  ; FMin(a,b)
  %1638 = fmul fast float %1633, 8.192000e+03
  %1639 = fdiv fast float %1638, %1637
  %1640 = call float @dx.op.unary.f32(i32 23, float %1639)  ; Log(value)
  %1641 = fptoui float %1640 to i32
  %1642 = shl i32 %1641, 20
  %1643 = and i32 %1642, 15728640
  %1644 = and i32 %1618, -15728641
  %1645 = or i32 %1643, %1644
  br label %1646

; <label>:1646                                    ; preds = %1628, %1617
  %1647 = phi i32 [ %1645, %1628 ], [ %1618, %1617 ]
  %1648 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1398, %dx.types.Handle %31, float %1582, float %1583, float undef, float undef, i32 0, i32 0, i32 undef, float %1590, float %1591, float undef, float %1593, float %1594, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1649 = extractvalue %dx.types.ResRet.f32 %1648, 0
  %1650 = extractvalue %dx.types.ResRet.f32 %1648, 1
  %1651 = extractvalue %dx.types.ResRet.f32 %1648, 2
  %1652 = extractvalue %dx.types.ResRet.f32 %1648, 3
  %1653 = fmul fast float %1650, 2.000000e+00
  %1654 = fmul fast float %1652, 2.000000e+00
  %1655 = fadd fast float %1653, -1.000000e+00
  %1656 = fadd fast float %1654, -1.000000e+00
  %1657 = fmul fast float %1655, %1655
  %1658 = fcmp fast ogt float %1655, 0.000000e+00
  %1659 = fsub fast float -0.000000e+00, %1657
  %1660 = select i1 %1658, float %1657, float %1659
  %1661 = fmul fast float %1656, %1656
  %1662 = fcmp fast ogt float %1656, 0.000000e+00
  %1663 = fsub fast float -0.000000e+00, %1661
  %1664 = select i1 %1662, float %1661, float %1663
  %1665 = fadd fast float %1660, %1664
  %1666 = fmul fast float %1665, 5.000000e-01
  %1667 = fsub fast float %1660, %1664
  %1668 = fmul fast float %1667, 5.000000e-01
  %1669 = call float @dx.op.unary.f32(i32 6, float %1666)  ; FAbs(value)
  %1670 = fsub fast float 1.000000e+00, %1669
  %1671 = call float @dx.op.unary.f32(i32 6, float %1668)  ; FAbs(value)
  %1672 = fsub fast float %1670, %1671
  %1673 = call float @dx.op.dot3.f32(i32 55, float %1666, float %1668, float %1672, float %1666, float %1668, float %1672)  ; Dot3(ax,ay,az,bx,by,bz)
  %1674 = call float @dx.op.unary.f32(i32 25, float %1673)  ; Rsqrt(value)
  %1675 = fmul fast float %1666, %1674
  %1676 = fmul fast float %1668, %1674
  %1677 = fmul fast float %1674, %1672
  %1678 = fmul fast float %1620, %1108
  %1679 = fmul fast float %1621, %1109
  %1680 = fmul fast float %1622, %1110
  %1681 = call float @dx.op.unary.f32(i32 84, float %698)  ; DerivCoarseY(value)
  %1682 = call float @dx.op.unary.f32(i32 84, float %699)  ; DerivCoarseY(value)
  %1683 = call float @dx.op.unary.f32(i32 83, float %698)  ; DerivCoarseX(value)
  %1684 = call float @dx.op.unary.f32(i32 83, float %699)  ; DerivCoarseX(value)
  %1685 = fmul fast float %1589, %1683
  %1686 = fmul fast float %1589, %1684
  %1687 = fmul fast float %1592, %1681
  %1688 = fmul fast float %1592, %1682
  %1689 = and i32 %1647, 65535
  %1690 = icmp eq i32 %1317, %1689
  %1691 = and i1 %1624, %1690
  br i1 %1691, label %1692, label %1710

; <label>:1692                                    ; preds = %1646
  %1693 = call float @dx.op.dot2.f32(i32 54, float %1685, float %1686, float %1685, float %1686)  ; Dot2(ax,ay,bx,by)
  %1694 = call float @dx.op.dot2.f32(i32 54, float %1687, float %1688, float %1687, float %1688)  ; Dot2(ax,ay,bx,by)
  %1695 = call float @dx.op.unary.f32(i32 24, float %1693)  ; Sqrt(value)
  %1696 = call float @dx.op.unary.f32(i32 24, float %1694)  ; Sqrt(value)
  %1697 = call float @dx.op.binary.f32(i32 35, float %1695, float %1696)  ; FMax(a,b)
  %1698 = call float @dx.op.binary.f32(i32 36, float %1695, float %1696)  ; FMin(a,b)
  %1699 = fdiv fast float %1697, %1698
  %1700 = call float @dx.op.unary.f32(i32 28, float %1699)  ; Round_pi(value)
  %1701 = call float @dx.op.binary.f32(i32 36, float %1700, float 4.000000e+00)  ; FMin(a,b)
  %1702 = fmul fast float %1697, 8.192000e+03
  %1703 = fdiv fast float %1702, %1701
  %1704 = call float @dx.op.unary.f32(i32 23, float %1703)  ; Log(value)
  %1705 = fptoui float %1704 to i32
  %1706 = shl i32 %1705, 20
  %1707 = and i32 %1706, 15728640
  %1708 = and i32 %1647, -15728641
  %1709 = or i32 %1707, %1708
  br label %1710

; <label>:1710                                    ; preds = %1692, %1646
  %1711 = phi i32 [ %1709, %1692 ], [ %1647, %1646 ]
  %1712 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1398, %dx.types.Handle %31, float %698, float %699, float undef, float undef, i32 0, i32 0, i32 undef, float %1685, float %1686, float undef, float %1687, float %1688, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1713 = extractvalue %dx.types.ResRet.f32 %1712, 2
  %1714 = fmul fast float %1649, %1193
  %1715 = fcmp fast ogt float %1234, 0.000000e+00
  %1716 = select i1 %1715, float %698, float %1582
  %1717 = select i1 %1715, float %699, float %1583
  %1718 = call float @dx.op.unary.f32(i32 84, float %1716)  ; DerivCoarseY(value)
  %1719 = call float @dx.op.unary.f32(i32 84, float %1717)  ; DerivCoarseY(value)
  %1720 = call float @dx.op.unary.f32(i32 83, float %1716)  ; DerivCoarseX(value)
  %1721 = call float @dx.op.unary.f32(i32 83, float %1717)  ; DerivCoarseX(value)
  %1722 = fmul fast float %1589, %1720
  %1723 = fmul fast float %1589, %1721
  %1724 = fmul fast float %1592, %1718
  %1725 = fmul fast float %1592, %1719
  %1726 = icmp ne i32 %1326, -1
  %1727 = and i32 %1711, 65535
  %1728 = icmp eq i32 %1326, %1727
  %1729 = and i1 %1726, %1728
  br i1 %1729, label %1730, label %1748

; <label>:1730                                    ; preds = %1710
  %1731 = call float @dx.op.dot2.f32(i32 54, float %1722, float %1723, float %1722, float %1723)  ; Dot2(ax,ay,bx,by)
  %1732 = call float @dx.op.dot2.f32(i32 54, float %1724, float %1725, float %1724, float %1725)  ; Dot2(ax,ay,bx,by)
  %1733 = call float @dx.op.unary.f32(i32 24, float %1731)  ; Sqrt(value)
  %1734 = call float @dx.op.unary.f32(i32 24, float %1732)  ; Sqrt(value)
  %1735 = call float @dx.op.binary.f32(i32 35, float %1733, float %1734)  ; FMax(a,b)
  %1736 = call float @dx.op.binary.f32(i32 36, float %1733, float %1734)  ; FMin(a,b)
  %1737 = fdiv fast float %1735, %1736
  %1738 = call float @dx.op.unary.f32(i32 28, float %1737)  ; Round_pi(value)
  %1739 = call float @dx.op.binary.f32(i32 36, float %1738, float 4.000000e+00)  ; FMin(a,b)
  %1740 = fmul fast float %1735, 8.192000e+03
  %1741 = fdiv fast float %1740, %1739
  %1742 = call float @dx.op.unary.f32(i32 23, float %1741)  ; Log(value)
  %1743 = fptoui float %1742 to i32
  %1744 = shl i32 %1743, 20
  %1745 = and i32 %1744, 15728640
  %1746 = and i32 %1711, -15728641
  %1747 = or i32 %1745, %1746
  br label %1748

; <label>:1748                                    ; preds = %1730, %1710
  %1749 = phi i32 [ %1747, %1730 ], [ %1711, %1710 ]
  %1750 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1448, %dx.types.Handle %31, float %1716, float %1717, float undef, float undef, i32 0, i32 0, i32 undef, float %1722, float %1723, float undef, float %1724, float %1725, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1751 = extractvalue %dx.types.ResRet.f32 %1750, 0
  %1752 = extractvalue %dx.types.ResRet.f32 %1750, 1
  %1753 = extractvalue %dx.types.ResRet.f32 %1750, 2
  %1754 = extractvalue %dx.types.ResRet.f32 %1750, 3
  %1755 = fcmp fast ogt float %1213, 0.000000e+00
  %1756 = select i1 %1755, float %1713, float %1651
  %1757 = fcmp fast ogt float %1242, 0.000000e+00
  br i1 %1757, label %1759, label %1758, !dx.controlflow.hints !89

; <label>:1758                                    ; preds = %1748
  br label %1759

; <label>:1759                                    ; preds = %1758, %1748
  %1760 = phi float [ %1582, %1758 ], [ %1583, %1748 ]
  %1761 = phi float [ %1583, %1758 ], [ %1582, %1748 ]
  %1762 = fmul fast float %1760, %1241
  %1763 = fmul fast float %1761, %1241
  %1764 = fcmp fast ogt float %1243, 0.000000e+00
  br i1 %1764, label %1765, label %1770, !dx.controlflow.hints !90

; <label>:1765                                    ; preds = %1759
  %1766 = fmul fast float %1762, %1126
  %1767 = fmul fast float %1763, %1127
  %1768 = fadd fast float %1766, %1128
  %1769 = fadd fast float %1767, %1129
  br label %1770

; <label>:1770                                    ; preds = %1765, %1759
  %1771 = phi float [ %1768, %1765 ], [ %1762, %1759 ]
  %1772 = phi float [ %1769, %1765 ], [ %1763, %1759 ]
  %1773 = call float @dx.op.unary.f32(i32 84, float %1771)  ; DerivCoarseY(value)
  %1774 = call float @dx.op.unary.f32(i32 84, float %1772)  ; DerivCoarseY(value)
  %1775 = call float @dx.op.unary.f32(i32 83, float %1771)  ; DerivCoarseX(value)
  %1776 = call float @dx.op.unary.f32(i32 83, float %1772)  ; DerivCoarseX(value)
  %1777 = fmul fast float %1589, %1775
  %1778 = fmul fast float %1589, %1776
  %1779 = fmul fast float %1592, %1773
  %1780 = fmul fast float %1592, %1774
  %1781 = icmp ne i32 %1328, -1
  %1782 = and i32 %1749, 65535
  %1783 = icmp eq i32 %1328, %1782
  %1784 = and i1 %1781, %1783
  br i1 %1784, label %1785, label %1803

; <label>:1785                                    ; preds = %1770
  %1786 = call float @dx.op.dot2.f32(i32 54, float %1777, float %1778, float %1777, float %1778)  ; Dot2(ax,ay,bx,by)
  %1787 = call float @dx.op.dot2.f32(i32 54, float %1779, float %1780, float %1779, float %1780)  ; Dot2(ax,ay,bx,by)
  %1788 = call float @dx.op.unary.f32(i32 24, float %1786)  ; Sqrt(value)
  %1789 = call float @dx.op.unary.f32(i32 24, float %1787)  ; Sqrt(value)
  %1790 = call float @dx.op.binary.f32(i32 35, float %1788, float %1789)  ; FMax(a,b)
  %1791 = call float @dx.op.binary.f32(i32 36, float %1788, float %1789)  ; FMin(a,b)
  %1792 = fdiv fast float %1790, %1791
  %1793 = call float @dx.op.unary.f32(i32 28, float %1792)  ; Round_pi(value)
  %1794 = call float @dx.op.binary.f32(i32 36, float %1793, float 4.000000e+00)  ; FMin(a,b)
  %1795 = fmul fast float %1790, 8.192000e+03
  %1796 = fdiv fast float %1795, %1794
  %1797 = call float @dx.op.unary.f32(i32 23, float %1796)  ; Log(value)
  %1798 = fptoui float %1797 to i32
  %1799 = shl i32 %1798, 20
  %1800 = and i32 %1799, 15728640
  %1801 = and i32 %1749, -15728641
  %1802 = or i32 %1800, %1801
  br label %1803

; <label>:1803                                    ; preds = %1785, %1770
  %1804 = phi i32 [ %1802, %1785 ], [ %1749, %1770 ]
  %1805 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1468, %dx.types.Handle %31, float %1771, float %1772, float undef, float undef, i32 0, i32 0, i32 undef, float %1777, float %1778, float undef, float %1779, float %1780, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1806 = extractvalue %dx.types.ResRet.f32 %1805, 0
  %1807 = extractvalue %dx.types.ResRet.f32 %1805, 1
  %1808 = extractvalue %dx.types.ResRet.f32 %1805, 2
  %1809 = extractvalue %dx.types.ResRet.f32 %1805, 3
  %1810 = fmul fast float %1807, 2.000000e+00
  %1811 = fmul fast float %1809, 2.000000e+00
  %1812 = fadd fast float %1810, -1.000000e+00
  %1813 = fadd fast float %1811, -1.000000e+00
  %1814 = fmul fast float %1812, %1812
  %1815 = fcmp fast ogt float %1812, 0.000000e+00
  %1816 = fsub fast float -0.000000e+00, %1814
  %1817 = select i1 %1815, float %1814, float %1816
  %1818 = fmul fast float %1813, %1813
  %1819 = fcmp fast ogt float %1813, 0.000000e+00
  %1820 = fsub fast float -0.000000e+00, %1818
  %1821 = select i1 %1819, float %1818, float %1820
  %1822 = fadd fast float %1817, %1821
  %1823 = fmul fast float %1822, 5.000000e-01
  %1824 = fsub fast float %1817, %1821
  %1825 = fmul fast float %1824, 5.000000e-01
  %1826 = call float @dx.op.unary.f32(i32 6, float %1823)  ; FAbs(value)
  %1827 = fsub fast float 1.000000e+00, %1826
  %1828 = call float @dx.op.unary.f32(i32 6, float %1825)  ; FAbs(value)
  %1829 = fsub fast float %1827, %1828
  %1830 = call float @dx.op.dot3.f32(i32 55, float %1823, float %1825, float %1829, float %1823, float %1825, float %1829)  ; Dot3(ax,ay,az,bx,by,bz)
  %1831 = call float @dx.op.unary.f32(i32 25, float %1830)  ; Rsqrt(value)
  %1832 = fmul fast float %1823, %1831
  %1833 = fmul fast float %1825, %1831
  %1834 = icmp ne i32 %1327, -1
  %1835 = and i32 %1804, 65535
  %1836 = icmp eq i32 %1327, %1835
  %1837 = and i1 %1834, %1836
  br i1 %1837, label %1838, label %1856

; <label>:1838                                    ; preds = %1803
  %1839 = call float @dx.op.dot2.f32(i32 54, float %1777, float %1778, float %1777, float %1778)  ; Dot2(ax,ay,bx,by)
  %1840 = call float @dx.op.dot2.f32(i32 54, float %1779, float %1780, float %1779, float %1780)  ; Dot2(ax,ay,bx,by)
  %1841 = call float @dx.op.unary.f32(i32 24, float %1839)  ; Sqrt(value)
  %1842 = call float @dx.op.unary.f32(i32 24, float %1840)  ; Sqrt(value)
  %1843 = call float @dx.op.binary.f32(i32 35, float %1841, float %1842)  ; FMax(a,b)
  %1844 = call float @dx.op.binary.f32(i32 36, float %1841, float %1842)  ; FMin(a,b)
  %1845 = fdiv fast float %1843, %1844
  %1846 = call float @dx.op.unary.f32(i32 28, float %1845)  ; Round_pi(value)
  %1847 = call float @dx.op.binary.f32(i32 36, float %1846, float 4.000000e+00)  ; FMin(a,b)
  %1848 = fmul fast float %1843, 8.192000e+03
  %1849 = fdiv fast float %1848, %1847
  %1850 = call float @dx.op.unary.f32(i32 23, float %1849)  ; Log(value)
  %1851 = fptoui float %1850 to i32
  %1852 = shl i32 %1851, 20
  %1853 = and i32 %1852, 15728640
  %1854 = and i32 %1804, -15728641
  %1855 = or i32 %1853, %1854
  br label %1856

; <label>:1856                                    ; preds = %1838, %1803
  %1857 = phi i32 [ %1855, %1838 ], [ %1804, %1803 ]
  %1858 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1458, %dx.types.Handle %31, float %1771, float %1772, float undef, float undef, i32 0, i32 0, i32 undef, float %1777, float %1778, float undef, float %1779, float %1780, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1859 = extractvalue %dx.types.ResRet.f32 %1858, 0
  %1860 = extractvalue %dx.types.ResRet.f32 %1858, 1
  %1861 = extractvalue %dx.types.ResRet.f32 %1858, 2
  %1862 = extractvalue %dx.types.ResRet.f32 %1858, 3
  %1863 = fsub fast float 1.000000e+00, %1862
  br i1 %1757, label %1864, label %1867, !dx.controlflow.hints !91

; <label>:1864                                    ; preds = %1856
  %1865 = fsub fast float -0.000000e+00, %1833
  %1866 = fsub fast float -0.000000e+00, %1832
  br label %1867

; <label>:1867                                    ; preds = %1864, %1856
  %1868 = phi float [ %1865, %1864 ], [ %1832, %1856 ]
  %1869 = phi float [ %1866, %1864 ], [ %1833, %1856 ]
  %1870 = fcmp fast ogt float %1252, 0.000000e+00
  br i1 %1870, label %1872, label %1871, !dx.controlflow.hints !89

; <label>:1871                                    ; preds = %1867
  br label %1872

; <label>:1872                                    ; preds = %1871, %1867
  %1873 = phi float [ %1582, %1871 ], [ %1583, %1867 ]
  %1874 = phi float [ %1583, %1871 ], [ %1582, %1867 ]
  %1875 = fmul fast float %1873, %1251
  %1876 = fmul fast float %1874, %1251
  %1877 = fcmp fast ogt float %1253, 0.000000e+00
  br i1 %1877, label %1878, label %1883, !dx.controlflow.hints !90

; <label>:1878                                    ; preds = %1872
  %1879 = fmul fast float %1875, %1134
  %1880 = fmul fast float %1876, %1135
  %1881 = fadd fast float %1879, %1136
  %1882 = fadd fast float %1880, %1137
  br label %1883

; <label>:1883                                    ; preds = %1878, %1872
  %1884 = phi float [ %1881, %1878 ], [ %1875, %1872 ]
  %1885 = phi float [ %1882, %1878 ], [ %1876, %1872 ]
  %1886 = call float @dx.op.unary.f32(i32 84, float %1884)  ; DerivCoarseY(value)
  %1887 = call float @dx.op.unary.f32(i32 84, float %1885)  ; DerivCoarseY(value)
  %1888 = call float @dx.op.unary.f32(i32 83, float %1884)  ; DerivCoarseX(value)
  %1889 = call float @dx.op.unary.f32(i32 83, float %1885)  ; DerivCoarseX(value)
  %1890 = fmul fast float %1589, %1888
  %1891 = fmul fast float %1589, %1889
  %1892 = fmul fast float %1592, %1886
  %1893 = fmul fast float %1592, %1887
  %1894 = icmp ne i32 %1334, -1
  %1895 = and i32 %1857, 65535
  %1896 = icmp eq i32 %1334, %1895
  %1897 = and i1 %1894, %1896
  br i1 %1897, label %1898, label %1916

; <label>:1898                                    ; preds = %1883
  %1899 = call float @dx.op.dot2.f32(i32 54, float %1890, float %1891, float %1890, float %1891)  ; Dot2(ax,ay,bx,by)
  %1900 = call float @dx.op.dot2.f32(i32 54, float %1892, float %1893, float %1892, float %1893)  ; Dot2(ax,ay,bx,by)
  %1901 = call float @dx.op.unary.f32(i32 24, float %1899)  ; Sqrt(value)
  %1902 = call float @dx.op.unary.f32(i32 24, float %1900)  ; Sqrt(value)
  %1903 = call float @dx.op.binary.f32(i32 35, float %1901, float %1902)  ; FMax(a,b)
  %1904 = call float @dx.op.binary.f32(i32 36, float %1901, float %1902)  ; FMin(a,b)
  %1905 = fdiv fast float %1903, %1904
  %1906 = call float @dx.op.unary.f32(i32 28, float %1905)  ; Round_pi(value)
  %1907 = call float @dx.op.binary.f32(i32 36, float %1906, float 4.000000e+00)  ; FMin(a,b)
  %1908 = fmul fast float %1903, 8.192000e+03
  %1909 = fdiv fast float %1908, %1907
  %1910 = call float @dx.op.unary.f32(i32 23, float %1909)  ; Log(value)
  %1911 = fptoui float %1910 to i32
  %1912 = shl i32 %1911, 20
  %1913 = and i32 %1912, 15728640
  %1914 = and i32 %1857, -15728641
  %1915 = or i32 %1913, %1914
  br label %1916

; <label>:1916                                    ; preds = %1898, %1883
  %1917 = phi i32 [ %1915, %1898 ], [ %1857, %1883 ]
  %1918 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1488, %dx.types.Handle %31, float %1884, float %1885, float undef, float undef, i32 0, i32 0, i32 undef, float %1890, float %1891, float undef, float %1892, float %1893, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1919 = extractvalue %dx.types.ResRet.f32 %1918, 0
  %1920 = extractvalue %dx.types.ResRet.f32 %1918, 1
  %1921 = extractvalue %dx.types.ResRet.f32 %1918, 2
  %1922 = extractvalue %dx.types.ResRet.f32 %1918, 3
  %1923 = fmul fast float %1920, 2.000000e+00
  %1924 = fmul fast float %1922, 2.000000e+00
  %1925 = fadd fast float %1923, -1.000000e+00
  %1926 = fadd fast float %1924, -1.000000e+00
  %1927 = fmul fast float %1925, %1925
  %1928 = fcmp fast ogt float %1925, 0.000000e+00
  %1929 = fsub fast float -0.000000e+00, %1927
  %1930 = select i1 %1928, float %1927, float %1929
  %1931 = fmul fast float %1926, %1926
  %1932 = fcmp fast ogt float %1926, 0.000000e+00
  %1933 = fsub fast float -0.000000e+00, %1931
  %1934 = select i1 %1932, float %1931, float %1933
  %1935 = fadd fast float %1930, %1934
  %1936 = fmul fast float %1935, 5.000000e-01
  %1937 = fsub fast float %1930, %1934
  %1938 = fmul fast float %1937, 5.000000e-01
  %1939 = call float @dx.op.unary.f32(i32 6, float %1936)  ; FAbs(value)
  %1940 = fsub fast float 1.000000e+00, %1939
  %1941 = call float @dx.op.unary.f32(i32 6, float %1938)  ; FAbs(value)
  %1942 = fsub fast float %1940, %1941
  %1943 = call float @dx.op.dot3.f32(i32 55, float %1936, float %1938, float %1942, float %1936, float %1938, float %1942)  ; Dot3(ax,ay,az,bx,by,bz)
  %1944 = call float @dx.op.unary.f32(i32 25, float %1943)  ; Rsqrt(value)
  %1945 = fmul fast float %1936, %1944
  %1946 = fmul fast float %1938, %1944
  %1947 = icmp ne i32 %1333, -1
  %1948 = and i32 %1917, 65535
  %1949 = icmp eq i32 %1333, %1948
  %1950 = and i1 %1947, %1949
  br i1 %1950, label %1951, label %1969

; <label>:1951                                    ; preds = %1916
  %1952 = call float @dx.op.dot2.f32(i32 54, float %1890, float %1891, float %1890, float %1891)  ; Dot2(ax,ay,bx,by)
  %1953 = call float @dx.op.dot2.f32(i32 54, float %1892, float %1893, float %1892, float %1893)  ; Dot2(ax,ay,bx,by)
  %1954 = call float @dx.op.unary.f32(i32 24, float %1952)  ; Sqrt(value)
  %1955 = call float @dx.op.unary.f32(i32 24, float %1953)  ; Sqrt(value)
  %1956 = call float @dx.op.binary.f32(i32 35, float %1954, float %1955)  ; FMax(a,b)
  %1957 = call float @dx.op.binary.f32(i32 36, float %1954, float %1955)  ; FMin(a,b)
  %1958 = fdiv fast float %1956, %1957
  %1959 = call float @dx.op.unary.f32(i32 28, float %1958)  ; Round_pi(value)
  %1960 = call float @dx.op.binary.f32(i32 36, float %1959, float 4.000000e+00)  ; FMin(a,b)
  %1961 = fmul fast float %1956, 8.192000e+03
  %1962 = fdiv fast float %1961, %1960
  %1963 = call float @dx.op.unary.f32(i32 23, float %1962)  ; Log(value)
  %1964 = fptoui float %1963 to i32
  %1965 = shl i32 %1964, 20
  %1966 = and i32 %1965, 15728640
  %1967 = and i32 %1917, -15728641
  %1968 = or i32 %1966, %1967
  br label %1969

; <label>:1969                                    ; preds = %1951, %1916
  %1970 = phi i32 [ %1968, %1951 ], [ %1917, %1916 ]
  %1971 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1478, %dx.types.Handle %31, float %1884, float %1885, float undef, float undef, i32 0, i32 0, i32 undef, float %1890, float %1891, float undef, float %1892, float %1893, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1972 = extractvalue %dx.types.ResRet.f32 %1971, 0
  %1973 = extractvalue %dx.types.ResRet.f32 %1971, 1
  %1974 = extractvalue %dx.types.ResRet.f32 %1971, 2
  %1975 = extractvalue %dx.types.ResRet.f32 %1971, 3
  %1976 = fsub fast float 1.000000e+00, %1975
  br i1 %1870, label %1977, label %1980, !dx.controlflow.hints !91

; <label>:1977                                    ; preds = %1969
  %1978 = fsub fast float -0.000000e+00, %1946
  %1979 = fsub fast float -0.000000e+00, %1945
  br label %1980

; <label>:1980                                    ; preds = %1977, %1969
  %1981 = phi float [ %1978, %1977 ], [ %1945, %1969 ]
  %1982 = phi float [ %1979, %1977 ], [ %1946, %1969 ]
  %1983 = fcmp fast ogt float %1264, 0.000000e+00
  br i1 %1983, label %1985, label %1984, !dx.controlflow.hints !89

; <label>:1984                                    ; preds = %1980
  br label %1985

; <label>:1985                                    ; preds = %1984, %1980
  %1986 = phi float [ %1582, %1984 ], [ %1583, %1980 ]
  %1987 = phi float [ %1583, %1984 ], [ %1582, %1980 ]
  %1988 = fmul fast float %1986, %1263
  %1989 = fmul fast float %1987, %1263
  %1990 = fcmp fast ogt float %1265, 0.000000e+00
  br i1 %1990, label %1991, label %1996, !dx.controlflow.hints !90

; <label>:1991                                    ; preds = %1985
  %1992 = fmul fast float %1988, %1142
  %1993 = fmul fast float %1989, %1143
  %1994 = fadd fast float %1992, %1144
  %1995 = fadd fast float %1993, %1145
  br label %1996

; <label>:1996                                    ; preds = %1991, %1985
  %1997 = phi float [ %1994, %1991 ], [ %1988, %1985 ]
  %1998 = phi float [ %1995, %1991 ], [ %1989, %1985 ]
  %1999 = call float @dx.op.unary.f32(i32 84, float %1997)  ; DerivCoarseY(value)
  %2000 = call float @dx.op.unary.f32(i32 84, float %1998)  ; DerivCoarseY(value)
  %2001 = call float @dx.op.unary.f32(i32 83, float %1997)  ; DerivCoarseX(value)
  %2002 = call float @dx.op.unary.f32(i32 83, float %1998)  ; DerivCoarseX(value)
  %2003 = fmul fast float %1589, %2001
  %2004 = fmul fast float %1589, %2002
  %2005 = fmul fast float %1592, %1999
  %2006 = fmul fast float %1592, %2000
  %2007 = icmp ne i32 %1336, -1
  %2008 = and i32 %1970, 65535
  %2009 = icmp eq i32 %1336, %2008
  %2010 = and i1 %2007, %2009
  br i1 %2010, label %2011, label %2029

; <label>:2011                                    ; preds = %1996
  %2012 = call float @dx.op.dot2.f32(i32 54, float %2003, float %2004, float %2003, float %2004)  ; Dot2(ax,ay,bx,by)
  %2013 = call float @dx.op.dot2.f32(i32 54, float %2005, float %2006, float %2005, float %2006)  ; Dot2(ax,ay,bx,by)
  %2014 = call float @dx.op.unary.f32(i32 24, float %2012)  ; Sqrt(value)
  %2015 = call float @dx.op.unary.f32(i32 24, float %2013)  ; Sqrt(value)
  %2016 = call float @dx.op.binary.f32(i32 35, float %2014, float %2015)  ; FMax(a,b)
  %2017 = call float @dx.op.binary.f32(i32 36, float %2014, float %2015)  ; FMin(a,b)
  %2018 = fdiv fast float %2016, %2017
  %2019 = call float @dx.op.unary.f32(i32 28, float %2018)  ; Round_pi(value)
  %2020 = call float @dx.op.binary.f32(i32 36, float %2019, float 4.000000e+00)  ; FMin(a,b)
  %2021 = fmul fast float %2016, 8.192000e+03
  %2022 = fdiv fast float %2021, %2020
  %2023 = call float @dx.op.unary.f32(i32 23, float %2022)  ; Log(value)
  %2024 = fptoui float %2023 to i32
  %2025 = shl i32 %2024, 20
  %2026 = and i32 %2025, 15728640
  %2027 = and i32 %1970, -15728641
  %2028 = or i32 %2026, %2027
  br label %2029

; <label>:2029                                    ; preds = %2011, %1996
  %2030 = phi i32 [ %2028, %2011 ], [ %1970, %1996 ]
  %2031 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1508, %dx.types.Handle %31, float %1997, float %1998, float undef, float undef, i32 0, i32 0, i32 undef, float %2003, float %2004, float undef, float %2005, float %2006, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2032 = extractvalue %dx.types.ResRet.f32 %2031, 0
  %2033 = extractvalue %dx.types.ResRet.f32 %2031, 1
  %2034 = extractvalue %dx.types.ResRet.f32 %2031, 2
  %2035 = extractvalue %dx.types.ResRet.f32 %2031, 3
  %2036 = fmul fast float %2033, 2.000000e+00
  %2037 = fmul fast float %2035, 2.000000e+00
  %2038 = fadd fast float %2036, -1.000000e+00
  %2039 = fadd fast float %2037, -1.000000e+00
  %2040 = fmul fast float %2038, %2038
  %2041 = fcmp fast ogt float %2038, 0.000000e+00
  %2042 = fsub fast float -0.000000e+00, %2040
  %2043 = select i1 %2041, float %2040, float %2042
  %2044 = fmul fast float %2039, %2039
  %2045 = fcmp fast ogt float %2039, 0.000000e+00
  %2046 = fsub fast float -0.000000e+00, %2044
  %2047 = select i1 %2045, float %2044, float %2046
  %2048 = fadd fast float %2043, %2047
  %2049 = fmul fast float %2048, 5.000000e-01
  %2050 = fsub fast float %2043, %2047
  %2051 = fmul fast float %2050, 5.000000e-01
  %2052 = call float @dx.op.unary.f32(i32 6, float %2049)  ; FAbs(value)
  %2053 = fsub fast float 1.000000e+00, %2052
  %2054 = call float @dx.op.unary.f32(i32 6, float %2051)  ; FAbs(value)
  %2055 = fsub fast float %2053, %2054
  %2056 = call float @dx.op.dot3.f32(i32 55, float %2049, float %2051, float %2055, float %2049, float %2051, float %2055)  ; Dot3(ax,ay,az,bx,by,bz)
  %2057 = call float @dx.op.unary.f32(i32 25, float %2056)  ; Rsqrt(value)
  %2058 = fmul fast float %2049, %2057
  %2059 = fmul fast float %2051, %2057
  %2060 = icmp ne i32 %1335, -1
  %2061 = and i32 %2030, 65535
  %2062 = icmp eq i32 %1335, %2061
  %2063 = and i1 %2060, %2062
  br i1 %2063, label %2064, label %2082

; <label>:2064                                    ; preds = %2029
  %2065 = call float @dx.op.dot2.f32(i32 54, float %2003, float %2004, float %2003, float %2004)  ; Dot2(ax,ay,bx,by)
  %2066 = call float @dx.op.dot2.f32(i32 54, float %2005, float %2006, float %2005, float %2006)  ; Dot2(ax,ay,bx,by)
  %2067 = call float @dx.op.unary.f32(i32 24, float %2065)  ; Sqrt(value)
  %2068 = call float @dx.op.unary.f32(i32 24, float %2066)  ; Sqrt(value)
  %2069 = call float @dx.op.binary.f32(i32 35, float %2067, float %2068)  ; FMax(a,b)
  %2070 = call float @dx.op.binary.f32(i32 36, float %2067, float %2068)  ; FMin(a,b)
  %2071 = fdiv fast float %2069, %2070
  %2072 = call float @dx.op.unary.f32(i32 28, float %2071)  ; Round_pi(value)
  %2073 = call float @dx.op.binary.f32(i32 36, float %2072, float 4.000000e+00)  ; FMin(a,b)
  %2074 = fmul fast float %2069, 8.192000e+03
  %2075 = fdiv fast float %2074, %2073
  %2076 = call float @dx.op.unary.f32(i32 23, float %2075)  ; Log(value)
  %2077 = fptoui float %2076 to i32
  %2078 = shl i32 %2077, 20
  %2079 = and i32 %2078, 15728640
  %2080 = and i32 %2030, -15728641
  %2081 = or i32 %2079, %2080
  br label %2082

; <label>:2082                                    ; preds = %2064, %2029
  %2083 = phi i32 [ %2081, %2064 ], [ %2030, %2029 ]
  %2084 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1498, %dx.types.Handle %31, float %1997, float %1998, float undef, float undef, i32 0, i32 0, i32 undef, float %2003, float %2004, float undef, float %2005, float %2006, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2085 = extractvalue %dx.types.ResRet.f32 %2084, 0
  %2086 = extractvalue %dx.types.ResRet.f32 %2084, 1
  %2087 = extractvalue %dx.types.ResRet.f32 %2084, 2
  %2088 = extractvalue %dx.types.ResRet.f32 %2084, 3
  %2089 = fsub fast float 1.000000e+00, %2088
  br i1 %1983, label %2090, label %2093, !dx.controlflow.hints !91

; <label>:2090                                    ; preds = %2082
  %2091 = fsub fast float -0.000000e+00, %2059
  %2092 = fsub fast float -0.000000e+00, %2058
  br label %2093

; <label>:2093                                    ; preds = %2090, %2082
  %2094 = phi float [ %2091, %2090 ], [ %2058, %2082 ]
  %2095 = phi float [ %2092, %2090 ], [ %2059, %2082 ]
  %2096 = fcmp fast ogt float %1235, 0.000000e+00
  br i1 %2096, label %2098, label %2097, !dx.controlflow.hints !92

; <label>:2097                                    ; preds = %2093
  br label %2098

; <label>:2098                                    ; preds = %2097, %2093
  %2099 = phi float [ %1678, %2097 ], [ 5.000000e-01, %2093 ]
  %2100 = phi float [ %1679, %2097 ], [ 5.000000e-01, %2093 ]
  %2101 = phi float [ %1680, %2097 ], [ 5.000000e-01, %2093 ]
  %2102 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1756)  ; FMin(a,b)
  br i1 %2096, label %2104, label %2103, !dx.controlflow.hints !93

; <label>:2103                                    ; preds = %2098
  br label %2104

; <label>:2104                                    ; preds = %2103, %2098
  %2105 = phi float [ %1714, %2103 ], [ 5.000000e-01, %2098 ]
  %2106 = fcmp fast ogt float %1237, 0.000000e+00
  br i1 %2106, label %2107, label %2108, !dx.controlflow.hints !94

; <label>:2107                                    ; preds = %2104
  br label %2108

; <label>:2108                                    ; preds = %2107, %2104
  %2109 = phi float [ %1751, %2107 ], [ 0.000000e+00, %2104 ]
  %2110 = fcmp fast ogt float %1249, 0.000000e+00
  br i1 %2110, label %2112, label %2111, !dx.controlflow.hints !95

; <label>:2111                                    ; preds = %2108
  br label %2112

; <label>:2112                                    ; preds = %2111, %2108
  %2113 = phi float [ 1.000000e+00, %2111 ], [ %1808, %2108 ]
  %2114 = call float @dx.op.unary.f32(i32 24, float %1859)  ; Sqrt(value)
  %2115 = call float @dx.op.unary.f32(i32 24, float %1860)  ; Sqrt(value)
  %2116 = call float @dx.op.unary.f32(i32 24, float %1861)  ; Sqrt(value)
  %2117 = fmul fast float %1244, 2.000000e+00
  %2118 = fcmp fast ogt float %1236, 0.000000e+00
  %2119 = fsub fast float 1.000000e+00, %1247
  %2120 = fadd fast float %1248, 1.000000e+00
  %2121 = fmul fast float %2120, %2119
  %2122 = fsub fast float %1248, %2121
  %2123 = fcmp fast oeq float %1248, 0.000000e+00
  %2124 = select i1 %2123, float 0x3F1A36E2E0000000, float %1248
  br i1 %2118, label %2125, label %2135, !dx.controlflow.hints !96

; <label>:2125                                    ; preds = %2112
  %2126 = fmul fast float %2113, %2109
  %2127 = fadd fast float %2122, %2126
  %2128 = call float @dx.op.unary.f32(i32 7, float %2127)  ; Saturate(value)
  %2129 = fdiv fast float %2128, %2124
  %2130 = call float @dx.op.unary.f32(i32 7, float %2129)  ; Saturate(value)
  %2131 = fmul fast float %2130, 2.000000e+00
  %2132 = fsub fast float 3.000000e+00, %2131
  %2133 = fmul fast float %2130, %2130
  %2134 = fmul fast float %2133, %2132
  br label %2145

; <label>:2135                                    ; preds = %2112
  %2136 = fadd fast float %2122, %2113
  %2137 = call float @dx.op.unary.f32(i32 7, float %2136)  ; Saturate(value)
  %2138 = fdiv fast float %2137, %2124
  %2139 = call float @dx.op.unary.f32(i32 7, float %2138)  ; Saturate(value)
  %2140 = fmul fast float %2139, 2.000000e+00
  %2141 = fsub fast float 3.000000e+00, %2140
  %2142 = fmul fast float %2139, %2139
  %2143 = fmul fast float %2142, %2109
  %2144 = fmul fast float %2143, %2141
  br label %2145

; <label>:2145                                    ; preds = %2135, %2125
  %2146 = phi float [ %2134, %2125 ], [ %2144, %2135 ]
  %2147 = fmul fast float %2117, %1806
  %2148 = fmul fast float %1245, 2.000000e+00
  %2149 = fmul fast float %1246, 2.000000e+00
  %2150 = fmul fast float %1130, 2.000000e+00
  %2151 = fmul fast float %2150, %2114
  %2152 = fmul fast float %1131, 2.000000e+00
  %2153 = fmul fast float %2152, %2115
  %2154 = fmul fast float %1132, 2.000000e+00
  %2155 = fmul fast float %2154, %2116
  %2156 = fmul fast float %2148, %1863
  %2157 = fmul fast float %2151, %2151
  %2158 = fmul fast float %2153, %2153
  %2159 = fmul fast float %2155, %2155
  %2160 = fmul fast float %1868, %2149
  %2161 = fmul fast float %1869, %2149
  %2162 = call float @dx.op.dot3.f32(i32 55, float %2160, float %2161, float 1.000000e+00, float %2160, float %2161, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2163 = call float @dx.op.unary.f32(i32 25, float %2162)  ; Rsqrt(value)
  %2164 = fsub fast float %2147, %2105
  %2165 = fmul fast float %2164, %1172
  %2166 = fmul fast float %2165, %2146
  %2167 = fadd fast float %2166, %2105
  %2168 = fsub fast float %2157, %2099
  %2169 = fsub fast float %2158, %2100
  %2170 = fsub fast float %2159, %2101
  %2171 = fmul fast float %2168, %1133
  %2172 = fmul fast float %2171, %2146
  %2173 = fmul fast float %2169, %1133
  %2174 = fmul fast float %2173, %2146
  %2175 = fmul fast float %2170, %1133
  %2176 = fmul fast float %2175, %2146
  %2177 = fadd fast float %2172, %2099
  %2178 = fadd fast float %2174, %2100
  %2179 = fadd fast float %2176, %2101
  %2180 = fadd fast float %2163, -1.000000e+00
  %2181 = fmul fast float %2146, %2160
  %2182 = fmul fast float %2181, %2163
  %2183 = fmul fast float %2146, %2161
  %2184 = fmul fast float %2183, %2163
  %2185 = fmul fast float %2180, %2146
  %2186 = fadd fast float %2185, 1.000000e+00
  %2187 = fsub fast float %2156, %1194
  %2188 = fmul fast float %2146, %2187
  %2189 = fadd fast float %2188, %1194
  %2190 = fmul fast float %1260, 2.000000e+00
  %2191 = fmul fast float %2146, %1808
  %2192 = fadd fast float %2190, -1.000000e+00
  %2193 = fadd fast float %2192, %2191
  %2194 = call float @dx.op.unary.f32(i32 7, float %2193)  ; Saturate(value)
  %2195 = fsub fast float %1921, %2194
  %2196 = call float @dx.op.unary.f32(i32 7, float %2195)  ; Saturate(value)
  %2197 = fcmp fast ogt float %1260, 0.000000e+00
  br i1 %2197, label %2199, label %2198, !dx.controlflow.hints !97

; <label>:2198                                    ; preds = %2145
  br label %2199

; <label>:2199                                    ; preds = %2198, %2145
  %2200 = phi float [ %1921, %2198 ], [ %2196, %2145 ]
  %2201 = fcmp fast ogt float %1238, 0.000000e+00
  br i1 %2201, label %2202, label %2203, !dx.controlflow.hints !94

; <label>:2202                                    ; preds = %2199
  br label %2203

; <label>:2203                                    ; preds = %2202, %2199
  %2204 = phi float [ %1752, %2202 ], [ 0.000000e+00, %2199 ]
  %2205 = fcmp fast ogt float %1259, 0.000000e+00
  br i1 %2205, label %2207, label %2206, !dx.controlflow.hints !95

; <label>:2206                                    ; preds = %2203
  br label %2207

; <label>:2207                                    ; preds = %2206, %2203
  %2208 = phi float [ 1.000000e+00, %2206 ], [ %2200, %2203 ]
  %2209 = call float @dx.op.unary.f32(i32 24, float %1972)  ; Sqrt(value)
  %2210 = call float @dx.op.unary.f32(i32 24, float %1973)  ; Sqrt(value)
  %2211 = call float @dx.op.unary.f32(i32 24, float %1974)  ; Sqrt(value)
  %2212 = fmul fast float %1254, 2.000000e+00
  %2213 = fsub fast float 1.000000e+00, %1257
  %2214 = fadd fast float %1258, 1.000000e+00
  %2215 = fmul fast float %2214, %2213
  %2216 = fsub fast float %1258, %2215
  %2217 = fcmp fast oeq float %1258, 0.000000e+00
  %2218 = select i1 %2217, float 0x3F1A36E2E0000000, float %1258
  br i1 %2118, label %2219, label %2247, !dx.controlflow.hints !96

; <label>:2219                                    ; preds = %2207
  %2220 = fmul fast float %2208, %2204
  %2221 = fmul fast float %2208, %2204
  %2222 = fmul fast float %2208, %2204
  %2223 = fadd fast float %2216, %2220
  %2224 = fadd fast float %2216, %2221
  %2225 = fadd fast float %2216, %2222
  %2226 = call float @dx.op.unary.f32(i32 7, float %2223)  ; Saturate(value)
  %2227 = call float @dx.op.unary.f32(i32 7, float %2224)  ; Saturate(value)
  %2228 = call float @dx.op.unary.f32(i32 7, float %2225)  ; Saturate(value)
  %2229 = fdiv fast float %2226, %2218
  %2230 = call float @dx.op.unary.f32(i32 7, float %2229)  ; Saturate(value)
  %2231 = fmul fast float %2230, 2.000000e+00
  %2232 = fsub fast float 3.000000e+00, %2231
  %2233 = fmul fast float %2230, %2230
  %2234 = fmul fast float %2233, %2232
  %2235 = fdiv fast float %2227, %2218
  %2236 = call float @dx.op.unary.f32(i32 7, float %2235)  ; Saturate(value)
  %2237 = fmul fast float %2236, 2.000000e+00
  %2238 = fsub fast float 3.000000e+00, %2237
  %2239 = fmul fast float %2236, %2236
  %2240 = fmul fast float %2239, %2238
  %2241 = fdiv fast float %2228, %2218
  %2242 = call float @dx.op.unary.f32(i32 7, float %2241)  ; Saturate(value)
  %2243 = fmul fast float %2242, 2.000000e+00
  %2244 = fsub fast float 3.000000e+00, %2243
  %2245 = fmul fast float %2242, %2242
  %2246 = fmul fast float %2245, %2244
  br label %2275

; <label>:2247                                    ; preds = %2207
  %2248 = fadd fast float %2216, %2208
  %2249 = fadd fast float %2216, %2208
  %2250 = fadd fast float %2216, %2208
  %2251 = call float @dx.op.unary.f32(i32 7, float %2248)  ; Saturate(value)
  %2252 = call float @dx.op.unary.f32(i32 7, float %2249)  ; Saturate(value)
  %2253 = call float @dx.op.unary.f32(i32 7, float %2250)  ; Saturate(value)
  %2254 = fdiv fast float %2251, %2218
  %2255 = call float @dx.op.unary.f32(i32 7, float %2254)  ; Saturate(value)
  %2256 = fmul fast float %2255, 2.000000e+00
  %2257 = fsub fast float 3.000000e+00, %2256
  %2258 = fdiv fast float %2252, %2218
  %2259 = call float @dx.op.unary.f32(i32 7, float %2258)  ; Saturate(value)
  %2260 = fmul fast float %2259, 2.000000e+00
  %2261 = fsub fast float 3.000000e+00, %2260
  %2262 = fdiv fast float %2253, %2218
  %2263 = call float @dx.op.unary.f32(i32 7, float %2262)  ; Saturate(value)
  %2264 = fmul fast float %2263, 2.000000e+00
  %2265 = fsub fast float 3.000000e+00, %2264
  %2266 = fmul fast float %2255, %2255
  %2267 = fmul fast float %2266, %2204
  %2268 = fmul fast float %2267, %2257
  %2269 = fmul fast float %2259, %2259
  %2270 = fmul fast float %2269, %2204
  %2271 = fmul fast float %2270, %2261
  %2272 = fmul fast float %2263, %2263
  %2273 = fmul fast float %2272, %2204
  %2274 = fmul fast float %2273, %2265
  br label %2275

; <label>:2275                                    ; preds = %2247, %2219
  %2276 = phi float [ %2234, %2219 ], [ %2268, %2247 ]
  %2277 = phi float [ %2240, %2219 ], [ %2271, %2247 ]
  %2278 = phi float [ %2246, %2219 ], [ %2274, %2247 ]
  %2279 = fmul fast float %2212, %1919
  %2280 = fmul fast float %1255, 2.000000e+00
  %2281 = fmul fast float %1256, 2.000000e+00
  %2282 = fmul fast float %1138, 2.000000e+00
  %2283 = fmul fast float %2282, %2209
  %2284 = fmul fast float %1139, 2.000000e+00
  %2285 = fmul fast float %2284, %2210
  %2286 = fmul fast float %1140, 2.000000e+00
  %2287 = fmul fast float %2286, %2211
  %2288 = fcmp fast ogt float %1262, 0.000000e+00
  br i1 %2288, label %2290, label %2289, !dx.controlflow.hints !98

; <label>:2289                                    ; preds = %2275
  br label %2290

; <label>:2290                                    ; preds = %2289, %2275
  %2291 = phi float [ 0.000000e+00, %2289 ], [ %2182, %2275 ]
  %2292 = phi float [ 0.000000e+00, %2289 ], [ %2184, %2275 ]
  %2293 = phi float [ 1.000000e+00, %2289 ], [ %2186, %2275 ]
  %2294 = fmul fast float %2280, %1976
  %2295 = fmul fast float %2283, %2283
  %2296 = fmul fast float %2285, %2285
  %2297 = fmul fast float %2287, %2287
  %2298 = fmul fast float %1981, %2281
  %2299 = fmul fast float %1982, %2281
  %2300 = fadd fast float %2291, %2298
  %2301 = fadd fast float %2292, %2299
  %2302 = call float @dx.op.dot3.f32(i32 55, float %2300, float %2301, float %2293, float %2300, float %2301, float %2293)  ; Dot3(ax,ay,az,bx,by,bz)
  %2303 = call float @dx.op.unary.f32(i32 25, float %2302)  ; Rsqrt(value)
  %2304 = fmul fast float %2303, %2300
  %2305 = fmul fast float %2303, %2301
  %2306 = fmul fast float %2303, %2293
  %2307 = fsub fast float %2279, %2167
  %2308 = fmul fast float %2307, %1173
  %2309 = fmul fast float %2308, %2276
  %2310 = fadd fast float %2309, %2167
  %2311 = fsub fast float %2295, %2177
  %2312 = fsub fast float %2296, %2178
  %2313 = fsub fast float %2297, %2179
  %2314 = fmul fast float %2311, %1141
  %2315 = fmul fast float %2314, %2276
  %2316 = fmul fast float %2312, %1141
  %2317 = fmul fast float %2316, %2277
  %2318 = fmul fast float %2313, %1141
  %2319 = fmul fast float %2318, %2278
  %2320 = fadd fast float %2315, %2177
  %2321 = fadd fast float %2317, %2178
  %2322 = fadd fast float %2319, %2179
  %2323 = fsub fast float %2304, %2182
  %2324 = fsub fast float %2305, %2184
  %2325 = fsub fast float %2306, %2186
  %2326 = fmul fast float %2323, %2276
  %2327 = fmul fast float %2324, %2277
  %2328 = fmul fast float %2325, %2278
  %2329 = fadd fast float %2326, %2182
  %2330 = fadd fast float %2327, %2184
  %2331 = fadd fast float %2328, %2186
  %2332 = fsub fast float %2294, %2189
  %2333 = fmul fast float %2276, %2332
  %2334 = fadd fast float %2333, %2189
  %2335 = fcmp fast ogt float %1276, 0.000000e+00
  br i1 %2335, label %2337, label %2336, !dx.controlflow.hints !89

; <label>:2336                                    ; preds = %2290
  br label %2337

; <label>:2337                                    ; preds = %2336, %2290
  %2338 = phi float [ %1582, %2336 ], [ %1583, %2290 ]
  %2339 = phi float [ %1583, %2336 ], [ %1582, %2290 ]
  %2340 = fmul fast float %2338, %1275
  %2341 = fmul fast float %2339, %1275
  %2342 = fcmp fast ogt float %1277, 0.000000e+00
  br i1 %2342, label %2343, label %2348, !dx.controlflow.hints !90

; <label>:2343                                    ; preds = %2337
  %2344 = fmul fast float %2340, %1150
  %2345 = fmul fast float %2341, %1151
  %2346 = fadd fast float %2344, %1152
  %2347 = fadd fast float %2345, %1153
  br label %2348

; <label>:2348                                    ; preds = %2343, %2337
  %2349 = phi float [ %2346, %2343 ], [ %2340, %2337 ]
  %2350 = phi float [ %2347, %2343 ], [ %2341, %2337 ]
  %2351 = call float @dx.op.unary.f32(i32 84, float %2349)  ; DerivCoarseY(value)
  %2352 = call float @dx.op.unary.f32(i32 84, float %2350)  ; DerivCoarseY(value)
  %2353 = call float @dx.op.unary.f32(i32 83, float %2349)  ; DerivCoarseX(value)
  %2354 = call float @dx.op.unary.f32(i32 83, float %2350)  ; DerivCoarseX(value)
  %2355 = fmul fast float %1589, %2353
  %2356 = fmul fast float %1589, %2354
  %2357 = fmul fast float %1592, %2351
  %2358 = fmul fast float %1592, %2352
  %2359 = icmp ne i32 %1342, -1
  %2360 = and i32 %2083, 65535
  %2361 = icmp eq i32 %1342, %2360
  %2362 = and i1 %2359, %2361
  br i1 %2362, label %2363, label %2381

; <label>:2363                                    ; preds = %2348
  %2364 = call float @dx.op.dot2.f32(i32 54, float %2355, float %2356, float %2355, float %2356)  ; Dot2(ax,ay,bx,by)
  %2365 = call float @dx.op.dot2.f32(i32 54, float %2357, float %2358, float %2357, float %2358)  ; Dot2(ax,ay,bx,by)
  %2366 = call float @dx.op.unary.f32(i32 24, float %2364)  ; Sqrt(value)
  %2367 = call float @dx.op.unary.f32(i32 24, float %2365)  ; Sqrt(value)
  %2368 = call float @dx.op.binary.f32(i32 35, float %2366, float %2367)  ; FMax(a,b)
  %2369 = call float @dx.op.binary.f32(i32 36, float %2366, float %2367)  ; FMin(a,b)
  %2370 = fdiv fast float %2368, %2369
  %2371 = call float @dx.op.unary.f32(i32 28, float %2370)  ; Round_pi(value)
  %2372 = call float @dx.op.binary.f32(i32 36, float %2371, float 4.000000e+00)  ; FMin(a,b)
  %2373 = fmul fast float %2368, 8.192000e+03
  %2374 = fdiv fast float %2373, %2372
  %2375 = call float @dx.op.unary.f32(i32 23, float %2374)  ; Log(value)
  %2376 = fptoui float %2375 to i32
  %2377 = shl i32 %2376, 20
  %2378 = and i32 %2377, 15728640
  %2379 = and i32 %2083, -15728641
  %2380 = or i32 %2378, %2379
  br label %2381

; <label>:2381                                    ; preds = %2363, %2348
  %2382 = phi i32 [ %2380, %2363 ], [ %2083, %2348 ]
  %2383 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1528, %dx.types.Handle %31, float %2349, float %2350, float undef, float undef, i32 0, i32 0, i32 undef, float %2355, float %2356, float undef, float %2357, float %2358, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2384 = extractvalue %dx.types.ResRet.f32 %2383, 0
  %2385 = extractvalue %dx.types.ResRet.f32 %2383, 1
  %2386 = extractvalue %dx.types.ResRet.f32 %2383, 2
  %2387 = extractvalue %dx.types.ResRet.f32 %2383, 3
  %2388 = fmul fast float %2385, 2.000000e+00
  %2389 = fmul fast float %2387, 2.000000e+00
  %2390 = fadd fast float %2388, -1.000000e+00
  %2391 = fadd fast float %2389, -1.000000e+00
  %2392 = fmul fast float %2390, %2390
  %2393 = fcmp fast ogt float %2390, 0.000000e+00
  %2394 = fsub fast float -0.000000e+00, %2392
  %2395 = select i1 %2393, float %2392, float %2394
  %2396 = fmul fast float %2391, %2391
  %2397 = fcmp fast ogt float %2391, 0.000000e+00
  %2398 = fsub fast float -0.000000e+00, %2396
  %2399 = select i1 %2397, float %2396, float %2398
  %2400 = fadd fast float %2395, %2399
  %2401 = fmul fast float %2400, 5.000000e-01
  %2402 = fsub fast float %2395, %2399
  %2403 = fmul fast float %2402, 5.000000e-01
  %2404 = call float @dx.op.unary.f32(i32 6, float %2401)  ; FAbs(value)
  %2405 = fsub fast float 1.000000e+00, %2404
  %2406 = call float @dx.op.unary.f32(i32 6, float %2403)  ; FAbs(value)
  %2407 = fsub fast float %2405, %2406
  %2408 = call float @dx.op.dot3.f32(i32 55, float %2401, float %2403, float %2407, float %2401, float %2403, float %2407)  ; Dot3(ax,ay,az,bx,by,bz)
  %2409 = call float @dx.op.unary.f32(i32 25, float %2408)  ; Rsqrt(value)
  %2410 = fmul fast float %2401, %2409
  %2411 = fmul fast float %2403, %2409
  %2412 = icmp ne i32 %1341, -1
  %2413 = and i32 %2382, 65535
  %2414 = icmp eq i32 %1341, %2413
  %2415 = and i1 %2412, %2414
  br i1 %2415, label %2416, label %2434

; <label>:2416                                    ; preds = %2381
  %2417 = call float @dx.op.dot2.f32(i32 54, float %2355, float %2356, float %2355, float %2356)  ; Dot2(ax,ay,bx,by)
  %2418 = call float @dx.op.dot2.f32(i32 54, float %2357, float %2358, float %2357, float %2358)  ; Dot2(ax,ay,bx,by)
  %2419 = call float @dx.op.unary.f32(i32 24, float %2417)  ; Sqrt(value)
  %2420 = call float @dx.op.unary.f32(i32 24, float %2418)  ; Sqrt(value)
  %2421 = call float @dx.op.binary.f32(i32 35, float %2419, float %2420)  ; FMax(a,b)
  %2422 = call float @dx.op.binary.f32(i32 36, float %2419, float %2420)  ; FMin(a,b)
  %2423 = fdiv fast float %2421, %2422
  %2424 = call float @dx.op.unary.f32(i32 28, float %2423)  ; Round_pi(value)
  %2425 = call float @dx.op.binary.f32(i32 36, float %2424, float 4.000000e+00)  ; FMin(a,b)
  %2426 = fmul fast float %2421, 8.192000e+03
  %2427 = fdiv fast float %2426, %2425
  %2428 = call float @dx.op.unary.f32(i32 23, float %2427)  ; Log(value)
  %2429 = fptoui float %2428 to i32
  %2430 = shl i32 %2429, 20
  %2431 = and i32 %2430, 15728640
  %2432 = and i32 %2382, -15728641
  %2433 = or i32 %2431, %2432
  br label %2434

; <label>:2434                                    ; preds = %2416, %2381
  %2435 = phi i32 [ %2433, %2416 ], [ %2382, %2381 ]
  %2436 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1518, %dx.types.Handle %31, float %2349, float %2350, float undef, float undef, i32 0, i32 0, i32 undef, float %2355, float %2356, float undef, float %2357, float %2358, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2437 = extractvalue %dx.types.ResRet.f32 %2436, 0
  %2438 = extractvalue %dx.types.ResRet.f32 %2436, 1
  %2439 = extractvalue %dx.types.ResRet.f32 %2436, 2
  %2440 = extractvalue %dx.types.ResRet.f32 %2436, 3
  %2441 = fsub fast float 1.000000e+00, %2440
  br i1 %2335, label %2442, label %2445, !dx.controlflow.hints !91

; <label>:2442                                    ; preds = %2434
  %2443 = fsub fast float -0.000000e+00, %2411
  %2444 = fsub fast float -0.000000e+00, %2410
  br label %2445

; <label>:2445                                    ; preds = %2442, %2434
  %2446 = phi float [ %2443, %2442 ], [ %2410, %2434 ]
  %2447 = phi float [ %2444, %2442 ], [ %2411, %2434 ]
  %2448 = icmp ne i32 %1318, -1
  %2449 = and i32 %2435, 65535
  %2450 = icmp eq i32 %1318, %2449
  %2451 = and i1 %2448, %2450
  br i1 %2451, label %2452, label %2470

; <label>:2452                                    ; preds = %2445
  %2453 = call float @dx.op.dot2.f32(i32 54, float %1590, float %1591, float %1590, float %1591)  ; Dot2(ax,ay,bx,by)
  %2454 = call float @dx.op.dot2.f32(i32 54, float %1593, float %1594, float %1593, float %1594)  ; Dot2(ax,ay,bx,by)
  %2455 = call float @dx.op.unary.f32(i32 24, float %2453)  ; Sqrt(value)
  %2456 = call float @dx.op.unary.f32(i32 24, float %2454)  ; Sqrt(value)
  %2457 = call float @dx.op.binary.f32(i32 35, float %2455, float %2456)  ; FMax(a,b)
  %2458 = call float @dx.op.binary.f32(i32 36, float %2455, float %2456)  ; FMin(a,b)
  %2459 = fdiv fast float %2457, %2458
  %2460 = call float @dx.op.unary.f32(i32 28, float %2459)  ; Round_pi(value)
  %2461 = call float @dx.op.binary.f32(i32 36, float %2460, float 4.000000e+00)  ; FMin(a,b)
  %2462 = fmul fast float %2457, 8.192000e+03
  %2463 = fdiv fast float %2462, %2461
  %2464 = call float @dx.op.unary.f32(i32 23, float %2463)  ; Log(value)
  %2465 = fptoui float %2464 to i32
  %2466 = shl i32 %2465, 20
  %2467 = and i32 %2466, 15728640
  %2468 = and i32 %2435, -15728641
  %2469 = or i32 %2467, %2468
  br label %2470

; <label>:2470                                    ; preds = %2452, %2445
  %2471 = phi i32 [ %2469, %2452 ], [ %2435, %2445 ]
  %2472 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1408, %dx.types.Handle %31, float %1582, float %1583, float undef, float undef, i32 0, i32 0, i32 undef, float %1590, float %1591, float undef, float %1593, float %1594, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2473 = extractvalue %dx.types.ResRet.f32 %2472, 0
  %2474 = extractvalue %dx.types.ResRet.f32 %2472, 1
  %2475 = extractvalue %dx.types.ResRet.f32 %2472, 2
  %2476 = fmul fast float %1272, 2.000000e+00
  %2477 = fsub fast float %1921, %2191
  %2478 = fmul fast float %2276, %2477
  %2479 = fadd fast float %2478, %2191
  %2480 = fadd fast float %2476, -1.000000e+00
  %2481 = fadd fast float %2480, %2479
  %2482 = fadd fast float %2480, %2191
  %2483 = fadd fast float %2482, %2478
  %2484 = call float @dx.op.unary.f32(i32 7, float %2481)  ; Saturate(value)
  %2485 = call float @dx.op.unary.f32(i32 7, float %2483)  ; Saturate(value)
  %2486 = fsub fast float %2034, %2484
  %2487 = fsub fast float %2034, %2485
  %2488 = call float @dx.op.unary.f32(i32 7, float %2486)  ; Saturate(value)
  %2489 = call float @dx.op.unary.f32(i32 7, float %2487)  ; Saturate(value)
  %2490 = fcmp fast ogt float %1272, 0.000000e+00
  br i1 %2490, label %2492, label %2491, !dx.controlflow.hints !97

; <label>:2491                                    ; preds = %2470
  br label %2492

; <label>:2492                                    ; preds = %2491, %2470
  %2493 = phi float [ %2034, %2491 ], [ %2488, %2470 ]
  %2494 = phi float [ %2034, %2491 ], [ %2489, %2470 ]
  %2495 = fcmp fast ogt float %1239, 0.000000e+00
  br i1 %2495, label %2496, label %2497, !dx.controlflow.hints !94

; <label>:2496                                    ; preds = %2492
  br label %2497

; <label>:2497                                    ; preds = %2496, %2492
  %2498 = phi float [ %1753, %2496 ], [ 0.000000e+00, %2492 ]
  %2499 = fcmp fast ogt float %1271, 0.000000e+00
  br i1 %2499, label %2501, label %2500, !dx.controlflow.hints !95

; <label>:2500                                    ; preds = %2497
  br label %2501

; <label>:2501                                    ; preds = %2500, %2497
  %2502 = phi float [ 1.000000e+00, %2500 ], [ %2493, %2497 ]
  %2503 = phi float [ 1.000000e+00, %2500 ], [ %2494, %2497 ]
  %2504 = call float @dx.op.unary.f32(i32 24, float %2085)  ; Sqrt(value)
  %2505 = call float @dx.op.unary.f32(i32 24, float %2086)  ; Sqrt(value)
  %2506 = call float @dx.op.unary.f32(i32 24, float %2087)  ; Sqrt(value)
  %2507 = fmul fast float %1266, 2.000000e+00
  %2508 = fsub fast float 1.000000e+00, %1269
  %2509 = fadd fast float %1270, 1.000000e+00
  %2510 = fmul fast float %2509, %2508
  %2511 = fsub fast float %1270, %2510
  %2512 = fcmp fast oeq float %1270, 0.000000e+00
  %2513 = select i1 %2512, float 0x3F1A36E2E0000000, float %1270
  br i1 %2118, label %2514, label %2542, !dx.controlflow.hints !96

; <label>:2514                                    ; preds = %2501
  %2515 = fmul fast float %2502, %2498
  %2516 = fmul fast float %2503, %2498
  %2517 = fmul fast float %2503, %2498
  %2518 = fadd fast float %2511, %2515
  %2519 = fadd fast float %2511, %2516
  %2520 = fadd fast float %2511, %2517
  %2521 = call float @dx.op.unary.f32(i32 7, float %2518)  ; Saturate(value)
  %2522 = call float @dx.op.unary.f32(i32 7, float %2519)  ; Saturate(value)
  %2523 = call float @dx.op.unary.f32(i32 7, float %2520)  ; Saturate(value)
  %2524 = fdiv fast float %2521, %2513
  %2525 = call float @dx.op.unary.f32(i32 7, float %2524)  ; Saturate(value)
  %2526 = fmul fast float %2525, 2.000000e+00
  %2527 = fsub fast float 3.000000e+00, %2526
  %2528 = fmul fast float %2525, %2525
  %2529 = fmul fast float %2528, %2527
  %2530 = fdiv fast float %2522, %2513
  %2531 = call float @dx.op.unary.f32(i32 7, float %2530)  ; Saturate(value)
  %2532 = fmul fast float %2531, 2.000000e+00
  %2533 = fsub fast float 3.000000e+00, %2532
  %2534 = fmul fast float %2531, %2531
  %2535 = fmul fast float %2534, %2533
  %2536 = fdiv fast float %2523, %2513
  %2537 = call float @dx.op.unary.f32(i32 7, float %2536)  ; Saturate(value)
  %2538 = fmul fast float %2537, 2.000000e+00
  %2539 = fsub fast float 3.000000e+00, %2538
  %2540 = fmul fast float %2537, %2537
  %2541 = fmul fast float %2540, %2539
  br label %2570

; <label>:2542                                    ; preds = %2501
  %2543 = fadd fast float %2511, %2502
  %2544 = fadd fast float %2511, %2503
  %2545 = fadd fast float %2511, %2503
  %2546 = call float @dx.op.unary.f32(i32 7, float %2543)  ; Saturate(value)
  %2547 = call float @dx.op.unary.f32(i32 7, float %2544)  ; Saturate(value)
  %2548 = call float @dx.op.unary.f32(i32 7, float %2545)  ; Saturate(value)
  %2549 = fdiv fast float %2546, %2513
  %2550 = call float @dx.op.unary.f32(i32 7, float %2549)  ; Saturate(value)
  %2551 = fmul fast float %2550, 2.000000e+00
  %2552 = fsub fast float 3.000000e+00, %2551
  %2553 = fdiv fast float %2547, %2513
  %2554 = call float @dx.op.unary.f32(i32 7, float %2553)  ; Saturate(value)
  %2555 = fmul fast float %2554, 2.000000e+00
  %2556 = fsub fast float 3.000000e+00, %2555
  %2557 = fdiv fast float %2548, %2513
  %2558 = call float @dx.op.unary.f32(i32 7, float %2557)  ; Saturate(value)
  %2559 = fmul fast float %2558, 2.000000e+00
  %2560 = fsub fast float 3.000000e+00, %2559
  %2561 = fmul fast float %2550, %2550
  %2562 = fmul fast float %2561, %2498
  %2563 = fmul fast float %2562, %2552
  %2564 = fmul fast float %2554, %2554
  %2565 = fmul fast float %2564, %2498
  %2566 = fmul fast float %2565, %2556
  %2567 = fmul fast float %2558, %2558
  %2568 = fmul fast float %2567, %2498
  %2569 = fmul fast float %2568, %2560
  br label %2570

; <label>:2570                                    ; preds = %2542, %2514
  %2571 = phi float [ %2529, %2514 ], [ %2563, %2542 ]
  %2572 = phi float [ %2535, %2514 ], [ %2566, %2542 ]
  %2573 = phi float [ %2541, %2514 ], [ %2569, %2542 ]
  %2574 = fmul fast float %2507, %2032
  %2575 = fmul fast float %1267, 2.000000e+00
  %2576 = fmul fast float %1268, 2.000000e+00
  %2577 = fmul fast float %1146, 2.000000e+00
  %2578 = fmul fast float %2577, %2504
  %2579 = fmul fast float %1147, 2.000000e+00
  %2580 = fmul fast float %2579, %2505
  %2581 = fmul fast float %1148, 2.000000e+00
  %2582 = fmul fast float %2581, %2506
  %2583 = fcmp fast ogt float %1274, 0.000000e+00
  br i1 %2583, label %2585, label %2584, !dx.controlflow.hints !98

; <label>:2584                                    ; preds = %2570
  br label %2585

; <label>:2585                                    ; preds = %2584, %2570
  %2586 = phi float [ 0.000000e+00, %2584 ], [ %2329, %2570 ]
  %2587 = phi float [ 0.000000e+00, %2584 ], [ %2330, %2570 ]
  %2588 = phi float [ 1.000000e+00, %2584 ], [ %2331, %2570 ]
  %2589 = fmul fast float %2575, %2089
  %2590 = fmul fast float %2578, %2578
  %2591 = fmul fast float %2580, %2580
  %2592 = fmul fast float %2582, %2582
  %2593 = fmul fast float %2094, %2576
  %2594 = fmul fast float %2095, %2576
  %2595 = fadd fast float %2586, %2593
  %2596 = fadd fast float %2587, %2594
  %2597 = call float @dx.op.dot3.f32(i32 55, float %2595, float %2596, float %2588, float %2595, float %2596, float %2588)  ; Dot3(ax,ay,az,bx,by,bz)
  %2598 = call float @dx.op.unary.f32(i32 25, float %2597)  ; Rsqrt(value)
  %2599 = fmul fast float %2598, %2595
  %2600 = fmul fast float %2598, %2596
  %2601 = fmul fast float %2598, %2588
  %2602 = fsub fast float %2574, %2310
  %2603 = fmul fast float %2602, %1174
  %2604 = fmul fast float %2603, %2571
  %2605 = fadd fast float %2604, %2310
  %2606 = fsub fast float %2590, %2320
  %2607 = fsub fast float %2591, %2321
  %2608 = fsub fast float %2592, %2322
  %2609 = fmul fast float %2606, %1149
  %2610 = fmul fast float %2609, %2571
  %2611 = fmul fast float %2607, %1149
  %2612 = fmul fast float %2611, %2572
  %2613 = fmul fast float %2608, %1149
  %2614 = fmul fast float %2613, %2573
  %2615 = fadd fast float %2610, %2320
  %2616 = fadd fast float %2612, %2321
  %2617 = fadd fast float %2614, %2322
  %2618 = fsub fast float %2599, %2329
  %2619 = fsub fast float %2600, %2330
  %2620 = fsub fast float %2601, %2331
  %2621 = fmul fast float %2618, %2571
  %2622 = fmul fast float %2619, %2572
  %2623 = fmul fast float %2620, %2573
  %2624 = fadd fast float %2621, %2329
  %2625 = fadd fast float %2622, %2330
  %2626 = fadd fast float %2623, %2331
  %2627 = fsub fast float %2589, %2334
  %2628 = fmul fast float %2571, %2627
  %2629 = fadd fast float %2628, %2334
  %2630 = fsub fast float 1.000000e+00, %2102
  %2631 = uitofp i32 %100 to float
  %2632 = fptoui float %2631 to i32
  %2633 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %2632, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2634 = extractvalue %dx.types.ResRet.i32 %2633, 0
  %2635 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2636 = extractvalue %dx.types.CBufRet.f32 %2635, 2
  %2637 = fptoui float %2636 to i32
  %2638 = icmp eq i32 %2634, 0
  %2639 = icmp uge i32 %2634, %2637
  %2640 = or i1 %2638, %2639
  br i1 %2640, label %2647, label %2641

; <label>:2641                                    ; preds = %2585
  %2642 = extractvalue %dx.types.CBufRet.f32 %2635, 1
  %2643 = fptosi float %2642 to i32
  %2644 = shl i32 %2634, 2
  %2645 = mul i32 %2644, %2643
  %2646 = uitofp i32 %2645 to float
  br label %2647

; <label>:2647                                    ; preds = %2641, %2585
  %2648 = phi float [ 0.000000e+00, %2585 ], [ %2646, %2641 ]
  %2649 = call float @dx.op.binary.f32(i32 35, float %2146, float %2276)  ; FMax(a,b)
  %2650 = call float @dx.op.binary.f32(i32 35, float %2146, float %2277)  ; FMax(a,b)
  %2651 = call float @dx.op.binary.f32(i32 35, float %2146, float %2278)  ; FMax(a,b)
  %2652 = call float @dx.op.binary.f32(i32 35, float %2571, float 0.000000e+00)  ; FMax(a,b)
  %2653 = call float @dx.op.binary.f32(i32 35, float %2572, float 0.000000e+00)  ; FMax(a,b)
  %2654 = call float @dx.op.binary.f32(i32 35, float %2573, float 0.000000e+00)  ; FMax(a,b)
  %2655 = call float @dx.op.binary.f32(i32 35, float %2652, float %2649)  ; FMax(a,b)
  %2656 = call float @dx.op.binary.f32(i32 35, float %2653, float %2650)  ; FMax(a,b)
  %2657 = call float @dx.op.binary.f32(i32 35, float %2654, float %2651)  ; FMax(a,b)
  %2658 = fmul fast float %2630, %1199
  %2659 = fmul fast float %1714, 2.000000e+00
  %2660 = fmul fast float %2659, %2605
  %2661 = select i1 %2096, float %2660, float %2605
  %2662 = fsub fast float %2661, %1714
  %2663 = fmul fast float %2655, %2662
  %2664 = fadd fast float %2663, %1714
  %2665 = fmul fast float %1194, 2.000000e+00
  %2666 = fmul fast float %2665, %2629
  %2667 = select i1 %2096, float %2666, float %2629
  %2668 = fsub fast float %2667, %1194
  %2669 = fmul fast float %2655, %2668
  %2670 = fadd fast float %2669, %1194
  %2671 = fmul fast float %1678, 2.000000e+00
  %2672 = fmul fast float %2671, %2615
  %2673 = fmul fast float %1679, 2.000000e+00
  %2674 = fmul fast float %2673, %2616
  %2675 = fmul fast float %1680, 2.000000e+00
  %2676 = fmul fast float %2675, %2617
  %2677 = select i1 %2096, float %2672, float %2615
  %2678 = select i1 %2096, float %2674, float %2616
  %2679 = select i1 %2096, float %2676, float %2617
  %2680 = fsub fast float %2677, %1678
  %2681 = fsub fast float %2678, %1679
  %2682 = fsub fast float %2679, %1680
  %2683 = fmul fast float %2655, %2680
  %2684 = fmul fast float %2656, %2681
  %2685 = fmul fast float %2657, %2682
  %2686 = fadd fast float %2683, %1678
  %2687 = fadd fast float %2684, %1679
  %2688 = fadd fast float %2685, %1680
  %2689 = fmul fast float %1284, 2.000000e+00
  %2690 = fsub fast float %2034, %2479
  %2691 = fmul fast float %2571, %2690
  %2692 = fadd fast float %2689, -1.000000e+00
  %2693 = fadd fast float %2692, %2479
  %2694 = fadd fast float %2693, %2691
  %2695 = call float @dx.op.unary.f32(i32 7, float %2694)  ; Saturate(value)
  %2696 = fsub fast float %2386, %2695
  %2697 = call float @dx.op.unary.f32(i32 7, float %2696)  ; Saturate(value)
  %2698 = fcmp fast ogt float %1284, 0.000000e+00
  br i1 %2698, label %2700, label %2699, !dx.controlflow.hints !97

; <label>:2699                                    ; preds = %2647
  br label %2700

; <label>:2700                                    ; preds = %2699, %2647
  %2701 = phi float [ %2386, %2699 ], [ %2697, %2647 ]
  %2702 = fcmp fast ogt float %1240, 0.000000e+00
  br i1 %2702, label %2703, label %2704, !dx.controlflow.hints !94

; <label>:2703                                    ; preds = %2700
  br label %2704

; <label>:2704                                    ; preds = %2703, %2700
  %2705 = phi float [ %1754, %2703 ], [ 0.000000e+00, %2700 ]
  %2706 = fcmp fast ogt float %1283, 0.000000e+00
  br i1 %2706, label %2708, label %2707, !dx.controlflow.hints !95

; <label>:2707                                    ; preds = %2704
  br label %2708

; <label>:2708                                    ; preds = %2707, %2704
  %2709 = phi float [ 1.000000e+00, %2707 ], [ %2701, %2704 ]
  %2710 = call float @dx.op.unary.f32(i32 24, float %2437)  ; Sqrt(value)
  %2711 = call float @dx.op.unary.f32(i32 24, float %2438)  ; Sqrt(value)
  %2712 = call float @dx.op.unary.f32(i32 24, float %2439)  ; Sqrt(value)
  %2713 = fmul fast float %1278, 2.000000e+00
  %2714 = fsub fast float 1.000000e+00, %1281
  %2715 = fadd fast float %1282, 1.000000e+00
  %2716 = fmul fast float %2715, %2714
  %2717 = fsub fast float %1282, %2716
  %2718 = fcmp fast oeq float %1282, 0.000000e+00
  %2719 = select i1 %2718, float 0x3F1A36E2E0000000, float %1282
  br i1 %2118, label %2720, label %2757, !dx.controlflow.hints !96

; <label>:2720                                    ; preds = %2708
  %2721 = fmul fast float %2709, %2705
  %2722 = fmul fast float %2709, %2705
  %2723 = fmul fast float %2709, %2705
  %2724 = fmul fast float %2709, %2705
  %2725 = fadd fast float %2717, %2721
  %2726 = fadd fast float %2717, %2722
  %2727 = fadd fast float %2717, %2723
  %2728 = fadd fast float %2717, %2724
  %2729 = call float @dx.op.unary.f32(i32 7, float %2725)  ; Saturate(value)
  %2730 = call float @dx.op.unary.f32(i32 7, float %2726)  ; Saturate(value)
  %2731 = call float @dx.op.unary.f32(i32 7, float %2727)  ; Saturate(value)
  %2732 = call float @dx.op.unary.f32(i32 7, float %2728)  ; Saturate(value)
  %2733 = fdiv fast float %2729, %2719
  %2734 = call float @dx.op.unary.f32(i32 7, float %2733)  ; Saturate(value)
  %2735 = fmul fast float %2734, 2.000000e+00
  %2736 = fsub fast float 3.000000e+00, %2735
  %2737 = fmul fast float %2734, %2734
  %2738 = fmul fast float %2737, %2736
  %2739 = fdiv fast float %2730, %2719
  %2740 = call float @dx.op.unary.f32(i32 7, float %2739)  ; Saturate(value)
  %2741 = fmul fast float %2740, 2.000000e+00
  %2742 = fsub fast float 3.000000e+00, %2741
  %2743 = fmul fast float %2740, %2740
  %2744 = fmul fast float %2743, %2742
  %2745 = fdiv fast float %2731, %2719
  %2746 = call float @dx.op.unary.f32(i32 7, float %2745)  ; Saturate(value)
  %2747 = fmul fast float %2746, 2.000000e+00
  %2748 = fsub fast float 3.000000e+00, %2747
  %2749 = fmul fast float %2746, %2746
  %2750 = fmul fast float %2749, %2748
  %2751 = fdiv fast float %2732, %2719
  %2752 = call float @dx.op.unary.f32(i32 7, float %2751)  ; Saturate(value)
  %2753 = fmul fast float %2752, 2.000000e+00
  %2754 = fsub fast float 3.000000e+00, %2753
  %2755 = fmul fast float %2752, %2752
  %2756 = fmul fast float %2755, %2754
  br label %2794

; <label>:2757                                    ; preds = %2708
  %2758 = fadd fast float %2717, %2709
  %2759 = fadd fast float %2717, %2709
  %2760 = fadd fast float %2717, %2709
  %2761 = fadd fast float %2717, %2709
  %2762 = call float @dx.op.unary.f32(i32 7, float %2758)  ; Saturate(value)
  %2763 = call float @dx.op.unary.f32(i32 7, float %2759)  ; Saturate(value)
  %2764 = call float @dx.op.unary.f32(i32 7, float %2760)  ; Saturate(value)
  %2765 = call float @dx.op.unary.f32(i32 7, float %2761)  ; Saturate(value)
  %2766 = fdiv fast float %2762, %2719
  %2767 = call float @dx.op.unary.f32(i32 7, float %2766)  ; Saturate(value)
  %2768 = fmul fast float %2767, 2.000000e+00
  %2769 = fsub fast float 3.000000e+00, %2768
  %2770 = fdiv fast float %2763, %2719
  %2771 = call float @dx.op.unary.f32(i32 7, float %2770)  ; Saturate(value)
  %2772 = fmul fast float %2771, 2.000000e+00
  %2773 = fsub fast float 3.000000e+00, %2772
  %2774 = fdiv fast float %2764, %2719
  %2775 = call float @dx.op.unary.f32(i32 7, float %2774)  ; Saturate(value)
  %2776 = fmul fast float %2775, 2.000000e+00
  %2777 = fsub fast float 3.000000e+00, %2776
  %2778 = fdiv fast float %2765, %2719
  %2779 = call float @dx.op.unary.f32(i32 7, float %2778)  ; Saturate(value)
  %2780 = fmul fast float %2779, 2.000000e+00
  %2781 = fsub fast float 3.000000e+00, %2780
  %2782 = fmul fast float %2767, %2767
  %2783 = fmul fast float %2782, %2705
  %2784 = fmul fast float %2783, %2769
  %2785 = fmul fast float %2771, %2771
  %2786 = fmul fast float %2785, %2705
  %2787 = fmul fast float %2786, %2773
  %2788 = fmul fast float %2775, %2775
  %2789 = fmul fast float %2788, %2705
  %2790 = fmul fast float %2789, %2777
  %2791 = fmul fast float %2779, %2779
  %2792 = fmul fast float %2791, %2705
  %2793 = fmul fast float %2792, %2781
  br label %2794

; <label>:2794                                    ; preds = %2757, %2720
  %2795 = phi float [ %2738, %2720 ], [ %2784, %2757 ]
  %2796 = phi float [ %2744, %2720 ], [ %2787, %2757 ]
  %2797 = phi float [ %2750, %2720 ], [ %2790, %2757 ]
  %2798 = phi float [ %2756, %2720 ], [ %2793, %2757 ]
  %2799 = fmul fast float %2713, %2384
  %2800 = fmul fast float %1279, 2.000000e+00
  %2801 = fmul fast float %1280, 2.000000e+00
  %2802 = fmul fast float %1154, 2.000000e+00
  %2803 = fmul fast float %2802, %2710
  %2804 = fmul fast float %1155, 2.000000e+00
  %2805 = fmul fast float %2804, %2711
  %2806 = fmul fast float %1156, 2.000000e+00
  %2807 = fmul fast float %2806, %2712
  %2808 = fcmp fast ogt float %1286, 0.000000e+00
  br i1 %2808, label %2810, label %2809, !dx.controlflow.hints !98

; <label>:2809                                    ; preds = %2794
  br label %2810

; <label>:2810                                    ; preds = %2809, %2794
  %2811 = phi float [ 0.000000e+00, %2809 ], [ %2624, %2794 ]
  %2812 = phi float [ 0.000000e+00, %2809 ], [ %2625, %2794 ]
  %2813 = phi float [ 1.000000e+00, %2809 ], [ %2626, %2794 ]
  %2814 = fmul fast float %2800, %2441
  %2815 = fmul fast float %2803, %2803
  %2816 = fmul fast float %2805, %2805
  %2817 = fmul fast float %2807, %2807
  %2818 = fmul fast float %2446, %2801
  %2819 = fmul fast float %2447, %2801
  %2820 = fadd fast float %2811, %2818
  %2821 = fadd fast float %2812, %2819
  %2822 = call float @dx.op.dot3.f32(i32 55, float %2820, float %2821, float %2813, float %2820, float %2821, float %2813)  ; Dot3(ax,ay,az,bx,by,bz)
  %2823 = call float @dx.op.unary.f32(i32 25, float %2822)  ; Rsqrt(value)
  %2824 = fmul fast float %2823, %2820
  %2825 = fmul fast float %2823, %2821
  %2826 = fsub fast float %2799, %2664
  %2827 = fmul fast float %2826, %1175
  %2828 = fmul fast float %2827, %2795
  %2829 = fadd fast float %2828, %2664
  %2830 = fsub fast float %2815, %2686
  %2831 = fsub fast float %2816, %2687
  %2832 = fsub fast float %2817, %2688
  %2833 = fmul fast float %2830, %1157
  %2834 = fmul fast float %2833, %2795
  %2835 = fmul fast float %2831, %1157
  %2836 = fmul fast float %2835, %2796
  %2837 = fmul fast float %2832, %1157
  %2838 = fmul fast float %2837, %2797
  %2839 = fadd fast float %2834, %2686
  %2840 = fadd fast float %2836, %2687
  %2841 = fadd fast float %2838, %2688
  %2842 = fsub fast float %2824, %2624
  %2843 = fsub fast float %2825, %2625
  %2844 = fmul fast float %2842, %2795
  %2845 = fmul fast float %2843, %2796
  %2846 = fadd fast float %2844, %2624
  %2847 = fadd fast float %2845, %2625
  %2848 = fsub fast float %2814, %2670
  %2849 = fmul fast float %2795, %2848
  %2850 = fadd fast float %2849, %2670
  %2851 = fsub fast float 1.000000e+00, %1237
  %2852 = fsub fast float 1.000000e+00, %1238
  %2853 = fsub fast float 1.000000e+00, %1239
  %2854 = fsub fast float 1.000000e+00, %1240
  %2855 = fcmp fast oeq float %2648, 0.000000e+00
  br i1 %2855, label %2871, label %2856

; <label>:2856                                    ; preds = %2810
  %2857 = fadd fast float %2648, 8.000000e+00
  %2858 = fptoui float %2857 to i32
  %2859 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1574, i32 %2858, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2860 = extractvalue %dx.types.ResRet.i32 %2859, 0
  %2861 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %2862 = extractvalue %dx.types.CBufRet.f32 %2861, 2
  %2863 = fptoui float %2862 to i32
  %2864 = icmp ult i32 %2860, %2863
  br i1 %2864, label %2865, label %2871

; <label>:2865                                    ; preds = %2856
  %2866 = extractvalue %dx.types.CBufRet.f32 %2861, 1
  %2867 = fptoui float %2866 to i32
  %2868 = shl i32 %2860, 2
  %2869 = mul i32 %2868, %2867
  %2870 = uitofp i32 %2869 to float
  br label %2871

; <label>:2871                                    ; preds = %2865, %2856, %2810
  %2872 = phi float [ 0.000000e+00, %2810 ], [ 0.000000e+00, %2856 ], [ %2870, %2865 ]
  %2873 = call float @dx.op.binary.f32(i32 35, float %1250, float %2851)  ; FMax(a,b)
  %2874 = call float @dx.op.binary.f32(i32 35, float %1261, float %2852)  ; FMax(a,b)
  %2875 = call float @dx.op.binary.f32(i32 35, float %1273, float %2853)  ; FMax(a,b)
  %2876 = call float @dx.op.binary.f32(i32 35, float %1285, float %2854)  ; FMax(a,b)
  %2877 = fadd fast float %2873, -1.000000e+00
  %2878 = fmul fast float %2877, %2146
  %2879 = fadd fast float %2878, 1.000000e+00
  %2880 = fsub fast float %2874, %2879
  %2881 = fmul fast float %2880, %2277
  %2882 = fadd fast float %2881, %2879
  %2883 = fsub fast float %2875, %2882
  %2884 = fmul fast float %2883, %2573
  %2885 = fadd fast float %2884, %2882
  %2886 = fsub fast float %2876, %2885
  %2887 = fmul fast float %2886, %2798
  %2888 = fadd fast float %2887, %2885
  %2889 = fadd fast float %1677, -1.000000e+00
  %2890 = fmul fast float %2888, %1675
  %2891 = fmul fast float %2888, %1676
  %2892 = fmul fast float %2888, %2889
  %2893 = fadd fast float %2892, 1.000000e+00
  %2894 = call float @dx.op.dot3.f32(i32 55, float %2890, float %2891, float %2893, float %2890, float %2891, float %2893)  ; Dot3(ax,ay,az,bx,by,bz)
  %2895 = call float @dx.op.unary.f32(i32 25, float %2894)  ; Rsqrt(value)
  %2896 = fmul fast float %2890, %2895
  %2897 = fmul fast float %2891, %2895
  %2898 = fmul fast float %2893, %2895
  %2899 = fmul fast float %2888, %2658
  %2900 = fadd fast float %2846, %2896
  %2901 = fadd fast float %2847, %2897
  %2902 = call float @dx.op.dot4.f32(i32 56, float %2900, float %2901, float %2898, float 0.000000e+00, float %2900, float %2901, float %2898, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %2903 = call float @dx.op.unary.f32(i32 25, float %2902)  ; Rsqrt(value)
  %2904 = fmul fast float %2900, %2903
  %2905 = fmul fast float %2901, %2903
  %2906 = fmul fast float %2898, %2903
  %2907 = fcmp fast oeq float %2872, 0.000000e+00
  br i1 %2907, label %2917, label %2908

; <label>:2908                                    ; preds = %2871
  %2909 = fadd fast float %2872, 2.400000e+01
  %2910 = fptoui float %2909 to i32
  %2911 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1572, i32 %2910, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2912 = extractvalue %dx.types.ResRet.i32 %2911, 0
  %2913 = lshr i32 %2912, 16
  %2914 = and i32 %2913, 255
  %2915 = uitofp i32 %2914 to float
  %2916 = fmul fast float %2915, 0x3F70101020000000
  br label %2917

; <label>:2917                                    ; preds = %2908, %2871
  %2918 = phi float [ 1.000000e+00, %2871 ], [ %2916, %2908 ]
  %2919 = icmp ne i32 %1319, -1
  %2920 = and i32 %2471, 65535
  %2921 = icmp eq i32 %1319, %2920
  %2922 = and i1 %2919, %2921
  br i1 %2922, label %2923, label %2941

; <label>:2923                                    ; preds = %2917
  %2924 = call float @dx.op.dot2.f32(i32 54, float %1590, float %1591, float %1590, float %1591)  ; Dot2(ax,ay,bx,by)
  %2925 = call float @dx.op.dot2.f32(i32 54, float %1593, float %1594, float %1593, float %1594)  ; Dot2(ax,ay,bx,by)
  %2926 = call float @dx.op.unary.f32(i32 24, float %2924)  ; Sqrt(value)
  %2927 = call float @dx.op.unary.f32(i32 24, float %2925)  ; Sqrt(value)
  %2928 = call float @dx.op.binary.f32(i32 35, float %2926, float %2927)  ; FMax(a,b)
  %2929 = call float @dx.op.binary.f32(i32 36, float %2926, float %2927)  ; FMin(a,b)
  %2930 = fdiv fast float %2928, %2929
  %2931 = call float @dx.op.unary.f32(i32 28, float %2930)  ; Round_pi(value)
  %2932 = call float @dx.op.binary.f32(i32 36, float %2931, float 4.000000e+00)  ; FMin(a,b)
  %2933 = fmul fast float %2928, 8.192000e+03
  %2934 = fdiv fast float %2933, %2932
  %2935 = call float @dx.op.unary.f32(i32 23, float %2934)  ; Log(value)
  %2936 = fptoui float %2935 to i32
  %2937 = shl i32 %2936, 20
  %2938 = and i32 %2937, 15728640
  %2939 = and i32 %2471, -15728641
  %2940 = or i32 %2938, %2939
  br label %2941

; <label>:2941                                    ; preds = %2923, %2917
  %2942 = phi i32 [ %2940, %2923 ], [ %2471, %2917 ]
  %2943 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1418, %dx.types.Handle %31, float %1582, float %1583, float undef, float undef, i32 0, i32 0, i32 undef, float %1590, float %1591, float undef, float %1593, float %1594, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2944 = extractvalue %dx.types.ResRet.f32 %2943, 0
  %2945 = extractvalue %dx.types.ResRet.f32 %2943, 1
  %2946 = extractvalue %dx.types.ResRet.f32 %2943, 2
  %2947 = extractvalue %dx.types.ResRet.f32 %2943, 3
  %2948 = fcmp fast ogt float %1233, 0.000000e+00
  %2949 = select i1 %2948, float %2839, float %1678
  %2950 = select i1 %2948, float %2840, float %1679
  %2951 = select i1 %2948, float %2841, float %1680
  %2952 = select i1 %2948, float %2904, float %1675
  %2953 = select i1 %2948, float %2905, float %1676
  %2954 = select i1 %2948, float %2906, float %1677
  %2955 = fmul fast float %2918, %1208
  %2956 = call float @dx.op.unary.f32(i32 21, float %1207)  ; Exp(value)
  %2957 = fmul fast float %2473, %1112
  %2958 = fmul fast float %2957, %2955
  %2959 = fmul fast float %2958, %2956
  %2960 = fmul fast float %2474, %1113
  %2961 = fmul fast float %2960, %2955
  %2962 = fmul fast float %2961, %2956
  %2963 = fmul fast float %2475, %1114
  %2964 = fmul fast float %2963, %2955
  %2965 = fmul fast float %2964, %2956
  %2966 = fcmp fast ogt float %1209, 0.000000e+00
  br i1 %2966, label %2967, label %3005

; <label>:2967                                    ; preds = %2941
  %2968 = call float @dx.op.binary.f32(i32 35, float %1210, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %2969 = call float @dx.op.unary.f32(i32 23, float %2968)  ; Log(value)
  %2970 = fmul fast float %2969, 3.000000e+00
  %2971 = call float @dx.op.unary.f32(i32 21, float %2970)  ; Exp(value)
  %2972 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2973 = extractvalue %dx.types.CBufRet.f32 %2972, 0
  %2974 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %45, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2975 = extractvalue %dx.types.CBufRet.f32 %2974, 1
  %2976 = fmul fast float %2975, %2973
  %2977 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %2978 = extractvalue %dx.types.CBufRet.i32 %2977, 1
  %2979 = icmp eq i32 %2978, 0
  br i1 %2979, label %2984, label %2980

; <label>:2980                                    ; preds = %2967
  %2981 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %25, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2982 = extractvalue %dx.types.ResRet.i32 %2981, 0
  %2983 = bitcast i32 %2982 to float
  br label %2984

; <label>:2984                                    ; preds = %2980, %2967
  %2985 = phi float [ %2983, %2980 ], [ 1.000000e+00, %2967 ]
  %2986 = fmul fast float %2976, %2985
  %2987 = extractvalue %dx.types.CBufRet.f32 %2974, 0
  %2988 = fmul fast float %2986, %2987
  %2989 = fdiv fast float %2959, %2988
  %2990 = fdiv fast float %2962, %2988
  %2991 = fdiv fast float %2965, %2988
  %2992 = call float @dx.op.binary.f32(i32 35, float %2989, float 0.000000e+00)  ; FMax(a,b)
  %2993 = call float @dx.op.binary.f32(i32 35, float %2990, float 0.000000e+00)  ; FMax(a,b)
  %2994 = call float @dx.op.binary.f32(i32 35, float %2991, float 0.000000e+00)  ; FMax(a,b)
  %2995 = fmul fast float %2971, %2971
  %2996 = fsub fast float %2992, %2959
  %2997 = fsub fast float %2993, %2962
  %2998 = fsub fast float %2994, %2965
  %2999 = fmul fast float %2996, %2995
  %3000 = fmul fast float %2997, %2995
  %3001 = fmul fast float %2998, %2995
  %3002 = fadd fast float %2999, %2959
  %3003 = fadd fast float %3000, %2962
  %3004 = fadd fast float %3001, %2965
  br label %3005

; <label>:3005                                    ; preds = %2984, %2941
  %3006 = phi float [ %3002, %2984 ], [ %2959, %2941 ]
  %3007 = phi float [ %3003, %2984 ], [ %2962, %2941 ]
  %3008 = phi float [ %3004, %2984 ], [ %2965, %2941 ]
  %3009 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3010 = extractvalue %dx.types.CBufRet.f32 %3009, 0
  %3011 = fcmp fast ogt float %1227, 0.000000e+00
  %3012 = select i1 %3011, float %2631, float 0.000000e+00
  %3013 = fmul fast float %3010, 0x3F50624DE0000000
  %3014 = fadd fast float %3013, %3012
  %3015 = fmul fast float %3014, %1223
  %3016 = fcmp fast une float %1221, 1.000000e+00
  br i1 %3016, label %3017, label %3032

; <label>:3017                                    ; preds = %3005
  %3018 = fcmp fast une float %1224, 0.000000e+00
  %3019 = fadd fast float %3015, %2946
  %3020 = fmul fast float %3019, %1226
  %3021 = select i1 %3018, float %3020, float %3015
  %3022 = call float @dx.op.unary.f32(i32 13, float %3021)  ; Sin(value)
  %3023 = fmul fast float %3022, 5.000000e-01
  %3024 = fadd fast float %3023, 5.000000e-01
  %3025 = fadd fast float %1221, -1.000000e+00
  %3026 = fmul fast float %3024, %3025
  %3027 = fadd fast float %3026, 1.000000e+00
  %3028 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3027)  ; FMax(a,b)
  %3029 = fmul fast float %3028, %3006
  %3030 = fmul fast float %3028, %3007
  %3031 = fmul fast float %3028, %3008
  br label %3032

; <label>:3032                                    ; preds = %3017, %3005
  %3033 = phi float [ %3029, %3017 ], [ %3006, %3005 ]
  %3034 = phi float [ %3030, %3017 ], [ %3007, %3005 ]
  %3035 = phi float [ %3031, %3017 ], [ %3008, %3005 ]
  %3036 = fcmp fast une float %1169, 0.000000e+00
  br i1 %3036, label %3037, label %3046

; <label>:3037                                    ; preds = %3032
  %3038 = fadd fast float %2946, %1229
  %3039 = call float @dx.op.binary.f32(i32 35, float %1230, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3040 = fdiv fast float %3038, %3039
  %3041 = call float @dx.op.unary.f32(i32 12, float %3040)  ; Cos(value)
  %3042 = fmul fast float %3041, 5.000000e-01
  %3043 = fadd fast float %3042, 5.000000e-01
  %3044 = fmul fast float %3043, %3043
  %3045 = fmul fast float %3044, %3043
  br label %3062

; <label>:3046                                    ; preds = %3032
  %3047 = fadd fast float %1230, 1.000000e+00
  %3048 = fsub fast float 1.000000e+00, %1229
  %3049 = fmul fast float %3047, %3048
  %3050 = fsub fast float %1230, %3049
  %3051 = fadd fast float %3050, %2946
  %3052 = call float @dx.op.unary.f32(i32 7, float %3051)  ; Saturate(value)
  %3053 = fdiv fast float %3052, %1230
  %3054 = call float @dx.op.unary.f32(i32 7, float %3053)  ; Saturate(value)
  %3055 = fmul fast float %3054, 2.000000e+00
  %3056 = fsub fast float 3.000000e+00, %3055
  %3057 = fmul fast float %3054, %3054
  %3058 = fmul fast float %3057, %3056
  %3059 = fsub fast float 1.000000e+00, %3058
  %3060 = fmul fast float %3058, 4.000000e+00
  %3061 = fmul fast float %3060, %3059
  br label %3062

; <label>:3062                                    ; preds = %3046, %3037
  %3063 = phi float [ %3045, %3037 ], [ %3061, %3046 ]
  %3064 = fmul fast float %3063, %3006
  %3065 = fmul fast float %3063, %3007
  %3066 = fmul fast float %3063, %3008
  %3067 = fcmp fast ogt float %1228, 0.000000e+00
  %3068 = select i1 %3067, float %3064, float %3033
  %3069 = select i1 %3067, float %3065, float %3034
  %3070 = select i1 %3067, float %3066, float %3035
  %3071 = fcmp fast ogt float %1168, 0.000000e+00
  br i1 %3071, label %3072, label %3092

; <label>:3072                                    ; preds = %3062
  %3073 = fcmp fast oeq float %1168, 0.000000e+00
  %3074 = select i1 %3073, float 0x3F1A36E2E0000000, float %1168
  %3075 = fdiv fast float %2946, %3074
  %3076 = call float @dx.op.unary.f32(i32 7, float %3075)  ; Saturate(value)
  %3077 = fmul fast float %3076, 2.000000e+00
  %3078 = fsub fast float 3.000000e+00, %3077
  %3079 = fsub fast float %3006, %3068
  %3080 = fsub fast float %3007, %3069
  %3081 = fsub fast float %3008, %3070
  %3082 = fmul fast float %3076, %3076
  %3083 = fmul fast float %3082, %3079
  %3084 = fmul fast float %3083, %3078
  %3085 = fmul fast float %3082, %3080
  %3086 = fmul fast float %3085, %3078
  %3087 = fmul fast float %3082, %3081
  %3088 = fmul fast float %3087, %3078
  %3089 = fadd fast float %3084, %3068
  %3090 = fadd fast float %3086, %3069
  %3091 = fadd fast float %3088, %3070
  br label %3092

; <label>:3092                                    ; preds = %3072, %3062
  %3093 = phi float [ %3089, %3072 ], [ %3068, %3062 ]
  %3094 = phi float [ %3090, %3072 ], [ %3069, %3062 ]
  %3095 = phi float [ %3091, %3072 ], [ %3070, %3062 ]
  %3096 = call float @dx.op.dot3.f32(i32 55, float %707, float %708, float %709, float %707, float %708, float %709)  ; Dot3(ax,ay,az,bx,by,bz)
  %3097 = call float @dx.op.unary.f32(i32 25, float %3096)  ; Rsqrt(value)
  %3098 = call float @dx.op.dot3.f32(i32 55, float %723, float %724, float %725, float %723, float %724, float %725)  ; Dot3(ax,ay,az,bx,by,bz)
  %3099 = call float @dx.op.unary.f32(i32 25, float %3098)  ; Rsqrt(value)
  %3100 = fmul fast float %3099, %723
  %3101 = fmul fast float %3099, %724
  %3102 = fmul fast float %3099, %725
  %3103 = call float @dx.op.dot3.f32(i32 55, float %743, float %744, float %745, float %743, float %744, float %745)  ; Dot3(ax,ay,az,bx,by,bz)
  %3104 = call float @dx.op.unary.f32(i32 25, float %3103)  ; Rsqrt(value)
  %3105 = fmul fast float %3104, %743
  %3106 = fmul fast float %3104, %744
  %3107 = fmul fast float %3104, %745
  %3108 = fmul fast float %2952, %707
  %3109 = fmul fast float %3108, %3097
  %3110 = call float @dx.op.tertiary.f32(i32 46, float %2953, float %3100, float %3109)  ; FMad(a,b,c)
  %3111 = call float @dx.op.tertiary.f32(i32 46, float %2954, float %3105, float %3110)  ; FMad(a,b,c)
  %3112 = fmul fast float %2952, %708
  %3113 = fmul fast float %3112, %3097
  %3114 = call float @dx.op.tertiary.f32(i32 46, float %2953, float %3101, float %3113)  ; FMad(a,b,c)
  %3115 = call float @dx.op.tertiary.f32(i32 46, float %2954, float %3106, float %3114)  ; FMad(a,b,c)
  %3116 = fmul fast float %2952, %709
  %3117 = fmul fast float %3116, %3097
  %3118 = call float @dx.op.tertiary.f32(i32 46, float %2953, float %3102, float %3117)  ; FMad(a,b,c)
  %3119 = call float @dx.op.tertiary.f32(i32 46, float %2954, float %3107, float %3118)  ; FMad(a,b,c)
  %3120 = call float @dx.op.dot3.f32(i32 55, float %3111, float %3115, float %3119, float %3111, float %3115, float %3119)  ; Dot3(ax,ay,az,bx,by,bz)
  %3121 = call float @dx.op.unary.f32(i32 25, float %3120)  ; Rsqrt(value)
  %3122 = fmul fast float %3121, %3111
  %3123 = fmul fast float %3121, %3115
  %3124 = fmul fast float %3121, %3119
  %3125 = select i1 %2948, float %2829, float %1714
  %3126 = fcmp fast ogt float %1289, 0.000000e+00
  br i1 %3126, label %3127, label %3242

; <label>:3127                                    ; preds = %3092
  %3128 = fsub fast float -0.000000e+00, %184
  %3129 = fsub fast float -0.000000e+00, %185
  %3130 = fsub fast float -0.000000e+00, %186
  %3131 = call float @dx.op.dot3.f32(i32 55, float %3128, float %3129, float %3130, float %3122, float %3123, float %3124)  ; Dot3(ax,ay,az,bx,by,bz)
  %3132 = fmul fast float %2944, %1287
  %3133 = call float @dx.op.unary.f32(i32 7, float %3132)  ; Saturate(value)
  %3134 = call float @dx.op.unary.f32(i32 6, float %3131)  ; FAbs(value)
  %3135 = call float @dx.op.binary.f32(i32 35, float %2950, float %2951)  ; FMax(a,b)
  %3136 = call float @dx.op.binary.f32(i32 35, float %2949, float %3135)  ; FMax(a,b)
  %3137 = call float @dx.op.binary.f32(i32 36, float %2950, float %2951)  ; FMin(a,b)
  %3138 = call float @dx.op.binary.f32(i32 36, float %2949, float %3137)  ; FMin(a,b)
  %3139 = fsub fast float %3136, %3138
  %3140 = fadd fast float %3139, 0x3EB0C6F7A0000000
  %3141 = fcmp fast une float %3136, 0.000000e+00
  %3142 = fdiv fast float %3140, %3136
  %3143 = select i1 %3141, float %3142, float 0.000000e+00
  %3144 = fcmp fast oeq float %2949, %3136
  br i1 %3144, label %3145, label %3148

; <label>:3145                                    ; preds = %3127
  %3146 = fsub fast float %2950, %2951
  %3147 = fdiv fast float %3146, %3140
  br label %3158

; <label>:3148                                    ; preds = %3127
  %3149 = fcmp fast oeq float %2950, %3136
  br i1 %3149, label %3150, label %3154

; <label>:3150                                    ; preds = %3148
  %3151 = fsub fast float %2951, %2949
  %3152 = fdiv fast float %3151, %3140
  %3153 = fadd fast float %3152, 2.000000e+00
  br label %3158

; <label>:3154                                    ; preds = %3148
  %3155 = fsub fast float %2949, %2950
  %3156 = fdiv fast float %3155, %3140
  %3157 = fadd fast float %3156, 4.000000e+00
  br label %3158

; <label>:3158                                    ; preds = %3154, %3150, %3145
  %3159 = phi float [ %3147, %3145 ], [ %3153, %3150 ], [ %3157, %3154 ]
  %3160 = fmul fast float %3159, 0x3FC5555560000000
  %3161 = call float @dx.op.unary.f32(i32 22, float %3160)  ; Frc(value)
  %3162 = fmul fast float %3161, 3.000000e+00
  %3163 = fsub fast float 1.000000e+00, %3162
  %3164 = call float @dx.op.unary.f32(i32 6, float %3163)  ; FAbs(value)
  %3165 = call float @dx.op.unary.f32(i32 7, float %3164)  ; Saturate(value)
  %3166 = fmul fast float %3165, 0x3FBF7CED80000000
  %3167 = fadd fast float %3162, -2.000000e+00
  %3168 = call float @dx.op.unary.f32(i32 6, float %3167)  ; FAbs(value)
  %3169 = call float @dx.op.unary.f32(i32 7, float %3168)  ; Saturate(value)
  %3170 = fsub fast float 0x3FA70A3E00000000, %3166
  %3171 = fmul fast float %3169, %3170
  %3172 = fadd fast float %3171, 0x3FB3F7CE80000000
  %3173 = fmul fast float %3172, %3143
  %3174 = fadd fast float %1288, 0xBF80624C00000000
  %3175 = fadd fast float %3174, %3173
  %3176 = fmul fast float %3134, %3133
  %3177 = fcmp fast ogt float %1176, 0.000000e+00
  %3178 = select i1 %3177, float %3175, float %1288
  %3179 = fadd fast float %3176, -5.000000e-01
  %3180 = fadd fast float %3179, %3178
  %3181 = fmul fast float %3180, 3.500000e+01
  %3182 = fmul fast float %3180, 0x4038D99980000000
  %3183 = fmul fast float %3180, 0x403E733340000000
  %3184 = call float @dx.op.unary.f32(i32 12, float %3182)  ; Cos(value)
  %3185 = call float @dx.op.unary.f32(i32 12, float %3183)  ; Cos(value)
  %3186 = call float @dx.op.unary.f32(i32 12, float %3181)  ; Cos(value)
  %3187 = fmul fast float %3184, -5.000000e-01
  %3188 = fmul fast float %3185, -5.000000e-01
  %3189 = fmul fast float %3186, -5.000000e-01
  %3190 = fadd fast float %3187, 5.000000e-01
  %3191 = fadd fast float %3188, 5.000000e-01
  %3192 = fadd fast float %3189, 5.000000e-01
  %3193 = fmul fast float %3187, %3176
  %3194 = fmul fast float %3188, %3176
  %3195 = fmul fast float %3189, %3176
  %3196 = fsub fast float %3190, %3193
  %3197 = fsub fast float %3191, %3194
  %3198 = fsub fast float %3192, %3195
  %3199 = fmul fast float %2949, 4.000000e+00
  %3200 = fmul fast float %3196, %3196
  %3201 = fmul fast float %3200, %3199
  %3202 = fmul fast float %2950, 4.000000e+00
  %3203 = fmul fast float %3197, %3197
  %3204 = fmul fast float %3203, %3202
  %3205 = fmul fast float %2951, 4.000000e+00
  %3206 = fmul fast float %3198, %3198
  %3207 = fmul fast float %3206, %3205
  %3208 = fcmp fast ogt float %1177, 0.000000e+00
  br i1 %3208, label %3242, label %3209, !dx.controlflow.hints !99

; <label>:3209                                    ; preds = %3158
  br i1 %3177, label %3210, label %3229

; <label>:3210                                    ; preds = %3209
  %3211 = fmul fast float %3198, %3136
  %3212 = fsub fast float %3211, %2951
  %3213 = fmul fast float %3197, %3136
  %3214 = fsub fast float %3213, %2950
  %3215 = fmul fast float %3196, %3136
  %3216 = fsub fast float %3215, %2949
  %3217 = call float @dx.op.unary.f32(i32 6, float %1289)  ; FAbs(value)
  %3218 = fmul fast float %3134, %3134
  %3219 = fmul fast float %3218, %3134
  %3220 = fsub fast float 1.000000e+00, %3219
  %3221 = fmul fast float %3220, %2944
  %3222 = fmul fast float %3221, %3217
  %3223 = fmul fast float %3222, %3216
  %3224 = fmul fast float %3222, %3214
  %3225 = fmul fast float %3222, %3212
  %3226 = fadd fast float %3223, %2949
  %3227 = fadd fast float %3224, %2950
  %3228 = fadd fast float %3225, %2951
  br label %3242

; <label>:3229                                    ; preds = %3209
  %3230 = fsub fast float %3201, %2949
  %3231 = fsub fast float %3204, %2950
  %3232 = fsub fast float %3207, %2951
  %3233 = fmul fast float %3230, %2944
  %3234 = fmul fast float %3233, %1289
  %3235 = fmul fast float %3231, %2944
  %3236 = fmul fast float %3235, %1289
  %3237 = fmul fast float %3232, %2944
  %3238 = fmul fast float %3237, %1289
  %3239 = fadd fast float %3234, %2949
  %3240 = fadd fast float %3236, %2950
  %3241 = fadd fast float %3238, %2951
  br label %3242

; <label>:3242                                    ; preds = %3229, %3210, %3158, %3092
  %3243 = phi float [ %3201, %3158 ], [ %3226, %3210 ], [ %3239, %3229 ], [ %2949, %3092 ]
  %3244 = phi float [ %3204, %3158 ], [ %3227, %3210 ], [ %3240, %3229 ], [ %2950, %3092 ]
  %3245 = phi float [ %3207, %3158 ], [ %3228, %3210 ], [ %3241, %3229 ], [ %2951, %3092 ]
  %3246 = fmul fast float %2945, %1290
  %3247 = fcmp fast ogt float %3246, 0.000000e+00
  br i1 %3247, label %3248, label %3332

; <label>:3248                                    ; preds = %3242
  %3249 = fmul fast float %3122, %1291
  %3250 = fmul fast float %3123, %1291
  %3251 = fmul fast float %3124, %1291
  %3252 = fsub fast float %184, %3249
  %3253 = fsub fast float %185, %3250
  %3254 = fsub fast float %186, %3251
  %3255 = call float @dx.op.dot3.f32(i32 55, float %3252, float %3253, float %3254, float %3252, float %3253, float %3254)  ; Dot3(ax,ay,az,bx,by,bz)
  %3256 = call float @dx.op.unary.f32(i32 25, float %3255)  ; Rsqrt(value)
  %3257 = fmul fast float %3256, %3252
  %3258 = fmul fast float %3256, %3253
  %3259 = fmul fast float %3256, %3254
  %3260 = fdiv fast float %3259, %3257
  %3261 = call float @dx.op.unary.f32(i32 17, float %3260)  ; Atan(value)
  %3262 = fadd fast float %3261, 0x400921FB60000000
  %3263 = fadd fast float %3261, 0xC00921FB60000000
  %3264 = fcmp fast olt float %3257, 0.000000e+00
  %3265 = fcmp fast oeq float %3257, 0.000000e+00
  %3266 = fcmp fast oge float %3259, 0.000000e+00
  %3267 = fcmp fast olt float %3259, 0.000000e+00
  %3268 = and i1 %3264, %3266
  %3269 = select i1 %3268, float %3262, float %3261
  %3270 = and i1 %3264, %3267
  %3271 = select i1 %3270, float %3263, float %3269
  %3272 = and i1 %3265, %3267
  %3273 = and i1 %3265, %3266
  %3274 = fmul fast float %3271, 0x3FC45F3060000000
  %3275 = fadd fast float %3274, 5.000000e-01
  %3276 = select i1 %3272, float 2.500000e-01, float %3275
  %3277 = select i1 %3273, float 7.500000e-01, float %3276
  %3278 = call float @dx.op.unary.f32(i32 22, float %3277)  ; Frc(value)
  %3279 = call float @dx.op.unary.f32(i32 15, float %3258)  ; Acos(value)
  %3280 = fmul fast float %3279, 0x3FD45F3060000000
  %3281 = call float @dx.op.unary.f32(i32 84, float %3278)  ; DerivCoarseY(value)
  %3282 = call float @dx.op.unary.f32(i32 84, float %3280)  ; DerivCoarseY(value)
  %3283 = call float @dx.op.unary.f32(i32 83, float %3278)  ; DerivCoarseX(value)
  %3284 = call float @dx.op.unary.f32(i32 83, float %3280)  ; DerivCoarseX(value)
  %3285 = fmul fast float %1589, %3283
  %3286 = fmul fast float %1589, %3284
  %3287 = fmul fast float %1592, %3281
  %3288 = fmul fast float %1592, %3282
  %3289 = icmp ne i32 %1343, -1
  %3290 = and i32 %2942, 65535
  %3291 = icmp eq i32 %1343, %3290
  %3292 = and i1 %3289, %3291
  br i1 %3292, label %3293, label %3311

; <label>:3293                                    ; preds = %3248
  %3294 = call float @dx.op.dot2.f32(i32 54, float %3285, float %3286, float %3285, float %3286)  ; Dot2(ax,ay,bx,by)
  %3295 = call float @dx.op.dot2.f32(i32 54, float %3287, float %3288, float %3287, float %3288)  ; Dot2(ax,ay,bx,by)
  %3296 = call float @dx.op.unary.f32(i32 24, float %3294)  ; Sqrt(value)
  %3297 = call float @dx.op.unary.f32(i32 24, float %3295)  ; Sqrt(value)
  %3298 = call float @dx.op.binary.f32(i32 35, float %3296, float %3297)  ; FMax(a,b)
  %3299 = call float @dx.op.binary.f32(i32 36, float %3296, float %3297)  ; FMin(a,b)
  %3300 = fdiv fast float %3298, %3299
  %3301 = call float @dx.op.unary.f32(i32 28, float %3300)  ; Round_pi(value)
  %3302 = call float @dx.op.binary.f32(i32 36, float %3301, float 4.000000e+00)  ; FMin(a,b)
  %3303 = fmul fast float %3298, 8.192000e+03
  %3304 = fdiv fast float %3303, %3302
  %3305 = call float @dx.op.unary.f32(i32 23, float %3304)  ; Log(value)
  %3306 = fptoui float %3305 to i32
  %3307 = shl i32 %3306, 20
  %3308 = and i32 %3307, 15728640
  %3309 = and i32 %2942, -15728641
  %3310 = or i32 %3308, %3309
  br label %3311

; <label>:3311                                    ; preds = %3293, %3248
  %3312 = phi i32 [ %3310, %3293 ], [ %2942, %3248 ]
  %3313 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1538, %dx.types.Handle %35, float %3278, float %3280, float undef, float undef, i32 0, i32 0, i32 undef, float %3285, float %3286, float undef, float %3287, float %3288, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3314 = extractvalue %dx.types.ResRet.f32 %3313, 0
  %3315 = extractvalue %dx.types.ResRet.f32 %3313, 1
  %3316 = extractvalue %dx.types.ResRet.f32 %3313, 2
  %3317 = fmul fast float %3243, 2.000000e+00
  %3318 = fmul fast float %3317, %3314
  %3319 = fmul fast float %3244, 2.000000e+00
  %3320 = fmul fast float %3319, %3315
  %3321 = fmul fast float %3245, 2.000000e+00
  %3322 = fmul fast float %3321, %3316
  %3323 = fsub fast float %3318, %3243
  %3324 = fsub fast float %3320, %3244
  %3325 = fsub fast float %3322, %3245
  %3326 = fmul fast float %3323, %3246
  %3327 = fmul fast float %3246, %3324
  %3328 = fmul fast float %3246, %3325
  %3329 = fadd fast float %3326, %3243
  %3330 = fadd fast float %3327, %3244
  %3331 = fadd fast float %3328, %3245
  br label %3332

; <label>:3332                                    ; preds = %3311, %3242
  %3333 = phi i32 [ %3312, %3311 ], [ %2942, %3242 ]
  %3334 = phi float [ %3329, %3311 ], [ %3243, %3242 ]
  %3335 = phi float [ %3330, %3311 ], [ %3244, %3242 ]
  %3336 = phi float [ %3331, %3311 ], [ %3245, %3242 ]
  %3337 = call float @dx.op.dot3.f32(i32 55, float %3122, float %3123, float %3124, float %184, float %185, float %186)  ; Dot3(ax,ay,az,bx,by,bz)
  %3338 = call float @dx.op.unary.f32(i32 6, float %3337)  ; FAbs(value)
  %3339 = fsub fast float 1.000000e+00, %3338
  %3340 = fmul fast float %3339, %3339
  %3341 = fmul fast float %3340, %2947
  %3342 = fmul fast float %3341, %1292
  %3343 = fmul fast float %3334, 7.000000e+00
  %3344 = fmul fast float %3335, 7.000000e+00
  %3345 = fmul fast float %3336, 7.000000e+00
  %3346 = fmul fast float %3343, %3342
  %3347 = fmul fast float %3344, %3342
  %3348 = fmul fast float %3345, %3342
  %3349 = fadd fast float %3346, %3334
  %3350 = fadd fast float %3347, %3335
  %3351 = fadd fast float %3348, %3336
  %3352 = call float @dx.op.unary.f32(i32 7, float %3349)  ; Saturate(value)
  %3353 = call float @dx.op.unary.f32(i32 7, float %3350)  ; Saturate(value)
  %3354 = call float @dx.op.unary.f32(i32 7, float %3351)  ; Saturate(value)
  %3355 = fsub fast float 1.000000e+00, %3341
  %3356 = fmul fast float %3341, %1293
  %3357 = fadd fast float %3355, %3356
  %3358 = fmul fast float %3357, %3125
  %3359 = select i1 %2948, float %2850, float %1194
  %3360 = fmul fast float %1623, 2.000000e+00
  %3361 = fadd fast float %3360, -1.000000e+00
  %3362 = call float @dx.op.unary.f32(i32 7, float %3361)  ; Saturate(value)
  %3363 = fsub fast float 1.000000e+00, %1211
  %3364 = call float @dx.op.unary.f32(i32 7, float %3360)  ; Saturate(value)
  %3365 = fmul fast float %3362, %3363
  %3366 = fmul fast float %3364, %1211
  %3367 = fadd fast float %3366, %3365
  %3368 = fcmp fast une float %1202, 0.000000e+00
  br i1 %3368, label %3369, label %3461

; <label>:3369                                    ; preds = %3332
  %3370 = call float @dx.op.binary.f32(i32 35, float %3093, float %3094)  ; FMax(a,b)
  %3371 = call float @dx.op.binary.f32(i32 35, float %3370, float %3095)  ; FMax(a,b)
  %3372 = call float @dx.op.binary.f32(i32 35, float %2955, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3373 = fmul fast float %2956, %3372
  %3374 = fdiv fast float %3371, %3373
  %3375 = fcmp fast olt float %1115, 1.000000e+00
  br i1 %3375, label %3376, label %3381

; <label>:3376                                    ; preds = %3369
  %3377 = call float @dx.op.binary.f32(i32 35, float %2473, float %2474)  ; FMax(a,b)
  %3378 = call float @dx.op.binary.f32(i32 35, float %3377, float %2475)  ; FMax(a,b)
  %3379 = fcmp fast olt float %3378, %1115
  %3380 = select i1 %3379, float 0.000000e+00, float 1.000000e+00
  br label %3381

; <label>:3381                                    ; preds = %3376, %3369
  %3382 = phi float [ %3380, %3376 ], [ %3374, %3369 ]
  %3383 = call float @dx.op.unary.f32(i32 7, float %3382)  ; Saturate(value)
  %3384 = fcmp fast une float %1204, 0.000000e+00
  br i1 %3384, label %3385, label %3398

; <label>:3385                                    ; preds = %3381
  %3386 = call float @dx.op.binary.f32(i32 35, float %3352, float %3353)  ; FMax(a,b)
  %3387 = call float @dx.op.binary.f32(i32 35, float %3386, float %3354)  ; FMax(a,b)
  %3388 = fsub fast float %1206, %1205
  %3389 = fsub fast float %3387, %1205
  %3390 = fdiv fast float %3389, %3388
  %3391 = call float @dx.op.unary.f32(i32 7, float %3390)  ; Saturate(value)
  %3392 = fmul fast float %3391, 2.000000e+00
  %3393 = fsub fast float 3.000000e+00, %3392
  %3394 = fmul fast float %3391, %3391
  %3395 = fmul fast float %3394, %3382
  %3396 = fmul fast float %3395, %3393
  %3397 = fmul fast float %3396, %3383
  br label %3398

; <label>:3398                                    ; preds = %3385, %3381
  %3399 = phi float [ %3396, %3385 ], [ %3382, %3381 ]
  %3400 = phi float [ %3397, %3385 ], [ %3383, %3381 ]
  %3401 = fcmp fast une float %1203, 0.000000e+00
  br i1 %3401, label %3409, label %3402

; <label>:3402                                    ; preds = %3398
  %3403 = fmul fast float %3400, %3352
  %3404 = fmul fast float %3400, %3353
  %3405 = fmul fast float %3400, %3354
  %3406 = fsub fast float %3352, %3403
  %3407 = fsub fast float %3353, %3404
  %3408 = fsub fast float %3354, %3405
  br label %3409

; <label>:3409                                    ; preds = %3402, %3398
  %3410 = phi float [ %3352, %3398 ], [ %3406, %3402 ]
  %3411 = phi float [ %3353, %3398 ], [ %3407, %3402 ]
  %3412 = phi float [ %3354, %3398 ], [ %3408, %3402 ]
  %3413 = fmul fast float %3352, %2955
  %3414 = fmul fast float %3413, %3399
  %3415 = fmul fast float %3414, %2956
  %3416 = fmul fast float %3353, %2955
  %3417 = fmul fast float %3416, %3399
  %3418 = fmul fast float %3417, %2956
  %3419 = fmul fast float %3354, %2955
  %3420 = fmul fast float %3419, %3399
  %3421 = fmul fast float %3420, %2956
  %3422 = fcmp fast une float %1209, 0.000000e+00
  %3423 = and i1 %3375, %3422
  br i1 %3423, label %3424, label %3461

; <label>:3424                                    ; preds = %3409
  %3425 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3426 = extractvalue %dx.types.CBufRet.f32 %3425, 0
  %3427 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %45, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3428 = extractvalue %dx.types.CBufRet.f32 %3427, 1
  %3429 = fmul fast float %3428, %3426
  %3430 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3431 = extractvalue %dx.types.CBufRet.i32 %3430, 1
  %3432 = icmp eq i32 %3431, 0
  br i1 %3432, label %3437, label %3433

; <label>:3433                                    ; preds = %3424
  %3434 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %25, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3435 = extractvalue %dx.types.ResRet.i32 %3434, 0
  %3436 = bitcast i32 %3435 to float
  br label %3437

; <label>:3437                                    ; preds = %3433, %3424
  %3438 = phi float [ %3436, %3433 ], [ 1.000000e+00, %3424 ]
  %3439 = fmul fast float %3429, %3438
  %3440 = extractvalue %dx.types.CBufRet.f32 %3427, 0
  %3441 = fmul fast float %3439, %3440
  %3442 = fdiv fast float %3415, %3441
  %3443 = fdiv fast float %3418, %3441
  %3444 = fdiv fast float %3421, %3441
  %3445 = call float @dx.op.binary.f32(i32 35, float %3442, float 0.000000e+00)  ; FMax(a,b)
  %3446 = call float @dx.op.binary.f32(i32 35, float %3443, float 0.000000e+00)  ; FMax(a,b)
  %3447 = call float @dx.op.binary.f32(i32 35, float %3444, float 0.000000e+00)  ; FMax(a,b)
  %3448 = call float @dx.op.unary.f32(i32 23, float %1210)  ; Log(value)
  %3449 = fmul fast float %3448, 3.000000e+00
  %3450 = call float @dx.op.unary.f32(i32 21, float %3449)  ; Exp(value)
  %3451 = fmul fast float %3450, %3450
  %3452 = fsub fast float %3445, %3415
  %3453 = fsub fast float %3446, %3418
  %3454 = fsub fast float %3447, %3421
  %3455 = fmul fast float %3451, %3452
  %3456 = fmul fast float %3451, %3453
  %3457 = fmul fast float %3451, %3454
  %3458 = fadd fast float %3455, %3415
  %3459 = fadd fast float %3456, %3418
  %3460 = fadd fast float %3457, %3421
  br label %3461

; <label>:3461                                    ; preds = %3437, %3409, %3332
  %3462 = phi float [ %3458, %3437 ], [ %3415, %3409 ], [ %3093, %3332 ]
  %3463 = phi float [ %3459, %3437 ], [ %3418, %3409 ], [ %3094, %3332 ]
  %3464 = phi float [ %3460, %3437 ], [ %3421, %3409 ], [ %3095, %3332 ]
  %3465 = phi float [ %3410, %3437 ], [ %3410, %3409 ], [ %3352, %3332 ]
  %3466 = phi float [ %3411, %3437 ], [ %3411, %3409 ], [ %3353, %3332 ]
  %3467 = phi float [ %3412, %3437 ], [ %3412, %3409 ], [ %3354, %3332 ]
  %3468 = fmul fast float %3367, %1111
  %3469 = fcmp fast une float %1184, 0.000000e+00
  br i1 %3469, label %3470, label %3667

; <label>:3470                                    ; preds = %3461
  %3471 = call float @dx.op.binary.f32(i32 35, float %1103, float %1104)  ; FMax(a,b)
  %3472 = call float @dx.op.binary.f32(i32 35, float %1102, float %3471)  ; FMax(a,b)
  %3473 = call float @dx.op.binary.f32(i32 36, float %1103, float %1104)  ; FMin(a,b)
  %3474 = call float @dx.op.binary.f32(i32 36, float %1102, float %3473)  ; FMin(a,b)
  %3475 = fsub fast float %3472, %3474
  %3476 = fdiv fast float 1.000000e+00, %3475
  %3477 = fcmp fast oeq float %3475, 0.000000e+00
  %3478 = select i1 %3477, float 0.000000e+00, float %3476
  %3479 = fcmp fast oeq float %1102, %3472
  br i1 %3479, label %3480, label %3483

; <label>:3480                                    ; preds = %3470
  %3481 = fsub fast float %1103, %1104
  %3482 = fmul fast float %3478, %3481
  br label %3493

; <label>:3483                                    ; preds = %3470
  %3484 = fcmp fast oeq float %1103, %3472
  br i1 %3484, label %3485, label %3489

; <label>:3485                                    ; preds = %3483
  %3486 = fsub fast float %1104, %1102
  %3487 = fmul fast float %3478, %3486
  %3488 = fadd fast float %3487, 2.000000e+00
  br label %3493

; <label>:3489                                    ; preds = %3483
  %3490 = fsub fast float %1102, %1103
  %3491 = fmul fast float %3478, %3490
  %3492 = fadd fast float %3491, 4.000000e+00
  br label %3493

; <label>:3493                                    ; preds = %3489, %3485, %3480
  %3494 = phi float [ %3482, %3480 ], [ %3488, %3485 ], [ %3492, %3489 ]
  %3495 = fmul fast float %3494, 0x3FC5555560000000
  %3496 = call float @dx.op.unary.f32(i32 22, float %3495)  ; Frc(value)
  %3497 = call float @dx.op.binary.f32(i32 35, float %3466, float %3467)  ; FMax(a,b)
  %3498 = call float @dx.op.binary.f32(i32 35, float %3465, float %3497)  ; FMax(a,b)
  %3499 = call float @dx.op.binary.f32(i32 36, float %3466, float %3467)  ; FMin(a,b)
  %3500 = call float @dx.op.binary.f32(i32 36, float %3465, float %3499)  ; FMin(a,b)
  %3501 = fsub fast float %3498, %3500
  %3502 = fdiv fast float 1.000000e+00, %3501
  %3503 = fcmp fast oeq float %3501, 0.000000e+00
  %3504 = select i1 %3503, float 0.000000e+00, float %3502
  %3505 = fcmp fast oeq float %3465, %3498
  br i1 %3505, label %3506, label %3509

; <label>:3506                                    ; preds = %3493
  %3507 = fsub fast float %3466, %3467
  %3508 = fmul fast float %3504, %3507
  br label %3519

; <label>:3509                                    ; preds = %3493
  %3510 = fcmp fast oeq float %3466, %3498
  br i1 %3510, label %3511, label %3515

; <label>:3511                                    ; preds = %3509
  %3512 = fsub fast float %3467, %3465
  %3513 = fmul fast float %3504, %3512
  %3514 = fadd fast float %3513, 2.000000e+00
  br label %3519

; <label>:3515                                    ; preds = %3509
  %3516 = fsub fast float %3465, %3466
  %3517 = fmul fast float %3504, %3516
  %3518 = fadd fast float %3517, 4.000000e+00
  br label %3519

; <label>:3519                                    ; preds = %3515, %3511, %3506
  %3520 = phi float [ %3508, %3506 ], [ %3514, %3511 ], [ %3518, %3515 ]
  %3521 = fmul fast float %3520, 0x3FC5555560000000
  %3522 = call float @dx.op.unary.f32(i32 22, float %3521)  ; Frc(value)
  %3523 = fcmp fast ogt float %3496, 5.000000e-01
  %3524 = fsub fast float 1.000000e+00, %3496
  %3525 = select i1 %3523, float %3524, float %3496
  %3526 = fcmp fast ogt float %3522, 5.000000e-01
  %3527 = fsub fast float 1.000000e+00, %3522
  %3528 = select i1 %3526, float %3527, float %3522
  %3529 = fsub fast float %3525, %3528
  %3530 = call float @dx.op.unary.f32(i32 6, float %3529)  ; FAbs(value)
  %3531 = call float @dx.op.binary.f32(i32 35, float %3530, float %1200)  ; FMax(a,b)
  %3532 = fsub fast float %3531, %3530
  %3533 = fmul fast float %3532, %1191
  %3534 = fadd fast float %1186, 1.000000e+00
  %3535 = fsub fast float 1.000000e+00, %1185
  %3536 = fmul fast float %3534, %3535
  %3537 = fsub fast float %3534, %3536
  %3538 = fsub fast float %3537, %3530
  %3539 = fsub fast float %3538, %3533
  %3540 = call float @dx.op.unary.f32(i32 7, float %3539)  ; Saturate(value)
  %3541 = fdiv fast float %3540, %1186
  %3542 = call float @dx.op.unary.f32(i32 7, float %3541)  ; Saturate(value)
  %3543 = fmul fast float %3542, 2.000000e+00
  %3544 = fsub fast float 3.000000e+00, %3543
  %3545 = fmul fast float %3542, %3542
  %3546 = fmul fast float %3545, %3544
  %3547 = fcmp fast une float %3498, 0.000000e+00
  %3548 = fdiv fast float %3501, %3498
  %3549 = select i1 %3547, float %3548, float 0.000000e+00
  br i1 %3505, label %3550, label %3553

; <label>:3550                                    ; preds = %3519
  %3551 = fsub fast float %3466, %3467
  %3552 = fmul fast float %3504, %3551
  br label %3563

; <label>:3553                                    ; preds = %3519
  %3554 = fcmp fast oeq float %3466, %3498
  br i1 %3554, label %3555, label %3559

; <label>:3555                                    ; preds = %3553
  %3556 = fsub fast float %3467, %3465
  %3557 = fmul fast float %3504, %3556
  %3558 = fadd fast float %3557, 2.000000e+00
  br label %3563

; <label>:3559                                    ; preds = %3553
  %3560 = fsub fast float %3465, %3466
  %3561 = fmul fast float %3504, %3560
  %3562 = fadd fast float %3561, 4.000000e+00
  br label %3563

; <label>:3563                                    ; preds = %3559, %3555, %3550
  %3564 = phi float [ %3552, %3550 ], [ %3558, %3555 ], [ %3562, %3559 ]
  %3565 = fmul fast float %3564, 0x3FC5555560000000
  %3566 = call float @dx.op.unary.f32(i32 22, float %3565)  ; Frc(value)
  %3567 = fadd fast float %3566, %1105
  %3568 = fadd fast float %3549, %1106
  %3569 = fadd fast float %3498, %1107
  %3570 = call float @dx.op.unary.f32(i32 22, float %3567)  ; Frc(value)
  %3571 = call float @dx.op.unary.f32(i32 7, float %3570)  ; Saturate(value)
  %3572 = call float @dx.op.unary.f32(i32 7, float %3568)  ; Saturate(value)
  %3573 = call float @dx.op.unary.f32(i32 7, float %3569)  ; Saturate(value)
  %3574 = fadd fast float %3571, 0x3FE5555560000000
  %3575 = fadd fast float %3571, 0x3FD5555560000000
  %3576 = call float @dx.op.unary.f32(i32 22, float %3571)  ; Frc(value)
  %3577 = call float @dx.op.unary.f32(i32 22, float %3574)  ; Frc(value)
  %3578 = call float @dx.op.unary.f32(i32 22, float %3575)  ; Frc(value)
  %3579 = fmul fast float %3576, 2.000000e+00
  %3580 = fmul fast float %3577, 2.000000e+00
  %3581 = fmul fast float %3578, 2.000000e+00
  %3582 = fadd fast float %3579, -1.000000e+00
  %3583 = fadd fast float %3580, -1.000000e+00
  %3584 = fadd fast float %3581, -1.000000e+00
  %3585 = call float @dx.op.unary.f32(i32 6, float %3582)  ; FAbs(value)
  %3586 = call float @dx.op.unary.f32(i32 6, float %3583)  ; FAbs(value)
  %3587 = call float @dx.op.unary.f32(i32 6, float %3584)  ; FAbs(value)
  %3588 = fmul fast float %3585, 3.000000e+00
  %3589 = fmul fast float %3586, 3.000000e+00
  %3590 = fmul fast float %3587, 3.000000e+00
  %3591 = fadd fast float %3588, -1.000000e+00
  %3592 = fadd fast float %3589, -1.000000e+00
  %3593 = fadd fast float %3590, -1.000000e+00
  %3594 = call float @dx.op.unary.f32(i32 7, float %3591)  ; Saturate(value)
  %3595 = call float @dx.op.unary.f32(i32 7, float %3592)  ; Saturate(value)
  %3596 = call float @dx.op.unary.f32(i32 7, float %3593)  ; Saturate(value)
  %3597 = fadd fast float %3594, -1.000000e+00
  %3598 = fadd fast float %3595, -1.000000e+00
  %3599 = fadd fast float %3596, -1.000000e+00
  %3600 = fmul fast float %3597, %3572
  %3601 = fmul fast float %3598, %3572
  %3602 = fmul fast float %3599, %3572
  %3603 = fadd fast float %3600, 1.000000e+00
  %3604 = fadd fast float %3601, 1.000000e+00
  %3605 = fadd fast float %3602, 1.000000e+00
  %3606 = fmul fast float %3603, %3573
  %3607 = fmul fast float %3604, %3573
  %3608 = fmul fast float %3605, %3573
  %3609 = fsub fast float %3606, %3465
  %3610 = fsub fast float %3607, %3466
  %3611 = fsub fast float %3608, %3467
  %3612 = fmul fast float %3609, %3546
  %3613 = fmul fast float %3610, %3546
  %3614 = fmul fast float %3611, %3546
  %3615 = fadd fast float %3612, %3465
  %3616 = fadd fast float %3613, %3466
  %3617 = fadd fast float %3614, %3467
  %3618 = call float @dx.op.dot3.f32(i32 55, float %184, float %185, float %186, float %3122, float %3123, float %3124)  ; Dot3(ax,ay,az,bx,by,bz)
  %3619 = call float @dx.op.unary.f32(i32 6, float %3618)  ; FAbs(value)
  %3620 = fmul fast float %3359, %1188
  %3621 = fmul fast float %3620, %3619
  %3622 = fadd fast float %1189, -5.000000e-01
  %3623 = fadd fast float %3622, %3621
  %3624 = fmul fast float %3623, 3.500000e+01
  %3625 = fmul fast float %3623, 0x4038D99980000000
  %3626 = fmul fast float %3623, 0x403E733340000000
  %3627 = call float @dx.op.unary.f32(i32 12, float %3625)  ; Cos(value)
  %3628 = call float @dx.op.unary.f32(i32 12, float %3626)  ; Cos(value)
  %3629 = call float @dx.op.unary.f32(i32 12, float %3624)  ; Cos(value)
  %3630 = fmul fast float %3627, -5.000000e-01
  %3631 = fmul fast float %3628, -5.000000e-01
  %3632 = fmul fast float %3629, -5.000000e-01
  %3633 = fadd fast float %3630, 5.000000e-01
  %3634 = fadd fast float %3631, 5.000000e-01
  %3635 = fadd fast float %3632, 5.000000e-01
  %3636 = fmul fast float %3630, %3621
  %3637 = fmul fast float %3631, %3621
  %3638 = fmul fast float %3632, %3621
  %3639 = fsub fast float %3633, %3636
  %3640 = fsub fast float %3634, %3637
  %3641 = fsub fast float %3635, %3638
  %3642 = fmul fast float %3359, %1190
  %3643 = fmul fast float %3615, 2.000000e+00
  %3644 = fmul fast float %3639, %3639
  %3645 = fmul fast float %3644, %3643
  %3646 = fmul fast float %3616, 2.000000e+00
  %3647 = fmul fast float %3640, %3640
  %3648 = fmul fast float %3647, %3646
  %3649 = fmul fast float %3617, 2.000000e+00
  %3650 = fmul fast float %3641, %3641
  %3651 = fmul fast float %3650, %3649
  %3652 = fsub fast float %3645, %3615
  %3653 = fsub fast float %3648, %3616
  %3654 = fsub fast float %3651, %3617
  %3655 = fmul fast float %3652, %3642
  %3656 = fmul fast float %3653, %3642
  %3657 = fmul fast float %3654, %3642
  %3658 = fadd fast float %3655, %3615
  %3659 = fadd fast float %3656, %3616
  %3660 = fadd fast float %3657, %3617
  %3661 = fmul fast float %3546, %1192
  %3662 = call float @dx.op.binary.f32(i32 35, float %3359, float %3661)  ; FMax(a,b)
  %3663 = fmul fast float %3358, %1187
  %3664 = fsub fast float %3663, %3358
  %3665 = fmul fast float %3546, %3664
  %3666 = fadd fast float %3665, %3358
  br label %3667

; <label>:3667                                    ; preds = %3563, %3461
  %3668 = phi float [ %3666, %3563 ], [ %3358, %3461 ]
  %3669 = phi float [ %3662, %3563 ], [ %3359, %3461 ]
  %3670 = phi float [ %3658, %3563 ], [ %3465, %3461 ]
  %3671 = phi float [ %3659, %3563 ], [ %3466, %3461 ]
  %3672 = phi float [ %3660, %3563 ], [ %3467, %3461 ]
  %3673 = select i1 %2948, float %2899, float %2658
  %3674 = fsub float 1.000000e+00, %3673
  %3675 = icmp ne i32 %1309, -1
  %3676 = and i32 %3333, 65535
  %3677 = icmp eq i32 %1309, %3676
  %3678 = and i1 %3675, %3677
  br i1 %3678, label %3679, label %3697

; <label>:3679                                    ; preds = %3667
  %3680 = call float @dx.op.dot2.f32(i32 54, float %1685, float %1686, float %1685, float %1686)  ; Dot2(ax,ay,bx,by)
  %3681 = call float @dx.op.dot2.f32(i32 54, float %1687, float %1688, float %1687, float %1688)  ; Dot2(ax,ay,bx,by)
  %3682 = call float @dx.op.unary.f32(i32 24, float %3680)  ; Sqrt(value)
  %3683 = call float @dx.op.unary.f32(i32 24, float %3681)  ; Sqrt(value)
  %3684 = call float @dx.op.binary.f32(i32 35, float %3682, float %3683)  ; FMax(a,b)
  %3685 = call float @dx.op.binary.f32(i32 36, float %3682, float %3683)  ; FMin(a,b)
  %3686 = fdiv fast float %3684, %3685
  %3687 = call float @dx.op.unary.f32(i32 28, float %3686)  ; Round_pi(value)
  %3688 = call float @dx.op.binary.f32(i32 36, float %3687, float 4.000000e+00)  ; FMin(a,b)
  %3689 = fmul fast float %3684, 8.192000e+03
  %3690 = fdiv fast float %3689, %3688
  %3691 = call float @dx.op.unary.f32(i32 23, float %3690)  ; Log(value)
  %3692 = fptoui float %3691 to i32
  %3693 = shl i32 %3692, 20
  %3694 = and i32 %3693, 15728640
  %3695 = and i32 %3333, -15728641
  %3696 = or i32 %3694, %3695
  br label %3697

; <label>:3697                                    ; preds = %3679, %3667
  %3698 = phi i32 [ %3696, %3679 ], [ %3333, %3667 ]
  %3699 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1361, %dx.types.Handle %35, float %698, float %699, float undef, float undef, i32 0, i32 0, i32 undef, float %1685, float %1686, float undef, float %1687, float %1688, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3700 = extractvalue %dx.types.ResRet.f32 %3699, 0
  %3701 = extractvalue %dx.types.ResRet.f32 %3699, 1
  %3702 = extractvalue %dx.types.ResRet.f32 %3699, 2
  %3703 = icmp ne i32 %1310, -1
  %3704 = and i32 %3698, 65535
  %3705 = icmp eq i32 %1310, %3704
  %3706 = and i1 %3703, %3705
  br i1 %3706, label %3707, label %3725

; <label>:3707                                    ; preds = %3697
  %3708 = call float @dx.op.dot2.f32(i32 54, float %1685, float %1686, float %1685, float %1686)  ; Dot2(ax,ay,bx,by)
  %3709 = call float @dx.op.dot2.f32(i32 54, float %1687, float %1688, float %1687, float %1688)  ; Dot2(ax,ay,bx,by)
  %3710 = call float @dx.op.unary.f32(i32 24, float %3708)  ; Sqrt(value)
  %3711 = call float @dx.op.unary.f32(i32 24, float %3709)  ; Sqrt(value)
  %3712 = call float @dx.op.binary.f32(i32 35, float %3710, float %3711)  ; FMax(a,b)
  %3713 = call float @dx.op.binary.f32(i32 36, float %3710, float %3711)  ; FMin(a,b)
  %3714 = fdiv fast float %3712, %3713
  %3715 = call float @dx.op.unary.f32(i32 28, float %3714)  ; Round_pi(value)
  %3716 = call float @dx.op.binary.f32(i32 36, float %3715, float 4.000000e+00)  ; FMin(a,b)
  %3717 = fmul fast float %3712, 8.192000e+03
  %3718 = fdiv fast float %3717, %3716
  %3719 = call float @dx.op.unary.f32(i32 23, float %3718)  ; Log(value)
  %3720 = fptoui float %3719 to i32
  %3721 = shl i32 %3720, 20
  %3722 = and i32 %3721, 15728640
  %3723 = and i32 %3698, -15728641
  %3724 = or i32 %3722, %3723
  br label %3725

; <label>:3725                                    ; preds = %3707, %3697
  %3726 = phi i32 [ %3724, %3707 ], [ %3698, %3697 ]
  %3727 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1369, %dx.types.Handle %35, float %698, float %699, float undef, float undef, i32 0, i32 0, i32 undef, float %1685, float %1686, float undef, float %1687, float %1688, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3728 = extractvalue %dx.types.ResRet.f32 %3727, 3
  %3729 = fcmp fast ult float %1183, 1.000000e+00
  br i1 %3729, label %3921, label %3730

; <label>:3730                                    ; preds = %3725
  %3731 = extractvalue %dx.types.ResRet.f32 %3727, 2
  %3732 = extractvalue %dx.types.ResRet.f32 %3727, 1
  %3733 = extractvalue %dx.types.ResRet.f32 %3727, 0
  %3734 = fmul fast float %3733, 2.000000e+00
  %3735 = fmul fast float %3732, 2.000000e+00
  %3736 = fmul fast float %3731, 2.000000e+00
  %3737 = fadd fast float %3734, -1.000000e+00
  %3738 = fadd fast float %3735, -1.000000e+00
  %3739 = fadd fast float %3736, -1.000000e+00
  %3740 = fmul fast float %1183, 1.600000e+01
  %3741 = fptoui float %3740 to i32
  %3742 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1570, i32 %3741, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3743 = extractvalue %dx.types.ResRet.i32 %3742, 0
  %3744 = extractvalue %dx.types.ResRet.i32 %3742, 1
  %3745 = zext i32 %3743 to i64
  %3746 = zext i32 %3744 to i64
  %3747 = shl nuw i64 %3746, 32
  %3748 = or i64 %3747, %3745
  br label %3749

; <label>:3749                                    ; preds = %3752, %3730
  %3750 = phi i64 [ %3748, %3730 ], [ %3758, %3752 ]
  %3751 = icmp eq i64 %3750, 0
  br i1 %3751, label %3911, label %3752

; <label>:3752                                    ; preds = %3749
  %3753 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3750)  ; FirstbitLo(value)
  %3754 = zext i32 %3753 to i64
  %3755 = and i64 %3754, 63
  %3756 = shl i64 1, %3755
  %3757 = xor i64 %3756, -1
  %3758 = and i64 %3750, %3757
  %3759 = mul i32 %3753, 5
  %3760 = uitofp i32 %3759 to float
  %3761 = fadd fast float %3760, %1183
  %3762 = fadd fast float %3761, 1.000000e+00
  %3763 = fadd fast float %3761, 2.000000e+00
  %3764 = fmul fast float %3763, 1.600000e+01
  %3765 = fptoui float %3764 to i32
  %3766 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1570, i32 %3765, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3767 = extractvalue %dx.types.ResRet.i32 %3766, 0
  %3768 = extractvalue %dx.types.ResRet.i32 %3766, 1
  %3769 = extractvalue %dx.types.ResRet.i32 %3766, 2
  %3770 = extractvalue %dx.types.ResRet.i32 %3766, 3
  %3771 = bitcast i32 %3767 to float
  %3772 = bitcast i32 %3768 to float
  %3773 = bitcast i32 %3769 to float
  %3774 = bitcast i32 %3770 to float
  %3775 = fadd fast float %3761, 3.000000e+00
  %3776 = fmul fast float %3775, 1.600000e+01
  %3777 = fptoui float %3776 to i32
  %3778 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1570, i32 %3777, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3779 = extractvalue %dx.types.ResRet.i32 %3778, 0
  %3780 = extractvalue %dx.types.ResRet.i32 %3778, 1
  %3781 = extractvalue %dx.types.ResRet.i32 %3778, 2
  %3782 = extractvalue %dx.types.ResRet.i32 %3778, 3
  %3783 = bitcast i32 %3779 to float
  %3784 = bitcast i32 %3780 to float
  %3785 = bitcast i32 %3781 to float
  %3786 = bitcast i32 %3782 to float
  %3787 = fadd fast float %3761, 4.000000e+00
  %3788 = fmul fast float %3787, 1.600000e+01
  %3789 = fptoui float %3788 to i32
  %3790 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1570, i32 %3789, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3791 = extractvalue %dx.types.ResRet.i32 %3790, 0
  %3792 = extractvalue %dx.types.ResRet.i32 %3790, 1
  %3793 = extractvalue %dx.types.ResRet.i32 %3790, 2
  %3794 = extractvalue %dx.types.ResRet.i32 %3790, 3
  %3795 = bitcast i32 %3791 to float
  %3796 = bitcast i32 %3792 to float
  %3797 = bitcast i32 %3793 to float
  %3798 = bitcast i32 %3794 to float
  %3799 = fmul fast float %3762, 1.600000e+01
  %3800 = fptoui float %3799 to i32
  %3801 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1570, i32 %3800, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3802 = extractvalue %dx.types.ResRet.i32 %3801, 1
  %3803 = extractvalue %dx.types.ResRet.i32 %3801, 2
  %3804 = bitcast i32 %3802 to float
  %3805 = bitcast i32 %3803 to float
  %3806 = fmul fast float %3771, %3700
  %3807 = call float @dx.op.tertiary.f32(i32 46, float %3701, float %3783, float %3806)  ; FMad(a,b,c)
  %3808 = call float @dx.op.tertiary.f32(i32 46, float %3702, float %3795, float %3807)  ; FMad(a,b,c)
  %3809 = fmul fast float %3772, %3700
  %3810 = call float @dx.op.tertiary.f32(i32 46, float %3701, float %3784, float %3809)  ; FMad(a,b,c)
  %3811 = call float @dx.op.tertiary.f32(i32 46, float %3702, float %3796, float %3810)  ; FMad(a,b,c)
  %3812 = fmul fast float %3773, %3700
  %3813 = call float @dx.op.tertiary.f32(i32 46, float %3701, float %3785, float %3812)  ; FMad(a,b,c)
  %3814 = call float @dx.op.tertiary.f32(i32 46, float %3702, float %3797, float %3813)  ; FMad(a,b,c)
  %3815 = fadd fast float %3774, 1.000000e+00
  %3816 = fadd fast float %3786, 1.000000e+00
  %3817 = fadd fast float %3798, 1.000000e+00
  %3818 = fadd fast float %3815, %3808
  %3819 = fadd fast float %3816, %3811
  %3820 = fadd fast float %3817, %3814
  %3821 = fmul fast float %3818, 5.000000e-01
  %3822 = fmul fast float %3819, 5.000000e-01
  %3823 = fmul fast float %3820, 5.000000e-01
  %3824 = call float @dx.op.unary.f32(i32 27, float %3821)  ; Round_ni(value)
  %3825 = call float @dx.op.unary.f32(i32 27, float %3822)  ; Round_ni(value)
  %3826 = call float @dx.op.unary.f32(i32 27, float %3823)  ; Round_ni(value)
  %3827 = fmul fast float %3824, %3824
  %3828 = fmul fast float %3825, %3825
  %3829 = fadd fast float %3828, %3827
  %3830 = fmul fast float %3826, %3826
  %3831 = fadd fast float %3829, %3830
  %3832 = call float @dx.op.unary.f32(i32 24, float %3831)  ; Sqrt(value)
  %3833 = fcmp fast oeq float %3832, 0.000000e+00
  br i1 %3833, label %3834, label %3749

; <label>:3834                                    ; preds = %3752
  %3835 = call float @dx.op.unary.f32(i32 84, float %3821)  ; DerivCoarseY(value)
  %3836 = call float @dx.op.unary.f32(i32 84, float %3823)  ; DerivCoarseY(value)
  %3837 = call float @dx.op.unary.f32(i32 83, float %3821)  ; DerivCoarseX(value)
  %3838 = call float @dx.op.unary.f32(i32 83, float %3823)  ; DerivCoarseX(value)
  %3839 = fmul fast float %1589, %3837
  %3840 = fmul fast float %1589, %3838
  %3841 = fmul fast float %1592, %3835
  %3842 = fmul fast float %1592, %3836
  %3843 = icmp ne i32 %1311, -1
  %3844 = and i32 %3726, 65535
  %3845 = icmp eq i32 %1311, %3844
  %3846 = and i1 %3843, %3845
  br i1 %3846, label %3847, label %3865

; <label>:3847                                    ; preds = %3834
  %3848 = call float @dx.op.dot2.f32(i32 54, float %3839, float %3840, float %3839, float %3840)  ; Dot2(ax,ay,bx,by)
  %3849 = call float @dx.op.dot2.f32(i32 54, float %3841, float %3842, float %3841, float %3842)  ; Dot2(ax,ay,bx,by)
  %3850 = call float @dx.op.unary.f32(i32 24, float %3848)  ; Sqrt(value)
  %3851 = call float @dx.op.unary.f32(i32 24, float %3849)  ; Sqrt(value)
  %3852 = call float @dx.op.binary.f32(i32 35, float %3850, float %3851)  ; FMax(a,b)
  %3853 = call float @dx.op.binary.f32(i32 36, float %3850, float %3851)  ; FMin(a,b)
  %3854 = fdiv fast float %3852, %3853
  %3855 = call float @dx.op.unary.f32(i32 28, float %3854)  ; Round_pi(value)
  %3856 = call float @dx.op.binary.f32(i32 36, float %3855, float 4.000000e+00)  ; FMin(a,b)
  %3857 = fmul fast float %3852, 8.192000e+03
  %3858 = fdiv fast float %3857, %3856
  %3859 = call float @dx.op.unary.f32(i32 23, float %3858)  ; Log(value)
  %3860 = fptoui float %3859 to i32
  %3861 = shl i32 %3860, 20
  %3862 = and i32 %3861, 15728640
  %3863 = and i32 %3726, -15728641
  %3864 = or i32 %3862, %3863
  br label %3865

; <label>:3865                                    ; preds = %3847, %3834
  %3866 = phi i32 [ %3864, %3847 ], [ %3726, %3834 ]
  %3867 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1378, %dx.types.Handle %30, float %3821, float %3823, float %3804, float undef, i32 0, i32 0, i32 undef, float %3839, float %3840, float undef, float %3841, float %3842, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3868 = fadd fast float %3761, 5.000000e+00
  %3869 = fmul fast float %3868, 1.600000e+01
  %3870 = fptoui float %3869 to i32
  %3871 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1570, i32 %3870, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3872 = extractvalue %dx.types.ResRet.i32 %3871, 0
  %3873 = extractvalue %dx.types.ResRet.i32 %3871, 1
  %3874 = extractvalue %dx.types.ResRet.i32 %3871, 2
  %3875 = bitcast i32 %3872 to float
  %3876 = bitcast i32 %3873 to float
  %3877 = bitcast i32 %3874 to float
  %3878 = call float @dx.op.dot3.f32(i32 55, float %3875, float %3876, float %3877, float %3875, float %3876, float %3877)  ; Dot3(ax,ay,az,bx,by,bz)
  %3879 = call float @dx.op.unary.f32(i32 25, float %3878)  ; Rsqrt(value)
  %3880 = fmul fast float %3875, %3879
  %3881 = fmul fast float %3876, %3879
  %3882 = fmul fast float %3877, %3879
  %3883 = call float @dx.op.dot3.f32(i32 55, float %3880, float %3881, float %3882, float %3737, float %3738, float %3739)  ; Dot3(ax,ay,az,bx,by,bz)
  %3884 = fcmp fast olt float %3883, 0.000000e+00
  br i1 %3884, label %3885, label %3912

; <label>:3885                                    ; preds = %3865
  %3886 = extractvalue %dx.types.ResRet.f32 %3867, 3
  %3887 = extractvalue %dx.types.ResRet.f32 %3867, 2
  %3888 = extractvalue %dx.types.ResRet.f32 %3867, 1
  %3889 = extractvalue %dx.types.ResRet.f32 %3867, 0
  %3890 = fadd fast float %3883, 5.000000e-01
  %3891 = fmul fast float %3890, 0x4014000020000000
  %3892 = call float @dx.op.unary.f32(i32 7, float %3891)  ; Saturate(value)
  %3893 = fmul fast float %3892, 2.000000e+00
  %3894 = fsub fast float 3.000000e+00, %3893
  %3895 = fmul fast float %3892, %3892
  %3896 = fmul fast float %3895, %3894
  %3897 = fsub fast float 1.000000e+00, %3896
  %3898 = fmul fast float %3805, %3728
  %3899 = fmul fast float %3898, %3886
  %3900 = fmul fast float %3899, %3897
  %3901 = fsub fast float %3889, %3670
  %3902 = fsub fast float %3888, %3671
  %3903 = fsub fast float %3887, %3672
  %3904 = fmul fast float %3900, %3901
  %3905 = fmul fast float %3900, %3902
  %3906 = fmul fast float %3900, %3903
  %3907 = fadd fast float %3904, %3670
  %3908 = fadd fast float %3905, %3671
  %3909 = fadd fast float %3906, %3672
  %3910 = fsub fast float 1.000000e+00, %3900
  br label %3912

; <label>:3911                                    ; preds = %3749
  br label %3912

; <label>:3912                                    ; preds = %3911, %3885, %3865
  %3913 = phi i32 [ %3866, %3885 ], [ %3866, %3865 ], [ %3726, %3911 ]
  %3914 = phi float [ %3910, %3885 ], [ 1.000000e+00, %3865 ], [ 1.000000e+00, %3911 ]
  %3915 = phi float [ %3907, %3885 ], [ %3670, %3865 ], [ %3670, %3911 ]
  %3916 = phi float [ %3908, %3885 ], [ %3671, %3865 ], [ %3671, %3911 ]
  %3917 = phi float [ %3909, %3885 ], [ %3672, %3865 ], [ %3672, %3911 ]
  %3918 = fmul fast float %3914, %3462
  %3919 = fmul fast float %3914, %3463
  %3920 = fmul fast float %3914, %3464
  br label %3921

; <label>:3921                                    ; preds = %3912, %3725
  %3922 = phi i32 [ %3913, %3912 ], [ %3726, %3725 ]
  %3923 = phi float [ %3914, %3912 ], [ 1.000000e+00, %3725 ]
  %3924 = phi float [ %3918, %3912 ], [ %3462, %3725 ]
  %3925 = phi float [ %3919, %3912 ], [ %3463, %3725 ]
  %3926 = phi float [ %3920, %3912 ], [ %3464, %3725 ]
  %3927 = phi float [ %3915, %3912 ], [ %3670, %3725 ]
  %3928 = phi float [ %3916, %3912 ], [ %3671, %3725 ]
  %3929 = phi float [ %3917, %3912 ], [ %3672, %3725 ]
  %3930 = fmul fast float %1181, 4.800000e+01
  %3931 = fptosi float %3930 to i32
  %3932 = shl nsw i32 %3931, 2
  %3933 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3932, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3934 = extractvalue %dx.types.ResRet.i32 %3933, 0
  %3935 = extractvalue %dx.types.ResRet.i32 %3933, 1
  %3936 = extractvalue %dx.types.ResRet.i32 %3933, 3
  %3937 = bitcast i32 %3934 to float
  %3938 = bitcast i32 %3935 to float
  %3939 = bitcast i32 %3936 to float
  %3940 = fadd fast float %3930, 4.000000e+00
  %3941 = fptosi float %3940 to i32
  %3942 = shl nsw i32 %3941, 2
  %3943 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3942, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3944 = extractvalue %dx.types.ResRet.i32 %3943, 0
  %3945 = extractvalue %dx.types.ResRet.i32 %3943, 1
  %3946 = bitcast i32 %3944 to float
  %3947 = bitcast i32 %3945 to float
  %3948 = fadd fast float %3930, 8.000000e+00
  %3949 = fptosi float %3948 to i32
  %3950 = shl nsw i32 %3949, 2
  %3951 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3950, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3952 = extractvalue %dx.types.ResRet.i32 %3951, 0
  %3953 = extractvalue %dx.types.ResRet.i32 %3951, 1
  %3954 = extractvalue %dx.types.ResRet.i32 %3951, 2
  %3955 = extractvalue %dx.types.ResRet.i32 %3951, 3
  %3956 = bitcast i32 %3952 to float
  %3957 = bitcast i32 %3953 to float
  %3958 = bitcast i32 %3954 to float
  %3959 = bitcast i32 %3955 to float
  %3960 = fadd fast float %3930, 1.200000e+01
  %3961 = fptosi float %3960 to i32
  %3962 = shl nsw i32 %3961, 2
  %3963 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3962, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3964 = extractvalue %dx.types.ResRet.i32 %3963, 0
  %3965 = extractvalue %dx.types.ResRet.i32 %3963, 1
  %3966 = extractvalue %dx.types.ResRet.i32 %3963, 2
  %3967 = extractvalue %dx.types.ResRet.i32 %3963, 3
  %3968 = bitcast i32 %3964 to float
  %3969 = bitcast i32 %3965 to float
  %3970 = bitcast i32 %3966 to float
  %3971 = bitcast i32 %3967 to float
  %3972 = fadd fast float %3930, 1.600000e+01
  %3973 = fptosi float %3972 to i32
  %3974 = shl nsw i32 %3973, 2
  %3975 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3974, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3976 = extractvalue %dx.types.ResRet.i32 %3975, 0
  %3977 = extractvalue %dx.types.ResRet.i32 %3975, 1
  %3978 = bitcast i32 %3976 to float
  %3979 = bitcast i32 %3977 to float
  %3980 = fadd fast float %3930, 2.000000e+01
  %3981 = fptosi float %3980 to i32
  %3982 = shl nsw i32 %3981, 2
  %3983 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3982, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3984 = extractvalue %dx.types.ResRet.i32 %3983, 0
  %3985 = extractvalue %dx.types.ResRet.i32 %3983, 1
  %3986 = extractvalue %dx.types.ResRet.i32 %3983, 2
  %3987 = extractvalue %dx.types.ResRet.i32 %3983, 3
  %3988 = bitcast i32 %3984 to float
  %3989 = bitcast i32 %3985 to float
  %3990 = bitcast i32 %3986 to float
  %3991 = bitcast i32 %3987 to float
  %3992 = fadd fast float %3930, 2.400000e+01
  %3993 = fptosi float %3992 to i32
  %3994 = shl nsw i32 %3993, 2
  %3995 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %3994, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3996 = extractvalue %dx.types.ResRet.i32 %3995, 0
  %3997 = extractvalue %dx.types.ResRet.i32 %3995, 1
  %3998 = extractvalue %dx.types.ResRet.i32 %3995, 2
  %3999 = bitcast i32 %3996 to float
  %4000 = bitcast i32 %3997 to float
  %4001 = bitcast i32 %3998 to float
  %4002 = fadd fast float %3930, 2.800000e+01
  %4003 = fptosi float %4002 to i32
  %4004 = shl nsw i32 %4003, 2
  %4005 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %4004, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4006 = extractvalue %dx.types.ResRet.i32 %4005, 0
  %4007 = extractvalue %dx.types.ResRet.i32 %4005, 1
  %4008 = extractvalue %dx.types.ResRet.i32 %4005, 2
  %4009 = extractvalue %dx.types.ResRet.i32 %4005, 3
  %4010 = bitcast i32 %4006 to float
  %4011 = bitcast i32 %4007 to float
  %4012 = bitcast i32 %4008 to float
  %4013 = bitcast i32 %4009 to float
  %4014 = fadd fast float %3930, 3.200000e+01
  %4015 = fptosi float %4014 to i32
  %4016 = shl nsw i32 %4015, 2
  %4017 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %4016, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4018 = extractvalue %dx.types.ResRet.i32 %4017, 0
  %4019 = bitcast i32 %4018 to float
  %4020 = fadd fast float %3930, 3.600000e+01
  %4021 = fptosi float %4020 to i32
  %4022 = shl nsw i32 %4021, 2
  %4023 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %4022, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4024 = extractvalue %dx.types.ResRet.i32 %4023, 0
  %4025 = extractvalue %dx.types.ResRet.i32 %4023, 1
  %4026 = extractvalue %dx.types.ResRet.i32 %4023, 2
  %4027 = extractvalue %dx.types.ResRet.i32 %4023, 3
  %4028 = bitcast i32 %4024 to float
  %4029 = bitcast i32 %4025 to float
  %4030 = bitcast i32 %4026 to float
  %4031 = bitcast i32 %4027 to float
  %4032 = fadd fast float %3930, 4.000000e+01
  %4033 = fptosi float %4032 to i32
  %4034 = shl nsw i32 %4033, 2
  %4035 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %4034, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4036 = extractvalue %dx.types.ResRet.i32 %4035, 0
  %4037 = bitcast i32 %4036 to float
  %4038 = fadd fast float %3930, 4.400000e+01
  %4039 = fptosi float %4038 to i32
  %4040 = shl nsw i32 %4039, 2
  %4041 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1568, i32 %4040, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4042 = extractvalue %dx.types.ResRet.i32 %4041, 0
  %4043 = extractvalue %dx.types.ResRet.i32 %4041, 1
  %4044 = extractvalue %dx.types.ResRet.i32 %4041, 2
  %4045 = extractvalue %dx.types.ResRet.i32 %4041, 3
  %4046 = bitcast i32 %4042 to float
  %4047 = bitcast i32 %4043 to float
  %4048 = bitcast i32 %4044 to float
  %4049 = bitcast i32 %4045 to float
  br i1 %2855, label %4072, label %4050

; <label>:4050                                    ; preds = %3921
  %4051 = fptoui float %2648 to i32
  %4052 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1574, i32 %4051, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4053 = extractvalue %dx.types.ResRet.i32 %4052, 0
  %4054 = and i32 %4053, 255
  %4055 = uitofp i32 %4054 to float
  %4056 = fmul fast float %1222, 0x3F70101020000000
  %4057 = fmul fast float %4056, %4055
  %4058 = lshr i32 %4053, 8
  %4059 = and i32 %4058, 255
  %4060 = uitofp i32 %4059 to float
  %4061 = fmul fast float %4060, 0x3F70101020000000
  %4062 = call float @dx.op.binary.f32(i32 35, float %1220, float %4061)  ; FMax(a,b)
  %4063 = lshr i32 %4053, 16
  %4064 = and i32 %4063, 255
  %4065 = uitofp i32 %4064 to float
  %4066 = fmul fast float %4065, 0x3F70101020000000
  %4067 = call float @dx.op.binary.f32(i32 35, float %1217, float %4066)  ; FMax(a,b)
  %4068 = lshr i32 %4053, 24
  %4069 = uitofp i32 %4068 to float
  %4070 = fmul fast float %4069, 0x3F70101020000000
  %4071 = call float @dx.op.binary.f32(i32 35, float %1219, float %4070)  ; FMax(a,b)
  br label %4072

; <label>:4072                                    ; preds = %4050, %3921
  %4073 = phi float [ %1219, %3921 ], [ %4071, %4050 ]
  %4074 = phi float [ %1217, %3921 ], [ %4067, %4050 ]
  %4075 = phi float [ %1220, %3921 ], [ %4062, %4050 ]
  %4076 = phi float [ %1222, %3921 ], [ %4057, %4050 ]
  %4077 = fcmp fast ogt float %1303, 0.000000e+00
  br i1 %4077, label %4078, label %4182

; <label>:4078                                    ; preds = %4072
  %4079 = call float @dx.op.binary.f32(i32 35, float %3928, float %3929)  ; FMax(a,b)
  %4080 = call float @dx.op.binary.f32(i32 35, float %3927, float %4079)  ; FMax(a,b)
  %4081 = call float @dx.op.binary.f32(i32 36, float %3928, float %3929)  ; FMin(a,b)
  %4082 = call float @dx.op.binary.f32(i32 36, float %3927, float %4081)  ; FMin(a,b)
  %4083 = fsub fast float %4080, %4082
  %4084 = fcmp fast une float %4080, 0.000000e+00
  %4085 = fdiv fast float %4083, %4080
  %4086 = select i1 %4084, float %4085, float 0.000000e+00
  %4087 = fdiv fast float 1.000000e+00, %4083
  %4088 = fcmp fast oeq float %4083, 0.000000e+00
  %4089 = select i1 %4088, float 0.000000e+00, float %4087
  %4090 = fcmp fast oeq float %3927, %4080
  br i1 %4090, label %4091, label %4094

; <label>:4091                                    ; preds = %4078
  %4092 = fsub fast float %3928, %3929
  %4093 = fmul fast float %4089, %4092
  br label %4104

; <label>:4094                                    ; preds = %4078
  %4095 = fcmp fast oeq float %3928, %4080
  br i1 %4095, label %4096, label %4100

; <label>:4096                                    ; preds = %4094
  %4097 = fsub fast float %3929, %3927
  %4098 = fmul fast float %4089, %4097
  %4099 = fadd fast float %4098, 2.000000e+00
  br label %4104

; <label>:4100                                    ; preds = %4094
  %4101 = fsub fast float %3927, %3928
  %4102 = fmul fast float %4089, %4101
  %4103 = fadd fast float %4102, 4.000000e+00
  br label %4104

; <label>:4104                                    ; preds = %4100, %4096, %4091
  %4105 = phi float [ %4093, %4091 ], [ %4099, %4096 ], [ %4103, %4100 ]
  %4106 = fmul fast float %4105, 0x3FC5555560000000
  %4107 = call float @dx.op.unary.f32(i32 22, float %4106)  ; Frc(value)
  %4108 = fmul fast float %4107, %1161
  %4109 = fmul fast float %4086, %1162
  %4110 = fmul fast float %4080, %1163
  %4111 = fadd fast float %4108, 0x3FE5555560000000
  %4112 = fadd fast float %4108, 0x3FD5555560000000
  %4113 = call float @dx.op.unary.f32(i32 22, float %4108)  ; Frc(value)
  %4114 = call float @dx.op.unary.f32(i32 22, float %4111)  ; Frc(value)
  %4115 = call float @dx.op.unary.f32(i32 22, float %4112)  ; Frc(value)
  %4116 = fmul fast float %4113, 2.000000e+00
  %4117 = fmul fast float %4114, 2.000000e+00
  %4118 = fmul fast float %4115, 2.000000e+00
  %4119 = fadd fast float %4116, -1.000000e+00
  %4120 = fadd fast float %4117, -1.000000e+00
  %4121 = fadd fast float %4118, -1.000000e+00
  %4122 = call float @dx.op.unary.f32(i32 6, float %4119)  ; FAbs(value)
  %4123 = call float @dx.op.unary.f32(i32 6, float %4120)  ; FAbs(value)
  %4124 = call float @dx.op.unary.f32(i32 6, float %4121)  ; FAbs(value)
  %4125 = fmul fast float %4122, 3.000000e+00
  %4126 = fmul fast float %4123, 3.000000e+00
  %4127 = fmul fast float %4124, 3.000000e+00
  %4128 = fadd fast float %4125, -1.000000e+00
  %4129 = fadd fast float %4126, -1.000000e+00
  %4130 = fadd fast float %4127, -1.000000e+00
  %4131 = call float @dx.op.unary.f32(i32 7, float %4128)  ; Saturate(value)
  %4132 = call float @dx.op.unary.f32(i32 7, float %4129)  ; Saturate(value)
  %4133 = call float @dx.op.unary.f32(i32 7, float %4130)  ; Saturate(value)
  %4134 = fadd fast float %4131, -1.000000e+00
  %4135 = fadd fast float %4132, -1.000000e+00
  %4136 = fadd fast float %4133, -1.000000e+00
  %4137 = fmul fast float %4134, %4109
  %4138 = fmul fast float %4135, %4109
  %4139 = fmul fast float %4136, %4109
  %4140 = fadd fast float %4137, 1.000000e+00
  %4141 = fadd fast float %4138, 1.000000e+00
  %4142 = fadd fast float %4139, 1.000000e+00
  %4143 = fmul fast float %4140, %4110
  %4144 = fmul fast float %4141, %4110
  %4145 = fmul fast float %4142, %4110
  %4146 = fmul fast float %3668, %1301
  %4147 = fsub fast float %4143, %3927
  %4148 = fsub fast float %4144, %3928
  %4149 = fsub fast float %4145, %3929
  %4150 = fmul fast float %4147, %1303
  %4151 = fmul fast float %4148, %1303
  %4152 = fmul fast float %4149, %1303
  %4153 = fadd fast float %4150, %3927
  %4154 = fadd fast float %4151, %3928
  %4155 = fadd fast float %4152, %3929
  %4156 = fsub fast float %4146, %3668
  %4157 = fmul fast float %4156, %1303
  %4158 = fadd fast float %4157, %3668
  %4159 = fsub fast float %3122, %743
  %4160 = fsub fast float %3123, %744
  %4161 = fsub fast float %3124, %745
  %4162 = fmul fast float %4159, %1302
  %4163 = fmul fast float %4160, %1302
  %4164 = fmul fast float %4161, %1302
  %4165 = fsub fast float %743, %3122
  %4166 = fadd fast float %4165, %4162
  %4167 = fsub fast float %744, %3123
  %4168 = fadd fast float %4167, %4163
  %4169 = fsub fast float %745, %3124
  %4170 = fadd fast float %4169, %4164
  %4171 = fmul fast float %4166, %1303
  %4172 = fmul fast float %4168, %1303
  %4173 = fmul fast float %4170, %1303
  %4174 = fadd fast float %4171, %3122
  %4175 = fadd fast float %4172, %3123
  %4176 = fadd fast float %4173, %3124
  %4177 = call float @dx.op.dot3.f32(i32 55, float %4174, float %4175, float %4176, float %4174, float %4175, float %4176)  ; Dot3(ax,ay,az,bx,by,bz)
  %4178 = call float @dx.op.unary.f32(i32 25, float %4177)  ; Rsqrt(value)
  %4179 = fmul fast float %4178, %4174
  %4180 = fmul fast float %4178, %4175
  %4181 = fmul fast float %4178, %4176
  br label %4182

; <label>:4182                                    ; preds = %4104, %4072
  %4183 = phi float [ %4179, %4104 ], [ %3122, %4072 ]
  %4184 = phi float [ %4180, %4104 ], [ %3123, %4072 ]
  %4185 = phi float [ %4181, %4104 ], [ %3124, %4072 ]
  %4186 = phi float [ %4153, %4104 ], [ %3927, %4072 ]
  %4187 = phi float [ %4154, %4104 ], [ %3928, %4072 ]
  %4188 = phi float [ %4155, %4104 ], [ %3929, %4072 ]
  %4189 = phi float [ %4158, %4104 ], [ %3668, %4072 ]
  %4190 = fmul fast float %3923, %3669
  %4191 = fsub fast float %3700, %1119
  %4192 = fsub fast float %3701, %1120
  %4193 = fsub fast float %3702, %1121
  %4194 = fmul fast float %4073, %1294
  %4195 = fmul fast float %3939, %4191
  %4196 = fmul fast float %3939, %4192
  %4197 = fmul fast float %3939, %4193
  %4198 = call float @dx.op.unary.f32(i32 7, float %4194)  ; Saturate(value)
  %4199 = fcmp fast ogt float %4198, 0.000000e+00
  br i1 %4199, label %4200, label %4223

; <label>:4200                                    ; preds = %4182
  %4201 = call float @dx.op.dot3.f32(i32 55, float %3122, float %3123, float %3124, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4202 = fmul fast float %4201, 0x3FC99999A0000000
  %4203 = fmul fast float %4201, 0x3FD3333340000000
  %4204 = fadd fast float %4202, 5.000000e-01
  %4205 = fadd fast float %4204, %4203
  %4206 = call float @dx.op.unary.f32(i32 7, float %4205)  ; Saturate(value)
  %4207 = fmul fast float %4206, %4206
  %4208 = fmul fast float %4207, %4198
  %4209 = fsub fast float 0x3FD9D9D9E0000000, %4186
  %4210 = fsub fast float 0x3FD4141420000000, %4187
  %4211 = fsub fast float 0x3FCD9D9DA0000000, %4188
  %4212 = fmul fast float %4208, %4209
  %4213 = fmul fast float %4208, %4210
  %4214 = fmul fast float %4208, %4211
  %4215 = fadd fast float %4212, %4186
  %4216 = fadd fast float %4213, %4187
  %4217 = fadd fast float %4214, %4188
  %4218 = fsub fast float 1.000000e+00, %4189
  %4219 = fmul fast float %4208, %4218
  %4220 = fadd fast float %4219, %4189
  %4221 = fmul fast float %4208, %4190
  %4222 = fsub fast float %4190, %4221
  br label %4223

; <label>:4223                                    ; preds = %4200, %4182
  %4224 = phi float [ %4222, %4200 ], [ %4190, %4182 ]
  %4225 = phi float [ %4220, %4200 ], [ %4189, %4182 ]
  %4226 = phi float [ %4215, %4200 ], [ %4186, %4182 ]
  %4227 = phi float [ %4216, %4200 ], [ %4187, %4182 ]
  %4228 = phi float [ %4217, %4200 ], [ %4188, %4182 ]
  %4229 = phi float [ %4208, %4200 ], [ 0.000000e+00, %4182 ]
  %4230 = fsub fast float 1.000000e+00, %4229
  %4231 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6, i32 %2632, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4232 = extractvalue %dx.types.ResRet.f32 %4231, 3
  %4233 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6, i32 %2632, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4234 = extractvalue %dx.types.ResRet.f32 %4233, 3
  %4235 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6, i32 %2632, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4236 = extractvalue %dx.types.ResRet.f32 %4235, 3
  %4237 = fcmp fast ogt float %4019, 0.000000e+00
  %4238 = fcmp fast ogt float %4037, 0.000000e+00
  %4239 = or i1 %4237, %4238
  %4240 = fcmp fast ogt float %4047, 0.000000e+00
  %4241 = or i1 %4239, %4240
  br i1 %4241, label %4242, label %4386

; <label>:4242                                    ; preds = %4223
  %4243 = fadd fast float %4197, %1118
  %4244 = fadd fast float %4196, %1117
  %4245 = fadd fast float %4195, %1116
  %4246 = call float @dx.op.dot3.f32(i32 55, float %4010, float %4011, float %4012, float %4245, float %4244, float %4243)  ; Dot3(ax,ay,az,bx,by,bz)
  %4247 = fsub fast float %4246, %4013
  %4248 = fdiv fast float %4247, %4046
  %4249 = call float @dx.op.unary.f32(i32 7, float %4248)  ; Saturate(value)
  %4250 = fmul fast float %4249, 2.000000e+00
  %4251 = fsub fast float 3.000000e+00, %4250
  %4252 = fmul fast float %4249, %4249
  %4253 = fmul fast float %4252, %4251
  %4254 = fsub fast float 1.000000e+00, %4253
  %4255 = fmul fast float %4254, %4019
  %4256 = fcmp fast olt float %3937, 1.000000e+00
  %4257 = fcmp fast ogt float %4001, 0.000000e+00
  %4258 = or i1 %4256, %4257
  br i1 %4258, label %4259, label %4330

; <label>:4259                                    ; preds = %4242
  %4260 = fmul fast float %1182, %648
  %4261 = fmul fast float %1182, %649
  %4262 = call float @dx.op.unary.f32(i32 84, float %4260)  ; DerivCoarseY(value)
  %4263 = call float @dx.op.unary.f32(i32 84, float %4261)  ; DerivCoarseY(value)
  %4264 = call float @dx.op.unary.f32(i32 83, float %4260)  ; DerivCoarseX(value)
  %4265 = call float @dx.op.unary.f32(i32 83, float %4261)  ; DerivCoarseX(value)
  %4266 = fmul fast float %1589, %4264
  %4267 = fmul fast float %1589, %4265
  %4268 = fmul fast float %1592, %4262
  %4269 = fmul fast float %1592, %4263
  %4270 = icmp ne i32 %1312, -1
  %4271 = and i32 %3922, 65535
  %4272 = icmp eq i32 %1312, %4271
  %4273 = and i1 %4270, %4272
  br i1 %4273, label %4274, label %4292

; <label>:4274                                    ; preds = %4259
  %4275 = call float @dx.op.dot2.f32(i32 54, float %4266, float %4267, float %4266, float %4267)  ; Dot2(ax,ay,bx,by)
  %4276 = call float @dx.op.dot2.f32(i32 54, float %4268, float %4269, float %4268, float %4269)  ; Dot2(ax,ay,bx,by)
  %4277 = call float @dx.op.unary.f32(i32 24, float %4275)  ; Sqrt(value)
  %4278 = call float @dx.op.unary.f32(i32 24, float %4276)  ; Sqrt(value)
  %4279 = call float @dx.op.binary.f32(i32 35, float %4277, float %4278)  ; FMax(a,b)
  %4280 = call float @dx.op.binary.f32(i32 36, float %4277, float %4278)  ; FMin(a,b)
  %4281 = fdiv fast float %4279, %4280
  %4282 = call float @dx.op.unary.f32(i32 28, float %4281)  ; Round_pi(value)
  %4283 = call float @dx.op.binary.f32(i32 36, float %4282, float 4.000000e+00)  ; FMin(a,b)
  %4284 = fmul fast float %4279, 8.192000e+03
  %4285 = fdiv fast float %4284, %4283
  %4286 = call float @dx.op.unary.f32(i32 23, float %4285)  ; Log(value)
  %4287 = fptoui float %4286 to i32
  %4288 = shl i32 %4287, 20
  %4289 = and i32 %4288, 15728640
  %4290 = and i32 %3922, -15728641
  %4291 = or i32 %4289, %4290
  br label %4292

; <label>:4292                                    ; preds = %4274, %4259
  %4293 = phi i32 [ %4291, %4274 ], [ %3922, %4259 ]
  %4294 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1388, %dx.types.Handle %31, float %4260, float %4261, float undef, float undef, i32 0, i32 0, i32 undef, float %4266, float %4267, float undef, float %4268, float %4269, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4295 = extractvalue %dx.types.ResRet.f32 %4294, 2
  %4296 = extractvalue %dx.types.ResRet.f32 %4294, 3
  br i1 %4257, label %4297, label %4311

; <label>:4297                                    ; preds = %4292
  %4298 = fmul fast float %4295, %4295
  %4299 = fmul fast float %4298, %3988
  %4300 = fmul fast float %4298, %3989
  %4301 = fmul fast float %4298, %3990
  %4302 = fsub fast float %4299, %3988
  %4303 = fsub fast float %4300, %3989
  %4304 = fsub fast float %4301, %3990
  %4305 = fmul fast float %4302, %4001
  %4306 = fmul fast float %4303, %4001
  %4307 = fmul fast float %4304, %4001
  %4308 = fadd fast float %4305, %3988
  %4309 = fadd fast float %4306, %3989
  %4310 = fadd fast float %4307, %3990
  br label %4311

; <label>:4311                                    ; preds = %4297, %4292
  %4312 = phi float [ %4308, %4297 ], [ %3988, %4292 ]
  %4313 = phi float [ %4309, %4297 ], [ %3989, %4292 ]
  %4314 = phi float [ %4310, %4297 ], [ %3990, %4292 ]
  br i1 %4256, label %4315, label %4330

; <label>:4315                                    ; preds = %4311
  %4316 = fmul fast float %3937, %1180
  %4317 = fsub fast float 1.000000e+00, %3938
  %4318 = fsub fast float 2.000000e+00, %3938
  %4319 = fsub fast float 1.000000e+00, %4316
  %4320 = fmul fast float %4319, %4318
  %4321 = fsub fast float %4317, %4320
  %4322 = fadd fast float %4321, %4296
  %4323 = call float @dx.op.unary.f32(i32 7, float %4322)  ; Saturate(value)
  %4324 = fdiv fast float %4323, %4317
  %4325 = call float @dx.op.unary.f32(i32 7, float %4324)  ; Saturate(value)
  %4326 = fmul fast float %4325, 2.000000e+00
  %4327 = fsub fast float 3.000000e+00, %4326
  %4328 = fmul fast float %4325, %4325
  %4329 = fmul fast float %4328, %4327
  br label %4330

; <label>:4330                                    ; preds = %4315, %4311, %4242
  %4331 = phi i32 [ %4293, %4315 ], [ %4293, %4311 ], [ %3922, %4242 ]
  %4332 = phi float [ %4312, %4315 ], [ %4312, %4311 ], [ %3988, %4242 ]
  %4333 = phi float [ %4313, %4315 ], [ %4313, %4311 ], [ %3989, %4242 ]
  %4334 = phi float [ %4314, %4315 ], [ %4314, %4311 ], [ %3990, %4242 ]
  %4335 = phi float [ %4329, %4315 ], [ 1.000000e+00, %4311 ], [ 1.000000e+00, %4242 ]
  %4336 = fadd fast float %1116, %468
  %4337 = fsub fast float %4336, %4232
  %4338 = fadd fast float %1117, %469
  %4339 = fsub fast float %4338, %4234
  %4340 = fadd fast float %1118, %470
  %4341 = fsub fast float %4340, %4236
  %4342 = call float @dx.op.dot3.f32(i32 55, float %4337, float %4339, float %4341, float %4028, float %4029, float %4030)  ; Dot3(ax,ay,az,bx,by,bz)
  %4343 = fsub fast float %4342, %4031
  %4344 = fdiv fast float %4343, %4046
  %4345 = call float @dx.op.unary.f32(i32 7, float %4344)  ; Saturate(value)
  %4346 = fmul fast float %4345, 2.000000e+00
  %4347 = fsub fast float 3.000000e+00, %4346
  %4348 = fmul fast float %4345, %4345
  %4349 = fmul fast float %4348, %4347
  %4350 = fsub fast float 1.000000e+00, %4349
  %4351 = fmul fast float %4350, %4037
  %4352 = call float @dx.op.binary.f32(i32 35, float %4255, float %4351)  ; FMax(a,b)
  %4353 = call float @dx.op.binary.f32(i32 35, float %4352, float %4047)  ; FMax(a,b)
  %4354 = call float @dx.op.dot3.f32(i32 55, float %3122, float %3123, float %3124, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4355 = fmul fast float %4354, 5.000000e-01
  %4356 = fadd fast float %4355, 5.000000e-01
  %4357 = call float @dx.op.unary.f32(i32 7, float %4356)  ; Saturate(value)
  %4358 = fmul fast float %4048, %3673
  %4359 = fsub fast float 1.000000e+00, %4358
  %4360 = fmul fast float %4357, %4359
  %4361 = fadd fast float %4360, -1.000000e+00
  %4362 = fmul fast float %4361, %4049
  %4363 = fadd fast float %4362, 1.000000e+00
  %4364 = fmul fast float %4353, %3991
  %4365 = fmul fast float %4364, %4363
  %4366 = fcmp fast oeq float %3937, 1.000000e+00
  %4367 = fmul fast float %4365, %1180
  %4368 = select i1 %4366, float %4367, float %4365
  %4369 = fmul fast float %4368, %4335
  %4370 = fsub fast float %4332, %4226
  %4371 = fsub fast float %4333, %4227
  %4372 = fsub fast float %4334, %4228
  %4373 = fmul fast float %4369, %4370
  %4374 = fmul fast float %4369, %4371
  %4375 = fmul fast float %4369, %4372
  %4376 = fadd fast float %4373, %4226
  %4377 = fadd fast float %4374, %4227
  %4378 = fadd fast float %4375, %4228
  %4379 = fsub fast float %3999, %4225
  %4380 = fmul fast float %4369, %4379
  %4381 = fadd fast float %4380, %4225
  %4382 = fsub fast float %4000, %4224
  %4383 = fmul fast float %4369, %4382
  %4384 = fadd fast float %4383, %4224
  %4385 = fsub fast float 1.000000e+00, %4369
  br label %4386

; <label>:4386                                    ; preds = %4330, %4223
  %4387 = phi i32 [ %4331, %4330 ], [ %3922, %4223 ]
  %4388 = phi float [ %4384, %4330 ], [ %4224, %4223 ]
  %4389 = phi float [ %4381, %4330 ], [ %4225, %4223 ]
  %4390 = phi float [ %4376, %4330 ], [ %4226, %4223 ]
  %4391 = phi float [ %4377, %4330 ], [ %4227, %4223 ]
  %4392 = phi float [ %4378, %4330 ], [ %4228, %4223 ]
  %4393 = phi float [ %4369, %4330 ], [ 0.000000e+00, %4223 ]
  %4394 = phi float [ %4385, %4330 ], [ 1.000000e+00, %4223 ]
  %4395 = call float @dx.op.binary.f32(i32 35, float %4230, float %4393)  ; FMax(a,b)
  %4396 = fmul fast float %4394, %3924
  %4397 = fmul fast float %4394, %3925
  %4398 = fmul fast float %4394, %3926
  %4399 = fcmp fast ogt float %1181, 0.000000e+00
  %4400 = select i1 %4399, float %3979, float %1225
  %4401 = fcmp fast ogt float %1304, 0.000000e+00
  br i1 %4401, label %4402, label %4492

; <label>:4402                                    ; preds = %4386
  %4403 = fmul fast float %468, 0x3FB99999A0000000
  %4404 = fmul fast float %469, 0x3FB99999A0000000
  %4405 = fmul fast float %470, 0x3FB99999A0000000
  %4406 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1558, %dx.types.Handle %35, float %4403, float %4404, float %4405, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4407 = extractvalue %dx.types.ResRet.f32 %4406, 0
  %4408 = extractvalue %dx.types.ResRet.f32 %4406, 1
  %4409 = extractvalue %dx.types.ResRet.f32 %4406, 2
  %4410 = extractvalue %dx.types.ResRet.f32 %4406, 3
  %4411 = fadd fast float %4407, -5.000000e-01
  %4412 = fadd fast float %4408, -5.000000e-01
  %4413 = fadd fast float %4409, -5.000000e-01
  %4414 = fadd fast float %4410, -5.000000e-01
  %4415 = fmul fast float %4411, 2.000000e+00
  %4416 = fmul fast float %4412, 2.000000e+00
  %4417 = fmul fast float %4413, 2.000000e+00
  %4418 = fmul fast float %4414, 2.000000e+00
  %4419 = fmul fast float %4183, 5.000000e-01
  %4420 = fmul fast float %4184, 5.000000e-01
  %4421 = fmul fast float %4185, 5.000000e-01
  %4422 = fsub fast float %468, %1164
  %4423 = fadd fast float %4422, %4419
  %4424 = fadd fast float %4423, %4415
  %4425 = fsub fast float %469, %1165
  %4426 = fadd fast float %4425, %4420
  %4427 = fadd fast float %4426, %4416
  %4428 = fsub fast float %470, %1166
  %4429 = fadd fast float %4428, %4421
  %4430 = fadd fast float %4429, %4417
  %4431 = fsub fast float %4418, %1167
  %4432 = fmul fast float %4424, %4424
  %4433 = fmul fast float %4427, %4427
  %4434 = fmul fast float %4430, %4430
  %4435 = fmul fast float %4431, %4431
  %4436 = fadd fast float %4433, %4435
  %4437 = fadd fast float %4436, %4432
  %4438 = fadd fast float %4437, %4434
  %4439 = call float @dx.op.unary.f32(i32 24, float %4438)  ; Sqrt(value)
  %4440 = fmul fast float %4439, 5.000000e-01
  %4441 = fmul fast float %3010, 0x3F2A36E2E0000000
  %4442 = fsub fast float %4440, %4441
  %4443 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1548, %dx.types.Handle %35, float %4442, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4444 = extractvalue %dx.types.ResRet.f32 %4443, 0
  %4445 = extractvalue %dx.types.ResRet.f32 %4443, 1
  %4446 = extractvalue %dx.types.ResRet.f32 %4443, 2
  %4447 = fsub fast float 1.000000e+00, %2954
  %4448 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4449 = extractvalue %dx.types.CBufRet.f32 %4448, 3
  %4450 = fmul fast float %1099, 2.000000e+00
  %4451 = fmul fast float %4450, %1304
  %4452 = fmul fast float %4451, %4447
  %4453 = fmul fast float %4452, %4444
  %4454 = fmul fast float %1100, 2.000000e+00
  %4455 = fmul fast float %4454, %1304
  %4456 = fmul fast float %4455, %4447
  %4457 = fmul fast float %4456, %4445
  %4458 = fmul fast float %1101, 2.000000e+00
  %4459 = fmul fast float %4458, %1304
  %4460 = fmul fast float %4459, %4447
  %4461 = fmul fast float %4460, %4446
  %4462 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4463 = extractvalue %dx.types.CBufRet.f32 %4462, 0
  %4464 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %45, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4465 = extractvalue %dx.types.CBufRet.f32 %4464, 1
  %4466 = fmul fast float %4465, %4463
  %4467 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4468 = extractvalue %dx.types.CBufRet.i32 %4467, 1
  %4469 = icmp eq i32 %4468, 0
  br i1 %4469, label %4474, label %4470

; <label>:4470                                    ; preds = %4402
  %4471 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %25, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4472 = extractvalue %dx.types.ResRet.i32 %4471, 0
  %4473 = bitcast i32 %4472 to float
  br label %4474

; <label>:4474                                    ; preds = %4470, %4402
  %4475 = phi float [ %4473, %4470 ], [ 1.000000e+00, %4402 ]
  %4476 = fmul fast float %4466, %4475
  %4477 = extractvalue %dx.types.CBufRet.f32 %4464, 0
  %4478 = fmul fast float %4476, %4477
  %4479 = fdiv fast float %4453, %4478
  %4480 = fdiv fast float %4457, %4478
  %4481 = fdiv fast float %4461, %4478
  %4482 = call float @dx.op.binary.f32(i32 35, float %4479, float 0.000000e+00)  ; FMax(a,b)
  %4483 = call float @dx.op.binary.f32(i32 35, float %4480, float 0.000000e+00)  ; FMax(a,b)
  %4484 = call float @dx.op.binary.f32(i32 35, float %4481, float 0.000000e+00)  ; FMax(a,b)
  %4485 = fadd fast float %4449, 1.000000e+00
  %4486 = fmul fast float %4482, %4485
  %4487 = fmul fast float %4483, %4485
  %4488 = fmul fast float %4484, %4485
  %4489 = fadd fast float %4486, %4396
  %4490 = fadd fast float %4487, %4397
  %4491 = fadd fast float %4488, %4398
  br label %4492

; <label>:4492                                    ; preds = %4474, %4386
  %4493 = phi float [ %4489, %4474 ], [ %4396, %4386 ]
  %4494 = phi float [ %4490, %4474 ], [ %4397, %4386 ]
  %4495 = phi float [ %4491, %4474 ], [ %4398, %4386 ]
  %4496 = call float @dx.op.dot3.f32(i32 55, float %3956, float %3957, float %3958, float %4195, float %4196, float %4197)  ; Dot3(ax,ay,az,bx,by,bz)
  %4497 = fadd fast float %4400, %3947
  %4498 = fcmp fast oeq float %3947, %4497
  %4499 = fadd fast float %3947, 0x3F1A36E2E0000000
  %4500 = select i1 %4498, float %4499, float %4497
  %4501 = fsub fast float %4500, %3947
  %4502 = fsub fast float %4496, %3947
  %4503 = fdiv fast float %4502, %4501
  %4504 = call float @dx.op.unary.f32(i32 7, float %4503)  ; Saturate(value)
  %4505 = fmul fast float %4504, 2.000000e+00
  %4506 = fsub fast float 3.000000e+00, %4505
  %4507 = fmul fast float %4504, %4504
  %4508 = fmul fast float %4507, %4506
  %4509 = fsub fast float 1.000000e+00, %4508
  %4510 = fmul fast float %4509, %3959
  %4511 = fadd fast float %1116, %468
  %4512 = fsub fast float %4511, %4232
  %4513 = fadd fast float %1117, %469
  %4514 = fsub fast float %4513, %4234
  %4515 = fadd fast float %1118, %470
  %4516 = fsub fast float %4515, %4236
  %4517 = call float @dx.op.dot3.f32(i32 55, float %3968, float %3969, float %3970, float %4512, float %4514, float %4516)  ; Dot3(ax,ay,az,bx,by,bz)
  %4518 = fadd fast float %3979, %3971
  %4519 = fcmp fast oeq float %3971, %4518
  %4520 = fadd fast float %3971, 0x3F1A36E2E0000000
  %4521 = select i1 %4519, float %4520, float %4518
  %4522 = fsub fast float %4521, %3971
  %4523 = fsub fast float %4517, %3971
  %4524 = fdiv fast float %4523, %4522
  %4525 = call float @dx.op.unary.f32(i32 7, float %4524)  ; Saturate(value)
  %4526 = fmul fast float %4525, 2.000000e+00
  %4527 = fsub fast float 3.000000e+00, %4526
  %4528 = fmul fast float %4525, %4525
  %4529 = fmul fast float %4528, %4527
  %4530 = fsub fast float 1.000000e+00, %4529
  %4531 = fmul fast float %4530, %3978
  %4532 = call float @dx.op.binary.f32(i32 35, float %4510, float %4531)  ; FMax(a,b)
  %4533 = fmul fast float %4493, 0x3F30624DE0000000
  %4534 = fmul fast float %4494, 0x3F30624DE0000000
  %4535 = fmul fast float %4495, 0x3F30624DE0000000
  %4536 = fsub fast float 1.000000e+00, %4395
  %4537 = fcmp fast ogt float %3978, 0.000000e+00
  %4538 = select i1 %4537, float %4532, float %4510
  %4539 = fadd fast float %4533, %1158
  %4540 = fadd fast float %4534, %1159
  %4541 = fadd fast float %4535, %1160
  %4542 = fcmp fast ogt float %3946, 0.000000e+00
  %4543 = select i1 %4542, float %4538, float 0.000000e+00
  %4544 = call float @dx.op.binary.f32(i32 35, float %3468, float %4536)  ; FMax(a,b)
  %4545 = fsub fast float -0.000000e+00, %184
  %4546 = fsub fast float -0.000000e+00, %185
  %4547 = fsub fast float -0.000000e+00, %186
  %4548 = call float @dx.op.dot3.f32(i32 55, float %4545, float %4546, float %4547, float %743, float %744, float %745)  ; Dot3(ax,ay,az,bx,by,bz)
  %4549 = call float @dx.op.unary.f32(i32 6, float %4548)  ; FAbs(value)
  %4550 = call float @dx.op.binary.f32(i32 35, float %4549, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4551 = fdiv fast float 1.000000e+00, %4550
  %4552 = fmul fast float %4551, %1231
  %4553 = fdiv fast float %4552, %1298
  %4554 = fptosi float %48 to i32
  %4555 = fptosi float %49 to i32
  %4556 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %27, i32 0, i32 %4554, i32 %4555, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4557 = extractvalue %dx.types.ResRet.f32 %4556, 0
  %4558 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4559 = extractvalue %dx.types.CBufRet.f32 %4558, 2
  %4560 = extractvalue %dx.types.CBufRet.f32 %4558, 0
  %4561 = extractvalue %dx.types.CBufRet.f32 %4558, 1
  %4562 = fmul fast float %4561, %4557
  %4563 = fsub fast float %4560, %4562
  %4564 = fdiv fast float %4559, %4563
  %4565 = fmul fast float %4561, %123
  %4566 = fsub fast float %4560, %4565
  %4567 = fdiv fast float %4559, %4566
  %4568 = fsub fast float %4564, %4567
  %4569 = fdiv fast float 1.000000e+00, %4553
  %4570 = fmul fast float %4568, %4569
  %4571 = call float @dx.op.unary.f32(i32 7, float %4570)  ; Saturate(value)
  %4572 = fsub fast float %3122, %743
  %4573 = fsub fast float %3123, %744
  %4574 = fsub fast float %3124, %745
  %4575 = fmul fast float %1295, 1.080000e+03
  %4576 = call float @dx.op.dot3.f32(i32 55, float %184, float %185, float %186, float %3122, float %3123, float %3124)  ; Dot3(ax,ay,az,bx,by,bz)
  %4577 = fmul fast float %4576, %4576
  %4578 = fcmp fast oge float %4577, 0.000000e+00
  %4579 = call float @dx.op.unary.f32(i32 24, float %4577)  ; Sqrt(value)
  %4580 = fsub fast float %4579, %4576
  %4581 = fmul fast float %4580, %3122
  %4582 = fmul fast float %4580, %3123
  %4583 = fmul fast float %4580, %3124
  %4584 = fsub fast float %4545, %4581
  %4585 = fsub fast float %4546, %4582
  %4586 = fsub fast float %4547, %4583
  %4587 = select i1 %4578, float %4584, float 0.000000e+00
  %4588 = select i1 %4578, float %4585, float 0.000000e+00
  %4589 = select i1 %4578, float %4586, float 0.000000e+00
  %4590 = fmul fast float %4572, 1.000000e+01
  %4591 = fmul fast float %4573, 1.000000e+01
  %4592 = fmul fast float %4574, 1.000000e+01
  %4593 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4594 = extractvalue %dx.types.CBufRet.f32 %4593, 3
  %4595 = fmul fast float %4594, 1.080000e+03
  %4596 = fmul fast float %4575, %4571
  %4597 = fcmp fast ogt float %1299, 0.000000e+00
  %4598 = select i1 %4597, float %4590, float %4587
  %4599 = select i1 %4597, float %4591, float %4588
  %4600 = select i1 %4597, float %4592, float %4589
  %4601 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4602 = extractvalue %dx.types.CBufRet.f32 %4601, 0
  %4603 = fmul fast float %4566, %4602
  %4604 = fdiv fast float %4559, %4603
  %4605 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4606 = extractvalue %dx.types.CBufRet.f32 %4605, 0
  %4607 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4608 = extractvalue %dx.types.CBufRet.f32 %4607, 0
  %4609 = extractvalue %dx.types.CBufRet.f32 %4605, 1
  %4610 = extractvalue %dx.types.CBufRet.f32 %4607, 1
  %4611 = extractvalue %dx.types.CBufRet.f32 %4605, 2
  %4612 = extractvalue %dx.types.CBufRet.f32 %4607, 2
  %4613 = fmul fast float %4606, %4598
  %4614 = call float @dx.op.tertiary.f32(i32 46, float %4599, float %4609, float %4613)  ; FMad(a,b,c)
  %4615 = call float @dx.op.tertiary.f32(i32 46, float %4600, float %4611, float %4614)  ; FMad(a,b,c)
  %4616 = fmul fast float %4608, %4598
  %4617 = call float @dx.op.tertiary.f32(i32 46, float %4599, float %4610, float %4616)  ; FMad(a,b,c)
  %4618 = call float @dx.op.tertiary.f32(i32 46, float %4600, float %4612, float %4617)  ; FMad(a,b,c)
  %4619 = fmul fast float %4604, %4595
  %4620 = fdiv fast float %4596, %4619
  %4621 = fmul fast float %4620, %4615
  %4622 = fmul fast float %4620, %4618
  %4623 = fadd fast float %4621, %48
  %4624 = fsub fast float %49, %4622
  %4625 = fptosi float %4623 to i32
  %4626 = fptosi float %4624 to i32
  %4627 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %27, i32 0, i32 %4625, i32 %4626, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4628 = extractvalue %dx.types.ResRet.f32 %4627, 0
  %4629 = fmul fast float %4561, %4628
  %4630 = fsub fast float %4560, %4629
  %4631 = fdiv fast float %4559, %4630
  %4632 = fsub fast float %4567, %4631
  %4633 = extractvalue %dx.types.CBufRet.f32 %4593, 2
  %4634 = fmul fast float %4633, %4623
  %4635 = fmul fast float %4594, %4624
  %4636 = call float @dx.op.unary.f32(i32 27, float %4634)  ; Round_ni(value)
  %4637 = call float @dx.op.unary.f32(i32 27, float %4635)  ; Round_ni(value)
  %4638 = call float @dx.op.unary.f32(i32 6, float %4636)  ; FAbs(value)
  %4639 = call float @dx.op.unary.f32(i32 6, float %4637)  ; FAbs(value)
  %4640 = call float @dx.op.binary.f32(i32 35, float %4638, float %4639)  ; FMax(a,b)
  %4641 = call float @dx.op.binary.f32(i32 35, float %4632, float %4640)  ; FMax(a,b)
  %4642 = fcmp fast ogt float %4641, 0.000000e+00
  %4643 = select i1 %4642, float %48, float %4623
  %4644 = select i1 %4642, float %49, float %4624
  %4645 = fptosi float %4643 to i32
  %4646 = fptosi float %4644 to i32
  %4647 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %27, i32 0, i32 %4645, i32 %4646, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4648 = extractvalue %dx.types.ResRet.f32 %4647, 0
  %4649 = fmul fast float %4561, %4648
  %4650 = fsub fast float %4560, %4649
  %4651 = fdiv fast float %4559, %4650
  %4652 = fsub fast float %4651, %4567
  %4653 = fmul fast float %4652, %4569
  %4654 = call float @dx.op.unary.f32(i32 7, float %4653)  ; Saturate(value)
  %4655 = fmul fast float %4654, %4654
  %4656 = fmul fast float %4654, %4544
  %4657 = fcmp fast ogt float %1300, 0.000000e+00
  %4658 = fmul fast float %4633, %4643
  %4659 = fmul fast float %4594, %4644
  %4660 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %45, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4661 = extractvalue %dx.types.CBufRet.f32 %4660, 1
  br i1 %4657, label %4662, label %4670, !dx.controlflow.hints !100

; <label>:4662                                    ; preds = %4492
  %4663 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %8, %dx.types.Handle %34, float %4658, float %4659, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4664 = extractvalue %dx.types.ResRet.f32 %4663, 0
  %4665 = extractvalue %dx.types.ResRet.f32 %4663, 1
  %4666 = extractvalue %dx.types.ResRet.f32 %4663, 2
  %4667 = fmul fast float %4661, %4664
  %4668 = fmul fast float %4661, %4665
  %4669 = fmul fast float %4661, %4666
  br label %5465

; <label>:4670                                    ; preds = %4492
  %4671 = fdiv fast float %1296, %4619
  %4672 = fmul fast float %4671, %4654
  %4673 = fptoui float %4643 to i32
  %4674 = fptoui float %4644 to i32
  %4675 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %27, i32 0, i32 %4673, i32 %4674, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4676 = extractvalue %dx.types.ResRet.f32 %4675, 0
  %4677 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4678 = extractvalue %dx.types.CBufRet.f32 %4677, 0
  %4679 = extractvalue %dx.types.CBufRet.f32 %4677, 1
  %4680 = extractvalue %dx.types.CBufRet.f32 %4677, 2
  %4681 = extractvalue %dx.types.CBufRet.f32 %4677, 3
  %4682 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4683 = extractvalue %dx.types.CBufRet.f32 %4682, 0
  %4684 = extractvalue %dx.types.CBufRet.f32 %4682, 1
  %4685 = extractvalue %dx.types.CBufRet.f32 %4682, 2
  %4686 = extractvalue %dx.types.CBufRet.f32 %4682, 3
  %4687 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4688 = extractvalue %dx.types.CBufRet.f32 %4687, 0
  %4689 = extractvalue %dx.types.CBufRet.f32 %4687, 1
  %4690 = extractvalue %dx.types.CBufRet.f32 %4687, 2
  %4691 = extractvalue %dx.types.CBufRet.f32 %4687, 3
  %4692 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4693 = extractvalue %dx.types.CBufRet.f32 %4692, 0
  %4694 = extractvalue %dx.types.CBufRet.f32 %4692, 1
  %4695 = extractvalue %dx.types.CBufRet.f32 %4692, 2
  %4696 = extractvalue %dx.types.CBufRet.f32 %4692, 3
  %4697 = uitofp i32 %4673 to float
  %4698 = uitofp i32 %4674 to float
  %4699 = fmul fast float %4697, 2.000000e+00
  %4700 = fmul fast float %4699, %4633
  %4701 = fmul fast float %4698, 2.000000e+00
  %4702 = fmul fast float %4701, %4594
  %4703 = fadd fast float %4700, -1.000000e+00
  %4704 = fsub fast float 1.000000e+00, %4702
  %4705 = fmul fast float %4703, %4678
  %4706 = call float @dx.op.tertiary.f32(i32 46, float %4704, float %4683, float %4705)  ; FMad(a,b,c)
  %4707 = call float @dx.op.tertiary.f32(i32 46, float %4676, float %4688, float %4706)  ; FMad(a,b,c)
  %4708 = fadd fast float %4707, %4693
  %4709 = fmul fast float %4703, %4679
  %4710 = call float @dx.op.tertiary.f32(i32 46, float %4704, float %4684, float %4709)  ; FMad(a,b,c)
  %4711 = call float @dx.op.tertiary.f32(i32 46, float %4676, float %4689, float %4710)  ; FMad(a,b,c)
  %4712 = fadd fast float %4711, %4694
  %4713 = fmul fast float %4703, %4680
  %4714 = call float @dx.op.tertiary.f32(i32 46, float %4704, float %4685, float %4713)  ; FMad(a,b,c)
  %4715 = call float @dx.op.tertiary.f32(i32 46, float %4676, float %4690, float %4714)  ; FMad(a,b,c)
  %4716 = fadd fast float %4715, %4695
  %4717 = fmul fast float %4703, %4681
  %4718 = call float @dx.op.tertiary.f32(i32 46, float %4704, float %4686, float %4717)  ; FMad(a,b,c)
  %4719 = call float @dx.op.tertiary.f32(i32 46, float %4676, float %4691, float %4718)  ; FMad(a,b,c)
  %4720 = fadd fast float %4719, %4696
  %4721 = fdiv fast float %4708, %4720
  %4722 = fdiv fast float %4712, %4720
  %4723 = fdiv fast float %4716, %4720
  %4724 = fsub fast float %468, %4721
  %4725 = fsub fast float %469, %4722
  %4726 = fsub fast float %470, %4723
  %4727 = fmul fast float %4724, %4724
  %4728 = fmul fast float %4725, %4725
  %4729 = fadd fast float %4728, %4727
  %4730 = fmul fast float %4726, %4726
  %4731 = fadd fast float %4729, %4730
  %4732 = call float @dx.op.unary.f32(i32 24, float %4731)  ; Sqrt(value)
  %4733 = fsub fast float 1.000000e+00, %1297
  %4734 = fmul fast float %4672, %4733
  %4735 = fmul fast float %4672, %1298
  %4736 = fmul fast float %4735, %4732
  %4737 = call float @dx.op.binary.f32(i32 35, float %4736, float 0.000000e+00)  ; FMax(a,b)
  %4738 = call float @dx.op.binary.f32(i32 36, float %4737, float %4672)  ; FMin(a,b)
  %4739 = fsub fast float %4672, %4738
  %4740 = fmul fast float %4734, %4739
  %4741 = fadd fast float %4740, %4738
  %4742 = fmul fast float %4741, 4.000000e+00
  %4743 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %12, %dx.types.Handle %33, float %4658, float %4659, float undef, float undef, i32 0, i32 0, i32 undef, float %4742, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4744 = extractvalue %dx.types.ResRet.f32 %4743, 0
  %4745 = extractvalue %dx.types.ResRet.f32 %4743, 1
  %4746 = extractvalue %dx.types.ResRet.f32 %4743, 2
  %4747 = fmul fast float %4661, %4744
  %4748 = fmul fast float %4661, %4745
  %4749 = fmul fast float %4661, %4746
  %4750 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4751 = extractvalue %dx.types.CBufRet.i32 %4750, 3
  %4752 = and i32 %4751, 1
  %4753 = icmp eq i32 %4752, 0
  br i1 %4753, label %5232, label %4754

; <label>:4754                                    ; preds = %4670
  %4755 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4756 = extractvalue %dx.types.CBufRet.f32 %4755, 0
  %4757 = extractvalue %dx.types.CBufRet.f32 %4755, 1
  %4758 = extractvalue %dx.types.CBufRet.f32 %4755, 3
  %4759 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4760 = extractvalue %dx.types.CBufRet.f32 %4759, 0
  %4761 = extractvalue %dx.types.CBufRet.f32 %4759, 1
  %4762 = extractvalue %dx.types.CBufRet.f32 %4759, 3
  %4763 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4764 = extractvalue %dx.types.CBufRet.f32 %4763, 0
  %4765 = extractvalue %dx.types.CBufRet.f32 %4763, 1
  %4766 = extractvalue %dx.types.CBufRet.f32 %4763, 3
  %4767 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4768 = extractvalue %dx.types.CBufRet.f32 %4767, 0
  %4769 = extractvalue %dx.types.CBufRet.f32 %4767, 1
  %4770 = extractvalue %dx.types.CBufRet.f32 %4767, 3
  %4771 = fmul fast float %4756, %468
  %4772 = call float @dx.op.tertiary.f32(i32 46, float %469, float %4760, float %4771)  ; FMad(a,b,c)
  %4773 = call float @dx.op.tertiary.f32(i32 46, float %470, float %4764, float %4772)  ; FMad(a,b,c)
  %4774 = fadd fast float %4773, %4768
  %4775 = fmul fast float %4757, %468
  %4776 = call float @dx.op.tertiary.f32(i32 46, float %469, float %4761, float %4775)  ; FMad(a,b,c)
  %4777 = call float @dx.op.tertiary.f32(i32 46, float %470, float %4765, float %4776)  ; FMad(a,b,c)
  %4778 = fadd fast float %4777, %4769
  %4779 = fmul fast float %4758, %468
  %4780 = call float @dx.op.tertiary.f32(i32 46, float %469, float %4762, float %4779)  ; FMad(a,b,c)
  %4781 = call float @dx.op.tertiary.f32(i32 46, float %470, float %4766, float %4780)  ; FMad(a,b,c)
  %4782 = fadd fast float %4781, %4770
  %4783 = fdiv fast float %4774, %4782
  %4784 = fdiv fast float %4778, %4782
  %4785 = fmul fast float %4783, 5.000000e-01
  %4786 = fmul fast float %4784, 5.000000e-01
  %4787 = fadd fast float %4785, 5.000000e-01
  %4788 = fsub fast float 5.000000e-01, %4786
  %4789 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4790 = extractvalue %dx.types.CBufRet.f32 %4789, 3
  %4791 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4792 = extractvalue %dx.types.CBufRet.f32 %4791, 3
  %4793 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4794 = extractvalue %dx.types.CBufRet.f32 %4793, 3
  %4795 = fsub fast float %468, %4790
  %4796 = fsub fast float %469, %4792
  %4797 = fsub fast float %470, %4794
  %4798 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4799 = extractvalue %dx.types.CBufRet.f32 %4798, 0
  %4800 = extractvalue %dx.types.CBufRet.f32 %4798, 1
  %4801 = extractvalue %dx.types.CBufRet.f32 %4798, 2
  %4802 = fmul fast float %4795, %4795
  %4803 = fmul fast float %4796, %4796
  %4804 = fadd fast float %4803, %4802
  %4805 = fmul fast float %4797, %4797
  %4806 = fadd fast float %4804, %4805
  %4807 = call float @dx.op.unary.f32(i32 24, float %4806)  ; Sqrt(value)
  %4808 = fsub fast float %4807, %4800
  %4809 = call float @dx.op.binary.f32(i32 35, float %4808, float 0.000000e+00)  ; FMax(a,b)
  %4810 = call float @dx.op.unary.f32(i32 23, float %4809)  ; Log(value)
  %4811 = fmul fast float %4810, %4801
  %4812 = fadd fast float %4811, %4799
  %4813 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4814 = extractvalue %dx.types.CBufRet.f32 %4813, 0
  %4815 = extractvalue %dx.types.CBufRet.f32 %4813, 1
  %4816 = fadd fast float %4787, %4814
  %4817 = fadd fast float %4788, %4815
  %4818 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %11, %dx.types.Handle %34, float %4816, float %4817, float %4812, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4819 = extractvalue %dx.types.ResRet.f32 %4818, 0
  %4820 = extractvalue %dx.types.ResRet.f32 %4818, 1
  %4821 = extractvalue %dx.types.ResRet.f32 %4818, 2
  %4822 = extractvalue %dx.types.ResRet.f32 %4818, 3
  %4823 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4824 = extractvalue %dx.types.CBufRet.i32 %4823, 0
  %4825 = and i32 %4824, 1
  %4826 = icmp eq i32 %4825, 0
  br i1 %4826, label %5232, label %4827

; <label>:4827                                    ; preds = %4754
  %4828 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4829 = extractvalue %dx.types.CBufRet.f32 %4828, 3
  %4830 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4831 = extractvalue %dx.types.CBufRet.f32 %4830, 3
  %4832 = fsub fast float 1.000000e+00, %4831
  %4833 = fmul fast float %4832, %4829
  %4834 = fdiv fast float %4795, %4807
  %4835 = fdiv fast float %4796, %4807
  %4836 = fdiv fast float %4797, %4807
  %4837 = call float @dx.op.binary.f32(i32 36, float %4807, float %4833)  ; FMin(a,b)
  %4838 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4837)  ; FMax(a,b)
  %4839 = fmul fast float %4838, %4834
  %4840 = fmul fast float %4838, %4835
  %4841 = fmul fast float %4838, %4836
  %4842 = fadd fast float %4839, %4790
  %4843 = fadd fast float %4840, %4792
  %4844 = fadd fast float %4841, %4794
  %4845 = fmul fast float %4842, %4756
  %4846 = call float @dx.op.tertiary.f32(i32 46, float %4843, float %4760, float %4845)  ; FMad(a,b,c)
  %4847 = call float @dx.op.tertiary.f32(i32 46, float %4844, float %4764, float %4846)  ; FMad(a,b,c)
  %4848 = fadd fast float %4847, %4768
  %4849 = fmul fast float %4842, %4757
  %4850 = call float @dx.op.tertiary.f32(i32 46, float %4843, float %4761, float %4849)  ; FMad(a,b,c)
  %4851 = call float @dx.op.tertiary.f32(i32 46, float %4844, float %4765, float %4850)  ; FMad(a,b,c)
  %4852 = fadd fast float %4851, %4769
  %4853 = fmul fast float %4842, %4758
  %4854 = call float @dx.op.tertiary.f32(i32 46, float %4843, float %4762, float %4853)  ; FMad(a,b,c)
  %4855 = call float @dx.op.tertiary.f32(i32 46, float %4844, float %4766, float %4854)  ; FMad(a,b,c)
  %4856 = fadd fast float %4855, %4770
  %4857 = fdiv fast float %4848, %4856
  %4858 = fdiv fast float %4852, %4856
  %4859 = fmul fast float %4857, 5.000000e-01
  %4860 = fmul fast float %4858, 5.000000e-01
  %4861 = fadd fast float %4859, 5.000000e-01
  %4862 = fsub fast float 5.000000e-01, %4860
  %4863 = fmul fast float %4839, %4839
  %4864 = fmul fast float %4840, %4840
  %4865 = fadd fast float %4864, %4863
  %4866 = fmul fast float %4841, %4841
  %4867 = fadd fast float %4865, %4866
  %4868 = call float @dx.op.unary.f32(i32 24, float %4867)  ; Sqrt(value)
  %4869 = fsub fast float %4868, %4800
  %4870 = call float @dx.op.binary.f32(i32 35, float %4869, float 0.000000e+00)  ; FMax(a,b)
  %4871 = call float @dx.op.unary.f32(i32 23, float %4870)  ; Log(value)
  %4872 = fmul fast float %4871, %4801
  %4873 = fadd fast float %4872, %4799
  %4874 = fadd fast float %4861, %4814
  %4875 = fadd fast float %4862, %4815
  %4876 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %11, %dx.types.Handle %34, float %4874, float %4875, float %4873, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4877 = extractvalue %dx.types.ResRet.f32 %4876, 0
  %4878 = extractvalue %dx.types.ResRet.f32 %4876, 1
  %4879 = extractvalue %dx.types.ResRet.f32 %4876, 2
  %4880 = extractvalue %dx.types.ResRet.f32 %4876, 3
  %4881 = extractvalue %dx.types.CBufRet.f32 %4830, 2
  %4882 = call float @dx.op.binary.f32(i32 36, float %4807, float %4881)  ; FMin(a,b)
  %4883 = fsub fast float %4882, %4833
  %4884 = fcmp fast ogt float %4883, 0.000000e+00
  br i1 %4884, label %4885, label %5232

; <label>:4885                                    ; preds = %4827
  %4886 = extractvalue %dx.types.CBufRet.i32 %4823, 1
  %4887 = lshr i32 %4886, 16
  %4888 = and i32 %4887, 255
  %4889 = uitofp i32 %4888 to float
  %4890 = lshr i32 %4886, 8
  %4891 = and i32 %4890, 255
  %4892 = uitofp i32 %4891 to float
  %4893 = and i32 %4886, 255
  %4894 = uitofp i32 %4893 to float
  %4895 = fmul fast float %4894, 0x3F70101020000000
  %4896 = fmul fast float %4892, 0x3F70101020000000
  %4897 = fmul fast float %4889, 0x3F70101020000000
  %4898 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4899 = extractvalue %dx.types.CBufRet.f32 %4898, 3
  %4900 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4901 = extractvalue %dx.types.CBufRet.i32 %4900, 0
  %4902 = lshr i32 %4901, 16
  %4903 = and i32 %4902, 255
  %4904 = uitofp i32 %4903 to float
  %4905 = lshr i32 %4901, 8
  %4906 = and i32 %4905, 255
  %4907 = uitofp i32 %4906 to float
  %4908 = and i32 %4901, 255
  %4909 = uitofp i32 %4908 to float
  %4910 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4911 = extractvalue %dx.types.CBufRet.f32 %4910, 1
  %4912 = fmul fast float %4911, 0x3F70101020000000
  %4913 = fmul fast float %4912, %4909
  %4914 = fmul fast float %4912, %4907
  %4915 = fmul fast float %4912, %4904
  %4916 = extractvalue %dx.types.CBufRet.f32 %4910, 2
  %4917 = extractvalue %dx.types.CBufRet.f32 %4910, 3
  %4918 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %4919 = extractvalue %dx.types.CBufRet.f32 %4918, 2
  %4920 = call float @dx.op.binary.f32(i32 36, float %4883, float %4919)  ; FMin(a,b)
  %4921 = extractvalue %dx.types.CBufRet.f32 %4918, 3
  %4922 = call float @dx.op.binary.f32(i32 36, float %4883, float %4921)  ; FMin(a,b)
  %4923 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %4924 = extractvalue %dx.types.CBufRet.f32 %4923, 0
  %4925 = fmul fast float %4924, %4920
  %4926 = fmul fast float %4924, %4922
  %4927 = extractvalue %dx.types.CBufRet.f32 %4923, 1
  %4928 = fadd fast float %4925, %4927
  %4929 = fadd fast float %4926, %4927
  %4930 = fmul fast float %4928, %4928
  %4931 = fmul fast float %4930, %4928
  %4932 = fmul fast float %4929, %4929
  %4933 = fmul fast float %4932, %4929
  %4934 = fcmp fast une float %4916, 0.000000e+00
  %4935 = extractvalue %dx.types.CBufRet.f32 %4923, 2
  br i1 %4934, label %4936, label %5064

; <label>:4936                                    ; preds = %4885
  %4937 = fmul fast float %4916, %4835
  %4938 = fdiv fast float 1.000000e+00, %4937
  %4939 = fcmp fast ogt float %4935, 0.000000e+00
  br i1 %4939, label %4940, label %4952

; <label>:4940                                    ; preds = %4936
  %4941 = fmul fast float %4920, %4835
  %4942 = fsub fast float %4843, %4917
  %4943 = fadd fast float %4942, %4941
  %4944 = fmul fast float %4916, 0xBFF7154760000000
  %4945 = fmul fast float %4944, %4943
  %4946 = call float @dx.op.unary.f32(i32 21, float %4945)  ; Exp(value)
  %4947 = fmul fast float %4944, %4942
  %4948 = call float @dx.op.unary.f32(i32 21, float %4947)  ; Exp(value)
  %4949 = fsub fast float %4946, %4948
  %4950 = fmul fast float %4935, %4938
  %4951 = fmul fast float %4950, %4949
  br label %4952

; <label>:4952                                    ; preds = %4940, %4936
  %4953 = phi float [ %4951, %4940 ], [ 0.000000e+00, %4936 ]
  %4954 = call float @dx.op.unary.f32(i32 6, float %4937)  ; FAbs(value)
  %4955 = fcmp fast olt float %4954, 0x3F489374C0000000
  %4956 = fsub fast float %4843, %4917
  %4957 = fmul fast float %4916, 0xBFF7154760000000
  %4958 = fmul fast float %4920, %4835
  %4959 = fadd fast float %4956, %4958
  %4960 = fmul fast float %4957, %4959
  %4961 = call float @dx.op.unary.f32(i32 21, float %4960)  ; Exp(value)
  br i1 %4955, label %4962, label %5012

; <label>:4962                                    ; preds = %4952
  %4963 = fsub fast float %4922, %4920
  %4964 = fmul fast float %4963, %4937
  %4965 = fmul fast float %4964, %4964
  %4966 = fmul fast float %4965, 5.000000e-01
  %4967 = fsub fast float 1.000000e+00, %4964
  %4968 = fadd fast float %4966, %4967
  %4969 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %4970 = extractvalue %dx.types.CBufRet.f32 %4969, 0
  %4971 = extractvalue %dx.types.CBufRet.f32 %4969, 1
  %4972 = extractvalue %dx.types.CBufRet.f32 %4969, 2
  %4973 = fmul fast float %4937, %4937
  %4974 = fmul fast float %4971, %4937
  %4975 = fmul fast float %4973, %4972
  %4976 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %4977 = extractvalue %dx.types.CBufRet.f32 %4976, 0
  %4978 = extractvalue %dx.types.CBufRet.f32 %4976, 1
  %4979 = extractvalue %dx.types.CBufRet.f32 %4976, 2
  %4980 = extractvalue %dx.types.CBufRet.f32 %4976, 3
  %4981 = fmul fast float %4933, %4929
  %4982 = call float @dx.op.dot4.f32(i32 56, float %4981, float %4933, float %4932, float %4929, float %4977, float %4978, float %4979, float %4980)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4983 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %4984 = extractvalue %dx.types.CBufRet.f32 %4983, 0
  %4985 = extractvalue %dx.types.CBufRet.f32 %4983, 1
  %4986 = extractvalue %dx.types.CBufRet.f32 %4983, 2
  %4987 = extractvalue %dx.types.CBufRet.f32 %4983, 3
  %4988 = fmul fast float %4933, %4932
  %4989 = fmul fast float %4932, %4932
  %4990 = call float @dx.op.dot4.f32(i32 56, float %4988, float %4989, float %4933, float %4932, float %4984, float %4985, float %4986, float %4987)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4991 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %4992 = extractvalue %dx.types.CBufRet.f32 %4991, 0
  %4993 = extractvalue %dx.types.CBufRet.f32 %4991, 1
  %4994 = extractvalue %dx.types.CBufRet.f32 %4991, 2
  %4995 = extractvalue %dx.types.CBufRet.f32 %4991, 3
  %4996 = fmul fast float %4933, %4933
  %4997 = call float @dx.op.dot4.f32(i32 56, float %4996, float %4988, float %4981, float %4933, float %4992, float %4993, float %4994, float %4995)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4998 = fmul fast float %4970, %4968
  %4999 = fmul fast float %4974, %4967
  %5000 = call float @dx.op.dot3.f32(i32 55, float %4998, float %4999, float %4975, float %4982, float %4990, float %4997)  ; Dot3(ax,ay,az,bx,by,bz)
  %5001 = fmul fast float %4931, %4928
  %5002 = call float @dx.op.dot4.f32(i32 56, float %5001, float %4931, float %4930, float %4928, float %4977, float %4978, float %4979, float %4980)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5003 = fmul fast float %4931, %4930
  %5004 = fmul fast float %4930, %4930
  %5005 = call float @dx.op.dot4.f32(i32 56, float %5003, float %5004, float %4931, float %4930, float %4984, float %4985, float %4986, float %4987)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5006 = fmul fast float %4931, %4931
  %5007 = call float @dx.op.dot4.f32(i32 56, float %5006, float %5003, float %5001, float %4931, float %4992, float %4993, float %4994, float %4995)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5008 = call float @dx.op.dot3.f32(i32 55, float %4970, float %4974, float %4975, float %5002, float %5005, float %5007)  ; Dot3(ax,ay,az,bx,by,bz)
  %5009 = fsub fast float %5000, %5008
  %5010 = fmul fast float %4961, %5009
  %5011 = fsub fast float -0.000000e+00, %5010
  br label %5043

; <label>:5012                                    ; preds = %4952
  %5013 = fmul fast float %4938, %4938
  %5014 = fmul fast float %5013, %4938
  %5015 = fmul fast float %5014, %4938
  %5016 = fmul fast float %4922, %4835
  %5017 = fadd fast float %4956, %5016
  %5018 = fmul fast float %4957, %5017
  %5019 = call float @dx.op.unary.f32(i32 21, float %5018)  ; Exp(value)
  %5020 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5021 = extractvalue %dx.types.CBufRet.f32 %5020, 0
  %5022 = extractvalue %dx.types.CBufRet.f32 %5020, 1
  %5023 = extractvalue %dx.types.CBufRet.f32 %5020, 2
  %5024 = extractvalue %dx.types.CBufRet.f32 %5020, 3
  %5025 = call float @dx.op.dot4.f32(i32 56, float %4933, float %4932, float %4929, float 1.000000e+00, float %5021, float %5022, float %5023, float %5024)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5026 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5027 = extractvalue %dx.types.CBufRet.f32 %5026, 0
  %5028 = extractvalue %dx.types.CBufRet.f32 %5026, 1
  %5029 = extractvalue %dx.types.CBufRet.f32 %5026, 2
  %5030 = call float @dx.op.dot3.f32(i32 55, float %4932, float %4929, float 1.000000e+00, float %5027, float %5028, float %5029)  ; Dot3(ax,ay,az,bx,by,bz)
  %5031 = extractvalue %dx.types.CBufRet.f32 %4918, 0
  %5032 = extractvalue %dx.types.CBufRet.f32 %4918, 1
  %5033 = call float @dx.op.dot2.f32(i32 54, float %4929, float 1.000000e+00, float %5031, float %5032)  ; Dot2(ax,ay,bx,by)
  %5034 = extractvalue %dx.types.CBufRet.f32 %5026, 3
  %5035 = call float @dx.op.dot4.f32(i32 56, float %4938, float %5013, float %5014, float %5015, float %5025, float %5030, float %5033, float %5034)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5036 = fmul fast float %5035, %5019
  %5037 = call float @dx.op.dot4.f32(i32 56, float %4931, float %4930, float %4928, float 1.000000e+00, float %5021, float %5022, float %5023, float %5024)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5038 = call float @dx.op.dot3.f32(i32 55, float %4930, float %4928, float 1.000000e+00, float %5027, float %5028, float %5029)  ; Dot3(ax,ay,az,bx,by,bz)
  %5039 = call float @dx.op.dot2.f32(i32 54, float %4928, float 1.000000e+00, float %5031, float %5032)  ; Dot2(ax,ay,bx,by)
  %5040 = call float @dx.op.dot4.f32(i32 56, float %4938, float %5013, float %5014, float %5015, float %5037, float %5038, float %5039, float %5034)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5041 = fmul fast float %5040, %4961
  %5042 = fsub fast float %5036, %5041
  br label %5043

; <label>:5043                                    ; preds = %5012, %4962
  %5044 = phi float [ %5011, %4962 ], [ %5042, %5012 ]
  %5045 = fadd fast float %5044, %4953
  %5046 = extractvalue %dx.types.CBufRet.f32 %4923, 3
  %5047 = fcmp fast ogt float %5046, 0.000000e+00
  br i1 %5047, label %5048, label %5081

; <label>:5048                                    ; preds = %5043
  %5049 = fmul fast float %4883, %4835
  %5050 = fadd fast float %5049, %4843
  %5051 = fsub fast float %5050, %4917
  %5052 = fmul fast float %4916, 0xBFF7154760000000
  %5053 = fmul fast float %5052, %5051
  %5054 = call float @dx.op.unary.f32(i32 21, float %5053)  ; Exp(value)
  %5055 = fmul fast float %4922, %4835
  %5056 = fsub fast float %4843, %4917
  %5057 = fadd fast float %5056, %5055
  %5058 = fmul fast float %5052, %5057
  %5059 = call float @dx.op.unary.f32(i32 21, float %5058)  ; Exp(value)
  %5060 = fsub fast float %5054, %5059
  %5061 = fmul fast float %5046, %4938
  %5062 = fmul fast float %5061, %5060
  %5063 = fadd fast float %5062, %5045
  br label %5081

; <label>:5064                                    ; preds = %4885
  %5065 = fmul fast float %4935, %4920
  %5066 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5067 = extractvalue %dx.types.CBufRet.f32 %5066, 0
  %5068 = extractvalue %dx.types.CBufRet.f32 %5066, 1
  %5069 = extractvalue %dx.types.CBufRet.f32 %5066, 2
  %5070 = extractvalue %dx.types.CBufRet.f32 %5066, 3
  %5071 = call float @dx.op.dot4.f32(i32 56, float %5067, float %5068, float %5069, float %5070, float %4933, float %4932, float %4929, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5072 = fmul fast float %5071, %4929
  %5073 = call float @dx.op.dot4.f32(i32 56, float %5067, float %5068, float %5069, float %5070, float %4931, float %4930, float %4928, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5074 = fmul fast float %5073, %4928
  %5075 = fadd fast float %5065, %5072
  %5076 = fsub fast float %5074, %5075
  %5077 = extractvalue %dx.types.CBufRet.f32 %4923, 3
  %5078 = fsub fast float %4883, %4922
  %5079 = fmul fast float %5077, %5078
  %5080 = fsub fast float %5076, %5079
  br label %5081

; <label>:5081                                    ; preds = %5064, %5048, %5043
  %5082 = phi float [ %5063, %5048 ], [ %5045, %5043 ], [ %5080, %5064 ]
  %5083 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5082)  ; IsFinite(value)
  br i1 %5083, label %5084, label %5087

; <label>:5084                                    ; preds = %5081
  %5085 = fmul fast float %5082, 0x3FF7154760000000
  %5086 = call float @dx.op.unary.f32(i32 21, float %5085)  ; Exp(value)
  br label %5087

; <label>:5087                                    ; preds = %5084, %5081
  %5088 = phi float [ %5086, %5084 ], [ 0.000000e+00, %5081 ]
  %5089 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5090 = extractvalue %dx.types.CBufRet.i32 %5089, 3
  %5091 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %47, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5092 = extractvalue %dx.types.CBufRet.i32 %5091, 2
  %5093 = and i32 %5090, 255
  %5094 = and i32 %5093, %5092
  %5095 = icmp eq i32 %5094, 0
  br i1 %5095, label %5201, label %5096

; <label>:5096                                    ; preds = %5087
  %5097 = fsub fast float -0.000000e+00, %4834
  %5098 = fsub fast float -0.000000e+00, %4835
  %5099 = fsub fast float -0.000000e+00, %4836
  %5100 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5101 = extractvalue %dx.types.CBufRet.f32 %5100, 0
  %5102 = extractvalue %dx.types.CBufRet.f32 %5100, 1
  %5103 = extractvalue %dx.types.CBufRet.f32 %5100, 2
  %5104 = call float @dx.op.dot3.f32(i32 55, float %5101, float %5102, float %5103, float %5097, float %5098, float %5099)  ; Dot3(ax,ay,az,bx,by,bz)
  %5105 = fmul fast float %4899, %4899
  %5106 = fadd fast float %5105, 1.000000e+00
  %5107 = fmul fast float %4899, 2.000000e+00
  %5108 = fmul fast float %5107, %5104
  %5109 = fadd fast float %5106, %5108
  %5110 = fsub fast float 1.000000e+00, %5105
  %5111 = fmul fast float %5110, 0x3FB45F3060000000
  %5112 = call float @dx.op.unary.f32(i32 24, float %5109)  ; Sqrt(value)
  %5113 = fmul fast float %5109, %5112
  %5114 = call float @dx.op.binary.f32(i32 35, float %5113, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5115 = fdiv fast float %5111, %5114
  %5116 = fmul fast float %4895, %5115
  %5117 = fmul fast float %4896, %5115
  %5118 = fmul fast float %4897, %5115
  %5119 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5120 = extractvalue %dx.types.CBufRet.f32 %5119, 0
  %5121 = extractvalue %dx.types.CBufRet.f32 %5119, 1
  %5122 = extractvalue %dx.types.CBufRet.f32 %5119, 2
  %5123 = fmul fast float %5116, %5120
  %5124 = fmul fast float %5117, %5121
  %5125 = fmul fast float %5118, %5122
  %5126 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5127 = extractvalue %dx.types.CBufRet.i32 %5126, 3
  %5128 = icmp eq i32 %5127, 0
  br i1 %5128, label %5194, label %5129

; <label>:5129                                    ; preds = %5096
  %5130 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5131 = extractvalue %dx.types.CBufRet.f32 %5130, 3
  %5132 = fadd fast float %5131, %4843
  %5133 = fmul fast float %4842, 0x3F50624DE0000000
  %5134 = fmul fast float %4844, 0x3F50624DE0000000
  %5135 = fmul fast float %5132, 0x3F50624DE0000000
  %5136 = fmul fast float %5133, %5133
  %5137 = fmul fast float %5134, %5134
  %5138 = fadd fast float %5136, %5137
  %5139 = fmul fast float %5135, %5135
  %5140 = fadd fast float %5138, %5139
  %5141 = call float @dx.op.unary.f32(i32 24, float %5140)  ; Sqrt(value)
  %5142 = fdiv fast float %5133, %5141
  %5143 = fdiv fast float %5134, %5141
  %5144 = fdiv fast float %5135, %5141
  %5145 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5146 = extractvalue %dx.types.CBufRet.f32 %5145, 0
  %5147 = extractvalue %dx.types.CBufRet.f32 %5145, 1
  %5148 = extractvalue %dx.types.CBufRet.f32 %5145, 2
  %5149 = call float @dx.op.dot3.f32(i32 55, float %5146, float %5148, float %5147, float %5142, float %5143, float %5144)  ; Dot3(ax,ay,az,bx,by,bz)
  %5150 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5151 = extractvalue %dx.types.CBufRet.f32 %5150, 3
  %5152 = fmul fast float %5151, 0x3F50624DE0000000
  %5153 = fmul fast float %5131, 0x3F50624DE0000000
  %5154 = fmul fast float %5152, %5152
  %5155 = fmul fast float %5153, %5153
  %5156 = fsub fast float %5154, %5155
  %5157 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5156)  ; FMax(a,b)
  %5158 = call float @dx.op.unary.f32(i32 24, float %5157)  ; Sqrt(value)
  %5159 = fmul fast float %5141, %5141
  %5160 = fsub fast float %5159, %5155
  %5161 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5160)  ; FMax(a,b)
  %5162 = call float @dx.op.unary.f32(i32 24, float %5161)  ; Sqrt(value)
  %5163 = fmul fast float %5149, %5149
  %5164 = fadd fast float %5163, -1.000000e+00
  %5165 = fmul fast float %5159, %5164
  %5166 = fadd fast float %5154, %5165
  %5167 = fmul fast float %5149, %5141
  %5168 = call float @dx.op.unary.f32(i32 24, float %5166)  ; Sqrt(value)
  %5169 = fsub fast float %5168, %5167
  %5170 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5169)  ; FMax(a,b)
  %5171 = fsub fast float %5152, %5141
  %5172 = fsub fast float %5170, %5171
  %5173 = fsub fast float %5158, %5171
  %5174 = fadd fast float %5173, %5162
  %5175 = fdiv fast float %5172, %5174
  %5176 = fcmp fast ogt float %5175, 1.000000e+00
  br i1 %5176, label %5194, label %5177

; <label>:5177                                    ; preds = %5129
  %5178 = fdiv fast float %5162, %5158
  %5179 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %13, %dx.types.Handle %34, float %5175, float %5178, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5180 = extractvalue %dx.types.ResRet.f32 %5179, 0
  %5181 = extractvalue %dx.types.ResRet.f32 %5179, 1
  %5182 = extractvalue %dx.types.ResRet.f32 %5179, 2
  %5183 = extractvalue %dx.types.CBufRet.f32 %5150, 1
  %5184 = fmul fast float %5183, %5180
  %5185 = fmul fast float %5183, %5181
  %5186 = fmul fast float %5183, %5182
  %5187 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5188 = extractvalue %dx.types.CBufRet.f32 %5187, 0
  %5189 = extractvalue %dx.types.CBufRet.f32 %5187, 1
  %5190 = extractvalue %dx.types.CBufRet.f32 %5187, 2
  %5191 = fadd fast float %5184, %5188
  %5192 = fadd fast float %5185, %5189
  %5193 = fadd fast float %5186, %5190
  br label %5194

; <label>:5194                                    ; preds = %5177, %5129, %5096
  %5195 = phi float [ %5191, %5177 ], [ 1.000000e+00, %5096 ], [ 0.000000e+00, %5129 ]
  %5196 = phi float [ %5192, %5177 ], [ 1.000000e+00, %5096 ], [ 0.000000e+00, %5129 ]
  %5197 = phi float [ %5193, %5177 ], [ 1.000000e+00, %5096 ], [ 0.000000e+00, %5129 ]
  %5198 = fmul fast float %5123, %5195
  %5199 = fmul fast float %5124, %5196
  %5200 = fmul fast float %5125, %5197
  br label %5201

; <label>:5201                                    ; preds = %5194, %5087
  %5202 = phi float [ %5198, %5194 ], [ 0.000000e+00, %5087 ]
  %5203 = phi float [ %5199, %5194 ], [ 0.000000e+00, %5087 ]
  %5204 = phi float [ %5200, %5194 ], [ 0.000000e+00, %5087 ]
  %5205 = fadd fast float %5202, %4913
  %5206 = fadd fast float %5203, %4914
  %5207 = fadd fast float %5204, %4915
  %5208 = fsub fast float 1.000000e+00, %5088
  %5209 = fmul fast float %5208, %4880
  %5210 = fmul fast float %5209, %5205
  %5211 = fmul fast float %5209, %5206
  %5212 = fmul fast float %5209, %5207
  %5213 = fmul fast float %5088, %4880
  %5214 = fmul fast float %4831, %4829
  %5215 = fdiv fast float %4883, %5214
  %5216 = call float @dx.op.unary.f32(i32 7, float %5215)  ; Saturate(value)
  %5217 = fsub fast float %4877, %4819
  %5218 = fadd fast float %5217, %5210
  %5219 = fsub fast float %4878, %4820
  %5220 = fadd fast float %5219, %5211
  %5221 = fsub fast float %4879, %4821
  %5222 = fadd fast float %5221, %5212
  %5223 = fsub fast float %5213, %4822
  %5224 = fmul fast float %5216, %5218
  %5225 = fmul fast float %5216, %5220
  %5226 = fmul fast float %5216, %5222
  %5227 = fmul fast float %5216, %5223
  %5228 = fadd fast float %5224, %4819
  %5229 = fadd fast float %5225, %4820
  %5230 = fadd fast float %5226, %4821
  %5231 = fadd fast float %5227, %4822
  br label %5232

; <label>:5232                                    ; preds = %5201, %4827, %4754, %4670
  %5233 = phi float [ 1.000000e+00, %4670 ], [ %4822, %4754 ], [ %5231, %5201 ], [ %4880, %4827 ]
  %5234 = phi float [ 0.000000e+00, %4670 ], [ %4819, %4754 ], [ %5228, %5201 ], [ %4877, %4827 ]
  %5235 = phi float [ 0.000000e+00, %4670 ], [ %4820, %4754 ], [ %5229, %5201 ], [ %4878, %4827 ]
  %5236 = phi float [ 0.000000e+00, %4670 ], [ %4821, %4754 ], [ %5230, %5201 ], [ %4879, %4827 ]
  %5237 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5238 = extractvalue %dx.types.CBufRet.f32 %5237, 1
  %5239 = extractvalue %dx.types.CBufRet.f32 %5237, 0
  %5240 = fcmp fast ogt float %5238, 0.000000e+00
  br i1 %5240, label %5241, label %5292

; <label>:5241                                    ; preds = %5232
  %5242 = extractvalue %dx.types.CBufRet.f32 %5237, 3
  %5243 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5244 = extractvalue %dx.types.CBufRet.f32 %5243, 3
  %5245 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5246 = extractvalue %dx.types.CBufRet.f32 %5245, 3
  %5247 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5248 = extractvalue %dx.types.CBufRet.f32 %5247, 3
  %5249 = fsub fast float %468, %5244
  %5250 = fsub fast float %469, %5246
  %5251 = fsub fast float %470, %5248
  %5252 = call float @dx.op.dot3.f32(i32 55, float %5249, float %5250, float %5251, float %5249, float %5250, float %5251)  ; Dot3(ax,ay,az,bx,by,bz)
  %5253 = call float @dx.op.unary.f32(i32 25, float %5252)  ; Rsqrt(value)
  %5254 = fmul fast float %5253, %5250
  %5255 = call float @dx.op.unary.f32(i32 6, float %5254)  ; FAbs(value)
  %5256 = fcmp fast olt float %5255, 0x3F1A36E2E0000000
  %5257 = select i1 %5256, float 0x3F1A36E2E0000000, float %5254
  %5258 = fmul fast float %5253, %5252
  %5259 = extractvalue %dx.types.CBufRet.f32 %5237, 2
  %5260 = fsub fast float %5258, %5259
  %5261 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5260)  ; FMax(a,b)
  %5262 = fsub fast float %469, %5242
  %5263 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5262)  ; FMax(a,b)
  %5264 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5265 = extractvalue %dx.types.CBufRet.f32 %5264, 3
  %5266 = fmul fast float %5261, %5257
  %5267 = fmul fast float %5266, %5265
  %5268 = fsub fast float -0.000000e+00, %5267
  %5269 = call float @dx.op.unary.f32(i32 6, float %5268)  ; FAbs(value)
  %5270 = fcmp fast ogt float %5269, 0x3EE4F8B580000000
  br i1 %5270, label %5271, label %5276

; <label>:5271                                    ; preds = %5241
  %5272 = fmul fast float %5267, 0xBFF7154760000000
  %5273 = call float @dx.op.unary.f32(i32 21, float %5272)  ; Exp(value)
  %5274 = fsub fast float 1.000000e+00, %5273
  %5275 = fdiv fast float %5274, %5257
  br label %5278

; <label>:5276                                    ; preds = %5241
  %5277 = fmul fast float %5265, %5261
  br label %5278

; <label>:5278                                    ; preds = %5276, %5271
  %5279 = phi float [ %5275, %5271 ], [ %5277, %5276 ]
  %5280 = fmul fast float %5239, 0xBFF7154760000000
  %5281 = fmul fast float %5280, %5263
  %5282 = call float @dx.op.unary.f32(i32 21, float %5281)  ; Exp(value)
  %5283 = fmul fast float %5282, %5279
  %5284 = call float @dx.op.binary.f32(i32 36, float %5238, float %5283)  ; FMin(a,b)
  %5285 = extractvalue %dx.types.CBufRet.f32 %5264, 0
  %5286 = extractvalue %dx.types.CBufRet.f32 %5264, 1
  %5287 = extractvalue %dx.types.CBufRet.f32 %5264, 2
  %5288 = fmul fast float %5285, %5284
  %5289 = fmul fast float %5286, %5284
  %5290 = fmul fast float %5287, %5284
  %5291 = fsub fast float 1.000000e+00, %5284
  br label %5292

; <label>:5292                                    ; preds = %5278, %5232
  %5293 = phi float [ %5288, %5278 ], [ 0.000000e+00, %5232 ]
  %5294 = phi float [ %5289, %5278 ], [ 0.000000e+00, %5232 ]
  %5295 = phi float [ %5290, %5278 ], [ 0.000000e+00, %5232 ]
  %5296 = phi float [ %5291, %5278 ], [ 1.000000e+00, %5232 ]
  %5297 = fadd fast float %5293, %5234
  %5298 = fadd fast float %5294, %5235
  %5299 = fadd fast float %5295, %5236
  %5300 = fmul fast float %5296, %5233
  %5301 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5302 = extractvalue %dx.types.CBufRet.i32 %5301, 3
  %5303 = and i32 %5302, 2
  %5304 = icmp eq i32 %5303, 0
  br i1 %5304, label %5439, label %5305

; <label>:5305                                    ; preds = %5292
  %5306 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5307 = extractvalue %dx.types.CBufRet.f32 %5306, 3
  %5308 = fmul fast float %468, 0x3F50624DE0000000
  %5309 = fmul fast float %470, 0x3F50624DE0000000
  %5310 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5311 = extractvalue %dx.types.CBufRet.f32 %5310, 3
  %5312 = fadd fast float %5311, %469
  %5313 = fmul fast float %5312, 0x3F50624DE0000000
  %5314 = fmul fast float %5308, %5308
  %5315 = fmul fast float %5313, %5313
  %5316 = fmul fast float %5309, %5309
  %5317 = fadd fast float %5316, %5314
  %5318 = fadd fast float %5317, %5315
  %5319 = call float @dx.op.unary.f32(i32 24, float %5318)  ; Sqrt(value)
  %5320 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5321 = extractvalue %dx.types.CBufRet.f32 %5320, 3
  %5322 = fmul fast float %5321, 0x3F50624DE0000000
  %5323 = fcmp ult float %5319, %5322
  %5324 = fcmp fast une float %123, 0.000000e+00
  %5325 = and i1 %5324, %5323
  br i1 %5325, label %5326, label %5427

; <label>:5326                                    ; preds = %5305
  %5327 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5328 = extractvalue %dx.types.CBufRet.f32 %5327, 0
  %5329 = extractvalue %dx.types.CBufRet.f32 %5327, 1
  %5330 = extractvalue %dx.types.CBufRet.f32 %5327, 2
  %5331 = fsub fast float %468, %5328
  %5332 = fsub fast float %469, %5329
  %5333 = fsub fast float %470, %5330
  %5334 = fmul fast float %5331, %5331
  %5335 = fmul fast float %5332, %5332
  %5336 = fadd fast float %5334, %5335
  %5337 = fmul fast float %5333, %5333
  %5338 = fadd fast float %5336, %5337
  %5339 = call float @dx.op.unary.f32(i32 24, float %5338)  ; Sqrt(value)
  %5340 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5341 = extractvalue %dx.types.CBufRet.f32 %5340, 0
  %5342 = extractvalue %dx.types.CBufRet.f32 %5340, 1
  %5343 = extractvalue %dx.types.CBufRet.f32 %5340, 3
  %5344 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5345 = extractvalue %dx.types.CBufRet.f32 %5344, 0
  %5346 = extractvalue %dx.types.CBufRet.f32 %5344, 1
  %5347 = extractvalue %dx.types.CBufRet.f32 %5344, 3
  %5348 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5349 = extractvalue %dx.types.CBufRet.f32 %5348, 0
  %5350 = extractvalue %dx.types.CBufRet.f32 %5348, 1
  %5351 = extractvalue %dx.types.CBufRet.f32 %5348, 3
  %5352 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5353 = extractvalue %dx.types.CBufRet.f32 %5352, 0
  %5354 = extractvalue %dx.types.CBufRet.f32 %5352, 1
  %5355 = extractvalue %dx.types.CBufRet.f32 %5352, 3
  %5356 = fmul fast float %5341, %468
  %5357 = call float @dx.op.tertiary.f32(i32 46, float %469, float %5345, float %5356)  ; FMad(a,b,c)
  %5358 = call float @dx.op.tertiary.f32(i32 46, float %470, float %5349, float %5357)  ; FMad(a,b,c)
  %5359 = fadd fast float %5358, %5353
  %5360 = fmul fast float %5342, %468
  %5361 = call float @dx.op.tertiary.f32(i32 46, float %469, float %5346, float %5360)  ; FMad(a,b,c)
  %5362 = call float @dx.op.tertiary.f32(i32 46, float %470, float %5350, float %5361)  ; FMad(a,b,c)
  %5363 = fadd fast float %5362, %5354
  %5364 = fmul fast float %5343, %468
  %5365 = call float @dx.op.tertiary.f32(i32 46, float %469, float %5347, float %5364)  ; FMad(a,b,c)
  %5366 = call float @dx.op.tertiary.f32(i32 46, float %470, float %5351, float %5365)  ; FMad(a,b,c)
  %5367 = fadd fast float %5366, %5355
  %5368 = fdiv fast float %5359, %5367
  %5369 = fdiv fast float %5363, %5367
  %5370 = fmul fast float %5368, 5.000000e-01
  %5371 = fmul fast float %5369, 5.000000e-01
  %5372 = fadd fast float %5370, 5.000000e-01
  %5373 = fsub fast float 5.000000e-01, %5371
  %5374 = fmul fast float %5339, 0x3F50624DE0000000
  %5375 = extractvalue %dx.types.CBufRet.f32 %5320, 0
  %5376 = fsub fast float %5374, %5375
  %5377 = fcmp fast ugt float %5376, 0.000000e+00
  br i1 %5377, label %5378, label %5427

; <label>:5378                                    ; preds = %5326
  %5379 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5380 = extractvalue %dx.types.CBufRet.f32 %5379, 3
  %5381 = fmul fast float %5380, %5376
  %5382 = call float @dx.op.unary.f32(i32 7, float %5381)  ; Saturate(value)
  %5383 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5384 = extractvalue %dx.types.CBufRet.f32 %5383, 3
  %5385 = fcmp fast olt float %5339, %5384
  br i1 %5385, label %5386, label %5389

; <label>:5386                                    ; preds = %5378
  %5387 = fdiv fast float %5339, %5384
  %5388 = fmul fast float %5387, 2.400000e+01
  br label %5396

; <label>:5389                                    ; preds = %5378
  %5390 = fsub fast float %5339, %5384
  %5391 = fsub fast float %5321, %5311
  %5392 = fsub fast float %5391, %5384
  %5393 = fdiv fast float %5390, %5392
  %5394 = fmul fast float %5393, 8.000000e+00
  %5395 = fadd fast float %5394, 2.400000e+01
  br label %5396

; <label>:5396                                    ; preds = %5389, %5386
  %5397 = phi float [ %5388, %5386 ], [ %5395, %5389 ]
  %5398 = fcmp fast olt float %5397, 5.000000e-01
  br i1 %5398, label %5399, label %5402

; <label>:5399                                    ; preds = %5396
  %5400 = fmul fast float %5397, 2.000000e+00
  %5401 = call float @dx.op.unary.f32(i32 7, float %5400)  ; Saturate(value)
  br label %5402

; <label>:5402                                    ; preds = %5399, %5396
  %5403 = phi float [ 5.000000e-01, %5399 ], [ %5397, %5396 ]
  %5404 = phi float [ %5401, %5399 ], [ 1.000000e+00, %5396 ]
  %5405 = fmul fast float %5403, 3.125000e-02
  %5406 = call float @dx.op.unary.f32(i32 24, float %5405)  ; Sqrt(value)
  %5407 = fmul fast float %5404, %5382
  %5408 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %14, %dx.types.Handle %34, float %5372, float %5373, float %5406, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5409 = extractvalue %dx.types.ResRet.f32 %5408, 0
  %5410 = extractvalue %dx.types.ResRet.f32 %5408, 1
  %5411 = extractvalue %dx.types.ResRet.f32 %5408, 2
  %5412 = extractvalue %dx.types.ResRet.f32 %5408, 3
  %5413 = fmul fast float %5412, %5407
  %5414 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5415 = extractvalue %dx.types.CBufRet.f32 %5414, 0
  %5416 = extractvalue %dx.types.CBufRet.f32 %5414, 1
  %5417 = extractvalue %dx.types.CBufRet.f32 %5414, 2
  %5418 = fmul fast float %5407, %5307
  %5419 = fmul fast float %5418, %5409
  %5420 = fmul fast float %5419, %5415
  %5421 = fmul fast float %5418, %5410
  %5422 = fmul fast float %5421, %5416
  %5423 = fmul fast float %5418, %5411
  %5424 = fmul fast float %5423, %5417
  %5425 = fsub fast float 1.000000e+00, %5413
  %5426 = call float @dx.op.unary.f32(i32 7, float %5425)  ; Saturate(value)
  br label %5427

; <label>:5427                                    ; preds = %5402, %5326, %5305
  %5428 = phi float [ 0.000000e+00, %5305 ], [ %5420, %5402 ], [ 0.000000e+00, %5326 ]
  %5429 = phi float [ 0.000000e+00, %5305 ], [ %5422, %5402 ], [ 0.000000e+00, %5326 ]
  %5430 = phi float [ 0.000000e+00, %5305 ], [ %5424, %5402 ], [ 0.000000e+00, %5326 ]
  %5431 = phi float [ 1.000000e+00, %5305 ], [ %5426, %5402 ], [ 1.000000e+00, %5326 ]
  %5432 = fmul fast float %5428, %5300
  %5433 = fmul fast float %5429, %5300
  %5434 = fmul fast float %5430, %5300
  %5435 = fadd fast float %5432, %5297
  %5436 = fadd fast float %5433, %5298
  %5437 = fadd fast float %5434, %5299
  %5438 = fmul fast float %5431, %5300
  br label %5439

; <label>:5439                                    ; preds = %5427, %5292
  %5440 = phi float [ %5438, %5427 ], [ %5300, %5292 ]
  %5441 = phi float [ %5435, %5427 ], [ %5297, %5292 ]
  %5442 = phi float [ %5436, %5427 ], [ %5298, %5292 ]
  %5443 = phi float [ %5437, %5427 ], [ %5299, %5292 ]
  %5444 = fcmp fast ogt float %5440, 0x3EE4F8B580000000
  %5445 = fsub fast float %4747, %5441
  %5446 = fdiv fast float %5445, %5440
  %5447 = select i1 %5444, float %5446, float %5441
  %5448 = fcmp fast ogt float %5440, 0x3EE4F8B580000000
  %5449 = fsub fast float %4748, %5442
  %5450 = fdiv fast float %5449, %5440
  %5451 = select i1 %5448, float %5450, float %5442
  %5452 = fcmp fast ogt float %5440, 0x3EE4F8B580000000
  %5453 = fsub fast float %4749, %5443
  %5454 = fdiv fast float %5453, %5440
  %5455 = select i1 %5452, float %5454, float %5443
  %5456 = fmul fast float %5440, %4539
  %5457 = fmul fast float %5456, %5447
  %5458 = fmul fast float %5440, %4540
  %5459 = fmul fast float %5458, %5451
  %5460 = fmul fast float %5440, %4541
  %5461 = fmul fast float %5460, %5455
  %5462 = fadd fast float %5457, %5441
  %5463 = fadd fast float %5459, %5442
  %5464 = fadd fast float %5461, %5443
  br label %5465

; <label>:5465                                    ; preds = %5439, %4662
  %5466 = phi float [ %4667, %4662 ], [ %5462, %5439 ]
  %5467 = phi float [ %4668, %4662 ], [ %5463, %5439 ]
  %5468 = phi float [ %4669, %4662 ], [ %5464, %5439 ]
  %5469 = call float @dx.op.binary.f32(i32 35, float %4074, float %4543)  ; FMax(a,b)
  %5470 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5471 = extractvalue %dx.types.CBufRet.f32 %5470, 3
  %5472 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5473 = extractvalue %dx.types.CBufRet.f32 %5472, 3
  %5474 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5475 = extractvalue %dx.types.CBufRet.f32 %5474, 3
  %5476 = call float @dx.op.unary.f32(i32 7, float %4388)  ; Saturate(value)
  %5477 = fsub fast float %468, %5471
  %5478 = fsub fast float %469, %5473
  %5479 = fsub fast float %470, %5475
  %5480 = fmul fast float %5477, %5477
  %5481 = fmul fast float %5478, %5478
  %5482 = fadd fast float %5481, %5480
  %5483 = fmul fast float %5479, %5479
  %5484 = fadd fast float %5482, %5483
  %5485 = call float @dx.op.unary.f32(i32 24, float %5484)  ; Sqrt(value)
  %5486 = fadd fast float %5485, -1.000000e+01
  %5487 = fmul fast float %5486, 0x3FA99999A0000000
  %5488 = call float @dx.op.unary.f32(i32 7, float %5487)  ; Saturate(value)
  %5489 = fmul fast float %5488, 2.000000e+00
  %5490 = fsub fast float 3.000000e+00, %5489
  %5491 = fsub fast float %4389, %1170
  %5492 = fmul fast float %5488, %5488
  %5493 = fmul fast float %5492, %5491
  %5494 = fmul fast float %5493, %5490
  %5495 = fsub fast float 1.000000e+00, %4389
  %5496 = call float @dx.op.binary.f32(i32 35, float %5476, float %5495)  ; FMax(a,b)
  %5497 = fmul fast float %4390, %4390
  %5498 = fmul fast float %4391, %4391
  %5499 = fmul fast float %4392, %4392
  %5500 = fsub fast float %4390, %5497
  %5501 = fsub fast float %4391, %5498
  %5502 = fsub fast float %4392, %5499
  %5503 = fmul fast float %5496, %5500
  %5504 = fmul fast float %5496, %5501
  %5505 = fmul fast float %5496, %5502
  %5506 = fsub fast float 1.000000e+00, %1171
  %5507 = fmul fast float %5469, %5506
  %5508 = fsub fast float %5497, %4390
  %5509 = fadd fast float %5508, %5503
  %5510 = fsub fast float %5498, %4391
  %5511 = fadd fast float %5510, %5504
  %5512 = fsub fast float %5499, %4392
  %5513 = fadd fast float %5512, %5505
  %5514 = fmul fast float %5509, %5507
  %5515 = fmul fast float %5511, %5507
  %5516 = fmul fast float %5513, %5507
  %5517 = fadd fast float %5514, %4390
  %5518 = fadd fast float %5515, %4391
  %5519 = fadd fast float %5516, %4392
  %5520 = fsub fast float %1170, %4389
  %5521 = fadd fast float %5520, %5494
  %5522 = fmul fast float %5521, %5469
  %5523 = fadd fast float %5522, %4389
  %5524 = fmul fast float %5522, %5476
  %5525 = fsub fast float %5523, %5524
  %5526 = fmul fast float %4572, %1198
  %5527 = fmul fast float %4573, %1198
  %5528 = fmul fast float %4574, %1198
  %5529 = fadd fast float %5526, %743
  %5530 = fadd fast float %5527, %744
  %5531 = fadd fast float %5528, %745
  %5532 = call float @dx.op.dot3.f32(i32 55, float %5529, float %5530, float %5531, float %5529, float %5530, float %5531)  ; Dot3(ax,ay,az,bx,by,bz)
  %5533 = call float @dx.op.unary.f32(i32 25, float %5532)  ; Rsqrt(value)
  %5534 = fmul fast float %5533, %5529
  %5535 = fmul fast float %5533, %5530
  %5536 = fmul fast float %5533, %5531
  %5537 = call float @dx.op.dot3.f32(i32 55, float %5534, float %5535, float %5536, float %184, float %185, float %186)  ; Dot3(ax,ay,az,bx,by,bz)
  %5538 = call float @dx.op.unary.f32(i32 6, float %5537)  ; FAbs(value)
  %5539 = fsub fast float 1.000000e+00, %5538
  %5540 = call float @dx.op.unary.f32(i32 23, float %5539)  ; Log(value)
  %5541 = fmul fast float %5540, %1197
  %5542 = call float @dx.op.unary.f32(i32 21, float %5541)  ; Exp(value)
  %5543 = fmul fast float %5542, %1195
  %5544 = fsub fast float %5543, %1195
  %5545 = fmul fast float %5544, %1196
  %5546 = fadd fast float %5545, %1195
  %5547 = fcmp fast ogt float %1214, 0.000000e+00
  br i1 %5547, label %5548, label %5556

; <label>:5548                                    ; preds = %5465
  %5549 = fmul fast float %1214, 1.250000e-01
  %5550 = fdiv fast float %2102, %5549
  %5551 = call float @dx.op.unary.f32(i32 7, float %5550)  ; Saturate(value)
  %5552 = fmul fast float %5551, 2.000000e+00
  %5553 = fsub fast float 3.000000e+00, %5552
  %5554 = fmul fast float %5551, %5551
  %5555 = fmul fast float %5554, %5553
  br label %5556

; <label>:5556                                    ; preds = %5548, %5465
  %5557 = phi float [ %5555, %5548 ], [ 1.000000e+00, %5465 ]
  %5558 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %46, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5559 = extractvalue %dx.types.CBufRet.i32 %5558, 1
  %5560 = add i32 %5559, 6
  %5561 = and i32 %5560, 31
  %5562 = uitofp i32 %5561 to float
  %5563 = fadd fast float %5562, %48
  %5564 = fadd fast float %5562, %49
  %5565 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5566 = extractvalue %dx.types.CBufRet.f32 %5565, 0
  %5567 = udiv i32 %5559, 5
  %5568 = uitofp i32 %5567 to float
  %5569 = call float @dx.op.unary.f32(i32 27, float %5568)  ; Round_ni(value)
  %5570 = fadd fast float %5569, %48
  %5571 = udiv i32 %5559, 25
  %5572 = uitofp i32 %5571 to float
  %5573 = call float @dx.op.unary.f32(i32 27, float %5572)  ; Round_ni(value)
  %5574 = fadd fast float %5573, %49
  %5575 = fmul fast float %5564, 2.000000e+00
  %5576 = fmul fast float %5570, 3.125000e-02
  %5577 = fmul fast float %5574, 3.125000e-02
  %5578 = fadd fast float %1212, 4.000000e+00
  %5579 = fadd fast float %5563, %5575
  %5580 = call float @dx.op.unary.f32(i32 84, float %5576)  ; DerivCoarseY(value)
  %5581 = call float @dx.op.unary.f32(i32 84, float %5577)  ; DerivCoarseY(value)
  %5582 = call float @dx.op.unary.f32(i32 83, float %5576)  ; DerivCoarseX(value)
  %5583 = call float @dx.op.unary.f32(i32 83, float %5577)  ; DerivCoarseX(value)
  %5584 = fmul fast float %1589, %5582
  %5585 = fmul fast float %1589, %5583
  %5586 = fmul fast float %1592, %5580
  %5587 = fmul fast float %1592, %5581
  %5588 = icmp ne i32 %1325, -1
  %5589 = and i32 %4387, 65535
  %5590 = icmp eq i32 %1325, %5589
  %5591 = and i1 %5588, %5590
  br i1 %5591, label %5592, label %5610

; <label>:5592                                    ; preds = %5556
  %5593 = call float @dx.op.dot2.f32(i32 54, float %5584, float %5585, float %5584, float %5585)  ; Dot2(ax,ay,bx,by)
  %5594 = call float @dx.op.dot2.f32(i32 54, float %5586, float %5587, float %5586, float %5587)  ; Dot2(ax,ay,bx,by)
  %5595 = call float @dx.op.unary.f32(i32 24, float %5593)  ; Sqrt(value)
  %5596 = call float @dx.op.unary.f32(i32 24, float %5594)  ; Sqrt(value)
  %5597 = call float @dx.op.binary.f32(i32 35, float %5595, float %5596)  ; FMax(a,b)
  %5598 = call float @dx.op.binary.f32(i32 36, float %5595, float %5596)  ; FMin(a,b)
  %5599 = fdiv fast float %5597, %5598
  %5600 = call float @dx.op.unary.f32(i32 28, float %5599)  ; Round_pi(value)
  %5601 = call float @dx.op.binary.f32(i32 36, float %5600, float 4.000000e+00)  ; FMin(a,b)
  %5602 = fmul fast float %5597, 8.192000e+03
  %5603 = fdiv fast float %5602, %5601
  %5604 = call float @dx.op.unary.f32(i32 23, float %5603)  ; Log(value)
  %5605 = fptoui float %5604 to i32
  %5606 = shl i32 %5605, 20
  %5607 = and i32 %5606, 15728640
  %5608 = and i32 %4387, -15728641
  %5609 = or i32 %5607, %5608
  br label %5610

; <label>:5610                                    ; preds = %5592, %5556
  %5611 = phi i32 [ %5609, %5592 ], [ %4387, %5556 ]
  %5612 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1438, %dx.types.Handle %37, float %5576, float %5577, float undef, float undef, i32 0, i32 0, i32 undef, float %5584, float %5585, float undef, float %5586, float %5587, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5613 = extractvalue %dx.types.ResRet.f32 %5612, 0
  %5614 = fadd fast float %5578, %5566
  %5615 = fdiv fast float %5579, %5614
  %5616 = fsub fast float -0.000000e+00, %5615
  %5617 = fcmp fast oge float %5615, %5616
  %5618 = call float @dx.op.unary.f32(i32 6, float %5615)  ; FAbs(value)
  %5619 = call float @dx.op.unary.f32(i32 22, float %5618)  ; Frc(value)
  %5620 = fsub fast float -0.000000e+00, %5619
  %5621 = select i1 %5617, float %5619, float %5620
  %5622 = fmul fast float %5621, %5614
  %5623 = fadd fast float %5622, %5613
  %5624 = fadd fast float %5614, 1.000000e+00
  %5625 = fdiv fast float %5623, %5624
  %5626 = fcmp fast oeq float %4075, 1.000000e+00
  br i1 %5626, label %5627, label %5651

; <label>:5627                                    ; preds = %5610
  %5628 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5629 = extractvalue %dx.types.CBufRet.f32 %5628, 0
  %5630 = extractvalue %dx.types.CBufRet.f32 %5628, 1
  %5631 = extractvalue %dx.types.CBufRet.f32 %5628, 2
  %5632 = extractvalue %dx.types.CBufRet.f32 %5628, 3
  %5633 = extractvalue %dx.types.CBufRet.f32 %2635, 0
  %5634 = fmul fast float %4633, %48
  %5635 = fadd fast float %5634, -5.000000e-01
  %5636 = fmul fast float %5635, %5635
  %5637 = fmul fast float %5636, %5633
  %5638 = fsub fast float %5629, %5637
  %5639 = fsub fast float %5630, %5637
  %5640 = fcmp fast ugt float %757, %5638
  br i1 %5640, label %5641, label %5651

; <label>:5641                                    ; preds = %5627
  %5642 = fcmp fast olt float %757, %5639
  br i1 %5642, label %5643, label %5651

; <label>:5643                                    ; preds = %5641
  %5644 = fsub fast float %757, %5639
  %5645 = fsub fast float %5629, %5630
  %5646 = fdiv fast float %5644, %5645
  %5647 = fsub fast float %5631, %5632
  %5648 = fmul fast float %5646, %5647
  %5649 = fadd fast float %5648, %5632
  %5650 = fmul fast float %5649, %4076
  br label %5651

; <label>:5651                                    ; preds = %5643, %5641, %5627, %5610
  %5652 = phi float [ %5650, %5643 ], [ %4076, %5641 ], [ %4076, %5610 ], [ 0.000000e+00, %5627 ]
  %5653 = fmul fast float %5546, 2.000000e+00
  %5654 = fmul fast float %5653, %5625
  %5655 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5656 = extractvalue %dx.types.CBufRet.f32 %5655, 0
  %5657 = extractvalue %dx.types.CBufRet.f32 %5655, 1
  %5658 = extractvalue %dx.types.CBufRet.f32 %5655, 2
  %5659 = extractvalue %dx.types.CBufRet.f32 %5655, 3
  %5660 = fmul fast float %4656, %5652
  %5661 = fcmp oeq float %5656, 0.000000e+00
  br i1 %5661, label %5672, label %5662

; <label>:5662                                    ; preds = %5651
  %5663 = fsub fast float 0x3FCBE76C80000000, %5517
  %5664 = fsub fast float 0x3FCBE76C80000000, %5518
  %5665 = fsub fast float 0x3FCBE76C80000000, %5519
  %5666 = fmul fast float %5656, %5663
  %5667 = fmul fast float %5656, %5664
  %5668 = fmul fast float %5656, %5665
  %5669 = fadd fast float %5666, %5517
  %5670 = fadd fast float %5667, %5518
  %5671 = fadd fast float %5668, %5519
  br label %5672

; <label>:5672                                    ; preds = %5662, %5651
  %5673 = phi float [ %5669, %5662 ], [ %5517, %5651 ]
  %5674 = phi float [ %5670, %5662 ], [ %5518, %5651 ]
  %5675 = phi float [ %5671, %5662 ], [ %5519, %5651 ]
  %5676 = fcmp oeq float %5657, 0.000000e+00
  br i1 %5676, label %5682, label %5677

; <label>:5677                                    ; preds = %5672
  %5678 = fadd fast float %5657, 1.000000e+00
  %5679 = fmul fast float %5673, %5678
  %5680 = fmul fast float %5674, %5678
  %5681 = fmul fast float %5675, %5678
  br label %5682

; <label>:5682                                    ; preds = %5677, %5672
  %5683 = phi float [ %5679, %5677 ], [ %5673, %5672 ]
  %5684 = phi float [ %5680, %5677 ], [ %5674, %5672 ]
  %5685 = phi float [ %5681, %5677 ], [ %5675, %5672 ]
  %5686 = fcmp oeq float %5658, 0.000000e+00
  br i1 %5686, label %5698, label %5687

; <label>:5687                                    ; preds = %5682
  %5688 = fadd fast float %5658, 1.000000e+00
  %5689 = call float @dx.op.unary.f32(i32 23, float %5683)  ; Log(value)
  %5690 = call float @dx.op.unary.f32(i32 23, float %5684)  ; Log(value)
  %5691 = call float @dx.op.unary.f32(i32 23, float %5685)  ; Log(value)
  %5692 = fmul fast float %5689, %5688
  %5693 = fmul fast float %5690, %5688
  %5694 = fmul fast float %5691, %5688
  %5695 = call float @dx.op.unary.f32(i32 21, float %5692)  ; Exp(value)
  %5696 = call float @dx.op.unary.f32(i32 21, float %5693)  ; Exp(value)
  %5697 = call float @dx.op.unary.f32(i32 21, float %5694)  ; Exp(value)
  br label %5698

; <label>:5698                                    ; preds = %5687, %5682
  %5699 = phi float [ %5695, %5687 ], [ %5683, %5682 ]
  %5700 = phi float [ %5696, %5687 ], [ %5684, %5682 ]
  %5701 = phi float [ %5697, %5687 ], [ %5685, %5682 ]
  %5702 = fcmp oeq float %5659, 0.000000e+00
  br i1 %5702, label %5768, label %5703

; <label>:5703                                    ; preds = %5698
  %5704 = call float @dx.op.binary.f32(i32 35, float %5700, float %5701)  ; FMax(a,b)
  %5705 = call float @dx.op.binary.f32(i32 35, float %5699, float %5704)  ; FMax(a,b)
  %5706 = call float @dx.op.binary.f32(i32 36, float %5700, float %5701)  ; FMin(a,b)
  %5707 = call float @dx.op.binary.f32(i32 36, float %5699, float %5706)  ; FMin(a,b)
  %5708 = fsub fast float %5705, %5707
  %5709 = fadd fast float %5708, 0x3EB0C6F7A0000000
  %5710 = fcmp fast une float %5705, 0.000000e+00
  %5711 = fdiv fast float %5709, %5705
  %5712 = select i1 %5710, float %5711, float 0.000000e+00
  %5713 = fcmp fast oeq float %5699, %5705
  br i1 %5713, label %5714, label %5717

; <label>:5714                                    ; preds = %5703
  %5715 = fsub fast float %5700, %5701
  %5716 = fdiv fast float %5715, %5709
  br label %5727

; <label>:5717                                    ; preds = %5703
  %5718 = fcmp fast oeq float %5700, %5705
  br i1 %5718, label %5719, label %5723

; <label>:5719                                    ; preds = %5717
  %5720 = fsub fast float %5701, %5699
  %5721 = fdiv fast float %5720, %5709
  %5722 = fadd fast float %5721, 2.000000e+00
  br label %5727

; <label>:5723                                    ; preds = %5717
  %5724 = fsub fast float %5699, %5700
  %5725 = fdiv fast float %5724, %5709
  %5726 = fadd fast float %5725, 4.000000e+00
  br label %5727

; <label>:5727                                    ; preds = %5723, %5719, %5714
  %5728 = phi float [ %5716, %5714 ], [ %5722, %5719 ], [ %5726, %5723 ]
  %5729 = fmul fast float %5728, 0x3FC5555560000000
  %5730 = call float @dx.op.unary.f32(i32 22, float %5729)  ; Frc(value)
  %5731 = fadd fast float %5659, 1.000000e+00
  %5732 = fmul fast float %5712, %5731
  %5733 = fadd fast float %5730, 0x3FE5555560000000
  %5734 = fadd fast float %5730, 0x3FD5555560000000
  %5735 = call float @dx.op.unary.f32(i32 22, float %5730)  ; Frc(value)
  %5736 = call float @dx.op.unary.f32(i32 22, float %5733)  ; Frc(value)
  %5737 = call float @dx.op.unary.f32(i32 22, float %5734)  ; Frc(value)
  %5738 = fmul fast float %5735, 2.000000e+00
  %5739 = fmul fast float %5736, 2.000000e+00
  %5740 = fmul fast float %5737, 2.000000e+00
  %5741 = fadd fast float %5738, -1.000000e+00
  %5742 = fadd fast float %5739, -1.000000e+00
  %5743 = fadd fast float %5740, -1.000000e+00
  %5744 = call float @dx.op.unary.f32(i32 6, float %5741)  ; FAbs(value)
  %5745 = call float @dx.op.unary.f32(i32 6, float %5742)  ; FAbs(value)
  %5746 = call float @dx.op.unary.f32(i32 6, float %5743)  ; FAbs(value)
  %5747 = fmul fast float %5744, 3.000000e+00
  %5748 = fmul fast float %5745, 3.000000e+00
  %5749 = fmul fast float %5746, 3.000000e+00
  %5750 = fadd fast float %5747, -1.000000e+00
  %5751 = fadd fast float %5748, -1.000000e+00
  %5752 = fadd fast float %5749, -1.000000e+00
  %5753 = call float @dx.op.unary.f32(i32 7, float %5750)  ; Saturate(value)
  %5754 = call float @dx.op.unary.f32(i32 7, float %5751)  ; Saturate(value)
  %5755 = call float @dx.op.unary.f32(i32 7, float %5752)  ; Saturate(value)
  %5756 = fadd fast float %5753, -1.000000e+00
  %5757 = fadd fast float %5754, -1.000000e+00
  %5758 = fadd fast float %5755, -1.000000e+00
  %5759 = fmul fast float %5756, %5732
  %5760 = fmul fast float %5757, %5732
  %5761 = fmul fast float %5758, %5732
  %5762 = fadd fast float %5759, 1.000000e+00
  %5763 = fadd fast float %5760, 1.000000e+00
  %5764 = fadd fast float %5761, 1.000000e+00
  %5765 = fmul fast float %5762, %5705
  %5766 = fmul fast float %5763, %5705
  %5767 = fmul fast float %5764, %5705
  br label %5768

; <label>:5768                                    ; preds = %5727, %5698
  %5769 = phi float [ %5765, %5727 ], [ %5699, %5698 ]
  %5770 = phi float [ %5766, %5727 ], [ %5700, %5698 ]
  %5771 = phi float [ %5767, %5727 ], [ %5701, %5698 ]
  %5772 = fmul fast float %2944, %1178
  %5773 = fcmp fast une float %1218, 0.000000e+00
  br i1 %5773, label %5774, label %5789

; <label>:5774                                    ; preds = %5768
  %5775 = fmul fast float %5525, 0x3FCD70A380000000
  %5776 = fsub fast float 0x3FE8F5C280000000, %5775
  %5777 = fdiv fast float %5769, %5776
  %5778 = fdiv fast float %5770, %5776
  %5779 = fdiv fast float %5771, %5776
  %5780 = fsub fast float %5777, %5769
  %5781 = fsub fast float %5778, %5770
  %5782 = fsub fast float %5779, %5771
  %5783 = fmul fast float %5780, %5654
  %5784 = fmul fast float %5781, %5654
  %5785 = fmul fast float %5782, %5654
  %5786 = fadd fast float %5783, %5769
  %5787 = fadd fast float %5784, %5770
  %5788 = fadd fast float %5785, %5771
  br label %5789

; <label>:5789                                    ; preds = %5774, %5768
  %5790 = phi float [ %5786, %5774 ], [ %5769, %5768 ]
  %5791 = phi float [ %5787, %5774 ], [ %5770, %5768 ]
  %5792 = phi float [ %5788, %5774 ], [ %5771, %5768 ]
  %5793 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %24, i32 0, i32 %4554, i32 %4555, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5794 = extractvalue %dx.types.ResRet.f32 %5793, 0
  %5795 = extractvalue %dx.types.ResRet.f32 %5793, 1
  %5796 = fmul fast float %5794, 2.000000e+00
  %5797 = fmul fast float %5795, 2.000000e+00
  %5798 = fadd fast float %5796, -1.000000e+00
  %5799 = fadd fast float %5797, -1.000000e+00
  %5800 = call float @dx.op.unary.f32(i32 6, float %5798)  ; FAbs(value)
  %5801 = fsub fast float 1.000000e+00, %5800
  %5802 = call float @dx.op.unary.f32(i32 6, float %5799)  ; FAbs(value)
  %5803 = fsub fast float %5801, %5802
  %5804 = fcmp fast olt float %5803, 0.000000e+00
  br i1 %5804, label %5805, label %5813

; <label>:5805                                    ; preds = %5789
  %5806 = fsub fast float 1.000000e+00, %5802
  %5807 = fcmp fast oge float %5798, 0.000000e+00
  %5808 = fsub fast float -0.000000e+00, %5806
  %5809 = select i1 %5807, float %5806, float %5808
  %5810 = fcmp fast oge float %5799, 0.000000e+00
  %5811 = fsub fast float -0.000000e+00, %5801
  %5812 = select i1 %5810, float %5801, float %5811
  br label %5813

; <label>:5813                                    ; preds = %5805, %5789
  %5814 = phi float [ %5809, %5805 ], [ %5798, %5789 ]
  %5815 = phi float [ %5812, %5805 ], [ %5799, %5789 ]
  %5816 = call float @dx.op.dot3.f32(i32 55, float %5814, float %5815, float %5803, float %5814, float %5815, float %5803)  ; Dot3(ax,ay,az,bx,by,bz)
  %5817 = call float @dx.op.unary.f32(i32 25, float %5816)  ; Rsqrt(value)
  %5818 = fmul fast float %5817, %5814
  %5819 = fmul fast float %5817, %5815
  %5820 = fmul fast float %5817, %5803
  %5821 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5822 = extractvalue %dx.types.CBufRet.f32 %5821, 0
  %5823 = extractvalue %dx.types.CBufRet.f32 %5821, 1
  %5824 = extractvalue %dx.types.CBufRet.f32 %5821, 2
  %5825 = fmul fast float %4606, %5818
  %5826 = call float @dx.op.tertiary.f32(i32 46, float %5819, float %4608, float %5825)  ; FMad(a,b,c)
  %5827 = call float @dx.op.tertiary.f32(i32 46, float %5820, float %5822, float %5826)  ; FMad(a,b,c)
  %5828 = fmul fast float %4609, %5818
  %5829 = call float @dx.op.tertiary.f32(i32 46, float %5819, float %4610, float %5828)  ; FMad(a,b,c)
  %5830 = call float @dx.op.tertiary.f32(i32 46, float %5820, float %5823, float %5829)  ; FMad(a,b,c)
  %5831 = fmul fast float %4611, %5818
  %5832 = call float @dx.op.tertiary.f32(i32 46, float %5819, float %4612, float %5831)  ; FMad(a,b,c)
  %5833 = call float @dx.op.tertiary.f32(i32 46, float %5820, float %5824, float %5832)  ; FMad(a,b,c)
  %5834 = fadd fast float %1201, -1.000000e+00
  %5835 = call float @dx.op.unary.f32(i32 7, float %1201)  ; Saturate(value)
  %5836 = fmul fast float %5834, 0x3FC24924A0000000
  %5837 = fadd fast float %5836, -1.000000e+00
  %5838 = fmul fast float %5835, %5837
  %5839 = fadd fast float %5838, 1.000000e+00
  %5840 = fmul fast float %4655, %4655
  %5841 = fmul fast float %5840, 0x3FA47AE140000000
  %5842 = call float @dx.op.dot3.f32(i32 55, float %184, float %185, float %186, float %5827, float %5830, float %5833)  ; Dot3(ax,ay,az,bx,by,bz)
  %5843 = fmul fast float %5842, 2.000000e+00
  %5844 = fmul fast float %5843, %5827
  %5845 = fmul fast float %5843, %5830
  %5846 = fmul fast float %5843, %5833
  %5847 = fsub fast float %184, %5844
  %5848 = fsub fast float %185, %5845
  %5849 = fsub fast float %186, %5846
  %5850 = call float @dx.op.dot3.f32(i32 55, float %5847, float %5848, float %5849, float %743, float %744, float %745)  ; Dot3(ax,ay,az,bx,by,bz)
  %5851 = fmul fast float %5850, %1216
  %5852 = fadd fast float %5851, 1.000000e+00
  %5853 = call float @dx.op.unary.f32(i32 7, float %5852)  ; Saturate(value)
  %5854 = fmul fast float %5853, %5853
  %5855 = fmul fast float %5854, %5557
  %5856 = call float @dx.op.unary.f32(i32 7, float %5790)  ; Saturate(value)
  %5857 = call float @dx.op.unary.f32(i32 7, float %5791)  ; Saturate(value)
  %5858 = call float @dx.op.unary.f32(i32 7, float %5792)  ; Saturate(value)
  %5859 = call float @dx.op.binary.f32(i32 35, float 0x3F847AE140000000, float %5525)  ; FMax(a,b)
  %5860 = call float @dx.op.unary.f32(i32 7, float %5859)  ; Saturate(value)
  %5861 = call float @dx.op.binary.f32(i32 35, float %5841, float %4388)  ; FMax(a,b)
  %5862 = call float @dx.op.unary.f32(i32 7, float %5861)  ; Saturate(value)
  %5863 = call float @dx.op.unary.f32(i32 7, float %3674)  ; Saturate(value)
  %5864 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5862)  ; FMin(a,b)
  %5865 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5466)  ; FMax(a,b)
  %5866 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5467)  ; FMax(a,b)
  %5867 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5468)  ; FMax(a,b)
  %5868 = call float @dx.op.unary.f32(i32 7, float %5654)  ; Saturate(value)
  %5869 = and i32 %5611, 15728640
  %5870 = icmp eq i32 %5869, 15728640
  br i1 %5870, label %5887, label %5871

; <label>:5871                                    ; preds = %5813
  %5872 = call float @dx.op.unary.f32(i32 6, float %757)  ; FAbs(value)
  %5873 = fmul fast float %5872, 0x3F7B4E81C0000000
  %5874 = fadd fast float %5873, 1.000000e+00
  %5875 = call float @dx.op.unary.f32(i32 23, float %5874)  ; Log(value)
  %5876 = call float @dx.op.unary.f32(i32 7, float %5875)  ; Saturate(value)
  %5877 = fmul fast float %5876, 1.500000e+01
  %5878 = fptoui float %5877 to i32
  %5879 = shl i32 %5878, 16
  %5880 = and i32 %5879, 983040
  %5881 = or i32 %5880, %5869
  %5882 = lshr exact i32 %5881, 16
  %5883 = and i32 %5882, 255
  %5884 = shl i32 %5611, 2
  %5885 = and i32 %5884, 262140
  %5886 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %1, i32 6, i32 %5885, i32 undef, i32 undef, i32 %5883)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %5887

; <label>:5887                                    ; preds = %5871, %5813
  %5888 = fcmp fast ogt float %5863, 0.000000e+00
  %5889 = fcmp fast ogt float %5660, 0.000000e+00
  %5890 = and i1 %5889, %5888
  br i1 %5890, label %5891, label %6142

; <label>:5891                                    ; preds = %5887
  %5892 = fmul fast float %5864, 1.250000e+02
  %5893 = fadd fast float %5892, -2.500000e-01
  %5894 = call float @dx.op.unary.f32(i32 7, float %5893)  ; Saturate(value)
  %5895 = fsub fast float 1.000000e+00, %5862
  %5896 = fptrunc float %5862 to half
  %5897 = fptrunc float %5864 to half
  %5898 = fptrunc float %5856 to half
  %5899 = fptrunc float %5857 to half
  %5900 = fptrunc float %5858 to half
  %5901 = fsub fast half %5898, %5897
  %5902 = fsub fast half %5899, %5897
  %5903 = fsub fast half %5900, %5897
  %5904 = fmul fast half %5901, %5896
  %5905 = fmul fast half %5902, %5896
  %5906 = fmul fast half %5903, %5896
  %5907 = fadd fast half %5904, %5897
  %5908 = fadd fast half %5905, %5897
  %5909 = fadd fast half %5906, %5897
  %5910 = fpext half %5907 to float
  %5911 = fpext half %5908 to float
  %5912 = fpext half %5909 to float
  %5913 = fcmp fast oeq float %5772, 0.000000e+00
  br i1 %5913, label %6040, label %5914

; <label>:5914                                    ; preds = %5891
  %5915 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5916 = extractvalue %dx.types.CBufRet.f32 %5915, 3
  %5917 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5918 = extractvalue %dx.types.CBufRet.f32 %5917, 3
  %5919 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5920 = extractvalue %dx.types.CBufRet.f32 %5919, 3
  %5921 = fsub fast float %5916, %468
  %5922 = fsub fast float %5918, %469
  %5923 = fsub fast float %5920, %470
  %5924 = call float @dx.op.dot3.f32(i32 55, float %5921, float %5922, float %5923, float %5921, float %5922, float %5923)  ; Dot3(ax,ay,az,bx,by,bz)
  %5925 = call float @dx.op.unary.f32(i32 25, float %5924)  ; Rsqrt(value)
  %5926 = fmul fast float %5925, %5921
  %5927 = fmul fast float %5925, %5922
  %5928 = fmul fast float %5923, %5925
  %5929 = call float @dx.op.dot3.f32(i32 55, float %5926, float %5927, float %5928, float %5827, float %5830, float %5833)  ; Dot3(ax,ay,az,bx,by,bz)
  %5930 = call float @dx.op.binary.f32(i32 35, float %5929, float 0.000000e+00)  ; FMax(a,b)
  %5931 = call float @dx.op.binary.f32(i32 36, float %5930, float 1.000000e+00)  ; FMin(a,b)
  %5932 = call float @dx.op.binary.f32(i32 35, float %5862, float %5864)  ; FMax(a,b)
  %5933 = fmul fast float %5932, 1.000000e+01
  %5934 = fadd fast float %5933, 1.000000e+00
  %5935 = fdiv fast float 1.000000e+00, %1179
  %5936 = fmul fast float %5935, %5935
  %5937 = fmul fast float %5931, %5931
  %5938 = fsub fast float 1.000000e+00, %5937
  %5939 = fmul fast float %5936, %5938
  %5940 = fsub fast float 1.000000e+00, %5939
  %5941 = call float @dx.op.unary.f32(i32 6, float %5940)  ; FAbs(value)
  %5942 = call float @dx.op.unary.f32(i32 24, float %5941)  ; Sqrt(value)
  %5943 = fmul fast float %1179, 2.000000e+00
  %5944 = fmul fast float %5943, %5772
  %5945 = fmul fast float %5944, %5942
  %5946 = fcmp fast ogt float %5934, %1179
  %5947 = select i1 %5946, float 0x400921FB60000000, float 0.000000e+00
  %5948 = fmul fast float %5945, 0x401921FB60000000
  %5949 = fmul fast float %5945, 0x3F85A18C40000000
  %5950 = fmul fast float %5945, 0x3F871A1340000000
  %5951 = fmul fast float %5945, 0x3F8C6AE8A0000000
  %5952 = fadd fast float %5949, %5947
  %5953 = fadd fast float %5950, %5947
  %5954 = fadd fast float %5951, %5947
  %5955 = call float @dx.op.unary.f32(i32 12, float %5952)  ; Cos(value)
  %5956 = call float @dx.op.unary.f32(i32 12, float %5953)  ; Cos(value)
  %5957 = call float @dx.op.unary.f32(i32 12, float %5954)  ; Cos(value)
  %5958 = fmul fast float %5955, 0x3FEB1741E0000000
  %5959 = fmul fast float %5945, 0xBE650FC560000000
  %5960 = fmul fast float %5959, %5948
  %5961 = fmul fast float %5945, 0xBE76A40C40000000
  %5962 = fmul fast float %5961, %5948
  %5963 = fmul fast float %5945, 0xBE7016D420000000
  %5964 = fmul fast float %5963, %5948
  %5965 = call float @dx.op.unary.f32(i32 21, float %5960)  ; Exp(value)
  %5966 = call float @dx.op.unary.f32(i32 21, float %5962)  ; Exp(value)
  %5967 = call float @dx.op.unary.f32(i32 21, float %5964)  ; Exp(value)
  %5968 = fmul fast float %5958, %5965
  %5969 = fmul fast float %5945, 0x3F8CD2AD00000000
  %5970 = fadd fast float %5969, %5947
  %5971 = call float @dx.op.unary.f32(i32 12, float %5970)  ; Cos(value)
  %5972 = fmul fast float %5971, 0x3FC3B1AF40000000
  %5973 = fmul fast float %5945, 0xBE66097040000000
  %5974 = fmul fast float %5973, %5948
  %5975 = call float @dx.op.unary.f32(i32 21, float %5974)  ; Exp(value)
  %5976 = fmul fast float %5972, %5975
  %5977 = fadd fast float %5976, %5968
  %5978 = fmul fast float %5977, 0x3FC5555820000000
  %5979 = fmul fast float %5956, 0x3FC55661C0000000
  %5980 = fmul fast float %5979, %5966
  %5981 = fmul fast float %5957, 0x3FC55B7600000000
  %5982 = fmul fast float %5981, %5967
  %5983 = fsub fast float 0x3FE5555600000000, %5978
  %5984 = fsub fast float 0x3FE5555600000000, %5980
  %5985 = fsub fast float 0x3FE5555600000000, %5982
  %5986 = fsub fast float %5983, %5978
  %5987 = fsub fast float %5984, %5980
  %5988 = fsub fast float %5985, %5982
  %5989 = fmul fast float %5947, 2.000000e+00
  %5990 = fmul fast float %5945, 0x402921FB60000000
  %5991 = fmul fast float %5945, 0x3F95A18C40000000
  %5992 = fmul fast float %5945, 0x3F971A1340000000
  %5993 = fmul fast float %5945, 0x3F9C6AE8A0000000
  %5994 = fadd fast float %5991, %5989
  %5995 = fadd fast float %5992, %5989
  %5996 = fadd fast float %5993, %5989
  %5997 = call float @dx.op.unary.f32(i32 12, float %5994)  ; Cos(value)
  %5998 = call float @dx.op.unary.f32(i32 12, float %5995)  ; Cos(value)
  %5999 = call float @dx.op.unary.f32(i32 12, float %5996)  ; Cos(value)
  %6000 = fmul fast float %5997, 0x3FEB1741E0000000
  %6001 = fmul fast float %5945, 0xBE750FC560000000
  %6002 = fmul fast float %6001, %5990
  %6003 = fmul fast float %5945, 0xBE86A40C40000000
  %6004 = fmul fast float %6003, %5990
  %6005 = fmul fast float %5945, 0xBE8016D420000000
  %6006 = fmul fast float %6005, %5990
  %6007 = call float @dx.op.unary.f32(i32 21, float %6002)  ; Exp(value)
  %6008 = call float @dx.op.unary.f32(i32 21, float %6004)  ; Exp(value)
  %6009 = call float @dx.op.unary.f32(i32 21, float %6006)  ; Exp(value)
  %6010 = fmul fast float %6000, %6007
  %6011 = fmul fast float %5945, 0x3F9CD2AD00000000
  %6012 = fadd fast float %6011, %5989
  %6013 = call float @dx.op.unary.f32(i32 12, float %6012)  ; Cos(value)
  %6014 = fmul fast float %6013, 0x3FC3B1AF40000000
  %6015 = fmul fast float %5945, 0xBE76097040000000
  %6016 = fmul fast float %6015, %5990
  %6017 = call float @dx.op.unary.f32(i32 21, float %6016)  ; Exp(value)
  %6018 = fmul fast float %6014, %6017
  %6019 = fadd fast float %6018, %6010
  %6020 = fmul fast float %6019, 0x3FB55554C0000000
  %6021 = fmul fast float %5998, 0x3FB5565E60000000
  %6022 = fmul fast float %6021, %6008
  %6023 = fmul fast float %5999, 0x3FB55B72A0000000
  %6024 = fmul fast float %6023, %6009
  %6025 = fsub fast float %5986, %6020
  %6026 = fsub fast float %5987, %6022
  %6027 = fsub fast float %5988, %6024
  %6028 = fsub fast float %6025, %6020
  %6029 = fsub fast float %6026, %6022
  %6030 = fsub fast float %6027, %6024
  %6031 = fmul fast float %6028, 0x4002F72420000000
  %6032 = call float @dx.op.tertiary.f32(i32 46, float %6029, float 0xBFECCD21C0000000, float %6031)  ; FMad(a,b,c)
  %6033 = call float @dx.op.tertiary.f32(i32 46, float %6030, float 0xBFDE1EDD40000000, float %6032)  ; FMad(a,b,c)
  %6034 = fmul fast float %6028, 0xBFE071BF00000000
  %6035 = call float @dx.op.tertiary.f32(i32 46, float %6029, float 0x3FF6CE0B20000000, float %6034)  ; FMad(a,b,c)
  %6036 = call float @dx.op.tertiary.f32(i32 46, float %6030, float 0x3FB6AD4540000000, float %6035)  ; FMad(a,b,c)
  %6037 = fmul fast float %6028, 0x3F75B390C0000000
  %6038 = call float @dx.op.tertiary.f32(i32 46, float %6029, float 0xBF8E185C20000000, float %6037)  ; FMad(a,b,c)
  %6039 = call float @dx.op.tertiary.f32(i32 46, float %6030, float 0x3FF0267D40000000, float %6038)  ; FMad(a,b,c)
  br label %6040

; <label>:6040                                    ; preds = %5914, %5891
  %6041 = phi float [ %6033, %5914 ], [ 1.000000e+00, %5891 ]
  %6042 = phi float [ %6036, %5914 ], [ 1.000000e+00, %5891 ]
  %6043 = phi float [ %6039, %5914 ], [ 1.000000e+00, %5891 ]
  %6044 = fmul fast float %6041, %5910
  %6045 = fmul fast float %6042, %5911
  %6046 = fmul fast float %6043, %5912
  %6047 = call float @dx.op.binary.f32(i32 36, float %5855, float %5894)  ; FMin(a,b)
  %6048 = call float @dx.op.dot3.f32(i32 55, float %5827, float %5830, float %5833, float %4545, float %4546, float %4547)  ; Dot3(ax,ay,az,bx,by,bz)
  %6049 = call float @dx.op.unary.f32(i32 7, float %6048)  ; Saturate(value)
  %6050 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %38, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6051 = extractvalue %dx.types.CBufRet.i32 %6050, 0
  %6052 = icmp eq i32 %6051, 0
  br i1 %6052, label %6082, label %6053

; <label>:6053                                    ; preds = %6040
  %6054 = extractvalue %dx.types.CBufRet.i32 %6050, 1
  %6055 = icmp eq i32 %6054, 0
  br i1 %6055, label %6063, label %6056

; <label>:6056                                    ; preds = %6053
  %6057 = uitofp i32 %758 to float
  %6058 = uitofp i32 %759 to float
  %6059 = fmul fast float %6057, 5.000000e-01
  %6060 = fmul fast float %6058, 5.000000e-01
  %6061 = fptoui float %6059 to i32
  %6062 = fptoui float %6060 to i32
  br label %6063

; <label>:6063                                    ; preds = %6056, %6053
  %6064 = phi i32 [ %6061, %6056 ], [ %758, %6053 ]
  %6065 = phi i32 [ %6062, %6056 ], [ %759, %6053 ]
  %6066 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %10, i32 0, i32 %6064, i32 %6065, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6067 = extractvalue %dx.types.ResRet.f32 %6066, 0
  %6068 = extractvalue %dx.types.ResRet.f32 %6066, 1
  %6069 = extractvalue %dx.types.ResRet.f32 %6066, 2
  %6070 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %9, i32 0, i32 %6064, i32 %6065, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6071 = extractvalue %dx.types.ResRet.f32 %6070, 0
  %6072 = extractvalue %dx.types.ResRet.f32 %6070, 1
  %6073 = extractvalue %dx.types.ResRet.f32 %6070, 2
  %6074 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %45, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6075 = extractvalue %dx.types.CBufRet.f32 %6074, 1
  %6076 = fmul fast float %6075, %6067
  %6077 = fmul fast float %6075, %6068
  %6078 = fmul fast float %6075, %6069
  %6079 = fmul fast float %6075, %6071
  %6080 = fmul fast float %6075, %6072
  %6081 = fmul fast float %6075, %6073
  br label %6082

; <label>:6082                                    ; preds = %6063, %6040
  %6083 = phi float [ %6079, %6063 ], [ 0.000000e+00, %6040 ]
  %6084 = phi float [ %6080, %6063 ], [ 0.000000e+00, %6040 ]
  %6085 = phi float [ %6081, %6063 ], [ 0.000000e+00, %6040 ]
  %6086 = phi float [ %6076, %6063 ], [ 0.000000e+00, %6040 ]
  %6087 = phi float [ %6077, %6063 ], [ 0.000000e+00, %6040 ]
  %6088 = phi float [ %6078, %6063 ], [ 0.000000e+00, %6040 ]
  %6089 = fmul fast float %5856, %5895
  %6090 = fmul fast float %6089, %5863
  %6091 = fmul fast float %6090, %6086
  %6092 = fmul fast float %5857, %5895
  %6093 = fmul fast float %6092, %5863
  %6094 = fmul fast float %6093, %6087
  %6095 = fmul fast float %5858, %5895
  %6096 = fmul fast float %6095, %5863
  %6097 = fmul fast float %6096, %6088
  %6098 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %19, %dx.types.Handle %34, float %6049, float %5860, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6099 = extractvalue %dx.types.ResRet.f32 %6098, 0
  %6100 = extractvalue %dx.types.ResRet.f32 %6098, 1
  %6101 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %6102 = extractvalue %dx.types.CBufRet.f32 %6101, 1
  %6103 = extractvalue %dx.types.CBufRet.f32 %6101, 2
  %6104 = fmul fast float %6099, %6044
  %6105 = fmul fast float %6099, %6045
  %6106 = fmul fast float %6099, %6046
  %6107 = call float @dx.op.dot3.f32(i32 55, float %6044, float %6045, float %6046, float 0x3FD51EB860000000, float 0x3FD51EB860000000, float 0x3FD51EB860000000)  ; Dot3(ax,ay,az,bx,by,bz)
  %6108 = fmul fast float %6107, 5.000000e+01
  %6109 = call float @dx.op.unary.f32(i32 7, float %6108)  ; Saturate(value)
  %6110 = fmul fast float %6109, %6100
  %6111 = fadd fast float %6102, %6104
  %6112 = fadd fast float %6111, %6110
  %6113 = fadd fast float %6102, %6105
  %6114 = fadd fast float %6113, %6110
  %6115 = fadd fast float %6102, %6106
  %6116 = fadd fast float %6115, %6110
  %6117 = call float @dx.op.unary.f32(i32 7, float %6112)  ; Saturate(value)
  %6118 = call float @dx.op.unary.f32(i32 7, float %6114)  ; Saturate(value)
  %6119 = call float @dx.op.unary.f32(i32 7, float %6116)  ; Saturate(value)
  %6120 = fadd fast float %6099, %6100
  %6121 = fdiv fast float 1.000000e+00, %6120
  %6122 = fadd fast float %6121, -1.000000e+00
  %6123 = fmul fast float %6122, %6044
  %6124 = fmul fast float %6122, %6045
  %6125 = fmul fast float %6122, %6046
  %6126 = fadd fast float %6123, 1.000000e+00
  %6127 = fadd fast float %6124, 1.000000e+00
  %6128 = fadd fast float %6125, 1.000000e+00
  %6129 = fmul fast float %5863, %6047
  %6130 = fmul fast float %6129, %6083
  %6131 = fmul fast float %6130, %6103
  %6132 = fmul fast float %6131, %6117
  %6133 = fmul fast float %6132, %6126
  %6134 = fmul fast float %6129, %6084
  %6135 = fmul fast float %6134, %6103
  %6136 = fmul fast float %6135, %6118
  %6137 = fmul fast float %6136, %6127
  %6138 = fmul fast float %6129, %6085
  %6139 = fmul fast float %6138, %6103
  %6140 = fmul fast float %6139, %6119
  %6141 = fmul fast float %6140, %6128
  br label %6142

; <label>:6142                                    ; preds = %6082, %5887
  %6143 = phi float [ %6091, %6082 ], [ 0.000000e+00, %5887 ]
  %6144 = phi float [ %6094, %6082 ], [ 0.000000e+00, %5887 ]
  %6145 = phi float [ %6097, %6082 ], [ 0.000000e+00, %5887 ]
  %6146 = phi float [ %6133, %6082 ], [ 0.000000e+00, %5887 ]
  %6147 = phi float [ %6137, %6082 ], [ 0.000000e+00, %5887 ]
  %6148 = phi float [ %6141, %6082 ], [ 0.000000e+00, %5887 ]
  br i1 %5889, label %6149, label %8500

; <label>:6149                                    ; preds = %6142
  %6150 = and i32 %758, 31
  %6151 = and i32 %759, 31
  %6152 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %29, i32 0, i32 %6150, i32 %6151, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6153 = extractvalue %dx.types.ResRet.f32 %6152, 0
  %6154 = fmul fast float %6153, 0x401921FB60000000
  %6155 = call float @dx.op.unary.f32(i32 13, float %6154)  ; Sin(value)
  %6156 = call float @dx.op.unary.f32(i32 12, float %6154)  ; Cos(value)
  %6157 = fmul fast float %5864, 1.250000e+02
  %6158 = fadd fast float %6157, -2.500000e-01
  %6159 = call float @dx.op.unary.f32(i32 7, float %6158)  ; Saturate(value)
  %6160 = fsub fast float 1.000000e+00, %5862
  %6161 = fptrunc float %5862 to half
  %6162 = fptrunc float %5864 to half
  %6163 = fptrunc float %5856 to half
  %6164 = fptrunc float %5857 to half
  %6165 = fptrunc float %5858 to half
  %6166 = fsub fast half %6163, %6162
  %6167 = fsub fast half %6164, %6162
  %6168 = fsub fast half %6165, %6162
  %6169 = fmul fast half %6166, %6161
  %6170 = fmul fast half %6167, %6161
  %6171 = fmul fast half %6168, %6161
  %6172 = fadd fast half %6169, %6162
  %6173 = fadd fast half %6170, %6162
  %6174 = fadd fast half %6171, %6162
  %6175 = fpext half %6172 to float
  %6176 = fpext half %6173 to float
  %6177 = fpext half %6174 to float
  %6178 = fcmp fast oeq float %5772, 0.000000e+00
  br i1 %6178, label %6305, label %6179

; <label>:6179                                    ; preds = %6149
  %6180 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6181 = extractvalue %dx.types.CBufRet.f32 %6180, 3
  %6182 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6183 = extractvalue %dx.types.CBufRet.f32 %6182, 3
  %6184 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6185 = extractvalue %dx.types.CBufRet.f32 %6184, 3
  %6186 = fsub fast float %6181, %468
  %6187 = fsub fast float %6183, %469
  %6188 = fsub fast float %6185, %470
  %6189 = call float @dx.op.dot3.f32(i32 55, float %6186, float %6187, float %6188, float %6186, float %6187, float %6188)  ; Dot3(ax,ay,az,bx,by,bz)
  %6190 = call float @dx.op.unary.f32(i32 25, float %6189)  ; Rsqrt(value)
  %6191 = fmul fast float %6190, %6186
  %6192 = fmul fast float %6190, %6187
  %6193 = fmul fast float %6188, %6190
  %6194 = call float @dx.op.dot3.f32(i32 55, float %6191, float %6192, float %6193, float %5827, float %5830, float %5833)  ; Dot3(ax,ay,az,bx,by,bz)
  %6195 = call float @dx.op.binary.f32(i32 35, float %6194, float 0.000000e+00)  ; FMax(a,b)
  %6196 = call float @dx.op.binary.f32(i32 36, float %6195, float 1.000000e+00)  ; FMin(a,b)
  %6197 = call float @dx.op.binary.f32(i32 35, float %5862, float %5864)  ; FMax(a,b)
  %6198 = fmul fast float %6197, 1.000000e+01
  %6199 = fadd fast float %6198, 1.000000e+00
  %6200 = fdiv fast float 1.000000e+00, %1179
  %6201 = fmul fast float %6200, %6200
  %6202 = fmul fast float %6196, %6196
  %6203 = fsub fast float 1.000000e+00, %6202
  %6204 = fmul fast float %6201, %6203
  %6205 = fsub fast float 1.000000e+00, %6204
  %6206 = call float @dx.op.unary.f32(i32 6, float %6205)  ; FAbs(value)
  %6207 = call float @dx.op.unary.f32(i32 24, float %6206)  ; Sqrt(value)
  %6208 = fmul fast float %1179, 2.000000e+00
  %6209 = fmul fast float %6208, %5772
  %6210 = fmul fast float %6209, %6207
  %6211 = fcmp fast ogt float %6199, %1179
  %6212 = select i1 %6211, float 0x400921FB60000000, float 0.000000e+00
  %6213 = fmul fast float %6210, 0x401921FB60000000
  %6214 = fmul fast float %6210, 0x3F85A18C40000000
  %6215 = fmul fast float %6210, 0x3F871A1340000000
  %6216 = fmul fast float %6210, 0x3F8C6AE8A0000000
  %6217 = fadd fast float %6214, %6212
  %6218 = fadd fast float %6215, %6212
  %6219 = fadd fast float %6216, %6212
  %6220 = call float @dx.op.unary.f32(i32 12, float %6217)  ; Cos(value)
  %6221 = call float @dx.op.unary.f32(i32 12, float %6218)  ; Cos(value)
  %6222 = call float @dx.op.unary.f32(i32 12, float %6219)  ; Cos(value)
  %6223 = fmul fast float %6220, 0x3FEB1741E0000000
  %6224 = fmul fast float %6210, 0xBE650FC560000000
  %6225 = fmul fast float %6224, %6213
  %6226 = fmul fast float %6210, 0xBE76A40C40000000
  %6227 = fmul fast float %6226, %6213
  %6228 = fmul fast float %6210, 0xBE7016D420000000
  %6229 = fmul fast float %6228, %6213
  %6230 = call float @dx.op.unary.f32(i32 21, float %6225)  ; Exp(value)
  %6231 = call float @dx.op.unary.f32(i32 21, float %6227)  ; Exp(value)
  %6232 = call float @dx.op.unary.f32(i32 21, float %6229)  ; Exp(value)
  %6233 = fmul fast float %6223, %6230
  %6234 = fmul fast float %6210, 0x3F8CD2AD00000000
  %6235 = fadd fast float %6234, %6212
  %6236 = call float @dx.op.unary.f32(i32 12, float %6235)  ; Cos(value)
  %6237 = fmul fast float %6236, 0x3FC3B1AF40000000
  %6238 = fmul fast float %6210, 0xBE66097040000000
  %6239 = fmul fast float %6238, %6213
  %6240 = call float @dx.op.unary.f32(i32 21, float %6239)  ; Exp(value)
  %6241 = fmul fast float %6237, %6240
  %6242 = fadd fast float %6241, %6233
  %6243 = fmul fast float %6242, 0x3FC5555820000000
  %6244 = fmul fast float %6221, 0x3FC55661C0000000
  %6245 = fmul fast float %6244, %6231
  %6246 = fmul fast float %6222, 0x3FC55B7600000000
  %6247 = fmul fast float %6246, %6232
  %6248 = fsub fast float 0x3FE5555600000000, %6243
  %6249 = fsub fast float 0x3FE5555600000000, %6245
  %6250 = fsub fast float 0x3FE5555600000000, %6247
  %6251 = fsub fast float %6248, %6243
  %6252 = fsub fast float %6249, %6245
  %6253 = fsub fast float %6250, %6247
  %6254 = fmul fast float %6212, 2.000000e+00
  %6255 = fmul fast float %6210, 0x402921FB60000000
  %6256 = fmul fast float %6210, 0x3F95A18C40000000
  %6257 = fmul fast float %6210, 0x3F971A1340000000
  %6258 = fmul fast float %6210, 0x3F9C6AE8A0000000
  %6259 = fadd fast float %6256, %6254
  %6260 = fadd fast float %6257, %6254
  %6261 = fadd fast float %6258, %6254
  %6262 = call float @dx.op.unary.f32(i32 12, float %6259)  ; Cos(value)
  %6263 = call float @dx.op.unary.f32(i32 12, float %6260)  ; Cos(value)
  %6264 = call float @dx.op.unary.f32(i32 12, float %6261)  ; Cos(value)
  %6265 = fmul fast float %6262, 0x3FEB1741E0000000
  %6266 = fmul fast float %6210, 0xBE750FC560000000
  %6267 = fmul fast float %6266, %6255
  %6268 = fmul fast float %6210, 0xBE86A40C40000000
  %6269 = fmul fast float %6268, %6255
  %6270 = fmul fast float %6210, 0xBE8016D420000000
  %6271 = fmul fast float %6270, %6255
  %6272 = call float @dx.op.unary.f32(i32 21, float %6267)  ; Exp(value)
  %6273 = call float @dx.op.unary.f32(i32 21, float %6269)  ; Exp(value)
  %6274 = call float @dx.op.unary.f32(i32 21, float %6271)  ; Exp(value)
  %6275 = fmul fast float %6265, %6272
  %6276 = fmul fast float %6210, 0x3F9CD2AD00000000
  %6277 = fadd fast float %6276, %6254
  %6278 = call float @dx.op.unary.f32(i32 12, float %6277)  ; Cos(value)
  %6279 = fmul fast float %6278, 0x3FC3B1AF40000000
  %6280 = fmul fast float %6210, 0xBE76097040000000
  %6281 = fmul fast float %6280, %6255
  %6282 = call float @dx.op.unary.f32(i32 21, float %6281)  ; Exp(value)
  %6283 = fmul fast float %6279, %6282
  %6284 = fadd fast float %6283, %6275
  %6285 = fmul fast float %6284, 0x3FB55554C0000000
  %6286 = fmul fast float %6263, 0x3FB5565E60000000
  %6287 = fmul fast float %6286, %6273
  %6288 = fmul fast float %6264, 0x3FB55B72A0000000
  %6289 = fmul fast float %6288, %6274
  %6290 = fsub fast float %6251, %6285
  %6291 = fsub fast float %6252, %6287
  %6292 = fsub fast float %6253, %6289
  %6293 = fsub fast float %6290, %6285
  %6294 = fsub fast float %6291, %6287
  %6295 = fsub fast float %6292, %6289
  %6296 = fmul fast float %6293, 0x4002F72420000000
  %6297 = call float @dx.op.tertiary.f32(i32 46, float %6294, float 0xBFECCD21C0000000, float %6296)  ; FMad(a,b,c)
  %6298 = call float @dx.op.tertiary.f32(i32 46, float %6295, float 0xBFDE1EDD40000000, float %6297)  ; FMad(a,b,c)
  %6299 = fmul fast float %6293, 0xBFE071BF00000000
  %6300 = call float @dx.op.tertiary.f32(i32 46, float %6294, float 0x3FF6CE0B20000000, float %6299)  ; FMad(a,b,c)
  %6301 = call float @dx.op.tertiary.f32(i32 46, float %6295, float 0x3FB6AD4540000000, float %6300)  ; FMad(a,b,c)
  %6302 = fmul fast float %6293, 0x3F75B390C0000000
  %6303 = call float @dx.op.tertiary.f32(i32 46, float %6294, float 0xBF8E185C20000000, float %6302)  ; FMad(a,b,c)
  %6304 = call float @dx.op.tertiary.f32(i32 46, float %6295, float 0x3FF0267D40000000, float %6303)  ; FMad(a,b,c)
  br label %6305

; <label>:6305                                    ; preds = %6179, %6149
  %6306 = phi float [ %6298, %6179 ], [ 1.000000e+00, %6149 ]
  %6307 = phi float [ %6301, %6179 ], [ 1.000000e+00, %6149 ]
  %6308 = phi float [ %6304, %6179 ], [ 1.000000e+00, %6149 ]
  %6309 = fmul fast float %6306, %6175
  %6310 = fmul fast float %6307, %6176
  %6311 = fmul fast float %6308, %6177
  %6312 = fmul fast float %5839, 7.000000e+00
  %6313 = fptoui float %6312 to i32
  %6314 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %16, i32 %6313, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6315 = extractvalue %dx.types.ResRet.f32 %6314, 0
  %6316 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %16, i32 %6313, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6317 = extractvalue %dx.types.ResRet.f32 %6316, 0
  %6318 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %16, i32 %6313, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6319 = extractvalue %dx.types.ResRet.f32 %6318, 0
  %6320 = extractvalue %dx.types.ResRet.f32 %6318, 1
  %6321 = extractvalue %dx.types.ResRet.f32 %6318, 2
  %6322 = call float @dx.op.binary.f32(i32 36, float %5855, float %6159)  ; FMin(a,b)
  %6323 = call float @dx.op.dot3.f32(i32 55, float %5827, float %5830, float %5833, float %4545, float %4546, float %4547)  ; Dot3(ax,ay,az,bx,by,bz)
  %6324 = call float @dx.op.unary.f32(i32 7, float %6323)  ; Saturate(value)
  %6325 = fmul fast float %5856, 0x3FD45F3060000000
  %6326 = fmul fast float %6325, %6160
  %6327 = fmul fast float %5857, 0x3FD45F3060000000
  %6328 = fmul fast float %6327, %6160
  %6329 = fmul fast float %5858, 0x3FD45F3060000000
  %6330 = fmul fast float %6329, %6160
  %6331 = fmul fast float %5860, %5860
  %6332 = fmul fast float %6322, 0x3FD45F3060000000
  %6333 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %19, %dx.types.Handle %34, float %6324, float %5860, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6334 = extractvalue %dx.types.ResRet.f32 %6333, 0
  %6335 = extractvalue %dx.types.ResRet.f32 %6333, 1
  %6336 = fadd fast float %6334, %6335
  %6337 = fdiv fast float 1.000000e+00, %6336
  %6338 = fadd fast float %6337, -1.000000e+00
  %6339 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6340 = extractvalue %dx.types.CBufRet.i32 %6339, 3
  %6341 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %47, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %6342 = extractvalue %dx.types.CBufRet.i32 %6341, 2
  %6343 = and i32 %6340, 255
  %6344 = and i32 %6343, %6342
  %6345 = icmp eq i32 %6344, 0
  br i1 %6345, label %7106, label %6346

; <label>:6346                                    ; preds = %6305
  %6347 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %6348 = extractvalue %dx.types.CBufRet.f32 %6347, 3
  %6349 = call float @dx.op.binary.f32(i32 35, float %6348, float %6331)  ; FMax(a,b)
  %6350 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6351 = extractvalue %dx.types.CBufRet.i32 %6350, 0
  %6352 = icmp ne i32 %6351, 0
  %6353 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6354 = extractvalue %dx.types.CBufRet.f32 %6353, 0
  %6355 = extractvalue %dx.types.CBufRet.f32 %6353, 1
  %6356 = extractvalue %dx.types.CBufRet.f32 %6353, 2
  %6357 = call float @dx.op.dot3.f32(i32 55, float %5827, float %5830, float %5833, float %6354, float %6355, float %6356)  ; Dot3(ax,ay,az,bx,by,bz)
  %6358 = select i1 %6352, float %5868, float 0.000000e+00
  %6359 = fcmp fast ogt float %6358, 0.000000e+00
  %6360 = fcmp fast ogt float %6357, 0.000000e+00
  %6361 = or i1 %6360, %6359
  br i1 %6361, label %6362, label %6468

; <label>:6362                                    ; preds = %6346
  %6363 = fcmp fast ole float %6357, 0.000000e+00
  %6364 = fcmp fast oeq float %6358, 0.000000e+00
  %6365 = and i1 %6363, %6364
  br i1 %6365, label %6435, label %6366

; <label>:6366                                    ; preds = %6362
  %6367 = call float @dx.op.dot3.f32(i32 55, float %6354, float %6355, float %6356, float %4545, float %4546, float %4547)  ; Dot3(ax,ay,az,bx,by,bz)
  %6368 = fmul fast float %6367, 2.000000e+00
  %6369 = fadd fast float %6368, 2.000000e+00
  %6370 = call float @dx.op.unary.f32(i32 25, float %6369)  ; Rsqrt(value)
  %6371 = call float @dx.op.unary.f32(i32 7, float %6357)  ; Saturate(value)
  %6372 = fadd fast float %6371, %6323
  %6373 = fmul fast float %6372, %6370
  %6374 = fmul fast float %6370, 5.000000e-01
  %6375 = fmul fast float %6374, %6369
  %6376 = call float @dx.op.binary.f32(i32 35, float %6323, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %6377 = call float @dx.op.unary.f32(i32 7, float %6376)  ; Saturate(value)
  %6378 = fsub fast float 1.000000e+00, %6375
  %6379 = call float @dx.op.unary.f32(i32 7, float %6378)  ; Saturate(value)
  %6380 = fmul fast float %6349, %6349
  %6381 = fadd fast float %6377, %6357
  %6382 = fmul fast float %6357, 2.000000e+00
  %6383 = fmul fast float %6382, %6377
  %6384 = fsub fast float %6381, %6383
  %6385 = fmul fast float %6384, %6349
  %6386 = fadd fast float %6385, %6383
  %6387 = fadd fast float %6380, -1.000000e+00
  %6388 = fmul fast float %6373, %6373
  %6389 = fmul fast float %6388, %6387
  %6390 = fadd fast float %6389, 1.000000e+00
  %6391 = fmul fast float %6390, %6390
  %6392 = fmul fast float %6391, 2.000000e+00
  %6393 = fmul fast float %6392, %6386
  %6394 = fdiv fast float 1.000000e+00, %6393
  %6395 = fmul fast float %6357, %6380
  %6396 = fmul fast float %6395, %6394
  %6397 = fcmp fast ogt float %6377, 0.000000e+00
  %6398 = select i1 %6397, float %6396, float 0.000000e+00
  %6399 = fmul float %6379, %6379
  %6400 = fmul float %6399, %6399
  %6401 = fmul fast float %6400, %6379
  %6402 = fmul fast float %6401, %6398
  %6403 = select i1 %6363, float 0.000000e+00, float %6398
  %6404 = select i1 %6363, float 0.000000e+00, float %6402
  %6405 = fmul fast float %6367, 5.000000e-01
  %6406 = fadd fast float %6405, 5.000000e-01
  %6407 = fmul fast float %6367, 0x3FC99999A0000000
  %6408 = fsub fast float 0x3FE6666660000000, %6407
  %6409 = fmul fast float %6406, %6408
  %6410 = fdiv fast float 5.000000e-01, %6373
  %6411 = fadd fast float %6410, 1.000000e+00
  %6412 = fmul fast float %6409, %6411
  %6413 = fsub fast float 1.000000e+00, %6357
  %6414 = call float @dx.op.unary.f32(i32 7, float %6413)  ; Saturate(value)
  %6415 = fmul float %6414, %6414
  %6416 = fmul float %6415, %6415
  %6417 = fmul fast float %6416, %6414
  %6418 = fsub fast float 1.000000e+00, %6417
  %6419 = fmul fast float %6418, 0x3FF0CCCCC0000000
  %6420 = fsub fast float 1.000000e+00, %6377
  %6421 = call float @dx.op.unary.f32(i32 7, float %6420)  ; Saturate(value)
  %6422 = fmul float %6421, %6421
  %6423 = fmul float %6422, %6422
  %6424 = fmul fast float %6423, %6421
  %6425 = fsub fast float 1.000000e+00, %6424
  %6426 = fmul fast float %6419, %6425
  %6427 = fsub fast float %6412, %6426
  %6428 = fmul fast float %6427, %6349
  %6429 = fadd fast float %6428, %6426
  %6430 = fmul fast float %6429, %6357
  %6431 = call float @dx.op.unary.f32(i32 7, float %6430)  ; Saturate(value)
  %6432 = fmul fast float %6349, 0x3FF23D70A0000000
  %6433 = fmul fast float %6432, %6357
  %6434 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %6433)  ; FMax(a,b)
  br label %6435

; <label>:6435                                    ; preds = %6366, %6362
  %6436 = phi float [ %6431, %6366 ], [ 0.000000e+00, %6362 ]
  %6437 = phi float [ %6434, %6366 ], [ 0.000000e+00, %6362 ]
  %6438 = phi float [ %6403, %6366 ], [ 0.000000e+00, %6362 ]
  %6439 = phi float [ %6404, %6366 ], [ 0.000000e+00, %6362 ]
  %6440 = fsub fast float -0.000000e+00, %6354
  %6441 = fsub fast float -0.000000e+00, %6355
  %6442 = fsub fast float -0.000000e+00, %6356
  %6443 = call float @dx.op.dot3.f32(i32 55, float %4545, float %4546, float %4547, float %6440, float %6441, float %6442)  ; Dot3(ax,ay,az,bx,by,bz)
  %6444 = call float @dx.op.unary.f32(i32 7, float %6443)  ; Saturate(value)
  %6445 = call float @dx.op.unary.f32(i32 23, float %6444)  ; Log(value)
  %6446 = fmul fast float %6445, 6.000000e+00
  %6447 = call float @dx.op.unary.f32(i32 21, float %6446)  ; Exp(value)
  %6448 = fmul fast float %6436, %6315
  %6449 = fsub fast float 1.000000e+00, %6448
  %6450 = fmul fast float %6315, %6315
  %6451 = fsub fast float 1.000000e+00, %6450
  %6452 = fmul fast float %6451, 2.500000e-01
  %6453 = fmul fast float %6449, %6449
  %6454 = fdiv fast float %6452, %6453
  %6455 = fmul fast float %6447, %6317
  %6456 = fsub fast float 1.000000e+00, %6455
  %6457 = fmul fast float %6317, %6317
  %6458 = fsub fast float 1.000000e+00, %6457
  %6459 = fmul fast float %6458, 2.500000e-01
  %6460 = fmul fast float %6456, %6456
  %6461 = fdiv fast float %6459, %6460
  %6462 = fsub fast float %6454, %6436
  %6463 = fmul fast float %6462, %6358
  %6464 = fmul fast float %6437, %6358
  %6465 = fadd fast float %6463, %6436
  %6466 = fsub fast float %6437, %6464
  %6467 = fmul fast float %6461, %6358
  br label %6468

; <label>:6468                                    ; preds = %6435, %6346
  %6469 = phi float [ %6465, %6435 ], [ 0.000000e+00, %6346 ]
  %6470 = phi float [ %6466, %6435 ], [ 0.000000e+00, %6346 ]
  %6471 = phi float [ %6467, %6435 ], [ 0.000000e+00, %6346 ]
  %6472 = phi float [ %6438, %6435 ], [ 0.000000e+00, %6346 ]
  %6473 = phi float [ %6439, %6435 ], [ 0.000000e+00, %6346 ]
  %6474 = fcmp fast ogt float %6469, 0.000000e+00
  br i1 %6474, label %6475, label %7106

; <label>:6475                                    ; preds = %6468
  %6476 = and i32 %759, 15
  %6477 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %28, i32 0, i32 %760, i32 %6476, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6478 = extractvalue %dx.types.ResRet.f32 %6477, 1
  %6479 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %6480 = extractvalue %dx.types.CBufRet.f32 %6479, 0
  %6481 = extractvalue %dx.types.CBufRet.f32 %6479, 1
  %6482 = extractvalue %dx.types.CBufRet.f32 %6479, 2
  %6483 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %6484 = extractvalue %dx.types.CBufRet.f32 %6483, 0
  %6485 = extractvalue %dx.types.CBufRet.f32 %6483, 1
  %6486 = extractvalue %dx.types.CBufRet.f32 %6483, 2
  %6487 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %6488 = extractvalue %dx.types.CBufRet.f32 %6487, 0
  %6489 = extractvalue %dx.types.CBufRet.f32 %6487, 1
  %6490 = extractvalue %dx.types.CBufRet.f32 %6487, 2
  %6491 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %6492 = extractvalue %dx.types.CBufRet.f32 %6491, 0
  %6493 = extractvalue %dx.types.CBufRet.f32 %6491, 1
  %6494 = extractvalue %dx.types.CBufRet.f32 %6491, 2
  %6495 = fmul fast float %6480, %468
  %6496 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6484, float %6495)  ; FMad(a,b,c)
  %6497 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6488, float %6496)  ; FMad(a,b,c)
  %6498 = fadd fast float %6497, %6492
  %6499 = fmul fast float %6481, %468
  %6500 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6485, float %6499)  ; FMad(a,b,c)
  %6501 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6489, float %6500)  ; FMad(a,b,c)
  %6502 = fadd fast float %6501, %6493
  %6503 = fmul fast float %6482, %468
  %6504 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6486, float %6503)  ; FMad(a,b,c)
  %6505 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6490, float %6504)  ; FMad(a,b,c)
  %6506 = fadd fast float %6505, %6494
  %6507 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6508 = extractvalue %dx.types.CBufRet.f32 %6507, 3
  %6509 = call float @dx.op.unary.f32(i32 12, float %6508)  ; Cos(value)
  %6510 = call float @dx.op.dot3.f32(i32 55, float %6354, float %6355, float %6356, float %5827, float %5830, float %5833)  ; Dot3(ax,ay,az,bx,by,bz)
  %6511 = fcmp fast olt float %6510, %6509
  br i1 %6511, label %6512, label %6546

; <label>:6512                                    ; preds = %6475
  %6513 = fmul fast float %6355, %5833
  %6514 = fmul fast float %6356, %5830
  %6515 = fsub fast float %6513, %6514
  %6516 = fmul fast float %6356, %5827
  %6517 = fmul fast float %6354, %5833
  %6518 = fsub fast float %6516, %6517
  %6519 = fmul fast float %6354, %5830
  %6520 = fmul fast float %6355, %5827
  %6521 = fsub fast float %6519, %6520
  %6522 = call float @dx.op.dot3.f32(i32 55, float %6515, float %6518, float %6521, float %6515, float %6518, float %6521)  ; Dot3(ax,ay,az,bx,by,bz)
  %6523 = call float @dx.op.unary.f32(i32 25, float %6522)  ; Rsqrt(value)
  %6524 = fmul fast float %6515, %6523
  %6525 = fmul fast float %6518, %6523
  %6526 = fmul fast float %6521, %6523
  %6527 = fmul fast float %6525, %6356
  %6528 = fmul fast float %6526, %6355
  %6529 = fsub fast float %6527, %6528
  %6530 = fmul fast float %6526, %6354
  %6531 = fmul fast float %6524, %6356
  %6532 = fsub fast float %6530, %6531
  %6533 = fmul fast float %6524, %6355
  %6534 = fmul fast float %6525, %6354
  %6535 = fsub fast float %6533, %6534
  %6536 = fmul fast float %6354, %6509
  %6537 = fmul fast float %6355, %6509
  %6538 = fmul fast float %6356, %6509
  %6539 = call float @dx.op.unary.f32(i32 13, float %6508)  ; Sin(value)
  %6540 = fmul fast float %6539, %6529
  %6541 = fmul fast float %6539, %6532
  %6542 = fmul fast float %6539, %6535
  %6543 = fadd fast float %6540, %6536
  %6544 = fadd fast float %6541, %6537
  %6545 = fadd fast float %6542, %6538
  br label %6546

; <label>:6546                                    ; preds = %6512, %6475
  %6547 = phi float [ %6543, %6512 ], [ %5827, %6475 ]
  %6548 = phi float [ %6544, %6512 ], [ %5830, %6475 ]
  %6549 = phi float [ %6545, %6512 ], [ %5833, %6475 ]
  %6550 = call float @dx.op.dot3.f32(i32 55, float %6480, float %6484, float %6488, float %6480, float %6484, float %6488)  ; Dot3(ax,ay,az,bx,by,bz)
  %6551 = call float @dx.op.dot3.f32(i32 55, float %6481, float %6485, float %6489, float %6481, float %6485, float %6489)  ; Dot3(ax,ay,az,bx,by,bz)
  %6552 = call float @dx.op.dot3.f32(i32 55, float %6482, float %6486, float %6490, float %6482, float %6486, float %6490)  ; Dot3(ax,ay,az,bx,by,bz)
  %6553 = fmul fast float %6480, %6547
  %6554 = call float @dx.op.tertiary.f32(i32 46, float %6548, float %6484, float %6553)  ; FMad(a,b,c)
  %6555 = call float @dx.op.tertiary.f32(i32 46, float %6549, float %6488, float %6554)  ; FMad(a,b,c)
  %6556 = fmul fast float %6481, %6547
  %6557 = call float @dx.op.tertiary.f32(i32 46, float %6548, float %6485, float %6556)  ; FMad(a,b,c)
  %6558 = call float @dx.op.tertiary.f32(i32 46, float %6549, float %6489, float %6557)  ; FMad(a,b,c)
  %6559 = fmul fast float %6482, %6547
  %6560 = call float @dx.op.tertiary.f32(i32 46, float %6548, float %6486, float %6559)  ; FMad(a,b,c)
  %6561 = call float @dx.op.tertiary.f32(i32 46, float %6549, float %6490, float %6560)  ; FMad(a,b,c)
  %6562 = fdiv fast float %6555, %6550
  %6563 = fdiv fast float %6558, %6551
  %6564 = fdiv fast float %6561, %6552
  %6565 = call float @dx.op.dot3.f32(i32 55, float %6547, float %6548, float %6549, float %6547, float %6548, float %6549)  ; Dot3(ax,ay,az,bx,by,bz)
  %6566 = call float @dx.op.unary.f32(i32 25, float %6565)  ; Rsqrt(value)
  %6567 = fmul fast float %6566, %6547
  %6568 = fmul fast float %6566, %6548
  %6569 = fmul fast float %6566, %6549
  %6570 = call float @dx.op.dot3.f32(i32 55, float %6567, float %6568, float %6569, float %6354, float %6355, float %6356)  ; Dot3(ax,ay,az,bx,by,bz)
  %6571 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6572 = extractvalue %dx.types.CBufRet.i32 %6571, 0
  %6573 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6574 = extractvalue %dx.types.CBufRet.f32 %6573, 3
  %6575 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %6576 = extractvalue %dx.types.CBufRet.f32 %6575, 2
  %6577 = fmul fast float %6576, %6478
  %6578 = fsub fast float 5.000000e-01, %6577
  %6579 = fadd fast float %6502, -5.000000e-01
  %6580 = call float @dx.op.unary.f32(i32 6, float %6579)  ; FAbs(value)
  %6581 = fadd fast float %6498, -5.000000e-01
  %6582 = call float @dx.op.unary.f32(i32 6, float %6581)  ; FAbs(value)
  %6583 = call float @dx.op.binary.f32(i32 35, float %6582, float %6580)  ; FMax(a,b)
  %6584 = fcmp fast olt float %6583, %6578
  %6585 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %6586 = extractvalue %dx.types.CBufRet.f32 %6585, 2
  %6587 = fmul fast float %6586, %6498
  %6588 = fmul fast float %6586, %6502
  %6589 = extractvalue %dx.types.CBufRet.f32 %6585, 0
  %6590 = extractvalue %dx.types.CBufRet.f32 %6585, 1
  %6591 = fadd fast float %6587, %6589
  %6592 = fadd fast float %6588, %6590
  br i1 %6584, label %6593, label %6602

; <label>:6593                                    ; preds = %6546
  %6594 = extractvalue %dx.types.CBufRet.f32 %6507, 2
  %6595 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6596 = extractvalue %dx.types.CBufRet.f32 %6595, 0
  %6597 = fmul fast float %6596, %6594
  %6598 = fadd fast float %6597, %6506
  %6599 = extractvalue %dx.types.CBufRet.f32 %6595, 1
  %6600 = fmul fast float %6599, %6574
  %6601 = fadd fast float %6594, %6506
  br label %6681

; <label>:6602                                    ; preds = %6546
  %6603 = fadd fast float %6592, -5.000000e-01
  %6604 = call float @dx.op.unary.f32(i32 6, float %6603)  ; FAbs(value)
  %6605 = fadd fast float %6591, -5.000000e-01
  %6606 = call float @dx.op.unary.f32(i32 6, float %6605)  ; FAbs(value)
  %6607 = call float @dx.op.binary.f32(i32 35, float %6606, float %6604)  ; FMax(a,b)
  %6608 = fcmp fast olt float %6607, %6578
  %6609 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %6610 = extractvalue %dx.types.CBufRet.f32 %6609, 2
  %6611 = fmul fast float %6610, %6498
  %6612 = fmul fast float %6610, %6502
  %6613 = extractvalue %dx.types.CBufRet.f32 %6609, 0
  %6614 = extractvalue %dx.types.CBufRet.f32 %6609, 1
  %6615 = fadd fast float %6611, %6613
  %6616 = fadd fast float %6612, %6614
  br i1 %6608, label %6617, label %6633

; <label>:6617                                    ; preds = %6602
  %6618 = extractvalue %dx.types.CBufRet.f32 %6507, 2
  %6619 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6620 = extractvalue %dx.types.CBufRet.f32 %6619, 2
  %6621 = fmul fast float %6620, %6618
  %6622 = fadd fast float %6621, %6506
  %6623 = extractvalue %dx.types.CBufRet.f32 %6619, 3
  %6624 = fmul fast float %6623, %6574
  %6625 = extractvalue %dx.types.CBufRet.f32 %6619, 0
  %6626 = fmul fast float %6625, %6618
  %6627 = add nsw i32 %6572, 1
  %6628 = extractvalue %dx.types.CBufRet.f32 %6619, 1
  %6629 = fmul fast float %6628, %6574
  %6630 = fmul fast float %6625, 2.000000e+00
  %6631 = fdiv fast float %6562, %6630
  %6632 = fdiv fast float %6563, %6630
  br label %6681

; <label>:6633                                    ; preds = %6602
  %6634 = fadd fast float %6616, -5.000000e-01
  %6635 = call float @dx.op.unary.f32(i32 6, float %6634)  ; FAbs(value)
  %6636 = fadd fast float %6615, -5.000000e-01
  %6637 = call float @dx.op.unary.f32(i32 6, float %6636)  ; FAbs(value)
  %6638 = call float @dx.op.binary.f32(i32 35, float %6637, float %6635)  ; FMax(a,b)
  %6639 = fcmp fast olt float %6638, %6578
  %6640 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %6641 = extractvalue %dx.types.CBufRet.f32 %6640, 2
  %6642 = fmul fast float %6641, %6498
  %6643 = fmul fast float %6641, %6502
  %6644 = extractvalue %dx.types.CBufRet.f32 %6640, 0
  %6645 = extractvalue %dx.types.CBufRet.f32 %6640, 1
  %6646 = fadd fast float %6642, %6644
  %6647 = fadd fast float %6643, %6645
  br i1 %6639, label %6648, label %6664

; <label>:6648                                    ; preds = %6633
  %6649 = extractvalue %dx.types.CBufRet.f32 %6507, 2
  %6650 = extractvalue %dx.types.CBufRet.f32 %6575, 0
  %6651 = fmul fast float %6650, %6649
  %6652 = fadd fast float %6651, %6506
  %6653 = extractvalue %dx.types.CBufRet.f32 %6575, 1
  %6654 = fmul fast float %6653, %6574
  %6655 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6656 = extractvalue %dx.types.CBufRet.f32 %6655, 2
  %6657 = fmul fast float %6656, %6649
  %6658 = add nsw i32 %6572, 2
  %6659 = extractvalue %dx.types.CBufRet.f32 %6655, 3
  %6660 = fmul fast float %6659, %6574
  %6661 = fmul fast float %6656, 2.000000e+00
  %6662 = fdiv fast float %6562, %6661
  %6663 = fdiv fast float %6563, %6661
  br label %6681

; <label>:6664                                    ; preds = %6633
  %6665 = fadd fast float %6647, -5.000000e-01
  %6666 = call float @dx.op.unary.f32(i32 6, float %6665)  ; FAbs(value)
  %6667 = fadd fast float %6646, -5.000000e-01
  %6668 = call float @dx.op.unary.f32(i32 6, float %6667)  ; FAbs(value)
  %6669 = call float @dx.op.binary.f32(i32 35, float %6668, float %6666)  ; FMax(a,b)
  %6670 = fcmp fast olt float %6669, %6578
  br i1 %6670, label %6671, label %6893

; <label>:6671                                    ; preds = %6664
  %6672 = extractvalue %dx.types.CBufRet.f32 %6507, 2
  %6673 = extractvalue %dx.types.CBufRet.f32 %6575, 0
  %6674 = fmul fast float %6673, %6672
  %6675 = add nsw i32 %6572, 3
  %6676 = extractvalue %dx.types.CBufRet.f32 %6575, 1
  %6677 = fmul fast float %6676, %6574
  %6678 = fmul fast float %6673, 2.000000e+00
  %6679 = fdiv fast float %6562, %6678
  %6680 = fdiv fast float %6563, %6678
  br label %6681

; <label>:6681                                    ; preds = %6671, %6648, %6617, %6593
  %6682 = phi float [ %6498, %6593 ], [ %6591, %6617 ], [ %6615, %6648 ], [ %6646, %6671 ]
  %6683 = phi float [ %6502, %6593 ], [ %6592, %6617 ], [ %6616, %6648 ], [ %6647, %6671 ]
  %6684 = phi float [ %6562, %6593 ], [ %6631, %6617 ], [ %6662, %6648 ], [ %6679, %6671 ]
  %6685 = phi float [ %6563, %6593 ], [ %6632, %6617 ], [ %6663, %6648 ], [ %6680, %6671 ]
  %6686 = phi float [ %6601, %6593 ], [ %6506, %6617 ], [ %6506, %6648 ], [ %6506, %6671 ]
  %6687 = phi i32 [ %6572, %6593 ], [ %6627, %6617 ], [ %6658, %6648 ], [ %6675, %6671 ]
  %6688 = phi float [ %6574, %6593 ], [ %6629, %6617 ], [ %6660, %6648 ], [ %6677, %6671 ]
  %6689 = phi float [ %6594, %6593 ], [ %6626, %6617 ], [ %6657, %6648 ], [ %6674, %6671 ]
  %6690 = phi float [ %6591, %6593 ], [ %6615, %6617 ], [ %6646, %6648 ], [ 0.000000e+00, %6671 ]
  %6691 = phi float [ %6592, %6593 ], [ %6616, %6617 ], [ %6647, %6648 ], [ 0.000000e+00, %6671 ]
  %6692 = phi float [ %6598, %6593 ], [ %6622, %6617 ], [ %6652, %6648 ], [ 0.000000e+00, %6671 ]
  %6693 = phi float [ %6600, %6593 ], [ %6624, %6617 ], [ %6654, %6648 ], [ 0.000000e+00, %6671 ]
  %6694 = call float @dx.op.unary.f32(i32 7, float %6570)  ; Saturate(value)
  %6695 = fmul fast float %6694, %6694
  %6696 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6697 = extractvalue %dx.types.CBufRet.f32 %6696, 1
  %6698 = fmul fast float %6697, %6689
  %6699 = fsub fast float %6689, %6698
  %6700 = fmul fast float %6695, %6699
  %6701 = fadd fast float %6700, %6698
  %6702 = call float @dx.op.dot3.f32(i32 55, float %6684, float %6685, float %6564, float %6684, float %6685, float %6564)  ; Dot3(ax,ay,az,bx,by,bz)
  %6703 = fcmp fast olt float %6702, 0x3EB0C6F7A0000000
  br i1 %6703, label %6709, label %6704

; <label>:6704                                    ; preds = %6681
  %6705 = call float @dx.op.unary.f32(i32 25, float %6702)  ; Rsqrt(value)
  %6706 = fmul fast float %6705, %6684
  %6707 = fmul fast float %6705, %6685
  %6708 = fmul fast float %6705, %6564
  br label %6709

; <label>:6709                                    ; preds = %6704, %6681
  %6710 = phi float [ %6706, %6704 ], [ 0.000000e+00, %6681 ]
  %6711 = phi float [ %6707, %6704 ], [ 0.000000e+00, %6681 ]
  %6712 = phi float [ %6708, %6704 ], [ 1.000000e+00, %6681 ]
  %6713 = call float @dx.op.unary.f32(i32 6, float %6712)  ; FAbs(value)
  %6714 = fdiv fast float %6710, %6713
  %6715 = fdiv fast float %6711, %6713
  %6716 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6717 = extractvalue %dx.types.CBufRet.f32 %6716, 3
  %6718 = fcmp fast ogt float %6717, 0.000000e+00
  br i1 %6718, label %6719, label %6812, !dx.controlflow.hints !101

; <label>:6719                                    ; preds = %6709
  %6720 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6721 = extractvalue %dx.types.CBufRet.f32 %6720, 3
  %6722 = extractvalue %dx.types.CBufRet.f32 %6720, 2
  %6723 = call float @dx.op.binary.f32(i32 35, float %6722, float %6721)  ; FMax(a,b)
  %6724 = fmul fast float %6723, 3.000000e+00
  %6725 = call float @dx.op.binary.f32(i32 35, float %6688, float %6724)  ; FMax(a,b)
  %6726 = call float @dx.op.binary.f32(i32 35, float %6693, float %6724)  ; FMax(a,b)
  br label %6727

; <label>:6727                                    ; preds = %6793, %6719
  %6728 = phi float [ 0.000000e+00, %6719 ], [ %6794, %6793 ]
  %6729 = phi float [ 0.000000e+00, %6719 ], [ %6795, %6793 ]
  %6730 = phi i32 [ 0, %6719 ], [ %6796, %6793 ]
  %6731 = add nuw nsw i32 %6730, 40
  %6732 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 %6731)  ; CBufferLoadLegacy(handle,regIndex)
  %6733 = extractvalue %dx.types.CBufRet.f32 %6732, 0
  %6734 = extractvalue %dx.types.CBufRet.f32 %6732, 1
  %6735 = call float @dx.op.dot2.f32(i32 54, float %6733, float %6734, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %6736 = fmul fast float %6734, %6155
  %6737 = fmul fast float %6733, %6156
  %6738 = fsub fast float %6736, %6737
  %6739 = fmul fast float %6735, %6725
  %6740 = fmul fast float %6738, %6725
  %6741 = fadd fast float %6739, %6682
  %6742 = fadd fast float %6740, %6683
  %6743 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6744 = extractvalue %dx.types.CBufRet.f32 %6743, 0
  %6745 = extractvalue %dx.types.CBufRet.f32 %6743, 1
  %6746 = fmul fast float %6741, %6744
  %6747 = fmul fast float %6742, %6745
  %6748 = call float @dx.op.unary.f32(i32 27, float %6746)  ; Round_ni(value)
  %6749 = call float @dx.op.unary.f32(i32 27, float %6747)  ; Round_ni(value)
  %6750 = fadd fast float %6748, 5.000000e-01
  %6751 = fadd fast float %6749, 5.000000e-01
  %6752 = extractvalue %dx.types.CBufRet.f32 %6743, 2
  %6753 = extractvalue %dx.types.CBufRet.f32 %6743, 3
  %6754 = fmul fast float %6752, %6750
  %6755 = fmul fast float %6753, %6751
  %6756 = fsub fast float %6754, %6682
  %6757 = fsub fast float %6755, %6683
  %6758 = call float @dx.op.dot2.f32(i32 54, float %6714, float %6715, float %6756, float %6757)  ; Dot2(ax,ay,bx,by)
  %6759 = fsub fast float -0.000000e+00, %6758
  %6760 = call float @dx.op.binary.f32(i32 35, float %6759, float 0.000000e+00)  ; FMax(a,b)
  %6761 = fadd fast float %6760, %6686
  %6762 = fadd fast float %6742, -5.000000e-01
  %6763 = call float @dx.op.unary.f32(i32 6, float %6762)  ; FAbs(value)
  %6764 = fadd fast float %6741, -5.000000e-01
  %6765 = call float @dx.op.unary.f32(i32 6, float %6764)  ; FAbs(value)
  %6766 = call float @dx.op.binary.f32(i32 35, float %6765, float %6763)  ; FMax(a,b)
  %6767 = fcmp fast ogt float %6766, 5.000000e-01
  br i1 %6767, label %6768, label %6776

; <label>:6768                                    ; preds = %6727
  %6769 = icmp eq i32 %6687, 3
  br i1 %6769, label %6793, label %6770

; <label>:6770                                    ; preds = %6768
  %6771 = add nsw i32 %6687, 1
  %6772 = fmul fast float %6735, %6726
  %6773 = fmul fast float %6738, %6726
  %6774 = fadd fast float %6772, %6690
  %6775 = fadd fast float %6773, %6691
  br label %6776

; <label>:6776                                    ; preds = %6770, %6727
  %6777 = phi i32 [ %6771, %6770 ], [ %6687, %6727 ]
  %6778 = phi float [ %6774, %6770 ], [ %6741, %6727 ]
  %6779 = phi float [ %6775, %6770 ], [ %6742, %6727 ]
  %6780 = uitofp i32 %6777 to float
  %6781 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %17, %dx.types.Handle %36, float %6778, float %6779, float %6780, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6782 = extractvalue %dx.types.ResRet.f32 %6781, 0
  %6783 = fsub fast float %6761, %6782
  %6784 = fdiv fast float %6783, %6701
  %6785 = call float @dx.op.unary.f32(i32 21, float %6784)  ; Exp(value)
  %6786 = call float @dx.op.unary.f32(i32 7, float %6785)  ; Saturate(value)
  %6787 = fcmp fast oge float %6786, 1.000000e+00
  %6788 = select i1 %6787, float 0.000000e+00, float %6782
  %6789 = select i1 %6787, float 0.000000e+00, float 1.000000e+00
  %6790 = fsub fast float %6728, %6760
  %6791 = fadd fast float %6790, %6788
  %6792 = fadd fast float %6789, %6729
  br label %6793

; <label>:6793                                    ; preds = %6776, %6768
  %6794 = phi float [ %6728, %6768 ], [ %6791, %6776 ]
  %6795 = phi float [ %6729, %6768 ], [ %6792, %6776 ]
  %6796 = add nuw nsw i32 %6730, 1
  %6797 = icmp eq i32 %6796, 3
  br i1 %6797, label %6798, label %6727

; <label>:6798                                    ; preds = %6793
  %6799 = fcmp fast oeq float %6795, 3.000000e+00
  br i1 %6799, label %6893, label %6800

; <label>:6800                                    ; preds = %6798
  %6801 = fcmp fast oeq float %6795, 0.000000e+00
  br i1 %6801, label %6893, label %6802

; <label>:6802                                    ; preds = %6800
  %6803 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6795)  ; FMax(a,b)
  %6804 = fdiv fast float %6794, %6803
  %6805 = fsub fast float %6804, %6686
  %6806 = fmul fast float %6717, %6805
  %6807 = fsub fast float 1.000000e+00, %6804
  %6808 = fdiv fast float %6806, %6807
  %6809 = call float @dx.op.unary.f32(i32 7, float %6808)  ; Saturate(value)
  %6810 = fmul fast float %6809, %6688
  %6811 = fmul fast float %6809, %6693
  br label %6812

; <label>:6812                                    ; preds = %6802, %6709
  %6813 = phi float [ %6810, %6802 ], [ %6688, %6709 ]
  %6814 = phi float [ %6811, %6802 ], [ %6693, %6709 ]
  %6815 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6816 = extractvalue %dx.types.CBufRet.f32 %6815, 3
  %6817 = extractvalue %dx.types.CBufRet.f32 %6815, 2
  %6818 = call float @dx.op.binary.f32(i32 35, float %6817, float %6816)  ; FMax(a,b)
  %6819 = fmul fast float %6818, 1.500000e+00
  %6820 = call float @dx.op.binary.f32(i32 35, float %6813, float %6819)  ; FMax(a,b)
  %6821 = call float @dx.op.binary.f32(i32 35, float %6814, float %6819)  ; FMax(a,b)
  br label %6822

; <label>:6822                                    ; preds = %6885, %6812
  %6823 = phi float [ 0.000000e+00, %6812 ], [ %6886, %6885 ]
  %6824 = phi i32 [ 0, %6812 ], [ %6888, %6885 ]
  %6825 = phi float [ 0.000000e+00, %6812 ], [ %6887, %6885 ]
  %6826 = add nuw nsw i32 %6824, 40
  %6827 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 %6826)  ; CBufferLoadLegacy(handle,regIndex)
  %6828 = extractvalue %dx.types.CBufRet.f32 %6827, 0
  %6829 = extractvalue %dx.types.CBufRet.f32 %6827, 1
  %6830 = call float @dx.op.dot2.f32(i32 54, float %6828, float %6829, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %6831 = fmul fast float %6829, %6155
  %6832 = fmul fast float %6828, %6156
  %6833 = fsub fast float %6831, %6832
  %6834 = fmul fast float %6830, %6820
  %6835 = fmul fast float %6833, %6820
  %6836 = fadd fast float %6834, %6682
  %6837 = fadd fast float %6835, %6683
  %6838 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6839 = extractvalue %dx.types.CBufRet.f32 %6838, 0
  %6840 = extractvalue %dx.types.CBufRet.f32 %6838, 1
  %6841 = fmul fast float %6836, %6839
  %6842 = fmul fast float %6837, %6840
  %6843 = call float @dx.op.unary.f32(i32 27, float %6841)  ; Round_ni(value)
  %6844 = call float @dx.op.unary.f32(i32 27, float %6842)  ; Round_ni(value)
  %6845 = fadd fast float %6843, 5.000000e-01
  %6846 = fadd fast float %6844, 5.000000e-01
  %6847 = extractvalue %dx.types.CBufRet.f32 %6838, 2
  %6848 = extractvalue %dx.types.CBufRet.f32 %6838, 3
  %6849 = fmul fast float %6847, %6845
  %6850 = fmul fast float %6848, %6846
  %6851 = fsub fast float %6849, %6682
  %6852 = fsub fast float %6850, %6683
  %6853 = call float @dx.op.dot2.f32(i32 54, float %6714, float %6715, float %6851, float %6852)  ; Dot2(ax,ay,bx,by)
  %6854 = fsub fast float -0.000000e+00, %6853
  %6855 = call float @dx.op.binary.f32(i32 35, float %6854, float 0.000000e+00)  ; FMax(a,b)
  %6856 = fadd fast float %6855, %6686
  %6857 = fadd fast float %6837, -5.000000e-01
  %6858 = call float @dx.op.unary.f32(i32 6, float %6857)  ; FAbs(value)
  %6859 = fadd fast float %6836, -5.000000e-01
  %6860 = call float @dx.op.unary.f32(i32 6, float %6859)  ; FAbs(value)
  %6861 = call float @dx.op.binary.f32(i32 35, float %6860, float %6858)  ; FMax(a,b)
  %6862 = fcmp fast ogt float %6861, 5.000000e-01
  br i1 %6862, label %6863, label %6871

; <label>:6863                                    ; preds = %6822
  %6864 = icmp eq i32 %6687, 3
  br i1 %6864, label %6885, label %6865

; <label>:6865                                    ; preds = %6863
  %6866 = add nsw i32 %6687, 1
  %6867 = fmul fast float %6830, %6821
  %6868 = fmul fast float %6833, %6821
  %6869 = fadd fast float %6867, %6690
  %6870 = fadd fast float %6868, %6691
  br label %6871

; <label>:6871                                    ; preds = %6865, %6822
  %6872 = phi i32 [ %6866, %6865 ], [ %6687, %6822 ]
  %6873 = phi float [ %6869, %6865 ], [ %6836, %6822 ]
  %6874 = phi float [ %6870, %6865 ], [ %6837, %6822 ]
  %6875 = phi float [ %6692, %6865 ], [ %6856, %6822 ]
  %6876 = fadd fast float %6825, 1.000000e+00
  %6877 = uitofp i32 %6872 to float
  %6878 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %17, %dx.types.Handle %34, float %6873, float %6874, float %6877, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6879 = extractvalue %dx.types.ResRet.f32 %6878, 0
  %6880 = fsub fast float %6875, %6879
  %6881 = fdiv fast float %6880, %6701
  %6882 = call float @dx.op.unary.f32(i32 21, float %6881)  ; Exp(value)
  %6883 = call float @dx.op.unary.f32(i32 7, float %6882)  ; Saturate(value)
  %6884 = fadd fast float %6883, %6823
  br label %6885

; <label>:6885                                    ; preds = %6871, %6863
  %6886 = phi float [ %6823, %6863 ], [ %6884, %6871 ]
  %6887 = phi float [ %6825, %6863 ], [ %6876, %6871 ]
  %6888 = add nuw nsw i32 %6824, 1
  %6889 = icmp eq i32 %6888, 3
  br i1 %6889, label %6890, label %6822, !llvm.loop !102

; <label>:6890                                    ; preds = %6885
  %6891 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6887)  ; FMax(a,b)
  %6892 = fdiv fast float %6886, %6891
  br label %6893

; <label>:6893                                    ; preds = %6890, %6800, %6798, %6664
  %6894 = phi float [ %6892, %6890 ], [ 1.000000e+00, %6664 ], [ 0.000000e+00, %6798 ], [ 1.000000e+00, %6800 ]
  %6895 = extractvalue %dx.types.CBufRet.f32 %6347, 0
  %6896 = extractvalue %dx.types.CBufRet.f32 %6347, 1
  %6897 = extractvalue %dx.types.CBufRet.f32 %6347, 2
  %6898 = fmul fast float %6895, %6894
  %6899 = fmul fast float %6896, %6894
  %6900 = fmul fast float %6897, %6894
  %6901 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6902 = extractvalue %dx.types.CBufRet.i32 %6901, 0
  %6903 = icmp eq i32 %6902, -1
  br i1 %6903, label %6979, label %6904

; <label>:6904                                    ; preds = %6893
  %6905 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %6906 = extractvalue %dx.types.CBufRet.f32 %6905, 3
  %6907 = fcmp fast ogt float %6906, 0.000000e+00
  br i1 %6907, label %6908, label %6954, !dx.controlflow.hints !104

; <label>:6908                                    ; preds = %6904
  %6909 = extractvalue %dx.types.CBufRet.f32 %6905, 2
  %6910 = extractvalue %dx.types.CBufRet.f32 %6905, 1
  %6911 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6912 = extractvalue %dx.types.CBufRet.f32 %6911, 3
  %6913 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %47, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6914 = extractvalue %dx.types.CBufRet.f32 %6913, 3
  %6915 = fsub fast float %468, %6912
  %6916 = fsub fast float %470, %6914
  %6917 = call float @dx.op.dot2.f32(i32 54, float %6915, float %6916, float %6915, float %6916)  ; Dot2(ax,ay,bx,by)
  %6918 = fsub fast float %6917, %6910
  %6919 = fdiv fast float %6918, %6909
  %6920 = call float @dx.op.unary.f32(i32 7, float %6919)  ; Saturate(value)
  %6921 = fmul fast float %6906, %6920
  %6922 = fcmp fast olt float %6921, 1.000000e+00
  br i1 %6922, label %6923, label %6979

; <label>:6923                                    ; preds = %6908
  %6924 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6925 = extractvalue %dx.types.CBufRet.f32 %6924, 0
  %6926 = extractvalue %dx.types.CBufRet.f32 %6924, 1
  %6927 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6928 = extractvalue %dx.types.CBufRet.f32 %6927, 0
  %6929 = extractvalue %dx.types.CBufRet.f32 %6927, 1
  %6930 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %6931 = extractvalue %dx.types.CBufRet.f32 %6930, 0
  %6932 = extractvalue %dx.types.CBufRet.f32 %6930, 1
  %6933 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %6934 = extractvalue %dx.types.CBufRet.f32 %6933, 0
  %6935 = extractvalue %dx.types.CBufRet.f32 %6933, 1
  %6936 = fmul fast float %6925, %468
  %6937 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6928, float %6936)  ; FMad(a,b,c)
  %6938 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6931, float %6937)  ; FMad(a,b,c)
  %6939 = fadd fast float %6938, %6934
  %6940 = fmul fast float %6926, %468
  %6941 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6929, float %6940)  ; FMad(a,b,c)
  %6942 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6932, float %6941)  ; FMad(a,b,c)
  %6943 = fadd fast float %6942, %6935
  %6944 = add i32 %6902, 0
  %6945 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %6944, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %6946 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6945, %dx.types.Handle %35, float %6939, float %6943, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6947 = extractvalue %dx.types.ResRet.f32 %6946, 0
  %6948 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %6949 = extractvalue %dx.types.CBufRet.f32 %6948, 3
  %6950 = fsub fast float 1.000000e+00, %6947
  %6951 = fmul fast float %6950, %6920
  %6952 = fmul fast float %6951, %6949
  %6953 = fadd fast float %6952, %6947
  br label %6979

; <label>:6954                                    ; preds = %6904
  %6955 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6956 = extractvalue %dx.types.CBufRet.f32 %6955, 0
  %6957 = extractvalue %dx.types.CBufRet.f32 %6955, 1
  %6958 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6959 = extractvalue %dx.types.CBufRet.f32 %6958, 0
  %6960 = extractvalue %dx.types.CBufRet.f32 %6958, 1
  %6961 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %6962 = extractvalue %dx.types.CBufRet.f32 %6961, 0
  %6963 = extractvalue %dx.types.CBufRet.f32 %6961, 1
  %6964 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %6965 = extractvalue %dx.types.CBufRet.f32 %6964, 0
  %6966 = extractvalue %dx.types.CBufRet.f32 %6964, 1
  %6967 = fmul fast float %6956, %468
  %6968 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6959, float %6967)  ; FMad(a,b,c)
  %6969 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6962, float %6968)  ; FMad(a,b,c)
  %6970 = fadd fast float %6969, %6965
  %6971 = fmul fast float %6957, %468
  %6972 = call float @dx.op.tertiary.f32(i32 46, float %469, float %6960, float %6971)  ; FMad(a,b,c)
  %6973 = call float @dx.op.tertiary.f32(i32 46, float %470, float %6963, float %6972)  ; FMad(a,b,c)
  %6974 = fadd fast float %6973, %6966
  %6975 = add i32 %6902, 0
  %6976 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %6975, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %6977 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6976, %dx.types.Handle %35, float %6970, float %6974, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6978 = extractvalue %dx.types.ResRet.f32 %6977, 0
  br label %6979

; <label>:6979                                    ; preds = %6954, %6923, %6908, %6893
  %6980 = phi float [ %6953, %6923 ], [ 1.000000e+00, %6908 ], [ %6978, %6954 ], [ 1.000000e+00, %6893 ]
  %6981 = fmul fast float %6898, %6980
  %6982 = fmul fast float %6899, %6980
  %6983 = fmul fast float %6900, %6980
  %6984 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %6985 = extractvalue %dx.types.CBufRet.i32 %6984, 3
  %6986 = icmp eq i32 %6985, 0
  br i1 %6986, label %7052, label %6987

; <label>:6987                                    ; preds = %6979
  %6988 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %6989 = extractvalue %dx.types.CBufRet.f32 %6988, 3
  %6990 = fadd fast float %6989, %469
  %6991 = fmul fast float %468, 0x3F50624DE0000000
  %6992 = fmul fast float %470, 0x3F50624DE0000000
  %6993 = fmul fast float %6990, 0x3F50624DE0000000
  %6994 = fmul fast float %6991, %6991
  %6995 = fmul fast float %6992, %6992
  %6996 = fadd fast float %6995, %6994
  %6997 = fmul fast float %6993, %6993
  %6998 = fadd fast float %6996, %6997
  %6999 = call float @dx.op.unary.f32(i32 24, float %6998)  ; Sqrt(value)
  %7000 = fdiv fast float %6991, %6999
  %7001 = fdiv fast float %6992, %6999
  %7002 = fdiv fast float %6993, %6999
  %7003 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %7004 = extractvalue %dx.types.CBufRet.f32 %7003, 0
  %7005 = extractvalue %dx.types.CBufRet.f32 %7003, 1
  %7006 = extractvalue %dx.types.CBufRet.f32 %7003, 2
  %7007 = call float @dx.op.dot3.f32(i32 55, float %7004, float %7006, float %7005, float %7000, float %7001, float %7002)  ; Dot3(ax,ay,az,bx,by,bz)
  %7008 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %7009 = extractvalue %dx.types.CBufRet.f32 %7008, 3
  %7010 = fmul fast float %7009, 0x3F50624DE0000000
  %7011 = fmul fast float %6989, 0x3F50624DE0000000
  %7012 = fmul fast float %7010, %7010
  %7013 = fmul fast float %7011, %7011
  %7014 = fsub fast float %7012, %7013
  %7015 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7014)  ; FMax(a,b)
  %7016 = call float @dx.op.unary.f32(i32 24, float %7015)  ; Sqrt(value)
  %7017 = fmul fast float %6999, %6999
  %7018 = fsub fast float %7017, %7013
  %7019 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7018)  ; FMax(a,b)
  %7020 = call float @dx.op.unary.f32(i32 24, float %7019)  ; Sqrt(value)
  %7021 = fmul fast float %7007, %7007
  %7022 = fadd fast float %7021, -1.000000e+00
  %7023 = fmul fast float %7017, %7022
  %7024 = fadd fast float %7012, %7023
  %7025 = fmul fast float %7007, %6999
  %7026 = call float @dx.op.unary.f32(i32 24, float %7024)  ; Sqrt(value)
  %7027 = fsub fast float %7026, %7025
  %7028 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7027)  ; FMax(a,b)
  %7029 = fsub fast float %7010, %6999
  %7030 = fsub fast float %7028, %7029
  %7031 = fsub fast float %7016, %7029
  %7032 = fadd fast float %7031, %7020
  %7033 = fdiv fast float %7030, %7032
  %7034 = fcmp fast ogt float %7033, 1.000000e+00
  br i1 %7034, label %7052, label %7035

; <label>:7035                                    ; preds = %6987
  %7036 = fdiv fast float %7020, %7016
  %7037 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %13, %dx.types.Handle %34, float %7033, float %7036, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7038 = extractvalue %dx.types.ResRet.f32 %7037, 0
  %7039 = extractvalue %dx.types.ResRet.f32 %7037, 1
  %7040 = extractvalue %dx.types.ResRet.f32 %7037, 2
  %7041 = extractvalue %dx.types.CBufRet.f32 %7008, 1
  %7042 = fmul fast float %7041, %7038
  %7043 = fmul fast float %7041, %7039
  %7044 = fmul fast float %7041, %7040
  %7045 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %7046 = extractvalue %dx.types.CBufRet.f32 %7045, 0
  %7047 = extractvalue %dx.types.CBufRet.f32 %7045, 1
  %7048 = extractvalue %dx.types.CBufRet.f32 %7045, 2
  %7049 = fadd fast float %7042, %7046
  %7050 = fadd fast float %7043, %7047
  %7051 = fadd fast float %7044, %7048
  br label %7052

; <label>:7052                                    ; preds = %7035, %6987, %6979
  %7053 = phi float [ %7049, %7035 ], [ 1.000000e+00, %6979 ], [ 0.000000e+00, %6987 ]
  %7054 = phi float [ %7050, %7035 ], [ 1.000000e+00, %6979 ], [ 0.000000e+00, %6987 ]
  %7055 = phi float [ %7051, %7035 ], [ 1.000000e+00, %6979 ], [ 0.000000e+00, %6987 ]
  %7056 = fmul fast float %6470, %6326
  %7057 = fmul fast float %6470, %6328
  %7058 = fmul fast float %6470, %6330
  %7059 = fadd fast float %7056, %6469
  %7060 = fadd fast float %7057, %6469
  %7061 = fadd fast float %7058, %6469
  %7062 = fmul fast float %6471, %6319
  %7063 = fmul fast float %6471, %6320
  %7064 = fmul fast float %6471, %6321
  %7065 = fadd fast float %7059, %7062
  %7066 = fadd fast float %7060, %7063
  %7067 = fadd fast float %7061, %7064
  %7068 = fmul fast float %6981, %7065
  %7069 = fmul fast float %6982, %7066
  %7070 = fmul fast float %6983, %7067
  %7071 = fmul fast float %7068, %7053
  %7072 = fmul fast float %7069, %7054
  %7073 = fmul fast float %7070, %7055
  %7074 = fmul fast float %6472, %6309
  %7075 = fmul fast float %6472, %6310
  %7076 = fmul fast float %6472, %6311
  %7077 = fsub fast float 1.000000e+00, %6309
  %7078 = fsub fast float 1.000000e+00, %6310
  %7079 = fsub fast float 1.000000e+00, %6311
  %7080 = fmul fast float %6473, %7077
  %7081 = fmul fast float %6473, %7078
  %7082 = fmul fast float %6473, %7079
  %7083 = fadd fast float %7080, %7074
  %7084 = fadd fast float %7081, %7075
  %7085 = fadd fast float %7082, %7076
  %7086 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %7087 = extractvalue %dx.types.CBufRet.f32 %7086, 0
  %7088 = fmul fast float %6338, %6309
  %7089 = fmul fast float %6338, %6310
  %7090 = fmul fast float %6338, %6311
  %7091 = fadd fast float %7088, 1.000000e+00
  %7092 = fadd fast float %7089, 1.000000e+00
  %7093 = fadd fast float %7090, 1.000000e+00
  %7094 = fmul fast float %7083, %7091
  %7095 = fmul fast float %7094, %6981
  %7096 = fmul fast float %7095, %7053
  %7097 = fmul fast float %7096, %7087
  %7098 = fmul fast float %7084, %7092
  %7099 = fmul fast float %7098, %6982
  %7100 = fmul fast float %7099, %7054
  %7101 = fmul fast float %7100, %7087
  %7102 = fmul fast float %7085, %7093
  %7103 = fmul fast float %7102, %6983
  %7104 = fmul fast float %7103, %7055
  %7105 = fmul fast float %7104, %7087
  br label %7106

; <label>:7106                                    ; preds = %7052, %6468, %6305
  %7107 = phi float [ %7071, %7052 ], [ 0.000000e+00, %6468 ], [ 0.000000e+00, %6305 ]
  %7108 = phi float [ %7072, %7052 ], [ 0.000000e+00, %6468 ], [ 0.000000e+00, %6305 ]
  %7109 = phi float [ %7073, %7052 ], [ 0.000000e+00, %6468 ], [ 0.000000e+00, %6305 ]
  %7110 = phi float [ %7097, %7052 ], [ 0.000000e+00, %6468 ], [ 0.000000e+00, %6305 ]
  %7111 = phi float [ %7101, %7052 ], [ 0.000000e+00, %6468 ], [ 0.000000e+00, %6305 ]
  %7112 = phi float [ %7105, %7052 ], [ 0.000000e+00, %6468 ], [ 0.000000e+00, %6305 ]
  %7113 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %21, i32 0, i32 0, i32 0, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %7114 = extractvalue %dx.types.ResRet.i32 %7113, 0
  %7115 = and i32 %7114, 255
  %7116 = lshr i32 %7114, 6
  %7117 = and i32 %7116, 67108860
  %7118 = icmp eq i32 %7115, 0
  br i1 %7118, label %8481, label %7119

; <label>:7119                                    ; preds = %7106
  %7120 = and i32 %7114, 255
  br label %7121

; <label>:7121                                    ; preds = %8471, %7119
  %7122 = phi i32 [ %8478, %8471 ], [ 0, %7119 ]
  %7123 = phi float [ %8472, %8471 ], [ %7107, %7119 ]
  %7124 = phi float [ %8473, %8471 ], [ %7108, %7119 ]
  %7125 = phi float [ %8474, %8471 ], [ %7109, %7119 ]
  %7126 = phi float [ %8475, %8471 ], [ %7110, %7119 ]
  %7127 = phi float [ %8476, %8471 ], [ %7111, %7119 ]
  %7128 = phi float [ %8477, %8471 ], [ %7112, %7119 ]
  %7129 = shl i32 %7122, 2
  %7130 = add nuw nsw i32 %7129, %7117
  %7131 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %20, i32 %7130, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7132 = extractvalue %dx.types.ResRet.i32 %7131, 0
  %7133 = call i32 @dx.op.waveActiveBit.i32(i32 120, i32 %7132, i8 1)  ; WaveActiveBit(value,op)
  %7134 = call i32 @dx.op.waveReadLaneFirst.i32(i32 118, i32 %7133)  ; WaveReadLaneFirst(value)
  %7135 = icmp eq i32 %7134, 0
  br i1 %7135, label %8471, label %7136

; <label>:7136                                    ; preds = %7121
  br label %7137

; <label>:7137                                    ; preds = %7183, %7136
  %7138 = phi i32 [ %7151, %7183 ], [ %7134, %7136 ]
  %7139 = phi float [ %7184, %7183 ], [ %7123, %7136 ]
  %7140 = phi float [ %7185, %7183 ], [ %7124, %7136 ]
  %7141 = phi float [ %7186, %7183 ], [ %7125, %7136 ]
  %7142 = phi float [ %7187, %7183 ], [ %7126, %7136 ]
  %7143 = phi float [ %7188, %7183 ], [ %7127, %7136 ]
  %7144 = phi float [ %7189, %7183 ], [ %7128, %7136 ]
  %7145 = call i32 @dx.op.unaryBits.i32(i32 32, i32 %7138)  ; FirstbitLo(value)
  %7146 = shl i32 %7122, 5
  %7147 = add i32 %7145, %7146
  %7148 = and i32 %7145, 31
  %7149 = shl i32 1, %7148
  %7150 = xor i32 %7149, -1
  %7151 = and i32 %7138, %7150
  %7152 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7153 = extractvalue %dx.types.ResRet.f32 %7152, 0
  %7154 = extractvalue %dx.types.ResRet.f32 %7152, 1
  %7155 = extractvalue %dx.types.ResRet.f32 %7152, 2
  %7156 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 12, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7157 = extractvalue %dx.types.ResRet.f32 %7156, 0
  %7158 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 16, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7159 = extractvalue %dx.types.ResRet.f32 %7158, 0
  %7160 = extractvalue %dx.types.ResRet.f32 %7158, 1
  %7161 = extractvalue %dx.types.ResRet.f32 %7158, 2
  %7162 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7163 = extractvalue %dx.types.ResRet.f32 %7162, 1
  %7164 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 48, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7165 = extractvalue %dx.types.ResRet.f32 %7164, 0
  %7166 = extractvalue %dx.types.ResRet.f32 %7164, 1
  %7167 = extractvalue %dx.types.ResRet.f32 %7164, 2
  %7168 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %23, i32 %7147, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7169 = extractvalue %dx.types.ResRet.i32 %7168, 0
  %7170 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %23, i32 %7147, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7171 = extractvalue %dx.types.ResRet.i32 %7170, 0
  %7172 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %23, i32 %7147, i32 72, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7173 = extractvalue %dx.types.ResRet.i32 %7172, 0
  %7174 = extractvalue %dx.types.ResRet.i32 %7172, 1
  %7175 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 80, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7176 = extractvalue %dx.types.ResRet.f32 %7175, 1
  %7177 = fsub fast float %7153, %468
  %7178 = fsub fast float %7154, %469
  %7179 = fsub fast float %7155, %470
  %7180 = call float @dx.op.dot3.f32(i32 55, float %7177, float %7178, float %7179, float %7177, float %7178, float %7179)  ; Dot3(ax,ay,az,bx,by,bz)
  %7181 = fmul fast float %7157, %7157
  %7182 = fcmp fast ogt float %7180, %7181
  br i1 %7182, label %7183, label %7191

; <label>:7183                                    ; preds = %8419, %8414, %7137
  %7184 = phi float [ %7139, %7137 ], [ %7139, %8414 ], [ %8435, %8419 ]
  %7185 = phi float [ %7140, %7137 ], [ %7140, %8414 ], [ %8436, %8419 ]
  %7186 = phi float [ %7141, %7137 ], [ %7141, %8414 ], [ %8437, %8419 ]
  %7187 = phi float [ %7142, %7137 ], [ %7142, %8414 ], [ %8467, %8419 ]
  %7188 = phi float [ %7143, %7137 ], [ %7143, %8414 ], [ %8468, %8419 ]
  %7189 = phi float [ %7144, %7137 ], [ %7144, %8414 ], [ %8469, %8419 ]
  %7190 = icmp eq i32 %7151, 0
  br i1 %7190, label %8470, label %7137

; <label>:7191                                    ; preds = %7137
  %7192 = extractvalue %dx.types.ResRet.f32 %7175, 0
  %7193 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7194 = extractvalue %dx.types.ResRet.f32 %7193, 0
  %7195 = extractvalue %dx.types.ResRet.f32 %7162, 3
  %7196 = extractvalue %dx.types.ResRet.f32 %7162, 2
  %7197 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %23, i32 %7147, i32 28, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7198 = extractvalue %dx.types.ResRet.f32 %7197, 0
  %7199 = call float @dx.op.unary.f32(i32 25, float %7180)  ; Rsqrt(value)
  %7200 = fmul fast float %7199, %7180
  %7201 = fmul fast float %7199, %7177
  %7202 = fmul fast float %7199, %7178
  %7203 = fmul fast float %7199, %7179
  %7204 = bitcast float %7194 to i32
  %7205 = and i32 %7204, 65535
  %7206 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7205)  ; LegacyF16ToF32(value)
  %7207 = lshr i32 %7204, 16
  %7208 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7207)  ; LegacyF16ToF32(value)
  %7209 = call float @dx.op.binary.f32(i32 35, float %7200, float %7176)  ; FMax(a,b)
  %7210 = fsub fast float %7209, %7176
  %7211 = fsub fast float %7157, %7176
  %7212 = fdiv fast float 1.000000e+00, %7211
  %7213 = fmul float %7212, %7210
  %7214 = fmul float %7213, %7213
  %7215 = fmul fast float %7214, %7214
  %7216 = fsub fast float 1.000000e+00, %7215
  %7217 = call float @dx.op.unary.f32(i32 7, float %7216)  ; Saturate(value)
  %7218 = fmul fast float %7210, %7208
  %7219 = fadd fast float %7218, %7206
  %7220 = fmul fast float %7219, %7210
  %7221 = fadd fast float %7220, %7192
  %7222 = fdiv fast float 1.000000e+00, %7221
  %7223 = fsub fast float -0.000000e+00, %7159
  %7224 = fsub fast float -0.000000e+00, %7160
  %7225 = fsub fast float -0.000000e+00, %7161
  %7226 = call float @dx.op.dot3.f32(i32 55, float %7223, float %7224, float %7225, float %7201, float %7202, float %7203)  ; Dot3(ax,ay,az,bx,by,bz)
  %7227 = fmul fast float %7226, %7195
  %7228 = fadd fast float %7227, %7196
  %7229 = call float @dx.op.unary.f32(i32 7, float %7228)  ; Saturate(value)
  %7230 = fdiv fast float %7229, %7198
  %7231 = call float @dx.op.unary.f32(i32 7, float %7230)  ; Saturate(value)
  %7232 = fmul fast float %7231, 2.000000e+00
  %7233 = fsub fast float 3.000000e+00, %7232
  %7234 = fmul float %7217, %7231
  %7235 = fmul float %7234, %7234
  %7236 = fmul fast float %7233, %7222
  %7237 = fmul fast float %7236, %7235
  %7238 = and i32 %7173, 255
  %7239 = and i32 %7173, 254
  %7240 = icmp ne i32 %7239, 12
  %7241 = icmp ne i32 %7238, 16
  %7242 = and i1 %7241, %7240
  %7243 = icmp ne i32 %7171, -1
  %7244 = and i1 %7243, %7242
  %7245 = fcmp fast ogt float %7237, 0.000000e+00
  %7246 = and i1 %7244, %7245
  br i1 %7246, label %7247, label %7254, !dx.controlflow.hints !105

; <label>:7247                                    ; preds = %7191
  %7248 = call float @dx.op.dot3.f32(i32 55, float %7201, float %7202, float %7203, float %7159, float %7160, float %7161)  ; Dot3(ax,ay,az,bx,by,bz)
  %7249 = fmul fast float %7248, 5.000000e-01
  %7250 = fadd fast float %7249, 5.000000e-01
  %7251 = uitofp i32 %7171 to float
  %7252 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %15, %dx.types.Handle %34, float %7250, float %7251, float undef, float undef, i32 0, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7253 = extractvalue %dx.types.ResRet.f32 %7252, 0
  br label %7254

; <label>:7254                                    ; preds = %7247, %7191
  %7255 = phi float [ 1.000000e+00, %7191 ], [ %7253, %7247 ]
  %7256 = fmul fast float %7255, %7237
  %7257 = call float @dx.op.binary.f32(i32 35, float %7163, float %6331)  ; FMax(a,b)
  %7258 = icmp ugt i32 %7174, 65535
  %7259 = call float @dx.op.dot3.f32(i32 55, float %5827, float %5830, float %5833, float %7201, float %7202, float %7203)  ; Dot3(ax,ay,az,bx,by,bz)
  %7260 = select i1 %7258, float %5868, float 0.000000e+00
  %7261 = fcmp fast ogt float %7256, 0.000000e+00
  br i1 %7261, label %7262, label %7377

; <label>:7262                                    ; preds = %7254
  %7263 = fcmp fast ogt float %7260, 0.000000e+00
  %7264 = fcmp fast ogt float %7259, 0.000000e+00
  %7265 = or i1 %7263, %7264
  br i1 %7265, label %7266, label %7377

; <label>:7266                                    ; preds = %7262
  %7267 = fcmp fast ole float %7259, 0.000000e+00
  %7268 = fcmp fast oeq float %7260, 0.000000e+00
  %7269 = and i1 %7268, %7267
  br i1 %7269, label %7339, label %7270

; <label>:7270                                    ; preds = %7266
  %7271 = call float @dx.op.dot3.f32(i32 55, float %7201, float %7202, float %7203, float %4545, float %4546, float %4547)  ; Dot3(ax,ay,az,bx,by,bz)
  %7272 = fmul fast float %7271, 2.000000e+00
  %7273 = fadd fast float %7272, 2.000000e+00
  %7274 = call float @dx.op.unary.f32(i32 25, float %7273)  ; Rsqrt(value)
  %7275 = call float @dx.op.unary.f32(i32 7, float %7259)  ; Saturate(value)
  %7276 = fadd fast float %7275, %6323
  %7277 = fmul fast float %7276, %7274
  %7278 = fmul fast float %7274, 5.000000e-01
  %7279 = fmul fast float %7278, %7273
  %7280 = call float @dx.op.binary.f32(i32 35, float %6323, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %7281 = call float @dx.op.unary.f32(i32 7, float %7280)  ; Saturate(value)
  %7282 = fsub fast float 1.000000e+00, %7279
  %7283 = call float @dx.op.unary.f32(i32 7, float %7282)  ; Saturate(value)
  %7284 = fmul fast float %7257, %7257
  %7285 = fadd fast float %7281, %7259
  %7286 = fmul fast float %7259, 2.000000e+00
  %7287 = fmul fast float %7286, %7281
  %7288 = fsub fast float %7285, %7287
  %7289 = fmul fast float %7288, %7257
  %7290 = fadd fast float %7289, %7287
  %7291 = fadd fast float %7284, -1.000000e+00
  %7292 = fmul fast float %7277, %7277
  %7293 = fmul fast float %7292, %7291
  %7294 = fadd fast float %7293, 1.000000e+00
  %7295 = fmul fast float %7294, %7294
  %7296 = fmul fast float %7295, 2.000000e+00
  %7297 = fmul fast float %7296, %7290
  %7298 = fdiv fast float 1.000000e+00, %7297
  %7299 = fmul fast float %7259, %7284
  %7300 = fmul fast float %7299, %7298
  %7301 = fcmp fast ogt float %7281, 0.000000e+00
  %7302 = select i1 %7301, float %7300, float 0.000000e+00
  %7303 = fmul float %7283, %7283
  %7304 = fmul float %7303, %7303
  %7305 = fmul fast float %7304, %7283
  %7306 = fmul fast float %7305, %7302
  %7307 = select i1 %7267, float 0.000000e+00, float %7302
  %7308 = select i1 %7267, float 0.000000e+00, float %7306
  %7309 = fmul fast float %7271, 5.000000e-01
  %7310 = fadd fast float %7309, 5.000000e-01
  %7311 = fmul fast float %7271, 0x3FC99999A0000000
  %7312 = fsub fast float 0x3FE6666660000000, %7311
  %7313 = fmul fast float %7310, %7312
  %7314 = fdiv fast float 5.000000e-01, %7277
  %7315 = fadd fast float %7314, 1.000000e+00
  %7316 = fmul fast float %7313, %7315
  %7317 = fsub fast float 1.000000e+00, %7259
  %7318 = call float @dx.op.unary.f32(i32 7, float %7317)  ; Saturate(value)
  %7319 = fmul float %7318, %7318
  %7320 = fmul float %7319, %7319
  %7321 = fmul fast float %7320, %7318
  %7322 = fsub fast float 1.000000e+00, %7321
  %7323 = fmul fast float %7322, 0x3FF0CCCCC0000000
  %7324 = fsub fast float 1.000000e+00, %7281
  %7325 = call float @dx.op.unary.f32(i32 7, float %7324)  ; Saturate(value)
  %7326 = fmul float %7325, %7325
  %7327 = fmul float %7326, %7326
  %7328 = fmul fast float %7327, %7325
  %7329 = fsub fast float 1.000000e+00, %7328
  %7330 = fmul fast float %7323, %7329
  %7331 = fsub fast float %7316, %7330
  %7332 = fmul fast float %7331, %7257
  %7333 = fadd fast float %7332, %7330
  %7334 = fmul fast float %7333, %7259
  %7335 = call float @dx.op.unary.f32(i32 7, float %7334)  ; Saturate(value)
  %7336 = fmul fast float %7257, 0x3FF23D70A0000000
  %7337 = fmul fast float %7336, %7259
  %7338 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7337)  ; FMax(a,b)
  br label %7339

; <label>:7339                                    ; preds = %7270, %7266
  %7340 = phi float [ %7335, %7270 ], [ 0.000000e+00, %7266 ]
  %7341 = phi float [ %7338, %7270 ], [ 0.000000e+00, %7266 ]
  %7342 = phi float [ %7307, %7270 ], [ 0.000000e+00, %7266 ]
  %7343 = phi float [ %7308, %7270 ], [ 0.000000e+00, %7266 ]
  %7344 = fsub fast float -0.000000e+00, %7201
  %7345 = fsub fast float -0.000000e+00, %7202
  %7346 = fsub fast float -0.000000e+00, %7203
  %7347 = call float @dx.op.dot3.f32(i32 55, float %4545, float %4546, float %4547, float %7344, float %7345, float %7346)  ; Dot3(ax,ay,az,bx,by,bz)
  %7348 = call float @dx.op.unary.f32(i32 7, float %7347)  ; Saturate(value)
  %7349 = call float @dx.op.unary.f32(i32 23, float %7348)  ; Log(value)
  %7350 = fmul fast float %7349, 6.000000e+00
  %7351 = call float @dx.op.unary.f32(i32 21, float %7350)  ; Exp(value)
  %7352 = fmul fast float %7340, %6315
  %7353 = fsub fast float 1.000000e+00, %7352
  %7354 = fmul fast float %6315, %6315
  %7355 = fsub fast float 1.000000e+00, %7354
  %7356 = fmul fast float %7355, 2.500000e-01
  %7357 = fmul fast float %7353, %7353
  %7358 = fdiv fast float %7356, %7357
  %7359 = fmul fast float %7351, %6317
  %7360 = fsub fast float 1.000000e+00, %7359
  %7361 = fmul fast float %6317, %6317
  %7362 = fsub fast float 1.000000e+00, %7361
  %7363 = fmul fast float %7362, 2.500000e-01
  %7364 = fmul fast float %7360, %7360
  %7365 = fdiv fast float %7363, %7364
  %7366 = fsub fast float %7358, %7340
  %7367 = fmul fast float %7366, %7260
  %7368 = fmul fast float %7341, %7260
  %7369 = fadd fast float %7367, %7340
  %7370 = fsub fast float %7341, %7368
  %7371 = fmul fast float %7369, %7256
  %7372 = fmul fast float %7370, %7256
  %7373 = fmul fast float %7256, %7260
  %7374 = fmul fast float %7373, %7365
  %7375 = fmul fast float %7342, %7256
  %7376 = fmul fast float %7343, %7256
  br label %7377

; <label>:7377                                    ; preds = %7339, %7262, %7254
  %7378 = phi float [ %7371, %7339 ], [ 0.000000e+00, %7254 ], [ 0.000000e+00, %7262 ]
  %7379 = phi float [ %7372, %7339 ], [ 0.000000e+00, %7254 ], [ 0.000000e+00, %7262 ]
  %7380 = phi float [ %7374, %7339 ], [ 0.000000e+00, %7254 ], [ 0.000000e+00, %7262 ]
  %7381 = phi float [ %7375, %7339 ], [ 0.000000e+00, %7254 ], [ 0.000000e+00, %7262 ]
  %7382 = phi float [ %7376, %7339 ], [ 0.000000e+00, %7254 ], [ 0.000000e+00, %7262 ]
  %7383 = icmp ult i32 %7169, 256
  br i1 %7383, label %7384, label %8407, !dx.controlflow.hints !106

; <label>:7384                                    ; preds = %7377
  %7385 = icmp eq i32 %7238, 0
  br i1 %7385, label %7386, label %7473, !dx.controlflow.hints !107

; <label>:7386                                    ; preds = %7384
  %7387 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7388 = extractvalue %dx.types.ResRet.f32 %7387, 0
  %7389 = extractvalue %dx.types.ResRet.f32 %7387, 1
  %7390 = extractvalue %dx.types.ResRet.f32 %7387, 2
  %7391 = extractvalue %dx.types.ResRet.f32 %7387, 3
  %7392 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7393 = extractvalue %dx.types.ResRet.f32 %7392, 0
  %7394 = extractvalue %dx.types.ResRet.f32 %7392, 1
  %7395 = extractvalue %dx.types.ResRet.f32 %7392, 2
  %7396 = extractvalue %dx.types.ResRet.f32 %7392, 3
  %7397 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7398 = extractvalue %dx.types.ResRet.f32 %7397, 0
  %7399 = extractvalue %dx.types.ResRet.f32 %7397, 1
  %7400 = extractvalue %dx.types.ResRet.f32 %7397, 2
  %7401 = extractvalue %dx.types.ResRet.f32 %7397, 3
  %7402 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7403 = extractvalue %dx.types.ResRet.f32 %7402, 0
  %7404 = extractvalue %dx.types.ResRet.f32 %7402, 1
  %7405 = extractvalue %dx.types.ResRet.f32 %7402, 2
  %7406 = extractvalue %dx.types.ResRet.f32 %7402, 3
  %7407 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7408 = extractvalue %dx.types.ResRet.f32 %7407, 0
  %7409 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7410 = extractvalue %dx.types.ResRet.i32 %7409, 0
  %7411 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7412 = extractvalue %dx.types.ResRet.f32 %7411, 0
  %7413 = fmul fast float %7388, %468
  %7414 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7393, float %7413)  ; FMad(a,b,c)
  %7415 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7398, float %7414)  ; FMad(a,b,c)
  %7416 = fadd fast float %7415, %7403
  %7417 = fmul fast float %7389, %468
  %7418 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7394, float %7417)  ; FMad(a,b,c)
  %7419 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7399, float %7418)  ; FMad(a,b,c)
  %7420 = fadd fast float %7419, %7404
  %7421 = fmul fast float %7390, %468
  %7422 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7395, float %7421)  ; FMad(a,b,c)
  %7423 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7400, float %7422)  ; FMad(a,b,c)
  %7424 = fadd fast float %7423, %7405
  %7425 = fmul fast float %7391, %468
  %7426 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7396, float %7425)  ; FMad(a,b,c)
  %7427 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7401, float %7426)  ; FMad(a,b,c)
  %7428 = fadd fast float %7427, %7406
  %7429 = fdiv fast float %7416, %7428
  %7430 = fdiv fast float %7420, %7428
  %7431 = fdiv fast float %7424, %7428
  %7432 = fmul fast float %7429, 2.000000e+00
  %7433 = fadd fast float %7432, -1.000000e+00
  %7434 = call float @dx.op.unary.f32(i32 6, float %7433)  ; FAbs(value)
  %7435 = fcmp fast ogt float %7434, 1.000000e+00
  br i1 %7435, label %8384, label %7436

; <label>:7436                                    ; preds = %7386
  %7437 = fmul fast float %7430, 2.000000e+00
  %7438 = fadd fast float %7437, -1.000000e+00
  %7439 = call float @dx.op.unary.f32(i32 6, float %7438)  ; FAbs(value)
  %7440 = fcmp fast ogt float %7439, 1.000000e+00
  %7441 = fcmp fast olt float %7428, 0.000000e+00
  %7442 = or i1 %7441, %7440
  %7443 = fcmp fast olt float %7431, 0.000000e+00
  %7444 = or i1 %7443, %7442
  br i1 %7444, label %8384, label %7445

; <label>:7445                                    ; preds = %7436
  br label %7446

; <label>:7446                                    ; preds = %7446, %7445
  %7447 = phi float [ %7468, %7446 ], [ 0.000000e+00, %7445 ]
  %7448 = phi i32 [ %7469, %7446 ], [ 0, %7445 ]
  %7449 = add nuw nsw i32 %7448, 40
  %7450 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 %7449)  ; CBufferLoadLegacy(handle,regIndex)
  %7451 = extractvalue %dx.types.CBufRet.f32 %7450, 0
  %7452 = extractvalue %dx.types.CBufRet.f32 %7450, 1
  %7453 = fmul fast float %7451, %7408
  %7454 = fmul fast float %7452, %7408
  %7455 = call float @dx.op.dot2.f32(i32 54, float %7453, float %7454, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %7456 = fmul fast float %7454, %6155
  %7457 = fmul fast float %7453, %6156
  %7458 = fadd fast float %7455, %7429
  %7459 = fsub fast float %7430, %7457
  %7460 = fadd fast float %7459, %7456
  %7461 = uitofp i32 %7410 to float
  %7462 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %17, %dx.types.Handle %36, float %7458, float %7460, float %7461, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7463 = extractvalue %dx.types.ResRet.f32 %7462, 0
  %7464 = fsub fast float %7431, %7463
  %7465 = fdiv fast float %7464, %7412
  %7466 = call float @dx.op.unary.f32(i32 21, float %7465)  ; Exp(value)
  %7467 = call float @dx.op.unary.f32(i32 7, float %7466)  ; Saturate(value)
  %7468 = fadd fast float %7467, %7447
  %7469 = add nuw nsw i32 %7448, 1
  %7470 = icmp eq i32 %7469, 3
  br i1 %7470, label %7471, label %7446, !llvm.loop !108

; <label>:7471                                    ; preds = %7446
  %7472 = fmul fast float %7468, 0x3FD5555560000000
  br label %8384

; <label>:7473                                    ; preds = %7384
  %7474 = icmp eq i32 %7238, 1
  br i1 %7474, label %7475, label %7576

; <label>:7475                                    ; preds = %7473
  %7476 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7477 = extractvalue %dx.types.ResRet.f32 %7476, 0
  %7478 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7479 = extractvalue %dx.types.ResRet.f32 %7478, 1
  %7480 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7481 = extractvalue %dx.types.ResRet.f32 %7480, 0
  %7482 = extractvalue %dx.types.ResRet.f32 %7480, 1
  %7483 = extractvalue %dx.types.ResRet.f32 %7480, 2
  %7484 = extractvalue %dx.types.ResRet.f32 %7480, 3
  %7485 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7486 = extractvalue %dx.types.ResRet.f32 %7485, 2
  %7487 = extractvalue %dx.types.ResRet.f32 %7485, 3
  %7488 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7489 = extractvalue %dx.types.ResRet.f32 %7488, 0
  %7490 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7491 = extractvalue %dx.types.ResRet.i32 %7490, 0
  %7492 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7493 = extractvalue %dx.types.ResRet.f32 %7492, 0
  %7494 = fsub fast float %468, %7153
  %7495 = fsub fast float %469, %7154
  %7496 = fsub fast float %470, %7155
  %7497 = call float @dx.op.unary.f32(i32 6, float %7496)  ; FAbs(value)
  %7498 = call float @dx.op.unary.f32(i32 6, float %7495)  ; FAbs(value)
  %7499 = call float @dx.op.unary.f32(i32 6, float %7494)  ; FAbs(value)
  %7500 = call float @dx.op.binary.f32(i32 35, float %7499, float %7498)  ; FMax(a,b)
  %7501 = call float @dx.op.binary.f32(i32 35, float %7500, float %7497)  ; FMax(a,b)
  %7502 = fcmp fast ult float %7497, %7499
  %7503 = fcmp fast ult float %7497, %7498
  %7504 = or i1 %7502, %7503
  br i1 %7504, label %7508, label %7505

; <label>:7505                                    ; preds = %7475
  %7506 = fcmp fast olt float %7496, 0.000000e+00
  %7507 = select i1 %7506, float 5.000000e+00, float 4.000000e+00
  br label %7516

; <label>:7508                                    ; preds = %7475
  %7509 = fcmp fast ult float %7498, %7499
  br i1 %7509, label %7513, label %7510

; <label>:7510                                    ; preds = %7508
  %7511 = fcmp fast olt float %7495, 0.000000e+00
  %7512 = select i1 %7511, float 3.000000e+00, float 2.000000e+00
  br label %7516

; <label>:7513                                    ; preds = %7508
  %7514 = fcmp fast olt float %7494, 0.000000e+00
  %7515 = select i1 %7514, float 1.000000e+00, float 0.000000e+00
  br label %7516

; <label>:7516                                    ; preds = %7513, %7510, %7505
  %7517 = phi float [ %7507, %7505 ], [ %7512, %7510 ], [ %7515, %7513 ]
  %7518 = fptosi float %7517 to i32
  %7519 = add nsw i32 %7518, %7491
  %7520 = ashr i32 %7518, 1
  %7521 = icmp eq i32 %7520, 0
  br i1 %7521, label %7526, label %7522

; <label>:7522                                    ; preds = %7516
  %7523 = icmp eq i32 %7520, 1
  %7524 = select i1 %7523, float %7494, float %7495
  %7525 = select i1 %7523, float %7496, float %7494
  br label %7526

; <label>:7526                                    ; preds = %7522, %7516
  %7527 = phi float [ %7524, %7522 ], [ %7496, %7516 ]
  %7528 = phi float [ %7525, %7522 ], [ %7495, %7516 ]
  %7529 = and i32 %7518, 1
  %7530 = icmp ne i32 %7529, 0
  %7531 = select i1 %7530, float %7528, float %7527
  %7532 = select i1 %7530, float %7527, float %7528
  %7533 = fsub fast float -0.000000e+00, %7501
  %7534 = fmul fast float %7531, %7477
  %7535 = fmul fast float %7481, %7533
  %7536 = fadd fast float %7534, %7535
  %7537 = fmul fast float %7532, %7479
  %7538 = fmul fast float %7482, %7533
  %7539 = fadd fast float %7537, %7538
  %7540 = fmul fast float %7483, %7533
  %7541 = fadd fast float %7540, %7486
  %7542 = fmul fast float %7484, %7533
  %7543 = fadd fast float %7542, %7487
  %7544 = fdiv fast float %7536, %7543
  %7545 = fdiv fast float %7539, %7543
  %7546 = fdiv fast float %7541, %7543
  %7547 = fcmp fast ogt float %7546, 1.000000e+00
  br i1 %7547, label %8384, label %7548, !dx.controlflow.hints !109

; <label>:7548                                    ; preds = %7526
  br label %7549

; <label>:7549                                    ; preds = %7549, %7548
  %7550 = phi float [ %7571, %7549 ], [ 0.000000e+00, %7548 ]
  %7551 = phi i32 [ %7572, %7549 ], [ 0, %7548 ]
  %7552 = add nuw nsw i32 %7551, 40
  %7553 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 %7552)  ; CBufferLoadLegacy(handle,regIndex)
  %7554 = extractvalue %dx.types.CBufRet.f32 %7553, 0
  %7555 = extractvalue %dx.types.CBufRet.f32 %7553, 1
  %7556 = fmul fast float %7554, %7489
  %7557 = fmul fast float %7555, %7489
  %7558 = call float @dx.op.dot2.f32(i32 54, float %7556, float %7557, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %7559 = fmul fast float %7557, %6155
  %7560 = fmul fast float %7556, %6156
  %7561 = fadd fast float %7558, %7544
  %7562 = fsub fast float %7545, %7560
  %7563 = fadd fast float %7562, %7559
  %7564 = uitofp i32 %7519 to float
  %7565 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %17, %dx.types.Handle %36, float %7561, float %7563, float %7564, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7566 = extractvalue %dx.types.ResRet.f32 %7565, 0
  %7567 = fsub fast float %7546, %7566
  %7568 = fdiv fast float %7567, %7493
  %7569 = call float @dx.op.unary.f32(i32 21, float %7568)  ; Exp(value)
  %7570 = call float @dx.op.unary.f32(i32 7, float %7569)  ; Saturate(value)
  %7571 = fadd fast float %7570, %7550
  %7572 = add nuw nsw i32 %7551, 1
  %7573 = icmp eq i32 %7572, 3
  br i1 %7573, label %7574, label %7549, !llvm.loop !110

; <label>:7574                                    ; preds = %7549
  %7575 = fmul fast float %7571, 0x3FD5555560000000
  br label %8384

; <label>:7576                                    ; preds = %7473
  %7577 = icmp eq i32 %7238, 3
  br i1 %7577, label %7578, label %7725

; <label>:7578                                    ; preds = %7576
  %7579 = add i32 %7169, 1
  %7580 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7579, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7581 = extractvalue %dx.types.ResRet.f32 %7580, 0
  %7582 = extractvalue %dx.types.ResRet.f32 %7580, 1
  %7583 = extractvalue %dx.types.ResRet.f32 %7580, 2
  %7584 = extractvalue %dx.types.ResRet.f32 %7580, 3
  %7585 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7579, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7586 = extractvalue %dx.types.ResRet.f32 %7585, 0
  %7587 = extractvalue %dx.types.ResRet.f32 %7585, 1
  %7588 = extractvalue %dx.types.ResRet.f32 %7585, 2
  %7589 = extractvalue %dx.types.ResRet.f32 %7585, 3
  %7590 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7579, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7591 = extractvalue %dx.types.ResRet.f32 %7590, 0
  %7592 = extractvalue %dx.types.ResRet.f32 %7590, 1
  %7593 = extractvalue %dx.types.ResRet.f32 %7590, 2
  %7594 = extractvalue %dx.types.ResRet.f32 %7590, 3
  %7595 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7579, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7596 = extractvalue %dx.types.ResRet.f32 %7595, 0
  %7597 = extractvalue %dx.types.ResRet.f32 %7595, 1
  %7598 = extractvalue %dx.types.ResRet.f32 %7595, 2
  %7599 = extractvalue %dx.types.ResRet.f32 %7595, 3
  %7600 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7579, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7601 = extractvalue %dx.types.ResRet.f32 %7600, 0
  %7602 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7579, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7603 = extractvalue %dx.types.ResRet.i32 %7602, 0
  %7604 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7579, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7605 = extractvalue %dx.types.ResRet.f32 %7604, 0
  %7606 = fmul fast float %7581, %468
  %7607 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7586, float %7606)  ; FMad(a,b,c)
  %7608 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7591, float %7607)  ; FMad(a,b,c)
  %7609 = fadd fast float %7608, %7596
  %7610 = fmul fast float %7582, %468
  %7611 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7587, float %7610)  ; FMad(a,b,c)
  %7612 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7592, float %7611)  ; FMad(a,b,c)
  %7613 = fadd fast float %7612, %7597
  %7614 = fmul fast float %7583, %468
  %7615 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7588, float %7614)  ; FMad(a,b,c)
  %7616 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7593, float %7615)  ; FMad(a,b,c)
  %7617 = fadd fast float %7616, %7598
  %7618 = fmul fast float %7584, %468
  %7619 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7589, float %7618)  ; FMad(a,b,c)
  %7620 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7594, float %7619)  ; FMad(a,b,c)
  %7621 = fadd fast float %7620, %7599
  %7622 = fdiv fast float %7609, %7621
  %7623 = fdiv fast float %7613, %7621
  %7624 = fdiv fast float %7617, %7621
  %7625 = fmul fast float %7623, 2.000000e+00
  %7626 = fadd fast float %7625, -1.000000e+00
  %7627 = call float @dx.op.unary.f32(i32 6, float %7626)  ; FAbs(value)
  %7628 = fmul fast float %7622, 2.000000e+00
  %7629 = fadd fast float %7628, -1.000000e+00
  %7630 = call float @dx.op.unary.f32(i32 6, float %7629)  ; FAbs(value)
  %7631 = call float @dx.op.binary.f32(i32 35, float %7630, float %7627)  ; FMax(a,b)
  %7632 = fmul fast float %6156, %6155
  %7633 = call float @dx.op.unary.f32(i32 6, float %7632)  ; FAbs(value)
  %7634 = fmul fast float %7633, 0x3FC99999A0000000
  %7635 = fsub fast float 1.000000e+00, %7634
  %7636 = fcmp fast ogt float %7631, %7635
  br i1 %7636, label %7637, label %7679

; <label>:7637                                    ; preds = %7578
  %7638 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7639 = extractvalue %dx.types.ResRet.f32 %7638, 0
  %7640 = extractvalue %dx.types.ResRet.f32 %7638, 1
  %7641 = extractvalue %dx.types.ResRet.f32 %7638, 2
  %7642 = extractvalue %dx.types.ResRet.f32 %7638, 3
  %7643 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7644 = extractvalue %dx.types.ResRet.f32 %7643, 0
  %7645 = extractvalue %dx.types.ResRet.f32 %7643, 1
  %7646 = extractvalue %dx.types.ResRet.f32 %7643, 2
  %7647 = extractvalue %dx.types.ResRet.f32 %7643, 3
  %7648 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7649 = extractvalue %dx.types.ResRet.f32 %7648, 0
  %7650 = extractvalue %dx.types.ResRet.f32 %7648, 1
  %7651 = extractvalue %dx.types.ResRet.f32 %7648, 2
  %7652 = extractvalue %dx.types.ResRet.f32 %7648, 3
  %7653 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7654 = extractvalue %dx.types.ResRet.f32 %7653, 0
  %7655 = extractvalue %dx.types.ResRet.f32 %7653, 1
  %7656 = extractvalue %dx.types.ResRet.f32 %7653, 2
  %7657 = extractvalue %dx.types.ResRet.f32 %7653, 3
  %7658 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7659 = extractvalue %dx.types.ResRet.i32 %7658, 0
  %7660 = fmul fast float %7639, %468
  %7661 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7644, float %7660)  ; FMad(a,b,c)
  %7662 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7649, float %7661)  ; FMad(a,b,c)
  %7663 = fadd fast float %7662, %7654
  %7664 = fmul fast float %7640, %468
  %7665 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7645, float %7664)  ; FMad(a,b,c)
  %7666 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7650, float %7665)  ; FMad(a,b,c)
  %7667 = fadd fast float %7666, %7655
  %7668 = fmul fast float %7641, %468
  %7669 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7646, float %7668)  ; FMad(a,b,c)
  %7670 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7651, float %7669)  ; FMad(a,b,c)
  %7671 = fadd fast float %7670, %7656
  %7672 = fmul fast float %7642, %468
  %7673 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7647, float %7672)  ; FMad(a,b,c)
  %7674 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7652, float %7673)  ; FMad(a,b,c)
  %7675 = fadd fast float %7674, %7657
  %7676 = fdiv fast float %7663, %7675
  %7677 = fdiv fast float %7667, %7675
  %7678 = fdiv fast float %7671, %7675
  br label %7679

; <label>:7679                                    ; preds = %7637, %7578
  %7680 = phi float [ %7676, %7637 ], [ %7622, %7578 ]
  %7681 = phi float [ %7677, %7637 ], [ %7623, %7578 ]
  %7682 = phi float [ %7678, %7637 ], [ %7624, %7578 ]
  %7683 = phi float [ %7675, %7637 ], [ %7621, %7578 ]
  %7684 = phi i32 [ %7659, %7637 ], [ %7603, %7578 ]
  %7685 = fmul fast float %7681, 2.000000e+00
  %7686 = fadd fast float %7685, -1.000000e+00
  %7687 = call float @dx.op.unary.f32(i32 6, float %7686)  ; FAbs(value)
  %7688 = fmul fast float %7680, 2.000000e+00
  %7689 = fadd fast float %7688, -1.000000e+00
  %7690 = call float @dx.op.unary.f32(i32 6, float %7689)  ; FAbs(value)
  %7691 = call float @dx.op.binary.f32(i32 35, float %7690, float %7687)  ; FMax(a,b)
  %7692 = fcmp fast ogt float %7691, 1.000000e+00
  %7693 = fcmp fast olt float %7683, 0.000000e+00
  %7694 = or i1 %7693, %7692
  %7695 = fcmp fast olt float %7682, 0.000000e+00
  %7696 = or i1 %7695, %7694
  br i1 %7696, label %8384, label %7697

; <label>:7697                                    ; preds = %7679
  br label %7698

; <label>:7698                                    ; preds = %7698, %7697
  %7699 = phi float [ %7720, %7698 ], [ 0.000000e+00, %7697 ]
  %7700 = phi i32 [ %7721, %7698 ], [ 0, %7697 ]
  %7701 = add nuw nsw i32 %7700, 40
  %7702 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 %7701)  ; CBufferLoadLegacy(handle,regIndex)
  %7703 = extractvalue %dx.types.CBufRet.f32 %7702, 0
  %7704 = extractvalue %dx.types.CBufRet.f32 %7702, 1
  %7705 = fmul fast float %7703, %7601
  %7706 = fmul fast float %7704, %7601
  %7707 = call float @dx.op.dot2.f32(i32 54, float %7705, float %7706, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %7708 = fmul fast float %7706, %6155
  %7709 = fmul fast float %7705, %6156
  %7710 = fadd fast float %7707, %7680
  %7711 = fsub fast float %7681, %7709
  %7712 = fadd fast float %7711, %7708
  %7713 = uitofp i32 %7684 to float
  %7714 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %17, %dx.types.Handle %36, float %7710, float %7712, float %7713, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7715 = extractvalue %dx.types.ResRet.f32 %7714, 0
  %7716 = fsub fast float %7682, %7715
  %7717 = fdiv fast float %7716, %7605
  %7718 = call float @dx.op.unary.f32(i32 21, float %7717)  ; Exp(value)
  %7719 = call float @dx.op.unary.f32(i32 7, float %7718)  ; Saturate(value)
  %7720 = fadd fast float %7719, %7699
  %7721 = add nuw nsw i32 %7700, 1
  %7722 = icmp eq i32 %7721, 3
  br i1 %7722, label %7723, label %7698, !llvm.loop !111

; <label>:7723                                    ; preds = %7698
  %7724 = fmul fast float %7720, 0x3FD5555560000000
  br label %8384

; <label>:7725                                    ; preds = %7576
  %7726 = icmp eq i32 %7238, 4
  br i1 %7726, label %7727, label %7805

; <label>:7727                                    ; preds = %7725
  %7728 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7729 = extractvalue %dx.types.ResRet.f32 %7728, 0
  %7730 = extractvalue %dx.types.ResRet.f32 %7728, 1
  %7731 = extractvalue %dx.types.ResRet.f32 %7728, 2
  %7732 = extractvalue %dx.types.ResRet.f32 %7728, 3
  %7733 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7734 = extractvalue %dx.types.ResRet.f32 %7733, 0
  %7735 = extractvalue %dx.types.ResRet.f32 %7733, 1
  %7736 = extractvalue %dx.types.ResRet.f32 %7733, 2
  %7737 = extractvalue %dx.types.ResRet.f32 %7733, 3
  %7738 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7739 = extractvalue %dx.types.ResRet.f32 %7738, 0
  %7740 = extractvalue %dx.types.ResRet.f32 %7738, 1
  %7741 = extractvalue %dx.types.ResRet.f32 %7738, 2
  %7742 = extractvalue %dx.types.ResRet.f32 %7738, 3
  %7743 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7744 = extractvalue %dx.types.ResRet.f32 %7743, 0
  %7745 = extractvalue %dx.types.ResRet.f32 %7743, 1
  %7746 = extractvalue %dx.types.ResRet.f32 %7743, 2
  %7747 = extractvalue %dx.types.ResRet.f32 %7743, 3
  %7748 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7749 = extractvalue %dx.types.ResRet.f32 %7748, 0
  %7750 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7751 = extractvalue %dx.types.ResRet.i32 %7750, 0
  %7752 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7753 = extractvalue %dx.types.ResRet.f32 %7752, 0
  %7754 = fmul fast float %7729, %468
  %7755 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7734, float %7754)  ; FMad(a,b,c)
  %7756 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7739, float %7755)  ; FMad(a,b,c)
  %7757 = fadd fast float %7756, %7744
  %7758 = fmul fast float %7730, %468
  %7759 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7735, float %7758)  ; FMad(a,b,c)
  %7760 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7740, float %7759)  ; FMad(a,b,c)
  %7761 = fadd fast float %7760, %7745
  %7762 = fmul fast float %7731, %468
  %7763 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7736, float %7762)  ; FMad(a,b,c)
  %7764 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7741, float %7763)  ; FMad(a,b,c)
  %7765 = fadd fast float %7764, %7746
  %7766 = fmul fast float %7732, %468
  %7767 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7737, float %7766)  ; FMad(a,b,c)
  %7768 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7742, float %7767)  ; FMad(a,b,c)
  %7769 = fadd fast float %7768, %7747
  %7770 = fdiv fast float %7757, %7769
  %7771 = fdiv fast float %7761, %7769
  %7772 = fdiv fast float %7765, %7769
  %7773 = fmul fast float %7770, 2.000000e+00
  %7774 = fadd fast float %7773, -1.000000e+00
  %7775 = call float @dx.op.unary.f32(i32 6, float %7774)  ; FAbs(value)
  %7776 = fcmp fast ogt float %7775, 1.000000e+00
  br i1 %7776, label %8384, label %7777

; <label>:7777                                    ; preds = %7727
  %7778 = fmul fast float %7771, 2.000000e+00
  %7779 = fadd fast float %7778, -1.000000e+00
  %7780 = call float @dx.op.unary.f32(i32 6, float %7779)  ; FAbs(value)
  %7781 = fcmp fast ogt float %7780, 1.000000e+00
  %7782 = fcmp fast olt float %7769, 0.000000e+00
  %7783 = or i1 %7782, %7781
  %7784 = fcmp fast olt float %7772, 0.000000e+00
  %7785 = or i1 %7784, %7783
  br i1 %7785, label %8384, label %7786

; <label>:7786                                    ; preds = %7777
  %7787 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7788 = extractvalue %dx.types.CBufRet.f32 %7787, 0
  %7789 = extractvalue %dx.types.CBufRet.f32 %7787, 1
  %7790 = fmul fast float %7788, %7749
  %7791 = fmul fast float %7789, %7749
  %7792 = call float @dx.op.dot2.f32(i32 54, float %7790, float %7791, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %7793 = fmul fast float %7791, %6155
  %7794 = fmul fast float %7790, %6156
  %7795 = fadd fast float %7792, %7770
  %7796 = fsub fast float %7771, %7794
  %7797 = fadd fast float %7796, %7793
  %7798 = uitofp i32 %7751 to float
  %7799 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %18, %dx.types.Handle %36, float %7795, float %7797, float %7798, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7800 = extractvalue %dx.types.ResRet.f32 %7799, 0
  %7801 = fsub fast float %7772, %7800
  %7802 = fdiv fast float %7801, %7753
  %7803 = call float @dx.op.unary.f32(i32 21, float %7802)  ; Exp(value)
  %7804 = call float @dx.op.unary.f32(i32 7, float %7803)  ; Saturate(value)
  br label %8384

; <label>:7805                                    ; preds = %7725
  %7806 = icmp eq i32 %7238, 5
  br i1 %7806, label %7807, label %7899

; <label>:7807                                    ; preds = %7805
  %7808 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7809 = extractvalue %dx.types.ResRet.f32 %7808, 0
  %7810 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7811 = extractvalue %dx.types.ResRet.f32 %7810, 1
  %7812 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7813 = extractvalue %dx.types.ResRet.f32 %7812, 0
  %7814 = extractvalue %dx.types.ResRet.f32 %7812, 1
  %7815 = extractvalue %dx.types.ResRet.f32 %7812, 2
  %7816 = extractvalue %dx.types.ResRet.f32 %7812, 3
  %7817 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7818 = extractvalue %dx.types.ResRet.f32 %7817, 2
  %7819 = extractvalue %dx.types.ResRet.f32 %7817, 3
  %7820 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7821 = extractvalue %dx.types.ResRet.f32 %7820, 0
  %7822 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7823 = extractvalue %dx.types.ResRet.i32 %7822, 0
  %7824 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7825 = extractvalue %dx.types.ResRet.f32 %7824, 0
  %7826 = fsub fast float %468, %7153
  %7827 = fsub fast float %469, %7154
  %7828 = fsub fast float %470, %7155
  %7829 = call float @dx.op.unary.f32(i32 6, float %7828)  ; FAbs(value)
  %7830 = call float @dx.op.unary.f32(i32 6, float %7827)  ; FAbs(value)
  %7831 = call float @dx.op.unary.f32(i32 6, float %7826)  ; FAbs(value)
  %7832 = call float @dx.op.binary.f32(i32 35, float %7831, float %7830)  ; FMax(a,b)
  %7833 = call float @dx.op.binary.f32(i32 35, float %7832, float %7829)  ; FMax(a,b)
  %7834 = fcmp fast ult float %7829, %7831
  %7835 = fcmp fast ult float %7829, %7830
  %7836 = or i1 %7834, %7835
  br i1 %7836, label %7840, label %7837

; <label>:7837                                    ; preds = %7807
  %7838 = fcmp fast olt float %7828, 0.000000e+00
  %7839 = select i1 %7838, float 5.000000e+00, float 4.000000e+00
  br label %7848

; <label>:7840                                    ; preds = %7807
  %7841 = fcmp fast ult float %7830, %7831
  br i1 %7841, label %7845, label %7842

; <label>:7842                                    ; preds = %7840
  %7843 = fcmp fast olt float %7827, 0.000000e+00
  %7844 = select i1 %7843, float 3.000000e+00, float 2.000000e+00
  br label %7848

; <label>:7845                                    ; preds = %7840
  %7846 = fcmp fast olt float %7826, 0.000000e+00
  %7847 = select i1 %7846, float 1.000000e+00, float 0.000000e+00
  br label %7848

; <label>:7848                                    ; preds = %7845, %7842, %7837
  %7849 = phi float [ %7839, %7837 ], [ %7844, %7842 ], [ %7847, %7845 ]
  %7850 = fptosi float %7849 to i32
  %7851 = add nsw i32 %7850, %7823
  %7852 = ashr i32 %7850, 1
  %7853 = icmp eq i32 %7852, 0
  br i1 %7853, label %7858, label %7854

; <label>:7854                                    ; preds = %7848
  %7855 = icmp eq i32 %7852, 1
  %7856 = select i1 %7855, float %7826, float %7827
  %7857 = select i1 %7855, float %7828, float %7826
  br label %7858

; <label>:7858                                    ; preds = %7854, %7848
  %7859 = phi float [ %7856, %7854 ], [ %7828, %7848 ]
  %7860 = phi float [ %7857, %7854 ], [ %7827, %7848 ]
  %7861 = and i32 %7850, 1
  %7862 = icmp ne i32 %7861, 0
  %7863 = fsub fast float -0.000000e+00, %7833
  %7864 = fmul fast float %7815, %7863
  %7865 = fadd fast float %7864, %7818
  %7866 = fmul fast float %7816, %7863
  %7867 = fadd fast float %7866, %7819
  %7868 = fdiv fast float %7865, %7867
  %7869 = fcmp fast ogt float %7868, 1.000000e+00
  br i1 %7869, label %8384, label %7870, !dx.controlflow.hints !112

; <label>:7870                                    ; preds = %7858
  %7871 = select i1 %7862, float %7859, float %7860
  %7872 = fmul fast float %7871, %7811
  %7873 = fmul fast float %7814, %7863
  %7874 = fadd fast float %7872, %7873
  %7875 = select i1 %7862, float %7860, float %7859
  %7876 = fmul fast float %7875, %7809
  %7877 = fmul fast float %7813, %7863
  %7878 = fadd fast float %7876, %7877
  %7879 = fdiv fast float %7874, %7867
  %7880 = fdiv fast float %7878, %7867
  %7881 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7882 = extractvalue %dx.types.CBufRet.f32 %7881, 0
  %7883 = extractvalue %dx.types.CBufRet.f32 %7881, 1
  %7884 = fmul fast float %7882, %7821
  %7885 = fmul fast float %7883, %7821
  %7886 = call float @dx.op.dot2.f32(i32 54, float %7884, float %7885, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %7887 = fmul fast float %7885, %6155
  %7888 = fmul fast float %7884, %6156
  %7889 = fadd fast float %7886, %7880
  %7890 = fsub fast float %7879, %7888
  %7891 = fadd fast float %7890, %7887
  %7892 = uitofp i32 %7851 to float
  %7893 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %18, %dx.types.Handle %36, float %7889, float %7891, float %7892, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7894 = extractvalue %dx.types.ResRet.f32 %7893, 0
  %7895 = fsub fast float %7868, %7894
  %7896 = fdiv fast float %7895, %7825
  %7897 = call float @dx.op.unary.f32(i32 21, float %7896)  ; Exp(value)
  %7898 = call float @dx.op.unary.f32(i32 7, float %7897)  ; Saturate(value)
  br label %8384

; <label>:7899                                    ; preds = %7805
  %7900 = icmp eq i32 %7238, 7
  br i1 %7900, label %7901, label %8039

; <label>:7901                                    ; preds = %7899
  %7902 = add i32 %7169, 1
  %7903 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7902, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7904 = extractvalue %dx.types.ResRet.f32 %7903, 0
  %7905 = extractvalue %dx.types.ResRet.f32 %7903, 1
  %7906 = extractvalue %dx.types.ResRet.f32 %7903, 2
  %7907 = extractvalue %dx.types.ResRet.f32 %7903, 3
  %7908 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7902, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7909 = extractvalue %dx.types.ResRet.f32 %7908, 0
  %7910 = extractvalue %dx.types.ResRet.f32 %7908, 1
  %7911 = extractvalue %dx.types.ResRet.f32 %7908, 2
  %7912 = extractvalue %dx.types.ResRet.f32 %7908, 3
  %7913 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7902, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7914 = extractvalue %dx.types.ResRet.f32 %7913, 0
  %7915 = extractvalue %dx.types.ResRet.f32 %7913, 1
  %7916 = extractvalue %dx.types.ResRet.f32 %7913, 2
  %7917 = extractvalue %dx.types.ResRet.f32 %7913, 3
  %7918 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7902, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7919 = extractvalue %dx.types.ResRet.f32 %7918, 0
  %7920 = extractvalue %dx.types.ResRet.f32 %7918, 1
  %7921 = extractvalue %dx.types.ResRet.f32 %7918, 2
  %7922 = extractvalue %dx.types.ResRet.f32 %7918, 3
  %7923 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7902, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7924 = extractvalue %dx.types.ResRet.f32 %7923, 0
  %7925 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7902, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7926 = extractvalue %dx.types.ResRet.i32 %7925, 0
  %7927 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7902, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7928 = extractvalue %dx.types.ResRet.f32 %7927, 0
  %7929 = fmul fast float %7904, %468
  %7930 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7909, float %7929)  ; FMad(a,b,c)
  %7931 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7914, float %7930)  ; FMad(a,b,c)
  %7932 = fadd fast float %7931, %7919
  %7933 = fmul fast float %7905, %468
  %7934 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7910, float %7933)  ; FMad(a,b,c)
  %7935 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7915, float %7934)  ; FMad(a,b,c)
  %7936 = fadd fast float %7935, %7920
  %7937 = fmul fast float %7906, %468
  %7938 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7911, float %7937)  ; FMad(a,b,c)
  %7939 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7916, float %7938)  ; FMad(a,b,c)
  %7940 = fadd fast float %7939, %7921
  %7941 = fmul fast float %7907, %468
  %7942 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7912, float %7941)  ; FMad(a,b,c)
  %7943 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7917, float %7942)  ; FMad(a,b,c)
  %7944 = fadd fast float %7943, %7922
  %7945 = fdiv fast float %7932, %7944
  %7946 = fdiv fast float %7936, %7944
  %7947 = fdiv fast float %7940, %7944
  %7948 = fmul fast float %7946, 2.000000e+00
  %7949 = fadd fast float %7948, -1.000000e+00
  %7950 = call float @dx.op.unary.f32(i32 6, float %7949)  ; FAbs(value)
  %7951 = fmul fast float %7945, 2.000000e+00
  %7952 = fadd fast float %7951, -1.000000e+00
  %7953 = call float @dx.op.unary.f32(i32 6, float %7952)  ; FAbs(value)
  %7954 = call float @dx.op.binary.f32(i32 35, float %7953, float %7950)  ; FMax(a,b)
  %7955 = fmul fast float %6156, %6155
  %7956 = call float @dx.op.unary.f32(i32 6, float %7955)  ; FAbs(value)
  %7957 = fmul fast float %7956, 0x3FC99999A0000000
  %7958 = fsub fast float 1.000000e+00, %7957
  %7959 = fcmp fast ogt float %7954, %7958
  br i1 %7959, label %7960, label %8002

; <label>:7960                                    ; preds = %7901
  %7961 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7962 = extractvalue %dx.types.ResRet.f32 %7961, 0
  %7963 = extractvalue %dx.types.ResRet.f32 %7961, 1
  %7964 = extractvalue %dx.types.ResRet.f32 %7961, 2
  %7965 = extractvalue %dx.types.ResRet.f32 %7961, 3
  %7966 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7967 = extractvalue %dx.types.ResRet.f32 %7966, 0
  %7968 = extractvalue %dx.types.ResRet.f32 %7966, 1
  %7969 = extractvalue %dx.types.ResRet.f32 %7966, 2
  %7970 = extractvalue %dx.types.ResRet.f32 %7966, 3
  %7971 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7972 = extractvalue %dx.types.ResRet.f32 %7971, 0
  %7973 = extractvalue %dx.types.ResRet.f32 %7971, 1
  %7974 = extractvalue %dx.types.ResRet.f32 %7971, 2
  %7975 = extractvalue %dx.types.ResRet.f32 %7971, 3
  %7976 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7977 = extractvalue %dx.types.ResRet.f32 %7976, 0
  %7978 = extractvalue %dx.types.ResRet.f32 %7976, 1
  %7979 = extractvalue %dx.types.ResRet.f32 %7976, 2
  %7980 = extractvalue %dx.types.ResRet.f32 %7976, 3
  %7981 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7982 = extractvalue %dx.types.ResRet.i32 %7981, 0
  %7983 = fmul fast float %7962, %468
  %7984 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7967, float %7983)  ; FMad(a,b,c)
  %7985 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7972, float %7984)  ; FMad(a,b,c)
  %7986 = fadd fast float %7985, %7977
  %7987 = fmul fast float %7963, %468
  %7988 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7968, float %7987)  ; FMad(a,b,c)
  %7989 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7973, float %7988)  ; FMad(a,b,c)
  %7990 = fadd fast float %7989, %7978
  %7991 = fmul fast float %7964, %468
  %7992 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7969, float %7991)  ; FMad(a,b,c)
  %7993 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7974, float %7992)  ; FMad(a,b,c)
  %7994 = fadd fast float %7993, %7979
  %7995 = fmul fast float %7965, %468
  %7996 = call float @dx.op.tertiary.f32(i32 46, float %469, float %7970, float %7995)  ; FMad(a,b,c)
  %7997 = call float @dx.op.tertiary.f32(i32 46, float %470, float %7975, float %7996)  ; FMad(a,b,c)
  %7998 = fadd fast float %7997, %7980
  %7999 = fdiv fast float %7986, %7998
  %8000 = fdiv fast float %7990, %7998
  %8001 = fdiv fast float %7994, %7998
  br label %8002

; <label>:8002                                    ; preds = %7960, %7901
  %8003 = phi float [ %7999, %7960 ], [ %7945, %7901 ]
  %8004 = phi float [ %8000, %7960 ], [ %7946, %7901 ]
  %8005 = phi float [ %8001, %7960 ], [ %7947, %7901 ]
  %8006 = phi float [ %7998, %7960 ], [ %7944, %7901 ]
  %8007 = phi i32 [ %7982, %7960 ], [ %7926, %7901 ]
  %8008 = fmul fast float %8004, 2.000000e+00
  %8009 = fadd fast float %8008, -1.000000e+00
  %8010 = call float @dx.op.unary.f32(i32 6, float %8009)  ; FAbs(value)
  %8011 = fmul fast float %8003, 2.000000e+00
  %8012 = fadd fast float %8011, -1.000000e+00
  %8013 = call float @dx.op.unary.f32(i32 6, float %8012)  ; FAbs(value)
  %8014 = call float @dx.op.binary.f32(i32 35, float %8013, float %8010)  ; FMax(a,b)
  %8015 = fcmp fast ogt float %8014, 1.000000e+00
  %8016 = fcmp fast olt float %8006, 0.000000e+00
  %8017 = or i1 %8016, %8015
  %8018 = fcmp fast olt float %8005, 0.000000e+00
  %8019 = or i1 %8018, %8017
  br i1 %8019, label %8384, label %8020

; <label>:8020                                    ; preds = %8002
  %8021 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8022 = extractvalue %dx.types.CBufRet.f32 %8021, 0
  %8023 = extractvalue %dx.types.CBufRet.f32 %8021, 1
  %8024 = fmul fast float %8022, %7924
  %8025 = fmul fast float %8023, %7924
  %8026 = call float @dx.op.dot2.f32(i32 54, float %8024, float %8025, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %8027 = fmul fast float %8025, %6155
  %8028 = fmul fast float %8024, %6156
  %8029 = fadd fast float %8026, %8003
  %8030 = fsub fast float %8004, %8028
  %8031 = fadd fast float %8030, %8027
  %8032 = uitofp i32 %8007 to float
  %8033 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %18, %dx.types.Handle %36, float %8029, float %8031, float %8032, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8034 = extractvalue %dx.types.ResRet.f32 %8033, 0
  %8035 = fsub fast float %8005, %8034
  %8036 = fdiv fast float %8035, %7928
  %8037 = call float @dx.op.unary.f32(i32 21, float %8036)  ; Exp(value)
  %8038 = call float @dx.op.unary.f32(i32 7, float %8037)  ; Saturate(value)
  br label %8384

; <label>:8039                                    ; preds = %7899
  %8040 = icmp eq i32 %7238, 16
  br i1 %8040, label %8041, label %8181

; <label>:8041                                    ; preds = %8039
  %8042 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8043 = extractvalue %dx.types.ResRet.f32 %8042, 0
  %8044 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8045 = extractvalue %dx.types.ResRet.f32 %8044, 1
  %8046 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8047 = extractvalue %dx.types.ResRet.f32 %8046, 0
  %8048 = extractvalue %dx.types.ResRet.f32 %8046, 1
  %8049 = extractvalue %dx.types.ResRet.f32 %8046, 2
  %8050 = extractvalue %dx.types.ResRet.f32 %8046, 3
  %8051 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8052 = extractvalue %dx.types.ResRet.f32 %8051, 2
  %8053 = extractvalue %dx.types.ResRet.f32 %8051, 3
  %8054 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8055 = extractvalue %dx.types.ResRet.f32 %8054, 0
  %8056 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8057 = extractvalue %dx.types.ResRet.i32 %8056, 0
  %8058 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8059 = extractvalue %dx.types.ResRet.f32 %8058, 0
  %8060 = fsub fast float %468, %7153
  %8061 = fsub fast float %469, %7154
  %8062 = fsub fast float %470, %7155
  %8063 = call float @dx.op.unary.f32(i32 6, float %8062)  ; FAbs(value)
  %8064 = call float @dx.op.unary.f32(i32 6, float %8061)  ; FAbs(value)
  %8065 = call float @dx.op.unary.f32(i32 6, float %8060)  ; FAbs(value)
  %8066 = call float @dx.op.binary.f32(i32 35, float %8065, float %8064)  ; FMax(a,b)
  %8067 = call float @dx.op.binary.f32(i32 35, float %8066, float %8063)  ; FMax(a,b)
  %8068 = fcmp fast ult float %8063, %8065
  %8069 = fcmp fast ult float %8063, %8064
  %8070 = or i1 %8068, %8069
  br i1 %8070, label %8074, label %8071

; <label>:8071                                    ; preds = %8041
  %8072 = fcmp fast olt float %8062, 0.000000e+00
  %8073 = select i1 %8072, float 5.000000e+00, float 4.000000e+00
  br label %8082

; <label>:8074                                    ; preds = %8041
  %8075 = fcmp fast ult float %8064, %8065
  br i1 %8075, label %8079, label %8076

; <label>:8076                                    ; preds = %8074
  %8077 = fcmp fast olt float %8061, 0.000000e+00
  %8078 = select i1 %8077, float 3.000000e+00, float 2.000000e+00
  br label %8082

; <label>:8079                                    ; preds = %8074
  %8080 = fcmp fast olt float %8060, 0.000000e+00
  %8081 = select i1 %8080, float 1.000000e+00, float 0.000000e+00
  br label %8082

; <label>:8082                                    ; preds = %8079, %8076, %8071
  %8083 = phi float [ %8073, %8071 ], [ %8078, %8076 ], [ %8081, %8079 ]
  %8084 = fptosi float %8083 to i32
  %8085 = add nsw i32 %8084, %8057
  %8086 = ashr i32 %8084, 1
  %8087 = icmp eq i32 %8086, 0
  br i1 %8087, label %8092, label %8088

; <label>:8088                                    ; preds = %8082
  %8089 = icmp eq i32 %8086, 1
  %8090 = select i1 %8089, float %8060, float %8061
  %8091 = select i1 %8089, float %8062, float %8060
  br label %8092

; <label>:8092                                    ; preds = %8088, %8082
  %8093 = phi float [ %8090, %8088 ], [ %8062, %8082 ]
  %8094 = phi float [ %8091, %8088 ], [ %8061, %8082 ]
  %8095 = and i32 %8084, 1
  %8096 = icmp ne i32 %8095, 0
  %8097 = fsub fast float -0.000000e+00, %8067
  %8098 = fmul fast float %8049, %8097
  %8099 = fadd fast float %8098, %8052
  %8100 = fmul fast float %8050, %8097
  %8101 = fadd fast float %8100, %8053
  %8102 = fdiv fast float %8099, %8101
  %8103 = fcmp fast ogt float %8102, 1.000000e+00
  br i1 %8103, label %8133, label %8104, !dx.controlflow.hints !112

; <label>:8104                                    ; preds = %8092
  %8105 = select i1 %8096, float %8093, float %8094
  %8106 = fmul fast float %8105, %8045
  %8107 = fmul fast float %8048, %8097
  %8108 = fadd fast float %8106, %8107
  %8109 = select i1 %8096, float %8094, float %8093
  %8110 = fmul fast float %8109, %8043
  %8111 = fmul fast float %8047, %8097
  %8112 = fadd fast float %8110, %8111
  %8113 = fdiv fast float %8108, %8101
  %8114 = fdiv fast float %8112, %8101
  %8115 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8116 = extractvalue %dx.types.CBufRet.f32 %8115, 0
  %8117 = extractvalue %dx.types.CBufRet.f32 %8115, 1
  %8118 = fmul fast float %8116, %8055
  %8119 = fmul fast float %8117, %8055
  %8120 = call float @dx.op.dot2.f32(i32 54, float %8118, float %8119, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %8121 = fmul fast float %8119, %6155
  %8122 = fmul fast float %8118, %6156
  %8123 = fadd fast float %8120, %8114
  %8124 = fsub fast float %8113, %8122
  %8125 = fadd fast float %8124, %8121
  %8126 = uitofp i32 %8085 to float
  %8127 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %18, %dx.types.Handle %36, float %8123, float %8125, float %8126, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8128 = extractvalue %dx.types.ResRet.f32 %8127, 0
  %8129 = fsub fast float %8102, %8128
  %8130 = fdiv fast float %8129, %8059
  %8131 = call float @dx.op.unary.f32(i32 21, float %8130)  ; Exp(value)
  %8132 = call float @dx.op.unary.f32(i32 7, float %8131)  ; Saturate(value)
  br label %8133

; <label>:8133                                    ; preds = %8104, %8092
  %8134 = phi float [ %8132, %8104 ], [ 1.000000e+00, %8092 ]
  %8135 = icmp eq i32 %7171, -1
  br i1 %8135, label %8384, label %8136

; <label>:8136                                    ; preds = %8133
  %8137 = fmul fast float %7159, %7159
  %8138 = fmul fast float %7160, %7160
  %8139 = fmul fast float %7161, %7161
  %8140 = fsub fast float 1.000000e+00, %8138
  %8141 = fsub fast float %8140, %8137
  %8142 = fsub fast float %8141, %8139
  %8143 = call float @dx.op.unary.f32(i32 7, float %8142)  ; Saturate(value)
  %8144 = call float @dx.op.unary.f32(i32 24, float %8143)  ; Sqrt(value)
  %8145 = fmul fast float %7160, %8062
  %8146 = fmul fast float %7161, %8061
  %8147 = fsub fast float %8145, %8146
  %8148 = fmul fast float %7161, %8060
  %8149 = fmul fast float %7159, %8062
  %8150 = fsub fast float %8148, %8149
  %8151 = fmul fast float %7159, %8061
  %8152 = fmul fast float %7160, %8060
  %8153 = fsub fast float %8151, %8152
  %8154 = fmul fast float %8147, 2.000000e+00
  %8155 = fmul fast float %8150, 2.000000e+00
  %8156 = fmul fast float %8153, 2.000000e+00
  %8157 = fmul fast float %8144, %8154
  %8158 = fmul fast float %8144, %8155
  %8159 = fmul fast float %8144, %8156
  %8160 = fmul fast float %8156, %7160
  %8161 = fmul fast float %8155, %7161
  %8162 = fmul fast float %8154, %7161
  %8163 = fmul fast float %8156, %7159
  %8164 = fmul fast float %8155, %7159
  %8165 = fmul fast float %8154, %7160
  %8166 = fsub fast float %8060, %8161
  %8167 = fadd fast float %8166, %8160
  %8168 = fadd fast float %8167, %8157
  %8169 = fsub fast float %8061, %8163
  %8170 = fadd fast float %8169, %8162
  %8171 = fadd fast float %8170, %8158
  %8172 = fsub fast float %8062, %8165
  %8173 = fadd fast float %8172, %8164
  %8174 = fadd fast float %8173, %8159
  %8175 = add i32 %7171, 0
  %8176 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 9, i32 %8175, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %8177 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8176, %dx.types.Handle %32, float %8168, float %8171, float %8174, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8178 = extractvalue %dx.types.ResRet.f32 %8177, 0
  %8179 = extractvalue %dx.types.ResRet.f32 %8177, 1
  %8180 = extractvalue %dx.types.ResRet.f32 %8177, 2
  br label %8384

; <label>:8181                                    ; preds = %8039
  %8182 = icmp eq i32 %7238, 12
  br i1 %8182, label %8183, label %8233

; <label>:8183                                    ; preds = %8181
  %8184 = icmp eq i32 %7171, -1
  br i1 %8184, label %8384, label %8185

; <label>:8185                                    ; preds = %8183
  %8186 = fmul fast float %7159, %7159
  %8187 = fmul fast float %7160, %7160
  %8188 = fmul fast float %7161, %7161
  %8189 = fsub fast float 1.000000e+00, %8187
  %8190 = fsub fast float %8189, %8186
  %8191 = fsub fast float %8190, %8188
  %8192 = call float @dx.op.unary.f32(i32 7, float %8191)  ; Saturate(value)
  %8193 = call float @dx.op.unary.f32(i32 24, float %8192)  ; Sqrt(value)
  %8194 = fsub fast float %468, %7153
  %8195 = fsub fast float %469, %7154
  %8196 = fsub fast float %470, %7155
  %8197 = fmul fast float %7160, %8196
  %8198 = fmul fast float %7161, %8195
  %8199 = fsub fast float %8197, %8198
  %8200 = fmul fast float %7161, %8194
  %8201 = fmul fast float %7159, %8196
  %8202 = fsub fast float %8200, %8201
  %8203 = fmul fast float %7159, %8195
  %8204 = fmul fast float %7160, %8194
  %8205 = fsub fast float %8203, %8204
  %8206 = fmul fast float %8199, 2.000000e+00
  %8207 = fmul fast float %8202, 2.000000e+00
  %8208 = fmul fast float %8205, 2.000000e+00
  %8209 = fmul fast float %8193, %8206
  %8210 = fmul fast float %8193, %8207
  %8211 = fmul fast float %8193, %8208
  %8212 = fmul fast float %8208, %7160
  %8213 = fmul fast float %8207, %7161
  %8214 = fmul fast float %8206, %7161
  %8215 = fmul fast float %8208, %7159
  %8216 = fmul fast float %8207, %7159
  %8217 = fmul fast float %8206, %7160
  %8218 = fsub fast float %8194, %8213
  %8219 = fadd fast float %8218, %8212
  %8220 = fadd fast float %8219, %8209
  %8221 = fsub fast float %8195, %8215
  %8222 = fadd fast float %8221, %8214
  %8223 = fadd fast float %8222, %8210
  %8224 = fsub fast float %8196, %8217
  %8225 = fadd fast float %8224, %8216
  %8226 = fadd fast float %8225, %8211
  %8227 = add i32 %7171, 0
  %8228 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 9, i32 %8227, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %8229 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8228, %dx.types.Handle %32, float %8220, float %8223, float %8226, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8230 = extractvalue %dx.types.ResRet.f32 %8229, 0
  %8231 = extractvalue %dx.types.ResRet.f32 %8229, 1
  %8232 = extractvalue %dx.types.ResRet.f32 %8229, 2
  br label %8384

; <label>:8233                                    ; preds = %8181
  %8234 = icmp eq i32 %7238, 13
  br i1 %8234, label %8235, label %8384

; <label>:8235                                    ; preds = %8233
  %8236 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8237 = extractvalue %dx.types.ResRet.f32 %8236, 0
  %8238 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8239 = extractvalue %dx.types.ResRet.f32 %8238, 1
  %8240 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8241 = extractvalue %dx.types.ResRet.f32 %8240, 0
  %8242 = extractvalue %dx.types.ResRet.f32 %8240, 1
  %8243 = extractvalue %dx.types.ResRet.f32 %8240, 2
  %8244 = extractvalue %dx.types.ResRet.f32 %8240, 3
  %8245 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8246 = extractvalue %dx.types.ResRet.f32 %8245, 2
  %8247 = extractvalue %dx.types.ResRet.f32 %8245, 3
  %8248 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8249 = extractvalue %dx.types.ResRet.f32 %8248, 0
  %8250 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %22, i32 %7169, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8251 = extractvalue %dx.types.ResRet.i32 %8250, 0
  %8252 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %22, i32 %7169, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8253 = extractvalue %dx.types.ResRet.f32 %8252, 0
  %8254 = fsub fast float %468, %7153
  %8255 = fsub fast float %469, %7154
  %8256 = fsub fast float %470, %7155
  %8257 = call float @dx.op.unary.f32(i32 6, float %8256)  ; FAbs(value)
  %8258 = call float @dx.op.unary.f32(i32 6, float %8255)  ; FAbs(value)
  %8259 = call float @dx.op.unary.f32(i32 6, float %8254)  ; FAbs(value)
  %8260 = call float @dx.op.binary.f32(i32 35, float %8259, float %8258)  ; FMax(a,b)
  %8261 = call float @dx.op.binary.f32(i32 35, float %8260, float %8257)  ; FMax(a,b)
  %8262 = fcmp fast ult float %8257, %8259
  %8263 = fcmp fast ult float %8257, %8258
  %8264 = or i1 %8262, %8263
  br i1 %8264, label %8268, label %8265

; <label>:8265                                    ; preds = %8235
  %8266 = fcmp fast olt float %8256, 0.000000e+00
  %8267 = select i1 %8266, float 5.000000e+00, float 4.000000e+00
  br label %8276

; <label>:8268                                    ; preds = %8235
  %8269 = fcmp fast ult float %8258, %8259
  br i1 %8269, label %8273, label %8270

; <label>:8270                                    ; preds = %8268
  %8271 = fcmp fast olt float %8255, 0.000000e+00
  %8272 = select i1 %8271, float 3.000000e+00, float 2.000000e+00
  br label %8276

; <label>:8273                                    ; preds = %8268
  %8274 = fcmp fast olt float %8254, 0.000000e+00
  %8275 = select i1 %8274, float 1.000000e+00, float 0.000000e+00
  br label %8276

; <label>:8276                                    ; preds = %8273, %8270, %8265
  %8277 = phi float [ %8267, %8265 ], [ %8272, %8270 ], [ %8275, %8273 ]
  %8278 = fptosi float %8277 to i32
  %8279 = add nsw i32 %8278, %8251
  %8280 = ashr i32 %8278, 1
  %8281 = icmp eq i32 %8280, 0
  br i1 %8281, label %8286, label %8282

; <label>:8282                                    ; preds = %8276
  %8283 = icmp eq i32 %8280, 1
  %8284 = select i1 %8283, float %8254, float %8255
  %8285 = select i1 %8283, float %8256, float %8254
  br label %8286

; <label>:8286                                    ; preds = %8282, %8276
  %8287 = phi float [ %8284, %8282 ], [ %8256, %8276 ]
  %8288 = phi float [ %8285, %8282 ], [ %8255, %8276 ]
  %8289 = and i32 %8278, 1
  %8290 = icmp ne i32 %8289, 0
  %8291 = select i1 %8290, float %8288, float %8287
  %8292 = select i1 %8290, float %8287, float %8288
  %8293 = fsub fast float -0.000000e+00, %8261
  %8294 = fmul fast float %8291, %8237
  %8295 = fmul fast float %8241, %8293
  %8296 = fadd fast float %8294, %8295
  %8297 = fmul fast float %8292, %8239
  %8298 = fmul fast float %8242, %8293
  %8299 = fadd fast float %8297, %8298
  %8300 = fmul fast float %8243, %8293
  %8301 = fadd fast float %8300, %8246
  %8302 = fmul fast float %8244, %8293
  %8303 = fadd fast float %8302, %8247
  %8304 = fdiv fast float %8296, %8303
  %8305 = fdiv fast float %8299, %8303
  %8306 = fdiv fast float %8301, %8303
  %8307 = fcmp fast ogt float %8306, 1.000000e+00
  br i1 %8307, label %8336, label %8308, !dx.controlflow.hints !109

; <label>:8308                                    ; preds = %8286
  br label %8309

; <label>:8309                                    ; preds = %8309, %8308
  %8310 = phi float [ %8331, %8309 ], [ 0.000000e+00, %8308 ]
  %8311 = phi i32 [ %8332, %8309 ], [ 0, %8308 ]
  %8312 = add nuw nsw i32 %8311, 40
  %8313 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 %8312)  ; CBufferLoadLegacy(handle,regIndex)
  %8314 = extractvalue %dx.types.CBufRet.f32 %8313, 0
  %8315 = extractvalue %dx.types.CBufRet.f32 %8313, 1
  %8316 = fmul fast float %8314, %8249
  %8317 = fmul fast float %8315, %8249
  %8318 = call float @dx.op.dot2.f32(i32 54, float %8316, float %8317, float %6155, float %6156)  ; Dot2(ax,ay,bx,by)
  %8319 = fmul fast float %8317, %6155
  %8320 = fmul fast float %8316, %6156
  %8321 = fadd fast float %8318, %8304
  %8322 = fsub fast float %8305, %8320
  %8323 = fadd fast float %8322, %8319
  %8324 = uitofp i32 %8279 to float
  %8325 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %17, %dx.types.Handle %36, float %8321, float %8323, float %8324, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8326 = extractvalue %dx.types.ResRet.f32 %8325, 0
  %8327 = fsub fast float %8306, %8326
  %8328 = fdiv fast float %8327, %8253
  %8329 = call float @dx.op.unary.f32(i32 21, float %8328)  ; Exp(value)
  %8330 = call float @dx.op.unary.f32(i32 7, float %8329)  ; Saturate(value)
  %8331 = fadd fast float %8330, %8310
  %8332 = add nuw nsw i32 %8311, 1
  %8333 = icmp eq i32 %8332, 3
  br i1 %8333, label %8334, label %8309, !llvm.loop !110

; <label>:8334                                    ; preds = %8309
  %8335 = fmul fast float %8331, 0x3FD5555560000000
  br label %8336

; <label>:8336                                    ; preds = %8334, %8286
  %8337 = phi float [ %8335, %8334 ], [ 1.000000e+00, %8286 ]
  %8338 = icmp eq i32 %7171, -1
  br i1 %8338, label %8384, label %8339

; <label>:8339                                    ; preds = %8336
  %8340 = fmul fast float %7159, %7159
  %8341 = fmul fast float %7160, %7160
  %8342 = fmul fast float %7161, %7161
  %8343 = fsub fast float 1.000000e+00, %8341
  %8344 = fsub fast float %8343, %8340
  %8345 = fsub fast float %8344, %8342
  %8346 = call float @dx.op.unary.f32(i32 7, float %8345)  ; Saturate(value)
  %8347 = call float @dx.op.unary.f32(i32 24, float %8346)  ; Sqrt(value)
  %8348 = fmul fast float %7160, %8256
  %8349 = fmul fast float %7161, %8255
  %8350 = fsub fast float %8348, %8349
  %8351 = fmul fast float %7161, %8254
  %8352 = fmul fast float %7159, %8256
  %8353 = fsub fast float %8351, %8352
  %8354 = fmul fast float %7159, %8255
  %8355 = fmul fast float %7160, %8254
  %8356 = fsub fast float %8354, %8355
  %8357 = fmul fast float %8350, 2.000000e+00
  %8358 = fmul fast float %8353, 2.000000e+00
  %8359 = fmul fast float %8356, 2.000000e+00
  %8360 = fmul fast float %8347, %8357
  %8361 = fmul fast float %8347, %8358
  %8362 = fmul fast float %8347, %8359
  %8363 = fmul fast float %8359, %7160
  %8364 = fmul fast float %8358, %7161
  %8365 = fmul fast float %8357, %7161
  %8366 = fmul fast float %8359, %7159
  %8367 = fmul fast float %8358, %7159
  %8368 = fmul fast float %8357, %7160
  %8369 = fsub fast float %8254, %8364
  %8370 = fadd fast float %8369, %8363
  %8371 = fadd fast float %8370, %8360
  %8372 = fsub fast float %8255, %8366
  %8373 = fadd fast float %8372, %8365
  %8374 = fadd fast float %8373, %8361
  %8375 = fsub fast float %8256, %8368
  %8376 = fadd fast float %8375, %8367
  %8377 = fadd fast float %8376, %8362
  %8378 = add i32 %7171, 0
  %8379 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 9, i32 %8378, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %8380 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8379, %dx.types.Handle %32, float %8371, float %8374, float %8377, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8381 = extractvalue %dx.types.ResRet.f32 %8380, 0
  %8382 = extractvalue %dx.types.ResRet.f32 %8380, 1
  %8383 = extractvalue %dx.types.ResRet.f32 %8380, 2
  br label %8384

; <label>:8384                                    ; preds = %8339, %8336, %8233, %8185, %8183, %8136, %8133, %8020, %8002, %7870, %7858, %7786, %7777, %7727, %7723, %7679, %7574, %7526, %7471, %7436, %7386
  %8385 = phi float [ 1.000000e+00, %8233 ], [ 1.000000e+00, %7386 ], [ 1.000000e+00, %7436 ], [ 1.000000e+00, %7471 ], [ 1.000000e+00, %7526 ], [ 1.000000e+00, %7574 ], [ 1.000000e+00, %7679 ], [ 1.000000e+00, %7723 ], [ 1.000000e+00, %7727 ], [ 1.000000e+00, %7777 ], [ 1.000000e+00, %7786 ], [ 1.000000e+00, %7858 ], [ 1.000000e+00, %7870 ], [ 1.000000e+00, %8002 ], [ 1.000000e+00, %8020 ], [ %8178, %8136 ], [ 1.000000e+00, %8133 ], [ %8230, %8185 ], [ 1.000000e+00, %8183 ], [ %8381, %8339 ], [ 1.000000e+00, %8336 ]
  %8386 = phi float [ 1.000000e+00, %8233 ], [ 1.000000e+00, %7386 ], [ 1.000000e+00, %7436 ], [ 1.000000e+00, %7471 ], [ 1.000000e+00, %7526 ], [ 1.000000e+00, %7574 ], [ 1.000000e+00, %7679 ], [ 1.000000e+00, %7723 ], [ 1.000000e+00, %7727 ], [ 1.000000e+00, %7777 ], [ 1.000000e+00, %7786 ], [ 1.000000e+00, %7858 ], [ 1.000000e+00, %7870 ], [ 1.000000e+00, %8002 ], [ 1.000000e+00, %8020 ], [ %8179, %8136 ], [ 1.000000e+00, %8133 ], [ %8231, %8185 ], [ 1.000000e+00, %8183 ], [ %8382, %8339 ], [ 1.000000e+00, %8336 ]
  %8387 = phi float [ 1.000000e+00, %8233 ], [ 1.000000e+00, %7386 ], [ 1.000000e+00, %7436 ], [ 1.000000e+00, %7471 ], [ 1.000000e+00, %7526 ], [ 1.000000e+00, %7574 ], [ 1.000000e+00, %7679 ], [ 1.000000e+00, %7723 ], [ 1.000000e+00, %7727 ], [ 1.000000e+00, %7777 ], [ 1.000000e+00, %7786 ], [ 1.000000e+00, %7858 ], [ 1.000000e+00, %7870 ], [ 1.000000e+00, %8002 ], [ 1.000000e+00, %8020 ], [ %8180, %8136 ], [ 1.000000e+00, %8133 ], [ %8232, %8185 ], [ 1.000000e+00, %8183 ], [ %8383, %8339 ], [ 1.000000e+00, %8336 ]
  %8388 = phi float [ 1.000000e+00, %8233 ], [ 1.000000e+00, %7386 ], [ 1.000000e+00, %7436 ], [ %7472, %7471 ], [ 1.000000e+00, %7526 ], [ %7575, %7574 ], [ 1.000000e+00, %7679 ], [ %7724, %7723 ], [ 1.000000e+00, %7727 ], [ 1.000000e+00, %7777 ], [ %7804, %7786 ], [ 1.000000e+00, %7858 ], [ %7898, %7870 ], [ 1.000000e+00, %8002 ], [ %8038, %8020 ], [ %8134, %8136 ], [ %8134, %8133 ], [ 1.000000e+00, %8185 ], [ 1.000000e+00, %8183 ], [ %8337, %8339 ], [ %8337, %8336 ]
  %8389 = icmp eq i32 %7238, 12
  br i1 %8389, label %8390, label %8397

; <label>:8390                                    ; preds = %8384
  %8391 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7174)  ; LegacyF16ToF32(value)
  %8392 = fadd fast float %8391, %5863
  %8393 = call float @dx.op.unary.f32(i32 7, float %8392)  ; Saturate(value)
  %8394 = fmul fast float %8393, %7165
  %8395 = fmul fast float %8393, %7166
  %8396 = fmul fast float %8393, %7167
  br label %8397

; <label>:8397                                    ; preds = %8390, %8384
  %8398 = phi float [ %7165, %8384 ], [ %8394, %8390 ]
  %8399 = phi float [ %7166, %8384 ], [ %8395, %8390 ]
  %8400 = phi float [ %7167, %8384 ], [ %8396, %8390 ]
  %8401 = fmul fast float %8388, %8385
  %8402 = fmul fast float %8401, %8398
  %8403 = fmul fast float %8388, %8386
  %8404 = fmul fast float %8403, %8399
  %8405 = fmul fast float %8388, %8387
  %8406 = fmul fast float %8405, %8400
  br label %8414

; <label>:8407                                    ; preds = %7377
  %8408 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7174)  ; LegacyF16ToF32(value)
  %8409 = fadd fast float %8408, %5863
  %8410 = call float @dx.op.unary.f32(i32 7, float %8409)  ; Saturate(value)
  %8411 = fmul fast float %8410, %7165
  %8412 = fmul fast float %8410, %7166
  %8413 = fmul fast float %8410, %7167
  br label %8414

; <label>:8414                                    ; preds = %8407, %8397
  %8415 = phi float [ %8402, %8397 ], [ %8411, %8407 ]
  %8416 = phi float [ %8404, %8397 ], [ %8412, %8407 ]
  %8417 = phi float [ %8406, %8397 ], [ %8413, %8407 ]
  %8418 = fcmp fast ugt float %7378, 0.000000e+00
  br i1 %8418, label %8419, label %7183

; <label>:8419                                    ; preds = %8414
  %8420 = fmul fast float %7379, %6326
  %8421 = fmul fast float %7379, %6328
  %8422 = fmul fast float %7379, %6330
  %8423 = fadd fast float %8420, %7378
  %8424 = fadd fast float %8421, %7378
  %8425 = fadd fast float %8422, %7378
  %8426 = fmul fast float %7380, %6319
  %8427 = fmul fast float %7380, %6320
  %8428 = fmul fast float %7380, %6321
  %8429 = fadd fast float %8423, %8426
  %8430 = fadd fast float %8424, %8427
  %8431 = fadd fast float %8425, %8428
  %8432 = fmul fast float %8415, %8429
  %8433 = fmul fast float %8416, %8430
  %8434 = fmul fast float %8417, %8431
  %8435 = fadd fast float %8432, %7139
  %8436 = fadd fast float %8433, %7140
  %8437 = fadd fast float %8434, %7141
  %8438 = fmul fast float %7381, %6309
  %8439 = fmul fast float %7381, %6310
  %8440 = fmul fast float %7381, %6311
  %8441 = fsub fast float 1.000000e+00, %6309
  %8442 = fsub fast float 1.000000e+00, %6310
  %8443 = fsub fast float 1.000000e+00, %6311
  %8444 = fmul fast float %7382, %8441
  %8445 = fmul fast float %7382, %8442
  %8446 = fmul fast float %7382, %8443
  %8447 = fadd fast float %8444, %8438
  %8448 = fadd fast float %8445, %8439
  %8449 = fadd fast float %8446, %8440
  %8450 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %46, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %8451 = extractvalue %dx.types.CBufRet.f32 %8450, 0
  %8452 = fmul fast float %6338, %6309
  %8453 = fmul fast float %6338, %6310
  %8454 = fmul fast float %6338, %6311
  %8455 = fadd fast float %8452, 1.000000e+00
  %8456 = fadd fast float %8453, 1.000000e+00
  %8457 = fadd fast float %8454, 1.000000e+00
  %8458 = fmul fast float %8447, %8455
  %8459 = fmul fast float %8458, %8415
  %8460 = fmul fast float %8459, %8451
  %8461 = fmul fast float %8448, %8456
  %8462 = fmul fast float %8461, %8416
  %8463 = fmul fast float %8462, %8451
  %8464 = fmul fast float %8449, %8457
  %8465 = fmul fast float %8464, %8417
  %8466 = fmul fast float %8465, %8451
  %8467 = fadd fast float %8460, %7142
  %8468 = fadd fast float %8463, %7143
  %8469 = fadd fast float %8466, %7144
  br label %7183, !llvm.loop !113

; <label>:8470                                    ; preds = %7183
  br label %8471

; <label>:8471                                    ; preds = %8470, %7121
  %8472 = phi float [ %7123, %7121 ], [ %7184, %8470 ]
  %8473 = phi float [ %7124, %7121 ], [ %7185, %8470 ]
  %8474 = phi float [ %7125, %7121 ], [ %7186, %8470 ]
  %8475 = phi float [ %7126, %7121 ], [ %7187, %8470 ]
  %8476 = phi float [ %7127, %7121 ], [ %7188, %8470 ]
  %8477 = phi float [ %7128, %7121 ], [ %7189, %8470 ]
  %8478 = add nuw nsw i32 %7122, 1
  %8479 = icmp eq i32 %8478, %7120
  br i1 %8479, label %8480, label %7121, !llvm.loop !114

; <label>:8480                                    ; preds = %8471
  br label %8481

; <label>:8481                                    ; preds = %8480, %7106
  %8482 = phi float [ %7107, %7106 ], [ %8472, %8480 ]
  %8483 = phi float [ %7108, %7106 ], [ %8473, %8480 ]
  %8484 = phi float [ %7109, %7106 ], [ %8474, %8480 ]
  %8485 = phi float [ %7110, %7106 ], [ %8475, %8480 ]
  %8486 = phi float [ %7111, %7106 ], [ %8476, %8480 ]
  %8487 = phi float [ %7112, %7106 ], [ %8477, %8480 ]
  %8488 = fmul fast float %8482, %6326
  %8489 = fmul fast float %8483, %6328
  %8490 = fmul fast float %8484, %6330
  %8491 = fadd fast float %8488, %6143
  %8492 = fadd fast float %8489, %6144
  %8493 = fadd fast float %8490, %6145
  %8494 = fmul fast float %8485, %6332
  %8495 = fmul fast float %8486, %6332
  %8496 = fmul fast float %8487, %6332
  %8497 = fadd fast float %8494, %6146
  %8498 = fadd fast float %8495, %6147
  %8499 = fadd fast float %8496, %6148
  br label %8500

; <label>:8500                                    ; preds = %8481, %6142
  %8501 = phi float [ %8491, %8481 ], [ %6143, %6142 ]
  %8502 = phi float [ %8492, %8481 ], [ %6144, %6142 ]
  %8503 = phi float [ %8493, %8481 ], [ %6145, %6142 ]
  %8504 = phi float [ %8497, %8481 ], [ %6146, %6142 ]
  %8505 = phi float [ %8498, %8481 ], [ %6147, %6142 ]
  %8506 = phi float [ %8499, %8481 ], [ %6148, %6142 ]
  %8507 = fsub fast float %8501, %5865
  %8508 = fsub fast float %8502, %5866
  %8509 = fsub fast float %8503, %5867
  %8510 = fmul fast float %8507, %5660
  %8511 = fmul fast float %8508, %5660
  %8512 = fmul fast float %8509, %5660
  %8513 = fadd fast float %8510, %5865
  %8514 = fadd fast float %8511, %5866
  %8515 = fadd fast float %8512, %5867
  %8516 = fadd fast float %8513, %8504
  %8517 = fadd fast float %8514, %8505
  %8518 = fadd fast float %8515, %8506
  %8519 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %45, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %8520 = extractvalue %dx.types.CBufRet.f32 %8519, 0
  %8521 = fmul fast float %8520, %8516
  %8522 = fmul fast float %8520, %8517
  %8523 = fmul fast float %8520, %8518
  %8524 = call float @dx.op.binary.f32(i32 36, float %8521, float 6.451200e+04)  ; FMin(a,b)
  %8525 = call float @dx.op.binary.f32(i32 36, float %8522, float 6.451200e+04)  ; FMin(a,b)
  %8526 = call float @dx.op.binary.f32(i32 36, float %8523, float 6.451200e+04)  ; FMin(a,b)
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %8524, float %8525, float %8526, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %8524
  %toon_g = fmul fast float %toon_ratio, %8525
  %toon_b = fmul fast float %toon_ratio, %8526
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %8527

; <label>:8527                                    ; preds = %8500, %776
  ret void
}

; Function Attrs: nounwind readnone
declare float @dx.op.loadInput.f32(i32, i32, i32, i8, i32) #0

; Function Attrs: nounwind
declare void @dx.op.storeOutput.f32(i32, i32, i32, i8, float) #1

; Function Attrs: nounwind readnone
declare float @dx.op.binary.f32(i32, float, float) #0

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32, %dx.types.Handle, i32, i32, i32, i32, i32, i32, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.unary.f32(i32, float) #0

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32, %dx.types.Handle, i32, i32, i32, i32, i32, i32, i32) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32, %dx.types.Handle, i32, i32, i8, i32) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32, %dx.types.Handle, i32, i32, i8, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.legacyF16ToF32(i32, i32) #0

; Function Attrs: nounwind readnone
declare float @dx.op.dot3.f32(i32, float, float, float, float, float, float) #0

; Function Attrs: nounwind readnone
declare i32 @dx.op.binary.i32(i32, i32, i32) #0

; Function Attrs: nounwind
declare i32 @dx.op.quadOp.i32(i32, i32, i8) #1

; Function Attrs: nounwind readnone
declare i32 @dx.op.unaryBits.i32(i32, i32) #0

; Function Attrs: nounwind
declare i32 @dx.op.waveReadLaneFirst.i32(i32, i32) #1

; Function Attrs: nounwind
declare i32 @dx.op.waveActiveBit.i32(i32, i32, i8) #1

; Function Attrs: nounwind
declare i32 @dx.op.waveActiveOp.i32(i32, i32, i8, i8) #1

; Function Attrs: nounwind readnone
declare float @dx.op.dot2.f32(i32, float, float, float, float) #0

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float, float, float, float, float, float, float) #2

; Function Attrs: nounwind readnone
declare float @dx.op.dot4.f32(i32, float, float, float, float, float, float, float, float) #0

; Function Attrs: nounwind readnone
declare i32 @dx.op.unaryBits.i64(i32, i64) #0

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sample.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float, float) #2

; Function Attrs: nounwind readnone
declare i1 @dx.op.isSpecialFloat.f32(i32, float) #0

; Function Attrs: nounwind
declare i32 @dx.op.atomicBinOp.i32(i32, %dx.types.Handle, i32, i32, i32, i32, i32) #1

; Function Attrs: nounwind readonly
declare %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32, %dx.types.Handle, i32) #2

; Function Attrs: nounwind readonly
declare %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32, %dx.types.Handle, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.tertiary.f32(i32, float, float, float) #0

; Function Attrs: nounwind readonly
declare %dx.types.Handle @dx.op.createHandle(i32, i8, i32, i32, i1) #2

attributes #0 = { nounwind readnone }
attributes #1 = { nounwind }
attributes #2 = { nounwind readonly }

!llvm.ident = !{!0}
!dx.version = !{!1}
!dx.valver = !{!2}
!dx.shaderModel = !{!3}
!dx.resources = !{!4}
!dx.viewIdState = !{!67}
!dx.entryPoints = !{!68}

!0 = !{!"dxcoob 1.8.2403.34 (c9660a8c0)"}
!1 = !{i32 1, i32 2}
!2 = !{i32 1, i32 8}
!3 = !{!"ps", i32 6, i32 2}
!4 = !{!5, !45, !47, !58}
!5 = !{!6, !8, !9, !10, !12, !13, !14, !15, !16, !17, !18, !19, !20, !22, !23, !25, !26, !27, !28, !29, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40, !41, !42, !43, !44}
!6 = !{i32 0, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 0, i32 1, i32 7, i32 0, !7}
!7 = !{i32 0, i32 9}
!8 = !{i32 1, %"class.Texture2DArray<vector<float, 2> >"* undef, !"", i32 0, i32 1, i32 1, i32 7, i32 0, !7}
!9 = !{i32 2, %"class.Texture2D<float>"* undef, !"", i32 0, i32 2, i32 1, i32 2, i32 0, !7}
!10 = !{i32 3, %"class.StructuredBuffer<MemoryBlock>"* undef, !"", i32 0, i32 3, i32 1, i32 12, i32 0, !11}
!11 = !{i32 1, i32 16}
!12 = !{i32 4, [0 x %struct.ByteAddressBuffer]* undef, !"", i32 1, i32 0, i32 -1, i32 11, i32 0, null}
!13 = !{i32 5, [0 x %"class.Texture1D<vector<float, 4> >"]* undef, !"", i32 2, i32 0, i32 -1, i32 1, i32 0, !7}
!14 = !{i32 6, [0 x %"class.Texture2D<vector<float, 4> >"]* undef, !"", i32 4, i32 0, i32 -1, i32 2, i32 0, !7}
!15 = !{i32 7, [0 x %"class.Texture2DArray<vector<float, 4> >"]* undef, !"", i32 5, i32 0, i32 -1, i32 7, i32 0, !7}
!16 = !{i32 8, [0 x %"class.Texture3D<vector<float, 4> >"]* undef, !"", i32 6, i32 0, i32 -1, i32 4, i32 0, !7}
!17 = !{i32 9, [0 x %"class.TextureCube<vector<float, 4> >"]* undef, !"", i32 7, i32 0, i32 -1, i32 5, i32 0, !7}
!18 = !{i32 10, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 4, i32 1, i32 11, i32 0, null}
!19 = !{i32 11, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 5, i32 1, i32 2, i32 0, !7}
!20 = !{i32 12, %"class.StructuredBuffer<LightParameter>"* undef, !"", i32 0, i32 6, i32 1, i32 12, i32 0, !21}
!21 = !{i32 1, i32 112}
!22 = !{i32 13, %"hostlayout.class.StructuredBuffer<ShadowParameter>"* undef, !"", i32 0, i32 7, i32 1, i32 12, i32 0, !21}
!23 = !{i32 14, %"class.Texture3D<unsigned int>"* undef, !"", i32 0, i32 8, i32 1, i32 4, i32 0, !24}
!24 = !{i32 0, i32 5}
!25 = !{i32 15, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 9, i32 1, i32 11, i32 0, null}
!26 = !{i32 16, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 10, i32 1, i32 2, i32 0, !7}
!27 = !{i32 17, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 11, i32 1, i32 7, i32 0, !7}
!28 = !{i32 18, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 12, i32 1, i32 7, i32 0, !7}
!29 = !{i32 19, %"class.StructuredBuffer<SSSProfile>"* undef, !"", i32 0, i32 13, i32 1, i32 12, i32 0, !30}
!30 = !{i32 1, i32 80}
!31 = !{i32 20, %"class.Texture1DArray<float>"* undef, !"", i32 0, i32 14, i32 1, i32 6, i32 0, !7}
!32 = !{i32 21, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 15, i32 1, i32 4, i32 0, !7}
!33 = !{i32 22, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 16, i32 1, i32 2, i32 0, !7}
!34 = !{i32 23, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 17, i32 1, i32 2, i32 0, !7}
!35 = !{i32 24, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 18, i32 1, i32 4, i32 0, !7}
!36 = !{i32 25, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 19, i32 1, i32 2, i32 0, !7}
!37 = !{i32 26, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 20, i32 1, i32 2, i32 0, !7}
!38 = !{i32 27, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 21, i32 1, i32 2, i32 0, !7}
!39 = !{i32 28, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 22, i32 1, i32 11, i32 0, null}
!40 = !{i32 29, %"hostlayout.class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 23, i32 1, i32 12, i32 0, !30}
!41 = !{i32 30, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 24, i32 1, i32 12, i32 0, !2}
!42 = !{i32 31, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 25, i32 1, i32 2, i32 0, !24}
!43 = !{i32 32, %"class.Texture2D<float>"* undef, !"", i32 0, i32 26, i32 1, i32 2, i32 0, !7}
!44 = !{i32 33, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 27, i32 1, i32 2, i32 0, !24}
!45 = !{!46}
!46 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !57}
!48 = !{i32 0, %hostlayout.SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!49 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!50 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!51 = !{i32 3, %RootConstant* undef, !"", i32 0, i32 3, i32 1, i32 4, null}
!52 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 4, i32 1, i32 96, null}
!53 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 5, i32 1, i32 16, null}
!54 = !{i32 6, %hostlayout.LightInfo* undef, !"", i32 0, i32 6, i32 1, i32 784, null}
!55 = !{i32 7, %hostlayout.VolumetricParams* undef, !"", i32 0, i32 7, i32 1, i32 720, null}
!56 = !{i32 8, %FogParam* undef, !"", i32 0, i32 8, i32 1, i32 208, null}
!57 = !{i32 9, %DPGIForwardCB* undef, !"", i32 0, i32 9, i32 1, i32 8, null}
!58 = !{!59, !60, !61, !62, !63, !64, !65, !66}
!59 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!60 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 1, i32 1, i32 0, null}
!61 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!62 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!63 = !{i32 4, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!64 = !{i32 5, %struct.SamplerState* undef, !"", i32 32, i32 11, i32 1, i32 0, null}
!65 = !{i32 6, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!66 = !{i32 7, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!67 = !{[6 x i32] [i32 4, i32 4, i32 15, i32 15, i32 0, i32 0]}
!68 = !{void ()* @PS_VisibleForward, !"PS_VisibleForward", !69, !4, !77}
!69 = !{!70, !74, null}
!70 = !{!71}
!71 = !{i32 0, !"SV_Position", i8 9, i8 3, !72, i8 4, i32 1, i8 4, i32 0, i8 0, !73}
!72 = !{i32 0}
!73 = !{i32 3, i32 3}
!74 = !{!75}
!75 = !{i32 0, !"SV_Target", i8 9, i8 16, !72, i8 0, i32 1, i8 4, i32 0, i8 0, !76}
!76 = !{i32 3, i32 15}
!77 = !{i32 0, i64 1573176}
!78 = !{!79, !79, i64 0}
!79 = !{!"int", !80, i64 0}
!80 = !{!"omnipotent char", !81, i64 0}
!81 = !{!"Simple C/C++ TBAA"}
!82 = !{!83, !85, !87, !88}
!83 = distinct !{!83, !84, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!84 = distinct !{!84, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!85 = distinct !{!85, !86, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!86 = distinct !{!86, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!87 = distinct !{!87, !86, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!88 = distinct !{!88, !86, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!89 = distinct !{!89, !"dx.controlflow.hints", i32 1}
!90 = distinct !{!90, !"dx.controlflow.hints", i32 1}
!91 = distinct !{!91, !"dx.controlflow.hints", i32 1}
!92 = distinct !{!92, !"dx.controlflow.hints", i32 1}
!93 = distinct !{!93, !"dx.controlflow.hints", i32 1}
!94 = distinct !{!94, !"dx.controlflow.hints", i32 1}
!95 = distinct !{!95, !"dx.controlflow.hints", i32 1}
!96 = distinct !{!96, !"dx.controlflow.hints", i32 1}
!97 = distinct !{!97, !"dx.controlflow.hints", i32 1}
!98 = distinct !{!98, !"dx.controlflow.hints", i32 1}
!99 = distinct !{!99, !"dx.controlflow.hints", i32 1}
!100 = distinct !{!100, !"dx.controlflow.hints", i32 1}
!101 = distinct !{!101, !"dx.controlflow.hints", i32 1}
!102 = distinct !{!102, !103}
!103 = !{!"llvm.loop.unroll.disable"}
!104 = distinct !{!104, !"dx.controlflow.hints", i32 1}
!105 = distinct !{!105, !"dx.controlflow.hints", i32 1}
!106 = distinct !{!106, !"dx.controlflow.hints", i32 1}
!107 = distinct !{!107, !"dx.controlflow.hints", i32 1}
!108 = distinct !{!108, !103}
!109 = distinct !{!109, !"dx.controlflow.hints", i32 1}
!110 = distinct !{!110, !103}
!111 = distinct !{!111, !103}
!112 = distinct !{!112, !"dx.controlflow.hints", i32 1}
!113 = distinct !{!113, !103}
!114 = distinct !{!114, !103}
