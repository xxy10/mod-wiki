;
; Note: shader requires additional functionality:
;       Minimum-precision data types
;       Wave level operations
;       64-Bit integer
;       Resource descriptor heap indexing
;
;
; Input signature:
;
; Name                 Index   Mask Register SysValue  Format   Used
; -------------------- ----- ------ -------- -------- ------- ------
; SV_Position              0   xyzw        0      POS   float   xy  
; SV_SampleIndex           0    N/A  special   SAMPLE    uint     NO
;
;
; Output signature:
;
; Name                 Index   Mask Register SysValue  Format   Used
; -------------------- ----- ------ -------- -------- ------- ------
; SV_Target                0   xyzw        0   TARGET   float   xyzw
; SV_Target                1   xyzw        1   TARGET   float   xyzw
; SV_Target                2   xyzw        2   TARGET   float   xyzw
; SV_Target                3   xyzw        3   TARGET   float   xyzw
; SV_Target                4   xyzw        4   TARGET   float   xyzw
;
; shader hash: 8f87307dad6c8ff55a6674820aedfcfd
;
; Pipeline Runtime Information: 
;
;PSVRuntimeInfo:
; Pixel Shader
; DepthOutput=0
; SampleFrequency=1
; MinimumExpectedWaveLaneCount: 0
; MaximumExpectedWaveLaneCount: 4294967295
; UsesViewID: false
; SigInputElements: 2
; SigOutputElements: 5
; SigPatchConstOrPrimElements: 0
; SigInputVectors: 1
; SigOutputVectors[0]: 5
; SigOutputVectors[1]: 0
; SigOutputVectors[2]: 0
; SigOutputVectors[3]: 0
; EntryFunctionName: PS_VisibleGBuffer
;
;
; Input signature:
;
; Name                 Index             InterpMode DynIdx
; -------------------- ----- ---------------------- ------
; SV_Position              0          noperspective       
; SV_SampleIndex           0        nointerpolation       
;
; Output signature:
;
; Name                 Index             InterpMode DynIdx
; -------------------- ----- ---------------------- ------
; SV_Target                0                              
; SV_Target                1                              
; SV_Target                2                              
; SV_Target                3                              
; SV_Target                4                              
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
; cbuffer MesheltShadowControl
; {
;
;   struct hostlayout.MesheltShadowControl
;   {
;
;       uint MesheltShadowControlFlag;                ; Offset:    0
;       uint MesheltShadowControlOffsetScreenXu;      ; Offset:    4
;       float MesheltShadowControlOffsetScreenXf;     ; Offset:    8
;       uint MesheltShadowControlSceneIndex;          ; Offset:   12
;       row_major float4x4 MeshletShadowLODViewProj;  ; Offset:   16
;       float2 MeshletShadowLODScreenSize;            ; Offset:   80
;       float2 MeshletLODScreenSize;                  ; Offset:   88
;       uint MeshletSoftwareVRS;                      ; Offset:   96
;       uint MeshletSoftwareMSAAVRS;                  ; Offset:  100
;       uint MeshletMeshShaderMaskBit;                ; Offset:  104
;       uint MeshletFeedbackTextureResolution;        ; Offset:  108
;       float3 MeshletShadowLODCameraPos;             ; Offset:  112
;       float MeshletFeedbackTextureLODThreshold;     ; Offset:  124
;       float MeshletFeedbackBoundingRadius;          ; Offset:  128
;       uint MeshletShadowHiZMipCount;                ; Offset:  132
;       uint MeshletShadowCastOption;                 ; Offset:  136
;       uint MeshletRasterSwitchThreshold;            ; Offset:  140
;   
;   } MesheltShadowControl;                           ; Offset:    0 Size:   144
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
; RootConstant                      cbuffer      NA          NA     CB3    cb0,space32     1
; Tonemap                           cbuffer      NA          NA     CB4            cb3     1
; CheckerBoardInfo                  cbuffer      NA          NA     CB5            cb4     1
; LightInfo                         cbuffer      NA          NA     CB6            cb5     1
; VolumetricParams                  cbuffer      NA          NA     CB7            cb6     1
; FogParam                          cbuffer      NA          NA     CB8            cb7     1
; MesheltShadowControl              cbuffer      NA          NA     CB9            cb8     1
; PointWrap                         sampler      NA          NA      S0     s0,space32     1
; BilinearWrap                      sampler      NA          NA      S1     s4,space32     1
; BilinearClamp                     sampler      NA          NA      S2     s5,space32     1
; TrilinearClamp                    sampler      NA          NA      S3     s9,space32     1
; AutomaticWrap                     sampler      NA          NA      S4             s0     1
; AutomaticBorder                   sampler      NA          NA      S5             s1     1
; BlueNoise16                       texture     f32     2darray      T0             t0     1
; ReadonlyDepth                     texture     f32          2d      T1             t1     1
; BindlessBuffer                    texture  struct         r/o      T2             t2     1
; BindlessConstantBufferViewTbl     texture  struct         r/o      T3             t3     1
; WhitePtSrv                        texture    byte         r/o      T4             t4     1
; SolidGBufferNormalRoughnessSRV    texture     f32          2d      T5             t5     1
; AerialPerspectiveTexture          texture     f32          3d      T6             t6     1
; AtmosphereTransmittanceCopiedTexture   texture     f32          2d      T7             t7     1
; BlurredSolid                      texture     f32          2d      T8             t8     1
; VolumetricFogTexture              texture     f32          3d      T9             t9     1
; RE_SceneColorTex                  texture     f32          2d     T10            t10     1
; DeferredTexturingTransformedBufferSRV   texture    byte         r/o     T11            t11     1
; Instances                         texture  struct         r/o     T12            t12     1
; CulledMeshlet                     texture  struct         r/o     T13            t13     1
; VisibilityBuffer                  texture     u32          2d     T14            t14     1
; MaterialID                        texture     f32          2d     T15            t15     1
; DeferredIndexSRV                  texture     u32          2d     T16            t16     1
; RWBindlessReportBuffer                UAV    byte         r/w      U0             u0     1
;
;
; ViewId state:
;
; Number of inputs: 4, outputs: 20
; Outputs dependent on ViewId: {  }
; Inputs contributing to computation of Outputs:
;   output 0 depends on inputs: { 0, 1 }
;   output 1 depends on inputs: { 0, 1 }
;   output 2 depends on inputs: { 0, 1 }
;   output 3 depends on inputs: { 0, 1 }
;   output 4 depends on inputs: { 0, 1 }
;   output 5 depends on inputs: { 0, 1 }
;   output 6 depends on inputs: { 0, 1 }
;   output 7 depends on inputs: { 0, 1 }
;   output 8 depends on inputs: { 0, 1 }
;   output 9 depends on inputs: { 0, 1 }
;   output 10 depends on inputs: { 0, 1 }
;   output 11 depends on inputs: { 0, 1 }
;   output 12 depends on inputs: { 0, 1 }
;   output 13 depends on inputs: { 0, 1 }
;   output 14 depends on inputs: { 0, 1 }
;   output 15 depends on inputs: { 0, 1 }
;   output 16 depends on inputs: { 0, 1 }
;   output 17 depends on inputs: { 0, 1 }
;   output 18 depends on inputs: { 0, 1 }
;   output 19 depends on inputs: { 0, 1 }
;
target datalayout = "e-m:e-p:32:32-i1:32-i8:32-i16:32-i32:32-i64:64-f16:32-f32:32-f64:64-n8:16:32:64"
target triple = "dxil-ms-dx"

%dx.types.Handle = type { i8* }
%dx.types.ResBind = type { i32, i32, i32, i8 }
%dx.types.ResourceProperties = type { i32, i32 }
%dx.types.CBufRet.i32 = type { i32, i32, i32, i32 }
%dx.types.CBufRet.f32 = type { float, float, float, float }
%dx.types.ResRet.i32 = type { i32, i32, i32, i32, i32 }
%dx.types.ResRet.f32 = type { float, float, float, float, i32 }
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
%"class.Texture3D<vector<float, 4> >" = type { <4 x float>, %"class.Texture3D<vector<float, 4> >::mips_type" }
%"class.Texture3D<vector<float, 4> >::mips_type" = type { i32 }
%"class.Texture2D<vector<float, 3> >" = type { <3 x float>, %"class.Texture2D<vector<float, 3> >::mips_type" }
%"class.Texture2D<vector<float, 3> >::mips_type" = type { i32 }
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
%hostlayout.MesheltShadowControl = type { i32, i32, float, i32, [4 x <4 x float>], <2 x float>, <2 x float>, i32, i32, i32, i32, <3 x float>, float, float, i32, i32, i32 }
%struct.SamplerState = type { i32 }

; Function Attrs: nounwind
declare void @llvm.lifetime.start(i64, i8* nocapture) #0

; Function Attrs: nounwind
declare void @llvm.lifetime.end(i64, i8* nocapture) #0

define void @PS_VisibleGBuffer() {
  %1 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 1 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %2 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 16, i32 16, i32 0, i8 0 }, i32 16, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %3 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 15, i32 15, i32 0, i8 0 }, i32 15, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %4 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 14, i32 14, i32 0, i8 0 }, i32 14, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %5 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 13, i32 13, i32 0, i8 0 }, i32 13, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %6 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 12, i32 12, i32 0, i8 0 }, i32 12, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %7 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 11, i32 11, i32 0, i8 0 }, i32 11, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %8 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 10, i32 10, i32 0, i8 0 }, i32 10, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %9 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 0, i8 0 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %10 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 0 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %11 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 0 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %12 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 0 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %13 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 0 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %14 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 0 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %15 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 0 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %16 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 0 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %17 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 0 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %18 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind zeroinitializer, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %19 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 3 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %20 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %21 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 32, i8 3 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %22 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 32, i8 3 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %23 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 32, i8 3 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %24 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %25 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 2 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %26 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 2 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %27 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 2 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %28 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 2 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %29 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 2 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %30 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 2 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %31 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %32 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 2 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %33 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 2 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %34 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %35 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 13, i32 144 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %36 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 13, i32 208 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %37 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %27, %dx.types.ResourceProperties { i32 13, i32 720 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %38 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %28, %dx.types.ResourceProperties { i32 13, i32 784 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %39 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %29, %dx.types.ResourceProperties { i32 13, i32 16 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %40 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %30, %dx.types.ResourceProperties { i32 13, i32 96 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %41 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %31, %dx.types.ResourceProperties { i32 13, i32 4 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %42 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 13, i32 32 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %43 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 13, i32 5216 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %44 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 13, i32 632 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %45 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %46 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %47 = call i32 @dx.op.sampleIndex.i32(i32 90)  ; SampleIndex()
  %48 = alloca [4 x i32], align 4
  %49 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %35, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %50 = extractvalue %dx.types.CBufRet.i32 %49, 0
  %51 = icmp eq i32 %50, 0
  br i1 %51, label %92, label %52

; <label>:52                                      ; preds = %0
  %53 = call float @dx.op.unary.f32(i32 22, float %45)  ; Frc(value)
  %54 = call float @dx.op.unary.f32(i32 22, float %46)  ; Frc(value)
  %55 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %56 = extractvalue %dx.types.CBufRet.f32 %55, 2
  %57 = extractvalue %dx.types.CBufRet.f32 %55, 3
  %58 = fmul fast float %45, 2.000000e+00
  %59 = fmul fast float %58, %56
  %60 = fmul fast float %46, 2.000000e+00
  %61 = fmul fast float %60, %57
  %62 = call float @dx.op.unary.f32(i32 27, float %59)  ; Round_ni(value)
  %63 = call float @dx.op.unary.f32(i32 27, float %61)  ; Round_ni(value)
  %64 = extractvalue %dx.types.CBufRet.f32 %55, 0
  %65 = extractvalue %dx.types.CBufRet.f32 %55, 1
  %66 = fmul fast float %64, 5.000000e-01
  %67 = fmul fast float %65, 5.000000e-01
  %68 = fdiv fast float %45, %66
  %69 = fdiv fast float %46, %67
  %70 = fsub fast float -0.000000e+00, %68
  %71 = fsub fast float -0.000000e+00, %69
  %72 = fcmp fast oge float %68, %70
  %73 = fcmp fast oge float %69, %71
  %74 = call float @dx.op.unary.f32(i32 6, float %68)  ; FAbs(value)
  %75 = call float @dx.op.unary.f32(i32 6, float %69)  ; FAbs(value)
  %76 = call float @dx.op.unary.f32(i32 22, float %74)  ; Frc(value)
  %77 = call float @dx.op.unary.f32(i32 22, float %75)  ; Frc(value)
  %78 = fsub fast float -0.000000e+00, %76
  %79 = fsub fast float -0.000000e+00, %77
  %80 = select i1 %72, float %76, float %78
  %81 = select i1 %73, float %77, float %79
  %82 = fmul fast float %80, %66
  %83 = fmul fast float %81, %67
  %84 = call float @dx.op.unary.f32(i32 27, float %82)  ; Round_ni(value)
  %85 = call float @dx.op.unary.f32(i32 27, float %83)  ; Round_ni(value)
  %86 = fmul fast float %84, 2.000000e+00
  %87 = fmul fast float %85, 2.000000e+00
  %88 = fadd fast float %62, %53
  %89 = fadd fast float %88, %86
  %90 = fadd fast float %63, %54
  %91 = fadd fast float %90, %87
  br label %92

; <label>:92                                      ; preds = %52, %0
  %93 = phi float [ %89, %52 ], [ %45, %0 ]
  %94 = phi float [ %91, %52 ], [ %46, %0 ]
  %95 = extractvalue %dx.types.CBufRet.i32 %49, 1
  %96 = icmp eq i32 %95, 0
  br i1 %96, label %110, label %97

; <label>:97                                      ; preds = %92
  %98 = call float @dx.op.unary.f32(i32 27, float %93)  ; Round_ni(value)
  %99 = call float @dx.op.unary.f32(i32 27, float %94)  ; Round_ni(value)
  %100 = fmul fast float %98, 2.000000e+00
  %101 = fmul fast float %99, 2.000000e+00
  %102 = and i32 %47, 1
  %103 = icmp ne i32 %102, 0
  %104 = select i1 %103, float 1.500000e+00, float 5.000000e-01
  %105 = fadd float %104, %100
  %106 = and i32 %47, 2
  %107 = icmp ne i32 %106, 0
  %108 = select i1 %107, float 1.500000e+00, float 5.000000e-01
  %109 = fadd float %108, %101
  br label %110

; <label>:110                                     ; preds = %97, %92
  %111 = phi float [ %93, %92 ], [ %105, %97 ]
  %112 = phi float [ %94, %92 ], [ %109, %97 ]
  %113 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %114 = extractvalue %dx.types.CBufRet.f32 %113, 0
  %115 = extractvalue %dx.types.CBufRet.f32 %113, 1
  %116 = fadd fast float %114, -1.000000e+00
  %117 = fadd fast float %115, -1.000000e+00
  %118 = call float @dx.op.binary.f32(i32 36, float %111, float %116)  ; FMin(a,b)
  %119 = call float @dx.op.binary.f32(i32 36, float %112, float %117)  ; FMin(a,b)
  %120 = fptosi float %118 to i32
  %121 = fptosi float %119 to i32
  %122 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %4, %dx.types.ResourceProperties { i32 2, i32 517 })  ; AnnotateHandle(res,props)  resource: Texture2D<2xU32>
  %123 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %122, i32 0, i32 %120, i32 %121, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %124 = extractvalue %dx.types.ResRet.i32 %123, 0
  %125 = extractvalue %dx.types.ResRet.i32 %123, 1
  %126 = fptosi float %111 to i32
  %127 = fptosi float %112 to i32
  %128 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %2, %dx.types.ResourceProperties { i32 2, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture2D<U32>
  %129 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %128, i32 0, i32 %126, i32 %127, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %130 = extractvalue %dx.types.ResRet.i32 %129, 0
  %131 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %3, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %132 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %131, i32 0, i32 %120, i32 %121, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %133 = extractvalue %dx.types.ResRet.f32 %132, 0
  %134 = fmul fast float %133, 6.553500e+04
  %135 = call float @dx.op.unary.f32(i32 26, float %134)  ; Round_ne(value)
  %136 = fptoui float %135 to i32
  %137 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %41, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %138 = extractvalue %dx.types.CBufRet.i32 %137, 0
  %139 = icmp ne i32 %136, %138
  %140 = select i1 %139, i32 -1, i32 %124
  %141 = call i32 @dx.op.quadOp.i32(i32 123, i32 %140, i8 2)  ; QuadOp(value,op)
  %142 = call i32 @dx.op.quadOp.i32(i32 123, i32 %140, i8 1)  ; QuadOp(value,op)
  %143 = call i32 @dx.op.quadOp.i32(i32 123, i32 %140, i8 0)  ; QuadOp(value,op)
  %144 = call i32 @dx.op.binary.i32(i32 40, i32 %143, i32 %142)  ; UMin(a,b)
  %145 = call i32 @dx.op.binary.i32(i32 40, i32 %144, i32 %141)  ; UMin(a,b)
  %146 = call i32 @dx.op.quadOp.i32(i32 123, i32 %130, i8 2)  ; QuadOp(value,op)
  %147 = call i32 @dx.op.quadOp.i32(i32 123, i32 %130, i8 1)  ; QuadOp(value,op)
  %148 = call i32 @dx.op.quadOp.i32(i32 123, i32 %130, i8 0)  ; QuadOp(value,op)
  %149 = call i32 @dx.op.binary.i32(i32 40, i32 %148, i32 %147)  ; UMin(a,b)
  %150 = call i32 @dx.op.binary.i32(i32 40, i32 %149, i32 %146)  ; UMin(a,b)
  %151 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %140, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %152 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %130, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %153 = icmp eq i32 %140, -1
  %154 = select i1 %153, i32 %145, i32 %140
  %155 = select i1 %153, i32 %150, i32 %130
  %156 = icmp eq i32 %154, -1
  %157 = select i1 %156, i32 %151, i32 %154
  %158 = select i1 %156, i32 %152, i32 %155
  %159 = lshr i32 %157, 7
  %160 = and i32 %157, 127
  %161 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %5, %dx.types.ResourceProperties { i32 524, i32 8 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=8>
  %162 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %161, i32 %159, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %163 = extractvalue %dx.types.ResRet.i32 %162, 0
  %164 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %161, i32 %159, i32 4, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %165 = extractvalue %dx.types.ResRet.i32 %164, 0
  %166 = and i32 %163, 16777215
  %167 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %168 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %167, i32 %166, i32 48, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %169 = extractvalue %dx.types.ResRet.i32 %168, 0
  %170 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %167, i32 %166, i32 52, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %171 = extractvalue %dx.types.ResRet.i32 %170, 0
  %172 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %167, i32 %166, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %173 = extractvalue %dx.types.ResRet.i32 %172, 0
  %174 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %169, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %175 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %174, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %176 = shl i32 %165, 2
  %177 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %176, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %178 = extractvalue %dx.types.ResRet.i32 %177, 3
  %179 = lshr i32 %178, 16
  %180 = and i32 %179, 255
  %181 = add nuw nsw i32 %180, 1
  %182 = lshr i32 %181, 1
  %183 = shl nuw nsw i32 %182, 4
  %184 = add i32 %183, %171
  %185 = lshr i32 %184, 4
  %186 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %16, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %187 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %186, i32 %185, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %188 = extractvalue %dx.types.ResRet.i32 %187, 0
  %189 = extractvalue %dx.types.ResRet.i32 %187, 2
  %190 = and i32 %179, 1
  %191 = icmp ne i32 %190, 0
  %192 = select i1 %191, i32 %188, i32 %189
  %193 = bitcast i32 %125 to float
  %194 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %195 = extractvalue %dx.types.CBufRet.f32 %194, 2
  %196 = extractvalue %dx.types.CBufRet.f32 %194, 3
  %197 = fmul fast float %111, 2.000000e+00
  %198 = fmul fast float %197, %195
  %199 = fmul fast float %112, 2.000000e+00
  %200 = fmul fast float %199, %196
  %201 = fadd fast float %198, -1.000000e+00
  %202 = fsub fast float 1.000000e+00, %200
  %203 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %204 = extractvalue %dx.types.CBufRet.f32 %203, 0
  %205 = extractvalue %dx.types.CBufRet.f32 %203, 1
  %206 = extractvalue %dx.types.CBufRet.f32 %203, 2
  %207 = extractvalue %dx.types.CBufRet.f32 %203, 3
  %208 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %209 = extractvalue %dx.types.CBufRet.f32 %208, 0
  %210 = extractvalue %dx.types.CBufRet.f32 %208, 1
  %211 = extractvalue %dx.types.CBufRet.f32 %208, 2
  %212 = extractvalue %dx.types.CBufRet.f32 %208, 3
  %213 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %214 = extractvalue %dx.types.CBufRet.f32 %213, 0
  %215 = extractvalue %dx.types.CBufRet.f32 %213, 1
  %216 = extractvalue %dx.types.CBufRet.f32 %213, 2
  %217 = extractvalue %dx.types.CBufRet.f32 %213, 3
  %218 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %219 = extractvalue %dx.types.CBufRet.f32 %218, 0
  %220 = extractvalue %dx.types.CBufRet.f32 %218, 1
  %221 = extractvalue %dx.types.CBufRet.f32 %218, 2
  %222 = extractvalue %dx.types.CBufRet.f32 %218, 3
  %223 = fmul fast float %201, %204
  %224 = call float @dx.op.tertiary.f32(i32 46, float %202, float %209, float %223)  ; FMad(a,b,c)
  %225 = call float @dx.op.tertiary.f32(i32 46, float %193, float %214, float %224)  ; FMad(a,b,c)
  %226 = fadd fast float %225, %219
  %227 = fmul fast float %201, %205
  %228 = call float @dx.op.tertiary.f32(i32 46, float %202, float %210, float %227)  ; FMad(a,b,c)
  %229 = call float @dx.op.tertiary.f32(i32 46, float %193, float %215, float %228)  ; FMad(a,b,c)
  %230 = fadd fast float %229, %220
  %231 = fmul fast float %201, %206
  %232 = call float @dx.op.tertiary.f32(i32 46, float %202, float %211, float %231)  ; FMad(a,b,c)
  %233 = call float @dx.op.tertiary.f32(i32 46, float %193, float %216, float %232)  ; FMad(a,b,c)
  %234 = fadd fast float %233, %221
  %235 = fmul fast float %201, %207
  %236 = call float @dx.op.tertiary.f32(i32 46, float %202, float %212, float %235)  ; FMad(a,b,c)
  %237 = call float @dx.op.tertiary.f32(i32 46, float %193, float %217, float %236)  ; FMad(a,b,c)
  %238 = fadd fast float %237, %222
  %239 = fdiv fast float 1.000000e+00, %238
  %240 = fmul fast float %239, %226
  %241 = fmul fast float %239, %230
  %242 = fmul fast float %239, %234
  %243 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %244 = extractvalue %dx.types.CBufRet.f32 %243, 3
  %245 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %246 = extractvalue %dx.types.CBufRet.f32 %245, 3
  %247 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %248 = extractvalue %dx.types.CBufRet.f32 %247, 3
  %249 = fsub fast float %240, %244
  %250 = fsub fast float %241, %246
  %251 = fsub fast float %242, %248
  %252 = call float @dx.op.dot3.f32(i32 55, float %249, float %250, float %251, float %249, float %250, float %251)  ; Dot3(ax,ay,az,bx,by,bz)
  %253 = call float @dx.op.unary.f32(i32 25, float %252)  ; Rsqrt(value)
  %254 = fmul fast float %253, %249
  %255 = fmul fast float %253, %250
  %256 = fmul fast float %251, %253
  %257 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %176, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %258 = extractvalue %dx.types.ResRet.i32 %257, 3
  %259 = add i32 %176, 16
  %260 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %259, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %261 = extractvalue %dx.types.ResRet.i32 %260, 3
  %262 = and i32 %258, 255
  %263 = lshr i32 %258, 8
  %264 = and i32 %263, 255
  %265 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %266 = extractvalue %dx.types.CBufRet.f32 %265, 2
  %267 = extractvalue %dx.types.CBufRet.f32 %265, 3
  %268 = fmul fast float %197, %266
  %269 = fmul fast float %199, %267
  %270 = add i32 %176, 32
  %271 = mul nuw nsw i32 %160, 3
  %272 = add i32 %270, %271
  %273 = and i32 %272, -4
  %274 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %273, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %275 = extractvalue %dx.types.ResRet.i32 %274, 0
  %276 = extractvalue %dx.types.ResRet.i32 %274, 1
  %277 = shl i32 %272, 3
  %278 = and i32 %277, 24
  %279 = lshr i32 %275, %278
  %280 = and i32 %279, 127
  %281 = add i32 %272, 1
  %282 = and i32 %281, 3
  %283 = icmp eq i32 %282, 0
  %284 = select i1 %283, i32 %276, i32 %275
  %285 = shl nuw nsw i32 %282, 3
  %286 = lshr i32 %284, %285
  %287 = and i32 %286, 127
  %288 = add i32 %272, 2
  %289 = and i32 %288, 3
  %290 = icmp eq i32 %289, 0
  %291 = select i1 %290, i32 %276, i32 %284
  %292 = shl nuw nsw i32 %289, 3
  %293 = lshr i32 %291, %292
  %294 = and i32 %293, 127
  %295 = mul nuw nsw i32 %264, 3
  %296 = add nuw nsw i32 %295, 3
  %297 = and i32 %296, 2044
  %298 = mul i32 %158, 48
  %299 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %300 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %299, i32 %298, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %301 = extractvalue %dx.types.ResRet.i32 %300, 0
  %302 = extractvalue %dx.types.ResRet.i32 %300, 1
  %303 = extractvalue %dx.types.ResRet.i32 %300, 2
  %304 = extractvalue %dx.types.ResRet.i32 %300, 3
  %305 = and i32 %301, 65535
  %306 = call float @dx.op.legacyF16ToF32(i32 131, i32 %305)  ; LegacyF16ToF32(value)
  %307 = lshr i32 %301, 16
  %308 = call float @dx.op.legacyF16ToF32(i32 131, i32 %307)  ; LegacyF16ToF32(value)
  %309 = bitcast i32 %302 to float
  %310 = shl i32 %303, 6
  %311 = and i32 %310, 65472
  %312 = call float @dx.op.legacyF16ToF32(i32 131, i32 %311)  ; LegacyF16ToF32(value)
  %313 = lshr i32 %303, 4
  %314 = and i32 %313, 65472
  %315 = call float @dx.op.legacyF16ToF32(i32 131, i32 %314)  ; LegacyF16ToF32(value)
  %316 = lshr i32 %303, 20
  %317 = shl nuw nsw i32 %316, 4
  %318 = call float @dx.op.legacyF16ToF32(i32 131, i32 %317)  ; LegacyF16ToF32(value)
  %319 = fadd fast float %312, %306
  %320 = fadd fast float %315, %308
  %321 = fadd fast float %318, %309
  %322 = and i32 %304, 1023
  %323 = uitofp i32 %322 to float
  %324 = lshr i32 %304, 10
  %325 = and i32 %324, 1023
  %326 = uitofp i32 %325 to float
  %327 = lshr i32 %304, 20
  %328 = uitofp i32 %327 to float
  %329 = fadd fast float %323, -5.120000e+02
  %330 = fadd fast float %326, -5.120000e+02
  %331 = fadd fast float %328, -5.120000e+02
  %332 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %333 = extractvalue %dx.types.CBufRet.f32 %332, 3
  %334 = fsub fast float %309, %333
  %335 = extractvalue %dx.types.CBufRet.f32 %332, 1
  %336 = fdiv fast float %334, %335
  %337 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %338 = extractvalue %dx.types.CBufRet.f32 %337, 2
  %339 = fmul fast float %338, %336
  %340 = fsub fast float %306, %339
  %341 = extractvalue %dx.types.CBufRet.f32 %337, 0
  %342 = fdiv fast float %340, %341
  %343 = extractvalue %dx.types.CBufRet.f32 %337, 3
  %344 = fmul fast float %343, %336
  %345 = fsub fast float %308, %344
  %346 = extractvalue %dx.types.CBufRet.f32 %337, 1
  %347 = fdiv fast float %345, %346
  %348 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %349 = extractvalue %dx.types.CBufRet.f32 %348, 0
  %350 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %351 = extractvalue %dx.types.CBufRet.f32 %350, 0
  %352 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %353 = extractvalue %dx.types.CBufRet.f32 %352, 0
  %354 = extractvalue %dx.types.CBufRet.f32 %348, 1
  %355 = extractvalue %dx.types.CBufRet.f32 %350, 1
  %356 = extractvalue %dx.types.CBufRet.f32 %352, 1
  %357 = extractvalue %dx.types.CBufRet.f32 %348, 2
  %358 = extractvalue %dx.types.CBufRet.f32 %350, 2
  %359 = extractvalue %dx.types.CBufRet.f32 %352, 2
  %360 = extractvalue %dx.types.CBufRet.f32 %348, 3
  %361 = extractvalue %dx.types.CBufRet.f32 %350, 3
  %362 = extractvalue %dx.types.CBufRet.f32 %352, 3
  %363 = fmul fast float %349, %342
  %364 = call float @dx.op.tertiary.f32(i32 46, float %347, float %354, float %363)  ; FMad(a,b,c)
  %365 = call float @dx.op.tertiary.f32(i32 46, float %336, float %357, float %364)  ; FMad(a,b,c)
  %366 = fadd fast float %365, %360
  %367 = fmul fast float %351, %342
  %368 = call float @dx.op.tertiary.f32(i32 46, float %347, float %355, float %367)  ; FMad(a,b,c)
  %369 = call float @dx.op.tertiary.f32(i32 46, float %336, float %358, float %368)  ; FMad(a,b,c)
  %370 = fadd fast float %369, %361
  %371 = fmul fast float %353, %342
  %372 = call float @dx.op.tertiary.f32(i32 46, float %347, float %356, float %371)  ; FMad(a,b,c)
  %373 = call float @dx.op.tertiary.f32(i32 46, float %336, float %359, float %372)  ; FMad(a,b,c)
  %374 = fadd fast float %373, %362
  %375 = add i32 %298, 16
  %376 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %299, i32 %375, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %377 = extractvalue %dx.types.ResRet.i32 %376, 0
  %378 = extractvalue %dx.types.ResRet.i32 %376, 1
  %379 = extractvalue %dx.types.ResRet.i32 %376, 2
  %380 = extractvalue %dx.types.ResRet.i32 %376, 3
  %381 = and i32 %377, 65535
  %382 = call float @dx.op.legacyF16ToF32(i32 131, i32 %381)  ; LegacyF16ToF32(value)
  %383 = lshr i32 %377, 16
  %384 = call float @dx.op.legacyF16ToF32(i32 131, i32 %383)  ; LegacyF16ToF32(value)
  %385 = bitcast i32 %378 to float
  %386 = shl i32 %379, 6
  %387 = and i32 %386, 65472
  %388 = call float @dx.op.legacyF16ToF32(i32 131, i32 %387)  ; LegacyF16ToF32(value)
  %389 = lshr i32 %379, 4
  %390 = and i32 %389, 65472
  %391 = call float @dx.op.legacyF16ToF32(i32 131, i32 %390)  ; LegacyF16ToF32(value)
  %392 = lshr i32 %379, 20
  %393 = shl nuw nsw i32 %392, 4
  %394 = call float @dx.op.legacyF16ToF32(i32 131, i32 %393)  ; LegacyF16ToF32(value)
  %395 = fadd fast float %388, %382
  %396 = fadd fast float %391, %384
  %397 = fadd fast float %394, %385
  %398 = and i32 %380, 1023
  %399 = uitofp i32 %398 to float
  %400 = lshr i32 %380, 10
  %401 = and i32 %400, 1023
  %402 = uitofp i32 %401 to float
  %403 = lshr i32 %380, 20
  %404 = uitofp i32 %403 to float
  %405 = fadd fast float %399, -5.120000e+02
  %406 = fadd fast float %402, -5.120000e+02
  %407 = fadd fast float %404, -5.120000e+02
  %408 = fsub fast float %385, %333
  %409 = fdiv fast float %408, %335
  %410 = fmul fast float %338, %409
  %411 = fsub fast float %382, %410
  %412 = fdiv fast float %411, %341
  %413 = fmul fast float %343, %409
  %414 = fsub fast float %384, %413
  %415 = fdiv fast float %414, %346
  %416 = fmul fast float %349, %412
  %417 = call float @dx.op.tertiary.f32(i32 46, float %415, float %354, float %416)  ; FMad(a,b,c)
  %418 = call float @dx.op.tertiary.f32(i32 46, float %409, float %357, float %417)  ; FMad(a,b,c)
  %419 = fadd fast float %418, %360
  %420 = fmul fast float %351, %412
  %421 = call float @dx.op.tertiary.f32(i32 46, float %415, float %355, float %420)  ; FMad(a,b,c)
  %422 = call float @dx.op.tertiary.f32(i32 46, float %409, float %358, float %421)  ; FMad(a,b,c)
  %423 = fadd fast float %422, %361
  %424 = fmul fast float %353, %412
  %425 = call float @dx.op.tertiary.f32(i32 46, float %415, float %356, float %424)  ; FMad(a,b,c)
  %426 = call float @dx.op.tertiary.f32(i32 46, float %409, float %359, float %425)  ; FMad(a,b,c)
  %427 = fadd fast float %426, %362
  %428 = add i32 %298, 32
  %429 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %299, i32 %428, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %430 = extractvalue %dx.types.ResRet.i32 %429, 0
  %431 = extractvalue %dx.types.ResRet.i32 %429, 1
  %432 = extractvalue %dx.types.ResRet.i32 %429, 2
  %433 = extractvalue %dx.types.ResRet.i32 %429, 3
  %434 = and i32 %430, 65535
  %435 = call float @dx.op.legacyF16ToF32(i32 131, i32 %434)  ; LegacyF16ToF32(value)
  %436 = lshr i32 %430, 16
  %437 = call float @dx.op.legacyF16ToF32(i32 131, i32 %436)  ; LegacyF16ToF32(value)
  %438 = bitcast i32 %431 to float
  %439 = shl i32 %432, 6
  %440 = and i32 %439, 65472
  %441 = call float @dx.op.legacyF16ToF32(i32 131, i32 %440)  ; LegacyF16ToF32(value)
  %442 = lshr i32 %432, 4
  %443 = and i32 %442, 65472
  %444 = call float @dx.op.legacyF16ToF32(i32 131, i32 %443)  ; LegacyF16ToF32(value)
  %445 = lshr i32 %432, 20
  %446 = shl nuw nsw i32 %445, 4
  %447 = call float @dx.op.legacyF16ToF32(i32 131, i32 %446)  ; LegacyF16ToF32(value)
  %448 = fadd fast float %441, %435
  %449 = fadd fast float %444, %437
  %450 = fadd fast float %447, %438
  %451 = and i32 %433, 1023
  %452 = uitofp i32 %451 to float
  %453 = lshr i32 %433, 10
  %454 = and i32 %453, 1023
  %455 = uitofp i32 %454 to float
  %456 = lshr i32 %433, 20
  %457 = uitofp i32 %456 to float
  %458 = fadd fast float %452, -5.120000e+02
  %459 = fadd fast float %455, -5.120000e+02
  %460 = fadd fast float %457, -5.120000e+02
  %461 = fsub fast float %438, %333
  %462 = fdiv fast float %461, %335
  %463 = fmul fast float %338, %462
  %464 = fsub fast float %435, %463
  %465 = fdiv fast float %464, %341
  %466 = fmul fast float %343, %462
  %467 = fsub fast float %437, %466
  %468 = fdiv fast float %467, %346
  %469 = fmul fast float %349, %465
  %470 = call float @dx.op.tertiary.f32(i32 46, float %468, float %354, float %469)  ; FMad(a,b,c)
  %471 = call float @dx.op.tertiary.f32(i32 46, float %462, float %357, float %470)  ; FMad(a,b,c)
  %472 = fadd fast float %471, %360
  %473 = fmul fast float %351, %465
  %474 = call float @dx.op.tertiary.f32(i32 46, float %468, float %355, float %473)  ; FMad(a,b,c)
  %475 = call float @dx.op.tertiary.f32(i32 46, float %462, float %358, float %474)  ; FMad(a,b,c)
  %476 = fadd fast float %475, %361
  %477 = fmul fast float %353, %465
  %478 = call float @dx.op.tertiary.f32(i32 46, float %468, float %356, float %477)  ; FMad(a,b,c)
  %479 = call float @dx.op.tertiary.f32(i32 46, float %462, float %359, float %478)  ; FMad(a,b,c)
  %480 = fadd fast float %479, %362
  %481 = fadd fast float %268, -1.000000e+00
  %482 = fsub fast float 1.000000e+00, %269
  %483 = fdiv fast float 1.000000e+00, %309
  %484 = fdiv fast float 1.000000e+00, %385
  %485 = fdiv fast float 1.000000e+00, %438
  %486 = fmul fast float %483, %306
  %487 = fmul fast float %483, %308
  %488 = fmul fast float %484, %382
  %489 = fmul fast float %484, %384
  %490 = fmul fast float %485, %435
  %491 = fmul fast float %485, %437
  %492 = fsub fast float %490, %488
  %493 = fsub fast float %491, %489
  %494 = fsub fast float %486, %488
  %495 = fsub fast float %487, %489
  %496 = fmul fast float %492, %495
  %497 = fmul fast float %493, %494
  %498 = fsub fast float %496, %497
  %499 = fdiv fast float 1.000000e+00, %498
  %500 = fsub fast float %489, %491
  %501 = fsub fast float %491, %487
  %502 = fmul fast float %499, %483
  %503 = fmul fast float %502, %500
  %504 = fmul fast float %499, %484
  %505 = fmul fast float %504, %501
  %506 = fmul fast float %499, %485
  %507 = fmul fast float %506, %495
  %508 = fsub fast float %486, %490
  %509 = fsub fast float %488, %486
  %510 = fmul fast float %502, %492
  %511 = fmul fast float %504, %508
  %512 = fmul fast float %506, %509
  %513 = call float @dx.op.dot3.f32(i32 55, float %503, float %505, float %507, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %514 = call float @dx.op.dot3.f32(i32 55, float %510, float %511, float %512, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %515 = fsub fast float %481, %486
  %516 = fsub fast float %482, %487
  %517 = fsub fast float %481, %488
  %518 = fsub fast float %482, %489
  %519 = fsub fast float %481, %490
  %520 = fsub fast float %482, %491
  %521 = call float @dx.op.unary.f32(i32 6, float %515)  ; FAbs(value)
  %522 = call float @dx.op.unary.f32(i32 6, float %516)  ; FAbs(value)
  %523 = fadd fast float %522, %521
  %524 = call float @dx.op.unary.f32(i32 6, float %517)  ; FAbs(value)
  %525 = call float @dx.op.unary.f32(i32 6, float %518)  ; FAbs(value)
  %526 = fadd fast float %525, %524
  %527 = call float @dx.op.unary.f32(i32 6, float %519)  ; FAbs(value)
  %528 = call float @dx.op.unary.f32(i32 6, float %520)  ; FAbs(value)
  %529 = fadd fast float %528, %527
  %530 = fcmp fast olt float %523, %526
  %531 = fcmp fast olt float %523, %529
  %532 = and i1 %530, %531
  br i1 %532, label %536, label %533

; <label>:533                                     ; preds = %110
  %534 = fcmp fast olt float %526, %529
  br i1 %534, label %536, label %535

; <label>:535                                     ; preds = %533
  br label %536

; <label>:536                                     ; preds = %535, %533, %110
  %537 = phi float [ 0.000000e+00, %535 ], [ %483, %110 ], [ 0.000000e+00, %533 ]
  %538 = phi float [ 0.000000e+00, %535 ], [ 0.000000e+00, %110 ], [ %484, %533 ]
  %539 = phi float [ %485, %535 ], [ 0.000000e+00, %110 ], [ 0.000000e+00, %533 ]
  %540 = phi float [ %490, %535 ], [ %486, %110 ], [ %488, %533 ]
  %541 = phi float [ %491, %535 ], [ %487, %110 ], [ %489, %533 ]
  %542 = fsub float %482, %541
  %543 = fsub float %481, %540
  %544 = call float @dx.op.dot3.f32(i32 55, float %537, float %538, float %539, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %545 = fmul fast float %543, %513
  %546 = fadd fast float %544, %545
  %547 = fmul fast float %542, %514
  %548 = fadd fast float %546, %547
  %549 = fdiv fast float 1.000000e+00, %548
  %550 = fmul fast float %543, %503
  %551 = fadd fast float %550, %537
  %552 = fmul fast float %542, %510
  %553 = fadd fast float %551, %552
  %554 = fmul fast float %553, %549
  %555 = fmul fast float %543, %505
  %556 = fadd fast float %555, %538
  %557 = fmul fast float %542, %511
  %558 = fadd fast float %556, %557
  %559 = fmul fast float %558, %549
  %560 = fmul fast float %543, %507
  %561 = fadd fast float %560, %539
  %562 = fmul fast float %542, %512
  %563 = fadd fast float %561, %562
  %564 = fmul fast float %563, %549
  %565 = fsub fast float %418, %365
  %566 = fsub fast float %422, %369
  %567 = fsub fast float %426, %373
  %568 = fptrunc float %565 to half
  %569 = fptrunc float %566 to half
  %570 = fptrunc float %567 to half
  %571 = fsub fast float %471, %365
  %572 = fsub fast float %475, %369
  %573 = fsub fast float %479, %373
  %574 = fptrunc float %571 to half
  %575 = fptrunc float %572 to half
  %576 = fptrunc float %573 to half
  %577 = call float @dx.op.dot3.f32(i32 55, float %366, float %419, float %472, float %554, float %559, float %564)  ; Dot3(ax,ay,az,bx,by,bz)
  %578 = call float @dx.op.dot3.f32(i32 55, float %370, float %423, float %476, float %554, float %559, float %564)  ; Dot3(ax,ay,az,bx,by,bz)
  %579 = call float @dx.op.dot3.f32(i32 55, float %374, float %427, float %480, float %554, float %559, float %564)  ; Dot3(ax,ay,az,bx,by,bz)
  %580 = and i32 %261, 12288
  %581 = icmp eq i32 %580, 0
  br i1 %581, label %582, label %586

; <label>:582                                     ; preds = %536
  %583 = mul nuw nsw i32 %262, 6
  %584 = add nuw nsw i32 %583, 2
  %585 = and i32 %584, 4092
  br label %594

; <label>:586                                     ; preds = %536
  %587 = icmp eq i32 %580, 4096
  br i1 %587, label %588, label %590

; <label>:588                                     ; preds = %586
  %589 = shl nuw nsw i32 %262, 2
  br label %594

; <label>:590                                     ; preds = %586
  %591 = mul nuw nsw i32 %262, 3
  %592 = add nuw nsw i32 %591, 3
  %593 = and i32 %592, 2044
  br label %594

; <label>:594                                     ; preds = %590, %588, %582
  %595 = phi i32 [ %585, %582 ], [ %589, %588 ], [ %593, %590 ]
  %596 = fmul fast float %554, %329
  %597 = fmul fast float %554, %330
  %598 = fmul fast float %554, %331
  %599 = fmul fast float %559, %405
  %600 = fmul fast float %559, %406
  %601 = fmul fast float %559, %407
  %602 = fmul fast float %564, %458
  %603 = fmul fast float %564, %459
  %604 = fmul fast float %564, %460
  %605 = fadd fast float %602, %596
  %606 = fadd fast float %605, %599
  %607 = fmul fast float %606, 0x3F60080400000000
  %608 = fadd fast float %603, %597
  %609 = fadd fast float %608, %600
  %610 = fmul fast float %609, 0x3F60080400000000
  %611 = fadd fast float %604, %598
  %612 = fadd fast float %611, %601
  %613 = fmul fast float %612, 0x3F60080400000000
  %614 = fmul fast float %554, %319
  %615 = fmul fast float %554, %320
  %616 = fmul fast float %554, %321
  %617 = fmul fast float %559, %395
  %618 = fmul fast float %559, %396
  %619 = fmul fast float %559, %397
  %620 = fadd fast float %614, %617
  %621 = fadd fast float %615, %618
  %622 = fadd fast float %616, %619
  %623 = fmul fast float %564, %448
  %624 = fmul fast float %564, %449
  %625 = fmul fast float %564, %450
  %626 = fadd fast float %620, %623
  %627 = fadd fast float %621, %624
  %628 = fadd fast float %622, %625
  %629 = fdiv fast float %626, %628
  %630 = fdiv fast float %627, %628
  %631 = fsub fast float 1.000000e+00, %268
  %632 = fadd fast float %631, %629
  %633 = fadd fast float %269, -1.000000e+00
  %634 = fadd fast float %633, %630
  %635 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %636 = extractvalue %dx.types.CBufRet.f32 %635, 0
  %637 = extractvalue %dx.types.CBufRet.f32 %635, 1
  %638 = fadd fast float %632, %636
  %639 = fadd fast float %634, %637
  %640 = and i32 %261, 1
  %641 = icmp ne i32 %640, 0
  %642 = shl nuw nsw i32 %262, 2
  %643 = select i1 %641, i32 4, i32 %642
  %644 = add i32 %643, %270
  %645 = add i32 %644, %297
  %646 = add i32 %645, %595
  %647 = and i32 %261, 49152
  %648 = icmp eq i32 %647, 32768
  br i1 %648, label %649, label %693

; <label>:649                                     ; preds = %594
  %650 = add nuw nsw i32 %262, 31
  %651 = lshr i32 %650, 5
  %652 = bitcast [4 x i32]* %48 to i8*
  call void @llvm.lifetime.start(i64 16, i8* %652) #0, !noalias !68
  %653 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %646, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %654 = extractvalue %dx.types.ResRet.i32 %653, 0
  %655 = extractvalue %dx.types.ResRet.i32 %653, 1
  %656 = extractvalue %dx.types.ResRet.i32 %653, 2
  %657 = extractvalue %dx.types.ResRet.i32 %653, 3
  %658 = getelementptr inbounds [4 x i32], [4 x i32]* %48, i32 0, i32 0
  store i32 %654, i32* %658, align 4
  %659 = getelementptr inbounds [4 x i32], [4 x i32]* %48, i32 0, i32 1
  store i32 %655, i32* %659, align 4
  %660 = getelementptr inbounds [4 x i32], [4 x i32]* %48, i32 0, i32 2
  store i32 %656, i32* %660, align 4
  %661 = getelementptr inbounds [4 x i32], [4 x i32]* %48, i32 0, i32 3
  store i32 %657, i32* %661, align 4
  %662 = lshr i32 %280, 5
  %663 = getelementptr [4 x i32], [4 x i32]* %48, i32 0, i32 %662
  %664 = load i32, i32* %663, align 4, !tbaa !75, !noalias !68
  %665 = and i32 %279, 31
  %666 = shl i32 1, %665
  %667 = and i32 %664, %666
  %668 = icmp ne i32 %667, 0
  %669 = fsub fast float -0.000000e+00, %554
  %670 = select i1 %668, float %669, float %554
  %671 = lshr i32 %287, 5
  %672 = getelementptr [4 x i32], [4 x i32]* %48, i32 0, i32 %671
  %673 = load i32, i32* %672, align 4, !tbaa !75, !noalias !68
  %674 = and i32 %286, 31
  %675 = shl i32 1, %674
  %676 = and i32 %673, %675
  %677 = icmp ne i32 %676, 0
  %678 = fsub fast float -0.000000e+00, %559
  %679 = select i1 %677, float %678, float %559
  %680 = fadd fast float %679, %670
  %681 = lshr i32 %294, 5
  %682 = getelementptr [4 x i32], [4 x i32]* %48, i32 0, i32 %681
  %683 = load i32, i32* %682, align 4, !tbaa !75, !noalias !68
  %684 = and i32 %293, 31
  %685 = shl i32 1, %684
  %686 = and i32 %683, %685
  %687 = icmp ne i32 %686, 0
  %688 = fsub fast float -0.000000e+00, %564
  %689 = select i1 %687, float %688, float %564
  %690 = fadd fast float %680, %689
  %691 = shl nuw nsw i32 %651, 2
  %692 = add i32 %646, %691
  call void @llvm.lifetime.end(i64 16, i8* %652) #0, !noalias !68
  br label %696

; <label>:693                                     ; preds = %594
  %694 = icmp ne i32 %647, 0
  %695 = select i1 %694, float -1.000000e+00, float 1.000000e+00
  br label %696

; <label>:696                                     ; preds = %693, %649
  %697 = phi i32 [ %692, %649 ], [ %646, %693 ]
  %698 = phi float [ %690, %649 ], [ %695, %693 ]
  %699 = fpext half %568 to float
  %700 = fpext half %569 to float
  %701 = fpext half %570 to float
  %702 = and i32 %261, 2
  %703 = icmp eq i32 %702, 0
  br i1 %703, label %712, label %704

; <label>:704                                     ; preds = %696
  %705 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %697, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %706 = extractvalue %dx.types.ResRet.i32 %705, 0
  %707 = and i32 %706, 65535
  %708 = call float @dx.op.legacyF16ToF32(i32 131, i32 %707)  ; LegacyF16ToF32(value)
  %709 = lshr i32 %706, 16
  %710 = call float @dx.op.legacyF16ToF32(i32 131, i32 %709)  ; LegacyF16ToF32(value)
  %711 = add i32 %697, 4
  br label %780

; <label>:712                                     ; preds = %696
  %713 = shl nuw nsw i32 %280, 2
  %714 = add i32 %697, %713
  %715 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %714, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %716 = extractvalue %dx.types.ResRet.i32 %715, 0
  %717 = and i32 %716, 65535
  %718 = call float @dx.op.legacyF16ToF32(i32 131, i32 %717)  ; LegacyF16ToF32(value)
  %719 = lshr i32 %716, 16
  %720 = call float @dx.op.legacyF16ToF32(i32 131, i32 %719)  ; LegacyF16ToF32(value)
  %721 = shl nuw nsw i32 %287, 2
  %722 = add i32 %697, %721
  %723 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %722, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %724 = extractvalue %dx.types.ResRet.i32 %723, 0
  %725 = and i32 %724, 65535
  %726 = call float @dx.op.legacyF16ToF32(i32 131, i32 %725)  ; LegacyF16ToF32(value)
  %727 = lshr i32 %724, 16
  %728 = call float @dx.op.legacyF16ToF32(i32 131, i32 %727)  ; LegacyF16ToF32(value)
  %729 = shl nuw nsw i32 %294, 2
  %730 = add i32 %697, %729
  %731 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %730, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %732 = extractvalue %dx.types.ResRet.i32 %731, 0
  %733 = and i32 %732, 65535
  %734 = call float @dx.op.legacyF16ToF32(i32 131, i32 %733)  ; LegacyF16ToF32(value)
  %735 = lshr i32 %732, 16
  %736 = call float @dx.op.legacyF16ToF32(i32 131, i32 %735)  ; LegacyF16ToF32(value)
  %737 = fsub fast float %726, %718
  %738 = fsub fast float %734, %718
  %739 = fsub fast float %728, %720
  %740 = fsub fast float %736, %720
  %741 = fmul fast float %740, %737
  %742 = fmul fast float %738, %739
  %743 = fsub fast float %741, %742
  %744 = fdiv fast float 1.000000e+00, %743
  %745 = fmul fast float %740, %744
  %746 = fmul fast float %739, %744
  %747 = fsub fast float -0.000000e+00, %746
  %748 = call float @dx.op.unary.f32(i32 6, float %747)  ; FAbs(value)
  %749 = call float @dx.op.unary.f32(i32 6, float %745)  ; FAbs(value)
  %750 = call float @dx.op.binary.f32(i32 35, float %749, float %748)  ; FMax(a,b)
  %751 = fcmp fast ogt float %750, 0x3F50624DE0000000
  br i1 %751, label %752, label %765

; <label>:752                                     ; preds = %712
  %753 = fpext half %574 to float
  %754 = fpext half %575 to float
  %755 = fpext half %576 to float
  %756 = fmul fast float %753, %747
  %757 = fmul fast float %754, %747
  %758 = fmul fast float %755, %747
  %759 = fmul fast float %745, %699
  %760 = fmul fast float %745, %700
  %761 = fmul fast float %745, %701
  %762 = fadd fast float %759, %756
  %763 = fadd fast float %760, %757
  %764 = fadd fast float %761, %758
  br label %765

; <label>:765                                     ; preds = %752, %712
  %766 = phi float [ %762, %752 ], [ %699, %712 ]
  %767 = phi float [ %763, %752 ], [ %700, %712 ]
  %768 = phi float [ %764, %752 ], [ %701, %712 ]
  %769 = fmul fast float %718, %554
  %770 = fmul fast float %720, %554
  %771 = fmul fast float %726, %559
  %772 = fmul fast float %728, %559
  %773 = fadd fast float %771, %769
  %774 = fadd fast float %772, %770
  %775 = fmul fast float %734, %564
  %776 = fmul fast float %736, %564
  %777 = fadd fast float %773, %775
  %778 = fadd fast float %774, %776
  %779 = add i32 %697, %642
  br label %780

; <label>:780                                     ; preds = %765, %704
  %781 = phi i32 [ %711, %704 ], [ %779, %765 ]
  %782 = phi float [ %699, %704 ], [ %766, %765 ]
  %783 = phi float [ %700, %704 ], [ %767, %765 ]
  %784 = phi float [ %701, %704 ], [ %768, %765 ]
  %785 = phi float [ %708, %704 ], [ %777, %765 ]
  %786 = phi float [ %710, %704 ], [ %778, %765 ]
  %787 = and i32 %261, 512
  %788 = icmp eq i32 %787, 0
  br i1 %788, label %834, label %789

; <label>:789                                     ; preds = %780
  %790 = and i32 %261, 4
  %791 = icmp eq i32 %790, 0
  br i1 %791, label %799, label %792

; <label>:792                                     ; preds = %789
  %793 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %781, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %794 = extractvalue %dx.types.ResRet.i32 %793, 0
  %795 = and i32 %794, 65535
  %796 = call float @dx.op.legacyF16ToF32(i32 131, i32 %795)  ; LegacyF16ToF32(value)
  %797 = lshr i32 %794, 16
  %798 = call float @dx.op.legacyF16ToF32(i32 131, i32 %797)  ; LegacyF16ToF32(value)
  br label %834

; <label>:799                                     ; preds = %789
  %800 = shl nuw nsw i32 %280, 2
  %801 = add i32 %781, %800
  %802 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %801, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %803 = extractvalue %dx.types.ResRet.i32 %802, 0
  %804 = and i32 %803, 65535
  %805 = call float @dx.op.legacyF16ToF32(i32 131, i32 %804)  ; LegacyF16ToF32(value)
  %806 = lshr i32 %803, 16
  %807 = call float @dx.op.legacyF16ToF32(i32 131, i32 %806)  ; LegacyF16ToF32(value)
  %808 = shl nuw nsw i32 %287, 2
  %809 = add i32 %781, %808
  %810 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %809, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %811 = extractvalue %dx.types.ResRet.i32 %810, 0
  %812 = and i32 %811, 65535
  %813 = call float @dx.op.legacyF16ToF32(i32 131, i32 %812)  ; LegacyF16ToF32(value)
  %814 = lshr i32 %811, 16
  %815 = call float @dx.op.legacyF16ToF32(i32 131, i32 %814)  ; LegacyF16ToF32(value)
  %816 = shl nuw nsw i32 %294, 2
  %817 = add i32 %781, %816
  %818 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %175, i32 %817, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %819 = extractvalue %dx.types.ResRet.i32 %818, 0
  %820 = and i32 %819, 65535
  %821 = call float @dx.op.legacyF16ToF32(i32 131, i32 %820)  ; LegacyF16ToF32(value)
  %822 = lshr i32 %819, 16
  %823 = call float @dx.op.legacyF16ToF32(i32 131, i32 %822)  ; LegacyF16ToF32(value)
  %824 = fmul fast float %805, %554
  %825 = fmul fast float %807, %554
  %826 = fmul fast float %813, %559
  %827 = fmul fast float %815, %559
  %828 = fadd fast float %826, %824
  %829 = fadd fast float %827, %825
  %830 = fmul fast float %821, %564
  %831 = fmul fast float %823, %564
  %832 = fadd fast float %828, %830
  %833 = fadd fast float %829, %831
  br label %834

; <label>:834                                     ; preds = %799, %792, %780
  %835 = phi float [ %796, %792 ], [ %832, %799 ], [ %785, %780 ]
  %836 = phi float [ %798, %792 ], [ %833, %799 ], [ %786, %780 ]
  %837 = call float @dx.op.dot3.f32(i32 55, float %607, float %610, float %613, float %607, float %610, float %613)  ; Dot3(ax,ay,az,bx,by,bz)
  %838 = call float @dx.op.unary.f32(i32 25, float %837)  ; Rsqrt(value)
  %839 = fmul fast float %838, %607
  %840 = fmul fast float %838, %610
  %841 = fmul fast float %838, %613
  %842 = call float @dx.op.dot3.f32(i32 55, float %782, float %783, float %784, float %782, float %783, float %784)  ; Dot3(ax,ay,az,bx,by,bz)
  %843 = call float @dx.op.unary.f32(i32 25, float %842)  ; Rsqrt(value)
  %844 = fmul fast float %843, %782
  %845 = fmul fast float %843, %783
  %846 = fmul fast float %843, %784
  %847 = fmul fast float %846, %840
  %848 = fmul fast float %845, %841
  %849 = fsub fast float %847, %848
  %850 = fmul fast float %844, %841
  %851 = fmul fast float %846, %839
  %852 = fsub fast float %850, %851
  %853 = fmul fast float %845, %839
  %854 = fmul fast float %844, %840
  %855 = fsub fast float %853, %854
  %856 = fcmp fast olt float %698, 0.000000e+00
  %857 = fsub fast float -0.000000e+00, %849
  %858 = fsub fast float -0.000000e+00, %852
  %859 = fsub fast float -0.000000e+00, %855
  %860 = select i1 %856, float %857, float %849
  %861 = select i1 %856, float %858, float %852
  %862 = select i1 %856, float %859, float %855
  %863 = fmul fast float %573, %566
  %864 = fmul fast float %572, %567
  %865 = fsub fast float %863, %864
  %866 = fmul fast float %571, %567
  %867 = fmul fast float %573, %565
  %868 = fsub fast float %866, %867
  %869 = fmul fast float %572, %565
  %870 = fmul fast float %571, %566
  %871 = fsub fast float %869, %870
  %872 = call float @dx.op.dot3.f32(i32 55, float %865, float %868, float %871, float %865, float %868, float %871)  ; Dot3(ax,ay,az,bx,by,bz)
  %873 = call float @dx.op.unary.f32(i32 25, float %872)  ; Rsqrt(value)
  %874 = fmul fast float %873, %865
  %875 = fmul fast float %873, %868
  %876 = fmul fast float %873, %871
  %877 = call float @dx.op.dot3.f32(i32 55, float %874, float %875, float %876, float %254, float %255, float %256)  ; Dot3(ax,ay,az,bx,by,bz)
  %878 = fcmp fast ogt float %877, 0.000000e+00
  %879 = select i1 %878, float -1.000000e+00, float 1.000000e+00
  %880 = fmul fast float %879, %839
  %881 = fmul fast float %879, %840
  %882 = fmul fast float %879, %841
  %883 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %884 = extractvalue %dx.types.CBufRet.f32 %883, 3
  %885 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %886 = extractvalue %dx.types.CBufRet.f32 %885, 3
  %887 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %888 = extractvalue %dx.types.CBufRet.f32 %887, 3
  %889 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %890 = extractvalue %dx.types.CBufRet.f32 %889, 3
  %891 = fmul fast float %884, %577
  %892 = call float @dx.op.tertiary.f32(i32 46, float %578, float %886, float %891)  ; FMad(a,b,c)
  %893 = call float @dx.op.tertiary.f32(i32 46, float %579, float %888, float %892)  ; FMad(a,b,c)
  %894 = fadd fast float %893, %890
  %895 = fptoui float %111 to i32
  %896 = lshr i32 %895, 4
  %897 = fptoui float %112 to i32
  %898 = lshr i32 %897, 4
  %899 = add nuw nsw i32 %898, %896
  %900 = and i32 %895, 15
  %901 = and i32 %897, 15
  %902 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %903 = extractvalue %dx.types.CBufRet.i32 %902, 1
  %904 = add i32 %903, %899
  %905 = and i32 %904, 63
  %906 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 521 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<2xF32>
  %907 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %906, i32 0, i32 %900, i32 %901, i32 %905, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %908 = extractvalue %dx.types.ResRet.f32 %907, 0
  %909 = extractvalue %dx.types.ResRet.f32 %907, 1
  %910 = add nuw nsw i32 %899, 1
  %911 = add i32 %910, %903
  %912 = and i32 %911, 63
  %913 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %906, i32 0, i32 %900, i32 %901, i32 %912, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %914 = extractvalue %dx.types.ResRet.f32 %913, 0
  %915 = and i32 %173, 1073741824
  %916 = icmp ne i32 %915, 0
  %917 = shl i32 %897, 4
  %918 = or i32 %917, %900
  %919 = add i32 %903, %918
  %920 = shl i32 %919, 24
  %921 = lshr i32 %192, 4
  %922 = add nuw nsw i32 %921, 89
  %923 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %16, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %924 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %923, i32 %922, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %925 = extractvalue %dx.types.ResRet.i32 %924, 0
  %926 = icmp eq i32 %925, 1073415
  br i1 %926, label %929, label %927

; <label>:927                                     ; preds = %834
  %928 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 -1, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  br label %932

; <label>:929                                     ; preds = %834
  %930 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %192, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %931 = icmp eq i32 %192, -1
  br i1 %931, label %932, label %936

; <label>:932                                     ; preds = %929, %927
  %933 = phi i32 [ %928, %927 ], [ %930, %929 ]
  %934 = icmp eq i32 %933, -1
  br i1 %934, label %935, label %936

; <label>:935                                     ; preds = %932
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %6070

; <label>:936                                     ; preds = %932, %929
  %937 = phi i32 [ %933, %932 ], [ %192, %929 ]
  %938 = lshr i32 %937, 8
  %939 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 12, i32 4 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=4>
  %940 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %939, i32 %938, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %941 = extractvalue %dx.types.ResRet.i32 %940, 0
  %942 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %941, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %943 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %942, %dx.types.ResourceProperties { i32 13, i32 32768 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %944 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %945 = extractvalue %dx.types.CBufRet.i32 %944, 0
  %946 = extractvalue %dx.types.CBufRet.i32 %944, 1
  %947 = extractvalue %dx.types.CBufRet.i32 %944, 2
  %948 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %949 = extractvalue %dx.types.CBufRet.i32 %948, 0
  %950 = extractvalue %dx.types.CBufRet.i32 %948, 1
  %951 = extractvalue %dx.types.CBufRet.i32 %948, 2
  %952 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %953 = extractvalue %dx.types.CBufRet.i32 %952, 0
  %954 = extractvalue %dx.types.CBufRet.i32 %952, 1
  %955 = extractvalue %dx.types.CBufRet.i32 %952, 2
  %956 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %957 = extractvalue %dx.types.CBufRet.i32 %956, 0
  %958 = extractvalue %dx.types.CBufRet.i32 %956, 1
  %959 = extractvalue %dx.types.CBufRet.i32 %956, 2
  %960 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %961 = extractvalue %dx.types.CBufRet.i32 %960, 0
  %962 = extractvalue %dx.types.CBufRet.i32 %960, 1
  %963 = extractvalue %dx.types.CBufRet.i32 %960, 2
  %964 = extractvalue %dx.types.CBufRet.i32 %960, 3
  %965 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %966 = extractvalue %dx.types.CBufRet.i32 %965, 0
  %967 = extractvalue %dx.types.CBufRet.i32 %965, 1
  %968 = extractvalue %dx.types.CBufRet.i32 %965, 2
  %969 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %970 = extractvalue %dx.types.CBufRet.i32 %969, 0
  %971 = extractvalue %dx.types.CBufRet.i32 %969, 1
  %972 = extractvalue %dx.types.CBufRet.i32 %969, 2
  %973 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %974 = extractvalue %dx.types.CBufRet.i32 %973, 0
  %975 = extractvalue %dx.types.CBufRet.i32 %973, 1
  %976 = extractvalue %dx.types.CBufRet.i32 %973, 2
  %977 = extractvalue %dx.types.CBufRet.i32 %973, 3
  %978 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %979 = extractvalue %dx.types.CBufRet.i32 %978, 0
  %980 = extractvalue %dx.types.CBufRet.i32 %978, 1
  %981 = extractvalue %dx.types.CBufRet.i32 %978, 2
  %982 = extractvalue %dx.types.CBufRet.i32 %978, 3
  %983 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %984 = extractvalue %dx.types.CBufRet.i32 %983, 0
  %985 = extractvalue %dx.types.CBufRet.i32 %983, 1
  %986 = extractvalue %dx.types.CBufRet.i32 %983, 2
  %987 = extractvalue %dx.types.CBufRet.i32 %983, 3
  %988 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %989 = extractvalue %dx.types.CBufRet.i32 %988, 0
  %990 = extractvalue %dx.types.CBufRet.i32 %988, 1
  %991 = extractvalue %dx.types.CBufRet.i32 %988, 2
  %992 = extractvalue %dx.types.CBufRet.i32 %988, 3
  %993 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %994 = extractvalue %dx.types.CBufRet.i32 %993, 0
  %995 = extractvalue %dx.types.CBufRet.i32 %993, 1
  %996 = extractvalue %dx.types.CBufRet.i32 %993, 2
  %997 = extractvalue %dx.types.CBufRet.i32 %993, 3
  %998 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %999 = extractvalue %dx.types.CBufRet.i32 %998, 0
  %1000 = extractvalue %dx.types.CBufRet.i32 %998, 1
  %1001 = extractvalue %dx.types.CBufRet.i32 %998, 2
  %1002 = extractvalue %dx.types.CBufRet.i32 %998, 3
  %1003 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %1004 = extractvalue %dx.types.CBufRet.i32 %1003, 0
  %1005 = extractvalue %dx.types.CBufRet.i32 %1003, 1
  %1006 = extractvalue %dx.types.CBufRet.i32 %1003, 2
  %1007 = extractvalue %dx.types.CBufRet.i32 %1003, 3
  %1008 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %1009 = extractvalue %dx.types.CBufRet.i32 %1008, 0
  %1010 = extractvalue %dx.types.CBufRet.i32 %1008, 1
  %1011 = extractvalue %dx.types.CBufRet.i32 %1008, 2
  %1012 = extractvalue %dx.types.CBufRet.i32 %1008, 3
  %1013 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %1014 = extractvalue %dx.types.CBufRet.i32 %1013, 0
  %1015 = extractvalue %dx.types.CBufRet.i32 %1013, 1
  %1016 = extractvalue %dx.types.CBufRet.i32 %1013, 2
  %1017 = extractvalue %dx.types.CBufRet.i32 %1013, 3
  %1018 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %1019 = extractvalue %dx.types.CBufRet.i32 %1018, 0
  %1020 = extractvalue %dx.types.CBufRet.i32 %1018, 1
  %1021 = extractvalue %dx.types.CBufRet.i32 %1018, 2
  %1022 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %1023 = extractvalue %dx.types.CBufRet.i32 %1022, 0
  %1024 = extractvalue %dx.types.CBufRet.i32 %1022, 1
  %1025 = extractvalue %dx.types.CBufRet.i32 %1022, 2
  %1026 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %1027 = extractvalue %dx.types.CBufRet.i32 %1026, 0
  %1028 = extractvalue %dx.types.CBufRet.i32 %1026, 1
  %1029 = extractvalue %dx.types.CBufRet.i32 %1026, 2
  %1030 = extractvalue %dx.types.CBufRet.i32 %1026, 3
  %1031 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %1032 = extractvalue %dx.types.CBufRet.i32 %1031, 0
  %1033 = extractvalue %dx.types.CBufRet.i32 %1031, 1
  %1034 = extractvalue %dx.types.CBufRet.i32 %1031, 2
  %1035 = extractvalue %dx.types.CBufRet.i32 %1031, 3
  %1036 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %1037 = extractvalue %dx.types.CBufRet.i32 %1036, 0
  %1038 = extractvalue %dx.types.CBufRet.i32 %1036, 3
  %1039 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %1040 = extractvalue %dx.types.CBufRet.i32 %1039, 2
  %1041 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %1042 = extractvalue %dx.types.CBufRet.i32 %1041, 1
  %1043 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 25)  ; CBufferLoadLegacy(handle,regIndex)
  %1044 = extractvalue %dx.types.CBufRet.i32 %1043, 0
  %1045 = extractvalue %dx.types.CBufRet.i32 %1043, 1
  %1046 = extractvalue %dx.types.CBufRet.i32 %1043, 2
  %1047 = extractvalue %dx.types.CBufRet.i32 %1043, 3
  %1048 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %1049 = extractvalue %dx.types.CBufRet.i32 %1048, 0
  %1050 = extractvalue %dx.types.CBufRet.i32 %1048, 1
  %1051 = extractvalue %dx.types.CBufRet.i32 %1048, 2
  %1052 = extractvalue %dx.types.CBufRet.i32 %1048, 3
  %1053 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %1054 = extractvalue %dx.types.CBufRet.i32 %1053, 0
  %1055 = extractvalue %dx.types.CBufRet.i32 %1053, 1
  %1056 = extractvalue %dx.types.CBufRet.i32 %1053, 2
  %1057 = extractvalue %dx.types.CBufRet.i32 %1053, 3
  %1058 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %1059 = extractvalue %dx.types.CBufRet.i32 %1058, 0
  %1060 = extractvalue %dx.types.CBufRet.i32 %1058, 1
  %1061 = extractvalue %dx.types.CBufRet.i32 %1058, 2
  %1062 = extractvalue %dx.types.CBufRet.i32 %1058, 3
  %1063 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %1064 = extractvalue %dx.types.CBufRet.i32 %1063, 0
  %1065 = extractvalue %dx.types.CBufRet.i32 %1063, 1
  %1066 = extractvalue %dx.types.CBufRet.i32 %1063, 2
  %1067 = extractvalue %dx.types.CBufRet.i32 %1063, 3
  %1068 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %1069 = extractvalue %dx.types.CBufRet.i32 %1068, 0
  %1070 = extractvalue %dx.types.CBufRet.i32 %1068, 1
  %1071 = extractvalue %dx.types.CBufRet.i32 %1068, 2
  %1072 = extractvalue %dx.types.CBufRet.i32 %1068, 3
  %1073 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %1074 = extractvalue %dx.types.CBufRet.i32 %1073, 0
  %1075 = extractvalue %dx.types.CBufRet.i32 %1073, 1
  %1076 = extractvalue %dx.types.CBufRet.i32 %1073, 2
  %1077 = extractvalue %dx.types.CBufRet.i32 %1073, 3
  %1078 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %1079 = extractvalue %dx.types.CBufRet.i32 %1078, 0
  %1080 = extractvalue %dx.types.CBufRet.i32 %1078, 1
  %1081 = extractvalue %dx.types.CBufRet.i32 %1078, 2
  %1082 = extractvalue %dx.types.CBufRet.i32 %1078, 3
  %1083 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %1084 = extractvalue %dx.types.CBufRet.i32 %1083, 0
  %1085 = extractvalue %dx.types.CBufRet.i32 %1083, 1
  %1086 = extractvalue %dx.types.CBufRet.i32 %1083, 2
  %1087 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %1088 = extractvalue %dx.types.CBufRet.i32 %1087, 2
  %1089 = extractvalue %dx.types.CBufRet.i32 %1087, 3
  %1090 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %1091 = extractvalue %dx.types.CBufRet.i32 %1090, 0
  %1092 = extractvalue %dx.types.CBufRet.i32 %1090, 2
  %1093 = extractvalue %dx.types.CBufRet.i32 %1090, 3
  %1094 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %1095 = extractvalue %dx.types.CBufRet.i32 %1094, 0
  %1096 = extractvalue %dx.types.CBufRet.i32 %1094, 1
  %1097 = extractvalue %dx.types.CBufRet.i32 %1094, 2
  %1098 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %1099 = extractvalue %dx.types.CBufRet.i32 %1098, 0
  %1100 = extractvalue %dx.types.CBufRet.i32 %1098, 2
  %1101 = extractvalue %dx.types.CBufRet.i32 %1098, 3
  %1102 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %1103 = extractvalue %dx.types.CBufRet.i32 %1102, 0
  %1104 = extractvalue %dx.types.CBufRet.i32 %1102, 1
  %1105 = extractvalue %dx.types.CBufRet.i32 %1102, 3
  %1106 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %1107 = extractvalue %dx.types.CBufRet.i32 %1106, 0
  %1108 = extractvalue %dx.types.CBufRet.i32 %1106, 1
  %1109 = extractvalue %dx.types.CBufRet.i32 %1106, 2
  %1110 = extractvalue %dx.types.CBufRet.i32 %1106, 3
  %1111 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %1112 = extractvalue %dx.types.CBufRet.i32 %1111, 0
  %1113 = extractvalue %dx.types.CBufRet.i32 %1111, 1
  %1114 = extractvalue %dx.types.CBufRet.i32 %1111, 2
  %1115 = extractvalue %dx.types.CBufRet.i32 %1111, 3
  %1116 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %1117 = extractvalue %dx.types.CBufRet.i32 %1116, 0
  %1118 = extractvalue %dx.types.CBufRet.i32 %1116, 1
  %1119 = extractvalue %dx.types.CBufRet.i32 %1116, 2
  %1120 = extractvalue %dx.types.CBufRet.i32 %1116, 3
  %1121 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %1122 = extractvalue %dx.types.CBufRet.i32 %1121, 0
  %1123 = extractvalue %dx.types.CBufRet.i32 %1121, 1
  %1124 = extractvalue %dx.types.CBufRet.i32 %1121, 2
  %1125 = extractvalue %dx.types.CBufRet.i32 %1121, 3
  %1126 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %1127 = extractvalue %dx.types.CBufRet.i32 %1126, 0
  %1128 = extractvalue %dx.types.CBufRet.i32 %1126, 1
  %1129 = extractvalue %dx.types.CBufRet.i32 %1126, 2
  %1130 = extractvalue %dx.types.CBufRet.i32 %1126, 3
  %1131 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %1132 = extractvalue %dx.types.CBufRet.i32 %1131, 0
  %1133 = extractvalue %dx.types.CBufRet.i32 %1131, 1
  %1134 = extractvalue %dx.types.CBufRet.i32 %1131, 2
  %1135 = extractvalue %dx.types.CBufRet.i32 %1131, 3
  %1136 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 45)  ; CBufferLoadLegacy(handle,regIndex)
  %1137 = extractvalue %dx.types.CBufRet.i32 %1136, 0
  %1138 = extractvalue %dx.types.CBufRet.i32 %1136, 1
  %1139 = extractvalue %dx.types.CBufRet.i32 %1136, 2
  %1140 = extractvalue %dx.types.CBufRet.i32 %1136, 3
  %1141 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 46)  ; CBufferLoadLegacy(handle,regIndex)
  %1142 = extractvalue %dx.types.CBufRet.i32 %1141, 0
  %1143 = extractvalue %dx.types.CBufRet.i32 %1141, 1
  %1144 = extractvalue %dx.types.CBufRet.i32 %1141, 2
  %1145 = extractvalue %dx.types.CBufRet.i32 %1141, 3
  %1146 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 47)  ; CBufferLoadLegacy(handle,regIndex)
  %1147 = extractvalue %dx.types.CBufRet.i32 %1146, 0
  %1148 = extractvalue %dx.types.CBufRet.i32 %1146, 1
  %1149 = extractvalue %dx.types.CBufRet.i32 %1146, 2
  %1150 = extractvalue %dx.types.CBufRet.i32 %1146, 3
  %1151 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 48)  ; CBufferLoadLegacy(handle,regIndex)
  %1152 = extractvalue %dx.types.CBufRet.i32 %1151, 0
  %1153 = extractvalue %dx.types.CBufRet.i32 %1151, 1
  %1154 = extractvalue %dx.types.CBufRet.i32 %1151, 2
  %1155 = extractvalue %dx.types.CBufRet.i32 %1151, 3
  %1156 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 49)  ; CBufferLoadLegacy(handle,regIndex)
  %1157 = extractvalue %dx.types.CBufRet.i32 %1156, 0
  %1158 = extractvalue %dx.types.CBufRet.i32 %1156, 1
  %1159 = extractvalue %dx.types.CBufRet.i32 %1156, 2
  %1160 = extractvalue %dx.types.CBufRet.i32 %1156, 3
  %1161 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 50)  ; CBufferLoadLegacy(handle,regIndex)
  %1162 = extractvalue %dx.types.CBufRet.i32 %1161, 0
  %1163 = extractvalue %dx.types.CBufRet.i32 %1161, 1
  %1164 = extractvalue %dx.types.CBufRet.i32 %1161, 2
  %1165 = extractvalue %dx.types.CBufRet.i32 %1161, 3
  %1166 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 51)  ; CBufferLoadLegacy(handle,regIndex)
  %1167 = extractvalue %dx.types.CBufRet.i32 %1166, 0
  %1168 = extractvalue %dx.types.CBufRet.i32 %1166, 1
  %1169 = extractvalue %dx.types.CBufRet.i32 %1166, 2
  %1170 = extractvalue %dx.types.CBufRet.i32 %1166, 3
  %1171 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 52)  ; CBufferLoadLegacy(handle,regIndex)
  %1172 = extractvalue %dx.types.CBufRet.i32 %1171, 0
  %1173 = extractvalue %dx.types.CBufRet.i32 %1171, 1
  %1174 = extractvalue %dx.types.CBufRet.i32 %1171, 2
  %1175 = extractvalue %dx.types.CBufRet.i32 %1171, 3
  %1176 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 53)  ; CBufferLoadLegacy(handle,regIndex)
  %1177 = extractvalue %dx.types.CBufRet.i32 %1176, 0
  %1178 = extractvalue %dx.types.CBufRet.i32 %1176, 1
  %1179 = extractvalue %dx.types.CBufRet.i32 %1176, 2
  %1180 = extractvalue %dx.types.CBufRet.i32 %1176, 3
  %1181 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 54)  ; CBufferLoadLegacy(handle,regIndex)
  %1182 = extractvalue %dx.types.CBufRet.i32 %1181, 0
  %1183 = extractvalue %dx.types.CBufRet.i32 %1181, 1
  %1184 = extractvalue %dx.types.CBufRet.i32 %1181, 2
  %1185 = extractvalue %dx.types.CBufRet.i32 %1181, 3
  %1186 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 55)  ; CBufferLoadLegacy(handle,regIndex)
  %1187 = extractvalue %dx.types.CBufRet.i32 %1186, 0
  %1188 = extractvalue %dx.types.CBufRet.i32 %1186, 1
  %1189 = extractvalue %dx.types.CBufRet.i32 %1186, 2
  %1190 = extractvalue %dx.types.CBufRet.i32 %1186, 3
  %1191 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 56)  ; CBufferLoadLegacy(handle,regIndex)
  %1192 = extractvalue %dx.types.CBufRet.i32 %1191, 0
  %1193 = extractvalue %dx.types.CBufRet.i32 %1191, 1
  %1194 = extractvalue %dx.types.CBufRet.i32 %1191, 2
  %1195 = extractvalue %dx.types.CBufRet.i32 %1191, 3
  %1196 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 57)  ; CBufferLoadLegacy(handle,regIndex)
  %1197 = extractvalue %dx.types.CBufRet.i32 %1196, 0
  %1198 = extractvalue %dx.types.CBufRet.i32 %1196, 1
  %1199 = extractvalue %dx.types.CBufRet.i32 %1196, 2
  %1200 = extractvalue %dx.types.CBufRet.i32 %1196, 3
  %1201 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 58)  ; CBufferLoadLegacy(handle,regIndex)
  %1202 = extractvalue %dx.types.CBufRet.i32 %1201, 0
  %1203 = bitcast i32 %945 to float
  %1204 = bitcast i32 %946 to float
  %1205 = bitcast i32 %947 to float
  %1206 = bitcast i32 %949 to float
  %1207 = bitcast i32 %950 to float
  %1208 = bitcast i32 %951 to float
  %1209 = bitcast i32 %953 to float
  %1210 = bitcast i32 %954 to float
  %1211 = bitcast i32 %955 to float
  %1212 = bitcast i32 %957 to float
  %1213 = bitcast i32 %958 to float
  %1214 = bitcast i32 %959 to float
  %1215 = bitcast i32 %961 to float
  %1216 = bitcast i32 %962 to float
  %1217 = bitcast i32 %963 to float
  %1218 = bitcast i32 %964 to float
  %1219 = bitcast i32 %966 to float
  %1220 = bitcast i32 %967 to float
  %1221 = bitcast i32 %968 to float
  %1222 = bitcast i32 %970 to float
  %1223 = bitcast i32 %971 to float
  %1224 = bitcast i32 %972 to float
  %1225 = bitcast i32 %974 to float
  %1226 = bitcast i32 %975 to float
  %1227 = bitcast i32 %976 to float
  %1228 = bitcast i32 %977 to float
  %1229 = bitcast i32 %979 to float
  %1230 = bitcast i32 %980 to float
  %1231 = bitcast i32 %981 to float
  %1232 = bitcast i32 %982 to float
  %1233 = bitcast i32 %984 to float
  %1234 = bitcast i32 %985 to float
  %1235 = bitcast i32 %986 to float
  %1236 = bitcast i32 %987 to float
  %1237 = bitcast i32 %989 to float
  %1238 = bitcast i32 %990 to float
  %1239 = bitcast i32 %991 to float
  %1240 = bitcast i32 %992 to float
  %1241 = bitcast i32 %994 to float
  %1242 = bitcast i32 %995 to float
  %1243 = bitcast i32 %996 to float
  %1244 = bitcast i32 %997 to float
  %1245 = bitcast i32 %999 to float
  %1246 = bitcast i32 %1000 to float
  %1247 = bitcast i32 %1001 to float
  %1248 = bitcast i32 %1002 to float
  %1249 = bitcast i32 %1004 to float
  %1250 = bitcast i32 %1005 to float
  %1251 = bitcast i32 %1006 to float
  %1252 = bitcast i32 %1007 to float
  %1253 = bitcast i32 %1009 to float
  %1254 = bitcast i32 %1010 to float
  %1255 = bitcast i32 %1011 to float
  %1256 = bitcast i32 %1012 to float
  %1257 = bitcast i32 %1014 to float
  %1258 = bitcast i32 %1015 to float
  %1259 = bitcast i32 %1016 to float
  %1260 = bitcast i32 %1017 to float
  %1261 = bitcast i32 %1019 to float
  %1262 = bitcast i32 %1020 to float
  %1263 = bitcast i32 %1021 to float
  %1264 = bitcast i32 %1023 to float
  %1265 = bitcast i32 %1024 to float
  %1266 = bitcast i32 %1025 to float
  %1267 = bitcast i32 %1027 to float
  %1268 = bitcast i32 %1028 to float
  %1269 = bitcast i32 %1029 to float
  %1270 = bitcast i32 %1030 to float
  %1271 = bitcast i32 %1032 to float
  %1272 = bitcast i32 %1033 to float
  %1273 = bitcast i32 %1034 to float
  %1274 = bitcast i32 %1035 to float
  %1275 = bitcast i32 %1037 to float
  %1276 = bitcast i32 %1038 to float
  %1277 = bitcast i32 %1040 to float
  %1278 = bitcast i32 %1042 to float
  %1279 = bitcast i32 %1044 to float
  %1280 = bitcast i32 %1045 to float
  %1281 = bitcast i32 %1046 to float
  %1282 = bitcast i32 %1047 to float
  %1283 = bitcast i32 %1049 to float
  %1284 = bitcast i32 %1050 to float
  %1285 = bitcast i32 %1051 to float
  %1286 = bitcast i32 %1052 to float
  %1287 = bitcast i32 %1054 to float
  %1288 = bitcast i32 %1055 to float
  %1289 = bitcast i32 %1056 to float
  %1290 = bitcast i32 %1057 to float
  %1291 = bitcast i32 %1059 to float
  %1292 = bitcast i32 %1060 to float
  %1293 = bitcast i32 %1061 to float
  %1294 = bitcast i32 %1062 to float
  %1295 = bitcast i32 %1064 to float
  %1296 = bitcast i32 %1065 to float
  %1297 = bitcast i32 %1066 to float
  %1298 = bitcast i32 %1067 to float
  %1299 = bitcast i32 %1069 to float
  %1300 = bitcast i32 %1070 to float
  %1301 = bitcast i32 %1071 to float
  %1302 = bitcast i32 %1072 to float
  %1303 = bitcast i32 %1074 to float
  %1304 = bitcast i32 %1075 to float
  %1305 = bitcast i32 %1076 to float
  %1306 = bitcast i32 %1077 to float
  %1307 = bitcast i32 %1079 to float
  %1308 = bitcast i32 %1080 to float
  %1309 = bitcast i32 %1081 to float
  %1310 = bitcast i32 %1082 to float
  %1311 = bitcast i32 %1084 to float
  %1312 = bitcast i32 %1085 to float
  %1313 = bitcast i32 %1086 to float
  %1314 = bitcast i32 %1088 to float
  %1315 = bitcast i32 %1089 to float
  %1316 = bitcast i32 %1091 to float
  %1317 = bitcast i32 %1092 to float
  %1318 = bitcast i32 %1093 to float
  %1319 = bitcast i32 %1095 to float
  %1320 = bitcast i32 %1096 to float
  %1321 = bitcast i32 %1097 to float
  %1322 = bitcast i32 %1099 to float
  %1323 = bitcast i32 %1100 to float
  %1324 = bitcast i32 %1101 to float
  %1325 = bitcast i32 %1103 to float
  %1326 = bitcast i32 %1104 to float
  %1327 = bitcast i32 %1105 to float
  %1328 = bitcast i32 %1107 to float
  %1329 = bitcast i32 %1108 to float
  %1330 = bitcast i32 %1109 to float
  %1331 = bitcast i32 %1110 to float
  %1332 = bitcast i32 %1112 to float
  %1333 = bitcast i32 %1113 to float
  %1334 = bitcast i32 %1114 to float
  %1335 = bitcast i32 %1115 to float
  %1336 = bitcast i32 %1117 to float
  %1337 = bitcast i32 %1118 to float
  %1338 = bitcast i32 %1119 to float
  %1339 = bitcast i32 %1120 to float
  %1340 = bitcast i32 %1122 to float
  %1341 = bitcast i32 %1123 to float
  %1342 = bitcast i32 %1124 to float
  %1343 = bitcast i32 %1125 to float
  %1344 = bitcast i32 %1127 to float
  %1345 = bitcast i32 %1128 to float
  %1346 = bitcast i32 %1129 to float
  %1347 = bitcast i32 %1130 to float
  %1348 = bitcast i32 %1132 to float
  %1349 = bitcast i32 %1133 to float
  %1350 = bitcast i32 %1134 to float
  %1351 = bitcast i32 %1135 to float
  %1352 = bitcast i32 %1137 to float
  %1353 = bitcast i32 %1138 to float
  %1354 = bitcast i32 %1139 to float
  %1355 = bitcast i32 %1140 to float
  %1356 = bitcast i32 %1142 to float
  %1357 = bitcast i32 %1143 to float
  %1358 = bitcast i32 %1144 to float
  %1359 = bitcast i32 %1145 to float
  %1360 = bitcast i32 %1147 to float
  %1361 = bitcast i32 %1148 to float
  %1362 = bitcast i32 %1149 to float
  %1363 = bitcast i32 %1150 to float
  %1364 = bitcast i32 %1152 to float
  %1365 = bitcast i32 %1153 to float
  %1366 = bitcast i32 %1154 to float
  %1367 = bitcast i32 %1155 to float
  %1368 = bitcast i32 %1157 to float
  %1369 = bitcast i32 %1158 to float
  %1370 = bitcast i32 %1159 to float
  %1371 = bitcast i32 %1160 to float
  %1372 = bitcast i32 %1162 to float
  %1373 = bitcast i32 %1163 to float
  %1374 = bitcast i32 %1164 to float
  %1375 = bitcast i32 %1165 to float
  %1376 = bitcast i32 %1167 to float
  %1377 = bitcast i32 %1168 to float
  %1378 = bitcast i32 %1169 to float
  %1379 = bitcast i32 %1170 to float
  %1380 = bitcast i32 %1172 to float
  %1381 = bitcast i32 %1173 to float
  %1382 = bitcast i32 %1174 to float
  %1383 = bitcast i32 %1175 to float
  %1384 = bitcast i32 %1177 to float
  %1385 = bitcast i32 %1178 to float
  %1386 = bitcast i32 %1179 to float
  %1387 = bitcast i32 %1180 to float
  %1388 = bitcast i32 %1182 to float
  %1389 = bitcast i32 %1183 to float
  %1390 = bitcast i32 %1184 to float
  %1391 = bitcast i32 %1185 to float
  %1392 = bitcast i32 %1187 to float
  %1393 = bitcast i32 %1188 to float
  %1394 = bitcast i32 %1189 to float
  %1395 = bitcast i32 %1190 to float
  %1396 = bitcast i32 %1192 to float
  %1397 = bitcast i32 %1193 to float
  %1398 = bitcast i32 %1194 to float
  %1399 = bitcast i32 %1195 to float
  %1400 = bitcast i32 %1197 to float
  %1401 = bitcast i32 %1198 to float
  %1402 = bitcast i32 %1199 to float
  %1403 = bitcast i32 %1200 to float
  %1404 = bitcast i32 %1202 to float
  %1405 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 59)  ; CBufferLoadLegacy(handle,regIndex)
  %1406 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 82)  ; CBufferLoadLegacy(handle,regIndex)
  %1407 = extractvalue %dx.types.CBufRet.i32 %1406, 0
  %1408 = extractvalue %dx.types.CBufRet.i32 %1406, 1
  %1409 = extractvalue %dx.types.CBufRet.i32 %1406, 2
  %1410 = extractvalue %dx.types.CBufRet.i32 %1406, 3
  %1411 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 60)  ; CBufferLoadLegacy(handle,regIndex)
  %1412 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 83)  ; CBufferLoadLegacy(handle,regIndex)
  %1413 = extractvalue %dx.types.CBufRet.i32 %1412, 0
  %1414 = extractvalue %dx.types.CBufRet.i32 %1412, 1
  %1415 = extractvalue %dx.types.CBufRet.i32 %1412, 2
  %1416 = extractvalue %dx.types.CBufRet.i32 %1412, 3
  %1417 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 61)  ; CBufferLoadLegacy(handle,regIndex)
  %1418 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 84)  ; CBufferLoadLegacy(handle,regIndex)
  %1419 = extractvalue %dx.types.CBufRet.i32 %1418, 0
  %1420 = extractvalue %dx.types.CBufRet.i32 %1418, 1
  %1421 = extractvalue %dx.types.CBufRet.i32 %1418, 2
  %1422 = extractvalue %dx.types.CBufRet.i32 %1418, 3
  %1423 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 62)  ; CBufferLoadLegacy(handle,regIndex)
  %1424 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 85)  ; CBufferLoadLegacy(handle,regIndex)
  %1425 = extractvalue %dx.types.CBufRet.i32 %1424, 0
  %1426 = extractvalue %dx.types.CBufRet.i32 %1424, 1
  %1427 = extractvalue %dx.types.CBufRet.i32 %1424, 2
  %1428 = extractvalue %dx.types.CBufRet.i32 %1424, 3
  %1429 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 63)  ; CBufferLoadLegacy(handle,regIndex)
  %1430 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 86)  ; CBufferLoadLegacy(handle,regIndex)
  %1431 = extractvalue %dx.types.CBufRet.i32 %1430, 0
  %1432 = extractvalue %dx.types.CBufRet.i32 %1430, 1
  %1433 = extractvalue %dx.types.CBufRet.i32 %1430, 2
  %1434 = extractvalue %dx.types.CBufRet.i32 %1430, 3
  %1435 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 64)  ; CBufferLoadLegacy(handle,regIndex)
  %1436 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 87)  ; CBufferLoadLegacy(handle,regIndex)
  %1437 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1438 = extractvalue %dx.types.CBufRet.i32 %1436, 0
  %1439 = extractvalue %dx.types.CBufRet.i32 %1437, 0
  %1440 = extractvalue %dx.types.CBufRet.i32 %1437, 1
  %1441 = extractvalue %dx.types.CBufRet.i32 %1437, 2
  %1442 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 65)  ; CBufferLoadLegacy(handle,regIndex)
  %1443 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %943, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1444 = extractvalue %dx.types.CBufRet.i32 %1443, 3
  %1445 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1407, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1446 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1445, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1447 = and i32 %919, 255
  %1448 = icmp eq i32 %1447, 0
  %1449 = and i32 %1407, 65535
  %1450 = select i1 %1448, i32 %1449, i32 0
  %1451 = or i32 %920, %1450
  %1452 = or i32 %1451, 16711680
  %1453 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1408, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1454 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1453, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1455 = icmp eq i32 %1447, 1
  br i1 %1455, label %1456, label %1460

; <label>:1456                                    ; preds = %936
  %1457 = and i32 %1408, 65535
  %1458 = and i32 %1452, -65536
  %1459 = or i32 %1458, %1457
  br label %1460

; <label>:1460                                    ; preds = %1456, %936
  %1461 = phi i32 [ %1459, %1456 ], [ %1452, %936 ]
  %1462 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1409, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1463 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1462, %dx.types.ResourceProperties { i32 7, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<4xF32>
  %1464 = and i32 %1461, -16777216
  %1465 = icmp eq i32 %1464, 33554432
  br i1 %1465, label %1466, label %1470

; <label>:1466                                    ; preds = %1460
  %1467 = and i32 %1409, 65535
  %1468 = and i32 %1461, -65536
  %1469 = or i32 %1468, %1467
  br label %1470

; <label>:1470                                    ; preds = %1466, %1460
  %1471 = phi i32 [ %1469, %1466 ], [ %1461, %1460 ]
  %1472 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1410, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1473 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1472, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1474 = and i32 %1471, -16777216
  %1475 = icmp eq i32 %1474, 50331648
  br i1 %1475, label %1476, label %1480

; <label>:1476                                    ; preds = %1470
  %1477 = and i32 %1410, 65535
  %1478 = and i32 %1471, -65536
  %1479 = or i32 %1478, %1477
  br label %1480

; <label>:1480                                    ; preds = %1476, %1470
  %1481 = phi i32 [ %1479, %1476 ], [ %1471, %1470 ]
  %1482 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1413, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1483 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1482, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1484 = and i32 %1481, -16777216
  %1485 = icmp eq i32 %1484, 67108864
  br i1 %1485, label %1486, label %1490

; <label>:1486                                    ; preds = %1480
  %1487 = and i32 %1413, 65535
  %1488 = and i32 %1481, -65536
  %1489 = or i32 %1488, %1487
  br label %1490

; <label>:1490                                    ; preds = %1486, %1480
  %1491 = phi i32 [ %1489, %1486 ], [ %1481, %1480 ]
  %1492 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1414, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1493 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1492, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1494 = and i32 %1491, -16777216
  %1495 = icmp eq i32 %1494, 83886080
  br i1 %1495, label %1496, label %1500

; <label>:1496                                    ; preds = %1490
  %1497 = and i32 %1414, 65535
  %1498 = and i32 %1491, -65536
  %1499 = or i32 %1498, %1497
  br label %1500

; <label>:1500                                    ; preds = %1496, %1490
  %1501 = phi i32 [ %1499, %1496 ], [ %1491, %1490 ]
  %1502 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1415, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1503 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1502, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1504 = and i32 %1501, -16777216
  %1505 = icmp eq i32 %1504, 100663296
  br i1 %1505, label %1506, label %1510

; <label>:1506                                    ; preds = %1500
  %1507 = and i32 %1415, 65535
  %1508 = and i32 %1501, -65536
  %1509 = or i32 %1508, %1507
  br label %1510

; <label>:1510                                    ; preds = %1506, %1500
  %1511 = phi i32 [ %1509, %1506 ], [ %1501, %1500 ]
  %1512 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1416, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1513 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1512, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1514 = and i32 %1511, -16777216
  %1515 = icmp eq i32 %1514, 117440512
  br i1 %1515, label %1516, label %1520

; <label>:1516                                    ; preds = %1510
  %1517 = and i32 %1416, 65535
  %1518 = and i32 %1511, -65536
  %1519 = or i32 %1518, %1517
  br label %1520

; <label>:1520                                    ; preds = %1516, %1510
  %1521 = phi i32 [ %1519, %1516 ], [ %1511, %1510 ]
  %1522 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1419, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1523 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1522, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1524 = and i32 %1521, -16777216
  %1525 = icmp eq i32 %1524, 134217728
  br i1 %1525, label %1526, label %1530

; <label>:1526                                    ; preds = %1520
  %1527 = and i32 %1419, 65535
  %1528 = and i32 %1521, -65536
  %1529 = or i32 %1528, %1527
  br label %1530

; <label>:1530                                    ; preds = %1526, %1520
  %1531 = phi i32 [ %1529, %1526 ], [ %1521, %1520 ]
  %1532 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1420, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1533 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1532, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1534 = and i32 %1531, -16777216
  %1535 = icmp eq i32 %1534, 150994944
  br i1 %1535, label %1536, label %1540

; <label>:1536                                    ; preds = %1530
  %1537 = and i32 %1420, 65535
  %1538 = and i32 %1531, -65536
  %1539 = or i32 %1538, %1537
  br label %1540

; <label>:1540                                    ; preds = %1536, %1530
  %1541 = phi i32 [ %1539, %1536 ], [ %1531, %1530 ]
  %1542 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1421, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1543 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1542, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1544 = and i32 %1541, -16777216
  %1545 = icmp eq i32 %1544, 167772160
  br i1 %1545, label %1546, label %1550

; <label>:1546                                    ; preds = %1540
  %1547 = and i32 %1421, 65535
  %1548 = and i32 %1541, -65536
  %1549 = or i32 %1548, %1547
  br label %1550

; <label>:1550                                    ; preds = %1546, %1540
  %1551 = phi i32 [ %1549, %1546 ], [ %1541, %1540 ]
  %1552 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1422, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1553 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1552, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1554 = and i32 %1551, -16777216
  %1555 = icmp eq i32 %1554, 184549376
  br i1 %1555, label %1556, label %1560

; <label>:1556                                    ; preds = %1550
  %1557 = and i32 %1422, 65535
  %1558 = and i32 %1551, -65536
  %1559 = or i32 %1558, %1557
  br label %1560

; <label>:1560                                    ; preds = %1556, %1550
  %1561 = phi i32 [ %1559, %1556 ], [ %1551, %1550 ]
  %1562 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1425, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1563 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1562, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1564 = and i32 %1561, -16777216
  %1565 = icmp eq i32 %1564, 201326592
  br i1 %1565, label %1566, label %1570

; <label>:1566                                    ; preds = %1560
  %1567 = and i32 %1425, 65535
  %1568 = and i32 %1561, -65536
  %1569 = or i32 %1568, %1567
  br label %1570

; <label>:1570                                    ; preds = %1566, %1560
  %1571 = phi i32 [ %1569, %1566 ], [ %1561, %1560 ]
  %1572 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1426, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1573 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1572, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1574 = and i32 %1571, -16777216
  %1575 = icmp eq i32 %1574, 218103808
  br i1 %1575, label %1576, label %1580

; <label>:1576                                    ; preds = %1570
  %1577 = and i32 %1426, 65535
  %1578 = and i32 %1571, -65536
  %1579 = or i32 %1578, %1577
  br label %1580

; <label>:1580                                    ; preds = %1576, %1570
  %1581 = phi i32 [ %1579, %1576 ], [ %1571, %1570 ]
  %1582 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1427, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1583 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1582, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1584 = and i32 %1581, -16777216
  %1585 = icmp eq i32 %1584, 234881024
  br i1 %1585, label %1586, label %1590

; <label>:1586                                    ; preds = %1580
  %1587 = and i32 %1427, 65535
  %1588 = and i32 %1581, -65536
  %1589 = or i32 %1588, %1587
  br label %1590

; <label>:1590                                    ; preds = %1586, %1580
  %1591 = phi i32 [ %1589, %1586 ], [ %1581, %1580 ]
  %1592 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1428, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1593 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1592, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1594 = and i32 %1591, -16777216
  %1595 = icmp eq i32 %1594, 251658240
  br i1 %1595, label %1596, label %1600

; <label>:1596                                    ; preds = %1590
  %1597 = and i32 %1428, 65535
  %1598 = and i32 %1591, -65536
  %1599 = or i32 %1598, %1597
  br label %1600

; <label>:1600                                    ; preds = %1596, %1590
  %1601 = phi i32 [ %1599, %1596 ], [ %1591, %1590 ]
  %1602 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1431, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1603 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1602, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1604 = and i32 %1601, -16777216
  %1605 = icmp eq i32 %1604, 268435456
  br i1 %1605, label %1606, label %1610

; <label>:1606                                    ; preds = %1600
  %1607 = and i32 %1431, 65535
  %1608 = and i32 %1601, -65536
  %1609 = or i32 %1608, %1607
  br label %1610

; <label>:1610                                    ; preds = %1606, %1600
  %1611 = phi i32 [ %1609, %1606 ], [ %1601, %1600 ]
  %1612 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1432, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1613 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1612, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1614 = and i32 %1611, -16777216
  %1615 = icmp eq i32 %1614, 285212672
  br i1 %1615, label %1616, label %1620

; <label>:1616                                    ; preds = %1610
  %1617 = and i32 %1432, 65535
  %1618 = and i32 %1611, -65536
  %1619 = or i32 %1618, %1617
  br label %1620

; <label>:1620                                    ; preds = %1616, %1610
  %1621 = phi i32 [ %1619, %1616 ], [ %1611, %1610 ]
  %1622 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1433, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1623 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1622, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1624 = and i32 %1621, -16777216
  %1625 = icmp eq i32 %1624, 301989888
  br i1 %1625, label %1626, label %1630

; <label>:1626                                    ; preds = %1620
  %1627 = and i32 %1433, 65535
  %1628 = and i32 %1621, -65536
  %1629 = or i32 %1628, %1627
  br label %1630

; <label>:1630                                    ; preds = %1626, %1620
  %1631 = phi i32 [ %1629, %1626 ], [ %1621, %1620 ]
  %1632 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1434, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1633 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1632, %dx.types.ResourceProperties { i32 1, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture1D<4xF32>
  %1634 = and i32 %1631, -16777216
  %1635 = icmp eq i32 %1634, 318767104
  br i1 %1635, label %1636, label %1640

; <label>:1636                                    ; preds = %1630
  %1637 = and i32 %1434, 65535
  %1638 = and i32 %1631, -65536
  %1639 = or i32 %1638, %1637
  br label %1640

; <label>:1640                                    ; preds = %1636, %1630
  %1641 = phi i32 [ %1639, %1636 ], [ %1631, %1630 ]
  %1642 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1438, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1643 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1642, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %1644 = and i32 %1641, -16777216
  %1645 = icmp eq i32 %1644, 335544320
  br i1 %1645, label %1646, label %1650

; <label>:1646                                    ; preds = %1640
  %1647 = and i32 %1438, 65535
  %1648 = and i32 %1641, -65536
  %1649 = or i32 %1648, %1647
  br label %1650

; <label>:1650                                    ; preds = %1646, %1640
  %1651 = phi i32 [ %1649, %1646 ], [ %1641, %1640 ]
  %1652 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1439, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1653 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1652, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1654 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1440, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1655 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1654, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1656 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1441, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1657 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1656, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1658 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1444, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1659 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1658, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1660 = fcmp fast ogt float %1317, 0.000000e+00
  %1661 = select i1 %1660, float %835, float %785
  %1662 = select i1 %1660, float %836, float %786
  %1663 = fmul fast float %1661, %1225
  %1664 = fmul fast float %1663, %1332
  %1665 = fmul fast float %1662, %1226
  %1666 = fmul fast float %1665, %1332
  %1667 = fadd fast float %1664, %1227
  %1668 = fadd fast float %1666, %1228
  %1669 = call float @dx.op.unary.f32(i32 84, float %1667)  ; DerivCoarseY(value)
  %1670 = call float @dx.op.unary.f32(i32 84, float %1668)  ; DerivCoarseY(value)
  %1671 = call float @dx.op.unary.f32(i32 83, float %1667)  ; DerivCoarseX(value)
  %1672 = call float @dx.op.unary.f32(i32 83, float %1668)  ; DerivCoarseX(value)
  %1673 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1674 = extractvalue %dx.types.CBufRet.f32 %1673, 0
  %1675 = fmul fast float %1674, %1671
  %1676 = fmul fast float %1674, %1672
  %1677 = extractvalue %dx.types.CBufRet.f32 %1673, 1
  %1678 = fmul fast float %1677, %1669
  %1679 = fmul fast float %1677, %1670
  %1680 = icmp ne i32 %1416, -1
  %1681 = and i32 %1651, 65535
  %1682 = icmp eq i32 %1416, %1681
  %1683 = and i1 %1680, %1682
  br i1 %1683, label %1684, label %1702

; <label>:1684                                    ; preds = %1650
  %1685 = call float @dx.op.dot2.f32(i32 54, float %1675, float %1676, float %1675, float %1676)  ; Dot2(ax,ay,bx,by)
  %1686 = call float @dx.op.dot2.f32(i32 54, float %1678, float %1679, float %1678, float %1679)  ; Dot2(ax,ay,bx,by)
  %1687 = call float @dx.op.unary.f32(i32 24, float %1685)  ; Sqrt(value)
  %1688 = call float @dx.op.unary.f32(i32 24, float %1686)  ; Sqrt(value)
  %1689 = call float @dx.op.binary.f32(i32 35, float %1687, float %1688)  ; FMax(a,b)
  %1690 = call float @dx.op.binary.f32(i32 36, float %1687, float %1688)  ; FMin(a,b)
  %1691 = fdiv fast float %1689, %1690
  %1692 = call float @dx.op.unary.f32(i32 28, float %1691)  ; Round_pi(value)
  %1693 = call float @dx.op.binary.f32(i32 36, float %1692, float 4.000000e+00)  ; FMin(a,b)
  %1694 = fmul fast float %1689, 8.192000e+03
  %1695 = fdiv fast float %1694, %1693
  %1696 = call float @dx.op.unary.f32(i32 23, float %1695)  ; Log(value)
  %1697 = fptoui float %1696 to i32
  %1698 = shl i32 %1697, 20
  %1699 = and i32 %1698, 15728640
  %1700 = and i32 %1651, -15728641
  %1701 = or i32 %1699, %1700
  br label %1702

; <label>:1702                                    ; preds = %1684, %1650
  %1703 = phi i32 [ %1701, %1684 ], [ %1651, %1650 ]
  %1704 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1705 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1513, %dx.types.Handle %1704, float %1667, float %1668, float undef, float undef, i32 0, i32 0, i32 undef, float %1675, float %1676, float undef, float %1678, float %1679, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1706 = extractvalue %dx.types.ResRet.f32 %1705, 0
  %1707 = extractvalue %dx.types.ResRet.f32 %1705, 1
  %1708 = extractvalue %dx.types.ResRet.f32 %1705, 2
  %1709 = icmp ne i32 %1413, -1
  %1710 = and i32 %1703, 65535
  %1711 = icmp eq i32 %1413, %1710
  %1712 = and i1 %1709, %1711
  br i1 %1712, label %1713, label %1731

; <label>:1713                                    ; preds = %1702
  %1714 = call float @dx.op.dot2.f32(i32 54, float %1675, float %1676, float %1675, float %1676)  ; Dot2(ax,ay,bx,by)
  %1715 = call float @dx.op.dot2.f32(i32 54, float %1678, float %1679, float %1678, float %1679)  ; Dot2(ax,ay,bx,by)
  %1716 = call float @dx.op.unary.f32(i32 24, float %1714)  ; Sqrt(value)
  %1717 = call float @dx.op.unary.f32(i32 24, float %1715)  ; Sqrt(value)
  %1718 = call float @dx.op.binary.f32(i32 35, float %1716, float %1717)  ; FMax(a,b)
  %1719 = call float @dx.op.binary.f32(i32 36, float %1716, float %1717)  ; FMin(a,b)
  %1720 = fdiv fast float %1718, %1719
  %1721 = call float @dx.op.unary.f32(i32 28, float %1720)  ; Round_pi(value)
  %1722 = call float @dx.op.binary.f32(i32 36, float %1721, float 4.000000e+00)  ; FMin(a,b)
  %1723 = fmul fast float %1718, 8.192000e+03
  %1724 = fdiv fast float %1723, %1722
  %1725 = call float @dx.op.unary.f32(i32 23, float %1724)  ; Log(value)
  %1726 = fptoui float %1725 to i32
  %1727 = shl i32 %1726, 20
  %1728 = and i32 %1727, 15728640
  %1729 = and i32 %1703, -15728641
  %1730 = or i32 %1728, %1729
  br label %1731

; <label>:1731                                    ; preds = %1713, %1702
  %1732 = phi i32 [ %1730, %1713 ], [ %1703, %1702 ]
  %1733 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1483, %dx.types.Handle %1704, float %1667, float %1668, float undef, float undef, i32 0, i32 0, i32 undef, float %1675, float %1676, float undef, float %1678, float %1679, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1734 = extractvalue %dx.types.ResRet.f32 %1733, 0
  %1735 = extractvalue %dx.types.ResRet.f32 %1733, 1
  %1736 = extractvalue %dx.types.ResRet.f32 %1733, 2
  %1737 = extractvalue %dx.types.ResRet.f32 %1733, 3
  %1738 = fmul fast float %1735, 2.000000e+00
  %1739 = fmul fast float %1737, 2.000000e+00
  %1740 = fadd fast float %1738, -1.000000e+00
  %1741 = fadd fast float %1739, -1.000000e+00
  %1742 = fmul fast float %1740, %1740
  %1743 = fcmp fast ogt float %1740, 0.000000e+00
  %1744 = fsub fast float -0.000000e+00, %1742
  %1745 = select i1 %1743, float %1742, float %1744
  %1746 = fmul fast float %1741, %1741
  %1747 = fcmp fast ogt float %1741, 0.000000e+00
  %1748 = fsub fast float -0.000000e+00, %1746
  %1749 = select i1 %1747, float %1746, float %1748
  %1750 = fadd fast float %1745, %1749
  %1751 = fmul fast float %1750, 5.000000e-01
  %1752 = fsub fast float %1745, %1749
  %1753 = fmul fast float %1752, 5.000000e-01
  %1754 = call float @dx.op.unary.f32(i32 6, float %1751)  ; FAbs(value)
  %1755 = fsub fast float 1.000000e+00, %1754
  %1756 = call float @dx.op.unary.f32(i32 6, float %1753)  ; FAbs(value)
  %1757 = fsub fast float %1755, %1756
  %1758 = call float @dx.op.dot3.f32(i32 55, float %1751, float %1753, float %1757, float %1751, float %1753, float %1757)  ; Dot3(ax,ay,az,bx,by,bz)
  %1759 = call float @dx.op.unary.f32(i32 25, float %1758)  ; Rsqrt(value)
  %1760 = fmul fast float %1751, %1759
  %1761 = fmul fast float %1753, %1759
  %1762 = fmul fast float %1759, %1757
  %1763 = fmul fast float %1706, %1212
  %1764 = fmul fast float %1707, %1213
  %1765 = fmul fast float %1708, %1214
  %1766 = call float @dx.op.unary.f32(i32 84, float %835)  ; DerivCoarseY(value)
  %1767 = call float @dx.op.unary.f32(i32 84, float %836)  ; DerivCoarseY(value)
  %1768 = call float @dx.op.unary.f32(i32 83, float %835)  ; DerivCoarseX(value)
  %1769 = call float @dx.op.unary.f32(i32 83, float %836)  ; DerivCoarseX(value)
  %1770 = fmul fast float %1674, %1768
  %1771 = fmul fast float %1674, %1769
  %1772 = fmul fast float %1677, %1766
  %1773 = fmul fast float %1677, %1767
  %1774 = and i32 %1732, 65535
  %1775 = icmp eq i32 %1413, %1774
  %1776 = and i1 %1709, %1775
  br i1 %1776, label %1777, label %1795

; <label>:1777                                    ; preds = %1731
  %1778 = call float @dx.op.dot2.f32(i32 54, float %1770, float %1771, float %1770, float %1771)  ; Dot2(ax,ay,bx,by)
  %1779 = call float @dx.op.dot2.f32(i32 54, float %1772, float %1773, float %1772, float %1773)  ; Dot2(ax,ay,bx,by)
  %1780 = call float @dx.op.unary.f32(i32 24, float %1778)  ; Sqrt(value)
  %1781 = call float @dx.op.unary.f32(i32 24, float %1779)  ; Sqrt(value)
  %1782 = call float @dx.op.binary.f32(i32 35, float %1780, float %1781)  ; FMax(a,b)
  %1783 = call float @dx.op.binary.f32(i32 36, float %1780, float %1781)  ; FMin(a,b)
  %1784 = fdiv fast float %1782, %1783
  %1785 = call float @dx.op.unary.f32(i32 28, float %1784)  ; Round_pi(value)
  %1786 = call float @dx.op.binary.f32(i32 36, float %1785, float 4.000000e+00)  ; FMin(a,b)
  %1787 = fmul fast float %1782, 8.192000e+03
  %1788 = fdiv fast float %1787, %1786
  %1789 = call float @dx.op.unary.f32(i32 23, float %1788)  ; Log(value)
  %1790 = fptoui float %1789 to i32
  %1791 = shl i32 %1790, 20
  %1792 = and i32 %1791, 15728640
  %1793 = and i32 %1732, -15728641
  %1794 = or i32 %1792, %1793
  br label %1795

; <label>:1795                                    ; preds = %1777, %1731
  %1796 = phi i32 [ %1794, %1777 ], [ %1732, %1731 ]
  %1797 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1483, %dx.types.Handle %1704, float %835, float %836, float undef, float undef, i32 0, i32 0, i32 undef, float %1770, float %1771, float undef, float %1772, float %1773, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1798 = extractvalue %dx.types.ResRet.f32 %1797, 2
  %1799 = fmul fast float %1734, %1296
  %1800 = fcmp fast ogt float %1334, 0.000000e+00
  %1801 = select i1 %1800, float %835, float %1667
  %1802 = select i1 %1800, float %836, float %1668
  %1803 = call float @dx.op.unary.f32(i32 84, float %1801)  ; DerivCoarseY(value)
  %1804 = call float @dx.op.unary.f32(i32 84, float %1802)  ; DerivCoarseY(value)
  %1805 = call float @dx.op.unary.f32(i32 83, float %1801)  ; DerivCoarseX(value)
  %1806 = call float @dx.op.unary.f32(i32 83, float %1802)  ; DerivCoarseX(value)
  %1807 = fmul fast float %1674, %1805
  %1808 = fmul fast float %1674, %1806
  %1809 = fmul fast float %1677, %1803
  %1810 = fmul fast float %1677, %1804
  %1811 = icmp ne i32 %1420, -1
  %1812 = and i32 %1796, 65535
  %1813 = icmp eq i32 %1420, %1812
  %1814 = and i1 %1811, %1813
  br i1 %1814, label %1815, label %1833

; <label>:1815                                    ; preds = %1795
  %1816 = call float @dx.op.dot2.f32(i32 54, float %1807, float %1808, float %1807, float %1808)  ; Dot2(ax,ay,bx,by)
  %1817 = call float @dx.op.dot2.f32(i32 54, float %1809, float %1810, float %1809, float %1810)  ; Dot2(ax,ay,bx,by)
  %1818 = call float @dx.op.unary.f32(i32 24, float %1816)  ; Sqrt(value)
  %1819 = call float @dx.op.unary.f32(i32 24, float %1817)  ; Sqrt(value)
  %1820 = call float @dx.op.binary.f32(i32 35, float %1818, float %1819)  ; FMax(a,b)
  %1821 = call float @dx.op.binary.f32(i32 36, float %1818, float %1819)  ; FMin(a,b)
  %1822 = fdiv fast float %1820, %1821
  %1823 = call float @dx.op.unary.f32(i32 28, float %1822)  ; Round_pi(value)
  %1824 = call float @dx.op.binary.f32(i32 36, float %1823, float 4.000000e+00)  ; FMin(a,b)
  %1825 = fmul fast float %1820, 8.192000e+03
  %1826 = fdiv fast float %1825, %1824
  %1827 = call float @dx.op.unary.f32(i32 23, float %1826)  ; Log(value)
  %1828 = fptoui float %1827 to i32
  %1829 = shl i32 %1828, 20
  %1830 = and i32 %1829, 15728640
  %1831 = and i32 %1796, -15728641
  %1832 = or i32 %1830, %1831
  br label %1833

; <label>:1833                                    ; preds = %1815, %1795
  %1834 = phi i32 [ %1832, %1815 ], [ %1796, %1795 ]
  %1835 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1533, %dx.types.Handle %1704, float %1801, float %1802, float undef, float undef, i32 0, i32 0, i32 undef, float %1807, float %1808, float undef, float %1809, float %1810, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1836 = extractvalue %dx.types.ResRet.f32 %1835, 0
  %1837 = extractvalue %dx.types.ResRet.f32 %1835, 1
  %1838 = extractvalue %dx.types.ResRet.f32 %1835, 2
  %1839 = extractvalue %dx.types.ResRet.f32 %1835, 3
  %1840 = fcmp fast ogt float %1315, 0.000000e+00
  %1841 = select i1 %1840, float %1798, float %1736
  %1842 = fcmp fast ogt float %1342, 0.000000e+00
  br i1 %1842, label %1844, label %1843, !dx.controlflow.hints !79

; <label>:1843                                    ; preds = %1833
  br label %1844

; <label>:1844                                    ; preds = %1843, %1833
  %1845 = phi float [ %1667, %1843 ], [ %1668, %1833 ]
  %1846 = phi float [ %1668, %1843 ], [ %1667, %1833 ]
  %1847 = fmul fast float %1845, %1341
  %1848 = fmul fast float %1846, %1341
  %1849 = fcmp fast ogt float %1343, 0.000000e+00
  br i1 %1849, label %1850, label %1855, !dx.controlflow.hints !80

; <label>:1850                                    ; preds = %1844
  %1851 = fmul fast float %1847, %1229
  %1852 = fmul fast float %1848, %1230
  %1853 = fadd fast float %1851, %1231
  %1854 = fadd fast float %1852, %1232
  br label %1855

; <label>:1855                                    ; preds = %1850, %1844
  %1856 = phi float [ %1853, %1850 ], [ %1847, %1844 ]
  %1857 = phi float [ %1854, %1850 ], [ %1848, %1844 ]
  %1858 = call float @dx.op.unary.f32(i32 84, float %1856)  ; DerivCoarseY(value)
  %1859 = call float @dx.op.unary.f32(i32 84, float %1857)  ; DerivCoarseY(value)
  %1860 = call float @dx.op.unary.f32(i32 83, float %1856)  ; DerivCoarseX(value)
  %1861 = call float @dx.op.unary.f32(i32 83, float %1857)  ; DerivCoarseX(value)
  %1862 = fmul fast float %1674, %1860
  %1863 = fmul fast float %1674, %1861
  %1864 = fmul fast float %1677, %1858
  %1865 = fmul fast float %1677, %1859
  %1866 = icmp ne i32 %1422, -1
  %1867 = and i32 %1834, 65535
  %1868 = icmp eq i32 %1422, %1867
  %1869 = and i1 %1866, %1868
  br i1 %1869, label %1870, label %1888

; <label>:1870                                    ; preds = %1855
  %1871 = call float @dx.op.dot2.f32(i32 54, float %1862, float %1863, float %1862, float %1863)  ; Dot2(ax,ay,bx,by)
  %1872 = call float @dx.op.dot2.f32(i32 54, float %1864, float %1865, float %1864, float %1865)  ; Dot2(ax,ay,bx,by)
  %1873 = call float @dx.op.unary.f32(i32 24, float %1871)  ; Sqrt(value)
  %1874 = call float @dx.op.unary.f32(i32 24, float %1872)  ; Sqrt(value)
  %1875 = call float @dx.op.binary.f32(i32 35, float %1873, float %1874)  ; FMax(a,b)
  %1876 = call float @dx.op.binary.f32(i32 36, float %1873, float %1874)  ; FMin(a,b)
  %1877 = fdiv fast float %1875, %1876
  %1878 = call float @dx.op.unary.f32(i32 28, float %1877)  ; Round_pi(value)
  %1879 = call float @dx.op.binary.f32(i32 36, float %1878, float 4.000000e+00)  ; FMin(a,b)
  %1880 = fmul fast float %1875, 8.192000e+03
  %1881 = fdiv fast float %1880, %1879
  %1882 = call float @dx.op.unary.f32(i32 23, float %1881)  ; Log(value)
  %1883 = fptoui float %1882 to i32
  %1884 = shl i32 %1883, 20
  %1885 = and i32 %1884, 15728640
  %1886 = and i32 %1834, -15728641
  %1887 = or i32 %1885, %1886
  br label %1888

; <label>:1888                                    ; preds = %1870, %1855
  %1889 = phi i32 [ %1887, %1870 ], [ %1834, %1855 ]
  %1890 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1553, %dx.types.Handle %1704, float %1856, float %1857, float undef, float undef, i32 0, i32 0, i32 undef, float %1862, float %1863, float undef, float %1864, float %1865, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1891 = extractvalue %dx.types.ResRet.f32 %1890, 0
  %1892 = extractvalue %dx.types.ResRet.f32 %1890, 1
  %1893 = extractvalue %dx.types.ResRet.f32 %1890, 2
  %1894 = extractvalue %dx.types.ResRet.f32 %1890, 3
  %1895 = fmul fast float %1892, 2.000000e+00
  %1896 = fmul fast float %1894, 2.000000e+00
  %1897 = fadd fast float %1895, -1.000000e+00
  %1898 = fadd fast float %1896, -1.000000e+00
  %1899 = fmul fast float %1897, %1897
  %1900 = fcmp fast ogt float %1897, 0.000000e+00
  %1901 = fsub fast float -0.000000e+00, %1899
  %1902 = select i1 %1900, float %1899, float %1901
  %1903 = fmul fast float %1898, %1898
  %1904 = fcmp fast ogt float %1898, 0.000000e+00
  %1905 = fsub fast float -0.000000e+00, %1903
  %1906 = select i1 %1904, float %1903, float %1905
  %1907 = fadd fast float %1902, %1906
  %1908 = fmul fast float %1907, 5.000000e-01
  %1909 = fsub fast float %1902, %1906
  %1910 = fmul fast float %1909, 5.000000e-01
  %1911 = call float @dx.op.unary.f32(i32 6, float %1908)  ; FAbs(value)
  %1912 = fsub fast float 1.000000e+00, %1911
  %1913 = call float @dx.op.unary.f32(i32 6, float %1910)  ; FAbs(value)
  %1914 = fsub fast float %1912, %1913
  %1915 = call float @dx.op.dot3.f32(i32 55, float %1908, float %1910, float %1914, float %1908, float %1910, float %1914)  ; Dot3(ax,ay,az,bx,by,bz)
  %1916 = call float @dx.op.unary.f32(i32 25, float %1915)  ; Rsqrt(value)
  %1917 = fmul fast float %1908, %1916
  %1918 = fmul fast float %1910, %1916
  %1919 = icmp ne i32 %1421, -1
  %1920 = and i32 %1889, 65535
  %1921 = icmp eq i32 %1421, %1920
  %1922 = and i1 %1919, %1921
  br i1 %1922, label %1923, label %1941

; <label>:1923                                    ; preds = %1888
  %1924 = call float @dx.op.dot2.f32(i32 54, float %1862, float %1863, float %1862, float %1863)  ; Dot2(ax,ay,bx,by)
  %1925 = call float @dx.op.dot2.f32(i32 54, float %1864, float %1865, float %1864, float %1865)  ; Dot2(ax,ay,bx,by)
  %1926 = call float @dx.op.unary.f32(i32 24, float %1924)  ; Sqrt(value)
  %1927 = call float @dx.op.unary.f32(i32 24, float %1925)  ; Sqrt(value)
  %1928 = call float @dx.op.binary.f32(i32 35, float %1926, float %1927)  ; FMax(a,b)
  %1929 = call float @dx.op.binary.f32(i32 36, float %1926, float %1927)  ; FMin(a,b)
  %1930 = fdiv fast float %1928, %1929
  %1931 = call float @dx.op.unary.f32(i32 28, float %1930)  ; Round_pi(value)
  %1932 = call float @dx.op.binary.f32(i32 36, float %1931, float 4.000000e+00)  ; FMin(a,b)
  %1933 = fmul fast float %1928, 8.192000e+03
  %1934 = fdiv fast float %1933, %1932
  %1935 = call float @dx.op.unary.f32(i32 23, float %1934)  ; Log(value)
  %1936 = fptoui float %1935 to i32
  %1937 = shl i32 %1936, 20
  %1938 = and i32 %1937, 15728640
  %1939 = and i32 %1889, -15728641
  %1940 = or i32 %1938, %1939
  br label %1941

; <label>:1941                                    ; preds = %1923, %1888
  %1942 = phi i32 [ %1940, %1923 ], [ %1889, %1888 ]
  %1943 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1543, %dx.types.Handle %1704, float %1856, float %1857, float undef, float undef, i32 0, i32 0, i32 undef, float %1862, float %1863, float undef, float %1864, float %1865, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1944 = extractvalue %dx.types.ResRet.f32 %1943, 0
  %1945 = extractvalue %dx.types.ResRet.f32 %1943, 1
  %1946 = extractvalue %dx.types.ResRet.f32 %1943, 2
  %1947 = extractvalue %dx.types.ResRet.f32 %1943, 3
  %1948 = fsub fast float 1.000000e+00, %1947
  br i1 %1842, label %1949, label %1952, !dx.controlflow.hints !81

; <label>:1949                                    ; preds = %1941
  %1950 = fsub fast float -0.000000e+00, %1918
  %1951 = fsub fast float -0.000000e+00, %1917
  br label %1952

; <label>:1952                                    ; preds = %1949, %1941
  %1953 = phi float [ %1950, %1949 ], [ %1917, %1941 ]
  %1954 = phi float [ %1951, %1949 ], [ %1918, %1941 ]
  %1955 = fcmp fast ogt float %1352, 0.000000e+00
  br i1 %1955, label %1957, label %1956, !dx.controlflow.hints !79

; <label>:1956                                    ; preds = %1952
  br label %1957

; <label>:1957                                    ; preds = %1956, %1952
  %1958 = phi float [ %1667, %1956 ], [ %1668, %1952 ]
  %1959 = phi float [ %1668, %1956 ], [ %1667, %1952 ]
  %1960 = fmul fast float %1958, %1351
  %1961 = fmul fast float %1959, %1351
  %1962 = fcmp fast ogt float %1353, 0.000000e+00
  br i1 %1962, label %1963, label %1968, !dx.controlflow.hints !80

; <label>:1963                                    ; preds = %1957
  %1964 = fmul fast float %1960, %1237
  %1965 = fmul fast float %1961, %1238
  %1966 = fadd fast float %1964, %1239
  %1967 = fadd fast float %1965, %1240
  br label %1968

; <label>:1968                                    ; preds = %1963, %1957
  %1969 = phi float [ %1966, %1963 ], [ %1960, %1957 ]
  %1970 = phi float [ %1967, %1963 ], [ %1961, %1957 ]
  %1971 = call float @dx.op.unary.f32(i32 84, float %1969)  ; DerivCoarseY(value)
  %1972 = call float @dx.op.unary.f32(i32 84, float %1970)  ; DerivCoarseY(value)
  %1973 = call float @dx.op.unary.f32(i32 83, float %1969)  ; DerivCoarseX(value)
  %1974 = call float @dx.op.unary.f32(i32 83, float %1970)  ; DerivCoarseX(value)
  %1975 = fmul fast float %1674, %1973
  %1976 = fmul fast float %1674, %1974
  %1977 = fmul fast float %1677, %1971
  %1978 = fmul fast float %1677, %1972
  %1979 = icmp ne i32 %1426, -1
  %1980 = and i32 %1942, 65535
  %1981 = icmp eq i32 %1426, %1980
  %1982 = and i1 %1979, %1981
  br i1 %1982, label %1983, label %2001

; <label>:1983                                    ; preds = %1968
  %1984 = call float @dx.op.dot2.f32(i32 54, float %1975, float %1976, float %1975, float %1976)  ; Dot2(ax,ay,bx,by)
  %1985 = call float @dx.op.dot2.f32(i32 54, float %1977, float %1978, float %1977, float %1978)  ; Dot2(ax,ay,bx,by)
  %1986 = call float @dx.op.unary.f32(i32 24, float %1984)  ; Sqrt(value)
  %1987 = call float @dx.op.unary.f32(i32 24, float %1985)  ; Sqrt(value)
  %1988 = call float @dx.op.binary.f32(i32 35, float %1986, float %1987)  ; FMax(a,b)
  %1989 = call float @dx.op.binary.f32(i32 36, float %1986, float %1987)  ; FMin(a,b)
  %1990 = fdiv fast float %1988, %1989
  %1991 = call float @dx.op.unary.f32(i32 28, float %1990)  ; Round_pi(value)
  %1992 = call float @dx.op.binary.f32(i32 36, float %1991, float 4.000000e+00)  ; FMin(a,b)
  %1993 = fmul fast float %1988, 8.192000e+03
  %1994 = fdiv fast float %1993, %1992
  %1995 = call float @dx.op.unary.f32(i32 23, float %1994)  ; Log(value)
  %1996 = fptoui float %1995 to i32
  %1997 = shl i32 %1996, 20
  %1998 = and i32 %1997, 15728640
  %1999 = and i32 %1942, -15728641
  %2000 = or i32 %1998, %1999
  br label %2001

; <label>:2001                                    ; preds = %1983, %1968
  %2002 = phi i32 [ %2000, %1983 ], [ %1942, %1968 ]
  %2003 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1573, %dx.types.Handle %1704, float %1969, float %1970, float undef, float undef, i32 0, i32 0, i32 undef, float %1975, float %1976, float undef, float %1977, float %1978, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2004 = extractvalue %dx.types.ResRet.f32 %2003, 0
  %2005 = extractvalue %dx.types.ResRet.f32 %2003, 1
  %2006 = extractvalue %dx.types.ResRet.f32 %2003, 2
  %2007 = extractvalue %dx.types.ResRet.f32 %2003, 3
  %2008 = fmul fast float %2005, 2.000000e+00
  %2009 = fmul fast float %2007, 2.000000e+00
  %2010 = fadd fast float %2008, -1.000000e+00
  %2011 = fadd fast float %2009, -1.000000e+00
  %2012 = fmul fast float %2010, %2010
  %2013 = fcmp fast ogt float %2010, 0.000000e+00
  %2014 = fsub fast float -0.000000e+00, %2012
  %2015 = select i1 %2013, float %2012, float %2014
  %2016 = fmul fast float %2011, %2011
  %2017 = fcmp fast ogt float %2011, 0.000000e+00
  %2018 = fsub fast float -0.000000e+00, %2016
  %2019 = select i1 %2017, float %2016, float %2018
  %2020 = fadd fast float %2015, %2019
  %2021 = fmul fast float %2020, 5.000000e-01
  %2022 = fsub fast float %2015, %2019
  %2023 = fmul fast float %2022, 5.000000e-01
  %2024 = call float @dx.op.unary.f32(i32 6, float %2021)  ; FAbs(value)
  %2025 = fsub fast float 1.000000e+00, %2024
  %2026 = call float @dx.op.unary.f32(i32 6, float %2023)  ; FAbs(value)
  %2027 = fsub fast float %2025, %2026
  %2028 = call float @dx.op.dot3.f32(i32 55, float %2021, float %2023, float %2027, float %2021, float %2023, float %2027)  ; Dot3(ax,ay,az,bx,by,bz)
  %2029 = call float @dx.op.unary.f32(i32 25, float %2028)  ; Rsqrt(value)
  %2030 = fmul fast float %2021, %2029
  %2031 = fmul fast float %2023, %2029
  %2032 = icmp ne i32 %1425, -1
  %2033 = and i32 %2002, 65535
  %2034 = icmp eq i32 %1425, %2033
  %2035 = and i1 %2032, %2034
  br i1 %2035, label %2036, label %2054

; <label>:2036                                    ; preds = %2001
  %2037 = call float @dx.op.dot2.f32(i32 54, float %1975, float %1976, float %1975, float %1976)  ; Dot2(ax,ay,bx,by)
  %2038 = call float @dx.op.dot2.f32(i32 54, float %1977, float %1978, float %1977, float %1978)  ; Dot2(ax,ay,bx,by)
  %2039 = call float @dx.op.unary.f32(i32 24, float %2037)  ; Sqrt(value)
  %2040 = call float @dx.op.unary.f32(i32 24, float %2038)  ; Sqrt(value)
  %2041 = call float @dx.op.binary.f32(i32 35, float %2039, float %2040)  ; FMax(a,b)
  %2042 = call float @dx.op.binary.f32(i32 36, float %2039, float %2040)  ; FMin(a,b)
  %2043 = fdiv fast float %2041, %2042
  %2044 = call float @dx.op.unary.f32(i32 28, float %2043)  ; Round_pi(value)
  %2045 = call float @dx.op.binary.f32(i32 36, float %2044, float 4.000000e+00)  ; FMin(a,b)
  %2046 = fmul fast float %2041, 8.192000e+03
  %2047 = fdiv fast float %2046, %2045
  %2048 = call float @dx.op.unary.f32(i32 23, float %2047)  ; Log(value)
  %2049 = fptoui float %2048 to i32
  %2050 = shl i32 %2049, 20
  %2051 = and i32 %2050, 15728640
  %2052 = and i32 %2002, -15728641
  %2053 = or i32 %2051, %2052
  br label %2054

; <label>:2054                                    ; preds = %2036, %2001
  %2055 = phi i32 [ %2053, %2036 ], [ %2002, %2001 ]
  %2056 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1563, %dx.types.Handle %1704, float %1969, float %1970, float undef, float undef, i32 0, i32 0, i32 undef, float %1975, float %1976, float undef, float %1977, float %1978, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2057 = extractvalue %dx.types.ResRet.f32 %2056, 0
  %2058 = extractvalue %dx.types.ResRet.f32 %2056, 1
  %2059 = extractvalue %dx.types.ResRet.f32 %2056, 2
  %2060 = extractvalue %dx.types.ResRet.f32 %2056, 3
  %2061 = fsub fast float 1.000000e+00, %2060
  br i1 %1955, label %2062, label %2065, !dx.controlflow.hints !81

; <label>:2062                                    ; preds = %2054
  %2063 = fsub fast float -0.000000e+00, %2031
  %2064 = fsub fast float -0.000000e+00, %2030
  br label %2065

; <label>:2065                                    ; preds = %2062, %2054
  %2066 = phi float [ %2063, %2062 ], [ %2030, %2054 ]
  %2067 = phi float [ %2064, %2062 ], [ %2031, %2054 ]
  %2068 = fcmp fast ogt float %1364, 0.000000e+00
  br i1 %2068, label %2070, label %2069, !dx.controlflow.hints !79

; <label>:2069                                    ; preds = %2065
  br label %2070

; <label>:2070                                    ; preds = %2069, %2065
  %2071 = phi float [ %1667, %2069 ], [ %1668, %2065 ]
  %2072 = phi float [ %1668, %2069 ], [ %1667, %2065 ]
  %2073 = fmul fast float %2071, %1363
  %2074 = fmul fast float %2072, %1363
  %2075 = fcmp fast ogt float %1365, 0.000000e+00
  br i1 %2075, label %2076, label %2081, !dx.controlflow.hints !80

; <label>:2076                                    ; preds = %2070
  %2077 = fmul fast float %2073, %1245
  %2078 = fmul fast float %2074, %1246
  %2079 = fadd fast float %2077, %1247
  %2080 = fadd fast float %2078, %1248
  br label %2081

; <label>:2081                                    ; preds = %2076, %2070
  %2082 = phi float [ %2079, %2076 ], [ %2073, %2070 ]
  %2083 = phi float [ %2080, %2076 ], [ %2074, %2070 ]
  %2084 = call float @dx.op.unary.f32(i32 84, float %2082)  ; DerivCoarseY(value)
  %2085 = call float @dx.op.unary.f32(i32 84, float %2083)  ; DerivCoarseY(value)
  %2086 = call float @dx.op.unary.f32(i32 83, float %2082)  ; DerivCoarseX(value)
  %2087 = call float @dx.op.unary.f32(i32 83, float %2083)  ; DerivCoarseX(value)
  %2088 = fmul fast float %1674, %2086
  %2089 = fmul fast float %1674, %2087
  %2090 = fmul fast float %1677, %2084
  %2091 = fmul fast float %1677, %2085
  %2092 = icmp ne i32 %1428, -1
  %2093 = and i32 %2055, 65535
  %2094 = icmp eq i32 %1428, %2093
  %2095 = and i1 %2092, %2094
  br i1 %2095, label %2096, label %2114

; <label>:2096                                    ; preds = %2081
  %2097 = call float @dx.op.dot2.f32(i32 54, float %2088, float %2089, float %2088, float %2089)  ; Dot2(ax,ay,bx,by)
  %2098 = call float @dx.op.dot2.f32(i32 54, float %2090, float %2091, float %2090, float %2091)  ; Dot2(ax,ay,bx,by)
  %2099 = call float @dx.op.unary.f32(i32 24, float %2097)  ; Sqrt(value)
  %2100 = call float @dx.op.unary.f32(i32 24, float %2098)  ; Sqrt(value)
  %2101 = call float @dx.op.binary.f32(i32 35, float %2099, float %2100)  ; FMax(a,b)
  %2102 = call float @dx.op.binary.f32(i32 36, float %2099, float %2100)  ; FMin(a,b)
  %2103 = fdiv fast float %2101, %2102
  %2104 = call float @dx.op.unary.f32(i32 28, float %2103)  ; Round_pi(value)
  %2105 = call float @dx.op.binary.f32(i32 36, float %2104, float 4.000000e+00)  ; FMin(a,b)
  %2106 = fmul fast float %2101, 8.192000e+03
  %2107 = fdiv fast float %2106, %2105
  %2108 = call float @dx.op.unary.f32(i32 23, float %2107)  ; Log(value)
  %2109 = fptoui float %2108 to i32
  %2110 = shl i32 %2109, 20
  %2111 = and i32 %2110, 15728640
  %2112 = and i32 %2055, -15728641
  %2113 = or i32 %2111, %2112
  br label %2114

; <label>:2114                                    ; preds = %2096, %2081
  %2115 = phi i32 [ %2113, %2096 ], [ %2055, %2081 ]
  %2116 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1593, %dx.types.Handle %1704, float %2082, float %2083, float undef, float undef, i32 0, i32 0, i32 undef, float %2088, float %2089, float undef, float %2090, float %2091, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2117 = extractvalue %dx.types.ResRet.f32 %2116, 0
  %2118 = extractvalue %dx.types.ResRet.f32 %2116, 1
  %2119 = extractvalue %dx.types.ResRet.f32 %2116, 2
  %2120 = extractvalue %dx.types.ResRet.f32 %2116, 3
  %2121 = fmul fast float %2118, 2.000000e+00
  %2122 = fmul fast float %2120, 2.000000e+00
  %2123 = fadd fast float %2121, -1.000000e+00
  %2124 = fadd fast float %2122, -1.000000e+00
  %2125 = fmul fast float %2123, %2123
  %2126 = fcmp fast ogt float %2123, 0.000000e+00
  %2127 = fsub fast float -0.000000e+00, %2125
  %2128 = select i1 %2126, float %2125, float %2127
  %2129 = fmul fast float %2124, %2124
  %2130 = fcmp fast ogt float %2124, 0.000000e+00
  %2131 = fsub fast float -0.000000e+00, %2129
  %2132 = select i1 %2130, float %2129, float %2131
  %2133 = fadd fast float %2128, %2132
  %2134 = fmul fast float %2133, 5.000000e-01
  %2135 = fsub fast float %2128, %2132
  %2136 = fmul fast float %2135, 5.000000e-01
  %2137 = call float @dx.op.unary.f32(i32 6, float %2134)  ; FAbs(value)
  %2138 = fsub fast float 1.000000e+00, %2137
  %2139 = call float @dx.op.unary.f32(i32 6, float %2136)  ; FAbs(value)
  %2140 = fsub fast float %2138, %2139
  %2141 = call float @dx.op.dot3.f32(i32 55, float %2134, float %2136, float %2140, float %2134, float %2136, float %2140)  ; Dot3(ax,ay,az,bx,by,bz)
  %2142 = call float @dx.op.unary.f32(i32 25, float %2141)  ; Rsqrt(value)
  %2143 = fmul fast float %2134, %2142
  %2144 = fmul fast float %2136, %2142
  %2145 = icmp ne i32 %1427, -1
  %2146 = and i32 %2115, 65535
  %2147 = icmp eq i32 %1427, %2146
  %2148 = and i1 %2145, %2147
  br i1 %2148, label %2149, label %2167

; <label>:2149                                    ; preds = %2114
  %2150 = call float @dx.op.dot2.f32(i32 54, float %2088, float %2089, float %2088, float %2089)  ; Dot2(ax,ay,bx,by)
  %2151 = call float @dx.op.dot2.f32(i32 54, float %2090, float %2091, float %2090, float %2091)  ; Dot2(ax,ay,bx,by)
  %2152 = call float @dx.op.unary.f32(i32 24, float %2150)  ; Sqrt(value)
  %2153 = call float @dx.op.unary.f32(i32 24, float %2151)  ; Sqrt(value)
  %2154 = call float @dx.op.binary.f32(i32 35, float %2152, float %2153)  ; FMax(a,b)
  %2155 = call float @dx.op.binary.f32(i32 36, float %2152, float %2153)  ; FMin(a,b)
  %2156 = fdiv fast float %2154, %2155
  %2157 = call float @dx.op.unary.f32(i32 28, float %2156)  ; Round_pi(value)
  %2158 = call float @dx.op.binary.f32(i32 36, float %2157, float 4.000000e+00)  ; FMin(a,b)
  %2159 = fmul fast float %2154, 8.192000e+03
  %2160 = fdiv fast float %2159, %2158
  %2161 = call float @dx.op.unary.f32(i32 23, float %2160)  ; Log(value)
  %2162 = fptoui float %2161 to i32
  %2163 = shl i32 %2162, 20
  %2164 = and i32 %2163, 15728640
  %2165 = and i32 %2115, -15728641
  %2166 = or i32 %2164, %2165
  br label %2167

; <label>:2167                                    ; preds = %2149, %2114
  %2168 = phi i32 [ %2166, %2149 ], [ %2115, %2114 ]
  %2169 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1583, %dx.types.Handle %1704, float %2082, float %2083, float undef, float undef, i32 0, i32 0, i32 undef, float %2088, float %2089, float undef, float %2090, float %2091, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2170 = extractvalue %dx.types.ResRet.f32 %2169, 0
  %2171 = extractvalue %dx.types.ResRet.f32 %2169, 1
  %2172 = extractvalue %dx.types.ResRet.f32 %2169, 2
  %2173 = extractvalue %dx.types.ResRet.f32 %2169, 3
  %2174 = fsub fast float 1.000000e+00, %2173
  br i1 %2068, label %2175, label %2178, !dx.controlflow.hints !81

; <label>:2175                                    ; preds = %2167
  %2176 = fsub fast float -0.000000e+00, %2144
  %2177 = fsub fast float -0.000000e+00, %2143
  br label %2178

; <label>:2178                                    ; preds = %2175, %2167
  %2179 = phi float [ %2176, %2175 ], [ %2143, %2167 ]
  %2180 = phi float [ %2177, %2175 ], [ %2144, %2167 ]
  %2181 = fcmp fast ogt float %1335, 0.000000e+00
  br i1 %2181, label %2183, label %2182, !dx.controlflow.hints !82

; <label>:2182                                    ; preds = %2178
  br label %2183

; <label>:2183                                    ; preds = %2182, %2178
  %2184 = phi float [ %1763, %2182 ], [ 5.000000e-01, %2178 ]
  %2185 = phi float [ %1764, %2182 ], [ 5.000000e-01, %2178 ]
  %2186 = phi float [ %1765, %2182 ], [ 5.000000e-01, %2178 ]
  %2187 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1841)  ; FMin(a,b)
  br i1 %2181, label %2189, label %2188, !dx.controlflow.hints !83

; <label>:2188                                    ; preds = %2183
  br label %2189

; <label>:2189                                    ; preds = %2188, %2183
  %2190 = phi float [ %1799, %2188 ], [ 5.000000e-01, %2183 ]
  %2191 = fcmp fast ogt float %1337, 0.000000e+00
  br i1 %2191, label %2192, label %2193, !dx.controlflow.hints !84

; <label>:2192                                    ; preds = %2189
  br label %2193

; <label>:2193                                    ; preds = %2192, %2189
  %2194 = phi float [ %1836, %2192 ], [ 0.000000e+00, %2189 ]
  %2195 = fcmp fast ogt float %1349, 0.000000e+00
  br i1 %2195, label %2197, label %2196, !dx.controlflow.hints !85

; <label>:2196                                    ; preds = %2193
  br label %2197

; <label>:2197                                    ; preds = %2196, %2193
  %2198 = phi float [ 1.000000e+00, %2196 ], [ %1893, %2193 ]
  %2199 = call float @dx.op.unary.f32(i32 24, float %1944)  ; Sqrt(value)
  %2200 = call float @dx.op.unary.f32(i32 24, float %1945)  ; Sqrt(value)
  %2201 = call float @dx.op.unary.f32(i32 24, float %1946)  ; Sqrt(value)
  %2202 = fmul fast float %1344, 2.000000e+00
  %2203 = fcmp fast ogt float %1336, 0.000000e+00
  %2204 = fsub fast float 1.000000e+00, %1347
  %2205 = fadd fast float %1348, 1.000000e+00
  %2206 = fmul fast float %2205, %2204
  %2207 = fsub fast float %1348, %2206
  %2208 = fcmp fast oeq float %1348, 0.000000e+00
  %2209 = select i1 %2208, float 0x3F1A36E2E0000000, float %1348
  br i1 %2203, label %2210, label %2220, !dx.controlflow.hints !86

; <label>:2210                                    ; preds = %2197
  %2211 = fmul fast float %2198, %2194
  %2212 = fadd fast float %2207, %2211
  %2213 = call float @dx.op.unary.f32(i32 7, float %2212)  ; Saturate(value)
  %2214 = fdiv fast float %2213, %2209
  %2215 = call float @dx.op.unary.f32(i32 7, float %2214)  ; Saturate(value)
  %2216 = fmul fast float %2215, 2.000000e+00
  %2217 = fsub fast float 3.000000e+00, %2216
  %2218 = fmul fast float %2215, %2215
  %2219 = fmul fast float %2218, %2217
  br label %2230

; <label>:2220                                    ; preds = %2197
  %2221 = fadd fast float %2207, %2198
  %2222 = call float @dx.op.unary.f32(i32 7, float %2221)  ; Saturate(value)
  %2223 = fdiv fast float %2222, %2209
  %2224 = call float @dx.op.unary.f32(i32 7, float %2223)  ; Saturate(value)
  %2225 = fmul fast float %2224, 2.000000e+00
  %2226 = fsub fast float 3.000000e+00, %2225
  %2227 = fmul fast float %2224, %2224
  %2228 = fmul fast float %2227, %2194
  %2229 = fmul fast float %2228, %2226
  br label %2230

; <label>:2230                                    ; preds = %2220, %2210
  %2231 = phi float [ %2219, %2210 ], [ %2229, %2220 ]
  %2232 = fmul fast float %2202, %1891
  %2233 = fmul fast float %1345, 2.000000e+00
  %2234 = fmul fast float %1346, 2.000000e+00
  %2235 = fmul fast float %1233, 2.000000e+00
  %2236 = fmul fast float %2235, %2199
  %2237 = fmul fast float %1234, 2.000000e+00
  %2238 = fmul fast float %2237, %2200
  %2239 = fmul fast float %1235, 2.000000e+00
  %2240 = fmul fast float %2239, %2201
  %2241 = fmul fast float %2233, %1948
  %2242 = fmul fast float %2236, %2236
  %2243 = fmul fast float %2238, %2238
  %2244 = fmul fast float %2240, %2240
  %2245 = fmul fast float %1953, %2234
  %2246 = fmul fast float %1954, %2234
  %2247 = call float @dx.op.dot3.f32(i32 55, float %2245, float %2246, float 1.000000e+00, float %2245, float %2246, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2248 = call float @dx.op.unary.f32(i32 25, float %2247)  ; Rsqrt(value)
  %2249 = fsub fast float %2232, %2190
  %2250 = fmul fast float %2249, %1275
  %2251 = fmul fast float %2250, %2231
  %2252 = fadd fast float %2251, %2190
  %2253 = fsub fast float %2242, %2184
  %2254 = fsub fast float %2243, %2185
  %2255 = fsub fast float %2244, %2186
  %2256 = fmul fast float %2253, %1236
  %2257 = fmul fast float %2256, %2231
  %2258 = fmul fast float %2254, %1236
  %2259 = fmul fast float %2258, %2231
  %2260 = fmul fast float %2255, %1236
  %2261 = fmul fast float %2260, %2231
  %2262 = fadd fast float %2257, %2184
  %2263 = fadd fast float %2259, %2185
  %2264 = fadd fast float %2261, %2186
  %2265 = fadd fast float %2248, -1.000000e+00
  %2266 = fmul fast float %2231, %2245
  %2267 = fmul fast float %2266, %2248
  %2268 = fmul fast float %2231, %2246
  %2269 = fmul fast float %2268, %2248
  %2270 = fmul fast float %2265, %2231
  %2271 = fadd fast float %2270, 1.000000e+00
  %2272 = fsub fast float %2241, %1297
  %2273 = fmul fast float %2231, %2272
  %2274 = fadd fast float %2273, %1297
  %2275 = fmul fast float %1360, 2.000000e+00
  %2276 = fmul fast float %2231, %1893
  %2277 = fadd fast float %2275, -1.000000e+00
  %2278 = fadd fast float %2277, %2276
  %2279 = call float @dx.op.unary.f32(i32 7, float %2278)  ; Saturate(value)
  %2280 = fsub fast float %2006, %2279
  %2281 = call float @dx.op.unary.f32(i32 7, float %2280)  ; Saturate(value)
  %2282 = fcmp fast ogt float %1360, 0.000000e+00
  br i1 %2282, label %2284, label %2283, !dx.controlflow.hints !87

; <label>:2283                                    ; preds = %2230
  br label %2284

; <label>:2284                                    ; preds = %2283, %2230
  %2285 = phi float [ %2006, %2283 ], [ %2281, %2230 ]
  %2286 = fcmp fast ogt float %1338, 0.000000e+00
  br i1 %2286, label %2287, label %2288, !dx.controlflow.hints !84

; <label>:2287                                    ; preds = %2284
  br label %2288

; <label>:2288                                    ; preds = %2287, %2284
  %2289 = phi float [ %1837, %2287 ], [ 0.000000e+00, %2284 ]
  %2290 = fcmp fast ogt float %1359, 0.000000e+00
  br i1 %2290, label %2292, label %2291, !dx.controlflow.hints !85

; <label>:2291                                    ; preds = %2288
  br label %2292

; <label>:2292                                    ; preds = %2291, %2288
  %2293 = phi float [ 1.000000e+00, %2291 ], [ %2285, %2288 ]
  %2294 = call float @dx.op.unary.f32(i32 24, float %2057)  ; Sqrt(value)
  %2295 = call float @dx.op.unary.f32(i32 24, float %2058)  ; Sqrt(value)
  %2296 = call float @dx.op.unary.f32(i32 24, float %2059)  ; Sqrt(value)
  %2297 = fmul fast float %1354, 2.000000e+00
  %2298 = fsub fast float 1.000000e+00, %1357
  %2299 = fadd fast float %1358, 1.000000e+00
  %2300 = fmul fast float %2299, %2298
  %2301 = fsub fast float %1358, %2300
  %2302 = fcmp fast oeq float %1358, 0.000000e+00
  %2303 = select i1 %2302, float 0x3F1A36E2E0000000, float %1358
  br i1 %2203, label %2304, label %2332, !dx.controlflow.hints !86

; <label>:2304                                    ; preds = %2292
  %2305 = fmul fast float %2293, %2289
  %2306 = fmul fast float %2293, %2289
  %2307 = fmul fast float %2293, %2289
  %2308 = fadd fast float %2301, %2305
  %2309 = fadd fast float %2301, %2306
  %2310 = fadd fast float %2301, %2307
  %2311 = call float @dx.op.unary.f32(i32 7, float %2308)  ; Saturate(value)
  %2312 = call float @dx.op.unary.f32(i32 7, float %2309)  ; Saturate(value)
  %2313 = call float @dx.op.unary.f32(i32 7, float %2310)  ; Saturate(value)
  %2314 = fdiv fast float %2311, %2303
  %2315 = call float @dx.op.unary.f32(i32 7, float %2314)  ; Saturate(value)
  %2316 = fmul fast float %2315, 2.000000e+00
  %2317 = fsub fast float 3.000000e+00, %2316
  %2318 = fmul fast float %2315, %2315
  %2319 = fmul fast float %2318, %2317
  %2320 = fdiv fast float %2312, %2303
  %2321 = call float @dx.op.unary.f32(i32 7, float %2320)  ; Saturate(value)
  %2322 = fmul fast float %2321, 2.000000e+00
  %2323 = fsub fast float 3.000000e+00, %2322
  %2324 = fmul fast float %2321, %2321
  %2325 = fmul fast float %2324, %2323
  %2326 = fdiv fast float %2313, %2303
  %2327 = call float @dx.op.unary.f32(i32 7, float %2326)  ; Saturate(value)
  %2328 = fmul fast float %2327, 2.000000e+00
  %2329 = fsub fast float 3.000000e+00, %2328
  %2330 = fmul fast float %2327, %2327
  %2331 = fmul fast float %2330, %2329
  br label %2360

; <label>:2332                                    ; preds = %2292
  %2333 = fadd fast float %2301, %2293
  %2334 = fadd fast float %2301, %2293
  %2335 = fadd fast float %2301, %2293
  %2336 = call float @dx.op.unary.f32(i32 7, float %2333)  ; Saturate(value)
  %2337 = call float @dx.op.unary.f32(i32 7, float %2334)  ; Saturate(value)
  %2338 = call float @dx.op.unary.f32(i32 7, float %2335)  ; Saturate(value)
  %2339 = fdiv fast float %2336, %2303
  %2340 = call float @dx.op.unary.f32(i32 7, float %2339)  ; Saturate(value)
  %2341 = fmul fast float %2340, 2.000000e+00
  %2342 = fsub fast float 3.000000e+00, %2341
  %2343 = fdiv fast float %2337, %2303
  %2344 = call float @dx.op.unary.f32(i32 7, float %2343)  ; Saturate(value)
  %2345 = fmul fast float %2344, 2.000000e+00
  %2346 = fsub fast float 3.000000e+00, %2345
  %2347 = fdiv fast float %2338, %2303
  %2348 = call float @dx.op.unary.f32(i32 7, float %2347)  ; Saturate(value)
  %2349 = fmul fast float %2348, 2.000000e+00
  %2350 = fsub fast float 3.000000e+00, %2349
  %2351 = fmul fast float %2340, %2340
  %2352 = fmul fast float %2351, %2289
  %2353 = fmul fast float %2352, %2342
  %2354 = fmul fast float %2344, %2344
  %2355 = fmul fast float %2354, %2289
  %2356 = fmul fast float %2355, %2346
  %2357 = fmul fast float %2348, %2348
  %2358 = fmul fast float %2357, %2289
  %2359 = fmul fast float %2358, %2350
  br label %2360

; <label>:2360                                    ; preds = %2332, %2304
  %2361 = phi float [ %2319, %2304 ], [ %2353, %2332 ]
  %2362 = phi float [ %2325, %2304 ], [ %2356, %2332 ]
  %2363 = phi float [ %2331, %2304 ], [ %2359, %2332 ]
  %2364 = fmul fast float %2297, %2004
  %2365 = fmul fast float %1355, 2.000000e+00
  %2366 = fmul fast float %1356, 2.000000e+00
  %2367 = fmul fast float %1241, 2.000000e+00
  %2368 = fmul fast float %2367, %2294
  %2369 = fmul fast float %1242, 2.000000e+00
  %2370 = fmul fast float %2369, %2295
  %2371 = fmul fast float %1243, 2.000000e+00
  %2372 = fmul fast float %2371, %2296
  %2373 = fcmp fast ogt float %1362, 0.000000e+00
  br i1 %2373, label %2375, label %2374, !dx.controlflow.hints !88

; <label>:2374                                    ; preds = %2360
  br label %2375

; <label>:2375                                    ; preds = %2374, %2360
  %2376 = phi float [ 0.000000e+00, %2374 ], [ %2267, %2360 ]
  %2377 = phi float [ 0.000000e+00, %2374 ], [ %2269, %2360 ]
  %2378 = phi float [ 1.000000e+00, %2374 ], [ %2271, %2360 ]
  %2379 = fmul fast float %2365, %2061
  %2380 = fmul fast float %2368, %2368
  %2381 = fmul fast float %2370, %2370
  %2382 = fmul fast float %2372, %2372
  %2383 = fmul fast float %2066, %2366
  %2384 = fmul fast float %2067, %2366
  %2385 = fadd fast float %2376, %2383
  %2386 = fadd fast float %2377, %2384
  %2387 = call float @dx.op.dot3.f32(i32 55, float %2385, float %2386, float %2378, float %2385, float %2386, float %2378)  ; Dot3(ax,ay,az,bx,by,bz)
  %2388 = call float @dx.op.unary.f32(i32 25, float %2387)  ; Rsqrt(value)
  %2389 = fmul fast float %2388, %2385
  %2390 = fmul fast float %2388, %2386
  %2391 = fmul fast float %2388, %2378
  %2392 = fsub fast float %2364, %2252
  %2393 = fmul fast float %2392, %1276
  %2394 = fmul fast float %2393, %2361
  %2395 = fadd fast float %2394, %2252
  %2396 = fsub fast float %2380, %2262
  %2397 = fsub fast float %2381, %2263
  %2398 = fsub fast float %2382, %2264
  %2399 = fmul fast float %2396, %1244
  %2400 = fmul fast float %2399, %2361
  %2401 = fmul fast float %2397, %1244
  %2402 = fmul fast float %2401, %2362
  %2403 = fmul fast float %2398, %1244
  %2404 = fmul fast float %2403, %2363
  %2405 = fadd fast float %2400, %2262
  %2406 = fadd fast float %2402, %2263
  %2407 = fadd fast float %2404, %2264
  %2408 = fsub fast float %2389, %2267
  %2409 = fsub fast float %2390, %2269
  %2410 = fsub fast float %2391, %2271
  %2411 = fmul fast float %2408, %2361
  %2412 = fmul fast float %2409, %2362
  %2413 = fmul fast float %2410, %2363
  %2414 = fadd fast float %2411, %2267
  %2415 = fadd fast float %2412, %2269
  %2416 = fadd fast float %2413, %2271
  %2417 = fsub fast float %2379, %2274
  %2418 = fmul fast float %2361, %2417
  %2419 = fadd fast float %2418, %2274
  %2420 = fcmp fast ogt float %1376, 0.000000e+00
  br i1 %2420, label %2422, label %2421, !dx.controlflow.hints !79

; <label>:2421                                    ; preds = %2375
  br label %2422

; <label>:2422                                    ; preds = %2421, %2375
  %2423 = phi float [ %1667, %2421 ], [ %1668, %2375 ]
  %2424 = phi float [ %1668, %2421 ], [ %1667, %2375 ]
  %2425 = fmul fast float %2423, %1375
  %2426 = fmul fast float %2424, %1375
  %2427 = fcmp fast ogt float %1377, 0.000000e+00
  br i1 %2427, label %2428, label %2433, !dx.controlflow.hints !80

; <label>:2428                                    ; preds = %2422
  %2429 = fmul fast float %2425, %1253
  %2430 = fmul fast float %2426, %1254
  %2431 = fadd fast float %2429, %1255
  %2432 = fadd fast float %2430, %1256
  br label %2433

; <label>:2433                                    ; preds = %2428, %2422
  %2434 = phi float [ %2431, %2428 ], [ %2425, %2422 ]
  %2435 = phi float [ %2432, %2428 ], [ %2426, %2422 ]
  %2436 = call float @dx.op.unary.f32(i32 84, float %2434)  ; DerivCoarseY(value)
  %2437 = call float @dx.op.unary.f32(i32 84, float %2435)  ; DerivCoarseY(value)
  %2438 = call float @dx.op.unary.f32(i32 83, float %2434)  ; DerivCoarseX(value)
  %2439 = call float @dx.op.unary.f32(i32 83, float %2435)  ; DerivCoarseX(value)
  %2440 = fmul fast float %1674, %2438
  %2441 = fmul fast float %1674, %2439
  %2442 = fmul fast float %1677, %2436
  %2443 = fmul fast float %1677, %2437
  %2444 = icmp ne i32 %1432, -1
  %2445 = and i32 %2168, 65535
  %2446 = icmp eq i32 %1432, %2445
  %2447 = and i1 %2444, %2446
  br i1 %2447, label %2448, label %2466

; <label>:2448                                    ; preds = %2433
  %2449 = call float @dx.op.dot2.f32(i32 54, float %2440, float %2441, float %2440, float %2441)  ; Dot2(ax,ay,bx,by)
  %2450 = call float @dx.op.dot2.f32(i32 54, float %2442, float %2443, float %2442, float %2443)  ; Dot2(ax,ay,bx,by)
  %2451 = call float @dx.op.unary.f32(i32 24, float %2449)  ; Sqrt(value)
  %2452 = call float @dx.op.unary.f32(i32 24, float %2450)  ; Sqrt(value)
  %2453 = call float @dx.op.binary.f32(i32 35, float %2451, float %2452)  ; FMax(a,b)
  %2454 = call float @dx.op.binary.f32(i32 36, float %2451, float %2452)  ; FMin(a,b)
  %2455 = fdiv fast float %2453, %2454
  %2456 = call float @dx.op.unary.f32(i32 28, float %2455)  ; Round_pi(value)
  %2457 = call float @dx.op.binary.f32(i32 36, float %2456, float 4.000000e+00)  ; FMin(a,b)
  %2458 = fmul fast float %2453, 8.192000e+03
  %2459 = fdiv fast float %2458, %2457
  %2460 = call float @dx.op.unary.f32(i32 23, float %2459)  ; Log(value)
  %2461 = fptoui float %2460 to i32
  %2462 = shl i32 %2461, 20
  %2463 = and i32 %2462, 15728640
  %2464 = and i32 %2168, -15728641
  %2465 = or i32 %2463, %2464
  br label %2466

; <label>:2466                                    ; preds = %2448, %2433
  %2467 = phi i32 [ %2465, %2448 ], [ %2168, %2433 ]
  %2468 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1613, %dx.types.Handle %1704, float %2434, float %2435, float undef, float undef, i32 0, i32 0, i32 undef, float %2440, float %2441, float undef, float %2442, float %2443, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2469 = extractvalue %dx.types.ResRet.f32 %2468, 0
  %2470 = extractvalue %dx.types.ResRet.f32 %2468, 1
  %2471 = extractvalue %dx.types.ResRet.f32 %2468, 2
  %2472 = extractvalue %dx.types.ResRet.f32 %2468, 3
  %2473 = fmul fast float %2470, 2.000000e+00
  %2474 = fmul fast float %2472, 2.000000e+00
  %2475 = fadd fast float %2473, -1.000000e+00
  %2476 = fadd fast float %2474, -1.000000e+00
  %2477 = fmul fast float %2475, %2475
  %2478 = fcmp fast ogt float %2475, 0.000000e+00
  %2479 = fsub fast float -0.000000e+00, %2477
  %2480 = select i1 %2478, float %2477, float %2479
  %2481 = fmul fast float %2476, %2476
  %2482 = fcmp fast ogt float %2476, 0.000000e+00
  %2483 = fsub fast float -0.000000e+00, %2481
  %2484 = select i1 %2482, float %2481, float %2483
  %2485 = fadd fast float %2480, %2484
  %2486 = fmul fast float %2485, 5.000000e-01
  %2487 = fsub fast float %2480, %2484
  %2488 = fmul fast float %2487, 5.000000e-01
  %2489 = call float @dx.op.unary.f32(i32 6, float %2486)  ; FAbs(value)
  %2490 = fsub fast float 1.000000e+00, %2489
  %2491 = call float @dx.op.unary.f32(i32 6, float %2488)  ; FAbs(value)
  %2492 = fsub fast float %2490, %2491
  %2493 = call float @dx.op.dot3.f32(i32 55, float %2486, float %2488, float %2492, float %2486, float %2488, float %2492)  ; Dot3(ax,ay,az,bx,by,bz)
  %2494 = call float @dx.op.unary.f32(i32 25, float %2493)  ; Rsqrt(value)
  %2495 = fmul fast float %2486, %2494
  %2496 = fmul fast float %2488, %2494
  %2497 = icmp ne i32 %1431, -1
  %2498 = and i32 %2467, 65535
  %2499 = icmp eq i32 %1431, %2498
  %2500 = and i1 %2497, %2499
  br i1 %2500, label %2501, label %2519

; <label>:2501                                    ; preds = %2466
  %2502 = call float @dx.op.dot2.f32(i32 54, float %2440, float %2441, float %2440, float %2441)  ; Dot2(ax,ay,bx,by)
  %2503 = call float @dx.op.dot2.f32(i32 54, float %2442, float %2443, float %2442, float %2443)  ; Dot2(ax,ay,bx,by)
  %2504 = call float @dx.op.unary.f32(i32 24, float %2502)  ; Sqrt(value)
  %2505 = call float @dx.op.unary.f32(i32 24, float %2503)  ; Sqrt(value)
  %2506 = call float @dx.op.binary.f32(i32 35, float %2504, float %2505)  ; FMax(a,b)
  %2507 = call float @dx.op.binary.f32(i32 36, float %2504, float %2505)  ; FMin(a,b)
  %2508 = fdiv fast float %2506, %2507
  %2509 = call float @dx.op.unary.f32(i32 28, float %2508)  ; Round_pi(value)
  %2510 = call float @dx.op.binary.f32(i32 36, float %2509, float 4.000000e+00)  ; FMin(a,b)
  %2511 = fmul fast float %2506, 8.192000e+03
  %2512 = fdiv fast float %2511, %2510
  %2513 = call float @dx.op.unary.f32(i32 23, float %2512)  ; Log(value)
  %2514 = fptoui float %2513 to i32
  %2515 = shl i32 %2514, 20
  %2516 = and i32 %2515, 15728640
  %2517 = and i32 %2467, -15728641
  %2518 = or i32 %2516, %2517
  br label %2519

; <label>:2519                                    ; preds = %2501, %2466
  %2520 = phi i32 [ %2518, %2501 ], [ %2467, %2466 ]
  %2521 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1603, %dx.types.Handle %1704, float %2434, float %2435, float undef, float undef, i32 0, i32 0, i32 undef, float %2440, float %2441, float undef, float %2442, float %2443, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2522 = extractvalue %dx.types.ResRet.f32 %2521, 0
  %2523 = extractvalue %dx.types.ResRet.f32 %2521, 1
  %2524 = extractvalue %dx.types.ResRet.f32 %2521, 2
  %2525 = extractvalue %dx.types.ResRet.f32 %2521, 3
  %2526 = fsub fast float 1.000000e+00, %2525
  br i1 %2420, label %2527, label %2530, !dx.controlflow.hints !81

; <label>:2527                                    ; preds = %2519
  %2528 = fsub fast float -0.000000e+00, %2496
  %2529 = fsub fast float -0.000000e+00, %2495
  br label %2530

; <label>:2530                                    ; preds = %2527, %2519
  %2531 = phi float [ %2528, %2527 ], [ %2495, %2519 ]
  %2532 = phi float [ %2529, %2527 ], [ %2496, %2519 ]
  %2533 = icmp ne i32 %1414, -1
  %2534 = and i32 %2520, 65535
  %2535 = icmp eq i32 %1414, %2534
  %2536 = and i1 %2533, %2535
  br i1 %2536, label %2537, label %2555

; <label>:2537                                    ; preds = %2530
  %2538 = call float @dx.op.dot2.f32(i32 54, float %1675, float %1676, float %1675, float %1676)  ; Dot2(ax,ay,bx,by)
  %2539 = call float @dx.op.dot2.f32(i32 54, float %1678, float %1679, float %1678, float %1679)  ; Dot2(ax,ay,bx,by)
  %2540 = call float @dx.op.unary.f32(i32 24, float %2538)  ; Sqrt(value)
  %2541 = call float @dx.op.unary.f32(i32 24, float %2539)  ; Sqrt(value)
  %2542 = call float @dx.op.binary.f32(i32 35, float %2540, float %2541)  ; FMax(a,b)
  %2543 = call float @dx.op.binary.f32(i32 36, float %2540, float %2541)  ; FMin(a,b)
  %2544 = fdiv fast float %2542, %2543
  %2545 = call float @dx.op.unary.f32(i32 28, float %2544)  ; Round_pi(value)
  %2546 = call float @dx.op.binary.f32(i32 36, float %2545, float 4.000000e+00)  ; FMin(a,b)
  %2547 = fmul fast float %2542, 8.192000e+03
  %2548 = fdiv fast float %2547, %2546
  %2549 = call float @dx.op.unary.f32(i32 23, float %2548)  ; Log(value)
  %2550 = fptoui float %2549 to i32
  %2551 = shl i32 %2550, 20
  %2552 = and i32 %2551, 15728640
  %2553 = and i32 %2520, -15728641
  %2554 = or i32 %2552, %2553
  br label %2555

; <label>:2555                                    ; preds = %2537, %2530
  %2556 = phi i32 [ %2554, %2537 ], [ %2520, %2530 ]
  %2557 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1493, %dx.types.Handle %1704, float %1667, float %1668, float undef, float undef, i32 0, i32 0, i32 undef, float %1675, float %1676, float undef, float %1678, float %1679, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2558 = extractvalue %dx.types.ResRet.f32 %2557, 0
  %2559 = extractvalue %dx.types.ResRet.f32 %2557, 1
  %2560 = extractvalue %dx.types.ResRet.f32 %2557, 2
  %2561 = fmul fast float %1372, 2.000000e+00
  %2562 = fsub fast float %2006, %2276
  %2563 = fmul fast float %2361, %2562
  %2564 = fadd fast float %2563, %2276
  %2565 = fadd fast float %2561, -1.000000e+00
  %2566 = fadd fast float %2565, %2564
  %2567 = fadd fast float %2565, %2276
  %2568 = fadd fast float %2567, %2563
  %2569 = call float @dx.op.unary.f32(i32 7, float %2566)  ; Saturate(value)
  %2570 = call float @dx.op.unary.f32(i32 7, float %2568)  ; Saturate(value)
  %2571 = fsub fast float %2119, %2569
  %2572 = fsub fast float %2119, %2570
  %2573 = call float @dx.op.unary.f32(i32 7, float %2571)  ; Saturate(value)
  %2574 = call float @dx.op.unary.f32(i32 7, float %2572)  ; Saturate(value)
  %2575 = fcmp fast ogt float %1372, 0.000000e+00
  br i1 %2575, label %2577, label %2576, !dx.controlflow.hints !87

; <label>:2576                                    ; preds = %2555
  br label %2577

; <label>:2577                                    ; preds = %2576, %2555
  %2578 = phi float [ %2119, %2576 ], [ %2573, %2555 ]
  %2579 = phi float [ %2119, %2576 ], [ %2574, %2555 ]
  %2580 = fcmp fast ogt float %1339, 0.000000e+00
  br i1 %2580, label %2581, label %2582, !dx.controlflow.hints !84

; <label>:2581                                    ; preds = %2577
  br label %2582

; <label>:2582                                    ; preds = %2581, %2577
  %2583 = phi float [ %1838, %2581 ], [ 0.000000e+00, %2577 ]
  %2584 = fcmp fast ogt float %1371, 0.000000e+00
  br i1 %2584, label %2586, label %2585, !dx.controlflow.hints !85

; <label>:2585                                    ; preds = %2582
  br label %2586

; <label>:2586                                    ; preds = %2585, %2582
  %2587 = phi float [ 1.000000e+00, %2585 ], [ %2578, %2582 ]
  %2588 = phi float [ 1.000000e+00, %2585 ], [ %2579, %2582 ]
  %2589 = call float @dx.op.unary.f32(i32 24, float %2170)  ; Sqrt(value)
  %2590 = call float @dx.op.unary.f32(i32 24, float %2171)  ; Sqrt(value)
  %2591 = call float @dx.op.unary.f32(i32 24, float %2172)  ; Sqrt(value)
  %2592 = fmul fast float %1366, 2.000000e+00
  %2593 = fsub fast float 1.000000e+00, %1369
  %2594 = fadd fast float %1370, 1.000000e+00
  %2595 = fmul fast float %2594, %2593
  %2596 = fsub fast float %1370, %2595
  %2597 = fcmp fast oeq float %1370, 0.000000e+00
  %2598 = select i1 %2597, float 0x3F1A36E2E0000000, float %1370
  br i1 %2203, label %2599, label %2627, !dx.controlflow.hints !86

; <label>:2599                                    ; preds = %2586
  %2600 = fmul fast float %2587, %2583
  %2601 = fmul fast float %2588, %2583
  %2602 = fmul fast float %2588, %2583
  %2603 = fadd fast float %2596, %2600
  %2604 = fadd fast float %2596, %2601
  %2605 = fadd fast float %2596, %2602
  %2606 = call float @dx.op.unary.f32(i32 7, float %2603)  ; Saturate(value)
  %2607 = call float @dx.op.unary.f32(i32 7, float %2604)  ; Saturate(value)
  %2608 = call float @dx.op.unary.f32(i32 7, float %2605)  ; Saturate(value)
  %2609 = fdiv fast float %2606, %2598
  %2610 = call float @dx.op.unary.f32(i32 7, float %2609)  ; Saturate(value)
  %2611 = fmul fast float %2610, 2.000000e+00
  %2612 = fsub fast float 3.000000e+00, %2611
  %2613 = fmul fast float %2610, %2610
  %2614 = fmul fast float %2613, %2612
  %2615 = fdiv fast float %2607, %2598
  %2616 = call float @dx.op.unary.f32(i32 7, float %2615)  ; Saturate(value)
  %2617 = fmul fast float %2616, 2.000000e+00
  %2618 = fsub fast float 3.000000e+00, %2617
  %2619 = fmul fast float %2616, %2616
  %2620 = fmul fast float %2619, %2618
  %2621 = fdiv fast float %2608, %2598
  %2622 = call float @dx.op.unary.f32(i32 7, float %2621)  ; Saturate(value)
  %2623 = fmul fast float %2622, 2.000000e+00
  %2624 = fsub fast float 3.000000e+00, %2623
  %2625 = fmul fast float %2622, %2622
  %2626 = fmul fast float %2625, %2624
  br label %2655

; <label>:2627                                    ; preds = %2586
  %2628 = fadd fast float %2596, %2587
  %2629 = fadd fast float %2596, %2588
  %2630 = fadd fast float %2596, %2588
  %2631 = call float @dx.op.unary.f32(i32 7, float %2628)  ; Saturate(value)
  %2632 = call float @dx.op.unary.f32(i32 7, float %2629)  ; Saturate(value)
  %2633 = call float @dx.op.unary.f32(i32 7, float %2630)  ; Saturate(value)
  %2634 = fdiv fast float %2631, %2598
  %2635 = call float @dx.op.unary.f32(i32 7, float %2634)  ; Saturate(value)
  %2636 = fmul fast float %2635, 2.000000e+00
  %2637 = fsub fast float 3.000000e+00, %2636
  %2638 = fdiv fast float %2632, %2598
  %2639 = call float @dx.op.unary.f32(i32 7, float %2638)  ; Saturate(value)
  %2640 = fmul fast float %2639, 2.000000e+00
  %2641 = fsub fast float 3.000000e+00, %2640
  %2642 = fdiv fast float %2633, %2598
  %2643 = call float @dx.op.unary.f32(i32 7, float %2642)  ; Saturate(value)
  %2644 = fmul fast float %2643, 2.000000e+00
  %2645 = fsub fast float 3.000000e+00, %2644
  %2646 = fmul fast float %2635, %2635
  %2647 = fmul fast float %2646, %2583
  %2648 = fmul fast float %2647, %2637
  %2649 = fmul fast float %2639, %2639
  %2650 = fmul fast float %2649, %2583
  %2651 = fmul fast float %2650, %2641
  %2652 = fmul fast float %2643, %2643
  %2653 = fmul fast float %2652, %2583
  %2654 = fmul fast float %2653, %2645
  br label %2655

; <label>:2655                                    ; preds = %2627, %2599
  %2656 = phi float [ %2614, %2599 ], [ %2648, %2627 ]
  %2657 = phi float [ %2620, %2599 ], [ %2651, %2627 ]
  %2658 = phi float [ %2626, %2599 ], [ %2654, %2627 ]
  %2659 = fmul fast float %2592, %2117
  %2660 = fmul fast float %1367, 2.000000e+00
  %2661 = fmul fast float %1368, 2.000000e+00
  %2662 = fmul fast float %1249, 2.000000e+00
  %2663 = fmul fast float %2662, %2589
  %2664 = fmul fast float %1250, 2.000000e+00
  %2665 = fmul fast float %2664, %2590
  %2666 = fmul fast float %1251, 2.000000e+00
  %2667 = fmul fast float %2666, %2591
  %2668 = fcmp fast ogt float %1374, 0.000000e+00
  br i1 %2668, label %2670, label %2669, !dx.controlflow.hints !88

; <label>:2669                                    ; preds = %2655
  br label %2670

; <label>:2670                                    ; preds = %2669, %2655
  %2671 = phi float [ 0.000000e+00, %2669 ], [ %2414, %2655 ]
  %2672 = phi float [ 0.000000e+00, %2669 ], [ %2415, %2655 ]
  %2673 = phi float [ 1.000000e+00, %2669 ], [ %2416, %2655 ]
  %2674 = fmul fast float %2660, %2174
  %2675 = fmul fast float %2663, %2663
  %2676 = fmul fast float %2665, %2665
  %2677 = fmul fast float %2667, %2667
  %2678 = fmul fast float %2179, %2661
  %2679 = fmul fast float %2180, %2661
  %2680 = fadd fast float %2671, %2678
  %2681 = fadd fast float %2672, %2679
  %2682 = call float @dx.op.dot3.f32(i32 55, float %2680, float %2681, float %2673, float %2680, float %2681, float %2673)  ; Dot3(ax,ay,az,bx,by,bz)
  %2683 = call float @dx.op.unary.f32(i32 25, float %2682)  ; Rsqrt(value)
  %2684 = fmul fast float %2683, %2680
  %2685 = fmul fast float %2683, %2681
  %2686 = fmul fast float %2683, %2673
  %2687 = fsub fast float %2659, %2395
  %2688 = fmul fast float %2687, %1277
  %2689 = fmul fast float %2688, %2656
  %2690 = fadd fast float %2689, %2395
  %2691 = fsub fast float %2675, %2405
  %2692 = fsub fast float %2676, %2406
  %2693 = fsub fast float %2677, %2407
  %2694 = fmul fast float %2691, %1252
  %2695 = fmul fast float %2694, %2656
  %2696 = fmul fast float %2692, %1252
  %2697 = fmul fast float %2696, %2657
  %2698 = fmul fast float %2693, %1252
  %2699 = fmul fast float %2698, %2658
  %2700 = fadd fast float %2695, %2405
  %2701 = fadd fast float %2697, %2406
  %2702 = fadd fast float %2699, %2407
  %2703 = fsub fast float %2684, %2414
  %2704 = fsub fast float %2685, %2415
  %2705 = fsub fast float %2686, %2416
  %2706 = fmul fast float %2703, %2656
  %2707 = fmul fast float %2704, %2657
  %2708 = fmul fast float %2705, %2658
  %2709 = fadd fast float %2706, %2414
  %2710 = fadd fast float %2707, %2415
  %2711 = fadd fast float %2708, %2416
  %2712 = fsub fast float %2674, %2419
  %2713 = fmul fast float %2656, %2712
  %2714 = fadd fast float %2713, %2419
  %2715 = fsub fast float 1.000000e+00, %2187
  %2716 = uitofp i32 %166 to float
  %2717 = fptoui float %2716 to i32
  %2718 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %2719 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2718, i32 %2717, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2720 = extractvalue %dx.types.ResRet.i32 %2719, 0
  %2721 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2722 = extractvalue %dx.types.CBufRet.f32 %2721, 2
  %2723 = fptoui float %2722 to i32
  %2724 = icmp eq i32 %2720, 0
  %2725 = icmp uge i32 %2720, %2723
  %2726 = or i1 %2724, %2725
  br i1 %2726, label %2733, label %2727

; <label>:2727                                    ; preds = %2670
  %2728 = extractvalue %dx.types.CBufRet.f32 %2721, 1
  %2729 = fptosi float %2728 to i32
  %2730 = shl i32 %2720, 2
  %2731 = mul i32 %2730, %2729
  %2732 = uitofp i32 %2731 to float
  br label %2733

; <label>:2733                                    ; preds = %2727, %2670
  %2734 = phi float [ %2732, %2727 ], [ 0.000000e+00, %2670 ]
  %2735 = call float @dx.op.binary.f32(i32 35, float %2231, float %2361)  ; FMax(a,b)
  %2736 = call float @dx.op.binary.f32(i32 35, float %2231, float %2362)  ; FMax(a,b)
  %2737 = call float @dx.op.binary.f32(i32 35, float %2231, float %2363)  ; FMax(a,b)
  %2738 = call float @dx.op.binary.f32(i32 35, float %2656, float 0.000000e+00)  ; FMax(a,b)
  %2739 = call float @dx.op.binary.f32(i32 35, float %2657, float 0.000000e+00)  ; FMax(a,b)
  %2740 = call float @dx.op.binary.f32(i32 35, float %2658, float 0.000000e+00)  ; FMax(a,b)
  %2741 = call float @dx.op.binary.f32(i32 35, float %2738, float %2735)  ; FMax(a,b)
  %2742 = call float @dx.op.binary.f32(i32 35, float %2739, float %2736)  ; FMax(a,b)
  %2743 = call float @dx.op.binary.f32(i32 35, float %2740, float %2737)  ; FMax(a,b)
  %2744 = fmul fast float %2715, %1302
  %2745 = fmul fast float %1799, 2.000000e+00
  %2746 = fmul fast float %2745, %2690
  %2747 = select i1 %2181, float %2746, float %2690
  %2748 = fsub fast float %2747, %1799
  %2749 = fmul fast float %2741, %2748
  %2750 = fadd fast float %2749, %1799
  %2751 = fmul fast float %1297, 2.000000e+00
  %2752 = fmul fast float %2751, %2714
  %2753 = select i1 %2181, float %2752, float %2714
  %2754 = fsub fast float %2753, %1297
  %2755 = fmul fast float %2741, %2754
  %2756 = fadd fast float %2755, %1297
  %2757 = fmul fast float %1763, 2.000000e+00
  %2758 = fmul fast float %2757, %2700
  %2759 = fmul fast float %1764, 2.000000e+00
  %2760 = fmul fast float %2759, %2701
  %2761 = fmul fast float %1765, 2.000000e+00
  %2762 = fmul fast float %2761, %2702
  %2763 = select i1 %2181, float %2758, float %2700
  %2764 = select i1 %2181, float %2760, float %2701
  %2765 = select i1 %2181, float %2762, float %2702
  %2766 = fsub fast float %2763, %1763
  %2767 = fsub fast float %2764, %1764
  %2768 = fsub fast float %2765, %1765
  %2769 = fmul fast float %2741, %2766
  %2770 = fmul fast float %2742, %2767
  %2771 = fmul fast float %2743, %2768
  %2772 = fadd fast float %2769, %1763
  %2773 = fadd fast float %2770, %1764
  %2774 = fadd fast float %2771, %1765
  %2775 = fmul fast float %1384, 2.000000e+00
  %2776 = fsub fast float %2119, %2564
  %2777 = fmul fast float %2656, %2776
  %2778 = fadd fast float %2775, -1.000000e+00
  %2779 = fadd fast float %2778, %2564
  %2780 = fadd fast float %2779, %2777
  %2781 = call float @dx.op.unary.f32(i32 7, float %2780)  ; Saturate(value)
  %2782 = fsub fast float %2471, %2781
  %2783 = call float @dx.op.unary.f32(i32 7, float %2782)  ; Saturate(value)
  %2784 = fcmp fast ogt float %1384, 0.000000e+00
  br i1 %2784, label %2786, label %2785, !dx.controlflow.hints !87

; <label>:2785                                    ; preds = %2733
  br label %2786

; <label>:2786                                    ; preds = %2785, %2733
  %2787 = phi float [ %2471, %2785 ], [ %2783, %2733 ]
  %2788 = fcmp fast ogt float %1340, 0.000000e+00
  br i1 %2788, label %2789, label %2790, !dx.controlflow.hints !84

; <label>:2789                                    ; preds = %2786
  br label %2790

; <label>:2790                                    ; preds = %2789, %2786
  %2791 = phi float [ %1839, %2789 ], [ 0.000000e+00, %2786 ]
  %2792 = fcmp fast ogt float %1383, 0.000000e+00
  br i1 %2792, label %2794, label %2793, !dx.controlflow.hints !85

; <label>:2793                                    ; preds = %2790
  br label %2794

; <label>:2794                                    ; preds = %2793, %2790
  %2795 = phi float [ 1.000000e+00, %2793 ], [ %2787, %2790 ]
  %2796 = call float @dx.op.unary.f32(i32 24, float %2522)  ; Sqrt(value)
  %2797 = call float @dx.op.unary.f32(i32 24, float %2523)  ; Sqrt(value)
  %2798 = call float @dx.op.unary.f32(i32 24, float %2524)  ; Sqrt(value)
  %2799 = fmul fast float %1378, 2.000000e+00
  %2800 = fsub fast float 1.000000e+00, %1381
  %2801 = fadd fast float %1382, 1.000000e+00
  %2802 = fmul fast float %2801, %2800
  %2803 = fsub fast float %1382, %2802
  %2804 = fcmp fast oeq float %1382, 0.000000e+00
  %2805 = select i1 %2804, float 0x3F1A36E2E0000000, float %1382
  br i1 %2203, label %2806, label %2843, !dx.controlflow.hints !86

; <label>:2806                                    ; preds = %2794
  %2807 = fmul fast float %2795, %2791
  %2808 = fmul fast float %2795, %2791
  %2809 = fmul fast float %2795, %2791
  %2810 = fmul fast float %2795, %2791
  %2811 = fadd fast float %2803, %2807
  %2812 = fadd fast float %2803, %2808
  %2813 = fadd fast float %2803, %2809
  %2814 = fadd fast float %2803, %2810
  %2815 = call float @dx.op.unary.f32(i32 7, float %2811)  ; Saturate(value)
  %2816 = call float @dx.op.unary.f32(i32 7, float %2812)  ; Saturate(value)
  %2817 = call float @dx.op.unary.f32(i32 7, float %2813)  ; Saturate(value)
  %2818 = call float @dx.op.unary.f32(i32 7, float %2814)  ; Saturate(value)
  %2819 = fdiv fast float %2815, %2805
  %2820 = call float @dx.op.unary.f32(i32 7, float %2819)  ; Saturate(value)
  %2821 = fmul fast float %2820, 2.000000e+00
  %2822 = fsub fast float 3.000000e+00, %2821
  %2823 = fmul fast float %2820, %2820
  %2824 = fmul fast float %2823, %2822
  %2825 = fdiv fast float %2816, %2805
  %2826 = call float @dx.op.unary.f32(i32 7, float %2825)  ; Saturate(value)
  %2827 = fmul fast float %2826, 2.000000e+00
  %2828 = fsub fast float 3.000000e+00, %2827
  %2829 = fmul fast float %2826, %2826
  %2830 = fmul fast float %2829, %2828
  %2831 = fdiv fast float %2817, %2805
  %2832 = call float @dx.op.unary.f32(i32 7, float %2831)  ; Saturate(value)
  %2833 = fmul fast float %2832, 2.000000e+00
  %2834 = fsub fast float 3.000000e+00, %2833
  %2835 = fmul fast float %2832, %2832
  %2836 = fmul fast float %2835, %2834
  %2837 = fdiv fast float %2818, %2805
  %2838 = call float @dx.op.unary.f32(i32 7, float %2837)  ; Saturate(value)
  %2839 = fmul fast float %2838, 2.000000e+00
  %2840 = fsub fast float 3.000000e+00, %2839
  %2841 = fmul fast float %2838, %2838
  %2842 = fmul fast float %2841, %2840
  br label %2880

; <label>:2843                                    ; preds = %2794
  %2844 = fadd fast float %2803, %2795
  %2845 = fadd fast float %2803, %2795
  %2846 = fadd fast float %2803, %2795
  %2847 = fadd fast float %2803, %2795
  %2848 = call float @dx.op.unary.f32(i32 7, float %2844)  ; Saturate(value)
  %2849 = call float @dx.op.unary.f32(i32 7, float %2845)  ; Saturate(value)
  %2850 = call float @dx.op.unary.f32(i32 7, float %2846)  ; Saturate(value)
  %2851 = call float @dx.op.unary.f32(i32 7, float %2847)  ; Saturate(value)
  %2852 = fdiv fast float %2848, %2805
  %2853 = call float @dx.op.unary.f32(i32 7, float %2852)  ; Saturate(value)
  %2854 = fmul fast float %2853, 2.000000e+00
  %2855 = fsub fast float 3.000000e+00, %2854
  %2856 = fdiv fast float %2849, %2805
  %2857 = call float @dx.op.unary.f32(i32 7, float %2856)  ; Saturate(value)
  %2858 = fmul fast float %2857, 2.000000e+00
  %2859 = fsub fast float 3.000000e+00, %2858
  %2860 = fdiv fast float %2850, %2805
  %2861 = call float @dx.op.unary.f32(i32 7, float %2860)  ; Saturate(value)
  %2862 = fmul fast float %2861, 2.000000e+00
  %2863 = fsub fast float 3.000000e+00, %2862
  %2864 = fdiv fast float %2851, %2805
  %2865 = call float @dx.op.unary.f32(i32 7, float %2864)  ; Saturate(value)
  %2866 = fmul fast float %2865, 2.000000e+00
  %2867 = fsub fast float 3.000000e+00, %2866
  %2868 = fmul fast float %2853, %2853
  %2869 = fmul fast float %2868, %2791
  %2870 = fmul fast float %2869, %2855
  %2871 = fmul fast float %2857, %2857
  %2872 = fmul fast float %2871, %2791
  %2873 = fmul fast float %2872, %2859
  %2874 = fmul fast float %2861, %2861
  %2875 = fmul fast float %2874, %2791
  %2876 = fmul fast float %2875, %2863
  %2877 = fmul fast float %2865, %2865
  %2878 = fmul fast float %2877, %2791
  %2879 = fmul fast float %2878, %2867
  br label %2880

; <label>:2880                                    ; preds = %2843, %2806
  %2881 = phi float [ %2824, %2806 ], [ %2870, %2843 ]
  %2882 = phi float [ %2830, %2806 ], [ %2873, %2843 ]
  %2883 = phi float [ %2836, %2806 ], [ %2876, %2843 ]
  %2884 = phi float [ %2842, %2806 ], [ %2879, %2843 ]
  %2885 = fmul fast float %2799, %2469
  %2886 = fmul fast float %1379, 2.000000e+00
  %2887 = fmul fast float %1380, 2.000000e+00
  %2888 = fmul fast float %1257, 2.000000e+00
  %2889 = fmul fast float %2888, %2796
  %2890 = fmul fast float %1258, 2.000000e+00
  %2891 = fmul fast float %2890, %2797
  %2892 = fmul fast float %1259, 2.000000e+00
  %2893 = fmul fast float %2892, %2798
  %2894 = fcmp fast ogt float %1386, 0.000000e+00
  br i1 %2894, label %2896, label %2895, !dx.controlflow.hints !88

; <label>:2895                                    ; preds = %2880
  br label %2896

; <label>:2896                                    ; preds = %2895, %2880
  %2897 = phi float [ 0.000000e+00, %2895 ], [ %2709, %2880 ]
  %2898 = phi float [ 0.000000e+00, %2895 ], [ %2710, %2880 ]
  %2899 = phi float [ 1.000000e+00, %2895 ], [ %2711, %2880 ]
  %2900 = fmul fast float %2886, %2526
  %2901 = fmul fast float %2889, %2889
  %2902 = fmul fast float %2891, %2891
  %2903 = fmul fast float %2893, %2893
  %2904 = fmul fast float %2531, %2887
  %2905 = fmul fast float %2532, %2887
  %2906 = fadd fast float %2897, %2904
  %2907 = fadd fast float %2898, %2905
  %2908 = call float @dx.op.dot3.f32(i32 55, float %2906, float %2907, float %2899, float %2906, float %2907, float %2899)  ; Dot3(ax,ay,az,bx,by,bz)
  %2909 = call float @dx.op.unary.f32(i32 25, float %2908)  ; Rsqrt(value)
  %2910 = fmul fast float %2909, %2906
  %2911 = fmul fast float %2909, %2907
  %2912 = fsub fast float %2885, %2750
  %2913 = fmul fast float %2912, %1278
  %2914 = fmul fast float %2913, %2881
  %2915 = fadd fast float %2914, %2750
  %2916 = fsub fast float %2901, %2772
  %2917 = fsub fast float %2902, %2773
  %2918 = fsub fast float %2903, %2774
  %2919 = fmul fast float %2916, %1260
  %2920 = fmul fast float %2919, %2881
  %2921 = fmul fast float %2917, %1260
  %2922 = fmul fast float %2921, %2882
  %2923 = fmul fast float %2918, %1260
  %2924 = fmul fast float %2923, %2883
  %2925 = fadd fast float %2920, %2772
  %2926 = fadd fast float %2922, %2773
  %2927 = fadd fast float %2924, %2774
  %2928 = fsub fast float %2910, %2709
  %2929 = fsub fast float %2911, %2710
  %2930 = fmul fast float %2928, %2881
  %2931 = fmul fast float %2929, %2882
  %2932 = fadd fast float %2930, %2709
  %2933 = fadd fast float %2931, %2710
  %2934 = fsub fast float %2900, %2756
  %2935 = fmul fast float %2881, %2934
  %2936 = fadd fast float %2935, %2756
  %2937 = fsub fast float 1.000000e+00, %1337
  %2938 = fsub fast float 1.000000e+00, %1338
  %2939 = fsub fast float 1.000000e+00, %1339
  %2940 = fsub fast float 1.000000e+00, %1340
  %2941 = fcmp fast oeq float %2734, 0.000000e+00
  br i1 %2941, label %2957, label %2942

; <label>:2942                                    ; preds = %2896
  %2943 = fadd fast float %2734, 8.000000e+00
  %2944 = fptoui float %2943 to i32
  %2945 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1659, i32 %2944, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2946 = extractvalue %dx.types.ResRet.i32 %2945, 0
  %2947 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %2948 = extractvalue %dx.types.CBufRet.f32 %2947, 2
  %2949 = fptoui float %2948 to i32
  %2950 = icmp ult i32 %2946, %2949
  br i1 %2950, label %2951, label %2957

; <label>:2951                                    ; preds = %2942
  %2952 = extractvalue %dx.types.CBufRet.f32 %2947, 1
  %2953 = fptoui float %2952 to i32
  %2954 = shl i32 %2946, 2
  %2955 = mul i32 %2954, %2953
  %2956 = uitofp i32 %2955 to float
  br label %2957

; <label>:2957                                    ; preds = %2951, %2942, %2896
  %2958 = phi float [ 0.000000e+00, %2896 ], [ %2956, %2951 ], [ 0.000000e+00, %2942 ]
  %2959 = call float @dx.op.binary.f32(i32 35, float %1350, float %2937)  ; FMax(a,b)
  %2960 = call float @dx.op.binary.f32(i32 35, float %1361, float %2938)  ; FMax(a,b)
  %2961 = call float @dx.op.binary.f32(i32 35, float %1373, float %2939)  ; FMax(a,b)
  %2962 = call float @dx.op.binary.f32(i32 35, float %1385, float %2940)  ; FMax(a,b)
  %2963 = fadd fast float %2959, -1.000000e+00
  %2964 = fmul fast float %2963, %2231
  %2965 = fadd fast float %2964, 1.000000e+00
  %2966 = fsub fast float %2960, %2965
  %2967 = fmul fast float %2966, %2362
  %2968 = fadd fast float %2967, %2965
  %2969 = fsub fast float %2961, %2968
  %2970 = fmul fast float %2969, %2658
  %2971 = fadd fast float %2970, %2968
  %2972 = fsub fast float %2962, %2971
  %2973 = fmul fast float %2972, %2884
  %2974 = fadd fast float %2973, %2971
  %2975 = fadd fast float %1762, -1.000000e+00
  %2976 = fmul fast float %2974, %1760
  %2977 = fmul fast float %2974, %1761
  %2978 = fmul fast float %2974, %2975
  %2979 = fadd fast float %2978, 1.000000e+00
  %2980 = call float @dx.op.dot3.f32(i32 55, float %2976, float %2977, float %2979, float %2976, float %2977, float %2979)  ; Dot3(ax,ay,az,bx,by,bz)
  %2981 = call float @dx.op.unary.f32(i32 25, float %2980)  ; Rsqrt(value)
  %2982 = fmul fast float %2976, %2981
  %2983 = fmul fast float %2977, %2981
  %2984 = fmul fast float %2979, %2981
  %2985 = fmul fast float %2974, %2744
  %2986 = fadd fast float %2932, %2982
  %2987 = fadd fast float %2933, %2983
  %2988 = call float @dx.op.dot4.f32(i32 56, float %2986, float %2987, float %2984, float 0.000000e+00, float %2986, float %2987, float %2984, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %2989 = call float @dx.op.unary.f32(i32 25, float %2988)  ; Rsqrt(value)
  %2990 = fmul fast float %2986, %2989
  %2991 = fmul fast float %2987, %2989
  %2992 = fmul fast float %2984, %2989
  %2993 = fcmp fast oeq float %2958, 0.000000e+00
  br i1 %2993, label %3003, label %2994

; <label>:2994                                    ; preds = %2957
  %2995 = fadd fast float %2958, 2.400000e+01
  %2996 = fptoui float %2995 to i32
  %2997 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1657, i32 %2996, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2998 = extractvalue %dx.types.ResRet.i32 %2997, 0
  %2999 = lshr i32 %2998, 16
  %3000 = and i32 %2999, 255
  %3001 = uitofp i32 %3000 to float
  %3002 = fmul fast float %3001, 0x3F70101020000000
  br label %3003

; <label>:3003                                    ; preds = %2994, %2957
  %3004 = phi float [ 1.000000e+00, %2957 ], [ %3002, %2994 ]
  %3005 = icmp ne i32 %1415, -1
  %3006 = and i32 %2556, 65535
  %3007 = icmp eq i32 %1415, %3006
  %3008 = and i1 %3005, %3007
  br i1 %3008, label %3009, label %3027

; <label>:3009                                    ; preds = %3003
  %3010 = call float @dx.op.dot2.f32(i32 54, float %1675, float %1676, float %1675, float %1676)  ; Dot2(ax,ay,bx,by)
  %3011 = call float @dx.op.dot2.f32(i32 54, float %1678, float %1679, float %1678, float %1679)  ; Dot2(ax,ay,bx,by)
  %3012 = call float @dx.op.unary.f32(i32 24, float %3010)  ; Sqrt(value)
  %3013 = call float @dx.op.unary.f32(i32 24, float %3011)  ; Sqrt(value)
  %3014 = call float @dx.op.binary.f32(i32 35, float %3012, float %3013)  ; FMax(a,b)
  %3015 = call float @dx.op.binary.f32(i32 36, float %3012, float %3013)  ; FMin(a,b)
  %3016 = fdiv fast float %3014, %3015
  %3017 = call float @dx.op.unary.f32(i32 28, float %3016)  ; Round_pi(value)
  %3018 = call float @dx.op.binary.f32(i32 36, float %3017, float 4.000000e+00)  ; FMin(a,b)
  %3019 = fmul fast float %3014, 8.192000e+03
  %3020 = fdiv fast float %3019, %3018
  %3021 = call float @dx.op.unary.f32(i32 23, float %3020)  ; Log(value)
  %3022 = fptoui float %3021 to i32
  %3023 = shl i32 %3022, 20
  %3024 = and i32 %3023, 15728640
  %3025 = and i32 %2556, -15728641
  %3026 = or i32 %3024, %3025
  br label %3027

; <label>:3027                                    ; preds = %3009, %3003
  %3028 = phi i32 [ %3026, %3009 ], [ %2556, %3003 ]
  %3029 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1503, %dx.types.Handle %1704, float %1667, float %1668, float undef, float undef, i32 0, i32 0, i32 undef, float %1675, float %1676, float undef, float %1678, float %1679, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3030 = extractvalue %dx.types.ResRet.f32 %3029, 0
  %3031 = extractvalue %dx.types.ResRet.f32 %3029, 1
  %3032 = extractvalue %dx.types.ResRet.f32 %3029, 2
  %3033 = extractvalue %dx.types.ResRet.f32 %3029, 3
  %3034 = fcmp fast ogt float %1333, 0.000000e+00
  %3035 = select i1 %3034, float %2925, float %1763
  %3036 = select i1 %3034, float %2926, float %1764
  %3037 = select i1 %3034, float %2927, float %1765
  %3038 = select i1 %3034, float %2990, float %1760
  %3039 = select i1 %3034, float %2991, float %1761
  %3040 = select i1 %3034, float %2992, float %1762
  %3041 = fmul fast float %3004, %1311
  %3042 = call float @dx.op.unary.f32(i32 21, float %1310)  ; Exp(value)
  %3043 = fmul fast float %2558, %1215
  %3044 = fmul fast float %3043, %3041
  %3045 = fmul fast float %3044, %3042
  %3046 = fmul fast float %2559, %1216
  %3047 = fmul fast float %3046, %3041
  %3048 = fmul fast float %3047, %3042
  %3049 = fmul fast float %2560, %1217
  %3050 = fmul fast float %3049, %3041
  %3051 = fmul fast float %3050, %3042
  %3052 = fcmp fast ogt float %1312, 0.000000e+00
  br i1 %3052, label %3053, label %3092

; <label>:3053                                    ; preds = %3027
  %3054 = call float @dx.op.binary.f32(i32 35, float %1313, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %3055 = call float @dx.op.unary.f32(i32 23, float %3054)  ; Log(value)
  %3056 = fmul fast float %3055, 3.000000e+00
  %3057 = call float @dx.op.unary.f32(i32 21, float %3056)  ; Exp(value)
  %3058 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3059 = extractvalue %dx.types.CBufRet.f32 %3058, 0
  %3060 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3061 = extractvalue %dx.types.CBufRet.f32 %3060, 1
  %3062 = fmul fast float %3061, %3059
  %3063 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3064 = extractvalue %dx.types.CBufRet.i32 %3063, 1
  %3065 = icmp eq i32 %3064, 0
  br i1 %3065, label %3071, label %3066

; <label>:3066                                    ; preds = %3053
  %3067 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3068 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3067, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3069 = extractvalue %dx.types.ResRet.i32 %3068, 0
  %3070 = bitcast i32 %3069 to float
  br label %3071

; <label>:3071                                    ; preds = %3066, %3053
  %3072 = phi float [ %3070, %3066 ], [ 1.000000e+00, %3053 ]
  %3073 = fmul fast float %3062, %3072
  %3074 = extractvalue %dx.types.CBufRet.f32 %3060, 0
  %3075 = fmul fast float %3073, %3074
  %3076 = fdiv fast float %3045, %3075
  %3077 = fdiv fast float %3048, %3075
  %3078 = fdiv fast float %3051, %3075
  %3079 = call float @dx.op.binary.f32(i32 35, float %3076, float 0.000000e+00)  ; FMax(a,b)
  %3080 = call float @dx.op.binary.f32(i32 35, float %3077, float 0.000000e+00)  ; FMax(a,b)
  %3081 = call float @dx.op.binary.f32(i32 35, float %3078, float 0.000000e+00)  ; FMax(a,b)
  %3082 = fmul fast float %3057, %3057
  %3083 = fsub fast float %3079, %3045
  %3084 = fsub fast float %3080, %3048
  %3085 = fsub fast float %3081, %3051
  %3086 = fmul fast float %3083, %3082
  %3087 = fmul fast float %3084, %3082
  %3088 = fmul fast float %3085, %3082
  %3089 = fadd fast float %3086, %3045
  %3090 = fadd fast float %3087, %3048
  %3091 = fadd fast float %3088, %3051
  br label %3092

; <label>:3092                                    ; preds = %3071, %3027
  %3093 = phi float [ %3089, %3071 ], [ %3045, %3027 ]
  %3094 = phi float [ %3090, %3071 ], [ %3048, %3027 ]
  %3095 = phi float [ %3091, %3071 ], [ %3051, %3027 ]
  %3096 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3097 = extractvalue %dx.types.CBufRet.f32 %3096, 0
  %3098 = fcmp fast ogt float %1327, 0.000000e+00
  %3099 = select i1 %3098, float %2716, float 0.000000e+00
  %3100 = fmul fast float %3097, 0x3F50624DE0000000
  %3101 = fadd fast float %3100, %3099
  %3102 = fmul fast float %3101, %1323
  %3103 = fcmp fast une float %1322, 1.000000e+00
  br i1 %3103, label %3104, label %3119

; <label>:3104                                    ; preds = %3092
  %3105 = fcmp fast une float %1324, 0.000000e+00
  %3106 = fadd fast float %3102, %3032
  %3107 = fmul fast float %3106, %1326
  %3108 = select i1 %3105, float %3107, float %3102
  %3109 = call float @dx.op.unary.f32(i32 13, float %3108)  ; Sin(value)
  %3110 = fmul fast float %3109, 5.000000e-01
  %3111 = fadd fast float %3110, 5.000000e-01
  %3112 = fadd fast float %1322, -1.000000e+00
  %3113 = fmul fast float %3111, %3112
  %3114 = fadd fast float %3113, 1.000000e+00
  %3115 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3114)  ; FMax(a,b)
  %3116 = fmul fast float %3115, %3093
  %3117 = fmul fast float %3115, %3094
  %3118 = fmul fast float %3115, %3095
  br label %3119

; <label>:3119                                    ; preds = %3104, %3092
  %3120 = phi float [ %3116, %3104 ], [ %3093, %3092 ]
  %3121 = phi float [ %3117, %3104 ], [ %3094, %3092 ]
  %3122 = phi float [ %3118, %3104 ], [ %3095, %3092 ]
  %3123 = fcmp fast une float %1272, 0.000000e+00
  br i1 %3123, label %3124, label %3133

; <label>:3124                                    ; preds = %3119
  %3125 = fadd fast float %3032, %1329
  %3126 = call float @dx.op.binary.f32(i32 35, float %1330, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3127 = fdiv fast float %3125, %3126
  %3128 = call float @dx.op.unary.f32(i32 12, float %3127)  ; Cos(value)
  %3129 = fmul fast float %3128, 5.000000e-01
  %3130 = fadd fast float %3129, 5.000000e-01
  %3131 = fmul fast float %3130, %3130
  %3132 = fmul fast float %3131, %3130
  br label %3149

; <label>:3133                                    ; preds = %3119
  %3134 = fadd fast float %1330, 1.000000e+00
  %3135 = fsub fast float 1.000000e+00, %1329
  %3136 = fmul fast float %3134, %3135
  %3137 = fsub fast float %1330, %3136
  %3138 = fadd fast float %3137, %3032
  %3139 = call float @dx.op.unary.f32(i32 7, float %3138)  ; Saturate(value)
  %3140 = fdiv fast float %3139, %1330
  %3141 = call float @dx.op.unary.f32(i32 7, float %3140)  ; Saturate(value)
  %3142 = fmul fast float %3141, 2.000000e+00
  %3143 = fsub fast float 3.000000e+00, %3142
  %3144 = fmul fast float %3141, %3141
  %3145 = fmul fast float %3144, %3143
  %3146 = fsub fast float 1.000000e+00, %3145
  %3147 = fmul fast float %3145, 4.000000e+00
  %3148 = fmul fast float %3147, %3146
  br label %3149

; <label>:3149                                    ; preds = %3133, %3124
  %3150 = phi float [ %3132, %3124 ], [ %3148, %3133 ]
  %3151 = fmul fast float %3150, %3093
  %3152 = fmul fast float %3150, %3094
  %3153 = fmul fast float %3150, %3095
  %3154 = fcmp fast ogt float %1328, 0.000000e+00
  %3155 = select i1 %3154, float %3151, float %3120
  %3156 = select i1 %3154, float %3152, float %3121
  %3157 = select i1 %3154, float %3153, float %3122
  %3158 = fcmp fast ogt float %1271, 0.000000e+00
  br i1 %3158, label %3159, label %3179

; <label>:3159                                    ; preds = %3149
  %3160 = fcmp fast oeq float %1271, 0.000000e+00
  %3161 = select i1 %3160, float 0x3F1A36E2E0000000, float %1271
  %3162 = fdiv fast float %3032, %3161
  %3163 = call float @dx.op.unary.f32(i32 7, float %3162)  ; Saturate(value)
  %3164 = fmul fast float %3163, 2.000000e+00
  %3165 = fsub fast float 3.000000e+00, %3164
  %3166 = fsub fast float %3093, %3155
  %3167 = fsub fast float %3094, %3156
  %3168 = fsub fast float %3095, %3157
  %3169 = fmul fast float %3163, %3163
  %3170 = fmul fast float %3169, %3166
  %3171 = fmul fast float %3170, %3165
  %3172 = fmul fast float %3169, %3167
  %3173 = fmul fast float %3172, %3165
  %3174 = fmul fast float %3169, %3168
  %3175 = fmul fast float %3174, %3165
  %3176 = fadd fast float %3171, %3155
  %3177 = fadd fast float %3173, %3156
  %3178 = fadd fast float %3175, %3157
  br label %3179

; <label>:3179                                    ; preds = %3159, %3149
  %3180 = phi float [ %3176, %3159 ], [ %3155, %3149 ]
  %3181 = phi float [ %3177, %3159 ], [ %3156, %3149 ]
  %3182 = phi float [ %3178, %3159 ], [ %3157, %3149 ]
  %3183 = call float @dx.op.dot3.f32(i32 55, float %844, float %845, float %846, float %844, float %845, float %846)  ; Dot3(ax,ay,az,bx,by,bz)
  %3184 = call float @dx.op.unary.f32(i32 25, float %3183)  ; Rsqrt(value)
  %3185 = call float @dx.op.dot3.f32(i32 55, float %860, float %861, float %862, float %860, float %861, float %862)  ; Dot3(ax,ay,az,bx,by,bz)
  %3186 = call float @dx.op.unary.f32(i32 25, float %3185)  ; Rsqrt(value)
  %3187 = fmul fast float %3186, %860
  %3188 = fmul fast float %3186, %861
  %3189 = fmul fast float %3186, %862
  %3190 = call float @dx.op.dot3.f32(i32 55, float %880, float %881, float %882, float %880, float %881, float %882)  ; Dot3(ax,ay,az,bx,by,bz)
  %3191 = call float @dx.op.unary.f32(i32 25, float %3190)  ; Rsqrt(value)
  %3192 = fmul fast float %3191, %880
  %3193 = fmul fast float %3191, %881
  %3194 = fmul fast float %3191, %882
  %3195 = fmul fast float %3038, %844
  %3196 = fmul fast float %3195, %3184
  %3197 = call float @dx.op.tertiary.f32(i32 46, float %3039, float %3187, float %3196)  ; FMad(a,b,c)
  %3198 = call float @dx.op.tertiary.f32(i32 46, float %3040, float %3192, float %3197)  ; FMad(a,b,c)
  %3199 = fmul fast float %3038, %845
  %3200 = fmul fast float %3199, %3184
  %3201 = call float @dx.op.tertiary.f32(i32 46, float %3039, float %3188, float %3200)  ; FMad(a,b,c)
  %3202 = call float @dx.op.tertiary.f32(i32 46, float %3040, float %3193, float %3201)  ; FMad(a,b,c)
  %3203 = fmul fast float %3038, %846
  %3204 = fmul fast float %3203, %3184
  %3205 = call float @dx.op.tertiary.f32(i32 46, float %3039, float %3189, float %3204)  ; FMad(a,b,c)
  %3206 = call float @dx.op.tertiary.f32(i32 46, float %3040, float %3194, float %3205)  ; FMad(a,b,c)
  %3207 = call float @dx.op.dot3.f32(i32 55, float %3198, float %3202, float %3206, float %3198, float %3202, float %3206)  ; Dot3(ax,ay,az,bx,by,bz)
  %3208 = call float @dx.op.unary.f32(i32 25, float %3207)  ; Rsqrt(value)
  %3209 = fmul fast float %3208, %3198
  %3210 = fmul fast float %3208, %3202
  %3211 = fmul fast float %3208, %3206
  %3212 = select i1 %3034, float %2915, float %1799
  %3213 = fcmp fast ogt float %1389, 0.000000e+00
  br i1 %3213, label %3214, label %3329

; <label>:3214                                    ; preds = %3179
  %3215 = fsub fast float -0.000000e+00, %254
  %3216 = fsub fast float -0.000000e+00, %255
  %3217 = fsub fast float -0.000000e+00, %256
  %3218 = call float @dx.op.dot3.f32(i32 55, float %3215, float %3216, float %3217, float %3209, float %3210, float %3211)  ; Dot3(ax,ay,az,bx,by,bz)
  %3219 = fmul fast float %3030, %1387
  %3220 = call float @dx.op.unary.f32(i32 7, float %3219)  ; Saturate(value)
  %3221 = call float @dx.op.unary.f32(i32 6, float %3218)  ; FAbs(value)
  %3222 = call float @dx.op.binary.f32(i32 35, float %3036, float %3037)  ; FMax(a,b)
  %3223 = call float @dx.op.binary.f32(i32 35, float %3035, float %3222)  ; FMax(a,b)
  %3224 = call float @dx.op.binary.f32(i32 36, float %3036, float %3037)  ; FMin(a,b)
  %3225 = call float @dx.op.binary.f32(i32 36, float %3035, float %3224)  ; FMin(a,b)
  %3226 = fsub fast float %3223, %3225
  %3227 = fadd fast float %3226, 0x3EB0C6F7A0000000
  %3228 = fcmp fast une float %3223, 0.000000e+00
  %3229 = fdiv fast float %3227, %3223
  %3230 = select i1 %3228, float %3229, float 0.000000e+00
  %3231 = fcmp fast oeq float %3035, %3223
  br i1 %3231, label %3232, label %3235

; <label>:3232                                    ; preds = %3214
  %3233 = fsub fast float %3036, %3037
  %3234 = fdiv fast float %3233, %3227
  br label %3245

; <label>:3235                                    ; preds = %3214
  %3236 = fcmp fast oeq float %3036, %3223
  br i1 %3236, label %3237, label %3241

; <label>:3237                                    ; preds = %3235
  %3238 = fsub fast float %3037, %3035
  %3239 = fdiv fast float %3238, %3227
  %3240 = fadd fast float %3239, 2.000000e+00
  br label %3245

; <label>:3241                                    ; preds = %3235
  %3242 = fsub fast float %3035, %3036
  %3243 = fdiv fast float %3242, %3227
  %3244 = fadd fast float %3243, 4.000000e+00
  br label %3245

; <label>:3245                                    ; preds = %3241, %3237, %3232
  %3246 = phi float [ %3234, %3232 ], [ %3240, %3237 ], [ %3244, %3241 ]
  %3247 = fmul fast float %3246, 0x3FC5555560000000
  %3248 = call float @dx.op.unary.f32(i32 22, float %3247)  ; Frc(value)
  %3249 = fmul fast float %3248, 3.000000e+00
  %3250 = fsub fast float 1.000000e+00, %3249
  %3251 = call float @dx.op.unary.f32(i32 6, float %3250)  ; FAbs(value)
  %3252 = call float @dx.op.unary.f32(i32 7, float %3251)  ; Saturate(value)
  %3253 = fmul fast float %3252, 0x3FBF7CED80000000
  %3254 = fadd fast float %3249, -2.000000e+00
  %3255 = call float @dx.op.unary.f32(i32 6, float %3254)  ; FAbs(value)
  %3256 = call float @dx.op.unary.f32(i32 7, float %3255)  ; Saturate(value)
  %3257 = fsub fast float 0x3FA70A3E00000000, %3253
  %3258 = fmul fast float %3256, %3257
  %3259 = fadd fast float %3258, 0x3FB3F7CE80000000
  %3260 = fmul fast float %3259, %3230
  %3261 = fadd fast float %1388, 0xBF80624C00000000
  %3262 = fadd fast float %3261, %3260
  %3263 = fmul fast float %3221, %3220
  %3264 = fcmp fast ogt float %1279, 0.000000e+00
  %3265 = select i1 %3264, float %3262, float %1388
  %3266 = fadd fast float %3263, -5.000000e-01
  %3267 = fadd fast float %3266, %3265
  %3268 = fmul fast float %3267, 3.500000e+01
  %3269 = fmul fast float %3267, 0x4038D99980000000
  %3270 = fmul fast float %3267, 0x403E733340000000
  %3271 = call float @dx.op.unary.f32(i32 12, float %3269)  ; Cos(value)
  %3272 = call float @dx.op.unary.f32(i32 12, float %3270)  ; Cos(value)
  %3273 = call float @dx.op.unary.f32(i32 12, float %3268)  ; Cos(value)
  %3274 = fmul fast float %3271, -5.000000e-01
  %3275 = fmul fast float %3272, -5.000000e-01
  %3276 = fmul fast float %3273, -5.000000e-01
  %3277 = fadd fast float %3274, 5.000000e-01
  %3278 = fadd fast float %3275, 5.000000e-01
  %3279 = fadd fast float %3276, 5.000000e-01
  %3280 = fmul fast float %3274, %3263
  %3281 = fmul fast float %3275, %3263
  %3282 = fmul fast float %3276, %3263
  %3283 = fsub fast float %3277, %3280
  %3284 = fsub fast float %3278, %3281
  %3285 = fsub fast float %3279, %3282
  %3286 = fmul fast float %3035, 4.000000e+00
  %3287 = fmul fast float %3283, %3283
  %3288 = fmul fast float %3287, %3286
  %3289 = fmul fast float %3036, 4.000000e+00
  %3290 = fmul fast float %3284, %3284
  %3291 = fmul fast float %3290, %3289
  %3292 = fmul fast float %3037, 4.000000e+00
  %3293 = fmul fast float %3285, %3285
  %3294 = fmul fast float %3293, %3292
  %3295 = fcmp fast ogt float %1280, 0.000000e+00
  br i1 %3295, label %3329, label %3296, !dx.controlflow.hints !89

; <label>:3296                                    ; preds = %3245
  br i1 %3264, label %3297, label %3316

; <label>:3297                                    ; preds = %3296
  %3298 = fmul fast float %3285, %3223
  %3299 = fsub fast float %3298, %3037
  %3300 = fmul fast float %3284, %3223
  %3301 = fsub fast float %3300, %3036
  %3302 = fmul fast float %3283, %3223
  %3303 = fsub fast float %3302, %3035
  %3304 = call float @dx.op.unary.f32(i32 6, float %1389)  ; FAbs(value)
  %3305 = fmul fast float %3221, %3221
  %3306 = fmul fast float %3305, %3221
  %3307 = fsub fast float 1.000000e+00, %3306
  %3308 = fmul fast float %3307, %3030
  %3309 = fmul fast float %3308, %3304
  %3310 = fmul fast float %3309, %3303
  %3311 = fmul fast float %3309, %3301
  %3312 = fmul fast float %3309, %3299
  %3313 = fadd fast float %3310, %3035
  %3314 = fadd fast float %3311, %3036
  %3315 = fadd fast float %3312, %3037
  br label %3329

; <label>:3316                                    ; preds = %3296
  %3317 = fsub fast float %3288, %3035
  %3318 = fsub fast float %3291, %3036
  %3319 = fsub fast float %3294, %3037
  %3320 = fmul fast float %3317, %3030
  %3321 = fmul fast float %3320, %1389
  %3322 = fmul fast float %3318, %3030
  %3323 = fmul fast float %3322, %1389
  %3324 = fmul fast float %3319, %3030
  %3325 = fmul fast float %3324, %1389
  %3326 = fadd fast float %3321, %3035
  %3327 = fadd fast float %3323, %3036
  %3328 = fadd fast float %3325, %3037
  br label %3329

; <label>:3329                                    ; preds = %3316, %3297, %3245, %3179
  %3330 = phi float [ %3288, %3245 ], [ %3313, %3297 ], [ %3326, %3316 ], [ %3035, %3179 ]
  %3331 = phi float [ %3291, %3245 ], [ %3314, %3297 ], [ %3327, %3316 ], [ %3036, %3179 ]
  %3332 = phi float [ %3294, %3245 ], [ %3315, %3297 ], [ %3328, %3316 ], [ %3037, %3179 ]
  %3333 = fmul fast float %3031, %1390
  %3334 = fcmp fast ogt float %3333, 0.000000e+00
  br i1 %3334, label %3335, label %3420

; <label>:3335                                    ; preds = %3329
  %3336 = fmul fast float %3209, %1391
  %3337 = fmul fast float %3210, %1391
  %3338 = fmul fast float %3211, %1391
  %3339 = fsub fast float %254, %3336
  %3340 = fsub fast float %255, %3337
  %3341 = fsub fast float %256, %3338
  %3342 = call float @dx.op.dot3.f32(i32 55, float %3339, float %3340, float %3341, float %3339, float %3340, float %3341)  ; Dot3(ax,ay,az,bx,by,bz)
  %3343 = call float @dx.op.unary.f32(i32 25, float %3342)  ; Rsqrt(value)
  %3344 = fmul fast float %3343, %3339
  %3345 = fmul fast float %3343, %3340
  %3346 = fmul fast float %3343, %3341
  %3347 = fdiv fast float %3346, %3344
  %3348 = call float @dx.op.unary.f32(i32 17, float %3347)  ; Atan(value)
  %3349 = fadd fast float %3348, 0x400921FB60000000
  %3350 = fadd fast float %3348, 0xC00921FB60000000
  %3351 = fcmp fast olt float %3344, 0.000000e+00
  %3352 = fcmp fast oeq float %3344, 0.000000e+00
  %3353 = fcmp fast oge float %3346, 0.000000e+00
  %3354 = fcmp fast olt float %3346, 0.000000e+00
  %3355 = and i1 %3351, %3353
  %3356 = select i1 %3355, float %3349, float %3348
  %3357 = and i1 %3351, %3354
  %3358 = select i1 %3357, float %3350, float %3356
  %3359 = and i1 %3352, %3354
  %3360 = and i1 %3352, %3353
  %3361 = fmul fast float %3358, 0x3FC45F3060000000
  %3362 = fadd fast float %3361, 5.000000e-01
  %3363 = select i1 %3359, float 2.500000e-01, float %3362
  %3364 = select i1 %3360, float 7.500000e-01, float %3363
  %3365 = call float @dx.op.unary.f32(i32 22, float %3364)  ; Frc(value)
  %3366 = call float @dx.op.unary.f32(i32 15, float %3345)  ; Acos(value)
  %3367 = fmul fast float %3366, 0x3FD45F3060000000
  %3368 = call float @dx.op.unary.f32(i32 84, float %3365)  ; DerivCoarseY(value)
  %3369 = call float @dx.op.unary.f32(i32 84, float %3367)  ; DerivCoarseY(value)
  %3370 = call float @dx.op.unary.f32(i32 83, float %3365)  ; DerivCoarseX(value)
  %3371 = call float @dx.op.unary.f32(i32 83, float %3367)  ; DerivCoarseX(value)
  %3372 = fmul fast float %1674, %3370
  %3373 = fmul fast float %1674, %3371
  %3374 = fmul fast float %1677, %3368
  %3375 = fmul fast float %1677, %3369
  %3376 = icmp ne i32 %1433, -1
  %3377 = and i32 %3028, 65535
  %3378 = icmp eq i32 %1433, %3377
  %3379 = and i1 %3376, %3378
  br i1 %3379, label %3380, label %3398

; <label>:3380                                    ; preds = %3335
  %3381 = call float @dx.op.dot2.f32(i32 54, float %3372, float %3373, float %3372, float %3373)  ; Dot2(ax,ay,bx,by)
  %3382 = call float @dx.op.dot2.f32(i32 54, float %3374, float %3375, float %3374, float %3375)  ; Dot2(ax,ay,bx,by)
  %3383 = call float @dx.op.unary.f32(i32 24, float %3381)  ; Sqrt(value)
  %3384 = call float @dx.op.unary.f32(i32 24, float %3382)  ; Sqrt(value)
  %3385 = call float @dx.op.binary.f32(i32 35, float %3383, float %3384)  ; FMax(a,b)
  %3386 = call float @dx.op.binary.f32(i32 36, float %3383, float %3384)  ; FMin(a,b)
  %3387 = fdiv fast float %3385, %3386
  %3388 = call float @dx.op.unary.f32(i32 28, float %3387)  ; Round_pi(value)
  %3389 = call float @dx.op.binary.f32(i32 36, float %3388, float 4.000000e+00)  ; FMin(a,b)
  %3390 = fmul fast float %3385, 8.192000e+03
  %3391 = fdiv fast float %3390, %3389
  %3392 = call float @dx.op.unary.f32(i32 23, float %3391)  ; Log(value)
  %3393 = fptoui float %3392 to i32
  %3394 = shl i32 %3393, 20
  %3395 = and i32 %3394, 15728640
  %3396 = and i32 %3028, -15728641
  %3397 = or i32 %3395, %3396
  br label %3398

; <label>:3398                                    ; preds = %3380, %3335
  %3399 = phi i32 [ %3397, %3380 ], [ %3028, %3335 ]
  %3400 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3401 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1623, %dx.types.Handle %3400, float %3365, float %3367, float undef, float undef, i32 0, i32 0, i32 undef, float %3372, float %3373, float undef, float %3374, float %3375, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3402 = extractvalue %dx.types.ResRet.f32 %3401, 0
  %3403 = extractvalue %dx.types.ResRet.f32 %3401, 1
  %3404 = extractvalue %dx.types.ResRet.f32 %3401, 2
  %3405 = fmul fast float %3330, 2.000000e+00
  %3406 = fmul fast float %3405, %3402
  %3407 = fmul fast float %3331, 2.000000e+00
  %3408 = fmul fast float %3407, %3403
  %3409 = fmul fast float %3332, 2.000000e+00
  %3410 = fmul fast float %3409, %3404
  %3411 = fsub fast float %3406, %3330
  %3412 = fsub fast float %3408, %3331
  %3413 = fsub fast float %3410, %3332
  %3414 = fmul fast float %3411, %3333
  %3415 = fmul fast float %3333, %3412
  %3416 = fmul fast float %3333, %3413
  %3417 = fadd fast float %3414, %3330
  %3418 = fadd fast float %3415, %3331
  %3419 = fadd fast float %3416, %3332
  br label %3420

; <label>:3420                                    ; preds = %3398, %3329
  %3421 = phi i32 [ %3399, %3398 ], [ %3028, %3329 ]
  %3422 = phi float [ %3417, %3398 ], [ %3330, %3329 ]
  %3423 = phi float [ %3418, %3398 ], [ %3331, %3329 ]
  %3424 = phi float [ %3419, %3398 ], [ %3332, %3329 ]
  %3425 = call float @dx.op.dot3.f32(i32 55, float %3209, float %3210, float %3211, float %254, float %255, float %256)  ; Dot3(ax,ay,az,bx,by,bz)
  %3426 = call float @dx.op.unary.f32(i32 6, float %3425)  ; FAbs(value)
  %3427 = fsub fast float 1.000000e+00, %3426
  %3428 = fmul fast float %3427, %3427
  %3429 = fmul fast float %3428, %3033
  %3430 = fmul fast float %3429, %1392
  %3431 = fmul fast float %3422, 7.000000e+00
  %3432 = fmul fast float %3423, 7.000000e+00
  %3433 = fmul fast float %3424, 7.000000e+00
  %3434 = fmul fast float %3431, %3430
  %3435 = fmul fast float %3432, %3430
  %3436 = fmul fast float %3433, %3430
  %3437 = fadd fast float %3434, %3422
  %3438 = fadd fast float %3435, %3423
  %3439 = fadd fast float %3436, %3424
  %3440 = call float @dx.op.unary.f32(i32 7, float %3437)  ; Saturate(value)
  %3441 = call float @dx.op.unary.f32(i32 7, float %3438)  ; Saturate(value)
  %3442 = call float @dx.op.unary.f32(i32 7, float %3439)  ; Saturate(value)
  %3443 = fsub fast float 1.000000e+00, %3429
  %3444 = fmul fast float %3429, %1393
  %3445 = fadd fast float %3443, %3444
  %3446 = fmul fast float %3445, %3212
  %3447 = select i1 %3034, float %2936, float %1297
  %3448 = fcmp fast une float %1305, 0.000000e+00
  br i1 %3448, label %3449, label %3542

; <label>:3449                                    ; preds = %3420
  %3450 = call float @dx.op.binary.f32(i32 35, float %3180, float %3181)  ; FMax(a,b)
  %3451 = call float @dx.op.binary.f32(i32 35, float %3450, float %3182)  ; FMax(a,b)
  %3452 = call float @dx.op.binary.f32(i32 35, float %3041, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3453 = fmul fast float %3042, %3452
  %3454 = fdiv fast float %3451, %3453
  %3455 = fcmp fast olt float %1218, 1.000000e+00
  br i1 %3455, label %3456, label %3461

; <label>:3456                                    ; preds = %3449
  %3457 = call float @dx.op.binary.f32(i32 35, float %2558, float %2559)  ; FMax(a,b)
  %3458 = call float @dx.op.binary.f32(i32 35, float %3457, float %2560)  ; FMax(a,b)
  %3459 = fcmp fast olt float %3458, %1218
  %3460 = select i1 %3459, float 0.000000e+00, float 1.000000e+00
  br label %3461

; <label>:3461                                    ; preds = %3456, %3449
  %3462 = phi float [ %3460, %3456 ], [ %3454, %3449 ]
  %3463 = call float @dx.op.unary.f32(i32 7, float %3462)  ; Saturate(value)
  %3464 = fcmp fast une float %1307, 0.000000e+00
  br i1 %3464, label %3465, label %3478

; <label>:3465                                    ; preds = %3461
  %3466 = call float @dx.op.binary.f32(i32 35, float %3440, float %3441)  ; FMax(a,b)
  %3467 = call float @dx.op.binary.f32(i32 35, float %3466, float %3442)  ; FMax(a,b)
  %3468 = fsub fast float %1309, %1308
  %3469 = fsub fast float %3467, %1308
  %3470 = fdiv fast float %3469, %3468
  %3471 = call float @dx.op.unary.f32(i32 7, float %3470)  ; Saturate(value)
  %3472 = fmul fast float %3471, 2.000000e+00
  %3473 = fsub fast float 3.000000e+00, %3472
  %3474 = fmul fast float %3471, %3471
  %3475 = fmul fast float %3474, %3462
  %3476 = fmul fast float %3475, %3473
  %3477 = fmul fast float %3476, %3463
  br label %3478

; <label>:3478                                    ; preds = %3465, %3461
  %3479 = phi float [ %3476, %3465 ], [ %3462, %3461 ]
  %3480 = phi float [ %3477, %3465 ], [ %3463, %3461 ]
  %3481 = fcmp fast une float %1306, 0.000000e+00
  br i1 %3481, label %3489, label %3482

; <label>:3482                                    ; preds = %3478
  %3483 = fmul fast float %3480, %3440
  %3484 = fmul fast float %3480, %3441
  %3485 = fmul fast float %3480, %3442
  %3486 = fsub fast float %3440, %3483
  %3487 = fsub fast float %3441, %3484
  %3488 = fsub fast float %3442, %3485
  br label %3489

; <label>:3489                                    ; preds = %3482, %3478
  %3490 = phi float [ %3440, %3478 ], [ %3486, %3482 ]
  %3491 = phi float [ %3441, %3478 ], [ %3487, %3482 ]
  %3492 = phi float [ %3442, %3478 ], [ %3488, %3482 ]
  %3493 = fmul fast float %3440, %3041
  %3494 = fmul fast float %3493, %3479
  %3495 = fmul fast float %3494, %3042
  %3496 = fmul fast float %3441, %3041
  %3497 = fmul fast float %3496, %3479
  %3498 = fmul fast float %3497, %3042
  %3499 = fmul fast float %3442, %3041
  %3500 = fmul fast float %3499, %3479
  %3501 = fmul fast float %3500, %3042
  %3502 = fcmp fast une float %1312, 0.000000e+00
  %3503 = and i1 %3455, %3502
  br i1 %3503, label %3504, label %3542

; <label>:3504                                    ; preds = %3489
  %3505 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3506 = extractvalue %dx.types.CBufRet.f32 %3505, 0
  %3507 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3508 = extractvalue %dx.types.CBufRet.f32 %3507, 1
  %3509 = fmul fast float %3508, %3506
  %3510 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3511 = extractvalue %dx.types.CBufRet.i32 %3510, 1
  %3512 = icmp eq i32 %3511, 0
  br i1 %3512, label %3518, label %3513

; <label>:3513                                    ; preds = %3504
  %3514 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3515 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3514, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3516 = extractvalue %dx.types.ResRet.i32 %3515, 0
  %3517 = bitcast i32 %3516 to float
  br label %3518

; <label>:3518                                    ; preds = %3513, %3504
  %3519 = phi float [ %3517, %3513 ], [ 1.000000e+00, %3504 ]
  %3520 = fmul fast float %3509, %3519
  %3521 = extractvalue %dx.types.CBufRet.f32 %3507, 0
  %3522 = fmul fast float %3520, %3521
  %3523 = fdiv fast float %3495, %3522
  %3524 = fdiv fast float %3498, %3522
  %3525 = fdiv fast float %3501, %3522
  %3526 = call float @dx.op.binary.f32(i32 35, float %3523, float 0.000000e+00)  ; FMax(a,b)
  %3527 = call float @dx.op.binary.f32(i32 35, float %3524, float 0.000000e+00)  ; FMax(a,b)
  %3528 = call float @dx.op.binary.f32(i32 35, float %3525, float 0.000000e+00)  ; FMax(a,b)
  %3529 = call float @dx.op.unary.f32(i32 23, float %1313)  ; Log(value)
  %3530 = fmul fast float %3529, 3.000000e+00
  %3531 = call float @dx.op.unary.f32(i32 21, float %3530)  ; Exp(value)
  %3532 = fmul fast float %3531, %3531
  %3533 = fsub fast float %3526, %3495
  %3534 = fsub fast float %3527, %3498
  %3535 = fsub fast float %3528, %3501
  %3536 = fmul fast float %3532, %3533
  %3537 = fmul fast float %3532, %3534
  %3538 = fmul fast float %3532, %3535
  %3539 = fadd fast float %3536, %3495
  %3540 = fadd fast float %3537, %3498
  %3541 = fadd fast float %3538, %3501
  br label %3542

; <label>:3542                                    ; preds = %3518, %3489, %3420
  %3543 = phi float [ %3180, %3420 ], [ %3539, %3518 ], [ %3495, %3489 ]
  %3544 = phi float [ %3181, %3420 ], [ %3540, %3518 ], [ %3498, %3489 ]
  %3545 = phi float [ %3182, %3420 ], [ %3541, %3518 ], [ %3501, %3489 ]
  %3546 = phi float [ %3440, %3420 ], [ %3490, %3518 ], [ %3490, %3489 ]
  %3547 = phi float [ %3441, %3420 ], [ %3491, %3518 ], [ %3491, %3489 ]
  %3548 = phi float [ %3442, %3420 ], [ %3492, %3518 ], [ %3492, %3489 ]
  %3549 = fcmp fast une float %1287, 0.000000e+00
  br i1 %3549, label %3550, label %3747

; <label>:3550                                    ; preds = %3542
  %3551 = call float @dx.op.binary.f32(i32 35, float %1207, float %1208)  ; FMax(a,b)
  %3552 = call float @dx.op.binary.f32(i32 35, float %1206, float %3551)  ; FMax(a,b)
  %3553 = call float @dx.op.binary.f32(i32 36, float %1207, float %1208)  ; FMin(a,b)
  %3554 = call float @dx.op.binary.f32(i32 36, float %1206, float %3553)  ; FMin(a,b)
  %3555 = fsub fast float %3552, %3554
  %3556 = fdiv fast float 1.000000e+00, %3555
  %3557 = fcmp fast oeq float %3555, 0.000000e+00
  %3558 = select i1 %3557, float 0.000000e+00, float %3556
  %3559 = fcmp fast oeq float %1206, %3552
  br i1 %3559, label %3560, label %3563

; <label>:3560                                    ; preds = %3550
  %3561 = fsub fast float %1207, %1208
  %3562 = fmul fast float %3558, %3561
  br label %3573

; <label>:3563                                    ; preds = %3550
  %3564 = fcmp fast oeq float %1207, %3552
  br i1 %3564, label %3565, label %3569

; <label>:3565                                    ; preds = %3563
  %3566 = fsub fast float %1208, %1206
  %3567 = fmul fast float %3558, %3566
  %3568 = fadd fast float %3567, 2.000000e+00
  br label %3573

; <label>:3569                                    ; preds = %3563
  %3570 = fsub fast float %1206, %1207
  %3571 = fmul fast float %3558, %3570
  %3572 = fadd fast float %3571, 4.000000e+00
  br label %3573

; <label>:3573                                    ; preds = %3569, %3565, %3560
  %3574 = phi float [ %3562, %3560 ], [ %3568, %3565 ], [ %3572, %3569 ]
  %3575 = fmul fast float %3574, 0x3FC5555560000000
  %3576 = call float @dx.op.unary.f32(i32 22, float %3575)  ; Frc(value)
  %3577 = call float @dx.op.binary.f32(i32 35, float %3547, float %3548)  ; FMax(a,b)
  %3578 = call float @dx.op.binary.f32(i32 35, float %3546, float %3577)  ; FMax(a,b)
  %3579 = call float @dx.op.binary.f32(i32 36, float %3547, float %3548)  ; FMin(a,b)
  %3580 = call float @dx.op.binary.f32(i32 36, float %3546, float %3579)  ; FMin(a,b)
  %3581 = fsub fast float %3578, %3580
  %3582 = fdiv fast float 1.000000e+00, %3581
  %3583 = fcmp fast oeq float %3581, 0.000000e+00
  %3584 = select i1 %3583, float 0.000000e+00, float %3582
  %3585 = fcmp fast oeq float %3546, %3578
  br i1 %3585, label %3586, label %3589

; <label>:3586                                    ; preds = %3573
  %3587 = fsub fast float %3547, %3548
  %3588 = fmul fast float %3584, %3587
  br label %3599

; <label>:3589                                    ; preds = %3573
  %3590 = fcmp fast oeq float %3547, %3578
  br i1 %3590, label %3591, label %3595

; <label>:3591                                    ; preds = %3589
  %3592 = fsub fast float %3548, %3546
  %3593 = fmul fast float %3584, %3592
  %3594 = fadd fast float %3593, 2.000000e+00
  br label %3599

; <label>:3595                                    ; preds = %3589
  %3596 = fsub fast float %3546, %3547
  %3597 = fmul fast float %3584, %3596
  %3598 = fadd fast float %3597, 4.000000e+00
  br label %3599

; <label>:3599                                    ; preds = %3595, %3591, %3586
  %3600 = phi float [ %3588, %3586 ], [ %3594, %3591 ], [ %3598, %3595 ]
  %3601 = fmul fast float %3600, 0x3FC5555560000000
  %3602 = call float @dx.op.unary.f32(i32 22, float %3601)  ; Frc(value)
  %3603 = fcmp fast ogt float %3576, 5.000000e-01
  %3604 = fsub fast float 1.000000e+00, %3576
  %3605 = select i1 %3603, float %3604, float %3576
  %3606 = fcmp fast ogt float %3602, 5.000000e-01
  %3607 = fsub fast float 1.000000e+00, %3602
  %3608 = select i1 %3606, float %3607, float %3602
  %3609 = fsub fast float %3605, %3608
  %3610 = call float @dx.op.unary.f32(i32 6, float %3609)  ; FAbs(value)
  %3611 = call float @dx.op.binary.f32(i32 35, float %3610, float %1303)  ; FMax(a,b)
  %3612 = fsub fast float %3611, %3610
  %3613 = fmul fast float %3612, %1294
  %3614 = fadd fast float %1289, 1.000000e+00
  %3615 = fsub fast float 1.000000e+00, %1288
  %3616 = fmul fast float %3614, %3615
  %3617 = fsub fast float %3614, %3616
  %3618 = fsub fast float %3617, %3610
  %3619 = fsub fast float %3618, %3613
  %3620 = call float @dx.op.unary.f32(i32 7, float %3619)  ; Saturate(value)
  %3621 = fdiv fast float %3620, %1289
  %3622 = call float @dx.op.unary.f32(i32 7, float %3621)  ; Saturate(value)
  %3623 = fmul fast float %3622, 2.000000e+00
  %3624 = fsub fast float 3.000000e+00, %3623
  %3625 = fmul fast float %3622, %3622
  %3626 = fmul fast float %3625, %3624
  %3627 = fcmp fast une float %3578, 0.000000e+00
  %3628 = fdiv fast float %3581, %3578
  %3629 = select i1 %3627, float %3628, float 0.000000e+00
  br i1 %3585, label %3630, label %3633

; <label>:3630                                    ; preds = %3599
  %3631 = fsub fast float %3547, %3548
  %3632 = fmul fast float %3584, %3631
  br label %3643

; <label>:3633                                    ; preds = %3599
  %3634 = fcmp fast oeq float %3547, %3578
  br i1 %3634, label %3635, label %3639

; <label>:3635                                    ; preds = %3633
  %3636 = fsub fast float %3548, %3546
  %3637 = fmul fast float %3584, %3636
  %3638 = fadd fast float %3637, 2.000000e+00
  br label %3643

; <label>:3639                                    ; preds = %3633
  %3640 = fsub fast float %3546, %3547
  %3641 = fmul fast float %3584, %3640
  %3642 = fadd fast float %3641, 4.000000e+00
  br label %3643

; <label>:3643                                    ; preds = %3639, %3635, %3630
  %3644 = phi float [ %3632, %3630 ], [ %3638, %3635 ], [ %3642, %3639 ]
  %3645 = fmul fast float %3644, 0x3FC5555560000000
  %3646 = call float @dx.op.unary.f32(i32 22, float %3645)  ; Frc(value)
  %3647 = fadd fast float %3646, %1209
  %3648 = fadd fast float %3629, %1210
  %3649 = fadd fast float %3578, %1211
  %3650 = call float @dx.op.unary.f32(i32 22, float %3647)  ; Frc(value)
  %3651 = call float @dx.op.unary.f32(i32 7, float %3650)  ; Saturate(value)
  %3652 = call float @dx.op.unary.f32(i32 7, float %3648)  ; Saturate(value)
  %3653 = call float @dx.op.unary.f32(i32 7, float %3649)  ; Saturate(value)
  %3654 = fadd fast float %3651, 0x3FE5555560000000
  %3655 = fadd fast float %3651, 0x3FD5555560000000
  %3656 = call float @dx.op.unary.f32(i32 22, float %3651)  ; Frc(value)
  %3657 = call float @dx.op.unary.f32(i32 22, float %3654)  ; Frc(value)
  %3658 = call float @dx.op.unary.f32(i32 22, float %3655)  ; Frc(value)
  %3659 = fmul fast float %3656, 2.000000e+00
  %3660 = fmul fast float %3657, 2.000000e+00
  %3661 = fmul fast float %3658, 2.000000e+00
  %3662 = fadd fast float %3659, -1.000000e+00
  %3663 = fadd fast float %3660, -1.000000e+00
  %3664 = fadd fast float %3661, -1.000000e+00
  %3665 = call float @dx.op.unary.f32(i32 6, float %3662)  ; FAbs(value)
  %3666 = call float @dx.op.unary.f32(i32 6, float %3663)  ; FAbs(value)
  %3667 = call float @dx.op.unary.f32(i32 6, float %3664)  ; FAbs(value)
  %3668 = fmul fast float %3665, 3.000000e+00
  %3669 = fmul fast float %3666, 3.000000e+00
  %3670 = fmul fast float %3667, 3.000000e+00
  %3671 = fadd fast float %3668, -1.000000e+00
  %3672 = fadd fast float %3669, -1.000000e+00
  %3673 = fadd fast float %3670, -1.000000e+00
  %3674 = call float @dx.op.unary.f32(i32 7, float %3671)  ; Saturate(value)
  %3675 = call float @dx.op.unary.f32(i32 7, float %3672)  ; Saturate(value)
  %3676 = call float @dx.op.unary.f32(i32 7, float %3673)  ; Saturate(value)
  %3677 = fadd fast float %3674, -1.000000e+00
  %3678 = fadd fast float %3675, -1.000000e+00
  %3679 = fadd fast float %3676, -1.000000e+00
  %3680 = fmul fast float %3677, %3652
  %3681 = fmul fast float %3678, %3652
  %3682 = fmul fast float %3679, %3652
  %3683 = fadd fast float %3680, 1.000000e+00
  %3684 = fadd fast float %3681, 1.000000e+00
  %3685 = fadd fast float %3682, 1.000000e+00
  %3686 = fmul fast float %3683, %3653
  %3687 = fmul fast float %3684, %3653
  %3688 = fmul fast float %3685, %3653
  %3689 = fsub fast float %3686, %3546
  %3690 = fsub fast float %3687, %3547
  %3691 = fsub fast float %3688, %3548
  %3692 = fmul fast float %3689, %3626
  %3693 = fmul fast float %3690, %3626
  %3694 = fmul fast float %3691, %3626
  %3695 = fadd fast float %3692, %3546
  %3696 = fadd fast float %3693, %3547
  %3697 = fadd fast float %3694, %3548
  %3698 = call float @dx.op.dot3.f32(i32 55, float %254, float %255, float %256, float %3209, float %3210, float %3211)  ; Dot3(ax,ay,az,bx,by,bz)
  %3699 = call float @dx.op.unary.f32(i32 6, float %3698)  ; FAbs(value)
  %3700 = fmul fast float %3447, %1291
  %3701 = fmul fast float %3700, %3699
  %3702 = fadd fast float %1292, -5.000000e-01
  %3703 = fadd fast float %3702, %3701
  %3704 = fmul fast float %3703, 3.500000e+01
  %3705 = fmul fast float %3703, 0x4038D99980000000
  %3706 = fmul fast float %3703, 0x403E733340000000
  %3707 = call float @dx.op.unary.f32(i32 12, float %3705)  ; Cos(value)
  %3708 = call float @dx.op.unary.f32(i32 12, float %3706)  ; Cos(value)
  %3709 = call float @dx.op.unary.f32(i32 12, float %3704)  ; Cos(value)
  %3710 = fmul fast float %3707, -5.000000e-01
  %3711 = fmul fast float %3708, -5.000000e-01
  %3712 = fmul fast float %3709, -5.000000e-01
  %3713 = fadd fast float %3710, 5.000000e-01
  %3714 = fadd fast float %3711, 5.000000e-01
  %3715 = fadd fast float %3712, 5.000000e-01
  %3716 = fmul fast float %3710, %3701
  %3717 = fmul fast float %3711, %3701
  %3718 = fmul fast float %3712, %3701
  %3719 = fsub fast float %3713, %3716
  %3720 = fsub fast float %3714, %3717
  %3721 = fsub fast float %3715, %3718
  %3722 = fmul fast float %3447, %1293
  %3723 = fmul fast float %3695, 2.000000e+00
  %3724 = fmul fast float %3719, %3719
  %3725 = fmul fast float %3724, %3723
  %3726 = fmul fast float %3696, 2.000000e+00
  %3727 = fmul fast float %3720, %3720
  %3728 = fmul fast float %3727, %3726
  %3729 = fmul fast float %3697, 2.000000e+00
  %3730 = fmul fast float %3721, %3721
  %3731 = fmul fast float %3730, %3729
  %3732 = fsub fast float %3725, %3695
  %3733 = fsub fast float %3728, %3696
  %3734 = fsub fast float %3731, %3697
  %3735 = fmul fast float %3732, %3722
  %3736 = fmul fast float %3733, %3722
  %3737 = fmul fast float %3734, %3722
  %3738 = fadd fast float %3735, %3695
  %3739 = fadd fast float %3736, %3696
  %3740 = fadd fast float %3737, %3697
  %3741 = fmul fast float %3626, %1295
  %3742 = call float @dx.op.binary.f32(i32 35, float %3447, float %3741)  ; FMax(a,b)
  %3743 = fmul fast float %3446, %1290
  %3744 = fsub fast float %3743, %3446
  %3745 = fmul fast float %3626, %3744
  %3746 = fadd fast float %3745, %3446
  br label %3747

; <label>:3747                                    ; preds = %3643, %3542
  %3748 = phi float [ %3746, %3643 ], [ %3446, %3542 ]
  %3749 = phi float [ %3742, %3643 ], [ %3447, %3542 ]
  %3750 = phi float [ %3738, %3643 ], [ %3546, %3542 ]
  %3751 = phi float [ %3739, %3643 ], [ %3547, %3542 ]
  %3752 = phi float [ %3740, %3643 ], [ %3548, %3542 ]
  %3753 = select i1 %3034, float %2985, float %2744
  %3754 = fsub float 1.000000e+00, %3753
  %3755 = icmp ne i32 %1407, -1
  %3756 = and i32 %3421, 65535
  %3757 = icmp eq i32 %1407, %3756
  %3758 = and i1 %3755, %3757
  br i1 %3758, label %3759, label %3777

; <label>:3759                                    ; preds = %3747
  %3760 = call float @dx.op.dot2.f32(i32 54, float %1770, float %1771, float %1770, float %1771)  ; Dot2(ax,ay,bx,by)
  %3761 = call float @dx.op.dot2.f32(i32 54, float %1772, float %1773, float %1772, float %1773)  ; Dot2(ax,ay,bx,by)
  %3762 = call float @dx.op.unary.f32(i32 24, float %3760)  ; Sqrt(value)
  %3763 = call float @dx.op.unary.f32(i32 24, float %3761)  ; Sqrt(value)
  %3764 = call float @dx.op.binary.f32(i32 35, float %3762, float %3763)  ; FMax(a,b)
  %3765 = call float @dx.op.binary.f32(i32 36, float %3762, float %3763)  ; FMin(a,b)
  %3766 = fdiv fast float %3764, %3765
  %3767 = call float @dx.op.unary.f32(i32 28, float %3766)  ; Round_pi(value)
  %3768 = call float @dx.op.binary.f32(i32 36, float %3767, float 4.000000e+00)  ; FMin(a,b)
  %3769 = fmul fast float %3764, 8.192000e+03
  %3770 = fdiv fast float %3769, %3768
  %3771 = call float @dx.op.unary.f32(i32 23, float %3770)  ; Log(value)
  %3772 = fptoui float %3771 to i32
  %3773 = shl i32 %3772, 20
  %3774 = and i32 %3773, 15728640
  %3775 = and i32 %3421, -15728641
  %3776 = or i32 %3774, %3775
  br label %3777

; <label>:3777                                    ; preds = %3759, %3747
  %3778 = phi i32 [ %3776, %3759 ], [ %3421, %3747 ]
  %3779 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3780 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1446, %dx.types.Handle %3779, float %835, float %836, float undef, float undef, i32 0, i32 0, i32 undef, float %1770, float %1771, float undef, float %1772, float %1773, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3781 = extractvalue %dx.types.ResRet.f32 %3780, 0
  %3782 = extractvalue %dx.types.ResRet.f32 %3780, 1
  %3783 = extractvalue %dx.types.ResRet.f32 %3780, 2
  %3784 = icmp ne i32 %1408, -1
  %3785 = and i32 %3778, 65535
  %3786 = icmp eq i32 %1408, %3785
  %3787 = and i1 %3784, %3786
  br i1 %3787, label %3788, label %3806

; <label>:3788                                    ; preds = %3777
  %3789 = call float @dx.op.dot2.f32(i32 54, float %1770, float %1771, float %1770, float %1771)  ; Dot2(ax,ay,bx,by)
  %3790 = call float @dx.op.dot2.f32(i32 54, float %1772, float %1773, float %1772, float %1773)  ; Dot2(ax,ay,bx,by)
  %3791 = call float @dx.op.unary.f32(i32 24, float %3789)  ; Sqrt(value)
  %3792 = call float @dx.op.unary.f32(i32 24, float %3790)  ; Sqrt(value)
  %3793 = call float @dx.op.binary.f32(i32 35, float %3791, float %3792)  ; FMax(a,b)
  %3794 = call float @dx.op.binary.f32(i32 36, float %3791, float %3792)  ; FMin(a,b)
  %3795 = fdiv fast float %3793, %3794
  %3796 = call float @dx.op.unary.f32(i32 28, float %3795)  ; Round_pi(value)
  %3797 = call float @dx.op.binary.f32(i32 36, float %3796, float 4.000000e+00)  ; FMin(a,b)
  %3798 = fmul fast float %3793, 8.192000e+03
  %3799 = fdiv fast float %3798, %3797
  %3800 = call float @dx.op.unary.f32(i32 23, float %3799)  ; Log(value)
  %3801 = fptoui float %3800 to i32
  %3802 = shl i32 %3801, 20
  %3803 = and i32 %3802, 15728640
  %3804 = and i32 %3778, -15728641
  %3805 = or i32 %3803, %3804
  br label %3806

; <label>:3806                                    ; preds = %3788, %3777
  %3807 = phi i32 [ %3805, %3788 ], [ %3778, %3777 ]
  %3808 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1454, %dx.types.Handle %3779, float %835, float %836, float undef, float undef, i32 0, i32 0, i32 undef, float %1770, float %1771, float undef, float %1772, float %1773, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3809 = extractvalue %dx.types.ResRet.f32 %3808, 3
  %3810 = fcmp fast ult float %1286, 1.000000e+00
  br i1 %3810, label %4003, label %3811

; <label>:3811                                    ; preds = %3806
  %3812 = extractvalue %dx.types.ResRet.f32 %3808, 2
  %3813 = extractvalue %dx.types.ResRet.f32 %3808, 1
  %3814 = extractvalue %dx.types.ResRet.f32 %3808, 0
  %3815 = fmul fast float %3814, 2.000000e+00
  %3816 = fmul fast float %3813, 2.000000e+00
  %3817 = fmul fast float %3812, 2.000000e+00
  %3818 = fadd fast float %3815, -1.000000e+00
  %3819 = fadd fast float %3816, -1.000000e+00
  %3820 = fadd fast float %3817, -1.000000e+00
  %3821 = fmul fast float %1286, 1.600000e+01
  %3822 = fptoui float %3821 to i32
  %3823 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1655, i32 %3822, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3824 = extractvalue %dx.types.ResRet.i32 %3823, 0
  %3825 = extractvalue %dx.types.ResRet.i32 %3823, 1
  %3826 = zext i32 %3824 to i64
  %3827 = zext i32 %3825 to i64
  %3828 = shl nuw i64 %3827, 32
  %3829 = or i64 %3828, %3826
  br label %3830

; <label>:3830                                    ; preds = %3833, %3811
  %3831 = phi i64 [ %3829, %3811 ], [ %3839, %3833 ]
  %3832 = icmp eq i64 %3831, 0
  br i1 %3832, label %3993, label %3833

; <label>:3833                                    ; preds = %3830
  %3834 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3831)  ; FirstbitLo(value)
  %3835 = zext i32 %3834 to i64
  %3836 = and i64 %3835, 63
  %3837 = shl i64 1, %3836
  %3838 = xor i64 %3837, -1
  %3839 = and i64 %3831, %3838
  %3840 = mul i32 %3834, 5
  %3841 = uitofp i32 %3840 to float
  %3842 = fadd fast float %3841, %1286
  %3843 = fadd fast float %3842, 1.000000e+00
  %3844 = fadd fast float %3842, 2.000000e+00
  %3845 = fmul fast float %3844, 1.600000e+01
  %3846 = fptoui float %3845 to i32
  %3847 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1655, i32 %3846, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3848 = extractvalue %dx.types.ResRet.i32 %3847, 0
  %3849 = extractvalue %dx.types.ResRet.i32 %3847, 1
  %3850 = extractvalue %dx.types.ResRet.i32 %3847, 2
  %3851 = extractvalue %dx.types.ResRet.i32 %3847, 3
  %3852 = bitcast i32 %3848 to float
  %3853 = bitcast i32 %3849 to float
  %3854 = bitcast i32 %3850 to float
  %3855 = bitcast i32 %3851 to float
  %3856 = fadd fast float %3842, 3.000000e+00
  %3857 = fmul fast float %3856, 1.600000e+01
  %3858 = fptoui float %3857 to i32
  %3859 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1655, i32 %3858, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3860 = extractvalue %dx.types.ResRet.i32 %3859, 0
  %3861 = extractvalue %dx.types.ResRet.i32 %3859, 1
  %3862 = extractvalue %dx.types.ResRet.i32 %3859, 2
  %3863 = extractvalue %dx.types.ResRet.i32 %3859, 3
  %3864 = bitcast i32 %3860 to float
  %3865 = bitcast i32 %3861 to float
  %3866 = bitcast i32 %3862 to float
  %3867 = bitcast i32 %3863 to float
  %3868 = fadd fast float %3842, 4.000000e+00
  %3869 = fmul fast float %3868, 1.600000e+01
  %3870 = fptoui float %3869 to i32
  %3871 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1655, i32 %3870, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3872 = extractvalue %dx.types.ResRet.i32 %3871, 0
  %3873 = extractvalue %dx.types.ResRet.i32 %3871, 1
  %3874 = extractvalue %dx.types.ResRet.i32 %3871, 2
  %3875 = extractvalue %dx.types.ResRet.i32 %3871, 3
  %3876 = bitcast i32 %3872 to float
  %3877 = bitcast i32 %3873 to float
  %3878 = bitcast i32 %3874 to float
  %3879 = bitcast i32 %3875 to float
  %3880 = fmul fast float %3843, 1.600000e+01
  %3881 = fptoui float %3880 to i32
  %3882 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1655, i32 %3881, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3883 = extractvalue %dx.types.ResRet.i32 %3882, 1
  %3884 = extractvalue %dx.types.ResRet.i32 %3882, 2
  %3885 = bitcast i32 %3883 to float
  %3886 = bitcast i32 %3884 to float
  %3887 = fmul fast float %3852, %3781
  %3888 = call float @dx.op.tertiary.f32(i32 46, float %3782, float %3864, float %3887)  ; FMad(a,b,c)
  %3889 = call float @dx.op.tertiary.f32(i32 46, float %3783, float %3876, float %3888)  ; FMad(a,b,c)
  %3890 = fmul fast float %3853, %3781
  %3891 = call float @dx.op.tertiary.f32(i32 46, float %3782, float %3865, float %3890)  ; FMad(a,b,c)
  %3892 = call float @dx.op.tertiary.f32(i32 46, float %3783, float %3877, float %3891)  ; FMad(a,b,c)
  %3893 = fmul fast float %3854, %3781
  %3894 = call float @dx.op.tertiary.f32(i32 46, float %3782, float %3866, float %3893)  ; FMad(a,b,c)
  %3895 = call float @dx.op.tertiary.f32(i32 46, float %3783, float %3878, float %3894)  ; FMad(a,b,c)
  %3896 = fadd fast float %3855, 1.000000e+00
  %3897 = fadd fast float %3867, 1.000000e+00
  %3898 = fadd fast float %3879, 1.000000e+00
  %3899 = fadd fast float %3896, %3889
  %3900 = fadd fast float %3897, %3892
  %3901 = fadd fast float %3898, %3895
  %3902 = fmul fast float %3899, 5.000000e-01
  %3903 = fmul fast float %3900, 5.000000e-01
  %3904 = fmul fast float %3901, 5.000000e-01
  %3905 = call float @dx.op.unary.f32(i32 27, float %3902)  ; Round_ni(value)
  %3906 = call float @dx.op.unary.f32(i32 27, float %3903)  ; Round_ni(value)
  %3907 = call float @dx.op.unary.f32(i32 27, float %3904)  ; Round_ni(value)
  %3908 = fmul fast float %3905, %3905
  %3909 = fmul fast float %3906, %3906
  %3910 = fadd fast float %3909, %3908
  %3911 = fmul fast float %3907, %3907
  %3912 = fadd fast float %3910, %3911
  %3913 = call float @dx.op.unary.f32(i32 24, float %3912)  ; Sqrt(value)
  %3914 = fcmp fast oeq float %3913, 0.000000e+00
  br i1 %3914, label %3915, label %3830

; <label>:3915                                    ; preds = %3833
  %3916 = call float @dx.op.unary.f32(i32 84, float %3902)  ; DerivCoarseY(value)
  %3917 = call float @dx.op.unary.f32(i32 84, float %3904)  ; DerivCoarseY(value)
  %3918 = call float @dx.op.unary.f32(i32 83, float %3902)  ; DerivCoarseX(value)
  %3919 = call float @dx.op.unary.f32(i32 83, float %3904)  ; DerivCoarseX(value)
  %3920 = fmul fast float %1674, %3918
  %3921 = fmul fast float %1674, %3919
  %3922 = fmul fast float %1677, %3916
  %3923 = fmul fast float %1677, %3917
  %3924 = icmp ne i32 %1409, -1
  %3925 = and i32 %3807, 65535
  %3926 = icmp eq i32 %1409, %3925
  %3927 = and i1 %3924, %3926
  br i1 %3927, label %3928, label %3946

; <label>:3928                                    ; preds = %3915
  %3929 = call float @dx.op.dot2.f32(i32 54, float %3920, float %3921, float %3920, float %3921)  ; Dot2(ax,ay,bx,by)
  %3930 = call float @dx.op.dot2.f32(i32 54, float %3922, float %3923, float %3922, float %3923)  ; Dot2(ax,ay,bx,by)
  %3931 = call float @dx.op.unary.f32(i32 24, float %3929)  ; Sqrt(value)
  %3932 = call float @dx.op.unary.f32(i32 24, float %3930)  ; Sqrt(value)
  %3933 = call float @dx.op.binary.f32(i32 35, float %3931, float %3932)  ; FMax(a,b)
  %3934 = call float @dx.op.binary.f32(i32 36, float %3931, float %3932)  ; FMin(a,b)
  %3935 = fdiv fast float %3933, %3934
  %3936 = call float @dx.op.unary.f32(i32 28, float %3935)  ; Round_pi(value)
  %3937 = call float @dx.op.binary.f32(i32 36, float %3936, float 4.000000e+00)  ; FMin(a,b)
  %3938 = fmul fast float %3933, 8.192000e+03
  %3939 = fdiv fast float %3938, %3937
  %3940 = call float @dx.op.unary.f32(i32 23, float %3939)  ; Log(value)
  %3941 = fptoui float %3940 to i32
  %3942 = shl i32 %3941, 20
  %3943 = and i32 %3942, 15728640
  %3944 = and i32 %3807, -15728641
  %3945 = or i32 %3943, %3944
  br label %3946

; <label>:3946                                    ; preds = %3928, %3915
  %3947 = phi i32 [ %3945, %3928 ], [ %3807, %3915 ]
  %3948 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3949 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1463, %dx.types.Handle %3948, float %3902, float %3904, float %3885, float undef, i32 0, i32 0, i32 undef, float %3920, float %3921, float undef, float %3922, float %3923, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3950 = fadd fast float %3842, 5.000000e+00
  %3951 = fmul fast float %3950, 1.600000e+01
  %3952 = fptoui float %3951 to i32
  %3953 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1655, i32 %3952, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3954 = extractvalue %dx.types.ResRet.i32 %3953, 0
  %3955 = extractvalue %dx.types.ResRet.i32 %3953, 1
  %3956 = extractvalue %dx.types.ResRet.i32 %3953, 2
  %3957 = bitcast i32 %3954 to float
  %3958 = bitcast i32 %3955 to float
  %3959 = bitcast i32 %3956 to float
  %3960 = call float @dx.op.dot3.f32(i32 55, float %3957, float %3958, float %3959, float %3957, float %3958, float %3959)  ; Dot3(ax,ay,az,bx,by,bz)
  %3961 = call float @dx.op.unary.f32(i32 25, float %3960)  ; Rsqrt(value)
  %3962 = fmul fast float %3957, %3961
  %3963 = fmul fast float %3958, %3961
  %3964 = fmul fast float %3959, %3961
  %3965 = call float @dx.op.dot3.f32(i32 55, float %3962, float %3963, float %3964, float %3818, float %3819, float %3820)  ; Dot3(ax,ay,az,bx,by,bz)
  %3966 = fcmp fast olt float %3965, 0.000000e+00
  br i1 %3966, label %3967, label %3994

; <label>:3967                                    ; preds = %3946
  %3968 = extractvalue %dx.types.ResRet.f32 %3949, 3
  %3969 = extractvalue %dx.types.ResRet.f32 %3949, 2
  %3970 = extractvalue %dx.types.ResRet.f32 %3949, 1
  %3971 = extractvalue %dx.types.ResRet.f32 %3949, 0
  %3972 = fadd fast float %3965, 5.000000e-01
  %3973 = fmul fast float %3972, 0x4014000020000000
  %3974 = call float @dx.op.unary.f32(i32 7, float %3973)  ; Saturate(value)
  %3975 = fmul fast float %3974, 2.000000e+00
  %3976 = fsub fast float 3.000000e+00, %3975
  %3977 = fmul fast float %3974, %3974
  %3978 = fmul fast float %3977, %3976
  %3979 = fsub fast float 1.000000e+00, %3978
  %3980 = fmul fast float %3886, %3809
  %3981 = fmul fast float %3980, %3968
  %3982 = fmul fast float %3981, %3979
  %3983 = fsub fast float %3971, %3750
  %3984 = fsub fast float %3970, %3751
  %3985 = fsub fast float %3969, %3752
  %3986 = fmul fast float %3982, %3983
  %3987 = fmul fast float %3982, %3984
  %3988 = fmul fast float %3982, %3985
  %3989 = fadd fast float %3986, %3750
  %3990 = fadd fast float %3987, %3751
  %3991 = fadd fast float %3988, %3752
  %3992 = fsub fast float 1.000000e+00, %3982
  br label %3994

; <label>:3993                                    ; preds = %3830
  br label %3994

; <label>:3994                                    ; preds = %3993, %3967, %3946
  %3995 = phi i32 [ %3947, %3967 ], [ %3947, %3946 ], [ %3807, %3993 ]
  %3996 = phi float [ %3992, %3967 ], [ 1.000000e+00, %3946 ], [ 1.000000e+00, %3993 ]
  %3997 = phi float [ %3989, %3967 ], [ %3750, %3946 ], [ %3750, %3993 ]
  %3998 = phi float [ %3990, %3967 ], [ %3751, %3946 ], [ %3751, %3993 ]
  %3999 = phi float [ %3991, %3967 ], [ %3752, %3946 ], [ %3752, %3993 ]
  %4000 = fmul fast float %3996, %3543
  %4001 = fmul fast float %3996, %3544
  %4002 = fmul fast float %3996, %3545
  br label %4003

; <label>:4003                                    ; preds = %3994, %3806
  %4004 = phi i32 [ %3995, %3994 ], [ %3807, %3806 ]
  %4005 = phi float [ %3996, %3994 ], [ 1.000000e+00, %3806 ]
  %4006 = phi float [ %4000, %3994 ], [ %3543, %3806 ]
  %4007 = phi float [ %4001, %3994 ], [ %3544, %3806 ]
  %4008 = phi float [ %4002, %3994 ], [ %3545, %3806 ]
  %4009 = phi float [ %3997, %3994 ], [ %3750, %3806 ]
  %4010 = phi float [ %3998, %3994 ], [ %3751, %3806 ]
  %4011 = phi float [ %3999, %3994 ], [ %3752, %3806 ]
  %4012 = fmul fast float %1284, 4.800000e+01
  %4013 = fptosi float %4012 to i32
  %4014 = shl nsw i32 %4013, 2
  %4015 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4014, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4016 = extractvalue %dx.types.ResRet.i32 %4015, 0
  %4017 = extractvalue %dx.types.ResRet.i32 %4015, 1
  %4018 = extractvalue %dx.types.ResRet.i32 %4015, 3
  %4019 = bitcast i32 %4016 to float
  %4020 = bitcast i32 %4017 to float
  %4021 = bitcast i32 %4018 to float
  %4022 = fadd fast float %4012, 4.000000e+00
  %4023 = fptosi float %4022 to i32
  %4024 = shl nsw i32 %4023, 2
  %4025 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4024, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4026 = extractvalue %dx.types.ResRet.i32 %4025, 0
  %4027 = extractvalue %dx.types.ResRet.i32 %4025, 1
  %4028 = bitcast i32 %4026 to float
  %4029 = bitcast i32 %4027 to float
  %4030 = fadd fast float %4012, 8.000000e+00
  %4031 = fptosi float %4030 to i32
  %4032 = shl nsw i32 %4031, 2
  %4033 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4032, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4034 = extractvalue %dx.types.ResRet.i32 %4033, 0
  %4035 = extractvalue %dx.types.ResRet.i32 %4033, 1
  %4036 = extractvalue %dx.types.ResRet.i32 %4033, 2
  %4037 = extractvalue %dx.types.ResRet.i32 %4033, 3
  %4038 = bitcast i32 %4034 to float
  %4039 = bitcast i32 %4035 to float
  %4040 = bitcast i32 %4036 to float
  %4041 = bitcast i32 %4037 to float
  %4042 = fadd fast float %4012, 1.200000e+01
  %4043 = fptosi float %4042 to i32
  %4044 = shl nsw i32 %4043, 2
  %4045 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4044, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4046 = extractvalue %dx.types.ResRet.i32 %4045, 0
  %4047 = extractvalue %dx.types.ResRet.i32 %4045, 1
  %4048 = extractvalue %dx.types.ResRet.i32 %4045, 2
  %4049 = extractvalue %dx.types.ResRet.i32 %4045, 3
  %4050 = bitcast i32 %4046 to float
  %4051 = bitcast i32 %4047 to float
  %4052 = bitcast i32 %4048 to float
  %4053 = bitcast i32 %4049 to float
  %4054 = fadd fast float %4012, 1.600000e+01
  %4055 = fptosi float %4054 to i32
  %4056 = shl nsw i32 %4055, 2
  %4057 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4056, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4058 = extractvalue %dx.types.ResRet.i32 %4057, 0
  %4059 = extractvalue %dx.types.ResRet.i32 %4057, 1
  %4060 = bitcast i32 %4058 to float
  %4061 = bitcast i32 %4059 to float
  %4062 = fadd fast float %4012, 2.000000e+01
  %4063 = fptosi float %4062 to i32
  %4064 = shl nsw i32 %4063, 2
  %4065 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4064, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4066 = extractvalue %dx.types.ResRet.i32 %4065, 0
  %4067 = extractvalue %dx.types.ResRet.i32 %4065, 1
  %4068 = extractvalue %dx.types.ResRet.i32 %4065, 2
  %4069 = extractvalue %dx.types.ResRet.i32 %4065, 3
  %4070 = bitcast i32 %4066 to float
  %4071 = bitcast i32 %4067 to float
  %4072 = bitcast i32 %4068 to float
  %4073 = bitcast i32 %4069 to float
  %4074 = fadd fast float %4012, 2.400000e+01
  %4075 = fptosi float %4074 to i32
  %4076 = shl nsw i32 %4075, 2
  %4077 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4076, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4078 = extractvalue %dx.types.ResRet.i32 %4077, 0
  %4079 = extractvalue %dx.types.ResRet.i32 %4077, 1
  %4080 = extractvalue %dx.types.ResRet.i32 %4077, 2
  %4081 = bitcast i32 %4078 to float
  %4082 = bitcast i32 %4079 to float
  %4083 = bitcast i32 %4080 to float
  %4084 = fadd fast float %4012, 2.800000e+01
  %4085 = fptosi float %4084 to i32
  %4086 = shl nsw i32 %4085, 2
  %4087 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4086, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4088 = extractvalue %dx.types.ResRet.i32 %4087, 0
  %4089 = extractvalue %dx.types.ResRet.i32 %4087, 1
  %4090 = extractvalue %dx.types.ResRet.i32 %4087, 2
  %4091 = extractvalue %dx.types.ResRet.i32 %4087, 3
  %4092 = bitcast i32 %4088 to float
  %4093 = bitcast i32 %4089 to float
  %4094 = bitcast i32 %4090 to float
  %4095 = bitcast i32 %4091 to float
  %4096 = fadd fast float %4012, 3.200000e+01
  %4097 = fptosi float %4096 to i32
  %4098 = shl nsw i32 %4097, 2
  %4099 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4098, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4100 = extractvalue %dx.types.ResRet.i32 %4099, 0
  %4101 = bitcast i32 %4100 to float
  %4102 = fadd fast float %4012, 3.600000e+01
  %4103 = fptosi float %4102 to i32
  %4104 = shl nsw i32 %4103, 2
  %4105 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4104, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4106 = extractvalue %dx.types.ResRet.i32 %4105, 0
  %4107 = extractvalue %dx.types.ResRet.i32 %4105, 1
  %4108 = extractvalue %dx.types.ResRet.i32 %4105, 2
  %4109 = extractvalue %dx.types.ResRet.i32 %4105, 3
  %4110 = bitcast i32 %4106 to float
  %4111 = bitcast i32 %4107 to float
  %4112 = bitcast i32 %4108 to float
  %4113 = bitcast i32 %4109 to float
  %4114 = fadd fast float %4012, 4.000000e+01
  %4115 = fptosi float %4114 to i32
  %4116 = shl nsw i32 %4115, 2
  %4117 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4116, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4118 = extractvalue %dx.types.ResRet.i32 %4117, 0
  %4119 = bitcast i32 %4118 to float
  %4120 = fadd fast float %4012, 4.400000e+01
  %4121 = fptosi float %4120 to i32
  %4122 = shl nsw i32 %4121, 2
  %4123 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1653, i32 %4122, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4124 = extractvalue %dx.types.ResRet.i32 %4123, 0
  %4125 = extractvalue %dx.types.ResRet.i32 %4123, 1
  %4126 = extractvalue %dx.types.ResRet.i32 %4123, 2
  %4127 = extractvalue %dx.types.ResRet.i32 %4123, 3
  %4128 = bitcast i32 %4124 to float
  %4129 = bitcast i32 %4125 to float
  %4130 = bitcast i32 %4126 to float
  %4131 = bitcast i32 %4127 to float
  br i1 %2941, label %4145, label %4132

; <label>:4132                                    ; preds = %4003
  %4133 = fptoui float %2734 to i32
  %4134 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1659, i32 %4133, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4135 = extractvalue %dx.types.ResRet.i32 %4134, 0
  %4136 = lshr i32 %4135, 16
  %4137 = and i32 %4136, 255
  %4138 = uitofp i32 %4137 to float
  %4139 = fmul fast float %4138, 0x3F70101020000000
  %4140 = call float @dx.op.binary.f32(i32 35, float %1319, float %4139)  ; FMax(a,b)
  %4141 = lshr i32 %4135, 24
  %4142 = uitofp i32 %4141 to float
  %4143 = fmul fast float %4142, 0x3F70101020000000
  %4144 = call float @dx.op.binary.f32(i32 35, float %1321, float %4143)  ; FMax(a,b)
  br label %4145

; <label>:4145                                    ; preds = %4132, %4003
  %4146 = phi float [ %1321, %4003 ], [ %4144, %4132 ]
  %4147 = phi float [ %1319, %4003 ], [ %4140, %4132 ]
  %4148 = fcmp fast ogt float %1403, 0.000000e+00
  br i1 %4148, label %4149, label %4253

; <label>:4149                                    ; preds = %4145
  %4150 = call float @dx.op.binary.f32(i32 35, float %4010, float %4011)  ; FMax(a,b)
  %4151 = call float @dx.op.binary.f32(i32 35, float %4009, float %4150)  ; FMax(a,b)
  %4152 = call float @dx.op.binary.f32(i32 36, float %4010, float %4011)  ; FMin(a,b)
  %4153 = call float @dx.op.binary.f32(i32 36, float %4009, float %4152)  ; FMin(a,b)
  %4154 = fsub fast float %4151, %4153
  %4155 = fcmp fast une float %4151, 0.000000e+00
  %4156 = fdiv fast float %4154, %4151
  %4157 = select i1 %4155, float %4156, float 0.000000e+00
  %4158 = fdiv fast float 1.000000e+00, %4154
  %4159 = fcmp fast oeq float %4154, 0.000000e+00
  %4160 = select i1 %4159, float 0.000000e+00, float %4158
  %4161 = fcmp fast oeq float %4009, %4151
  br i1 %4161, label %4162, label %4165

; <label>:4162                                    ; preds = %4149
  %4163 = fsub fast float %4010, %4011
  %4164 = fmul fast float %4160, %4163
  br label %4175

; <label>:4165                                    ; preds = %4149
  %4166 = fcmp fast oeq float %4010, %4151
  br i1 %4166, label %4167, label %4171

; <label>:4167                                    ; preds = %4165
  %4168 = fsub fast float %4011, %4009
  %4169 = fmul fast float %4160, %4168
  %4170 = fadd fast float %4169, 2.000000e+00
  br label %4175

; <label>:4171                                    ; preds = %4165
  %4172 = fsub fast float %4009, %4010
  %4173 = fmul fast float %4160, %4172
  %4174 = fadd fast float %4173, 4.000000e+00
  br label %4175

; <label>:4175                                    ; preds = %4171, %4167, %4162
  %4176 = phi float [ %4164, %4162 ], [ %4170, %4167 ], [ %4174, %4171 ]
  %4177 = fmul fast float %4176, 0x3FC5555560000000
  %4178 = call float @dx.op.unary.f32(i32 22, float %4177)  ; Frc(value)
  %4179 = fmul fast float %4178, %1264
  %4180 = fmul fast float %4157, %1265
  %4181 = fmul fast float %4151, %1266
  %4182 = fadd fast float %4179, 0x3FE5555560000000
  %4183 = fadd fast float %4179, 0x3FD5555560000000
  %4184 = call float @dx.op.unary.f32(i32 22, float %4179)  ; Frc(value)
  %4185 = call float @dx.op.unary.f32(i32 22, float %4182)  ; Frc(value)
  %4186 = call float @dx.op.unary.f32(i32 22, float %4183)  ; Frc(value)
  %4187 = fmul fast float %4184, 2.000000e+00
  %4188 = fmul fast float %4185, 2.000000e+00
  %4189 = fmul fast float %4186, 2.000000e+00
  %4190 = fadd fast float %4187, -1.000000e+00
  %4191 = fadd fast float %4188, -1.000000e+00
  %4192 = fadd fast float %4189, -1.000000e+00
  %4193 = call float @dx.op.unary.f32(i32 6, float %4190)  ; FAbs(value)
  %4194 = call float @dx.op.unary.f32(i32 6, float %4191)  ; FAbs(value)
  %4195 = call float @dx.op.unary.f32(i32 6, float %4192)  ; FAbs(value)
  %4196 = fmul fast float %4193, 3.000000e+00
  %4197 = fmul fast float %4194, 3.000000e+00
  %4198 = fmul fast float %4195, 3.000000e+00
  %4199 = fadd fast float %4196, -1.000000e+00
  %4200 = fadd fast float %4197, -1.000000e+00
  %4201 = fadd fast float %4198, -1.000000e+00
  %4202 = call float @dx.op.unary.f32(i32 7, float %4199)  ; Saturate(value)
  %4203 = call float @dx.op.unary.f32(i32 7, float %4200)  ; Saturate(value)
  %4204 = call float @dx.op.unary.f32(i32 7, float %4201)  ; Saturate(value)
  %4205 = fadd fast float %4202, -1.000000e+00
  %4206 = fadd fast float %4203, -1.000000e+00
  %4207 = fadd fast float %4204, -1.000000e+00
  %4208 = fmul fast float %4205, %4180
  %4209 = fmul fast float %4206, %4180
  %4210 = fmul fast float %4207, %4180
  %4211 = fadd fast float %4208, 1.000000e+00
  %4212 = fadd fast float %4209, 1.000000e+00
  %4213 = fadd fast float %4210, 1.000000e+00
  %4214 = fmul fast float %4211, %4181
  %4215 = fmul fast float %4212, %4181
  %4216 = fmul fast float %4213, %4181
  %4217 = fmul fast float %3748, %1401
  %4218 = fsub fast float %4214, %4009
  %4219 = fsub fast float %4215, %4010
  %4220 = fsub fast float %4216, %4011
  %4221 = fmul fast float %4218, %1403
  %4222 = fmul fast float %4219, %1403
  %4223 = fmul fast float %4220, %1403
  %4224 = fadd fast float %4221, %4009
  %4225 = fadd fast float %4222, %4010
  %4226 = fadd fast float %4223, %4011
  %4227 = fsub fast float %4217, %3748
  %4228 = fmul fast float %4227, %1403
  %4229 = fadd fast float %4228, %3748
  %4230 = fsub fast float %3209, %880
  %4231 = fsub fast float %3210, %881
  %4232 = fsub fast float %3211, %882
  %4233 = fmul fast float %4230, %1402
  %4234 = fmul fast float %4231, %1402
  %4235 = fmul fast float %4232, %1402
  %4236 = fsub fast float %880, %3209
  %4237 = fadd fast float %4236, %4233
  %4238 = fsub fast float %881, %3210
  %4239 = fadd fast float %4238, %4234
  %4240 = fsub fast float %882, %3211
  %4241 = fadd fast float %4240, %4235
  %4242 = fmul fast float %4237, %1403
  %4243 = fmul fast float %4239, %1403
  %4244 = fmul fast float %4241, %1403
  %4245 = fadd fast float %4242, %3209
  %4246 = fadd fast float %4243, %3210
  %4247 = fadd fast float %4244, %3211
  %4248 = call float @dx.op.dot3.f32(i32 55, float %4245, float %4246, float %4247, float %4245, float %4246, float %4247)  ; Dot3(ax,ay,az,bx,by,bz)
  %4249 = call float @dx.op.unary.f32(i32 25, float %4248)  ; Rsqrt(value)
  %4250 = fmul fast float %4249, %4245
  %4251 = fmul fast float %4249, %4246
  %4252 = fmul fast float %4249, %4247
  br label %4253

; <label>:4253                                    ; preds = %4175, %4145
  %4254 = phi float [ %4250, %4175 ], [ %3209, %4145 ]
  %4255 = phi float [ %4251, %4175 ], [ %3210, %4145 ]
  %4256 = phi float [ %4252, %4175 ], [ %3211, %4145 ]
  %4257 = phi float [ %4224, %4175 ], [ %4009, %4145 ]
  %4258 = phi float [ %4225, %4175 ], [ %4010, %4145 ]
  %4259 = phi float [ %4226, %4175 ], [ %4011, %4145 ]
  %4260 = phi float [ %4229, %4175 ], [ %3748, %4145 ]
  %4261 = fmul fast float %4005, %3749
  %4262 = fsub fast float %3781, %1222
  %4263 = fsub fast float %3782, %1223
  %4264 = fsub fast float %3783, %1224
  %4265 = fmul fast float %4146, %1394
  %4266 = fmul fast float %4021, %4262
  %4267 = fmul fast float %4021, %4263
  %4268 = fmul fast float %4021, %4264
  %4269 = call float @dx.op.unary.f32(i32 7, float %4265)  ; Saturate(value)
  %4270 = fcmp fast ogt float %4269, 0.000000e+00
  br i1 %4270, label %4271, label %4294

; <label>:4271                                    ; preds = %4253
  %4272 = call float @dx.op.dot3.f32(i32 55, float %3209, float %3210, float %3211, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4273 = fmul fast float %4272, 0x3FC99999A0000000
  %4274 = fmul fast float %4272, 0x3FD3333340000000
  %4275 = fadd fast float %4273, 5.000000e-01
  %4276 = fadd fast float %4275, %4274
  %4277 = call float @dx.op.unary.f32(i32 7, float %4276)  ; Saturate(value)
  %4278 = fmul fast float %4277, %4277
  %4279 = fmul fast float %4278, %4269
  %4280 = fsub fast float 0x3FD9D9D9E0000000, %4257
  %4281 = fsub fast float 0x3FD4141420000000, %4258
  %4282 = fsub fast float 0x3FCD9D9DA0000000, %4259
  %4283 = fmul fast float %4279, %4280
  %4284 = fmul fast float %4279, %4281
  %4285 = fmul fast float %4279, %4282
  %4286 = fadd fast float %4283, %4257
  %4287 = fadd fast float %4284, %4258
  %4288 = fadd fast float %4285, %4259
  %4289 = fsub fast float 1.000000e+00, %4260
  %4290 = fmul fast float %4279, %4289
  %4291 = fadd fast float %4290, %4260
  %4292 = fmul fast float %4279, %4261
  %4293 = fsub fast float %4261, %4292
  br label %4294

; <label>:4294                                    ; preds = %4271, %4253
  %4295 = phi float [ %4293, %4271 ], [ %4261, %4253 ]
  %4296 = phi float [ %4291, %4271 ], [ %4260, %4253 ]
  %4297 = phi float [ %4286, %4271 ], [ %4257, %4253 ]
  %4298 = phi float [ %4287, %4271 ], [ %4258, %4253 ]
  %4299 = phi float [ %4288, %4271 ], [ %4259, %4253 ]
  %4300 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2718, i32 %2717, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4301 = extractvalue %dx.types.ResRet.f32 %4300, 3
  %4302 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2718, i32 %2717, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4303 = extractvalue %dx.types.ResRet.f32 %4302, 3
  %4304 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2718, i32 %2717, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4305 = extractvalue %dx.types.ResRet.f32 %4304, 3
  %4306 = fcmp fast ogt float %4101, 0.000000e+00
  %4307 = fcmp fast ogt float %4119, 0.000000e+00
  %4308 = or i1 %4306, %4307
  %4309 = fcmp fast ogt float %4129, 0.000000e+00
  %4310 = or i1 %4308, %4309
  br i1 %4310, label %4311, label %4455

; <label>:4311                                    ; preds = %4294
  %4312 = fadd fast float %4268, %1221
  %4313 = fadd fast float %4267, %1220
  %4314 = fadd fast float %4266, %1219
  %4315 = call float @dx.op.dot3.f32(i32 55, float %4092, float %4093, float %4094, float %4314, float %4313, float %4312)  ; Dot3(ax,ay,az,bx,by,bz)
  %4316 = fsub fast float %4315, %4095
  %4317 = fdiv fast float %4316, %4128
  %4318 = call float @dx.op.unary.f32(i32 7, float %4317)  ; Saturate(value)
  %4319 = fmul fast float %4318, 2.000000e+00
  %4320 = fsub fast float 3.000000e+00, %4319
  %4321 = fmul fast float %4318, %4318
  %4322 = fmul fast float %4321, %4320
  %4323 = fsub fast float 1.000000e+00, %4322
  %4324 = fmul fast float %4323, %4101
  %4325 = fcmp fast olt float %4019, 1.000000e+00
  %4326 = fcmp fast ogt float %4083, 0.000000e+00
  %4327 = or i1 %4325, %4326
  br i1 %4327, label %4328, label %4399

; <label>:4328                                    ; preds = %4311
  %4329 = fmul fast float %1285, %785
  %4330 = fmul fast float %1285, %786
  %4331 = call float @dx.op.unary.f32(i32 84, float %4329)  ; DerivCoarseY(value)
  %4332 = call float @dx.op.unary.f32(i32 84, float %4330)  ; DerivCoarseY(value)
  %4333 = call float @dx.op.unary.f32(i32 83, float %4329)  ; DerivCoarseX(value)
  %4334 = call float @dx.op.unary.f32(i32 83, float %4330)  ; DerivCoarseX(value)
  %4335 = fmul fast float %1674, %4333
  %4336 = fmul fast float %1674, %4334
  %4337 = fmul fast float %1677, %4331
  %4338 = fmul fast float %1677, %4332
  %4339 = icmp ne i32 %1410, -1
  %4340 = and i32 %4004, 65535
  %4341 = icmp eq i32 %1410, %4340
  %4342 = and i1 %4339, %4341
  br i1 %4342, label %4343, label %4361

; <label>:4343                                    ; preds = %4328
  %4344 = call float @dx.op.dot2.f32(i32 54, float %4335, float %4336, float %4335, float %4336)  ; Dot2(ax,ay,bx,by)
  %4345 = call float @dx.op.dot2.f32(i32 54, float %4337, float %4338, float %4337, float %4338)  ; Dot2(ax,ay,bx,by)
  %4346 = call float @dx.op.unary.f32(i32 24, float %4344)  ; Sqrt(value)
  %4347 = call float @dx.op.unary.f32(i32 24, float %4345)  ; Sqrt(value)
  %4348 = call float @dx.op.binary.f32(i32 35, float %4346, float %4347)  ; FMax(a,b)
  %4349 = call float @dx.op.binary.f32(i32 36, float %4346, float %4347)  ; FMin(a,b)
  %4350 = fdiv fast float %4348, %4349
  %4351 = call float @dx.op.unary.f32(i32 28, float %4350)  ; Round_pi(value)
  %4352 = call float @dx.op.binary.f32(i32 36, float %4351, float 4.000000e+00)  ; FMin(a,b)
  %4353 = fmul fast float %4348, 8.192000e+03
  %4354 = fdiv fast float %4353, %4352
  %4355 = call float @dx.op.unary.f32(i32 23, float %4354)  ; Log(value)
  %4356 = fptoui float %4355 to i32
  %4357 = shl i32 %4356, 20
  %4358 = and i32 %4357, 15728640
  %4359 = and i32 %4004, -15728641
  %4360 = or i32 %4358, %4359
  br label %4361

; <label>:4361                                    ; preds = %4343, %4328
  %4362 = phi i32 [ %4360, %4343 ], [ %4004, %4328 ]
  %4363 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1473, %dx.types.Handle %1704, float %4329, float %4330, float undef, float undef, i32 0, i32 0, i32 undef, float %4335, float %4336, float undef, float %4337, float %4338, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4364 = extractvalue %dx.types.ResRet.f32 %4363, 2
  %4365 = extractvalue %dx.types.ResRet.f32 %4363, 3
  br i1 %4326, label %4366, label %4380

; <label>:4366                                    ; preds = %4361
  %4367 = fmul fast float %4364, %4364
  %4368 = fmul fast float %4367, %4070
  %4369 = fmul fast float %4367, %4071
  %4370 = fmul fast float %4367, %4072
  %4371 = fsub fast float %4368, %4070
  %4372 = fsub fast float %4369, %4071
  %4373 = fsub fast float %4370, %4072
  %4374 = fmul fast float %4371, %4083
  %4375 = fmul fast float %4372, %4083
  %4376 = fmul fast float %4373, %4083
  %4377 = fadd fast float %4374, %4070
  %4378 = fadd fast float %4375, %4071
  %4379 = fadd fast float %4376, %4072
  br label %4380

; <label>:4380                                    ; preds = %4366, %4361
  %4381 = phi float [ %4377, %4366 ], [ %4070, %4361 ]
  %4382 = phi float [ %4378, %4366 ], [ %4071, %4361 ]
  %4383 = phi float [ %4379, %4366 ], [ %4072, %4361 ]
  br i1 %4325, label %4384, label %4399

; <label>:4384                                    ; preds = %4380
  %4385 = fmul fast float %4019, %1283
  %4386 = fsub fast float 1.000000e+00, %4020
  %4387 = fsub fast float 2.000000e+00, %4020
  %4388 = fsub fast float 1.000000e+00, %4385
  %4389 = fmul fast float %4388, %4387
  %4390 = fsub fast float %4386, %4389
  %4391 = fadd fast float %4390, %4365
  %4392 = call float @dx.op.unary.f32(i32 7, float %4391)  ; Saturate(value)
  %4393 = fdiv fast float %4392, %4386
  %4394 = call float @dx.op.unary.f32(i32 7, float %4393)  ; Saturate(value)
  %4395 = fmul fast float %4394, 2.000000e+00
  %4396 = fsub fast float 3.000000e+00, %4395
  %4397 = fmul fast float %4394, %4394
  %4398 = fmul fast float %4397, %4396
  br label %4399

; <label>:4399                                    ; preds = %4384, %4380, %4311
  %4400 = phi i32 [ %4362, %4384 ], [ %4362, %4380 ], [ %4004, %4311 ]
  %4401 = phi float [ %4381, %4384 ], [ %4381, %4380 ], [ %4070, %4311 ]
  %4402 = phi float [ %4382, %4384 ], [ %4382, %4380 ], [ %4071, %4311 ]
  %4403 = phi float [ %4383, %4384 ], [ %4383, %4380 ], [ %4072, %4311 ]
  %4404 = phi float [ %4398, %4384 ], [ 1.000000e+00, %4380 ], [ 1.000000e+00, %4311 ]
  %4405 = fadd fast float %1219, %577
  %4406 = fsub fast float %4405, %4301
  %4407 = fadd fast float %1220, %578
  %4408 = fsub fast float %4407, %4303
  %4409 = fadd fast float %1221, %579
  %4410 = fsub fast float %4409, %4305
  %4411 = call float @dx.op.dot3.f32(i32 55, float %4406, float %4408, float %4410, float %4110, float %4111, float %4112)  ; Dot3(ax,ay,az,bx,by,bz)
  %4412 = fsub fast float %4411, %4113
  %4413 = fdiv fast float %4412, %4128
  %4414 = call float @dx.op.unary.f32(i32 7, float %4413)  ; Saturate(value)
  %4415 = fmul fast float %4414, 2.000000e+00
  %4416 = fsub fast float 3.000000e+00, %4415
  %4417 = fmul fast float %4414, %4414
  %4418 = fmul fast float %4417, %4416
  %4419 = fsub fast float 1.000000e+00, %4418
  %4420 = fmul fast float %4419, %4119
  %4421 = call float @dx.op.binary.f32(i32 35, float %4324, float %4420)  ; FMax(a,b)
  %4422 = call float @dx.op.binary.f32(i32 35, float %4421, float %4129)  ; FMax(a,b)
  %4423 = call float @dx.op.dot3.f32(i32 55, float %3209, float %3210, float %3211, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4424 = fmul fast float %4423, 5.000000e-01
  %4425 = fadd fast float %4424, 5.000000e-01
  %4426 = call float @dx.op.unary.f32(i32 7, float %4425)  ; Saturate(value)
  %4427 = fmul fast float %4130, %3753
  %4428 = fsub fast float 1.000000e+00, %4427
  %4429 = fmul fast float %4426, %4428
  %4430 = fadd fast float %4429, -1.000000e+00
  %4431 = fmul fast float %4430, %4131
  %4432 = fadd fast float %4431, 1.000000e+00
  %4433 = fmul fast float %4422, %4073
  %4434 = fmul fast float %4433, %4432
  %4435 = fcmp fast oeq float %4019, 1.000000e+00
  %4436 = fmul fast float %4434, %1283
  %4437 = select i1 %4435, float %4436, float %4434
  %4438 = fmul fast float %4437, %4404
  %4439 = fsub fast float %4401, %4297
  %4440 = fsub fast float %4402, %4298
  %4441 = fsub fast float %4403, %4299
  %4442 = fmul fast float %4438, %4439
  %4443 = fmul fast float %4438, %4440
  %4444 = fmul fast float %4438, %4441
  %4445 = fadd fast float %4442, %4297
  %4446 = fadd fast float %4443, %4298
  %4447 = fadd fast float %4444, %4299
  %4448 = fsub fast float %4081, %4296
  %4449 = fmul fast float %4438, %4448
  %4450 = fadd fast float %4449, %4296
  %4451 = fsub fast float %4082, %4295
  %4452 = fmul fast float %4438, %4451
  %4453 = fadd fast float %4452, %4295
  %4454 = fsub fast float 1.000000e+00, %4438
  br label %4455

; <label>:4455                                    ; preds = %4399, %4294
  %4456 = phi i32 [ %4400, %4399 ], [ %4004, %4294 ]
  %4457 = phi float [ %4453, %4399 ], [ %4295, %4294 ]
  %4458 = phi float [ %4450, %4399 ], [ %4296, %4294 ]
  %4459 = phi float [ %4445, %4399 ], [ %4297, %4294 ]
  %4460 = phi float [ %4446, %4399 ], [ %4298, %4294 ]
  %4461 = phi float [ %4447, %4399 ], [ %4299, %4294 ]
  %4462 = phi float [ %4454, %4399 ], [ 1.000000e+00, %4294 ]
  %4463 = fmul fast float %4462, %4006
  %4464 = fmul fast float %4462, %4007
  %4465 = fmul fast float %4462, %4008
  %4466 = fcmp fast ogt float %1284, 0.000000e+00
  %4467 = select i1 %4466, float %4061, float %1325
  %4468 = fcmp fast ogt float %1404, 0.000000e+00
  br i1 %4468, label %4469, label %4560

; <label>:4469                                    ; preds = %4455
  %4470 = fmul fast float %577, 0x3FB99999A0000000
  %4471 = fmul fast float %578, 0x3FB99999A0000000
  %4472 = fmul fast float %579, 0x3FB99999A0000000
  %4473 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1643, %dx.types.Handle %3779, float %4470, float %4471, float %4472, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4474 = extractvalue %dx.types.ResRet.f32 %4473, 0
  %4475 = extractvalue %dx.types.ResRet.f32 %4473, 1
  %4476 = extractvalue %dx.types.ResRet.f32 %4473, 2
  %4477 = extractvalue %dx.types.ResRet.f32 %4473, 3
  %4478 = fadd fast float %4474, -5.000000e-01
  %4479 = fadd fast float %4475, -5.000000e-01
  %4480 = fadd fast float %4476, -5.000000e-01
  %4481 = fadd fast float %4477, -5.000000e-01
  %4482 = fmul fast float %4478, 2.000000e+00
  %4483 = fmul fast float %4479, 2.000000e+00
  %4484 = fmul fast float %4480, 2.000000e+00
  %4485 = fmul fast float %4481, 2.000000e+00
  %4486 = fmul fast float %4254, 5.000000e-01
  %4487 = fmul fast float %4255, 5.000000e-01
  %4488 = fmul fast float %4256, 5.000000e-01
  %4489 = fsub fast float %577, %1267
  %4490 = fadd fast float %4489, %4486
  %4491 = fadd fast float %4490, %4482
  %4492 = fsub fast float %578, %1268
  %4493 = fadd fast float %4492, %4487
  %4494 = fadd fast float %4493, %4483
  %4495 = fsub fast float %579, %1269
  %4496 = fadd fast float %4495, %4488
  %4497 = fadd fast float %4496, %4484
  %4498 = fsub fast float %4485, %1270
  %4499 = fmul fast float %4491, %4491
  %4500 = fmul fast float %4494, %4494
  %4501 = fmul fast float %4497, %4497
  %4502 = fmul fast float %4498, %4498
  %4503 = fadd fast float %4500, %4502
  %4504 = fadd fast float %4503, %4499
  %4505 = fadd fast float %4504, %4501
  %4506 = call float @dx.op.unary.f32(i32 24, float %4505)  ; Sqrt(value)
  %4507 = fmul fast float %4506, 5.000000e-01
  %4508 = fmul fast float %3097, 0x3F2A36E2E0000000
  %4509 = fsub fast float %4507, %4508
  %4510 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1633, %dx.types.Handle %3779, float %4509, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4511 = extractvalue %dx.types.ResRet.f32 %4510, 0
  %4512 = extractvalue %dx.types.ResRet.f32 %4510, 1
  %4513 = extractvalue %dx.types.ResRet.f32 %4510, 2
  %4514 = fsub fast float 1.000000e+00, %3040
  %4515 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4516 = extractvalue %dx.types.CBufRet.f32 %4515, 3
  %4517 = fmul fast float %1203, 2.000000e+00
  %4518 = fmul fast float %4517, %1404
  %4519 = fmul fast float %4518, %4514
  %4520 = fmul fast float %4519, %4511
  %4521 = fmul fast float %1204, 2.000000e+00
  %4522 = fmul fast float %4521, %1404
  %4523 = fmul fast float %4522, %4514
  %4524 = fmul fast float %4523, %4512
  %4525 = fmul fast float %1205, 2.000000e+00
  %4526 = fmul fast float %4525, %1404
  %4527 = fmul fast float %4526, %4514
  %4528 = fmul fast float %4527, %4513
  %4529 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4530 = extractvalue %dx.types.CBufRet.f32 %4529, 0
  %4531 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4532 = extractvalue %dx.types.CBufRet.f32 %4531, 1
  %4533 = fmul fast float %4532, %4530
  %4534 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4535 = extractvalue %dx.types.CBufRet.i32 %4534, 1
  %4536 = icmp eq i32 %4535, 0
  br i1 %4536, label %4542, label %4537

; <label>:4537                                    ; preds = %4469
  %4538 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %4539 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %4538, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4540 = extractvalue %dx.types.ResRet.i32 %4539, 0
  %4541 = bitcast i32 %4540 to float
  br label %4542

; <label>:4542                                    ; preds = %4537, %4469
  %4543 = phi float [ %4541, %4537 ], [ 1.000000e+00, %4469 ]
  %4544 = fmul fast float %4533, %4543
  %4545 = extractvalue %dx.types.CBufRet.f32 %4531, 0
  %4546 = fmul fast float %4544, %4545
  %4547 = fdiv fast float %4520, %4546
  %4548 = fdiv fast float %4524, %4546
  %4549 = fdiv fast float %4528, %4546
  %4550 = call float @dx.op.binary.f32(i32 35, float %4547, float 0.000000e+00)  ; FMax(a,b)
  %4551 = call float @dx.op.binary.f32(i32 35, float %4548, float 0.000000e+00)  ; FMax(a,b)
  %4552 = call float @dx.op.binary.f32(i32 35, float %4549, float 0.000000e+00)  ; FMax(a,b)
  %4553 = fadd fast float %4516, 1.000000e+00
  %4554 = fmul fast float %4550, %4553
  %4555 = fmul fast float %4551, %4553
  %4556 = fmul fast float %4552, %4553
  %4557 = fadd fast float %4554, %4463
  %4558 = fadd fast float %4555, %4464
  %4559 = fadd fast float %4556, %4465
  br label %4560

; <label>:4560                                    ; preds = %4542, %4455
  %4561 = phi float [ %4557, %4542 ], [ %4463, %4455 ]
  %4562 = phi float [ %4558, %4542 ], [ %4464, %4455 ]
  %4563 = phi float [ %4559, %4542 ], [ %4465, %4455 ]
  %4564 = call float @dx.op.dot3.f32(i32 55, float %4038, float %4039, float %4040, float %4266, float %4267, float %4268)  ; Dot3(ax,ay,az,bx,by,bz)
  %4565 = fadd fast float %4467, %4029
  %4566 = fcmp fast oeq float %4029, %4565
  %4567 = fadd fast float %4029, 0x3F1A36E2E0000000
  %4568 = select i1 %4566, float %4567, float %4565
  %4569 = fsub fast float %4568, %4029
  %4570 = fsub fast float %4564, %4029
  %4571 = fdiv fast float %4570, %4569
  %4572 = call float @dx.op.unary.f32(i32 7, float %4571)  ; Saturate(value)
  %4573 = fmul fast float %4572, 2.000000e+00
  %4574 = fsub fast float 3.000000e+00, %4573
  %4575 = fmul fast float %4572, %4572
  %4576 = fmul fast float %4575, %4574
  %4577 = fsub fast float 1.000000e+00, %4576
  %4578 = fmul fast float %4577, %4041
  %4579 = fadd fast float %1219, %577
  %4580 = fsub fast float %4579, %4301
  %4581 = fadd fast float %1220, %578
  %4582 = fsub fast float %4581, %4303
  %4583 = fadd fast float %1221, %579
  %4584 = fsub fast float %4583, %4305
  %4585 = call float @dx.op.dot3.f32(i32 55, float %4050, float %4051, float %4052, float %4580, float %4582, float %4584)  ; Dot3(ax,ay,az,bx,by,bz)
  %4586 = fadd fast float %4061, %4053
  %4587 = fcmp fast oeq float %4053, %4586
  %4588 = fadd fast float %4053, 0x3F1A36E2E0000000
  %4589 = select i1 %4587, float %4588, float %4586
  %4590 = fsub fast float %4589, %4053
  %4591 = fsub fast float %4585, %4053
  %4592 = fdiv fast float %4591, %4590
  %4593 = call float @dx.op.unary.f32(i32 7, float %4592)  ; Saturate(value)
  %4594 = fmul fast float %4593, 2.000000e+00
  %4595 = fsub fast float 3.000000e+00, %4594
  %4596 = fmul fast float %4593, %4593
  %4597 = fmul fast float %4596, %4595
  %4598 = fsub fast float 1.000000e+00, %4597
  %4599 = fmul fast float %4598, %4060
  %4600 = call float @dx.op.binary.f32(i32 35, float %4578, float %4599)  ; FMax(a,b)
  %4601 = fmul fast float %4561, 0x3F30624DE0000000
  %4602 = fmul fast float %4562, 0x3F30624DE0000000
  %4603 = fmul fast float %4563, 0x3F30624DE0000000
  %4604 = fcmp fast ogt float %4060, 0.000000e+00
  %4605 = select i1 %4604, float %4600, float %4578
  %4606 = fadd fast float %4601, %1261
  %4607 = fadd fast float %4602, %1262
  %4608 = fadd fast float %4603, %1263
  %4609 = fcmp fast ogt float %4028, 0.000000e+00
  %4610 = select i1 %4609, float %4605, float 0.000000e+00
  %4611 = fsub fast float -0.000000e+00, %254
  %4612 = fsub fast float -0.000000e+00, %255
  %4613 = fsub fast float -0.000000e+00, %256
  %4614 = call float @dx.op.dot3.f32(i32 55, float %4611, float %4612, float %4613, float %880, float %881, float %882)  ; Dot3(ax,ay,az,bx,by,bz)
  %4615 = call float @dx.op.unary.f32(i32 6, float %4614)  ; FAbs(value)
  %4616 = call float @dx.op.binary.f32(i32 35, float %4615, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4617 = fdiv fast float 1.000000e+00, %4616
  %4618 = fmul fast float %4617, %1331
  %4619 = fdiv fast float %4618, %1398
  %4620 = fptosi float %111 to i32
  %4621 = fptosi float %112 to i32
  %4622 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %4623 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4622, i32 0, i32 %4620, i32 %4621, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4624 = extractvalue %dx.types.ResRet.f32 %4623, 0
  %4625 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4626 = extractvalue %dx.types.CBufRet.f32 %4625, 2
  %4627 = extractvalue %dx.types.CBufRet.f32 %4625, 0
  %4628 = extractvalue %dx.types.CBufRet.f32 %4625, 1
  %4629 = fmul fast float %4628, %4624
  %4630 = fsub fast float %4627, %4629
  %4631 = fdiv fast float %4626, %4630
  %4632 = fmul fast float %4628, %193
  %4633 = fsub fast float %4627, %4632
  %4634 = fdiv fast float %4626, %4633
  %4635 = fsub fast float %4631, %4634
  %4636 = fdiv fast float 1.000000e+00, %4619
  %4637 = fmul fast float %4635, %4636
  %4638 = call float @dx.op.unary.f32(i32 7, float %4637)  ; Saturate(value)
  %4639 = fsub fast float %3209, %880
  %4640 = fsub fast float %3210, %881
  %4641 = fsub fast float %3211, %882
  %4642 = fmul fast float %1395, 1.080000e+03
  %4643 = call float @dx.op.dot3.f32(i32 55, float %254, float %255, float %256, float %3209, float %3210, float %3211)  ; Dot3(ax,ay,az,bx,by,bz)
  %4644 = fmul fast float %4643, %4643
  %4645 = fcmp fast oge float %4644, 0.000000e+00
  %4646 = call float @dx.op.unary.f32(i32 24, float %4644)  ; Sqrt(value)
  %4647 = fsub fast float %4646, %4643
  %4648 = fmul fast float %4647, %3209
  %4649 = fmul fast float %4647, %3210
  %4650 = fmul fast float %4647, %3211
  %4651 = fsub fast float %4611, %4648
  %4652 = fsub fast float %4612, %4649
  %4653 = fsub fast float %4613, %4650
  %4654 = select i1 %4645, float %4651, float 0.000000e+00
  %4655 = select i1 %4645, float %4652, float 0.000000e+00
  %4656 = select i1 %4645, float %4653, float 0.000000e+00
  %4657 = fmul fast float %4639, 1.000000e+01
  %4658 = fmul fast float %4640, 1.000000e+01
  %4659 = fmul fast float %4641, 1.000000e+01
  %4660 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4661 = extractvalue %dx.types.CBufRet.f32 %4660, 3
  %4662 = fmul fast float %4661, 1.080000e+03
  %4663 = fmul fast float %4642, %4638
  %4664 = fcmp fast ogt float %1399, 0.000000e+00
  %4665 = select i1 %4664, float %4657, float %4654
  %4666 = select i1 %4664, float %4658, float %4655
  %4667 = select i1 %4664, float %4659, float %4656
  %4668 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4669 = extractvalue %dx.types.CBufRet.f32 %4668, 0
  %4670 = fmul fast float %4633, %4669
  %4671 = fdiv fast float %4626, %4670
  %4672 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4673 = extractvalue %dx.types.CBufRet.f32 %4672, 0
  %4674 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4675 = extractvalue %dx.types.CBufRet.f32 %4674, 0
  %4676 = extractvalue %dx.types.CBufRet.f32 %4672, 1
  %4677 = extractvalue %dx.types.CBufRet.f32 %4674, 1
  %4678 = extractvalue %dx.types.CBufRet.f32 %4672, 2
  %4679 = extractvalue %dx.types.CBufRet.f32 %4674, 2
  %4680 = fmul fast float %4673, %4665
  %4681 = call float @dx.op.tertiary.f32(i32 46, float %4666, float %4676, float %4680)  ; FMad(a,b,c)
  %4682 = call float @dx.op.tertiary.f32(i32 46, float %4667, float %4678, float %4681)  ; FMad(a,b,c)
  %4683 = fmul fast float %4675, %4665
  %4684 = call float @dx.op.tertiary.f32(i32 46, float %4666, float %4677, float %4683)  ; FMad(a,b,c)
  %4685 = call float @dx.op.tertiary.f32(i32 46, float %4667, float %4679, float %4684)  ; FMad(a,b,c)
  %4686 = fmul fast float %4671, %4662
  %4687 = fdiv fast float %4663, %4686
  %4688 = fmul fast float %4687, %4682
  %4689 = fmul fast float %4687, %4685
  %4690 = fadd fast float %4688, %111
  %4691 = fsub fast float %112, %4689
  %4692 = fptosi float %4690 to i32
  %4693 = fptosi float %4691 to i32
  %4694 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4622, i32 0, i32 %4692, i32 %4693, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4695 = extractvalue %dx.types.ResRet.f32 %4694, 0
  %4696 = fmul fast float %4628, %4695
  %4697 = fsub fast float %4627, %4696
  %4698 = fdiv fast float %4626, %4697
  %4699 = fsub fast float %4634, %4698
  %4700 = extractvalue %dx.types.CBufRet.f32 %4660, 2
  %4701 = fmul fast float %4700, %4690
  %4702 = fmul fast float %4661, %4691
  %4703 = call float @dx.op.unary.f32(i32 27, float %4701)  ; Round_ni(value)
  %4704 = call float @dx.op.unary.f32(i32 27, float %4702)  ; Round_ni(value)
  %4705 = call float @dx.op.unary.f32(i32 6, float %4703)  ; FAbs(value)
  %4706 = call float @dx.op.unary.f32(i32 6, float %4704)  ; FAbs(value)
  %4707 = call float @dx.op.binary.f32(i32 35, float %4705, float %4706)  ; FMax(a,b)
  %4708 = call float @dx.op.binary.f32(i32 35, float %4699, float %4707)  ; FMax(a,b)
  %4709 = fcmp fast ogt float %4708, 0.000000e+00
  %4710 = select i1 %4709, float %111, float %4690
  %4711 = select i1 %4709, float %112, float %4691
  %4712 = fptosi float %4710 to i32
  %4713 = fptosi float %4711 to i32
  %4714 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4622, i32 0, i32 %4712, i32 %4713, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4715 = extractvalue %dx.types.ResRet.f32 %4714, 0
  %4716 = fmul fast float %4628, %4715
  %4717 = fsub fast float %4627, %4716
  %4718 = fdiv fast float %4626, %4717
  %4719 = fsub fast float %4718, %4634
  %4720 = fmul fast float %4719, %4636
  %4721 = call float @dx.op.unary.f32(i32 7, float %4720)  ; Saturate(value)
  %4722 = fmul fast float %4721, %4721
  %4723 = fmul fast float %4722, %4722
  %4724 = fcmp fast ogt float %1400, 0.000000e+00
  %4725 = fmul fast float %4700, %4710
  %4726 = fmul fast float %4661, %4711
  %4727 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4728 = extractvalue %dx.types.CBufRet.f32 %4727, 1
  br i1 %4724, label %4729, label %4739, !dx.controlflow.hints !90

; <label>:4729                                    ; preds = %4560
  %4730 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %4731 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4732 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %4730, %dx.types.Handle %4731, float %4725, float %4726, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4733 = extractvalue %dx.types.ResRet.f32 %4732, 0
  %4734 = extractvalue %dx.types.ResRet.f32 %4732, 1
  %4735 = extractvalue %dx.types.ResRet.f32 %4732, 2
  %4736 = fmul fast float %4728, %4733
  %4737 = fmul fast float %4728, %4734
  %4738 = fmul fast float %4728, %4735
  br label %5541

; <label>:4739                                    ; preds = %4560
  %4740 = fdiv fast float %1396, %4686
  %4741 = fmul fast float %4740, %4721
  %4742 = fptoui float %4710 to i32
  %4743 = fptoui float %4711 to i32
  %4744 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4622, i32 0, i32 %4742, i32 %4743, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4745 = extractvalue %dx.types.ResRet.f32 %4744, 0
  %4746 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4747 = extractvalue %dx.types.CBufRet.f32 %4746, 0
  %4748 = extractvalue %dx.types.CBufRet.f32 %4746, 1
  %4749 = extractvalue %dx.types.CBufRet.f32 %4746, 2
  %4750 = extractvalue %dx.types.CBufRet.f32 %4746, 3
  %4751 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4752 = extractvalue %dx.types.CBufRet.f32 %4751, 0
  %4753 = extractvalue %dx.types.CBufRet.f32 %4751, 1
  %4754 = extractvalue %dx.types.CBufRet.f32 %4751, 2
  %4755 = extractvalue %dx.types.CBufRet.f32 %4751, 3
  %4756 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4757 = extractvalue %dx.types.CBufRet.f32 %4756, 0
  %4758 = extractvalue %dx.types.CBufRet.f32 %4756, 1
  %4759 = extractvalue %dx.types.CBufRet.f32 %4756, 2
  %4760 = extractvalue %dx.types.CBufRet.f32 %4756, 3
  %4761 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4762 = extractvalue %dx.types.CBufRet.f32 %4761, 0
  %4763 = extractvalue %dx.types.CBufRet.f32 %4761, 1
  %4764 = extractvalue %dx.types.CBufRet.f32 %4761, 2
  %4765 = extractvalue %dx.types.CBufRet.f32 %4761, 3
  %4766 = uitofp i32 %4742 to float
  %4767 = uitofp i32 %4743 to float
  %4768 = fmul fast float %4766, 2.000000e+00
  %4769 = fmul fast float %4768, %4700
  %4770 = fmul fast float %4767, 2.000000e+00
  %4771 = fmul fast float %4770, %4661
  %4772 = fadd fast float %4769, -1.000000e+00
  %4773 = fsub fast float 1.000000e+00, %4771
  %4774 = fmul fast float %4772, %4747
  %4775 = call float @dx.op.tertiary.f32(i32 46, float %4773, float %4752, float %4774)  ; FMad(a,b,c)
  %4776 = call float @dx.op.tertiary.f32(i32 46, float %4745, float %4757, float %4775)  ; FMad(a,b,c)
  %4777 = fadd fast float %4776, %4762
  %4778 = fmul fast float %4772, %4748
  %4779 = call float @dx.op.tertiary.f32(i32 46, float %4773, float %4753, float %4778)  ; FMad(a,b,c)
  %4780 = call float @dx.op.tertiary.f32(i32 46, float %4745, float %4758, float %4779)  ; FMad(a,b,c)
  %4781 = fadd fast float %4780, %4763
  %4782 = fmul fast float %4772, %4749
  %4783 = call float @dx.op.tertiary.f32(i32 46, float %4773, float %4754, float %4782)  ; FMad(a,b,c)
  %4784 = call float @dx.op.tertiary.f32(i32 46, float %4745, float %4759, float %4783)  ; FMad(a,b,c)
  %4785 = fadd fast float %4784, %4764
  %4786 = fmul fast float %4772, %4750
  %4787 = call float @dx.op.tertiary.f32(i32 46, float %4773, float %4755, float %4786)  ; FMad(a,b,c)
  %4788 = call float @dx.op.tertiary.f32(i32 46, float %4745, float %4760, float %4787)  ; FMad(a,b,c)
  %4789 = fadd fast float %4788, %4765
  %4790 = fdiv fast float %4777, %4789
  %4791 = fdiv fast float %4781, %4789
  %4792 = fdiv fast float %4785, %4789
  %4793 = fsub fast float %577, %4790
  %4794 = fsub fast float %578, %4791
  %4795 = fsub fast float %579, %4792
  %4796 = fmul fast float %4793, %4793
  %4797 = fmul fast float %4794, %4794
  %4798 = fadd fast float %4797, %4796
  %4799 = fmul fast float %4795, %4795
  %4800 = fadd fast float %4798, %4799
  %4801 = call float @dx.op.unary.f32(i32 24, float %4800)  ; Sqrt(value)
  %4802 = fsub fast float 1.000000e+00, %1397
  %4803 = fmul fast float %4741, %4802
  %4804 = fmul fast float %4741, %1398
  %4805 = fmul fast float %4804, %4801
  %4806 = call float @dx.op.binary.f32(i32 35, float %4805, float 0.000000e+00)  ; FMax(a,b)
  %4807 = call float @dx.op.binary.f32(i32 36, float %4806, float %4741)  ; FMin(a,b)
  %4808 = fsub fast float %4741, %4807
  %4809 = fmul fast float %4803, %4808
  %4810 = fadd fast float %4809, %4807
  %4811 = fmul fast float %4810, 4.000000e+00
  %4812 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %10, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %4813 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4814 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %4812, %dx.types.Handle %4813, float %4725, float %4726, float undef, float undef, i32 0, i32 0, i32 undef, float %4811, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4815 = extractvalue %dx.types.ResRet.f32 %4814, 0
  %4816 = extractvalue %dx.types.ResRet.f32 %4814, 1
  %4817 = extractvalue %dx.types.ResRet.f32 %4814, 2
  %4818 = fmul fast float %4728, %4815
  %4819 = fmul fast float %4728, %4816
  %4820 = fmul fast float %4728, %4817
  %4821 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4822 = extractvalue %dx.types.CBufRet.i32 %4821, 3
  %4823 = and i32 %4822, 1
  %4824 = icmp eq i32 %4823, 0
  br i1 %4824, label %5306, label %4825

; <label>:4825                                    ; preds = %4739
  %4826 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4827 = extractvalue %dx.types.CBufRet.f32 %4826, 0
  %4828 = extractvalue %dx.types.CBufRet.f32 %4826, 1
  %4829 = extractvalue %dx.types.CBufRet.f32 %4826, 3
  %4830 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4831 = extractvalue %dx.types.CBufRet.f32 %4830, 0
  %4832 = extractvalue %dx.types.CBufRet.f32 %4830, 1
  %4833 = extractvalue %dx.types.CBufRet.f32 %4830, 3
  %4834 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4835 = extractvalue %dx.types.CBufRet.f32 %4834, 0
  %4836 = extractvalue %dx.types.CBufRet.f32 %4834, 1
  %4837 = extractvalue %dx.types.CBufRet.f32 %4834, 3
  %4838 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4839 = extractvalue %dx.types.CBufRet.f32 %4838, 0
  %4840 = extractvalue %dx.types.CBufRet.f32 %4838, 1
  %4841 = extractvalue %dx.types.CBufRet.f32 %4838, 3
  %4842 = fmul fast float %4827, %577
  %4843 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4831, float %4842)  ; FMad(a,b,c)
  %4844 = call float @dx.op.tertiary.f32(i32 46, float %579, float %4835, float %4843)  ; FMad(a,b,c)
  %4845 = fadd fast float %4844, %4839
  %4846 = fmul fast float %4828, %577
  %4847 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4832, float %4846)  ; FMad(a,b,c)
  %4848 = call float @dx.op.tertiary.f32(i32 46, float %579, float %4836, float %4847)  ; FMad(a,b,c)
  %4849 = fadd fast float %4848, %4840
  %4850 = fmul fast float %4829, %577
  %4851 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4833, float %4850)  ; FMad(a,b,c)
  %4852 = call float @dx.op.tertiary.f32(i32 46, float %579, float %4837, float %4851)  ; FMad(a,b,c)
  %4853 = fadd fast float %4852, %4841
  %4854 = fdiv fast float %4845, %4853
  %4855 = fdiv fast float %4849, %4853
  %4856 = fmul fast float %4854, 5.000000e-01
  %4857 = fmul fast float %4855, 5.000000e-01
  %4858 = fadd fast float %4856, 5.000000e-01
  %4859 = fsub fast float 5.000000e-01, %4857
  %4860 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4861 = extractvalue %dx.types.CBufRet.f32 %4860, 3
  %4862 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4863 = extractvalue %dx.types.CBufRet.f32 %4862, 3
  %4864 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4865 = extractvalue %dx.types.CBufRet.f32 %4864, 3
  %4866 = fsub fast float %577, %4861
  %4867 = fsub fast float %578, %4863
  %4868 = fsub fast float %579, %4865
  %4869 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4870 = extractvalue %dx.types.CBufRet.f32 %4869, 0
  %4871 = extractvalue %dx.types.CBufRet.f32 %4869, 1
  %4872 = extractvalue %dx.types.CBufRet.f32 %4869, 2
  %4873 = fmul fast float %4866, %4866
  %4874 = fmul fast float %4867, %4867
  %4875 = fadd fast float %4874, %4873
  %4876 = fmul fast float %4868, %4868
  %4877 = fadd fast float %4875, %4876
  %4878 = call float @dx.op.unary.f32(i32 24, float %4877)  ; Sqrt(value)
  %4879 = fsub fast float %4878, %4871
  %4880 = call float @dx.op.binary.f32(i32 35, float %4879, float 0.000000e+00)  ; FMax(a,b)
  %4881 = call float @dx.op.unary.f32(i32 23, float %4880)  ; Log(value)
  %4882 = fmul fast float %4881, %4872
  %4883 = fadd fast float %4882, %4870
  %4884 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4885 = extractvalue %dx.types.CBufRet.f32 %4884, 0
  %4886 = extractvalue %dx.types.CBufRet.f32 %4884, 1
  %4887 = fadd fast float %4858, %4885
  %4888 = fadd fast float %4859, %4886
  %4889 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %9, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %4890 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4891 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4889, %dx.types.Handle %4890, float %4887, float %4888, float %4883, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4892 = extractvalue %dx.types.ResRet.f32 %4891, 0
  %4893 = extractvalue %dx.types.ResRet.f32 %4891, 1
  %4894 = extractvalue %dx.types.ResRet.f32 %4891, 2
  %4895 = extractvalue %dx.types.ResRet.f32 %4891, 3
  %4896 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4897 = extractvalue %dx.types.CBufRet.i32 %4896, 0
  %4898 = and i32 %4897, 1
  %4899 = icmp eq i32 %4898, 0
  br i1 %4899, label %5306, label %4900

; <label>:4900                                    ; preds = %4825
  %4901 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4902 = extractvalue %dx.types.CBufRet.f32 %4901, 3
  %4903 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4904 = extractvalue %dx.types.CBufRet.f32 %4903, 3
  %4905 = fsub fast float 1.000000e+00, %4904
  %4906 = fmul fast float %4905, %4902
  %4907 = fdiv fast float %4866, %4878
  %4908 = fdiv fast float %4867, %4878
  %4909 = fdiv fast float %4868, %4878
  %4910 = call float @dx.op.binary.f32(i32 36, float %4878, float %4906)  ; FMin(a,b)
  %4911 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4910)  ; FMax(a,b)
  %4912 = fmul fast float %4911, %4907
  %4913 = fmul fast float %4911, %4908
  %4914 = fmul fast float %4911, %4909
  %4915 = fadd fast float %4912, %4861
  %4916 = fadd fast float %4913, %4863
  %4917 = fadd fast float %4914, %4865
  %4918 = fmul fast float %4915, %4827
  %4919 = call float @dx.op.tertiary.f32(i32 46, float %4916, float %4831, float %4918)  ; FMad(a,b,c)
  %4920 = call float @dx.op.tertiary.f32(i32 46, float %4917, float %4835, float %4919)  ; FMad(a,b,c)
  %4921 = fadd fast float %4920, %4839
  %4922 = fmul fast float %4915, %4828
  %4923 = call float @dx.op.tertiary.f32(i32 46, float %4916, float %4832, float %4922)  ; FMad(a,b,c)
  %4924 = call float @dx.op.tertiary.f32(i32 46, float %4917, float %4836, float %4923)  ; FMad(a,b,c)
  %4925 = fadd fast float %4924, %4840
  %4926 = fmul fast float %4915, %4829
  %4927 = call float @dx.op.tertiary.f32(i32 46, float %4916, float %4833, float %4926)  ; FMad(a,b,c)
  %4928 = call float @dx.op.tertiary.f32(i32 46, float %4917, float %4837, float %4927)  ; FMad(a,b,c)
  %4929 = fadd fast float %4928, %4841
  %4930 = fdiv fast float %4921, %4929
  %4931 = fdiv fast float %4925, %4929
  %4932 = fmul fast float %4930, 5.000000e-01
  %4933 = fmul fast float %4931, 5.000000e-01
  %4934 = fadd fast float %4932, 5.000000e-01
  %4935 = fsub fast float 5.000000e-01, %4933
  %4936 = fmul fast float %4912, %4912
  %4937 = fmul fast float %4913, %4913
  %4938 = fadd fast float %4937, %4936
  %4939 = fmul fast float %4914, %4914
  %4940 = fadd fast float %4938, %4939
  %4941 = call float @dx.op.unary.f32(i32 24, float %4940)  ; Sqrt(value)
  %4942 = fsub fast float %4941, %4871
  %4943 = call float @dx.op.binary.f32(i32 35, float %4942, float 0.000000e+00)  ; FMax(a,b)
  %4944 = call float @dx.op.unary.f32(i32 23, float %4943)  ; Log(value)
  %4945 = fmul fast float %4944, %4872
  %4946 = fadd fast float %4945, %4870
  %4947 = fadd fast float %4934, %4885
  %4948 = fadd fast float %4935, %4886
  %4949 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4889, %dx.types.Handle %4890, float %4947, float %4948, float %4946, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4950 = extractvalue %dx.types.ResRet.f32 %4949, 0
  %4951 = extractvalue %dx.types.ResRet.f32 %4949, 1
  %4952 = extractvalue %dx.types.ResRet.f32 %4949, 2
  %4953 = extractvalue %dx.types.ResRet.f32 %4949, 3
  %4954 = extractvalue %dx.types.CBufRet.f32 %4903, 2
  %4955 = call float @dx.op.binary.f32(i32 36, float %4878, float %4954)  ; FMin(a,b)
  %4956 = fsub fast float %4955, %4906
  %4957 = fcmp fast ogt float %4956, 0.000000e+00
  br i1 %4957, label %4958, label %5306

; <label>:4958                                    ; preds = %4900
  %4959 = extractvalue %dx.types.CBufRet.i32 %4896, 1
  %4960 = lshr i32 %4959, 16
  %4961 = and i32 %4960, 255
  %4962 = uitofp i32 %4961 to float
  %4963 = lshr i32 %4959, 8
  %4964 = and i32 %4963, 255
  %4965 = uitofp i32 %4964 to float
  %4966 = and i32 %4959, 255
  %4967 = uitofp i32 %4966 to float
  %4968 = fmul fast float %4967, 0x3F70101020000000
  %4969 = fmul fast float %4965, 0x3F70101020000000
  %4970 = fmul fast float %4962, 0x3F70101020000000
  %4971 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4972 = extractvalue %dx.types.CBufRet.f32 %4971, 3
  %4973 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4974 = extractvalue %dx.types.CBufRet.i32 %4973, 0
  %4975 = lshr i32 %4974, 16
  %4976 = and i32 %4975, 255
  %4977 = uitofp i32 %4976 to float
  %4978 = lshr i32 %4974, 8
  %4979 = and i32 %4978, 255
  %4980 = uitofp i32 %4979 to float
  %4981 = and i32 %4974, 255
  %4982 = uitofp i32 %4981 to float
  %4983 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4984 = extractvalue %dx.types.CBufRet.f32 %4983, 1
  %4985 = fmul fast float %4984, 0x3F70101020000000
  %4986 = fmul fast float %4985, %4982
  %4987 = fmul fast float %4985, %4980
  %4988 = fmul fast float %4985, %4977
  %4989 = extractvalue %dx.types.CBufRet.f32 %4983, 2
  %4990 = extractvalue %dx.types.CBufRet.f32 %4983, 3
  %4991 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %4992 = extractvalue %dx.types.CBufRet.f32 %4991, 2
  %4993 = call float @dx.op.binary.f32(i32 36, float %4956, float %4992)  ; FMin(a,b)
  %4994 = extractvalue %dx.types.CBufRet.f32 %4991, 3
  %4995 = call float @dx.op.binary.f32(i32 36, float %4956, float %4994)  ; FMin(a,b)
  %4996 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %4997 = extractvalue %dx.types.CBufRet.f32 %4996, 0
  %4998 = fmul fast float %4997, %4993
  %4999 = fmul fast float %4997, %4995
  %5000 = extractvalue %dx.types.CBufRet.f32 %4996, 1
  %5001 = fadd fast float %4998, %5000
  %5002 = fadd fast float %4999, %5000
  %5003 = fmul fast float %5001, %5001
  %5004 = fmul fast float %5003, %5001
  %5005 = fmul fast float %5002, %5002
  %5006 = fmul fast float %5005, %5002
  %5007 = fcmp fast une float %4989, 0.000000e+00
  %5008 = extractvalue %dx.types.CBufRet.f32 %4996, 2
  br i1 %5007, label %5009, label %5137

; <label>:5009                                    ; preds = %4958
  %5010 = fmul fast float %4989, %4908
  %5011 = fdiv fast float 1.000000e+00, %5010
  %5012 = fcmp fast ogt float %5008, 0.000000e+00
  br i1 %5012, label %5013, label %5025

; <label>:5013                                    ; preds = %5009
  %5014 = fmul fast float %4993, %4908
  %5015 = fsub fast float %4916, %4990
  %5016 = fadd fast float %5015, %5014
  %5017 = fmul fast float %4989, 0xBFF7154760000000
  %5018 = fmul fast float %5017, %5016
  %5019 = call float @dx.op.unary.f32(i32 21, float %5018)  ; Exp(value)
  %5020 = fmul fast float %5017, %5015
  %5021 = call float @dx.op.unary.f32(i32 21, float %5020)  ; Exp(value)
  %5022 = fsub fast float %5019, %5021
  %5023 = fmul fast float %5008, %5011
  %5024 = fmul fast float %5023, %5022
  br label %5025

; <label>:5025                                    ; preds = %5013, %5009
  %5026 = phi float [ %5024, %5013 ], [ 0.000000e+00, %5009 ]
  %5027 = call float @dx.op.unary.f32(i32 6, float %5010)  ; FAbs(value)
  %5028 = fcmp fast olt float %5027, 0x3F489374C0000000
  %5029 = fsub fast float %4916, %4990
  %5030 = fmul fast float %4989, 0xBFF7154760000000
  %5031 = fmul fast float %4993, %4908
  %5032 = fadd fast float %5029, %5031
  %5033 = fmul fast float %5030, %5032
  %5034 = call float @dx.op.unary.f32(i32 21, float %5033)  ; Exp(value)
  br i1 %5028, label %5035, label %5085

; <label>:5035                                    ; preds = %5025
  %5036 = fsub fast float %4995, %4993
  %5037 = fmul fast float %5036, %5010
  %5038 = fmul fast float %5037, %5037
  %5039 = fmul fast float %5038, 5.000000e-01
  %5040 = fsub fast float 1.000000e+00, %5037
  %5041 = fadd fast float %5039, %5040
  %5042 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %5043 = extractvalue %dx.types.CBufRet.f32 %5042, 0
  %5044 = extractvalue %dx.types.CBufRet.f32 %5042, 1
  %5045 = extractvalue %dx.types.CBufRet.f32 %5042, 2
  %5046 = fmul fast float %5010, %5010
  %5047 = fmul fast float %5044, %5010
  %5048 = fmul fast float %5046, %5045
  %5049 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %5050 = extractvalue %dx.types.CBufRet.f32 %5049, 0
  %5051 = extractvalue %dx.types.CBufRet.f32 %5049, 1
  %5052 = extractvalue %dx.types.CBufRet.f32 %5049, 2
  %5053 = extractvalue %dx.types.CBufRet.f32 %5049, 3
  %5054 = fmul fast float %5006, %5002
  %5055 = call float @dx.op.dot4.f32(i32 56, float %5054, float %5006, float %5005, float %5002, float %5050, float %5051, float %5052, float %5053)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5056 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %5057 = extractvalue %dx.types.CBufRet.f32 %5056, 0
  %5058 = extractvalue %dx.types.CBufRet.f32 %5056, 1
  %5059 = extractvalue %dx.types.CBufRet.f32 %5056, 2
  %5060 = extractvalue %dx.types.CBufRet.f32 %5056, 3
  %5061 = fmul fast float %5006, %5005
  %5062 = fmul fast float %5005, %5005
  %5063 = call float @dx.op.dot4.f32(i32 56, float %5061, float %5062, float %5006, float %5005, float %5057, float %5058, float %5059, float %5060)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5064 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %5065 = extractvalue %dx.types.CBufRet.f32 %5064, 0
  %5066 = extractvalue %dx.types.CBufRet.f32 %5064, 1
  %5067 = extractvalue %dx.types.CBufRet.f32 %5064, 2
  %5068 = extractvalue %dx.types.CBufRet.f32 %5064, 3
  %5069 = fmul fast float %5006, %5006
  %5070 = call float @dx.op.dot4.f32(i32 56, float %5069, float %5061, float %5054, float %5006, float %5065, float %5066, float %5067, float %5068)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5071 = fmul fast float %5043, %5041
  %5072 = fmul fast float %5047, %5040
  %5073 = call float @dx.op.dot3.f32(i32 55, float %5071, float %5072, float %5048, float %5055, float %5063, float %5070)  ; Dot3(ax,ay,az,bx,by,bz)
  %5074 = fmul fast float %5004, %5001
  %5075 = call float @dx.op.dot4.f32(i32 56, float %5074, float %5004, float %5003, float %5001, float %5050, float %5051, float %5052, float %5053)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5076 = fmul fast float %5004, %5003
  %5077 = fmul fast float %5003, %5003
  %5078 = call float @dx.op.dot4.f32(i32 56, float %5076, float %5077, float %5004, float %5003, float %5057, float %5058, float %5059, float %5060)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5079 = fmul fast float %5004, %5004
  %5080 = call float @dx.op.dot4.f32(i32 56, float %5079, float %5076, float %5074, float %5004, float %5065, float %5066, float %5067, float %5068)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5081 = call float @dx.op.dot3.f32(i32 55, float %5043, float %5047, float %5048, float %5075, float %5078, float %5080)  ; Dot3(ax,ay,az,bx,by,bz)
  %5082 = fsub fast float %5073, %5081
  %5083 = fmul fast float %5034, %5082
  %5084 = fsub fast float -0.000000e+00, %5083
  br label %5116

; <label>:5085                                    ; preds = %5025
  %5086 = fmul fast float %5011, %5011
  %5087 = fmul fast float %5086, %5011
  %5088 = fmul fast float %5087, %5011
  %5089 = fmul fast float %4995, %4908
  %5090 = fadd fast float %5029, %5089
  %5091 = fmul fast float %5030, %5090
  %5092 = call float @dx.op.unary.f32(i32 21, float %5091)  ; Exp(value)
  %5093 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5094 = extractvalue %dx.types.CBufRet.f32 %5093, 0
  %5095 = extractvalue %dx.types.CBufRet.f32 %5093, 1
  %5096 = extractvalue %dx.types.CBufRet.f32 %5093, 2
  %5097 = extractvalue %dx.types.CBufRet.f32 %5093, 3
  %5098 = call float @dx.op.dot4.f32(i32 56, float %5006, float %5005, float %5002, float 1.000000e+00, float %5094, float %5095, float %5096, float %5097)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5099 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5100 = extractvalue %dx.types.CBufRet.f32 %5099, 0
  %5101 = extractvalue %dx.types.CBufRet.f32 %5099, 1
  %5102 = extractvalue %dx.types.CBufRet.f32 %5099, 2
  %5103 = call float @dx.op.dot3.f32(i32 55, float %5005, float %5002, float 1.000000e+00, float %5100, float %5101, float %5102)  ; Dot3(ax,ay,az,bx,by,bz)
  %5104 = extractvalue %dx.types.CBufRet.f32 %4991, 0
  %5105 = extractvalue %dx.types.CBufRet.f32 %4991, 1
  %5106 = call float @dx.op.dot2.f32(i32 54, float %5002, float 1.000000e+00, float %5104, float %5105)  ; Dot2(ax,ay,bx,by)
  %5107 = extractvalue %dx.types.CBufRet.f32 %5099, 3
  %5108 = call float @dx.op.dot4.f32(i32 56, float %5011, float %5086, float %5087, float %5088, float %5098, float %5103, float %5106, float %5107)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5109 = fmul fast float %5108, %5092
  %5110 = call float @dx.op.dot4.f32(i32 56, float %5004, float %5003, float %5001, float 1.000000e+00, float %5094, float %5095, float %5096, float %5097)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5111 = call float @dx.op.dot3.f32(i32 55, float %5003, float %5001, float 1.000000e+00, float %5100, float %5101, float %5102)  ; Dot3(ax,ay,az,bx,by,bz)
  %5112 = call float @dx.op.dot2.f32(i32 54, float %5001, float 1.000000e+00, float %5104, float %5105)  ; Dot2(ax,ay,bx,by)
  %5113 = call float @dx.op.dot4.f32(i32 56, float %5011, float %5086, float %5087, float %5088, float %5110, float %5111, float %5112, float %5107)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5114 = fmul fast float %5113, %5034
  %5115 = fsub fast float %5109, %5114
  br label %5116

; <label>:5116                                    ; preds = %5085, %5035
  %5117 = phi float [ %5084, %5035 ], [ %5115, %5085 ]
  %5118 = fadd fast float %5117, %5026
  %5119 = extractvalue %dx.types.CBufRet.f32 %4996, 3
  %5120 = fcmp fast ogt float %5119, 0.000000e+00
  br i1 %5120, label %5121, label %5154

; <label>:5121                                    ; preds = %5116
  %5122 = fmul fast float %4956, %4908
  %5123 = fadd fast float %5122, %4916
  %5124 = fsub fast float %5123, %4990
  %5125 = fmul fast float %4989, 0xBFF7154760000000
  %5126 = fmul fast float %5125, %5124
  %5127 = call float @dx.op.unary.f32(i32 21, float %5126)  ; Exp(value)
  %5128 = fmul fast float %4995, %4908
  %5129 = fsub fast float %4916, %4990
  %5130 = fadd fast float %5129, %5128
  %5131 = fmul fast float %5125, %5130
  %5132 = call float @dx.op.unary.f32(i32 21, float %5131)  ; Exp(value)
  %5133 = fsub fast float %5127, %5132
  %5134 = fmul fast float %5119, %5011
  %5135 = fmul fast float %5134, %5133
  %5136 = fadd fast float %5135, %5118
  br label %5154

; <label>:5137                                    ; preds = %4958
  %5138 = fmul fast float %5008, %4993
  %5139 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5140 = extractvalue %dx.types.CBufRet.f32 %5139, 0
  %5141 = extractvalue %dx.types.CBufRet.f32 %5139, 1
  %5142 = extractvalue %dx.types.CBufRet.f32 %5139, 2
  %5143 = extractvalue %dx.types.CBufRet.f32 %5139, 3
  %5144 = call float @dx.op.dot4.f32(i32 56, float %5140, float %5141, float %5142, float %5143, float %5006, float %5005, float %5002, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5145 = fmul fast float %5144, %5002
  %5146 = call float @dx.op.dot4.f32(i32 56, float %5140, float %5141, float %5142, float %5143, float %5004, float %5003, float %5001, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5147 = fmul fast float %5146, %5001
  %5148 = fadd fast float %5138, %5145
  %5149 = fsub fast float %5147, %5148
  %5150 = extractvalue %dx.types.CBufRet.f32 %4996, 3
  %5151 = fsub fast float %4956, %4995
  %5152 = fmul fast float %5150, %5151
  %5153 = fsub fast float %5149, %5152
  br label %5154

; <label>:5154                                    ; preds = %5137, %5121, %5116
  %5155 = phi float [ %5153, %5137 ], [ %5136, %5121 ], [ %5118, %5116 ]
  %5156 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5155)  ; IsFinite(value)
  br i1 %5156, label %5157, label %5160

; <label>:5157                                    ; preds = %5154
  %5158 = fmul fast float %5155, 0x3FF7154760000000
  %5159 = call float @dx.op.unary.f32(i32 21, float %5158)  ; Exp(value)
  br label %5160

; <label>:5160                                    ; preds = %5157, %5154
  %5161 = phi float [ %5159, %5157 ], [ 0.000000e+00, %5154 ]
  %5162 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %38, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5163 = extractvalue %dx.types.CBufRet.i32 %5162, 3
  %5164 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %44, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5165 = extractvalue %dx.types.CBufRet.i32 %5164, 2
  %5166 = and i32 %5163, 255
  %5167 = and i32 %5166, %5165
  %5168 = icmp eq i32 %5167, 0
  br i1 %5168, label %5275, label %5169

; <label>:5169                                    ; preds = %5160
  %5170 = fsub fast float -0.000000e+00, %4907
  %5171 = fsub fast float -0.000000e+00, %4908
  %5172 = fsub fast float -0.000000e+00, %4909
  %5173 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %38, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5174 = extractvalue %dx.types.CBufRet.f32 %5173, 0
  %5175 = extractvalue %dx.types.CBufRet.f32 %5173, 1
  %5176 = extractvalue %dx.types.CBufRet.f32 %5173, 2
  %5177 = call float @dx.op.dot3.f32(i32 55, float %5174, float %5175, float %5176, float %5170, float %5171, float %5172)  ; Dot3(ax,ay,az,bx,by,bz)
  %5178 = fmul fast float %4972, %4972
  %5179 = fadd fast float %5178, 1.000000e+00
  %5180 = fmul fast float %4972, 2.000000e+00
  %5181 = fmul fast float %5180, %5177
  %5182 = fadd fast float %5179, %5181
  %5183 = fsub fast float 1.000000e+00, %5178
  %5184 = fmul fast float %5183, 0x3FB45F3060000000
  %5185 = call float @dx.op.unary.f32(i32 24, float %5182)  ; Sqrt(value)
  %5186 = fmul fast float %5182, %5185
  %5187 = call float @dx.op.binary.f32(i32 35, float %5186, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5188 = fdiv fast float %5184, %5187
  %5189 = fmul fast float %4968, %5188
  %5190 = fmul fast float %4969, %5188
  %5191 = fmul fast float %4970, %5188
  %5192 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %38, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5193 = extractvalue %dx.types.CBufRet.f32 %5192, 0
  %5194 = extractvalue %dx.types.CBufRet.f32 %5192, 1
  %5195 = extractvalue %dx.types.CBufRet.f32 %5192, 2
  %5196 = fmul fast float %5189, %5193
  %5197 = fmul fast float %5190, %5194
  %5198 = fmul fast float %5191, %5195
  %5199 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %38, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5200 = extractvalue %dx.types.CBufRet.i32 %5199, 3
  %5201 = icmp eq i32 %5200, 0
  br i1 %5201, label %5268, label %5202

; <label>:5202                                    ; preds = %5169
  %5203 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5204 = extractvalue %dx.types.CBufRet.f32 %5203, 3
  %5205 = fadd fast float %5204, %4916
  %5206 = fmul fast float %4915, 0x3F50624DE0000000
  %5207 = fmul fast float %4917, 0x3F50624DE0000000
  %5208 = fmul fast float %5205, 0x3F50624DE0000000
  %5209 = fmul fast float %5206, %5206
  %5210 = fmul fast float %5207, %5207
  %5211 = fadd fast float %5209, %5210
  %5212 = fmul fast float %5208, %5208
  %5213 = fadd fast float %5211, %5212
  %5214 = call float @dx.op.unary.f32(i32 24, float %5213)  ; Sqrt(value)
  %5215 = fdiv fast float %5206, %5214
  %5216 = fdiv fast float %5207, %5214
  %5217 = fdiv fast float %5208, %5214
  %5218 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5219 = extractvalue %dx.types.CBufRet.f32 %5218, 0
  %5220 = extractvalue %dx.types.CBufRet.f32 %5218, 1
  %5221 = extractvalue %dx.types.CBufRet.f32 %5218, 2
  %5222 = call float @dx.op.dot3.f32(i32 55, float %5219, float %5221, float %5220, float %5215, float %5216, float %5217)  ; Dot3(ax,ay,az,bx,by,bz)
  %5223 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5224 = extractvalue %dx.types.CBufRet.f32 %5223, 3
  %5225 = fmul fast float %5224, 0x3F50624DE0000000
  %5226 = fmul fast float %5204, 0x3F50624DE0000000
  %5227 = fmul fast float %5225, %5225
  %5228 = fmul fast float %5226, %5226
  %5229 = fsub fast float %5227, %5228
  %5230 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5229)  ; FMax(a,b)
  %5231 = call float @dx.op.unary.f32(i32 24, float %5230)  ; Sqrt(value)
  %5232 = fmul fast float %5214, %5214
  %5233 = fsub fast float %5232, %5228
  %5234 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5233)  ; FMax(a,b)
  %5235 = call float @dx.op.unary.f32(i32 24, float %5234)  ; Sqrt(value)
  %5236 = fmul fast float %5222, %5222
  %5237 = fadd fast float %5236, -1.000000e+00
  %5238 = fmul fast float %5232, %5237
  %5239 = fadd fast float %5227, %5238
  %5240 = fmul fast float %5222, %5214
  %5241 = call float @dx.op.unary.f32(i32 24, float %5239)  ; Sqrt(value)
  %5242 = fsub fast float %5241, %5240
  %5243 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5242)  ; FMax(a,b)
  %5244 = fsub fast float %5225, %5214
  %5245 = fsub fast float %5243, %5244
  %5246 = fsub fast float %5231, %5244
  %5247 = fadd fast float %5246, %5235
  %5248 = fdiv fast float %5245, %5247
  %5249 = fcmp fast ogt float %5248, 1.000000e+00
  br i1 %5249, label %5268, label %5250

; <label>:5250                                    ; preds = %5202
  %5251 = fdiv fast float %5235, %5231
  %5252 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %11, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %5253 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5252, %dx.types.Handle %4890, float %5248, float %5251, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5254 = extractvalue %dx.types.ResRet.f32 %5253, 0
  %5255 = extractvalue %dx.types.ResRet.f32 %5253, 1
  %5256 = extractvalue %dx.types.ResRet.f32 %5253, 2
  %5257 = extractvalue %dx.types.CBufRet.f32 %5223, 1
  %5258 = fmul fast float %5257, %5254
  %5259 = fmul fast float %5257, %5255
  %5260 = fmul fast float %5257, %5256
  %5261 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5262 = extractvalue %dx.types.CBufRet.f32 %5261, 0
  %5263 = extractvalue %dx.types.CBufRet.f32 %5261, 1
  %5264 = extractvalue %dx.types.CBufRet.f32 %5261, 2
  %5265 = fadd fast float %5258, %5262
  %5266 = fadd fast float %5259, %5263
  %5267 = fadd fast float %5260, %5264
  br label %5268

; <label>:5268                                    ; preds = %5250, %5202, %5169
  %5269 = phi float [ 1.000000e+00, %5169 ], [ %5265, %5250 ], [ 0.000000e+00, %5202 ]
  %5270 = phi float [ 1.000000e+00, %5169 ], [ %5266, %5250 ], [ 0.000000e+00, %5202 ]
  %5271 = phi float [ 1.000000e+00, %5169 ], [ %5267, %5250 ], [ 0.000000e+00, %5202 ]
  %5272 = fmul fast float %5196, %5269
  %5273 = fmul fast float %5197, %5270
  %5274 = fmul fast float %5198, %5271
  br label %5275

; <label>:5275                                    ; preds = %5268, %5160
  %5276 = phi float [ %5272, %5268 ], [ 0.000000e+00, %5160 ]
  %5277 = phi float [ %5273, %5268 ], [ 0.000000e+00, %5160 ]
  %5278 = phi float [ %5274, %5268 ], [ 0.000000e+00, %5160 ]
  %5279 = fadd fast float %5276, %4986
  %5280 = fadd fast float %5277, %4987
  %5281 = fadd fast float %5278, %4988
  %5282 = fsub fast float 1.000000e+00, %5161
  %5283 = fmul fast float %5282, %4953
  %5284 = fmul fast float %5283, %5279
  %5285 = fmul fast float %5283, %5280
  %5286 = fmul fast float %5283, %5281
  %5287 = fmul fast float %5161, %4953
  %5288 = fmul fast float %4904, %4902
  %5289 = fdiv fast float %4956, %5288
  %5290 = call float @dx.op.unary.f32(i32 7, float %5289)  ; Saturate(value)
  %5291 = fsub fast float %4950, %4892
  %5292 = fadd fast float %5291, %5284
  %5293 = fsub fast float %4951, %4893
  %5294 = fadd fast float %5293, %5285
  %5295 = fsub fast float %4952, %4894
  %5296 = fadd fast float %5295, %5286
  %5297 = fsub fast float %5287, %4895
  %5298 = fmul fast float %5290, %5292
  %5299 = fmul fast float %5290, %5294
  %5300 = fmul fast float %5290, %5296
  %5301 = fmul fast float %5290, %5297
  %5302 = fadd fast float %5298, %4892
  %5303 = fadd fast float %5299, %4893
  %5304 = fadd fast float %5300, %4894
  %5305 = fadd fast float %5301, %4895
  br label %5306

; <label>:5306                                    ; preds = %5275, %4900, %4825, %4739
  %5307 = phi float [ 1.000000e+00, %4739 ], [ %4895, %4825 ], [ %5305, %5275 ], [ %4953, %4900 ]
  %5308 = phi float [ 0.000000e+00, %4739 ], [ %4892, %4825 ], [ %5302, %5275 ], [ %4950, %4900 ]
  %5309 = phi float [ 0.000000e+00, %4739 ], [ %4893, %4825 ], [ %5303, %5275 ], [ %4951, %4900 ]
  %5310 = phi float [ 0.000000e+00, %4739 ], [ %4894, %4825 ], [ %5304, %5275 ], [ %4952, %4900 ]
  %5311 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5312 = extractvalue %dx.types.CBufRet.f32 %5311, 1
  %5313 = extractvalue %dx.types.CBufRet.f32 %5311, 0
  %5314 = fcmp fast ogt float %5312, 0.000000e+00
  br i1 %5314, label %5315, label %5366

; <label>:5315                                    ; preds = %5306
  %5316 = extractvalue %dx.types.CBufRet.f32 %5311, 3
  %5317 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5318 = extractvalue %dx.types.CBufRet.f32 %5317, 3
  %5319 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5320 = extractvalue %dx.types.CBufRet.f32 %5319, 3
  %5321 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5322 = extractvalue %dx.types.CBufRet.f32 %5321, 3
  %5323 = fsub fast float %577, %5318
  %5324 = fsub fast float %578, %5320
  %5325 = fsub fast float %579, %5322
  %5326 = call float @dx.op.dot3.f32(i32 55, float %5323, float %5324, float %5325, float %5323, float %5324, float %5325)  ; Dot3(ax,ay,az,bx,by,bz)
  %5327 = call float @dx.op.unary.f32(i32 25, float %5326)  ; Rsqrt(value)
  %5328 = fmul fast float %5327, %5324
  %5329 = call float @dx.op.unary.f32(i32 6, float %5328)  ; FAbs(value)
  %5330 = fcmp fast olt float %5329, 0x3F1A36E2E0000000
  %5331 = select i1 %5330, float 0x3F1A36E2E0000000, float %5328
  %5332 = fmul fast float %5327, %5326
  %5333 = extractvalue %dx.types.CBufRet.f32 %5311, 2
  %5334 = fsub fast float %5332, %5333
  %5335 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5334)  ; FMax(a,b)
  %5336 = fsub fast float %578, %5316
  %5337 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5336)  ; FMax(a,b)
  %5338 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5339 = extractvalue %dx.types.CBufRet.f32 %5338, 3
  %5340 = fmul fast float %5335, %5331
  %5341 = fmul fast float %5340, %5339
  %5342 = fsub fast float -0.000000e+00, %5341
  %5343 = call float @dx.op.unary.f32(i32 6, float %5342)  ; FAbs(value)
  %5344 = fcmp fast ogt float %5343, 0x3EE4F8B580000000
  br i1 %5344, label %5345, label %5350

; <label>:5345                                    ; preds = %5315
  %5346 = fmul fast float %5341, 0xBFF7154760000000
  %5347 = call float @dx.op.unary.f32(i32 21, float %5346)  ; Exp(value)
  %5348 = fsub fast float 1.000000e+00, %5347
  %5349 = fdiv fast float %5348, %5331
  br label %5352

; <label>:5350                                    ; preds = %5315
  %5351 = fmul fast float %5339, %5335
  br label %5352

; <label>:5352                                    ; preds = %5350, %5345
  %5353 = phi float [ %5349, %5345 ], [ %5351, %5350 ]
  %5354 = fmul fast float %5313, 0xBFF7154760000000
  %5355 = fmul fast float %5354, %5337
  %5356 = call float @dx.op.unary.f32(i32 21, float %5355)  ; Exp(value)
  %5357 = fmul fast float %5356, %5353
  %5358 = call float @dx.op.binary.f32(i32 36, float %5312, float %5357)  ; FMin(a,b)
  %5359 = extractvalue %dx.types.CBufRet.f32 %5338, 0
  %5360 = extractvalue %dx.types.CBufRet.f32 %5338, 1
  %5361 = extractvalue %dx.types.CBufRet.f32 %5338, 2
  %5362 = fmul fast float %5359, %5358
  %5363 = fmul fast float %5360, %5358
  %5364 = fmul fast float %5361, %5358
  %5365 = fsub fast float 1.000000e+00, %5358
  br label %5366

; <label>:5366                                    ; preds = %5352, %5306
  %5367 = phi float [ %5362, %5352 ], [ 0.000000e+00, %5306 ]
  %5368 = phi float [ %5363, %5352 ], [ 0.000000e+00, %5306 ]
  %5369 = phi float [ %5364, %5352 ], [ 0.000000e+00, %5306 ]
  %5370 = phi float [ %5365, %5352 ], [ 1.000000e+00, %5306 ]
  %5371 = fadd fast float %5367, %5308
  %5372 = fadd fast float %5368, %5309
  %5373 = fadd fast float %5369, %5310
  %5374 = fmul fast float %5370, %5307
  %5375 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5376 = extractvalue %dx.types.CBufRet.i32 %5375, 3
  %5377 = and i32 %5376, 2
  %5378 = icmp eq i32 %5377, 0
  br i1 %5378, label %5515, label %5379

; <label>:5379                                    ; preds = %5366
  %5380 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5381 = extractvalue %dx.types.CBufRet.f32 %5380, 3
  %5382 = fmul fast float %577, 0x3F50624DE0000000
  %5383 = fmul fast float %579, 0x3F50624DE0000000
  %5384 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5385 = extractvalue %dx.types.CBufRet.f32 %5384, 3
  %5386 = fadd fast float %5385, %578
  %5387 = fmul fast float %5386, 0x3F50624DE0000000
  %5388 = fmul fast float %5382, %5382
  %5389 = fmul fast float %5387, %5387
  %5390 = fmul fast float %5383, %5383
  %5391 = fadd fast float %5390, %5388
  %5392 = fadd fast float %5391, %5389
  %5393 = call float @dx.op.unary.f32(i32 24, float %5392)  ; Sqrt(value)
  %5394 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5395 = extractvalue %dx.types.CBufRet.f32 %5394, 3
  %5396 = fmul fast float %5395, 0x3F50624DE0000000
  %5397 = fcmp ult float %5393, %5396
  %5398 = fcmp fast une float %193, 0.000000e+00
  %5399 = and i1 %5398, %5397
  br i1 %5399, label %5400, label %5503

; <label>:5400                                    ; preds = %5379
  %5401 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5402 = extractvalue %dx.types.CBufRet.f32 %5401, 0
  %5403 = extractvalue %dx.types.CBufRet.f32 %5401, 1
  %5404 = extractvalue %dx.types.CBufRet.f32 %5401, 2
  %5405 = fsub fast float %577, %5402
  %5406 = fsub fast float %578, %5403
  %5407 = fsub fast float %579, %5404
  %5408 = fmul fast float %5405, %5405
  %5409 = fmul fast float %5406, %5406
  %5410 = fadd fast float %5408, %5409
  %5411 = fmul fast float %5407, %5407
  %5412 = fadd fast float %5410, %5411
  %5413 = call float @dx.op.unary.f32(i32 24, float %5412)  ; Sqrt(value)
  %5414 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5415 = extractvalue %dx.types.CBufRet.f32 %5414, 0
  %5416 = extractvalue %dx.types.CBufRet.f32 %5414, 1
  %5417 = extractvalue %dx.types.CBufRet.f32 %5414, 3
  %5418 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5419 = extractvalue %dx.types.CBufRet.f32 %5418, 0
  %5420 = extractvalue %dx.types.CBufRet.f32 %5418, 1
  %5421 = extractvalue %dx.types.CBufRet.f32 %5418, 3
  %5422 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5423 = extractvalue %dx.types.CBufRet.f32 %5422, 0
  %5424 = extractvalue %dx.types.CBufRet.f32 %5422, 1
  %5425 = extractvalue %dx.types.CBufRet.f32 %5422, 3
  %5426 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5427 = extractvalue %dx.types.CBufRet.f32 %5426, 0
  %5428 = extractvalue %dx.types.CBufRet.f32 %5426, 1
  %5429 = extractvalue %dx.types.CBufRet.f32 %5426, 3
  %5430 = fmul fast float %5415, %577
  %5431 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5419, float %5430)  ; FMad(a,b,c)
  %5432 = call float @dx.op.tertiary.f32(i32 46, float %579, float %5423, float %5431)  ; FMad(a,b,c)
  %5433 = fadd fast float %5432, %5427
  %5434 = fmul fast float %5416, %577
  %5435 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5420, float %5434)  ; FMad(a,b,c)
  %5436 = call float @dx.op.tertiary.f32(i32 46, float %579, float %5424, float %5435)  ; FMad(a,b,c)
  %5437 = fadd fast float %5436, %5428
  %5438 = fmul fast float %5417, %577
  %5439 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5421, float %5438)  ; FMad(a,b,c)
  %5440 = call float @dx.op.tertiary.f32(i32 46, float %579, float %5425, float %5439)  ; FMad(a,b,c)
  %5441 = fadd fast float %5440, %5429
  %5442 = fdiv fast float %5433, %5441
  %5443 = fdiv fast float %5437, %5441
  %5444 = fmul fast float %5442, 5.000000e-01
  %5445 = fmul fast float %5443, 5.000000e-01
  %5446 = fadd fast float %5444, 5.000000e-01
  %5447 = fsub fast float 5.000000e-01, %5445
  %5448 = fmul fast float %5413, 0x3F50624DE0000000
  %5449 = extractvalue %dx.types.CBufRet.f32 %5394, 0
  %5450 = fsub fast float %5448, %5449
  %5451 = fcmp fast ugt float %5450, 0.000000e+00
  br i1 %5451, label %5452, label %5503

; <label>:5452                                    ; preds = %5400
  %5453 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5454 = extractvalue %dx.types.CBufRet.f32 %5453, 3
  %5455 = fmul fast float %5454, %5450
  %5456 = call float @dx.op.unary.f32(i32 7, float %5455)  ; Saturate(value)
  %5457 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5458 = extractvalue %dx.types.CBufRet.f32 %5457, 3
  %5459 = fcmp fast olt float %5413, %5458
  br i1 %5459, label %5460, label %5463

; <label>:5460                                    ; preds = %5452
  %5461 = fdiv fast float %5413, %5458
  %5462 = fmul fast float %5461, 2.400000e+01
  br label %5470

; <label>:5463                                    ; preds = %5452
  %5464 = fsub fast float %5413, %5458
  %5465 = fsub fast float %5395, %5385
  %5466 = fsub fast float %5465, %5458
  %5467 = fdiv fast float %5464, %5466
  %5468 = fmul fast float %5467, 8.000000e+00
  %5469 = fadd fast float %5468, 2.400000e+01
  br label %5470

; <label>:5470                                    ; preds = %5463, %5460
  %5471 = phi float [ %5462, %5460 ], [ %5469, %5463 ]
  %5472 = fcmp fast olt float %5471, 5.000000e-01
  br i1 %5472, label %5473, label %5476

; <label>:5473                                    ; preds = %5470
  %5474 = fmul fast float %5471, 2.000000e+00
  %5475 = call float @dx.op.unary.f32(i32 7, float %5474)  ; Saturate(value)
  br label %5476

; <label>:5476                                    ; preds = %5473, %5470
  %5477 = phi float [ 5.000000e-01, %5473 ], [ %5471, %5470 ]
  %5478 = phi float [ %5475, %5473 ], [ 1.000000e+00, %5470 ]
  %5479 = fmul fast float %5477, 3.125000e-02
  %5480 = call float @dx.op.unary.f32(i32 24, float %5479)  ; Sqrt(value)
  %5481 = fmul fast float %5478, %5456
  %5482 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %12, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5483 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5484 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5482, %dx.types.Handle %5483, float %5446, float %5447, float %5480, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5485 = extractvalue %dx.types.ResRet.f32 %5484, 0
  %5486 = extractvalue %dx.types.ResRet.f32 %5484, 1
  %5487 = extractvalue %dx.types.ResRet.f32 %5484, 2
  %5488 = extractvalue %dx.types.ResRet.f32 %5484, 3
  %5489 = fmul fast float %5488, %5481
  %5490 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5491 = extractvalue %dx.types.CBufRet.f32 %5490, 0
  %5492 = extractvalue %dx.types.CBufRet.f32 %5490, 1
  %5493 = extractvalue %dx.types.CBufRet.f32 %5490, 2
  %5494 = fmul fast float %5481, %5381
  %5495 = fmul fast float %5494, %5485
  %5496 = fmul fast float %5495, %5491
  %5497 = fmul fast float %5494, %5486
  %5498 = fmul fast float %5497, %5492
  %5499 = fmul fast float %5494, %5487
  %5500 = fmul fast float %5499, %5493
  %5501 = fsub fast float 1.000000e+00, %5489
  %5502 = call float @dx.op.unary.f32(i32 7, float %5501)  ; Saturate(value)
  br label %5503

; <label>:5503                                    ; preds = %5476, %5400, %5379
  %5504 = phi float [ 0.000000e+00, %5379 ], [ %5496, %5476 ], [ 0.000000e+00, %5400 ]
  %5505 = phi float [ 0.000000e+00, %5379 ], [ %5498, %5476 ], [ 0.000000e+00, %5400 ]
  %5506 = phi float [ 0.000000e+00, %5379 ], [ %5500, %5476 ], [ 0.000000e+00, %5400 ]
  %5507 = phi float [ 1.000000e+00, %5379 ], [ %5502, %5476 ], [ 1.000000e+00, %5400 ]
  %5508 = fmul fast float %5504, %5374
  %5509 = fmul fast float %5505, %5374
  %5510 = fmul fast float %5506, %5374
  %5511 = fadd fast float %5508, %5371
  %5512 = fadd fast float %5509, %5372
  %5513 = fadd fast float %5510, %5373
  %5514 = fmul fast float %5507, %5374
  br label %5515

; <label>:5515                                    ; preds = %5503, %5366
  %5516 = phi float [ %5514, %5503 ], [ %5374, %5366 ]
  %5517 = phi float [ %5511, %5503 ], [ %5371, %5366 ]
  %5518 = phi float [ %5512, %5503 ], [ %5372, %5366 ]
  %5519 = phi float [ %5513, %5503 ], [ %5373, %5366 ]
  %5520 = fcmp fast ogt float %5516, 0x3EE4F8B580000000
  %5521 = fsub fast float %4818, %5517
  %5522 = fdiv fast float %5521, %5516
  %5523 = select i1 %5520, float %5522, float %5517
  %5524 = fcmp fast ogt float %5516, 0x3EE4F8B580000000
  %5525 = fsub fast float %4819, %5518
  %5526 = fdiv fast float %5525, %5516
  %5527 = select i1 %5524, float %5526, float %5518
  %5528 = fcmp fast ogt float %5516, 0x3EE4F8B580000000
  %5529 = fsub fast float %4820, %5519
  %5530 = fdiv fast float %5529, %5516
  %5531 = select i1 %5528, float %5530, float %5519
  %5532 = fmul fast float %5516, %4606
  %5533 = fmul fast float %5532, %5523
  %5534 = fmul fast float %5516, %4607
  %5535 = fmul fast float %5534, %5527
  %5536 = fmul fast float %5516, %4608
  %5537 = fmul fast float %5536, %5531
  %5538 = fadd fast float %5533, %5517
  %5539 = fadd fast float %5535, %5518
  %5540 = fadd fast float %5537, %5519
  br label %5541

; <label>:5541                                    ; preds = %5515, %4729
  %5542 = phi float [ %4736, %4729 ], [ %5538, %5515 ]
  %5543 = phi float [ %4737, %4729 ], [ %5539, %5515 ]
  %5544 = phi float [ %4738, %4729 ], [ %5540, %5515 ]
  %5545 = call float @dx.op.binary.f32(i32 35, float %4147, float %4610)  ; FMax(a,b)
  %5546 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5547 = extractvalue %dx.types.CBufRet.f32 %5546, 3
  %5548 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5549 = extractvalue %dx.types.CBufRet.f32 %5548, 3
  %5550 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5551 = extractvalue %dx.types.CBufRet.f32 %5550, 3
  %5552 = call float @dx.op.unary.f32(i32 7, float %4457)  ; Saturate(value)
  %5553 = fsub fast float %577, %5547
  %5554 = fsub fast float %578, %5549
  %5555 = fsub fast float %579, %5551
  %5556 = fmul fast float %5553, %5553
  %5557 = fmul fast float %5554, %5554
  %5558 = fadd fast float %5557, %5556
  %5559 = fmul fast float %5555, %5555
  %5560 = fadd fast float %5558, %5559
  %5561 = call float @dx.op.unary.f32(i32 24, float %5560)  ; Sqrt(value)
  %5562 = fadd fast float %5561, -1.000000e+01
  %5563 = fmul fast float %5562, 0x3FA99999A0000000
  %5564 = call float @dx.op.unary.f32(i32 7, float %5563)  ; Saturate(value)
  %5565 = fmul fast float %5564, 2.000000e+00
  %5566 = fsub fast float 3.000000e+00, %5565
  %5567 = fsub fast float %4458, %1273
  %5568 = fmul fast float %5564, %5564
  %5569 = fmul fast float %5568, %5567
  %5570 = fmul fast float %5569, %5566
  %5571 = fsub fast float 1.000000e+00, %4458
  %5572 = call float @dx.op.binary.f32(i32 35, float %5552, float %5571)  ; FMax(a,b)
  %5573 = fmul fast float %4459, %4459
  %5574 = fmul fast float %4460, %4460
  %5575 = fmul fast float %4461, %4461
  %5576 = fsub fast float %4459, %5573
  %5577 = fsub fast float %4460, %5574
  %5578 = fsub fast float %4461, %5575
  %5579 = fmul fast float %5572, %5576
  %5580 = fmul fast float %5572, %5577
  %5581 = fmul fast float %5572, %5578
  %5582 = fsub fast float 1.000000e+00, %1274
  %5583 = fmul fast float %5545, %5582
  %5584 = fsub fast float %5573, %4459
  %5585 = fadd fast float %5584, %5579
  %5586 = fsub fast float %5574, %4460
  %5587 = fadd fast float %5586, %5580
  %5588 = fsub fast float %5575, %4461
  %5589 = fadd fast float %5588, %5581
  %5590 = fmul fast float %5585, %5583
  %5591 = fmul fast float %5587, %5583
  %5592 = fmul fast float %5589, %5583
  %5593 = fadd fast float %5590, %4459
  %5594 = fadd fast float %5591, %4460
  %5595 = fadd fast float %5592, %4461
  %5596 = fsub fast float %1273, %4458
  %5597 = fadd fast float %5596, %5570
  %5598 = fmul fast float %5597, %5545
  %5599 = fadd fast float %5598, %4458
  %5600 = fmul fast float %5598, %5552
  %5601 = fsub fast float %5599, %5600
  %5602 = fmul fast float %4639, %1301
  %5603 = fmul fast float %4640, %1301
  %5604 = fmul fast float %4641, %1301
  %5605 = fadd fast float %5602, %880
  %5606 = fadd fast float %5603, %881
  %5607 = fadd fast float %5604, %882
  %5608 = call float @dx.op.dot3.f32(i32 55, float %5605, float %5606, float %5607, float %5605, float %5606, float %5607)  ; Dot3(ax,ay,az,bx,by,bz)
  %5609 = call float @dx.op.unary.f32(i32 25, float %5608)  ; Rsqrt(value)
  %5610 = fmul fast float %5609, %5605
  %5611 = fmul fast float %5609, %5606
  %5612 = fmul fast float %5609, %5607
  %5613 = call float @dx.op.dot3.f32(i32 55, float %5610, float %5611, float %5612, float %254, float %255, float %256)  ; Dot3(ax,ay,az,bx,by,bz)
  %5614 = call float @dx.op.unary.f32(i32 6, float %5613)  ; FAbs(value)
  %5615 = fsub fast float 1.000000e+00, %5614
  %5616 = call float @dx.op.unary.f32(i32 23, float %5615)  ; Log(value)
  %5617 = fmul fast float %5616, %1300
  %5618 = call float @dx.op.unary.f32(i32 21, float %5617)  ; Exp(value)
  %5619 = fmul fast float %5618, %1298
  %5620 = fsub fast float %5619, %1298
  %5621 = fmul fast float %5620, %1299
  %5622 = fadd fast float %5621, %1298
  %5623 = fcmp fast ogt float %1316, 0.000000e+00
  br i1 %5623, label %5624, label %5632

; <label>:5624                                    ; preds = %5541
  %5625 = fmul fast float %1316, 1.250000e-01
  %5626 = fdiv fast float %2187, %5625
  %5627 = call float @dx.op.unary.f32(i32 7, float %5626)  ; Saturate(value)
  %5628 = fmul fast float %5627, 2.000000e+00
  %5629 = fsub fast float 3.000000e+00, %5628
  %5630 = fmul fast float %5627, %5627
  %5631 = fmul fast float %5630, %5629
  br label %5632

; <label>:5632                                    ; preds = %5624, %5541
  %5633 = phi float [ %5631, %5624 ], [ 1.000000e+00, %5541 ]
  %5634 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5635 = extractvalue %dx.types.CBufRet.i32 %5634, 1
  %5636 = add i32 %5635, 6
  %5637 = and i32 %5636, 31
  %5638 = uitofp i32 %5637 to float
  %5639 = fadd fast float %5638, %111
  %5640 = fadd fast float %5638, %112
  %5641 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5642 = extractvalue %dx.types.CBufRet.f32 %5641, 0
  %5643 = udiv i32 %5635, 5
  %5644 = uitofp i32 %5643 to float
  %5645 = call float @dx.op.unary.f32(i32 27, float %5644)  ; Round_ni(value)
  %5646 = fadd fast float %5645, %111
  %5647 = udiv i32 %5635, 25
  %5648 = uitofp i32 %5647 to float
  %5649 = call float @dx.op.unary.f32(i32 27, float %5648)  ; Round_ni(value)
  %5650 = fadd fast float %5649, %112
  %5651 = fmul fast float %5640, 2.000000e+00
  %5652 = fmul fast float %5646, 3.125000e-02
  %5653 = fmul fast float %5650, 3.125000e-02
  %5654 = fadd fast float %1314, 4.000000e+00
  %5655 = fadd fast float %5639, %5651
  %5656 = call float @dx.op.unary.f32(i32 84, float %5652)  ; DerivCoarseY(value)
  %5657 = call float @dx.op.unary.f32(i32 84, float %5653)  ; DerivCoarseY(value)
  %5658 = call float @dx.op.unary.f32(i32 83, float %5652)  ; DerivCoarseX(value)
  %5659 = call float @dx.op.unary.f32(i32 83, float %5653)  ; DerivCoarseX(value)
  %5660 = fmul fast float %1674, %5658
  %5661 = fmul fast float %1674, %5659
  %5662 = fmul fast float %1677, %5656
  %5663 = fmul fast float %1677, %5657
  %5664 = icmp ne i32 %1419, -1
  %5665 = and i32 %4456, 65535
  %5666 = icmp eq i32 %1419, %5665
  %5667 = and i1 %5664, %5666
  br i1 %5667, label %5668, label %5686

; <label>:5668                                    ; preds = %5632
  %5669 = call float @dx.op.dot2.f32(i32 54, float %5660, float %5661, float %5660, float %5661)  ; Dot2(ax,ay,bx,by)
  %5670 = call float @dx.op.dot2.f32(i32 54, float %5662, float %5663, float %5662, float %5663)  ; Dot2(ax,ay,bx,by)
  %5671 = call float @dx.op.unary.f32(i32 24, float %5669)  ; Sqrt(value)
  %5672 = call float @dx.op.unary.f32(i32 24, float %5670)  ; Sqrt(value)
  %5673 = call float @dx.op.binary.f32(i32 35, float %5671, float %5672)  ; FMax(a,b)
  %5674 = call float @dx.op.binary.f32(i32 36, float %5671, float %5672)  ; FMin(a,b)
  %5675 = fdiv fast float %5673, %5674
  %5676 = call float @dx.op.unary.f32(i32 28, float %5675)  ; Round_pi(value)
  %5677 = call float @dx.op.binary.f32(i32 36, float %5676, float 4.000000e+00)  ; FMin(a,b)
  %5678 = fmul fast float %5673, 8.192000e+03
  %5679 = fdiv fast float %5678, %5677
  %5680 = call float @dx.op.unary.f32(i32 23, float %5679)  ; Log(value)
  %5681 = fptoui float %5680 to i32
  %5682 = shl i32 %5681, 20
  %5683 = and i32 %5682, 15728640
  %5684 = and i32 %4456, -15728641
  %5685 = or i32 %5683, %5684
  br label %5686

; <label>:5686                                    ; preds = %5668, %5632
  %5687 = phi i32 [ %5685, %5668 ], [ %4456, %5632 ]
  %5688 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %24, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5689 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1523, %dx.types.Handle %5688, float %5652, float %5653, float undef, float undef, i32 0, i32 0, i32 undef, float %5660, float %5661, float undef, float %5662, float %5663, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5690 = extractvalue %dx.types.ResRet.f32 %5689, 0
  %5691 = fadd fast float %5654, %5642
  %5692 = fdiv fast float %5655, %5691
  %5693 = fsub fast float -0.000000e+00, %5692
  %5694 = fcmp fast oge float %5692, %5693
  %5695 = call float @dx.op.unary.f32(i32 6, float %5692)  ; FAbs(value)
  %5696 = call float @dx.op.unary.f32(i32 22, float %5695)  ; Frc(value)
  %5697 = fsub fast float -0.000000e+00, %5696
  %5698 = select i1 %5694, float %5696, float %5697
  %5699 = fmul fast float %5698, %5691
  %5700 = fadd fast float %5699, %5690
  %5701 = fadd fast float %5691, 1.000000e+00
  %5702 = fdiv fast float %5700, %5701
  %5703 = fmul fast float %5622, 2.000000e+00
  %5704 = fmul fast float %5703, %5702
  %5705 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5706 = extractvalue %dx.types.CBufRet.f32 %5705, 0
  %5707 = extractvalue %dx.types.CBufRet.f32 %5705, 1
  %5708 = extractvalue %dx.types.CBufRet.f32 %5705, 2
  %5709 = extractvalue %dx.types.CBufRet.f32 %5705, 3
  %5710 = fcmp oeq float %5706, 0.000000e+00
  br i1 %5710, label %5721, label %5711

; <label>:5711                                    ; preds = %5686
  %5712 = fsub fast float 0x3FCBE76C80000000, %5593
  %5713 = fsub fast float 0x3FCBE76C80000000, %5594
  %5714 = fsub fast float 0x3FCBE76C80000000, %5595
  %5715 = fmul fast float %5706, %5712
  %5716 = fmul fast float %5706, %5713
  %5717 = fmul fast float %5706, %5714
  %5718 = fadd fast float %5715, %5593
  %5719 = fadd fast float %5716, %5594
  %5720 = fadd fast float %5717, %5595
  br label %5721

; <label>:5721                                    ; preds = %5711, %5686
  %5722 = phi float [ %5718, %5711 ], [ %5593, %5686 ]
  %5723 = phi float [ %5719, %5711 ], [ %5594, %5686 ]
  %5724 = phi float [ %5720, %5711 ], [ %5595, %5686 ]
  %5725 = fcmp oeq float %5707, 0.000000e+00
  br i1 %5725, label %5731, label %5726

; <label>:5726                                    ; preds = %5721
  %5727 = fadd fast float %5707, 1.000000e+00
  %5728 = fmul fast float %5722, %5727
  %5729 = fmul fast float %5723, %5727
  %5730 = fmul fast float %5724, %5727
  br label %5731

; <label>:5731                                    ; preds = %5726, %5721
  %5732 = phi float [ %5728, %5726 ], [ %5722, %5721 ]
  %5733 = phi float [ %5729, %5726 ], [ %5723, %5721 ]
  %5734 = phi float [ %5730, %5726 ], [ %5724, %5721 ]
  %5735 = fcmp oeq float %5708, 0.000000e+00
  br i1 %5735, label %5747, label %5736

; <label>:5736                                    ; preds = %5731
  %5737 = fadd fast float %5708, 1.000000e+00
  %5738 = call float @dx.op.unary.f32(i32 23, float %5732)  ; Log(value)
  %5739 = call float @dx.op.unary.f32(i32 23, float %5733)  ; Log(value)
  %5740 = call float @dx.op.unary.f32(i32 23, float %5734)  ; Log(value)
  %5741 = fmul fast float %5738, %5737
  %5742 = fmul fast float %5739, %5737
  %5743 = fmul fast float %5740, %5737
  %5744 = call float @dx.op.unary.f32(i32 21, float %5741)  ; Exp(value)
  %5745 = call float @dx.op.unary.f32(i32 21, float %5742)  ; Exp(value)
  %5746 = call float @dx.op.unary.f32(i32 21, float %5743)  ; Exp(value)
  br label %5747

; <label>:5747                                    ; preds = %5736, %5731
  %5748 = phi float [ %5744, %5736 ], [ %5732, %5731 ]
  %5749 = phi float [ %5745, %5736 ], [ %5733, %5731 ]
  %5750 = phi float [ %5746, %5736 ], [ %5734, %5731 ]
  %5751 = fcmp oeq float %5709, 0.000000e+00
  br i1 %5751, label %5817, label %5752

; <label>:5752                                    ; preds = %5747
  %5753 = call float @dx.op.binary.f32(i32 35, float %5749, float %5750)  ; FMax(a,b)
  %5754 = call float @dx.op.binary.f32(i32 35, float %5748, float %5753)  ; FMax(a,b)
  %5755 = call float @dx.op.binary.f32(i32 36, float %5749, float %5750)  ; FMin(a,b)
  %5756 = call float @dx.op.binary.f32(i32 36, float %5748, float %5755)  ; FMin(a,b)
  %5757 = fsub fast float %5754, %5756
  %5758 = fadd fast float %5757, 0x3EB0C6F7A0000000
  %5759 = fcmp fast une float %5754, 0.000000e+00
  %5760 = fdiv fast float %5758, %5754
  %5761 = select i1 %5759, float %5760, float 0.000000e+00
  %5762 = fcmp fast oeq float %5748, %5754
  br i1 %5762, label %5763, label %5766

; <label>:5763                                    ; preds = %5752
  %5764 = fsub fast float %5749, %5750
  %5765 = fdiv fast float %5764, %5758
  br label %5776

; <label>:5766                                    ; preds = %5752
  %5767 = fcmp fast oeq float %5749, %5754
  br i1 %5767, label %5768, label %5772

; <label>:5768                                    ; preds = %5766
  %5769 = fsub fast float %5750, %5748
  %5770 = fdiv fast float %5769, %5758
  %5771 = fadd fast float %5770, 2.000000e+00
  br label %5776

; <label>:5772                                    ; preds = %5766
  %5773 = fsub fast float %5748, %5749
  %5774 = fdiv fast float %5773, %5758
  %5775 = fadd fast float %5774, 4.000000e+00
  br label %5776

; <label>:5776                                    ; preds = %5772, %5768, %5763
  %5777 = phi float [ %5765, %5763 ], [ %5771, %5768 ], [ %5775, %5772 ]
  %5778 = fmul fast float %5777, 0x3FC5555560000000
  %5779 = call float @dx.op.unary.f32(i32 22, float %5778)  ; Frc(value)
  %5780 = fadd fast float %5709, 1.000000e+00
  %5781 = fmul fast float %5761, %5780
  %5782 = fadd fast float %5779, 0x3FE5555560000000
  %5783 = fadd fast float %5779, 0x3FD5555560000000
  %5784 = call float @dx.op.unary.f32(i32 22, float %5779)  ; Frc(value)
  %5785 = call float @dx.op.unary.f32(i32 22, float %5782)  ; Frc(value)
  %5786 = call float @dx.op.unary.f32(i32 22, float %5783)  ; Frc(value)
  %5787 = fmul fast float %5784, 2.000000e+00
  %5788 = fmul fast float %5785, 2.000000e+00
  %5789 = fmul fast float %5786, 2.000000e+00
  %5790 = fadd fast float %5787, -1.000000e+00
  %5791 = fadd fast float %5788, -1.000000e+00
  %5792 = fadd fast float %5789, -1.000000e+00
  %5793 = call float @dx.op.unary.f32(i32 6, float %5790)  ; FAbs(value)
  %5794 = call float @dx.op.unary.f32(i32 6, float %5791)  ; FAbs(value)
  %5795 = call float @dx.op.unary.f32(i32 6, float %5792)  ; FAbs(value)
  %5796 = fmul fast float %5793, 3.000000e+00
  %5797 = fmul fast float %5794, 3.000000e+00
  %5798 = fmul fast float %5795, 3.000000e+00
  %5799 = fadd fast float %5796, -1.000000e+00
  %5800 = fadd fast float %5797, -1.000000e+00
  %5801 = fadd fast float %5798, -1.000000e+00
  %5802 = call float @dx.op.unary.f32(i32 7, float %5799)  ; Saturate(value)
  %5803 = call float @dx.op.unary.f32(i32 7, float %5800)  ; Saturate(value)
  %5804 = call float @dx.op.unary.f32(i32 7, float %5801)  ; Saturate(value)
  %5805 = fadd fast float %5802, -1.000000e+00
  %5806 = fadd fast float %5803, -1.000000e+00
  %5807 = fadd fast float %5804, -1.000000e+00
  %5808 = fmul fast float %5805, %5781
  %5809 = fmul fast float %5806, %5781
  %5810 = fmul fast float %5807, %5781
  %5811 = fadd fast float %5808, 1.000000e+00
  %5812 = fadd fast float %5809, 1.000000e+00
  %5813 = fadd fast float %5810, 1.000000e+00
  %5814 = fmul fast float %5811, %5754
  %5815 = fmul fast float %5812, %5754
  %5816 = fmul fast float %5813, %5754
  br label %5817

; <label>:5817                                    ; preds = %5776, %5747
  %5818 = phi float [ %5814, %5776 ], [ %5748, %5747 ]
  %5819 = phi float [ %5815, %5776 ], [ %5749, %5747 ]
  %5820 = phi float [ %5816, %5776 ], [ %5750, %5747 ]
  %5821 = fmul fast float %3030, %1281
  %5822 = fcmp fast une float %1320, 0.000000e+00
  br i1 %5822, label %5823, label %5838

; <label>:5823                                    ; preds = %5817
  %5824 = fmul fast float %5601, 0x3FCD70A380000000
  %5825 = fsub fast float 0x3FE8F5C280000000, %5824
  %5826 = fdiv fast float %5818, %5825
  %5827 = fdiv fast float %5819, %5825
  %5828 = fdiv fast float %5820, %5825
  %5829 = fsub fast float %5826, %5818
  %5830 = fsub fast float %5827, %5819
  %5831 = fsub fast float %5828, %5820
  %5832 = fmul fast float %5829, %5704
  %5833 = fmul fast float %5830, %5704
  %5834 = fmul fast float %5831, %5704
  %5835 = fadd fast float %5832, %5818
  %5836 = fadd fast float %5833, %5819
  %5837 = fadd fast float %5834, %5820
  br label %5838

; <label>:5838                                    ; preds = %5823, %5817
  %5839 = phi float [ %5835, %5823 ], [ %5818, %5817 ]
  %5840 = phi float [ %5836, %5823 ], [ %5819, %5817 ]
  %5841 = phi float [ %5837, %5823 ], [ %5820, %5817 ]
  %5842 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %5843 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %5842, i32 0, i32 %4620, i32 %4621, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5844 = extractvalue %dx.types.ResRet.f32 %5843, 0
  %5845 = extractvalue %dx.types.ResRet.f32 %5843, 1
  %5846 = fmul fast float %5844, 2.000000e+00
  %5847 = fmul fast float %5845, 2.000000e+00
  %5848 = fadd fast float %5846, -1.000000e+00
  %5849 = fadd fast float %5847, -1.000000e+00
  %5850 = call float @dx.op.unary.f32(i32 6, float %5848)  ; FAbs(value)
  %5851 = fsub fast float 1.000000e+00, %5850
  %5852 = call float @dx.op.unary.f32(i32 6, float %5849)  ; FAbs(value)
  %5853 = fsub fast float %5851, %5852
  %5854 = fcmp fast olt float %5853, 0.000000e+00
  br i1 %5854, label %5855, label %5863

; <label>:5855                                    ; preds = %5838
  %5856 = fsub fast float 1.000000e+00, %5852
  %5857 = fcmp fast oge float %5848, 0.000000e+00
  %5858 = fsub fast float -0.000000e+00, %5856
  %5859 = select i1 %5857, float %5856, float %5858
  %5860 = fcmp fast oge float %5849, 0.000000e+00
  %5861 = fsub fast float -0.000000e+00, %5851
  %5862 = select i1 %5860, float %5851, float %5861
  br label %5863

; <label>:5863                                    ; preds = %5855, %5838
  %5864 = phi float [ %5859, %5855 ], [ %5848, %5838 ]
  %5865 = phi float [ %5862, %5855 ], [ %5849, %5838 ]
  %5866 = call float @dx.op.dot3.f32(i32 55, float %5864, float %5865, float %5853, float %5864, float %5865, float %5853)  ; Dot3(ax,ay,az,bx,by,bz)
  %5867 = call float @dx.op.unary.f32(i32 25, float %5866)  ; Rsqrt(value)
  %5868 = fmul fast float %5867, %5864
  %5869 = fmul fast float %5867, %5865
  %5870 = fmul fast float %5867, %5853
  %5871 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5872 = extractvalue %dx.types.CBufRet.f32 %5871, 0
  %5873 = extractvalue %dx.types.CBufRet.f32 %5871, 1
  %5874 = extractvalue %dx.types.CBufRet.f32 %5871, 2
  %5875 = fmul fast float %4673, %5868
  %5876 = call float @dx.op.tertiary.f32(i32 46, float %5869, float %4675, float %5875)  ; FMad(a,b,c)
  %5877 = call float @dx.op.tertiary.f32(i32 46, float %5870, float %5872, float %5876)  ; FMad(a,b,c)
  %5878 = fmul fast float %4676, %5868
  %5879 = call float @dx.op.tertiary.f32(i32 46, float %5869, float %4677, float %5878)  ; FMad(a,b,c)
  %5880 = call float @dx.op.tertiary.f32(i32 46, float %5870, float %5873, float %5879)  ; FMad(a,b,c)
  %5881 = fmul fast float %4678, %5868
  %5882 = call float @dx.op.tertiary.f32(i32 46, float %5869, float %4679, float %5881)  ; FMad(a,b,c)
  %5883 = call float @dx.op.tertiary.f32(i32 46, float %5870, float %5874, float %5882)  ; FMad(a,b,c)
  %5884 = fadd fast float %1304, -1.000000e+00
  %5885 = call float @dx.op.unary.f32(i32 7, float %1304)  ; Saturate(value)
  %5886 = fmul fast float %5884, 0x3FC24924A0000000
  %5887 = fadd fast float %5886, -1.000000e+00
  %5888 = fmul fast float %5885, %5887
  %5889 = fadd fast float %5888, 1.000000e+00
  %5890 = fmul fast float %4723, 0x3FA47AE140000000
  %5891 = call float @dx.op.dot3.f32(i32 55, float %254, float %255, float %256, float %5877, float %5880, float %5883)  ; Dot3(ax,ay,az,bx,by,bz)
  %5892 = fmul fast float %5891, 2.000000e+00
  %5893 = fmul fast float %5892, %5877
  %5894 = fmul fast float %5892, %5880
  %5895 = fmul fast float %5892, %5883
  %5896 = fsub fast float %254, %5893
  %5897 = fsub fast float %255, %5894
  %5898 = fsub fast float %256, %5895
  %5899 = call float @dx.op.dot3.f32(i32 55, float %5896, float %5897, float %5898, float %880, float %881, float %882)  ; Dot3(ax,ay,az,bx,by,bz)
  %5900 = fmul fast float %5899, %1318
  %5901 = fadd fast float %5900, 1.000000e+00
  %5902 = call float @dx.op.unary.f32(i32 7, float %5901)  ; Saturate(value)
  %5903 = fmul fast float %5902, %5902
  %5904 = fmul fast float %5903, %5633
  %5905 = fmul fast float %908, 3.906250e-03
  %5906 = fadd fast float %5905, -1.953125e-03
  %5907 = fmul fast float %909, 3.906250e-03
  %5908 = fadd fast float %5907, -1.953125e-03
  %5909 = fmul fast float %914, 3.906250e-03
  %5910 = fadd fast float %5909, -1.953125e-03
  %5911 = fadd fast float %5906, %5877
  %5912 = fadd fast float %5908, %5880
  %5913 = fadd fast float %5910, %5883
  %5914 = call float @dx.op.dot3.f32(i32 55, float %5911, float %5912, float %5913, float %5911, float %5912, float %5913)  ; Dot3(ax,ay,az,bx,by,bz)
  %5915 = call float @dx.op.unary.f32(i32 25, float %5914)  ; Rsqrt(value)
  %5916 = fmul fast float %5915, %5911
  %5917 = fmul fast float %5915, %5912
  %5918 = fmul fast float %5915, %5913
  %5919 = call float @dx.op.binary.f32(i32 35, float %5542, float %5543)  ; FMax(a,b)
  %5920 = call float @dx.op.binary.f32(i32 35, float %5919, float %5544)  ; FMax(a,b)
  %5921 = fcmp fast ogt float %5920, 0.000000e+00
  br i1 %5921, label %5922, label %5952

; <label>:5922                                    ; preds = %5863
  %5923 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5924 = extractvalue %dx.types.CBufRet.f32 %5923, 0
  %5925 = fmul fast float %5924, %5542
  %5926 = fmul fast float %5924, %5543
  %5927 = fmul fast float %5924, %5544
  %5928 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5929 = extractvalue %dx.types.CBufRet.f32 %5928, 0
  %5930 = extractvalue %dx.types.CBufRet.f32 %5923, 1
  %5931 = fmul fast float %5930, %5929
  %5932 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5933 = extractvalue %dx.types.CBufRet.i32 %5932, 1
  %5934 = icmp eq i32 %5933, 0
  br i1 %5934, label %5940, label %5935

; <label>:5935                                    ; preds = %5922
  %5936 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %5937 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %5936, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %5938 = extractvalue %dx.types.ResRet.i32 %5937, 0
  %5939 = bitcast i32 %5938 to float
  br label %5940

; <label>:5940                                    ; preds = %5935, %5922
  %5941 = phi float [ %5939, %5935 ], [ 1.000000e+00, %5922 ]
  %5942 = fmul fast float %5931, %5941
  %5943 = fmul fast float %5925, %5942
  %5944 = fmul fast float %5926, %5942
  %5945 = fmul fast float %5927, %5942
  %5946 = call float @dx.op.binary.f32(i32 35, float %5943, float %5944)  ; FMax(a,b)
  %5947 = call float @dx.op.binary.f32(i32 35, float %5946, float %5945)  ; FMax(a,b)
  %5948 = fadd fast float %5947, 1.000000e+00
  %5949 = fdiv fast float %5943, %5948
  %5950 = fdiv fast float %5944, %5948
  %5951 = fdiv fast float %5945, %5948
  br label %5959

; <label>:5952                                    ; preds = %5863
  %5953 = fcmp fast une float %1303, 1.000000e+00
  %5954 = fcmp fast une float %5904, 1.000000e+00
  %5955 = or i1 %5953, %5954
  %5956 = select i1 %5955, float %1303, float 0.000000e+00
  %5957 = select i1 %5955, float %5904, float 0.000000e+00
  %5958 = select i1 %5955, float 1.000000e+00, float 0.000000e+00
  br label %5959

; <label>:5959                                    ; preds = %5952, %5940
  %5960 = phi float [ %5949, %5940 ], [ %5956, %5952 ]
  %5961 = phi float [ %5950, %5940 ], [ 0.000000e+00, %5952 ]
  %5962 = phi float [ %5951, %5940 ], [ %5957, %5952 ]
  %5963 = phi float [ 0x3FD5C28F60000000, %5940 ], [ %5958, %5952 ]
  %5964 = fcmp fast ogt float %4457, 0.000000e+00
  %5965 = fcmp fast ole float %5704, 0x3FA1111120000000
  %5966 = or i1 %5964, %5965
  br i1 %5966, label %5967, label %5970

; <label>:5967                                    ; preds = %5959
  %5968 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5890)  ; FMin(a,b)
  %5969 = call float @dx.op.binary.f32(i32 35, float %5968, float %4457)  ; FMax(a,b)
  br label %5986

; <label>:5970                                    ; preds = %5959
  %5971 = fadd fast float %908, -5.000000e-01
  %5972 = fmul fast float %5971, 0x3FC1111120000000
  %5973 = fadd fast float %5704, %5972
  %5974 = call float @dx.op.unary.f32(i32 7, float %5973)  ; Saturate(value)
  %5975 = fmul fast float %5974, 0x402EFAE140000000
  %5976 = fadd fast float %5975, 5.000000e-01
  %5977 = call float @dx.op.unary.f32(i32 27, float %5976)  ; Round_ni(value)
  %5978 = fmul fast float %5977, 0x3FB0101020000000
  %5979 = fmul fast float %4723, 5.000000e-01
  %5980 = call float @dx.op.unary.f32(i32 7, float %5979)  ; Saturate(value)
  %5981 = fmul fast float %5980, 0x402EFAE140000000
  %5982 = fadd fast float %5981, 5.000000e-01
  %5983 = call float @dx.op.unary.f32(i32 27, float %5982)  ; Round_ni(value)
  %5984 = fmul fast float %5983, 0x3F70101020000000
  %5985 = fadd fast float %5984, %5978
  br label %5986

; <label>:5986                                    ; preds = %5970, %5967
  %5987 = phi float [ %5969, %5967 ], [ %5985, %5970 ]
  %5988 = phi float [ 0x3FE5555600000000, %5967 ], [ 0.000000e+00, %5970 ]
  %5989 = fmul fast float %4673, %5916
  %5990 = call float @dx.op.tertiary.f32(i32 46, float %5917, float %4676, float %5989)  ; FMad(a,b,c)
  %5991 = call float @dx.op.tertiary.f32(i32 46, float %5918, float %4678, float %5990)  ; FMad(a,b,c)
  %5992 = fmul fast float %4675, %5916
  %5993 = call float @dx.op.tertiary.f32(i32 46, float %5917, float %4677, float %5992)  ; FMad(a,b,c)
  %5994 = call float @dx.op.tertiary.f32(i32 46, float %5918, float %4679, float %5993)  ; FMad(a,b,c)
  %5995 = fmul fast float %5872, %5916
  %5996 = call float @dx.op.tertiary.f32(i32 46, float %5917, float %5873, float %5995)  ; FMad(a,b,c)
  %5997 = call float @dx.op.tertiary.f32(i32 46, float %5918, float %5874, float %5996)  ; FMad(a,b,c)
  %5998 = call float @dx.op.unary.f32(i32 6, float %5991)  ; FAbs(value)
  %5999 = call float @dx.op.unary.f32(i32 6, float %5994)  ; FAbs(value)
  %6000 = fadd fast float %5999, %5998
  %6001 = call float @dx.op.unary.f32(i32 6, float %5997)  ; FAbs(value)
  %6002 = fadd fast float %6000, %6001
  %6003 = fdiv fast float 1.000000e+00, %6002
  %6004 = fmul fast float %6003, %5991
  %6005 = fmul fast float %6003, %5994
  %6006 = fcmp fast ugt float %5997, 0.000000e+00
  br i1 %6006, label %6018, label %6007

; <label>:6007                                    ; preds = %5986
  %6008 = call float @dx.op.unary.f32(i32 6, float %6005)  ; FAbs(value)
  %6009 = call float @dx.op.unary.f32(i32 6, float %6004)  ; FAbs(value)
  %6010 = fsub fast float 1.000000e+00, %6008
  %6011 = fsub fast float 1.000000e+00, %6009
  %6012 = fcmp fast oge float %6004, 0.000000e+00
  %6013 = fsub fast float -0.000000e+00, %6010
  %6014 = select i1 %6012, float %6010, float %6013
  %6015 = fcmp fast oge float %6005, 0.000000e+00
  %6016 = fsub fast float -0.000000e+00, %6011
  %6017 = select i1 %6015, float %6011, float %6016
  br label %6018

; <label>:6018                                    ; preds = %6007, %5986
  %6019 = phi float [ %6014, %6007 ], [ %6004, %5986 ]
  %6020 = phi float [ %6017, %6007 ], [ %6005, %5986 ]
  %6021 = fmul fast float %6019, 5.000000e-01
  %6022 = fmul fast float %6020, 5.000000e-01
  %6023 = fadd fast float %6021, 5.000000e-01
  %6024 = fadd fast float %6022, 5.000000e-01
  %6025 = select i1 %916, float 0x3FD5555560000000, float 0.000000e+00
  %6026 = fcmp fast ogt float %5821, 0.000000e+00
  br i1 %6026, label %6027, label %6037

; <label>:6027                                    ; preds = %6018
  %6028 = call float @dx.op.binary.f32(i32 36, float 3.000000e+00, float %1282)  ; FMin(a,b)
  %6029 = fmul fast float %5821, 0x3F35D867C0000000
  %6030 = fmul fast float %6029, %6028
  %6031 = call float @dx.op.unary.f32(i32 7, float %6030)  ; Saturate(value)
  %6032 = fadd fast float %1282, -1.000000e+00
  %6033 = fmul fast float %6032, 5.000000e-01
  %6034 = call float @dx.op.unary.f32(i32 7, float %6033)  ; Saturate(value)
  %6035 = fmul float %6031, 0x3FDFDFE320000000
  %6036 = fmul float %6034, 0x3FDFDFE320000000
  br label %6037

; <label>:6037                                    ; preds = %6027, %6018
  %6038 = phi float [ %6035, %6027 ], [ 0.000000e+00, %6018 ]
  %6039 = phi float [ %6036, %6027 ], [ 0.000000e+00, %6018 ]
  %6040 = select i1 %6026, float 0x3FE0100E60000000, float 0.000000e+00
  %6041 = fadd fast float %6038, %6040
  %6042 = fadd fast float %5988, %6025
  %6043 = fmul fast float %5889, 7.000000e+00
  %6044 = call float @dx.op.unary.f32(i32 26, float %6043)  ; Round_ne(value)
  %6045 = call float @dx.op.unary.f32(i32 7, float %1303)  ; Saturate(value)
  %6046 = fmul fast float %6045, 0x3FEF5C2900000000
  %6047 = fadd fast float %6044, 0x3F847AE140000000
  %6048 = fadd fast float %6047, %6046
  %6049 = fmul fast float %6048, 1.250000e-01
  %6050 = and i32 %5687, 15728640
  %6051 = icmp eq i32 %6050, 15728640
  br i1 %6051, label %6069, label %6052

; <label>:6052                                    ; preds = %6037
  %6053 = call float @dx.op.unary.f32(i32 6, float %894)  ; FAbs(value)
  %6054 = fmul fast float %6053, 0x3F7B4E81C0000000
  %6055 = fadd fast float %6054, 1.000000e+00
  %6056 = call float @dx.op.unary.f32(i32 23, float %6055)  ; Log(value)
  %6057 = call float @dx.op.unary.f32(i32 7, float %6056)  ; Saturate(value)
  %6058 = fmul fast float %6057, 1.500000e+01
  %6059 = fptoui float %6058 to i32
  %6060 = shl i32 %6059, 16
  %6061 = and i32 %6060, 983040
  %6062 = or i32 %6061, %6050
  %6063 = lshr exact i32 %6062, 16
  %6064 = and i32 %6063, 255
  %6065 = shl i32 %5687, 2
  %6066 = and i32 %6065, 262140
  %6067 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1, %dx.types.ResourceProperties { i32 4107, i32 0 })  ; AnnotateHandle(res,props)  resource: RWByteAddressBuffer
  %6068 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %6067, i32 6, i32 %6066, i32 undef, i32 undef, i32 %6064)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %6069

; <label>:6069                                    ; preds = %6052, %6037
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %5960, float %5961, float %5962, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %5960
  %toon_g = fmul fast float %toon_ratio, %5961
  %toon_b = fmul fast float %toon_ratio, %5962
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float %5963)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 0, float %5839)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 1, float %5840)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 2, float %5841)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 3, float %5987)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 0, float %6023)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 1, float %6024)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 2, float %5601)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 3, float %6042)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 0, float %638)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 1, float %639)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 2, float %3754)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 3, float %6049)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 2, float %6041)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 3, float %6039)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %6070

; <label>:6070                                    ; preds = %6069, %935
  ret void
}

; Function Attrs: nounwind readnone
declare i32 @dx.op.sampleIndex.i32(i32) #1

; Function Attrs: nounwind readnone
declare float @dx.op.loadInput.f32(i32, i32, i32, i8, i32) #1

; Function Attrs: nounwind
declare void @dx.op.storeOutput.f32(i32, i32, i32, i8, float) #0

; Function Attrs: nounwind readnone
declare %dx.types.Handle @dx.op.createHandleFromHeap(i32, i32, i1, i1) #1

; Function Attrs: nounwind readonly
declare %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32, %dx.types.Handle, i32) #2

; Function Attrs: nounwind readnone
declare float @dx.op.unary.f32(i32, float) #1

; Function Attrs: nounwind readnone
declare float @dx.op.binary.f32(i32, float, float) #1

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32, %dx.types.Handle, i32, i32, i32, i32, i32, i32, i32) #2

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
!dx.viewIdState = !{!48}
!dx.entryPoints = !{!49}

!0 = !{!"dxcoob 1.8.2403.34 (c9660a8c0)"}
!1 = !{i32 1, i32 6}
!2 = !{i32 1, i32 8}
!3 = !{!"ps", i32 6, i32 6}
!4 = !{!5, !28, !30, !41}
!5 = !{!6, !8, !9, !11, !13, !14, !15, !16, !17, !18, !19, !20, !21, !23, !24, !26, !27}
!6 = !{i32 0, %"class.Texture2DArray<vector<float, 2> >"* undef, !"", i32 0, i32 0, i32 1, i32 7, i32 0, !7}
!7 = !{i32 0, i32 9}
!8 = !{i32 1, %"class.Texture2D<float>"* undef, !"", i32 0, i32 1, i32 1, i32 2, i32 0, !7}
!9 = !{i32 2, %"class.StructuredBuffer<MemoryBlock>"* undef, !"", i32 0, i32 2, i32 1, i32 12, i32 0, !10}
!10 = !{i32 1, i32 16}
!11 = !{i32 3, %"class.StructuredBuffer<unsigned int>"* undef, !"", i32 0, i32 3, i32 1, i32 12, i32 0, !12}
!12 = !{i32 1, i32 4}
!13 = !{i32 4, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 4, i32 1, i32 11, i32 0, null}
!14 = !{i32 5, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 5, i32 1, i32 2, i32 0, !7}
!15 = !{i32 6, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 6, i32 1, i32 4, i32 0, !7}
!16 = !{i32 7, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 7, i32 1, i32 2, i32 0, !7}
!17 = !{i32 8, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 8, i32 1, i32 2, i32 0, !7}
!18 = !{i32 9, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 9, i32 1, i32 4, i32 0, !7}
!19 = !{i32 10, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 10, i32 1, i32 2, i32 0, !7}
!20 = !{i32 11, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 11, i32 1, i32 11, i32 0, null}
!21 = !{i32 12, %"hostlayout.class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 12, i32 1, i32 12, i32 0, !22}
!22 = !{i32 1, i32 80}
!23 = !{i32 13, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 13, i32 1, i32 12, i32 0, !2}
!24 = !{i32 14, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 14, i32 1, i32 2, i32 0, !25}
!25 = !{i32 0, i32 5}
!26 = !{i32 15, %"class.Texture2D<float>"* undef, !"", i32 0, i32 15, i32 1, i32 2, i32 0, !7}
!27 = !{i32 16, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 16, i32 1, i32 2, i32 0, !25}
!28 = !{!29}
!29 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !40}
!31 = !{i32 0, %hostlayout.SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!32 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!33 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!34 = !{i32 3, %RootConstant* undef, !"", i32 32, i32 0, i32 1, i32 4, null}
!35 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 3, i32 1, i32 96, null}
!36 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 4, i32 1, i32 16, null}
!37 = !{i32 6, %hostlayout.LightInfo* undef, !"", i32 0, i32 5, i32 1, i32 784, null}
!38 = !{i32 7, %hostlayout.VolumetricParams* undef, !"", i32 0, i32 6, i32 1, i32 720, null}
!39 = !{i32 8, %FogParam* undef, !"", i32 0, i32 7, i32 1, i32 208, null}
!40 = !{i32 9, %hostlayout.MesheltShadowControl* undef, !"", i32 0, i32 8, i32 1, i32 144, null}
!41 = !{!42, !43, !44, !45, !46, !47}
!42 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!43 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!44 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!45 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!46 = !{i32 4, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!47 = !{i32 5, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!48 = !{[6 x i32] [i32 4, i32 20, i32 1048575, i32 1048575, i32 0, i32 0]}
!49 = !{void ()* @PS_VisibleGBuffer, !"PS_VisibleGBuffer", !50, !4, !67}
!50 = !{!51, !56, null}
!51 = !{!52, !55}
!52 = !{i32 0, !"SV_Position", i8 9, i8 3, !53, i8 4, i32 1, i8 4, i32 0, i8 0, !54}
!53 = !{i32 0}
!54 = !{i32 3, i32 3}
!55 = !{i32 1, !"SV_SampleIndex", i8 5, i8 12, !53, i8 1, i32 1, i8 1, i32 -1, i8 -1, null}
!56 = !{!57, !59, !61, !63, !65}
!57 = !{i32 0, !"SV_Target", i8 9, i8 16, !53, i8 0, i32 1, i8 4, i32 0, i8 0, !58}
!58 = !{i32 3, i32 15}
!59 = !{i32 1, !"SV_Target", i8 9, i8 16, !60, i8 0, i32 1, i8 4, i32 1, i8 0, !58}
!60 = !{i32 1}
!61 = !{i32 2, !"SV_Target", i8 9, i8 16, !62, i8 0, i32 1, i8 4, i32 2, i8 0, !58}
!62 = !{i32 2}
!63 = !{i32 3, !"SV_Target", i8 9, i8 16, !64, i8 0, i32 1, i8 4, i32 3, i8 0, !58}
!64 = !{i32 3}
!65 = !{i32 4, !"SV_Target", i8 9, i8 16, !66, i8 0, i32 1, i8 4, i32 4, i8 0, !58}
!66 = !{i32 4}
!67 = !{i32 0, i64 1075315000, i32 5, !53}
!68 = !{!69, !71, !73, !74}
!69 = distinct !{!69, !70, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!70 = distinct !{!70, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!71 = distinct !{!71, !72, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!72 = distinct !{!72, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!73 = distinct !{!73, !72, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!74 = distinct !{!74, !72, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!75 = !{!76, !76, i64 0}
!76 = !{!"int", !77, i64 0}
!77 = !{!"omnipotent char", !78, i64 0}
!78 = !{!"Simple C/C++ TBAA"}
!79 = distinct !{!79, !"dx.controlflow.hints", i32 1}
!80 = distinct !{!80, !"dx.controlflow.hints", i32 1}
!81 = distinct !{!81, !"dx.controlflow.hints", i32 1}
!82 = distinct !{!82, !"dx.controlflow.hints", i32 1}
!83 = distinct !{!83, !"dx.controlflow.hints", i32 1}
!84 = distinct !{!84, !"dx.controlflow.hints", i32 1}
!85 = distinct !{!85, !"dx.controlflow.hints", i32 1}
!86 = distinct !{!86, !"dx.controlflow.hints", i32 1}
!87 = distinct !{!87, !"dx.controlflow.hints", i32 1}
!88 = distinct !{!88, !"dx.controlflow.hints", i32 1}
!89 = distinct !{!89, !"dx.controlflow.hints", i32 1}
!90 = distinct !{!90, !"dx.controlflow.hints", i32 1}
