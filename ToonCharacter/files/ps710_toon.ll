;
; Note: shader requires additional functionality:
;       Wave level operations
;       64-Bit integer
;       Use native low precision
;       Resource descriptor heap indexing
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
; shader hash: db543df6083cfd26379486798ed4dd84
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
;   struct SceneInfo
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
;   struct LightInfo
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
;   struct VolumetricParams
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
; Resource bind info for BindlessConstantBufferViewTbl
; {
;
;   uint $Element;                                    ; Offset:    0 Size:     4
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
;   struct struct.ShadowParameter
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
;   struct struct.BindlessMeshInstance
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
; RootConstant                      cbuffer      NA          NA     CB3    cb0,space32     1
; Tonemap                           cbuffer      NA          NA     CB4            cb3     1
; CheckerBoardInfo                  cbuffer      NA          NA     CB5            cb4     1
; LightInfo                         cbuffer      NA          NA     CB6            cb5     1
; VolumetricParams                  cbuffer      NA          NA     CB7            cb6     1
; FogParam                          cbuffer      NA          NA     CB8            cb7     1
; DPGIForwardCB                     cbuffer      NA          NA     CB9            cb8     1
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
; BindlessConstantBufferViewTbl     texture  struct         r/o      T4             t4     1
; WhitePtSrv                        texture    byte         r/o      T5             t5     1
; SolidGBufferNormalRoughnessSRV    texture     f32          2d      T6             t6     1
; LightParameterSRV                 texture  struct         r/o      T7             t7     1
; ShadowParameterSRV                texture  struct         r/o      T8             t8     1
; LightCullingVolumeSRV             texture     u32          3d      T9             t9     1
; LightCullingListSRV               texture    byte         r/o     T10            t10     1
; AmbientBRDF                       texture     f32          2d     T11            t11     1
; StaticShadowMapSRV                texture     f32     2darray     T12            t12     1
; ShadowMapSRV                      texture     f32     2darray     T13            t13     1
; SSSProfiles                       texture  struct         r/o     T14            t14     1
; IESLightTableSRV                  texture     f32     1darray     T15            t15     1
; AerialPerspectiveTexture          texture     f32          3d     T16            t16     1
; AtmosphereTransmittanceCopiedTexture   texture     f32          2d     T17            t17     1
; BlurredSolid                      texture     f32          2d     T18            t18     1
; VolumetricFogTexture              texture     f32          3d     T19            t19     1
; DPGIGIDSRV3                       texture     f32          2d     T20            t20     1
; DPGIGISSRV3                       texture     f32          2d     T21            t21     1
; RE_SceneColorTex                  texture     f32          2d     T22            t22     1
; DeferredTexturingTransformedBufferSRV   texture    byte         r/o     T23            t23     1
; Instances                         texture  struct         r/o     T24            t24     1
; CulledMeshlet                     texture  struct         r/o     T25            t25     1
; VisibilityBuffer                  texture     u32          2d     T26            t26     1
; MaterialID                        texture     f32          2d     T27            t27     1
; DeferredIndexSRV                  texture     u32          2d     T28            t28     1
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
;
target datalayout = "e-m:e-p:32:32-i1:32-i8:8-i16:16-i32:32-i64:64-f16:16-f32:32-f64:64-n8:16:32:64"
target triple = "dxil-ms-dx"

%dx.types.Handle = type { i8* }
%dx.types.ResBind = type { i32, i32, i32, i8 }
%dx.types.ResourceProperties = type { i32, i32 }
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
%"class.StructuredBuffer<unsigned int>" = type { i32 }
%struct.ByteAddressBuffer = type { i32 }
%"class.Texture2D<vector<float, 4> >" = type { <4 x float>, %"class.Texture2D<vector<float, 4> >::mips_type" }
%"class.Texture2D<vector<float, 4> >::mips_type" = type { i32 }
%"class.StructuredBuffer<LightParameter>" = type { %struct.LightParameter }
%struct.LightParameter = type { <3 x float>, float, <3 x float>, float, <4 x float>, <3 x float>, float, i32, i32, <2 x i32>, <4 x float>, <2 x i32>, <2 x i32> }
%"class.StructuredBuffer<ShadowParameter>" = type { %struct.ShadowParameter }
%struct.ShadowParameter = type { %class.matrix.float.4.4, float, i32, i32, float, <2 x float>, i32, float, <4 x float> }
%class.matrix.float.4.4 = type { [4 x <4 x float>] }
%"class.Texture3D<unsigned int>" = type { i32, %"class.Texture3D<unsigned int>::mips_type" }
%"class.Texture3D<unsigned int>::mips_type" = type { i32 }
%"class.Texture2D<vector<float, 3> >" = type { <3 x float>, %"class.Texture2D<vector<float, 3> >::mips_type" }
%"class.Texture2D<vector<float, 3> >::mips_type" = type { i32 }
%"class.StructuredBuffer<SSSProfile>" = type { %struct.SSSProfile }
%struct.SSSProfile = type { <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, float, float, i32, i32, i32, i32 }
%"class.Texture1DArray<float>" = type { float, %"class.Texture1DArray<float>::mips_type" }
%"class.Texture1DArray<float>::mips_type" = type { i32 }
%"class.Texture3D<vector<float, 4> >" = type { <4 x float>, %"class.Texture3D<vector<float, 4> >::mips_type" }
%"class.Texture3D<vector<float, 4> >::mips_type" = type { i32 }
%"class.StructuredBuffer<BindlessMeshInstance>" = type { %struct.BindlessMeshInstance }
%struct.BindlessMeshInstance = type { %class.matrix.float.3.4, i32, i32, i32, i32, i32, i32, i32, i32 }
%class.matrix.float.3.4 = type { [3 x <4 x float>] }
%"class.StructuredBuffer<CulledMeshletInfo>" = type { %struct.CulledMeshletInfo }
%struct.CulledMeshletInfo = type { i32, i32 }
%"class.Texture2D<vector<unsigned int, 2> >" = type { <2 x i32>, %"class.Texture2D<vector<unsigned int, 2> >::mips_type" }
%"class.Texture2D<vector<unsigned int, 2> >::mips_type" = type { i32 }
%"class.Texture2D<unsigned int>" = type { i32, %"class.Texture2D<unsigned int>::mips_type" }
%"class.Texture2D<unsigned int>::mips_type" = type { i32 }
%struct.RWByteAddressBuffer = type { i32 }
%SceneInfo = type { %class.matrix.float.4.4, %class.matrix.float.3.4, %class.matrix.float.3.4, [2 x <4 x float>], [2 x <4 x float>], %class.matrix.float.4.4, %class.matrix.float.4.4, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, float, float, [8 x <4 x float>], <4 x float>, <2 x float>, i32, i32, <3 x float>, float, <4 x i32>, <4 x float>, <2 x float>, i32, <2 x float> }
%EnvironmentInfo = type { i32, i32, i32, i32, float, float, float, float, i32, i32, i32, i32, float, float, i32, i32, i32, i32, i32, i32, i32, i32, float, float, [32 x <4 x float>], [256 x <4 x i32>], [32 x <4 x i32>] }
%RangeCompressInfo = type { float, float, float, float, float, float, float, float }
%RootConstant = type { i32 }
%Tonemap = type { float, float, float, float, float, i32, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, i32, <2 x i32> }
%CheckerBoardInfo = type { <2 x float>, float, float }
%LightInfo = type { i32, i32, i32, i32, <2 x float>, <2 x float>, float, i32, i32, i32, i32, i32, float, i32, <2 x float>, <2 x float>, <3 x float>, i32, <3 x float>, float, <3 x float>, float, %class.matrix.float.4.4, i32, float, float, float, i32, i32, i32, float, float, i32, float, float, %class.matrix.float.4.4, %class.matrix.float.4.4, i32, i32, float, float, <4 x float>, <2 x i32>, <2 x i32>, <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, float, i32, <4 x float>, float, float, float, float, <3 x float>, i32, <3 x float>, float, float, float, float, i32, i32, i32, i32, i32, float, float, float, i32, <3 x float>, i32, <3 x float>, float, [8 x <4 x float>], i32, <3 x i32> }
%VolumetricParams = type { <3 x float>, i32, float, float, float, float, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, float, [4 x <4 x float>], <3 x i32>, float, <3 x float>, float, <4 x float>, <4 x float>, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, i32, <3 x float>, float, <2 x i32>, float, i32, %class.matrix.float.4.4, [4 x <4 x float>], <4 x float>, <4 x float>, <3 x i32>, i32, <3 x float>, float, <2 x float>, <2 x float>, i32, i32, float, float, i32, float, float, float, <2 x float>, float, float, <4 x float>, <4 x float>, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, <2 x float>, [3 x <4 x float>], <3 x float>, float }
%FogParam = type { <3 x float>, float, float, float, float, float, <3 x float>, float, float, float, float, float, <3 x float>, float, float, float, float, float, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, float, float }
%DPGIForwardCB = type { i32, i32 }
%struct.SamplerState = type { i32 }

; Function Attrs: nounwind
declare void @llvm.lifetime.start(i64, i8* nocapture) #0

; Function Attrs: nounwind
declare void @llvm.lifetime.end(i64, i8* nocapture) #0

define void @PS_VisibleForward() {
  %1 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 1 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %2 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 28, i32 28, i32 0, i8 0 }, i32 28, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %3 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 27, i32 27, i32 0, i8 0 }, i32 27, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %4 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 26, i32 26, i32 0, i8 0 }, i32 26, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %5 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 25, i32 25, i32 0, i8 0 }, i32 25, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %6 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 24, i32 24, i32 0, i8 0 }, i32 24, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %7 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 23, i32 23, i32 0, i8 0 }, i32 23, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %8 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 22, i32 22, i32 0, i8 0 }, i32 22, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %9 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 21, i32 21, i32 0, i8 0 }, i32 21, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %10 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 20, i32 20, i32 0, i8 0 }, i32 20, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %11 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 19, i32 19, i32 0, i8 0 }, i32 19, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %12 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 18, i32 18, i32 0, i8 0 }, i32 18, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %13 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 17, i32 17, i32 0, i8 0 }, i32 17, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %14 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 16, i32 16, i32 0, i8 0 }, i32 16, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %15 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 15, i32 15, i32 0, i8 0 }, i32 15, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %16 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 14, i32 14, i32 0, i8 0 }, i32 14, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %17 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 13, i32 13, i32 0, i8 0 }, i32 13, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %18 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 12, i32 12, i32 0, i8 0 }, i32 12, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %19 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 11, i32 11, i32 0, i8 0 }, i32 11, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %20 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 10, i32 10, i32 0, i8 0 }, i32 10, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %21 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 0, i8 0 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %22 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 0 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %23 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 0 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %24 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 0 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %25 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 0 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %26 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 0 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %27 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 0 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %28 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 0 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %29 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 0 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %30 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind zeroinitializer, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %31 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 3 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %32 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %33 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 11, i32 11, i32 32, i8 3 }, i32 11, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %34 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 32, i8 3 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %35 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 32, i8 3 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %36 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 32, i8 3 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %37 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 32, i8 3 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %38 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %39 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 2 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %40 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 2 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %41 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 2 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %42 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 2 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %43 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 2 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %44 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 2 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %45 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %46 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 2 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %47 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 2 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %48 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %49 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %39, %dx.types.ResourceProperties { i32 13, i32 8 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %50 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %40, %dx.types.ResourceProperties { i32 13, i32 208 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %51 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %41, %dx.types.ResourceProperties { i32 13, i32 720 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %52 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %42, %dx.types.ResourceProperties { i32 13, i32 784 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %53 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %43, %dx.types.ResourceProperties { i32 13, i32 16 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %54 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %44, %dx.types.ResourceProperties { i32 13, i32 96 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %55 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %45, %dx.types.ResourceProperties { i32 13, i32 4 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %56 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %46, %dx.types.ResourceProperties { i32 13, i32 32 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %57 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %47, %dx.types.ResourceProperties { i32 13, i32 5216 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %58 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %48, %dx.types.ResourceProperties { i32 13, i32 632 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %59 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %60 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %61 = alloca [4 x i32], align 4
  %62 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %63 = extractvalue %dx.types.CBufRet.f32 %62, 0
  %64 = extractvalue %dx.types.CBufRet.f32 %62, 1
  %65 = fadd fast float %63, -1.000000e+00
  %66 = fadd fast float %64, -1.000000e+00
  %67 = call float @dx.op.binary.f32(i32 36, float %59, float %65)  ; FMin(a,b)
  %68 = call float @dx.op.binary.f32(i32 36, float %60, float %66)  ; FMin(a,b)
  %69 = fptosi float %67 to i32
  %70 = fptosi float %68 to i32
  %71 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %4, %dx.types.ResourceProperties { i32 2, i32 517 })  ; AnnotateHandle(res,props)  resource: Texture2D<2xU32>
  %72 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %71, i32 0, i32 %69, i32 %70, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %73 = extractvalue %dx.types.ResRet.i32 %72, 0
  %74 = extractvalue %dx.types.ResRet.i32 %72, 1
  %75 = fptosi float %59 to i32
  %76 = fptosi float %60 to i32
  %77 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %2, %dx.types.ResourceProperties { i32 2, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture2D<U32>
  %78 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %77, i32 0, i32 %75, i32 %76, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %79 = extractvalue %dx.types.ResRet.i32 %78, 0
  %80 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %3, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %81 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %80, i32 0, i32 %69, i32 %70, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %82 = extractvalue %dx.types.ResRet.f32 %81, 0
  %83 = fmul fast float %82, 6.553500e+04
  %84 = call float @dx.op.unary.f32(i32 26, float %83)  ; Round_ne(value)
  %85 = fptoui float %84 to i32
  %86 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %87 = extractvalue %dx.types.CBufRet.i32 %86, 0
  %88 = icmp ne i32 %85, %87
  %89 = select i1 %88, i32 -1, i32 %73
  %90 = call i32 @dx.op.quadOp.i32(i32 123, i32 %89, i8 2)  ; QuadOp(value,op)
  %91 = call i32 @dx.op.quadOp.i32(i32 123, i32 %89, i8 1)  ; QuadOp(value,op)
  %92 = call i32 @dx.op.quadOp.i32(i32 123, i32 %89, i8 0)  ; QuadOp(value,op)
  %93 = call i32 @dx.op.binary.i32(i32 40, i32 %92, i32 %91)  ; UMin(a,b)
  %94 = call i32 @dx.op.binary.i32(i32 40, i32 %93, i32 %90)  ; UMin(a,b)
  %95 = call i32 @dx.op.quadOp.i32(i32 123, i32 %79, i8 2)  ; QuadOp(value,op)
  %96 = call i32 @dx.op.quadOp.i32(i32 123, i32 %79, i8 1)  ; QuadOp(value,op)
  %97 = call i32 @dx.op.quadOp.i32(i32 123, i32 %79, i8 0)  ; QuadOp(value,op)
  %98 = call i32 @dx.op.binary.i32(i32 40, i32 %97, i32 %96)  ; UMin(a,b)
  %99 = call i32 @dx.op.binary.i32(i32 40, i32 %98, i32 %95)  ; UMin(a,b)
  %100 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %89, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %101 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %79, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %102 = icmp eq i32 %89, -1
  %103 = select i1 %102, i32 %94, i32 %89
  %104 = select i1 %102, i32 %99, i32 %79
  %105 = icmp eq i32 %103, -1
  %106 = select i1 %105, i32 %100, i32 %103
  %107 = select i1 %105, i32 %101, i32 %104
  %108 = lshr i32 %106, 7
  %109 = and i32 %106, 127
  %110 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %5, %dx.types.ResourceProperties { i32 524, i32 8 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=8>
  %111 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %110, i32 %108, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %112 = extractvalue %dx.types.ResRet.i32 %111, 0
  %113 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %110, i32 %108, i32 4, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %114 = extractvalue %dx.types.ResRet.i32 %113, 0
  %115 = and i32 %112, 16777215
  %116 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %117 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %116, i32 %115, i32 48, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %118 = extractvalue %dx.types.ResRet.i32 %117, 0
  %119 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %116, i32 %115, i32 52, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %120 = extractvalue %dx.types.ResRet.i32 %119, 0
  %121 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %118, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %122 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %121, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %123 = shl i32 %114, 2
  %124 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %123, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %125 = extractvalue %dx.types.ResRet.i32 %124, 3
  %126 = lshr i32 %125, 16
  %127 = and i32 %126, 255
  %128 = add nuw nsw i32 %127, 1
  %129 = lshr i32 %128, 1
  %130 = shl nuw nsw i32 %129, 4
  %131 = add i32 %130, %120
  %132 = lshr i32 %131, 4
  %133 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %27, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %134 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %133, i32 %132, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %135 = extractvalue %dx.types.ResRet.i32 %134, 0
  %136 = extractvalue %dx.types.ResRet.i32 %134, 2
  %137 = and i32 %126, 1
  %138 = icmp ne i32 %137, 0
  %139 = select i1 %138, i32 %135, i32 %136
  %140 = bitcast i32 %74 to float
  %141 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %142 = extractvalue %dx.types.CBufRet.f32 %141, 2
  %143 = extractvalue %dx.types.CBufRet.f32 %141, 3
  %144 = fmul fast float %59, 2.000000e+00
  %145 = fmul fast float %144, %142
  %146 = fmul fast float %60, 2.000000e+00
  %147 = fmul fast float %146, %143
  %148 = fadd fast float %145, -1.000000e+00
  %149 = fsub fast float 1.000000e+00, %147
  %150 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %151 = extractvalue %dx.types.CBufRet.f32 %150, 0
  %152 = extractvalue %dx.types.CBufRet.f32 %150, 1
  %153 = extractvalue %dx.types.CBufRet.f32 %150, 2
  %154 = extractvalue %dx.types.CBufRet.f32 %150, 3
  %155 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %156 = extractvalue %dx.types.CBufRet.f32 %155, 0
  %157 = extractvalue %dx.types.CBufRet.f32 %155, 1
  %158 = extractvalue %dx.types.CBufRet.f32 %155, 2
  %159 = extractvalue %dx.types.CBufRet.f32 %155, 3
  %160 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %161 = extractvalue %dx.types.CBufRet.f32 %160, 0
  %162 = extractvalue %dx.types.CBufRet.f32 %160, 1
  %163 = extractvalue %dx.types.CBufRet.f32 %160, 2
  %164 = extractvalue %dx.types.CBufRet.f32 %160, 3
  %165 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %166 = extractvalue %dx.types.CBufRet.f32 %165, 0
  %167 = extractvalue %dx.types.CBufRet.f32 %165, 1
  %168 = extractvalue %dx.types.CBufRet.f32 %165, 2
  %169 = extractvalue %dx.types.CBufRet.f32 %165, 3
  %170 = fmul fast float %148, %151
  %171 = call float @dx.op.tertiary.f32(i32 46, float %149, float %156, float %170)  ; FMad(a,b,c)
  %172 = call float @dx.op.tertiary.f32(i32 46, float %140, float %161, float %171)  ; FMad(a,b,c)
  %173 = fadd fast float %172, %166
  %174 = fmul fast float %148, %152
  %175 = call float @dx.op.tertiary.f32(i32 46, float %149, float %157, float %174)  ; FMad(a,b,c)
  %176 = call float @dx.op.tertiary.f32(i32 46, float %140, float %162, float %175)  ; FMad(a,b,c)
  %177 = fadd fast float %176, %167
  %178 = fmul fast float %148, %153
  %179 = call float @dx.op.tertiary.f32(i32 46, float %149, float %158, float %178)  ; FMad(a,b,c)
  %180 = call float @dx.op.tertiary.f32(i32 46, float %140, float %163, float %179)  ; FMad(a,b,c)
  %181 = fadd fast float %180, %168
  %182 = fmul fast float %148, %154
  %183 = call float @dx.op.tertiary.f32(i32 46, float %149, float %159, float %182)  ; FMad(a,b,c)
  %184 = call float @dx.op.tertiary.f32(i32 46, float %140, float %164, float %183)  ; FMad(a,b,c)
  %185 = fadd fast float %184, %169
  %186 = fdiv fast float 1.000000e+00, %185
  %187 = fmul fast float %186, %173
  %188 = fmul fast float %186, %177
  %189 = fmul fast float %186, %181
  %190 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %191 = extractvalue %dx.types.CBufRet.f32 %190, 3
  %192 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %193 = extractvalue %dx.types.CBufRet.f32 %192, 3
  %194 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %195 = extractvalue %dx.types.CBufRet.f32 %194, 3
  %196 = fsub fast float %187, %191
  %197 = fsub fast float %188, %193
  %198 = fsub fast float %189, %195
  %199 = call float @dx.op.dot3.f32(i32 55, float %196, float %197, float %198, float %196, float %197, float %198)  ; Dot3(ax,ay,az,bx,by,bz)
  %200 = call float @dx.op.unary.f32(i32 25, float %199)  ; Rsqrt(value)
  %201 = fmul fast float %200, %196
  %202 = fmul fast float %200, %197
  %203 = fmul fast float %198, %200
  %204 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %123, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %205 = extractvalue %dx.types.ResRet.i32 %204, 3
  %206 = add i32 %123, 16
  %207 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %206, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %208 = extractvalue %dx.types.ResRet.i32 %207, 3
  %209 = and i32 %205, 255
  %210 = lshr i32 %205, 8
  %211 = and i32 %210, 255
  %212 = add i32 %123, 32
  %213 = mul nuw nsw i32 %109, 3
  %214 = add i32 %212, %213
  %215 = and i32 %214, -4
  %216 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %215, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %217 = extractvalue %dx.types.ResRet.i32 %216, 0
  %218 = extractvalue %dx.types.ResRet.i32 %216, 1
  %219 = shl i32 %214, 3
  %220 = and i32 %219, 24
  %221 = lshr i32 %217, %220
  %222 = and i32 %221, 127
  %223 = add i32 %214, 1
  %224 = and i32 %223, 3
  %225 = icmp eq i32 %224, 0
  %226 = select i1 %225, i32 %218, i32 %217
  %227 = shl nuw nsw i32 %224, 3
  %228 = lshr i32 %226, %227
  %229 = and i32 %228, 127
  %230 = add i32 %214, 2
  %231 = and i32 %230, 3
  %232 = icmp eq i32 %231, 0
  %233 = select i1 %232, i32 %218, i32 %226
  %234 = shl nuw nsw i32 %231, 3
  %235 = lshr i32 %233, %234
  %236 = and i32 %235, 127
  %237 = mul nuw nsw i32 %211, 3
  %238 = add nuw nsw i32 %237, 3
  %239 = and i32 %238, 2044
  %240 = mul i32 %107, 48
  %241 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %242 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %241, i32 %240, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %243 = extractvalue %dx.types.ResRet.i32 %242, 0
  %244 = extractvalue %dx.types.ResRet.i32 %242, 1
  %245 = extractvalue %dx.types.ResRet.i32 %242, 3
  %246 = and i32 %243, 65535
  %247 = call float @dx.op.legacyF16ToF32(i32 131, i32 %246)  ; LegacyF16ToF32(value)
  %248 = lshr i32 %243, 16
  %249 = call float @dx.op.legacyF16ToF32(i32 131, i32 %248)  ; LegacyF16ToF32(value)
  %250 = bitcast i32 %244 to float
  %251 = and i32 %245, 1023
  %252 = uitofp i32 %251 to float
  %253 = lshr i32 %245, 10
  %254 = and i32 %253, 1023
  %255 = uitofp i32 %254 to float
  %256 = lshr i32 %245, 20
  %257 = uitofp i32 %256 to float
  %258 = fadd fast float %252, -5.120000e+02
  %259 = fadd fast float %255, -5.120000e+02
  %260 = fadd fast float %257, -5.120000e+02
  %261 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %262 = extractvalue %dx.types.CBufRet.f32 %261, 3
  %263 = fsub fast float %250, %262
  %264 = extractvalue %dx.types.CBufRet.f32 %261, 1
  %265 = fdiv fast float %263, %264
  %266 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %267 = extractvalue %dx.types.CBufRet.f32 %266, 2
  %268 = fmul fast float %267, %265
  %269 = fsub fast float %247, %268
  %270 = extractvalue %dx.types.CBufRet.f32 %266, 0
  %271 = fdiv fast float %269, %270
  %272 = extractvalue %dx.types.CBufRet.f32 %266, 3
  %273 = fmul fast float %272, %265
  %274 = fsub fast float %249, %273
  %275 = extractvalue %dx.types.CBufRet.f32 %266, 1
  %276 = fdiv fast float %274, %275
  %277 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %278 = extractvalue %dx.types.CBufRet.f32 %277, 0
  %279 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %280 = extractvalue %dx.types.CBufRet.f32 %279, 0
  %281 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %282 = extractvalue %dx.types.CBufRet.f32 %281, 0
  %283 = extractvalue %dx.types.CBufRet.f32 %277, 1
  %284 = extractvalue %dx.types.CBufRet.f32 %279, 1
  %285 = extractvalue %dx.types.CBufRet.f32 %281, 1
  %286 = extractvalue %dx.types.CBufRet.f32 %277, 2
  %287 = extractvalue %dx.types.CBufRet.f32 %279, 2
  %288 = extractvalue %dx.types.CBufRet.f32 %281, 2
  %289 = extractvalue %dx.types.CBufRet.f32 %277, 3
  %290 = extractvalue %dx.types.CBufRet.f32 %279, 3
  %291 = extractvalue %dx.types.CBufRet.f32 %281, 3
  %292 = fmul fast float %278, %271
  %293 = call float @dx.op.tertiary.f32(i32 46, float %276, float %283, float %292)  ; FMad(a,b,c)
  %294 = call float @dx.op.tertiary.f32(i32 46, float %265, float %286, float %293)  ; FMad(a,b,c)
  %295 = fadd fast float %294, %289
  %296 = fmul fast float %280, %271
  %297 = call float @dx.op.tertiary.f32(i32 46, float %276, float %284, float %296)  ; FMad(a,b,c)
  %298 = call float @dx.op.tertiary.f32(i32 46, float %265, float %287, float %297)  ; FMad(a,b,c)
  %299 = fadd fast float %298, %290
  %300 = fmul fast float %282, %271
  %301 = call float @dx.op.tertiary.f32(i32 46, float %276, float %285, float %300)  ; FMad(a,b,c)
  %302 = call float @dx.op.tertiary.f32(i32 46, float %265, float %288, float %301)  ; FMad(a,b,c)
  %303 = fadd fast float %302, %291
  %304 = add i32 %240, 16
  %305 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %241, i32 %304, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %306 = extractvalue %dx.types.ResRet.i32 %305, 0
  %307 = extractvalue %dx.types.ResRet.i32 %305, 1
  %308 = extractvalue %dx.types.ResRet.i32 %305, 3
  %309 = and i32 %306, 65535
  %310 = call float @dx.op.legacyF16ToF32(i32 131, i32 %309)  ; LegacyF16ToF32(value)
  %311 = lshr i32 %306, 16
  %312 = call float @dx.op.legacyF16ToF32(i32 131, i32 %311)  ; LegacyF16ToF32(value)
  %313 = bitcast i32 %307 to float
  %314 = and i32 %308, 1023
  %315 = uitofp i32 %314 to float
  %316 = lshr i32 %308, 10
  %317 = and i32 %316, 1023
  %318 = uitofp i32 %317 to float
  %319 = lshr i32 %308, 20
  %320 = uitofp i32 %319 to float
  %321 = fadd fast float %315, -5.120000e+02
  %322 = fadd fast float %318, -5.120000e+02
  %323 = fadd fast float %320, -5.120000e+02
  %324 = fsub fast float %313, %262
  %325 = fdiv fast float %324, %264
  %326 = fmul fast float %267, %325
  %327 = fsub fast float %310, %326
  %328 = fdiv fast float %327, %270
  %329 = fmul fast float %272, %325
  %330 = fsub fast float %312, %329
  %331 = fdiv fast float %330, %275
  %332 = fmul fast float %278, %328
  %333 = call float @dx.op.tertiary.f32(i32 46, float %331, float %283, float %332)  ; FMad(a,b,c)
  %334 = call float @dx.op.tertiary.f32(i32 46, float %325, float %286, float %333)  ; FMad(a,b,c)
  %335 = fadd fast float %334, %289
  %336 = fmul fast float %280, %328
  %337 = call float @dx.op.tertiary.f32(i32 46, float %331, float %284, float %336)  ; FMad(a,b,c)
  %338 = call float @dx.op.tertiary.f32(i32 46, float %325, float %287, float %337)  ; FMad(a,b,c)
  %339 = fadd fast float %338, %290
  %340 = fmul fast float %282, %328
  %341 = call float @dx.op.tertiary.f32(i32 46, float %331, float %285, float %340)  ; FMad(a,b,c)
  %342 = call float @dx.op.tertiary.f32(i32 46, float %325, float %288, float %341)  ; FMad(a,b,c)
  %343 = fadd fast float %342, %291
  %344 = add i32 %240, 32
  %345 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %241, i32 %344, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %346 = extractvalue %dx.types.ResRet.i32 %345, 0
  %347 = extractvalue %dx.types.ResRet.i32 %345, 1
  %348 = extractvalue %dx.types.ResRet.i32 %345, 3
  %349 = and i32 %346, 65535
  %350 = call float @dx.op.legacyF16ToF32(i32 131, i32 %349)  ; LegacyF16ToF32(value)
  %351 = lshr i32 %346, 16
  %352 = call float @dx.op.legacyF16ToF32(i32 131, i32 %351)  ; LegacyF16ToF32(value)
  %353 = bitcast i32 %347 to float
  %354 = and i32 %348, 1023
  %355 = uitofp i32 %354 to float
  %356 = lshr i32 %348, 10
  %357 = and i32 %356, 1023
  %358 = uitofp i32 %357 to float
  %359 = lshr i32 %348, 20
  %360 = uitofp i32 %359 to float
  %361 = fadd fast float %355, -5.120000e+02
  %362 = fadd fast float %358, -5.120000e+02
  %363 = fadd fast float %360, -5.120000e+02
  %364 = fsub fast float %353, %262
  %365 = fdiv fast float %364, %264
  %366 = fmul fast float %267, %365
  %367 = fsub fast float %350, %366
  %368 = fdiv fast float %367, %270
  %369 = fmul fast float %272, %365
  %370 = fsub fast float %352, %369
  %371 = fdiv fast float %370, %275
  %372 = fmul fast float %278, %368
  %373 = call float @dx.op.tertiary.f32(i32 46, float %371, float %283, float %372)  ; FMad(a,b,c)
  %374 = call float @dx.op.tertiary.f32(i32 46, float %365, float %286, float %373)  ; FMad(a,b,c)
  %375 = fadd fast float %374, %289
  %376 = fmul fast float %280, %368
  %377 = call float @dx.op.tertiary.f32(i32 46, float %371, float %284, float %376)  ; FMad(a,b,c)
  %378 = call float @dx.op.tertiary.f32(i32 46, float %365, float %287, float %377)  ; FMad(a,b,c)
  %379 = fadd fast float %378, %290
  %380 = fmul fast float %282, %368
  %381 = call float @dx.op.tertiary.f32(i32 46, float %371, float %285, float %380)  ; FMad(a,b,c)
  %382 = call float @dx.op.tertiary.f32(i32 46, float %365, float %288, float %381)  ; FMad(a,b,c)
  %383 = fadd fast float %382, %291
  %384 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %385 = extractvalue %dx.types.CBufRet.f32 %384, 2
  %386 = extractvalue %dx.types.CBufRet.f32 %384, 3
  %387 = fmul fast float %144, %385
  %388 = fmul fast float %146, %386
  %389 = fadd fast float %387, -1.000000e+00
  %390 = fsub fast float 1.000000e+00, %388
  %391 = fdiv fast float 1.000000e+00, %250
  %392 = fdiv fast float 1.000000e+00, %313
  %393 = fdiv fast float 1.000000e+00, %353
  %394 = fmul fast float %391, %247
  %395 = fmul fast float %391, %249
  %396 = fmul fast float %392, %310
  %397 = fmul fast float %392, %312
  %398 = fmul fast float %393, %350
  %399 = fmul fast float %393, %352
  %400 = fsub fast float %398, %396
  %401 = fsub fast float %399, %397
  %402 = fsub fast float %394, %396
  %403 = fsub fast float %395, %397
  %404 = fmul fast float %400, %403
  %405 = fmul fast float %401, %402
  %406 = fsub fast float %404, %405
  %407 = fdiv fast float 1.000000e+00, %406
  %408 = fsub fast float %397, %399
  %409 = fsub fast float %399, %395
  %410 = fmul fast float %407, %391
  %411 = fmul fast float %410, %408
  %412 = fmul fast float %407, %392
  %413 = fmul fast float %412, %409
  %414 = fmul fast float %407, %393
  %415 = fmul fast float %414, %403
  %416 = fsub fast float %394, %398
  %417 = fsub fast float %396, %394
  %418 = fmul fast float %410, %400
  %419 = fmul fast float %412, %416
  %420 = fmul fast float %414, %417
  %421 = call float @dx.op.dot3.f32(i32 55, float %411, float %413, float %415, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %422 = call float @dx.op.dot3.f32(i32 55, float %418, float %419, float %420, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %423 = fsub fast float %389, %394
  %424 = fsub fast float %390, %395
  %425 = fsub fast float %389, %396
  %426 = fsub fast float %390, %397
  %427 = fsub fast float %389, %398
  %428 = fsub fast float %390, %399
  %429 = call float @dx.op.unary.f32(i32 6, float %423)  ; FAbs(value)
  %430 = call float @dx.op.unary.f32(i32 6, float %424)  ; FAbs(value)
  %431 = fadd fast float %430, %429
  %432 = call float @dx.op.unary.f32(i32 6, float %425)  ; FAbs(value)
  %433 = call float @dx.op.unary.f32(i32 6, float %426)  ; FAbs(value)
  %434 = fadd fast float %433, %432
  %435 = call float @dx.op.unary.f32(i32 6, float %427)  ; FAbs(value)
  %436 = call float @dx.op.unary.f32(i32 6, float %428)  ; FAbs(value)
  %437 = fadd fast float %436, %435
  %438 = fcmp fast olt float %431, %434
  %439 = fcmp fast olt float %431, %437
  %440 = and i1 %438, %439
  br i1 %440, label %444, label %441

; <label>:441                                     ; preds = %0
  %442 = fcmp fast olt float %434, %437
  br i1 %442, label %444, label %443

; <label>:443                                     ; preds = %441
  br label %444

; <label>:444                                     ; preds = %443, %441, %0
  %445 = phi float [ 0.000000e+00, %443 ], [ %391, %0 ], [ 0.000000e+00, %441 ]
  %446 = phi float [ 0.000000e+00, %443 ], [ 0.000000e+00, %0 ], [ %392, %441 ]
  %447 = phi float [ %393, %443 ], [ 0.000000e+00, %0 ], [ 0.000000e+00, %441 ]
  %448 = phi float [ %398, %443 ], [ %394, %0 ], [ %396, %441 ]
  %449 = phi float [ %399, %443 ], [ %395, %0 ], [ %397, %441 ]
  %450 = fsub float %390, %449
  %451 = fsub float %389, %448
  %452 = call float @dx.op.dot3.f32(i32 55, float %445, float %446, float %447, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %453 = fmul fast float %451, %421
  %454 = fadd fast float %452, %453
  %455 = fmul fast float %450, %422
  %456 = fadd fast float %454, %455
  %457 = fdiv fast float 1.000000e+00, %456
  %458 = fmul fast float %451, %411
  %459 = fadd fast float %458, %445
  %460 = fmul fast float %450, %418
  %461 = fadd fast float %459, %460
  %462 = fmul fast float %461, %457
  %463 = fmul fast float %451, %413
  %464 = fadd fast float %463, %446
  %465 = fmul fast float %450, %419
  %466 = fadd fast float %464, %465
  %467 = fmul fast float %466, %457
  %468 = fmul fast float %451, %415
  %469 = fadd fast float %468, %447
  %470 = fmul fast float %450, %420
  %471 = fadd fast float %469, %470
  %472 = fmul fast float %471, %457
  %473 = fsub fast float %334, %294
  %474 = fsub fast float %338, %298
  %475 = fsub fast float %342, %302
  %476 = fptrunc float %473 to half
  %477 = fptrunc float %474 to half
  %478 = fptrunc float %475 to half
  %479 = fsub fast float %374, %294
  %480 = fsub fast float %378, %298
  %481 = fsub fast float %382, %302
  %482 = fptrunc float %479 to half
  %483 = fptrunc float %480 to half
  %484 = fptrunc float %481 to half
  %485 = call float @dx.op.dot3.f32(i32 55, float %295, float %335, float %375, float %462, float %467, float %472)  ; Dot3(ax,ay,az,bx,by,bz)
  %486 = call float @dx.op.dot3.f32(i32 55, float %299, float %339, float %379, float %462, float %467, float %472)  ; Dot3(ax,ay,az,bx,by,bz)
  %487 = call float @dx.op.dot3.f32(i32 55, float %303, float %343, float %383, float %462, float %467, float %472)  ; Dot3(ax,ay,az,bx,by,bz)
  %488 = and i32 %208, 12288
  %489 = icmp eq i32 %488, 0
  br i1 %489, label %490, label %494

; <label>:490                                     ; preds = %444
  %491 = mul nuw nsw i32 %209, 6
  %492 = add nuw nsw i32 %491, 2
  %493 = and i32 %492, 4092
  br label %502

; <label>:494                                     ; preds = %444
  %495 = icmp eq i32 %488, 4096
  br i1 %495, label %496, label %498

; <label>:496                                     ; preds = %494
  %497 = shl nuw nsw i32 %209, 2
  br label %502

; <label>:498                                     ; preds = %494
  %499 = mul nuw nsw i32 %209, 3
  %500 = add nuw nsw i32 %499, 3
  %501 = and i32 %500, 2044
  br label %502

; <label>:502                                     ; preds = %498, %496, %490
  %503 = phi i32 [ %493, %490 ], [ %497, %496 ], [ %501, %498 ]
  %504 = fmul fast float %462, %258
  %505 = fmul fast float %462, %259
  %506 = fmul fast float %462, %260
  %507 = fmul fast float %467, %321
  %508 = fmul fast float %467, %322
  %509 = fmul fast float %467, %323
  %510 = fmul fast float %472, %361
  %511 = fmul fast float %472, %362
  %512 = fmul fast float %472, %363
  %513 = fadd fast float %510, %504
  %514 = fadd fast float %513, %507
  %515 = fmul fast float %514, 0x3F60080400000000
  %516 = fadd fast float %511, %505
  %517 = fadd fast float %516, %508
  %518 = fmul fast float %517, 0x3F60080400000000
  %519 = fadd fast float %512, %506
  %520 = fadd fast float %519, %509
  %521 = fmul fast float %520, 0x3F60080400000000
  %522 = and i32 %208, 1
  %523 = icmp ne i32 %522, 0
  %524 = shl nuw nsw i32 %209, 2
  %525 = select i1 %523, i32 4, i32 %524
  %526 = add i32 %525, %212
  %527 = add i32 %526, %239
  %528 = add i32 %527, %503
  %529 = and i32 %208, 49152
  %530 = icmp eq i32 %529, 32768
  br i1 %530, label %531, label %575

; <label>:531                                     ; preds = %502
  %532 = add nuw nsw i32 %209, 31
  %533 = lshr i32 %532, 5
  %534 = bitcast [4 x i32]* %61 to i8*
  call void @llvm.lifetime.start(i64 16, i8* %534) #0, !noalias !74
  %535 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %528, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %536 = extractvalue %dx.types.ResRet.i32 %535, 0
  %537 = extractvalue %dx.types.ResRet.i32 %535, 1
  %538 = extractvalue %dx.types.ResRet.i32 %535, 2
  %539 = extractvalue %dx.types.ResRet.i32 %535, 3
  %540 = getelementptr inbounds [4 x i32], [4 x i32]* %61, i32 0, i32 0
  store i32 %536, i32* %540, align 4
  %541 = getelementptr inbounds [4 x i32], [4 x i32]* %61, i32 0, i32 1
  store i32 %537, i32* %541, align 4
  %542 = getelementptr inbounds [4 x i32], [4 x i32]* %61, i32 0, i32 2
  store i32 %538, i32* %542, align 4
  %543 = getelementptr inbounds [4 x i32], [4 x i32]* %61, i32 0, i32 3
  store i32 %539, i32* %543, align 4
  %544 = lshr i32 %222, 5
  %545 = getelementptr [4 x i32], [4 x i32]* %61, i32 0, i32 %544
  %546 = load i32, i32* %545, align 4, !tbaa !81, !noalias !74
  %547 = and i32 %221, 31
  %548 = shl i32 1, %547
  %549 = and i32 %546, %548
  %550 = icmp ne i32 %549, 0
  %551 = fsub fast float -0.000000e+00, %462
  %552 = select i1 %550, float %551, float %462
  %553 = lshr i32 %229, 5
  %554 = getelementptr [4 x i32], [4 x i32]* %61, i32 0, i32 %553
  %555 = load i32, i32* %554, align 4, !tbaa !81, !noalias !74
  %556 = and i32 %228, 31
  %557 = shl i32 1, %556
  %558 = and i32 %555, %557
  %559 = icmp ne i32 %558, 0
  %560 = fsub fast float -0.000000e+00, %467
  %561 = select i1 %559, float %560, float %467
  %562 = fadd fast float %561, %552
  %563 = lshr i32 %236, 5
  %564 = getelementptr [4 x i32], [4 x i32]* %61, i32 0, i32 %563
  %565 = load i32, i32* %564, align 4, !tbaa !81, !noalias !74
  %566 = and i32 %235, 31
  %567 = shl i32 1, %566
  %568 = and i32 %565, %567
  %569 = icmp ne i32 %568, 0
  %570 = fsub fast float -0.000000e+00, %472
  %571 = select i1 %569, float %570, float %472
  %572 = fadd fast float %562, %571
  %573 = shl nuw nsw i32 %533, 2
  %574 = add i32 %528, %573
  call void @llvm.lifetime.end(i64 16, i8* %534) #0, !noalias !74
  br label %578

; <label>:575                                     ; preds = %502
  %576 = icmp ne i32 %529, 0
  %577 = select i1 %576, float -1.000000e+00, float 1.000000e+00
  br label %578

; <label>:578                                     ; preds = %575, %531
  %579 = phi i32 [ %574, %531 ], [ %528, %575 ]
  %580 = phi float [ %572, %531 ], [ %577, %575 ]
  %581 = fpext half %476 to float
  %582 = fpext half %477 to float
  %583 = fpext half %478 to float
  %584 = and i32 %208, 2
  %585 = icmp eq i32 %584, 0
  br i1 %585, label %594, label %586

; <label>:586                                     ; preds = %578
  %587 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %579, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %588 = extractvalue %dx.types.ResRet.i32 %587, 0
  %589 = and i32 %588, 65535
  %590 = call float @dx.op.legacyF16ToF32(i32 131, i32 %589)  ; LegacyF16ToF32(value)
  %591 = lshr i32 %588, 16
  %592 = call float @dx.op.legacyF16ToF32(i32 131, i32 %591)  ; LegacyF16ToF32(value)
  %593 = add i32 %579, 4
  br label %662

; <label>:594                                     ; preds = %578
  %595 = shl nuw nsw i32 %222, 2
  %596 = add i32 %579, %595
  %597 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %596, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %598 = extractvalue %dx.types.ResRet.i32 %597, 0
  %599 = and i32 %598, 65535
  %600 = call float @dx.op.legacyF16ToF32(i32 131, i32 %599)  ; LegacyF16ToF32(value)
  %601 = lshr i32 %598, 16
  %602 = call float @dx.op.legacyF16ToF32(i32 131, i32 %601)  ; LegacyF16ToF32(value)
  %603 = shl nuw nsw i32 %229, 2
  %604 = add i32 %579, %603
  %605 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %604, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %606 = extractvalue %dx.types.ResRet.i32 %605, 0
  %607 = and i32 %606, 65535
  %608 = call float @dx.op.legacyF16ToF32(i32 131, i32 %607)  ; LegacyF16ToF32(value)
  %609 = lshr i32 %606, 16
  %610 = call float @dx.op.legacyF16ToF32(i32 131, i32 %609)  ; LegacyF16ToF32(value)
  %611 = shl nuw nsw i32 %236, 2
  %612 = add i32 %579, %611
  %613 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %612, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %614 = extractvalue %dx.types.ResRet.i32 %613, 0
  %615 = and i32 %614, 65535
  %616 = call float @dx.op.legacyF16ToF32(i32 131, i32 %615)  ; LegacyF16ToF32(value)
  %617 = lshr i32 %614, 16
  %618 = call float @dx.op.legacyF16ToF32(i32 131, i32 %617)  ; LegacyF16ToF32(value)
  %619 = fsub fast float %608, %600
  %620 = fsub fast float %616, %600
  %621 = fsub fast float %610, %602
  %622 = fsub fast float %618, %602
  %623 = fmul fast float %622, %619
  %624 = fmul fast float %620, %621
  %625 = fsub fast float %623, %624
  %626 = fdiv fast float 1.000000e+00, %625
  %627 = fmul fast float %622, %626
  %628 = fmul fast float %621, %626
  %629 = fsub fast float -0.000000e+00, %628
  %630 = call float @dx.op.unary.f32(i32 6, float %629)  ; FAbs(value)
  %631 = call float @dx.op.unary.f32(i32 6, float %627)  ; FAbs(value)
  %632 = call float @dx.op.binary.f32(i32 35, float %631, float %630)  ; FMax(a,b)
  %633 = fcmp fast ogt float %632, 0x3F50624DE0000000
  br i1 %633, label %634, label %647

; <label>:634                                     ; preds = %594
  %635 = fpext half %482 to float
  %636 = fpext half %483 to float
  %637 = fpext half %484 to float
  %638 = fmul fast float %635, %629
  %639 = fmul fast float %636, %629
  %640 = fmul fast float %637, %629
  %641 = fmul fast float %627, %581
  %642 = fmul fast float %627, %582
  %643 = fmul fast float %627, %583
  %644 = fadd fast float %641, %638
  %645 = fadd fast float %642, %639
  %646 = fadd fast float %643, %640
  br label %647

; <label>:647                                     ; preds = %634, %594
  %648 = phi float [ %644, %634 ], [ %581, %594 ]
  %649 = phi float [ %645, %634 ], [ %582, %594 ]
  %650 = phi float [ %646, %634 ], [ %583, %594 ]
  %651 = fmul fast float %600, %462
  %652 = fmul fast float %602, %462
  %653 = fmul fast float %608, %467
  %654 = fmul fast float %610, %467
  %655 = fadd fast float %653, %651
  %656 = fadd fast float %654, %652
  %657 = fmul fast float %616, %472
  %658 = fmul fast float %618, %472
  %659 = fadd fast float %655, %657
  %660 = fadd fast float %656, %658
  %661 = add i32 %579, %524
  br label %662

; <label>:662                                     ; preds = %647, %586
  %663 = phi i32 [ %593, %586 ], [ %661, %647 ]
  %664 = phi float [ %581, %586 ], [ %648, %647 ]
  %665 = phi float [ %582, %586 ], [ %649, %647 ]
  %666 = phi float [ %583, %586 ], [ %650, %647 ]
  %667 = phi float [ %590, %586 ], [ %659, %647 ]
  %668 = phi float [ %592, %586 ], [ %660, %647 ]
  %669 = and i32 %208, 512
  %670 = icmp eq i32 %669, 0
  br i1 %670, label %716, label %671

; <label>:671                                     ; preds = %662
  %672 = and i32 %208, 4
  %673 = icmp eq i32 %672, 0
  br i1 %673, label %681, label %674

; <label>:674                                     ; preds = %671
  %675 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %663, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %676 = extractvalue %dx.types.ResRet.i32 %675, 0
  %677 = and i32 %676, 65535
  %678 = call float @dx.op.legacyF16ToF32(i32 131, i32 %677)  ; LegacyF16ToF32(value)
  %679 = lshr i32 %676, 16
  %680 = call float @dx.op.legacyF16ToF32(i32 131, i32 %679)  ; LegacyF16ToF32(value)
  br label %716

; <label>:681                                     ; preds = %671
  %682 = shl nuw nsw i32 %222, 2
  %683 = add i32 %663, %682
  %684 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %683, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %685 = extractvalue %dx.types.ResRet.i32 %684, 0
  %686 = and i32 %685, 65535
  %687 = call float @dx.op.legacyF16ToF32(i32 131, i32 %686)  ; LegacyF16ToF32(value)
  %688 = lshr i32 %685, 16
  %689 = call float @dx.op.legacyF16ToF32(i32 131, i32 %688)  ; LegacyF16ToF32(value)
  %690 = shl nuw nsw i32 %229, 2
  %691 = add i32 %663, %690
  %692 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %691, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %693 = extractvalue %dx.types.ResRet.i32 %692, 0
  %694 = and i32 %693, 65535
  %695 = call float @dx.op.legacyF16ToF32(i32 131, i32 %694)  ; LegacyF16ToF32(value)
  %696 = lshr i32 %693, 16
  %697 = call float @dx.op.legacyF16ToF32(i32 131, i32 %696)  ; LegacyF16ToF32(value)
  %698 = shl nuw nsw i32 %236, 2
  %699 = add i32 %663, %698
  %700 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %122, i32 %699, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %701 = extractvalue %dx.types.ResRet.i32 %700, 0
  %702 = and i32 %701, 65535
  %703 = call float @dx.op.legacyF16ToF32(i32 131, i32 %702)  ; LegacyF16ToF32(value)
  %704 = lshr i32 %701, 16
  %705 = call float @dx.op.legacyF16ToF32(i32 131, i32 %704)  ; LegacyF16ToF32(value)
  %706 = fmul fast float %687, %462
  %707 = fmul fast float %689, %462
  %708 = fmul fast float %695, %467
  %709 = fmul fast float %697, %467
  %710 = fadd fast float %708, %706
  %711 = fadd fast float %709, %707
  %712 = fmul fast float %703, %472
  %713 = fmul fast float %705, %472
  %714 = fadd fast float %710, %712
  %715 = fadd fast float %711, %713
  br label %716

; <label>:716                                     ; preds = %681, %674, %662
  %717 = phi float [ %678, %674 ], [ %714, %681 ], [ %667, %662 ]
  %718 = phi float [ %680, %674 ], [ %715, %681 ], [ %668, %662 ]
  %719 = call float @dx.op.dot3.f32(i32 55, float %515, float %518, float %521, float %515, float %518, float %521)  ; Dot3(ax,ay,az,bx,by,bz)
  %720 = call float @dx.op.unary.f32(i32 25, float %719)  ; Rsqrt(value)
  %721 = fmul fast float %720, %515
  %722 = fmul fast float %720, %518
  %723 = fmul fast float %720, %521
  %724 = call float @dx.op.dot3.f32(i32 55, float %664, float %665, float %666, float %664, float %665, float %666)  ; Dot3(ax,ay,az,bx,by,bz)
  %725 = call float @dx.op.unary.f32(i32 25, float %724)  ; Rsqrt(value)
  %726 = fmul fast float %725, %664
  %727 = fmul fast float %725, %665
  %728 = fmul fast float %725, %666
  %729 = fmul fast float %728, %722
  %730 = fmul fast float %727, %723
  %731 = fsub fast float %729, %730
  %732 = fmul fast float %726, %723
  %733 = fmul fast float %728, %721
  %734 = fsub fast float %732, %733
  %735 = fmul fast float %727, %721
  %736 = fmul fast float %726, %722
  %737 = fsub fast float %735, %736
  %738 = fcmp fast olt float %580, 0.000000e+00
  %739 = fsub fast float -0.000000e+00, %731
  %740 = fsub fast float -0.000000e+00, %734
  %741 = fsub fast float -0.000000e+00, %737
  %742 = select i1 %738, float %739, float %731
  %743 = select i1 %738, float %740, float %734
  %744 = select i1 %738, float %741, float %737
  %745 = fmul fast float %481, %474
  %746 = fmul fast float %480, %475
  %747 = fsub fast float %745, %746
  %748 = fmul fast float %479, %475
  %749 = fmul fast float %481, %473
  %750 = fsub fast float %748, %749
  %751 = fmul fast float %480, %473
  %752 = fmul fast float %479, %474
  %753 = fsub fast float %751, %752
  %754 = call float @dx.op.dot3.f32(i32 55, float %747, float %750, float %753, float %747, float %750, float %753)  ; Dot3(ax,ay,az,bx,by,bz)
  %755 = call float @dx.op.unary.f32(i32 25, float %754)  ; Rsqrt(value)
  %756 = fmul fast float %755, %747
  %757 = fmul fast float %755, %750
  %758 = fmul fast float %755, %753
  %759 = call float @dx.op.dot3.f32(i32 55, float %756, float %757, float %758, float %201, float %202, float %203)  ; Dot3(ax,ay,az,bx,by,bz)
  %760 = fcmp fast ogt float %759, 0.000000e+00
  %761 = select i1 %760, float -1.000000e+00, float 1.000000e+00
  %762 = fmul fast float %761, %721
  %763 = fmul fast float %761, %722
  %764 = fmul fast float %761, %723
  %765 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %766 = extractvalue %dx.types.CBufRet.f32 %765, 3
  %767 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %768 = extractvalue %dx.types.CBufRet.f32 %767, 3
  %769 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %770 = extractvalue %dx.types.CBufRet.f32 %769, 3
  %771 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %772 = extractvalue %dx.types.CBufRet.f32 %771, 3
  %773 = fmul fast float %766, %485
  %774 = call float @dx.op.tertiary.f32(i32 46, float %486, float %768, float %773)  ; FMad(a,b,c)
  %775 = call float @dx.op.tertiary.f32(i32 46, float %487, float %770, float %774)  ; FMad(a,b,c)
  %776 = fadd fast float %775, %772
  %777 = fptoui float %59 to i32
  %778 = fptoui float %60 to i32
  %779 = and i32 %777, 15
  %780 = shl i32 %778, 4
  %781 = or i32 %780, %779
  %782 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %57, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %783 = extractvalue %dx.types.CBufRet.i32 %782, 1
  %784 = add i32 %783, %781
  %785 = shl i32 %784, 24
  %786 = lshr i32 %139, 8
  %787 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 12, i32 4 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=4>
  %788 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %787, i32 %786, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %789 = extractvalue %dx.types.ResRet.i32 %788, 0
  %790 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %789, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %791 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %790, %dx.types.ResourceProperties { i32 13, i32 32768 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %792 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %793 = extractvalue %dx.types.CBufRet.i32 %792, 0
  %794 = extractvalue %dx.types.CBufRet.i32 %792, 1
  %795 = extractvalue %dx.types.CBufRet.i32 %792, 2
  %796 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %797 = extractvalue %dx.types.CBufRet.i32 %796, 0
  %798 = extractvalue %dx.types.CBufRet.i32 %796, 1
  %799 = extractvalue %dx.types.CBufRet.i32 %796, 2
  %800 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %801 = extractvalue %dx.types.CBufRet.i32 %800, 0
  %802 = extractvalue %dx.types.CBufRet.i32 %800, 1
  %803 = extractvalue %dx.types.CBufRet.i32 %800, 2
  %804 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %805 = extractvalue %dx.types.CBufRet.i32 %804, 0
  %806 = extractvalue %dx.types.CBufRet.i32 %804, 1
  %807 = extractvalue %dx.types.CBufRet.i32 %804, 2
  %808 = extractvalue %dx.types.CBufRet.i32 %804, 3
  %809 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %810 = extractvalue %dx.types.CBufRet.i32 %809, 0
  %811 = extractvalue %dx.types.CBufRet.i32 %809, 1
  %812 = extractvalue %dx.types.CBufRet.i32 %809, 2
  %813 = extractvalue %dx.types.CBufRet.i32 %809, 3
  %814 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %815 = extractvalue %dx.types.CBufRet.i32 %814, 0
  %816 = extractvalue %dx.types.CBufRet.i32 %814, 1
  %817 = extractvalue %dx.types.CBufRet.i32 %814, 2
  %818 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %819 = extractvalue %dx.types.CBufRet.i32 %818, 0
  %820 = extractvalue %dx.types.CBufRet.i32 %818, 1
  %821 = extractvalue %dx.types.CBufRet.i32 %818, 2
  %822 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %823 = extractvalue %dx.types.CBufRet.i32 %822, 0
  %824 = extractvalue %dx.types.CBufRet.i32 %822, 1
  %825 = extractvalue %dx.types.CBufRet.i32 %822, 2
  %826 = extractvalue %dx.types.CBufRet.i32 %822, 3
  %827 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %828 = extractvalue %dx.types.CBufRet.i32 %827, 0
  %829 = extractvalue %dx.types.CBufRet.i32 %827, 1
  %830 = extractvalue %dx.types.CBufRet.i32 %827, 2
  %831 = extractvalue %dx.types.CBufRet.i32 %827, 3
  %832 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %833 = extractvalue %dx.types.CBufRet.i32 %832, 0
  %834 = extractvalue %dx.types.CBufRet.i32 %832, 1
  %835 = extractvalue %dx.types.CBufRet.i32 %832, 2
  %836 = extractvalue %dx.types.CBufRet.i32 %832, 3
  %837 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %838 = extractvalue %dx.types.CBufRet.i32 %837, 0
  %839 = extractvalue %dx.types.CBufRet.i32 %837, 1
  %840 = extractvalue %dx.types.CBufRet.i32 %837, 2
  %841 = extractvalue %dx.types.CBufRet.i32 %837, 3
  %842 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %843 = extractvalue %dx.types.CBufRet.i32 %842, 0
  %844 = extractvalue %dx.types.CBufRet.i32 %842, 1
  %845 = extractvalue %dx.types.CBufRet.i32 %842, 2
  %846 = extractvalue %dx.types.CBufRet.i32 %842, 3
  %847 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %848 = extractvalue %dx.types.CBufRet.i32 %847, 0
  %849 = extractvalue %dx.types.CBufRet.i32 %847, 1
  %850 = extractvalue %dx.types.CBufRet.i32 %847, 2
  %851 = extractvalue %dx.types.CBufRet.i32 %847, 3
  %852 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %853 = extractvalue %dx.types.CBufRet.i32 %852, 0
  %854 = extractvalue %dx.types.CBufRet.i32 %852, 1
  %855 = extractvalue %dx.types.CBufRet.i32 %852, 2
  %856 = extractvalue %dx.types.CBufRet.i32 %852, 3
  %857 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %858 = extractvalue %dx.types.CBufRet.i32 %857, 0
  %859 = extractvalue %dx.types.CBufRet.i32 %857, 1
  %860 = extractvalue %dx.types.CBufRet.i32 %857, 2
  %861 = extractvalue %dx.types.CBufRet.i32 %857, 3
  %862 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %863 = extractvalue %dx.types.CBufRet.i32 %862, 0
  %864 = extractvalue %dx.types.CBufRet.i32 %862, 1
  %865 = extractvalue %dx.types.CBufRet.i32 %862, 2
  %866 = extractvalue %dx.types.CBufRet.i32 %862, 3
  %867 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %868 = extractvalue %dx.types.CBufRet.i32 %867, 0
  %869 = extractvalue %dx.types.CBufRet.i32 %867, 1
  %870 = extractvalue %dx.types.CBufRet.i32 %867, 2
  %871 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %872 = extractvalue %dx.types.CBufRet.i32 %871, 0
  %873 = extractvalue %dx.types.CBufRet.i32 %871, 1
  %874 = extractvalue %dx.types.CBufRet.i32 %871, 2
  %875 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %876 = extractvalue %dx.types.CBufRet.i32 %875, 0
  %877 = extractvalue %dx.types.CBufRet.i32 %875, 1
  %878 = extractvalue %dx.types.CBufRet.i32 %875, 2
  %879 = extractvalue %dx.types.CBufRet.i32 %875, 3
  %880 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %881 = extractvalue %dx.types.CBufRet.i32 %880, 0
  %882 = extractvalue %dx.types.CBufRet.i32 %880, 1
  %883 = extractvalue %dx.types.CBufRet.i32 %880, 2
  %884 = extractvalue %dx.types.CBufRet.i32 %880, 3
  %885 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %886 = extractvalue %dx.types.CBufRet.i32 %885, 0
  %887 = extractvalue %dx.types.CBufRet.i32 %885, 3
  %888 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %889 = extractvalue %dx.types.CBufRet.i32 %888, 2
  %890 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %891 = extractvalue %dx.types.CBufRet.i32 %890, 1
  %892 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 25)  ; CBufferLoadLegacy(handle,regIndex)
  %893 = extractvalue %dx.types.CBufRet.i32 %892, 0
  %894 = extractvalue %dx.types.CBufRet.i32 %892, 1
  %895 = extractvalue %dx.types.CBufRet.i32 %892, 2
  %896 = extractvalue %dx.types.CBufRet.i32 %892, 3
  %897 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %898 = extractvalue %dx.types.CBufRet.i32 %897, 0
  %899 = extractvalue %dx.types.CBufRet.i32 %897, 1
  %900 = extractvalue %dx.types.CBufRet.i32 %897, 2
  %901 = extractvalue %dx.types.CBufRet.i32 %897, 3
  %902 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %903 = extractvalue %dx.types.CBufRet.i32 %902, 0
  %904 = extractvalue %dx.types.CBufRet.i32 %902, 1
  %905 = extractvalue %dx.types.CBufRet.i32 %902, 2
  %906 = extractvalue %dx.types.CBufRet.i32 %902, 3
  %907 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %908 = extractvalue %dx.types.CBufRet.i32 %907, 0
  %909 = extractvalue %dx.types.CBufRet.i32 %907, 1
  %910 = extractvalue %dx.types.CBufRet.i32 %907, 2
  %911 = extractvalue %dx.types.CBufRet.i32 %907, 3
  %912 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %913 = extractvalue %dx.types.CBufRet.i32 %912, 0
  %914 = extractvalue %dx.types.CBufRet.i32 %912, 1
  %915 = extractvalue %dx.types.CBufRet.i32 %912, 2
  %916 = extractvalue %dx.types.CBufRet.i32 %912, 3
  %917 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %918 = extractvalue %dx.types.CBufRet.i32 %917, 0
  %919 = extractvalue %dx.types.CBufRet.i32 %917, 1
  %920 = extractvalue %dx.types.CBufRet.i32 %917, 2
  %921 = extractvalue %dx.types.CBufRet.i32 %917, 3
  %922 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %923 = extractvalue %dx.types.CBufRet.i32 %922, 0
  %924 = extractvalue %dx.types.CBufRet.i32 %922, 1
  %925 = extractvalue %dx.types.CBufRet.i32 %922, 2
  %926 = extractvalue %dx.types.CBufRet.i32 %922, 3
  %927 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %928 = extractvalue %dx.types.CBufRet.i32 %927, 0
  %929 = extractvalue %dx.types.CBufRet.i32 %927, 1
  %930 = extractvalue %dx.types.CBufRet.i32 %927, 2
  %931 = extractvalue %dx.types.CBufRet.i32 %927, 3
  %932 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %933 = extractvalue %dx.types.CBufRet.i32 %932, 0
  %934 = extractvalue %dx.types.CBufRet.i32 %932, 1
  %935 = extractvalue %dx.types.CBufRet.i32 %932, 2
  %936 = extractvalue %dx.types.CBufRet.i32 %932, 3
  %937 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %938 = extractvalue %dx.types.CBufRet.i32 %937, 2
  %939 = extractvalue %dx.types.CBufRet.i32 %937, 3
  %940 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %941 = extractvalue %dx.types.CBufRet.i32 %940, 0
  %942 = extractvalue %dx.types.CBufRet.i32 %940, 2
  %943 = extractvalue %dx.types.CBufRet.i32 %940, 3
  %944 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %945 = extractvalue %dx.types.CBufRet.i32 %944, 0
  %946 = extractvalue %dx.types.CBufRet.i32 %944, 1
  %947 = extractvalue %dx.types.CBufRet.i32 %944, 2
  %948 = extractvalue %dx.types.CBufRet.i32 %944, 3
  %949 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %950 = extractvalue %dx.types.CBufRet.i32 %949, 0
  %951 = extractvalue %dx.types.CBufRet.i32 %949, 1
  %952 = extractvalue %dx.types.CBufRet.i32 %949, 2
  %953 = extractvalue %dx.types.CBufRet.i32 %949, 3
  %954 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %955 = extractvalue %dx.types.CBufRet.i32 %954, 0
  %956 = extractvalue %dx.types.CBufRet.i32 %954, 1
  %957 = extractvalue %dx.types.CBufRet.i32 %954, 3
  %958 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %959 = extractvalue %dx.types.CBufRet.i32 %958, 0
  %960 = extractvalue %dx.types.CBufRet.i32 %958, 1
  %961 = extractvalue %dx.types.CBufRet.i32 %958, 2
  %962 = extractvalue %dx.types.CBufRet.i32 %958, 3
  %963 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %964 = extractvalue %dx.types.CBufRet.i32 %963, 0
  %965 = extractvalue %dx.types.CBufRet.i32 %963, 1
  %966 = extractvalue %dx.types.CBufRet.i32 %963, 2
  %967 = extractvalue %dx.types.CBufRet.i32 %963, 3
  %968 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %969 = extractvalue %dx.types.CBufRet.i32 %968, 0
  %970 = extractvalue %dx.types.CBufRet.i32 %968, 1
  %971 = extractvalue %dx.types.CBufRet.i32 %968, 2
  %972 = extractvalue %dx.types.CBufRet.i32 %968, 3
  %973 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %974 = extractvalue %dx.types.CBufRet.i32 %973, 0
  %975 = extractvalue %dx.types.CBufRet.i32 %973, 1
  %976 = extractvalue %dx.types.CBufRet.i32 %973, 2
  %977 = extractvalue %dx.types.CBufRet.i32 %973, 3
  %978 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %979 = extractvalue %dx.types.CBufRet.i32 %978, 0
  %980 = extractvalue %dx.types.CBufRet.i32 %978, 1
  %981 = extractvalue %dx.types.CBufRet.i32 %978, 2
  %982 = extractvalue %dx.types.CBufRet.i32 %978, 3
  %983 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %984 = extractvalue %dx.types.CBufRet.i32 %983, 0
  %985 = extractvalue %dx.types.CBufRet.i32 %983, 1
  %986 = extractvalue %dx.types.CBufRet.i32 %983, 2
  %987 = extractvalue %dx.types.CBufRet.i32 %983, 3
  %988 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 45)  ; CBufferLoadLegacy(handle,regIndex)
  %989 = extractvalue %dx.types.CBufRet.i32 %988, 0
  %990 = extractvalue %dx.types.CBufRet.i32 %988, 1
  %991 = extractvalue %dx.types.CBufRet.i32 %988, 2
  %992 = extractvalue %dx.types.CBufRet.i32 %988, 3
  %993 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 46)  ; CBufferLoadLegacy(handle,regIndex)
  %994 = extractvalue %dx.types.CBufRet.i32 %993, 0
  %995 = extractvalue %dx.types.CBufRet.i32 %993, 1
  %996 = extractvalue %dx.types.CBufRet.i32 %993, 2
  %997 = extractvalue %dx.types.CBufRet.i32 %993, 3
  %998 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 47)  ; CBufferLoadLegacy(handle,regIndex)
  %999 = extractvalue %dx.types.CBufRet.i32 %998, 0
  %1000 = extractvalue %dx.types.CBufRet.i32 %998, 1
  %1001 = extractvalue %dx.types.CBufRet.i32 %998, 2
  %1002 = extractvalue %dx.types.CBufRet.i32 %998, 3
  %1003 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 48)  ; CBufferLoadLegacy(handle,regIndex)
  %1004 = extractvalue %dx.types.CBufRet.i32 %1003, 0
  %1005 = extractvalue %dx.types.CBufRet.i32 %1003, 1
  %1006 = extractvalue %dx.types.CBufRet.i32 %1003, 2
  %1007 = extractvalue %dx.types.CBufRet.i32 %1003, 3
  %1008 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 49)  ; CBufferLoadLegacy(handle,regIndex)
  %1009 = extractvalue %dx.types.CBufRet.i32 %1008, 0
  %1010 = extractvalue %dx.types.CBufRet.i32 %1008, 1
  %1011 = extractvalue %dx.types.CBufRet.i32 %1008, 2
  %1012 = extractvalue %dx.types.CBufRet.i32 %1008, 3
  %1013 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 50)  ; CBufferLoadLegacy(handle,regIndex)
  %1014 = extractvalue %dx.types.CBufRet.i32 %1013, 0
  %1015 = extractvalue %dx.types.CBufRet.i32 %1013, 1
  %1016 = extractvalue %dx.types.CBufRet.i32 %1013, 2
  %1017 = extractvalue %dx.types.CBufRet.i32 %1013, 3
  %1018 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 51)  ; CBufferLoadLegacy(handle,regIndex)
  %1019 = extractvalue %dx.types.CBufRet.i32 %1018, 0
  %1020 = extractvalue %dx.types.CBufRet.i32 %1018, 1
  %1021 = extractvalue %dx.types.CBufRet.i32 %1018, 2
  %1022 = extractvalue %dx.types.CBufRet.i32 %1018, 3
  %1023 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 52)  ; CBufferLoadLegacy(handle,regIndex)
  %1024 = extractvalue %dx.types.CBufRet.i32 %1023, 0
  %1025 = extractvalue %dx.types.CBufRet.i32 %1023, 1
  %1026 = extractvalue %dx.types.CBufRet.i32 %1023, 2
  %1027 = extractvalue %dx.types.CBufRet.i32 %1023, 3
  %1028 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 53)  ; CBufferLoadLegacy(handle,regIndex)
  %1029 = extractvalue %dx.types.CBufRet.i32 %1028, 0
  %1030 = extractvalue %dx.types.CBufRet.i32 %1028, 1
  %1031 = extractvalue %dx.types.CBufRet.i32 %1028, 2
  %1032 = extractvalue %dx.types.CBufRet.i32 %1028, 3
  %1033 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 54)  ; CBufferLoadLegacy(handle,regIndex)
  %1034 = extractvalue %dx.types.CBufRet.i32 %1033, 0
  %1035 = extractvalue %dx.types.CBufRet.i32 %1033, 1
  %1036 = extractvalue %dx.types.CBufRet.i32 %1033, 2
  %1037 = extractvalue %dx.types.CBufRet.i32 %1033, 3
  %1038 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 55)  ; CBufferLoadLegacy(handle,regIndex)
  %1039 = extractvalue %dx.types.CBufRet.i32 %1038, 0
  %1040 = extractvalue %dx.types.CBufRet.i32 %1038, 1
  %1041 = extractvalue %dx.types.CBufRet.i32 %1038, 2
  %1042 = extractvalue %dx.types.CBufRet.i32 %1038, 3
  %1043 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 56)  ; CBufferLoadLegacy(handle,regIndex)
  %1044 = extractvalue %dx.types.CBufRet.i32 %1043, 0
  %1045 = extractvalue %dx.types.CBufRet.i32 %1043, 1
  %1046 = extractvalue %dx.types.CBufRet.i32 %1043, 2
  %1047 = extractvalue %dx.types.CBufRet.i32 %1043, 3
  %1048 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 57)  ; CBufferLoadLegacy(handle,regIndex)
  %1049 = extractvalue %dx.types.CBufRet.i32 %1048, 0
  %1050 = extractvalue %dx.types.CBufRet.i32 %1048, 1
  %1051 = extractvalue %dx.types.CBufRet.i32 %1048, 2
  %1052 = extractvalue %dx.types.CBufRet.i32 %1048, 3
  %1053 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %791, i32 58)  ; CBufferLoadLegacy(handle,regIndex)
  %1054 = extractvalue %dx.types.CBufRet.i32 %1053, 0
  %1055 = bitcast i32 %793 to float
  %1056 = bitcast i32 %794 to float
  %1057 = bitcast i32 %795 to float
  %1058 = bitcast i32 %797 to float
  %1059 = bitcast i32 %798 to float
  %1060 = bitcast i32 %799 to float
  %1061 = bitcast i32 %801 to float
  %1062 = bitcast i32 %802 to float
  %1063 = bitcast i32 %803 to float
  %1064 = bitcast i32 %805 to float
  %1065 = bitcast i32 %806 to float
  %1066 = bitcast i32 %807 to float
  %1067 = bitcast i32 %808 to float
  %1068 = bitcast i32 %810 to float
  %1069 = bitcast i32 %811 to float
  %1070 = bitcast i32 %812 to float
  %1071 = bitcast i32 %813 to float
  %1072 = bitcast i32 %815 to float
  %1073 = bitcast i32 %816 to float
  %1074 = bitcast i32 %817 to float
  %1075 = bitcast i32 %819 to float
  %1076 = bitcast i32 %820 to float
  %1077 = bitcast i32 %821 to float
  %1078 = bitcast i32 %823 to float
  %1079 = bitcast i32 %824 to float
  %1080 = bitcast i32 %825 to float
  %1081 = bitcast i32 %826 to float
  %1082 = bitcast i32 %828 to float
  %1083 = bitcast i32 %829 to float
  %1084 = bitcast i32 %830 to float
  %1085 = bitcast i32 %831 to float
  %1086 = bitcast i32 %833 to float
  %1087 = bitcast i32 %834 to float
  %1088 = bitcast i32 %835 to float
  %1089 = bitcast i32 %836 to float
  %1090 = bitcast i32 %838 to float
  %1091 = bitcast i32 %839 to float
  %1092 = bitcast i32 %840 to float
  %1093 = bitcast i32 %841 to float
  %1094 = bitcast i32 %843 to float
  %1095 = bitcast i32 %844 to float
  %1096 = bitcast i32 %845 to float
  %1097 = bitcast i32 %846 to float
  %1098 = bitcast i32 %848 to float
  %1099 = bitcast i32 %849 to float
  %1100 = bitcast i32 %850 to float
  %1101 = bitcast i32 %851 to float
  %1102 = bitcast i32 %853 to float
  %1103 = bitcast i32 %854 to float
  %1104 = bitcast i32 %855 to float
  %1105 = bitcast i32 %856 to float
  %1106 = bitcast i32 %858 to float
  %1107 = bitcast i32 %859 to float
  %1108 = bitcast i32 %860 to float
  %1109 = bitcast i32 %861 to float
  %1110 = bitcast i32 %863 to float
  %1111 = bitcast i32 %864 to float
  %1112 = bitcast i32 %865 to float
  %1113 = bitcast i32 %866 to float
  %1114 = bitcast i32 %868 to float
  %1115 = bitcast i32 %869 to float
  %1116 = bitcast i32 %870 to float
  %1117 = bitcast i32 %872 to float
  %1118 = bitcast i32 %873 to float
  %1119 = bitcast i32 %874 to float
  %1120 = bitcast i32 %876 to float
  %1121 = bitcast i32 %877 to float
  %1122 = bitcast i32 %878 to float
  %1123 = bitcast i32 %879 to float
  %1124 = bitcast i32 %881 to float
  %1125 = bitcast i32 %882 to float
  %1126 = bitcast i32 %883 to float
  %1127 = bitcast i32 %884 to float
  %1128 = bitcast i32 %886 to float
  %1129 = bitcast i32 %887 to float
  %1130 = bitcast i32 %889 to float
  %1131 = bitcast i32 %891 to float
  %1132 = bitcast i32 %893 to float
  %1133 = bitcast i32 %894 to float
  %1134 = bitcast i32 %895 to float
  %1135 = bitcast i32 %896 to float
  %1136 = bitcast i32 %898 to float
  %1137 = bitcast i32 %899 to float
  %1138 = bitcast i32 %900 to float
  %1139 = bitcast i32 %901 to float
  %1140 = bitcast i32 %903 to float
  %1141 = bitcast i32 %904 to float
  %1142 = bitcast i32 %905 to float
  %1143 = bitcast i32 %906 to float
  %1144 = bitcast i32 %908 to float
  %1145 = bitcast i32 %909 to float
  %1146 = bitcast i32 %910 to float
  %1147 = bitcast i32 %911 to float
  %1148 = bitcast i32 %913 to float
  %1149 = bitcast i32 %914 to float
  %1150 = bitcast i32 %915 to float
  %1151 = bitcast i32 %916 to float
  %1152 = bitcast i32 %918 to float
  %1153 = bitcast i32 %919 to float
  %1154 = bitcast i32 %920 to float
  %1155 = bitcast i32 %921 to float
  %1156 = bitcast i32 %923 to float
  %1157 = bitcast i32 %924 to float
  %1158 = bitcast i32 %925 to float
  %1159 = bitcast i32 %926 to float
  %1160 = bitcast i32 %928 to float
  %1161 = bitcast i32 %929 to float
  %1162 = bitcast i32 %930 to float
  %1163 = bitcast i32 %931 to float
  %1164 = bitcast i32 %933 to float
  %1165 = bitcast i32 %934 to float
  %1166 = bitcast i32 %935 to float
  %1167 = bitcast i32 %936 to float
  %1168 = bitcast i32 %938 to float
  %1169 = bitcast i32 %939 to float
  %1170 = bitcast i32 %941 to float
  %1171 = bitcast i32 %942 to float
  %1172 = bitcast i32 %943 to float
  %1173 = bitcast i32 %945 to float
  %1174 = bitcast i32 %946 to float
  %1175 = bitcast i32 %947 to float
  %1176 = bitcast i32 %948 to float
  %1177 = bitcast i32 %950 to float
  %1178 = bitcast i32 %951 to float
  %1179 = bitcast i32 %952 to float
  %1180 = bitcast i32 %953 to float
  %1181 = bitcast i32 %955 to float
  %1182 = bitcast i32 %956 to float
  %1183 = bitcast i32 %957 to float
  %1184 = bitcast i32 %959 to float
  %1185 = bitcast i32 %960 to float
  %1186 = bitcast i32 %961 to float
  %1187 = bitcast i32 %962 to float
  %1188 = bitcast i32 %964 to float
  %1189 = bitcast i32 %965 to float
  %1190 = bitcast i32 %966 to float
  %1191 = bitcast i32 %967 to float
  %1192 = bitcast i32 %969 to float
  %1193 = bitcast i32 %970 to float
  %1194 = bitcast i32 %971 to float
  %1195 = bitcast i32 %972 to float
  %1196 = bitcast i32 %974 to float
  %1197 = bitcast i32 %975 to float
  %1198 = bitcast i32 %976 to float
  %1199 = bitcast i32 %977 to float
  %1200 = bitcast i32 %979 to float
  %1201 = bitcast i32 %980 to float
  %1202 = bitcast i32 %981 to float
  %1203 = bitcast i32 %982 to float
  %1204 = bitcast i32 %984 to float
  %1205 = bitcast i32 %985 to float
  %1206 = bitcast i32 %986 to float
  %1207 = bitcast i32 %987 to float
  %1208 = bitcast i32 %989 to float
  %1209 = bitcast i32 %990 to float
  %1210 = bitcast i32 %991 to float
  %1211 = bitcast i32 %992 to float
  %1212 = bitcast i32 %994 to float
  %1213 = bitcast i32 %995 to float
  %1214 = bitcast i32 %996 to float
  %1215 = bitcast i32 %997 to float
  %1216 = bitcast i32 %999 to float
  %1217 = bitcast i32 %1000 to float
  %1218 = bitcast i32 %1001 to float
  %1219 = bitcast i32 %1002 to float
  %1220 = bitcast i32 %1004 to float
  %1221 = bitcast i32 %1005 to float
  %1222 = bitcast i32 %1006 to float
  %1223 = bitcast i32 %1007 to float
  %1224 = bitcast i32 %1009 to float
  %1225 = bitcast i32 %1010 to float
  %1226 = bitcast i32 %1011 to float
  %1227 = bitcast i32 %1012 to float
  %1228 = bitcast i32 %1014 to float
  %1229 = bitcast i32 %1015 to float
  %1230 = bitcast i32 %1016 to float
  %1231 = bitcast i32 %1017 to float
  %1232 = bitcast i32 %1019 to float
  %1233 = bitcast i32 %1020 to float
  %1234 = bitcast i32 %1021 to float
  %1235 = bitcast i32 %1022 to float
  %1236 = bitcast i32 %1024 to float
  %1237 = bitcast i32 %1025 to float
  %1238 = bitcast i32 %1026 to float
  %1239 = bitcast i32 %1027 to float
  %1240 = bitcast i32 %1029 to float
  %1241 = bitcast i32 %1030 to float
  %1242 = bitcast i32 %1031 to float
  %1243 = bitcast i32 %1032 to float
  %1244 = bitcast i32 %1034 to float
  %1245 = bitcast i32 %1035 to float
  %1246 = bitcast i32 %1036 to float
  %1247 = bitcast i32 %1037 to float
  %1248 = bitcast i32 %1039 to float
  %1249 = bitcast i32 %1040 to float
  %1250 = bitcast i32 %1041 to float
  %1251 = bitcast i32 %1042 to float
  %1252 = bitcast i32 %1044 to float
  %1253 = bitcast i32 %1045 to float
  %1254 = bitcast i32 %1046 to float
  %1255 = bitcast i32 %1047 to float
  %1256 = bitcast i32 %1049 to float
  %1257 = bitcast i32 %1050 to float
  %1258 = bitcast i32 %1051 to float
  %1259 = bitcast i32 %1052 to float
  %1260 = bitcast i32 %1054 to float
  %1261 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 12, i32 4 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=4>
  %1262 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1261, i32 %786, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1263 = extractvalue %dx.types.ResRet.i32 %1262, 0
  %1264 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1263, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1265 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1264, %dx.types.ResourceProperties { i32 13, i32 32768 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %1266 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 59)  ; CBufferLoadLegacy(handle,regIndex)
  %1267 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 82)  ; CBufferLoadLegacy(handle,regIndex)
  %1268 = extractvalue %dx.types.CBufRet.i32 %1267, 0
  %1269 = extractvalue %dx.types.CBufRet.i32 %1267, 1
  %1270 = extractvalue %dx.types.CBufRet.i32 %1267, 2
  %1271 = extractvalue %dx.types.CBufRet.i32 %1267, 3
  %1272 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 60)  ; CBufferLoadLegacy(handle,regIndex)
  %1273 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 83)  ; CBufferLoadLegacy(handle,regIndex)
  %1274 = extractvalue %dx.types.CBufRet.i32 %1273, 0
  %1275 = extractvalue %dx.types.CBufRet.i32 %1273, 1
  %1276 = extractvalue %dx.types.CBufRet.i32 %1273, 2
  %1277 = extractvalue %dx.types.CBufRet.i32 %1273, 3
  %1278 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 61)  ; CBufferLoadLegacy(handle,regIndex)
  %1279 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 84)  ; CBufferLoadLegacy(handle,regIndex)
  %1280 = extractvalue %dx.types.CBufRet.i32 %1279, 0
  %1281 = extractvalue %dx.types.CBufRet.i32 %1279, 1
  %1282 = extractvalue %dx.types.CBufRet.i32 %1279, 2
  %1283 = extractvalue %dx.types.CBufRet.i32 %1279, 3
  %1284 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 62)  ; CBufferLoadLegacy(handle,regIndex)
  %1285 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 85)  ; CBufferLoadLegacy(handle,regIndex)
  %1286 = extractvalue %dx.types.CBufRet.i32 %1285, 0
  %1287 = extractvalue %dx.types.CBufRet.i32 %1285, 1
  %1288 = extractvalue %dx.types.CBufRet.i32 %1285, 2
  %1289 = extractvalue %dx.types.CBufRet.i32 %1285, 3
  %1290 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 63)  ; CBufferLoadLegacy(handle,regIndex)
  %1291 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 86)  ; CBufferLoadLegacy(handle,regIndex)
  %1292 = extractvalue %dx.types.CBufRet.i32 %1291, 0
  %1293 = extractvalue %dx.types.CBufRet.i32 %1291, 1
  %1294 = extractvalue %dx.types.CBufRet.i32 %1291, 2
  %1295 = extractvalue %dx.types.CBufRet.i32 %1291, 3
  %1296 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 64)  ; CBufferLoadLegacy(handle,regIndex)
  %1297 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 87)  ; CBufferLoadLegacy(handle,regIndex)
  %1298 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1299 = extractvalue %dx.types.CBufRet.i32 %1297, 0
  %1300 = extractvalue %dx.types.CBufRet.i32 %1298, 0
  %1301 = extractvalue %dx.types.CBufRet.i32 %1298, 1
  %1302 = extractvalue %dx.types.CBufRet.i32 %1298, 2
  %1303 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 65)  ; CBufferLoadLegacy(handle,regIndex)
  %1304 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1265, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1305 = extractvalue %dx.types.CBufRet.i32 %1304, 3
  %1306 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1268, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1307 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1306, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1308 = and i32 %784, 255
  %1309 = icmp eq i32 %1308, 0
  %1310 = and i32 %1268, 65535
  %1311 = select i1 %1309, i32 %1310, i32 0
  %1312 = or i32 %785, %1311
  %1313 = or i32 %1312, 16711680
  %1314 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1269, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1315 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1314, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1316 = icmp eq i32 %1308, 1
  br i1 %1316, label %1317, label %1321

; <label>:1317                                    ; preds = %716
  %1318 = and i32 %1269, 65535
  %1319 = and i32 %1313, -65536
  %1320 = or i32 %1319, %1318
  br label %1321

; <label>:1321                                    ; preds = %1317, %716
  %1322 = phi i32 [ %1320, %1317 ], [ %1313, %716 ]
  %1323 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1270, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1324 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1323, %dx.types.ResourceProperties { i32 7, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<4xF32>
  %1325 = and i32 %1322, -16777216
  %1326 = icmp eq i32 %1325, 33554432
  br i1 %1326, label %1327, label %1331

; <label>:1327                                    ; preds = %1321
  %1328 = and i32 %1270, 65535
  %1329 = and i32 %1322, -65536
  %1330 = or i32 %1329, %1328
  br label %1331

; <label>:1331                                    ; preds = %1327, %1321
  %1332 = phi i32 [ %1330, %1327 ], [ %1322, %1321 ]
  %1333 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1271, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1334 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1333, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1335 = and i32 %1332, -16777216
  %1336 = icmp eq i32 %1335, 50331648
  br i1 %1336, label %1337, label %1341

; <label>:1337                                    ; preds = %1331
  %1338 = and i32 %1271, 65535
  %1339 = and i32 %1332, -65536
  %1340 = or i32 %1339, %1338
  br label %1341

; <label>:1341                                    ; preds = %1337, %1331
  %1342 = phi i32 [ %1340, %1337 ], [ %1332, %1331 ]
  %1343 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1274, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1344 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1343, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1345 = and i32 %1342, -16777216
  %1346 = icmp eq i32 %1345, 67108864
  br i1 %1346, label %1347, label %1351

; <label>:1347                                    ; preds = %1341
  %1348 = and i32 %1274, 65535
  %1349 = and i32 %1342, -65536
  %1350 = or i32 %1349, %1348
  br label %1351

; <label>:1351                                    ; preds = %1347, %1341
  %1352 = phi i32 [ %1350, %1347 ], [ %1342, %1341 ]
  %1353 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1275, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1354 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1353, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1355 = and i32 %1352, -16777216
  %1356 = icmp eq i32 %1355, 83886080
  br i1 %1356, label %1357, label %1361

; <label>:1357                                    ; preds = %1351
  %1358 = and i32 %1275, 65535
  %1359 = and i32 %1352, -65536
  %1360 = or i32 %1359, %1358
  br label %1361

; <label>:1361                                    ; preds = %1357, %1351
  %1362 = phi i32 [ %1360, %1357 ], [ %1352, %1351 ]
  %1363 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1276, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1364 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1363, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1365 = and i32 %1362, -16777216
  %1366 = icmp eq i32 %1365, 100663296
  br i1 %1366, label %1367, label %1371

; <label>:1367                                    ; preds = %1361
  %1368 = and i32 %1276, 65535
  %1369 = and i32 %1362, -65536
  %1370 = or i32 %1369, %1368
  br label %1371

; <label>:1371                                    ; preds = %1367, %1361
  %1372 = phi i32 [ %1370, %1367 ], [ %1362, %1361 ]
  %1373 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1277, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1374 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1373, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1375 = and i32 %1372, -16777216
  %1376 = icmp eq i32 %1375, 117440512
  br i1 %1376, label %1377, label %1381

; <label>:1377                                    ; preds = %1371
  %1378 = and i32 %1277, 65535
  %1379 = and i32 %1372, -65536
  %1380 = or i32 %1379, %1378
  br label %1381

; <label>:1381                                    ; preds = %1377, %1371
  %1382 = phi i32 [ %1380, %1377 ], [ %1372, %1371 ]
  %1383 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1280, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1384 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1383, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1385 = and i32 %1382, -16777216
  %1386 = icmp eq i32 %1385, 134217728
  br i1 %1386, label %1387, label %1391

; <label>:1387                                    ; preds = %1381
  %1388 = and i32 %1280, 65535
  %1389 = and i32 %1382, -65536
  %1390 = or i32 %1389, %1388
  br label %1391

; <label>:1391                                    ; preds = %1387, %1381
  %1392 = phi i32 [ %1390, %1387 ], [ %1382, %1381 ]
  %1393 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1281, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1394 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1393, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1395 = and i32 %1392, -16777216
  %1396 = icmp eq i32 %1395, 150994944
  br i1 %1396, label %1397, label %1401

; <label>:1397                                    ; preds = %1391
  %1398 = and i32 %1281, 65535
  %1399 = and i32 %1392, -65536
  %1400 = or i32 %1399, %1398
  br label %1401

; <label>:1401                                    ; preds = %1397, %1391
  %1402 = phi i32 [ %1400, %1397 ], [ %1392, %1391 ]
  %1403 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1282, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1404 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1403, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1405 = and i32 %1402, -16777216
  %1406 = icmp eq i32 %1405, 167772160
  br i1 %1406, label %1407, label %1411

; <label>:1407                                    ; preds = %1401
  %1408 = and i32 %1282, 65535
  %1409 = and i32 %1402, -65536
  %1410 = or i32 %1409, %1408
  br label %1411

; <label>:1411                                    ; preds = %1407, %1401
  %1412 = phi i32 [ %1410, %1407 ], [ %1402, %1401 ]
  %1413 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1283, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1414 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1413, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1415 = and i32 %1412, -16777216
  %1416 = icmp eq i32 %1415, 184549376
  br i1 %1416, label %1417, label %1421

; <label>:1417                                    ; preds = %1411
  %1418 = and i32 %1283, 65535
  %1419 = and i32 %1412, -65536
  %1420 = or i32 %1419, %1418
  br label %1421

; <label>:1421                                    ; preds = %1417, %1411
  %1422 = phi i32 [ %1420, %1417 ], [ %1412, %1411 ]
  %1423 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1286, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1424 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1423, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1425 = and i32 %1422, -16777216
  %1426 = icmp eq i32 %1425, 201326592
  br i1 %1426, label %1427, label %1431

; <label>:1427                                    ; preds = %1421
  %1428 = and i32 %1286, 65535
  %1429 = and i32 %1422, -65536
  %1430 = or i32 %1429, %1428
  br label %1431

; <label>:1431                                    ; preds = %1427, %1421
  %1432 = phi i32 [ %1430, %1427 ], [ %1422, %1421 ]
  %1433 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1287, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1434 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1433, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1435 = and i32 %1432, -16777216
  %1436 = icmp eq i32 %1435, 218103808
  br i1 %1436, label %1437, label %1441

; <label>:1437                                    ; preds = %1431
  %1438 = and i32 %1287, 65535
  %1439 = and i32 %1432, -65536
  %1440 = or i32 %1439, %1438
  br label %1441

; <label>:1441                                    ; preds = %1437, %1431
  %1442 = phi i32 [ %1440, %1437 ], [ %1432, %1431 ]
  %1443 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1288, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1444 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1443, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1445 = and i32 %1442, -16777216
  %1446 = icmp eq i32 %1445, 234881024
  br i1 %1446, label %1447, label %1451

; <label>:1447                                    ; preds = %1441
  %1448 = and i32 %1288, 65535
  %1449 = and i32 %1442, -65536
  %1450 = or i32 %1449, %1448
  br label %1451

; <label>:1451                                    ; preds = %1447, %1441
  %1452 = phi i32 [ %1450, %1447 ], [ %1442, %1441 ]
  %1453 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1289, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1454 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1453, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1455 = and i32 %1452, -16777216
  %1456 = icmp eq i32 %1455, 251658240
  br i1 %1456, label %1457, label %1461

; <label>:1457                                    ; preds = %1451
  %1458 = and i32 %1289, 65535
  %1459 = and i32 %1452, -65536
  %1460 = or i32 %1459, %1458
  br label %1461

; <label>:1461                                    ; preds = %1457, %1451
  %1462 = phi i32 [ %1460, %1457 ], [ %1452, %1451 ]
  %1463 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1292, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1464 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1463, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1465 = and i32 %1462, -16777216
  %1466 = icmp eq i32 %1465, 268435456
  br i1 %1466, label %1467, label %1471

; <label>:1467                                    ; preds = %1461
  %1468 = and i32 %1292, 65535
  %1469 = and i32 %1462, -65536
  %1470 = or i32 %1469, %1468
  br label %1471

; <label>:1471                                    ; preds = %1467, %1461
  %1472 = phi i32 [ %1470, %1467 ], [ %1462, %1461 ]
  %1473 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1293, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1474 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1473, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1475 = and i32 %1472, -16777216
  %1476 = icmp eq i32 %1475, 285212672
  br i1 %1476, label %1477, label %1481

; <label>:1477                                    ; preds = %1471
  %1478 = and i32 %1293, 65535
  %1479 = and i32 %1472, -65536
  %1480 = or i32 %1479, %1478
  br label %1481

; <label>:1481                                    ; preds = %1477, %1471
  %1482 = phi i32 [ %1480, %1477 ], [ %1472, %1471 ]
  %1483 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1294, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1484 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1483, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1485 = and i32 %1482, -16777216
  %1486 = icmp eq i32 %1485, 301989888
  br i1 %1486, label %1487, label %1491

; <label>:1487                                    ; preds = %1481
  %1488 = and i32 %1294, 65535
  %1489 = and i32 %1482, -65536
  %1490 = or i32 %1489, %1488
  br label %1491

; <label>:1491                                    ; preds = %1487, %1481
  %1492 = phi i32 [ %1490, %1487 ], [ %1482, %1481 ]
  %1493 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1295, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1494 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1493, %dx.types.ResourceProperties { i32 1, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture1D<4xF32>
  %1495 = and i32 %1492, -16777216
  %1496 = icmp eq i32 %1495, 318767104
  br i1 %1496, label %1497, label %1501

; <label>:1497                                    ; preds = %1491
  %1498 = and i32 %1295, 65535
  %1499 = and i32 %1492, -65536
  %1500 = or i32 %1499, %1498
  br label %1501

; <label>:1501                                    ; preds = %1497, %1491
  %1502 = phi i32 [ %1500, %1497 ], [ %1492, %1491 ]
  %1503 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1299, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1504 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1503, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %1505 = and i32 %1502, -16777216
  %1506 = icmp eq i32 %1505, 335544320
  br i1 %1506, label %1507, label %1511

; <label>:1507                                    ; preds = %1501
  %1508 = and i32 %1299, 65535
  %1509 = and i32 %1502, -65536
  %1510 = or i32 %1509, %1508
  br label %1511

; <label>:1511                                    ; preds = %1507, %1501
  %1512 = phi i32 [ %1510, %1507 ], [ %1502, %1501 ]
  %1513 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1300, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1514 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1513, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1515 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1301, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1516 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1515, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1517 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1302, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1518 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1517, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1519 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1305, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1520 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1519, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1521 = fcmp fast ogt float %1171, 0.000000e+00
  %1522 = select i1 %1521, float %717, float %667
  %1523 = select i1 %1521, float %718, float %668
  %1524 = fmul fast float %1522, %1078
  %1525 = fmul fast float %1524, %1188
  %1526 = fmul fast float %1523, %1079
  %1527 = fmul fast float %1526, %1188
  %1528 = fadd fast float %1525, %1080
  %1529 = fadd fast float %1527, %1081
  %1530 = call float @dx.op.unary.f32(i32 84, float %1528)  ; DerivCoarseY(value)
  %1531 = call float @dx.op.unary.f32(i32 84, float %1529)  ; DerivCoarseY(value)
  %1532 = call float @dx.op.unary.f32(i32 83, float %1528)  ; DerivCoarseX(value)
  %1533 = call float @dx.op.unary.f32(i32 83, float %1529)  ; DerivCoarseX(value)
  %1534 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1535 = extractvalue %dx.types.CBufRet.f32 %1534, 0
  %1536 = fmul fast float %1535, %1532
  %1537 = fmul fast float %1535, %1533
  %1538 = extractvalue %dx.types.CBufRet.f32 %1534, 1
  %1539 = fmul fast float %1538, %1530
  %1540 = fmul fast float %1538, %1531
  %1541 = icmp ne i32 %1277, -1
  %1542 = and i32 %1512, 65535
  %1543 = icmp eq i32 %1277, %1542
  %1544 = and i1 %1541, %1543
  br i1 %1544, label %1545, label %1563

; <label>:1545                                    ; preds = %1511
  %1546 = call float @dx.op.dot2.f32(i32 54, float %1536, float %1537, float %1536, float %1537)  ; Dot2(ax,ay,bx,by)
  %1547 = call float @dx.op.dot2.f32(i32 54, float %1539, float %1540, float %1539, float %1540)  ; Dot2(ax,ay,bx,by)
  %1548 = call float @dx.op.unary.f32(i32 24, float %1546)  ; Sqrt(value)
  %1549 = call float @dx.op.unary.f32(i32 24, float %1547)  ; Sqrt(value)
  %1550 = call float @dx.op.binary.f32(i32 35, float %1548, float %1549)  ; FMax(a,b)
  %1551 = call float @dx.op.binary.f32(i32 36, float %1548, float %1549)  ; FMin(a,b)
  %1552 = fdiv fast float %1550, %1551
  %1553 = call float @dx.op.unary.f32(i32 28, float %1552)  ; Round_pi(value)
  %1554 = call float @dx.op.binary.f32(i32 36, float %1553, float 4.000000e+00)  ; FMin(a,b)
  %1555 = fmul fast float %1550, 8.192000e+03
  %1556 = fdiv fast float %1555, %1554
  %1557 = call float @dx.op.unary.f32(i32 23, float %1556)  ; Log(value)
  %1558 = fptoui float %1557 to i32
  %1559 = shl i32 %1558, 20
  %1560 = and i32 %1559, 15728640
  %1561 = and i32 %1512, -15728641
  %1562 = or i32 %1560, %1561
  br label %1563

; <label>:1563                                    ; preds = %1545, %1511
  %1564 = phi i32 [ %1562, %1545 ], [ %1512, %1511 ]
  %1565 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1566 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1374, %dx.types.Handle %1565, float %1528, float %1529, float undef, float undef, i32 0, i32 0, i32 undef, float %1536, float %1537, float undef, float %1539, float %1540, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1567 = extractvalue %dx.types.ResRet.f32 %1566, 0
  %1568 = extractvalue %dx.types.ResRet.f32 %1566, 1
  %1569 = extractvalue %dx.types.ResRet.f32 %1566, 2
  %1570 = extractvalue %dx.types.ResRet.f32 %1566, 3
  %1571 = call float @dx.op.unary.f32(i32 84, float %1528)  ; DerivCoarseY(value)
  %1572 = call float @dx.op.unary.f32(i32 84, float %1529)  ; DerivCoarseY(value)
  %1573 = call float @dx.op.unary.f32(i32 83, float %1528)  ; DerivCoarseX(value)
  %1574 = call float @dx.op.unary.f32(i32 83, float %1529)  ; DerivCoarseX(value)
  %1575 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1576 = extractvalue %dx.types.CBufRet.f32 %1575, 0
  %1577 = fmul fast float %1576, %1573
  %1578 = fmul fast float %1576, %1574
  %1579 = extractvalue %dx.types.CBufRet.f32 %1575, 1
  %1580 = fmul fast float %1579, %1571
  %1581 = fmul fast float %1579, %1572
  %1582 = icmp ne i32 %1274, -1
  %1583 = and i32 %1564, 65535
  %1584 = icmp eq i32 %1274, %1583
  %1585 = and i1 %1582, %1584
  br i1 %1585, label %1586, label %1604

; <label>:1586                                    ; preds = %1563
  %1587 = call float @dx.op.dot2.f32(i32 54, float %1577, float %1578, float %1577, float %1578)  ; Dot2(ax,ay,bx,by)
  %1588 = call float @dx.op.dot2.f32(i32 54, float %1580, float %1581, float %1580, float %1581)  ; Dot2(ax,ay,bx,by)
  %1589 = call float @dx.op.unary.f32(i32 24, float %1587)  ; Sqrt(value)
  %1590 = call float @dx.op.unary.f32(i32 24, float %1588)  ; Sqrt(value)
  %1591 = call float @dx.op.binary.f32(i32 35, float %1589, float %1590)  ; FMax(a,b)
  %1592 = call float @dx.op.binary.f32(i32 36, float %1589, float %1590)  ; FMin(a,b)
  %1593 = fdiv fast float %1591, %1592
  %1594 = call float @dx.op.unary.f32(i32 28, float %1593)  ; Round_pi(value)
  %1595 = call float @dx.op.binary.f32(i32 36, float %1594, float 4.000000e+00)  ; FMin(a,b)
  %1596 = fmul fast float %1591, 8.192000e+03
  %1597 = fdiv fast float %1596, %1595
  %1598 = call float @dx.op.unary.f32(i32 23, float %1597)  ; Log(value)
  %1599 = fptoui float %1598 to i32
  %1600 = shl i32 %1599, 20
  %1601 = and i32 %1600, 15728640
  %1602 = and i32 %1564, -15728641
  %1603 = or i32 %1601, %1602
  br label %1604

; <label>:1604                                    ; preds = %1586, %1563
  %1605 = phi i32 [ %1603, %1586 ], [ %1564, %1563 ]
  %1606 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1607 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1344, %dx.types.Handle %1606, float %1528, float %1529, float undef, float undef, i32 0, i32 0, i32 undef, float %1577, float %1578, float undef, float %1580, float %1581, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1608 = extractvalue %dx.types.ResRet.f32 %1607, 0
  %1609 = extractvalue %dx.types.ResRet.f32 %1607, 1
  %1610 = extractvalue %dx.types.ResRet.f32 %1607, 2
  %1611 = extractvalue %dx.types.ResRet.f32 %1607, 3
  %1612 = fmul fast float %1609, 2.000000e+00
  %1613 = fmul fast float %1611, 2.000000e+00
  %1614 = fadd fast float %1612, -1.000000e+00
  %1615 = fadd fast float %1613, -1.000000e+00
  %1616 = fmul fast float %1614, %1614
  %1617 = fcmp fast ogt float %1614, 0.000000e+00
  %1618 = fsub fast float -0.000000e+00, %1616
  %1619 = select i1 %1617, float %1616, float %1618
  %1620 = fmul fast float %1615, %1615
  %1621 = fcmp fast ogt float %1615, 0.000000e+00
  %1622 = fsub fast float -0.000000e+00, %1620
  %1623 = select i1 %1621, float %1620, float %1622
  %1624 = fadd fast float %1619, %1623
  %1625 = fmul fast float %1624, 5.000000e-01
  %1626 = fsub fast float %1619, %1623
  %1627 = fmul fast float %1626, 5.000000e-01
  %1628 = call float @dx.op.unary.f32(i32 6, float %1625)  ; FAbs(value)
  %1629 = fsub fast float 1.000000e+00, %1628
  %1630 = call float @dx.op.unary.f32(i32 6, float %1627)  ; FAbs(value)
  %1631 = fsub fast float %1629, %1630
  %1632 = call float @dx.op.dot3.f32(i32 55, float %1625, float %1627, float %1631, float %1625, float %1627, float %1631)  ; Dot3(ax,ay,az,bx,by,bz)
  %1633 = call float @dx.op.unary.f32(i32 25, float %1632)  ; Rsqrt(value)
  %1634 = fmul fast float %1625, %1633
  %1635 = fmul fast float %1627, %1633
  %1636 = fmul fast float %1633, %1631
  %1637 = fmul fast float %1567, %1064
  %1638 = fmul fast float %1568, %1065
  %1639 = fmul fast float %1569, %1066
  %1640 = call float @dx.op.unary.f32(i32 84, float %717)  ; DerivCoarseY(value)
  %1641 = call float @dx.op.unary.f32(i32 84, float %718)  ; DerivCoarseY(value)
  %1642 = call float @dx.op.unary.f32(i32 83, float %717)  ; DerivCoarseX(value)
  %1643 = call float @dx.op.unary.f32(i32 83, float %718)  ; DerivCoarseX(value)
  %1644 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1645 = extractvalue %dx.types.CBufRet.f32 %1644, 0
  %1646 = fmul fast float %1645, %1642
  %1647 = fmul fast float %1645, %1643
  %1648 = extractvalue %dx.types.CBufRet.f32 %1644, 1
  %1649 = fmul fast float %1648, %1640
  %1650 = fmul fast float %1648, %1641
  %1651 = and i32 %1605, 65535
  %1652 = icmp eq i32 %1274, %1651
  %1653 = and i1 %1582, %1652
  br i1 %1653, label %1654, label %1672

; <label>:1654                                    ; preds = %1604
  %1655 = call float @dx.op.dot2.f32(i32 54, float %1646, float %1647, float %1646, float %1647)  ; Dot2(ax,ay,bx,by)
  %1656 = call float @dx.op.dot2.f32(i32 54, float %1649, float %1650, float %1649, float %1650)  ; Dot2(ax,ay,bx,by)
  %1657 = call float @dx.op.unary.f32(i32 24, float %1655)  ; Sqrt(value)
  %1658 = call float @dx.op.unary.f32(i32 24, float %1656)  ; Sqrt(value)
  %1659 = call float @dx.op.binary.f32(i32 35, float %1657, float %1658)  ; FMax(a,b)
  %1660 = call float @dx.op.binary.f32(i32 36, float %1657, float %1658)  ; FMin(a,b)
  %1661 = fdiv fast float %1659, %1660
  %1662 = call float @dx.op.unary.f32(i32 28, float %1661)  ; Round_pi(value)
  %1663 = call float @dx.op.binary.f32(i32 36, float %1662, float 4.000000e+00)  ; FMin(a,b)
  %1664 = fmul fast float %1659, 8.192000e+03
  %1665 = fdiv fast float %1664, %1663
  %1666 = call float @dx.op.unary.f32(i32 23, float %1665)  ; Log(value)
  %1667 = fptoui float %1666 to i32
  %1668 = shl i32 %1667, 20
  %1669 = and i32 %1668, 15728640
  %1670 = and i32 %1605, -15728641
  %1671 = or i32 %1669, %1670
  br label %1672

; <label>:1672                                    ; preds = %1654, %1604
  %1673 = phi i32 [ %1671, %1654 ], [ %1605, %1604 ]
  %1674 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1675 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1344, %dx.types.Handle %1674, float %717, float %718, float undef, float undef, i32 0, i32 0, i32 undef, float %1646, float %1647, float undef, float %1649, float %1650, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1676 = extractvalue %dx.types.ResRet.f32 %1675, 2
  %1677 = fmul fast float %1608, %1149
  %1678 = fcmp fast ogt float %1190, 0.000000e+00
  %1679 = select i1 %1678, float %717, float %1528
  %1680 = select i1 %1678, float %718, float %1529
  %1681 = call float @dx.op.unary.f32(i32 84, float %1679)  ; DerivCoarseY(value)
  %1682 = call float @dx.op.unary.f32(i32 84, float %1680)  ; DerivCoarseY(value)
  %1683 = call float @dx.op.unary.f32(i32 83, float %1679)  ; DerivCoarseX(value)
  %1684 = call float @dx.op.unary.f32(i32 83, float %1680)  ; DerivCoarseX(value)
  %1685 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1686 = extractvalue %dx.types.CBufRet.f32 %1685, 0
  %1687 = fmul fast float %1686, %1683
  %1688 = fmul fast float %1686, %1684
  %1689 = extractvalue %dx.types.CBufRet.f32 %1685, 1
  %1690 = fmul fast float %1689, %1681
  %1691 = fmul fast float %1689, %1682
  %1692 = icmp ne i32 %1281, -1
  %1693 = and i32 %1673, 65535
  %1694 = icmp eq i32 %1281, %1693
  %1695 = and i1 %1692, %1694
  br i1 %1695, label %1696, label %1714

; <label>:1696                                    ; preds = %1672
  %1697 = call float @dx.op.dot2.f32(i32 54, float %1687, float %1688, float %1687, float %1688)  ; Dot2(ax,ay,bx,by)
  %1698 = call float @dx.op.dot2.f32(i32 54, float %1690, float %1691, float %1690, float %1691)  ; Dot2(ax,ay,bx,by)
  %1699 = call float @dx.op.unary.f32(i32 24, float %1697)  ; Sqrt(value)
  %1700 = call float @dx.op.unary.f32(i32 24, float %1698)  ; Sqrt(value)
  %1701 = call float @dx.op.binary.f32(i32 35, float %1699, float %1700)  ; FMax(a,b)
  %1702 = call float @dx.op.binary.f32(i32 36, float %1699, float %1700)  ; FMin(a,b)
  %1703 = fdiv fast float %1701, %1702
  %1704 = call float @dx.op.unary.f32(i32 28, float %1703)  ; Round_pi(value)
  %1705 = call float @dx.op.binary.f32(i32 36, float %1704, float 4.000000e+00)  ; FMin(a,b)
  %1706 = fmul fast float %1701, 8.192000e+03
  %1707 = fdiv fast float %1706, %1705
  %1708 = call float @dx.op.unary.f32(i32 23, float %1707)  ; Log(value)
  %1709 = fptoui float %1708 to i32
  %1710 = shl i32 %1709, 20
  %1711 = and i32 %1710, 15728640
  %1712 = and i32 %1673, -15728641
  %1713 = or i32 %1711, %1712
  br label %1714

; <label>:1714                                    ; preds = %1696, %1672
  %1715 = phi i32 [ %1713, %1696 ], [ %1673, %1672 ]
  %1716 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1717 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1394, %dx.types.Handle %1716, float %1679, float %1680, float undef, float undef, i32 0, i32 0, i32 undef, float %1687, float %1688, float undef, float %1690, float %1691, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1718 = extractvalue %dx.types.ResRet.f32 %1717, 0
  %1719 = extractvalue %dx.types.ResRet.f32 %1717, 1
  %1720 = extractvalue %dx.types.ResRet.f32 %1717, 2
  %1721 = extractvalue %dx.types.ResRet.f32 %1717, 3
  %1722 = fcmp fast ogt float %1169, 0.000000e+00
  %1723 = select i1 %1722, float %1676, float %1610
  %1724 = fcmp fast ogt float %1198, 0.000000e+00
  br i1 %1724, label %1726, label %1725, !dx.controlflow.hints !85

; <label>:1725                                    ; preds = %1714
  br label %1726

; <label>:1726                                    ; preds = %1725, %1714
  %1727 = phi float [ %1528, %1725 ], [ %1529, %1714 ]
  %1728 = phi float [ %1529, %1725 ], [ %1528, %1714 ]
  %1729 = fmul fast float %1727, %1197
  %1730 = fmul fast float %1728, %1197
  %1731 = fcmp fast ogt float %1199, 0.000000e+00
  br i1 %1731, label %1732, label %1737, !dx.controlflow.hints !86

; <label>:1732                                    ; preds = %1726
  %1733 = fmul fast float %1729, %1082
  %1734 = fmul fast float %1730, %1083
  %1735 = fadd fast float %1733, %1084
  %1736 = fadd fast float %1734, %1085
  br label %1737

; <label>:1737                                    ; preds = %1732, %1726
  %1738 = phi float [ %1735, %1732 ], [ %1729, %1726 ]
  %1739 = phi float [ %1736, %1732 ], [ %1730, %1726 ]
  %1740 = call float @dx.op.unary.f32(i32 84, float %1738)  ; DerivCoarseY(value)
  %1741 = call float @dx.op.unary.f32(i32 84, float %1739)  ; DerivCoarseY(value)
  %1742 = call float @dx.op.unary.f32(i32 83, float %1738)  ; DerivCoarseX(value)
  %1743 = call float @dx.op.unary.f32(i32 83, float %1739)  ; DerivCoarseX(value)
  %1744 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1745 = extractvalue %dx.types.CBufRet.f32 %1744, 0
  %1746 = fmul fast float %1745, %1742
  %1747 = fmul fast float %1745, %1743
  %1748 = extractvalue %dx.types.CBufRet.f32 %1744, 1
  %1749 = fmul fast float %1748, %1740
  %1750 = fmul fast float %1748, %1741
  %1751 = icmp ne i32 %1283, -1
  %1752 = and i32 %1715, 65535
  %1753 = icmp eq i32 %1283, %1752
  %1754 = and i1 %1751, %1753
  br i1 %1754, label %1755, label %1773

; <label>:1755                                    ; preds = %1737
  %1756 = call float @dx.op.dot2.f32(i32 54, float %1746, float %1747, float %1746, float %1747)  ; Dot2(ax,ay,bx,by)
  %1757 = call float @dx.op.dot2.f32(i32 54, float %1749, float %1750, float %1749, float %1750)  ; Dot2(ax,ay,bx,by)
  %1758 = call float @dx.op.unary.f32(i32 24, float %1756)  ; Sqrt(value)
  %1759 = call float @dx.op.unary.f32(i32 24, float %1757)  ; Sqrt(value)
  %1760 = call float @dx.op.binary.f32(i32 35, float %1758, float %1759)  ; FMax(a,b)
  %1761 = call float @dx.op.binary.f32(i32 36, float %1758, float %1759)  ; FMin(a,b)
  %1762 = fdiv fast float %1760, %1761
  %1763 = call float @dx.op.unary.f32(i32 28, float %1762)  ; Round_pi(value)
  %1764 = call float @dx.op.binary.f32(i32 36, float %1763, float 4.000000e+00)  ; FMin(a,b)
  %1765 = fmul fast float %1760, 8.192000e+03
  %1766 = fdiv fast float %1765, %1764
  %1767 = call float @dx.op.unary.f32(i32 23, float %1766)  ; Log(value)
  %1768 = fptoui float %1767 to i32
  %1769 = shl i32 %1768, 20
  %1770 = and i32 %1769, 15728640
  %1771 = and i32 %1715, -15728641
  %1772 = or i32 %1770, %1771
  br label %1773

; <label>:1773                                    ; preds = %1755, %1737
  %1774 = phi i32 [ %1772, %1755 ], [ %1715, %1737 ]
  %1775 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1776 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1414, %dx.types.Handle %1775, float %1738, float %1739, float undef, float undef, i32 0, i32 0, i32 undef, float %1746, float %1747, float undef, float %1749, float %1750, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1777 = extractvalue %dx.types.ResRet.f32 %1776, 0
  %1778 = extractvalue %dx.types.ResRet.f32 %1776, 1
  %1779 = extractvalue %dx.types.ResRet.f32 %1776, 2
  %1780 = extractvalue %dx.types.ResRet.f32 %1776, 3
  %1781 = fmul fast float %1778, 2.000000e+00
  %1782 = fmul fast float %1780, 2.000000e+00
  %1783 = fadd fast float %1781, -1.000000e+00
  %1784 = fadd fast float %1782, -1.000000e+00
  %1785 = fmul fast float %1783, %1783
  %1786 = fcmp fast ogt float %1783, 0.000000e+00
  %1787 = fsub fast float -0.000000e+00, %1785
  %1788 = select i1 %1786, float %1785, float %1787
  %1789 = fmul fast float %1784, %1784
  %1790 = fcmp fast ogt float %1784, 0.000000e+00
  %1791 = fsub fast float -0.000000e+00, %1789
  %1792 = select i1 %1790, float %1789, float %1791
  %1793 = fadd fast float %1788, %1792
  %1794 = fmul fast float %1793, 5.000000e-01
  %1795 = fsub fast float %1788, %1792
  %1796 = fmul fast float %1795, 5.000000e-01
  %1797 = call float @dx.op.unary.f32(i32 6, float %1794)  ; FAbs(value)
  %1798 = fsub fast float 1.000000e+00, %1797
  %1799 = call float @dx.op.unary.f32(i32 6, float %1796)  ; FAbs(value)
  %1800 = fsub fast float %1798, %1799
  %1801 = call float @dx.op.dot3.f32(i32 55, float %1794, float %1796, float %1800, float %1794, float %1796, float %1800)  ; Dot3(ax,ay,az,bx,by,bz)
  %1802 = call float @dx.op.unary.f32(i32 25, float %1801)  ; Rsqrt(value)
  %1803 = fmul fast float %1794, %1802
  %1804 = fmul fast float %1796, %1802
  %1805 = call float @dx.op.unary.f32(i32 84, float %1738)  ; DerivCoarseY(value)
  %1806 = call float @dx.op.unary.f32(i32 84, float %1739)  ; DerivCoarseY(value)
  %1807 = call float @dx.op.unary.f32(i32 83, float %1738)  ; DerivCoarseX(value)
  %1808 = call float @dx.op.unary.f32(i32 83, float %1739)  ; DerivCoarseX(value)
  %1809 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1810 = extractvalue %dx.types.CBufRet.f32 %1809, 0
  %1811 = fmul fast float %1810, %1807
  %1812 = fmul fast float %1810, %1808
  %1813 = extractvalue %dx.types.CBufRet.f32 %1809, 1
  %1814 = fmul fast float %1813, %1805
  %1815 = fmul fast float %1813, %1806
  %1816 = icmp ne i32 %1282, -1
  %1817 = and i32 %1774, 65535
  %1818 = icmp eq i32 %1282, %1817
  %1819 = and i1 %1816, %1818
  br i1 %1819, label %1820, label %1838

; <label>:1820                                    ; preds = %1773
  %1821 = call float @dx.op.dot2.f32(i32 54, float %1811, float %1812, float %1811, float %1812)  ; Dot2(ax,ay,bx,by)
  %1822 = call float @dx.op.dot2.f32(i32 54, float %1814, float %1815, float %1814, float %1815)  ; Dot2(ax,ay,bx,by)
  %1823 = call float @dx.op.unary.f32(i32 24, float %1821)  ; Sqrt(value)
  %1824 = call float @dx.op.unary.f32(i32 24, float %1822)  ; Sqrt(value)
  %1825 = call float @dx.op.binary.f32(i32 35, float %1823, float %1824)  ; FMax(a,b)
  %1826 = call float @dx.op.binary.f32(i32 36, float %1823, float %1824)  ; FMin(a,b)
  %1827 = fdiv fast float %1825, %1826
  %1828 = call float @dx.op.unary.f32(i32 28, float %1827)  ; Round_pi(value)
  %1829 = call float @dx.op.binary.f32(i32 36, float %1828, float 4.000000e+00)  ; FMin(a,b)
  %1830 = fmul fast float %1825, 8.192000e+03
  %1831 = fdiv fast float %1830, %1829
  %1832 = call float @dx.op.unary.f32(i32 23, float %1831)  ; Log(value)
  %1833 = fptoui float %1832 to i32
  %1834 = shl i32 %1833, 20
  %1835 = and i32 %1834, 15728640
  %1836 = and i32 %1774, -15728641
  %1837 = or i32 %1835, %1836
  br label %1838

; <label>:1838                                    ; preds = %1820, %1773
  %1839 = phi i32 [ %1837, %1820 ], [ %1774, %1773 ]
  %1840 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1841 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1404, %dx.types.Handle %1840, float %1738, float %1739, float undef, float undef, i32 0, i32 0, i32 undef, float %1811, float %1812, float undef, float %1814, float %1815, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1842 = extractvalue %dx.types.ResRet.f32 %1841, 0
  %1843 = extractvalue %dx.types.ResRet.f32 %1841, 1
  %1844 = extractvalue %dx.types.ResRet.f32 %1841, 2
  %1845 = extractvalue %dx.types.ResRet.f32 %1841, 3
  %1846 = fsub fast float 1.000000e+00, %1845
  br i1 %1724, label %1847, label %1850, !dx.controlflow.hints !87

; <label>:1847                                    ; preds = %1838
  %1848 = fsub fast float -0.000000e+00, %1804
  %1849 = fsub fast float -0.000000e+00, %1803
  br label %1850

; <label>:1850                                    ; preds = %1847, %1838
  %1851 = phi float [ %1848, %1847 ], [ %1803, %1838 ]
  %1852 = phi float [ %1849, %1847 ], [ %1804, %1838 ]
  %1853 = fcmp fast ogt float %1208, 0.000000e+00
  br i1 %1853, label %1855, label %1854, !dx.controlflow.hints !85

; <label>:1854                                    ; preds = %1850
  br label %1855

; <label>:1855                                    ; preds = %1854, %1850
  %1856 = phi float [ %1528, %1854 ], [ %1529, %1850 ]
  %1857 = phi float [ %1529, %1854 ], [ %1528, %1850 ]
  %1858 = fmul fast float %1856, %1207
  %1859 = fmul fast float %1857, %1207
  %1860 = fcmp fast ogt float %1209, 0.000000e+00
  br i1 %1860, label %1861, label %1866, !dx.controlflow.hints !86

; <label>:1861                                    ; preds = %1855
  %1862 = fmul fast float %1858, %1090
  %1863 = fmul fast float %1859, %1091
  %1864 = fadd fast float %1862, %1092
  %1865 = fadd fast float %1863, %1093
  br label %1866

; <label>:1866                                    ; preds = %1861, %1855
  %1867 = phi float [ %1864, %1861 ], [ %1858, %1855 ]
  %1868 = phi float [ %1865, %1861 ], [ %1859, %1855 ]
  %1869 = call float @dx.op.unary.f32(i32 84, float %1867)  ; DerivCoarseY(value)
  %1870 = call float @dx.op.unary.f32(i32 84, float %1868)  ; DerivCoarseY(value)
  %1871 = call float @dx.op.unary.f32(i32 83, float %1867)  ; DerivCoarseX(value)
  %1872 = call float @dx.op.unary.f32(i32 83, float %1868)  ; DerivCoarseX(value)
  %1873 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1874 = extractvalue %dx.types.CBufRet.f32 %1873, 0
  %1875 = fmul fast float %1874, %1871
  %1876 = fmul fast float %1874, %1872
  %1877 = extractvalue %dx.types.CBufRet.f32 %1873, 1
  %1878 = fmul fast float %1877, %1869
  %1879 = fmul fast float %1877, %1870
  %1880 = icmp ne i32 %1287, -1
  %1881 = and i32 %1839, 65535
  %1882 = icmp eq i32 %1287, %1881
  %1883 = and i1 %1880, %1882
  br i1 %1883, label %1884, label %1902

; <label>:1884                                    ; preds = %1866
  %1885 = call float @dx.op.dot2.f32(i32 54, float %1875, float %1876, float %1875, float %1876)  ; Dot2(ax,ay,bx,by)
  %1886 = call float @dx.op.dot2.f32(i32 54, float %1878, float %1879, float %1878, float %1879)  ; Dot2(ax,ay,bx,by)
  %1887 = call float @dx.op.unary.f32(i32 24, float %1885)  ; Sqrt(value)
  %1888 = call float @dx.op.unary.f32(i32 24, float %1886)  ; Sqrt(value)
  %1889 = call float @dx.op.binary.f32(i32 35, float %1887, float %1888)  ; FMax(a,b)
  %1890 = call float @dx.op.binary.f32(i32 36, float %1887, float %1888)  ; FMin(a,b)
  %1891 = fdiv fast float %1889, %1890
  %1892 = call float @dx.op.unary.f32(i32 28, float %1891)  ; Round_pi(value)
  %1893 = call float @dx.op.binary.f32(i32 36, float %1892, float 4.000000e+00)  ; FMin(a,b)
  %1894 = fmul fast float %1889, 8.192000e+03
  %1895 = fdiv fast float %1894, %1893
  %1896 = call float @dx.op.unary.f32(i32 23, float %1895)  ; Log(value)
  %1897 = fptoui float %1896 to i32
  %1898 = shl i32 %1897, 20
  %1899 = and i32 %1898, 15728640
  %1900 = and i32 %1839, -15728641
  %1901 = or i32 %1899, %1900
  br label %1902

; <label>:1902                                    ; preds = %1884, %1866
  %1903 = phi i32 [ %1901, %1884 ], [ %1839, %1866 ]
  %1904 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1905 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1434, %dx.types.Handle %1904, float %1867, float %1868, float undef, float undef, i32 0, i32 0, i32 undef, float %1875, float %1876, float undef, float %1878, float %1879, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1906 = extractvalue %dx.types.ResRet.f32 %1905, 0
  %1907 = extractvalue %dx.types.ResRet.f32 %1905, 1
  %1908 = extractvalue %dx.types.ResRet.f32 %1905, 2
  %1909 = extractvalue %dx.types.ResRet.f32 %1905, 3
  %1910 = fmul fast float %1907, 2.000000e+00
  %1911 = fmul fast float %1909, 2.000000e+00
  %1912 = fadd fast float %1910, -1.000000e+00
  %1913 = fadd fast float %1911, -1.000000e+00
  %1914 = fmul fast float %1912, %1912
  %1915 = fcmp fast ogt float %1912, 0.000000e+00
  %1916 = fsub fast float -0.000000e+00, %1914
  %1917 = select i1 %1915, float %1914, float %1916
  %1918 = fmul fast float %1913, %1913
  %1919 = fcmp fast ogt float %1913, 0.000000e+00
  %1920 = fsub fast float -0.000000e+00, %1918
  %1921 = select i1 %1919, float %1918, float %1920
  %1922 = fadd fast float %1917, %1921
  %1923 = fmul fast float %1922, 5.000000e-01
  %1924 = fsub fast float %1917, %1921
  %1925 = fmul fast float %1924, 5.000000e-01
  %1926 = call float @dx.op.unary.f32(i32 6, float %1923)  ; FAbs(value)
  %1927 = fsub fast float 1.000000e+00, %1926
  %1928 = call float @dx.op.unary.f32(i32 6, float %1925)  ; FAbs(value)
  %1929 = fsub fast float %1927, %1928
  %1930 = call float @dx.op.dot3.f32(i32 55, float %1923, float %1925, float %1929, float %1923, float %1925, float %1929)  ; Dot3(ax,ay,az,bx,by,bz)
  %1931 = call float @dx.op.unary.f32(i32 25, float %1930)  ; Rsqrt(value)
  %1932 = fmul fast float %1923, %1931
  %1933 = fmul fast float %1925, %1931
  %1934 = call float @dx.op.unary.f32(i32 84, float %1867)  ; DerivCoarseY(value)
  %1935 = call float @dx.op.unary.f32(i32 84, float %1868)  ; DerivCoarseY(value)
  %1936 = call float @dx.op.unary.f32(i32 83, float %1867)  ; DerivCoarseX(value)
  %1937 = call float @dx.op.unary.f32(i32 83, float %1868)  ; DerivCoarseX(value)
  %1938 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1939 = extractvalue %dx.types.CBufRet.f32 %1938, 0
  %1940 = fmul fast float %1939, %1936
  %1941 = fmul fast float %1939, %1937
  %1942 = extractvalue %dx.types.CBufRet.f32 %1938, 1
  %1943 = fmul fast float %1942, %1934
  %1944 = fmul fast float %1942, %1935
  %1945 = icmp ne i32 %1286, -1
  %1946 = and i32 %1903, 65535
  %1947 = icmp eq i32 %1286, %1946
  %1948 = and i1 %1945, %1947
  br i1 %1948, label %1949, label %1967

; <label>:1949                                    ; preds = %1902
  %1950 = call float @dx.op.dot2.f32(i32 54, float %1940, float %1941, float %1940, float %1941)  ; Dot2(ax,ay,bx,by)
  %1951 = call float @dx.op.dot2.f32(i32 54, float %1943, float %1944, float %1943, float %1944)  ; Dot2(ax,ay,bx,by)
  %1952 = call float @dx.op.unary.f32(i32 24, float %1950)  ; Sqrt(value)
  %1953 = call float @dx.op.unary.f32(i32 24, float %1951)  ; Sqrt(value)
  %1954 = call float @dx.op.binary.f32(i32 35, float %1952, float %1953)  ; FMax(a,b)
  %1955 = call float @dx.op.binary.f32(i32 36, float %1952, float %1953)  ; FMin(a,b)
  %1956 = fdiv fast float %1954, %1955
  %1957 = call float @dx.op.unary.f32(i32 28, float %1956)  ; Round_pi(value)
  %1958 = call float @dx.op.binary.f32(i32 36, float %1957, float 4.000000e+00)  ; FMin(a,b)
  %1959 = fmul fast float %1954, 8.192000e+03
  %1960 = fdiv fast float %1959, %1958
  %1961 = call float @dx.op.unary.f32(i32 23, float %1960)  ; Log(value)
  %1962 = fptoui float %1961 to i32
  %1963 = shl i32 %1962, 20
  %1964 = and i32 %1963, 15728640
  %1965 = and i32 %1903, -15728641
  %1966 = or i32 %1964, %1965
  br label %1967

; <label>:1967                                    ; preds = %1949, %1902
  %1968 = phi i32 [ %1966, %1949 ], [ %1903, %1902 ]
  %1969 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1970 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1424, %dx.types.Handle %1969, float %1867, float %1868, float undef, float undef, i32 0, i32 0, i32 undef, float %1940, float %1941, float undef, float %1943, float %1944, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1971 = extractvalue %dx.types.ResRet.f32 %1970, 0
  %1972 = extractvalue %dx.types.ResRet.f32 %1970, 1
  %1973 = extractvalue %dx.types.ResRet.f32 %1970, 2
  %1974 = extractvalue %dx.types.ResRet.f32 %1970, 3
  %1975 = fsub fast float 1.000000e+00, %1974
  br i1 %1853, label %1976, label %1979, !dx.controlflow.hints !87

; <label>:1976                                    ; preds = %1967
  %1977 = fsub fast float -0.000000e+00, %1933
  %1978 = fsub fast float -0.000000e+00, %1932
  br label %1979

; <label>:1979                                    ; preds = %1976, %1967
  %1980 = phi float [ %1977, %1976 ], [ %1932, %1967 ]
  %1981 = phi float [ %1978, %1976 ], [ %1933, %1967 ]
  %1982 = fcmp fast ogt float %1220, 0.000000e+00
  br i1 %1982, label %1984, label %1983, !dx.controlflow.hints !85

; <label>:1983                                    ; preds = %1979
  br label %1984

; <label>:1984                                    ; preds = %1983, %1979
  %1985 = phi float [ %1528, %1983 ], [ %1529, %1979 ]
  %1986 = phi float [ %1529, %1983 ], [ %1528, %1979 ]
  %1987 = fmul fast float %1985, %1219
  %1988 = fmul fast float %1986, %1219
  %1989 = fcmp fast ogt float %1221, 0.000000e+00
  br i1 %1989, label %1990, label %1995, !dx.controlflow.hints !86

; <label>:1990                                    ; preds = %1984
  %1991 = fmul fast float %1987, %1098
  %1992 = fmul fast float %1988, %1099
  %1993 = fadd fast float %1991, %1100
  %1994 = fadd fast float %1992, %1101
  br label %1995

; <label>:1995                                    ; preds = %1990, %1984
  %1996 = phi float [ %1993, %1990 ], [ %1987, %1984 ]
  %1997 = phi float [ %1994, %1990 ], [ %1988, %1984 ]
  %1998 = call float @dx.op.unary.f32(i32 84, float %1996)  ; DerivCoarseY(value)
  %1999 = call float @dx.op.unary.f32(i32 84, float %1997)  ; DerivCoarseY(value)
  %2000 = call float @dx.op.unary.f32(i32 83, float %1996)  ; DerivCoarseX(value)
  %2001 = call float @dx.op.unary.f32(i32 83, float %1997)  ; DerivCoarseX(value)
  %2002 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2003 = extractvalue %dx.types.CBufRet.f32 %2002, 0
  %2004 = fmul fast float %2003, %2000
  %2005 = fmul fast float %2003, %2001
  %2006 = extractvalue %dx.types.CBufRet.f32 %2002, 1
  %2007 = fmul fast float %2006, %1998
  %2008 = fmul fast float %2006, %1999
  %2009 = icmp ne i32 %1289, -1
  %2010 = and i32 %1968, 65535
  %2011 = icmp eq i32 %1289, %2010
  %2012 = and i1 %2009, %2011
  br i1 %2012, label %2013, label %2031

; <label>:2013                                    ; preds = %1995
  %2014 = call float @dx.op.dot2.f32(i32 54, float %2004, float %2005, float %2004, float %2005)  ; Dot2(ax,ay,bx,by)
  %2015 = call float @dx.op.dot2.f32(i32 54, float %2007, float %2008, float %2007, float %2008)  ; Dot2(ax,ay,bx,by)
  %2016 = call float @dx.op.unary.f32(i32 24, float %2014)  ; Sqrt(value)
  %2017 = call float @dx.op.unary.f32(i32 24, float %2015)  ; Sqrt(value)
  %2018 = call float @dx.op.binary.f32(i32 35, float %2016, float %2017)  ; FMax(a,b)
  %2019 = call float @dx.op.binary.f32(i32 36, float %2016, float %2017)  ; FMin(a,b)
  %2020 = fdiv fast float %2018, %2019
  %2021 = call float @dx.op.unary.f32(i32 28, float %2020)  ; Round_pi(value)
  %2022 = call float @dx.op.binary.f32(i32 36, float %2021, float 4.000000e+00)  ; FMin(a,b)
  %2023 = fmul fast float %2018, 8.192000e+03
  %2024 = fdiv fast float %2023, %2022
  %2025 = call float @dx.op.unary.f32(i32 23, float %2024)  ; Log(value)
  %2026 = fptoui float %2025 to i32
  %2027 = shl i32 %2026, 20
  %2028 = and i32 %2027, 15728640
  %2029 = and i32 %1968, -15728641
  %2030 = or i32 %2028, %2029
  br label %2031

; <label>:2031                                    ; preds = %2013, %1995
  %2032 = phi i32 [ %2030, %2013 ], [ %1968, %1995 ]
  %2033 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2034 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1454, %dx.types.Handle %2033, float %1996, float %1997, float undef, float undef, i32 0, i32 0, i32 undef, float %2004, float %2005, float undef, float %2007, float %2008, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2035 = extractvalue %dx.types.ResRet.f32 %2034, 0
  %2036 = extractvalue %dx.types.ResRet.f32 %2034, 1
  %2037 = extractvalue %dx.types.ResRet.f32 %2034, 2
  %2038 = extractvalue %dx.types.ResRet.f32 %2034, 3
  %2039 = fmul fast float %2036, 2.000000e+00
  %2040 = fmul fast float %2038, 2.000000e+00
  %2041 = fadd fast float %2039, -1.000000e+00
  %2042 = fadd fast float %2040, -1.000000e+00
  %2043 = fmul fast float %2041, %2041
  %2044 = fcmp fast ogt float %2041, 0.000000e+00
  %2045 = fsub fast float -0.000000e+00, %2043
  %2046 = select i1 %2044, float %2043, float %2045
  %2047 = fmul fast float %2042, %2042
  %2048 = fcmp fast ogt float %2042, 0.000000e+00
  %2049 = fsub fast float -0.000000e+00, %2047
  %2050 = select i1 %2048, float %2047, float %2049
  %2051 = fadd fast float %2046, %2050
  %2052 = fmul fast float %2051, 5.000000e-01
  %2053 = fsub fast float %2046, %2050
  %2054 = fmul fast float %2053, 5.000000e-01
  %2055 = call float @dx.op.unary.f32(i32 6, float %2052)  ; FAbs(value)
  %2056 = fsub fast float 1.000000e+00, %2055
  %2057 = call float @dx.op.unary.f32(i32 6, float %2054)  ; FAbs(value)
  %2058 = fsub fast float %2056, %2057
  %2059 = call float @dx.op.dot3.f32(i32 55, float %2052, float %2054, float %2058, float %2052, float %2054, float %2058)  ; Dot3(ax,ay,az,bx,by,bz)
  %2060 = call float @dx.op.unary.f32(i32 25, float %2059)  ; Rsqrt(value)
  %2061 = fmul fast float %2052, %2060
  %2062 = fmul fast float %2054, %2060
  %2063 = call float @dx.op.unary.f32(i32 84, float %1996)  ; DerivCoarseY(value)
  %2064 = call float @dx.op.unary.f32(i32 84, float %1997)  ; DerivCoarseY(value)
  %2065 = call float @dx.op.unary.f32(i32 83, float %1996)  ; DerivCoarseX(value)
  %2066 = call float @dx.op.unary.f32(i32 83, float %1997)  ; DerivCoarseX(value)
  %2067 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2068 = extractvalue %dx.types.CBufRet.f32 %2067, 0
  %2069 = fmul fast float %2068, %2065
  %2070 = fmul fast float %2068, %2066
  %2071 = extractvalue %dx.types.CBufRet.f32 %2067, 1
  %2072 = fmul fast float %2071, %2063
  %2073 = fmul fast float %2071, %2064
  %2074 = icmp ne i32 %1288, -1
  %2075 = and i32 %2032, 65535
  %2076 = icmp eq i32 %1288, %2075
  %2077 = and i1 %2074, %2076
  br i1 %2077, label %2078, label %2096

; <label>:2078                                    ; preds = %2031
  %2079 = call float @dx.op.dot2.f32(i32 54, float %2069, float %2070, float %2069, float %2070)  ; Dot2(ax,ay,bx,by)
  %2080 = call float @dx.op.dot2.f32(i32 54, float %2072, float %2073, float %2072, float %2073)  ; Dot2(ax,ay,bx,by)
  %2081 = call float @dx.op.unary.f32(i32 24, float %2079)  ; Sqrt(value)
  %2082 = call float @dx.op.unary.f32(i32 24, float %2080)  ; Sqrt(value)
  %2083 = call float @dx.op.binary.f32(i32 35, float %2081, float %2082)  ; FMax(a,b)
  %2084 = call float @dx.op.binary.f32(i32 36, float %2081, float %2082)  ; FMin(a,b)
  %2085 = fdiv fast float %2083, %2084
  %2086 = call float @dx.op.unary.f32(i32 28, float %2085)  ; Round_pi(value)
  %2087 = call float @dx.op.binary.f32(i32 36, float %2086, float 4.000000e+00)  ; FMin(a,b)
  %2088 = fmul fast float %2083, 8.192000e+03
  %2089 = fdiv fast float %2088, %2087
  %2090 = call float @dx.op.unary.f32(i32 23, float %2089)  ; Log(value)
  %2091 = fptoui float %2090 to i32
  %2092 = shl i32 %2091, 20
  %2093 = and i32 %2092, 15728640
  %2094 = and i32 %2032, -15728641
  %2095 = or i32 %2093, %2094
  br label %2096

; <label>:2096                                    ; preds = %2078, %2031
  %2097 = phi i32 [ %2095, %2078 ], [ %2032, %2031 ]
  %2098 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2099 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1444, %dx.types.Handle %2098, float %1996, float %1997, float undef, float undef, i32 0, i32 0, i32 undef, float %2069, float %2070, float undef, float %2072, float %2073, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2100 = extractvalue %dx.types.ResRet.f32 %2099, 0
  %2101 = extractvalue %dx.types.ResRet.f32 %2099, 1
  %2102 = extractvalue %dx.types.ResRet.f32 %2099, 2
  %2103 = extractvalue %dx.types.ResRet.f32 %2099, 3
  %2104 = fsub fast float 1.000000e+00, %2103
  br i1 %1982, label %2105, label %2108, !dx.controlflow.hints !87

; <label>:2105                                    ; preds = %2096
  %2106 = fsub fast float -0.000000e+00, %2062
  %2107 = fsub fast float -0.000000e+00, %2061
  br label %2108

; <label>:2108                                    ; preds = %2105, %2096
  %2109 = phi float [ %2106, %2105 ], [ %2061, %2096 ]
  %2110 = phi float [ %2107, %2105 ], [ %2062, %2096 ]
  %2111 = fcmp fast ogt float %1191, 0.000000e+00
  br i1 %2111, label %2113, label %2112, !dx.controlflow.hints !88

; <label>:2112                                    ; preds = %2108
  br label %2113

; <label>:2113                                    ; preds = %2112, %2108
  %2114 = phi float [ %1637, %2112 ], [ 5.000000e-01, %2108 ]
  %2115 = phi float [ %1638, %2112 ], [ 5.000000e-01, %2108 ]
  %2116 = phi float [ %1639, %2112 ], [ 5.000000e-01, %2108 ]
  %2117 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1723)  ; FMin(a,b)
  br i1 %2111, label %2119, label %2118, !dx.controlflow.hints !89

; <label>:2118                                    ; preds = %2113
  br label %2119

; <label>:2119                                    ; preds = %2118, %2113
  %2120 = phi float [ %1677, %2118 ], [ 5.000000e-01, %2113 ]
  %2121 = fcmp fast ogt float %1193, 0.000000e+00
  br i1 %2121, label %2122, label %2123, !dx.controlflow.hints !90

; <label>:2122                                    ; preds = %2119
  br label %2123

; <label>:2123                                    ; preds = %2122, %2119
  %2124 = phi float [ %1718, %2122 ], [ 0.000000e+00, %2119 ]
  %2125 = fcmp fast ogt float %1205, 0.000000e+00
  br i1 %2125, label %2127, label %2126, !dx.controlflow.hints !91

; <label>:2126                                    ; preds = %2123
  br label %2127

; <label>:2127                                    ; preds = %2126, %2123
  %2128 = phi float [ 1.000000e+00, %2126 ], [ %1779, %2123 ]
  %2129 = call float @dx.op.unary.f32(i32 24, float %1842)  ; Sqrt(value)
  %2130 = call float @dx.op.unary.f32(i32 24, float %1843)  ; Sqrt(value)
  %2131 = call float @dx.op.unary.f32(i32 24, float %1844)  ; Sqrt(value)
  %2132 = fmul fast float %1200, 2.000000e+00
  %2133 = fcmp fast ogt float %1192, 0.000000e+00
  %2134 = fsub fast float 1.000000e+00, %1203
  %2135 = fadd fast float %1204, 1.000000e+00
  %2136 = fmul fast float %2135, %2134
  %2137 = fsub fast float %1204, %2136
  %2138 = fcmp fast oeq float %1204, 0.000000e+00
  %2139 = select i1 %2138, float 0x3F1A36E2E0000000, float %1204
  br i1 %2133, label %2140, label %2150, !dx.controlflow.hints !92

; <label>:2140                                    ; preds = %2127
  %2141 = fmul fast float %2128, %2124
  %2142 = fadd fast float %2137, %2141
  %2143 = call float @dx.op.unary.f32(i32 7, float %2142)  ; Saturate(value)
  %2144 = fdiv fast float %2143, %2139
  %2145 = call float @dx.op.unary.f32(i32 7, float %2144)  ; Saturate(value)
  %2146 = fmul fast float %2145, 2.000000e+00
  %2147 = fsub fast float 3.000000e+00, %2146
  %2148 = fmul fast float %2145, %2145
  %2149 = fmul fast float %2148, %2147
  br label %2160

; <label>:2150                                    ; preds = %2127
  %2151 = fadd fast float %2137, %2128
  %2152 = call float @dx.op.unary.f32(i32 7, float %2151)  ; Saturate(value)
  %2153 = fdiv fast float %2152, %2139
  %2154 = call float @dx.op.unary.f32(i32 7, float %2153)  ; Saturate(value)
  %2155 = fmul fast float %2154, 2.000000e+00
  %2156 = fsub fast float 3.000000e+00, %2155
  %2157 = fmul fast float %2154, %2154
  %2158 = fmul fast float %2157, %2124
  %2159 = fmul fast float %2158, %2156
  br label %2160

; <label>:2160                                    ; preds = %2150, %2140
  %2161 = phi float [ %2149, %2140 ], [ %2159, %2150 ]
  %2162 = fmul fast float %2132, %1777
  %2163 = fmul fast float %1201, 2.000000e+00
  %2164 = fmul fast float %1202, 2.000000e+00
  %2165 = fmul fast float %1086, 2.000000e+00
  %2166 = fmul fast float %2165, %2129
  %2167 = fmul fast float %1087, 2.000000e+00
  %2168 = fmul fast float %2167, %2130
  %2169 = fmul fast float %1088, 2.000000e+00
  %2170 = fmul fast float %2169, %2131
  %2171 = fmul fast float %2163, %1846
  %2172 = fmul fast float %2166, %2166
  %2173 = fmul fast float %2168, %2168
  %2174 = fmul fast float %2170, %2170
  %2175 = fmul fast float %1851, %2164
  %2176 = fmul fast float %1852, %2164
  %2177 = call float @dx.op.dot3.f32(i32 55, float %2175, float %2176, float 1.000000e+00, float %2175, float %2176, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2178 = call float @dx.op.unary.f32(i32 25, float %2177)  ; Rsqrt(value)
  %2179 = fsub fast float %2162, %2120
  %2180 = fmul fast float %2179, %1128
  %2181 = fmul fast float %2180, %2161
  %2182 = fadd fast float %2181, %2120
  %2183 = fsub fast float %2172, %2114
  %2184 = fsub fast float %2173, %2115
  %2185 = fsub fast float %2174, %2116
  %2186 = fmul fast float %2183, %1089
  %2187 = fmul fast float %2186, %2161
  %2188 = fmul fast float %2184, %1089
  %2189 = fmul fast float %2188, %2161
  %2190 = fmul fast float %2185, %1089
  %2191 = fmul fast float %2190, %2161
  %2192 = fadd fast float %2187, %2114
  %2193 = fadd fast float %2189, %2115
  %2194 = fadd fast float %2191, %2116
  %2195 = fadd fast float %2178, -1.000000e+00
  %2196 = fmul fast float %2161, %2175
  %2197 = fmul fast float %2196, %2178
  %2198 = fmul fast float %2161, %2176
  %2199 = fmul fast float %2198, %2178
  %2200 = fmul fast float %2195, %2161
  %2201 = fadd fast float %2200, 1.000000e+00
  %2202 = fsub fast float %2171, %1150
  %2203 = fmul fast float %2161, %2202
  %2204 = fadd fast float %2203, %1150
  %2205 = fmul fast float %1216, 2.000000e+00
  %2206 = fmul fast float %2161, %1779
  %2207 = fadd fast float %2205, -1.000000e+00
  %2208 = fadd fast float %2207, %2206
  %2209 = call float @dx.op.unary.f32(i32 7, float %2208)  ; Saturate(value)
  %2210 = fsub fast float %1908, %2209
  %2211 = call float @dx.op.unary.f32(i32 7, float %2210)  ; Saturate(value)
  %2212 = fcmp fast ogt float %1216, 0.000000e+00
  br i1 %2212, label %2214, label %2213, !dx.controlflow.hints !93

; <label>:2213                                    ; preds = %2160
  br label %2214

; <label>:2214                                    ; preds = %2213, %2160
  %2215 = phi float [ %1908, %2213 ], [ %2211, %2160 ]
  %2216 = fcmp fast ogt float %1194, 0.000000e+00
  br i1 %2216, label %2217, label %2218, !dx.controlflow.hints !90

; <label>:2217                                    ; preds = %2214
  br label %2218

; <label>:2218                                    ; preds = %2217, %2214
  %2219 = phi float [ %1719, %2217 ], [ 0.000000e+00, %2214 ]
  %2220 = fcmp fast ogt float %1215, 0.000000e+00
  br i1 %2220, label %2222, label %2221, !dx.controlflow.hints !91

; <label>:2221                                    ; preds = %2218
  br label %2222

; <label>:2222                                    ; preds = %2221, %2218
  %2223 = phi float [ 1.000000e+00, %2221 ], [ %2215, %2218 ]
  %2224 = call float @dx.op.unary.f32(i32 24, float %1971)  ; Sqrt(value)
  %2225 = call float @dx.op.unary.f32(i32 24, float %1972)  ; Sqrt(value)
  %2226 = call float @dx.op.unary.f32(i32 24, float %1973)  ; Sqrt(value)
  %2227 = fmul fast float %1210, 2.000000e+00
  %2228 = fsub fast float 1.000000e+00, %1213
  %2229 = fadd fast float %1214, 1.000000e+00
  %2230 = fmul fast float %2229, %2228
  %2231 = fsub fast float %1214, %2230
  %2232 = fcmp fast oeq float %1214, 0.000000e+00
  %2233 = select i1 %2232, float 0x3F1A36E2E0000000, float %1214
  br i1 %2133, label %2234, label %2262, !dx.controlflow.hints !92

; <label>:2234                                    ; preds = %2222
  %2235 = fmul fast float %2223, %2219
  %2236 = fmul fast float %2223, %2219
  %2237 = fmul fast float %2223, %2219
  %2238 = fadd fast float %2231, %2235
  %2239 = fadd fast float %2231, %2236
  %2240 = fadd fast float %2231, %2237
  %2241 = call float @dx.op.unary.f32(i32 7, float %2238)  ; Saturate(value)
  %2242 = call float @dx.op.unary.f32(i32 7, float %2239)  ; Saturate(value)
  %2243 = call float @dx.op.unary.f32(i32 7, float %2240)  ; Saturate(value)
  %2244 = fdiv fast float %2241, %2233
  %2245 = call float @dx.op.unary.f32(i32 7, float %2244)  ; Saturate(value)
  %2246 = fmul fast float %2245, 2.000000e+00
  %2247 = fsub fast float 3.000000e+00, %2246
  %2248 = fmul fast float %2245, %2245
  %2249 = fmul fast float %2248, %2247
  %2250 = fdiv fast float %2242, %2233
  %2251 = call float @dx.op.unary.f32(i32 7, float %2250)  ; Saturate(value)
  %2252 = fmul fast float %2251, 2.000000e+00
  %2253 = fsub fast float 3.000000e+00, %2252
  %2254 = fmul fast float %2251, %2251
  %2255 = fmul fast float %2254, %2253
  %2256 = fdiv fast float %2243, %2233
  %2257 = call float @dx.op.unary.f32(i32 7, float %2256)  ; Saturate(value)
  %2258 = fmul fast float %2257, 2.000000e+00
  %2259 = fsub fast float 3.000000e+00, %2258
  %2260 = fmul fast float %2257, %2257
  %2261 = fmul fast float %2260, %2259
  br label %2290

; <label>:2262                                    ; preds = %2222
  %2263 = fadd fast float %2231, %2223
  %2264 = fadd fast float %2231, %2223
  %2265 = fadd fast float %2231, %2223
  %2266 = call float @dx.op.unary.f32(i32 7, float %2263)  ; Saturate(value)
  %2267 = call float @dx.op.unary.f32(i32 7, float %2264)  ; Saturate(value)
  %2268 = call float @dx.op.unary.f32(i32 7, float %2265)  ; Saturate(value)
  %2269 = fdiv fast float %2266, %2233
  %2270 = call float @dx.op.unary.f32(i32 7, float %2269)  ; Saturate(value)
  %2271 = fmul fast float %2270, 2.000000e+00
  %2272 = fsub fast float 3.000000e+00, %2271
  %2273 = fdiv fast float %2267, %2233
  %2274 = call float @dx.op.unary.f32(i32 7, float %2273)  ; Saturate(value)
  %2275 = fmul fast float %2274, 2.000000e+00
  %2276 = fsub fast float 3.000000e+00, %2275
  %2277 = fdiv fast float %2268, %2233
  %2278 = call float @dx.op.unary.f32(i32 7, float %2277)  ; Saturate(value)
  %2279 = fmul fast float %2278, 2.000000e+00
  %2280 = fsub fast float 3.000000e+00, %2279
  %2281 = fmul fast float %2270, %2270
  %2282 = fmul fast float %2281, %2219
  %2283 = fmul fast float %2282, %2272
  %2284 = fmul fast float %2274, %2274
  %2285 = fmul fast float %2284, %2219
  %2286 = fmul fast float %2285, %2276
  %2287 = fmul fast float %2278, %2278
  %2288 = fmul fast float %2287, %2219
  %2289 = fmul fast float %2288, %2280
  br label %2290

; <label>:2290                                    ; preds = %2262, %2234
  %2291 = phi float [ %2249, %2234 ], [ %2283, %2262 ]
  %2292 = phi float [ %2255, %2234 ], [ %2286, %2262 ]
  %2293 = phi float [ %2261, %2234 ], [ %2289, %2262 ]
  %2294 = fmul fast float %2227, %1906
  %2295 = fmul fast float %1211, 2.000000e+00
  %2296 = fmul fast float %1212, 2.000000e+00
  %2297 = fmul fast float %1094, 2.000000e+00
  %2298 = fmul fast float %2297, %2224
  %2299 = fmul fast float %1095, 2.000000e+00
  %2300 = fmul fast float %2299, %2225
  %2301 = fmul fast float %1096, 2.000000e+00
  %2302 = fmul fast float %2301, %2226
  %2303 = fcmp fast ogt float %1218, 0.000000e+00
  br i1 %2303, label %2305, label %2304, !dx.controlflow.hints !94

; <label>:2304                                    ; preds = %2290
  br label %2305

; <label>:2305                                    ; preds = %2304, %2290
  %2306 = phi float [ 0.000000e+00, %2304 ], [ %2197, %2290 ]
  %2307 = phi float [ 0.000000e+00, %2304 ], [ %2199, %2290 ]
  %2308 = phi float [ 1.000000e+00, %2304 ], [ %2201, %2290 ]
  %2309 = fmul fast float %2295, %1975
  %2310 = fmul fast float %2298, %2298
  %2311 = fmul fast float %2300, %2300
  %2312 = fmul fast float %2302, %2302
  %2313 = fmul fast float %1980, %2296
  %2314 = fmul fast float %1981, %2296
  %2315 = fadd fast float %2306, %2313
  %2316 = fadd fast float %2307, %2314
  %2317 = call float @dx.op.dot3.f32(i32 55, float %2315, float %2316, float %2308, float %2315, float %2316, float %2308)  ; Dot3(ax,ay,az,bx,by,bz)
  %2318 = call float @dx.op.unary.f32(i32 25, float %2317)  ; Rsqrt(value)
  %2319 = fmul fast float %2318, %2315
  %2320 = fmul fast float %2318, %2316
  %2321 = fmul fast float %2318, %2308
  %2322 = fsub fast float %2294, %2182
  %2323 = fmul fast float %2322, %1129
  %2324 = fmul fast float %2323, %2291
  %2325 = fadd fast float %2324, %2182
  %2326 = fsub fast float %2310, %2192
  %2327 = fsub fast float %2311, %2193
  %2328 = fsub fast float %2312, %2194
  %2329 = fmul fast float %2326, %1097
  %2330 = fmul fast float %2329, %2291
  %2331 = fmul fast float %2327, %1097
  %2332 = fmul fast float %2331, %2292
  %2333 = fmul fast float %2328, %1097
  %2334 = fmul fast float %2333, %2293
  %2335 = fadd fast float %2330, %2192
  %2336 = fadd fast float %2332, %2193
  %2337 = fadd fast float %2334, %2194
  %2338 = fsub fast float %2319, %2197
  %2339 = fsub fast float %2320, %2199
  %2340 = fsub fast float %2321, %2201
  %2341 = fmul fast float %2338, %2291
  %2342 = fmul fast float %2339, %2292
  %2343 = fmul fast float %2340, %2293
  %2344 = fadd fast float %2341, %2197
  %2345 = fadd fast float %2342, %2199
  %2346 = fadd fast float %2343, %2201
  %2347 = fsub fast float %2309, %2204
  %2348 = fmul fast float %2291, %2347
  %2349 = fadd fast float %2348, %2204
  %2350 = fcmp fast ogt float %1232, 0.000000e+00
  br i1 %2350, label %2352, label %2351, !dx.controlflow.hints !85

; <label>:2351                                    ; preds = %2305
  br label %2352

; <label>:2352                                    ; preds = %2351, %2305
  %2353 = phi float [ %1528, %2351 ], [ %1529, %2305 ]
  %2354 = phi float [ %1529, %2351 ], [ %1528, %2305 ]
  %2355 = fmul fast float %2353, %1231
  %2356 = fmul fast float %2354, %1231
  %2357 = fcmp fast ogt float %1233, 0.000000e+00
  br i1 %2357, label %2358, label %2363, !dx.controlflow.hints !86

; <label>:2358                                    ; preds = %2352
  %2359 = fmul fast float %2355, %1106
  %2360 = fmul fast float %2356, %1107
  %2361 = fadd fast float %2359, %1108
  %2362 = fadd fast float %2360, %1109
  br label %2363

; <label>:2363                                    ; preds = %2358, %2352
  %2364 = phi float [ %2361, %2358 ], [ %2355, %2352 ]
  %2365 = phi float [ %2362, %2358 ], [ %2356, %2352 ]
  %2366 = call float @dx.op.unary.f32(i32 84, float %2364)  ; DerivCoarseY(value)
  %2367 = call float @dx.op.unary.f32(i32 84, float %2365)  ; DerivCoarseY(value)
  %2368 = call float @dx.op.unary.f32(i32 83, float %2364)  ; DerivCoarseX(value)
  %2369 = call float @dx.op.unary.f32(i32 83, float %2365)  ; DerivCoarseX(value)
  %2370 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2371 = extractvalue %dx.types.CBufRet.f32 %2370, 0
  %2372 = fmul fast float %2371, %2368
  %2373 = fmul fast float %2371, %2369
  %2374 = extractvalue %dx.types.CBufRet.f32 %2370, 1
  %2375 = fmul fast float %2374, %2366
  %2376 = fmul fast float %2374, %2367
  %2377 = icmp ne i32 %1293, -1
  %2378 = and i32 %2097, 65535
  %2379 = icmp eq i32 %1293, %2378
  %2380 = and i1 %2377, %2379
  br i1 %2380, label %2381, label %2399

; <label>:2381                                    ; preds = %2363
  %2382 = call float @dx.op.dot2.f32(i32 54, float %2372, float %2373, float %2372, float %2373)  ; Dot2(ax,ay,bx,by)
  %2383 = call float @dx.op.dot2.f32(i32 54, float %2375, float %2376, float %2375, float %2376)  ; Dot2(ax,ay,bx,by)
  %2384 = call float @dx.op.unary.f32(i32 24, float %2382)  ; Sqrt(value)
  %2385 = call float @dx.op.unary.f32(i32 24, float %2383)  ; Sqrt(value)
  %2386 = call float @dx.op.binary.f32(i32 35, float %2384, float %2385)  ; FMax(a,b)
  %2387 = call float @dx.op.binary.f32(i32 36, float %2384, float %2385)  ; FMin(a,b)
  %2388 = fdiv fast float %2386, %2387
  %2389 = call float @dx.op.unary.f32(i32 28, float %2388)  ; Round_pi(value)
  %2390 = call float @dx.op.binary.f32(i32 36, float %2389, float 4.000000e+00)  ; FMin(a,b)
  %2391 = fmul fast float %2386, 8.192000e+03
  %2392 = fdiv fast float %2391, %2390
  %2393 = call float @dx.op.unary.f32(i32 23, float %2392)  ; Log(value)
  %2394 = fptoui float %2393 to i32
  %2395 = shl i32 %2394, 20
  %2396 = and i32 %2395, 15728640
  %2397 = and i32 %2097, -15728641
  %2398 = or i32 %2396, %2397
  br label %2399

; <label>:2399                                    ; preds = %2381, %2363
  %2400 = phi i32 [ %2398, %2381 ], [ %2097, %2363 ]
  %2401 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2402 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1474, %dx.types.Handle %2401, float %2364, float %2365, float undef, float undef, i32 0, i32 0, i32 undef, float %2372, float %2373, float undef, float %2375, float %2376, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2403 = extractvalue %dx.types.ResRet.f32 %2402, 0
  %2404 = extractvalue %dx.types.ResRet.f32 %2402, 1
  %2405 = extractvalue %dx.types.ResRet.f32 %2402, 2
  %2406 = extractvalue %dx.types.ResRet.f32 %2402, 3
  %2407 = fmul fast float %2404, 2.000000e+00
  %2408 = fmul fast float %2406, 2.000000e+00
  %2409 = fadd fast float %2407, -1.000000e+00
  %2410 = fadd fast float %2408, -1.000000e+00
  %2411 = fmul fast float %2409, %2409
  %2412 = fcmp fast ogt float %2409, 0.000000e+00
  %2413 = fsub fast float -0.000000e+00, %2411
  %2414 = select i1 %2412, float %2411, float %2413
  %2415 = fmul fast float %2410, %2410
  %2416 = fcmp fast ogt float %2410, 0.000000e+00
  %2417 = fsub fast float -0.000000e+00, %2415
  %2418 = select i1 %2416, float %2415, float %2417
  %2419 = fadd fast float %2414, %2418
  %2420 = fmul fast float %2419, 5.000000e-01
  %2421 = fsub fast float %2414, %2418
  %2422 = fmul fast float %2421, 5.000000e-01
  %2423 = call float @dx.op.unary.f32(i32 6, float %2420)  ; FAbs(value)
  %2424 = fsub fast float 1.000000e+00, %2423
  %2425 = call float @dx.op.unary.f32(i32 6, float %2422)  ; FAbs(value)
  %2426 = fsub fast float %2424, %2425
  %2427 = call float @dx.op.dot3.f32(i32 55, float %2420, float %2422, float %2426, float %2420, float %2422, float %2426)  ; Dot3(ax,ay,az,bx,by,bz)
  %2428 = call float @dx.op.unary.f32(i32 25, float %2427)  ; Rsqrt(value)
  %2429 = fmul fast float %2420, %2428
  %2430 = fmul fast float %2422, %2428
  %2431 = call float @dx.op.unary.f32(i32 84, float %2364)  ; DerivCoarseY(value)
  %2432 = call float @dx.op.unary.f32(i32 84, float %2365)  ; DerivCoarseY(value)
  %2433 = call float @dx.op.unary.f32(i32 83, float %2364)  ; DerivCoarseX(value)
  %2434 = call float @dx.op.unary.f32(i32 83, float %2365)  ; DerivCoarseX(value)
  %2435 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2436 = extractvalue %dx.types.CBufRet.f32 %2435, 0
  %2437 = fmul fast float %2436, %2433
  %2438 = fmul fast float %2436, %2434
  %2439 = extractvalue %dx.types.CBufRet.f32 %2435, 1
  %2440 = fmul fast float %2439, %2431
  %2441 = fmul fast float %2439, %2432
  %2442 = icmp ne i32 %1292, -1
  %2443 = and i32 %2400, 65535
  %2444 = icmp eq i32 %1292, %2443
  %2445 = and i1 %2442, %2444
  br i1 %2445, label %2446, label %2464

; <label>:2446                                    ; preds = %2399
  %2447 = call float @dx.op.dot2.f32(i32 54, float %2437, float %2438, float %2437, float %2438)  ; Dot2(ax,ay,bx,by)
  %2448 = call float @dx.op.dot2.f32(i32 54, float %2440, float %2441, float %2440, float %2441)  ; Dot2(ax,ay,bx,by)
  %2449 = call float @dx.op.unary.f32(i32 24, float %2447)  ; Sqrt(value)
  %2450 = call float @dx.op.unary.f32(i32 24, float %2448)  ; Sqrt(value)
  %2451 = call float @dx.op.binary.f32(i32 35, float %2449, float %2450)  ; FMax(a,b)
  %2452 = call float @dx.op.binary.f32(i32 36, float %2449, float %2450)  ; FMin(a,b)
  %2453 = fdiv fast float %2451, %2452
  %2454 = call float @dx.op.unary.f32(i32 28, float %2453)  ; Round_pi(value)
  %2455 = call float @dx.op.binary.f32(i32 36, float %2454, float 4.000000e+00)  ; FMin(a,b)
  %2456 = fmul fast float %2451, 8.192000e+03
  %2457 = fdiv fast float %2456, %2455
  %2458 = call float @dx.op.unary.f32(i32 23, float %2457)  ; Log(value)
  %2459 = fptoui float %2458 to i32
  %2460 = shl i32 %2459, 20
  %2461 = and i32 %2460, 15728640
  %2462 = and i32 %2400, -15728641
  %2463 = or i32 %2461, %2462
  br label %2464

; <label>:2464                                    ; preds = %2446, %2399
  %2465 = phi i32 [ %2463, %2446 ], [ %2400, %2399 ]
  %2466 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2467 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1464, %dx.types.Handle %2466, float %2364, float %2365, float undef, float undef, i32 0, i32 0, i32 undef, float %2437, float %2438, float undef, float %2440, float %2441, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2468 = extractvalue %dx.types.ResRet.f32 %2467, 0
  %2469 = extractvalue %dx.types.ResRet.f32 %2467, 1
  %2470 = extractvalue %dx.types.ResRet.f32 %2467, 2
  %2471 = extractvalue %dx.types.ResRet.f32 %2467, 3
  %2472 = fsub fast float 1.000000e+00, %2471
  br i1 %2350, label %2473, label %2476, !dx.controlflow.hints !87

; <label>:2473                                    ; preds = %2464
  %2474 = fsub fast float -0.000000e+00, %2430
  %2475 = fsub fast float -0.000000e+00, %2429
  br label %2476

; <label>:2476                                    ; preds = %2473, %2464
  %2477 = phi float [ %2474, %2473 ], [ %2429, %2464 ]
  %2478 = phi float [ %2475, %2473 ], [ %2430, %2464 ]
  %2479 = call float @dx.op.unary.f32(i32 84, float %1528)  ; DerivCoarseY(value)
  %2480 = call float @dx.op.unary.f32(i32 84, float %1529)  ; DerivCoarseY(value)
  %2481 = call float @dx.op.unary.f32(i32 83, float %1528)  ; DerivCoarseX(value)
  %2482 = call float @dx.op.unary.f32(i32 83, float %1529)  ; DerivCoarseX(value)
  %2483 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2484 = extractvalue %dx.types.CBufRet.f32 %2483, 0
  %2485 = fmul fast float %2484, %2481
  %2486 = fmul fast float %2484, %2482
  %2487 = extractvalue %dx.types.CBufRet.f32 %2483, 1
  %2488 = fmul fast float %2487, %2479
  %2489 = fmul fast float %2487, %2480
  %2490 = icmp ne i32 %1275, -1
  %2491 = and i32 %2465, 65535
  %2492 = icmp eq i32 %1275, %2491
  %2493 = and i1 %2490, %2492
  br i1 %2493, label %2494, label %2512

; <label>:2494                                    ; preds = %2476
  %2495 = call float @dx.op.dot2.f32(i32 54, float %2485, float %2486, float %2485, float %2486)  ; Dot2(ax,ay,bx,by)
  %2496 = call float @dx.op.dot2.f32(i32 54, float %2488, float %2489, float %2488, float %2489)  ; Dot2(ax,ay,bx,by)
  %2497 = call float @dx.op.unary.f32(i32 24, float %2495)  ; Sqrt(value)
  %2498 = call float @dx.op.unary.f32(i32 24, float %2496)  ; Sqrt(value)
  %2499 = call float @dx.op.binary.f32(i32 35, float %2497, float %2498)  ; FMax(a,b)
  %2500 = call float @dx.op.binary.f32(i32 36, float %2497, float %2498)  ; FMin(a,b)
  %2501 = fdiv fast float %2499, %2500
  %2502 = call float @dx.op.unary.f32(i32 28, float %2501)  ; Round_pi(value)
  %2503 = call float @dx.op.binary.f32(i32 36, float %2502, float 4.000000e+00)  ; FMin(a,b)
  %2504 = fmul fast float %2499, 8.192000e+03
  %2505 = fdiv fast float %2504, %2503
  %2506 = call float @dx.op.unary.f32(i32 23, float %2505)  ; Log(value)
  %2507 = fptoui float %2506 to i32
  %2508 = shl i32 %2507, 20
  %2509 = and i32 %2508, 15728640
  %2510 = and i32 %2465, -15728641
  %2511 = or i32 %2509, %2510
  br label %2512

; <label>:2512                                    ; preds = %2494, %2476
  %2513 = phi i32 [ %2511, %2494 ], [ %2465, %2476 ]
  %2514 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2515 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1354, %dx.types.Handle %2514, float %1528, float %1529, float undef, float undef, i32 0, i32 0, i32 undef, float %2485, float %2486, float undef, float %2488, float %2489, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2516 = extractvalue %dx.types.ResRet.f32 %2515, 0
  %2517 = extractvalue %dx.types.ResRet.f32 %2515, 1
  %2518 = extractvalue %dx.types.ResRet.f32 %2515, 2
  %2519 = fmul fast float %1228, 2.000000e+00
  %2520 = fsub fast float %1908, %2206
  %2521 = fmul fast float %2291, %2520
  %2522 = fadd fast float %2521, %2206
  %2523 = fadd fast float %2519, -1.000000e+00
  %2524 = fadd fast float %2523, %2522
  %2525 = fadd fast float %2523, %2206
  %2526 = fadd fast float %2525, %2521
  %2527 = call float @dx.op.unary.f32(i32 7, float %2524)  ; Saturate(value)
  %2528 = call float @dx.op.unary.f32(i32 7, float %2526)  ; Saturate(value)
  %2529 = fsub fast float %2037, %2527
  %2530 = fsub fast float %2037, %2528
  %2531 = call float @dx.op.unary.f32(i32 7, float %2529)  ; Saturate(value)
  %2532 = call float @dx.op.unary.f32(i32 7, float %2530)  ; Saturate(value)
  %2533 = fcmp fast ogt float %1228, 0.000000e+00
  br i1 %2533, label %2535, label %2534, !dx.controlflow.hints !93

; <label>:2534                                    ; preds = %2512
  br label %2535

; <label>:2535                                    ; preds = %2534, %2512
  %2536 = phi float [ %2037, %2534 ], [ %2531, %2512 ]
  %2537 = phi float [ %2037, %2534 ], [ %2532, %2512 ]
  %2538 = fcmp fast ogt float %1195, 0.000000e+00
  br i1 %2538, label %2539, label %2540, !dx.controlflow.hints !90

; <label>:2539                                    ; preds = %2535
  br label %2540

; <label>:2540                                    ; preds = %2539, %2535
  %2541 = phi float [ %1720, %2539 ], [ 0.000000e+00, %2535 ]
  %2542 = fcmp fast ogt float %1227, 0.000000e+00
  br i1 %2542, label %2544, label %2543, !dx.controlflow.hints !91

; <label>:2543                                    ; preds = %2540
  br label %2544

; <label>:2544                                    ; preds = %2543, %2540
  %2545 = phi float [ 1.000000e+00, %2543 ], [ %2536, %2540 ]
  %2546 = phi float [ 1.000000e+00, %2543 ], [ %2537, %2540 ]
  %2547 = call float @dx.op.unary.f32(i32 24, float %2100)  ; Sqrt(value)
  %2548 = call float @dx.op.unary.f32(i32 24, float %2101)  ; Sqrt(value)
  %2549 = call float @dx.op.unary.f32(i32 24, float %2102)  ; Sqrt(value)
  %2550 = fmul fast float %1222, 2.000000e+00
  %2551 = fsub fast float 1.000000e+00, %1225
  %2552 = fadd fast float %1226, 1.000000e+00
  %2553 = fmul fast float %2552, %2551
  %2554 = fsub fast float %1226, %2553
  %2555 = fcmp fast oeq float %1226, 0.000000e+00
  %2556 = select i1 %2555, float 0x3F1A36E2E0000000, float %1226
  br i1 %2133, label %2557, label %2585, !dx.controlflow.hints !92

; <label>:2557                                    ; preds = %2544
  %2558 = fmul fast float %2545, %2541
  %2559 = fmul fast float %2546, %2541
  %2560 = fmul fast float %2546, %2541
  %2561 = fadd fast float %2554, %2558
  %2562 = fadd fast float %2554, %2559
  %2563 = fadd fast float %2554, %2560
  %2564 = call float @dx.op.unary.f32(i32 7, float %2561)  ; Saturate(value)
  %2565 = call float @dx.op.unary.f32(i32 7, float %2562)  ; Saturate(value)
  %2566 = call float @dx.op.unary.f32(i32 7, float %2563)  ; Saturate(value)
  %2567 = fdiv fast float %2564, %2556
  %2568 = call float @dx.op.unary.f32(i32 7, float %2567)  ; Saturate(value)
  %2569 = fmul fast float %2568, 2.000000e+00
  %2570 = fsub fast float 3.000000e+00, %2569
  %2571 = fmul fast float %2568, %2568
  %2572 = fmul fast float %2571, %2570
  %2573 = fdiv fast float %2565, %2556
  %2574 = call float @dx.op.unary.f32(i32 7, float %2573)  ; Saturate(value)
  %2575 = fmul fast float %2574, 2.000000e+00
  %2576 = fsub fast float 3.000000e+00, %2575
  %2577 = fmul fast float %2574, %2574
  %2578 = fmul fast float %2577, %2576
  %2579 = fdiv fast float %2566, %2556
  %2580 = call float @dx.op.unary.f32(i32 7, float %2579)  ; Saturate(value)
  %2581 = fmul fast float %2580, 2.000000e+00
  %2582 = fsub fast float 3.000000e+00, %2581
  %2583 = fmul fast float %2580, %2580
  %2584 = fmul fast float %2583, %2582
  br label %2613

; <label>:2585                                    ; preds = %2544
  %2586 = fadd fast float %2554, %2545
  %2587 = fadd fast float %2554, %2546
  %2588 = fadd fast float %2554, %2546
  %2589 = call float @dx.op.unary.f32(i32 7, float %2586)  ; Saturate(value)
  %2590 = call float @dx.op.unary.f32(i32 7, float %2587)  ; Saturate(value)
  %2591 = call float @dx.op.unary.f32(i32 7, float %2588)  ; Saturate(value)
  %2592 = fdiv fast float %2589, %2556
  %2593 = call float @dx.op.unary.f32(i32 7, float %2592)  ; Saturate(value)
  %2594 = fmul fast float %2593, 2.000000e+00
  %2595 = fsub fast float 3.000000e+00, %2594
  %2596 = fdiv fast float %2590, %2556
  %2597 = call float @dx.op.unary.f32(i32 7, float %2596)  ; Saturate(value)
  %2598 = fmul fast float %2597, 2.000000e+00
  %2599 = fsub fast float 3.000000e+00, %2598
  %2600 = fdiv fast float %2591, %2556
  %2601 = call float @dx.op.unary.f32(i32 7, float %2600)  ; Saturate(value)
  %2602 = fmul fast float %2601, 2.000000e+00
  %2603 = fsub fast float 3.000000e+00, %2602
  %2604 = fmul fast float %2593, %2593
  %2605 = fmul fast float %2604, %2541
  %2606 = fmul fast float %2605, %2595
  %2607 = fmul fast float %2597, %2597
  %2608 = fmul fast float %2607, %2541
  %2609 = fmul fast float %2608, %2599
  %2610 = fmul fast float %2601, %2601
  %2611 = fmul fast float %2610, %2541
  %2612 = fmul fast float %2611, %2603
  br label %2613

; <label>:2613                                    ; preds = %2585, %2557
  %2614 = phi float [ %2572, %2557 ], [ %2606, %2585 ]
  %2615 = phi float [ %2578, %2557 ], [ %2609, %2585 ]
  %2616 = phi float [ %2584, %2557 ], [ %2612, %2585 ]
  %2617 = fmul fast float %2550, %2035
  %2618 = fmul fast float %1223, 2.000000e+00
  %2619 = fmul fast float %1224, 2.000000e+00
  %2620 = fmul fast float %1102, 2.000000e+00
  %2621 = fmul fast float %2620, %2547
  %2622 = fmul fast float %1103, 2.000000e+00
  %2623 = fmul fast float %2622, %2548
  %2624 = fmul fast float %1104, 2.000000e+00
  %2625 = fmul fast float %2624, %2549
  %2626 = fcmp fast ogt float %1230, 0.000000e+00
  br i1 %2626, label %2628, label %2627, !dx.controlflow.hints !94

; <label>:2627                                    ; preds = %2613
  br label %2628

; <label>:2628                                    ; preds = %2627, %2613
  %2629 = phi float [ 0.000000e+00, %2627 ], [ %2344, %2613 ]
  %2630 = phi float [ 0.000000e+00, %2627 ], [ %2345, %2613 ]
  %2631 = phi float [ 1.000000e+00, %2627 ], [ %2346, %2613 ]
  %2632 = fmul fast float %2618, %2104
  %2633 = fmul fast float %2621, %2621
  %2634 = fmul fast float %2623, %2623
  %2635 = fmul fast float %2625, %2625
  %2636 = fmul fast float %2109, %2619
  %2637 = fmul fast float %2110, %2619
  %2638 = fadd fast float %2629, %2636
  %2639 = fadd fast float %2630, %2637
  %2640 = call float @dx.op.dot3.f32(i32 55, float %2638, float %2639, float %2631, float %2638, float %2639, float %2631)  ; Dot3(ax,ay,az,bx,by,bz)
  %2641 = call float @dx.op.unary.f32(i32 25, float %2640)  ; Rsqrt(value)
  %2642 = fmul fast float %2641, %2638
  %2643 = fmul fast float %2641, %2639
  %2644 = fmul fast float %2641, %2631
  %2645 = fsub fast float %2617, %2325
  %2646 = fmul fast float %2645, %1130
  %2647 = fmul fast float %2646, %2614
  %2648 = fadd fast float %2647, %2325
  %2649 = fsub fast float %2633, %2335
  %2650 = fsub fast float %2634, %2336
  %2651 = fsub fast float %2635, %2337
  %2652 = fmul fast float %2649, %1105
  %2653 = fmul fast float %2652, %2614
  %2654 = fmul fast float %2650, %1105
  %2655 = fmul fast float %2654, %2615
  %2656 = fmul fast float %2651, %1105
  %2657 = fmul fast float %2656, %2616
  %2658 = fadd fast float %2653, %2335
  %2659 = fadd fast float %2655, %2336
  %2660 = fadd fast float %2657, %2337
  %2661 = fsub fast float %2642, %2344
  %2662 = fsub fast float %2643, %2345
  %2663 = fsub fast float %2644, %2346
  %2664 = fmul fast float %2661, %2614
  %2665 = fmul fast float %2662, %2615
  %2666 = fmul fast float %2663, %2616
  %2667 = fadd fast float %2664, %2344
  %2668 = fadd fast float %2665, %2345
  %2669 = fadd fast float %2666, %2346
  %2670 = fsub fast float %2632, %2349
  %2671 = fmul fast float %2614, %2670
  %2672 = fadd fast float %2671, %2349
  %2673 = fsub fast float 1.000000e+00, %2117
  %2674 = uitofp i32 %115 to float
  %2675 = fptoui float %2674 to i32
  %2676 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %2677 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2676, i32 %2675, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2678 = extractvalue %dx.types.ResRet.i32 %2677, 0
  %2679 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2680 = extractvalue %dx.types.CBufRet.f32 %2679, 2
  %2681 = fptoui float %2680 to i32
  %2682 = icmp eq i32 %2678, 0
  %2683 = icmp uge i32 %2678, %2681
  %2684 = or i1 %2682, %2683
  br i1 %2684, label %2691, label %2685

; <label>:2685                                    ; preds = %2628
  %2686 = extractvalue %dx.types.CBufRet.f32 %2679, 1
  %2687 = fptosi float %2686 to i32
  %2688 = shl i32 %2678, 2
  %2689 = mul i32 %2688, %2687
  %2690 = uitofp i32 %2689 to float
  br label %2691

; <label>:2691                                    ; preds = %2685, %2628
  %2692 = phi float [ %2690, %2685 ], [ 0.000000e+00, %2628 ]
  %2693 = call float @dx.op.binary.f32(i32 35, float %2161, float %2291)  ; FMax(a,b)
  %2694 = call float @dx.op.binary.f32(i32 35, float %2161, float %2292)  ; FMax(a,b)
  %2695 = call float @dx.op.binary.f32(i32 35, float %2161, float %2293)  ; FMax(a,b)
  %2696 = call float @dx.op.binary.f32(i32 35, float %2614, float 0.000000e+00)  ; FMax(a,b)
  %2697 = call float @dx.op.binary.f32(i32 35, float %2615, float 0.000000e+00)  ; FMax(a,b)
  %2698 = call float @dx.op.binary.f32(i32 35, float %2616, float 0.000000e+00)  ; FMax(a,b)
  %2699 = call float @dx.op.binary.f32(i32 35, float %2696, float %2693)  ; FMax(a,b)
  %2700 = call float @dx.op.binary.f32(i32 35, float %2697, float %2694)  ; FMax(a,b)
  %2701 = call float @dx.op.binary.f32(i32 35, float %2698, float %2695)  ; FMax(a,b)
  %2702 = fmul fast float %2673, %1155
  %2703 = fmul fast float %1677, 2.000000e+00
  %2704 = fmul fast float %2703, %2648
  %2705 = select i1 %2111, float %2704, float %2648
  %2706 = fsub fast float %2705, %1677
  %2707 = fmul fast float %2699, %2706
  %2708 = fadd fast float %2707, %1677
  %2709 = fmul fast float %1150, 2.000000e+00
  %2710 = fmul fast float %2709, %2672
  %2711 = select i1 %2111, float %2710, float %2672
  %2712 = fsub fast float %2711, %1150
  %2713 = fmul fast float %2699, %2712
  %2714 = fadd fast float %2713, %1150
  %2715 = fmul fast float %1637, 2.000000e+00
  %2716 = fmul fast float %2715, %2658
  %2717 = fmul fast float %1638, 2.000000e+00
  %2718 = fmul fast float %2717, %2659
  %2719 = fmul fast float %1639, 2.000000e+00
  %2720 = fmul fast float %2719, %2660
  %2721 = select i1 %2111, float %2716, float %2658
  %2722 = select i1 %2111, float %2718, float %2659
  %2723 = select i1 %2111, float %2720, float %2660
  %2724 = fsub fast float %2721, %1637
  %2725 = fsub fast float %2722, %1638
  %2726 = fsub fast float %2723, %1639
  %2727 = fmul fast float %2699, %2724
  %2728 = fmul fast float %2700, %2725
  %2729 = fmul fast float %2701, %2726
  %2730 = fadd fast float %2727, %1637
  %2731 = fadd fast float %2728, %1638
  %2732 = fadd fast float %2729, %1639
  %2733 = fmul fast float %1240, 2.000000e+00
  %2734 = fsub fast float %2037, %2522
  %2735 = fmul fast float %2614, %2734
  %2736 = fadd fast float %2733, -1.000000e+00
  %2737 = fadd fast float %2736, %2522
  %2738 = fadd fast float %2737, %2735
  %2739 = call float @dx.op.unary.f32(i32 7, float %2738)  ; Saturate(value)
  %2740 = fsub fast float %2405, %2739
  %2741 = call float @dx.op.unary.f32(i32 7, float %2740)  ; Saturate(value)
  %2742 = fcmp fast ogt float %1240, 0.000000e+00
  br i1 %2742, label %2744, label %2743, !dx.controlflow.hints !93

; <label>:2743                                    ; preds = %2691
  br label %2744

; <label>:2744                                    ; preds = %2743, %2691
  %2745 = phi float [ %2405, %2743 ], [ %2741, %2691 ]
  %2746 = fcmp fast ogt float %1196, 0.000000e+00
  br i1 %2746, label %2747, label %2748, !dx.controlflow.hints !90

; <label>:2747                                    ; preds = %2744
  br label %2748

; <label>:2748                                    ; preds = %2747, %2744
  %2749 = phi float [ %1721, %2747 ], [ 0.000000e+00, %2744 ]
  %2750 = fcmp fast ogt float %1239, 0.000000e+00
  br i1 %2750, label %2752, label %2751, !dx.controlflow.hints !91

; <label>:2751                                    ; preds = %2748
  br label %2752

; <label>:2752                                    ; preds = %2751, %2748
  %2753 = phi float [ 1.000000e+00, %2751 ], [ %2745, %2748 ]
  %2754 = call float @dx.op.unary.f32(i32 24, float %2468)  ; Sqrt(value)
  %2755 = call float @dx.op.unary.f32(i32 24, float %2469)  ; Sqrt(value)
  %2756 = call float @dx.op.unary.f32(i32 24, float %2470)  ; Sqrt(value)
  %2757 = fmul fast float %1234, 2.000000e+00
  %2758 = fsub fast float 1.000000e+00, %1237
  %2759 = fadd fast float %1238, 1.000000e+00
  %2760 = fmul fast float %2759, %2758
  %2761 = fsub fast float %1238, %2760
  %2762 = fcmp fast oeq float %1238, 0.000000e+00
  %2763 = select i1 %2762, float 0x3F1A36E2E0000000, float %1238
  br i1 %2133, label %2764, label %2801, !dx.controlflow.hints !92

; <label>:2764                                    ; preds = %2752
  %2765 = fmul fast float %2753, %2749
  %2766 = fmul fast float %2753, %2749
  %2767 = fmul fast float %2753, %2749
  %2768 = fmul fast float %2753, %2749
  %2769 = fadd fast float %2761, %2765
  %2770 = fadd fast float %2761, %2766
  %2771 = fadd fast float %2761, %2767
  %2772 = fadd fast float %2761, %2768
  %2773 = call float @dx.op.unary.f32(i32 7, float %2769)  ; Saturate(value)
  %2774 = call float @dx.op.unary.f32(i32 7, float %2770)  ; Saturate(value)
  %2775 = call float @dx.op.unary.f32(i32 7, float %2771)  ; Saturate(value)
  %2776 = call float @dx.op.unary.f32(i32 7, float %2772)  ; Saturate(value)
  %2777 = fdiv fast float %2773, %2763
  %2778 = call float @dx.op.unary.f32(i32 7, float %2777)  ; Saturate(value)
  %2779 = fmul fast float %2778, 2.000000e+00
  %2780 = fsub fast float 3.000000e+00, %2779
  %2781 = fmul fast float %2778, %2778
  %2782 = fmul fast float %2781, %2780
  %2783 = fdiv fast float %2774, %2763
  %2784 = call float @dx.op.unary.f32(i32 7, float %2783)  ; Saturate(value)
  %2785 = fmul fast float %2784, 2.000000e+00
  %2786 = fsub fast float 3.000000e+00, %2785
  %2787 = fmul fast float %2784, %2784
  %2788 = fmul fast float %2787, %2786
  %2789 = fdiv fast float %2775, %2763
  %2790 = call float @dx.op.unary.f32(i32 7, float %2789)  ; Saturate(value)
  %2791 = fmul fast float %2790, 2.000000e+00
  %2792 = fsub fast float 3.000000e+00, %2791
  %2793 = fmul fast float %2790, %2790
  %2794 = fmul fast float %2793, %2792
  %2795 = fdiv fast float %2776, %2763
  %2796 = call float @dx.op.unary.f32(i32 7, float %2795)  ; Saturate(value)
  %2797 = fmul fast float %2796, 2.000000e+00
  %2798 = fsub fast float 3.000000e+00, %2797
  %2799 = fmul fast float %2796, %2796
  %2800 = fmul fast float %2799, %2798
  br label %2838

; <label>:2801                                    ; preds = %2752
  %2802 = fadd fast float %2761, %2753
  %2803 = fadd fast float %2761, %2753
  %2804 = fadd fast float %2761, %2753
  %2805 = fadd fast float %2761, %2753
  %2806 = call float @dx.op.unary.f32(i32 7, float %2802)  ; Saturate(value)
  %2807 = call float @dx.op.unary.f32(i32 7, float %2803)  ; Saturate(value)
  %2808 = call float @dx.op.unary.f32(i32 7, float %2804)  ; Saturate(value)
  %2809 = call float @dx.op.unary.f32(i32 7, float %2805)  ; Saturate(value)
  %2810 = fdiv fast float %2806, %2763
  %2811 = call float @dx.op.unary.f32(i32 7, float %2810)  ; Saturate(value)
  %2812 = fmul fast float %2811, 2.000000e+00
  %2813 = fsub fast float 3.000000e+00, %2812
  %2814 = fdiv fast float %2807, %2763
  %2815 = call float @dx.op.unary.f32(i32 7, float %2814)  ; Saturate(value)
  %2816 = fmul fast float %2815, 2.000000e+00
  %2817 = fsub fast float 3.000000e+00, %2816
  %2818 = fdiv fast float %2808, %2763
  %2819 = call float @dx.op.unary.f32(i32 7, float %2818)  ; Saturate(value)
  %2820 = fmul fast float %2819, 2.000000e+00
  %2821 = fsub fast float 3.000000e+00, %2820
  %2822 = fdiv fast float %2809, %2763
  %2823 = call float @dx.op.unary.f32(i32 7, float %2822)  ; Saturate(value)
  %2824 = fmul fast float %2823, 2.000000e+00
  %2825 = fsub fast float 3.000000e+00, %2824
  %2826 = fmul fast float %2811, %2811
  %2827 = fmul fast float %2826, %2749
  %2828 = fmul fast float %2827, %2813
  %2829 = fmul fast float %2815, %2815
  %2830 = fmul fast float %2829, %2749
  %2831 = fmul fast float %2830, %2817
  %2832 = fmul fast float %2819, %2819
  %2833 = fmul fast float %2832, %2749
  %2834 = fmul fast float %2833, %2821
  %2835 = fmul fast float %2823, %2823
  %2836 = fmul fast float %2835, %2749
  %2837 = fmul fast float %2836, %2825
  br label %2838

; <label>:2838                                    ; preds = %2801, %2764
  %2839 = phi float [ %2782, %2764 ], [ %2828, %2801 ]
  %2840 = phi float [ %2788, %2764 ], [ %2831, %2801 ]
  %2841 = phi float [ %2794, %2764 ], [ %2834, %2801 ]
  %2842 = phi float [ %2800, %2764 ], [ %2837, %2801 ]
  %2843 = fmul fast float %2757, %2403
  %2844 = fmul fast float %1235, 2.000000e+00
  %2845 = fmul fast float %1236, 2.000000e+00
  %2846 = fmul fast float %1110, 2.000000e+00
  %2847 = fmul fast float %2846, %2754
  %2848 = fmul fast float %1111, 2.000000e+00
  %2849 = fmul fast float %2848, %2755
  %2850 = fmul fast float %1112, 2.000000e+00
  %2851 = fmul fast float %2850, %2756
  %2852 = fcmp fast ogt float %1242, 0.000000e+00
  br i1 %2852, label %2854, label %2853, !dx.controlflow.hints !94

; <label>:2853                                    ; preds = %2838
  br label %2854

; <label>:2854                                    ; preds = %2853, %2838
  %2855 = phi float [ 0.000000e+00, %2853 ], [ %2667, %2838 ]
  %2856 = phi float [ 0.000000e+00, %2853 ], [ %2668, %2838 ]
  %2857 = phi float [ 1.000000e+00, %2853 ], [ %2669, %2838 ]
  %2858 = fmul fast float %2844, %2472
  %2859 = fmul fast float %2847, %2847
  %2860 = fmul fast float %2849, %2849
  %2861 = fmul fast float %2851, %2851
  %2862 = fmul fast float %2477, %2845
  %2863 = fmul fast float %2478, %2845
  %2864 = fadd fast float %2855, %2862
  %2865 = fadd fast float %2856, %2863
  %2866 = call float @dx.op.dot3.f32(i32 55, float %2864, float %2865, float %2857, float %2864, float %2865, float %2857)  ; Dot3(ax,ay,az,bx,by,bz)
  %2867 = call float @dx.op.unary.f32(i32 25, float %2866)  ; Rsqrt(value)
  %2868 = fmul fast float %2867, %2864
  %2869 = fmul fast float %2867, %2865
  %2870 = fsub fast float %2843, %2708
  %2871 = fmul fast float %2870, %1131
  %2872 = fmul fast float %2871, %2839
  %2873 = fadd fast float %2872, %2708
  %2874 = fsub fast float %2859, %2730
  %2875 = fsub fast float %2860, %2731
  %2876 = fsub fast float %2861, %2732
  %2877 = fmul fast float %2874, %1113
  %2878 = fmul fast float %2877, %2839
  %2879 = fmul fast float %2875, %1113
  %2880 = fmul fast float %2879, %2840
  %2881 = fmul fast float %2876, %1113
  %2882 = fmul fast float %2881, %2841
  %2883 = fadd fast float %2878, %2730
  %2884 = fadd fast float %2880, %2731
  %2885 = fadd fast float %2882, %2732
  %2886 = fsub fast float %2868, %2667
  %2887 = fsub fast float %2869, %2668
  %2888 = fmul fast float %2886, %2839
  %2889 = fmul fast float %2887, %2840
  %2890 = fadd fast float %2888, %2667
  %2891 = fadd fast float %2889, %2668
  %2892 = fsub fast float %2858, %2714
  %2893 = fmul fast float %2839, %2892
  %2894 = fadd fast float %2893, %2714
  %2895 = fsub fast float 1.000000e+00, %1193
  %2896 = fsub fast float 1.000000e+00, %1194
  %2897 = fsub fast float 1.000000e+00, %1195
  %2898 = fsub fast float 1.000000e+00, %1196
  %2899 = fcmp fast oeq float %2692, 0.000000e+00
  br i1 %2899, label %2915, label %2900

; <label>:2900                                    ; preds = %2854
  %2901 = fadd fast float %2692, 8.000000e+00
  %2902 = fptoui float %2901 to i32
  %2903 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1520, i32 %2902, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2904 = extractvalue %dx.types.ResRet.i32 %2903, 0
  %2905 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %2906 = extractvalue %dx.types.CBufRet.f32 %2905, 2
  %2907 = fptoui float %2906 to i32
  %2908 = icmp ult i32 %2904, %2907
  br i1 %2908, label %2909, label %2915

; <label>:2909                                    ; preds = %2900
  %2910 = extractvalue %dx.types.CBufRet.f32 %2905, 1
  %2911 = fptoui float %2910 to i32
  %2912 = shl i32 %2904, 2
  %2913 = mul i32 %2912, %2911
  %2914 = uitofp i32 %2913 to float
  br label %2915

; <label>:2915                                    ; preds = %2909, %2900, %2854
  %2916 = phi float [ 0.000000e+00, %2854 ], [ %2914, %2909 ], [ 0.000000e+00, %2900 ]
  %2917 = call float @dx.op.binary.f32(i32 35, float %1206, float %2895)  ; FMax(a,b)
  %2918 = call float @dx.op.binary.f32(i32 35, float %1217, float %2896)  ; FMax(a,b)
  %2919 = call float @dx.op.binary.f32(i32 35, float %1229, float %2897)  ; FMax(a,b)
  %2920 = call float @dx.op.binary.f32(i32 35, float %1241, float %2898)  ; FMax(a,b)
  %2921 = fadd fast float %2917, -1.000000e+00
  %2922 = fmul fast float %2921, %2161
  %2923 = fadd fast float %2922, 1.000000e+00
  %2924 = fsub fast float %2918, %2923
  %2925 = fmul fast float %2924, %2292
  %2926 = fadd fast float %2925, %2923
  %2927 = fsub fast float %2919, %2926
  %2928 = fmul fast float %2927, %2616
  %2929 = fadd fast float %2928, %2926
  %2930 = fsub fast float %2920, %2929
  %2931 = fmul fast float %2930, %2842
  %2932 = fadd fast float %2931, %2929
  %2933 = fadd fast float %1636, -1.000000e+00
  %2934 = fmul fast float %2932, %1634
  %2935 = fmul fast float %2932, %1635
  %2936 = fmul fast float %2932, %2933
  %2937 = fadd fast float %2936, 1.000000e+00
  %2938 = call float @dx.op.dot3.f32(i32 55, float %2934, float %2935, float %2937, float %2934, float %2935, float %2937)  ; Dot3(ax,ay,az,bx,by,bz)
  %2939 = call float @dx.op.unary.f32(i32 25, float %2938)  ; Rsqrt(value)
  %2940 = fmul fast float %2934, %2939
  %2941 = fmul fast float %2935, %2939
  %2942 = fmul fast float %2937, %2939
  %2943 = fmul fast float %2932, %2702
  %2944 = fadd fast float %2890, %2940
  %2945 = fadd fast float %2891, %2941
  %2946 = call float @dx.op.dot4.f32(i32 56, float %2944, float %2945, float %2942, float 0.000000e+00, float %2944, float %2945, float %2942, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %2947 = call float @dx.op.unary.f32(i32 25, float %2946)  ; Rsqrt(value)
  %2948 = fmul fast float %2944, %2947
  %2949 = fmul fast float %2945, %2947
  %2950 = fmul fast float %2942, %2947
  %2951 = fcmp fast oeq float %2916, 0.000000e+00
  br i1 %2951, label %2961, label %2952

; <label>:2952                                    ; preds = %2915
  %2953 = fadd fast float %2916, 2.400000e+01
  %2954 = fptoui float %2953 to i32
  %2955 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1518, i32 %2954, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2956 = extractvalue %dx.types.ResRet.i32 %2955, 0
  %2957 = lshr i32 %2956, 16
  %2958 = and i32 %2957, 255
  %2959 = uitofp i32 %2958 to float
  %2960 = fmul fast float %2959, 0x3F70101020000000
  br label %2961

; <label>:2961                                    ; preds = %2952, %2915
  %2962 = phi float [ 1.000000e+00, %2915 ], [ %2960, %2952 ]
  %2963 = call float @dx.op.unary.f32(i32 84, float %1528)  ; DerivCoarseY(value)
  %2964 = call float @dx.op.unary.f32(i32 84, float %1529)  ; DerivCoarseY(value)
  %2965 = call float @dx.op.unary.f32(i32 83, float %1528)  ; DerivCoarseX(value)
  %2966 = call float @dx.op.unary.f32(i32 83, float %1529)  ; DerivCoarseX(value)
  %2967 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2968 = extractvalue %dx.types.CBufRet.f32 %2967, 0
  %2969 = fmul fast float %2968, %2965
  %2970 = fmul fast float %2968, %2966
  %2971 = extractvalue %dx.types.CBufRet.f32 %2967, 1
  %2972 = fmul fast float %2971, %2963
  %2973 = fmul fast float %2971, %2964
  %2974 = icmp ne i32 %1276, -1
  %2975 = and i32 %2513, 65535
  %2976 = icmp eq i32 %1276, %2975
  %2977 = and i1 %2974, %2976
  br i1 %2977, label %2978, label %2996

; <label>:2978                                    ; preds = %2961
  %2979 = call float @dx.op.dot2.f32(i32 54, float %2969, float %2970, float %2969, float %2970)  ; Dot2(ax,ay,bx,by)
  %2980 = call float @dx.op.dot2.f32(i32 54, float %2972, float %2973, float %2972, float %2973)  ; Dot2(ax,ay,bx,by)
  %2981 = call float @dx.op.unary.f32(i32 24, float %2979)  ; Sqrt(value)
  %2982 = call float @dx.op.unary.f32(i32 24, float %2980)  ; Sqrt(value)
  %2983 = call float @dx.op.binary.f32(i32 35, float %2981, float %2982)  ; FMax(a,b)
  %2984 = call float @dx.op.binary.f32(i32 36, float %2981, float %2982)  ; FMin(a,b)
  %2985 = fdiv fast float %2983, %2984
  %2986 = call float @dx.op.unary.f32(i32 28, float %2985)  ; Round_pi(value)
  %2987 = call float @dx.op.binary.f32(i32 36, float %2986, float 4.000000e+00)  ; FMin(a,b)
  %2988 = fmul fast float %2983, 8.192000e+03
  %2989 = fdiv fast float %2988, %2987
  %2990 = call float @dx.op.unary.f32(i32 23, float %2989)  ; Log(value)
  %2991 = fptoui float %2990 to i32
  %2992 = shl i32 %2991, 20
  %2993 = and i32 %2992, 15728640
  %2994 = and i32 %2513, -15728641
  %2995 = or i32 %2993, %2994
  br label %2996

; <label>:2996                                    ; preds = %2978, %2961
  %2997 = phi i32 [ %2995, %2978 ], [ %2513, %2961 ]
  %2998 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2999 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1364, %dx.types.Handle %2998, float %1528, float %1529, float undef, float undef, i32 0, i32 0, i32 undef, float %2969, float %2970, float undef, float %2972, float %2973, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3000 = extractvalue %dx.types.ResRet.f32 %2999, 0
  %3001 = extractvalue %dx.types.ResRet.f32 %2999, 1
  %3002 = extractvalue %dx.types.ResRet.f32 %2999, 2
  %3003 = extractvalue %dx.types.ResRet.f32 %2999, 3
  %3004 = fcmp fast ogt float %1189, 0.000000e+00
  %3005 = select i1 %3004, float %2883, float %1637
  %3006 = select i1 %3004, float %2884, float %1638
  %3007 = select i1 %3004, float %2885, float %1639
  %3008 = select i1 %3004, float %2948, float %1634
  %3009 = select i1 %3004, float %2949, float %1635
  %3010 = select i1 %3004, float %2950, float %1636
  %3011 = fmul fast float %2962, %1164
  %3012 = call float @dx.op.unary.f32(i32 21, float %1163)  ; Exp(value)
  %3013 = fmul fast float %2516, %1068
  %3014 = fmul fast float %3013, %3011
  %3015 = fmul fast float %3014, %3012
  %3016 = fmul fast float %2517, %1069
  %3017 = fmul fast float %3016, %3011
  %3018 = fmul fast float %3017, %3012
  %3019 = fmul fast float %2518, %1070
  %3020 = fmul fast float %3019, %3011
  %3021 = fmul fast float %3020, %3012
  %3022 = fcmp fast ogt float %1165, 0.000000e+00
  br i1 %3022, label %3023, label %3062

; <label>:3023                                    ; preds = %2996
  %3024 = call float @dx.op.binary.f32(i32 35, float %1166, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %3025 = call float @dx.op.unary.f32(i32 23, float %3024)  ; Log(value)
  %3026 = fmul fast float %3025, 3.000000e+00
  %3027 = call float @dx.op.unary.f32(i32 21, float %3026)  ; Exp(value)
  %3028 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3029 = extractvalue %dx.types.CBufRet.f32 %3028, 0
  %3030 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3031 = extractvalue %dx.types.CBufRet.f32 %3030, 1
  %3032 = fmul fast float %3031, %3029
  %3033 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3034 = extractvalue %dx.types.CBufRet.i32 %3033, 1
  %3035 = icmp eq i32 %3034, 0
  br i1 %3035, label %3041, label %3036

; <label>:3036                                    ; preds = %3023
  %3037 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3038 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3037, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3039 = extractvalue %dx.types.ResRet.i32 %3038, 0
  %3040 = bitcast i32 %3039 to float
  br label %3041

; <label>:3041                                    ; preds = %3036, %3023
  %3042 = phi float [ %3040, %3036 ], [ 1.000000e+00, %3023 ]
  %3043 = fmul fast float %3032, %3042
  %3044 = extractvalue %dx.types.CBufRet.f32 %3030, 0
  %3045 = fmul fast float %3043, %3044
  %3046 = fdiv fast float %3015, %3045
  %3047 = fdiv fast float %3018, %3045
  %3048 = fdiv fast float %3021, %3045
  %3049 = call float @dx.op.binary.f32(i32 35, float %3046, float 0.000000e+00)  ; FMax(a,b)
  %3050 = call float @dx.op.binary.f32(i32 35, float %3047, float 0.000000e+00)  ; FMax(a,b)
  %3051 = call float @dx.op.binary.f32(i32 35, float %3048, float 0.000000e+00)  ; FMax(a,b)
  %3052 = fmul fast float %3027, %3027
  %3053 = fsub fast float %3049, %3015
  %3054 = fsub fast float %3050, %3018
  %3055 = fsub fast float %3051, %3021
  %3056 = fmul fast float %3053, %3052
  %3057 = fmul fast float %3054, %3052
  %3058 = fmul fast float %3055, %3052
  %3059 = fadd fast float %3056, %3015
  %3060 = fadd fast float %3057, %3018
  %3061 = fadd fast float %3058, %3021
  br label %3062

; <label>:3062                                    ; preds = %3041, %2996
  %3063 = phi float [ %3059, %3041 ], [ %3015, %2996 ]
  %3064 = phi float [ %3060, %3041 ], [ %3018, %2996 ]
  %3065 = phi float [ %3061, %3041 ], [ %3021, %2996 ]
  %3066 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3067 = extractvalue %dx.types.CBufRet.f32 %3066, 0
  %3068 = fcmp fast ogt float %1183, 0.000000e+00
  %3069 = select i1 %3068, float %2674, float 0.000000e+00
  %3070 = fmul fast float %3067, 0x3F50624DE0000000
  %3071 = fadd fast float %3070, %3069
  %3072 = fmul fast float %3071, %1179
  %3073 = fcmp fast une float %1177, 1.000000e+00
  br i1 %3073, label %3074, label %3089

; <label>:3074                                    ; preds = %3062
  %3075 = fcmp fast une float %1180, 0.000000e+00
  %3076 = fadd fast float %3072, %3002
  %3077 = fmul fast float %3076, %1182
  %3078 = select i1 %3075, float %3077, float %3072
  %3079 = call float @dx.op.unary.f32(i32 13, float %3078)  ; Sin(value)
  %3080 = fmul fast float %3079, 5.000000e-01
  %3081 = fadd fast float %3080, 5.000000e-01
  %3082 = fadd fast float %1177, -1.000000e+00
  %3083 = fmul fast float %3081, %3082
  %3084 = fadd fast float %3083, 1.000000e+00
  %3085 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3084)  ; FMax(a,b)
  %3086 = fmul fast float %3085, %3063
  %3087 = fmul fast float %3085, %3064
  %3088 = fmul fast float %3085, %3065
  br label %3089

; <label>:3089                                    ; preds = %3074, %3062
  %3090 = phi float [ %3086, %3074 ], [ %3063, %3062 ]
  %3091 = phi float [ %3087, %3074 ], [ %3064, %3062 ]
  %3092 = phi float [ %3088, %3074 ], [ %3065, %3062 ]
  %3093 = fcmp fast une float %1125, 0.000000e+00
  br i1 %3093, label %3094, label %3103

; <label>:3094                                    ; preds = %3089
  %3095 = fadd fast float %3002, %1185
  %3096 = call float @dx.op.binary.f32(i32 35, float %1186, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3097 = fdiv fast float %3095, %3096
  %3098 = call float @dx.op.unary.f32(i32 12, float %3097)  ; Cos(value)
  %3099 = fmul fast float %3098, 5.000000e-01
  %3100 = fadd fast float %3099, 5.000000e-01
  %3101 = fmul fast float %3100, %3100
  %3102 = fmul fast float %3101, %3100
  br label %3119

; <label>:3103                                    ; preds = %3089
  %3104 = fadd fast float %1186, 1.000000e+00
  %3105 = fsub fast float 1.000000e+00, %1185
  %3106 = fmul fast float %3104, %3105
  %3107 = fsub fast float %1186, %3106
  %3108 = fadd fast float %3107, %3002
  %3109 = call float @dx.op.unary.f32(i32 7, float %3108)  ; Saturate(value)
  %3110 = fdiv fast float %3109, %1186
  %3111 = call float @dx.op.unary.f32(i32 7, float %3110)  ; Saturate(value)
  %3112 = fmul fast float %3111, 2.000000e+00
  %3113 = fsub fast float 3.000000e+00, %3112
  %3114 = fmul fast float %3111, %3111
  %3115 = fmul fast float %3114, %3113
  %3116 = fsub fast float 1.000000e+00, %3115
  %3117 = fmul fast float %3115, 4.000000e+00
  %3118 = fmul fast float %3117, %3116
  br label %3119

; <label>:3119                                    ; preds = %3103, %3094
  %3120 = phi float [ %3102, %3094 ], [ %3118, %3103 ]
  %3121 = fmul fast float %3120, %3063
  %3122 = fmul fast float %3120, %3064
  %3123 = fmul fast float %3120, %3065
  %3124 = fcmp fast ogt float %1184, 0.000000e+00
  %3125 = select i1 %3124, float %3121, float %3090
  %3126 = select i1 %3124, float %3122, float %3091
  %3127 = select i1 %3124, float %3123, float %3092
  %3128 = fcmp fast ogt float %1124, 0.000000e+00
  br i1 %3128, label %3129, label %3149

; <label>:3129                                    ; preds = %3119
  %3130 = fcmp fast oeq float %1124, 0.000000e+00
  %3131 = select i1 %3130, float 0x3F1A36E2E0000000, float %1124
  %3132 = fdiv fast float %3002, %3131
  %3133 = call float @dx.op.unary.f32(i32 7, float %3132)  ; Saturate(value)
  %3134 = fmul fast float %3133, 2.000000e+00
  %3135 = fsub fast float 3.000000e+00, %3134
  %3136 = fsub fast float %3063, %3125
  %3137 = fsub fast float %3064, %3126
  %3138 = fsub fast float %3065, %3127
  %3139 = fmul fast float %3133, %3133
  %3140 = fmul fast float %3139, %3136
  %3141 = fmul fast float %3140, %3135
  %3142 = fmul fast float %3139, %3137
  %3143 = fmul fast float %3142, %3135
  %3144 = fmul fast float %3139, %3138
  %3145 = fmul fast float %3144, %3135
  %3146 = fadd fast float %3141, %3125
  %3147 = fadd fast float %3143, %3126
  %3148 = fadd fast float %3145, %3127
  br label %3149

; <label>:3149                                    ; preds = %3129, %3119
  %3150 = phi float [ %3146, %3129 ], [ %3125, %3119 ]
  %3151 = phi float [ %3147, %3129 ], [ %3126, %3119 ]
  %3152 = phi float [ %3148, %3129 ], [ %3127, %3119 ]
  %3153 = call float @dx.op.dot3.f32(i32 55, float %726, float %727, float %728, float %726, float %727, float %728)  ; Dot3(ax,ay,az,bx,by,bz)
  %3154 = call float @dx.op.unary.f32(i32 25, float %3153)  ; Rsqrt(value)
  %3155 = call float @dx.op.dot3.f32(i32 55, float %742, float %743, float %744, float %742, float %743, float %744)  ; Dot3(ax,ay,az,bx,by,bz)
  %3156 = call float @dx.op.unary.f32(i32 25, float %3155)  ; Rsqrt(value)
  %3157 = fmul fast float %3156, %742
  %3158 = fmul fast float %3156, %743
  %3159 = fmul fast float %3156, %744
  %3160 = call float @dx.op.dot3.f32(i32 55, float %762, float %763, float %764, float %762, float %763, float %764)  ; Dot3(ax,ay,az,bx,by,bz)
  %3161 = call float @dx.op.unary.f32(i32 25, float %3160)  ; Rsqrt(value)
  %3162 = fmul fast float %3161, %762
  %3163 = fmul fast float %3161, %763
  %3164 = fmul fast float %3161, %764
  %3165 = fmul fast float %3008, %726
  %3166 = fmul fast float %3165, %3154
  %3167 = call float @dx.op.tertiary.f32(i32 46, float %3009, float %3157, float %3166)  ; FMad(a,b,c)
  %3168 = call float @dx.op.tertiary.f32(i32 46, float %3010, float %3162, float %3167)  ; FMad(a,b,c)
  %3169 = fmul fast float %3008, %727
  %3170 = fmul fast float %3169, %3154
  %3171 = call float @dx.op.tertiary.f32(i32 46, float %3009, float %3158, float %3170)  ; FMad(a,b,c)
  %3172 = call float @dx.op.tertiary.f32(i32 46, float %3010, float %3163, float %3171)  ; FMad(a,b,c)
  %3173 = fmul fast float %3008, %728
  %3174 = fmul fast float %3173, %3154
  %3175 = call float @dx.op.tertiary.f32(i32 46, float %3009, float %3159, float %3174)  ; FMad(a,b,c)
  %3176 = call float @dx.op.tertiary.f32(i32 46, float %3010, float %3164, float %3175)  ; FMad(a,b,c)
  %3177 = call float @dx.op.dot3.f32(i32 55, float %3168, float %3172, float %3176, float %3168, float %3172, float %3176)  ; Dot3(ax,ay,az,bx,by,bz)
  %3178 = call float @dx.op.unary.f32(i32 25, float %3177)  ; Rsqrt(value)
  %3179 = fmul fast float %3178, %3168
  %3180 = fmul fast float %3178, %3172
  %3181 = fmul fast float %3178, %3176
  %3182 = select i1 %3004, float %2873, float %1677
  %3183 = fcmp fast ogt float %1245, 0.000000e+00
  br i1 %3183, label %3184, label %3299

; <label>:3184                                    ; preds = %3149
  %3185 = fsub fast float -0.000000e+00, %201
  %3186 = fsub fast float -0.000000e+00, %202
  %3187 = fsub fast float -0.000000e+00, %203
  %3188 = call float @dx.op.dot3.f32(i32 55, float %3185, float %3186, float %3187, float %3179, float %3180, float %3181)  ; Dot3(ax,ay,az,bx,by,bz)
  %3189 = fmul fast float %3000, %1243
  %3190 = call float @dx.op.unary.f32(i32 7, float %3189)  ; Saturate(value)
  %3191 = call float @dx.op.unary.f32(i32 6, float %3188)  ; FAbs(value)
  %3192 = call float @dx.op.binary.f32(i32 35, float %3006, float %3007)  ; FMax(a,b)
  %3193 = call float @dx.op.binary.f32(i32 35, float %3005, float %3192)  ; FMax(a,b)
  %3194 = call float @dx.op.binary.f32(i32 36, float %3006, float %3007)  ; FMin(a,b)
  %3195 = call float @dx.op.binary.f32(i32 36, float %3005, float %3194)  ; FMin(a,b)
  %3196 = fsub fast float %3193, %3195
  %3197 = fadd fast float %3196, 0x3EB0C6F7A0000000
  %3198 = fcmp fast une float %3193, 0.000000e+00
  %3199 = fdiv fast float %3197, %3193
  %3200 = select i1 %3198, float %3199, float 0.000000e+00
  %3201 = fcmp fast oeq float %3005, %3193
  br i1 %3201, label %3202, label %3205

; <label>:3202                                    ; preds = %3184
  %3203 = fsub fast float %3006, %3007
  %3204 = fdiv fast float %3203, %3197
  br label %3215

; <label>:3205                                    ; preds = %3184
  %3206 = fcmp fast oeq float %3006, %3193
  br i1 %3206, label %3207, label %3211

; <label>:3207                                    ; preds = %3205
  %3208 = fsub fast float %3007, %3005
  %3209 = fdiv fast float %3208, %3197
  %3210 = fadd fast float %3209, 2.000000e+00
  br label %3215

; <label>:3211                                    ; preds = %3205
  %3212 = fsub fast float %3005, %3006
  %3213 = fdiv fast float %3212, %3197
  %3214 = fadd fast float %3213, 4.000000e+00
  br label %3215

; <label>:3215                                    ; preds = %3211, %3207, %3202
  %3216 = phi float [ %3204, %3202 ], [ %3210, %3207 ], [ %3214, %3211 ]
  %3217 = fmul fast float %3216, 0x3FC5555560000000
  %3218 = call float @dx.op.unary.f32(i32 22, float %3217)  ; Frc(value)
  %3219 = fmul fast float %3218, 3.000000e+00
  %3220 = fsub fast float 1.000000e+00, %3219
  %3221 = call float @dx.op.unary.f32(i32 6, float %3220)  ; FAbs(value)
  %3222 = call float @dx.op.unary.f32(i32 7, float %3221)  ; Saturate(value)
  %3223 = fmul fast float %3222, 0x3FBF7CED80000000
  %3224 = fadd fast float %3219, -2.000000e+00
  %3225 = call float @dx.op.unary.f32(i32 6, float %3224)  ; FAbs(value)
  %3226 = call float @dx.op.unary.f32(i32 7, float %3225)  ; Saturate(value)
  %3227 = fsub fast float 0x3FA70A3E00000000, %3223
  %3228 = fmul fast float %3226, %3227
  %3229 = fadd fast float %3228, 0x3FB3F7CE80000000
  %3230 = fmul fast float %3229, %3200
  %3231 = fadd fast float %1244, 0xBF80624C00000000
  %3232 = fadd fast float %3231, %3230
  %3233 = fmul fast float %3191, %3190
  %3234 = fcmp fast ogt float %1132, 0.000000e+00
  %3235 = select i1 %3234, float %3232, float %1244
  %3236 = fadd fast float %3233, -5.000000e-01
  %3237 = fadd fast float %3236, %3235
  %3238 = fmul fast float %3237, 3.500000e+01
  %3239 = fmul fast float %3237, 0x4038D99980000000
  %3240 = fmul fast float %3237, 0x403E733340000000
  %3241 = call float @dx.op.unary.f32(i32 12, float %3239)  ; Cos(value)
  %3242 = call float @dx.op.unary.f32(i32 12, float %3240)  ; Cos(value)
  %3243 = call float @dx.op.unary.f32(i32 12, float %3238)  ; Cos(value)
  %3244 = fmul fast float %3241, -5.000000e-01
  %3245 = fmul fast float %3242, -5.000000e-01
  %3246 = fmul fast float %3243, -5.000000e-01
  %3247 = fadd fast float %3244, 5.000000e-01
  %3248 = fadd fast float %3245, 5.000000e-01
  %3249 = fadd fast float %3246, 5.000000e-01
  %3250 = fmul fast float %3244, %3233
  %3251 = fmul fast float %3245, %3233
  %3252 = fmul fast float %3246, %3233
  %3253 = fsub fast float %3247, %3250
  %3254 = fsub fast float %3248, %3251
  %3255 = fsub fast float %3249, %3252
  %3256 = fmul fast float %3005, 4.000000e+00
  %3257 = fmul fast float %3253, %3253
  %3258 = fmul fast float %3257, %3256
  %3259 = fmul fast float %3006, 4.000000e+00
  %3260 = fmul fast float %3254, %3254
  %3261 = fmul fast float %3260, %3259
  %3262 = fmul fast float %3007, 4.000000e+00
  %3263 = fmul fast float %3255, %3255
  %3264 = fmul fast float %3263, %3262
  %3265 = fcmp fast ogt float %1133, 0.000000e+00
  br i1 %3265, label %3299, label %3266, !dx.controlflow.hints !95

; <label>:3266                                    ; preds = %3215
  br i1 %3234, label %3267, label %3286

; <label>:3267                                    ; preds = %3266
  %3268 = fmul fast float %3255, %3193
  %3269 = fsub fast float %3268, %3007
  %3270 = fmul fast float %3254, %3193
  %3271 = fsub fast float %3270, %3006
  %3272 = fmul fast float %3253, %3193
  %3273 = fsub fast float %3272, %3005
  %3274 = call float @dx.op.unary.f32(i32 6, float %1245)  ; FAbs(value)
  %3275 = fmul fast float %3191, %3191
  %3276 = fmul fast float %3275, %3191
  %3277 = fsub fast float 1.000000e+00, %3276
  %3278 = fmul fast float %3277, %3000
  %3279 = fmul fast float %3278, %3274
  %3280 = fmul fast float %3279, %3273
  %3281 = fmul fast float %3279, %3271
  %3282 = fmul fast float %3279, %3269
  %3283 = fadd fast float %3280, %3005
  %3284 = fadd fast float %3281, %3006
  %3285 = fadd fast float %3282, %3007
  br label %3299

; <label>:3286                                    ; preds = %3266
  %3287 = fsub fast float %3258, %3005
  %3288 = fsub fast float %3261, %3006
  %3289 = fsub fast float %3264, %3007
  %3290 = fmul fast float %3287, %3000
  %3291 = fmul fast float %3290, %1245
  %3292 = fmul fast float %3288, %3000
  %3293 = fmul fast float %3292, %1245
  %3294 = fmul fast float %3289, %3000
  %3295 = fmul fast float %3294, %1245
  %3296 = fadd fast float %3291, %3005
  %3297 = fadd fast float %3293, %3006
  %3298 = fadd fast float %3295, %3007
  br label %3299

; <label>:3299                                    ; preds = %3286, %3267, %3215, %3149
  %3300 = phi float [ %3258, %3215 ], [ %3283, %3267 ], [ %3296, %3286 ], [ %3005, %3149 ]
  %3301 = phi float [ %3261, %3215 ], [ %3284, %3267 ], [ %3297, %3286 ], [ %3006, %3149 ]
  %3302 = phi float [ %3264, %3215 ], [ %3285, %3267 ], [ %3298, %3286 ], [ %3007, %3149 ]
  %3303 = fmul fast float %3001, %1246
  %3304 = fcmp fast ogt float %3303, 0.000000e+00
  br i1 %3304, label %3305, label %3393

; <label>:3305                                    ; preds = %3299
  %3306 = fmul fast float %3179, %1247
  %3307 = fmul fast float %3180, %1247
  %3308 = fmul fast float %3181, %1247
  %3309 = fsub fast float %201, %3306
  %3310 = fsub fast float %202, %3307
  %3311 = fsub fast float %203, %3308
  %3312 = call float @dx.op.dot3.f32(i32 55, float %3309, float %3310, float %3311, float %3309, float %3310, float %3311)  ; Dot3(ax,ay,az,bx,by,bz)
  %3313 = call float @dx.op.unary.f32(i32 25, float %3312)  ; Rsqrt(value)
  %3314 = fmul fast float %3313, %3309
  %3315 = fmul fast float %3313, %3310
  %3316 = fmul fast float %3313, %3311
  %3317 = fdiv fast float %3316, %3314
  %3318 = call float @dx.op.unary.f32(i32 17, float %3317)  ; Atan(value)
  %3319 = fadd fast float %3318, 0x400921FB60000000
  %3320 = fadd fast float %3318, 0xC00921FB60000000
  %3321 = fcmp fast olt float %3314, 0.000000e+00
  %3322 = fcmp fast oeq float %3314, 0.000000e+00
  %3323 = fcmp fast oge float %3316, 0.000000e+00
  %3324 = fcmp fast olt float %3316, 0.000000e+00
  %3325 = and i1 %3321, %3323
  %3326 = select i1 %3325, float %3319, float %3318
  %3327 = and i1 %3321, %3324
  %3328 = select i1 %3327, float %3320, float %3326
  %3329 = and i1 %3322, %3324
  %3330 = and i1 %3322, %3323
  %3331 = fmul fast float %3328, 0x3FC45F3060000000
  %3332 = fadd fast float %3331, 5.000000e-01
  %3333 = select i1 %3329, float 2.500000e-01, float %3332
  %3334 = select i1 %3330, float 7.500000e-01, float %3333
  %3335 = call float @dx.op.unary.f32(i32 22, float %3334)  ; Frc(value)
  %3336 = call float @dx.op.unary.f32(i32 15, float %3315)  ; Acos(value)
  %3337 = fmul fast float %3336, 0x3FD45F3060000000
  %3338 = call float @dx.op.unary.f32(i32 84, float %3335)  ; DerivCoarseY(value)
  %3339 = call float @dx.op.unary.f32(i32 84, float %3337)  ; DerivCoarseY(value)
  %3340 = call float @dx.op.unary.f32(i32 83, float %3335)  ; DerivCoarseX(value)
  %3341 = call float @dx.op.unary.f32(i32 83, float %3337)  ; DerivCoarseX(value)
  %3342 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3343 = extractvalue %dx.types.CBufRet.f32 %3342, 0
  %3344 = fmul fast float %3343, %3340
  %3345 = fmul fast float %3343, %3341
  %3346 = extractvalue %dx.types.CBufRet.f32 %3342, 1
  %3347 = fmul fast float %3346, %3338
  %3348 = fmul fast float %3346, %3339
  %3349 = icmp ne i32 %1294, -1
  %3350 = and i32 %2997, 65535
  %3351 = icmp eq i32 %1294, %3350
  %3352 = and i1 %3349, %3351
  br i1 %3352, label %3353, label %3371

; <label>:3353                                    ; preds = %3305
  %3354 = call float @dx.op.dot2.f32(i32 54, float %3344, float %3345, float %3344, float %3345)  ; Dot2(ax,ay,bx,by)
  %3355 = call float @dx.op.dot2.f32(i32 54, float %3347, float %3348, float %3347, float %3348)  ; Dot2(ax,ay,bx,by)
  %3356 = call float @dx.op.unary.f32(i32 24, float %3354)  ; Sqrt(value)
  %3357 = call float @dx.op.unary.f32(i32 24, float %3355)  ; Sqrt(value)
  %3358 = call float @dx.op.binary.f32(i32 35, float %3356, float %3357)  ; FMax(a,b)
  %3359 = call float @dx.op.binary.f32(i32 36, float %3356, float %3357)  ; FMin(a,b)
  %3360 = fdiv fast float %3358, %3359
  %3361 = call float @dx.op.unary.f32(i32 28, float %3360)  ; Round_pi(value)
  %3362 = call float @dx.op.binary.f32(i32 36, float %3361, float 4.000000e+00)  ; FMin(a,b)
  %3363 = fmul fast float %3358, 8.192000e+03
  %3364 = fdiv fast float %3363, %3362
  %3365 = call float @dx.op.unary.f32(i32 23, float %3364)  ; Log(value)
  %3366 = fptoui float %3365 to i32
  %3367 = shl i32 %3366, 20
  %3368 = and i32 %3367, 15728640
  %3369 = and i32 %2997, -15728641
  %3370 = or i32 %3368, %3369
  br label %3371

; <label>:3371                                    ; preds = %3353, %3305
  %3372 = phi i32 [ %3370, %3353 ], [ %2997, %3305 ]
  %3373 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3374 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1484, %dx.types.Handle %3373, float %3335, float %3337, float undef, float undef, i32 0, i32 0, i32 undef, float %3344, float %3345, float undef, float %3347, float %3348, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3375 = extractvalue %dx.types.ResRet.f32 %3374, 0
  %3376 = extractvalue %dx.types.ResRet.f32 %3374, 1
  %3377 = extractvalue %dx.types.ResRet.f32 %3374, 2
  %3378 = fmul fast float %3300, 2.000000e+00
  %3379 = fmul fast float %3378, %3375
  %3380 = fmul fast float %3301, 2.000000e+00
  %3381 = fmul fast float %3380, %3376
  %3382 = fmul fast float %3302, 2.000000e+00
  %3383 = fmul fast float %3382, %3377
  %3384 = fsub fast float %3379, %3300
  %3385 = fsub fast float %3381, %3301
  %3386 = fsub fast float %3383, %3302
  %3387 = fmul fast float %3384, %3303
  %3388 = fmul fast float %3303, %3385
  %3389 = fmul fast float %3303, %3386
  %3390 = fadd fast float %3387, %3300
  %3391 = fadd fast float %3388, %3301
  %3392 = fadd fast float %3389, %3302
  br label %3393

; <label>:3393                                    ; preds = %3371, %3299
  %3394 = phi i32 [ %3372, %3371 ], [ %2997, %3299 ]
  %3395 = phi float [ %3390, %3371 ], [ %3300, %3299 ]
  %3396 = phi float [ %3391, %3371 ], [ %3301, %3299 ]
  %3397 = phi float [ %3392, %3371 ], [ %3302, %3299 ]
  %3398 = call float @dx.op.dot3.f32(i32 55, float %3179, float %3180, float %3181, float %201, float %202, float %203)  ; Dot3(ax,ay,az,bx,by,bz)
  %3399 = call float @dx.op.unary.f32(i32 6, float %3398)  ; FAbs(value)
  %3400 = fsub fast float 1.000000e+00, %3399
  %3401 = fmul fast float %3400, %3400
  %3402 = fmul fast float %3401, %3003
  %3403 = fmul fast float %3402, %1248
  %3404 = fmul fast float %3395, 7.000000e+00
  %3405 = fmul fast float %3396, 7.000000e+00
  %3406 = fmul fast float %3397, 7.000000e+00
  %3407 = fmul fast float %3404, %3403
  %3408 = fmul fast float %3405, %3403
  %3409 = fmul fast float %3406, %3403
  %3410 = fadd fast float %3407, %3395
  %3411 = fadd fast float %3408, %3396
  %3412 = fadd fast float %3409, %3397
  %3413 = call float @dx.op.unary.f32(i32 7, float %3410)  ; Saturate(value)
  %3414 = call float @dx.op.unary.f32(i32 7, float %3411)  ; Saturate(value)
  %3415 = call float @dx.op.unary.f32(i32 7, float %3412)  ; Saturate(value)
  %3416 = fsub fast float 1.000000e+00, %3402
  %3417 = fmul fast float %3402, %1249
  %3418 = fadd fast float %3416, %3417
  %3419 = fmul fast float %3418, %3182
  %3420 = select i1 %3004, float %2894, float %1150
  %3421 = fmul fast float %1570, 2.000000e+00
  %3422 = fadd fast float %3421, -1.000000e+00
  %3423 = call float @dx.op.unary.f32(i32 7, float %3422)  ; Saturate(value)
  %3424 = fsub fast float 1.000000e+00, %1167
  %3425 = call float @dx.op.unary.f32(i32 7, float %3421)  ; Saturate(value)
  %3426 = fmul fast float %3423, %3424
  %3427 = fmul fast float %3425, %1167
  %3428 = fadd fast float %3427, %3426
  %3429 = fcmp fast une float %1158, 0.000000e+00
  br i1 %3429, label %3430, label %3523

; <label>:3430                                    ; preds = %3393
  %3431 = call float @dx.op.binary.f32(i32 35, float %3150, float %3151)  ; FMax(a,b)
  %3432 = call float @dx.op.binary.f32(i32 35, float %3431, float %3152)  ; FMax(a,b)
  %3433 = call float @dx.op.binary.f32(i32 35, float %3011, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3434 = fmul fast float %3012, %3433
  %3435 = fdiv fast float %3432, %3434
  %3436 = fcmp fast olt float %1071, 1.000000e+00
  br i1 %3436, label %3437, label %3442

; <label>:3437                                    ; preds = %3430
  %3438 = call float @dx.op.binary.f32(i32 35, float %2516, float %2517)  ; FMax(a,b)
  %3439 = call float @dx.op.binary.f32(i32 35, float %3438, float %2518)  ; FMax(a,b)
  %3440 = fcmp fast olt float %3439, %1071
  %3441 = select i1 %3440, float 0.000000e+00, float 1.000000e+00
  br label %3442

; <label>:3442                                    ; preds = %3437, %3430
  %3443 = phi float [ %3441, %3437 ], [ %3435, %3430 ]
  %3444 = call float @dx.op.unary.f32(i32 7, float %3443)  ; Saturate(value)
  %3445 = fcmp fast une float %1160, 0.000000e+00
  br i1 %3445, label %3446, label %3459

; <label>:3446                                    ; preds = %3442
  %3447 = call float @dx.op.binary.f32(i32 35, float %3413, float %3414)  ; FMax(a,b)
  %3448 = call float @dx.op.binary.f32(i32 35, float %3447, float %3415)  ; FMax(a,b)
  %3449 = fsub fast float %1162, %1161
  %3450 = fsub fast float %3448, %1161
  %3451 = fdiv fast float %3450, %3449
  %3452 = call float @dx.op.unary.f32(i32 7, float %3451)  ; Saturate(value)
  %3453 = fmul fast float %3452, 2.000000e+00
  %3454 = fsub fast float 3.000000e+00, %3453
  %3455 = fmul fast float %3452, %3452
  %3456 = fmul fast float %3455, %3443
  %3457 = fmul fast float %3456, %3454
  %3458 = fmul fast float %3457, %3444
  br label %3459

; <label>:3459                                    ; preds = %3446, %3442
  %3460 = phi float [ %3457, %3446 ], [ %3443, %3442 ]
  %3461 = phi float [ %3458, %3446 ], [ %3444, %3442 ]
  %3462 = fcmp fast une float %1159, 0.000000e+00
  br i1 %3462, label %3470, label %3463

; <label>:3463                                    ; preds = %3459
  %3464 = fmul fast float %3461, %3413
  %3465 = fmul fast float %3461, %3414
  %3466 = fmul fast float %3461, %3415
  %3467 = fsub fast float %3413, %3464
  %3468 = fsub fast float %3414, %3465
  %3469 = fsub fast float %3415, %3466
  br label %3470

; <label>:3470                                    ; preds = %3463, %3459
  %3471 = phi float [ %3413, %3459 ], [ %3467, %3463 ]
  %3472 = phi float [ %3414, %3459 ], [ %3468, %3463 ]
  %3473 = phi float [ %3415, %3459 ], [ %3469, %3463 ]
  %3474 = fmul fast float %3413, %3011
  %3475 = fmul fast float %3474, %3460
  %3476 = fmul fast float %3475, %3012
  %3477 = fmul fast float %3414, %3011
  %3478 = fmul fast float %3477, %3460
  %3479 = fmul fast float %3478, %3012
  %3480 = fmul fast float %3415, %3011
  %3481 = fmul fast float %3480, %3460
  %3482 = fmul fast float %3481, %3012
  %3483 = fcmp fast une float %1165, 0.000000e+00
  %3484 = and i1 %3436, %3483
  br i1 %3484, label %3485, label %3523

; <label>:3485                                    ; preds = %3470
  %3486 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3487 = extractvalue %dx.types.CBufRet.f32 %3486, 0
  %3488 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3489 = extractvalue %dx.types.CBufRet.f32 %3488, 1
  %3490 = fmul fast float %3489, %3487
  %3491 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3492 = extractvalue %dx.types.CBufRet.i32 %3491, 1
  %3493 = icmp eq i32 %3492, 0
  br i1 %3493, label %3499, label %3494

; <label>:3494                                    ; preds = %3485
  %3495 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3496 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3495, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3497 = extractvalue %dx.types.ResRet.i32 %3496, 0
  %3498 = bitcast i32 %3497 to float
  br label %3499

; <label>:3499                                    ; preds = %3494, %3485
  %3500 = phi float [ %3498, %3494 ], [ 1.000000e+00, %3485 ]
  %3501 = fmul fast float %3490, %3500
  %3502 = extractvalue %dx.types.CBufRet.f32 %3488, 0
  %3503 = fmul fast float %3501, %3502
  %3504 = fdiv fast float %3476, %3503
  %3505 = fdiv fast float %3479, %3503
  %3506 = fdiv fast float %3482, %3503
  %3507 = call float @dx.op.binary.f32(i32 35, float %3504, float 0.000000e+00)  ; FMax(a,b)
  %3508 = call float @dx.op.binary.f32(i32 35, float %3505, float 0.000000e+00)  ; FMax(a,b)
  %3509 = call float @dx.op.binary.f32(i32 35, float %3506, float 0.000000e+00)  ; FMax(a,b)
  %3510 = call float @dx.op.unary.f32(i32 23, float %1166)  ; Log(value)
  %3511 = fmul fast float %3510, 3.000000e+00
  %3512 = call float @dx.op.unary.f32(i32 21, float %3511)  ; Exp(value)
  %3513 = fmul fast float %3512, %3512
  %3514 = fsub fast float %3507, %3476
  %3515 = fsub fast float %3508, %3479
  %3516 = fsub fast float %3509, %3482
  %3517 = fmul fast float %3513, %3514
  %3518 = fmul fast float %3513, %3515
  %3519 = fmul fast float %3513, %3516
  %3520 = fadd fast float %3517, %3476
  %3521 = fadd fast float %3518, %3479
  %3522 = fadd fast float %3519, %3482
  br label %3523

; <label>:3523                                    ; preds = %3499, %3470, %3393
  %3524 = phi float [ %3150, %3393 ], [ %3520, %3499 ], [ %3476, %3470 ]
  %3525 = phi float [ %3151, %3393 ], [ %3521, %3499 ], [ %3479, %3470 ]
  %3526 = phi float [ %3152, %3393 ], [ %3522, %3499 ], [ %3482, %3470 ]
  %3527 = phi float [ %3413, %3393 ], [ %3471, %3499 ], [ %3471, %3470 ]
  %3528 = phi float [ %3414, %3393 ], [ %3472, %3499 ], [ %3472, %3470 ]
  %3529 = phi float [ %3415, %3393 ], [ %3473, %3499 ], [ %3473, %3470 ]
  %3530 = fmul fast float %3428, %1067
  %3531 = fcmp fast une float %1140, 0.000000e+00
  br i1 %3531, label %3532, label %3729

; <label>:3532                                    ; preds = %3523
  %3533 = call float @dx.op.binary.f32(i32 35, float %1059, float %1060)  ; FMax(a,b)
  %3534 = call float @dx.op.binary.f32(i32 35, float %1058, float %3533)  ; FMax(a,b)
  %3535 = call float @dx.op.binary.f32(i32 36, float %1059, float %1060)  ; FMin(a,b)
  %3536 = call float @dx.op.binary.f32(i32 36, float %1058, float %3535)  ; FMin(a,b)
  %3537 = fsub fast float %3534, %3536
  %3538 = fdiv fast float 1.000000e+00, %3537
  %3539 = fcmp fast oeq float %3537, 0.000000e+00
  %3540 = select i1 %3539, float 0.000000e+00, float %3538
  %3541 = fcmp fast oeq float %1058, %3534
  br i1 %3541, label %3542, label %3545

; <label>:3542                                    ; preds = %3532
  %3543 = fsub fast float %1059, %1060
  %3544 = fmul fast float %3540, %3543
  br label %3555

; <label>:3545                                    ; preds = %3532
  %3546 = fcmp fast oeq float %1059, %3534
  br i1 %3546, label %3547, label %3551

; <label>:3547                                    ; preds = %3545
  %3548 = fsub fast float %1060, %1058
  %3549 = fmul fast float %3540, %3548
  %3550 = fadd fast float %3549, 2.000000e+00
  br label %3555

; <label>:3551                                    ; preds = %3545
  %3552 = fsub fast float %1058, %1059
  %3553 = fmul fast float %3540, %3552
  %3554 = fadd fast float %3553, 4.000000e+00
  br label %3555

; <label>:3555                                    ; preds = %3551, %3547, %3542
  %3556 = phi float [ %3544, %3542 ], [ %3550, %3547 ], [ %3554, %3551 ]
  %3557 = fmul fast float %3556, 0x3FC5555560000000
  %3558 = call float @dx.op.unary.f32(i32 22, float %3557)  ; Frc(value)
  %3559 = call float @dx.op.binary.f32(i32 35, float %3528, float %3529)  ; FMax(a,b)
  %3560 = call float @dx.op.binary.f32(i32 35, float %3527, float %3559)  ; FMax(a,b)
  %3561 = call float @dx.op.binary.f32(i32 36, float %3528, float %3529)  ; FMin(a,b)
  %3562 = call float @dx.op.binary.f32(i32 36, float %3527, float %3561)  ; FMin(a,b)
  %3563 = fsub fast float %3560, %3562
  %3564 = fdiv fast float 1.000000e+00, %3563
  %3565 = fcmp fast oeq float %3563, 0.000000e+00
  %3566 = select i1 %3565, float 0.000000e+00, float %3564
  %3567 = fcmp fast oeq float %3527, %3560
  br i1 %3567, label %3568, label %3571

; <label>:3568                                    ; preds = %3555
  %3569 = fsub fast float %3528, %3529
  %3570 = fmul fast float %3566, %3569
  br label %3581

; <label>:3571                                    ; preds = %3555
  %3572 = fcmp fast oeq float %3528, %3560
  br i1 %3572, label %3573, label %3577

; <label>:3573                                    ; preds = %3571
  %3574 = fsub fast float %3529, %3527
  %3575 = fmul fast float %3566, %3574
  %3576 = fadd fast float %3575, 2.000000e+00
  br label %3581

; <label>:3577                                    ; preds = %3571
  %3578 = fsub fast float %3527, %3528
  %3579 = fmul fast float %3566, %3578
  %3580 = fadd fast float %3579, 4.000000e+00
  br label %3581

; <label>:3581                                    ; preds = %3577, %3573, %3568
  %3582 = phi float [ %3570, %3568 ], [ %3576, %3573 ], [ %3580, %3577 ]
  %3583 = fmul fast float %3582, 0x3FC5555560000000
  %3584 = call float @dx.op.unary.f32(i32 22, float %3583)  ; Frc(value)
  %3585 = fcmp fast ogt float %3558, 5.000000e-01
  %3586 = fsub fast float 1.000000e+00, %3558
  %3587 = select i1 %3585, float %3586, float %3558
  %3588 = fcmp fast ogt float %3584, 5.000000e-01
  %3589 = fsub fast float 1.000000e+00, %3584
  %3590 = select i1 %3588, float %3589, float %3584
  %3591 = fsub fast float %3587, %3590
  %3592 = call float @dx.op.unary.f32(i32 6, float %3591)  ; FAbs(value)
  %3593 = call float @dx.op.binary.f32(i32 35, float %3592, float %1156)  ; FMax(a,b)
  %3594 = fsub fast float %3593, %3592
  %3595 = fmul fast float %3594, %1147
  %3596 = fadd fast float %1142, 1.000000e+00
  %3597 = fsub fast float 1.000000e+00, %1141
  %3598 = fmul fast float %3596, %3597
  %3599 = fsub fast float %3596, %3598
  %3600 = fsub fast float %3599, %3592
  %3601 = fsub fast float %3600, %3595
  %3602 = call float @dx.op.unary.f32(i32 7, float %3601)  ; Saturate(value)
  %3603 = fdiv fast float %3602, %1142
  %3604 = call float @dx.op.unary.f32(i32 7, float %3603)  ; Saturate(value)
  %3605 = fmul fast float %3604, 2.000000e+00
  %3606 = fsub fast float 3.000000e+00, %3605
  %3607 = fmul fast float %3604, %3604
  %3608 = fmul fast float %3607, %3606
  %3609 = fcmp fast une float %3560, 0.000000e+00
  %3610 = fdiv fast float %3563, %3560
  %3611 = select i1 %3609, float %3610, float 0.000000e+00
  br i1 %3567, label %3612, label %3615

; <label>:3612                                    ; preds = %3581
  %3613 = fsub fast float %3528, %3529
  %3614 = fmul fast float %3566, %3613
  br label %3625

; <label>:3615                                    ; preds = %3581
  %3616 = fcmp fast oeq float %3528, %3560
  br i1 %3616, label %3617, label %3621

; <label>:3617                                    ; preds = %3615
  %3618 = fsub fast float %3529, %3527
  %3619 = fmul fast float %3566, %3618
  %3620 = fadd fast float %3619, 2.000000e+00
  br label %3625

; <label>:3621                                    ; preds = %3615
  %3622 = fsub fast float %3527, %3528
  %3623 = fmul fast float %3566, %3622
  %3624 = fadd fast float %3623, 4.000000e+00
  br label %3625

; <label>:3625                                    ; preds = %3621, %3617, %3612
  %3626 = phi float [ %3614, %3612 ], [ %3620, %3617 ], [ %3624, %3621 ]
  %3627 = fmul fast float %3626, 0x3FC5555560000000
  %3628 = call float @dx.op.unary.f32(i32 22, float %3627)  ; Frc(value)
  %3629 = fadd fast float %3628, %1061
  %3630 = fadd fast float %3611, %1062
  %3631 = fadd fast float %3560, %1063
  %3632 = call float @dx.op.unary.f32(i32 22, float %3629)  ; Frc(value)
  %3633 = call float @dx.op.unary.f32(i32 7, float %3632)  ; Saturate(value)
  %3634 = call float @dx.op.unary.f32(i32 7, float %3630)  ; Saturate(value)
  %3635 = call float @dx.op.unary.f32(i32 7, float %3631)  ; Saturate(value)
  %3636 = fadd fast float %3633, 0x3FE5555560000000
  %3637 = fadd fast float %3633, 0x3FD5555560000000
  %3638 = call float @dx.op.unary.f32(i32 22, float %3633)  ; Frc(value)
  %3639 = call float @dx.op.unary.f32(i32 22, float %3636)  ; Frc(value)
  %3640 = call float @dx.op.unary.f32(i32 22, float %3637)  ; Frc(value)
  %3641 = fmul fast float %3638, 2.000000e+00
  %3642 = fmul fast float %3639, 2.000000e+00
  %3643 = fmul fast float %3640, 2.000000e+00
  %3644 = fadd fast float %3641, -1.000000e+00
  %3645 = fadd fast float %3642, -1.000000e+00
  %3646 = fadd fast float %3643, -1.000000e+00
  %3647 = call float @dx.op.unary.f32(i32 6, float %3644)  ; FAbs(value)
  %3648 = call float @dx.op.unary.f32(i32 6, float %3645)  ; FAbs(value)
  %3649 = call float @dx.op.unary.f32(i32 6, float %3646)  ; FAbs(value)
  %3650 = fmul fast float %3647, 3.000000e+00
  %3651 = fmul fast float %3648, 3.000000e+00
  %3652 = fmul fast float %3649, 3.000000e+00
  %3653 = fadd fast float %3650, -1.000000e+00
  %3654 = fadd fast float %3651, -1.000000e+00
  %3655 = fadd fast float %3652, -1.000000e+00
  %3656 = call float @dx.op.unary.f32(i32 7, float %3653)  ; Saturate(value)
  %3657 = call float @dx.op.unary.f32(i32 7, float %3654)  ; Saturate(value)
  %3658 = call float @dx.op.unary.f32(i32 7, float %3655)  ; Saturate(value)
  %3659 = fadd fast float %3656, -1.000000e+00
  %3660 = fadd fast float %3657, -1.000000e+00
  %3661 = fadd fast float %3658, -1.000000e+00
  %3662 = fmul fast float %3659, %3634
  %3663 = fmul fast float %3660, %3634
  %3664 = fmul fast float %3661, %3634
  %3665 = fadd fast float %3662, 1.000000e+00
  %3666 = fadd fast float %3663, 1.000000e+00
  %3667 = fadd fast float %3664, 1.000000e+00
  %3668 = fmul fast float %3665, %3635
  %3669 = fmul fast float %3666, %3635
  %3670 = fmul fast float %3667, %3635
  %3671 = fsub fast float %3668, %3527
  %3672 = fsub fast float %3669, %3528
  %3673 = fsub fast float %3670, %3529
  %3674 = fmul fast float %3671, %3608
  %3675 = fmul fast float %3672, %3608
  %3676 = fmul fast float %3673, %3608
  %3677 = fadd fast float %3674, %3527
  %3678 = fadd fast float %3675, %3528
  %3679 = fadd fast float %3676, %3529
  %3680 = call float @dx.op.dot3.f32(i32 55, float %201, float %202, float %203, float %3179, float %3180, float %3181)  ; Dot3(ax,ay,az,bx,by,bz)
  %3681 = call float @dx.op.unary.f32(i32 6, float %3680)  ; FAbs(value)
  %3682 = fmul fast float %3420, %1144
  %3683 = fmul fast float %3682, %3681
  %3684 = fadd fast float %1145, -5.000000e-01
  %3685 = fadd fast float %3684, %3683
  %3686 = fmul fast float %3685, 3.500000e+01
  %3687 = fmul fast float %3685, 0x4038D99980000000
  %3688 = fmul fast float %3685, 0x403E733340000000
  %3689 = call float @dx.op.unary.f32(i32 12, float %3687)  ; Cos(value)
  %3690 = call float @dx.op.unary.f32(i32 12, float %3688)  ; Cos(value)
  %3691 = call float @dx.op.unary.f32(i32 12, float %3686)  ; Cos(value)
  %3692 = fmul fast float %3689, -5.000000e-01
  %3693 = fmul fast float %3690, -5.000000e-01
  %3694 = fmul fast float %3691, -5.000000e-01
  %3695 = fadd fast float %3692, 5.000000e-01
  %3696 = fadd fast float %3693, 5.000000e-01
  %3697 = fadd fast float %3694, 5.000000e-01
  %3698 = fmul fast float %3692, %3683
  %3699 = fmul fast float %3693, %3683
  %3700 = fmul fast float %3694, %3683
  %3701 = fsub fast float %3695, %3698
  %3702 = fsub fast float %3696, %3699
  %3703 = fsub fast float %3697, %3700
  %3704 = fmul fast float %3420, %1146
  %3705 = fmul fast float %3677, 2.000000e+00
  %3706 = fmul fast float %3701, %3701
  %3707 = fmul fast float %3706, %3705
  %3708 = fmul fast float %3678, 2.000000e+00
  %3709 = fmul fast float %3702, %3702
  %3710 = fmul fast float %3709, %3708
  %3711 = fmul fast float %3679, 2.000000e+00
  %3712 = fmul fast float %3703, %3703
  %3713 = fmul fast float %3712, %3711
  %3714 = fsub fast float %3707, %3677
  %3715 = fsub fast float %3710, %3678
  %3716 = fsub fast float %3713, %3679
  %3717 = fmul fast float %3714, %3704
  %3718 = fmul fast float %3715, %3704
  %3719 = fmul fast float %3716, %3704
  %3720 = fadd fast float %3717, %3677
  %3721 = fadd fast float %3718, %3678
  %3722 = fadd fast float %3719, %3679
  %3723 = fmul fast float %3608, %1148
  %3724 = call float @dx.op.binary.f32(i32 35, float %3420, float %3723)  ; FMax(a,b)
  %3725 = fmul fast float %3419, %1143
  %3726 = fsub fast float %3725, %3419
  %3727 = fmul fast float %3608, %3726
  %3728 = fadd fast float %3727, %3419
  br label %3729

; <label>:3729                                    ; preds = %3625, %3523
  %3730 = phi float [ %3728, %3625 ], [ %3419, %3523 ]
  %3731 = phi float [ %3724, %3625 ], [ %3420, %3523 ]
  %3732 = phi float [ %3720, %3625 ], [ %3527, %3523 ]
  %3733 = phi float [ %3721, %3625 ], [ %3528, %3523 ]
  %3734 = phi float [ %3722, %3625 ], [ %3529, %3523 ]
  %3735 = select i1 %3004, float %2943, float %2702
  %3736 = fsub float 1.000000e+00, %3735
  %3737 = call float @dx.op.unary.f32(i32 84, float %717)  ; DerivCoarseY(value)
  %3738 = call float @dx.op.unary.f32(i32 84, float %718)  ; DerivCoarseY(value)
  %3739 = call float @dx.op.unary.f32(i32 83, float %717)  ; DerivCoarseX(value)
  %3740 = call float @dx.op.unary.f32(i32 83, float %718)  ; DerivCoarseX(value)
  %3741 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3742 = extractvalue %dx.types.CBufRet.f32 %3741, 0
  %3743 = fmul fast float %3742, %3739
  %3744 = fmul fast float %3742, %3740
  %3745 = extractvalue %dx.types.CBufRet.f32 %3741, 1
  %3746 = fmul fast float %3745, %3737
  %3747 = fmul fast float %3745, %3738
  %3748 = icmp ne i32 %1268, -1
  %3749 = and i32 %3394, 65535
  %3750 = icmp eq i32 %1268, %3749
  %3751 = and i1 %3748, %3750
  br i1 %3751, label %3752, label %3770

; <label>:3752                                    ; preds = %3729
  %3753 = call float @dx.op.dot2.f32(i32 54, float %3743, float %3744, float %3743, float %3744)  ; Dot2(ax,ay,bx,by)
  %3754 = call float @dx.op.dot2.f32(i32 54, float %3746, float %3747, float %3746, float %3747)  ; Dot2(ax,ay,bx,by)
  %3755 = call float @dx.op.unary.f32(i32 24, float %3753)  ; Sqrt(value)
  %3756 = call float @dx.op.unary.f32(i32 24, float %3754)  ; Sqrt(value)
  %3757 = call float @dx.op.binary.f32(i32 35, float %3755, float %3756)  ; FMax(a,b)
  %3758 = call float @dx.op.binary.f32(i32 36, float %3755, float %3756)  ; FMin(a,b)
  %3759 = fdiv fast float %3757, %3758
  %3760 = call float @dx.op.unary.f32(i32 28, float %3759)  ; Round_pi(value)
  %3761 = call float @dx.op.binary.f32(i32 36, float %3760, float 4.000000e+00)  ; FMin(a,b)
  %3762 = fmul fast float %3757, 8.192000e+03
  %3763 = fdiv fast float %3762, %3761
  %3764 = call float @dx.op.unary.f32(i32 23, float %3763)  ; Log(value)
  %3765 = fptoui float %3764 to i32
  %3766 = shl i32 %3765, 20
  %3767 = and i32 %3766, 15728640
  %3768 = and i32 %3394, -15728641
  %3769 = or i32 %3767, %3768
  br label %3770

; <label>:3770                                    ; preds = %3752, %3729
  %3771 = phi i32 [ %3769, %3752 ], [ %3394, %3729 ]
  %3772 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3773 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1307, %dx.types.Handle %3772, float %717, float %718, float undef, float undef, i32 0, i32 0, i32 undef, float %3743, float %3744, float undef, float %3746, float %3747, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3774 = extractvalue %dx.types.ResRet.f32 %3773, 0
  %3775 = extractvalue %dx.types.ResRet.f32 %3773, 1
  %3776 = extractvalue %dx.types.ResRet.f32 %3773, 2
  %3777 = call float @dx.op.unary.f32(i32 84, float %717)  ; DerivCoarseY(value)
  %3778 = call float @dx.op.unary.f32(i32 84, float %718)  ; DerivCoarseY(value)
  %3779 = call float @dx.op.unary.f32(i32 83, float %717)  ; DerivCoarseX(value)
  %3780 = call float @dx.op.unary.f32(i32 83, float %718)  ; DerivCoarseX(value)
  %3781 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3782 = extractvalue %dx.types.CBufRet.f32 %3781, 0
  %3783 = fmul fast float %3782, %3779
  %3784 = fmul fast float %3782, %3780
  %3785 = extractvalue %dx.types.CBufRet.f32 %3781, 1
  %3786 = fmul fast float %3785, %3777
  %3787 = fmul fast float %3785, %3778
  %3788 = icmp ne i32 %1269, -1
  %3789 = and i32 %3771, 65535
  %3790 = icmp eq i32 %1269, %3789
  %3791 = and i1 %3788, %3790
  br i1 %3791, label %3792, label %3810

; <label>:3792                                    ; preds = %3770
  %3793 = call float @dx.op.dot2.f32(i32 54, float %3783, float %3784, float %3783, float %3784)  ; Dot2(ax,ay,bx,by)
  %3794 = call float @dx.op.dot2.f32(i32 54, float %3786, float %3787, float %3786, float %3787)  ; Dot2(ax,ay,bx,by)
  %3795 = call float @dx.op.unary.f32(i32 24, float %3793)  ; Sqrt(value)
  %3796 = call float @dx.op.unary.f32(i32 24, float %3794)  ; Sqrt(value)
  %3797 = call float @dx.op.binary.f32(i32 35, float %3795, float %3796)  ; FMax(a,b)
  %3798 = call float @dx.op.binary.f32(i32 36, float %3795, float %3796)  ; FMin(a,b)
  %3799 = fdiv fast float %3797, %3798
  %3800 = call float @dx.op.unary.f32(i32 28, float %3799)  ; Round_pi(value)
  %3801 = call float @dx.op.binary.f32(i32 36, float %3800, float 4.000000e+00)  ; FMin(a,b)
  %3802 = fmul fast float %3797, 8.192000e+03
  %3803 = fdiv fast float %3802, %3801
  %3804 = call float @dx.op.unary.f32(i32 23, float %3803)  ; Log(value)
  %3805 = fptoui float %3804 to i32
  %3806 = shl i32 %3805, 20
  %3807 = and i32 %3806, 15728640
  %3808 = and i32 %3771, -15728641
  %3809 = or i32 %3807, %3808
  br label %3810

; <label>:3810                                    ; preds = %3792, %3770
  %3811 = phi i32 [ %3809, %3792 ], [ %3771, %3770 ]
  %3812 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3813 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1315, %dx.types.Handle %3812, float %717, float %718, float undef, float undef, i32 0, i32 0, i32 undef, float %3783, float %3784, float undef, float %3786, float %3787, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3814 = extractvalue %dx.types.ResRet.f32 %3813, 3
  %3815 = fcmp fast ult float %1139, 1.000000e+00
  br i1 %3815, label %4008, label %3816

; <label>:3816                                    ; preds = %3810
  %3817 = extractvalue %dx.types.ResRet.f32 %3813, 2
  %3818 = extractvalue %dx.types.ResRet.f32 %3813, 1
  %3819 = extractvalue %dx.types.ResRet.f32 %3813, 0
  %3820 = fmul fast float %3819, 2.000000e+00
  %3821 = fmul fast float %3818, 2.000000e+00
  %3822 = fmul fast float %3817, 2.000000e+00
  %3823 = fadd fast float %3820, -1.000000e+00
  %3824 = fadd fast float %3821, -1.000000e+00
  %3825 = fadd fast float %3822, -1.000000e+00
  %3826 = fmul fast float %1139, 1.600000e+01
  %3827 = fptoui float %3826 to i32
  %3828 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1516, i32 %3827, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3829 = extractvalue %dx.types.ResRet.i32 %3828, 0
  %3830 = extractvalue %dx.types.ResRet.i32 %3828, 1
  %3831 = zext i32 %3829 to i64
  %3832 = zext i32 %3830 to i64
  %3833 = shl nuw i64 %3832, 32
  %3834 = or i64 %3833, %3831
  br label %3835

; <label>:3835                                    ; preds = %3838, %3816
  %3836 = phi i64 [ %3834, %3816 ], [ %3844, %3838 ]
  %3837 = icmp eq i64 %3836, 0
  br i1 %3837, label %3998, label %3838

; <label>:3838                                    ; preds = %3835
  %3839 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3836)  ; FirstbitLo(value)
  %3840 = zext i32 %3839 to i64
  %3841 = and i64 %3840, 63
  %3842 = shl i64 1, %3841
  %3843 = xor i64 %3842, -1
  %3844 = and i64 %3836, %3843
  %3845 = mul i32 %3839, 5
  %3846 = uitofp i32 %3845 to float
  %3847 = fadd fast float %3846, %1139
  %3848 = fadd fast float %3847, 1.000000e+00
  %3849 = fadd fast float %3847, 2.000000e+00
  %3850 = fmul fast float %3849, 1.600000e+01
  %3851 = fptoui float %3850 to i32
  %3852 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1516, i32 %3851, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3853 = extractvalue %dx.types.ResRet.i32 %3852, 0
  %3854 = extractvalue %dx.types.ResRet.i32 %3852, 1
  %3855 = extractvalue %dx.types.ResRet.i32 %3852, 2
  %3856 = extractvalue %dx.types.ResRet.i32 %3852, 3
  %3857 = bitcast i32 %3853 to float
  %3858 = bitcast i32 %3854 to float
  %3859 = bitcast i32 %3855 to float
  %3860 = bitcast i32 %3856 to float
  %3861 = fadd fast float %3847, 3.000000e+00
  %3862 = fmul fast float %3861, 1.600000e+01
  %3863 = fptoui float %3862 to i32
  %3864 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1516, i32 %3863, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3865 = extractvalue %dx.types.ResRet.i32 %3864, 0
  %3866 = extractvalue %dx.types.ResRet.i32 %3864, 1
  %3867 = extractvalue %dx.types.ResRet.i32 %3864, 2
  %3868 = extractvalue %dx.types.ResRet.i32 %3864, 3
  %3869 = bitcast i32 %3865 to float
  %3870 = bitcast i32 %3866 to float
  %3871 = bitcast i32 %3867 to float
  %3872 = bitcast i32 %3868 to float
  %3873 = fadd fast float %3847, 4.000000e+00
  %3874 = fmul fast float %3873, 1.600000e+01
  %3875 = fptoui float %3874 to i32
  %3876 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1516, i32 %3875, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3877 = extractvalue %dx.types.ResRet.i32 %3876, 0
  %3878 = extractvalue %dx.types.ResRet.i32 %3876, 1
  %3879 = extractvalue %dx.types.ResRet.i32 %3876, 2
  %3880 = extractvalue %dx.types.ResRet.i32 %3876, 3
  %3881 = bitcast i32 %3877 to float
  %3882 = bitcast i32 %3878 to float
  %3883 = bitcast i32 %3879 to float
  %3884 = bitcast i32 %3880 to float
  %3885 = fmul fast float %3848, 1.600000e+01
  %3886 = fptoui float %3885 to i32
  %3887 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1516, i32 %3886, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3888 = extractvalue %dx.types.ResRet.i32 %3887, 1
  %3889 = extractvalue %dx.types.ResRet.i32 %3887, 2
  %3890 = bitcast i32 %3888 to float
  %3891 = bitcast i32 %3889 to float
  %3892 = fmul fast float %3857, %3774
  %3893 = call float @dx.op.tertiary.f32(i32 46, float %3775, float %3869, float %3892)  ; FMad(a,b,c)
  %3894 = call float @dx.op.tertiary.f32(i32 46, float %3776, float %3881, float %3893)  ; FMad(a,b,c)
  %3895 = fmul fast float %3858, %3774
  %3896 = call float @dx.op.tertiary.f32(i32 46, float %3775, float %3870, float %3895)  ; FMad(a,b,c)
  %3897 = call float @dx.op.tertiary.f32(i32 46, float %3776, float %3882, float %3896)  ; FMad(a,b,c)
  %3898 = fmul fast float %3859, %3774
  %3899 = call float @dx.op.tertiary.f32(i32 46, float %3775, float %3871, float %3898)  ; FMad(a,b,c)
  %3900 = call float @dx.op.tertiary.f32(i32 46, float %3776, float %3883, float %3899)  ; FMad(a,b,c)
  %3901 = fadd fast float %3860, 1.000000e+00
  %3902 = fadd fast float %3872, 1.000000e+00
  %3903 = fadd fast float %3884, 1.000000e+00
  %3904 = fadd fast float %3901, %3894
  %3905 = fadd fast float %3902, %3897
  %3906 = fadd fast float %3903, %3900
  %3907 = fmul fast float %3904, 5.000000e-01
  %3908 = fmul fast float %3905, 5.000000e-01
  %3909 = fmul fast float %3906, 5.000000e-01
  %3910 = call float @dx.op.unary.f32(i32 27, float %3907)  ; Round_ni(value)
  %3911 = call float @dx.op.unary.f32(i32 27, float %3908)  ; Round_ni(value)
  %3912 = call float @dx.op.unary.f32(i32 27, float %3909)  ; Round_ni(value)
  %3913 = fmul fast float %3910, %3910
  %3914 = fmul fast float %3911, %3911
  %3915 = fadd fast float %3914, %3913
  %3916 = fmul fast float %3912, %3912
  %3917 = fadd fast float %3915, %3916
  %3918 = call float @dx.op.unary.f32(i32 24, float %3917)  ; Sqrt(value)
  %3919 = fcmp fast oeq float %3918, 0.000000e+00
  br i1 %3919, label %3920, label %3835

; <label>:3920                                    ; preds = %3838
  %3921 = call float @dx.op.unary.f32(i32 84, float %3907)  ; DerivCoarseY(value)
  %3922 = call float @dx.op.unary.f32(i32 84, float %3909)  ; DerivCoarseY(value)
  %3923 = call float @dx.op.unary.f32(i32 83, float %3907)  ; DerivCoarseX(value)
  %3924 = call float @dx.op.unary.f32(i32 83, float %3909)  ; DerivCoarseX(value)
  %3925 = fmul fast float %3782, %3923
  %3926 = fmul fast float %3782, %3924
  %3927 = fmul fast float %3785, %3921
  %3928 = fmul fast float %3785, %3922
  %3929 = icmp ne i32 %1270, -1
  %3930 = and i32 %3811, 65535
  %3931 = icmp eq i32 %1270, %3930
  %3932 = and i1 %3929, %3931
  br i1 %3932, label %3933, label %3951

; <label>:3933                                    ; preds = %3920
  %3934 = call float @dx.op.dot2.f32(i32 54, float %3925, float %3926, float %3925, float %3926)  ; Dot2(ax,ay,bx,by)
  %3935 = call float @dx.op.dot2.f32(i32 54, float %3927, float %3928, float %3927, float %3928)  ; Dot2(ax,ay,bx,by)
  %3936 = call float @dx.op.unary.f32(i32 24, float %3934)  ; Sqrt(value)
  %3937 = call float @dx.op.unary.f32(i32 24, float %3935)  ; Sqrt(value)
  %3938 = call float @dx.op.binary.f32(i32 35, float %3936, float %3937)  ; FMax(a,b)
  %3939 = call float @dx.op.binary.f32(i32 36, float %3936, float %3937)  ; FMin(a,b)
  %3940 = fdiv fast float %3938, %3939
  %3941 = call float @dx.op.unary.f32(i32 28, float %3940)  ; Round_pi(value)
  %3942 = call float @dx.op.binary.f32(i32 36, float %3941, float 4.000000e+00)  ; FMin(a,b)
  %3943 = fmul fast float %3938, 8.192000e+03
  %3944 = fdiv fast float %3943, %3942
  %3945 = call float @dx.op.unary.f32(i32 23, float %3944)  ; Log(value)
  %3946 = fptoui float %3945 to i32
  %3947 = shl i32 %3946, 20
  %3948 = and i32 %3947, 15728640
  %3949 = and i32 %3811, -15728641
  %3950 = or i32 %3948, %3949
  br label %3951

; <label>:3951                                    ; preds = %3933, %3920
  %3952 = phi i32 [ %3950, %3933 ], [ %3811, %3920 ]
  %3953 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %31, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3954 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1324, %dx.types.Handle %3953, float %3907, float %3909, float %3890, float undef, i32 0, i32 0, i32 undef, float %3925, float %3926, float undef, float %3927, float %3928, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3955 = fadd fast float %3847, 5.000000e+00
  %3956 = fmul fast float %3955, 1.600000e+01
  %3957 = fptoui float %3956 to i32
  %3958 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1516, i32 %3957, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3959 = extractvalue %dx.types.ResRet.i32 %3958, 0
  %3960 = extractvalue %dx.types.ResRet.i32 %3958, 1
  %3961 = extractvalue %dx.types.ResRet.i32 %3958, 2
  %3962 = bitcast i32 %3959 to float
  %3963 = bitcast i32 %3960 to float
  %3964 = bitcast i32 %3961 to float
  %3965 = call float @dx.op.dot3.f32(i32 55, float %3962, float %3963, float %3964, float %3962, float %3963, float %3964)  ; Dot3(ax,ay,az,bx,by,bz)
  %3966 = call float @dx.op.unary.f32(i32 25, float %3965)  ; Rsqrt(value)
  %3967 = fmul fast float %3962, %3966
  %3968 = fmul fast float %3963, %3966
  %3969 = fmul fast float %3964, %3966
  %3970 = call float @dx.op.dot3.f32(i32 55, float %3967, float %3968, float %3969, float %3823, float %3824, float %3825)  ; Dot3(ax,ay,az,bx,by,bz)
  %3971 = fcmp fast olt float %3970, 0.000000e+00
  br i1 %3971, label %3972, label %3999

; <label>:3972                                    ; preds = %3951
  %3973 = extractvalue %dx.types.ResRet.f32 %3954, 3
  %3974 = extractvalue %dx.types.ResRet.f32 %3954, 2
  %3975 = extractvalue %dx.types.ResRet.f32 %3954, 1
  %3976 = extractvalue %dx.types.ResRet.f32 %3954, 0
  %3977 = fadd fast float %3970, 5.000000e-01
  %3978 = fmul fast float %3977, 0x4014000020000000
  %3979 = call float @dx.op.unary.f32(i32 7, float %3978)  ; Saturate(value)
  %3980 = fmul fast float %3979, 2.000000e+00
  %3981 = fsub fast float 3.000000e+00, %3980
  %3982 = fmul fast float %3979, %3979
  %3983 = fmul fast float %3982, %3981
  %3984 = fsub fast float 1.000000e+00, %3983
  %3985 = fmul fast float %3891, %3814
  %3986 = fmul fast float %3985, %3973
  %3987 = fmul fast float %3986, %3984
  %3988 = fsub fast float %3976, %3732
  %3989 = fsub fast float %3975, %3733
  %3990 = fsub fast float %3974, %3734
  %3991 = fmul fast float %3987, %3988
  %3992 = fmul fast float %3987, %3989
  %3993 = fmul fast float %3987, %3990
  %3994 = fadd fast float %3991, %3732
  %3995 = fadd fast float %3992, %3733
  %3996 = fadd fast float %3993, %3734
  %3997 = fsub fast float 1.000000e+00, %3987
  br label %3999

; <label>:3998                                    ; preds = %3835
  br label %3999

; <label>:3999                                    ; preds = %3998, %3972, %3951
  %4000 = phi i32 [ %3952, %3972 ], [ %3952, %3951 ], [ %3811, %3998 ]
  %4001 = phi float [ %3997, %3972 ], [ 1.000000e+00, %3951 ], [ 1.000000e+00, %3998 ]
  %4002 = phi float [ %3994, %3972 ], [ %3732, %3951 ], [ %3732, %3998 ]
  %4003 = phi float [ %3995, %3972 ], [ %3733, %3951 ], [ %3733, %3998 ]
  %4004 = phi float [ %3996, %3972 ], [ %3734, %3951 ], [ %3734, %3998 ]
  %4005 = fmul fast float %4001, %3524
  %4006 = fmul fast float %4001, %3525
  %4007 = fmul fast float %4001, %3526
  br label %4008

; <label>:4008                                    ; preds = %3999, %3810
  %4009 = phi i32 [ %4000, %3999 ], [ %3811, %3810 ]
  %4010 = phi float [ %4001, %3999 ], [ 1.000000e+00, %3810 ]
  %4011 = phi float [ %4005, %3999 ], [ %3524, %3810 ]
  %4012 = phi float [ %4006, %3999 ], [ %3525, %3810 ]
  %4013 = phi float [ %4007, %3999 ], [ %3526, %3810 ]
  %4014 = phi float [ %4002, %3999 ], [ %3732, %3810 ]
  %4015 = phi float [ %4003, %3999 ], [ %3733, %3810 ]
  %4016 = phi float [ %4004, %3999 ], [ %3734, %3810 ]
  %4017 = fmul fast float %1137, 4.800000e+01
  %4018 = fptosi float %4017 to i32
  %4019 = shl nsw i32 %4018, 2
  %4020 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4019, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4021 = extractvalue %dx.types.ResRet.i32 %4020, 0
  %4022 = extractvalue %dx.types.ResRet.i32 %4020, 1
  %4023 = extractvalue %dx.types.ResRet.i32 %4020, 3
  %4024 = bitcast i32 %4021 to float
  %4025 = bitcast i32 %4022 to float
  %4026 = bitcast i32 %4023 to float
  %4027 = fadd fast float %4017, 4.000000e+00
  %4028 = fptosi float %4027 to i32
  %4029 = shl nsw i32 %4028, 2
  %4030 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4029, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4031 = extractvalue %dx.types.ResRet.i32 %4030, 0
  %4032 = extractvalue %dx.types.ResRet.i32 %4030, 1
  %4033 = bitcast i32 %4031 to float
  %4034 = bitcast i32 %4032 to float
  %4035 = fadd fast float %4017, 8.000000e+00
  %4036 = fptosi float %4035 to i32
  %4037 = shl nsw i32 %4036, 2
  %4038 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4037, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4039 = extractvalue %dx.types.ResRet.i32 %4038, 0
  %4040 = extractvalue %dx.types.ResRet.i32 %4038, 1
  %4041 = extractvalue %dx.types.ResRet.i32 %4038, 2
  %4042 = extractvalue %dx.types.ResRet.i32 %4038, 3
  %4043 = bitcast i32 %4039 to float
  %4044 = bitcast i32 %4040 to float
  %4045 = bitcast i32 %4041 to float
  %4046 = bitcast i32 %4042 to float
  %4047 = fadd fast float %4017, 1.200000e+01
  %4048 = fptosi float %4047 to i32
  %4049 = shl nsw i32 %4048, 2
  %4050 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4049, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4051 = extractvalue %dx.types.ResRet.i32 %4050, 0
  %4052 = extractvalue %dx.types.ResRet.i32 %4050, 1
  %4053 = extractvalue %dx.types.ResRet.i32 %4050, 2
  %4054 = extractvalue %dx.types.ResRet.i32 %4050, 3
  %4055 = bitcast i32 %4051 to float
  %4056 = bitcast i32 %4052 to float
  %4057 = bitcast i32 %4053 to float
  %4058 = bitcast i32 %4054 to float
  %4059 = fadd fast float %4017, 1.600000e+01
  %4060 = fptosi float %4059 to i32
  %4061 = shl nsw i32 %4060, 2
  %4062 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4061, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4063 = extractvalue %dx.types.ResRet.i32 %4062, 0
  %4064 = extractvalue %dx.types.ResRet.i32 %4062, 1
  %4065 = bitcast i32 %4063 to float
  %4066 = bitcast i32 %4064 to float
  %4067 = fadd fast float %4017, 2.000000e+01
  %4068 = fptosi float %4067 to i32
  %4069 = shl nsw i32 %4068, 2
  %4070 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4069, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4071 = extractvalue %dx.types.ResRet.i32 %4070, 0
  %4072 = extractvalue %dx.types.ResRet.i32 %4070, 1
  %4073 = extractvalue %dx.types.ResRet.i32 %4070, 2
  %4074 = extractvalue %dx.types.ResRet.i32 %4070, 3
  %4075 = bitcast i32 %4071 to float
  %4076 = bitcast i32 %4072 to float
  %4077 = bitcast i32 %4073 to float
  %4078 = bitcast i32 %4074 to float
  %4079 = fadd fast float %4017, 2.400000e+01
  %4080 = fptosi float %4079 to i32
  %4081 = shl nsw i32 %4080, 2
  %4082 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4081, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4083 = extractvalue %dx.types.ResRet.i32 %4082, 0
  %4084 = extractvalue %dx.types.ResRet.i32 %4082, 1
  %4085 = extractvalue %dx.types.ResRet.i32 %4082, 2
  %4086 = bitcast i32 %4083 to float
  %4087 = bitcast i32 %4084 to float
  %4088 = bitcast i32 %4085 to float
  %4089 = fadd fast float %4017, 2.800000e+01
  %4090 = fptosi float %4089 to i32
  %4091 = shl nsw i32 %4090, 2
  %4092 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4091, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4093 = extractvalue %dx.types.ResRet.i32 %4092, 0
  %4094 = extractvalue %dx.types.ResRet.i32 %4092, 1
  %4095 = extractvalue %dx.types.ResRet.i32 %4092, 2
  %4096 = extractvalue %dx.types.ResRet.i32 %4092, 3
  %4097 = bitcast i32 %4093 to float
  %4098 = bitcast i32 %4094 to float
  %4099 = bitcast i32 %4095 to float
  %4100 = bitcast i32 %4096 to float
  %4101 = fadd fast float %4017, 3.200000e+01
  %4102 = fptosi float %4101 to i32
  %4103 = shl nsw i32 %4102, 2
  %4104 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4103, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4105 = extractvalue %dx.types.ResRet.i32 %4104, 0
  %4106 = bitcast i32 %4105 to float
  %4107 = fadd fast float %4017, 3.600000e+01
  %4108 = fptosi float %4107 to i32
  %4109 = shl nsw i32 %4108, 2
  %4110 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4109, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4111 = extractvalue %dx.types.ResRet.i32 %4110, 0
  %4112 = extractvalue %dx.types.ResRet.i32 %4110, 1
  %4113 = extractvalue %dx.types.ResRet.i32 %4110, 2
  %4114 = extractvalue %dx.types.ResRet.i32 %4110, 3
  %4115 = bitcast i32 %4111 to float
  %4116 = bitcast i32 %4112 to float
  %4117 = bitcast i32 %4113 to float
  %4118 = bitcast i32 %4114 to float
  %4119 = fadd fast float %4017, 4.000000e+01
  %4120 = fptosi float %4119 to i32
  %4121 = shl nsw i32 %4120, 2
  %4122 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4121, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4123 = extractvalue %dx.types.ResRet.i32 %4122, 0
  %4124 = bitcast i32 %4123 to float
  %4125 = fadd fast float %4017, 4.400000e+01
  %4126 = fptosi float %4125 to i32
  %4127 = shl nsw i32 %4126, 2
  %4128 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1514, i32 %4127, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4129 = extractvalue %dx.types.ResRet.i32 %4128, 0
  %4130 = extractvalue %dx.types.ResRet.i32 %4128, 1
  %4131 = extractvalue %dx.types.ResRet.i32 %4128, 2
  %4132 = extractvalue %dx.types.ResRet.i32 %4128, 3
  %4133 = bitcast i32 %4129 to float
  %4134 = bitcast i32 %4130 to float
  %4135 = bitcast i32 %4131 to float
  %4136 = bitcast i32 %4132 to float
  br i1 %2899, label %4159, label %4137

; <label>:4137                                    ; preds = %4008
  %4138 = fptoui float %2692 to i32
  %4139 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1520, i32 %4138, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4140 = extractvalue %dx.types.ResRet.i32 %4139, 0
  %4141 = and i32 %4140, 255
  %4142 = uitofp i32 %4141 to float
  %4143 = fmul fast float %1178, 0x3F70101020000000
  %4144 = fmul fast float %4143, %4142
  %4145 = lshr i32 %4140, 8
  %4146 = and i32 %4145, 255
  %4147 = uitofp i32 %4146 to float
  %4148 = fmul fast float %4147, 0x3F70101020000000
  %4149 = call float @dx.op.binary.f32(i32 35, float %1176, float %4148)  ; FMax(a,b)
  %4150 = lshr i32 %4140, 16
  %4151 = and i32 %4150, 255
  %4152 = uitofp i32 %4151 to float
  %4153 = fmul fast float %4152, 0x3F70101020000000
  %4154 = call float @dx.op.binary.f32(i32 35, float %1173, float %4153)  ; FMax(a,b)
  %4155 = lshr i32 %4140, 24
  %4156 = uitofp i32 %4155 to float
  %4157 = fmul fast float %4156, 0x3F70101020000000
  %4158 = call float @dx.op.binary.f32(i32 35, float %1175, float %4157)  ; FMax(a,b)
  br label %4159

; <label>:4159                                    ; preds = %4137, %4008
  %4160 = phi float [ %1175, %4008 ], [ %4158, %4137 ]
  %4161 = phi float [ %1173, %4008 ], [ %4154, %4137 ]
  %4162 = phi float [ %1176, %4008 ], [ %4149, %4137 ]
  %4163 = phi float [ %1178, %4008 ], [ %4144, %4137 ]
  %4164 = fcmp fast ogt float %1259, 0.000000e+00
  br i1 %4164, label %4165, label %4269

; <label>:4165                                    ; preds = %4159
  %4166 = call float @dx.op.binary.f32(i32 35, float %4015, float %4016)  ; FMax(a,b)
  %4167 = call float @dx.op.binary.f32(i32 35, float %4014, float %4166)  ; FMax(a,b)
  %4168 = call float @dx.op.binary.f32(i32 36, float %4015, float %4016)  ; FMin(a,b)
  %4169 = call float @dx.op.binary.f32(i32 36, float %4014, float %4168)  ; FMin(a,b)
  %4170 = fsub fast float %4167, %4169
  %4171 = fcmp fast une float %4167, 0.000000e+00
  %4172 = fdiv fast float %4170, %4167
  %4173 = select i1 %4171, float %4172, float 0.000000e+00
  %4174 = fdiv fast float 1.000000e+00, %4170
  %4175 = fcmp fast oeq float %4170, 0.000000e+00
  %4176 = select i1 %4175, float 0.000000e+00, float %4174
  %4177 = fcmp fast oeq float %4014, %4167
  br i1 %4177, label %4178, label %4181

; <label>:4178                                    ; preds = %4165
  %4179 = fsub fast float %4015, %4016
  %4180 = fmul fast float %4176, %4179
  br label %4191

; <label>:4181                                    ; preds = %4165
  %4182 = fcmp fast oeq float %4015, %4167
  br i1 %4182, label %4183, label %4187

; <label>:4183                                    ; preds = %4181
  %4184 = fsub fast float %4016, %4014
  %4185 = fmul fast float %4176, %4184
  %4186 = fadd fast float %4185, 2.000000e+00
  br label %4191

; <label>:4187                                    ; preds = %4181
  %4188 = fsub fast float %4014, %4015
  %4189 = fmul fast float %4176, %4188
  %4190 = fadd fast float %4189, 4.000000e+00
  br label %4191

; <label>:4191                                    ; preds = %4187, %4183, %4178
  %4192 = phi float [ %4180, %4178 ], [ %4186, %4183 ], [ %4190, %4187 ]
  %4193 = fmul fast float %4192, 0x3FC5555560000000
  %4194 = call float @dx.op.unary.f32(i32 22, float %4193)  ; Frc(value)
  %4195 = fmul fast float %4194, %1117
  %4196 = fmul fast float %4173, %1118
  %4197 = fmul fast float %4167, %1119
  %4198 = fadd fast float %4195, 0x3FE5555560000000
  %4199 = fadd fast float %4195, 0x3FD5555560000000
  %4200 = call float @dx.op.unary.f32(i32 22, float %4195)  ; Frc(value)
  %4201 = call float @dx.op.unary.f32(i32 22, float %4198)  ; Frc(value)
  %4202 = call float @dx.op.unary.f32(i32 22, float %4199)  ; Frc(value)
  %4203 = fmul fast float %4200, 2.000000e+00
  %4204 = fmul fast float %4201, 2.000000e+00
  %4205 = fmul fast float %4202, 2.000000e+00
  %4206 = fadd fast float %4203, -1.000000e+00
  %4207 = fadd fast float %4204, -1.000000e+00
  %4208 = fadd fast float %4205, -1.000000e+00
  %4209 = call float @dx.op.unary.f32(i32 6, float %4206)  ; FAbs(value)
  %4210 = call float @dx.op.unary.f32(i32 6, float %4207)  ; FAbs(value)
  %4211 = call float @dx.op.unary.f32(i32 6, float %4208)  ; FAbs(value)
  %4212 = fmul fast float %4209, 3.000000e+00
  %4213 = fmul fast float %4210, 3.000000e+00
  %4214 = fmul fast float %4211, 3.000000e+00
  %4215 = fadd fast float %4212, -1.000000e+00
  %4216 = fadd fast float %4213, -1.000000e+00
  %4217 = fadd fast float %4214, -1.000000e+00
  %4218 = call float @dx.op.unary.f32(i32 7, float %4215)  ; Saturate(value)
  %4219 = call float @dx.op.unary.f32(i32 7, float %4216)  ; Saturate(value)
  %4220 = call float @dx.op.unary.f32(i32 7, float %4217)  ; Saturate(value)
  %4221 = fadd fast float %4218, -1.000000e+00
  %4222 = fadd fast float %4219, -1.000000e+00
  %4223 = fadd fast float %4220, -1.000000e+00
  %4224 = fmul fast float %4221, %4196
  %4225 = fmul fast float %4222, %4196
  %4226 = fmul fast float %4223, %4196
  %4227 = fadd fast float %4224, 1.000000e+00
  %4228 = fadd fast float %4225, 1.000000e+00
  %4229 = fadd fast float %4226, 1.000000e+00
  %4230 = fmul fast float %4227, %4197
  %4231 = fmul fast float %4228, %4197
  %4232 = fmul fast float %4229, %4197
  %4233 = fmul fast float %3730, %1257
  %4234 = fsub fast float %4230, %4014
  %4235 = fsub fast float %4231, %4015
  %4236 = fsub fast float %4232, %4016
  %4237 = fmul fast float %4234, %1259
  %4238 = fmul fast float %4235, %1259
  %4239 = fmul fast float %4236, %1259
  %4240 = fadd fast float %4237, %4014
  %4241 = fadd fast float %4238, %4015
  %4242 = fadd fast float %4239, %4016
  %4243 = fsub fast float %4233, %3730
  %4244 = fmul fast float %4243, %1259
  %4245 = fadd fast float %4244, %3730
  %4246 = fsub fast float %3179, %762
  %4247 = fsub fast float %3180, %763
  %4248 = fsub fast float %3181, %764
  %4249 = fmul fast float %4246, %1258
  %4250 = fmul fast float %4247, %1258
  %4251 = fmul fast float %4248, %1258
  %4252 = fsub fast float %762, %3179
  %4253 = fadd fast float %4252, %4249
  %4254 = fsub fast float %763, %3180
  %4255 = fadd fast float %4254, %4250
  %4256 = fsub fast float %764, %3181
  %4257 = fadd fast float %4256, %4251
  %4258 = fmul fast float %4253, %1259
  %4259 = fmul fast float %4255, %1259
  %4260 = fmul fast float %4257, %1259
  %4261 = fadd fast float %4258, %3179
  %4262 = fadd fast float %4259, %3180
  %4263 = fadd fast float %4260, %3181
  %4264 = call float @dx.op.dot3.f32(i32 55, float %4261, float %4262, float %4263, float %4261, float %4262, float %4263)  ; Dot3(ax,ay,az,bx,by,bz)
  %4265 = call float @dx.op.unary.f32(i32 25, float %4264)  ; Rsqrt(value)
  %4266 = fmul fast float %4265, %4261
  %4267 = fmul fast float %4265, %4262
  %4268 = fmul fast float %4265, %4263
  br label %4269

; <label>:4269                                    ; preds = %4191, %4159
  %4270 = phi float [ %4266, %4191 ], [ %3179, %4159 ]
  %4271 = phi float [ %4267, %4191 ], [ %3180, %4159 ]
  %4272 = phi float [ %4268, %4191 ], [ %3181, %4159 ]
  %4273 = phi float [ %4240, %4191 ], [ %4014, %4159 ]
  %4274 = phi float [ %4241, %4191 ], [ %4015, %4159 ]
  %4275 = phi float [ %4242, %4191 ], [ %4016, %4159 ]
  %4276 = phi float [ %4245, %4191 ], [ %3730, %4159 ]
  %4277 = fmul fast float %4010, %3731
  %4278 = fsub fast float %3774, %1075
  %4279 = fsub fast float %3775, %1076
  %4280 = fsub fast float %3776, %1077
  %4281 = fmul fast float %4160, %1250
  %4282 = fmul fast float %4026, %4278
  %4283 = fmul fast float %4026, %4279
  %4284 = fmul fast float %4026, %4280
  %4285 = call float @dx.op.unary.f32(i32 7, float %4281)  ; Saturate(value)
  %4286 = fcmp fast ogt float %4285, 0.000000e+00
  br i1 %4286, label %4287, label %4310

; <label>:4287                                    ; preds = %4269
  %4288 = call float @dx.op.dot3.f32(i32 55, float %3179, float %3180, float %3181, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4289 = fmul fast float %4288, 0x3FC99999A0000000
  %4290 = fmul fast float %4288, 0x3FD3333340000000
  %4291 = fadd fast float %4289, 5.000000e-01
  %4292 = fadd fast float %4291, %4290
  %4293 = call float @dx.op.unary.f32(i32 7, float %4292)  ; Saturate(value)
  %4294 = fmul fast float %4293, %4293
  %4295 = fmul fast float %4294, %4285
  %4296 = fsub fast float 0x3FD9D9D9E0000000, %4273
  %4297 = fsub fast float 0x3FD4141420000000, %4274
  %4298 = fsub fast float 0x3FCD9D9DA0000000, %4275
  %4299 = fmul fast float %4295, %4296
  %4300 = fmul fast float %4295, %4297
  %4301 = fmul fast float %4295, %4298
  %4302 = fadd fast float %4299, %4273
  %4303 = fadd fast float %4300, %4274
  %4304 = fadd fast float %4301, %4275
  %4305 = fsub fast float 1.000000e+00, %4276
  %4306 = fmul fast float %4295, %4305
  %4307 = fadd fast float %4306, %4276
  %4308 = fmul fast float %4295, %4277
  %4309 = fsub fast float %4277, %4308
  br label %4310

; <label>:4310                                    ; preds = %4287, %4269
  %4311 = phi float [ %4309, %4287 ], [ %4277, %4269 ]
  %4312 = phi float [ %4307, %4287 ], [ %4276, %4269 ]
  %4313 = phi float [ %4302, %4287 ], [ %4273, %4269 ]
  %4314 = phi float [ %4303, %4287 ], [ %4274, %4269 ]
  %4315 = phi float [ %4304, %4287 ], [ %4275, %4269 ]
  %4316 = phi float [ %4295, %4287 ], [ 0.000000e+00, %4269 ]
  %4317 = fsub fast float 1.000000e+00, %4316
  %4318 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %4319 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4318, i32 %2675, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4320 = extractvalue %dx.types.ResRet.f32 %4319, 3
  %4321 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4318, i32 %2675, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4322 = extractvalue %dx.types.ResRet.f32 %4321, 3
  %4323 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4318, i32 %2675, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4324 = extractvalue %dx.types.ResRet.f32 %4323, 3
  %4325 = fcmp fast ogt float %4106, 0.000000e+00
  %4326 = fcmp fast ogt float %4124, 0.000000e+00
  %4327 = or i1 %4325, %4326
  %4328 = fcmp fast ogt float %4134, 0.000000e+00
  %4329 = or i1 %4327, %4328
  br i1 %4329, label %4330, label %4475

; <label>:4330                                    ; preds = %4310
  %4331 = fadd fast float %4284, %1074
  %4332 = fadd fast float %4283, %1073
  %4333 = fadd fast float %4282, %1072
  %4334 = call float @dx.op.dot3.f32(i32 55, float %4097, float %4098, float %4099, float %4333, float %4332, float %4331)  ; Dot3(ax,ay,az,bx,by,bz)
  %4335 = fsub fast float %4334, %4100
  %4336 = fdiv fast float %4335, %4133
  %4337 = call float @dx.op.unary.f32(i32 7, float %4336)  ; Saturate(value)
  %4338 = fmul fast float %4337, 2.000000e+00
  %4339 = fsub fast float 3.000000e+00, %4338
  %4340 = fmul fast float %4337, %4337
  %4341 = fmul fast float %4340, %4339
  %4342 = fsub fast float 1.000000e+00, %4341
  %4343 = fmul fast float %4342, %4106
  %4344 = fcmp fast olt float %4024, 1.000000e+00
  %4345 = fcmp fast ogt float %4088, 0.000000e+00
  %4346 = or i1 %4344, %4345
  br i1 %4346, label %4347, label %4419

; <label>:4347                                    ; preds = %4330
  %4348 = fmul fast float %1138, %667
  %4349 = fmul fast float %1138, %668
  %4350 = call float @dx.op.unary.f32(i32 84, float %4348)  ; DerivCoarseY(value)
  %4351 = call float @dx.op.unary.f32(i32 84, float %4349)  ; DerivCoarseY(value)
  %4352 = call float @dx.op.unary.f32(i32 83, float %4348)  ; DerivCoarseX(value)
  %4353 = call float @dx.op.unary.f32(i32 83, float %4349)  ; DerivCoarseX(value)
  %4354 = fmul fast float %3782, %4352
  %4355 = fmul fast float %3782, %4353
  %4356 = fmul fast float %3785, %4350
  %4357 = fmul fast float %3785, %4351
  %4358 = icmp ne i32 %1271, -1
  %4359 = and i32 %4009, 65535
  %4360 = icmp eq i32 %1271, %4359
  %4361 = and i1 %4358, %4360
  br i1 %4361, label %4362, label %4380

; <label>:4362                                    ; preds = %4347
  %4363 = call float @dx.op.dot2.f32(i32 54, float %4354, float %4355, float %4354, float %4355)  ; Dot2(ax,ay,bx,by)
  %4364 = call float @dx.op.dot2.f32(i32 54, float %4356, float %4357, float %4356, float %4357)  ; Dot2(ax,ay,bx,by)
  %4365 = call float @dx.op.unary.f32(i32 24, float %4363)  ; Sqrt(value)
  %4366 = call float @dx.op.unary.f32(i32 24, float %4364)  ; Sqrt(value)
  %4367 = call float @dx.op.binary.f32(i32 35, float %4365, float %4366)  ; FMax(a,b)
  %4368 = call float @dx.op.binary.f32(i32 36, float %4365, float %4366)  ; FMin(a,b)
  %4369 = fdiv fast float %4367, %4368
  %4370 = call float @dx.op.unary.f32(i32 28, float %4369)  ; Round_pi(value)
  %4371 = call float @dx.op.binary.f32(i32 36, float %4370, float 4.000000e+00)  ; FMin(a,b)
  %4372 = fmul fast float %4367, 8.192000e+03
  %4373 = fdiv fast float %4372, %4371
  %4374 = call float @dx.op.unary.f32(i32 23, float %4373)  ; Log(value)
  %4375 = fptoui float %4374 to i32
  %4376 = shl i32 %4375, 20
  %4377 = and i32 %4376, 15728640
  %4378 = and i32 %4009, -15728641
  %4379 = or i32 %4377, %4378
  br label %4380

; <label>:4380                                    ; preds = %4362, %4347
  %4381 = phi i32 [ %4379, %4362 ], [ %4009, %4347 ]
  %4382 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4383 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1334, %dx.types.Handle %4382, float %4348, float %4349, float undef, float undef, i32 0, i32 0, i32 undef, float %4354, float %4355, float undef, float %4356, float %4357, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4384 = extractvalue %dx.types.ResRet.f32 %4383, 2
  %4385 = extractvalue %dx.types.ResRet.f32 %4383, 3
  br i1 %4345, label %4386, label %4400

; <label>:4386                                    ; preds = %4380
  %4387 = fmul fast float %4384, %4384
  %4388 = fmul fast float %4387, %4075
  %4389 = fmul fast float %4387, %4076
  %4390 = fmul fast float %4387, %4077
  %4391 = fsub fast float %4388, %4075
  %4392 = fsub fast float %4389, %4076
  %4393 = fsub fast float %4390, %4077
  %4394 = fmul fast float %4391, %4088
  %4395 = fmul fast float %4392, %4088
  %4396 = fmul fast float %4393, %4088
  %4397 = fadd fast float %4394, %4075
  %4398 = fadd fast float %4395, %4076
  %4399 = fadd fast float %4396, %4077
  br label %4400

; <label>:4400                                    ; preds = %4386, %4380
  %4401 = phi float [ %4397, %4386 ], [ %4075, %4380 ]
  %4402 = phi float [ %4398, %4386 ], [ %4076, %4380 ]
  %4403 = phi float [ %4399, %4386 ], [ %4077, %4380 ]
  br i1 %4344, label %4404, label %4419

; <label>:4404                                    ; preds = %4400
  %4405 = fmul fast float %4024, %1136
  %4406 = fsub fast float 1.000000e+00, %4025
  %4407 = fsub fast float 2.000000e+00, %4025
  %4408 = fsub fast float 1.000000e+00, %4405
  %4409 = fmul fast float %4408, %4407
  %4410 = fsub fast float %4406, %4409
  %4411 = fadd fast float %4410, %4385
  %4412 = call float @dx.op.unary.f32(i32 7, float %4411)  ; Saturate(value)
  %4413 = fdiv fast float %4412, %4406
  %4414 = call float @dx.op.unary.f32(i32 7, float %4413)  ; Saturate(value)
  %4415 = fmul fast float %4414, 2.000000e+00
  %4416 = fsub fast float 3.000000e+00, %4415
  %4417 = fmul fast float %4414, %4414
  %4418 = fmul fast float %4417, %4416
  br label %4419

; <label>:4419                                    ; preds = %4404, %4400, %4330
  %4420 = phi i32 [ %4381, %4404 ], [ %4381, %4400 ], [ %4009, %4330 ]
  %4421 = phi float [ %4401, %4404 ], [ %4401, %4400 ], [ %4075, %4330 ]
  %4422 = phi float [ %4402, %4404 ], [ %4402, %4400 ], [ %4076, %4330 ]
  %4423 = phi float [ %4403, %4404 ], [ %4403, %4400 ], [ %4077, %4330 ]
  %4424 = phi float [ %4418, %4404 ], [ 1.000000e+00, %4400 ], [ 1.000000e+00, %4330 ]
  %4425 = fadd fast float %1072, %485
  %4426 = fsub fast float %4425, %4320
  %4427 = fadd fast float %1073, %486
  %4428 = fsub fast float %4427, %4322
  %4429 = fadd fast float %1074, %487
  %4430 = fsub fast float %4429, %4324
  %4431 = call float @dx.op.dot3.f32(i32 55, float %4426, float %4428, float %4430, float %4115, float %4116, float %4117)  ; Dot3(ax,ay,az,bx,by,bz)
  %4432 = fsub fast float %4431, %4118
  %4433 = fdiv fast float %4432, %4133
  %4434 = call float @dx.op.unary.f32(i32 7, float %4433)  ; Saturate(value)
  %4435 = fmul fast float %4434, 2.000000e+00
  %4436 = fsub fast float 3.000000e+00, %4435
  %4437 = fmul fast float %4434, %4434
  %4438 = fmul fast float %4437, %4436
  %4439 = fsub fast float 1.000000e+00, %4438
  %4440 = fmul fast float %4439, %4124
  %4441 = call float @dx.op.binary.f32(i32 35, float %4343, float %4440)  ; FMax(a,b)
  %4442 = call float @dx.op.binary.f32(i32 35, float %4441, float %4134)  ; FMax(a,b)
  %4443 = call float @dx.op.dot3.f32(i32 55, float %3179, float %3180, float %3181, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4444 = fmul fast float %4443, 5.000000e-01
  %4445 = fadd fast float %4444, 5.000000e-01
  %4446 = call float @dx.op.unary.f32(i32 7, float %4445)  ; Saturate(value)
  %4447 = fmul fast float %4135, %3735
  %4448 = fsub fast float 1.000000e+00, %4447
  %4449 = fmul fast float %4446, %4448
  %4450 = fadd fast float %4449, -1.000000e+00
  %4451 = fmul fast float %4450, %4136
  %4452 = fadd fast float %4451, 1.000000e+00
  %4453 = fmul fast float %4442, %4078
  %4454 = fmul fast float %4453, %4452
  %4455 = fcmp fast oeq float %4024, 1.000000e+00
  %4456 = fmul fast float %4454, %1136
  %4457 = select i1 %4455, float %4456, float %4454
  %4458 = fmul fast float %4457, %4424
  %4459 = fsub fast float %4421, %4313
  %4460 = fsub fast float %4422, %4314
  %4461 = fsub fast float %4423, %4315
  %4462 = fmul fast float %4458, %4459
  %4463 = fmul fast float %4458, %4460
  %4464 = fmul fast float %4458, %4461
  %4465 = fadd fast float %4462, %4313
  %4466 = fadd fast float %4463, %4314
  %4467 = fadd fast float %4464, %4315
  %4468 = fsub fast float %4086, %4312
  %4469 = fmul fast float %4458, %4468
  %4470 = fadd fast float %4469, %4312
  %4471 = fsub fast float %4087, %4311
  %4472 = fmul fast float %4458, %4471
  %4473 = fadd fast float %4472, %4311
  %4474 = fsub fast float 1.000000e+00, %4458
  br label %4475

; <label>:4475                                    ; preds = %4419, %4310
  %4476 = phi i32 [ %4420, %4419 ], [ %4009, %4310 ]
  %4477 = phi float [ %4473, %4419 ], [ %4311, %4310 ]
  %4478 = phi float [ %4470, %4419 ], [ %4312, %4310 ]
  %4479 = phi float [ %4465, %4419 ], [ %4313, %4310 ]
  %4480 = phi float [ %4466, %4419 ], [ %4314, %4310 ]
  %4481 = phi float [ %4467, %4419 ], [ %4315, %4310 ]
  %4482 = phi float [ %4458, %4419 ], [ 0.000000e+00, %4310 ]
  %4483 = phi float [ %4474, %4419 ], [ 1.000000e+00, %4310 ]
  %4484 = call float @dx.op.binary.f32(i32 35, float %4317, float %4482)  ; FMax(a,b)
  %4485 = fmul fast float %4483, %4011
  %4486 = fmul fast float %4483, %4012
  %4487 = fmul fast float %4483, %4013
  %4488 = fcmp fast ogt float %1137, 0.000000e+00
  %4489 = select i1 %4488, float %4066, float %1181
  %4490 = fcmp fast ogt float %1260, 0.000000e+00
  br i1 %4490, label %4491, label %4585

; <label>:4491                                    ; preds = %4475
  %4492 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %4493 = extractvalue %dx.types.CBufRet.f32 %4492, 0
  %4494 = fmul fast float %485, 0x3FB99999A0000000
  %4495 = fmul fast float %486, 0x3FB99999A0000000
  %4496 = fmul fast float %487, 0x3FB99999A0000000
  %4497 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4498 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1504, %dx.types.Handle %4497, float %4494, float %4495, float %4496, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4499 = extractvalue %dx.types.ResRet.f32 %4498, 0
  %4500 = extractvalue %dx.types.ResRet.f32 %4498, 1
  %4501 = extractvalue %dx.types.ResRet.f32 %4498, 2
  %4502 = extractvalue %dx.types.ResRet.f32 %4498, 3
  %4503 = fadd fast float %4499, -5.000000e-01
  %4504 = fadd fast float %4500, -5.000000e-01
  %4505 = fadd fast float %4501, -5.000000e-01
  %4506 = fadd fast float %4502, -5.000000e-01
  %4507 = fmul fast float %4503, 2.000000e+00
  %4508 = fmul fast float %4504, 2.000000e+00
  %4509 = fmul fast float %4505, 2.000000e+00
  %4510 = fmul fast float %4506, 2.000000e+00
  %4511 = fmul fast float %4270, 5.000000e-01
  %4512 = fmul fast float %4271, 5.000000e-01
  %4513 = fmul fast float %4272, 5.000000e-01
  %4514 = fsub fast float %485, %1120
  %4515 = fadd fast float %4514, %4511
  %4516 = fadd fast float %4515, %4507
  %4517 = fsub fast float %486, %1121
  %4518 = fadd fast float %4517, %4512
  %4519 = fadd fast float %4518, %4508
  %4520 = fsub fast float %487, %1122
  %4521 = fadd fast float %4520, %4513
  %4522 = fadd fast float %4521, %4509
  %4523 = fsub fast float %4510, %1123
  %4524 = fmul fast float %4516, %4516
  %4525 = fmul fast float %4519, %4519
  %4526 = fmul fast float %4522, %4522
  %4527 = fmul fast float %4523, %4523
  %4528 = fadd fast float %4525, %4527
  %4529 = fadd fast float %4528, %4524
  %4530 = fadd fast float %4529, %4526
  %4531 = call float @dx.op.unary.f32(i32 24, float %4530)  ; Sqrt(value)
  %4532 = fmul fast float %4531, 5.000000e-01
  %4533 = fmul fast float %4493, 0x3F2A36E2E0000000
  %4534 = fsub fast float %4532, %4533
  %4535 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1494, %dx.types.Handle %4497, float %4534, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4536 = extractvalue %dx.types.ResRet.f32 %4535, 0
  %4537 = extractvalue %dx.types.ResRet.f32 %4535, 1
  %4538 = extractvalue %dx.types.ResRet.f32 %4535, 2
  %4539 = fsub fast float 1.000000e+00, %3010
  %4540 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4541 = extractvalue %dx.types.CBufRet.f32 %4540, 3
  %4542 = fmul fast float %1055, 2.000000e+00
  %4543 = fmul fast float %4542, %1260
  %4544 = fmul fast float %4543, %4539
  %4545 = fmul fast float %4544, %4536
  %4546 = fmul fast float %1056, 2.000000e+00
  %4547 = fmul fast float %4546, %1260
  %4548 = fmul fast float %4547, %4539
  %4549 = fmul fast float %4548, %4537
  %4550 = fmul fast float %1057, 2.000000e+00
  %4551 = fmul fast float %4550, %1260
  %4552 = fmul fast float %4551, %4539
  %4553 = fmul fast float %4552, %4538
  %4554 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4555 = extractvalue %dx.types.CBufRet.f32 %4554, 0
  %4556 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4557 = extractvalue %dx.types.CBufRet.f32 %4556, 1
  %4558 = fmul fast float %4557, %4555
  %4559 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4560 = extractvalue %dx.types.CBufRet.i32 %4559, 1
  %4561 = icmp eq i32 %4560, 0
  br i1 %4561, label %4567, label %4562

; <label>:4562                                    ; preds = %4491
  %4563 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %4564 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %4563, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4565 = extractvalue %dx.types.ResRet.i32 %4564, 0
  %4566 = bitcast i32 %4565 to float
  br label %4567

; <label>:4567                                    ; preds = %4562, %4491
  %4568 = phi float [ %4566, %4562 ], [ 1.000000e+00, %4491 ]
  %4569 = fmul fast float %4558, %4568
  %4570 = extractvalue %dx.types.CBufRet.f32 %4556, 0
  %4571 = fmul fast float %4569, %4570
  %4572 = fdiv fast float %4545, %4571
  %4573 = fdiv fast float %4549, %4571
  %4574 = fdiv fast float %4553, %4571
  %4575 = call float @dx.op.binary.f32(i32 35, float %4572, float 0.000000e+00)  ; FMax(a,b)
  %4576 = call float @dx.op.binary.f32(i32 35, float %4573, float 0.000000e+00)  ; FMax(a,b)
  %4577 = call float @dx.op.binary.f32(i32 35, float %4574, float 0.000000e+00)  ; FMax(a,b)
  %4578 = fadd fast float %4541, 1.000000e+00
  %4579 = fmul fast float %4575, %4578
  %4580 = fmul fast float %4576, %4578
  %4581 = fmul fast float %4577, %4578
  %4582 = fadd fast float %4579, %4485
  %4583 = fadd fast float %4580, %4486
  %4584 = fadd fast float %4581, %4487
  br label %4585

; <label>:4585                                    ; preds = %4567, %4475
  %4586 = phi float [ %4582, %4567 ], [ %4485, %4475 ]
  %4587 = phi float [ %4583, %4567 ], [ %4486, %4475 ]
  %4588 = phi float [ %4584, %4567 ], [ %4487, %4475 ]
  %4589 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %4590 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4589, i32 %2675, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4591 = extractvalue %dx.types.ResRet.f32 %4590, 3
  %4592 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4589, i32 %2675, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4593 = extractvalue %dx.types.ResRet.f32 %4592, 3
  %4594 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4589, i32 %2675, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4595 = extractvalue %dx.types.ResRet.f32 %4594, 3
  %4596 = call float @dx.op.dot3.f32(i32 55, float %4043, float %4044, float %4045, float %4282, float %4283, float %4284)  ; Dot3(ax,ay,az,bx,by,bz)
  %4597 = fadd fast float %4489, %4034
  %4598 = fcmp fast oeq float %4034, %4597
  %4599 = fadd fast float %4034, 0x3F1A36E2E0000000
  %4600 = select i1 %4598, float %4599, float %4597
  %4601 = fsub fast float %4600, %4034
  %4602 = fsub fast float %4596, %4034
  %4603 = fdiv fast float %4602, %4601
  %4604 = call float @dx.op.unary.f32(i32 7, float %4603)  ; Saturate(value)
  %4605 = fmul fast float %4604, 2.000000e+00
  %4606 = fsub fast float 3.000000e+00, %4605
  %4607 = fmul fast float %4604, %4604
  %4608 = fmul fast float %4607, %4606
  %4609 = fsub fast float 1.000000e+00, %4608
  %4610 = fmul fast float %4609, %4046
  %4611 = fadd fast float %1072, %485
  %4612 = fsub fast float %4611, %4591
  %4613 = fadd fast float %1073, %486
  %4614 = fsub fast float %4613, %4593
  %4615 = fadd fast float %1074, %487
  %4616 = fsub fast float %4615, %4595
  %4617 = call float @dx.op.dot3.f32(i32 55, float %4055, float %4056, float %4057, float %4612, float %4614, float %4616)  ; Dot3(ax,ay,az,bx,by,bz)
  %4618 = fadd fast float %4066, %4058
  %4619 = fcmp fast oeq float %4058, %4618
  %4620 = fadd fast float %4058, 0x3F1A36E2E0000000
  %4621 = select i1 %4619, float %4620, float %4618
  %4622 = fsub fast float %4621, %4058
  %4623 = fsub fast float %4617, %4058
  %4624 = fdiv fast float %4623, %4622
  %4625 = call float @dx.op.unary.f32(i32 7, float %4624)  ; Saturate(value)
  %4626 = fmul fast float %4625, 2.000000e+00
  %4627 = fsub fast float 3.000000e+00, %4626
  %4628 = fmul fast float %4625, %4625
  %4629 = fmul fast float %4628, %4627
  %4630 = fsub fast float 1.000000e+00, %4629
  %4631 = fmul fast float %4630, %4065
  %4632 = call float @dx.op.binary.f32(i32 35, float %4610, float %4631)  ; FMax(a,b)
  %4633 = fmul fast float %4586, 0x3F30624DE0000000
  %4634 = fmul fast float %4587, 0x3F30624DE0000000
  %4635 = fmul fast float %4588, 0x3F30624DE0000000
  %4636 = fsub fast float 1.000000e+00, %4484
  %4637 = fcmp fast ogt float %4065, 0.000000e+00
  %4638 = select i1 %4637, float %4632, float %4610
  %4639 = fadd fast float %4633, %1114
  %4640 = fadd fast float %4634, %1115
  %4641 = fadd fast float %4635, %1116
  %4642 = fcmp fast ogt float %4033, 0.000000e+00
  %4643 = select i1 %4642, float %4638, float 0.000000e+00
  %4644 = call float @dx.op.binary.f32(i32 35, float %3530, float %4636)  ; FMax(a,b)
  %4645 = fsub fast float -0.000000e+00, %201
  %4646 = fsub fast float -0.000000e+00, %202
  %4647 = fsub fast float -0.000000e+00, %203
  %4648 = call float @dx.op.dot3.f32(i32 55, float %4645, float %4646, float %4647, float %762, float %763, float %764)  ; Dot3(ax,ay,az,bx,by,bz)
  %4649 = call float @dx.op.unary.f32(i32 6, float %4648)  ; FAbs(value)
  %4650 = call float @dx.op.binary.f32(i32 35, float %4649, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4651 = fdiv fast float 1.000000e+00, %4650
  %4652 = fmul fast float %4651, %1187
  %4653 = fdiv fast float %4652, %1254
  %4654 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %28, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %4655 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4654, i32 0, i32 %75, i32 %76, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4656 = extractvalue %dx.types.ResRet.f32 %4655, 0
  %4657 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4658 = extractvalue %dx.types.CBufRet.f32 %4657, 2
  %4659 = extractvalue %dx.types.CBufRet.f32 %4657, 0
  %4660 = extractvalue %dx.types.CBufRet.f32 %4657, 1
  %4661 = fmul fast float %4660, %4656
  %4662 = fsub fast float %4659, %4661
  %4663 = fdiv fast float %4658, %4662
  %4664 = fmul fast float %4660, %140
  %4665 = fsub fast float %4659, %4664
  %4666 = fdiv fast float %4658, %4665
  %4667 = fsub fast float %4663, %4666
  %4668 = fdiv fast float 1.000000e+00, %4653
  %4669 = fmul fast float %4667, %4668
  %4670 = call float @dx.op.unary.f32(i32 7, float %4669)  ; Saturate(value)
  %4671 = fsub fast float %3179, %762
  %4672 = fsub fast float %3180, %763
  %4673 = fsub fast float %3181, %764
  %4674 = fmul fast float %1251, 1.080000e+03
  %4675 = call float @dx.op.dot3.f32(i32 55, float %201, float %202, float %203, float %3179, float %3180, float %3181)  ; Dot3(ax,ay,az,bx,by,bz)
  %4676 = fmul fast float %4675, %4675
  %4677 = fcmp fast oge float %4676, 0.000000e+00
  %4678 = call float @dx.op.unary.f32(i32 24, float %4676)  ; Sqrt(value)
  %4679 = fsub fast float %4678, %4675
  %4680 = fmul fast float %4679, %3179
  %4681 = fmul fast float %4679, %3180
  %4682 = fmul fast float %4679, %3181
  %4683 = fsub fast float %4645, %4680
  %4684 = fsub fast float %4646, %4681
  %4685 = fsub fast float %4647, %4682
  %4686 = select i1 %4677, float %4683, float 0.000000e+00
  %4687 = select i1 %4677, float %4684, float 0.000000e+00
  %4688 = select i1 %4677, float %4685, float 0.000000e+00
  %4689 = fmul fast float %4671, 1.000000e+01
  %4690 = fmul fast float %4672, 1.000000e+01
  %4691 = fmul fast float %4673, 1.000000e+01
  %4692 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4693 = extractvalue %dx.types.CBufRet.f32 %4692, 3
  %4694 = fmul fast float %4693, 1.080000e+03
  %4695 = fmul fast float %4674, %4670
  %4696 = fcmp fast ogt float %1255, 0.000000e+00
  %4697 = select i1 %4696, float %4689, float %4686
  %4698 = select i1 %4696, float %4690, float %4687
  %4699 = select i1 %4696, float %4691, float %4688
  %4700 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4701 = extractvalue %dx.types.CBufRet.f32 %4700, 0
  %4702 = fmul fast float %4665, %4701
  %4703 = fdiv fast float %4658, %4702
  %4704 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4705 = extractvalue %dx.types.CBufRet.f32 %4704, 0
  %4706 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4707 = extractvalue %dx.types.CBufRet.f32 %4706, 0
  %4708 = extractvalue %dx.types.CBufRet.f32 %4704, 1
  %4709 = extractvalue %dx.types.CBufRet.f32 %4706, 1
  %4710 = extractvalue %dx.types.CBufRet.f32 %4704, 2
  %4711 = extractvalue %dx.types.CBufRet.f32 %4706, 2
  %4712 = fmul fast float %4705, %4697
  %4713 = call float @dx.op.tertiary.f32(i32 46, float %4698, float %4708, float %4712)  ; FMad(a,b,c)
  %4714 = call float @dx.op.tertiary.f32(i32 46, float %4699, float %4710, float %4713)  ; FMad(a,b,c)
  %4715 = fmul fast float %4707, %4697
  %4716 = call float @dx.op.tertiary.f32(i32 46, float %4698, float %4709, float %4715)  ; FMad(a,b,c)
  %4717 = call float @dx.op.tertiary.f32(i32 46, float %4699, float %4711, float %4716)  ; FMad(a,b,c)
  %4718 = fmul fast float %4703, %4694
  %4719 = fdiv fast float %4695, %4718
  %4720 = fmul fast float %4719, %4714
  %4721 = fmul fast float %4719, %4717
  %4722 = fadd fast float %4720, %59
  %4723 = fsub fast float %60, %4721
  %4724 = fptosi float %4722 to i32
  %4725 = fptosi float %4723 to i32
  %4726 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4654, i32 0, i32 %4724, i32 %4725, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4727 = extractvalue %dx.types.ResRet.f32 %4726, 0
  %4728 = fmul fast float %4660, %4727
  %4729 = fsub fast float %4659, %4728
  %4730 = fdiv fast float %4658, %4729
  %4731 = fsub fast float %4666, %4730
  %4732 = extractvalue %dx.types.CBufRet.f32 %4692, 2
  %4733 = fmul fast float %4732, %4722
  %4734 = fmul fast float %4693, %4723
  %4735 = call float @dx.op.unary.f32(i32 27, float %4733)  ; Round_ni(value)
  %4736 = call float @dx.op.unary.f32(i32 27, float %4734)  ; Round_ni(value)
  %4737 = call float @dx.op.unary.f32(i32 6, float %4735)  ; FAbs(value)
  %4738 = call float @dx.op.unary.f32(i32 6, float %4736)  ; FAbs(value)
  %4739 = call float @dx.op.binary.f32(i32 35, float %4737, float %4738)  ; FMax(a,b)
  %4740 = call float @dx.op.binary.f32(i32 35, float %4731, float %4739)  ; FMax(a,b)
  %4741 = fcmp fast ogt float %4740, 0.000000e+00
  %4742 = select i1 %4741, float %59, float %4722
  %4743 = select i1 %4741, float %60, float %4723
  %4744 = fptosi float %4742 to i32
  %4745 = fptosi float %4743 to i32
  %4746 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4654, i32 0, i32 %4744, i32 %4745, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4747 = extractvalue %dx.types.ResRet.f32 %4746, 0
  %4748 = fmul fast float %4660, %4747
  %4749 = fsub fast float %4659, %4748
  %4750 = fdiv fast float %4658, %4749
  %4751 = fsub fast float %4750, %4666
  %4752 = fmul fast float %4751, %4668
  %4753 = call float @dx.op.unary.f32(i32 7, float %4752)  ; Saturate(value)
  %4754 = fmul fast float %4753, %4753
  %4755 = fmul fast float %4753, %4644
  %4756 = fcmp fast ogt float %1256, 0.000000e+00
  %4757 = fmul fast float %4732, %4742
  %4758 = fmul fast float %4693, %4743
  %4759 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4760 = extractvalue %dx.types.CBufRet.f32 %4759, 1
  br i1 %4756, label %4761, label %4771, !dx.controlflow.hints !96

; <label>:4761                                    ; preds = %4585
  %4762 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %4763 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4764 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %4762, %dx.types.Handle %4763, float %4757, float %4758, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4765 = extractvalue %dx.types.ResRet.f32 %4764, 0
  %4766 = extractvalue %dx.types.ResRet.f32 %4764, 1
  %4767 = extractvalue %dx.types.ResRet.f32 %4764, 2
  %4768 = fmul fast float %4760, %4765
  %4769 = fmul fast float %4760, %4766
  %4770 = fmul fast float %4760, %4767
  br label %5573

; <label>:4771                                    ; preds = %4585
  %4772 = fdiv fast float %1252, %4718
  %4773 = fmul fast float %4772, %4753
  %4774 = fptoui float %4742 to i32
  %4775 = fptoui float %4743 to i32
  %4776 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4654, i32 0, i32 %4774, i32 %4775, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4777 = extractvalue %dx.types.ResRet.f32 %4776, 0
  %4778 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4779 = extractvalue %dx.types.CBufRet.f32 %4778, 0
  %4780 = extractvalue %dx.types.CBufRet.f32 %4778, 1
  %4781 = extractvalue %dx.types.CBufRet.f32 %4778, 2
  %4782 = extractvalue %dx.types.CBufRet.f32 %4778, 3
  %4783 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4784 = extractvalue %dx.types.CBufRet.f32 %4783, 0
  %4785 = extractvalue %dx.types.CBufRet.f32 %4783, 1
  %4786 = extractvalue %dx.types.CBufRet.f32 %4783, 2
  %4787 = extractvalue %dx.types.CBufRet.f32 %4783, 3
  %4788 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4789 = extractvalue %dx.types.CBufRet.f32 %4788, 0
  %4790 = extractvalue %dx.types.CBufRet.f32 %4788, 1
  %4791 = extractvalue %dx.types.CBufRet.f32 %4788, 2
  %4792 = extractvalue %dx.types.CBufRet.f32 %4788, 3
  %4793 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4794 = extractvalue %dx.types.CBufRet.f32 %4793, 0
  %4795 = extractvalue %dx.types.CBufRet.f32 %4793, 1
  %4796 = extractvalue %dx.types.CBufRet.f32 %4793, 2
  %4797 = extractvalue %dx.types.CBufRet.f32 %4793, 3
  %4798 = uitofp i32 %4774 to float
  %4799 = uitofp i32 %4775 to float
  %4800 = fmul fast float %4798, 2.000000e+00
  %4801 = fmul fast float %4800, %4732
  %4802 = fmul fast float %4799, 2.000000e+00
  %4803 = fmul fast float %4802, %4693
  %4804 = fadd fast float %4801, -1.000000e+00
  %4805 = fsub fast float 1.000000e+00, %4803
  %4806 = fmul fast float %4804, %4779
  %4807 = call float @dx.op.tertiary.f32(i32 46, float %4805, float %4784, float %4806)  ; FMad(a,b,c)
  %4808 = call float @dx.op.tertiary.f32(i32 46, float %4777, float %4789, float %4807)  ; FMad(a,b,c)
  %4809 = fadd fast float %4808, %4794
  %4810 = fmul fast float %4804, %4780
  %4811 = call float @dx.op.tertiary.f32(i32 46, float %4805, float %4785, float %4810)  ; FMad(a,b,c)
  %4812 = call float @dx.op.tertiary.f32(i32 46, float %4777, float %4790, float %4811)  ; FMad(a,b,c)
  %4813 = fadd fast float %4812, %4795
  %4814 = fmul fast float %4804, %4781
  %4815 = call float @dx.op.tertiary.f32(i32 46, float %4805, float %4786, float %4814)  ; FMad(a,b,c)
  %4816 = call float @dx.op.tertiary.f32(i32 46, float %4777, float %4791, float %4815)  ; FMad(a,b,c)
  %4817 = fadd fast float %4816, %4796
  %4818 = fmul fast float %4804, %4782
  %4819 = call float @dx.op.tertiary.f32(i32 46, float %4805, float %4787, float %4818)  ; FMad(a,b,c)
  %4820 = call float @dx.op.tertiary.f32(i32 46, float %4777, float %4792, float %4819)  ; FMad(a,b,c)
  %4821 = fadd fast float %4820, %4797
  %4822 = fdiv fast float %4809, %4821
  %4823 = fdiv fast float %4813, %4821
  %4824 = fdiv fast float %4817, %4821
  %4825 = fsub fast float %485, %4822
  %4826 = fsub fast float %486, %4823
  %4827 = fsub fast float %487, %4824
  %4828 = fmul fast float %4825, %4825
  %4829 = fmul fast float %4826, %4826
  %4830 = fadd fast float %4829, %4828
  %4831 = fmul fast float %4827, %4827
  %4832 = fadd fast float %4830, %4831
  %4833 = call float @dx.op.unary.f32(i32 24, float %4832)  ; Sqrt(value)
  %4834 = fsub fast float 1.000000e+00, %1253
  %4835 = fmul fast float %4773, %4834
  %4836 = fmul fast float %4773, %1254
  %4837 = fmul fast float %4836, %4833
  %4838 = call float @dx.op.binary.f32(i32 35, float %4837, float 0.000000e+00)  ; FMax(a,b)
  %4839 = call float @dx.op.binary.f32(i32 36, float %4838, float %4773)  ; FMin(a,b)
  %4840 = fsub fast float %4773, %4839
  %4841 = fmul fast float %4835, %4840
  %4842 = fadd fast float %4841, %4839
  %4843 = fmul fast float %4842, 4.000000e+00
  %4844 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %12, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %4845 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4846 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %4844, %dx.types.Handle %4845, float %4757, float %4758, float undef, float undef, i32 0, i32 0, i32 undef, float %4843, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4847 = extractvalue %dx.types.ResRet.f32 %4846, 0
  %4848 = extractvalue %dx.types.ResRet.f32 %4846, 1
  %4849 = extractvalue %dx.types.ResRet.f32 %4846, 2
  %4850 = fmul fast float %4760, %4847
  %4851 = fmul fast float %4760, %4848
  %4852 = fmul fast float %4760, %4849
  %4853 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4854 = extractvalue %dx.types.CBufRet.i32 %4853, 3
  %4855 = and i32 %4854, 1
  %4856 = icmp eq i32 %4855, 0
  br i1 %4856, label %5338, label %4857

; <label>:4857                                    ; preds = %4771
  %4858 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4859 = extractvalue %dx.types.CBufRet.f32 %4858, 0
  %4860 = extractvalue %dx.types.CBufRet.f32 %4858, 1
  %4861 = extractvalue %dx.types.CBufRet.f32 %4858, 3
  %4862 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4863 = extractvalue %dx.types.CBufRet.f32 %4862, 0
  %4864 = extractvalue %dx.types.CBufRet.f32 %4862, 1
  %4865 = extractvalue %dx.types.CBufRet.f32 %4862, 3
  %4866 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4867 = extractvalue %dx.types.CBufRet.f32 %4866, 0
  %4868 = extractvalue %dx.types.CBufRet.f32 %4866, 1
  %4869 = extractvalue %dx.types.CBufRet.f32 %4866, 3
  %4870 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4871 = extractvalue %dx.types.CBufRet.f32 %4870, 0
  %4872 = extractvalue %dx.types.CBufRet.f32 %4870, 1
  %4873 = extractvalue %dx.types.CBufRet.f32 %4870, 3
  %4874 = fmul fast float %4859, %485
  %4875 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4863, float %4874)  ; FMad(a,b,c)
  %4876 = call float @dx.op.tertiary.f32(i32 46, float %487, float %4867, float %4875)  ; FMad(a,b,c)
  %4877 = fadd fast float %4876, %4871
  %4878 = fmul fast float %4860, %485
  %4879 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4864, float %4878)  ; FMad(a,b,c)
  %4880 = call float @dx.op.tertiary.f32(i32 46, float %487, float %4868, float %4879)  ; FMad(a,b,c)
  %4881 = fadd fast float %4880, %4872
  %4882 = fmul fast float %4861, %485
  %4883 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4865, float %4882)  ; FMad(a,b,c)
  %4884 = call float @dx.op.tertiary.f32(i32 46, float %487, float %4869, float %4883)  ; FMad(a,b,c)
  %4885 = fadd fast float %4884, %4873
  %4886 = fdiv fast float %4877, %4885
  %4887 = fdiv fast float %4881, %4885
  %4888 = fmul fast float %4886, 5.000000e-01
  %4889 = fmul fast float %4887, 5.000000e-01
  %4890 = fadd fast float %4888, 5.000000e-01
  %4891 = fsub fast float 5.000000e-01, %4889
  %4892 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4893 = extractvalue %dx.types.CBufRet.f32 %4892, 3
  %4894 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4895 = extractvalue %dx.types.CBufRet.f32 %4894, 3
  %4896 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4897 = extractvalue %dx.types.CBufRet.f32 %4896, 3
  %4898 = fsub fast float %485, %4893
  %4899 = fsub fast float %486, %4895
  %4900 = fsub fast float %487, %4897
  %4901 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4902 = extractvalue %dx.types.CBufRet.f32 %4901, 0
  %4903 = extractvalue %dx.types.CBufRet.f32 %4901, 1
  %4904 = extractvalue %dx.types.CBufRet.f32 %4901, 2
  %4905 = fmul fast float %4898, %4898
  %4906 = fmul fast float %4899, %4899
  %4907 = fadd fast float %4906, %4905
  %4908 = fmul fast float %4900, %4900
  %4909 = fadd fast float %4907, %4908
  %4910 = call float @dx.op.unary.f32(i32 24, float %4909)  ; Sqrt(value)
  %4911 = fsub fast float %4910, %4903
  %4912 = call float @dx.op.binary.f32(i32 35, float %4911, float 0.000000e+00)  ; FMax(a,b)
  %4913 = call float @dx.op.unary.f32(i32 23, float %4912)  ; Log(value)
  %4914 = fmul fast float %4913, %4904
  %4915 = fadd fast float %4914, %4902
  %4916 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4917 = extractvalue %dx.types.CBufRet.f32 %4916, 0
  %4918 = extractvalue %dx.types.CBufRet.f32 %4916, 1
  %4919 = fadd fast float %4890, %4917
  %4920 = fadd fast float %4891, %4918
  %4921 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %11, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %4922 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4923 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4921, %dx.types.Handle %4922, float %4919, float %4920, float %4915, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4924 = extractvalue %dx.types.ResRet.f32 %4923, 0
  %4925 = extractvalue %dx.types.ResRet.f32 %4923, 1
  %4926 = extractvalue %dx.types.ResRet.f32 %4923, 2
  %4927 = extractvalue %dx.types.ResRet.f32 %4923, 3
  %4928 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4929 = extractvalue %dx.types.CBufRet.i32 %4928, 0
  %4930 = and i32 %4929, 1
  %4931 = icmp eq i32 %4930, 0
  br i1 %4931, label %5338, label %4932

; <label>:4932                                    ; preds = %4857
  %4933 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4934 = extractvalue %dx.types.CBufRet.f32 %4933, 3
  %4935 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4936 = extractvalue %dx.types.CBufRet.f32 %4935, 3
  %4937 = fsub fast float 1.000000e+00, %4936
  %4938 = fmul fast float %4937, %4934
  %4939 = fdiv fast float %4898, %4910
  %4940 = fdiv fast float %4899, %4910
  %4941 = fdiv fast float %4900, %4910
  %4942 = call float @dx.op.binary.f32(i32 36, float %4910, float %4938)  ; FMin(a,b)
  %4943 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4942)  ; FMax(a,b)
  %4944 = fmul fast float %4943, %4939
  %4945 = fmul fast float %4943, %4940
  %4946 = fmul fast float %4943, %4941
  %4947 = fadd fast float %4944, %4893
  %4948 = fadd fast float %4945, %4895
  %4949 = fadd fast float %4946, %4897
  %4950 = fmul fast float %4947, %4859
  %4951 = call float @dx.op.tertiary.f32(i32 46, float %4948, float %4863, float %4950)  ; FMad(a,b,c)
  %4952 = call float @dx.op.tertiary.f32(i32 46, float %4949, float %4867, float %4951)  ; FMad(a,b,c)
  %4953 = fadd fast float %4952, %4871
  %4954 = fmul fast float %4947, %4860
  %4955 = call float @dx.op.tertiary.f32(i32 46, float %4948, float %4864, float %4954)  ; FMad(a,b,c)
  %4956 = call float @dx.op.tertiary.f32(i32 46, float %4949, float %4868, float %4955)  ; FMad(a,b,c)
  %4957 = fadd fast float %4956, %4872
  %4958 = fmul fast float %4947, %4861
  %4959 = call float @dx.op.tertiary.f32(i32 46, float %4948, float %4865, float %4958)  ; FMad(a,b,c)
  %4960 = call float @dx.op.tertiary.f32(i32 46, float %4949, float %4869, float %4959)  ; FMad(a,b,c)
  %4961 = fadd fast float %4960, %4873
  %4962 = fdiv fast float %4953, %4961
  %4963 = fdiv fast float %4957, %4961
  %4964 = fmul fast float %4962, 5.000000e-01
  %4965 = fmul fast float %4963, 5.000000e-01
  %4966 = fadd fast float %4964, 5.000000e-01
  %4967 = fsub fast float 5.000000e-01, %4965
  %4968 = fmul fast float %4944, %4944
  %4969 = fmul fast float %4945, %4945
  %4970 = fadd fast float %4969, %4968
  %4971 = fmul fast float %4946, %4946
  %4972 = fadd fast float %4970, %4971
  %4973 = call float @dx.op.unary.f32(i32 24, float %4972)  ; Sqrt(value)
  %4974 = fsub fast float %4973, %4903
  %4975 = call float @dx.op.binary.f32(i32 35, float %4974, float 0.000000e+00)  ; FMax(a,b)
  %4976 = call float @dx.op.unary.f32(i32 23, float %4975)  ; Log(value)
  %4977 = fmul fast float %4976, %4904
  %4978 = fadd fast float %4977, %4902
  %4979 = fadd fast float %4966, %4917
  %4980 = fadd fast float %4967, %4918
  %4981 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4921, %dx.types.Handle %4922, float %4979, float %4980, float %4978, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4982 = extractvalue %dx.types.ResRet.f32 %4981, 0
  %4983 = extractvalue %dx.types.ResRet.f32 %4981, 1
  %4984 = extractvalue %dx.types.ResRet.f32 %4981, 2
  %4985 = extractvalue %dx.types.ResRet.f32 %4981, 3
  %4986 = extractvalue %dx.types.CBufRet.f32 %4935, 2
  %4987 = call float @dx.op.binary.f32(i32 36, float %4910, float %4986)  ; FMin(a,b)
  %4988 = fsub fast float %4987, %4938
  %4989 = fcmp fast ogt float %4988, 0.000000e+00
  br i1 %4989, label %4990, label %5338

; <label>:4990                                    ; preds = %4932
  %4991 = extractvalue %dx.types.CBufRet.i32 %4928, 1
  %4992 = lshr i32 %4991, 16
  %4993 = and i32 %4992, 255
  %4994 = uitofp i32 %4993 to float
  %4995 = lshr i32 %4991, 8
  %4996 = and i32 %4995, 255
  %4997 = uitofp i32 %4996 to float
  %4998 = and i32 %4991, 255
  %4999 = uitofp i32 %4998 to float
  %5000 = fmul fast float %4999, 0x3F70101020000000
  %5001 = fmul fast float %4997, 0x3F70101020000000
  %5002 = fmul fast float %4994, 0x3F70101020000000
  %5003 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5004 = extractvalue %dx.types.CBufRet.f32 %5003, 3
  %5005 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5006 = extractvalue %dx.types.CBufRet.i32 %5005, 0
  %5007 = lshr i32 %5006, 16
  %5008 = and i32 %5007, 255
  %5009 = uitofp i32 %5008 to float
  %5010 = lshr i32 %5006, 8
  %5011 = and i32 %5010, 255
  %5012 = uitofp i32 %5011 to float
  %5013 = and i32 %5006, 255
  %5014 = uitofp i32 %5013 to float
  %5015 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5016 = extractvalue %dx.types.CBufRet.f32 %5015, 1
  %5017 = fmul fast float %5016, 0x3F70101020000000
  %5018 = fmul fast float %5017, %5014
  %5019 = fmul fast float %5017, %5012
  %5020 = fmul fast float %5017, %5009
  %5021 = extractvalue %dx.types.CBufRet.f32 %5015, 2
  %5022 = extractvalue %dx.types.CBufRet.f32 %5015, 3
  %5023 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %5024 = extractvalue %dx.types.CBufRet.f32 %5023, 2
  %5025 = call float @dx.op.binary.f32(i32 36, float %4988, float %5024)  ; FMin(a,b)
  %5026 = extractvalue %dx.types.CBufRet.f32 %5023, 3
  %5027 = call float @dx.op.binary.f32(i32 36, float %4988, float %5026)  ; FMin(a,b)
  %5028 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %5029 = extractvalue %dx.types.CBufRet.f32 %5028, 0
  %5030 = fmul fast float %5029, %5025
  %5031 = fmul fast float %5029, %5027
  %5032 = extractvalue %dx.types.CBufRet.f32 %5028, 1
  %5033 = fadd fast float %5030, %5032
  %5034 = fadd fast float %5031, %5032
  %5035 = fmul fast float %5033, %5033
  %5036 = fmul fast float %5035, %5033
  %5037 = fmul fast float %5034, %5034
  %5038 = fmul fast float %5037, %5034
  %5039 = fcmp fast une float %5021, 0.000000e+00
  %5040 = extractvalue %dx.types.CBufRet.f32 %5028, 2
  br i1 %5039, label %5041, label %5169

; <label>:5041                                    ; preds = %4990
  %5042 = fmul fast float %5021, %4940
  %5043 = fdiv fast float 1.000000e+00, %5042
  %5044 = fcmp fast ogt float %5040, 0.000000e+00
  br i1 %5044, label %5045, label %5057

; <label>:5045                                    ; preds = %5041
  %5046 = fmul fast float %5025, %4940
  %5047 = fsub fast float %4948, %5022
  %5048 = fadd fast float %5047, %5046
  %5049 = fmul fast float %5021, 0xBFF7154760000000
  %5050 = fmul fast float %5049, %5048
  %5051 = call float @dx.op.unary.f32(i32 21, float %5050)  ; Exp(value)
  %5052 = fmul fast float %5049, %5047
  %5053 = call float @dx.op.unary.f32(i32 21, float %5052)  ; Exp(value)
  %5054 = fsub fast float %5051, %5053
  %5055 = fmul fast float %5040, %5043
  %5056 = fmul fast float %5055, %5054
  br label %5057

; <label>:5057                                    ; preds = %5045, %5041
  %5058 = phi float [ %5056, %5045 ], [ 0.000000e+00, %5041 ]
  %5059 = call float @dx.op.unary.f32(i32 6, float %5042)  ; FAbs(value)
  %5060 = fcmp fast olt float %5059, 0x3F489374C0000000
  %5061 = fsub fast float %4948, %5022
  %5062 = fmul fast float %5021, 0xBFF7154760000000
  %5063 = fmul fast float %5025, %4940
  %5064 = fadd fast float %5061, %5063
  %5065 = fmul fast float %5062, %5064
  %5066 = call float @dx.op.unary.f32(i32 21, float %5065)  ; Exp(value)
  br i1 %5060, label %5067, label %5117

; <label>:5067                                    ; preds = %5057
  %5068 = fsub fast float %5027, %5025
  %5069 = fmul fast float %5068, %5042
  %5070 = fmul fast float %5069, %5069
  %5071 = fmul fast float %5070, 5.000000e-01
  %5072 = fsub fast float 1.000000e+00, %5069
  %5073 = fadd fast float %5071, %5072
  %5074 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %5075 = extractvalue %dx.types.CBufRet.f32 %5074, 0
  %5076 = extractvalue %dx.types.CBufRet.f32 %5074, 1
  %5077 = extractvalue %dx.types.CBufRet.f32 %5074, 2
  %5078 = fmul fast float %5042, %5042
  %5079 = fmul fast float %5076, %5042
  %5080 = fmul fast float %5078, %5077
  %5081 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %5082 = extractvalue %dx.types.CBufRet.f32 %5081, 0
  %5083 = extractvalue %dx.types.CBufRet.f32 %5081, 1
  %5084 = extractvalue %dx.types.CBufRet.f32 %5081, 2
  %5085 = extractvalue %dx.types.CBufRet.f32 %5081, 3
  %5086 = fmul fast float %5038, %5034
  %5087 = call float @dx.op.dot4.f32(i32 56, float %5086, float %5038, float %5037, float %5034, float %5082, float %5083, float %5084, float %5085)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5088 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %5089 = extractvalue %dx.types.CBufRet.f32 %5088, 0
  %5090 = extractvalue %dx.types.CBufRet.f32 %5088, 1
  %5091 = extractvalue %dx.types.CBufRet.f32 %5088, 2
  %5092 = extractvalue %dx.types.CBufRet.f32 %5088, 3
  %5093 = fmul fast float %5038, %5037
  %5094 = fmul fast float %5037, %5037
  %5095 = call float @dx.op.dot4.f32(i32 56, float %5093, float %5094, float %5038, float %5037, float %5089, float %5090, float %5091, float %5092)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5096 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %5097 = extractvalue %dx.types.CBufRet.f32 %5096, 0
  %5098 = extractvalue %dx.types.CBufRet.f32 %5096, 1
  %5099 = extractvalue %dx.types.CBufRet.f32 %5096, 2
  %5100 = extractvalue %dx.types.CBufRet.f32 %5096, 3
  %5101 = fmul fast float %5038, %5038
  %5102 = call float @dx.op.dot4.f32(i32 56, float %5101, float %5093, float %5086, float %5038, float %5097, float %5098, float %5099, float %5100)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5103 = fmul fast float %5075, %5073
  %5104 = fmul fast float %5079, %5072
  %5105 = call float @dx.op.dot3.f32(i32 55, float %5103, float %5104, float %5080, float %5087, float %5095, float %5102)  ; Dot3(ax,ay,az,bx,by,bz)
  %5106 = fmul fast float %5036, %5033
  %5107 = call float @dx.op.dot4.f32(i32 56, float %5106, float %5036, float %5035, float %5033, float %5082, float %5083, float %5084, float %5085)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5108 = fmul fast float %5036, %5035
  %5109 = fmul fast float %5035, %5035
  %5110 = call float @dx.op.dot4.f32(i32 56, float %5108, float %5109, float %5036, float %5035, float %5089, float %5090, float %5091, float %5092)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5111 = fmul fast float %5036, %5036
  %5112 = call float @dx.op.dot4.f32(i32 56, float %5111, float %5108, float %5106, float %5036, float %5097, float %5098, float %5099, float %5100)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5113 = call float @dx.op.dot3.f32(i32 55, float %5075, float %5079, float %5080, float %5107, float %5110, float %5112)  ; Dot3(ax,ay,az,bx,by,bz)
  %5114 = fsub fast float %5105, %5113
  %5115 = fmul fast float %5066, %5114
  %5116 = fsub fast float -0.000000e+00, %5115
  br label %5148

; <label>:5117                                    ; preds = %5057
  %5118 = fmul fast float %5043, %5043
  %5119 = fmul fast float %5118, %5043
  %5120 = fmul fast float %5119, %5043
  %5121 = fmul fast float %5027, %4940
  %5122 = fadd fast float %5061, %5121
  %5123 = fmul fast float %5062, %5122
  %5124 = call float @dx.op.unary.f32(i32 21, float %5123)  ; Exp(value)
  %5125 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5126 = extractvalue %dx.types.CBufRet.f32 %5125, 0
  %5127 = extractvalue %dx.types.CBufRet.f32 %5125, 1
  %5128 = extractvalue %dx.types.CBufRet.f32 %5125, 2
  %5129 = extractvalue %dx.types.CBufRet.f32 %5125, 3
  %5130 = call float @dx.op.dot4.f32(i32 56, float %5038, float %5037, float %5034, float 1.000000e+00, float %5126, float %5127, float %5128, float %5129)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5131 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5132 = extractvalue %dx.types.CBufRet.f32 %5131, 0
  %5133 = extractvalue %dx.types.CBufRet.f32 %5131, 1
  %5134 = extractvalue %dx.types.CBufRet.f32 %5131, 2
  %5135 = call float @dx.op.dot3.f32(i32 55, float %5037, float %5034, float 1.000000e+00, float %5132, float %5133, float %5134)  ; Dot3(ax,ay,az,bx,by,bz)
  %5136 = extractvalue %dx.types.CBufRet.f32 %5023, 0
  %5137 = extractvalue %dx.types.CBufRet.f32 %5023, 1
  %5138 = call float @dx.op.dot2.f32(i32 54, float %5034, float 1.000000e+00, float %5136, float %5137)  ; Dot2(ax,ay,bx,by)
  %5139 = extractvalue %dx.types.CBufRet.f32 %5131, 3
  %5140 = call float @dx.op.dot4.f32(i32 56, float %5043, float %5118, float %5119, float %5120, float %5130, float %5135, float %5138, float %5139)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5141 = fmul fast float %5140, %5124
  %5142 = call float @dx.op.dot4.f32(i32 56, float %5036, float %5035, float %5033, float 1.000000e+00, float %5126, float %5127, float %5128, float %5129)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5143 = call float @dx.op.dot3.f32(i32 55, float %5035, float %5033, float 1.000000e+00, float %5132, float %5133, float %5134)  ; Dot3(ax,ay,az,bx,by,bz)
  %5144 = call float @dx.op.dot2.f32(i32 54, float %5033, float 1.000000e+00, float %5136, float %5137)  ; Dot2(ax,ay,bx,by)
  %5145 = call float @dx.op.dot4.f32(i32 56, float %5043, float %5118, float %5119, float %5120, float %5142, float %5143, float %5144, float %5139)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5146 = fmul fast float %5145, %5066
  %5147 = fsub fast float %5141, %5146
  br label %5148

; <label>:5148                                    ; preds = %5117, %5067
  %5149 = phi float [ %5116, %5067 ], [ %5147, %5117 ]
  %5150 = fadd fast float %5149, %5058
  %5151 = extractvalue %dx.types.CBufRet.f32 %5028, 3
  %5152 = fcmp fast ogt float %5151, 0.000000e+00
  br i1 %5152, label %5153, label %5186

; <label>:5153                                    ; preds = %5148
  %5154 = fmul fast float %4988, %4940
  %5155 = fadd fast float %5154, %4948
  %5156 = fsub fast float %5155, %5022
  %5157 = fmul fast float %5021, 0xBFF7154760000000
  %5158 = fmul fast float %5157, %5156
  %5159 = call float @dx.op.unary.f32(i32 21, float %5158)  ; Exp(value)
  %5160 = fmul fast float %5027, %4940
  %5161 = fsub fast float %4948, %5022
  %5162 = fadd fast float %5161, %5160
  %5163 = fmul fast float %5157, %5162
  %5164 = call float @dx.op.unary.f32(i32 21, float %5163)  ; Exp(value)
  %5165 = fsub fast float %5159, %5164
  %5166 = fmul fast float %5151, %5043
  %5167 = fmul fast float %5166, %5165
  %5168 = fadd fast float %5167, %5150
  br label %5186

; <label>:5169                                    ; preds = %4990
  %5170 = fmul fast float %5040, %5025
  %5171 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5172 = extractvalue %dx.types.CBufRet.f32 %5171, 0
  %5173 = extractvalue %dx.types.CBufRet.f32 %5171, 1
  %5174 = extractvalue %dx.types.CBufRet.f32 %5171, 2
  %5175 = extractvalue %dx.types.CBufRet.f32 %5171, 3
  %5176 = call float @dx.op.dot4.f32(i32 56, float %5172, float %5173, float %5174, float %5175, float %5038, float %5037, float %5034, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5177 = fmul fast float %5176, %5034
  %5178 = call float @dx.op.dot4.f32(i32 56, float %5172, float %5173, float %5174, float %5175, float %5036, float %5035, float %5033, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5179 = fmul fast float %5178, %5033
  %5180 = fadd fast float %5170, %5177
  %5181 = fsub fast float %5179, %5180
  %5182 = extractvalue %dx.types.CBufRet.f32 %5028, 3
  %5183 = fsub fast float %4988, %5027
  %5184 = fmul fast float %5182, %5183
  %5185 = fsub fast float %5181, %5184
  br label %5186

; <label>:5186                                    ; preds = %5169, %5153, %5148
  %5187 = phi float [ %5185, %5169 ], [ %5168, %5153 ], [ %5150, %5148 ]
  %5188 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5187)  ; IsFinite(value)
  br i1 %5188, label %5189, label %5192

; <label>:5189                                    ; preds = %5186
  %5190 = fmul fast float %5187, 0x3FF7154760000000
  %5191 = call float @dx.op.unary.f32(i32 21, float %5190)  ; Exp(value)
  br label %5192

; <label>:5192                                    ; preds = %5189, %5186
  %5193 = phi float [ %5191, %5189 ], [ 0.000000e+00, %5186 ]
  %5194 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5195 = extractvalue %dx.types.CBufRet.i32 %5194, 3
  %5196 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %58, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5197 = extractvalue %dx.types.CBufRet.i32 %5196, 2
  %5198 = and i32 %5195, 255
  %5199 = and i32 %5198, %5197
  %5200 = icmp eq i32 %5199, 0
  br i1 %5200, label %5307, label %5201

; <label>:5201                                    ; preds = %5192
  %5202 = fsub fast float -0.000000e+00, %4939
  %5203 = fsub fast float -0.000000e+00, %4940
  %5204 = fsub fast float -0.000000e+00, %4941
  %5205 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5206 = extractvalue %dx.types.CBufRet.f32 %5205, 0
  %5207 = extractvalue %dx.types.CBufRet.f32 %5205, 1
  %5208 = extractvalue %dx.types.CBufRet.f32 %5205, 2
  %5209 = call float @dx.op.dot3.f32(i32 55, float %5206, float %5207, float %5208, float %5202, float %5203, float %5204)  ; Dot3(ax,ay,az,bx,by,bz)
  %5210 = fmul fast float %5004, %5004
  %5211 = fadd fast float %5210, 1.000000e+00
  %5212 = fmul fast float %5004, 2.000000e+00
  %5213 = fmul fast float %5212, %5209
  %5214 = fadd fast float %5211, %5213
  %5215 = fsub fast float 1.000000e+00, %5210
  %5216 = fmul fast float %5215, 0x3FB45F3060000000
  %5217 = call float @dx.op.unary.f32(i32 24, float %5214)  ; Sqrt(value)
  %5218 = fmul fast float %5214, %5217
  %5219 = call float @dx.op.binary.f32(i32 35, float %5218, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5220 = fdiv fast float %5216, %5219
  %5221 = fmul fast float %5000, %5220
  %5222 = fmul fast float %5001, %5220
  %5223 = fmul fast float %5002, %5220
  %5224 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5225 = extractvalue %dx.types.CBufRet.f32 %5224, 0
  %5226 = extractvalue %dx.types.CBufRet.f32 %5224, 1
  %5227 = extractvalue %dx.types.CBufRet.f32 %5224, 2
  %5228 = fmul fast float %5221, %5225
  %5229 = fmul fast float %5222, %5226
  %5230 = fmul fast float %5223, %5227
  %5231 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5232 = extractvalue %dx.types.CBufRet.i32 %5231, 3
  %5233 = icmp eq i32 %5232, 0
  br i1 %5233, label %5300, label %5234

; <label>:5234                                    ; preds = %5201
  %5235 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5236 = extractvalue %dx.types.CBufRet.f32 %5235, 3
  %5237 = fadd fast float %5236, %4948
  %5238 = fmul fast float %4947, 0x3F50624DE0000000
  %5239 = fmul fast float %4949, 0x3F50624DE0000000
  %5240 = fmul fast float %5237, 0x3F50624DE0000000
  %5241 = fmul fast float %5238, %5238
  %5242 = fmul fast float %5239, %5239
  %5243 = fadd fast float %5241, %5242
  %5244 = fmul fast float %5240, %5240
  %5245 = fadd fast float %5243, %5244
  %5246 = call float @dx.op.unary.f32(i32 24, float %5245)  ; Sqrt(value)
  %5247 = fdiv fast float %5238, %5246
  %5248 = fdiv fast float %5239, %5246
  %5249 = fdiv fast float %5240, %5246
  %5250 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5251 = extractvalue %dx.types.CBufRet.f32 %5250, 0
  %5252 = extractvalue %dx.types.CBufRet.f32 %5250, 1
  %5253 = extractvalue %dx.types.CBufRet.f32 %5250, 2
  %5254 = call float @dx.op.dot3.f32(i32 55, float %5251, float %5253, float %5252, float %5247, float %5248, float %5249)  ; Dot3(ax,ay,az,bx,by,bz)
  %5255 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5256 = extractvalue %dx.types.CBufRet.f32 %5255, 3
  %5257 = fmul fast float %5256, 0x3F50624DE0000000
  %5258 = fmul fast float %5236, 0x3F50624DE0000000
  %5259 = fmul fast float %5257, %5257
  %5260 = fmul fast float %5258, %5258
  %5261 = fsub fast float %5259, %5260
  %5262 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5261)  ; FMax(a,b)
  %5263 = call float @dx.op.unary.f32(i32 24, float %5262)  ; Sqrt(value)
  %5264 = fmul fast float %5246, %5246
  %5265 = fsub fast float %5264, %5260
  %5266 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5265)  ; FMax(a,b)
  %5267 = call float @dx.op.unary.f32(i32 24, float %5266)  ; Sqrt(value)
  %5268 = fmul fast float %5254, %5254
  %5269 = fadd fast float %5268, -1.000000e+00
  %5270 = fmul fast float %5264, %5269
  %5271 = fadd fast float %5259, %5270
  %5272 = fmul fast float %5254, %5246
  %5273 = call float @dx.op.unary.f32(i32 24, float %5271)  ; Sqrt(value)
  %5274 = fsub fast float %5273, %5272
  %5275 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5274)  ; FMax(a,b)
  %5276 = fsub fast float %5257, %5246
  %5277 = fsub fast float %5275, %5276
  %5278 = fsub fast float %5263, %5276
  %5279 = fadd fast float %5278, %5267
  %5280 = fdiv fast float %5277, %5279
  %5281 = fcmp fast ogt float %5280, 1.000000e+00
  br i1 %5281, label %5300, label %5282

; <label>:5282                                    ; preds = %5234
  %5283 = fdiv fast float %5267, %5263
  %5284 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %5285 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5284, %dx.types.Handle %4922, float %5280, float %5283, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5286 = extractvalue %dx.types.ResRet.f32 %5285, 0
  %5287 = extractvalue %dx.types.ResRet.f32 %5285, 1
  %5288 = extractvalue %dx.types.ResRet.f32 %5285, 2
  %5289 = extractvalue %dx.types.CBufRet.f32 %5255, 1
  %5290 = fmul fast float %5289, %5286
  %5291 = fmul fast float %5289, %5287
  %5292 = fmul fast float %5289, %5288
  %5293 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5294 = extractvalue %dx.types.CBufRet.f32 %5293, 0
  %5295 = extractvalue %dx.types.CBufRet.f32 %5293, 1
  %5296 = extractvalue %dx.types.CBufRet.f32 %5293, 2
  %5297 = fadd fast float %5290, %5294
  %5298 = fadd fast float %5291, %5295
  %5299 = fadd fast float %5292, %5296
  br label %5300

; <label>:5300                                    ; preds = %5282, %5234, %5201
  %5301 = phi float [ 1.000000e+00, %5201 ], [ %5297, %5282 ], [ 0.000000e+00, %5234 ]
  %5302 = phi float [ 1.000000e+00, %5201 ], [ %5298, %5282 ], [ 0.000000e+00, %5234 ]
  %5303 = phi float [ 1.000000e+00, %5201 ], [ %5299, %5282 ], [ 0.000000e+00, %5234 ]
  %5304 = fmul fast float %5228, %5301
  %5305 = fmul fast float %5229, %5302
  %5306 = fmul fast float %5230, %5303
  br label %5307

; <label>:5307                                    ; preds = %5300, %5192
  %5308 = phi float [ %5304, %5300 ], [ 0.000000e+00, %5192 ]
  %5309 = phi float [ %5305, %5300 ], [ 0.000000e+00, %5192 ]
  %5310 = phi float [ %5306, %5300 ], [ 0.000000e+00, %5192 ]
  %5311 = fadd fast float %5308, %5018
  %5312 = fadd fast float %5309, %5019
  %5313 = fadd fast float %5310, %5020
  %5314 = fsub fast float 1.000000e+00, %5193
  %5315 = fmul fast float %5314, %4985
  %5316 = fmul fast float %5315, %5311
  %5317 = fmul fast float %5315, %5312
  %5318 = fmul fast float %5315, %5313
  %5319 = fmul fast float %5193, %4985
  %5320 = fmul fast float %4936, %4934
  %5321 = fdiv fast float %4988, %5320
  %5322 = call float @dx.op.unary.f32(i32 7, float %5321)  ; Saturate(value)
  %5323 = fsub fast float %4982, %4924
  %5324 = fadd fast float %5323, %5316
  %5325 = fsub fast float %4983, %4925
  %5326 = fadd fast float %5325, %5317
  %5327 = fsub fast float %4984, %4926
  %5328 = fadd fast float %5327, %5318
  %5329 = fsub fast float %5319, %4927
  %5330 = fmul fast float %5322, %5324
  %5331 = fmul fast float %5322, %5326
  %5332 = fmul fast float %5322, %5328
  %5333 = fmul fast float %5322, %5329
  %5334 = fadd fast float %5330, %4924
  %5335 = fadd fast float %5331, %4925
  %5336 = fadd fast float %5332, %4926
  %5337 = fadd fast float %5333, %4927
  br label %5338

; <label>:5338                                    ; preds = %5307, %4932, %4857, %4771
  %5339 = phi float [ 1.000000e+00, %4771 ], [ %4927, %4857 ], [ %5337, %5307 ], [ %4985, %4932 ]
  %5340 = phi float [ 0.000000e+00, %4771 ], [ %4924, %4857 ], [ %5334, %5307 ], [ %4982, %4932 ]
  %5341 = phi float [ 0.000000e+00, %4771 ], [ %4925, %4857 ], [ %5335, %5307 ], [ %4983, %4932 ]
  %5342 = phi float [ 0.000000e+00, %4771 ], [ %4926, %4857 ], [ %5336, %5307 ], [ %4984, %4932 ]
  %5343 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5344 = extractvalue %dx.types.CBufRet.f32 %5343, 1
  %5345 = extractvalue %dx.types.CBufRet.f32 %5343, 0
  %5346 = fcmp fast ogt float %5344, 0.000000e+00
  br i1 %5346, label %5347, label %5398

; <label>:5347                                    ; preds = %5338
  %5348 = extractvalue %dx.types.CBufRet.f32 %5343, 3
  %5349 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5350 = extractvalue %dx.types.CBufRet.f32 %5349, 3
  %5351 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5352 = extractvalue %dx.types.CBufRet.f32 %5351, 3
  %5353 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5354 = extractvalue %dx.types.CBufRet.f32 %5353, 3
  %5355 = fsub fast float %485, %5350
  %5356 = fsub fast float %486, %5352
  %5357 = fsub fast float %487, %5354
  %5358 = call float @dx.op.dot3.f32(i32 55, float %5355, float %5356, float %5357, float %5355, float %5356, float %5357)  ; Dot3(ax,ay,az,bx,by,bz)
  %5359 = call float @dx.op.unary.f32(i32 25, float %5358)  ; Rsqrt(value)
  %5360 = fmul fast float %5359, %5356
  %5361 = call float @dx.op.unary.f32(i32 6, float %5360)  ; FAbs(value)
  %5362 = fcmp fast olt float %5361, 0x3F1A36E2E0000000
  %5363 = select i1 %5362, float 0x3F1A36E2E0000000, float %5360
  %5364 = fmul fast float %5359, %5358
  %5365 = extractvalue %dx.types.CBufRet.f32 %5343, 2
  %5366 = fsub fast float %5364, %5365
  %5367 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5366)  ; FMax(a,b)
  %5368 = fsub fast float %486, %5348
  %5369 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5368)  ; FMax(a,b)
  %5370 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5371 = extractvalue %dx.types.CBufRet.f32 %5370, 3
  %5372 = fmul fast float %5367, %5363
  %5373 = fmul fast float %5372, %5371
  %5374 = fsub fast float -0.000000e+00, %5373
  %5375 = call float @dx.op.unary.f32(i32 6, float %5374)  ; FAbs(value)
  %5376 = fcmp fast ogt float %5375, 0x3EE4F8B580000000
  br i1 %5376, label %5377, label %5382

; <label>:5377                                    ; preds = %5347
  %5378 = fmul fast float %5373, 0xBFF7154760000000
  %5379 = call float @dx.op.unary.f32(i32 21, float %5378)  ; Exp(value)
  %5380 = fsub fast float 1.000000e+00, %5379
  %5381 = fdiv fast float %5380, %5363
  br label %5384

; <label>:5382                                    ; preds = %5347
  %5383 = fmul fast float %5371, %5367
  br label %5384

; <label>:5384                                    ; preds = %5382, %5377
  %5385 = phi float [ %5381, %5377 ], [ %5383, %5382 ]
  %5386 = fmul fast float %5345, 0xBFF7154760000000
  %5387 = fmul fast float %5386, %5369
  %5388 = call float @dx.op.unary.f32(i32 21, float %5387)  ; Exp(value)
  %5389 = fmul fast float %5388, %5385
  %5390 = call float @dx.op.binary.f32(i32 36, float %5344, float %5389)  ; FMin(a,b)
  %5391 = extractvalue %dx.types.CBufRet.f32 %5370, 0
  %5392 = extractvalue %dx.types.CBufRet.f32 %5370, 1
  %5393 = extractvalue %dx.types.CBufRet.f32 %5370, 2
  %5394 = fmul fast float %5391, %5390
  %5395 = fmul fast float %5392, %5390
  %5396 = fmul fast float %5393, %5390
  %5397 = fsub fast float 1.000000e+00, %5390
  br label %5398

; <label>:5398                                    ; preds = %5384, %5338
  %5399 = phi float [ %5394, %5384 ], [ 0.000000e+00, %5338 ]
  %5400 = phi float [ %5395, %5384 ], [ 0.000000e+00, %5338 ]
  %5401 = phi float [ %5396, %5384 ], [ 0.000000e+00, %5338 ]
  %5402 = phi float [ %5397, %5384 ], [ 1.000000e+00, %5338 ]
  %5403 = fadd fast float %5399, %5340
  %5404 = fadd fast float %5400, %5341
  %5405 = fadd fast float %5401, %5342
  %5406 = fmul fast float %5402, %5339
  %5407 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5408 = extractvalue %dx.types.CBufRet.i32 %5407, 3
  %5409 = and i32 %5408, 2
  %5410 = icmp eq i32 %5409, 0
  br i1 %5410, label %5547, label %5411

; <label>:5411                                    ; preds = %5398
  %5412 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5413 = extractvalue %dx.types.CBufRet.f32 %5412, 3
  %5414 = fmul fast float %485, 0x3F50624DE0000000
  %5415 = fmul fast float %487, 0x3F50624DE0000000
  %5416 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5417 = extractvalue %dx.types.CBufRet.f32 %5416, 3
  %5418 = fadd fast float %5417, %486
  %5419 = fmul fast float %5418, 0x3F50624DE0000000
  %5420 = fmul fast float %5414, %5414
  %5421 = fmul fast float %5419, %5419
  %5422 = fmul fast float %5415, %5415
  %5423 = fadd fast float %5422, %5420
  %5424 = fadd fast float %5423, %5421
  %5425 = call float @dx.op.unary.f32(i32 24, float %5424)  ; Sqrt(value)
  %5426 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5427 = extractvalue %dx.types.CBufRet.f32 %5426, 3
  %5428 = fmul fast float %5427, 0x3F50624DE0000000
  %5429 = fcmp ult float %5425, %5428
  %5430 = fcmp fast une float %140, 0.000000e+00
  %5431 = and i1 %5430, %5429
  br i1 %5431, label %5432, label %5535

; <label>:5432                                    ; preds = %5411
  %5433 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5434 = extractvalue %dx.types.CBufRet.f32 %5433, 0
  %5435 = extractvalue %dx.types.CBufRet.f32 %5433, 1
  %5436 = extractvalue %dx.types.CBufRet.f32 %5433, 2
  %5437 = fsub fast float %485, %5434
  %5438 = fsub fast float %486, %5435
  %5439 = fsub fast float %487, %5436
  %5440 = fmul fast float %5437, %5437
  %5441 = fmul fast float %5438, %5438
  %5442 = fadd fast float %5440, %5441
  %5443 = fmul fast float %5439, %5439
  %5444 = fadd fast float %5442, %5443
  %5445 = call float @dx.op.unary.f32(i32 24, float %5444)  ; Sqrt(value)
  %5446 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5447 = extractvalue %dx.types.CBufRet.f32 %5446, 0
  %5448 = extractvalue %dx.types.CBufRet.f32 %5446, 1
  %5449 = extractvalue %dx.types.CBufRet.f32 %5446, 3
  %5450 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5451 = extractvalue %dx.types.CBufRet.f32 %5450, 0
  %5452 = extractvalue %dx.types.CBufRet.f32 %5450, 1
  %5453 = extractvalue %dx.types.CBufRet.f32 %5450, 3
  %5454 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5455 = extractvalue %dx.types.CBufRet.f32 %5454, 0
  %5456 = extractvalue %dx.types.CBufRet.f32 %5454, 1
  %5457 = extractvalue %dx.types.CBufRet.f32 %5454, 3
  %5458 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5459 = extractvalue %dx.types.CBufRet.f32 %5458, 0
  %5460 = extractvalue %dx.types.CBufRet.f32 %5458, 1
  %5461 = extractvalue %dx.types.CBufRet.f32 %5458, 3
  %5462 = fmul fast float %5447, %485
  %5463 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5451, float %5462)  ; FMad(a,b,c)
  %5464 = call float @dx.op.tertiary.f32(i32 46, float %487, float %5455, float %5463)  ; FMad(a,b,c)
  %5465 = fadd fast float %5464, %5459
  %5466 = fmul fast float %5448, %485
  %5467 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5452, float %5466)  ; FMad(a,b,c)
  %5468 = call float @dx.op.tertiary.f32(i32 46, float %487, float %5456, float %5467)  ; FMad(a,b,c)
  %5469 = fadd fast float %5468, %5460
  %5470 = fmul fast float %5449, %485
  %5471 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5453, float %5470)  ; FMad(a,b,c)
  %5472 = call float @dx.op.tertiary.f32(i32 46, float %487, float %5457, float %5471)  ; FMad(a,b,c)
  %5473 = fadd fast float %5472, %5461
  %5474 = fdiv fast float %5465, %5473
  %5475 = fdiv fast float %5469, %5473
  %5476 = fmul fast float %5474, 5.000000e-01
  %5477 = fmul fast float %5475, 5.000000e-01
  %5478 = fadd fast float %5476, 5.000000e-01
  %5479 = fsub fast float 5.000000e-01, %5477
  %5480 = fmul fast float %5445, 0x3F50624DE0000000
  %5481 = extractvalue %dx.types.CBufRet.f32 %5426, 0
  %5482 = fsub fast float %5480, %5481
  %5483 = fcmp fast ugt float %5482, 0.000000e+00
  br i1 %5483, label %5484, label %5535

; <label>:5484                                    ; preds = %5432
  %5485 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5486 = extractvalue %dx.types.CBufRet.f32 %5485, 3
  %5487 = fmul fast float %5486, %5482
  %5488 = call float @dx.op.unary.f32(i32 7, float %5487)  ; Saturate(value)
  %5489 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5490 = extractvalue %dx.types.CBufRet.f32 %5489, 3
  %5491 = fcmp fast olt float %5445, %5490
  br i1 %5491, label %5492, label %5495

; <label>:5492                                    ; preds = %5484
  %5493 = fdiv fast float %5445, %5490
  %5494 = fmul fast float %5493, 2.400000e+01
  br label %5502

; <label>:5495                                    ; preds = %5484
  %5496 = fsub fast float %5445, %5490
  %5497 = fsub fast float %5427, %5417
  %5498 = fsub fast float %5497, %5490
  %5499 = fdiv fast float %5496, %5498
  %5500 = fmul fast float %5499, 8.000000e+00
  %5501 = fadd fast float %5500, 2.400000e+01
  br label %5502

; <label>:5502                                    ; preds = %5495, %5492
  %5503 = phi float [ %5494, %5492 ], [ %5501, %5495 ]
  %5504 = fcmp fast olt float %5503, 5.000000e-01
  br i1 %5504, label %5505, label %5508

; <label>:5505                                    ; preds = %5502
  %5506 = fmul fast float %5503, 2.000000e+00
  %5507 = call float @dx.op.unary.f32(i32 7, float %5506)  ; Saturate(value)
  br label %5508

; <label>:5508                                    ; preds = %5505, %5502
  %5509 = phi float [ 5.000000e-01, %5505 ], [ %5503, %5502 ]
  %5510 = phi float [ %5507, %5505 ], [ 1.000000e+00, %5502 ]
  %5511 = fmul fast float %5509, 3.125000e-02
  %5512 = call float @dx.op.unary.f32(i32 24, float %5511)  ; Sqrt(value)
  %5513 = fmul fast float %5510, %5488
  %5514 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5515 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5516 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5514, %dx.types.Handle %5515, float %5478, float %5479, float %5512, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5517 = extractvalue %dx.types.ResRet.f32 %5516, 0
  %5518 = extractvalue %dx.types.ResRet.f32 %5516, 1
  %5519 = extractvalue %dx.types.ResRet.f32 %5516, 2
  %5520 = extractvalue %dx.types.ResRet.f32 %5516, 3
  %5521 = fmul fast float %5520, %5513
  %5522 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5523 = extractvalue %dx.types.CBufRet.f32 %5522, 0
  %5524 = extractvalue %dx.types.CBufRet.f32 %5522, 1
  %5525 = extractvalue %dx.types.CBufRet.f32 %5522, 2
  %5526 = fmul fast float %5513, %5413
  %5527 = fmul fast float %5526, %5517
  %5528 = fmul fast float %5527, %5523
  %5529 = fmul fast float %5526, %5518
  %5530 = fmul fast float %5529, %5524
  %5531 = fmul fast float %5526, %5519
  %5532 = fmul fast float %5531, %5525
  %5533 = fsub fast float 1.000000e+00, %5521
  %5534 = call float @dx.op.unary.f32(i32 7, float %5533)  ; Saturate(value)
  br label %5535

; <label>:5535                                    ; preds = %5508, %5432, %5411
  %5536 = phi float [ 0.000000e+00, %5411 ], [ %5528, %5508 ], [ 0.000000e+00, %5432 ]
  %5537 = phi float [ 0.000000e+00, %5411 ], [ %5530, %5508 ], [ 0.000000e+00, %5432 ]
  %5538 = phi float [ 0.000000e+00, %5411 ], [ %5532, %5508 ], [ 0.000000e+00, %5432 ]
  %5539 = phi float [ 1.000000e+00, %5411 ], [ %5534, %5508 ], [ 1.000000e+00, %5432 ]
  %5540 = fmul fast float %5536, %5406
  %5541 = fmul fast float %5537, %5406
  %5542 = fmul fast float %5538, %5406
  %5543 = fadd fast float %5540, %5403
  %5544 = fadd fast float %5541, %5404
  %5545 = fadd fast float %5542, %5405
  %5546 = fmul fast float %5539, %5406
  br label %5547

; <label>:5547                                    ; preds = %5535, %5398
  %5548 = phi float [ %5546, %5535 ], [ %5406, %5398 ]
  %5549 = phi float [ %5543, %5535 ], [ %5403, %5398 ]
  %5550 = phi float [ %5544, %5535 ], [ %5404, %5398 ]
  %5551 = phi float [ %5545, %5535 ], [ %5405, %5398 ]
  %5552 = fcmp fast ogt float %5548, 0x3EE4F8B580000000
  %5553 = fsub fast float %4850, %5549
  %5554 = fdiv fast float %5553, %5548
  %5555 = select i1 %5552, float %5554, float %5549
  %5556 = fcmp fast ogt float %5548, 0x3EE4F8B580000000
  %5557 = fsub fast float %4851, %5550
  %5558 = fdiv fast float %5557, %5548
  %5559 = select i1 %5556, float %5558, float %5550
  %5560 = fcmp fast ogt float %5548, 0x3EE4F8B580000000
  %5561 = fsub fast float %4852, %5551
  %5562 = fdiv fast float %5561, %5548
  %5563 = select i1 %5560, float %5562, float %5551
  %5564 = fmul fast float %5548, %4639
  %5565 = fmul fast float %5564, %5555
  %5566 = fmul fast float %5548, %4640
  %5567 = fmul fast float %5566, %5559
  %5568 = fmul fast float %5548, %4641
  %5569 = fmul fast float %5568, %5563
  %5570 = fadd fast float %5565, %5549
  %5571 = fadd fast float %5567, %5550
  %5572 = fadd fast float %5569, %5551
  br label %5573

; <label>:5573                                    ; preds = %5547, %4761
  %5574 = phi float [ %4768, %4761 ], [ %5570, %5547 ]
  %5575 = phi float [ %4769, %4761 ], [ %5571, %5547 ]
  %5576 = phi float [ %4770, %4761 ], [ %5572, %5547 ]
  %5577 = call float @dx.op.binary.f32(i32 35, float %4161, float %4643)  ; FMax(a,b)
  %5578 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5579 = extractvalue %dx.types.CBufRet.f32 %5578, 3
  %5580 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5581 = extractvalue %dx.types.CBufRet.f32 %5580, 3
  %5582 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5583 = extractvalue %dx.types.CBufRet.f32 %5582, 3
  %5584 = call float @dx.op.unary.f32(i32 7, float %4477)  ; Saturate(value)
  %5585 = fsub fast float %485, %5579
  %5586 = fsub fast float %486, %5581
  %5587 = fsub fast float %487, %5583
  %5588 = fmul fast float %5585, %5585
  %5589 = fmul fast float %5586, %5586
  %5590 = fadd fast float %5589, %5588
  %5591 = fmul fast float %5587, %5587
  %5592 = fadd fast float %5590, %5591
  %5593 = call float @dx.op.unary.f32(i32 24, float %5592)  ; Sqrt(value)
  %5594 = fadd fast float %5593, -1.000000e+01
  %5595 = fmul fast float %5594, 0x3FA99999A0000000
  %5596 = call float @dx.op.unary.f32(i32 7, float %5595)  ; Saturate(value)
  %5597 = fmul fast float %5596, 2.000000e+00
  %5598 = fsub fast float 3.000000e+00, %5597
  %5599 = fsub fast float %4478, %1126
  %5600 = fmul fast float %5596, %5596
  %5601 = fmul fast float %5600, %5599
  %5602 = fmul fast float %5601, %5598
  %5603 = fsub fast float 1.000000e+00, %4478
  %5604 = call float @dx.op.binary.f32(i32 35, float %5584, float %5603)  ; FMax(a,b)
  %5605 = fmul fast float %4479, %4479
  %5606 = fmul fast float %4480, %4480
  %5607 = fmul fast float %4481, %4481
  %5608 = fsub fast float %4479, %5605
  %5609 = fsub fast float %4480, %5606
  %5610 = fsub fast float %4481, %5607
  %5611 = fmul fast float %5604, %5608
  %5612 = fmul fast float %5604, %5609
  %5613 = fmul fast float %5604, %5610
  %5614 = fsub fast float 1.000000e+00, %1127
  %5615 = fmul fast float %5577, %5614
  %5616 = fsub fast float %5605, %4479
  %5617 = fadd fast float %5616, %5611
  %5618 = fsub fast float %5606, %4480
  %5619 = fadd fast float %5618, %5612
  %5620 = fsub fast float %5607, %4481
  %5621 = fadd fast float %5620, %5613
  %5622 = fmul fast float %5617, %5615
  %5623 = fmul fast float %5619, %5615
  %5624 = fmul fast float %5621, %5615
  %5625 = fadd fast float %5622, %4479
  %5626 = fadd fast float %5623, %4480
  %5627 = fadd fast float %5624, %4481
  %5628 = fsub fast float %1126, %4478
  %5629 = fadd fast float %5628, %5602
  %5630 = fmul fast float %5629, %5577
  %5631 = fadd fast float %5630, %4478
  %5632 = fmul fast float %5630, %5584
  %5633 = fsub fast float %5631, %5632
  %5634 = fmul fast float %4671, %1154
  %5635 = fmul fast float %4672, %1154
  %5636 = fmul fast float %4673, %1154
  %5637 = fadd fast float %5634, %762
  %5638 = fadd fast float %5635, %763
  %5639 = fadd fast float %5636, %764
  %5640 = call float @dx.op.dot3.f32(i32 55, float %5637, float %5638, float %5639, float %5637, float %5638, float %5639)  ; Dot3(ax,ay,az,bx,by,bz)
  %5641 = call float @dx.op.unary.f32(i32 25, float %5640)  ; Rsqrt(value)
  %5642 = fmul fast float %5641, %5637
  %5643 = fmul fast float %5641, %5638
  %5644 = fmul fast float %5641, %5639
  %5645 = call float @dx.op.dot3.f32(i32 55, float %5642, float %5643, float %5644, float %201, float %202, float %203)  ; Dot3(ax,ay,az,bx,by,bz)
  %5646 = call float @dx.op.unary.f32(i32 6, float %5645)  ; FAbs(value)
  %5647 = fsub fast float 1.000000e+00, %5646
  %5648 = call float @dx.op.unary.f32(i32 23, float %5647)  ; Log(value)
  %5649 = fmul fast float %5648, %1153
  %5650 = call float @dx.op.unary.f32(i32 21, float %5649)  ; Exp(value)
  %5651 = fmul fast float %5650, %1151
  %5652 = fsub fast float %5651, %1151
  %5653 = fmul fast float %5652, %1152
  %5654 = fadd fast float %5653, %1151
  %5655 = fcmp fast ogt float %1170, 0.000000e+00
  br i1 %5655, label %5656, label %5664

; <label>:5656                                    ; preds = %5573
  %5657 = fmul fast float %1170, 1.250000e-01
  %5658 = fdiv fast float %2117, %5657
  %5659 = call float @dx.op.unary.f32(i32 7, float %5658)  ; Saturate(value)
  %5660 = fmul fast float %5659, 2.000000e+00
  %5661 = fsub fast float 3.000000e+00, %5660
  %5662 = fmul fast float %5659, %5659
  %5663 = fmul fast float %5662, %5661
  br label %5664

; <label>:5664                                    ; preds = %5656, %5573
  %5665 = phi float [ %5663, %5656 ], [ 1.000000e+00, %5573 ]
  %5666 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %57, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5667 = extractvalue %dx.types.CBufRet.i32 %5666, 1
  %5668 = add i32 %5667, 6
  %5669 = and i32 %5668, 31
  %5670 = uitofp i32 %5669 to float
  %5671 = fadd fast float %5670, %59
  %5672 = fadd fast float %5670, %60
  %5673 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5674 = extractvalue %dx.types.CBufRet.f32 %5673, 0
  %5675 = udiv i32 %5667, 5
  %5676 = uitofp i32 %5675 to float
  %5677 = call float @dx.op.unary.f32(i32 27, float %5676)  ; Round_ni(value)
  %5678 = fadd fast float %5677, %59
  %5679 = udiv i32 %5667, 25
  %5680 = uitofp i32 %5679 to float
  %5681 = call float @dx.op.unary.f32(i32 27, float %5680)  ; Round_ni(value)
  %5682 = fadd fast float %5681, %60
  %5683 = fmul fast float %5672, 2.000000e+00
  %5684 = fmul fast float %5678, 3.125000e-02
  %5685 = fmul fast float %5682, 3.125000e-02
  %5686 = fadd fast float %1168, 4.000000e+00
  %5687 = fadd fast float %5671, %5683
  %5688 = call float @dx.op.unary.f32(i32 84, float %5684)  ; DerivCoarseY(value)
  %5689 = call float @dx.op.unary.f32(i32 84, float %5685)  ; DerivCoarseY(value)
  %5690 = call float @dx.op.unary.f32(i32 83, float %5684)  ; DerivCoarseX(value)
  %5691 = call float @dx.op.unary.f32(i32 83, float %5685)  ; DerivCoarseX(value)
  %5692 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5693 = extractvalue %dx.types.CBufRet.f32 %5692, 0
  %5694 = fmul fast float %5693, %5690
  %5695 = fmul fast float %5693, %5691
  %5696 = extractvalue %dx.types.CBufRet.f32 %5692, 1
  %5697 = fmul fast float %5696, %5688
  %5698 = fmul fast float %5696, %5689
  %5699 = icmp ne i32 %1280, -1
  %5700 = and i32 %4476, 65535
  %5701 = icmp eq i32 %1280, %5700
  %5702 = and i1 %5699, %5701
  br i1 %5702, label %5703, label %5721

; <label>:5703                                    ; preds = %5664
  %5704 = call float @dx.op.dot2.f32(i32 54, float %5694, float %5695, float %5694, float %5695)  ; Dot2(ax,ay,bx,by)
  %5705 = call float @dx.op.dot2.f32(i32 54, float %5697, float %5698, float %5697, float %5698)  ; Dot2(ax,ay,bx,by)
  %5706 = call float @dx.op.unary.f32(i32 24, float %5704)  ; Sqrt(value)
  %5707 = call float @dx.op.unary.f32(i32 24, float %5705)  ; Sqrt(value)
  %5708 = call float @dx.op.binary.f32(i32 35, float %5706, float %5707)  ; FMax(a,b)
  %5709 = call float @dx.op.binary.f32(i32 36, float %5706, float %5707)  ; FMin(a,b)
  %5710 = fdiv fast float %5708, %5709
  %5711 = call float @dx.op.unary.f32(i32 28, float %5710)  ; Round_pi(value)
  %5712 = call float @dx.op.binary.f32(i32 36, float %5711, float 4.000000e+00)  ; FMin(a,b)
  %5713 = fmul fast float %5708, 8.192000e+03
  %5714 = fdiv fast float %5713, %5712
  %5715 = call float @dx.op.unary.f32(i32 23, float %5714)  ; Log(value)
  %5716 = fptoui float %5715 to i32
  %5717 = shl i32 %5716, 20
  %5718 = and i32 %5717, 15728640
  %5719 = and i32 %4476, -15728641
  %5720 = or i32 %5718, %5719
  br label %5721

; <label>:5721                                    ; preds = %5703, %5664
  %5722 = phi i32 [ %5720, %5703 ], [ %4476, %5664 ]
  %5723 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %38, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5724 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1384, %dx.types.Handle %5723, float %5684, float %5685, float undef, float undef, i32 0, i32 0, i32 undef, float %5694, float %5695, float undef, float %5697, float %5698, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5725 = extractvalue %dx.types.ResRet.f32 %5724, 0
  %5726 = fadd fast float %5686, %5674
  %5727 = fdiv fast float %5687, %5726
  %5728 = fsub fast float -0.000000e+00, %5727
  %5729 = fcmp fast oge float %5727, %5728
  %5730 = call float @dx.op.unary.f32(i32 6, float %5727)  ; FAbs(value)
  %5731 = call float @dx.op.unary.f32(i32 22, float %5730)  ; Frc(value)
  %5732 = fsub fast float -0.000000e+00, %5731
  %5733 = select i1 %5729, float %5731, float %5732
  %5734 = fmul fast float %5733, %5726
  %5735 = fadd fast float %5734, %5725
  %5736 = fadd fast float %5726, 1.000000e+00
  %5737 = fdiv fast float %5735, %5736
  %5738 = fcmp fast oeq float %4162, 1.000000e+00
  br i1 %5738, label %5739, label %5766

; <label>:5739                                    ; preds = %5721
  %5740 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5741 = extractvalue %dx.types.CBufRet.f32 %5740, 0
  %5742 = extractvalue %dx.types.CBufRet.f32 %5740, 1
  %5743 = extractvalue %dx.types.CBufRet.f32 %5740, 2
  %5744 = extractvalue %dx.types.CBufRet.f32 %5740, 3
  %5745 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5746 = extractvalue %dx.types.CBufRet.f32 %5745, 0
  %5747 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %5748 = extractvalue %dx.types.CBufRet.f32 %5747, 2
  %5749 = fmul fast float %5748, %59
  %5750 = fadd fast float %5749, -5.000000e-01
  %5751 = fmul fast float %5750, %5750
  %5752 = fmul fast float %5751, %5746
  %5753 = fsub fast float %5741, %5752
  %5754 = fsub fast float %5742, %5752
  %5755 = fcmp fast ugt float %776, %5753
  br i1 %5755, label %5756, label %5766

; <label>:5756                                    ; preds = %5739
  %5757 = fcmp fast olt float %776, %5754
  br i1 %5757, label %5758, label %5766

; <label>:5758                                    ; preds = %5756
  %5759 = fsub fast float %776, %5754
  %5760 = fsub fast float %5741, %5742
  %5761 = fdiv fast float %5759, %5760
  %5762 = fsub fast float %5743, %5744
  %5763 = fmul fast float %5761, %5762
  %5764 = fadd fast float %5763, %5744
  %5765 = fmul fast float %5764, %4163
  br label %5766

; <label>:5766                                    ; preds = %5758, %5756, %5739, %5721
  %5767 = phi float [ %4163, %5721 ], [ %5765, %5758 ], [ %4163, %5756 ], [ 0.000000e+00, %5739 ]
  %5768 = fmul fast float %5654, 2.000000e+00
  %5769 = fmul fast float %5768, %5737
  %5770 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5771 = extractvalue %dx.types.CBufRet.f32 %5770, 0
  %5772 = extractvalue %dx.types.CBufRet.f32 %5770, 1
  %5773 = extractvalue %dx.types.CBufRet.f32 %5770, 2
  %5774 = extractvalue %dx.types.CBufRet.f32 %5770, 3
  %5775 = fmul fast float %4755, %5767
  %5776 = fcmp oeq float %5771, 0.000000e+00
  br i1 %5776, label %5787, label %5777

; <label>:5777                                    ; preds = %5766
  %5778 = fsub fast float 0x3FCBE76C80000000, %5625
  %5779 = fsub fast float 0x3FCBE76C80000000, %5626
  %5780 = fsub fast float 0x3FCBE76C80000000, %5627
  %5781 = fmul fast float %5771, %5778
  %5782 = fmul fast float %5771, %5779
  %5783 = fmul fast float %5771, %5780
  %5784 = fadd fast float %5781, %5625
  %5785 = fadd fast float %5782, %5626
  %5786 = fadd fast float %5783, %5627
  br label %5787

; <label>:5787                                    ; preds = %5777, %5766
  %5788 = phi float [ %5784, %5777 ], [ %5625, %5766 ]
  %5789 = phi float [ %5785, %5777 ], [ %5626, %5766 ]
  %5790 = phi float [ %5786, %5777 ], [ %5627, %5766 ]
  %5791 = fcmp oeq float %5772, 0.000000e+00
  br i1 %5791, label %5797, label %5792

; <label>:5792                                    ; preds = %5787
  %5793 = fadd fast float %5772, 1.000000e+00
  %5794 = fmul fast float %5788, %5793
  %5795 = fmul fast float %5789, %5793
  %5796 = fmul fast float %5790, %5793
  br label %5797

; <label>:5797                                    ; preds = %5792, %5787
  %5798 = phi float [ %5794, %5792 ], [ %5788, %5787 ]
  %5799 = phi float [ %5795, %5792 ], [ %5789, %5787 ]
  %5800 = phi float [ %5796, %5792 ], [ %5790, %5787 ]
  %5801 = fcmp oeq float %5773, 0.000000e+00
  br i1 %5801, label %5813, label %5802

; <label>:5802                                    ; preds = %5797
  %5803 = fadd fast float %5773, 1.000000e+00
  %5804 = call float @dx.op.unary.f32(i32 23, float %5798)  ; Log(value)
  %5805 = call float @dx.op.unary.f32(i32 23, float %5799)  ; Log(value)
  %5806 = call float @dx.op.unary.f32(i32 23, float %5800)  ; Log(value)
  %5807 = fmul fast float %5804, %5803
  %5808 = fmul fast float %5805, %5803
  %5809 = fmul fast float %5806, %5803
  %5810 = call float @dx.op.unary.f32(i32 21, float %5807)  ; Exp(value)
  %5811 = call float @dx.op.unary.f32(i32 21, float %5808)  ; Exp(value)
  %5812 = call float @dx.op.unary.f32(i32 21, float %5809)  ; Exp(value)
  br label %5813

; <label>:5813                                    ; preds = %5802, %5797
  %5814 = phi float [ %5810, %5802 ], [ %5798, %5797 ]
  %5815 = phi float [ %5811, %5802 ], [ %5799, %5797 ]
  %5816 = phi float [ %5812, %5802 ], [ %5800, %5797 ]
  %5817 = fcmp oeq float %5774, 0.000000e+00
  br i1 %5817, label %5883, label %5818

; <label>:5818                                    ; preds = %5813
  %5819 = call float @dx.op.binary.f32(i32 35, float %5815, float %5816)  ; FMax(a,b)
  %5820 = call float @dx.op.binary.f32(i32 35, float %5814, float %5819)  ; FMax(a,b)
  %5821 = call float @dx.op.binary.f32(i32 36, float %5815, float %5816)  ; FMin(a,b)
  %5822 = call float @dx.op.binary.f32(i32 36, float %5814, float %5821)  ; FMin(a,b)
  %5823 = fsub fast float %5820, %5822
  %5824 = fadd fast float %5823, 0x3EB0C6F7A0000000
  %5825 = fcmp fast une float %5820, 0.000000e+00
  %5826 = fdiv fast float %5824, %5820
  %5827 = select i1 %5825, float %5826, float 0.000000e+00
  %5828 = fcmp fast oeq float %5814, %5820
  br i1 %5828, label %5829, label %5832

; <label>:5829                                    ; preds = %5818
  %5830 = fsub fast float %5815, %5816
  %5831 = fdiv fast float %5830, %5824
  br label %5842

; <label>:5832                                    ; preds = %5818
  %5833 = fcmp fast oeq float %5815, %5820
  br i1 %5833, label %5834, label %5838

; <label>:5834                                    ; preds = %5832
  %5835 = fsub fast float %5816, %5814
  %5836 = fdiv fast float %5835, %5824
  %5837 = fadd fast float %5836, 2.000000e+00
  br label %5842

; <label>:5838                                    ; preds = %5832
  %5839 = fsub fast float %5814, %5815
  %5840 = fdiv fast float %5839, %5824
  %5841 = fadd fast float %5840, 4.000000e+00
  br label %5842

; <label>:5842                                    ; preds = %5838, %5834, %5829
  %5843 = phi float [ %5831, %5829 ], [ %5837, %5834 ], [ %5841, %5838 ]
  %5844 = fmul fast float %5843, 0x3FC5555560000000
  %5845 = call float @dx.op.unary.f32(i32 22, float %5844)  ; Frc(value)
  %5846 = fadd fast float %5774, 1.000000e+00
  %5847 = fmul fast float %5827, %5846
  %5848 = fadd fast float %5845, 0x3FE5555560000000
  %5849 = fadd fast float %5845, 0x3FD5555560000000
  %5850 = call float @dx.op.unary.f32(i32 22, float %5845)  ; Frc(value)
  %5851 = call float @dx.op.unary.f32(i32 22, float %5848)  ; Frc(value)
  %5852 = call float @dx.op.unary.f32(i32 22, float %5849)  ; Frc(value)
  %5853 = fmul fast float %5850, 2.000000e+00
  %5854 = fmul fast float %5851, 2.000000e+00
  %5855 = fmul fast float %5852, 2.000000e+00
  %5856 = fadd fast float %5853, -1.000000e+00
  %5857 = fadd fast float %5854, -1.000000e+00
  %5858 = fadd fast float %5855, -1.000000e+00
  %5859 = call float @dx.op.unary.f32(i32 6, float %5856)  ; FAbs(value)
  %5860 = call float @dx.op.unary.f32(i32 6, float %5857)  ; FAbs(value)
  %5861 = call float @dx.op.unary.f32(i32 6, float %5858)  ; FAbs(value)
  %5862 = fmul fast float %5859, 3.000000e+00
  %5863 = fmul fast float %5860, 3.000000e+00
  %5864 = fmul fast float %5861, 3.000000e+00
  %5865 = fadd fast float %5862, -1.000000e+00
  %5866 = fadd fast float %5863, -1.000000e+00
  %5867 = fadd fast float %5864, -1.000000e+00
  %5868 = call float @dx.op.unary.f32(i32 7, float %5865)  ; Saturate(value)
  %5869 = call float @dx.op.unary.f32(i32 7, float %5866)  ; Saturate(value)
  %5870 = call float @dx.op.unary.f32(i32 7, float %5867)  ; Saturate(value)
  %5871 = fadd fast float %5868, -1.000000e+00
  %5872 = fadd fast float %5869, -1.000000e+00
  %5873 = fadd fast float %5870, -1.000000e+00
  %5874 = fmul fast float %5871, %5847
  %5875 = fmul fast float %5872, %5847
  %5876 = fmul fast float %5873, %5847
  %5877 = fadd fast float %5874, 1.000000e+00
  %5878 = fadd fast float %5875, 1.000000e+00
  %5879 = fadd fast float %5876, 1.000000e+00
  %5880 = fmul fast float %5877, %5820
  %5881 = fmul fast float %5878, %5820
  %5882 = fmul fast float %5879, %5820
  br label %5883

; <label>:5883                                    ; preds = %5842, %5813
  %5884 = phi float [ %5880, %5842 ], [ %5814, %5813 ]
  %5885 = phi float [ %5881, %5842 ], [ %5815, %5813 ]
  %5886 = phi float [ %5882, %5842 ], [ %5816, %5813 ]
  %5887 = fmul fast float %3000, %1134
  %5888 = fcmp fast une float %1174, 0.000000e+00
  br i1 %5888, label %5889, label %5904

; <label>:5889                                    ; preds = %5883
  %5890 = fmul fast float %5633, 0x3FCD70A380000000
  %5891 = fsub fast float 0x3FE8F5C280000000, %5890
  %5892 = fdiv fast float %5884, %5891
  %5893 = fdiv fast float %5885, %5891
  %5894 = fdiv fast float %5886, %5891
  %5895 = fsub fast float %5892, %5884
  %5896 = fsub fast float %5893, %5885
  %5897 = fsub fast float %5894, %5886
  %5898 = fmul fast float %5895, %5769
  %5899 = fmul fast float %5896, %5769
  %5900 = fmul fast float %5897, %5769
  %5901 = fadd fast float %5898, %5884
  %5902 = fadd fast float %5899, %5885
  %5903 = fadd fast float %5900, %5886
  br label %5904

; <label>:5904                                    ; preds = %5889, %5883
  %5905 = phi float [ %5901, %5889 ], [ %5884, %5883 ]
  %5906 = phi float [ %5902, %5889 ], [ %5885, %5883 ]
  %5907 = phi float [ %5903, %5889 ], [ %5886, %5883 ]
  %5908 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %24, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %5909 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %5908, i32 0, i32 %75, i32 %76, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5910 = extractvalue %dx.types.ResRet.f32 %5909, 0
  %5911 = extractvalue %dx.types.ResRet.f32 %5909, 1
  %5912 = fmul fast float %5910, 2.000000e+00
  %5913 = fmul fast float %5911, 2.000000e+00
  %5914 = fadd fast float %5912, -1.000000e+00
  %5915 = fadd fast float %5913, -1.000000e+00
  %5916 = call float @dx.op.unary.f32(i32 6, float %5914)  ; FAbs(value)
  %5917 = fsub fast float 1.000000e+00, %5916
  %5918 = call float @dx.op.unary.f32(i32 6, float %5915)  ; FAbs(value)
  %5919 = fsub fast float %5917, %5918
  %5920 = fcmp fast olt float %5919, 0.000000e+00
  br i1 %5920, label %5921, label %5929

; <label>:5921                                    ; preds = %5904
  %5922 = fsub fast float 1.000000e+00, %5918
  %5923 = fcmp fast oge float %5914, 0.000000e+00
  %5924 = fsub fast float -0.000000e+00, %5922
  %5925 = select i1 %5923, float %5922, float %5924
  %5926 = fcmp fast oge float %5915, 0.000000e+00
  %5927 = fsub fast float -0.000000e+00, %5917
  %5928 = select i1 %5926, float %5917, float %5927
  br label %5929

; <label>:5929                                    ; preds = %5921, %5904
  %5930 = phi float [ %5925, %5921 ], [ %5914, %5904 ]
  %5931 = phi float [ %5928, %5921 ], [ %5915, %5904 ]
  %5932 = call float @dx.op.dot3.f32(i32 55, float %5930, float %5931, float %5919, float %5930, float %5931, float %5919)  ; Dot3(ax,ay,az,bx,by,bz)
  %5933 = call float @dx.op.unary.f32(i32 25, float %5932)  ; Rsqrt(value)
  %5934 = fmul fast float %5933, %5930
  %5935 = fmul fast float %5933, %5931
  %5936 = fmul fast float %5933, %5919
  %5937 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5938 = extractvalue %dx.types.CBufRet.f32 %5937, 0
  %5939 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5940 = extractvalue %dx.types.CBufRet.f32 %5939, 0
  %5941 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5942 = extractvalue %dx.types.CBufRet.f32 %5941, 0
  %5943 = extractvalue %dx.types.CBufRet.f32 %5937, 1
  %5944 = extractvalue %dx.types.CBufRet.f32 %5939, 1
  %5945 = extractvalue %dx.types.CBufRet.f32 %5941, 1
  %5946 = extractvalue %dx.types.CBufRet.f32 %5937, 2
  %5947 = extractvalue %dx.types.CBufRet.f32 %5939, 2
  %5948 = extractvalue %dx.types.CBufRet.f32 %5941, 2
  %5949 = fmul fast float %5938, %5934
  %5950 = call float @dx.op.tertiary.f32(i32 46, float %5935, float %5940, float %5949)  ; FMad(a,b,c)
  %5951 = call float @dx.op.tertiary.f32(i32 46, float %5936, float %5942, float %5950)  ; FMad(a,b,c)
  %5952 = fmul fast float %5943, %5934
  %5953 = call float @dx.op.tertiary.f32(i32 46, float %5935, float %5944, float %5952)  ; FMad(a,b,c)
  %5954 = call float @dx.op.tertiary.f32(i32 46, float %5936, float %5945, float %5953)  ; FMad(a,b,c)
  %5955 = fmul fast float %5946, %5934
  %5956 = call float @dx.op.tertiary.f32(i32 46, float %5935, float %5947, float %5955)  ; FMad(a,b,c)
  %5957 = call float @dx.op.tertiary.f32(i32 46, float %5936, float %5948, float %5956)  ; FMad(a,b,c)
  %5958 = fadd fast float %1157, -1.000000e+00
  %5959 = call float @dx.op.unary.f32(i32 7, float %1157)  ; Saturate(value)
  %5960 = fmul fast float %5958, 0x3FC24924A0000000
  %5961 = fadd fast float %5960, -1.000000e+00
  %5962 = fmul fast float %5959, %5961
  %5963 = fadd fast float %5962, 1.000000e+00
  %5964 = fmul fast float %4754, %4754
  %5965 = fmul fast float %5964, 0x3FA47AE140000000
  %5966 = call float @dx.op.dot3.f32(i32 55, float %201, float %202, float %203, float %5951, float %5954, float %5957)  ; Dot3(ax,ay,az,bx,by,bz)
  %5967 = fmul fast float %5966, 2.000000e+00
  %5968 = fmul fast float %5967, %5951
  %5969 = fmul fast float %5967, %5954
  %5970 = fmul fast float %5967, %5957
  %5971 = fsub fast float %201, %5968
  %5972 = fsub fast float %202, %5969
  %5973 = fsub fast float %203, %5970
  %5974 = call float @dx.op.dot3.f32(i32 55, float %5971, float %5972, float %5973, float %762, float %763, float %764)  ; Dot3(ax,ay,az,bx,by,bz)
  %5975 = fmul fast float %5974, %1172
  %5976 = fadd fast float %5975, 1.000000e+00
  %5977 = call float @dx.op.unary.f32(i32 7, float %5976)  ; Saturate(value)
  %5978 = fmul fast float %5977, %5977
  %5979 = fmul fast float %5978, %5665
  %5980 = call float @dx.op.unary.f32(i32 7, float %5905)  ; Saturate(value)
  %5981 = call float @dx.op.unary.f32(i32 7, float %5906)  ; Saturate(value)
  %5982 = call float @dx.op.unary.f32(i32 7, float %5907)  ; Saturate(value)
  %5983 = call float @dx.op.binary.f32(i32 35, float 0x3F847AE140000000, float %5633)  ; FMax(a,b)
  %5984 = call float @dx.op.unary.f32(i32 7, float %5983)  ; Saturate(value)
  %5985 = call float @dx.op.binary.f32(i32 35, float %5965, float %4477)  ; FMax(a,b)
  %5986 = call float @dx.op.unary.f32(i32 7, float %5985)  ; Saturate(value)
  %5987 = call float @dx.op.unary.f32(i32 7, float %3736)  ; Saturate(value)
  %5988 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5986)  ; FMin(a,b)
  %5989 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5574)  ; FMax(a,b)
  %5990 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5575)  ; FMax(a,b)
  %5991 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5576)  ; FMax(a,b)
  %5992 = call float @dx.op.unary.f32(i32 7, float %5769)  ; Saturate(value)
  %5993 = and i32 %5722, 15728640
  %5994 = icmp eq i32 %5993, 15728640
  br i1 %5994, label %6012, label %5995

; <label>:5995                                    ; preds = %5929
  %5996 = call float @dx.op.unary.f32(i32 6, float %776)  ; FAbs(value)
  %5997 = fmul fast float %5996, 0x3F7B4E81C0000000
  %5998 = fadd fast float %5997, 1.000000e+00
  %5999 = call float @dx.op.unary.f32(i32 23, float %5998)  ; Log(value)
  %6000 = call float @dx.op.unary.f32(i32 7, float %5999)  ; Saturate(value)
  %6001 = fmul fast float %6000, 1.500000e+01
  %6002 = fptoui float %6001 to i32
  %6003 = shl i32 %6002, 16
  %6004 = and i32 %6003, 983040
  %6005 = or i32 %6004, %5993
  %6006 = lshr exact i32 %6005, 16
  %6007 = and i32 %6006, 255
  %6008 = shl i32 %5722, 2
  %6009 = and i32 %6008, 262140
  %6010 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1, %dx.types.ResourceProperties { i32 4107, i32 0 })  ; AnnotateHandle(res,props)  resource: RWByteAddressBuffer
  %6011 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %6010, i32 6, i32 %6009, i32 undef, i32 undef, i32 %6007)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %6012

; <label>:6012                                    ; preds = %5995, %5929
  %6013 = fcmp fast ogt float %5987, 0.000000e+00
  %6014 = fcmp fast ogt float %5775, 0.000000e+00
  %6015 = and i1 %6014, %6013
  br i1 %6015, label %6016, label %6271

; <label>:6016                                    ; preds = %6012
  %6017 = fmul fast float %5988, 1.250000e+02
  %6018 = fadd fast float %6017, -2.500000e-01
  %6019 = call float @dx.op.unary.f32(i32 7, float %6018)  ; Saturate(value)
  %6020 = fsub fast float 1.000000e+00, %5986
  %6021 = fptrunc float %5986 to half
  %6022 = fptrunc float %5988 to half
  %6023 = fptrunc float %5980 to half
  %6024 = fptrunc float %5981 to half
  %6025 = fptrunc float %5982 to half
  %6026 = fsub fast half %6023, %6022
  %6027 = fsub fast half %6024, %6022
  %6028 = fsub fast half %6025, %6022
  %6029 = fmul fast half %6026, %6021
  %6030 = fmul fast half %6027, %6021
  %6031 = fmul fast half %6028, %6021
  %6032 = fadd fast half %6029, %6022
  %6033 = fadd fast half %6030, %6022
  %6034 = fadd fast half %6031, %6022
  %6035 = fpext half %6032 to float
  %6036 = fpext half %6033 to float
  %6037 = fpext half %6034 to float
  %6038 = fcmp fast oeq float %5887, 0.000000e+00
  br i1 %6038, label %6165, label %6039

; <label>:6039                                    ; preds = %6016
  %6040 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6041 = extractvalue %dx.types.CBufRet.f32 %6040, 3
  %6042 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6043 = extractvalue %dx.types.CBufRet.f32 %6042, 3
  %6044 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6045 = extractvalue %dx.types.CBufRet.f32 %6044, 3
  %6046 = fsub fast float %6041, %485
  %6047 = fsub fast float %6043, %486
  %6048 = fsub fast float %6045, %487
  %6049 = call float @dx.op.dot3.f32(i32 55, float %6046, float %6047, float %6048, float %6046, float %6047, float %6048)  ; Dot3(ax,ay,az,bx,by,bz)
  %6050 = call float @dx.op.unary.f32(i32 25, float %6049)  ; Rsqrt(value)
  %6051 = fmul fast float %6050, %6046
  %6052 = fmul fast float %6050, %6047
  %6053 = fmul fast float %6048, %6050
  %6054 = call float @dx.op.dot3.f32(i32 55, float %6051, float %6052, float %6053, float %5951, float %5954, float %5957)  ; Dot3(ax,ay,az,bx,by,bz)
  %6055 = call float @dx.op.binary.f32(i32 35, float %6054, float 0.000000e+00)  ; FMax(a,b)
  %6056 = call float @dx.op.binary.f32(i32 36, float %6055, float 1.000000e+00)  ; FMin(a,b)
  %6057 = call float @dx.op.binary.f32(i32 35, float %5986, float %5988)  ; FMax(a,b)
  %6058 = fmul fast float %6057, 1.000000e+01
  %6059 = fadd fast float %6058, 1.000000e+00
  %6060 = fdiv fast float 1.000000e+00, %1135
  %6061 = fmul fast float %6060, %6060
  %6062 = fmul fast float %6056, %6056
  %6063 = fsub fast float 1.000000e+00, %6062
  %6064 = fmul fast float %6061, %6063
  %6065 = fsub fast float 1.000000e+00, %6064
  %6066 = call float @dx.op.unary.f32(i32 6, float %6065)  ; FAbs(value)
  %6067 = call float @dx.op.unary.f32(i32 24, float %6066)  ; Sqrt(value)
  %6068 = fmul fast float %1135, 2.000000e+00
  %6069 = fmul fast float %6068, %5887
  %6070 = fmul fast float %6069, %6067
  %6071 = fcmp fast ogt float %6059, %1135
  %6072 = select i1 %6071, float 0x400921FB60000000, float 0.000000e+00
  %6073 = fmul fast float %6070, 0x401921FB60000000
  %6074 = fmul fast float %6070, 0x3F85A18C40000000
  %6075 = fmul fast float %6070, 0x3F871A1340000000
  %6076 = fmul fast float %6070, 0x3F8C6AE8A0000000
  %6077 = fadd fast float %6074, %6072
  %6078 = fadd fast float %6075, %6072
  %6079 = fadd fast float %6076, %6072
  %6080 = call float @dx.op.unary.f32(i32 12, float %6077)  ; Cos(value)
  %6081 = call float @dx.op.unary.f32(i32 12, float %6078)  ; Cos(value)
  %6082 = call float @dx.op.unary.f32(i32 12, float %6079)  ; Cos(value)
  %6083 = fmul fast float %6080, 0x3FEB1741E0000000
  %6084 = fmul fast float %6070, 0xBE650FC560000000
  %6085 = fmul fast float %6084, %6073
  %6086 = fmul fast float %6070, 0xBE76A40C40000000
  %6087 = fmul fast float %6086, %6073
  %6088 = fmul fast float %6070, 0xBE7016D420000000
  %6089 = fmul fast float %6088, %6073
  %6090 = call float @dx.op.unary.f32(i32 21, float %6085)  ; Exp(value)
  %6091 = call float @dx.op.unary.f32(i32 21, float %6087)  ; Exp(value)
  %6092 = call float @dx.op.unary.f32(i32 21, float %6089)  ; Exp(value)
  %6093 = fmul fast float %6083, %6090
  %6094 = fmul fast float %6070, 0x3F8CD2AD00000000
  %6095 = fadd fast float %6094, %6072
  %6096 = call float @dx.op.unary.f32(i32 12, float %6095)  ; Cos(value)
  %6097 = fmul fast float %6096, 0x3FC3B1AF40000000
  %6098 = fmul fast float %6070, 0xBE66097040000000
  %6099 = fmul fast float %6098, %6073
  %6100 = call float @dx.op.unary.f32(i32 21, float %6099)  ; Exp(value)
  %6101 = fmul fast float %6097, %6100
  %6102 = fadd fast float %6101, %6093
  %6103 = fmul fast float %6102, 0x3FC5555820000000
  %6104 = fmul fast float %6081, 0x3FC55661C0000000
  %6105 = fmul fast float %6104, %6091
  %6106 = fmul fast float %6082, 0x3FC55B7600000000
  %6107 = fmul fast float %6106, %6092
  %6108 = fsub fast float 0x3FE5555600000000, %6103
  %6109 = fsub fast float 0x3FE5555600000000, %6105
  %6110 = fsub fast float 0x3FE5555600000000, %6107
  %6111 = fsub fast float %6108, %6103
  %6112 = fsub fast float %6109, %6105
  %6113 = fsub fast float %6110, %6107
  %6114 = fmul fast float %6072, 2.000000e+00
  %6115 = fmul fast float %6070, 0x402921FB60000000
  %6116 = fmul fast float %6070, 0x3F95A18C40000000
  %6117 = fmul fast float %6070, 0x3F971A1340000000
  %6118 = fmul fast float %6070, 0x3F9C6AE8A0000000
  %6119 = fadd fast float %6116, %6114
  %6120 = fadd fast float %6117, %6114
  %6121 = fadd fast float %6118, %6114
  %6122 = call float @dx.op.unary.f32(i32 12, float %6119)  ; Cos(value)
  %6123 = call float @dx.op.unary.f32(i32 12, float %6120)  ; Cos(value)
  %6124 = call float @dx.op.unary.f32(i32 12, float %6121)  ; Cos(value)
  %6125 = fmul fast float %6122, 0x3FEB1741E0000000
  %6126 = fmul fast float %6070, 0xBE750FC560000000
  %6127 = fmul fast float %6126, %6115
  %6128 = fmul fast float %6070, 0xBE86A40C40000000
  %6129 = fmul fast float %6128, %6115
  %6130 = fmul fast float %6070, 0xBE8016D420000000
  %6131 = fmul fast float %6130, %6115
  %6132 = call float @dx.op.unary.f32(i32 21, float %6127)  ; Exp(value)
  %6133 = call float @dx.op.unary.f32(i32 21, float %6129)  ; Exp(value)
  %6134 = call float @dx.op.unary.f32(i32 21, float %6131)  ; Exp(value)
  %6135 = fmul fast float %6125, %6132
  %6136 = fmul fast float %6070, 0x3F9CD2AD00000000
  %6137 = fadd fast float %6136, %6114
  %6138 = call float @dx.op.unary.f32(i32 12, float %6137)  ; Cos(value)
  %6139 = fmul fast float %6138, 0x3FC3B1AF40000000
  %6140 = fmul fast float %6070, 0xBE76097040000000
  %6141 = fmul fast float %6140, %6115
  %6142 = call float @dx.op.unary.f32(i32 21, float %6141)  ; Exp(value)
  %6143 = fmul fast float %6139, %6142
  %6144 = fadd fast float %6143, %6135
  %6145 = fmul fast float %6144, 0x3FB55554C0000000
  %6146 = fmul fast float %6123, 0x3FB5565E60000000
  %6147 = fmul fast float %6146, %6133
  %6148 = fmul fast float %6124, 0x3FB55B72A0000000
  %6149 = fmul fast float %6148, %6134
  %6150 = fsub fast float %6111, %6145
  %6151 = fsub fast float %6112, %6147
  %6152 = fsub fast float %6113, %6149
  %6153 = fsub fast float %6150, %6145
  %6154 = fsub fast float %6151, %6147
  %6155 = fsub fast float %6152, %6149
  %6156 = fmul fast float %6153, 0x4002F72420000000
  %6157 = call float @dx.op.tertiary.f32(i32 46, float %6154, float 0xBFECCD21C0000000, float %6156)  ; FMad(a,b,c)
  %6158 = call float @dx.op.tertiary.f32(i32 46, float %6155, float 0xBFDE1EDD40000000, float %6157)  ; FMad(a,b,c)
  %6159 = fmul fast float %6153, 0xBFE071BF00000000
  %6160 = call float @dx.op.tertiary.f32(i32 46, float %6154, float 0x3FF6CE0B20000000, float %6159)  ; FMad(a,b,c)
  %6161 = call float @dx.op.tertiary.f32(i32 46, float %6155, float 0x3FB6AD4540000000, float %6160)  ; FMad(a,b,c)
  %6162 = fmul fast float %6153, 0x3F75B390C0000000
  %6163 = call float @dx.op.tertiary.f32(i32 46, float %6154, float 0xBF8E185C20000000, float %6162)  ; FMad(a,b,c)
  %6164 = call float @dx.op.tertiary.f32(i32 46, float %6155, float 0x3FF0267D40000000, float %6163)  ; FMad(a,b,c)
  br label %6165

; <label>:6165                                    ; preds = %6039, %6016
  %6166 = phi float [ %6158, %6039 ], [ 1.000000e+00, %6016 ]
  %6167 = phi float [ %6161, %6039 ], [ 1.000000e+00, %6016 ]
  %6168 = phi float [ %6164, %6039 ], [ 1.000000e+00, %6016 ]
  %6169 = fmul fast float %6166, %6035
  %6170 = fmul fast float %6167, %6036
  %6171 = fmul fast float %6168, %6037
  %6172 = call float @dx.op.binary.f32(i32 36, float %5979, float %6019)  ; FMin(a,b)
  %6173 = call float @dx.op.dot3.f32(i32 55, float %5951, float %5954, float %5957, float %4645, float %4646, float %4647)  ; Dot3(ax,ay,az,bx,by,bz)
  %6174 = call float @dx.op.unary.f32(i32 7, float %6173)  ; Saturate(value)
  %6175 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %49, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6176 = extractvalue %dx.types.CBufRet.i32 %6175, 0
  %6177 = icmp eq i32 %6176, 0
  br i1 %6177, label %6209, label %6178

; <label>:6178                                    ; preds = %6165
  %6179 = extractvalue %dx.types.CBufRet.i32 %6175, 1
  %6180 = icmp eq i32 %6179, 0
  br i1 %6180, label %6188, label %6181

; <label>:6181                                    ; preds = %6178
  %6182 = uitofp i32 %777 to float
  %6183 = uitofp i32 %778 to float
  %6184 = fmul fast float %6182, 5.000000e-01
  %6185 = fmul fast float %6183, 5.000000e-01
  %6186 = fptoui float %6184 to i32
  %6187 = fptoui float %6185 to i32
  br label %6188

; <label>:6188                                    ; preds = %6181, %6178
  %6189 = phi i32 [ %6186, %6181 ], [ %777, %6178 ]
  %6190 = phi i32 [ %6187, %6181 ], [ %778, %6178 ]
  %6191 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %10, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6192 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6191, i32 0, i32 %6189, i32 %6190, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6193 = extractvalue %dx.types.ResRet.f32 %6192, 0
  %6194 = extractvalue %dx.types.ResRet.f32 %6192, 1
  %6195 = extractvalue %dx.types.ResRet.f32 %6192, 2
  %6196 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %9, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6197 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6196, i32 0, i32 %6189, i32 %6190, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6198 = extractvalue %dx.types.ResRet.f32 %6197, 0
  %6199 = extractvalue %dx.types.ResRet.f32 %6197, 1
  %6200 = extractvalue %dx.types.ResRet.f32 %6197, 2
  %6201 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6202 = extractvalue %dx.types.CBufRet.f32 %6201, 1
  %6203 = fmul fast float %6202, %6193
  %6204 = fmul fast float %6202, %6194
  %6205 = fmul fast float %6202, %6195
  %6206 = fmul fast float %6202, %6198
  %6207 = fmul fast float %6202, %6199
  %6208 = fmul fast float %6202, %6200
  br label %6209

; <label>:6209                                    ; preds = %6188, %6165
  %6210 = phi float [ %6206, %6188 ], [ 0.000000e+00, %6165 ]
  %6211 = phi float [ %6207, %6188 ], [ 0.000000e+00, %6165 ]
  %6212 = phi float [ %6208, %6188 ], [ 0.000000e+00, %6165 ]
  %6213 = phi float [ %6203, %6188 ], [ 0.000000e+00, %6165 ]
  %6214 = phi float [ %6204, %6188 ], [ 0.000000e+00, %6165 ]
  %6215 = phi float [ %6205, %6188 ], [ 0.000000e+00, %6165 ]
  %6216 = fmul fast float %5980, %6020
  %6217 = fmul fast float %6216, %5987
  %6218 = fmul fast float %6217, %6213
  %6219 = fmul fast float %5981, %6020
  %6220 = fmul fast float %6219, %5987
  %6221 = fmul fast float %6220, %6214
  %6222 = fmul fast float %5982, %6020
  %6223 = fmul fast float %6222, %5987
  %6224 = fmul fast float %6223, %6215
  %6225 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6226 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6227 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6225, %dx.types.Handle %6226, float %6174, float %5984, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6228 = extractvalue %dx.types.ResRet.f32 %6227, 0
  %6229 = extractvalue %dx.types.ResRet.f32 %6227, 1
  %6230 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %6231 = extractvalue %dx.types.CBufRet.f32 %6230, 1
  %6232 = extractvalue %dx.types.CBufRet.f32 %6230, 2
  %6233 = fmul fast float %6228, %6169
  %6234 = fmul fast float %6228, %6170
  %6235 = fmul fast float %6228, %6171
  %6236 = call float @dx.op.dot3.f32(i32 55, float %6169, float %6170, float %6171, float 0x3FD51EB860000000, float 0x3FD51EB860000000, float 0x3FD51EB860000000)  ; Dot3(ax,ay,az,bx,by,bz)
  %6237 = fmul fast float %6236, 5.000000e+01
  %6238 = call float @dx.op.unary.f32(i32 7, float %6237)  ; Saturate(value)
  %6239 = fmul fast float %6238, %6229
  %6240 = fadd fast float %6231, %6233
  %6241 = fadd fast float %6240, %6239
  %6242 = fadd fast float %6231, %6234
  %6243 = fadd fast float %6242, %6239
  %6244 = fadd fast float %6231, %6235
  %6245 = fadd fast float %6244, %6239
  %6246 = call float @dx.op.unary.f32(i32 7, float %6241)  ; Saturate(value)
  %6247 = call float @dx.op.unary.f32(i32 7, float %6243)  ; Saturate(value)
  %6248 = call float @dx.op.unary.f32(i32 7, float %6245)  ; Saturate(value)
  %6249 = fadd fast float %6228, %6229
  %6250 = fdiv fast float 1.000000e+00, %6249
  %6251 = fadd fast float %6250, -1.000000e+00
  %6252 = fmul fast float %6251, %6169
  %6253 = fmul fast float %6251, %6170
  %6254 = fmul fast float %6251, %6171
  %6255 = fadd fast float %6252, 1.000000e+00
  %6256 = fadd fast float %6253, 1.000000e+00
  %6257 = fadd fast float %6254, 1.000000e+00
  %6258 = fmul fast float %5987, %6172
  %6259 = fmul fast float %6258, %6210
  %6260 = fmul fast float %6259, %6232
  %6261 = fmul fast float %6260, %6246
  %6262 = fmul fast float %6261, %6255
  %6263 = fmul fast float %6258, %6211
  %6264 = fmul fast float %6263, %6232
  %6265 = fmul fast float %6264, %6247
  %6266 = fmul fast float %6265, %6256
  %6267 = fmul fast float %6258, %6212
  %6268 = fmul fast float %6267, %6232
  %6269 = fmul fast float %6268, %6248
  %6270 = fmul fast float %6269, %6257
  br label %6271

; <label>:6271                                    ; preds = %6209, %6012
  %6272 = phi float [ %6218, %6209 ], [ 0.000000e+00, %6012 ]
  %6273 = phi float [ %6221, %6209 ], [ 0.000000e+00, %6012 ]
  %6274 = phi float [ %6224, %6209 ], [ 0.000000e+00, %6012 ]
  %6275 = phi float [ %6262, %6209 ], [ 0.000000e+00, %6012 ]
  %6276 = phi float [ %6266, %6209 ], [ 0.000000e+00, %6012 ]
  %6277 = phi float [ %6270, %6209 ], [ 0.000000e+00, %6012 ]
  br i1 %6014, label %6278, label %8674

; <label>:6278                                    ; preds = %6271
  %6279 = and i32 %777, 31
  %6280 = and i32 %778, 31
  %6281 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %30, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6282 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6281, i32 0, i32 %6279, i32 %6280, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6283 = extractvalue %dx.types.ResRet.f32 %6282, 0
  %6284 = fmul fast float %6283, 0x401921FB60000000
  %6285 = call float @dx.op.unary.f32(i32 13, float %6284)  ; Sin(value)
  %6286 = call float @dx.op.unary.f32(i32 12, float %6284)  ; Cos(value)
  %6287 = fmul fast float %5988, 1.250000e+02
  %6288 = fadd fast float %6287, -2.500000e-01
  %6289 = call float @dx.op.unary.f32(i32 7, float %6288)  ; Saturate(value)
  %6290 = fsub fast float 1.000000e+00, %5986
  %6291 = fptrunc float %5986 to half
  %6292 = fptrunc float %5988 to half
  %6293 = fptrunc float %5980 to half
  %6294 = fptrunc float %5981 to half
  %6295 = fptrunc float %5982 to half
  %6296 = fsub fast half %6293, %6292
  %6297 = fsub fast half %6294, %6292
  %6298 = fsub fast half %6295, %6292
  %6299 = fmul fast half %6296, %6291
  %6300 = fmul fast half %6297, %6291
  %6301 = fmul fast half %6298, %6291
  %6302 = fadd fast half %6299, %6292
  %6303 = fadd fast half %6300, %6292
  %6304 = fadd fast half %6301, %6292
  %6305 = fpext half %6302 to float
  %6306 = fpext half %6303 to float
  %6307 = fpext half %6304 to float
  %6308 = fcmp fast oeq float %5887, 0.000000e+00
  br i1 %6308, label %6435, label %6309

; <label>:6309                                    ; preds = %6278
  %6310 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6311 = extractvalue %dx.types.CBufRet.f32 %6310, 3
  %6312 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6313 = extractvalue %dx.types.CBufRet.f32 %6312, 3
  %6314 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6315 = extractvalue %dx.types.CBufRet.f32 %6314, 3
  %6316 = fsub fast float %6311, %485
  %6317 = fsub fast float %6313, %486
  %6318 = fsub fast float %6315, %487
  %6319 = call float @dx.op.dot3.f32(i32 55, float %6316, float %6317, float %6318, float %6316, float %6317, float %6318)  ; Dot3(ax,ay,az,bx,by,bz)
  %6320 = call float @dx.op.unary.f32(i32 25, float %6319)  ; Rsqrt(value)
  %6321 = fmul fast float %6320, %6316
  %6322 = fmul fast float %6320, %6317
  %6323 = fmul fast float %6318, %6320
  %6324 = call float @dx.op.dot3.f32(i32 55, float %6321, float %6322, float %6323, float %5951, float %5954, float %5957)  ; Dot3(ax,ay,az,bx,by,bz)
  %6325 = call float @dx.op.binary.f32(i32 35, float %6324, float 0.000000e+00)  ; FMax(a,b)
  %6326 = call float @dx.op.binary.f32(i32 36, float %6325, float 1.000000e+00)  ; FMin(a,b)
  %6327 = call float @dx.op.binary.f32(i32 35, float %5986, float %5988)  ; FMax(a,b)
  %6328 = fmul fast float %6327, 1.000000e+01
  %6329 = fadd fast float %6328, 1.000000e+00
  %6330 = fdiv fast float 1.000000e+00, %1135
  %6331 = fmul fast float %6330, %6330
  %6332 = fmul fast float %6326, %6326
  %6333 = fsub fast float 1.000000e+00, %6332
  %6334 = fmul fast float %6331, %6333
  %6335 = fsub fast float 1.000000e+00, %6334
  %6336 = call float @dx.op.unary.f32(i32 6, float %6335)  ; FAbs(value)
  %6337 = call float @dx.op.unary.f32(i32 24, float %6336)  ; Sqrt(value)
  %6338 = fmul fast float %1135, 2.000000e+00
  %6339 = fmul fast float %6338, %5887
  %6340 = fmul fast float %6339, %6337
  %6341 = fcmp fast ogt float %6329, %1135
  %6342 = select i1 %6341, float 0x400921FB60000000, float 0.000000e+00
  %6343 = fmul fast float %6340, 0x401921FB60000000
  %6344 = fmul fast float %6340, 0x3F85A18C40000000
  %6345 = fmul fast float %6340, 0x3F871A1340000000
  %6346 = fmul fast float %6340, 0x3F8C6AE8A0000000
  %6347 = fadd fast float %6344, %6342
  %6348 = fadd fast float %6345, %6342
  %6349 = fadd fast float %6346, %6342
  %6350 = call float @dx.op.unary.f32(i32 12, float %6347)  ; Cos(value)
  %6351 = call float @dx.op.unary.f32(i32 12, float %6348)  ; Cos(value)
  %6352 = call float @dx.op.unary.f32(i32 12, float %6349)  ; Cos(value)
  %6353 = fmul fast float %6350, 0x3FEB1741E0000000
  %6354 = fmul fast float %6340, 0xBE650FC560000000
  %6355 = fmul fast float %6354, %6343
  %6356 = fmul fast float %6340, 0xBE76A40C40000000
  %6357 = fmul fast float %6356, %6343
  %6358 = fmul fast float %6340, 0xBE7016D420000000
  %6359 = fmul fast float %6358, %6343
  %6360 = call float @dx.op.unary.f32(i32 21, float %6355)  ; Exp(value)
  %6361 = call float @dx.op.unary.f32(i32 21, float %6357)  ; Exp(value)
  %6362 = call float @dx.op.unary.f32(i32 21, float %6359)  ; Exp(value)
  %6363 = fmul fast float %6353, %6360
  %6364 = fmul fast float %6340, 0x3F8CD2AD00000000
  %6365 = fadd fast float %6364, %6342
  %6366 = call float @dx.op.unary.f32(i32 12, float %6365)  ; Cos(value)
  %6367 = fmul fast float %6366, 0x3FC3B1AF40000000
  %6368 = fmul fast float %6340, 0xBE66097040000000
  %6369 = fmul fast float %6368, %6343
  %6370 = call float @dx.op.unary.f32(i32 21, float %6369)  ; Exp(value)
  %6371 = fmul fast float %6367, %6370
  %6372 = fadd fast float %6371, %6363
  %6373 = fmul fast float %6372, 0x3FC5555820000000
  %6374 = fmul fast float %6351, 0x3FC55661C0000000
  %6375 = fmul fast float %6374, %6361
  %6376 = fmul fast float %6352, 0x3FC55B7600000000
  %6377 = fmul fast float %6376, %6362
  %6378 = fsub fast float 0x3FE5555600000000, %6373
  %6379 = fsub fast float 0x3FE5555600000000, %6375
  %6380 = fsub fast float 0x3FE5555600000000, %6377
  %6381 = fsub fast float %6378, %6373
  %6382 = fsub fast float %6379, %6375
  %6383 = fsub fast float %6380, %6377
  %6384 = fmul fast float %6342, 2.000000e+00
  %6385 = fmul fast float %6340, 0x402921FB60000000
  %6386 = fmul fast float %6340, 0x3F95A18C40000000
  %6387 = fmul fast float %6340, 0x3F971A1340000000
  %6388 = fmul fast float %6340, 0x3F9C6AE8A0000000
  %6389 = fadd fast float %6386, %6384
  %6390 = fadd fast float %6387, %6384
  %6391 = fadd fast float %6388, %6384
  %6392 = call float @dx.op.unary.f32(i32 12, float %6389)  ; Cos(value)
  %6393 = call float @dx.op.unary.f32(i32 12, float %6390)  ; Cos(value)
  %6394 = call float @dx.op.unary.f32(i32 12, float %6391)  ; Cos(value)
  %6395 = fmul fast float %6392, 0x3FEB1741E0000000
  %6396 = fmul fast float %6340, 0xBE750FC560000000
  %6397 = fmul fast float %6396, %6385
  %6398 = fmul fast float %6340, 0xBE86A40C40000000
  %6399 = fmul fast float %6398, %6385
  %6400 = fmul fast float %6340, 0xBE8016D420000000
  %6401 = fmul fast float %6400, %6385
  %6402 = call float @dx.op.unary.f32(i32 21, float %6397)  ; Exp(value)
  %6403 = call float @dx.op.unary.f32(i32 21, float %6399)  ; Exp(value)
  %6404 = call float @dx.op.unary.f32(i32 21, float %6401)  ; Exp(value)
  %6405 = fmul fast float %6395, %6402
  %6406 = fmul fast float %6340, 0x3F9CD2AD00000000
  %6407 = fadd fast float %6406, %6384
  %6408 = call float @dx.op.unary.f32(i32 12, float %6407)  ; Cos(value)
  %6409 = fmul fast float %6408, 0x3FC3B1AF40000000
  %6410 = fmul fast float %6340, 0xBE76097040000000
  %6411 = fmul fast float %6410, %6385
  %6412 = call float @dx.op.unary.f32(i32 21, float %6411)  ; Exp(value)
  %6413 = fmul fast float %6409, %6412
  %6414 = fadd fast float %6413, %6405
  %6415 = fmul fast float %6414, 0x3FB55554C0000000
  %6416 = fmul fast float %6393, 0x3FB5565E60000000
  %6417 = fmul fast float %6416, %6403
  %6418 = fmul fast float %6394, 0x3FB55B72A0000000
  %6419 = fmul fast float %6418, %6404
  %6420 = fsub fast float %6381, %6415
  %6421 = fsub fast float %6382, %6417
  %6422 = fsub fast float %6383, %6419
  %6423 = fsub fast float %6420, %6415
  %6424 = fsub fast float %6421, %6417
  %6425 = fsub fast float %6422, %6419
  %6426 = fmul fast float %6423, 0x4002F72420000000
  %6427 = call float @dx.op.tertiary.f32(i32 46, float %6424, float 0xBFECCD21C0000000, float %6426)  ; FMad(a,b,c)
  %6428 = call float @dx.op.tertiary.f32(i32 46, float %6425, float 0xBFDE1EDD40000000, float %6427)  ; FMad(a,b,c)
  %6429 = fmul fast float %6423, 0xBFE071BF00000000
  %6430 = call float @dx.op.tertiary.f32(i32 46, float %6424, float 0x3FF6CE0B20000000, float %6429)  ; FMad(a,b,c)
  %6431 = call float @dx.op.tertiary.f32(i32 46, float %6425, float 0x3FB6AD4540000000, float %6430)  ; FMad(a,b,c)
  %6432 = fmul fast float %6423, 0x3F75B390C0000000
  %6433 = call float @dx.op.tertiary.f32(i32 46, float %6424, float 0xBF8E185C20000000, float %6432)  ; FMad(a,b,c)
  %6434 = call float @dx.op.tertiary.f32(i32 46, float %6425, float 0x3FF0267D40000000, float %6433)  ; FMad(a,b,c)
  br label %6435

; <label>:6435                                    ; preds = %6309, %6278
  %6436 = phi float [ %6428, %6309 ], [ 1.000000e+00, %6278 ]
  %6437 = phi float [ %6431, %6309 ], [ 1.000000e+00, %6278 ]
  %6438 = phi float [ %6434, %6309 ], [ 1.000000e+00, %6278 ]
  %6439 = fmul fast float %6436, %6305
  %6440 = fmul fast float %6437, %6306
  %6441 = fmul fast float %6438, %6307
  %6442 = fmul fast float %5963, 7.000000e+00
  %6443 = fptoui float %6442 to i32
  %6444 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %16, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %6445 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6444, i32 %6443, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6446 = extractvalue %dx.types.ResRet.f32 %6445, 0
  %6447 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6444, i32 %6443, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6448 = extractvalue %dx.types.ResRet.f32 %6447, 0
  %6449 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6444, i32 %6443, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6450 = extractvalue %dx.types.ResRet.f32 %6449, 0
  %6451 = extractvalue %dx.types.ResRet.f32 %6449, 1
  %6452 = extractvalue %dx.types.ResRet.f32 %6449, 2
  %6453 = call float @dx.op.binary.f32(i32 36, float %5979, float %6289)  ; FMin(a,b)
  %6454 = call float @dx.op.dot3.f32(i32 55, float %5951, float %5954, float %5957, float %4645, float %4646, float %4647)  ; Dot3(ax,ay,az,bx,by,bz)
  %6455 = call float @dx.op.unary.f32(i32 7, float %6454)  ; Saturate(value)
  %6456 = fmul fast float %5980, 0x3FD45F3060000000
  %6457 = fmul fast float %6456, %6290
  %6458 = fmul fast float %5981, 0x3FD45F3060000000
  %6459 = fmul fast float %6458, %6290
  %6460 = fmul fast float %5982, 0x3FD45F3060000000
  %6461 = fmul fast float %6460, %6290
  %6462 = fmul fast float %5984, %5984
  %6463 = fmul fast float %6453, 0x3FD45F3060000000
  %6464 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6465 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6466 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6464, %dx.types.Handle %6465, float %6455, float %5984, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6467 = extractvalue %dx.types.ResRet.f32 %6466, 0
  %6468 = extractvalue %dx.types.ResRet.f32 %6466, 1
  %6469 = fadd fast float %6467, %6468
  %6470 = fdiv fast float 1.000000e+00, %6469
  %6471 = fadd fast float %6470, -1.000000e+00
  %6472 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6473 = extractvalue %dx.types.CBufRet.i32 %6472, 3
  %6474 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %58, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %6475 = extractvalue %dx.types.CBufRet.i32 %6474, 2
  %6476 = and i32 %6473, 255
  %6477 = and i32 %6476, %6475
  %6478 = icmp eq i32 %6477, 0
  br i1 %6478, label %7248, label %6479

; <label>:6479                                    ; preds = %6435
  %6480 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %6481 = extractvalue %dx.types.CBufRet.f32 %6480, 3
  %6482 = call float @dx.op.binary.f32(i32 35, float %6481, float %6462)  ; FMax(a,b)
  %6483 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6484 = extractvalue %dx.types.CBufRet.i32 %6483, 0
  %6485 = icmp eq i32 %6484, 0
  %6486 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6487 = extractvalue %dx.types.CBufRet.f32 %6486, 0
  %6488 = extractvalue %dx.types.CBufRet.f32 %6486, 1
  %6489 = extractvalue %dx.types.CBufRet.f32 %6486, 2
  %6490 = call float @dx.op.dot3.f32(i32 55, float %5951, float %5954, float %5957, float %6487, float %6488, float %6489)  ; Dot3(ax,ay,az,bx,by,bz)
  br i1 %6485, label %6493, label %6491

; <label>:6491                                    ; preds = %6479
  %6492 = fcmp fast ogt float %5992, 0.000000e+00
  br i1 %6492, label %6496, label %6493

; <label>:6493                                    ; preds = %6491, %6479
  %6494 = phi float [ %5992, %6491 ], [ 0.000000e+00, %6479 ]
  %6495 = fcmp fast ogt float %6490, 0.000000e+00
  br i1 %6495, label %6496, label %6603, !dx.controlflow.hints !97

; <label>:6496                                    ; preds = %6493, %6491
  %6497 = phi float [ %6494, %6493 ], [ %5992, %6491 ]
  %6498 = fcmp fast ole float %6490, 0.000000e+00
  %6499 = fcmp fast oeq float %6497, 0.000000e+00
  %6500 = and i1 %6498, %6499
  br i1 %6500, label %6570, label %6501

; <label>:6501                                    ; preds = %6496
  %6502 = call float @dx.op.dot3.f32(i32 55, float %6487, float %6488, float %6489, float %4645, float %4646, float %4647)  ; Dot3(ax,ay,az,bx,by,bz)
  %6503 = fmul fast float %6502, 2.000000e+00
  %6504 = fadd fast float %6503, 2.000000e+00
  %6505 = call float @dx.op.unary.f32(i32 25, float %6504)  ; Rsqrt(value)
  %6506 = call float @dx.op.unary.f32(i32 7, float %6490)  ; Saturate(value)
  %6507 = fadd fast float %6506, %6454
  %6508 = fmul fast float %6507, %6505
  %6509 = fmul fast float %6505, 5.000000e-01
  %6510 = fmul fast float %6509, %6504
  %6511 = call float @dx.op.binary.f32(i32 35, float %6454, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %6512 = call float @dx.op.unary.f32(i32 7, float %6511)  ; Saturate(value)
  %6513 = fsub fast float 1.000000e+00, %6510
  %6514 = call float @dx.op.unary.f32(i32 7, float %6513)  ; Saturate(value)
  %6515 = fmul fast float %6482, %6482
  %6516 = fadd fast float %6512, %6490
  %6517 = fmul fast float %6490, 2.000000e+00
  %6518 = fmul fast float %6517, %6512
  %6519 = fsub fast float %6516, %6518
  %6520 = fmul fast float %6519, %6482
  %6521 = fadd fast float %6520, %6518
  %6522 = fadd fast float %6515, -1.000000e+00
  %6523 = fmul fast float %6508, %6508
  %6524 = fmul fast float %6523, %6522
  %6525 = fadd fast float %6524, 1.000000e+00
  %6526 = fmul fast float %6525, %6525
  %6527 = fmul fast float %6526, 2.000000e+00
  %6528 = fmul fast float %6527, %6521
  %6529 = fdiv fast float 1.000000e+00, %6528
  %6530 = fmul fast float %6490, %6515
  %6531 = fmul fast float %6530, %6529
  %6532 = fcmp fast ogt float %6512, 0.000000e+00
  %6533 = select i1 %6532, float %6531, float 0.000000e+00
  %6534 = fmul float %6514, %6514
  %6535 = fmul float %6534, %6534
  %6536 = fmul fast float %6535, %6514
  %6537 = fmul fast float %6536, %6533
  %6538 = select i1 %6498, float 0.000000e+00, float %6533
  %6539 = select i1 %6498, float 0.000000e+00, float %6537
  %6540 = fmul fast float %6502, 5.000000e-01
  %6541 = fadd fast float %6540, 5.000000e-01
  %6542 = fmul fast float %6502, 0x3FC99999A0000000
  %6543 = fsub fast float 0x3FE6666660000000, %6542
  %6544 = fmul fast float %6541, %6543
  %6545 = fdiv fast float 5.000000e-01, %6508
  %6546 = fadd fast float %6545, 1.000000e+00
  %6547 = fmul fast float %6544, %6546
  %6548 = fsub fast float 1.000000e+00, %6490
  %6549 = call float @dx.op.unary.f32(i32 7, float %6548)  ; Saturate(value)
  %6550 = fmul float %6549, %6549
  %6551 = fmul float %6550, %6550
  %6552 = fmul fast float %6551, %6549
  %6553 = fsub fast float 1.000000e+00, %6552
  %6554 = fmul fast float %6553, 0x3FF0CCCCC0000000
  %6555 = fsub fast float 1.000000e+00, %6512
  %6556 = call float @dx.op.unary.f32(i32 7, float %6555)  ; Saturate(value)
  %6557 = fmul float %6556, %6556
  %6558 = fmul float %6557, %6557
  %6559 = fmul fast float %6558, %6556
  %6560 = fsub fast float 1.000000e+00, %6559
  %6561 = fmul fast float %6554, %6560
  %6562 = fsub fast float %6547, %6561
  %6563 = fmul fast float %6562, %6482
  %6564 = fadd fast float %6563, %6561
  %6565 = fmul fast float %6564, %6490
  %6566 = call float @dx.op.unary.f32(i32 7, float %6565)  ; Saturate(value)
  %6567 = fmul fast float %6482, 0x3FF23D70A0000000
  %6568 = fmul fast float %6567, %6490
  %6569 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %6568)  ; FMax(a,b)
  br label %6570

; <label>:6570                                    ; preds = %6501, %6496
  %6571 = phi float [ %6566, %6501 ], [ 0.000000e+00, %6496 ]
  %6572 = phi float [ %6569, %6501 ], [ 0.000000e+00, %6496 ]
  %6573 = phi float [ %6538, %6501 ], [ 0.000000e+00, %6496 ]
  %6574 = phi float [ %6539, %6501 ], [ 0.000000e+00, %6496 ]
  %6575 = fsub fast float -0.000000e+00, %6487
  %6576 = fsub fast float -0.000000e+00, %6488
  %6577 = fsub fast float -0.000000e+00, %6489
  %6578 = call float @dx.op.dot3.f32(i32 55, float %4645, float %4646, float %4647, float %6575, float %6576, float %6577)  ; Dot3(ax,ay,az,bx,by,bz)
  %6579 = call float @dx.op.unary.f32(i32 7, float %6578)  ; Saturate(value)
  %6580 = call float @dx.op.unary.f32(i32 23, float %6579)  ; Log(value)
  %6581 = fmul fast float %6580, 6.000000e+00
  %6582 = call float @dx.op.unary.f32(i32 21, float %6581)  ; Exp(value)
  %6583 = fmul fast float %6571, %6446
  %6584 = fsub fast float 1.000000e+00, %6583
  %6585 = fmul fast float %6446, %6446
  %6586 = fsub fast float 1.000000e+00, %6585
  %6587 = fmul fast float %6586, 2.500000e-01
  %6588 = fmul fast float %6584, %6584
  %6589 = fdiv fast float %6587, %6588
  %6590 = fmul fast float %6582, %6448
  %6591 = fsub fast float 1.000000e+00, %6590
  %6592 = fmul fast float %6448, %6448
  %6593 = fsub fast float 1.000000e+00, %6592
  %6594 = fmul fast float %6593, 2.500000e-01
  %6595 = fmul fast float %6591, %6591
  %6596 = fdiv fast float %6594, %6595
  %6597 = fsub fast float %6589, %6571
  %6598 = fmul fast float %6597, %6497
  %6599 = fmul fast float %6572, %6497
  %6600 = fadd fast float %6598, %6571
  %6601 = fsub fast float %6572, %6599
  %6602 = fmul fast float %6596, %6497
  br label %6603

; <label>:6603                                    ; preds = %6570, %6493
  %6604 = phi float [ %6600, %6570 ], [ 0.000000e+00, %6493 ]
  %6605 = phi float [ %6601, %6570 ], [ 0.000000e+00, %6493 ]
  %6606 = phi float [ %6602, %6570 ], [ 0.000000e+00, %6493 ]
  %6607 = phi float [ %6573, %6570 ], [ 0.000000e+00, %6493 ]
  %6608 = phi float [ %6574, %6570 ], [ 0.000000e+00, %6493 ]
  %6609 = fcmp fast ogt float %6604, 0.000000e+00
  br i1 %6609, label %6610, label %7248

; <label>:6610                                    ; preds = %6603
  %6611 = and i32 %778, 15
  %6612 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %29, %dx.types.ResourceProperties { i32 7, i32 521 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<2xF32>
  %6613 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6612, i32 0, i32 %779, i32 %6611, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6614 = extractvalue %dx.types.ResRet.f32 %6613, 1
  %6615 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %6616 = extractvalue %dx.types.CBufRet.f32 %6615, 0
  %6617 = extractvalue %dx.types.CBufRet.f32 %6615, 1
  %6618 = extractvalue %dx.types.CBufRet.f32 %6615, 2
  %6619 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %6620 = extractvalue %dx.types.CBufRet.f32 %6619, 0
  %6621 = extractvalue %dx.types.CBufRet.f32 %6619, 1
  %6622 = extractvalue %dx.types.CBufRet.f32 %6619, 2
  %6623 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %6624 = extractvalue %dx.types.CBufRet.f32 %6623, 0
  %6625 = extractvalue %dx.types.CBufRet.f32 %6623, 1
  %6626 = extractvalue %dx.types.CBufRet.f32 %6623, 2
  %6627 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %6628 = extractvalue %dx.types.CBufRet.f32 %6627, 0
  %6629 = extractvalue %dx.types.CBufRet.f32 %6627, 1
  %6630 = extractvalue %dx.types.CBufRet.f32 %6627, 2
  %6631 = fmul fast float %6616, %485
  %6632 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6620, float %6631)  ; FMad(a,b,c)
  %6633 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6624, float %6632)  ; FMad(a,b,c)
  %6634 = fadd fast float %6633, %6628
  %6635 = fmul fast float %6617, %485
  %6636 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6621, float %6635)  ; FMad(a,b,c)
  %6637 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6625, float %6636)  ; FMad(a,b,c)
  %6638 = fadd fast float %6637, %6629
  %6639 = fmul fast float %6618, %485
  %6640 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6622, float %6639)  ; FMad(a,b,c)
  %6641 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6626, float %6640)  ; FMad(a,b,c)
  %6642 = fadd fast float %6641, %6630
  %6643 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6644 = extractvalue %dx.types.CBufRet.f32 %6643, 3
  %6645 = call float @dx.op.unary.f32(i32 12, float %6644)  ; Cos(value)
  %6646 = call float @dx.op.dot3.f32(i32 55, float %6487, float %6488, float %6489, float %5951, float %5954, float %5957)  ; Dot3(ax,ay,az,bx,by,bz)
  %6647 = fcmp fast olt float %6646, %6645
  br i1 %6647, label %6648, label %6682

; <label>:6648                                    ; preds = %6610
  %6649 = fmul fast float %6488, %5957
  %6650 = fmul fast float %6489, %5954
  %6651 = fsub fast float %6649, %6650
  %6652 = fmul fast float %6489, %5951
  %6653 = fmul fast float %6487, %5957
  %6654 = fsub fast float %6652, %6653
  %6655 = fmul fast float %6487, %5954
  %6656 = fmul fast float %6488, %5951
  %6657 = fsub fast float %6655, %6656
  %6658 = call float @dx.op.dot3.f32(i32 55, float %6651, float %6654, float %6657, float %6651, float %6654, float %6657)  ; Dot3(ax,ay,az,bx,by,bz)
  %6659 = call float @dx.op.unary.f32(i32 25, float %6658)  ; Rsqrt(value)
  %6660 = fmul fast float %6651, %6659
  %6661 = fmul fast float %6654, %6659
  %6662 = fmul fast float %6657, %6659
  %6663 = fmul fast float %6661, %6489
  %6664 = fmul fast float %6662, %6488
  %6665 = fsub fast float %6663, %6664
  %6666 = fmul fast float %6662, %6487
  %6667 = fmul fast float %6660, %6489
  %6668 = fsub fast float %6666, %6667
  %6669 = fmul fast float %6660, %6488
  %6670 = fmul fast float %6661, %6487
  %6671 = fsub fast float %6669, %6670
  %6672 = fmul fast float %6487, %6645
  %6673 = fmul fast float %6488, %6645
  %6674 = fmul fast float %6489, %6645
  %6675 = call float @dx.op.unary.f32(i32 13, float %6644)  ; Sin(value)
  %6676 = fmul fast float %6675, %6665
  %6677 = fmul fast float %6675, %6668
  %6678 = fmul fast float %6675, %6671
  %6679 = fadd fast float %6676, %6672
  %6680 = fadd fast float %6677, %6673
  %6681 = fadd fast float %6678, %6674
  br label %6682

; <label>:6682                                    ; preds = %6648, %6610
  %6683 = phi float [ %6679, %6648 ], [ %5951, %6610 ]
  %6684 = phi float [ %6680, %6648 ], [ %5954, %6610 ]
  %6685 = phi float [ %6681, %6648 ], [ %5957, %6610 ]
  %6686 = call float @dx.op.dot3.f32(i32 55, float %6616, float %6620, float %6624, float %6616, float %6620, float %6624)  ; Dot3(ax,ay,az,bx,by,bz)
  %6687 = call float @dx.op.dot3.f32(i32 55, float %6617, float %6621, float %6625, float %6617, float %6621, float %6625)  ; Dot3(ax,ay,az,bx,by,bz)
  %6688 = call float @dx.op.dot3.f32(i32 55, float %6618, float %6622, float %6626, float %6618, float %6622, float %6626)  ; Dot3(ax,ay,az,bx,by,bz)
  %6689 = fmul fast float %6616, %6683
  %6690 = call float @dx.op.tertiary.f32(i32 46, float %6684, float %6620, float %6689)  ; FMad(a,b,c)
  %6691 = call float @dx.op.tertiary.f32(i32 46, float %6685, float %6624, float %6690)  ; FMad(a,b,c)
  %6692 = fmul fast float %6617, %6683
  %6693 = call float @dx.op.tertiary.f32(i32 46, float %6684, float %6621, float %6692)  ; FMad(a,b,c)
  %6694 = call float @dx.op.tertiary.f32(i32 46, float %6685, float %6625, float %6693)  ; FMad(a,b,c)
  %6695 = fmul fast float %6618, %6683
  %6696 = call float @dx.op.tertiary.f32(i32 46, float %6684, float %6622, float %6695)  ; FMad(a,b,c)
  %6697 = call float @dx.op.tertiary.f32(i32 46, float %6685, float %6626, float %6696)  ; FMad(a,b,c)
  %6698 = fdiv fast float %6691, %6686
  %6699 = fdiv fast float %6694, %6687
  %6700 = fdiv fast float %6697, %6688
  %6701 = call float @dx.op.dot3.f32(i32 55, float %6683, float %6684, float %6685, float %6683, float %6684, float %6685)  ; Dot3(ax,ay,az,bx,by,bz)
  %6702 = call float @dx.op.unary.f32(i32 25, float %6701)  ; Rsqrt(value)
  %6703 = fmul fast float %6702, %6683
  %6704 = fmul fast float %6702, %6684
  %6705 = fmul fast float %6702, %6685
  %6706 = call float @dx.op.dot3.f32(i32 55, float %6703, float %6704, float %6705, float %6487, float %6488, float %6489)  ; Dot3(ax,ay,az,bx,by,bz)
  %6707 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6708 = extractvalue %dx.types.CBufRet.i32 %6707, 0
  %6709 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6710 = extractvalue %dx.types.CBufRet.f32 %6709, 3
  %6711 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %6712 = extractvalue %dx.types.CBufRet.f32 %6711, 2
  %6713 = fmul fast float %6712, %6614
  %6714 = fsub fast float 5.000000e-01, %6713
  %6715 = fadd fast float %6638, -5.000000e-01
  %6716 = call float @dx.op.unary.f32(i32 6, float %6715)  ; FAbs(value)
  %6717 = fadd fast float %6634, -5.000000e-01
  %6718 = call float @dx.op.unary.f32(i32 6, float %6717)  ; FAbs(value)
  %6719 = call float @dx.op.binary.f32(i32 35, float %6718, float %6716)  ; FMax(a,b)
  %6720 = fcmp fast olt float %6719, %6714
  %6721 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %6722 = extractvalue %dx.types.CBufRet.f32 %6721, 2
  %6723 = fmul fast float %6722, %6634
  %6724 = fmul fast float %6722, %6638
  %6725 = extractvalue %dx.types.CBufRet.f32 %6721, 0
  %6726 = extractvalue %dx.types.CBufRet.f32 %6721, 1
  %6727 = fadd fast float %6723, %6725
  %6728 = fadd fast float %6724, %6726
  br i1 %6720, label %6729, label %6738

; <label>:6729                                    ; preds = %6682
  %6730 = extractvalue %dx.types.CBufRet.f32 %6643, 2
  %6731 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6732 = extractvalue %dx.types.CBufRet.f32 %6731, 0
  %6733 = fmul fast float %6732, %6730
  %6734 = fadd fast float %6733, %6642
  %6735 = extractvalue %dx.types.CBufRet.f32 %6731, 1
  %6736 = fmul fast float %6735, %6710
  %6737 = fadd fast float %6730, %6642
  br label %6817

; <label>:6738                                    ; preds = %6682
  %6739 = fadd fast float %6728, -5.000000e-01
  %6740 = call float @dx.op.unary.f32(i32 6, float %6739)  ; FAbs(value)
  %6741 = fadd fast float %6727, -5.000000e-01
  %6742 = call float @dx.op.unary.f32(i32 6, float %6741)  ; FAbs(value)
  %6743 = call float @dx.op.binary.f32(i32 35, float %6742, float %6740)  ; FMax(a,b)
  %6744 = fcmp fast olt float %6743, %6714
  %6745 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %6746 = extractvalue %dx.types.CBufRet.f32 %6745, 2
  %6747 = fmul fast float %6746, %6634
  %6748 = fmul fast float %6746, %6638
  %6749 = extractvalue %dx.types.CBufRet.f32 %6745, 0
  %6750 = extractvalue %dx.types.CBufRet.f32 %6745, 1
  %6751 = fadd fast float %6747, %6749
  %6752 = fadd fast float %6748, %6750
  br i1 %6744, label %6753, label %6769

; <label>:6753                                    ; preds = %6738
  %6754 = extractvalue %dx.types.CBufRet.f32 %6643, 2
  %6755 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6756 = extractvalue %dx.types.CBufRet.f32 %6755, 2
  %6757 = fmul fast float %6756, %6754
  %6758 = fadd fast float %6757, %6642
  %6759 = extractvalue %dx.types.CBufRet.f32 %6755, 3
  %6760 = fmul fast float %6759, %6710
  %6761 = extractvalue %dx.types.CBufRet.f32 %6755, 0
  %6762 = fmul fast float %6761, %6754
  %6763 = add nsw i32 %6708, 1
  %6764 = extractvalue %dx.types.CBufRet.f32 %6755, 1
  %6765 = fmul fast float %6764, %6710
  %6766 = fmul fast float %6761, 2.000000e+00
  %6767 = fdiv fast float %6698, %6766
  %6768 = fdiv fast float %6699, %6766
  br label %6817

; <label>:6769                                    ; preds = %6738
  %6770 = fadd fast float %6752, -5.000000e-01
  %6771 = call float @dx.op.unary.f32(i32 6, float %6770)  ; FAbs(value)
  %6772 = fadd fast float %6751, -5.000000e-01
  %6773 = call float @dx.op.unary.f32(i32 6, float %6772)  ; FAbs(value)
  %6774 = call float @dx.op.binary.f32(i32 35, float %6773, float %6771)  ; FMax(a,b)
  %6775 = fcmp fast olt float %6774, %6714
  %6776 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %6777 = extractvalue %dx.types.CBufRet.f32 %6776, 2
  %6778 = fmul fast float %6777, %6634
  %6779 = fmul fast float %6777, %6638
  %6780 = extractvalue %dx.types.CBufRet.f32 %6776, 0
  %6781 = extractvalue %dx.types.CBufRet.f32 %6776, 1
  %6782 = fadd fast float %6778, %6780
  %6783 = fadd fast float %6779, %6781
  br i1 %6775, label %6784, label %6800

; <label>:6784                                    ; preds = %6769
  %6785 = extractvalue %dx.types.CBufRet.f32 %6643, 2
  %6786 = extractvalue %dx.types.CBufRet.f32 %6711, 0
  %6787 = fmul fast float %6786, %6785
  %6788 = fadd fast float %6787, %6642
  %6789 = extractvalue %dx.types.CBufRet.f32 %6711, 1
  %6790 = fmul fast float %6789, %6710
  %6791 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6792 = extractvalue %dx.types.CBufRet.f32 %6791, 2
  %6793 = fmul fast float %6792, %6785
  %6794 = add nsw i32 %6708, 2
  %6795 = extractvalue %dx.types.CBufRet.f32 %6791, 3
  %6796 = fmul fast float %6795, %6710
  %6797 = fmul fast float %6792, 2.000000e+00
  %6798 = fdiv fast float %6698, %6797
  %6799 = fdiv fast float %6699, %6797
  br label %6817

; <label>:6800                                    ; preds = %6769
  %6801 = fadd fast float %6783, -5.000000e-01
  %6802 = call float @dx.op.unary.f32(i32 6, float %6801)  ; FAbs(value)
  %6803 = fadd fast float %6782, -5.000000e-01
  %6804 = call float @dx.op.unary.f32(i32 6, float %6803)  ; FAbs(value)
  %6805 = call float @dx.op.binary.f32(i32 35, float %6804, float %6802)  ; FMax(a,b)
  %6806 = fcmp fast olt float %6805, %6714
  br i1 %6806, label %6807, label %7033

; <label>:6807                                    ; preds = %6800
  %6808 = extractvalue %dx.types.CBufRet.f32 %6643, 2
  %6809 = extractvalue %dx.types.CBufRet.f32 %6711, 0
  %6810 = fmul fast float %6809, %6808
  %6811 = add nsw i32 %6708, 3
  %6812 = extractvalue %dx.types.CBufRet.f32 %6711, 1
  %6813 = fmul fast float %6812, %6710
  %6814 = fmul fast float %6809, 2.000000e+00
  %6815 = fdiv fast float %6698, %6814
  %6816 = fdiv fast float %6699, %6814
  br label %6817

; <label>:6817                                    ; preds = %6807, %6784, %6753, %6729
  %6818 = phi float [ %6634, %6729 ], [ %6727, %6753 ], [ %6751, %6784 ], [ %6782, %6807 ]
  %6819 = phi float [ %6638, %6729 ], [ %6728, %6753 ], [ %6752, %6784 ], [ %6783, %6807 ]
  %6820 = phi float [ %6698, %6729 ], [ %6767, %6753 ], [ %6798, %6784 ], [ %6815, %6807 ]
  %6821 = phi float [ %6699, %6729 ], [ %6768, %6753 ], [ %6799, %6784 ], [ %6816, %6807 ]
  %6822 = phi float [ %6737, %6729 ], [ %6642, %6753 ], [ %6642, %6784 ], [ %6642, %6807 ]
  %6823 = phi i32 [ %6708, %6729 ], [ %6763, %6753 ], [ %6794, %6784 ], [ %6811, %6807 ]
  %6824 = phi float [ %6710, %6729 ], [ %6765, %6753 ], [ %6796, %6784 ], [ %6813, %6807 ]
  %6825 = phi float [ %6730, %6729 ], [ %6762, %6753 ], [ %6793, %6784 ], [ %6810, %6807 ]
  %6826 = phi float [ %6727, %6729 ], [ %6751, %6753 ], [ %6782, %6784 ], [ 0.000000e+00, %6807 ]
  %6827 = phi float [ %6728, %6729 ], [ %6752, %6753 ], [ %6783, %6784 ], [ 0.000000e+00, %6807 ]
  %6828 = phi float [ %6734, %6729 ], [ %6758, %6753 ], [ %6788, %6784 ], [ 0.000000e+00, %6807 ]
  %6829 = phi float [ %6736, %6729 ], [ %6760, %6753 ], [ %6790, %6784 ], [ 0.000000e+00, %6807 ]
  %6830 = call float @dx.op.unary.f32(i32 7, float %6706)  ; Saturate(value)
  %6831 = fmul fast float %6830, %6830
  %6832 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6833 = extractvalue %dx.types.CBufRet.f32 %6832, 1
  %6834 = fmul fast float %6833, %6825
  %6835 = fsub fast float %6825, %6834
  %6836 = fmul fast float %6831, %6835
  %6837 = fadd fast float %6836, %6834
  %6838 = call float @dx.op.dot3.f32(i32 55, float %6820, float %6821, float %6700, float %6820, float %6821, float %6700)  ; Dot3(ax,ay,az,bx,by,bz)
  %6839 = fcmp fast olt float %6838, 0x3EB0C6F7A0000000
  br i1 %6839, label %6845, label %6840

; <label>:6840                                    ; preds = %6817
  %6841 = call float @dx.op.unary.f32(i32 25, float %6838)  ; Rsqrt(value)
  %6842 = fmul fast float %6841, %6820
  %6843 = fmul fast float %6841, %6821
  %6844 = fmul fast float %6841, %6700
  br label %6845

; <label>:6845                                    ; preds = %6840, %6817
  %6846 = phi float [ %6842, %6840 ], [ 0.000000e+00, %6817 ]
  %6847 = phi float [ %6843, %6840 ], [ 0.000000e+00, %6817 ]
  %6848 = phi float [ %6844, %6840 ], [ 1.000000e+00, %6817 ]
  %6849 = call float @dx.op.unary.f32(i32 6, float %6848)  ; FAbs(value)
  %6850 = fdiv fast float %6846, %6849
  %6851 = fdiv fast float %6847, %6849
  %6852 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6853 = extractvalue %dx.types.CBufRet.f32 %6852, 3
  %6854 = fcmp fast ogt float %6853, 0.000000e+00
  br i1 %6854, label %6855, label %6950, !dx.controlflow.hints !98

; <label>:6855                                    ; preds = %6845
  %6856 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6857 = extractvalue %dx.types.CBufRet.f32 %6856, 3
  %6858 = extractvalue %dx.types.CBufRet.f32 %6856, 2
  %6859 = call float @dx.op.binary.f32(i32 35, float %6858, float %6857)  ; FMax(a,b)
  %6860 = fmul fast float %6859, 3.000000e+00
  %6861 = call float @dx.op.binary.f32(i32 35, float %6824, float %6860)  ; FMax(a,b)
  %6862 = call float @dx.op.binary.f32(i32 35, float %6829, float %6860)  ; FMax(a,b)
  br label %6865

; <label>:6863                                    ; preds = %6933
  %6864 = fcmp fast oeq float %6935, 3.000000e+00
  br i1 %6864, label %7033, label %6938

; <label>:6865                                    ; preds = %6933, %6855
  %6866 = phi float [ 0.000000e+00, %6855 ], [ %6934, %6933 ]
  %6867 = phi float [ 0.000000e+00, %6855 ], [ %6935, %6933 ]
  %6868 = phi i32 [ 0, %6855 ], [ %6936, %6933 ]
  %6869 = add nuw nsw i32 %6868, 40
  %6870 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %6869)  ; CBufferLoadLegacy(handle,regIndex)
  %6871 = extractvalue %dx.types.CBufRet.f32 %6870, 0
  %6872 = extractvalue %dx.types.CBufRet.f32 %6870, 1
  %6873 = call float @dx.op.dot2.f32(i32 54, float %6871, float %6872, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %6874 = fmul fast float %6872, %6285
  %6875 = fmul fast float %6871, %6286
  %6876 = fsub fast float %6874, %6875
  %6877 = fmul fast float %6873, %6861
  %6878 = fmul fast float %6876, %6861
  %6879 = fadd fast float %6877, %6818
  %6880 = fadd fast float %6878, %6819
  %6881 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6882 = extractvalue %dx.types.CBufRet.f32 %6881, 0
  %6883 = extractvalue %dx.types.CBufRet.f32 %6881, 1
  %6884 = fmul fast float %6879, %6882
  %6885 = fmul fast float %6880, %6883
  %6886 = call float @dx.op.unary.f32(i32 27, float %6884)  ; Round_ni(value)
  %6887 = call float @dx.op.unary.f32(i32 27, float %6885)  ; Round_ni(value)
  %6888 = fadd fast float %6886, 5.000000e-01
  %6889 = fadd fast float %6887, 5.000000e-01
  %6890 = extractvalue %dx.types.CBufRet.f32 %6881, 2
  %6891 = extractvalue %dx.types.CBufRet.f32 %6881, 3
  %6892 = fmul fast float %6890, %6888
  %6893 = fmul fast float %6891, %6889
  %6894 = fsub fast float %6892, %6818
  %6895 = fsub fast float %6893, %6819
  %6896 = call float @dx.op.dot2.f32(i32 54, float %6850, float %6851, float %6894, float %6895)  ; Dot2(ax,ay,bx,by)
  %6897 = fsub fast float -0.000000e+00, %6896
  %6898 = call float @dx.op.binary.f32(i32 35, float %6897, float 0.000000e+00)  ; FMax(a,b)
  %6899 = fadd fast float %6898, %6822
  %6900 = fadd fast float %6880, -5.000000e-01
  %6901 = call float @dx.op.unary.f32(i32 6, float %6900)  ; FAbs(value)
  %6902 = fadd fast float %6879, -5.000000e-01
  %6903 = call float @dx.op.unary.f32(i32 6, float %6902)  ; FAbs(value)
  %6904 = call float @dx.op.binary.f32(i32 35, float %6903, float %6901)  ; FMax(a,b)
  %6905 = fcmp fast ogt float %6904, 5.000000e-01
  br i1 %6905, label %6906, label %6914

; <label>:6906                                    ; preds = %6865
  %6907 = icmp eq i32 %6823, 3
  br i1 %6907, label %6933, label %6908

; <label>:6908                                    ; preds = %6906
  %6909 = add nsw i32 %6823, 1
  %6910 = fmul fast float %6873, %6862
  %6911 = fmul fast float %6876, %6862
  %6912 = fadd fast float %6910, %6826
  %6913 = fadd fast float %6911, %6827
  br label %6914

; <label>:6914                                    ; preds = %6908, %6865
  %6915 = phi i32 [ %6909, %6908 ], [ %6823, %6865 ]
  %6916 = phi float [ %6912, %6908 ], [ %6879, %6865 ]
  %6917 = phi float [ %6913, %6908 ], [ %6880, %6865 ]
  %6918 = uitofp i32 %6915 to float
  %6919 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6920 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6921 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6919, %dx.types.Handle %6920, float %6916, float %6917, float %6918, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6922 = extractvalue %dx.types.ResRet.f32 %6921, 0
  %6923 = fsub fast float %6899, %6922
  %6924 = fdiv fast float %6923, %6837
  %6925 = call float @dx.op.unary.f32(i32 21, float %6924)  ; Exp(value)
  %6926 = call float @dx.op.unary.f32(i32 7, float %6925)  ; Saturate(value)
  %6927 = fcmp fast oge float %6926, 1.000000e+00
  %6928 = select i1 %6927, float 0.000000e+00, float %6922
  %6929 = select i1 %6927, float 0.000000e+00, float 1.000000e+00
  %6930 = fsub fast float %6866, %6898
  %6931 = fadd fast float %6930, %6928
  %6932 = fadd fast float %6929, %6867
  br label %6933

; <label>:6933                                    ; preds = %6914, %6906
  %6934 = phi float [ %6931, %6914 ], [ %6866, %6906 ]
  %6935 = phi float [ %6932, %6914 ], [ %6867, %6906 ]
  %6936 = add nuw nsw i32 %6868, 1
  %6937 = icmp eq i32 %6936, 3
  br i1 %6937, label %6863, label %6865

; <label>:6938                                    ; preds = %6863
  %6939 = fcmp fast oeq float %6935, 0.000000e+00
  br i1 %6939, label %7033, label %6940

; <label>:6940                                    ; preds = %6938
  %6941 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6935)  ; FMax(a,b)
  %6942 = fdiv fast float %6934, %6941
  %6943 = fsub fast float %6942, %6822
  %6944 = fmul fast float %6853, %6943
  %6945 = fsub fast float 1.000000e+00, %6942
  %6946 = fdiv fast float %6944, %6945
  %6947 = call float @dx.op.unary.f32(i32 7, float %6946)  ; Saturate(value)
  %6948 = fmul fast float %6947, %6824
  %6949 = fmul fast float %6947, %6829
  br label %6950

; <label>:6950                                    ; preds = %6940, %6845
  %6951 = phi float [ %6948, %6940 ], [ %6824, %6845 ]
  %6952 = phi float [ %6949, %6940 ], [ %6829, %6845 ]
  %6953 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6954 = extractvalue %dx.types.CBufRet.f32 %6953, 3
  %6955 = extractvalue %dx.types.CBufRet.f32 %6953, 2
  %6956 = call float @dx.op.binary.f32(i32 35, float %6955, float %6954)  ; FMax(a,b)
  %6957 = fmul fast float %6956, 1.500000e+00
  %6958 = call float @dx.op.binary.f32(i32 35, float %6951, float %6957)  ; FMax(a,b)
  %6959 = call float @dx.op.binary.f32(i32 35, float %6952, float %6957)  ; FMax(a,b)
  br label %6960

; <label>:6960                                    ; preds = %7025, %6950
  %6961 = phi float [ 0.000000e+00, %6950 ], [ %7026, %7025 ]
  %6962 = phi i32 [ 0, %6950 ], [ %7028, %7025 ]
  %6963 = phi float [ 0.000000e+00, %6950 ], [ %7027, %7025 ]
  %6964 = add nuw nsw i32 %6962, 40
  %6965 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %6964)  ; CBufferLoadLegacy(handle,regIndex)
  %6966 = extractvalue %dx.types.CBufRet.f32 %6965, 0
  %6967 = extractvalue %dx.types.CBufRet.f32 %6965, 1
  %6968 = call float @dx.op.dot2.f32(i32 54, float %6966, float %6967, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %6969 = fmul fast float %6967, %6285
  %6970 = fmul fast float %6966, %6286
  %6971 = fsub fast float %6969, %6970
  %6972 = fmul fast float %6968, %6958
  %6973 = fmul fast float %6971, %6958
  %6974 = fadd fast float %6972, %6818
  %6975 = fadd fast float %6973, %6819
  %6976 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6977 = extractvalue %dx.types.CBufRet.f32 %6976, 0
  %6978 = extractvalue %dx.types.CBufRet.f32 %6976, 1
  %6979 = fmul fast float %6974, %6977
  %6980 = fmul fast float %6975, %6978
  %6981 = call float @dx.op.unary.f32(i32 27, float %6979)  ; Round_ni(value)
  %6982 = call float @dx.op.unary.f32(i32 27, float %6980)  ; Round_ni(value)
  %6983 = fadd fast float %6981, 5.000000e-01
  %6984 = fadd fast float %6982, 5.000000e-01
  %6985 = extractvalue %dx.types.CBufRet.f32 %6976, 2
  %6986 = extractvalue %dx.types.CBufRet.f32 %6976, 3
  %6987 = fmul fast float %6985, %6983
  %6988 = fmul fast float %6986, %6984
  %6989 = fsub fast float %6987, %6818
  %6990 = fsub fast float %6988, %6819
  %6991 = call float @dx.op.dot2.f32(i32 54, float %6850, float %6851, float %6989, float %6990)  ; Dot2(ax,ay,bx,by)
  %6992 = fsub fast float -0.000000e+00, %6991
  %6993 = call float @dx.op.binary.f32(i32 35, float %6992, float 0.000000e+00)  ; FMax(a,b)
  %6994 = fadd fast float %6993, %6822
  %6995 = fadd fast float %6975, -5.000000e-01
  %6996 = call float @dx.op.unary.f32(i32 6, float %6995)  ; FAbs(value)
  %6997 = fadd fast float %6974, -5.000000e-01
  %6998 = call float @dx.op.unary.f32(i32 6, float %6997)  ; FAbs(value)
  %6999 = call float @dx.op.binary.f32(i32 35, float %6998, float %6996)  ; FMax(a,b)
  %7000 = fcmp fast ogt float %6999, 5.000000e-01
  br i1 %7000, label %7001, label %7009

; <label>:7001                                    ; preds = %6960
  %7002 = icmp eq i32 %6823, 3
  br i1 %7002, label %7025, label %7003

; <label>:7003                                    ; preds = %7001
  %7004 = add nsw i32 %6823, 1
  %7005 = fmul fast float %6968, %6959
  %7006 = fmul fast float %6971, %6959
  %7007 = fadd fast float %7005, %6826
  %7008 = fadd fast float %7006, %6827
  br label %7009

; <label>:7009                                    ; preds = %7003, %6960
  %7010 = phi i32 [ %7004, %7003 ], [ %6823, %6960 ]
  %7011 = phi float [ %7007, %7003 ], [ %6974, %6960 ]
  %7012 = phi float [ %7008, %7003 ], [ %6975, %6960 ]
  %7013 = phi float [ %6828, %7003 ], [ %6994, %6960 ]
  %7014 = fadd fast float %6963, 1.000000e+00
  %7015 = uitofp i32 %7010 to float
  %7016 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7017 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7018 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7016, %dx.types.Handle %7017, float %7011, float %7012, float %7015, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7019 = extractvalue %dx.types.ResRet.f32 %7018, 0
  %7020 = fsub fast float %7013, %7019
  %7021 = fdiv fast float %7020, %6837
  %7022 = call float @dx.op.unary.f32(i32 21, float %7021)  ; Exp(value)
  %7023 = call float @dx.op.unary.f32(i32 7, float %7022)  ; Saturate(value)
  %7024 = fadd fast float %7023, %6961
  br label %7025

; <label>:7025                                    ; preds = %7009, %7001
  %7026 = phi float [ %7024, %7009 ], [ %6961, %7001 ]
  %7027 = phi float [ %7014, %7009 ], [ %6963, %7001 ]
  %7028 = add nuw nsw i32 %6962, 1
  %7029 = icmp eq i32 %7028, 3
  br i1 %7029, label %7030, label %6960, !llvm.loop !99

; <label>:7030                                    ; preds = %7025
  %7031 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %7027)  ; FMax(a,b)
  %7032 = fdiv fast float %7026, %7031
  br label %7033

; <label>:7033                                    ; preds = %7030, %6938, %6863, %6800
  %7034 = phi float [ 1.000000e+00, %6800 ], [ %7032, %7030 ], [ 1.000000e+00, %6938 ], [ 0.000000e+00, %6863 ]
  %7035 = extractvalue %dx.types.CBufRet.f32 %6480, 0
  %7036 = extractvalue %dx.types.CBufRet.f32 %6480, 1
  %7037 = extractvalue %dx.types.CBufRet.f32 %6480, 2
  %7038 = fmul fast float %7035, %7034
  %7039 = fmul fast float %7036, %7034
  %7040 = fmul fast float %7037, %7034
  %7041 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %7042 = extractvalue %dx.types.CBufRet.i32 %7041, 0
  %7043 = icmp eq i32 %7042, -1
  br i1 %7043, label %7119, label %7044

; <label>:7044                                    ; preds = %7033
  %7045 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %7046 = extractvalue %dx.types.CBufRet.f32 %7045, 3
  %7047 = fcmp fast ogt float %7046, 0.000000e+00
  br i1 %7047, label %7048, label %7093, !dx.controlflow.hints !101

; <label>:7048                                    ; preds = %7044
  %7049 = extractvalue %dx.types.CBufRet.f32 %7045, 2
  %7050 = extractvalue %dx.types.CBufRet.f32 %7045, 1
  %7051 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %7052 = extractvalue %dx.types.CBufRet.f32 %7051, 3
  %7053 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %7054 = extractvalue %dx.types.CBufRet.f32 %7053, 3
  %7055 = fsub fast float %485, %7052
  %7056 = fsub fast float %487, %7054
  %7057 = call float @dx.op.dot2.f32(i32 54, float %7055, float %7056, float %7055, float %7056)  ; Dot2(ax,ay,bx,by)
  %7058 = fsub fast float %7057, %7050
  %7059 = fdiv fast float %7058, %7049
  %7060 = call float @dx.op.unary.f32(i32 7, float %7059)  ; Saturate(value)
  %7061 = fmul fast float %7046, %7060
  %7062 = fcmp fast olt float %7061, 1.000000e+00
  br i1 %7062, label %7063, label %7119

; <label>:7063                                    ; preds = %7048
  %7064 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %7065 = extractvalue %dx.types.CBufRet.f32 %7064, 0
  %7066 = extractvalue %dx.types.CBufRet.f32 %7064, 1
  %7067 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %7068 = extractvalue %dx.types.CBufRet.f32 %7067, 0
  %7069 = extractvalue %dx.types.CBufRet.f32 %7067, 1
  %7070 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %7071 = extractvalue %dx.types.CBufRet.f32 %7070, 0
  %7072 = extractvalue %dx.types.CBufRet.f32 %7070, 1
  %7073 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %7074 = extractvalue %dx.types.CBufRet.f32 %7073, 0
  %7075 = extractvalue %dx.types.CBufRet.f32 %7073, 1
  %7076 = fmul fast float %7065, %485
  %7077 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7068, float %7076)  ; FMad(a,b,c)
  %7078 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7071, float %7077)  ; FMad(a,b,c)
  %7079 = fadd fast float %7078, %7074
  %7080 = fmul fast float %7066, %485
  %7081 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7069, float %7080)  ; FMad(a,b,c)
  %7082 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7072, float %7081)  ; FMad(a,b,c)
  %7083 = fadd fast float %7082, %7075
  %7084 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7042, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %7085 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7084, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %7086 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7087 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7085, %dx.types.Handle %7086, float %7079, float %7083, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7088 = extractvalue %dx.types.ResRet.f32 %7087, 0
  %7089 = fsub fast float 1.000000e+00, %7088
  %7090 = fmul fast float %7089, %7060
  %7091 = fmul fast float %7090, %7046
  %7092 = fadd fast float %7091, %7088
  br label %7119

; <label>:7093                                    ; preds = %7044
  %7094 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %7095 = extractvalue %dx.types.CBufRet.f32 %7094, 0
  %7096 = extractvalue %dx.types.CBufRet.f32 %7094, 1
  %7097 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %7098 = extractvalue %dx.types.CBufRet.f32 %7097, 0
  %7099 = extractvalue %dx.types.CBufRet.f32 %7097, 1
  %7100 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %7101 = extractvalue %dx.types.CBufRet.f32 %7100, 0
  %7102 = extractvalue %dx.types.CBufRet.f32 %7100, 1
  %7103 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %7104 = extractvalue %dx.types.CBufRet.f32 %7103, 0
  %7105 = extractvalue %dx.types.CBufRet.f32 %7103, 1
  %7106 = fmul fast float %7095, %485
  %7107 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7098, float %7106)  ; FMad(a,b,c)
  %7108 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7101, float %7107)  ; FMad(a,b,c)
  %7109 = fadd fast float %7108, %7104
  %7110 = fmul fast float %7096, %485
  %7111 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7099, float %7110)  ; FMad(a,b,c)
  %7112 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7102, float %7111)  ; FMad(a,b,c)
  %7113 = fadd fast float %7112, %7105
  %7114 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7042, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %7115 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7114, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %7116 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7117 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7115, %dx.types.Handle %7116, float %7109, float %7113, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7118 = extractvalue %dx.types.ResRet.f32 %7117, 0
  br label %7119

; <label>:7119                                    ; preds = %7093, %7063, %7048, %7033
  %7120 = phi float [ %7118, %7093 ], [ 1.000000e+00, %7033 ], [ %7092, %7063 ], [ 1.000000e+00, %7048 ]
  %7121 = fmul fast float %7038, %7120
  %7122 = fmul fast float %7039, %7120
  %7123 = fmul fast float %7040, %7120
  %7124 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %7125 = extractvalue %dx.types.CBufRet.i32 %7124, 3
  %7126 = icmp eq i32 %7125, 0
  br i1 %7126, label %7194, label %7127

; <label>:7127                                    ; preds = %7119
  %7128 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %7129 = extractvalue %dx.types.CBufRet.f32 %7128, 3
  %7130 = fadd fast float %7129, %486
  %7131 = fmul fast float %485, 0x3F50624DE0000000
  %7132 = fmul fast float %487, 0x3F50624DE0000000
  %7133 = fmul fast float %7130, 0x3F50624DE0000000
  %7134 = fmul fast float %7131, %7131
  %7135 = fmul fast float %7132, %7132
  %7136 = fadd fast float %7135, %7134
  %7137 = fmul fast float %7133, %7133
  %7138 = fadd fast float %7136, %7137
  %7139 = call float @dx.op.unary.f32(i32 24, float %7138)  ; Sqrt(value)
  %7140 = fdiv fast float %7131, %7139
  %7141 = fdiv fast float %7132, %7139
  %7142 = fdiv fast float %7133, %7139
  %7143 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %7144 = extractvalue %dx.types.CBufRet.f32 %7143, 0
  %7145 = extractvalue %dx.types.CBufRet.f32 %7143, 1
  %7146 = extractvalue %dx.types.CBufRet.f32 %7143, 2
  %7147 = call float @dx.op.dot3.f32(i32 55, float %7144, float %7146, float %7145, float %7140, float %7141, float %7142)  ; Dot3(ax,ay,az,bx,by,bz)
  %7148 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %7149 = extractvalue %dx.types.CBufRet.f32 %7148, 3
  %7150 = fmul fast float %7149, 0x3F50624DE0000000
  %7151 = fmul fast float %7129, 0x3F50624DE0000000
  %7152 = fmul fast float %7150, %7150
  %7153 = fmul fast float %7151, %7151
  %7154 = fsub fast float %7152, %7153
  %7155 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7154)  ; FMax(a,b)
  %7156 = call float @dx.op.unary.f32(i32 24, float %7155)  ; Sqrt(value)
  %7157 = fmul fast float %7139, %7139
  %7158 = fsub fast float %7157, %7153
  %7159 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7158)  ; FMax(a,b)
  %7160 = call float @dx.op.unary.f32(i32 24, float %7159)  ; Sqrt(value)
  %7161 = fmul fast float %7147, %7147
  %7162 = fadd fast float %7161, -1.000000e+00
  %7163 = fmul fast float %7157, %7162
  %7164 = fadd fast float %7152, %7163
  %7165 = fmul fast float %7147, %7139
  %7166 = call float @dx.op.unary.f32(i32 24, float %7164)  ; Sqrt(value)
  %7167 = fsub fast float %7166, %7165
  %7168 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7167)  ; FMax(a,b)
  %7169 = fsub fast float %7150, %7139
  %7170 = fsub fast float %7168, %7169
  %7171 = fsub fast float %7156, %7169
  %7172 = fadd fast float %7171, %7160
  %7173 = fdiv fast float %7170, %7172
  %7174 = fcmp fast ogt float %7173, 1.000000e+00
  br i1 %7174, label %7194, label %7175

; <label>:7175                                    ; preds = %7127
  %7176 = fdiv fast float %7160, %7156
  %7177 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %7178 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7179 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7177, %dx.types.Handle %7178, float %7173, float %7176, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7180 = extractvalue %dx.types.ResRet.f32 %7179, 0
  %7181 = extractvalue %dx.types.ResRet.f32 %7179, 1
  %7182 = extractvalue %dx.types.ResRet.f32 %7179, 2
  %7183 = extractvalue %dx.types.CBufRet.f32 %7148, 1
  %7184 = fmul fast float %7183, %7180
  %7185 = fmul fast float %7183, %7181
  %7186 = fmul fast float %7183, %7182
  %7187 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %7188 = extractvalue %dx.types.CBufRet.f32 %7187, 0
  %7189 = extractvalue %dx.types.CBufRet.f32 %7187, 1
  %7190 = extractvalue %dx.types.CBufRet.f32 %7187, 2
  %7191 = fadd fast float %7184, %7188
  %7192 = fadd fast float %7185, %7189
  %7193 = fadd fast float %7186, %7190
  br label %7194

; <label>:7194                                    ; preds = %7175, %7127, %7119
  %7195 = phi float [ 1.000000e+00, %7119 ], [ %7191, %7175 ], [ 0.000000e+00, %7127 ]
  %7196 = phi float [ 1.000000e+00, %7119 ], [ %7192, %7175 ], [ 0.000000e+00, %7127 ]
  %7197 = phi float [ 1.000000e+00, %7119 ], [ %7193, %7175 ], [ 0.000000e+00, %7127 ]
  %7198 = fmul fast float %6605, %6457
  %7199 = fmul fast float %6605, %6459
  %7200 = fmul fast float %6605, %6461
  %7201 = fadd fast float %7198, %6604
  %7202 = fadd fast float %7199, %6604
  %7203 = fadd fast float %7200, %6604
  %7204 = fmul fast float %6606, %6450
  %7205 = fmul fast float %6606, %6451
  %7206 = fmul fast float %6606, %6452
  %7207 = fadd fast float %7201, %7204
  %7208 = fadd fast float %7202, %7205
  %7209 = fadd fast float %7203, %7206
  %7210 = fmul fast float %7121, %7207
  %7211 = fmul fast float %7122, %7208
  %7212 = fmul fast float %7123, %7209
  %7213 = fmul fast float %7210, %7195
  %7214 = fmul fast float %7211, %7196
  %7215 = fmul fast float %7212, %7197
  %7216 = fmul fast float %6607, %6439
  %7217 = fmul fast float %6607, %6440
  %7218 = fmul fast float %6607, %6441
  %7219 = fsub fast float 1.000000e+00, %6439
  %7220 = fsub fast float 1.000000e+00, %6440
  %7221 = fsub fast float 1.000000e+00, %6441
  %7222 = fmul fast float %6608, %7219
  %7223 = fmul fast float %6608, %7220
  %7224 = fmul fast float %6608, %7221
  %7225 = fadd fast float %7222, %7216
  %7226 = fadd fast float %7223, %7217
  %7227 = fadd fast float %7224, %7218
  %7228 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %7229 = extractvalue %dx.types.CBufRet.f32 %7228, 0
  %7230 = fmul fast float %6471, %6439
  %7231 = fmul fast float %6471, %6440
  %7232 = fmul fast float %6471, %6441
  %7233 = fadd fast float %7230, 1.000000e+00
  %7234 = fadd fast float %7231, 1.000000e+00
  %7235 = fadd fast float %7232, 1.000000e+00
  %7236 = fmul fast float %7225, %7233
  %7237 = fmul fast float %7236, %7121
  %7238 = fmul fast float %7237, %7195
  %7239 = fmul fast float %7238, %7229
  %7240 = fmul fast float %7226, %7234
  %7241 = fmul fast float %7240, %7122
  %7242 = fmul fast float %7241, %7196
  %7243 = fmul fast float %7242, %7229
  %7244 = fmul fast float %7227, %7235
  %7245 = fmul fast float %7244, %7123
  %7246 = fmul fast float %7245, %7197
  %7247 = fmul fast float %7246, %7229
  br label %7248

; <label>:7248                                    ; preds = %7194, %6603, %6435
  %7249 = phi float [ 0.000000e+00, %6435 ], [ %7213, %7194 ], [ 0.000000e+00, %6603 ]
  %7250 = phi float [ 0.000000e+00, %6435 ], [ %7214, %7194 ], [ 0.000000e+00, %6603 ]
  %7251 = phi float [ 0.000000e+00, %6435 ], [ %7215, %7194 ], [ 0.000000e+00, %6603 ]
  %7252 = phi float [ 0.000000e+00, %6435 ], [ %7239, %7194 ], [ 0.000000e+00, %6603 ]
  %7253 = phi float [ 0.000000e+00, %6435 ], [ %7243, %7194 ], [ 0.000000e+00, %6603 ]
  %7254 = phi float [ 0.000000e+00, %6435 ], [ %7247, %7194 ], [ 0.000000e+00, %6603 ]
  %7255 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 4, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture3D<U32>
  %7256 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %7255, i32 0, i32 0, i32 0, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %7257 = extractvalue %dx.types.ResRet.i32 %7256, 0
  %7258 = and i32 %7257, 255
  %7259 = lshr i32 %7257, 6
  %7260 = and i32 %7259, 67108860
  %7261 = icmp eq i32 %7258, 0
  br i1 %7261, label %8655, label %7262

; <label>:7262                                    ; preds = %7248
  %7263 = and i32 %7257, 255
  br label %7264

; <label>:7264                                    ; preds = %8645, %7262
  %7265 = phi i32 [ %8652, %8645 ], [ 0, %7262 ]
  %7266 = phi float [ %8646, %8645 ], [ %7249, %7262 ]
  %7267 = phi float [ %8647, %8645 ], [ %7250, %7262 ]
  %7268 = phi float [ %8648, %8645 ], [ %7251, %7262 ]
  %7269 = phi float [ %8649, %8645 ], [ %7252, %7262 ]
  %7270 = phi float [ %8650, %8645 ], [ %7253, %7262 ]
  %7271 = phi float [ %8651, %8645 ], [ %7254, %7262 ]
  %7272 = shl i32 %7265, 2
  %7273 = add nuw nsw i32 %7272, %7260
  %7274 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %7275 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7274, i32 %7273, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7276 = extractvalue %dx.types.ResRet.i32 %7275, 0
  %7277 = call i32 @dx.op.waveActiveBit.i32(i32 120, i32 %7276, i8 1)  ; WaveActiveBit(value,op)
  %7278 = call i32 @dx.op.waveReadLaneFirst.i32(i32 118, i32 %7277)  ; WaveReadLaneFirst(value)
  %7279 = icmp eq i32 %7278, 0
  br i1 %7279, label %8645, label %7280

; <label>:7280                                    ; preds = %7264
  br label %7281

; <label>:7281                                    ; preds = %8636, %7280
  %7282 = phi i32 [ %7295, %8636 ], [ %7278, %7280 ]
  %7283 = phi float [ %8640, %8636 ], [ %7266, %7280 ]
  %7284 = phi float [ %8641, %8636 ], [ %7267, %7280 ]
  %7285 = phi float [ %8642, %8636 ], [ %7268, %7280 ]
  %7286 = phi float [ %8637, %8636 ], [ %7269, %7280 ]
  %7287 = phi float [ %8638, %8636 ], [ %7270, %7280 ]
  %7288 = phi float [ %8639, %8636 ], [ %7271, %7280 ]
  %7289 = call i32 @dx.op.unaryBits.i32(i32 32, i32 %7282)  ; FirstbitLo(value)
  %7290 = shl i32 %7265, 5
  %7291 = add i32 %7289, %7290
  %7292 = and i32 %7289, 31
  %7293 = shl i32 1, %7292
  %7294 = xor i32 %7293, -1
  %7295 = and i32 %7282, %7294
  %7296 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7297 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7298 = extractvalue %dx.types.ResRet.f32 %7297, 0
  %7299 = extractvalue %dx.types.ResRet.f32 %7297, 1
  %7300 = extractvalue %dx.types.ResRet.f32 %7297, 2
  %7301 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 12, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7302 = extractvalue %dx.types.ResRet.f32 %7301, 0
  %7303 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 16, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7304 = extractvalue %dx.types.ResRet.f32 %7303, 0
  %7305 = extractvalue %dx.types.ResRet.f32 %7303, 1
  %7306 = extractvalue %dx.types.ResRet.f32 %7303, 2
  %7307 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7308 = extractvalue %dx.types.ResRet.f32 %7307, 1
  %7309 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 48, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7310 = extractvalue %dx.types.ResRet.f32 %7309, 0
  %7311 = extractvalue %dx.types.ResRet.f32 %7309, 1
  %7312 = extractvalue %dx.types.ResRet.f32 %7309, 2
  %7313 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7314 = extractvalue %dx.types.ResRet.i32 %7313, 0
  %7315 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7316 = extractvalue %dx.types.ResRet.i32 %7315, 0
  %7317 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 72, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7318 = extractvalue %dx.types.ResRet.i32 %7317, 0
  %7319 = extractvalue %dx.types.ResRet.i32 %7317, 1
  %7320 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 80, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7321 = extractvalue %dx.types.ResRet.f32 %7320, 1
  %7322 = fsub fast float %7298, %485
  %7323 = fsub fast float %7299, %486
  %7324 = fsub fast float %7300, %487
  %7325 = call float @dx.op.dot3.f32(i32 55, float %7322, float %7323, float %7324, float %7322, float %7323, float %7324)  ; Dot3(ax,ay,az,bx,by,bz)
  %7326 = fmul fast float %7302, %7302
  %7327 = fcmp fast ogt float %7325, %7326
  br i1 %7327, label %8636, label %7328

; <label>:7328                                    ; preds = %7281
  %7329 = extractvalue %dx.types.ResRet.f32 %7320, 0
  %7330 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7331 = extractvalue %dx.types.ResRet.f32 %7330, 0
  %7332 = extractvalue %dx.types.ResRet.f32 %7307, 3
  %7333 = extractvalue %dx.types.ResRet.f32 %7307, 2
  %7334 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7296, i32 %7291, i32 28, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7335 = extractvalue %dx.types.ResRet.f32 %7334, 0
  %7336 = call float @dx.op.unary.f32(i32 25, float %7325)  ; Rsqrt(value)
  %7337 = fmul fast float %7336, %7325
  %7338 = fmul fast float %7336, %7322
  %7339 = fmul fast float %7336, %7323
  %7340 = fmul fast float %7336, %7324
  %7341 = bitcast float %7331 to i32
  %7342 = and i32 %7341, 65535
  %7343 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7342)  ; LegacyF16ToF32(value)
  %7344 = lshr i32 %7341, 16
  %7345 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7344)  ; LegacyF16ToF32(value)
  %7346 = call float @dx.op.binary.f32(i32 35, float %7337, float %7321)  ; FMax(a,b)
  %7347 = fsub fast float %7346, %7321
  %7348 = fsub fast float %7302, %7321
  %7349 = fdiv fast float 1.000000e+00, %7348
  %7350 = fmul float %7349, %7347
  %7351 = fmul float %7350, %7350
  %7352 = fmul fast float %7351, %7351
  %7353 = fsub fast float 1.000000e+00, %7352
  %7354 = call float @dx.op.unary.f32(i32 7, float %7353)  ; Saturate(value)
  %7355 = fmul fast float %7347, %7345
  %7356 = fadd fast float %7355, %7343
  %7357 = fmul fast float %7356, %7347
  %7358 = fadd fast float %7357, %7329
  %7359 = fdiv fast float 1.000000e+00, %7358
  %7360 = fsub fast float -0.000000e+00, %7304
  %7361 = fsub fast float -0.000000e+00, %7305
  %7362 = fsub fast float -0.000000e+00, %7306
  %7363 = call float @dx.op.dot3.f32(i32 55, float %7360, float %7361, float %7362, float %7338, float %7339, float %7340)  ; Dot3(ax,ay,az,bx,by,bz)
  %7364 = fmul fast float %7363, %7332
  %7365 = fadd fast float %7364, %7333
  %7366 = call float @dx.op.unary.f32(i32 7, float %7365)  ; Saturate(value)
  %7367 = fdiv fast float %7366, %7335
  %7368 = call float @dx.op.unary.f32(i32 7, float %7367)  ; Saturate(value)
  %7369 = fmul fast float %7368, 2.000000e+00
  %7370 = fsub fast float 3.000000e+00, %7369
  %7371 = fmul float %7354, %7368
  %7372 = fmul float %7371, %7371
  %7373 = fmul fast float %7370, %7359
  %7374 = fmul fast float %7373, %7372
  %7375 = and i32 %7318, 255
  %7376 = and i32 %7318, 254
  %7377 = icmp ne i32 %7376, 12
  %7378 = icmp ne i32 %7375, 16
  %7379 = and i1 %7378, %7377
  %7380 = icmp ne i32 %7316, -1
  %7381 = and i1 %7380, %7379
  %7382 = fcmp fast ogt float %7374, 0.000000e+00
  %7383 = and i1 %7381, %7382
  br i1 %7383, label %7384, label %7393

; <label>:7384                                    ; preds = %7328
  %7385 = call float @dx.op.dot3.f32(i32 55, float %7338, float %7339, float %7340, float %7304, float %7305, float %7306)  ; Dot3(ax,ay,az,bx,by,bz)
  %7386 = fmul fast float %7385, 5.000000e-01
  %7387 = fadd fast float %7386, 5.000000e-01
  %7388 = uitofp i32 %7316 to float
  %7389 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 6, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture1DArray<F32>
  %7390 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7391 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7389, %dx.types.Handle %7390, float %7387, float %7388, float undef, float undef, i32 0, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7392 = extractvalue %dx.types.ResRet.f32 %7391, 0
  br label %7393

; <label>:7393                                    ; preds = %7384, %7328
  %7394 = phi float [ %7392, %7384 ], [ 1.000000e+00, %7328 ]
  %7395 = fmul fast float %7394, %7374
  %7396 = call float @dx.op.binary.f32(i32 35, float %7308, float %6462)  ; FMax(a,b)
  %7397 = icmp ugt i32 %7319, 65535
  %7398 = call float @dx.op.dot3.f32(i32 55, float %5951, float %5954, float %5957, float %7338, float %7339, float %7340)  ; Dot3(ax,ay,az,bx,by,bz)
  %7399 = select i1 %7397, float %5992, float 0.000000e+00
  %7400 = fcmp fast ogt float %7395, 0.000000e+00
  br i1 %7400, label %7401, label %7516

; <label>:7401                                    ; preds = %7393
  %7402 = fcmp fast ogt float %7399, 0.000000e+00
  %7403 = fcmp fast ogt float %7398, 0.000000e+00
  %7404 = or i1 %7402, %7403
  br i1 %7404, label %7405, label %7516

; <label>:7405                                    ; preds = %7401
  %7406 = fcmp fast ole float %7398, 0.000000e+00
  %7407 = fcmp fast oeq float %7399, 0.000000e+00
  %7408 = and i1 %7407, %7406
  br i1 %7408, label %7478, label %7409

; <label>:7409                                    ; preds = %7405
  %7410 = call float @dx.op.dot3.f32(i32 55, float %7338, float %7339, float %7340, float %4645, float %4646, float %4647)  ; Dot3(ax,ay,az,bx,by,bz)
  %7411 = fmul fast float %7410, 2.000000e+00
  %7412 = fadd fast float %7411, 2.000000e+00
  %7413 = call float @dx.op.unary.f32(i32 25, float %7412)  ; Rsqrt(value)
  %7414 = call float @dx.op.unary.f32(i32 7, float %7398)  ; Saturate(value)
  %7415 = fadd fast float %7414, %6454
  %7416 = fmul fast float %7415, %7413
  %7417 = fmul fast float %7413, 5.000000e-01
  %7418 = fmul fast float %7417, %7412
  %7419 = call float @dx.op.binary.f32(i32 35, float %6454, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %7420 = call float @dx.op.unary.f32(i32 7, float %7419)  ; Saturate(value)
  %7421 = fsub fast float 1.000000e+00, %7418
  %7422 = call float @dx.op.unary.f32(i32 7, float %7421)  ; Saturate(value)
  %7423 = fmul fast float %7396, %7396
  %7424 = fadd fast float %7420, %7398
  %7425 = fmul fast float %7398, 2.000000e+00
  %7426 = fmul fast float %7425, %7420
  %7427 = fsub fast float %7424, %7426
  %7428 = fmul fast float %7427, %7396
  %7429 = fadd fast float %7428, %7426
  %7430 = fadd fast float %7423, -1.000000e+00
  %7431 = fmul fast float %7416, %7416
  %7432 = fmul fast float %7431, %7430
  %7433 = fadd fast float %7432, 1.000000e+00
  %7434 = fmul fast float %7433, %7433
  %7435 = fmul fast float %7434, 2.000000e+00
  %7436 = fmul fast float %7435, %7429
  %7437 = fdiv fast float 1.000000e+00, %7436
  %7438 = fmul fast float %7398, %7423
  %7439 = fmul fast float %7438, %7437
  %7440 = fcmp fast ogt float %7420, 0.000000e+00
  %7441 = select i1 %7440, float %7439, float 0.000000e+00
  %7442 = fmul float %7422, %7422
  %7443 = fmul float %7442, %7442
  %7444 = fmul fast float %7443, %7422
  %7445 = fmul fast float %7444, %7441
  %7446 = select i1 %7406, float 0.000000e+00, float %7441
  %7447 = select i1 %7406, float 0.000000e+00, float %7445
  %7448 = fmul fast float %7410, 5.000000e-01
  %7449 = fadd fast float %7448, 5.000000e-01
  %7450 = fmul fast float %7410, 0x3FC99999A0000000
  %7451 = fsub fast float 0x3FE6666660000000, %7450
  %7452 = fmul fast float %7449, %7451
  %7453 = fdiv fast float 5.000000e-01, %7416
  %7454 = fadd fast float %7453, 1.000000e+00
  %7455 = fmul fast float %7452, %7454
  %7456 = fsub fast float 1.000000e+00, %7398
  %7457 = call float @dx.op.unary.f32(i32 7, float %7456)  ; Saturate(value)
  %7458 = fmul float %7457, %7457
  %7459 = fmul float %7458, %7458
  %7460 = fmul fast float %7459, %7457
  %7461 = fsub fast float 1.000000e+00, %7460
  %7462 = fmul fast float %7461, 0x3FF0CCCCC0000000
  %7463 = fsub fast float 1.000000e+00, %7420
  %7464 = call float @dx.op.unary.f32(i32 7, float %7463)  ; Saturate(value)
  %7465 = fmul float %7464, %7464
  %7466 = fmul float %7465, %7465
  %7467 = fmul fast float %7466, %7464
  %7468 = fsub fast float 1.000000e+00, %7467
  %7469 = fmul fast float %7462, %7468
  %7470 = fsub fast float %7455, %7469
  %7471 = fmul fast float %7470, %7396
  %7472 = fadd fast float %7471, %7469
  %7473 = fmul fast float %7472, %7398
  %7474 = call float @dx.op.unary.f32(i32 7, float %7473)  ; Saturate(value)
  %7475 = fmul fast float %7396, 0x3FF23D70A0000000
  %7476 = fmul fast float %7475, %7398
  %7477 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7476)  ; FMax(a,b)
  br label %7478

; <label>:7478                                    ; preds = %7409, %7405
  %7479 = phi float [ %7474, %7409 ], [ 0.000000e+00, %7405 ]
  %7480 = phi float [ %7477, %7409 ], [ 0.000000e+00, %7405 ]
  %7481 = phi float [ %7446, %7409 ], [ 0.000000e+00, %7405 ]
  %7482 = phi float [ %7447, %7409 ], [ 0.000000e+00, %7405 ]
  %7483 = fsub fast float -0.000000e+00, %7338
  %7484 = fsub fast float -0.000000e+00, %7339
  %7485 = fsub fast float -0.000000e+00, %7340
  %7486 = call float @dx.op.dot3.f32(i32 55, float %4645, float %4646, float %4647, float %7483, float %7484, float %7485)  ; Dot3(ax,ay,az,bx,by,bz)
  %7487 = call float @dx.op.unary.f32(i32 7, float %7486)  ; Saturate(value)
  %7488 = call float @dx.op.unary.f32(i32 23, float %7487)  ; Log(value)
  %7489 = fmul fast float %7488, 6.000000e+00
  %7490 = call float @dx.op.unary.f32(i32 21, float %7489)  ; Exp(value)
  %7491 = fmul fast float %7479, %6446
  %7492 = fsub fast float 1.000000e+00, %7491
  %7493 = fmul fast float %6446, %6446
  %7494 = fsub fast float 1.000000e+00, %7493
  %7495 = fmul fast float %7494, 2.500000e-01
  %7496 = fmul fast float %7492, %7492
  %7497 = fdiv fast float %7495, %7496
  %7498 = fmul fast float %7490, %6448
  %7499 = fsub fast float 1.000000e+00, %7498
  %7500 = fmul fast float %6448, %6448
  %7501 = fsub fast float 1.000000e+00, %7500
  %7502 = fmul fast float %7501, 2.500000e-01
  %7503 = fmul fast float %7499, %7499
  %7504 = fdiv fast float %7502, %7503
  %7505 = fsub fast float %7497, %7479
  %7506 = fmul fast float %7505, %7399
  %7507 = fmul fast float %7480, %7399
  %7508 = fadd fast float %7506, %7479
  %7509 = fsub fast float %7480, %7507
  %7510 = fmul fast float %7508, %7395
  %7511 = fmul fast float %7509, %7395
  %7512 = fmul fast float %7395, %7399
  %7513 = fmul fast float %7512, %7504
  %7514 = fmul fast float %7481, %7395
  %7515 = fmul fast float %7482, %7395
  br label %7516

; <label>:7516                                    ; preds = %7478, %7401, %7393
  %7517 = phi float [ %7510, %7478 ], [ 0.000000e+00, %7393 ], [ 0.000000e+00, %7401 ]
  %7518 = phi float [ %7511, %7478 ], [ 0.000000e+00, %7393 ], [ 0.000000e+00, %7401 ]
  %7519 = phi float [ %7513, %7478 ], [ 0.000000e+00, %7393 ], [ 0.000000e+00, %7401 ]
  %7520 = phi float [ %7514, %7478 ], [ 0.000000e+00, %7393 ], [ 0.000000e+00, %7401 ]
  %7521 = phi float [ %7515, %7478 ], [ 0.000000e+00, %7393 ], [ 0.000000e+00, %7401 ]
  %7522 = icmp ult i32 %7314, 256
  br i1 %7522, label %7523, label %8573, !dx.controlflow.hints !102

; <label>:7523                                    ; preds = %7516
  %7524 = icmp eq i32 %7375, 0
  br i1 %7524, label %7525, label %7615, !dx.controlflow.hints !103

; <label>:7525                                    ; preds = %7523
  %7526 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7527 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7528 = extractvalue %dx.types.ResRet.f32 %7527, 0
  %7529 = extractvalue %dx.types.ResRet.f32 %7527, 1
  %7530 = extractvalue %dx.types.ResRet.f32 %7527, 2
  %7531 = extractvalue %dx.types.ResRet.f32 %7527, 3
  %7532 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7533 = extractvalue %dx.types.ResRet.f32 %7532, 0
  %7534 = extractvalue %dx.types.ResRet.f32 %7532, 1
  %7535 = extractvalue %dx.types.ResRet.f32 %7532, 2
  %7536 = extractvalue %dx.types.ResRet.f32 %7532, 3
  %7537 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7538 = extractvalue %dx.types.ResRet.f32 %7537, 0
  %7539 = extractvalue %dx.types.ResRet.f32 %7537, 1
  %7540 = extractvalue %dx.types.ResRet.f32 %7537, 2
  %7541 = extractvalue %dx.types.ResRet.f32 %7537, 3
  %7542 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7543 = extractvalue %dx.types.ResRet.f32 %7542, 0
  %7544 = extractvalue %dx.types.ResRet.f32 %7542, 1
  %7545 = extractvalue %dx.types.ResRet.f32 %7542, 2
  %7546 = extractvalue %dx.types.ResRet.f32 %7542, 3
  %7547 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7548 = extractvalue %dx.types.ResRet.f32 %7547, 0
  %7549 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7550 = extractvalue %dx.types.ResRet.i32 %7549, 0
  %7551 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7526, i32 %7314, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7552 = extractvalue %dx.types.ResRet.f32 %7551, 0
  %7553 = fmul fast float %7528, %485
  %7554 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7533, float %7553)  ; FMad(a,b,c)
  %7555 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7538, float %7554)  ; FMad(a,b,c)
  %7556 = fadd fast float %7555, %7543
  %7557 = fmul fast float %7529, %485
  %7558 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7534, float %7557)  ; FMad(a,b,c)
  %7559 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7539, float %7558)  ; FMad(a,b,c)
  %7560 = fadd fast float %7559, %7544
  %7561 = fmul fast float %7530, %485
  %7562 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7535, float %7561)  ; FMad(a,b,c)
  %7563 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7540, float %7562)  ; FMad(a,b,c)
  %7564 = fadd fast float %7563, %7545
  %7565 = fmul fast float %7531, %485
  %7566 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7536, float %7565)  ; FMad(a,b,c)
  %7567 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7541, float %7566)  ; FMad(a,b,c)
  %7568 = fadd fast float %7567, %7546
  %7569 = fdiv fast float %7556, %7568
  %7570 = fdiv fast float %7560, %7568
  %7571 = fdiv fast float %7564, %7568
  %7572 = fmul fast float %7569, 2.000000e+00
  %7573 = fadd fast float %7572, -1.000000e+00
  %7574 = call float @dx.op.unary.f32(i32 6, float %7573)  ; FAbs(value)
  %7575 = fcmp fast ogt float %7574, 1.000000e+00
  br i1 %7575, label %8550, label %7576

; <label>:7576                                    ; preds = %7525
  %7577 = fmul fast float %7570, 2.000000e+00
  %7578 = fadd fast float %7577, -1.000000e+00
  %7579 = call float @dx.op.unary.f32(i32 6, float %7578)  ; FAbs(value)
  %7580 = fcmp fast ogt float %7579, 1.000000e+00
  %7581 = fcmp fast olt float %7568, 0.000000e+00
  %7582 = or i1 %7581, %7580
  %7583 = fcmp fast olt float %7571, 0.000000e+00
  %7584 = or i1 %7583, %7582
  br i1 %7584, label %8550, label %7585

; <label>:7585                                    ; preds = %7576
  br label %7588

; <label>:7586                                    ; preds = %7588
  %7587 = fmul fast float %7612, 0x3FD5555560000000
  br label %8550

; <label>:7588                                    ; preds = %7588, %7585
  %7589 = phi float [ %7612, %7588 ], [ 0.000000e+00, %7585 ]
  %7590 = phi i32 [ %7613, %7588 ], [ 0, %7585 ]
  %7591 = add nuw nsw i32 %7590, 40
  %7592 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %7591)  ; CBufferLoadLegacy(handle,regIndex)
  %7593 = extractvalue %dx.types.CBufRet.f32 %7592, 0
  %7594 = extractvalue %dx.types.CBufRet.f32 %7592, 1
  %7595 = fmul fast float %7593, %7548
  %7596 = fmul fast float %7594, %7548
  %7597 = call float @dx.op.dot2.f32(i32 54, float %7595, float %7596, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %7598 = fmul fast float %7596, %6285
  %7599 = fmul fast float %7595, %6286
  %7600 = fadd fast float %7597, %7569
  %7601 = fsub fast float %7570, %7599
  %7602 = fadd fast float %7601, %7598
  %7603 = uitofp i32 %7550 to float
  %7604 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7605 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7606 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7604, %dx.types.Handle %7605, float %7600, float %7602, float %7603, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7607 = extractvalue %dx.types.ResRet.f32 %7606, 0
  %7608 = fsub fast float %7571, %7607
  %7609 = fdiv fast float %7608, %7552
  %7610 = call float @dx.op.unary.f32(i32 21, float %7609)  ; Exp(value)
  %7611 = call float @dx.op.unary.f32(i32 7, float %7610)  ; Saturate(value)
  %7612 = fadd fast float %7611, %7589
  %7613 = add nuw nsw i32 %7590, 1
  %7614 = icmp eq i32 %7613, 3
  br i1 %7614, label %7586, label %7588, !llvm.loop !104

; <label>:7615                                    ; preds = %7523
  %7616 = icmp eq i32 %7375, 1
  br i1 %7616, label %7617, label %7721

; <label>:7617                                    ; preds = %7615
  %7618 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7619 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7620 = extractvalue %dx.types.ResRet.f32 %7619, 0
  %7621 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7622 = extractvalue %dx.types.ResRet.f32 %7621, 1
  %7623 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7624 = extractvalue %dx.types.ResRet.f32 %7623, 0
  %7625 = extractvalue %dx.types.ResRet.f32 %7623, 1
  %7626 = extractvalue %dx.types.ResRet.f32 %7623, 2
  %7627 = extractvalue %dx.types.ResRet.f32 %7623, 3
  %7628 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7629 = extractvalue %dx.types.ResRet.f32 %7628, 2
  %7630 = extractvalue %dx.types.ResRet.f32 %7628, 3
  %7631 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7632 = extractvalue %dx.types.ResRet.f32 %7631, 0
  %7633 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7634 = extractvalue %dx.types.ResRet.i32 %7633, 0
  %7635 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7618, i32 %7314, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7636 = extractvalue %dx.types.ResRet.f32 %7635, 0
  %7637 = fsub fast float %485, %7298
  %7638 = fsub fast float %486, %7299
  %7639 = fsub fast float %487, %7300
  %7640 = call float @dx.op.unary.f32(i32 6, float %7639)  ; FAbs(value)
  %7641 = call float @dx.op.unary.f32(i32 6, float %7638)  ; FAbs(value)
  %7642 = call float @dx.op.unary.f32(i32 6, float %7637)  ; FAbs(value)
  %7643 = call float @dx.op.binary.f32(i32 35, float %7642, float %7641)  ; FMax(a,b)
  %7644 = call float @dx.op.binary.f32(i32 35, float %7643, float %7640)  ; FMax(a,b)
  %7645 = fcmp fast ult float %7640, %7642
  %7646 = fcmp fast ult float %7640, %7641
  %7647 = or i1 %7645, %7646
  br i1 %7647, label %7651, label %7648

; <label>:7648                                    ; preds = %7617
  %7649 = fcmp fast olt float %7639, 0.000000e+00
  %7650 = select i1 %7649, float 5.000000e+00, float 4.000000e+00
  br label %7659

; <label>:7651                                    ; preds = %7617
  %7652 = fcmp fast ult float %7641, %7642
  br i1 %7652, label %7656, label %7653

; <label>:7653                                    ; preds = %7651
  %7654 = fcmp fast olt float %7638, 0.000000e+00
  %7655 = select i1 %7654, float 3.000000e+00, float 2.000000e+00
  br label %7659

; <label>:7656                                    ; preds = %7651
  %7657 = fcmp fast olt float %7637, 0.000000e+00
  %7658 = select i1 %7657, float 1.000000e+00, float 0.000000e+00
  br label %7659

; <label>:7659                                    ; preds = %7656, %7653, %7648
  %7660 = phi float [ %7650, %7648 ], [ %7655, %7653 ], [ %7658, %7656 ]
  %7661 = fptosi float %7660 to i32
  %7662 = add nsw i32 %7661, %7634
  %7663 = ashr i32 %7661, 1
  %7664 = icmp eq i32 %7663, 0
  br i1 %7664, label %7669, label %7665

; <label>:7665                                    ; preds = %7659
  %7666 = icmp eq i32 %7663, 1
  %7667 = select i1 %7666, float %7637, float %7638
  %7668 = select i1 %7666, float %7639, float %7637
  br label %7669

; <label>:7669                                    ; preds = %7665, %7659
  %7670 = phi float [ %7667, %7665 ], [ %7639, %7659 ]
  %7671 = phi float [ %7668, %7665 ], [ %7638, %7659 ]
  %7672 = and i32 %7661, 1
  %7673 = icmp ne i32 %7672, 0
  %7674 = select i1 %7673, float %7671, float %7670
  %7675 = select i1 %7673, float %7670, float %7671
  %7676 = fsub fast float -0.000000e+00, %7644
  %7677 = fmul fast float %7674, %7620
  %7678 = fmul fast float %7624, %7676
  %7679 = fadd fast float %7677, %7678
  %7680 = fmul fast float %7675, %7622
  %7681 = fmul fast float %7625, %7676
  %7682 = fadd fast float %7680, %7681
  %7683 = fmul fast float %7626, %7676
  %7684 = fadd fast float %7683, %7629
  %7685 = fmul fast float %7627, %7676
  %7686 = fadd fast float %7685, %7630
  %7687 = fdiv fast float %7679, %7686
  %7688 = fdiv fast float %7682, %7686
  %7689 = fdiv fast float %7684, %7686
  %7690 = fcmp fast ogt float %7689, 1.000000e+00
  br i1 %7690, label %8550, label %7691, !dx.controlflow.hints !105

; <label>:7691                                    ; preds = %7669
  br label %7694

; <label>:7692                                    ; preds = %7694
  %7693 = fmul fast float %7718, 0x3FD5555560000000
  br label %8550

; <label>:7694                                    ; preds = %7694, %7691
  %7695 = phi float [ %7718, %7694 ], [ 0.000000e+00, %7691 ]
  %7696 = phi i32 [ %7719, %7694 ], [ 0, %7691 ]
  %7697 = add nuw nsw i32 %7696, 40
  %7698 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %7697)  ; CBufferLoadLegacy(handle,regIndex)
  %7699 = extractvalue %dx.types.CBufRet.f32 %7698, 0
  %7700 = extractvalue %dx.types.CBufRet.f32 %7698, 1
  %7701 = fmul fast float %7699, %7632
  %7702 = fmul fast float %7700, %7632
  %7703 = call float @dx.op.dot2.f32(i32 54, float %7701, float %7702, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %7704 = fmul fast float %7702, %6285
  %7705 = fmul fast float %7701, %6286
  %7706 = fadd fast float %7703, %7687
  %7707 = fsub fast float %7688, %7705
  %7708 = fadd fast float %7707, %7704
  %7709 = uitofp i32 %7662 to float
  %7710 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7711 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7712 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7710, %dx.types.Handle %7711, float %7706, float %7708, float %7709, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7713 = extractvalue %dx.types.ResRet.f32 %7712, 0
  %7714 = fsub fast float %7689, %7713
  %7715 = fdiv fast float %7714, %7636
  %7716 = call float @dx.op.unary.f32(i32 21, float %7715)  ; Exp(value)
  %7717 = call float @dx.op.unary.f32(i32 7, float %7716)  ; Saturate(value)
  %7718 = fadd fast float %7717, %7695
  %7719 = add nuw nsw i32 %7696, 1
  %7720 = icmp eq i32 %7719, 3
  br i1 %7720, label %7692, label %7694, !llvm.loop !106

; <label>:7721                                    ; preds = %7615
  %7722 = icmp eq i32 %7375, 3
  br i1 %7722, label %7723, label %7873

; <label>:7723                                    ; preds = %7721
  %7724 = add i32 %7314, 1
  %7725 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7726 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7727 = extractvalue %dx.types.ResRet.f32 %7726, 0
  %7728 = extractvalue %dx.types.ResRet.f32 %7726, 1
  %7729 = extractvalue %dx.types.ResRet.f32 %7726, 2
  %7730 = extractvalue %dx.types.ResRet.f32 %7726, 3
  %7731 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7732 = extractvalue %dx.types.ResRet.f32 %7731, 0
  %7733 = extractvalue %dx.types.ResRet.f32 %7731, 1
  %7734 = extractvalue %dx.types.ResRet.f32 %7731, 2
  %7735 = extractvalue %dx.types.ResRet.f32 %7731, 3
  %7736 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7737 = extractvalue %dx.types.ResRet.f32 %7736, 0
  %7738 = extractvalue %dx.types.ResRet.f32 %7736, 1
  %7739 = extractvalue %dx.types.ResRet.f32 %7736, 2
  %7740 = extractvalue %dx.types.ResRet.f32 %7736, 3
  %7741 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7742 = extractvalue %dx.types.ResRet.f32 %7741, 0
  %7743 = extractvalue %dx.types.ResRet.f32 %7741, 1
  %7744 = extractvalue %dx.types.ResRet.f32 %7741, 2
  %7745 = extractvalue %dx.types.ResRet.f32 %7741, 3
  %7746 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7747 = extractvalue %dx.types.ResRet.f32 %7746, 0
  %7748 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7749 = extractvalue %dx.types.ResRet.i32 %7748, 0
  %7750 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7724, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7751 = extractvalue %dx.types.ResRet.f32 %7750, 0
  %7752 = fmul fast float %7727, %485
  %7753 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7732, float %7752)  ; FMad(a,b,c)
  %7754 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7737, float %7753)  ; FMad(a,b,c)
  %7755 = fadd fast float %7754, %7742
  %7756 = fmul fast float %7728, %485
  %7757 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7733, float %7756)  ; FMad(a,b,c)
  %7758 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7738, float %7757)  ; FMad(a,b,c)
  %7759 = fadd fast float %7758, %7743
  %7760 = fmul fast float %7729, %485
  %7761 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7734, float %7760)  ; FMad(a,b,c)
  %7762 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7739, float %7761)  ; FMad(a,b,c)
  %7763 = fadd fast float %7762, %7744
  %7764 = fmul fast float %7730, %485
  %7765 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7735, float %7764)  ; FMad(a,b,c)
  %7766 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7740, float %7765)  ; FMad(a,b,c)
  %7767 = fadd fast float %7766, %7745
  %7768 = fdiv fast float %7755, %7767
  %7769 = fdiv fast float %7759, %7767
  %7770 = fdiv fast float %7763, %7767
  %7771 = fmul fast float %7769, 2.000000e+00
  %7772 = fadd fast float %7771, -1.000000e+00
  %7773 = call float @dx.op.unary.f32(i32 6, float %7772)  ; FAbs(value)
  %7774 = fmul fast float %7768, 2.000000e+00
  %7775 = fadd fast float %7774, -1.000000e+00
  %7776 = call float @dx.op.unary.f32(i32 6, float %7775)  ; FAbs(value)
  %7777 = call float @dx.op.binary.f32(i32 35, float %7776, float %7773)  ; FMax(a,b)
  %7778 = fmul fast float %6286, %6285
  %7779 = call float @dx.op.unary.f32(i32 6, float %7778)  ; FAbs(value)
  %7780 = fmul fast float %7779, 0x3FC99999A0000000
  %7781 = fsub fast float 1.000000e+00, %7780
  %7782 = fcmp fast ogt float %7777, %7781
  br i1 %7782, label %7783, label %7825

; <label>:7783                                    ; preds = %7723
  %7784 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7785 = extractvalue %dx.types.ResRet.f32 %7784, 0
  %7786 = extractvalue %dx.types.ResRet.f32 %7784, 1
  %7787 = extractvalue %dx.types.ResRet.f32 %7784, 2
  %7788 = extractvalue %dx.types.ResRet.f32 %7784, 3
  %7789 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7790 = extractvalue %dx.types.ResRet.f32 %7789, 0
  %7791 = extractvalue %dx.types.ResRet.f32 %7789, 1
  %7792 = extractvalue %dx.types.ResRet.f32 %7789, 2
  %7793 = extractvalue %dx.types.ResRet.f32 %7789, 3
  %7794 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7795 = extractvalue %dx.types.ResRet.f32 %7794, 0
  %7796 = extractvalue %dx.types.ResRet.f32 %7794, 1
  %7797 = extractvalue %dx.types.ResRet.f32 %7794, 2
  %7798 = extractvalue %dx.types.ResRet.f32 %7794, 3
  %7799 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7725, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7800 = extractvalue %dx.types.ResRet.f32 %7799, 0
  %7801 = extractvalue %dx.types.ResRet.f32 %7799, 1
  %7802 = extractvalue %dx.types.ResRet.f32 %7799, 2
  %7803 = extractvalue %dx.types.ResRet.f32 %7799, 3
  %7804 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7725, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7805 = extractvalue %dx.types.ResRet.i32 %7804, 0
  %7806 = fmul fast float %7785, %485
  %7807 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7790, float %7806)  ; FMad(a,b,c)
  %7808 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7795, float %7807)  ; FMad(a,b,c)
  %7809 = fadd fast float %7808, %7800
  %7810 = fmul fast float %7786, %485
  %7811 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7791, float %7810)  ; FMad(a,b,c)
  %7812 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7796, float %7811)  ; FMad(a,b,c)
  %7813 = fadd fast float %7812, %7801
  %7814 = fmul fast float %7787, %485
  %7815 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7792, float %7814)  ; FMad(a,b,c)
  %7816 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7797, float %7815)  ; FMad(a,b,c)
  %7817 = fadd fast float %7816, %7802
  %7818 = fmul fast float %7788, %485
  %7819 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7793, float %7818)  ; FMad(a,b,c)
  %7820 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7798, float %7819)  ; FMad(a,b,c)
  %7821 = fadd fast float %7820, %7803
  %7822 = fdiv fast float %7809, %7821
  %7823 = fdiv fast float %7813, %7821
  %7824 = fdiv fast float %7817, %7821
  br label %7825

; <label>:7825                                    ; preds = %7783, %7723
  %7826 = phi i32 [ %7805, %7783 ], [ %7749, %7723 ]
  %7827 = phi float [ %7822, %7783 ], [ %7768, %7723 ]
  %7828 = phi float [ %7823, %7783 ], [ %7769, %7723 ]
  %7829 = phi float [ %7824, %7783 ], [ %7770, %7723 ]
  %7830 = phi float [ %7821, %7783 ], [ %7767, %7723 ]
  %7831 = fmul fast float %7828, 2.000000e+00
  %7832 = fadd fast float %7831, -1.000000e+00
  %7833 = call float @dx.op.unary.f32(i32 6, float %7832)  ; FAbs(value)
  %7834 = fmul fast float %7827, 2.000000e+00
  %7835 = fadd fast float %7834, -1.000000e+00
  %7836 = call float @dx.op.unary.f32(i32 6, float %7835)  ; FAbs(value)
  %7837 = call float @dx.op.binary.f32(i32 35, float %7836, float %7833)  ; FMax(a,b)
  %7838 = fcmp fast ogt float %7837, 1.000000e+00
  %7839 = fcmp fast olt float %7830, 0.000000e+00
  %7840 = or i1 %7839, %7838
  %7841 = fcmp fast olt float %7829, 0.000000e+00
  %7842 = or i1 %7841, %7840
  br i1 %7842, label %8550, label %7843

; <label>:7843                                    ; preds = %7825
  br label %7846

; <label>:7844                                    ; preds = %7846
  %7845 = fmul fast float %7870, 0x3FD5555560000000
  br label %8550

; <label>:7846                                    ; preds = %7846, %7843
  %7847 = phi float [ %7870, %7846 ], [ 0.000000e+00, %7843 ]
  %7848 = phi i32 [ %7871, %7846 ], [ 0, %7843 ]
  %7849 = add nuw nsw i32 %7848, 40
  %7850 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %7849)  ; CBufferLoadLegacy(handle,regIndex)
  %7851 = extractvalue %dx.types.CBufRet.f32 %7850, 0
  %7852 = extractvalue %dx.types.CBufRet.f32 %7850, 1
  %7853 = fmul fast float %7851, %7747
  %7854 = fmul fast float %7852, %7747
  %7855 = call float @dx.op.dot2.f32(i32 54, float %7853, float %7854, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %7856 = fmul fast float %7854, %6285
  %7857 = fmul fast float %7853, %6286
  %7858 = fadd fast float %7855, %7827
  %7859 = fsub fast float %7828, %7857
  %7860 = fadd fast float %7859, %7856
  %7861 = uitofp i32 %7826 to float
  %7862 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7863 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7864 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7862, %dx.types.Handle %7863, float %7858, float %7860, float %7861, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7865 = extractvalue %dx.types.ResRet.f32 %7864, 0
  %7866 = fsub fast float %7829, %7865
  %7867 = fdiv fast float %7866, %7751
  %7868 = call float @dx.op.unary.f32(i32 21, float %7867)  ; Exp(value)
  %7869 = call float @dx.op.unary.f32(i32 7, float %7868)  ; Saturate(value)
  %7870 = fadd fast float %7869, %7847
  %7871 = add nuw nsw i32 %7848, 1
  %7872 = icmp eq i32 %7871, 3
  br i1 %7872, label %7844, label %7846, !llvm.loop !107

; <label>:7873                                    ; preds = %7721
  %7874 = icmp eq i32 %7375, 4
  br i1 %7874, label %7875, label %7956

; <label>:7875                                    ; preds = %7873
  %7876 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7877 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7878 = extractvalue %dx.types.ResRet.f32 %7877, 0
  %7879 = extractvalue %dx.types.ResRet.f32 %7877, 1
  %7880 = extractvalue %dx.types.ResRet.f32 %7877, 2
  %7881 = extractvalue %dx.types.ResRet.f32 %7877, 3
  %7882 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7883 = extractvalue %dx.types.ResRet.f32 %7882, 0
  %7884 = extractvalue %dx.types.ResRet.f32 %7882, 1
  %7885 = extractvalue %dx.types.ResRet.f32 %7882, 2
  %7886 = extractvalue %dx.types.ResRet.f32 %7882, 3
  %7887 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7888 = extractvalue %dx.types.ResRet.f32 %7887, 0
  %7889 = extractvalue %dx.types.ResRet.f32 %7887, 1
  %7890 = extractvalue %dx.types.ResRet.f32 %7887, 2
  %7891 = extractvalue %dx.types.ResRet.f32 %7887, 3
  %7892 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7893 = extractvalue %dx.types.ResRet.f32 %7892, 0
  %7894 = extractvalue %dx.types.ResRet.f32 %7892, 1
  %7895 = extractvalue %dx.types.ResRet.f32 %7892, 2
  %7896 = extractvalue %dx.types.ResRet.f32 %7892, 3
  %7897 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7898 = extractvalue %dx.types.ResRet.f32 %7897, 0
  %7899 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7900 = extractvalue %dx.types.ResRet.i32 %7899, 0
  %7901 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7876, i32 %7314, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7902 = extractvalue %dx.types.ResRet.f32 %7901, 0
  %7903 = fmul fast float %7878, %485
  %7904 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7883, float %7903)  ; FMad(a,b,c)
  %7905 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7888, float %7904)  ; FMad(a,b,c)
  %7906 = fadd fast float %7905, %7893
  %7907 = fmul fast float %7879, %485
  %7908 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7884, float %7907)  ; FMad(a,b,c)
  %7909 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7889, float %7908)  ; FMad(a,b,c)
  %7910 = fadd fast float %7909, %7894
  %7911 = fmul fast float %7880, %485
  %7912 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7885, float %7911)  ; FMad(a,b,c)
  %7913 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7890, float %7912)  ; FMad(a,b,c)
  %7914 = fadd fast float %7913, %7895
  %7915 = fmul fast float %7881, %485
  %7916 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7886, float %7915)  ; FMad(a,b,c)
  %7917 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7891, float %7916)  ; FMad(a,b,c)
  %7918 = fadd fast float %7917, %7896
  %7919 = fdiv fast float %7906, %7918
  %7920 = fdiv fast float %7910, %7918
  %7921 = fdiv fast float %7914, %7918
  %7922 = fmul fast float %7919, 2.000000e+00
  %7923 = fadd fast float %7922, -1.000000e+00
  %7924 = call float @dx.op.unary.f32(i32 6, float %7923)  ; FAbs(value)
  %7925 = fcmp fast ogt float %7924, 1.000000e+00
  br i1 %7925, label %8550, label %7926

; <label>:7926                                    ; preds = %7875
  %7927 = fmul fast float %7920, 2.000000e+00
  %7928 = fadd fast float %7927, -1.000000e+00
  %7929 = call float @dx.op.unary.f32(i32 6, float %7928)  ; FAbs(value)
  %7930 = fcmp fast ogt float %7929, 1.000000e+00
  %7931 = fcmp fast olt float %7918, 0.000000e+00
  %7932 = or i1 %7931, %7930
  %7933 = fcmp fast olt float %7921, 0.000000e+00
  %7934 = or i1 %7933, %7932
  br i1 %7934, label %8550, label %7935

; <label>:7935                                    ; preds = %7926
  %7936 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7937 = extractvalue %dx.types.CBufRet.f32 %7936, 0
  %7938 = extractvalue %dx.types.CBufRet.f32 %7936, 1
  %7939 = fmul fast float %7937, %7898
  %7940 = fmul fast float %7938, %7898
  %7941 = call float @dx.op.dot2.f32(i32 54, float %7939, float %7940, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %7942 = fmul fast float %7940, %6285
  %7943 = fmul fast float %7939, %6286
  %7944 = fadd fast float %7941, %7919
  %7945 = fsub fast float %7920, %7943
  %7946 = fadd fast float %7945, %7942
  %7947 = uitofp i32 %7900 to float
  %7948 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7949 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7950 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7948, %dx.types.Handle %7949, float %7944, float %7946, float %7947, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7951 = extractvalue %dx.types.ResRet.f32 %7950, 0
  %7952 = fsub fast float %7921, %7951
  %7953 = fdiv fast float %7952, %7902
  %7954 = call float @dx.op.unary.f32(i32 21, float %7953)  ; Exp(value)
  %7955 = call float @dx.op.unary.f32(i32 7, float %7954)  ; Saturate(value)
  br label %8550

; <label>:7956                                    ; preds = %7873
  %7957 = icmp eq i32 %7375, 5
  br i1 %7957, label %7958, label %8053

; <label>:7958                                    ; preds = %7956
  %7959 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7960 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7961 = extractvalue %dx.types.ResRet.f32 %7960, 0
  %7962 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7963 = extractvalue %dx.types.ResRet.f32 %7962, 1
  %7964 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7965 = extractvalue %dx.types.ResRet.f32 %7964, 0
  %7966 = extractvalue %dx.types.ResRet.f32 %7964, 1
  %7967 = extractvalue %dx.types.ResRet.f32 %7964, 2
  %7968 = extractvalue %dx.types.ResRet.f32 %7964, 3
  %7969 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7970 = extractvalue %dx.types.ResRet.f32 %7969, 2
  %7971 = extractvalue %dx.types.ResRet.f32 %7969, 3
  %7972 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7973 = extractvalue %dx.types.ResRet.f32 %7972, 0
  %7974 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7975 = extractvalue %dx.types.ResRet.i32 %7974, 0
  %7976 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7959, i32 %7314, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7977 = extractvalue %dx.types.ResRet.f32 %7976, 0
  %7978 = fsub fast float %485, %7298
  %7979 = fsub fast float %486, %7299
  %7980 = fsub fast float %487, %7300
  %7981 = call float @dx.op.unary.f32(i32 6, float %7980)  ; FAbs(value)
  %7982 = call float @dx.op.unary.f32(i32 6, float %7979)  ; FAbs(value)
  %7983 = call float @dx.op.unary.f32(i32 6, float %7978)  ; FAbs(value)
  %7984 = call float @dx.op.binary.f32(i32 35, float %7983, float %7982)  ; FMax(a,b)
  %7985 = call float @dx.op.binary.f32(i32 35, float %7984, float %7981)  ; FMax(a,b)
  %7986 = fcmp fast ult float %7981, %7983
  %7987 = fcmp fast ult float %7981, %7982
  %7988 = or i1 %7986, %7987
  br i1 %7988, label %7992, label %7989

; <label>:7989                                    ; preds = %7958
  %7990 = fcmp fast olt float %7980, 0.000000e+00
  %7991 = select i1 %7990, float 5.000000e+00, float 4.000000e+00
  br label %8000

; <label>:7992                                    ; preds = %7958
  %7993 = fcmp fast ult float %7982, %7983
  br i1 %7993, label %7997, label %7994

; <label>:7994                                    ; preds = %7992
  %7995 = fcmp fast olt float %7979, 0.000000e+00
  %7996 = select i1 %7995, float 3.000000e+00, float 2.000000e+00
  br label %8000

; <label>:7997                                    ; preds = %7992
  %7998 = fcmp fast olt float %7978, 0.000000e+00
  %7999 = select i1 %7998, float 1.000000e+00, float 0.000000e+00
  br label %8000

; <label>:8000                                    ; preds = %7997, %7994, %7989
  %8001 = phi float [ %7991, %7989 ], [ %7996, %7994 ], [ %7999, %7997 ]
  %8002 = fptosi float %8001 to i32
  %8003 = add nsw i32 %8002, %7975
  %8004 = ashr i32 %8002, 1
  %8005 = icmp eq i32 %8004, 0
  br i1 %8005, label %8010, label %8006

; <label>:8006                                    ; preds = %8000
  %8007 = icmp eq i32 %8004, 1
  %8008 = select i1 %8007, float %7978, float %7979
  %8009 = select i1 %8007, float %7980, float %7978
  br label %8010

; <label>:8010                                    ; preds = %8006, %8000
  %8011 = phi float [ %8008, %8006 ], [ %7980, %8000 ]
  %8012 = phi float [ %8009, %8006 ], [ %7979, %8000 ]
  %8013 = and i32 %8002, 1
  %8014 = icmp ne i32 %8013, 0
  %8015 = fsub fast float -0.000000e+00, %7985
  %8016 = fmul fast float %7967, %8015
  %8017 = fadd fast float %8016, %7970
  %8018 = fmul fast float %7968, %8015
  %8019 = fadd fast float %8018, %7971
  %8020 = fdiv fast float %8017, %8019
  %8021 = fcmp fast ogt float %8020, 1.000000e+00
  br i1 %8021, label %8550, label %8022, !dx.controlflow.hints !108

; <label>:8022                                    ; preds = %8010
  %8023 = select i1 %8014, float %8011, float %8012
  %8024 = fmul fast float %8023, %7963
  %8025 = fmul fast float %7966, %8015
  %8026 = fadd fast float %8024, %8025
  %8027 = fdiv fast float %8026, %8019
  %8028 = select i1 %8014, float %8012, float %8011
  %8029 = fmul fast float %8028, %7961
  %8030 = fmul fast float %7965, %8015
  %8031 = fadd fast float %8029, %8030
  %8032 = fdiv fast float %8031, %8019
  %8033 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8034 = extractvalue %dx.types.CBufRet.f32 %8033, 0
  %8035 = extractvalue %dx.types.CBufRet.f32 %8033, 1
  %8036 = fmul fast float %8034, %7973
  %8037 = fmul fast float %8035, %7973
  %8038 = call float @dx.op.dot2.f32(i32 54, float %8036, float %8037, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %8039 = fmul fast float %8037, %6285
  %8040 = fmul fast float %8036, %6286
  %8041 = fadd fast float %8038, %8032
  %8042 = fsub fast float %8027, %8040
  %8043 = fadd fast float %8042, %8039
  %8044 = uitofp i32 %8003 to float
  %8045 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8046 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8047 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8045, %dx.types.Handle %8046, float %8041, float %8043, float %8044, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8048 = extractvalue %dx.types.ResRet.f32 %8047, 0
  %8049 = fsub fast float %8020, %8048
  %8050 = fdiv fast float %8049, %7977
  %8051 = call float @dx.op.unary.f32(i32 21, float %8050)  ; Exp(value)
  %8052 = call float @dx.op.unary.f32(i32 7, float %8051)  ; Saturate(value)
  br label %8550

; <label>:8053                                    ; preds = %7956
  %8054 = icmp eq i32 %7375, 7
  br i1 %8054, label %8055, label %8196

; <label>:8055                                    ; preds = %8053
  %8056 = add i32 %7314, 1
  %8057 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8058 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8059 = extractvalue %dx.types.ResRet.f32 %8058, 0
  %8060 = extractvalue %dx.types.ResRet.f32 %8058, 1
  %8061 = extractvalue %dx.types.ResRet.f32 %8058, 2
  %8062 = extractvalue %dx.types.ResRet.f32 %8058, 3
  %8063 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8064 = extractvalue %dx.types.ResRet.f32 %8063, 0
  %8065 = extractvalue %dx.types.ResRet.f32 %8063, 1
  %8066 = extractvalue %dx.types.ResRet.f32 %8063, 2
  %8067 = extractvalue %dx.types.ResRet.f32 %8063, 3
  %8068 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8069 = extractvalue %dx.types.ResRet.f32 %8068, 0
  %8070 = extractvalue %dx.types.ResRet.f32 %8068, 1
  %8071 = extractvalue %dx.types.ResRet.f32 %8068, 2
  %8072 = extractvalue %dx.types.ResRet.f32 %8068, 3
  %8073 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8074 = extractvalue %dx.types.ResRet.f32 %8073, 0
  %8075 = extractvalue %dx.types.ResRet.f32 %8073, 1
  %8076 = extractvalue %dx.types.ResRet.f32 %8073, 2
  %8077 = extractvalue %dx.types.ResRet.f32 %8073, 3
  %8078 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8079 = extractvalue %dx.types.ResRet.f32 %8078, 0
  %8080 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8081 = extractvalue %dx.types.ResRet.i32 %8080, 0
  %8082 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %8056, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8083 = extractvalue %dx.types.ResRet.f32 %8082, 0
  %8084 = fmul fast float %8059, %485
  %8085 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8064, float %8084)  ; FMad(a,b,c)
  %8086 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8069, float %8085)  ; FMad(a,b,c)
  %8087 = fadd fast float %8086, %8074
  %8088 = fmul fast float %8060, %485
  %8089 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8065, float %8088)  ; FMad(a,b,c)
  %8090 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8070, float %8089)  ; FMad(a,b,c)
  %8091 = fadd fast float %8090, %8075
  %8092 = fmul fast float %8061, %485
  %8093 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8066, float %8092)  ; FMad(a,b,c)
  %8094 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8071, float %8093)  ; FMad(a,b,c)
  %8095 = fadd fast float %8094, %8076
  %8096 = fmul fast float %8062, %485
  %8097 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8067, float %8096)  ; FMad(a,b,c)
  %8098 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8072, float %8097)  ; FMad(a,b,c)
  %8099 = fadd fast float %8098, %8077
  %8100 = fdiv fast float %8087, %8099
  %8101 = fdiv fast float %8091, %8099
  %8102 = fdiv fast float %8095, %8099
  %8103 = fmul fast float %8101, 2.000000e+00
  %8104 = fadd fast float %8103, -1.000000e+00
  %8105 = call float @dx.op.unary.f32(i32 6, float %8104)  ; FAbs(value)
  %8106 = fmul fast float %8100, 2.000000e+00
  %8107 = fadd fast float %8106, -1.000000e+00
  %8108 = call float @dx.op.unary.f32(i32 6, float %8107)  ; FAbs(value)
  %8109 = call float @dx.op.binary.f32(i32 35, float %8108, float %8105)  ; FMax(a,b)
  %8110 = fmul fast float %6286, %6285
  %8111 = call float @dx.op.unary.f32(i32 6, float %8110)  ; FAbs(value)
  %8112 = fmul fast float %8111, 0x3FC99999A0000000
  %8113 = fsub fast float 1.000000e+00, %8112
  %8114 = fcmp fast ogt float %8109, %8113
  br i1 %8114, label %8115, label %8157

; <label>:8115                                    ; preds = %8055
  %8116 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8117 = extractvalue %dx.types.ResRet.f32 %8116, 0
  %8118 = extractvalue %dx.types.ResRet.f32 %8116, 1
  %8119 = extractvalue %dx.types.ResRet.f32 %8116, 2
  %8120 = extractvalue %dx.types.ResRet.f32 %8116, 3
  %8121 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8122 = extractvalue %dx.types.ResRet.f32 %8121, 0
  %8123 = extractvalue %dx.types.ResRet.f32 %8121, 1
  %8124 = extractvalue %dx.types.ResRet.f32 %8121, 2
  %8125 = extractvalue %dx.types.ResRet.f32 %8121, 3
  %8126 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8127 = extractvalue %dx.types.ResRet.f32 %8126, 0
  %8128 = extractvalue %dx.types.ResRet.f32 %8126, 1
  %8129 = extractvalue %dx.types.ResRet.f32 %8126, 2
  %8130 = extractvalue %dx.types.ResRet.f32 %8126, 3
  %8131 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8057, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8132 = extractvalue %dx.types.ResRet.f32 %8131, 0
  %8133 = extractvalue %dx.types.ResRet.f32 %8131, 1
  %8134 = extractvalue %dx.types.ResRet.f32 %8131, 2
  %8135 = extractvalue %dx.types.ResRet.f32 %8131, 3
  %8136 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8057, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8137 = extractvalue %dx.types.ResRet.i32 %8136, 0
  %8138 = fmul fast float %8117, %485
  %8139 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8122, float %8138)  ; FMad(a,b,c)
  %8140 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8127, float %8139)  ; FMad(a,b,c)
  %8141 = fadd fast float %8140, %8132
  %8142 = fmul fast float %8118, %485
  %8143 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8123, float %8142)  ; FMad(a,b,c)
  %8144 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8128, float %8143)  ; FMad(a,b,c)
  %8145 = fadd fast float %8144, %8133
  %8146 = fmul fast float %8119, %485
  %8147 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8124, float %8146)  ; FMad(a,b,c)
  %8148 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8129, float %8147)  ; FMad(a,b,c)
  %8149 = fadd fast float %8148, %8134
  %8150 = fmul fast float %8120, %485
  %8151 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8125, float %8150)  ; FMad(a,b,c)
  %8152 = call float @dx.op.tertiary.f32(i32 46, float %487, float %8130, float %8151)  ; FMad(a,b,c)
  %8153 = fadd fast float %8152, %8135
  %8154 = fdiv fast float %8141, %8153
  %8155 = fdiv fast float %8145, %8153
  %8156 = fdiv fast float %8149, %8153
  br label %8157

; <label>:8157                                    ; preds = %8115, %8055
  %8158 = phi float [ %8154, %8115 ], [ %8100, %8055 ]
  %8159 = phi float [ %8155, %8115 ], [ %8101, %8055 ]
  %8160 = phi float [ %8156, %8115 ], [ %8102, %8055 ]
  %8161 = phi float [ %8153, %8115 ], [ %8099, %8055 ]
  %8162 = phi i32 [ %8137, %8115 ], [ %8081, %8055 ]
  %8163 = fmul fast float %8159, 2.000000e+00
  %8164 = fadd fast float %8163, -1.000000e+00
  %8165 = call float @dx.op.unary.f32(i32 6, float %8164)  ; FAbs(value)
  %8166 = fmul fast float %8158, 2.000000e+00
  %8167 = fadd fast float %8166, -1.000000e+00
  %8168 = call float @dx.op.unary.f32(i32 6, float %8167)  ; FAbs(value)
  %8169 = call float @dx.op.binary.f32(i32 35, float %8168, float %8165)  ; FMax(a,b)
  %8170 = fcmp fast ogt float %8169, 1.000000e+00
  %8171 = fcmp fast olt float %8161, 0.000000e+00
  %8172 = or i1 %8171, %8170
  %8173 = fcmp fast olt float %8160, 0.000000e+00
  %8174 = or i1 %8173, %8172
  br i1 %8174, label %8550, label %8175

; <label>:8175                                    ; preds = %8157
  %8176 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8177 = extractvalue %dx.types.CBufRet.f32 %8176, 0
  %8178 = extractvalue %dx.types.CBufRet.f32 %8176, 1
  %8179 = fmul fast float %8177, %8079
  %8180 = fmul fast float %8178, %8079
  %8181 = call float @dx.op.dot2.f32(i32 54, float %8179, float %8180, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %8182 = fmul fast float %8180, %6285
  %8183 = fmul fast float %8179, %6286
  %8184 = fadd fast float %8181, %8158
  %8185 = fsub fast float %8159, %8183
  %8186 = fadd fast float %8185, %8182
  %8187 = uitofp i32 %8162 to float
  %8188 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8189 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8190 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8188, %dx.types.Handle %8189, float %8184, float %8186, float %8187, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8191 = extractvalue %dx.types.ResRet.f32 %8190, 0
  %8192 = fsub fast float %8160, %8191
  %8193 = fdiv fast float %8192, %8083
  %8194 = call float @dx.op.unary.f32(i32 21, float %8193)  ; Exp(value)
  %8195 = call float @dx.op.unary.f32(i32 7, float %8194)  ; Saturate(value)
  br label %8550

; <label>:8196                                    ; preds = %8053
  %8197 = icmp eq i32 %7375, 16
  br i1 %8197, label %8198, label %8342

; <label>:8198                                    ; preds = %8196
  %8199 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8200 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8201 = extractvalue %dx.types.ResRet.f32 %8200, 0
  %8202 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8203 = extractvalue %dx.types.ResRet.f32 %8202, 1
  %8204 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8205 = extractvalue %dx.types.ResRet.f32 %8204, 0
  %8206 = extractvalue %dx.types.ResRet.f32 %8204, 1
  %8207 = extractvalue %dx.types.ResRet.f32 %8204, 2
  %8208 = extractvalue %dx.types.ResRet.f32 %8204, 3
  %8209 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8210 = extractvalue %dx.types.ResRet.f32 %8209, 2
  %8211 = extractvalue %dx.types.ResRet.f32 %8209, 3
  %8212 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8213 = extractvalue %dx.types.ResRet.f32 %8212, 0
  %8214 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8215 = extractvalue %dx.types.ResRet.i32 %8214, 0
  %8216 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8199, i32 %7314, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8217 = extractvalue %dx.types.ResRet.f32 %8216, 0
  %8218 = fsub fast float %485, %7298
  %8219 = fsub fast float %486, %7299
  %8220 = fsub fast float %487, %7300
  %8221 = call float @dx.op.unary.f32(i32 6, float %8220)  ; FAbs(value)
  %8222 = call float @dx.op.unary.f32(i32 6, float %8219)  ; FAbs(value)
  %8223 = call float @dx.op.unary.f32(i32 6, float %8218)  ; FAbs(value)
  %8224 = call float @dx.op.binary.f32(i32 35, float %8223, float %8222)  ; FMax(a,b)
  %8225 = call float @dx.op.binary.f32(i32 35, float %8224, float %8221)  ; FMax(a,b)
  %8226 = fcmp fast ult float %8221, %8223
  %8227 = fcmp fast ult float %8221, %8222
  %8228 = or i1 %8226, %8227
  br i1 %8228, label %8232, label %8229

; <label>:8229                                    ; preds = %8198
  %8230 = fcmp fast olt float %8220, 0.000000e+00
  %8231 = select i1 %8230, float 5.000000e+00, float 4.000000e+00
  br label %8240

; <label>:8232                                    ; preds = %8198
  %8233 = fcmp fast ult float %8222, %8223
  br i1 %8233, label %8237, label %8234

; <label>:8234                                    ; preds = %8232
  %8235 = fcmp fast olt float %8219, 0.000000e+00
  %8236 = select i1 %8235, float 3.000000e+00, float 2.000000e+00
  br label %8240

; <label>:8237                                    ; preds = %8232
  %8238 = fcmp fast olt float %8218, 0.000000e+00
  %8239 = select i1 %8238, float 1.000000e+00, float 0.000000e+00
  br label %8240

; <label>:8240                                    ; preds = %8237, %8234, %8229
  %8241 = phi float [ %8231, %8229 ], [ %8236, %8234 ], [ %8239, %8237 ]
  %8242 = fptosi float %8241 to i32
  %8243 = add nsw i32 %8242, %8215
  %8244 = ashr i32 %8242, 1
  %8245 = icmp eq i32 %8244, 0
  br i1 %8245, label %8250, label %8246

; <label>:8246                                    ; preds = %8240
  %8247 = icmp eq i32 %8244, 1
  %8248 = select i1 %8247, float %8218, float %8219
  %8249 = select i1 %8247, float %8220, float %8218
  br label %8250

; <label>:8250                                    ; preds = %8246, %8240
  %8251 = phi float [ %8248, %8246 ], [ %8220, %8240 ]
  %8252 = phi float [ %8249, %8246 ], [ %8219, %8240 ]
  %8253 = and i32 %8242, 1
  %8254 = icmp ne i32 %8253, 0
  %8255 = fsub fast float -0.000000e+00, %8225
  %8256 = fmul fast float %8207, %8255
  %8257 = fadd fast float %8256, %8210
  %8258 = fmul fast float %8208, %8255
  %8259 = fadd fast float %8258, %8211
  %8260 = fdiv fast float %8257, %8259
  %8261 = fcmp fast ogt float %8260, 1.000000e+00
  br i1 %8261, label %8293, label %8262, !dx.controlflow.hints !108

; <label>:8262                                    ; preds = %8250
  %8263 = select i1 %8254, float %8251, float %8252
  %8264 = fmul fast float %8263, %8203
  %8265 = fmul fast float %8206, %8255
  %8266 = fadd fast float %8264, %8265
  %8267 = fdiv fast float %8266, %8259
  %8268 = select i1 %8254, float %8252, float %8251
  %8269 = fmul fast float %8268, %8201
  %8270 = fmul fast float %8205, %8255
  %8271 = fadd fast float %8269, %8270
  %8272 = fdiv fast float %8271, %8259
  %8273 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8274 = extractvalue %dx.types.CBufRet.f32 %8273, 0
  %8275 = extractvalue %dx.types.CBufRet.f32 %8273, 1
  %8276 = fmul fast float %8274, %8213
  %8277 = fmul fast float %8275, %8213
  %8278 = call float @dx.op.dot2.f32(i32 54, float %8276, float %8277, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %8279 = fmul fast float %8277, %6285
  %8280 = fmul fast float %8276, %6286
  %8281 = fadd fast float %8278, %8272
  %8282 = fsub fast float %8267, %8280
  %8283 = fadd fast float %8282, %8279
  %8284 = uitofp i32 %8243 to float
  %8285 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8286 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8287 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8285, %dx.types.Handle %8286, float %8281, float %8283, float %8284, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8288 = extractvalue %dx.types.ResRet.f32 %8287, 0
  %8289 = fsub fast float %8260, %8288
  %8290 = fdiv fast float %8289, %8217
  %8291 = call float @dx.op.unary.f32(i32 21, float %8290)  ; Exp(value)
  %8292 = call float @dx.op.unary.f32(i32 7, float %8291)  ; Saturate(value)
  br label %8293

; <label>:8293                                    ; preds = %8262, %8250
  %8294 = phi float [ %8292, %8262 ], [ 1.000000e+00, %8250 ]
  %8295 = icmp eq i32 %7316, -1
  br i1 %8295, label %8550, label %8296

; <label>:8296                                    ; preds = %8293
  %8297 = fmul fast float %7304, %7304
  %8298 = fmul fast float %7305, %7305
  %8299 = fmul fast float %7306, %7306
  %8300 = fsub fast float 1.000000e+00, %8298
  %8301 = fsub fast float %8300, %8297
  %8302 = fsub fast float %8301, %8299
  %8303 = call float @dx.op.unary.f32(i32 7, float %8302)  ; Saturate(value)
  %8304 = call float @dx.op.unary.f32(i32 24, float %8303)  ; Sqrt(value)
  %8305 = fmul fast float %7305, %8220
  %8306 = fmul fast float %7306, %8219
  %8307 = fsub fast float %8305, %8306
  %8308 = fmul fast float %7306, %8218
  %8309 = fmul fast float %7304, %8220
  %8310 = fsub fast float %8308, %8309
  %8311 = fmul fast float %7304, %8219
  %8312 = fmul fast float %7305, %8218
  %8313 = fsub fast float %8311, %8312
  %8314 = fmul fast float %8307, 2.000000e+00
  %8315 = fmul fast float %8310, 2.000000e+00
  %8316 = fmul fast float %8313, 2.000000e+00
  %8317 = fmul fast float %8304, %8314
  %8318 = fmul fast float %8304, %8315
  %8319 = fmul fast float %8304, %8316
  %8320 = fmul fast float %8316, %7305
  %8321 = fmul fast float %8315, %7306
  %8322 = fmul fast float %8314, %7306
  %8323 = fmul fast float %8316, %7304
  %8324 = fmul fast float %8315, %7304
  %8325 = fmul fast float %8314, %7305
  %8326 = fsub fast float %8218, %8321
  %8327 = fadd fast float %8326, %8320
  %8328 = fadd fast float %8327, %8317
  %8329 = fsub fast float %8219, %8323
  %8330 = fadd fast float %8329, %8322
  %8331 = fadd fast float %8330, %8318
  %8332 = fsub fast float %8220, %8325
  %8333 = fadd fast float %8332, %8324
  %8334 = fadd fast float %8333, %8319
  %8335 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7316, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8336 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8335, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8337 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8338 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8336, %dx.types.Handle %8337, float %8328, float %8331, float %8334, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8339 = extractvalue %dx.types.ResRet.f32 %8338, 0
  %8340 = extractvalue %dx.types.ResRet.f32 %8338, 1
  %8341 = extractvalue %dx.types.ResRet.f32 %8338, 2
  br label %8550

; <label>:8342                                    ; preds = %8196
  %8343 = icmp eq i32 %7375, 12
  br i1 %8343, label %8344, label %8395

; <label>:8344                                    ; preds = %8342
  %8345 = icmp eq i32 %7316, -1
  br i1 %8345, label %8550, label %8346

; <label>:8346                                    ; preds = %8344
  %8347 = fmul fast float %7304, %7304
  %8348 = fmul fast float %7305, %7305
  %8349 = fmul fast float %7306, %7306
  %8350 = fsub fast float 1.000000e+00, %8348
  %8351 = fsub fast float %8350, %8347
  %8352 = fsub fast float %8351, %8349
  %8353 = call float @dx.op.unary.f32(i32 7, float %8352)  ; Saturate(value)
  %8354 = call float @dx.op.unary.f32(i32 24, float %8353)  ; Sqrt(value)
  %8355 = fsub fast float %485, %7298
  %8356 = fsub fast float %486, %7299
  %8357 = fsub fast float %487, %7300
  %8358 = fmul fast float %7305, %8357
  %8359 = fmul fast float %7306, %8356
  %8360 = fsub fast float %8358, %8359
  %8361 = fmul fast float %7306, %8355
  %8362 = fmul fast float %7304, %8357
  %8363 = fsub fast float %8361, %8362
  %8364 = fmul fast float %7304, %8356
  %8365 = fmul fast float %7305, %8355
  %8366 = fsub fast float %8364, %8365
  %8367 = fmul fast float %8360, 2.000000e+00
  %8368 = fmul fast float %8363, 2.000000e+00
  %8369 = fmul fast float %8366, 2.000000e+00
  %8370 = fmul fast float %8354, %8367
  %8371 = fmul fast float %8354, %8368
  %8372 = fmul fast float %8354, %8369
  %8373 = fmul fast float %8369, %7305
  %8374 = fmul fast float %8368, %7306
  %8375 = fmul fast float %8367, %7306
  %8376 = fmul fast float %8369, %7304
  %8377 = fmul fast float %8368, %7304
  %8378 = fmul fast float %8367, %7305
  %8379 = fsub fast float %8355, %8374
  %8380 = fadd fast float %8379, %8373
  %8381 = fadd fast float %8380, %8370
  %8382 = fsub fast float %8356, %8376
  %8383 = fadd fast float %8382, %8375
  %8384 = fadd fast float %8383, %8371
  %8385 = fsub fast float %8357, %8378
  %8386 = fadd fast float %8385, %8377
  %8387 = fadd fast float %8386, %8372
  %8388 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7316, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8389 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8388, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8390 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8391 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8389, %dx.types.Handle %8390, float %8381, float %8384, float %8387, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8392 = extractvalue %dx.types.ResRet.f32 %8391, 0
  %8393 = extractvalue %dx.types.ResRet.f32 %8391, 1
  %8394 = extractvalue %dx.types.ResRet.f32 %8391, 2
  br label %8550

; <label>:8395                                    ; preds = %8342
  %8396 = icmp eq i32 %7375, 13
  br i1 %8396, label %8397, label %8550

; <label>:8397                                    ; preds = %8395
  %8398 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8399 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8400 = extractvalue %dx.types.ResRet.f32 %8399, 0
  %8401 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8402 = extractvalue %dx.types.ResRet.f32 %8401, 1
  %8403 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8404 = extractvalue %dx.types.ResRet.f32 %8403, 0
  %8405 = extractvalue %dx.types.ResRet.f32 %8403, 1
  %8406 = extractvalue %dx.types.ResRet.f32 %8403, 2
  %8407 = extractvalue %dx.types.ResRet.f32 %8403, 3
  %8408 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8409 = extractvalue %dx.types.ResRet.f32 %8408, 2
  %8410 = extractvalue %dx.types.ResRet.f32 %8408, 3
  %8411 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8412 = extractvalue %dx.types.ResRet.f32 %8411, 0
  %8413 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8414 = extractvalue %dx.types.ResRet.i32 %8413, 0
  %8415 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8398, i32 %7314, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8416 = extractvalue %dx.types.ResRet.f32 %8415, 0
  %8417 = fsub fast float %485, %7298
  %8418 = fsub fast float %486, %7299
  %8419 = fsub fast float %487, %7300
  %8420 = call float @dx.op.unary.f32(i32 6, float %8419)  ; FAbs(value)
  %8421 = call float @dx.op.unary.f32(i32 6, float %8418)  ; FAbs(value)
  %8422 = call float @dx.op.unary.f32(i32 6, float %8417)  ; FAbs(value)
  %8423 = call float @dx.op.binary.f32(i32 35, float %8422, float %8421)  ; FMax(a,b)
  %8424 = call float @dx.op.binary.f32(i32 35, float %8423, float %8420)  ; FMax(a,b)
  %8425 = fcmp fast ult float %8420, %8422
  %8426 = fcmp fast ult float %8420, %8421
  %8427 = or i1 %8425, %8426
  br i1 %8427, label %8431, label %8428

; <label>:8428                                    ; preds = %8397
  %8429 = fcmp fast olt float %8419, 0.000000e+00
  %8430 = select i1 %8429, float 5.000000e+00, float 4.000000e+00
  br label %8439

; <label>:8431                                    ; preds = %8397
  %8432 = fcmp fast ult float %8421, %8422
  br i1 %8432, label %8436, label %8433

; <label>:8433                                    ; preds = %8431
  %8434 = fcmp fast olt float %8418, 0.000000e+00
  %8435 = select i1 %8434, float 3.000000e+00, float 2.000000e+00
  br label %8439

; <label>:8436                                    ; preds = %8431
  %8437 = fcmp fast olt float %8417, 0.000000e+00
  %8438 = select i1 %8437, float 1.000000e+00, float 0.000000e+00
  br label %8439

; <label>:8439                                    ; preds = %8436, %8433, %8428
  %8440 = phi float [ %8430, %8428 ], [ %8435, %8433 ], [ %8438, %8436 ]
  %8441 = fptosi float %8440 to i32
  %8442 = add nsw i32 %8441, %8414
  %8443 = ashr i32 %8441, 1
  %8444 = icmp eq i32 %8443, 0
  br i1 %8444, label %8449, label %8445

; <label>:8445                                    ; preds = %8439
  %8446 = icmp eq i32 %8443, 1
  %8447 = select i1 %8446, float %8417, float %8418
  %8448 = select i1 %8446, float %8419, float %8417
  br label %8449

; <label>:8449                                    ; preds = %8445, %8439
  %8450 = phi float [ %8447, %8445 ], [ %8419, %8439 ]
  %8451 = phi float [ %8448, %8445 ], [ %8418, %8439 ]
  %8452 = and i32 %8441, 1
  %8453 = icmp ne i32 %8452, 0
  %8454 = select i1 %8453, float %8451, float %8450
  %8455 = select i1 %8453, float %8450, float %8451
  %8456 = fsub fast float -0.000000e+00, %8424
  %8457 = fmul fast float %8454, %8400
  %8458 = fmul fast float %8404, %8456
  %8459 = fadd fast float %8457, %8458
  %8460 = fmul fast float %8455, %8402
  %8461 = fmul fast float %8405, %8456
  %8462 = fadd fast float %8460, %8461
  %8463 = fmul fast float %8406, %8456
  %8464 = fadd fast float %8463, %8409
  %8465 = fmul fast float %8407, %8456
  %8466 = fadd fast float %8465, %8410
  %8467 = fdiv fast float %8459, %8466
  %8468 = fdiv fast float %8462, %8466
  %8469 = fdiv fast float %8464, %8466
  %8470 = fcmp fast ogt float %8469, 1.000000e+00
  br i1 %8470, label %8501, label %8471, !dx.controlflow.hints !105

; <label>:8471                                    ; preds = %8449
  br label %8474

; <label>:8472                                    ; preds = %8474
  %8473 = fmul fast float %8498, 0x3FD5555560000000
  br label %8501

; <label>:8474                                    ; preds = %8474, %8471
  %8475 = phi float [ %8498, %8474 ], [ 0.000000e+00, %8471 ]
  %8476 = phi i32 [ %8499, %8474 ], [ 0, %8471 ]
  %8477 = add nuw nsw i32 %8476, 40
  %8478 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %8477)  ; CBufferLoadLegacy(handle,regIndex)
  %8479 = extractvalue %dx.types.CBufRet.f32 %8478, 0
  %8480 = extractvalue %dx.types.CBufRet.f32 %8478, 1
  %8481 = fmul fast float %8479, %8412
  %8482 = fmul fast float %8480, %8412
  %8483 = call float @dx.op.dot2.f32(i32 54, float %8481, float %8482, float %6285, float %6286)  ; Dot2(ax,ay,bx,by)
  %8484 = fmul fast float %8482, %6285
  %8485 = fmul fast float %8481, %6286
  %8486 = fadd fast float %8483, %8467
  %8487 = fsub fast float %8468, %8485
  %8488 = fadd fast float %8487, %8484
  %8489 = uitofp i32 %8442 to float
  %8490 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8491 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8492 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8490, %dx.types.Handle %8491, float %8486, float %8488, float %8489, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8493 = extractvalue %dx.types.ResRet.f32 %8492, 0
  %8494 = fsub fast float %8469, %8493
  %8495 = fdiv fast float %8494, %8416
  %8496 = call float @dx.op.unary.f32(i32 21, float %8495)  ; Exp(value)
  %8497 = call float @dx.op.unary.f32(i32 7, float %8496)  ; Saturate(value)
  %8498 = fadd fast float %8497, %8475
  %8499 = add nuw nsw i32 %8476, 1
  %8500 = icmp eq i32 %8499, 3
  br i1 %8500, label %8472, label %8474, !llvm.loop !106

; <label>:8501                                    ; preds = %8472, %8449
  %8502 = phi float [ %8473, %8472 ], [ 1.000000e+00, %8449 ]
  %8503 = icmp eq i32 %7316, -1
  br i1 %8503, label %8550, label %8504

; <label>:8504                                    ; preds = %8501
  %8505 = fmul fast float %7304, %7304
  %8506 = fmul fast float %7305, %7305
  %8507 = fmul fast float %7306, %7306
  %8508 = fsub fast float 1.000000e+00, %8506
  %8509 = fsub fast float %8508, %8505
  %8510 = fsub fast float %8509, %8507
  %8511 = call float @dx.op.unary.f32(i32 7, float %8510)  ; Saturate(value)
  %8512 = call float @dx.op.unary.f32(i32 24, float %8511)  ; Sqrt(value)
  %8513 = fmul fast float %7305, %8419
  %8514 = fmul fast float %7306, %8418
  %8515 = fsub fast float %8513, %8514
  %8516 = fmul fast float %7306, %8417
  %8517 = fmul fast float %7304, %8419
  %8518 = fsub fast float %8516, %8517
  %8519 = fmul fast float %7304, %8418
  %8520 = fmul fast float %7305, %8417
  %8521 = fsub fast float %8519, %8520
  %8522 = fmul fast float %8515, 2.000000e+00
  %8523 = fmul fast float %8518, 2.000000e+00
  %8524 = fmul fast float %8521, 2.000000e+00
  %8525 = fmul fast float %8512, %8522
  %8526 = fmul fast float %8512, %8523
  %8527 = fmul fast float %8512, %8524
  %8528 = fmul fast float %8524, %7305
  %8529 = fmul fast float %8523, %7306
  %8530 = fmul fast float %8522, %7306
  %8531 = fmul fast float %8524, %7304
  %8532 = fmul fast float %8523, %7304
  %8533 = fmul fast float %8522, %7305
  %8534 = fsub fast float %8417, %8529
  %8535 = fadd fast float %8534, %8528
  %8536 = fadd fast float %8535, %8525
  %8537 = fsub fast float %8418, %8531
  %8538 = fadd fast float %8537, %8530
  %8539 = fadd fast float %8538, %8526
  %8540 = fsub fast float %8419, %8533
  %8541 = fadd fast float %8540, %8532
  %8542 = fadd fast float %8541, %8527
  %8543 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7316, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8544 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8543, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8545 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8546 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8544, %dx.types.Handle %8545, float %8536, float %8539, float %8542, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8547 = extractvalue %dx.types.ResRet.f32 %8546, 0
  %8548 = extractvalue %dx.types.ResRet.f32 %8546, 1
  %8549 = extractvalue %dx.types.ResRet.f32 %8546, 2
  br label %8550

; <label>:8550                                    ; preds = %8504, %8501, %8395, %8346, %8344, %8296, %8293, %8175, %8157, %8022, %8010, %7935, %7926, %7875, %7844, %7825, %7692, %7669, %7586, %7576, %7525
  %8551 = phi float [ 1.000000e+00, %8395 ], [ 1.000000e+00, %7525 ], [ 1.000000e+00, %7576 ], [ 1.000000e+00, %7586 ], [ 1.000000e+00, %7669 ], [ 1.000000e+00, %7692 ], [ 1.000000e+00, %7825 ], [ 1.000000e+00, %7844 ], [ 1.000000e+00, %7875 ], [ 1.000000e+00, %7926 ], [ 1.000000e+00, %7935 ], [ 1.000000e+00, %8010 ], [ 1.000000e+00, %8022 ], [ 1.000000e+00, %8157 ], [ 1.000000e+00, %8175 ], [ %8339, %8296 ], [ 1.000000e+00, %8293 ], [ %8392, %8346 ], [ 1.000000e+00, %8344 ], [ %8547, %8504 ], [ 1.000000e+00, %8501 ]
  %8552 = phi float [ 1.000000e+00, %8395 ], [ 1.000000e+00, %7525 ], [ 1.000000e+00, %7576 ], [ 1.000000e+00, %7586 ], [ 1.000000e+00, %7669 ], [ 1.000000e+00, %7692 ], [ 1.000000e+00, %7825 ], [ 1.000000e+00, %7844 ], [ 1.000000e+00, %7875 ], [ 1.000000e+00, %7926 ], [ 1.000000e+00, %7935 ], [ 1.000000e+00, %8010 ], [ 1.000000e+00, %8022 ], [ 1.000000e+00, %8157 ], [ 1.000000e+00, %8175 ], [ %8340, %8296 ], [ 1.000000e+00, %8293 ], [ %8393, %8346 ], [ 1.000000e+00, %8344 ], [ %8548, %8504 ], [ 1.000000e+00, %8501 ]
  %8553 = phi float [ 1.000000e+00, %8395 ], [ 1.000000e+00, %7525 ], [ 1.000000e+00, %7576 ], [ 1.000000e+00, %7586 ], [ 1.000000e+00, %7669 ], [ 1.000000e+00, %7692 ], [ 1.000000e+00, %7825 ], [ 1.000000e+00, %7844 ], [ 1.000000e+00, %7875 ], [ 1.000000e+00, %7926 ], [ 1.000000e+00, %7935 ], [ 1.000000e+00, %8010 ], [ 1.000000e+00, %8022 ], [ 1.000000e+00, %8157 ], [ 1.000000e+00, %8175 ], [ %8341, %8296 ], [ 1.000000e+00, %8293 ], [ %8394, %8346 ], [ 1.000000e+00, %8344 ], [ %8549, %8504 ], [ 1.000000e+00, %8501 ]
  %8554 = phi float [ 1.000000e+00, %8395 ], [ 1.000000e+00, %7525 ], [ 1.000000e+00, %7576 ], [ %7587, %7586 ], [ 1.000000e+00, %7669 ], [ %7693, %7692 ], [ 1.000000e+00, %7825 ], [ %7845, %7844 ], [ 1.000000e+00, %7875 ], [ 1.000000e+00, %7926 ], [ %7955, %7935 ], [ 1.000000e+00, %8010 ], [ %8052, %8022 ], [ 1.000000e+00, %8157 ], [ %8195, %8175 ], [ %8294, %8296 ], [ %8294, %8293 ], [ 1.000000e+00, %8346 ], [ 1.000000e+00, %8344 ], [ %8502, %8504 ], [ %8502, %8501 ]
  %8555 = icmp eq i32 %7375, 12
  br i1 %8555, label %8556, label %8563

; <label>:8556                                    ; preds = %8550
  %8557 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7319)  ; LegacyF16ToF32(value)
  %8558 = fadd fast float %8557, %5987
  %8559 = call float @dx.op.unary.f32(i32 7, float %8558)  ; Saturate(value)
  %8560 = fmul fast float %8559, %7310
  %8561 = fmul fast float %8559, %7311
  %8562 = fmul fast float %8559, %7312
  br label %8563

; <label>:8563                                    ; preds = %8556, %8550
  %8564 = phi float [ %7310, %8550 ], [ %8560, %8556 ]
  %8565 = phi float [ %7311, %8550 ], [ %8561, %8556 ]
  %8566 = phi float [ %7312, %8550 ], [ %8562, %8556 ]
  %8567 = fmul fast float %8554, %8551
  %8568 = fmul fast float %8567, %8564
  %8569 = fmul fast float %8554, %8552
  %8570 = fmul fast float %8569, %8565
  %8571 = fmul fast float %8554, %8553
  %8572 = fmul fast float %8571, %8566
  br label %8580

; <label>:8573                                    ; preds = %7516
  %8574 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7319)  ; LegacyF16ToF32(value)
  %8575 = fadd fast float %8574, %5987
  %8576 = call float @dx.op.unary.f32(i32 7, float %8575)  ; Saturate(value)
  %8577 = fmul fast float %8576, %7310
  %8578 = fmul fast float %8576, %7311
  %8579 = fmul fast float %8576, %7312
  br label %8580

; <label>:8580                                    ; preds = %8573, %8563
  %8581 = phi float [ %8568, %8563 ], [ %8577, %8573 ]
  %8582 = phi float [ %8570, %8563 ], [ %8578, %8573 ]
  %8583 = phi float [ %8572, %8563 ], [ %8579, %8573 ]
  %8584 = fcmp fast ugt float %7517, 0.000000e+00
  br i1 %8584, label %8585, label %8636

; <label>:8585                                    ; preds = %8580
  %8586 = fmul fast float %7518, %6457
  %8587 = fmul fast float %7518, %6459
  %8588 = fmul fast float %7518, %6461
  %8589 = fadd fast float %8586, %7517
  %8590 = fadd fast float %8587, %7517
  %8591 = fadd fast float %8588, %7517
  %8592 = fmul fast float %7519, %6450
  %8593 = fmul fast float %7519, %6451
  %8594 = fmul fast float %7519, %6452
  %8595 = fadd fast float %8589, %8592
  %8596 = fadd fast float %8590, %8593
  %8597 = fadd fast float %8591, %8594
  %8598 = fmul fast float %8581, %8595
  %8599 = fmul fast float %8582, %8596
  %8600 = fmul fast float %8583, %8597
  %8601 = fadd fast float %8598, %7283
  %8602 = fadd fast float %8599, %7284
  %8603 = fadd fast float %8600, %7285
  %8604 = fmul fast float %7520, %6439
  %8605 = fmul fast float %7520, %6440
  %8606 = fmul fast float %7520, %6441
  %8607 = fsub fast float 1.000000e+00, %6439
  %8608 = fsub fast float 1.000000e+00, %6440
  %8609 = fsub fast float 1.000000e+00, %6441
  %8610 = fmul fast float %7521, %8607
  %8611 = fmul fast float %7521, %8608
  %8612 = fmul fast float %7521, %8609
  %8613 = fadd fast float %8610, %8604
  %8614 = fadd fast float %8611, %8605
  %8615 = fadd fast float %8612, %8606
  %8616 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %8617 = extractvalue %dx.types.CBufRet.f32 %8616, 0
  %8618 = fmul fast float %6471, %6439
  %8619 = fmul fast float %6471, %6440
  %8620 = fmul fast float %6471, %6441
  %8621 = fadd fast float %8618, 1.000000e+00
  %8622 = fadd fast float %8619, 1.000000e+00
  %8623 = fadd fast float %8620, 1.000000e+00
  %8624 = fmul fast float %8613, %8621
  %8625 = fmul fast float %8624, %8581
  %8626 = fmul fast float %8625, %8617
  %8627 = fmul fast float %8614, %8622
  %8628 = fmul fast float %8627, %8582
  %8629 = fmul fast float %8628, %8617
  %8630 = fmul fast float %8615, %8623
  %8631 = fmul fast float %8630, %8583
  %8632 = fmul fast float %8631, %8617
  %8633 = fadd fast float %8626, %7286
  %8634 = fadd fast float %8629, %7287
  %8635 = fadd fast float %8632, %7288
  br label %8636

; <label>:8636                                    ; preds = %8585, %8580, %7281
  %8637 = phi float [ %8633, %8585 ], [ %7286, %7281 ], [ %7286, %8580 ]
  %8638 = phi float [ %8634, %8585 ], [ %7287, %7281 ], [ %7287, %8580 ]
  %8639 = phi float [ %8635, %8585 ], [ %7288, %7281 ], [ %7288, %8580 ]
  %8640 = phi float [ %8601, %8585 ], [ %7283, %7281 ], [ %7283, %8580 ]
  %8641 = phi float [ %8602, %8585 ], [ %7284, %7281 ], [ %7284, %8580 ]
  %8642 = phi float [ %8603, %8585 ], [ %7285, %7281 ], [ %7285, %8580 ]
  %8643 = icmp eq i32 %7295, 0
  br i1 %8643, label %8644, label %7281

; <label>:8644                                    ; preds = %8636
  br label %8645

; <label>:8645                                    ; preds = %8644, %7264
  %8646 = phi float [ %7266, %7264 ], [ %8640, %8644 ]
  %8647 = phi float [ %7267, %7264 ], [ %8641, %8644 ]
  %8648 = phi float [ %7268, %7264 ], [ %8642, %8644 ]
  %8649 = phi float [ %7269, %7264 ], [ %8637, %8644 ]
  %8650 = phi float [ %7270, %7264 ], [ %8638, %8644 ]
  %8651 = phi float [ %7271, %7264 ], [ %8639, %8644 ]
  %8652 = add nuw nsw i32 %7265, 1
  %8653 = icmp eq i32 %8652, %7263
  br i1 %8653, label %8654, label %7264, !llvm.loop !109

; <label>:8654                                    ; preds = %8645
  br label %8655

; <label>:8655                                    ; preds = %8654, %7248
  %8656 = phi float [ %7249, %7248 ], [ %8646, %8654 ]
  %8657 = phi float [ %7250, %7248 ], [ %8647, %8654 ]
  %8658 = phi float [ %7251, %7248 ], [ %8648, %8654 ]
  %8659 = phi float [ %7252, %7248 ], [ %8649, %8654 ]
  %8660 = phi float [ %7253, %7248 ], [ %8650, %8654 ]
  %8661 = phi float [ %7254, %7248 ], [ %8651, %8654 ]
  %8662 = fmul fast float %8656, %6457
  %8663 = fmul fast float %8657, %6459
  %8664 = fmul fast float %8658, %6461
  %8665 = fadd fast float %8662, %6272
  %8666 = fadd fast float %8663, %6273
  %8667 = fadd fast float %8664, %6274
  %8668 = fmul fast float %8659, %6463
  %8669 = fmul fast float %8660, %6463
  %8670 = fmul fast float %8661, %6463
  %8671 = fadd fast float %8668, %6275
  %8672 = fadd fast float %8669, %6276
  %8673 = fadd fast float %8670, %6277
  br label %8674

; <label>:8674                                    ; preds = %8655, %6271
  %8675 = phi float [ %8665, %8655 ], [ %6272, %6271 ]
  %8676 = phi float [ %8666, %8655 ], [ %6273, %6271 ]
  %8677 = phi float [ %8667, %8655 ], [ %6274, %6271 ]
  %8678 = phi float [ %8671, %8655 ], [ %6275, %6271 ]
  %8679 = phi float [ %8672, %8655 ], [ %6276, %6271 ]
  %8680 = phi float [ %8673, %8655 ], [ %6277, %6271 ]
  %8681 = fsub fast float %8675, %5989
  %8682 = fsub fast float %8676, %5990
  %8683 = fsub fast float %8677, %5991
  %8684 = fmul fast float %8681, %5775
  %8685 = fmul fast float %8682, %5775
  %8686 = fmul fast float %8683, %5775
  %8687 = fadd fast float %8684, %5989
  %8688 = fadd fast float %8685, %5990
  %8689 = fadd fast float %8686, %5991
  %8690 = fadd fast float %8687, %8678
  %8691 = fadd fast float %8688, %8679
  %8692 = fadd fast float %8689, %8680
  %8693 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %8694 = extractvalue %dx.types.CBufRet.f32 %8693, 0
  %8695 = fmul fast float %8694, %8690
  %8696 = fmul fast float %8694, %8691
  %8697 = fmul fast float %8694, %8692
  %8698 = call float @dx.op.binary.f32(i32 36, float %8695, float 6.451200e+04)  ; FMin(a,b)
  %8699 = call float @dx.op.binary.f32(i32 36, float %8696, float 6.451200e+04)  ; FMin(a,b)
  %8700 = call float @dx.op.binary.f32(i32 36, float %8697, float 6.451200e+04)  ; FMin(a,b)
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %8698, float %8699, float %8700, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %8698
  %toon_g = fmul fast float %toon_ratio, %8699
  %toon_b = fmul fast float %toon_ratio, %8700
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  ret void
}

; Function Attrs: nounwind readnone
declare float @dx.op.loadInput.f32(i32, i32, i32, i8, i32) #1

; Function Attrs: nounwind
declare void @dx.op.storeOutput.f32(i32, i32, i32, i8, float) #0

; Function Attrs: nounwind readnone
declare %dx.types.Handle @dx.op.createHandleFromHeap(i32, i32, i1, i1) #1

; Function Attrs: nounwind readonly
declare %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32, %dx.types.Handle, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.binary.f32(i32, float, float) #1

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32, %dx.types.Handle, i32, i32, i32, i32, i32, i32, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.unary.f32(i32, float) #1

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32, %dx.types.Handle, i32, i32, i32, i32, i32, i32, i32) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32, %dx.types.Handle, i32, i32, i8, i32) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32, %dx.types.Handle, i32, i32, i8, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.legacyF16ToF32(i32, i32) #1

; Function Attrs: nounwind readnone
declare float @dx.op.dot3.f32(i32, float, float, float, float, float, float) #1

; Function Attrs: nounwind readnone
declare i32 @dx.op.binary.i32(i32, i32, i32) #1

; Function Attrs: nounwind
declare i32 @dx.op.quadOp.i32(i32, i32, i8) #0

; Function Attrs: nounwind
declare i32 @dx.op.waveReadLaneFirst.i32(i32, i32) #0

; Function Attrs: nounwind
declare i32 @dx.op.waveActiveBit.i32(i32, i32, i8) #0

; Function Attrs: nounwind
declare i32 @dx.op.waveActiveOp.i32(i32, i32, i8, i8) #0

; Function Attrs: nounwind readnone
declare float @dx.op.dot2.f32(i32, float, float, float, float) #1

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float, float, float, float, float, float, float) #2

; Function Attrs: nounwind readnone
declare float @dx.op.dot4.f32(i32, float, float, float, float, float, float, float, float) #1

; Function Attrs: nounwind readnone
declare i32 @dx.op.unaryBits.i64(i32, i64) #1

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sample.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float) #2

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32, %dx.types.Handle, %dx.types.Handle, float, float, float, float, i32, i32, i32, float, float) #2

; Function Attrs: nounwind readnone
declare i1 @dx.op.isSpecialFloat.f32(i32, float) #1

; Function Attrs: nounwind
declare i32 @dx.op.atomicBinOp.i32(i32, %dx.types.Handle, i32, i32, i32, i32, i32) #0

; Function Attrs: nounwind readonly
declare %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32, %dx.types.Handle, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.tertiary.f32(i32, float, float, float) #1

; Function Attrs: nounwind readnone
declare i32 @dx.op.unaryBits.i32(i32, i32) #1

; Function Attrs: nounwind readnone
declare %dx.types.Handle @dx.op.annotateHandle(i32, %dx.types.Handle, %dx.types.ResourceProperties) #1

; Function Attrs: nounwind readnone
declare %dx.types.Handle @dx.op.createHandleFromBinding(i32, %dx.types.ResBind, i32, i1) #1

attributes #0 = { nounwind }
attributes #1 = { nounwind readnone }
attributes #2 = { nounwind readonly }

!llvm.ident = !{!0}
!dx.version = !{!1}
!dx.valver = !{!2}
!dx.shaderModel = !{!3}
!dx.resources = !{!4}
!dx.viewIdState = !{!63}
!dx.entryPoints = !{!64}

!0 = !{!"dxcoob 1.8.2403.34 (c9660a8c0)"}
!1 = !{i32 1, i32 6}
!2 = !{i32 1, i32 8}
!3 = !{!"ps", i32 6, i32 6}
!4 = !{!5, !41, !43, !54}
!5 = !{!6, !8, !9, !10, !12, !14, !15, !16, !18, !19, !21, !22, !23, !24, !25, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38, !39, !40}
!6 = !{i32 0, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 0, i32 1, i32 7, i32 0, !7}
!7 = !{i32 0, i32 9}
!8 = !{i32 1, %"class.Texture2DArray<vector<float, 2> >"* undef, !"", i32 0, i32 1, i32 1, i32 7, i32 0, !7}
!9 = !{i32 2, %"class.Texture2D<float>"* undef, !"", i32 0, i32 2, i32 1, i32 2, i32 0, !7}
!10 = !{i32 3, %"class.StructuredBuffer<MemoryBlock>"* undef, !"", i32 0, i32 3, i32 1, i32 12, i32 0, !11}
!11 = !{i32 1, i32 16}
!12 = !{i32 4, %"class.StructuredBuffer<unsigned int>"* undef, !"", i32 0, i32 4, i32 1, i32 12, i32 0, !13}
!13 = !{i32 1, i32 4}
!14 = !{i32 5, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 5, i32 1, i32 11, i32 0, null}
!15 = !{i32 6, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 6, i32 1, i32 2, i32 0, !7}
!16 = !{i32 7, %"class.StructuredBuffer<LightParameter>"* undef, !"", i32 0, i32 7, i32 1, i32 12, i32 0, !17}
!17 = !{i32 1, i32 112}
!18 = !{i32 8, %"class.StructuredBuffer<ShadowParameter>"* undef, !"", i32 0, i32 8, i32 1, i32 12, i32 0, !17}
!19 = !{i32 9, %"class.Texture3D<unsigned int>"* undef, !"", i32 0, i32 9, i32 1, i32 4, i32 0, !20}
!20 = !{i32 0, i32 5}
!21 = !{i32 10, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 10, i32 1, i32 11, i32 0, null}
!22 = !{i32 11, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 11, i32 1, i32 2, i32 0, !7}
!23 = !{i32 12, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 12, i32 1, i32 7, i32 0, !7}
!24 = !{i32 13, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 13, i32 1, i32 7, i32 0, !7}
!25 = !{i32 14, %"class.StructuredBuffer<SSSProfile>"* undef, !"", i32 0, i32 14, i32 1, i32 12, i32 0, !26}
!26 = !{i32 1, i32 80}
!27 = !{i32 15, %"class.Texture1DArray<float>"* undef, !"", i32 0, i32 15, i32 1, i32 6, i32 0, !7}
!28 = !{i32 16, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 16, i32 1, i32 4, i32 0, !7}
!29 = !{i32 17, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 17, i32 1, i32 2, i32 0, !7}
!30 = !{i32 18, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 18, i32 1, i32 2, i32 0, !7}
!31 = !{i32 19, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 19, i32 1, i32 4, i32 0, !7}
!32 = !{i32 20, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 20, i32 1, i32 2, i32 0, !7}
!33 = !{i32 21, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 21, i32 1, i32 2, i32 0, !7}
!34 = !{i32 22, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 22, i32 1, i32 2, i32 0, !7}
!35 = !{i32 23, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 23, i32 1, i32 11, i32 0, null}
!36 = !{i32 24, %"class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 24, i32 1, i32 12, i32 0, !26}
!37 = !{i32 25, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 25, i32 1, i32 12, i32 0, !2}
!38 = !{i32 26, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 26, i32 1, i32 2, i32 0, !20}
!39 = !{i32 27, %"class.Texture2D<float>"* undef, !"", i32 0, i32 27, i32 1, i32 2, i32 0, !7}
!40 = !{i32 28, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 28, i32 1, i32 2, i32 0, !20}
!41 = !{!42}
!42 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!43 = !{!44, !45, !46, !47, !48, !49, !50, !51, !52, !53}
!44 = !{i32 0, %SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!45 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!46 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!47 = !{i32 3, %RootConstant* undef, !"", i32 32, i32 0, i32 1, i32 4, null}
!48 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 3, i32 1, i32 96, null}
!49 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 4, i32 1, i32 16, null}
!50 = !{i32 6, %LightInfo* undef, !"", i32 0, i32 5, i32 1, i32 784, null}
!51 = !{i32 7, %VolumetricParams* undef, !"", i32 0, i32 6, i32 1, i32 720, null}
!52 = !{i32 8, %FogParam* undef, !"", i32 0, i32 7, i32 1, i32 208, null}
!53 = !{i32 9, %DPGIForwardCB* undef, !"", i32 0, i32 8, i32 1, i32 8, null}
!54 = !{!55, !56, !57, !58, !59, !60, !61, !62}
!55 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!56 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 1, i32 1, i32 0, null}
!57 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!58 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!59 = !{i32 4, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!60 = !{i32 5, %struct.SamplerState* undef, !"", i32 32, i32 11, i32 1, i32 0, null}
!61 = !{i32 6, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!62 = !{i32 7, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!63 = !{[6 x i32] [i32 4, i32 4, i32 7, i32 7, i32 0, i32 0]}
!64 = !{void ()* @PS_VisibleForward, !"PS_VisibleForward", !65, !4, !73}
!65 = !{!66, !70, null}
!66 = !{!67}
!67 = !{i32 0, !"SV_Position", i8 9, i8 3, !68, i8 4, i32 1, i8 4, i32 0, i8 0, !69}
!68 = !{i32 0}
!69 = !{i32 3, i32 3}
!70 = !{!71}
!71 = !{i32 0, !"SV_Target", i8 9, i8 16, !68, i8 0, i32 1, i8 4, i32 0, i8 0, !72}
!72 = !{i32 3, i32 15}
!73 = !{i32 0, i64 1083703608, i32 5, !68}
!74 = !{!75, !77, !79, !80}
!75 = distinct !{!75, !76, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!76 = distinct !{!76, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!77 = distinct !{!77, !78, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!78 = distinct !{!78, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!79 = distinct !{!79, !78, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!80 = distinct !{!80, !78, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!81 = !{!82, !82, i64 0}
!82 = !{!"int", !83, i64 0}
!83 = !{!"omnipotent char", !84, i64 0}
!84 = !{!"Simple C/C++ TBAA"}
!85 = distinct !{!85, !"dx.controlflow.hints", i32 1}
!86 = distinct !{!86, !"dx.controlflow.hints", i32 1}
!87 = distinct !{!87, !"dx.controlflow.hints", i32 1}
!88 = distinct !{!88, !"dx.controlflow.hints", i32 1}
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
!99 = distinct !{!99, !100}
!100 = !{!"llvm.loop.unroll.disable"}
!101 = distinct !{!101, !"dx.controlflow.hints", i32 1}
!102 = distinct !{!102, !"dx.controlflow.hints", i32 1}
!103 = distinct !{!103, !"dx.controlflow.hints", i32 1}
!104 = distinct !{!104, !100}
!105 = distinct !{!105, !"dx.controlflow.hints", i32 1}
!106 = distinct !{!106, !100}
!107 = distinct !{!107, !100}
!108 = distinct !{!108, !"dx.controlflow.hints", i32 1}
!109 = distinct !{!109, !100}
