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
; shader hash: 3af65f4a3e5d3a7ee4b1a1146999279f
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
; MesheltShadowControl              cbuffer      NA          NA     CB9            cb9     1
; PointWrap                         sampler      NA          NA      S0     s0,space32     1
; BilinearWrap                      sampler      NA          NA      S1     s4,space32     1
; BilinearClamp                     sampler      NA          NA      S2     s5,space32     1
; TrilinearClamp                    sampler      NA          NA      S3     s9,space32     1
; AutomaticWrap                     sampler      NA          NA      S4             s0     1
; AutomaticBorder                   sampler      NA          NA      S5             s1     1
; BlueNoise16                       texture     f32     2darray      T0             t0     1
; ReadonlyDepth                     texture     f32          2d      T1             t1     1
; BindlessBuffer                    texture  struct         r/o      T2             t2     1
; bindlessBuffer                    texture    byte         r/o      T3      t0,space1unbounded
; bindlessTexture1D                 texture     f32          1d      T4      t0,space2unbounded
; bindlessTexture2D                 texture     f32          2d      T5      t0,space4unbounded
; bindlessTexture2DArray            texture     f32     2darray      T6      t0,space5unbounded
; bindlessTexture3D                 texture     f32          3d      T7      t0,space6unbounded
; WhitePtSrv                        texture    byte         r/o      T8             t3     1
; SolidGBufferNormalRoughnessSRV    texture     f32          2d      T9             t4     1
; AerialPerspectiveTexture          texture     f32          3d     T10             t5     1
; AtmosphereTransmittanceCopiedTexture   texture     f32          2d     T11             t6     1
; BlurredSolid                      texture     f32          2d     T12             t7     1
; VolumetricFogTexture              texture     f32          3d     T13             t8     1
; RE_SceneColorTex                  texture     f32          2d     T14             t9     1
; DeferredTexturingTransformedBufferSRV   texture    byte         r/o     T15            t10     1
; Instances                         texture  struct         r/o     T16            t11     1
; CulledMeshlet                     texture  struct         r/o     T17            t12     1
; VisibilityBuffer                  texture     u32          2d     T18            t13     1
; MaterialID                        texture     f32          2d     T19            t14     1
; DeferredIndexSRV                  texture     u32          2d     T20            t15     1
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
%struct.ByteAddressBuffer = type { i32 }
%"class.Texture1D<vector<float, 4> >" = type { <4 x float>, %"class.Texture1D<vector<float, 4> >::mips_type" }
%"class.Texture1D<vector<float, 4> >::mips_type" = type { i32 }
%"class.Texture2D<vector<float, 4> >" = type { <4 x float>, %"class.Texture2D<vector<float, 4> >::mips_type" }
%"class.Texture2D<vector<float, 4> >::mips_type" = type { i32 }
%"class.Texture2DArray<vector<float, 4> >" = type { <4 x float>, %"class.Texture2DArray<vector<float, 4> >::mips_type" }
%"class.Texture2DArray<vector<float, 4> >::mips_type" = type { i32 }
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

define void @PS_VisibleGBuffer() {
  %1 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 1, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %2 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 20, i32 15, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %3 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 19, i32 14, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %4 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 18, i32 13, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %5 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 17, i32 12, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %6 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 16, i32 11, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %7 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 15, i32 10, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %8 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 14, i32 9, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %9 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 13, i32 8, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %10 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 12, i32 7, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %11 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 11, i32 6, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %12 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 10, i32 5, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %13 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 9, i32 4, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %14 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 8, i32 3, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %15 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 2, i32 2, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %16 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 1, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %17 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %18 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 5, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %19 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 4, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %20 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 3, i32 9, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %21 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 2, i32 5, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %22 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 1, i32 4, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %23 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 3, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %24 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 9, i32 9, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %25 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 8, i32 8, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %26 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 7, i32 7, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %27 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 6, i32 6, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %28 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 5, i32 5, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %29 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 4, i32 4, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %30 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 3, i32 3, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %31 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 2, i32 2, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %32 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 1, i32 1, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %33 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 2, i32 0, i32 0, i1 false)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %34 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %35 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %36 = call i32 @dx.op.sampleIndex.i32(i32 90)  ; SampleIndex()
  %37 = alloca [4 x i32], align 4
  %38 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %24, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %39 = extractvalue %dx.types.CBufRet.i32 %38, 0
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %81, label %41

; <label>:41                                      ; preds = %0
  %42 = call float @dx.op.unary.f32(i32 22, float %34)  ; Frc(value)
  %43 = call float @dx.op.unary.f32(i32 22, float %35)  ; Frc(value)
  %44 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %45 = extractvalue %dx.types.CBufRet.f32 %44, 2
  %46 = extractvalue %dx.types.CBufRet.f32 %44, 3
  %47 = fmul fast float %34, 2.000000e+00
  %48 = fmul fast float %47, %45
  %49 = fmul fast float %35, 2.000000e+00
  %50 = fmul fast float %49, %46
  %51 = call float @dx.op.unary.f32(i32 27, float %48)  ; Round_ni(value)
  %52 = call float @dx.op.unary.f32(i32 27, float %50)  ; Round_ni(value)
  %53 = extractvalue %dx.types.CBufRet.f32 %44, 0
  %54 = extractvalue %dx.types.CBufRet.f32 %44, 1
  %55 = fmul fast float %53, 5.000000e-01
  %56 = fmul fast float %54, 5.000000e-01
  %57 = fdiv fast float %34, %55
  %58 = fdiv fast float %35, %56
  %59 = fsub fast float -0.000000e+00, %57
  %60 = fsub fast float -0.000000e+00, %58
  %61 = fcmp fast oge float %57, %59
  %62 = fcmp fast oge float %58, %60
  %63 = call float @dx.op.unary.f32(i32 6, float %57)  ; FAbs(value)
  %64 = call float @dx.op.unary.f32(i32 6, float %58)  ; FAbs(value)
  %65 = call float @dx.op.unary.f32(i32 22, float %63)  ; Frc(value)
  %66 = call float @dx.op.unary.f32(i32 22, float %64)  ; Frc(value)
  %67 = fsub fast float -0.000000e+00, %65
  %68 = fsub fast float -0.000000e+00, %66
  %69 = select i1 %61, float %65, float %67
  %70 = select i1 %62, float %66, float %68
  %71 = fmul fast float %69, %55
  %72 = fmul fast float %70, %56
  %73 = call float @dx.op.unary.f32(i32 27, float %71)  ; Round_ni(value)
  %74 = call float @dx.op.unary.f32(i32 27, float %72)  ; Round_ni(value)
  %75 = fmul fast float %73, 2.000000e+00
  %76 = fmul fast float %74, 2.000000e+00
  %77 = fadd fast float %51, %42
  %78 = fadd fast float %77, %75
  %79 = fadd fast float %52, %43
  %80 = fadd fast float %79, %76
  br label %81

; <label>:81                                      ; preds = %41, %0
  %82 = phi float [ %78, %41 ], [ %34, %0 ]
  %83 = phi float [ %80, %41 ], [ %35, %0 ]
  %84 = extractvalue %dx.types.CBufRet.i32 %38, 1
  %85 = icmp eq i32 %84, 0
  br i1 %85, label %99, label %86

; <label>:86                                      ; preds = %81
  %87 = call float @dx.op.unary.f32(i32 27, float %82)  ; Round_ni(value)
  %88 = call float @dx.op.unary.f32(i32 27, float %83)  ; Round_ni(value)
  %89 = fmul fast float %87, 2.000000e+00
  %90 = fmul fast float %88, 2.000000e+00
  %91 = and i32 %36, 1
  %92 = icmp ne i32 %91, 0
  %93 = select i1 %92, float 1.500000e+00, float 5.000000e-01
  %94 = fadd float %93, %89
  %95 = and i32 %36, 2
  %96 = icmp ne i32 %95, 0
  %97 = select i1 %96, float 1.500000e+00, float 5.000000e-01
  %98 = fadd float %97, %90
  br label %99

; <label>:99                                      ; preds = %86, %81
  %100 = phi float [ %82, %81 ], [ %94, %86 ]
  %101 = phi float [ %83, %81 ], [ %98, %86 ]
  %102 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %103 = extractvalue %dx.types.CBufRet.f32 %102, 0
  %104 = extractvalue %dx.types.CBufRet.f32 %102, 1
  %105 = fadd fast float %103, -1.000000e+00
  %106 = fadd fast float %104, -1.000000e+00
  %107 = call float @dx.op.binary.f32(i32 36, float %100, float %105)  ; FMin(a,b)
  %108 = call float @dx.op.binary.f32(i32 36, float %101, float %106)  ; FMin(a,b)
  %109 = fptosi float %107 to i32
  %110 = fptosi float %108 to i32
  %111 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %4, i32 0, i32 %109, i32 %110, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %112 = extractvalue %dx.types.ResRet.i32 %111, 0
  %113 = extractvalue %dx.types.ResRet.i32 %111, 1
  %114 = fptosi float %100 to i32
  %115 = fptosi float %101 to i32
  %116 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %2, i32 0, i32 %114, i32 %115, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %117 = extractvalue %dx.types.ResRet.i32 %116, 0
  %118 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %3, i32 0, i32 %109, i32 %110, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %119 = extractvalue %dx.types.ResRet.f32 %118, 0
  %120 = fmul fast float %119, 6.553500e+04
  %121 = call float @dx.op.unary.f32(i32 26, float %120)  ; Round_ne(value)
  %122 = fptoui float %121 to i32
  %123 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %30, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %124 = extractvalue %dx.types.CBufRet.i32 %123, 0
  %125 = icmp ne i32 %122, %124
  %126 = select i1 %125, i32 -1, i32 %112
  %127 = call i32 @dx.op.quadOp.i32(i32 123, i32 %126, i8 2)  ; QuadOp(value,op)
  %128 = call i32 @dx.op.quadOp.i32(i32 123, i32 %126, i8 1)  ; QuadOp(value,op)
  %129 = call i32 @dx.op.quadOp.i32(i32 123, i32 %126, i8 0)  ; QuadOp(value,op)
  %130 = call i32 @dx.op.binary.i32(i32 40, i32 %129, i32 %128)  ; UMin(a,b)
  %131 = call i32 @dx.op.binary.i32(i32 40, i32 %130, i32 %127)  ; UMin(a,b)
  %132 = call i32 @dx.op.quadOp.i32(i32 123, i32 %117, i8 2)  ; QuadOp(value,op)
  %133 = call i32 @dx.op.quadOp.i32(i32 123, i32 %117, i8 1)  ; QuadOp(value,op)
  %134 = call i32 @dx.op.quadOp.i32(i32 123, i32 %117, i8 0)  ; QuadOp(value,op)
  %135 = call i32 @dx.op.binary.i32(i32 40, i32 %134, i32 %133)  ; UMin(a,b)
  %136 = call i32 @dx.op.binary.i32(i32 40, i32 %135, i32 %132)  ; UMin(a,b)
  %137 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %126, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %138 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %117, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %139 = icmp eq i32 %126, -1
  %140 = select i1 %139, i32 %131, i32 %126
  %141 = select i1 %139, i32 %136, i32 %117
  %142 = icmp eq i32 %140, -1
  %143 = select i1 %142, i32 %137, i32 %140
  %144 = select i1 %142, i32 %138, i32 %141
  %145 = lshr i32 %143, 7
  %146 = and i32 %143, 127
  %147 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %5, i32 %145, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %148 = extractvalue %dx.types.ResRet.i32 %147, 0
  %149 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %5, i32 %145, i32 4, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %150 = extractvalue %dx.types.ResRet.i32 %149, 0
  %151 = and i32 %148, 16777215
  %152 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %151, i32 48, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %153 = extractvalue %dx.types.ResRet.i32 %152, 0
  %154 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %151, i32 52, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %155 = extractvalue %dx.types.ResRet.i32 %154, 0
  %156 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %151, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %157 = extractvalue %dx.types.ResRet.i32 %156, 0
  %158 = add i32 %153, 0
  %159 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 3, i32 %158, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %160 = shl i32 %150, 2
  %161 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %160, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %162 = extractvalue %dx.types.ResRet.i32 %161, 3
  %163 = lshr i32 %162, 16
  %164 = and i32 %163, 255
  %165 = add nuw nsw i32 %164, 1
  %166 = lshr i32 %165, 1
  %167 = shl nuw nsw i32 %166, 4
  %168 = add i32 %167, %155
  %169 = lshr i32 %168, 4
  %170 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %169, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %171 = extractvalue %dx.types.ResRet.i32 %170, 0
  %172 = extractvalue %dx.types.ResRet.i32 %170, 2
  %173 = and i32 %163, 1
  %174 = icmp ne i32 %173, 0
  %175 = select i1 %174, i32 %171, i32 %172
  %176 = bitcast i32 %113 to float
  %177 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %178 = extractvalue %dx.types.CBufRet.f32 %177, 2
  %179 = extractvalue %dx.types.CBufRet.f32 %177, 3
  %180 = fmul fast float %100, 2.000000e+00
  %181 = fmul fast float %180, %178
  %182 = fmul fast float %101, 2.000000e+00
  %183 = fmul fast float %182, %179
  %184 = fadd fast float %181, -1.000000e+00
  %185 = fsub fast float 1.000000e+00, %183
  %186 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %187 = extractvalue %dx.types.CBufRet.f32 %186, 0
  %188 = extractvalue %dx.types.CBufRet.f32 %186, 1
  %189 = extractvalue %dx.types.CBufRet.f32 %186, 2
  %190 = extractvalue %dx.types.CBufRet.f32 %186, 3
  %191 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %192 = extractvalue %dx.types.CBufRet.f32 %191, 0
  %193 = extractvalue %dx.types.CBufRet.f32 %191, 1
  %194 = extractvalue %dx.types.CBufRet.f32 %191, 2
  %195 = extractvalue %dx.types.CBufRet.f32 %191, 3
  %196 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %197 = extractvalue %dx.types.CBufRet.f32 %196, 0
  %198 = extractvalue %dx.types.CBufRet.f32 %196, 1
  %199 = extractvalue %dx.types.CBufRet.f32 %196, 2
  %200 = extractvalue %dx.types.CBufRet.f32 %196, 3
  %201 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %202 = extractvalue %dx.types.CBufRet.f32 %201, 0
  %203 = extractvalue %dx.types.CBufRet.f32 %201, 1
  %204 = extractvalue %dx.types.CBufRet.f32 %201, 2
  %205 = extractvalue %dx.types.CBufRet.f32 %201, 3
  %206 = fmul fast float %184, %187
  %207 = call float @dx.op.tertiary.f32(i32 46, float %185, float %192, float %206)  ; FMad(a,b,c)
  %208 = call float @dx.op.tertiary.f32(i32 46, float %176, float %197, float %207)  ; FMad(a,b,c)
  %209 = fadd fast float %208, %202
  %210 = fmul fast float %184, %188
  %211 = call float @dx.op.tertiary.f32(i32 46, float %185, float %193, float %210)  ; FMad(a,b,c)
  %212 = call float @dx.op.tertiary.f32(i32 46, float %176, float %198, float %211)  ; FMad(a,b,c)
  %213 = fadd fast float %212, %203
  %214 = fmul fast float %184, %189
  %215 = call float @dx.op.tertiary.f32(i32 46, float %185, float %194, float %214)  ; FMad(a,b,c)
  %216 = call float @dx.op.tertiary.f32(i32 46, float %176, float %199, float %215)  ; FMad(a,b,c)
  %217 = fadd fast float %216, %204
  %218 = fmul fast float %184, %190
  %219 = call float @dx.op.tertiary.f32(i32 46, float %185, float %195, float %218)  ; FMad(a,b,c)
  %220 = call float @dx.op.tertiary.f32(i32 46, float %176, float %200, float %219)  ; FMad(a,b,c)
  %221 = fadd fast float %220, %205
  %222 = fdiv fast float 1.000000e+00, %221
  %223 = fmul fast float %222, %209
  %224 = fmul fast float %222, %213
  %225 = fmul fast float %222, %217
  %226 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %227 = extractvalue %dx.types.CBufRet.f32 %226, 3
  %228 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %229 = extractvalue %dx.types.CBufRet.f32 %228, 3
  %230 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %231 = extractvalue %dx.types.CBufRet.f32 %230, 3
  %232 = fsub fast float %223, %227
  %233 = fsub fast float %224, %229
  %234 = fsub fast float %225, %231
  %235 = call float @dx.op.dot3.f32(i32 55, float %232, float %233, float %234, float %232, float %233, float %234)  ; Dot3(ax,ay,az,bx,by,bz)
  %236 = call float @dx.op.unary.f32(i32 25, float %235)  ; Rsqrt(value)
  %237 = fmul fast float %236, %232
  %238 = fmul fast float %236, %233
  %239 = fmul fast float %234, %236
  %240 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %160, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %241 = extractvalue %dx.types.ResRet.i32 %240, 3
  %242 = add i32 %160, 16
  %243 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %242, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %244 = extractvalue %dx.types.ResRet.i32 %243, 3
  %245 = and i32 %241, 255
  %246 = lshr i32 %241, 8
  %247 = and i32 %246, 255
  %248 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %249 = extractvalue %dx.types.CBufRet.f32 %248, 2
  %250 = extractvalue %dx.types.CBufRet.f32 %248, 3
  %251 = fmul fast float %180, %249
  %252 = fmul fast float %182, %250
  %253 = add i32 %160, 32
  %254 = mul nuw nsw i32 %146, 3
  %255 = add i32 %253, %254
  %256 = and i32 %255, -4
  %257 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %256, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %258 = extractvalue %dx.types.ResRet.i32 %257, 0
  %259 = extractvalue %dx.types.ResRet.i32 %257, 1
  %260 = shl i32 %255, 3
  %261 = and i32 %260, 24
  %262 = lshr i32 %258, %261
  %263 = and i32 %262, 127
  %264 = add i32 %255, 1
  %265 = and i32 %264, 3
  %266 = icmp eq i32 %265, 0
  %267 = select i1 %266, i32 %259, i32 %258
  %268 = shl nuw nsw i32 %265, 3
  %269 = lshr i32 %267, %268
  %270 = and i32 %269, 127
  %271 = add i32 %255, 2
  %272 = and i32 %271, 3
  %273 = icmp eq i32 %272, 0
  %274 = select i1 %273, i32 %259, i32 %267
  %275 = shl nuw nsw i32 %272, 3
  %276 = lshr i32 %274, %275
  %277 = and i32 %276, 127
  %278 = mul nuw nsw i32 %247, 3
  %279 = add nuw nsw i32 %278, 3
  %280 = and i32 %279, 2044
  %281 = add i32 %280, %253
  %282 = mul i32 %144, 48
  %283 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7, i32 %282, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %284 = extractvalue %dx.types.ResRet.i32 %283, 0
  %285 = extractvalue %dx.types.ResRet.i32 %283, 1
  %286 = extractvalue %dx.types.ResRet.i32 %283, 2
  %287 = extractvalue %dx.types.ResRet.i32 %283, 3
  %288 = and i32 %284, 65535
  %289 = call float @dx.op.legacyF16ToF32(i32 131, i32 %288)  ; LegacyF16ToF32(value)
  %290 = lshr i32 %284, 16
  %291 = call float @dx.op.legacyF16ToF32(i32 131, i32 %290)  ; LegacyF16ToF32(value)
  %292 = bitcast i32 %285 to float
  %293 = shl i32 %286, 6
  %294 = and i32 %293, 65472
  %295 = call float @dx.op.legacyF16ToF32(i32 131, i32 %294)  ; LegacyF16ToF32(value)
  %296 = lshr i32 %286, 4
  %297 = and i32 %296, 65472
  %298 = call float @dx.op.legacyF16ToF32(i32 131, i32 %297)  ; LegacyF16ToF32(value)
  %299 = lshr i32 %286, 20
  %300 = shl nuw nsw i32 %299, 4
  %301 = call float @dx.op.legacyF16ToF32(i32 131, i32 %300)  ; LegacyF16ToF32(value)
  %302 = fadd fast float %295, %289
  %303 = fadd fast float %298, %291
  %304 = fadd fast float %301, %292
  %305 = and i32 %287, 1023
  %306 = uitofp i32 %305 to float
  %307 = lshr i32 %287, 10
  %308 = and i32 %307, 1023
  %309 = uitofp i32 %308 to float
  %310 = lshr i32 %287, 20
  %311 = uitofp i32 %310 to float
  %312 = fadd fast float %306, -5.120000e+02
  %313 = fadd fast float %309, -5.120000e+02
  %314 = fadd fast float %311, -5.120000e+02
  %315 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %316 = extractvalue %dx.types.CBufRet.f32 %315, 3
  %317 = fsub fast float %292, %316
  %318 = extractvalue %dx.types.CBufRet.f32 %315, 1
  %319 = fdiv fast float %317, %318
  %320 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %321 = extractvalue %dx.types.CBufRet.f32 %320, 2
  %322 = fmul fast float %321, %319
  %323 = fsub fast float %289, %322
  %324 = extractvalue %dx.types.CBufRet.f32 %320, 0
  %325 = fdiv fast float %323, %324
  %326 = extractvalue %dx.types.CBufRet.f32 %320, 3
  %327 = fmul fast float %326, %319
  %328 = fsub fast float %291, %327
  %329 = extractvalue %dx.types.CBufRet.f32 %320, 1
  %330 = fdiv fast float %328, %329
  %331 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %332 = extractvalue %dx.types.CBufRet.f32 %331, 0
  %333 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %334 = extractvalue %dx.types.CBufRet.f32 %333, 0
  %335 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %336 = extractvalue %dx.types.CBufRet.f32 %335, 0
  %337 = extractvalue %dx.types.CBufRet.f32 %331, 1
  %338 = extractvalue %dx.types.CBufRet.f32 %333, 1
  %339 = extractvalue %dx.types.CBufRet.f32 %335, 1
  %340 = extractvalue %dx.types.CBufRet.f32 %331, 2
  %341 = extractvalue %dx.types.CBufRet.f32 %333, 2
  %342 = extractvalue %dx.types.CBufRet.f32 %335, 2
  %343 = extractvalue %dx.types.CBufRet.f32 %331, 3
  %344 = extractvalue %dx.types.CBufRet.f32 %333, 3
  %345 = extractvalue %dx.types.CBufRet.f32 %335, 3
  %346 = fmul fast float %332, %325
  %347 = call float @dx.op.tertiary.f32(i32 46, float %330, float %337, float %346)  ; FMad(a,b,c)
  %348 = call float @dx.op.tertiary.f32(i32 46, float %319, float %340, float %347)  ; FMad(a,b,c)
  %349 = fadd fast float %348, %343
  %350 = fmul fast float %334, %325
  %351 = call float @dx.op.tertiary.f32(i32 46, float %330, float %338, float %350)  ; FMad(a,b,c)
  %352 = call float @dx.op.tertiary.f32(i32 46, float %319, float %341, float %351)  ; FMad(a,b,c)
  %353 = fadd fast float %352, %344
  %354 = fmul fast float %336, %325
  %355 = call float @dx.op.tertiary.f32(i32 46, float %330, float %339, float %354)  ; FMad(a,b,c)
  %356 = call float @dx.op.tertiary.f32(i32 46, float %319, float %342, float %355)  ; FMad(a,b,c)
  %357 = fadd fast float %356, %345
  %358 = add i32 %282, 16
  %359 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7, i32 %358, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %360 = extractvalue %dx.types.ResRet.i32 %359, 0
  %361 = extractvalue %dx.types.ResRet.i32 %359, 1
  %362 = extractvalue %dx.types.ResRet.i32 %359, 2
  %363 = extractvalue %dx.types.ResRet.i32 %359, 3
  %364 = and i32 %360, 65535
  %365 = call float @dx.op.legacyF16ToF32(i32 131, i32 %364)  ; LegacyF16ToF32(value)
  %366 = lshr i32 %360, 16
  %367 = call float @dx.op.legacyF16ToF32(i32 131, i32 %366)  ; LegacyF16ToF32(value)
  %368 = bitcast i32 %361 to float
  %369 = shl i32 %362, 6
  %370 = and i32 %369, 65472
  %371 = call float @dx.op.legacyF16ToF32(i32 131, i32 %370)  ; LegacyF16ToF32(value)
  %372 = lshr i32 %362, 4
  %373 = and i32 %372, 65472
  %374 = call float @dx.op.legacyF16ToF32(i32 131, i32 %373)  ; LegacyF16ToF32(value)
  %375 = lshr i32 %362, 20
  %376 = shl nuw nsw i32 %375, 4
  %377 = call float @dx.op.legacyF16ToF32(i32 131, i32 %376)  ; LegacyF16ToF32(value)
  %378 = fadd fast float %371, %365
  %379 = fadd fast float %374, %367
  %380 = fadd fast float %377, %368
  %381 = and i32 %363, 1023
  %382 = uitofp i32 %381 to float
  %383 = lshr i32 %363, 10
  %384 = and i32 %383, 1023
  %385 = uitofp i32 %384 to float
  %386 = lshr i32 %363, 20
  %387 = uitofp i32 %386 to float
  %388 = fadd fast float %382, -5.120000e+02
  %389 = fadd fast float %385, -5.120000e+02
  %390 = fadd fast float %387, -5.120000e+02
  %391 = fsub fast float %368, %316
  %392 = fdiv fast float %391, %318
  %393 = fmul fast float %321, %392
  %394 = fsub fast float %365, %393
  %395 = fdiv fast float %394, %324
  %396 = fmul fast float %326, %392
  %397 = fsub fast float %367, %396
  %398 = fdiv fast float %397, %329
  %399 = fmul fast float %332, %395
  %400 = call float @dx.op.tertiary.f32(i32 46, float %398, float %337, float %399)  ; FMad(a,b,c)
  %401 = call float @dx.op.tertiary.f32(i32 46, float %392, float %340, float %400)  ; FMad(a,b,c)
  %402 = fadd fast float %401, %343
  %403 = fmul fast float %334, %395
  %404 = call float @dx.op.tertiary.f32(i32 46, float %398, float %338, float %403)  ; FMad(a,b,c)
  %405 = call float @dx.op.tertiary.f32(i32 46, float %392, float %341, float %404)  ; FMad(a,b,c)
  %406 = fadd fast float %405, %344
  %407 = fmul fast float %336, %395
  %408 = call float @dx.op.tertiary.f32(i32 46, float %398, float %339, float %407)  ; FMad(a,b,c)
  %409 = call float @dx.op.tertiary.f32(i32 46, float %392, float %342, float %408)  ; FMad(a,b,c)
  %410 = fadd fast float %409, %345
  %411 = add i32 %282, 32
  %412 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7, i32 %411, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %413 = extractvalue %dx.types.ResRet.i32 %412, 0
  %414 = extractvalue %dx.types.ResRet.i32 %412, 1
  %415 = extractvalue %dx.types.ResRet.i32 %412, 2
  %416 = extractvalue %dx.types.ResRet.i32 %412, 3
  %417 = and i32 %413, 65535
  %418 = call float @dx.op.legacyF16ToF32(i32 131, i32 %417)  ; LegacyF16ToF32(value)
  %419 = lshr i32 %413, 16
  %420 = call float @dx.op.legacyF16ToF32(i32 131, i32 %419)  ; LegacyF16ToF32(value)
  %421 = bitcast i32 %414 to float
  %422 = shl i32 %415, 6
  %423 = and i32 %422, 65472
  %424 = call float @dx.op.legacyF16ToF32(i32 131, i32 %423)  ; LegacyF16ToF32(value)
  %425 = lshr i32 %415, 4
  %426 = and i32 %425, 65472
  %427 = call float @dx.op.legacyF16ToF32(i32 131, i32 %426)  ; LegacyF16ToF32(value)
  %428 = lshr i32 %415, 20
  %429 = shl nuw nsw i32 %428, 4
  %430 = call float @dx.op.legacyF16ToF32(i32 131, i32 %429)  ; LegacyF16ToF32(value)
  %431 = fadd fast float %424, %418
  %432 = fadd fast float %427, %420
  %433 = fadd fast float %430, %421
  %434 = and i32 %416, 1023
  %435 = uitofp i32 %434 to float
  %436 = lshr i32 %416, 10
  %437 = and i32 %436, 1023
  %438 = uitofp i32 %437 to float
  %439 = lshr i32 %416, 20
  %440 = uitofp i32 %439 to float
  %441 = fadd fast float %435, -5.120000e+02
  %442 = fadd fast float %438, -5.120000e+02
  %443 = fadd fast float %440, -5.120000e+02
  %444 = fsub fast float %421, %316
  %445 = fdiv fast float %444, %318
  %446 = fmul fast float %321, %445
  %447 = fsub fast float %418, %446
  %448 = fdiv fast float %447, %324
  %449 = fmul fast float %326, %445
  %450 = fsub fast float %420, %449
  %451 = fdiv fast float %450, %329
  %452 = fmul fast float %332, %448
  %453 = call float @dx.op.tertiary.f32(i32 46, float %451, float %337, float %452)  ; FMad(a,b,c)
  %454 = call float @dx.op.tertiary.f32(i32 46, float %445, float %340, float %453)  ; FMad(a,b,c)
  %455 = fadd fast float %454, %343
  %456 = fmul fast float %334, %448
  %457 = call float @dx.op.tertiary.f32(i32 46, float %451, float %338, float %456)  ; FMad(a,b,c)
  %458 = call float @dx.op.tertiary.f32(i32 46, float %445, float %341, float %457)  ; FMad(a,b,c)
  %459 = fadd fast float %458, %344
  %460 = fmul fast float %336, %448
  %461 = call float @dx.op.tertiary.f32(i32 46, float %451, float %339, float %460)  ; FMad(a,b,c)
  %462 = call float @dx.op.tertiary.f32(i32 46, float %445, float %342, float %461)  ; FMad(a,b,c)
  %463 = fadd fast float %462, %345
  %464 = fadd fast float %251, -1.000000e+00
  %465 = fsub fast float 1.000000e+00, %252
  %466 = fdiv fast float 1.000000e+00, %292
  %467 = fdiv fast float 1.000000e+00, %368
  %468 = fdiv fast float 1.000000e+00, %421
  %469 = fmul fast float %466, %289
  %470 = fmul fast float %466, %291
  %471 = fmul fast float %467, %365
  %472 = fmul fast float %467, %367
  %473 = fmul fast float %468, %418
  %474 = fmul fast float %468, %420
  %475 = fsub fast float %473, %471
  %476 = fsub fast float %474, %472
  %477 = fsub fast float %469, %471
  %478 = fsub fast float %470, %472
  %479 = fmul fast float %475, %478
  %480 = fmul fast float %476, %477
  %481 = fsub fast float %479, %480
  %482 = fdiv fast float 1.000000e+00, %481
  %483 = fsub fast float %472, %474
  %484 = fsub fast float %474, %470
  %485 = fmul fast float %482, %466
  %486 = fmul fast float %485, %483
  %487 = fmul fast float %482, %467
  %488 = fmul fast float %487, %484
  %489 = fmul fast float %482, %468
  %490 = fmul fast float %489, %478
  %491 = fsub fast float %469, %473
  %492 = fsub fast float %471, %469
  %493 = fmul fast float %485, %475
  %494 = fmul fast float %487, %491
  %495 = fmul fast float %489, %492
  %496 = call float @dx.op.dot3.f32(i32 55, float %486, float %488, float %490, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %497 = call float @dx.op.dot3.f32(i32 55, float %493, float %494, float %495, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %498 = fsub fast float %464, %469
  %499 = fsub fast float %465, %470
  %500 = fsub fast float %464, %471
  %501 = fsub fast float %465, %472
  %502 = fsub fast float %464, %473
  %503 = fsub fast float %465, %474
  %504 = call float @dx.op.unary.f32(i32 6, float %498)  ; FAbs(value)
  %505 = call float @dx.op.unary.f32(i32 6, float %499)  ; FAbs(value)
  %506 = fadd fast float %505, %504
  %507 = call float @dx.op.unary.f32(i32 6, float %500)  ; FAbs(value)
  %508 = call float @dx.op.unary.f32(i32 6, float %501)  ; FAbs(value)
  %509 = fadd fast float %508, %507
  %510 = call float @dx.op.unary.f32(i32 6, float %502)  ; FAbs(value)
  %511 = call float @dx.op.unary.f32(i32 6, float %503)  ; FAbs(value)
  %512 = fadd fast float %511, %510
  %513 = fcmp fast olt float %506, %509
  %514 = fcmp fast olt float %506, %512
  %515 = and i1 %513, %514
  br i1 %515, label %519, label %516

; <label>:516                                     ; preds = %99
  %517 = fcmp fast olt float %509, %512
  br i1 %517, label %519, label %518

; <label>:518                                     ; preds = %516
  br label %519

; <label>:519                                     ; preds = %518, %516, %99
  %520 = phi float [ 0.000000e+00, %518 ], [ %466, %99 ], [ 0.000000e+00, %516 ]
  %521 = phi float [ 0.000000e+00, %518 ], [ 0.000000e+00, %99 ], [ %467, %516 ]
  %522 = phi float [ %468, %518 ], [ 0.000000e+00, %99 ], [ 0.000000e+00, %516 ]
  %523 = phi float [ %473, %518 ], [ %469, %99 ], [ %471, %516 ]
  %524 = phi float [ %474, %518 ], [ %470, %99 ], [ %472, %516 ]
  %525 = fsub float %465, %524
  %526 = fsub float %464, %523
  %527 = call float @dx.op.dot3.f32(i32 55, float %520, float %521, float %522, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %528 = fmul fast float %526, %496
  %529 = fadd fast float %527, %528
  %530 = fmul fast float %525, %497
  %531 = fadd fast float %529, %530
  %532 = fdiv fast float 1.000000e+00, %531
  %533 = fmul fast float %526, %486
  %534 = fadd fast float %533, %520
  %535 = fmul fast float %525, %493
  %536 = fadd fast float %534, %535
  %537 = fmul fast float %536, %532
  %538 = fmul fast float %526, %488
  %539 = fadd fast float %538, %521
  %540 = fmul fast float %525, %494
  %541 = fadd fast float %539, %540
  %542 = fmul fast float %541, %532
  %543 = fmul fast float %526, %490
  %544 = fadd fast float %543, %522
  %545 = fmul fast float %525, %495
  %546 = fadd fast float %544, %545
  %547 = fmul fast float %546, %532
  %548 = fsub fast float %401, %348
  %549 = fsub fast float %405, %352
  %550 = fsub fast float %409, %356
  %551 = fptrunc float %548 to half
  %552 = fptrunc float %549 to half
  %553 = fptrunc float %550 to half
  %554 = fsub fast float %454, %348
  %555 = fsub fast float %458, %352
  %556 = fsub fast float %462, %356
  %557 = fptrunc float %554 to half
  %558 = fptrunc float %555 to half
  %559 = fptrunc float %556 to half
  %560 = call float @dx.op.dot3.f32(i32 55, float %349, float %402, float %455, float %537, float %542, float %547)  ; Dot3(ax,ay,az,bx,by,bz)
  %561 = call float @dx.op.dot3.f32(i32 55, float %353, float %406, float %459, float %537, float %542, float %547)  ; Dot3(ax,ay,az,bx,by,bz)
  %562 = call float @dx.op.dot3.f32(i32 55, float %357, float %410, float %463, float %537, float %542, float %547)  ; Dot3(ax,ay,az,bx,by,bz)
  %563 = and i32 %244, 12288
  %564 = icmp eq i32 %563, 0
  br i1 %564, label %565, label %569

; <label>:565                                     ; preds = %519
  %566 = mul nuw nsw i32 %245, 6
  %567 = add nuw nsw i32 %566, 2
  %568 = and i32 %567, 4092
  br label %577

; <label>:569                                     ; preds = %519
  %570 = icmp eq i32 %563, 4096
  br i1 %570, label %571, label %573

; <label>:571                                     ; preds = %569
  %572 = shl nuw nsw i32 %245, 2
  br label %577

; <label>:573                                     ; preds = %569
  %574 = mul nuw nsw i32 %245, 3
  %575 = add nuw nsw i32 %574, 3
  %576 = and i32 %575, 2044
  br label %577

; <label>:577                                     ; preds = %573, %571, %565
  %578 = phi i32 [ %568, %565 ], [ %572, %571 ], [ %576, %573 ]
  %579 = fmul fast float %537, %312
  %580 = fmul fast float %537, %313
  %581 = fmul fast float %537, %314
  %582 = fmul fast float %542, %388
  %583 = fmul fast float %542, %389
  %584 = fmul fast float %542, %390
  %585 = fmul fast float %547, %441
  %586 = fmul fast float %547, %442
  %587 = fmul fast float %547, %443
  %588 = fadd fast float %585, %579
  %589 = fadd fast float %588, %582
  %590 = fmul fast float %589, 0x3F60080400000000
  %591 = fadd fast float %586, %580
  %592 = fadd fast float %591, %583
  %593 = fmul fast float %592, 0x3F60080400000000
  %594 = fadd fast float %587, %581
  %595 = fadd fast float %594, %584
  %596 = fmul fast float %595, 0x3F60080400000000
  %597 = fmul fast float %537, %302
  %598 = fmul fast float %537, %303
  %599 = fmul fast float %537, %304
  %600 = fmul fast float %542, %378
  %601 = fmul fast float %542, %379
  %602 = fmul fast float %542, %380
  %603 = fadd fast float %597, %600
  %604 = fadd fast float %598, %601
  %605 = fadd fast float %599, %602
  %606 = fmul fast float %547, %431
  %607 = fmul fast float %547, %432
  %608 = fmul fast float %547, %433
  %609 = fadd fast float %603, %606
  %610 = fadd fast float %604, %607
  %611 = fadd fast float %605, %608
  %612 = fdiv fast float %609, %611
  %613 = fdiv fast float %610, %611
  %614 = fsub fast float 1.000000e+00, %251
  %615 = fadd fast float %614, %612
  %616 = fadd fast float %252, -1.000000e+00
  %617 = fadd fast float %616, %613
  %618 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %619 = extractvalue %dx.types.CBufRet.f32 %618, 0
  %620 = extractvalue %dx.types.CBufRet.f32 %618, 1
  %621 = fadd fast float %615, %619
  %622 = fadd fast float %617, %620
  %623 = and i32 %244, 1
  %624 = icmp ne i32 %623, 0
  %625 = shl nuw nsw i32 %245, 2
  %626 = select i1 %624, i32 4, i32 %625
  %627 = add i32 %281, %626
  %628 = add i32 %627, %578
  %629 = and i32 %244, 49152
  %630 = icmp eq i32 %629, 32768
  br i1 %630, label %631, label %674

; <label>:631                                     ; preds = %577
  %632 = add nuw nsw i32 %245, 31
  %633 = lshr i32 %632, 5
  %634 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %628, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %635 = extractvalue %dx.types.ResRet.i32 %634, 0
  %636 = extractvalue %dx.types.ResRet.i32 %634, 1
  %637 = extractvalue %dx.types.ResRet.i32 %634, 2
  %638 = extractvalue %dx.types.ResRet.i32 %634, 3
  %639 = getelementptr inbounds [4 x i32], [4 x i32]* %37, i32 0, i32 0
  store i32 %635, i32* %639, align 4
  %640 = getelementptr inbounds [4 x i32], [4 x i32]* %37, i32 0, i32 1
  store i32 %636, i32* %640, align 4
  %641 = getelementptr inbounds [4 x i32], [4 x i32]* %37, i32 0, i32 2
  store i32 %637, i32* %641, align 4
  %642 = getelementptr inbounds [4 x i32], [4 x i32]* %37, i32 0, i32 3
  store i32 %638, i32* %642, align 4
  %643 = lshr i32 %263, 5
  %644 = getelementptr [4 x i32], [4 x i32]* %37, i32 0, i32 %643
  %645 = load i32, i32* %644, align 4, !tbaa !71, !noalias !75
  %646 = and i32 %262, 31
  %647 = shl i32 1, %646
  %648 = and i32 %645, %647
  %649 = icmp ne i32 %648, 0
  %650 = fsub fast float -0.000000e+00, %537
  %651 = select i1 %649, float %650, float %537
  %652 = lshr i32 %270, 5
  %653 = getelementptr [4 x i32], [4 x i32]* %37, i32 0, i32 %652
  %654 = load i32, i32* %653, align 4, !tbaa !71, !noalias !75
  %655 = and i32 %269, 31
  %656 = shl i32 1, %655
  %657 = and i32 %654, %656
  %658 = icmp ne i32 %657, 0
  %659 = fsub fast float -0.000000e+00, %542
  %660 = select i1 %658, float %659, float %542
  %661 = fadd fast float %660, %651
  %662 = lshr i32 %277, 5
  %663 = getelementptr [4 x i32], [4 x i32]* %37, i32 0, i32 %662
  %664 = load i32, i32* %663, align 4, !tbaa !71, !noalias !75
  %665 = and i32 %276, 31
  %666 = shl i32 1, %665
  %667 = and i32 %664, %666
  %668 = icmp ne i32 %667, 0
  %669 = fsub fast float -0.000000e+00, %547
  %670 = select i1 %668, float %669, float %547
  %671 = fadd fast float %661, %670
  %672 = shl nuw nsw i32 %633, 2
  %673 = add i32 %628, %672
  br label %677

; <label>:674                                     ; preds = %577
  %675 = icmp ne i32 %629, 0
  %676 = select i1 %675, float -1.000000e+00, float 1.000000e+00
  br label %677

; <label>:677                                     ; preds = %674, %631
  %678 = phi i32 [ %673, %631 ], [ %628, %674 ]
  %679 = phi float [ %671, %631 ], [ %676, %674 ]
  %680 = fpext half %551 to float
  %681 = fpext half %552 to float
  %682 = fpext half %553 to float
  %683 = and i32 %244, 2
  %684 = icmp eq i32 %683, 0
  br i1 %684, label %693, label %685

; <label>:685                                     ; preds = %677
  %686 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %678, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %687 = extractvalue %dx.types.ResRet.i32 %686, 0
  %688 = and i32 %687, 65535
  %689 = call float @dx.op.legacyF16ToF32(i32 131, i32 %688)  ; LegacyF16ToF32(value)
  %690 = lshr i32 %687, 16
  %691 = call float @dx.op.legacyF16ToF32(i32 131, i32 %690)  ; LegacyF16ToF32(value)
  %692 = add i32 %678, 4
  br label %761

; <label>:693                                     ; preds = %677
  %694 = shl nuw nsw i32 %263, 2
  %695 = add i32 %678, %694
  %696 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %695, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %697 = extractvalue %dx.types.ResRet.i32 %696, 0
  %698 = and i32 %697, 65535
  %699 = call float @dx.op.legacyF16ToF32(i32 131, i32 %698)  ; LegacyF16ToF32(value)
  %700 = lshr i32 %697, 16
  %701 = call float @dx.op.legacyF16ToF32(i32 131, i32 %700)  ; LegacyF16ToF32(value)
  %702 = shl nuw nsw i32 %270, 2
  %703 = add i32 %678, %702
  %704 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %703, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %705 = extractvalue %dx.types.ResRet.i32 %704, 0
  %706 = and i32 %705, 65535
  %707 = call float @dx.op.legacyF16ToF32(i32 131, i32 %706)  ; LegacyF16ToF32(value)
  %708 = lshr i32 %705, 16
  %709 = call float @dx.op.legacyF16ToF32(i32 131, i32 %708)  ; LegacyF16ToF32(value)
  %710 = shl nuw nsw i32 %277, 2
  %711 = add i32 %678, %710
  %712 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %711, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %713 = extractvalue %dx.types.ResRet.i32 %712, 0
  %714 = and i32 %713, 65535
  %715 = call float @dx.op.legacyF16ToF32(i32 131, i32 %714)  ; LegacyF16ToF32(value)
  %716 = lshr i32 %713, 16
  %717 = call float @dx.op.legacyF16ToF32(i32 131, i32 %716)  ; LegacyF16ToF32(value)
  %718 = fsub fast float %707, %699
  %719 = fsub fast float %715, %699
  %720 = fsub fast float %709, %701
  %721 = fsub fast float %717, %701
  %722 = fmul fast float %721, %718
  %723 = fmul fast float %719, %720
  %724 = fsub fast float %722, %723
  %725 = fdiv fast float 1.000000e+00, %724
  %726 = fmul fast float %721, %725
  %727 = fmul fast float %720, %725
  %728 = fsub fast float -0.000000e+00, %727
  %729 = call float @dx.op.unary.f32(i32 6, float %728)  ; FAbs(value)
  %730 = call float @dx.op.unary.f32(i32 6, float %726)  ; FAbs(value)
  %731 = call float @dx.op.binary.f32(i32 35, float %730, float %729)  ; FMax(a,b)
  %732 = fcmp fast ogt float %731, 0x3F50624DE0000000
  br i1 %732, label %733, label %746

; <label>:733                                     ; preds = %693
  %734 = fpext half %557 to float
  %735 = fpext half %558 to float
  %736 = fpext half %559 to float
  %737 = fmul fast float %734, %728
  %738 = fmul fast float %735, %728
  %739 = fmul fast float %736, %728
  %740 = fmul fast float %726, %680
  %741 = fmul fast float %726, %681
  %742 = fmul fast float %726, %682
  %743 = fadd fast float %740, %737
  %744 = fadd fast float %741, %738
  %745 = fadd fast float %742, %739
  br label %746

; <label>:746                                     ; preds = %733, %693
  %747 = phi float [ %743, %733 ], [ %680, %693 ]
  %748 = phi float [ %744, %733 ], [ %681, %693 ]
  %749 = phi float [ %745, %733 ], [ %682, %693 ]
  %750 = fmul fast float %699, %537
  %751 = fmul fast float %701, %537
  %752 = fmul fast float %707, %542
  %753 = fmul fast float %709, %542
  %754 = fadd fast float %752, %750
  %755 = fadd fast float %753, %751
  %756 = fmul fast float %715, %547
  %757 = fmul fast float %717, %547
  %758 = fadd fast float %754, %756
  %759 = fadd fast float %755, %757
  %760 = add i32 %678, %625
  br label %761

; <label>:761                                     ; preds = %746, %685
  %762 = phi i32 [ %692, %685 ], [ %760, %746 ]
  %763 = phi float [ %680, %685 ], [ %747, %746 ]
  %764 = phi float [ %681, %685 ], [ %748, %746 ]
  %765 = phi float [ %682, %685 ], [ %749, %746 ]
  %766 = phi float [ %689, %685 ], [ %758, %746 ]
  %767 = phi float [ %691, %685 ], [ %759, %746 ]
  %768 = and i32 %244, 512
  %769 = icmp eq i32 %768, 0
  br i1 %769, label %815, label %770

; <label>:770                                     ; preds = %761
  %771 = and i32 %244, 4
  %772 = icmp eq i32 %771, 0
  br i1 %772, label %780, label %773

; <label>:773                                     ; preds = %770
  %774 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %762, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %775 = extractvalue %dx.types.ResRet.i32 %774, 0
  %776 = and i32 %775, 65535
  %777 = call float @dx.op.legacyF16ToF32(i32 131, i32 %776)  ; LegacyF16ToF32(value)
  %778 = lshr i32 %775, 16
  %779 = call float @dx.op.legacyF16ToF32(i32 131, i32 %778)  ; LegacyF16ToF32(value)
  br label %815

; <label>:780                                     ; preds = %770
  %781 = shl nuw nsw i32 %263, 2
  %782 = add i32 %762, %781
  %783 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %782, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %784 = extractvalue %dx.types.ResRet.i32 %783, 0
  %785 = and i32 %784, 65535
  %786 = call float @dx.op.legacyF16ToF32(i32 131, i32 %785)  ; LegacyF16ToF32(value)
  %787 = lshr i32 %784, 16
  %788 = call float @dx.op.legacyF16ToF32(i32 131, i32 %787)  ; LegacyF16ToF32(value)
  %789 = shl nuw nsw i32 %270, 2
  %790 = add i32 %762, %789
  %791 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %790, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %792 = extractvalue %dx.types.ResRet.i32 %791, 0
  %793 = and i32 %792, 65535
  %794 = call float @dx.op.legacyF16ToF32(i32 131, i32 %793)  ; LegacyF16ToF32(value)
  %795 = lshr i32 %792, 16
  %796 = call float @dx.op.legacyF16ToF32(i32 131, i32 %795)  ; LegacyF16ToF32(value)
  %797 = shl nuw nsw i32 %277, 2
  %798 = add i32 %762, %797
  %799 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %159, i32 %798, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %800 = extractvalue %dx.types.ResRet.i32 %799, 0
  %801 = and i32 %800, 65535
  %802 = call float @dx.op.legacyF16ToF32(i32 131, i32 %801)  ; LegacyF16ToF32(value)
  %803 = lshr i32 %800, 16
  %804 = call float @dx.op.legacyF16ToF32(i32 131, i32 %803)  ; LegacyF16ToF32(value)
  %805 = fmul fast float %786, %537
  %806 = fmul fast float %788, %537
  %807 = fmul fast float %794, %542
  %808 = fmul fast float %796, %542
  %809 = fadd fast float %807, %805
  %810 = fadd fast float %808, %806
  %811 = fmul fast float %802, %547
  %812 = fmul fast float %804, %547
  %813 = fadd fast float %809, %811
  %814 = fadd fast float %810, %812
  br label %815

; <label>:815                                     ; preds = %780, %773, %761
  %816 = phi float [ %777, %773 ], [ %813, %780 ], [ %766, %761 ]
  %817 = phi float [ %779, %773 ], [ %814, %780 ], [ %767, %761 ]
  %818 = call float @dx.op.dot3.f32(i32 55, float %590, float %593, float %596, float %590, float %593, float %596)  ; Dot3(ax,ay,az,bx,by,bz)
  %819 = call float @dx.op.unary.f32(i32 25, float %818)  ; Rsqrt(value)
  %820 = fmul fast float %819, %590
  %821 = fmul fast float %819, %593
  %822 = fmul fast float %819, %596
  %823 = call float @dx.op.dot3.f32(i32 55, float %763, float %764, float %765, float %763, float %764, float %765)  ; Dot3(ax,ay,az,bx,by,bz)
  %824 = call float @dx.op.unary.f32(i32 25, float %823)  ; Rsqrt(value)
  %825 = fmul fast float %824, %763
  %826 = fmul fast float %824, %764
  %827 = fmul fast float %824, %765
  %828 = fmul fast float %827, %821
  %829 = fmul fast float %826, %822
  %830 = fsub fast float %828, %829
  %831 = fmul fast float %825, %822
  %832 = fmul fast float %827, %820
  %833 = fsub fast float %831, %832
  %834 = fmul fast float %826, %820
  %835 = fmul fast float %825, %821
  %836 = fsub fast float %834, %835
  %837 = fcmp fast olt float %679, 0.000000e+00
  %838 = fsub fast float -0.000000e+00, %830
  %839 = fsub fast float -0.000000e+00, %833
  %840 = fsub fast float -0.000000e+00, %836
  %841 = select i1 %837, float %838, float %830
  %842 = select i1 %837, float %839, float %833
  %843 = select i1 %837, float %840, float %836
  %844 = fmul fast float %556, %549
  %845 = fmul fast float %555, %550
  %846 = fsub fast float %844, %845
  %847 = fmul fast float %554, %550
  %848 = fmul fast float %556, %548
  %849 = fsub fast float %847, %848
  %850 = fmul fast float %555, %548
  %851 = fmul fast float %554, %549
  %852 = fsub fast float %850, %851
  %853 = call float @dx.op.dot3.f32(i32 55, float %846, float %849, float %852, float %846, float %849, float %852)  ; Dot3(ax,ay,az,bx,by,bz)
  %854 = call float @dx.op.unary.f32(i32 25, float %853)  ; Rsqrt(value)
  %855 = fmul fast float %854, %846
  %856 = fmul fast float %854, %849
  %857 = fmul fast float %854, %852
  %858 = call float @dx.op.dot3.f32(i32 55, float %855, float %856, float %857, float %237, float %238, float %239)  ; Dot3(ax,ay,az,bx,by,bz)
  %859 = fcmp fast ogt float %858, 0.000000e+00
  %860 = select i1 %859, float -1.000000e+00, float 1.000000e+00
  %861 = fmul fast float %860, %820
  %862 = fmul fast float %860, %821
  %863 = fmul fast float %860, %822
  %864 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %865 = extractvalue %dx.types.CBufRet.f32 %864, 3
  %866 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %867 = extractvalue %dx.types.CBufRet.f32 %866, 3
  %868 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %869 = extractvalue %dx.types.CBufRet.f32 %868, 3
  %870 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %871 = extractvalue %dx.types.CBufRet.f32 %870, 3
  %872 = fmul fast float %865, %560
  %873 = call float @dx.op.tertiary.f32(i32 46, float %561, float %867, float %872)  ; FMad(a,b,c)
  %874 = call float @dx.op.tertiary.f32(i32 46, float %562, float %869, float %873)  ; FMad(a,b,c)
  %875 = fadd fast float %874, %871
  %876 = fptoui float %100 to i32
  %877 = lshr i32 %876, 4
  %878 = fptoui float %101 to i32
  %879 = lshr i32 %878, 4
  %880 = add nuw nsw i32 %879, %877
  %881 = and i32 %876, 15
  %882 = and i32 %878, 15
  %883 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %32, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %884 = extractvalue %dx.types.CBufRet.i32 %883, 1
  %885 = add i32 %884, %880
  %886 = and i32 %885, 63
  %887 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %17, i32 0, i32 %881, i32 %882, i32 %886, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %888 = extractvalue %dx.types.ResRet.f32 %887, 0
  %889 = extractvalue %dx.types.ResRet.f32 %887, 1
  %890 = add nuw nsw i32 %880, 1
  %891 = add i32 %890, %884
  %892 = and i32 %891, 63
  %893 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %17, i32 0, i32 %881, i32 %882, i32 %892, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %894 = extractvalue %dx.types.ResRet.f32 %893, 0
  %895 = and i32 %157, 1073741824
  %896 = icmp ne i32 %895, 0
  %897 = shl i32 %878, 4
  %898 = or i32 %897, %881
  %899 = add i32 %884, %898
  %900 = lshr i32 %175, 4
  %901 = add nuw nsw i32 %900, 89
  %902 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %901, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %903 = extractvalue %dx.types.ResRet.i32 %902, 0
  %904 = icmp eq i32 %903, 1073415
  %905 = select i1 %904, i32 %175, i32 -1
  %906 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %905, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %907 = icmp eq i32 %905, -1
  %908 = select i1 %907, i32 %906, i32 %905
  %909 = icmp eq i32 %908, -1
  br i1 %909, label %910, label %911

; <label>:910                                     ; preds = %815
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
  br label %6089

; <label>:911                                     ; preds = %815
  %912 = shl i32 %899, 24
  %913 = lshr i32 %908, 4
  %914 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %913, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %915 = extractvalue %dx.types.ResRet.i32 %914, 0
  %916 = extractvalue %dx.types.ResRet.i32 %914, 1
  %917 = extractvalue %dx.types.ResRet.i32 %914, 2
  %918 = add nuw nsw i32 %913, 1
  %919 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %918, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %920 = extractvalue %dx.types.ResRet.i32 %919, 0
  %921 = extractvalue %dx.types.ResRet.i32 %919, 1
  %922 = extractvalue %dx.types.ResRet.i32 %919, 2
  %923 = add nuw nsw i32 %913, 2
  %924 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %923, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %925 = extractvalue %dx.types.ResRet.i32 %924, 0
  %926 = extractvalue %dx.types.ResRet.i32 %924, 1
  %927 = extractvalue %dx.types.ResRet.i32 %924, 2
  %928 = add nuw nsw i32 %913, 3
  %929 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %928, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %930 = extractvalue %dx.types.ResRet.i32 %929, 0
  %931 = extractvalue %dx.types.ResRet.i32 %929, 1
  %932 = extractvalue %dx.types.ResRet.i32 %929, 2
  %933 = add nuw nsw i32 %913, 4
  %934 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %933, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %935 = extractvalue %dx.types.ResRet.i32 %934, 0
  %936 = extractvalue %dx.types.ResRet.i32 %934, 1
  %937 = extractvalue %dx.types.ResRet.i32 %934, 2
  %938 = extractvalue %dx.types.ResRet.i32 %934, 3
  %939 = add nuw nsw i32 %913, 5
  %940 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %939, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %941 = extractvalue %dx.types.ResRet.i32 %940, 0
  %942 = extractvalue %dx.types.ResRet.i32 %940, 1
  %943 = extractvalue %dx.types.ResRet.i32 %940, 2
  %944 = add nuw nsw i32 %913, 7
  %945 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %944, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %946 = extractvalue %dx.types.ResRet.i32 %945, 0
  %947 = extractvalue %dx.types.ResRet.i32 %945, 1
  %948 = extractvalue %dx.types.ResRet.i32 %945, 2
  %949 = add nuw nsw i32 %913, 9
  %950 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %949, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %951 = extractvalue %dx.types.ResRet.i32 %950, 0
  %952 = extractvalue %dx.types.ResRet.i32 %950, 1
  %953 = extractvalue %dx.types.ResRet.i32 %950, 2
  %954 = extractvalue %dx.types.ResRet.i32 %950, 3
  %955 = add nuw nsw i32 %913, 10
  %956 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %955, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %957 = extractvalue %dx.types.ResRet.i32 %956, 0
  %958 = extractvalue %dx.types.ResRet.i32 %956, 1
  %959 = extractvalue %dx.types.ResRet.i32 %956, 2
  %960 = extractvalue %dx.types.ResRet.i32 %956, 3
  %961 = add nuw nsw i32 %913, 11
  %962 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %961, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %963 = extractvalue %dx.types.ResRet.i32 %962, 0
  %964 = extractvalue %dx.types.ResRet.i32 %962, 1
  %965 = extractvalue %dx.types.ResRet.i32 %962, 2
  %966 = extractvalue %dx.types.ResRet.i32 %962, 3
  %967 = add nuw nsw i32 %913, 12
  %968 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %967, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %969 = extractvalue %dx.types.ResRet.i32 %968, 0
  %970 = extractvalue %dx.types.ResRet.i32 %968, 1
  %971 = extractvalue %dx.types.ResRet.i32 %968, 2
  %972 = extractvalue %dx.types.ResRet.i32 %968, 3
  %973 = add nuw nsw i32 %913, 13
  %974 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %973, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %975 = extractvalue %dx.types.ResRet.i32 %974, 0
  %976 = extractvalue %dx.types.ResRet.i32 %974, 1
  %977 = extractvalue %dx.types.ResRet.i32 %974, 2
  %978 = extractvalue %dx.types.ResRet.i32 %974, 3
  %979 = add nuw nsw i32 %913, 14
  %980 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %979, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %981 = extractvalue %dx.types.ResRet.i32 %980, 0
  %982 = extractvalue %dx.types.ResRet.i32 %980, 1
  %983 = extractvalue %dx.types.ResRet.i32 %980, 2
  %984 = extractvalue %dx.types.ResRet.i32 %980, 3
  %985 = add nuw nsw i32 %913, 15
  %986 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %985, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %987 = extractvalue %dx.types.ResRet.i32 %986, 0
  %988 = extractvalue %dx.types.ResRet.i32 %986, 1
  %989 = extractvalue %dx.types.ResRet.i32 %986, 2
  %990 = extractvalue %dx.types.ResRet.i32 %986, 3
  %991 = add nuw nsw i32 %913, 16
  %992 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %991, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %993 = extractvalue %dx.types.ResRet.i32 %992, 0
  %994 = extractvalue %dx.types.ResRet.i32 %992, 1
  %995 = extractvalue %dx.types.ResRet.i32 %992, 2
  %996 = extractvalue %dx.types.ResRet.i32 %992, 3
  %997 = add nuw nsw i32 %913, 17
  %998 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %997, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %999 = extractvalue %dx.types.ResRet.i32 %998, 0
  %1000 = extractvalue %dx.types.ResRet.i32 %998, 1
  %1001 = extractvalue %dx.types.ResRet.i32 %998, 2
  %1002 = extractvalue %dx.types.ResRet.i32 %998, 3
  %1003 = add nuw nsw i32 %913, 18
  %1004 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1003, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1005 = extractvalue %dx.types.ResRet.i32 %1004, 0
  %1006 = extractvalue %dx.types.ResRet.i32 %1004, 1
  %1007 = extractvalue %dx.types.ResRet.i32 %1004, 2
  %1008 = add nuw nsw i32 %913, 19
  %1009 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1008, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1010 = extractvalue %dx.types.ResRet.i32 %1009, 0
  %1011 = extractvalue %dx.types.ResRet.i32 %1009, 1
  %1012 = extractvalue %dx.types.ResRet.i32 %1009, 2
  %1013 = add nuw nsw i32 %913, 20
  %1014 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1013, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1015 = extractvalue %dx.types.ResRet.i32 %1014, 0
  %1016 = extractvalue %dx.types.ResRet.i32 %1014, 1
  %1017 = extractvalue %dx.types.ResRet.i32 %1014, 2
  %1018 = extractvalue %dx.types.ResRet.i32 %1014, 3
  %1019 = add nuw nsw i32 %913, 21
  %1020 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1019, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1021 = extractvalue %dx.types.ResRet.i32 %1020, 0
  %1022 = extractvalue %dx.types.ResRet.i32 %1020, 1
  %1023 = extractvalue %dx.types.ResRet.i32 %1020, 2
  %1024 = extractvalue %dx.types.ResRet.i32 %1020, 3
  %1025 = add nuw nsw i32 %913, 22
  %1026 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1025, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1027 = extractvalue %dx.types.ResRet.i32 %1026, 0
  %1028 = extractvalue %dx.types.ResRet.i32 %1026, 3
  %1029 = add nuw nsw i32 %913, 23
  %1030 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1029, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1031 = extractvalue %dx.types.ResRet.i32 %1030, 2
  %1032 = add nuw nsw i32 %913, 24
  %1033 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1032, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1034 = extractvalue %dx.types.ResRet.i32 %1033, 1
  %1035 = add nuw nsw i32 %913, 25
  %1036 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1035, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1037 = extractvalue %dx.types.ResRet.i32 %1036, 0
  %1038 = extractvalue %dx.types.ResRet.i32 %1036, 1
  %1039 = extractvalue %dx.types.ResRet.i32 %1036, 2
  %1040 = extractvalue %dx.types.ResRet.i32 %1036, 3
  %1041 = add nuw nsw i32 %913, 26
  %1042 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1041, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1043 = extractvalue %dx.types.ResRet.i32 %1042, 0
  %1044 = extractvalue %dx.types.ResRet.i32 %1042, 1
  %1045 = extractvalue %dx.types.ResRet.i32 %1042, 2
  %1046 = extractvalue %dx.types.ResRet.i32 %1042, 3
  %1047 = add nuw nsw i32 %913, 27
  %1048 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1047, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1049 = extractvalue %dx.types.ResRet.i32 %1048, 0
  %1050 = extractvalue %dx.types.ResRet.i32 %1048, 1
  %1051 = extractvalue %dx.types.ResRet.i32 %1048, 2
  %1052 = extractvalue %dx.types.ResRet.i32 %1048, 3
  %1053 = add nuw nsw i32 %913, 28
  %1054 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1053, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1055 = extractvalue %dx.types.ResRet.i32 %1054, 0
  %1056 = extractvalue %dx.types.ResRet.i32 %1054, 1
  %1057 = extractvalue %dx.types.ResRet.i32 %1054, 2
  %1058 = extractvalue %dx.types.ResRet.i32 %1054, 3
  %1059 = add nuw nsw i32 %913, 29
  %1060 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1059, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1061 = extractvalue %dx.types.ResRet.i32 %1060, 0
  %1062 = extractvalue %dx.types.ResRet.i32 %1060, 1
  %1063 = extractvalue %dx.types.ResRet.i32 %1060, 2
  %1064 = extractvalue %dx.types.ResRet.i32 %1060, 3
  %1065 = add nuw nsw i32 %913, 30
  %1066 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1065, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1067 = extractvalue %dx.types.ResRet.i32 %1066, 0
  %1068 = extractvalue %dx.types.ResRet.i32 %1066, 1
  %1069 = extractvalue %dx.types.ResRet.i32 %1066, 2
  %1070 = extractvalue %dx.types.ResRet.i32 %1066, 3
  %1071 = add nuw nsw i32 %913, 31
  %1072 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1071, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1073 = extractvalue %dx.types.ResRet.i32 %1072, 0
  %1074 = extractvalue %dx.types.ResRet.i32 %1072, 1
  %1075 = extractvalue %dx.types.ResRet.i32 %1072, 2
  %1076 = extractvalue %dx.types.ResRet.i32 %1072, 3
  %1077 = add nuw nsw i32 %913, 32
  %1078 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1077, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1079 = extractvalue %dx.types.ResRet.i32 %1078, 0
  %1080 = extractvalue %dx.types.ResRet.i32 %1078, 1
  %1081 = extractvalue %dx.types.ResRet.i32 %1078, 2
  %1082 = extractvalue %dx.types.ResRet.i32 %1078, 3
  %1083 = add nuw nsw i32 %913, 33
  %1084 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1083, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1085 = extractvalue %dx.types.ResRet.i32 %1084, 0
  %1086 = extractvalue %dx.types.ResRet.i32 %1084, 1
  %1087 = extractvalue %dx.types.ResRet.i32 %1084, 2
  %1088 = add nuw nsw i32 %913, 34
  %1089 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1088, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1090 = extractvalue %dx.types.ResRet.i32 %1089, 2
  %1091 = extractvalue %dx.types.ResRet.i32 %1089, 3
  %1092 = add nuw nsw i32 %913, 35
  %1093 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1092, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1094 = extractvalue %dx.types.ResRet.i32 %1093, 0
  %1095 = extractvalue %dx.types.ResRet.i32 %1093, 2
  %1096 = extractvalue %dx.types.ResRet.i32 %1093, 3
  %1097 = add nuw nsw i32 %913, 36
  %1098 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1097, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1099 = extractvalue %dx.types.ResRet.i32 %1098, 0
  %1100 = extractvalue %dx.types.ResRet.i32 %1098, 1
  %1101 = extractvalue %dx.types.ResRet.i32 %1098, 2
  %1102 = add nuw nsw i32 %913, 37
  %1103 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1102, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1104 = extractvalue %dx.types.ResRet.i32 %1103, 0
  %1105 = extractvalue %dx.types.ResRet.i32 %1103, 2
  %1106 = extractvalue %dx.types.ResRet.i32 %1103, 3
  %1107 = add nuw nsw i32 %913, 38
  %1108 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1107, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1109 = extractvalue %dx.types.ResRet.i32 %1108, 0
  %1110 = extractvalue %dx.types.ResRet.i32 %1108, 1
  %1111 = extractvalue %dx.types.ResRet.i32 %1108, 3
  %1112 = add nuw nsw i32 %913, 39
  %1113 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1112, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1114 = extractvalue %dx.types.ResRet.i32 %1113, 0
  %1115 = extractvalue %dx.types.ResRet.i32 %1113, 1
  %1116 = extractvalue %dx.types.ResRet.i32 %1113, 2
  %1117 = extractvalue %dx.types.ResRet.i32 %1113, 3
  %1118 = add nuw nsw i32 %913, 40
  %1119 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1118, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1120 = extractvalue %dx.types.ResRet.i32 %1119, 0
  %1121 = extractvalue %dx.types.ResRet.i32 %1119, 1
  %1122 = extractvalue %dx.types.ResRet.i32 %1119, 2
  %1123 = extractvalue %dx.types.ResRet.i32 %1119, 3
  %1124 = add nuw nsw i32 %913, 41
  %1125 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1124, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1126 = extractvalue %dx.types.ResRet.i32 %1125, 0
  %1127 = extractvalue %dx.types.ResRet.i32 %1125, 1
  %1128 = extractvalue %dx.types.ResRet.i32 %1125, 2
  %1129 = extractvalue %dx.types.ResRet.i32 %1125, 3
  %1130 = add nuw nsw i32 %913, 42
  %1131 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1130, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1132 = extractvalue %dx.types.ResRet.i32 %1131, 0
  %1133 = extractvalue %dx.types.ResRet.i32 %1131, 1
  %1134 = extractvalue %dx.types.ResRet.i32 %1131, 2
  %1135 = extractvalue %dx.types.ResRet.i32 %1131, 3
  %1136 = add nuw nsw i32 %913, 43
  %1137 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1136, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1138 = extractvalue %dx.types.ResRet.i32 %1137, 0
  %1139 = extractvalue %dx.types.ResRet.i32 %1137, 1
  %1140 = extractvalue %dx.types.ResRet.i32 %1137, 2
  %1141 = extractvalue %dx.types.ResRet.i32 %1137, 3
  %1142 = add nuw nsw i32 %913, 44
  %1143 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1142, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1144 = extractvalue %dx.types.ResRet.i32 %1143, 0
  %1145 = extractvalue %dx.types.ResRet.i32 %1143, 1
  %1146 = extractvalue %dx.types.ResRet.i32 %1143, 2
  %1147 = extractvalue %dx.types.ResRet.i32 %1143, 3
  %1148 = add nuw nsw i32 %913, 45
  %1149 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1148, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1150 = extractvalue %dx.types.ResRet.i32 %1149, 0
  %1151 = extractvalue %dx.types.ResRet.i32 %1149, 1
  %1152 = extractvalue %dx.types.ResRet.i32 %1149, 2
  %1153 = extractvalue %dx.types.ResRet.i32 %1149, 3
  %1154 = add nuw nsw i32 %913, 46
  %1155 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1154, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1156 = extractvalue %dx.types.ResRet.i32 %1155, 0
  %1157 = extractvalue %dx.types.ResRet.i32 %1155, 1
  %1158 = extractvalue %dx.types.ResRet.i32 %1155, 2
  %1159 = extractvalue %dx.types.ResRet.i32 %1155, 3
  %1160 = add nuw nsw i32 %913, 47
  %1161 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1160, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1162 = extractvalue %dx.types.ResRet.i32 %1161, 0
  %1163 = extractvalue %dx.types.ResRet.i32 %1161, 1
  %1164 = extractvalue %dx.types.ResRet.i32 %1161, 2
  %1165 = extractvalue %dx.types.ResRet.i32 %1161, 3
  %1166 = add nuw nsw i32 %913, 48
  %1167 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1166, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1168 = extractvalue %dx.types.ResRet.i32 %1167, 0
  %1169 = extractvalue %dx.types.ResRet.i32 %1167, 1
  %1170 = extractvalue %dx.types.ResRet.i32 %1167, 2
  %1171 = extractvalue %dx.types.ResRet.i32 %1167, 3
  %1172 = add nuw nsw i32 %913, 49
  %1173 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1172, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1174 = extractvalue %dx.types.ResRet.i32 %1173, 0
  %1175 = extractvalue %dx.types.ResRet.i32 %1173, 1
  %1176 = extractvalue %dx.types.ResRet.i32 %1173, 2
  %1177 = extractvalue %dx.types.ResRet.i32 %1173, 3
  %1178 = add nuw nsw i32 %913, 50
  %1179 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1178, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1180 = extractvalue %dx.types.ResRet.i32 %1179, 0
  %1181 = extractvalue %dx.types.ResRet.i32 %1179, 1
  %1182 = extractvalue %dx.types.ResRet.i32 %1179, 2
  %1183 = extractvalue %dx.types.ResRet.i32 %1179, 3
  %1184 = add nuw nsw i32 %913, 51
  %1185 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1184, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1186 = extractvalue %dx.types.ResRet.i32 %1185, 0
  %1187 = extractvalue %dx.types.ResRet.i32 %1185, 1
  %1188 = extractvalue %dx.types.ResRet.i32 %1185, 2
  %1189 = extractvalue %dx.types.ResRet.i32 %1185, 3
  %1190 = add nuw nsw i32 %913, 52
  %1191 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1190, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1192 = extractvalue %dx.types.ResRet.i32 %1191, 0
  %1193 = extractvalue %dx.types.ResRet.i32 %1191, 1
  %1194 = extractvalue %dx.types.ResRet.i32 %1191, 2
  %1195 = extractvalue %dx.types.ResRet.i32 %1191, 3
  %1196 = add nuw nsw i32 %913, 53
  %1197 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1196, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1198 = extractvalue %dx.types.ResRet.i32 %1197, 0
  %1199 = extractvalue %dx.types.ResRet.i32 %1197, 1
  %1200 = extractvalue %dx.types.ResRet.i32 %1197, 2
  %1201 = extractvalue %dx.types.ResRet.i32 %1197, 3
  %1202 = add nuw nsw i32 %913, 54
  %1203 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1202, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1204 = extractvalue %dx.types.ResRet.i32 %1203, 0
  %1205 = extractvalue %dx.types.ResRet.i32 %1203, 1
  %1206 = extractvalue %dx.types.ResRet.i32 %1203, 2
  %1207 = extractvalue %dx.types.ResRet.i32 %1203, 3
  %1208 = add nuw nsw i32 %913, 55
  %1209 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1208, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1210 = extractvalue %dx.types.ResRet.i32 %1209, 0
  %1211 = extractvalue %dx.types.ResRet.i32 %1209, 1
  %1212 = extractvalue %dx.types.ResRet.i32 %1209, 2
  %1213 = extractvalue %dx.types.ResRet.i32 %1209, 3
  %1214 = add nuw nsw i32 %913, 56
  %1215 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1214, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1216 = extractvalue %dx.types.ResRet.i32 %1215, 0
  %1217 = extractvalue %dx.types.ResRet.i32 %1215, 1
  %1218 = extractvalue %dx.types.ResRet.i32 %1215, 2
  %1219 = extractvalue %dx.types.ResRet.i32 %1215, 3
  %1220 = add nuw nsw i32 %913, 57
  %1221 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1220, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1222 = extractvalue %dx.types.ResRet.i32 %1221, 0
  %1223 = extractvalue %dx.types.ResRet.i32 %1221, 1
  %1224 = extractvalue %dx.types.ResRet.i32 %1221, 2
  %1225 = extractvalue %dx.types.ResRet.i32 %1221, 3
  %1226 = add nuw nsw i32 %913, 58
  %1227 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1226, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1228 = extractvalue %dx.types.ResRet.i32 %1227, 0
  %1229 = bitcast i32 %915 to float
  %1230 = bitcast i32 %916 to float
  %1231 = bitcast i32 %917 to float
  %1232 = bitcast i32 %920 to float
  %1233 = bitcast i32 %921 to float
  %1234 = bitcast i32 %922 to float
  %1235 = bitcast i32 %925 to float
  %1236 = bitcast i32 %926 to float
  %1237 = bitcast i32 %927 to float
  %1238 = bitcast i32 %930 to float
  %1239 = bitcast i32 %931 to float
  %1240 = bitcast i32 %932 to float
  %1241 = bitcast i32 %935 to float
  %1242 = bitcast i32 %936 to float
  %1243 = bitcast i32 %937 to float
  %1244 = bitcast i32 %938 to float
  %1245 = bitcast i32 %941 to float
  %1246 = bitcast i32 %942 to float
  %1247 = bitcast i32 %943 to float
  %1248 = bitcast i32 %946 to float
  %1249 = bitcast i32 %947 to float
  %1250 = bitcast i32 %948 to float
  %1251 = bitcast i32 %951 to float
  %1252 = bitcast i32 %952 to float
  %1253 = bitcast i32 %953 to float
  %1254 = bitcast i32 %954 to float
  %1255 = bitcast i32 %957 to float
  %1256 = bitcast i32 %958 to float
  %1257 = bitcast i32 %959 to float
  %1258 = bitcast i32 %960 to float
  %1259 = bitcast i32 %963 to float
  %1260 = bitcast i32 %964 to float
  %1261 = bitcast i32 %965 to float
  %1262 = bitcast i32 %966 to float
  %1263 = bitcast i32 %969 to float
  %1264 = bitcast i32 %970 to float
  %1265 = bitcast i32 %971 to float
  %1266 = bitcast i32 %972 to float
  %1267 = bitcast i32 %975 to float
  %1268 = bitcast i32 %976 to float
  %1269 = bitcast i32 %977 to float
  %1270 = bitcast i32 %978 to float
  %1271 = bitcast i32 %981 to float
  %1272 = bitcast i32 %982 to float
  %1273 = bitcast i32 %983 to float
  %1274 = bitcast i32 %984 to float
  %1275 = bitcast i32 %987 to float
  %1276 = bitcast i32 %988 to float
  %1277 = bitcast i32 %989 to float
  %1278 = bitcast i32 %990 to float
  %1279 = bitcast i32 %993 to float
  %1280 = bitcast i32 %994 to float
  %1281 = bitcast i32 %995 to float
  %1282 = bitcast i32 %996 to float
  %1283 = bitcast i32 %999 to float
  %1284 = bitcast i32 %1000 to float
  %1285 = bitcast i32 %1001 to float
  %1286 = bitcast i32 %1002 to float
  %1287 = bitcast i32 %1005 to float
  %1288 = bitcast i32 %1006 to float
  %1289 = bitcast i32 %1007 to float
  %1290 = bitcast i32 %1010 to float
  %1291 = bitcast i32 %1011 to float
  %1292 = bitcast i32 %1012 to float
  %1293 = bitcast i32 %1015 to float
  %1294 = bitcast i32 %1016 to float
  %1295 = bitcast i32 %1017 to float
  %1296 = bitcast i32 %1018 to float
  %1297 = bitcast i32 %1021 to float
  %1298 = bitcast i32 %1022 to float
  %1299 = bitcast i32 %1023 to float
  %1300 = bitcast i32 %1024 to float
  %1301 = bitcast i32 %1027 to float
  %1302 = bitcast i32 %1028 to float
  %1303 = bitcast i32 %1031 to float
  %1304 = bitcast i32 %1034 to float
  %1305 = bitcast i32 %1037 to float
  %1306 = bitcast i32 %1038 to float
  %1307 = bitcast i32 %1039 to float
  %1308 = bitcast i32 %1040 to float
  %1309 = bitcast i32 %1043 to float
  %1310 = bitcast i32 %1044 to float
  %1311 = bitcast i32 %1045 to float
  %1312 = bitcast i32 %1046 to float
  %1313 = bitcast i32 %1049 to float
  %1314 = bitcast i32 %1050 to float
  %1315 = bitcast i32 %1051 to float
  %1316 = bitcast i32 %1052 to float
  %1317 = bitcast i32 %1055 to float
  %1318 = bitcast i32 %1056 to float
  %1319 = bitcast i32 %1057 to float
  %1320 = bitcast i32 %1058 to float
  %1321 = bitcast i32 %1061 to float
  %1322 = bitcast i32 %1062 to float
  %1323 = bitcast i32 %1063 to float
  %1324 = bitcast i32 %1064 to float
  %1325 = bitcast i32 %1067 to float
  %1326 = bitcast i32 %1068 to float
  %1327 = bitcast i32 %1069 to float
  %1328 = bitcast i32 %1070 to float
  %1329 = bitcast i32 %1073 to float
  %1330 = bitcast i32 %1074 to float
  %1331 = bitcast i32 %1075 to float
  %1332 = bitcast i32 %1076 to float
  %1333 = bitcast i32 %1079 to float
  %1334 = bitcast i32 %1080 to float
  %1335 = bitcast i32 %1081 to float
  %1336 = bitcast i32 %1082 to float
  %1337 = bitcast i32 %1085 to float
  %1338 = bitcast i32 %1086 to float
  %1339 = bitcast i32 %1087 to float
  %1340 = bitcast i32 %1090 to float
  %1341 = bitcast i32 %1091 to float
  %1342 = bitcast i32 %1094 to float
  %1343 = bitcast i32 %1095 to float
  %1344 = bitcast i32 %1096 to float
  %1345 = bitcast i32 %1099 to float
  %1346 = bitcast i32 %1100 to float
  %1347 = bitcast i32 %1101 to float
  %1348 = bitcast i32 %1104 to float
  %1349 = bitcast i32 %1105 to float
  %1350 = bitcast i32 %1106 to float
  %1351 = bitcast i32 %1109 to float
  %1352 = bitcast i32 %1110 to float
  %1353 = bitcast i32 %1111 to float
  %1354 = bitcast i32 %1114 to float
  %1355 = bitcast i32 %1115 to float
  %1356 = bitcast i32 %1116 to float
  %1357 = bitcast i32 %1117 to float
  %1358 = bitcast i32 %1120 to float
  %1359 = bitcast i32 %1121 to float
  %1360 = bitcast i32 %1122 to float
  %1361 = bitcast i32 %1123 to float
  %1362 = bitcast i32 %1126 to float
  %1363 = bitcast i32 %1127 to float
  %1364 = bitcast i32 %1128 to float
  %1365 = bitcast i32 %1129 to float
  %1366 = bitcast i32 %1132 to float
  %1367 = bitcast i32 %1133 to float
  %1368 = bitcast i32 %1134 to float
  %1369 = bitcast i32 %1135 to float
  %1370 = bitcast i32 %1138 to float
  %1371 = bitcast i32 %1139 to float
  %1372 = bitcast i32 %1140 to float
  %1373 = bitcast i32 %1141 to float
  %1374 = bitcast i32 %1144 to float
  %1375 = bitcast i32 %1145 to float
  %1376 = bitcast i32 %1146 to float
  %1377 = bitcast i32 %1147 to float
  %1378 = bitcast i32 %1150 to float
  %1379 = bitcast i32 %1151 to float
  %1380 = bitcast i32 %1152 to float
  %1381 = bitcast i32 %1153 to float
  %1382 = bitcast i32 %1156 to float
  %1383 = bitcast i32 %1157 to float
  %1384 = bitcast i32 %1158 to float
  %1385 = bitcast i32 %1159 to float
  %1386 = bitcast i32 %1162 to float
  %1387 = bitcast i32 %1163 to float
  %1388 = bitcast i32 %1164 to float
  %1389 = bitcast i32 %1165 to float
  %1390 = bitcast i32 %1168 to float
  %1391 = bitcast i32 %1169 to float
  %1392 = bitcast i32 %1170 to float
  %1393 = bitcast i32 %1171 to float
  %1394 = bitcast i32 %1174 to float
  %1395 = bitcast i32 %1175 to float
  %1396 = bitcast i32 %1176 to float
  %1397 = bitcast i32 %1177 to float
  %1398 = bitcast i32 %1180 to float
  %1399 = bitcast i32 %1181 to float
  %1400 = bitcast i32 %1182 to float
  %1401 = bitcast i32 %1183 to float
  %1402 = bitcast i32 %1186 to float
  %1403 = bitcast i32 %1187 to float
  %1404 = bitcast i32 %1188 to float
  %1405 = bitcast i32 %1189 to float
  %1406 = bitcast i32 %1192 to float
  %1407 = bitcast i32 %1193 to float
  %1408 = bitcast i32 %1194 to float
  %1409 = bitcast i32 %1195 to float
  %1410 = bitcast i32 %1198 to float
  %1411 = bitcast i32 %1199 to float
  %1412 = bitcast i32 %1200 to float
  %1413 = bitcast i32 %1201 to float
  %1414 = bitcast i32 %1204 to float
  %1415 = bitcast i32 %1205 to float
  %1416 = bitcast i32 %1206 to float
  %1417 = bitcast i32 %1207 to float
  %1418 = bitcast i32 %1210 to float
  %1419 = bitcast i32 %1211 to float
  %1420 = bitcast i32 %1212 to float
  %1421 = bitcast i32 %1213 to float
  %1422 = bitcast i32 %1216 to float
  %1423 = bitcast i32 %1217 to float
  %1424 = bitcast i32 %1218 to float
  %1425 = bitcast i32 %1219 to float
  %1426 = bitcast i32 %1222 to float
  %1427 = bitcast i32 %1223 to float
  %1428 = bitcast i32 %1224 to float
  %1429 = bitcast i32 %1225 to float
  %1430 = bitcast i32 %1228 to float
  %1431 = add nuw nsw i32 %913, 59
  %1432 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1431, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1433 = add i32 %913, 82
  %1434 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1433, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1435 = extractvalue %dx.types.ResRet.i32 %1434, 0
  %1436 = extractvalue %dx.types.ResRet.i32 %1434, 1
  %1437 = extractvalue %dx.types.ResRet.i32 %1434, 2
  %1438 = extractvalue %dx.types.ResRet.i32 %1434, 3
  %1439 = add nuw nsw i32 %913, 60
  %1440 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1439, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1441 = add i32 %913, 83
  %1442 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1441, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1443 = extractvalue %dx.types.ResRet.i32 %1442, 0
  %1444 = extractvalue %dx.types.ResRet.i32 %1442, 1
  %1445 = extractvalue %dx.types.ResRet.i32 %1442, 2
  %1446 = extractvalue %dx.types.ResRet.i32 %1442, 3
  %1447 = add nuw nsw i32 %913, 61
  %1448 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1447, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1449 = add i32 %913, 84
  %1450 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1449, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1451 = extractvalue %dx.types.ResRet.i32 %1450, 0
  %1452 = extractvalue %dx.types.ResRet.i32 %1450, 1
  %1453 = extractvalue %dx.types.ResRet.i32 %1450, 2
  %1454 = extractvalue %dx.types.ResRet.i32 %1450, 3
  %1455 = add nuw nsw i32 %913, 62
  %1456 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1455, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1457 = add i32 %913, 85
  %1458 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1457, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1459 = extractvalue %dx.types.ResRet.i32 %1458, 0
  %1460 = extractvalue %dx.types.ResRet.i32 %1458, 1
  %1461 = extractvalue %dx.types.ResRet.i32 %1458, 2
  %1462 = extractvalue %dx.types.ResRet.i32 %1458, 3
  %1463 = add nuw nsw i32 %913, 63
  %1464 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1463, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1465 = add i32 %913, 86
  %1466 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1465, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1467 = extractvalue %dx.types.ResRet.i32 %1466, 0
  %1468 = extractvalue %dx.types.ResRet.i32 %1466, 1
  %1469 = extractvalue %dx.types.ResRet.i32 %1466, 2
  %1470 = extractvalue %dx.types.ResRet.i32 %1466, 3
  %1471 = add nuw nsw i32 %913, 64
  %1472 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1471, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1473 = add i32 %913, 87
  %1474 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1473, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1475 = add i32 %913, 88
  %1476 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1475, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1477 = extractvalue %dx.types.ResRet.i32 %1474, 0
  %1478 = extractvalue %dx.types.ResRet.i32 %1476, 0
  %1479 = extractvalue %dx.types.ResRet.i32 %1476, 1
  %1480 = extractvalue %dx.types.ResRet.i32 %1476, 2
  %1481 = add nuw nsw i32 %913, 65
  %1482 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1481, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1483 = add i32 %913, 88
  %1484 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %15, i32 %1483, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1485 = extractvalue %dx.types.ResRet.i32 %1484, 3
  %1486 = add i32 %1435, 0
  %1487 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1486, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1488 = and i32 %899, 255
  %1489 = icmp eq i32 %1488, 0
  %1490 = and i32 %1435, 65535
  %1491 = select i1 %1489, i32 %1490, i32 0
  %1492 = or i32 %912, %1491
  %1493 = or i32 %1492, 16711680
  %1494 = add i32 %1436, 0
  %1495 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1494, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1496 = icmp eq i32 %1488, 1
  br i1 %1496, label %1497, label %1501

; <label>:1497                                    ; preds = %911
  %1498 = and i32 %1436, 65535
  %1499 = and i32 %1493, -65536
  %1500 = or i32 %1499, %1498
  br label %1501

; <label>:1501                                    ; preds = %1497, %911
  %1502 = phi i32 [ %1500, %1497 ], [ %1493, %911 ]
  %1503 = add i32 %1437, 0
  %1504 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 6, i32 %1503, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1505 = and i32 %1502, -16777216
  %1506 = icmp eq i32 %1505, 33554432
  br i1 %1506, label %1507, label %1511

; <label>:1507                                    ; preds = %1501
  %1508 = and i32 %1437, 65535
  %1509 = and i32 %1502, -65536
  %1510 = or i32 %1509, %1508
  br label %1511

; <label>:1511                                    ; preds = %1507, %1501
  %1512 = phi i32 [ %1510, %1507 ], [ %1502, %1501 ]
  %1513 = add i32 %1438, 0
  %1514 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1513, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1515 = and i32 %1512, -16777216
  %1516 = icmp eq i32 %1515, 50331648
  br i1 %1516, label %1517, label %1521

; <label>:1517                                    ; preds = %1511
  %1518 = and i32 %1438, 65535
  %1519 = and i32 %1512, -65536
  %1520 = or i32 %1519, %1518
  br label %1521

; <label>:1521                                    ; preds = %1517, %1511
  %1522 = phi i32 [ %1520, %1517 ], [ %1512, %1511 ]
  %1523 = add i32 %1443, 0
  %1524 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1523, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1525 = and i32 %1522, -16777216
  %1526 = icmp eq i32 %1525, 67108864
  br i1 %1526, label %1527, label %1531

; <label>:1527                                    ; preds = %1521
  %1528 = and i32 %1443, 65535
  %1529 = and i32 %1522, -65536
  %1530 = or i32 %1529, %1528
  br label %1531

; <label>:1531                                    ; preds = %1527, %1521
  %1532 = phi i32 [ %1530, %1527 ], [ %1522, %1521 ]
  %1533 = add i32 %1444, 0
  %1534 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1533, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1535 = and i32 %1532, -16777216
  %1536 = icmp eq i32 %1535, 83886080
  br i1 %1536, label %1537, label %1541

; <label>:1537                                    ; preds = %1531
  %1538 = and i32 %1444, 65535
  %1539 = and i32 %1532, -65536
  %1540 = or i32 %1539, %1538
  br label %1541

; <label>:1541                                    ; preds = %1537, %1531
  %1542 = phi i32 [ %1540, %1537 ], [ %1532, %1531 ]
  %1543 = add i32 %1445, 0
  %1544 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1543, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1545 = and i32 %1542, -16777216
  %1546 = icmp eq i32 %1545, 100663296
  br i1 %1546, label %1547, label %1551

; <label>:1547                                    ; preds = %1541
  %1548 = and i32 %1445, 65535
  %1549 = and i32 %1542, -65536
  %1550 = or i32 %1549, %1548
  br label %1551

; <label>:1551                                    ; preds = %1547, %1541
  %1552 = phi i32 [ %1550, %1547 ], [ %1542, %1541 ]
  %1553 = add i32 %1446, 0
  %1554 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1553, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1555 = and i32 %1552, -16777216
  %1556 = icmp eq i32 %1555, 117440512
  br i1 %1556, label %1557, label %1561

; <label>:1557                                    ; preds = %1551
  %1558 = and i32 %1446, 65535
  %1559 = and i32 %1552, -65536
  %1560 = or i32 %1559, %1558
  br label %1561

; <label>:1561                                    ; preds = %1557, %1551
  %1562 = phi i32 [ %1560, %1557 ], [ %1552, %1551 ]
  %1563 = add i32 %1451, 0
  %1564 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1563, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1565 = and i32 %1562, -16777216
  %1566 = icmp eq i32 %1565, 134217728
  br i1 %1566, label %1567, label %1571

; <label>:1567                                    ; preds = %1561
  %1568 = and i32 %1451, 65535
  %1569 = and i32 %1562, -65536
  %1570 = or i32 %1569, %1568
  br label %1571

; <label>:1571                                    ; preds = %1567, %1561
  %1572 = phi i32 [ %1570, %1567 ], [ %1562, %1561 ]
  %1573 = add i32 %1452, 0
  %1574 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1573, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1575 = and i32 %1572, -16777216
  %1576 = icmp eq i32 %1575, 150994944
  br i1 %1576, label %1577, label %1581

; <label>:1577                                    ; preds = %1571
  %1578 = and i32 %1452, 65535
  %1579 = and i32 %1572, -65536
  %1580 = or i32 %1579, %1578
  br label %1581

; <label>:1581                                    ; preds = %1577, %1571
  %1582 = phi i32 [ %1580, %1577 ], [ %1572, %1571 ]
  %1583 = add i32 %1453, 0
  %1584 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1583, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1585 = and i32 %1582, -16777216
  %1586 = icmp eq i32 %1585, 167772160
  br i1 %1586, label %1587, label %1591

; <label>:1587                                    ; preds = %1581
  %1588 = and i32 %1453, 65535
  %1589 = and i32 %1582, -65536
  %1590 = or i32 %1589, %1588
  br label %1591

; <label>:1591                                    ; preds = %1587, %1581
  %1592 = phi i32 [ %1590, %1587 ], [ %1582, %1581 ]
  %1593 = add i32 %1454, 0
  %1594 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1593, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1595 = and i32 %1592, -16777216
  %1596 = icmp eq i32 %1595, 184549376
  br i1 %1596, label %1597, label %1601

; <label>:1597                                    ; preds = %1591
  %1598 = and i32 %1454, 65535
  %1599 = and i32 %1592, -65536
  %1600 = or i32 %1599, %1598
  br label %1601

; <label>:1601                                    ; preds = %1597, %1591
  %1602 = phi i32 [ %1600, %1597 ], [ %1592, %1591 ]
  %1603 = add i32 %1459, 0
  %1604 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1603, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1605 = and i32 %1602, -16777216
  %1606 = icmp eq i32 %1605, 201326592
  br i1 %1606, label %1607, label %1611

; <label>:1607                                    ; preds = %1601
  %1608 = and i32 %1459, 65535
  %1609 = and i32 %1602, -65536
  %1610 = or i32 %1609, %1608
  br label %1611

; <label>:1611                                    ; preds = %1607, %1601
  %1612 = phi i32 [ %1610, %1607 ], [ %1602, %1601 ]
  %1613 = add i32 %1460, 0
  %1614 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1613, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1615 = and i32 %1612, -16777216
  %1616 = icmp eq i32 %1615, 218103808
  br i1 %1616, label %1617, label %1621

; <label>:1617                                    ; preds = %1611
  %1618 = and i32 %1460, 65535
  %1619 = and i32 %1612, -65536
  %1620 = or i32 %1619, %1618
  br label %1621

; <label>:1621                                    ; preds = %1617, %1611
  %1622 = phi i32 [ %1620, %1617 ], [ %1612, %1611 ]
  %1623 = add i32 %1461, 0
  %1624 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1623, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1625 = and i32 %1622, -16777216
  %1626 = icmp eq i32 %1625, 234881024
  br i1 %1626, label %1627, label %1631

; <label>:1627                                    ; preds = %1621
  %1628 = and i32 %1461, 65535
  %1629 = and i32 %1622, -65536
  %1630 = or i32 %1629, %1628
  br label %1631

; <label>:1631                                    ; preds = %1627, %1621
  %1632 = phi i32 [ %1630, %1627 ], [ %1622, %1621 ]
  %1633 = add i32 %1462, 0
  %1634 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1633, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1635 = and i32 %1632, -16777216
  %1636 = icmp eq i32 %1635, 251658240
  br i1 %1636, label %1637, label %1641

; <label>:1637                                    ; preds = %1631
  %1638 = and i32 %1462, 65535
  %1639 = and i32 %1632, -65536
  %1640 = or i32 %1639, %1638
  br label %1641

; <label>:1641                                    ; preds = %1637, %1631
  %1642 = phi i32 [ %1640, %1637 ], [ %1632, %1631 ]
  %1643 = add i32 %1467, 0
  %1644 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1643, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1645 = and i32 %1642, -16777216
  %1646 = icmp eq i32 %1645, 268435456
  br i1 %1646, label %1647, label %1651

; <label>:1647                                    ; preds = %1641
  %1648 = and i32 %1467, 65535
  %1649 = and i32 %1642, -65536
  %1650 = or i32 %1649, %1648
  br label %1651

; <label>:1651                                    ; preds = %1647, %1641
  %1652 = phi i32 [ %1650, %1647 ], [ %1642, %1641 ]
  %1653 = add i32 %1468, 0
  %1654 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1653, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1655 = and i32 %1652, -16777216
  %1656 = icmp eq i32 %1655, 285212672
  br i1 %1656, label %1657, label %1661

; <label>:1657                                    ; preds = %1651
  %1658 = and i32 %1468, 65535
  %1659 = and i32 %1652, -65536
  %1660 = or i32 %1659, %1658
  br label %1661

; <label>:1661                                    ; preds = %1657, %1651
  %1662 = phi i32 [ %1660, %1657 ], [ %1652, %1651 ]
  %1663 = add i32 %1469, 0
  %1664 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 5, i32 %1663, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1665 = and i32 %1662, -16777216
  %1666 = icmp eq i32 %1665, 301989888
  br i1 %1666, label %1667, label %1671

; <label>:1667                                    ; preds = %1661
  %1668 = and i32 %1469, 65535
  %1669 = and i32 %1662, -65536
  %1670 = or i32 %1669, %1668
  br label %1671

; <label>:1671                                    ; preds = %1667, %1661
  %1672 = phi i32 [ %1670, %1667 ], [ %1662, %1661 ]
  %1673 = add i32 %1470, 0
  %1674 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 4, i32 %1673, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1675 = and i32 %1672, -16777216
  %1676 = icmp eq i32 %1675, 318767104
  br i1 %1676, label %1677, label %1681

; <label>:1677                                    ; preds = %1671
  %1678 = and i32 %1470, 65535
  %1679 = and i32 %1672, -65536
  %1680 = or i32 %1679, %1678
  br label %1681

; <label>:1681                                    ; preds = %1677, %1671
  %1682 = phi i32 [ %1680, %1677 ], [ %1672, %1671 ]
  %1683 = add i32 %1477, 0
  %1684 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 7, i32 %1683, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1685 = and i32 %1682, -16777216
  %1686 = icmp eq i32 %1685, 335544320
  br i1 %1686, label %1687, label %1691

; <label>:1687                                    ; preds = %1681
  %1688 = and i32 %1477, 65535
  %1689 = and i32 %1682, -65536
  %1690 = or i32 %1689, %1688
  br label %1691

; <label>:1691                                    ; preds = %1687, %1681
  %1692 = phi i32 [ %1690, %1687 ], [ %1682, %1681 ]
  %1693 = add i32 %1478, 0
  %1694 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 3, i32 %1693, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1695 = add i32 %1479, 0
  %1696 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 3, i32 %1695, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1697 = add i32 %1480, 0
  %1698 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 3, i32 %1697, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1699 = add i32 %1485, 0
  %1700 = call %dx.types.Handle @dx.op.createHandle(i32 57, i8 0, i32 3, i32 %1699, i1 true)  ; CreateHandle(resourceClass,rangeId,index,nonUniformIndex)
  %1701 = fcmp fast ogt float %1343, 0.000000e+00
  %1702 = select i1 %1701, float %816, float %766
  %1703 = select i1 %1701, float %817, float %767
  %1704 = fmul fast float %1702, %1251
  %1705 = fmul fast float %1704, %1358
  %1706 = fmul fast float %1703, %1252
  %1707 = fmul fast float %1706, %1358
  %1708 = fadd fast float %1705, %1253
  %1709 = fadd fast float %1707, %1254
  %1710 = call float @dx.op.unary.f32(i32 84, float %1708)  ; DerivCoarseY(value)
  %1711 = call float @dx.op.unary.f32(i32 84, float %1709)  ; DerivCoarseY(value)
  %1712 = call float @dx.op.unary.f32(i32 83, float %1708)  ; DerivCoarseX(value)
  %1713 = call float @dx.op.unary.f32(i32 83, float %1709)  ; DerivCoarseX(value)
  %1714 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %28, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1715 = extractvalue %dx.types.CBufRet.f32 %1714, 0
  %1716 = fmul fast float %1715, %1712
  %1717 = fmul fast float %1715, %1713
  %1718 = extractvalue %dx.types.CBufRet.f32 %1714, 1
  %1719 = fmul fast float %1718, %1710
  %1720 = fmul fast float %1718, %1711
  %1721 = icmp ne i32 %1446, -1
  %1722 = and i32 %1692, 65535
  %1723 = icmp eq i32 %1446, %1722
  %1724 = and i1 %1721, %1723
  br i1 %1724, label %1725, label %1743

; <label>:1725                                    ; preds = %1691
  %1726 = call float @dx.op.dot2.f32(i32 54, float %1716, float %1717, float %1716, float %1717)  ; Dot2(ax,ay,bx,by)
  %1727 = call float @dx.op.dot2.f32(i32 54, float %1719, float %1720, float %1719, float %1720)  ; Dot2(ax,ay,bx,by)
  %1728 = call float @dx.op.unary.f32(i32 24, float %1726)  ; Sqrt(value)
  %1729 = call float @dx.op.unary.f32(i32 24, float %1727)  ; Sqrt(value)
  %1730 = call float @dx.op.binary.f32(i32 35, float %1728, float %1729)  ; FMax(a,b)
  %1731 = call float @dx.op.binary.f32(i32 36, float %1728, float %1729)  ; FMin(a,b)
  %1732 = fdiv fast float %1730, %1731
  %1733 = call float @dx.op.unary.f32(i32 28, float %1732)  ; Round_pi(value)
  %1734 = call float @dx.op.binary.f32(i32 36, float %1733, float 4.000000e+00)  ; FMin(a,b)
  %1735 = fmul fast float %1730, 8.192000e+03
  %1736 = fdiv fast float %1735, %1734
  %1737 = call float @dx.op.unary.f32(i32 23, float %1736)  ; Log(value)
  %1738 = fptoui float %1737 to i32
  %1739 = shl i32 %1738, 20
  %1740 = and i32 %1739, 15728640
  %1741 = and i32 %1692, -15728641
  %1742 = or i32 %1740, %1741
  br label %1743

; <label>:1743                                    ; preds = %1725, %1691
  %1744 = phi i32 [ %1742, %1725 ], [ %1692, %1691 ]
  %1745 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1554, %dx.types.Handle %19, float %1708, float %1709, float undef, float undef, i32 0, i32 0, i32 undef, float %1716, float %1717, float undef, float %1719, float %1720, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1746 = extractvalue %dx.types.ResRet.f32 %1745, 0
  %1747 = extractvalue %dx.types.ResRet.f32 %1745, 1
  %1748 = extractvalue %dx.types.ResRet.f32 %1745, 2
  %1749 = icmp ne i32 %1443, -1
  %1750 = and i32 %1744, 65535
  %1751 = icmp eq i32 %1443, %1750
  %1752 = and i1 %1749, %1751
  br i1 %1752, label %1753, label %1771

; <label>:1753                                    ; preds = %1743
  %1754 = call float @dx.op.dot2.f32(i32 54, float %1716, float %1717, float %1716, float %1717)  ; Dot2(ax,ay,bx,by)
  %1755 = call float @dx.op.dot2.f32(i32 54, float %1719, float %1720, float %1719, float %1720)  ; Dot2(ax,ay,bx,by)
  %1756 = call float @dx.op.unary.f32(i32 24, float %1754)  ; Sqrt(value)
  %1757 = call float @dx.op.unary.f32(i32 24, float %1755)  ; Sqrt(value)
  %1758 = call float @dx.op.binary.f32(i32 35, float %1756, float %1757)  ; FMax(a,b)
  %1759 = call float @dx.op.binary.f32(i32 36, float %1756, float %1757)  ; FMin(a,b)
  %1760 = fdiv fast float %1758, %1759
  %1761 = call float @dx.op.unary.f32(i32 28, float %1760)  ; Round_pi(value)
  %1762 = call float @dx.op.binary.f32(i32 36, float %1761, float 4.000000e+00)  ; FMin(a,b)
  %1763 = fmul fast float %1758, 8.192000e+03
  %1764 = fdiv fast float %1763, %1762
  %1765 = call float @dx.op.unary.f32(i32 23, float %1764)  ; Log(value)
  %1766 = fptoui float %1765 to i32
  %1767 = shl i32 %1766, 20
  %1768 = and i32 %1767, 15728640
  %1769 = and i32 %1744, -15728641
  %1770 = or i32 %1768, %1769
  br label %1771

; <label>:1771                                    ; preds = %1753, %1743
  %1772 = phi i32 [ %1770, %1753 ], [ %1744, %1743 ]
  %1773 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1524, %dx.types.Handle %19, float %1708, float %1709, float undef, float undef, i32 0, i32 0, i32 undef, float %1716, float %1717, float undef, float %1719, float %1720, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1774 = extractvalue %dx.types.ResRet.f32 %1773, 0
  %1775 = extractvalue %dx.types.ResRet.f32 %1773, 1
  %1776 = extractvalue %dx.types.ResRet.f32 %1773, 2
  %1777 = extractvalue %dx.types.ResRet.f32 %1773, 3
  %1778 = fmul fast float %1775, 2.000000e+00
  %1779 = fmul fast float %1777, 2.000000e+00
  %1780 = fadd fast float %1778, -1.000000e+00
  %1781 = fadd fast float %1779, -1.000000e+00
  %1782 = fmul fast float %1780, %1780
  %1783 = fcmp fast ogt float %1780, 0.000000e+00
  %1784 = fsub fast float -0.000000e+00, %1782
  %1785 = select i1 %1783, float %1782, float %1784
  %1786 = fmul fast float %1781, %1781
  %1787 = fcmp fast ogt float %1781, 0.000000e+00
  %1788 = fsub fast float -0.000000e+00, %1786
  %1789 = select i1 %1787, float %1786, float %1788
  %1790 = fadd fast float %1785, %1789
  %1791 = fmul fast float %1790, 5.000000e-01
  %1792 = fsub fast float %1785, %1789
  %1793 = fmul fast float %1792, 5.000000e-01
  %1794 = call float @dx.op.unary.f32(i32 6, float %1791)  ; FAbs(value)
  %1795 = fsub fast float 1.000000e+00, %1794
  %1796 = call float @dx.op.unary.f32(i32 6, float %1793)  ; FAbs(value)
  %1797 = fsub fast float %1795, %1796
  %1798 = call float @dx.op.dot3.f32(i32 55, float %1791, float %1793, float %1797, float %1791, float %1793, float %1797)  ; Dot3(ax,ay,az,bx,by,bz)
  %1799 = call float @dx.op.unary.f32(i32 25, float %1798)  ; Rsqrt(value)
  %1800 = fmul fast float %1791, %1799
  %1801 = fmul fast float %1793, %1799
  %1802 = fmul fast float %1799, %1797
  %1803 = fmul fast float %1746, %1238
  %1804 = fmul fast float %1747, %1239
  %1805 = fmul fast float %1748, %1240
  %1806 = call float @dx.op.unary.f32(i32 84, float %816)  ; DerivCoarseY(value)
  %1807 = call float @dx.op.unary.f32(i32 84, float %817)  ; DerivCoarseY(value)
  %1808 = call float @dx.op.unary.f32(i32 83, float %816)  ; DerivCoarseX(value)
  %1809 = call float @dx.op.unary.f32(i32 83, float %817)  ; DerivCoarseX(value)
  %1810 = fmul fast float %1715, %1808
  %1811 = fmul fast float %1715, %1809
  %1812 = fmul fast float %1718, %1806
  %1813 = fmul fast float %1718, %1807
  %1814 = and i32 %1772, 65535
  %1815 = icmp eq i32 %1443, %1814
  %1816 = and i1 %1749, %1815
  br i1 %1816, label %1817, label %1835

; <label>:1817                                    ; preds = %1771
  %1818 = call float @dx.op.dot2.f32(i32 54, float %1810, float %1811, float %1810, float %1811)  ; Dot2(ax,ay,bx,by)
  %1819 = call float @dx.op.dot2.f32(i32 54, float %1812, float %1813, float %1812, float %1813)  ; Dot2(ax,ay,bx,by)
  %1820 = call float @dx.op.unary.f32(i32 24, float %1818)  ; Sqrt(value)
  %1821 = call float @dx.op.unary.f32(i32 24, float %1819)  ; Sqrt(value)
  %1822 = call float @dx.op.binary.f32(i32 35, float %1820, float %1821)  ; FMax(a,b)
  %1823 = call float @dx.op.binary.f32(i32 36, float %1820, float %1821)  ; FMin(a,b)
  %1824 = fdiv fast float %1822, %1823
  %1825 = call float @dx.op.unary.f32(i32 28, float %1824)  ; Round_pi(value)
  %1826 = call float @dx.op.binary.f32(i32 36, float %1825, float 4.000000e+00)  ; FMin(a,b)
  %1827 = fmul fast float %1822, 8.192000e+03
  %1828 = fdiv fast float %1827, %1826
  %1829 = call float @dx.op.unary.f32(i32 23, float %1828)  ; Log(value)
  %1830 = fptoui float %1829 to i32
  %1831 = shl i32 %1830, 20
  %1832 = and i32 %1831, 15728640
  %1833 = and i32 %1772, -15728641
  %1834 = or i32 %1832, %1833
  br label %1835

; <label>:1835                                    ; preds = %1817, %1771
  %1836 = phi i32 [ %1834, %1817 ], [ %1772, %1771 ]
  %1837 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1524, %dx.types.Handle %19, float %816, float %817, float undef, float undef, i32 0, i32 0, i32 undef, float %1810, float %1811, float undef, float %1812, float %1813, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1838 = extractvalue %dx.types.ResRet.f32 %1837, 2
  %1839 = fmul fast float %1774, %1322
  %1840 = fcmp fast ogt float %1360, 0.000000e+00
  %1841 = select i1 %1840, float %816, float %1708
  %1842 = select i1 %1840, float %817, float %1709
  %1843 = call float @dx.op.unary.f32(i32 84, float %1841)  ; DerivCoarseY(value)
  %1844 = call float @dx.op.unary.f32(i32 84, float %1842)  ; DerivCoarseY(value)
  %1845 = call float @dx.op.unary.f32(i32 83, float %1841)  ; DerivCoarseX(value)
  %1846 = call float @dx.op.unary.f32(i32 83, float %1842)  ; DerivCoarseX(value)
  %1847 = fmul fast float %1715, %1845
  %1848 = fmul fast float %1715, %1846
  %1849 = fmul fast float %1718, %1843
  %1850 = fmul fast float %1718, %1844
  %1851 = icmp ne i32 %1452, -1
  %1852 = and i32 %1836, 65535
  %1853 = icmp eq i32 %1452, %1852
  %1854 = and i1 %1851, %1853
  br i1 %1854, label %1855, label %1873

; <label>:1855                                    ; preds = %1835
  %1856 = call float @dx.op.dot2.f32(i32 54, float %1847, float %1848, float %1847, float %1848)  ; Dot2(ax,ay,bx,by)
  %1857 = call float @dx.op.dot2.f32(i32 54, float %1849, float %1850, float %1849, float %1850)  ; Dot2(ax,ay,bx,by)
  %1858 = call float @dx.op.unary.f32(i32 24, float %1856)  ; Sqrt(value)
  %1859 = call float @dx.op.unary.f32(i32 24, float %1857)  ; Sqrt(value)
  %1860 = call float @dx.op.binary.f32(i32 35, float %1858, float %1859)  ; FMax(a,b)
  %1861 = call float @dx.op.binary.f32(i32 36, float %1858, float %1859)  ; FMin(a,b)
  %1862 = fdiv fast float %1860, %1861
  %1863 = call float @dx.op.unary.f32(i32 28, float %1862)  ; Round_pi(value)
  %1864 = call float @dx.op.binary.f32(i32 36, float %1863, float 4.000000e+00)  ; FMin(a,b)
  %1865 = fmul fast float %1860, 8.192000e+03
  %1866 = fdiv fast float %1865, %1864
  %1867 = call float @dx.op.unary.f32(i32 23, float %1866)  ; Log(value)
  %1868 = fptoui float %1867 to i32
  %1869 = shl i32 %1868, 20
  %1870 = and i32 %1869, 15728640
  %1871 = and i32 %1836, -15728641
  %1872 = or i32 %1870, %1871
  br label %1873

; <label>:1873                                    ; preds = %1855, %1835
  %1874 = phi i32 [ %1872, %1855 ], [ %1836, %1835 ]
  %1875 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1574, %dx.types.Handle %19, float %1841, float %1842, float undef, float undef, i32 0, i32 0, i32 undef, float %1847, float %1848, float undef, float %1849, float %1850, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1876 = extractvalue %dx.types.ResRet.f32 %1875, 0
  %1877 = extractvalue %dx.types.ResRet.f32 %1875, 1
  %1878 = extractvalue %dx.types.ResRet.f32 %1875, 2
  %1879 = extractvalue %dx.types.ResRet.f32 %1875, 3
  %1880 = fcmp fast ogt float %1341, 0.000000e+00
  %1881 = select i1 %1880, float %1838, float %1776
  %1882 = fcmp fast ogt float %1368, 0.000000e+00
  br i1 %1882, label %1884, label %1883, !dx.controlflow.hints !82

; <label>:1883                                    ; preds = %1873
  br label %1884

; <label>:1884                                    ; preds = %1883, %1873
  %1885 = phi float [ %1708, %1883 ], [ %1709, %1873 ]
  %1886 = phi float [ %1709, %1883 ], [ %1708, %1873 ]
  %1887 = fmul fast float %1885, %1367
  %1888 = fmul fast float %1886, %1367
  %1889 = fcmp fast ogt float %1369, 0.000000e+00
  br i1 %1889, label %1890, label %1895, !dx.controlflow.hints !83

; <label>:1890                                    ; preds = %1884
  %1891 = fmul fast float %1887, %1255
  %1892 = fmul fast float %1888, %1256
  %1893 = fadd fast float %1891, %1257
  %1894 = fadd fast float %1892, %1258
  br label %1895

; <label>:1895                                    ; preds = %1890, %1884
  %1896 = phi float [ %1893, %1890 ], [ %1887, %1884 ]
  %1897 = phi float [ %1894, %1890 ], [ %1888, %1884 ]
  %1898 = call float @dx.op.unary.f32(i32 84, float %1896)  ; DerivCoarseY(value)
  %1899 = call float @dx.op.unary.f32(i32 84, float %1897)  ; DerivCoarseY(value)
  %1900 = call float @dx.op.unary.f32(i32 83, float %1896)  ; DerivCoarseX(value)
  %1901 = call float @dx.op.unary.f32(i32 83, float %1897)  ; DerivCoarseX(value)
  %1902 = fmul fast float %1715, %1900
  %1903 = fmul fast float %1715, %1901
  %1904 = fmul fast float %1718, %1898
  %1905 = fmul fast float %1718, %1899
  %1906 = icmp ne i32 %1454, -1
  %1907 = and i32 %1874, 65535
  %1908 = icmp eq i32 %1454, %1907
  %1909 = and i1 %1906, %1908
  br i1 %1909, label %1910, label %1928

; <label>:1910                                    ; preds = %1895
  %1911 = call float @dx.op.dot2.f32(i32 54, float %1902, float %1903, float %1902, float %1903)  ; Dot2(ax,ay,bx,by)
  %1912 = call float @dx.op.dot2.f32(i32 54, float %1904, float %1905, float %1904, float %1905)  ; Dot2(ax,ay,bx,by)
  %1913 = call float @dx.op.unary.f32(i32 24, float %1911)  ; Sqrt(value)
  %1914 = call float @dx.op.unary.f32(i32 24, float %1912)  ; Sqrt(value)
  %1915 = call float @dx.op.binary.f32(i32 35, float %1913, float %1914)  ; FMax(a,b)
  %1916 = call float @dx.op.binary.f32(i32 36, float %1913, float %1914)  ; FMin(a,b)
  %1917 = fdiv fast float %1915, %1916
  %1918 = call float @dx.op.unary.f32(i32 28, float %1917)  ; Round_pi(value)
  %1919 = call float @dx.op.binary.f32(i32 36, float %1918, float 4.000000e+00)  ; FMin(a,b)
  %1920 = fmul fast float %1915, 8.192000e+03
  %1921 = fdiv fast float %1920, %1919
  %1922 = call float @dx.op.unary.f32(i32 23, float %1921)  ; Log(value)
  %1923 = fptoui float %1922 to i32
  %1924 = shl i32 %1923, 20
  %1925 = and i32 %1924, 15728640
  %1926 = and i32 %1874, -15728641
  %1927 = or i32 %1925, %1926
  br label %1928

; <label>:1928                                    ; preds = %1910, %1895
  %1929 = phi i32 [ %1927, %1910 ], [ %1874, %1895 ]
  %1930 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1594, %dx.types.Handle %19, float %1896, float %1897, float undef, float undef, i32 0, i32 0, i32 undef, float %1902, float %1903, float undef, float %1904, float %1905, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1931 = extractvalue %dx.types.ResRet.f32 %1930, 0
  %1932 = extractvalue %dx.types.ResRet.f32 %1930, 1
  %1933 = extractvalue %dx.types.ResRet.f32 %1930, 2
  %1934 = extractvalue %dx.types.ResRet.f32 %1930, 3
  %1935 = fmul fast float %1932, 2.000000e+00
  %1936 = fmul fast float %1934, 2.000000e+00
  %1937 = fadd fast float %1935, -1.000000e+00
  %1938 = fadd fast float %1936, -1.000000e+00
  %1939 = fmul fast float %1937, %1937
  %1940 = fcmp fast ogt float %1937, 0.000000e+00
  %1941 = fsub fast float -0.000000e+00, %1939
  %1942 = select i1 %1940, float %1939, float %1941
  %1943 = fmul fast float %1938, %1938
  %1944 = fcmp fast ogt float %1938, 0.000000e+00
  %1945 = fsub fast float -0.000000e+00, %1943
  %1946 = select i1 %1944, float %1943, float %1945
  %1947 = fadd fast float %1942, %1946
  %1948 = fmul fast float %1947, 5.000000e-01
  %1949 = fsub fast float %1942, %1946
  %1950 = fmul fast float %1949, 5.000000e-01
  %1951 = call float @dx.op.unary.f32(i32 6, float %1948)  ; FAbs(value)
  %1952 = fsub fast float 1.000000e+00, %1951
  %1953 = call float @dx.op.unary.f32(i32 6, float %1950)  ; FAbs(value)
  %1954 = fsub fast float %1952, %1953
  %1955 = call float @dx.op.dot3.f32(i32 55, float %1948, float %1950, float %1954, float %1948, float %1950, float %1954)  ; Dot3(ax,ay,az,bx,by,bz)
  %1956 = call float @dx.op.unary.f32(i32 25, float %1955)  ; Rsqrt(value)
  %1957 = fmul fast float %1948, %1956
  %1958 = fmul fast float %1950, %1956
  %1959 = icmp ne i32 %1453, -1
  %1960 = and i32 %1929, 65535
  %1961 = icmp eq i32 %1453, %1960
  %1962 = and i1 %1959, %1961
  br i1 %1962, label %1963, label %1981

; <label>:1963                                    ; preds = %1928
  %1964 = call float @dx.op.dot2.f32(i32 54, float %1902, float %1903, float %1902, float %1903)  ; Dot2(ax,ay,bx,by)
  %1965 = call float @dx.op.dot2.f32(i32 54, float %1904, float %1905, float %1904, float %1905)  ; Dot2(ax,ay,bx,by)
  %1966 = call float @dx.op.unary.f32(i32 24, float %1964)  ; Sqrt(value)
  %1967 = call float @dx.op.unary.f32(i32 24, float %1965)  ; Sqrt(value)
  %1968 = call float @dx.op.binary.f32(i32 35, float %1966, float %1967)  ; FMax(a,b)
  %1969 = call float @dx.op.binary.f32(i32 36, float %1966, float %1967)  ; FMin(a,b)
  %1970 = fdiv fast float %1968, %1969
  %1971 = call float @dx.op.unary.f32(i32 28, float %1970)  ; Round_pi(value)
  %1972 = call float @dx.op.binary.f32(i32 36, float %1971, float 4.000000e+00)  ; FMin(a,b)
  %1973 = fmul fast float %1968, 8.192000e+03
  %1974 = fdiv fast float %1973, %1972
  %1975 = call float @dx.op.unary.f32(i32 23, float %1974)  ; Log(value)
  %1976 = fptoui float %1975 to i32
  %1977 = shl i32 %1976, 20
  %1978 = and i32 %1977, 15728640
  %1979 = and i32 %1929, -15728641
  %1980 = or i32 %1978, %1979
  br label %1981

; <label>:1981                                    ; preds = %1963, %1928
  %1982 = phi i32 [ %1980, %1963 ], [ %1929, %1928 ]
  %1983 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1584, %dx.types.Handle %19, float %1896, float %1897, float undef, float undef, i32 0, i32 0, i32 undef, float %1902, float %1903, float undef, float %1904, float %1905, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1984 = extractvalue %dx.types.ResRet.f32 %1983, 0
  %1985 = extractvalue %dx.types.ResRet.f32 %1983, 1
  %1986 = extractvalue %dx.types.ResRet.f32 %1983, 2
  %1987 = extractvalue %dx.types.ResRet.f32 %1983, 3
  %1988 = fsub fast float 1.000000e+00, %1987
  br i1 %1882, label %1989, label %1992, !dx.controlflow.hints !84

; <label>:1989                                    ; preds = %1981
  %1990 = fsub fast float -0.000000e+00, %1958
  %1991 = fsub fast float -0.000000e+00, %1957
  br label %1992

; <label>:1992                                    ; preds = %1989, %1981
  %1993 = phi float [ %1990, %1989 ], [ %1957, %1981 ]
  %1994 = phi float [ %1991, %1989 ], [ %1958, %1981 ]
  %1995 = fcmp fast ogt float %1378, 0.000000e+00
  br i1 %1995, label %1997, label %1996, !dx.controlflow.hints !82

; <label>:1996                                    ; preds = %1992
  br label %1997

; <label>:1997                                    ; preds = %1996, %1992
  %1998 = phi float [ %1708, %1996 ], [ %1709, %1992 ]
  %1999 = phi float [ %1709, %1996 ], [ %1708, %1992 ]
  %2000 = fmul fast float %1998, %1377
  %2001 = fmul fast float %1999, %1377
  %2002 = fcmp fast ogt float %1379, 0.000000e+00
  br i1 %2002, label %2003, label %2008, !dx.controlflow.hints !83

; <label>:2003                                    ; preds = %1997
  %2004 = fmul fast float %2000, %1263
  %2005 = fmul fast float %2001, %1264
  %2006 = fadd fast float %2004, %1265
  %2007 = fadd fast float %2005, %1266
  br label %2008

; <label>:2008                                    ; preds = %2003, %1997
  %2009 = phi float [ %2006, %2003 ], [ %2000, %1997 ]
  %2010 = phi float [ %2007, %2003 ], [ %2001, %1997 ]
  %2011 = call float @dx.op.unary.f32(i32 84, float %2009)  ; DerivCoarseY(value)
  %2012 = call float @dx.op.unary.f32(i32 84, float %2010)  ; DerivCoarseY(value)
  %2013 = call float @dx.op.unary.f32(i32 83, float %2009)  ; DerivCoarseX(value)
  %2014 = call float @dx.op.unary.f32(i32 83, float %2010)  ; DerivCoarseX(value)
  %2015 = fmul fast float %1715, %2013
  %2016 = fmul fast float %1715, %2014
  %2017 = fmul fast float %1718, %2011
  %2018 = fmul fast float %1718, %2012
  %2019 = icmp ne i32 %1460, -1
  %2020 = and i32 %1982, 65535
  %2021 = icmp eq i32 %1460, %2020
  %2022 = and i1 %2019, %2021
  br i1 %2022, label %2023, label %2041

; <label>:2023                                    ; preds = %2008
  %2024 = call float @dx.op.dot2.f32(i32 54, float %2015, float %2016, float %2015, float %2016)  ; Dot2(ax,ay,bx,by)
  %2025 = call float @dx.op.dot2.f32(i32 54, float %2017, float %2018, float %2017, float %2018)  ; Dot2(ax,ay,bx,by)
  %2026 = call float @dx.op.unary.f32(i32 24, float %2024)  ; Sqrt(value)
  %2027 = call float @dx.op.unary.f32(i32 24, float %2025)  ; Sqrt(value)
  %2028 = call float @dx.op.binary.f32(i32 35, float %2026, float %2027)  ; FMax(a,b)
  %2029 = call float @dx.op.binary.f32(i32 36, float %2026, float %2027)  ; FMin(a,b)
  %2030 = fdiv fast float %2028, %2029
  %2031 = call float @dx.op.unary.f32(i32 28, float %2030)  ; Round_pi(value)
  %2032 = call float @dx.op.binary.f32(i32 36, float %2031, float 4.000000e+00)  ; FMin(a,b)
  %2033 = fmul fast float %2028, 8.192000e+03
  %2034 = fdiv fast float %2033, %2032
  %2035 = call float @dx.op.unary.f32(i32 23, float %2034)  ; Log(value)
  %2036 = fptoui float %2035 to i32
  %2037 = shl i32 %2036, 20
  %2038 = and i32 %2037, 15728640
  %2039 = and i32 %1982, -15728641
  %2040 = or i32 %2038, %2039
  br label %2041

; <label>:2041                                    ; preds = %2023, %2008
  %2042 = phi i32 [ %2040, %2023 ], [ %1982, %2008 ]
  %2043 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1614, %dx.types.Handle %19, float %2009, float %2010, float undef, float undef, i32 0, i32 0, i32 undef, float %2015, float %2016, float undef, float %2017, float %2018, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2044 = extractvalue %dx.types.ResRet.f32 %2043, 0
  %2045 = extractvalue %dx.types.ResRet.f32 %2043, 1
  %2046 = extractvalue %dx.types.ResRet.f32 %2043, 2
  %2047 = extractvalue %dx.types.ResRet.f32 %2043, 3
  %2048 = fmul fast float %2045, 2.000000e+00
  %2049 = fmul fast float %2047, 2.000000e+00
  %2050 = fadd fast float %2048, -1.000000e+00
  %2051 = fadd fast float %2049, -1.000000e+00
  %2052 = fmul fast float %2050, %2050
  %2053 = fcmp fast ogt float %2050, 0.000000e+00
  %2054 = fsub fast float -0.000000e+00, %2052
  %2055 = select i1 %2053, float %2052, float %2054
  %2056 = fmul fast float %2051, %2051
  %2057 = fcmp fast ogt float %2051, 0.000000e+00
  %2058 = fsub fast float -0.000000e+00, %2056
  %2059 = select i1 %2057, float %2056, float %2058
  %2060 = fadd fast float %2055, %2059
  %2061 = fmul fast float %2060, 5.000000e-01
  %2062 = fsub fast float %2055, %2059
  %2063 = fmul fast float %2062, 5.000000e-01
  %2064 = call float @dx.op.unary.f32(i32 6, float %2061)  ; FAbs(value)
  %2065 = fsub fast float 1.000000e+00, %2064
  %2066 = call float @dx.op.unary.f32(i32 6, float %2063)  ; FAbs(value)
  %2067 = fsub fast float %2065, %2066
  %2068 = call float @dx.op.dot3.f32(i32 55, float %2061, float %2063, float %2067, float %2061, float %2063, float %2067)  ; Dot3(ax,ay,az,bx,by,bz)
  %2069 = call float @dx.op.unary.f32(i32 25, float %2068)  ; Rsqrt(value)
  %2070 = fmul fast float %2061, %2069
  %2071 = fmul fast float %2063, %2069
  %2072 = icmp ne i32 %1459, -1
  %2073 = and i32 %2042, 65535
  %2074 = icmp eq i32 %1459, %2073
  %2075 = and i1 %2072, %2074
  br i1 %2075, label %2076, label %2094

; <label>:2076                                    ; preds = %2041
  %2077 = call float @dx.op.dot2.f32(i32 54, float %2015, float %2016, float %2015, float %2016)  ; Dot2(ax,ay,bx,by)
  %2078 = call float @dx.op.dot2.f32(i32 54, float %2017, float %2018, float %2017, float %2018)  ; Dot2(ax,ay,bx,by)
  %2079 = call float @dx.op.unary.f32(i32 24, float %2077)  ; Sqrt(value)
  %2080 = call float @dx.op.unary.f32(i32 24, float %2078)  ; Sqrt(value)
  %2081 = call float @dx.op.binary.f32(i32 35, float %2079, float %2080)  ; FMax(a,b)
  %2082 = call float @dx.op.binary.f32(i32 36, float %2079, float %2080)  ; FMin(a,b)
  %2083 = fdiv fast float %2081, %2082
  %2084 = call float @dx.op.unary.f32(i32 28, float %2083)  ; Round_pi(value)
  %2085 = call float @dx.op.binary.f32(i32 36, float %2084, float 4.000000e+00)  ; FMin(a,b)
  %2086 = fmul fast float %2081, 8.192000e+03
  %2087 = fdiv fast float %2086, %2085
  %2088 = call float @dx.op.unary.f32(i32 23, float %2087)  ; Log(value)
  %2089 = fptoui float %2088 to i32
  %2090 = shl i32 %2089, 20
  %2091 = and i32 %2090, 15728640
  %2092 = and i32 %2042, -15728641
  %2093 = or i32 %2091, %2092
  br label %2094

; <label>:2094                                    ; preds = %2076, %2041
  %2095 = phi i32 [ %2093, %2076 ], [ %2042, %2041 ]
  %2096 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1604, %dx.types.Handle %19, float %2009, float %2010, float undef, float undef, i32 0, i32 0, i32 undef, float %2015, float %2016, float undef, float %2017, float %2018, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2097 = extractvalue %dx.types.ResRet.f32 %2096, 0
  %2098 = extractvalue %dx.types.ResRet.f32 %2096, 1
  %2099 = extractvalue %dx.types.ResRet.f32 %2096, 2
  %2100 = extractvalue %dx.types.ResRet.f32 %2096, 3
  %2101 = fsub fast float 1.000000e+00, %2100
  br i1 %1995, label %2102, label %2105, !dx.controlflow.hints !84

; <label>:2102                                    ; preds = %2094
  %2103 = fsub fast float -0.000000e+00, %2071
  %2104 = fsub fast float -0.000000e+00, %2070
  br label %2105

; <label>:2105                                    ; preds = %2102, %2094
  %2106 = phi float [ %2103, %2102 ], [ %2070, %2094 ]
  %2107 = phi float [ %2104, %2102 ], [ %2071, %2094 ]
  %2108 = fcmp fast ogt float %1390, 0.000000e+00
  br i1 %2108, label %2110, label %2109, !dx.controlflow.hints !82

; <label>:2109                                    ; preds = %2105
  br label %2110

; <label>:2110                                    ; preds = %2109, %2105
  %2111 = phi float [ %1708, %2109 ], [ %1709, %2105 ]
  %2112 = phi float [ %1709, %2109 ], [ %1708, %2105 ]
  %2113 = fmul fast float %2111, %1389
  %2114 = fmul fast float %2112, %1389
  %2115 = fcmp fast ogt float %1391, 0.000000e+00
  br i1 %2115, label %2116, label %2121, !dx.controlflow.hints !83

; <label>:2116                                    ; preds = %2110
  %2117 = fmul fast float %2113, %1271
  %2118 = fmul fast float %2114, %1272
  %2119 = fadd fast float %2117, %1273
  %2120 = fadd fast float %2118, %1274
  br label %2121

; <label>:2121                                    ; preds = %2116, %2110
  %2122 = phi float [ %2119, %2116 ], [ %2113, %2110 ]
  %2123 = phi float [ %2120, %2116 ], [ %2114, %2110 ]
  %2124 = call float @dx.op.unary.f32(i32 84, float %2122)  ; DerivCoarseY(value)
  %2125 = call float @dx.op.unary.f32(i32 84, float %2123)  ; DerivCoarseY(value)
  %2126 = call float @dx.op.unary.f32(i32 83, float %2122)  ; DerivCoarseX(value)
  %2127 = call float @dx.op.unary.f32(i32 83, float %2123)  ; DerivCoarseX(value)
  %2128 = fmul fast float %1715, %2126
  %2129 = fmul fast float %1715, %2127
  %2130 = fmul fast float %1718, %2124
  %2131 = fmul fast float %1718, %2125
  %2132 = icmp ne i32 %1462, -1
  %2133 = and i32 %2095, 65535
  %2134 = icmp eq i32 %1462, %2133
  %2135 = and i1 %2132, %2134
  br i1 %2135, label %2136, label %2154

; <label>:2136                                    ; preds = %2121
  %2137 = call float @dx.op.dot2.f32(i32 54, float %2128, float %2129, float %2128, float %2129)  ; Dot2(ax,ay,bx,by)
  %2138 = call float @dx.op.dot2.f32(i32 54, float %2130, float %2131, float %2130, float %2131)  ; Dot2(ax,ay,bx,by)
  %2139 = call float @dx.op.unary.f32(i32 24, float %2137)  ; Sqrt(value)
  %2140 = call float @dx.op.unary.f32(i32 24, float %2138)  ; Sqrt(value)
  %2141 = call float @dx.op.binary.f32(i32 35, float %2139, float %2140)  ; FMax(a,b)
  %2142 = call float @dx.op.binary.f32(i32 36, float %2139, float %2140)  ; FMin(a,b)
  %2143 = fdiv fast float %2141, %2142
  %2144 = call float @dx.op.unary.f32(i32 28, float %2143)  ; Round_pi(value)
  %2145 = call float @dx.op.binary.f32(i32 36, float %2144, float 4.000000e+00)  ; FMin(a,b)
  %2146 = fmul fast float %2141, 8.192000e+03
  %2147 = fdiv fast float %2146, %2145
  %2148 = call float @dx.op.unary.f32(i32 23, float %2147)  ; Log(value)
  %2149 = fptoui float %2148 to i32
  %2150 = shl i32 %2149, 20
  %2151 = and i32 %2150, 15728640
  %2152 = and i32 %2095, -15728641
  %2153 = or i32 %2151, %2152
  br label %2154

; <label>:2154                                    ; preds = %2136, %2121
  %2155 = phi i32 [ %2153, %2136 ], [ %2095, %2121 ]
  %2156 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1634, %dx.types.Handle %19, float %2122, float %2123, float undef, float undef, i32 0, i32 0, i32 undef, float %2128, float %2129, float undef, float %2130, float %2131, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2157 = extractvalue %dx.types.ResRet.f32 %2156, 0
  %2158 = extractvalue %dx.types.ResRet.f32 %2156, 1
  %2159 = extractvalue %dx.types.ResRet.f32 %2156, 2
  %2160 = extractvalue %dx.types.ResRet.f32 %2156, 3
  %2161 = fmul fast float %2158, 2.000000e+00
  %2162 = fmul fast float %2160, 2.000000e+00
  %2163 = fadd fast float %2161, -1.000000e+00
  %2164 = fadd fast float %2162, -1.000000e+00
  %2165 = fmul fast float %2163, %2163
  %2166 = fcmp fast ogt float %2163, 0.000000e+00
  %2167 = fsub fast float -0.000000e+00, %2165
  %2168 = select i1 %2166, float %2165, float %2167
  %2169 = fmul fast float %2164, %2164
  %2170 = fcmp fast ogt float %2164, 0.000000e+00
  %2171 = fsub fast float -0.000000e+00, %2169
  %2172 = select i1 %2170, float %2169, float %2171
  %2173 = fadd fast float %2168, %2172
  %2174 = fmul fast float %2173, 5.000000e-01
  %2175 = fsub fast float %2168, %2172
  %2176 = fmul fast float %2175, 5.000000e-01
  %2177 = call float @dx.op.unary.f32(i32 6, float %2174)  ; FAbs(value)
  %2178 = fsub fast float 1.000000e+00, %2177
  %2179 = call float @dx.op.unary.f32(i32 6, float %2176)  ; FAbs(value)
  %2180 = fsub fast float %2178, %2179
  %2181 = call float @dx.op.dot3.f32(i32 55, float %2174, float %2176, float %2180, float %2174, float %2176, float %2180)  ; Dot3(ax,ay,az,bx,by,bz)
  %2182 = call float @dx.op.unary.f32(i32 25, float %2181)  ; Rsqrt(value)
  %2183 = fmul fast float %2174, %2182
  %2184 = fmul fast float %2176, %2182
  %2185 = icmp ne i32 %1461, -1
  %2186 = and i32 %2155, 65535
  %2187 = icmp eq i32 %1461, %2186
  %2188 = and i1 %2185, %2187
  br i1 %2188, label %2189, label %2207

; <label>:2189                                    ; preds = %2154
  %2190 = call float @dx.op.dot2.f32(i32 54, float %2128, float %2129, float %2128, float %2129)  ; Dot2(ax,ay,bx,by)
  %2191 = call float @dx.op.dot2.f32(i32 54, float %2130, float %2131, float %2130, float %2131)  ; Dot2(ax,ay,bx,by)
  %2192 = call float @dx.op.unary.f32(i32 24, float %2190)  ; Sqrt(value)
  %2193 = call float @dx.op.unary.f32(i32 24, float %2191)  ; Sqrt(value)
  %2194 = call float @dx.op.binary.f32(i32 35, float %2192, float %2193)  ; FMax(a,b)
  %2195 = call float @dx.op.binary.f32(i32 36, float %2192, float %2193)  ; FMin(a,b)
  %2196 = fdiv fast float %2194, %2195
  %2197 = call float @dx.op.unary.f32(i32 28, float %2196)  ; Round_pi(value)
  %2198 = call float @dx.op.binary.f32(i32 36, float %2197, float 4.000000e+00)  ; FMin(a,b)
  %2199 = fmul fast float %2194, 8.192000e+03
  %2200 = fdiv fast float %2199, %2198
  %2201 = call float @dx.op.unary.f32(i32 23, float %2200)  ; Log(value)
  %2202 = fptoui float %2201 to i32
  %2203 = shl i32 %2202, 20
  %2204 = and i32 %2203, 15728640
  %2205 = and i32 %2155, -15728641
  %2206 = or i32 %2204, %2205
  br label %2207

; <label>:2207                                    ; preds = %2189, %2154
  %2208 = phi i32 [ %2206, %2189 ], [ %2155, %2154 ]
  %2209 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1624, %dx.types.Handle %19, float %2122, float %2123, float undef, float undef, i32 0, i32 0, i32 undef, float %2128, float %2129, float undef, float %2130, float %2131, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2210 = extractvalue %dx.types.ResRet.f32 %2209, 0
  %2211 = extractvalue %dx.types.ResRet.f32 %2209, 1
  %2212 = extractvalue %dx.types.ResRet.f32 %2209, 2
  %2213 = extractvalue %dx.types.ResRet.f32 %2209, 3
  %2214 = fsub fast float 1.000000e+00, %2213
  br i1 %2108, label %2215, label %2218, !dx.controlflow.hints !84

; <label>:2215                                    ; preds = %2207
  %2216 = fsub fast float -0.000000e+00, %2184
  %2217 = fsub fast float -0.000000e+00, %2183
  br label %2218

; <label>:2218                                    ; preds = %2215, %2207
  %2219 = phi float [ %2216, %2215 ], [ %2183, %2207 ]
  %2220 = phi float [ %2217, %2215 ], [ %2184, %2207 ]
  %2221 = fcmp fast ogt float %1361, 0.000000e+00
  br i1 %2221, label %2223, label %2222, !dx.controlflow.hints !85

; <label>:2222                                    ; preds = %2218
  br label %2223

; <label>:2223                                    ; preds = %2222, %2218
  %2224 = phi float [ %1803, %2222 ], [ 5.000000e-01, %2218 ]
  %2225 = phi float [ %1804, %2222 ], [ 5.000000e-01, %2218 ]
  %2226 = phi float [ %1805, %2222 ], [ 5.000000e-01, %2218 ]
  %2227 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1881)  ; FMin(a,b)
  br i1 %2221, label %2229, label %2228, !dx.controlflow.hints !86

; <label>:2228                                    ; preds = %2223
  br label %2229

; <label>:2229                                    ; preds = %2228, %2223
  %2230 = phi float [ %1839, %2228 ], [ 5.000000e-01, %2223 ]
  %2231 = fcmp fast ogt float %1363, 0.000000e+00
  br i1 %2231, label %2232, label %2233, !dx.controlflow.hints !87

; <label>:2232                                    ; preds = %2229
  br label %2233

; <label>:2233                                    ; preds = %2232, %2229
  %2234 = phi float [ %1876, %2232 ], [ 0.000000e+00, %2229 ]
  %2235 = fcmp fast ogt float %1375, 0.000000e+00
  br i1 %2235, label %2237, label %2236, !dx.controlflow.hints !88

; <label>:2236                                    ; preds = %2233
  br label %2237

; <label>:2237                                    ; preds = %2236, %2233
  %2238 = phi float [ 1.000000e+00, %2236 ], [ %1933, %2233 ]
  %2239 = call float @dx.op.unary.f32(i32 24, float %1984)  ; Sqrt(value)
  %2240 = call float @dx.op.unary.f32(i32 24, float %1985)  ; Sqrt(value)
  %2241 = call float @dx.op.unary.f32(i32 24, float %1986)  ; Sqrt(value)
  %2242 = fmul fast float %1370, 2.000000e+00
  %2243 = fcmp fast ogt float %1362, 0.000000e+00
  %2244 = fsub fast float 1.000000e+00, %1373
  %2245 = fadd fast float %1374, 1.000000e+00
  %2246 = fmul fast float %2245, %2244
  %2247 = fsub fast float %1374, %2246
  %2248 = fcmp fast oeq float %1374, 0.000000e+00
  %2249 = select i1 %2248, float 0x3F1A36E2E0000000, float %1374
  br i1 %2243, label %2250, label %2260, !dx.controlflow.hints !89

; <label>:2250                                    ; preds = %2237
  %2251 = fmul fast float %2238, %2234
  %2252 = fadd fast float %2247, %2251
  %2253 = call float @dx.op.unary.f32(i32 7, float %2252)  ; Saturate(value)
  %2254 = fdiv fast float %2253, %2249
  %2255 = call float @dx.op.unary.f32(i32 7, float %2254)  ; Saturate(value)
  %2256 = fmul fast float %2255, 2.000000e+00
  %2257 = fsub fast float 3.000000e+00, %2256
  %2258 = fmul fast float %2255, %2255
  %2259 = fmul fast float %2258, %2257
  br label %2270

; <label>:2260                                    ; preds = %2237
  %2261 = fadd fast float %2247, %2238
  %2262 = call float @dx.op.unary.f32(i32 7, float %2261)  ; Saturate(value)
  %2263 = fdiv fast float %2262, %2249
  %2264 = call float @dx.op.unary.f32(i32 7, float %2263)  ; Saturate(value)
  %2265 = fmul fast float %2264, 2.000000e+00
  %2266 = fsub fast float 3.000000e+00, %2265
  %2267 = fmul fast float %2264, %2264
  %2268 = fmul fast float %2267, %2234
  %2269 = fmul fast float %2268, %2266
  br label %2270

; <label>:2270                                    ; preds = %2260, %2250
  %2271 = phi float [ %2259, %2250 ], [ %2269, %2260 ]
  %2272 = fmul fast float %2242, %1931
  %2273 = fmul fast float %1371, 2.000000e+00
  %2274 = fmul fast float %1372, 2.000000e+00
  %2275 = fmul fast float %1259, 2.000000e+00
  %2276 = fmul fast float %2275, %2239
  %2277 = fmul fast float %1260, 2.000000e+00
  %2278 = fmul fast float %2277, %2240
  %2279 = fmul fast float %1261, 2.000000e+00
  %2280 = fmul fast float %2279, %2241
  %2281 = fmul fast float %2273, %1988
  %2282 = fmul fast float %2276, %2276
  %2283 = fmul fast float %2278, %2278
  %2284 = fmul fast float %2280, %2280
  %2285 = fmul fast float %1993, %2274
  %2286 = fmul fast float %1994, %2274
  %2287 = call float @dx.op.dot3.f32(i32 55, float %2285, float %2286, float 1.000000e+00, float %2285, float %2286, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2288 = call float @dx.op.unary.f32(i32 25, float %2287)  ; Rsqrt(value)
  %2289 = fsub fast float %2272, %2230
  %2290 = fmul fast float %2289, %1301
  %2291 = fmul fast float %2290, %2271
  %2292 = fadd fast float %2291, %2230
  %2293 = fsub fast float %2282, %2224
  %2294 = fsub fast float %2283, %2225
  %2295 = fsub fast float %2284, %2226
  %2296 = fmul fast float %2293, %1262
  %2297 = fmul fast float %2296, %2271
  %2298 = fmul fast float %2294, %1262
  %2299 = fmul fast float %2298, %2271
  %2300 = fmul fast float %2295, %1262
  %2301 = fmul fast float %2300, %2271
  %2302 = fadd fast float %2297, %2224
  %2303 = fadd fast float %2299, %2225
  %2304 = fadd fast float %2301, %2226
  %2305 = fadd fast float %2288, -1.000000e+00
  %2306 = fmul fast float %2271, %2285
  %2307 = fmul fast float %2306, %2288
  %2308 = fmul fast float %2271, %2286
  %2309 = fmul fast float %2308, %2288
  %2310 = fmul fast float %2305, %2271
  %2311 = fadd fast float %2310, 1.000000e+00
  %2312 = fsub fast float %2281, %1323
  %2313 = fmul fast float %2271, %2312
  %2314 = fadd fast float %2313, %1323
  %2315 = fmul fast float %1386, 2.000000e+00
  %2316 = fmul fast float %2271, %1933
  %2317 = fadd fast float %2315, -1.000000e+00
  %2318 = fadd fast float %2317, %2316
  %2319 = call float @dx.op.unary.f32(i32 7, float %2318)  ; Saturate(value)
  %2320 = fsub fast float %2046, %2319
  %2321 = call float @dx.op.unary.f32(i32 7, float %2320)  ; Saturate(value)
  %2322 = fcmp fast ogt float %1386, 0.000000e+00
  br i1 %2322, label %2324, label %2323, !dx.controlflow.hints !90

; <label>:2323                                    ; preds = %2270
  br label %2324

; <label>:2324                                    ; preds = %2323, %2270
  %2325 = phi float [ %2046, %2323 ], [ %2321, %2270 ]
  %2326 = fcmp fast ogt float %1364, 0.000000e+00
  br i1 %2326, label %2327, label %2328, !dx.controlflow.hints !87

; <label>:2327                                    ; preds = %2324
  br label %2328

; <label>:2328                                    ; preds = %2327, %2324
  %2329 = phi float [ %1877, %2327 ], [ 0.000000e+00, %2324 ]
  %2330 = fcmp fast ogt float %1385, 0.000000e+00
  br i1 %2330, label %2332, label %2331, !dx.controlflow.hints !88

; <label>:2331                                    ; preds = %2328
  br label %2332

; <label>:2332                                    ; preds = %2331, %2328
  %2333 = phi float [ 1.000000e+00, %2331 ], [ %2325, %2328 ]
  %2334 = call float @dx.op.unary.f32(i32 24, float %2097)  ; Sqrt(value)
  %2335 = call float @dx.op.unary.f32(i32 24, float %2098)  ; Sqrt(value)
  %2336 = call float @dx.op.unary.f32(i32 24, float %2099)  ; Sqrt(value)
  %2337 = fmul fast float %1380, 2.000000e+00
  %2338 = fsub fast float 1.000000e+00, %1383
  %2339 = fadd fast float %1384, 1.000000e+00
  %2340 = fmul fast float %2339, %2338
  %2341 = fsub fast float %1384, %2340
  %2342 = fcmp fast oeq float %1384, 0.000000e+00
  %2343 = select i1 %2342, float 0x3F1A36E2E0000000, float %1384
  br i1 %2243, label %2344, label %2372, !dx.controlflow.hints !89

; <label>:2344                                    ; preds = %2332
  %2345 = fmul fast float %2333, %2329
  %2346 = fmul fast float %2333, %2329
  %2347 = fmul fast float %2333, %2329
  %2348 = fadd fast float %2341, %2345
  %2349 = fadd fast float %2341, %2346
  %2350 = fadd fast float %2341, %2347
  %2351 = call float @dx.op.unary.f32(i32 7, float %2348)  ; Saturate(value)
  %2352 = call float @dx.op.unary.f32(i32 7, float %2349)  ; Saturate(value)
  %2353 = call float @dx.op.unary.f32(i32 7, float %2350)  ; Saturate(value)
  %2354 = fdiv fast float %2351, %2343
  %2355 = call float @dx.op.unary.f32(i32 7, float %2354)  ; Saturate(value)
  %2356 = fmul fast float %2355, 2.000000e+00
  %2357 = fsub fast float 3.000000e+00, %2356
  %2358 = fmul fast float %2355, %2355
  %2359 = fmul fast float %2358, %2357
  %2360 = fdiv fast float %2352, %2343
  %2361 = call float @dx.op.unary.f32(i32 7, float %2360)  ; Saturate(value)
  %2362 = fmul fast float %2361, 2.000000e+00
  %2363 = fsub fast float 3.000000e+00, %2362
  %2364 = fmul fast float %2361, %2361
  %2365 = fmul fast float %2364, %2363
  %2366 = fdiv fast float %2353, %2343
  %2367 = call float @dx.op.unary.f32(i32 7, float %2366)  ; Saturate(value)
  %2368 = fmul fast float %2367, 2.000000e+00
  %2369 = fsub fast float 3.000000e+00, %2368
  %2370 = fmul fast float %2367, %2367
  %2371 = fmul fast float %2370, %2369
  br label %2400

; <label>:2372                                    ; preds = %2332
  %2373 = fadd fast float %2341, %2333
  %2374 = fadd fast float %2341, %2333
  %2375 = fadd fast float %2341, %2333
  %2376 = call float @dx.op.unary.f32(i32 7, float %2373)  ; Saturate(value)
  %2377 = call float @dx.op.unary.f32(i32 7, float %2374)  ; Saturate(value)
  %2378 = call float @dx.op.unary.f32(i32 7, float %2375)  ; Saturate(value)
  %2379 = fdiv fast float %2376, %2343
  %2380 = call float @dx.op.unary.f32(i32 7, float %2379)  ; Saturate(value)
  %2381 = fmul fast float %2380, 2.000000e+00
  %2382 = fsub fast float 3.000000e+00, %2381
  %2383 = fdiv fast float %2377, %2343
  %2384 = call float @dx.op.unary.f32(i32 7, float %2383)  ; Saturate(value)
  %2385 = fmul fast float %2384, 2.000000e+00
  %2386 = fsub fast float 3.000000e+00, %2385
  %2387 = fdiv fast float %2378, %2343
  %2388 = call float @dx.op.unary.f32(i32 7, float %2387)  ; Saturate(value)
  %2389 = fmul fast float %2388, 2.000000e+00
  %2390 = fsub fast float 3.000000e+00, %2389
  %2391 = fmul fast float %2380, %2380
  %2392 = fmul fast float %2391, %2329
  %2393 = fmul fast float %2392, %2382
  %2394 = fmul fast float %2384, %2384
  %2395 = fmul fast float %2394, %2329
  %2396 = fmul fast float %2395, %2386
  %2397 = fmul fast float %2388, %2388
  %2398 = fmul fast float %2397, %2329
  %2399 = fmul fast float %2398, %2390
  br label %2400

; <label>:2400                                    ; preds = %2372, %2344
  %2401 = phi float [ %2359, %2344 ], [ %2393, %2372 ]
  %2402 = phi float [ %2365, %2344 ], [ %2396, %2372 ]
  %2403 = phi float [ %2371, %2344 ], [ %2399, %2372 ]
  %2404 = fmul fast float %2337, %2044
  %2405 = fmul fast float %1381, 2.000000e+00
  %2406 = fmul fast float %1382, 2.000000e+00
  %2407 = fmul fast float %1267, 2.000000e+00
  %2408 = fmul fast float %2407, %2334
  %2409 = fmul fast float %1268, 2.000000e+00
  %2410 = fmul fast float %2409, %2335
  %2411 = fmul fast float %1269, 2.000000e+00
  %2412 = fmul fast float %2411, %2336
  %2413 = fcmp fast ogt float %1388, 0.000000e+00
  br i1 %2413, label %2415, label %2414, !dx.controlflow.hints !91

; <label>:2414                                    ; preds = %2400
  br label %2415

; <label>:2415                                    ; preds = %2414, %2400
  %2416 = phi float [ 0.000000e+00, %2414 ], [ %2307, %2400 ]
  %2417 = phi float [ 0.000000e+00, %2414 ], [ %2309, %2400 ]
  %2418 = phi float [ 1.000000e+00, %2414 ], [ %2311, %2400 ]
  %2419 = fmul fast float %2405, %2101
  %2420 = fmul fast float %2408, %2408
  %2421 = fmul fast float %2410, %2410
  %2422 = fmul fast float %2412, %2412
  %2423 = fmul fast float %2106, %2406
  %2424 = fmul fast float %2107, %2406
  %2425 = fadd fast float %2416, %2423
  %2426 = fadd fast float %2417, %2424
  %2427 = call float @dx.op.dot3.f32(i32 55, float %2425, float %2426, float %2418, float %2425, float %2426, float %2418)  ; Dot3(ax,ay,az,bx,by,bz)
  %2428 = call float @dx.op.unary.f32(i32 25, float %2427)  ; Rsqrt(value)
  %2429 = fmul fast float %2428, %2425
  %2430 = fmul fast float %2428, %2426
  %2431 = fmul fast float %2428, %2418
  %2432 = fsub fast float %2404, %2292
  %2433 = fmul fast float %2432, %1302
  %2434 = fmul fast float %2433, %2401
  %2435 = fadd fast float %2434, %2292
  %2436 = fsub fast float %2420, %2302
  %2437 = fsub fast float %2421, %2303
  %2438 = fsub fast float %2422, %2304
  %2439 = fmul fast float %2436, %1270
  %2440 = fmul fast float %2439, %2401
  %2441 = fmul fast float %2437, %1270
  %2442 = fmul fast float %2441, %2402
  %2443 = fmul fast float %2438, %1270
  %2444 = fmul fast float %2443, %2403
  %2445 = fadd fast float %2440, %2302
  %2446 = fadd fast float %2442, %2303
  %2447 = fadd fast float %2444, %2304
  %2448 = fsub fast float %2429, %2307
  %2449 = fsub fast float %2430, %2309
  %2450 = fsub fast float %2431, %2311
  %2451 = fmul fast float %2448, %2401
  %2452 = fmul fast float %2449, %2402
  %2453 = fmul fast float %2450, %2403
  %2454 = fadd fast float %2451, %2307
  %2455 = fadd fast float %2452, %2309
  %2456 = fadd fast float %2453, %2311
  %2457 = fsub fast float %2419, %2314
  %2458 = fmul fast float %2401, %2457
  %2459 = fadd fast float %2458, %2314
  %2460 = fcmp fast ogt float %1402, 0.000000e+00
  br i1 %2460, label %2462, label %2461, !dx.controlflow.hints !82

; <label>:2461                                    ; preds = %2415
  br label %2462

; <label>:2462                                    ; preds = %2461, %2415
  %2463 = phi float [ %1708, %2461 ], [ %1709, %2415 ]
  %2464 = phi float [ %1709, %2461 ], [ %1708, %2415 ]
  %2465 = fmul fast float %2463, %1401
  %2466 = fmul fast float %2464, %1401
  %2467 = fcmp fast ogt float %1403, 0.000000e+00
  br i1 %2467, label %2468, label %2473, !dx.controlflow.hints !83

; <label>:2468                                    ; preds = %2462
  %2469 = fmul fast float %2465, %1279
  %2470 = fmul fast float %2466, %1280
  %2471 = fadd fast float %2469, %1281
  %2472 = fadd fast float %2470, %1282
  br label %2473

; <label>:2473                                    ; preds = %2468, %2462
  %2474 = phi float [ %2471, %2468 ], [ %2465, %2462 ]
  %2475 = phi float [ %2472, %2468 ], [ %2466, %2462 ]
  %2476 = call float @dx.op.unary.f32(i32 84, float %2474)  ; DerivCoarseY(value)
  %2477 = call float @dx.op.unary.f32(i32 84, float %2475)  ; DerivCoarseY(value)
  %2478 = call float @dx.op.unary.f32(i32 83, float %2474)  ; DerivCoarseX(value)
  %2479 = call float @dx.op.unary.f32(i32 83, float %2475)  ; DerivCoarseX(value)
  %2480 = fmul fast float %1715, %2478
  %2481 = fmul fast float %1715, %2479
  %2482 = fmul fast float %1718, %2476
  %2483 = fmul fast float %1718, %2477
  %2484 = icmp ne i32 %1468, -1
  %2485 = and i32 %2208, 65535
  %2486 = icmp eq i32 %1468, %2485
  %2487 = and i1 %2484, %2486
  br i1 %2487, label %2488, label %2506

; <label>:2488                                    ; preds = %2473
  %2489 = call float @dx.op.dot2.f32(i32 54, float %2480, float %2481, float %2480, float %2481)  ; Dot2(ax,ay,bx,by)
  %2490 = call float @dx.op.dot2.f32(i32 54, float %2482, float %2483, float %2482, float %2483)  ; Dot2(ax,ay,bx,by)
  %2491 = call float @dx.op.unary.f32(i32 24, float %2489)  ; Sqrt(value)
  %2492 = call float @dx.op.unary.f32(i32 24, float %2490)  ; Sqrt(value)
  %2493 = call float @dx.op.binary.f32(i32 35, float %2491, float %2492)  ; FMax(a,b)
  %2494 = call float @dx.op.binary.f32(i32 36, float %2491, float %2492)  ; FMin(a,b)
  %2495 = fdiv fast float %2493, %2494
  %2496 = call float @dx.op.unary.f32(i32 28, float %2495)  ; Round_pi(value)
  %2497 = call float @dx.op.binary.f32(i32 36, float %2496, float 4.000000e+00)  ; FMin(a,b)
  %2498 = fmul fast float %2493, 8.192000e+03
  %2499 = fdiv fast float %2498, %2497
  %2500 = call float @dx.op.unary.f32(i32 23, float %2499)  ; Log(value)
  %2501 = fptoui float %2500 to i32
  %2502 = shl i32 %2501, 20
  %2503 = and i32 %2502, 15728640
  %2504 = and i32 %2208, -15728641
  %2505 = or i32 %2503, %2504
  br label %2506

; <label>:2506                                    ; preds = %2488, %2473
  %2507 = phi i32 [ %2505, %2488 ], [ %2208, %2473 ]
  %2508 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1654, %dx.types.Handle %19, float %2474, float %2475, float undef, float undef, i32 0, i32 0, i32 undef, float %2480, float %2481, float undef, float %2482, float %2483, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2509 = extractvalue %dx.types.ResRet.f32 %2508, 0
  %2510 = extractvalue %dx.types.ResRet.f32 %2508, 1
  %2511 = extractvalue %dx.types.ResRet.f32 %2508, 2
  %2512 = extractvalue %dx.types.ResRet.f32 %2508, 3
  %2513 = fmul fast float %2510, 2.000000e+00
  %2514 = fmul fast float %2512, 2.000000e+00
  %2515 = fadd fast float %2513, -1.000000e+00
  %2516 = fadd fast float %2514, -1.000000e+00
  %2517 = fmul fast float %2515, %2515
  %2518 = fcmp fast ogt float %2515, 0.000000e+00
  %2519 = fsub fast float -0.000000e+00, %2517
  %2520 = select i1 %2518, float %2517, float %2519
  %2521 = fmul fast float %2516, %2516
  %2522 = fcmp fast ogt float %2516, 0.000000e+00
  %2523 = fsub fast float -0.000000e+00, %2521
  %2524 = select i1 %2522, float %2521, float %2523
  %2525 = fadd fast float %2520, %2524
  %2526 = fmul fast float %2525, 5.000000e-01
  %2527 = fsub fast float %2520, %2524
  %2528 = fmul fast float %2527, 5.000000e-01
  %2529 = call float @dx.op.unary.f32(i32 6, float %2526)  ; FAbs(value)
  %2530 = fsub fast float 1.000000e+00, %2529
  %2531 = call float @dx.op.unary.f32(i32 6, float %2528)  ; FAbs(value)
  %2532 = fsub fast float %2530, %2531
  %2533 = call float @dx.op.dot3.f32(i32 55, float %2526, float %2528, float %2532, float %2526, float %2528, float %2532)  ; Dot3(ax,ay,az,bx,by,bz)
  %2534 = call float @dx.op.unary.f32(i32 25, float %2533)  ; Rsqrt(value)
  %2535 = fmul fast float %2526, %2534
  %2536 = fmul fast float %2528, %2534
  %2537 = icmp ne i32 %1467, -1
  %2538 = and i32 %2507, 65535
  %2539 = icmp eq i32 %1467, %2538
  %2540 = and i1 %2537, %2539
  br i1 %2540, label %2541, label %2559

; <label>:2541                                    ; preds = %2506
  %2542 = call float @dx.op.dot2.f32(i32 54, float %2480, float %2481, float %2480, float %2481)  ; Dot2(ax,ay,bx,by)
  %2543 = call float @dx.op.dot2.f32(i32 54, float %2482, float %2483, float %2482, float %2483)  ; Dot2(ax,ay,bx,by)
  %2544 = call float @dx.op.unary.f32(i32 24, float %2542)  ; Sqrt(value)
  %2545 = call float @dx.op.unary.f32(i32 24, float %2543)  ; Sqrt(value)
  %2546 = call float @dx.op.binary.f32(i32 35, float %2544, float %2545)  ; FMax(a,b)
  %2547 = call float @dx.op.binary.f32(i32 36, float %2544, float %2545)  ; FMin(a,b)
  %2548 = fdiv fast float %2546, %2547
  %2549 = call float @dx.op.unary.f32(i32 28, float %2548)  ; Round_pi(value)
  %2550 = call float @dx.op.binary.f32(i32 36, float %2549, float 4.000000e+00)  ; FMin(a,b)
  %2551 = fmul fast float %2546, 8.192000e+03
  %2552 = fdiv fast float %2551, %2550
  %2553 = call float @dx.op.unary.f32(i32 23, float %2552)  ; Log(value)
  %2554 = fptoui float %2553 to i32
  %2555 = shl i32 %2554, 20
  %2556 = and i32 %2555, 15728640
  %2557 = and i32 %2507, -15728641
  %2558 = or i32 %2556, %2557
  br label %2559

; <label>:2559                                    ; preds = %2541, %2506
  %2560 = phi i32 [ %2558, %2541 ], [ %2507, %2506 ]
  %2561 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1644, %dx.types.Handle %19, float %2474, float %2475, float undef, float undef, i32 0, i32 0, i32 undef, float %2480, float %2481, float undef, float %2482, float %2483, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2562 = extractvalue %dx.types.ResRet.f32 %2561, 0
  %2563 = extractvalue %dx.types.ResRet.f32 %2561, 1
  %2564 = extractvalue %dx.types.ResRet.f32 %2561, 2
  %2565 = extractvalue %dx.types.ResRet.f32 %2561, 3
  %2566 = fsub fast float 1.000000e+00, %2565
  br i1 %2460, label %2567, label %2570, !dx.controlflow.hints !84

; <label>:2567                                    ; preds = %2559
  %2568 = fsub fast float -0.000000e+00, %2536
  %2569 = fsub fast float -0.000000e+00, %2535
  br label %2570

; <label>:2570                                    ; preds = %2567, %2559
  %2571 = phi float [ %2568, %2567 ], [ %2535, %2559 ]
  %2572 = phi float [ %2569, %2567 ], [ %2536, %2559 ]
  %2573 = icmp ne i32 %1444, -1
  %2574 = and i32 %2560, 65535
  %2575 = icmp eq i32 %1444, %2574
  %2576 = and i1 %2573, %2575
  br i1 %2576, label %2577, label %2595

; <label>:2577                                    ; preds = %2570
  %2578 = call float @dx.op.dot2.f32(i32 54, float %1716, float %1717, float %1716, float %1717)  ; Dot2(ax,ay,bx,by)
  %2579 = call float @dx.op.dot2.f32(i32 54, float %1719, float %1720, float %1719, float %1720)  ; Dot2(ax,ay,bx,by)
  %2580 = call float @dx.op.unary.f32(i32 24, float %2578)  ; Sqrt(value)
  %2581 = call float @dx.op.unary.f32(i32 24, float %2579)  ; Sqrt(value)
  %2582 = call float @dx.op.binary.f32(i32 35, float %2580, float %2581)  ; FMax(a,b)
  %2583 = call float @dx.op.binary.f32(i32 36, float %2580, float %2581)  ; FMin(a,b)
  %2584 = fdiv fast float %2582, %2583
  %2585 = call float @dx.op.unary.f32(i32 28, float %2584)  ; Round_pi(value)
  %2586 = call float @dx.op.binary.f32(i32 36, float %2585, float 4.000000e+00)  ; FMin(a,b)
  %2587 = fmul fast float %2582, 8.192000e+03
  %2588 = fdiv fast float %2587, %2586
  %2589 = call float @dx.op.unary.f32(i32 23, float %2588)  ; Log(value)
  %2590 = fptoui float %2589 to i32
  %2591 = shl i32 %2590, 20
  %2592 = and i32 %2591, 15728640
  %2593 = and i32 %2560, -15728641
  %2594 = or i32 %2592, %2593
  br label %2595

; <label>:2595                                    ; preds = %2577, %2570
  %2596 = phi i32 [ %2594, %2577 ], [ %2560, %2570 ]
  %2597 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1534, %dx.types.Handle %19, float %1708, float %1709, float undef, float undef, i32 0, i32 0, i32 undef, float %1716, float %1717, float undef, float %1719, float %1720, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2598 = extractvalue %dx.types.ResRet.f32 %2597, 0
  %2599 = extractvalue %dx.types.ResRet.f32 %2597, 1
  %2600 = extractvalue %dx.types.ResRet.f32 %2597, 2
  %2601 = fmul fast float %1398, 2.000000e+00
  %2602 = fsub fast float %2046, %2316
  %2603 = fmul fast float %2401, %2602
  %2604 = fadd fast float %2603, %2316
  %2605 = fadd fast float %2601, -1.000000e+00
  %2606 = fadd fast float %2605, %2604
  %2607 = fadd fast float %2605, %2316
  %2608 = fadd fast float %2607, %2603
  %2609 = call float @dx.op.unary.f32(i32 7, float %2606)  ; Saturate(value)
  %2610 = call float @dx.op.unary.f32(i32 7, float %2608)  ; Saturate(value)
  %2611 = fsub fast float %2159, %2609
  %2612 = fsub fast float %2159, %2610
  %2613 = call float @dx.op.unary.f32(i32 7, float %2611)  ; Saturate(value)
  %2614 = call float @dx.op.unary.f32(i32 7, float %2612)  ; Saturate(value)
  %2615 = fcmp fast ogt float %1398, 0.000000e+00
  br i1 %2615, label %2617, label %2616, !dx.controlflow.hints !90

; <label>:2616                                    ; preds = %2595
  br label %2617

; <label>:2617                                    ; preds = %2616, %2595
  %2618 = phi float [ %2159, %2616 ], [ %2613, %2595 ]
  %2619 = phi float [ %2159, %2616 ], [ %2614, %2595 ]
  %2620 = fcmp fast ogt float %1365, 0.000000e+00
  br i1 %2620, label %2621, label %2622, !dx.controlflow.hints !87

; <label>:2621                                    ; preds = %2617
  br label %2622

; <label>:2622                                    ; preds = %2621, %2617
  %2623 = phi float [ %1878, %2621 ], [ 0.000000e+00, %2617 ]
  %2624 = fcmp fast ogt float %1397, 0.000000e+00
  br i1 %2624, label %2626, label %2625, !dx.controlflow.hints !88

; <label>:2625                                    ; preds = %2622
  br label %2626

; <label>:2626                                    ; preds = %2625, %2622
  %2627 = phi float [ 1.000000e+00, %2625 ], [ %2618, %2622 ]
  %2628 = phi float [ 1.000000e+00, %2625 ], [ %2619, %2622 ]
  %2629 = call float @dx.op.unary.f32(i32 24, float %2210)  ; Sqrt(value)
  %2630 = call float @dx.op.unary.f32(i32 24, float %2211)  ; Sqrt(value)
  %2631 = call float @dx.op.unary.f32(i32 24, float %2212)  ; Sqrt(value)
  %2632 = fmul fast float %1392, 2.000000e+00
  %2633 = fsub fast float 1.000000e+00, %1395
  %2634 = fadd fast float %1396, 1.000000e+00
  %2635 = fmul fast float %2634, %2633
  %2636 = fsub fast float %1396, %2635
  %2637 = fcmp fast oeq float %1396, 0.000000e+00
  %2638 = select i1 %2637, float 0x3F1A36E2E0000000, float %1396
  br i1 %2243, label %2639, label %2667, !dx.controlflow.hints !89

; <label>:2639                                    ; preds = %2626
  %2640 = fmul fast float %2627, %2623
  %2641 = fmul fast float %2628, %2623
  %2642 = fmul fast float %2628, %2623
  %2643 = fadd fast float %2636, %2640
  %2644 = fadd fast float %2636, %2641
  %2645 = fadd fast float %2636, %2642
  %2646 = call float @dx.op.unary.f32(i32 7, float %2643)  ; Saturate(value)
  %2647 = call float @dx.op.unary.f32(i32 7, float %2644)  ; Saturate(value)
  %2648 = call float @dx.op.unary.f32(i32 7, float %2645)  ; Saturate(value)
  %2649 = fdiv fast float %2646, %2638
  %2650 = call float @dx.op.unary.f32(i32 7, float %2649)  ; Saturate(value)
  %2651 = fmul fast float %2650, 2.000000e+00
  %2652 = fsub fast float 3.000000e+00, %2651
  %2653 = fmul fast float %2650, %2650
  %2654 = fmul fast float %2653, %2652
  %2655 = fdiv fast float %2647, %2638
  %2656 = call float @dx.op.unary.f32(i32 7, float %2655)  ; Saturate(value)
  %2657 = fmul fast float %2656, 2.000000e+00
  %2658 = fsub fast float 3.000000e+00, %2657
  %2659 = fmul fast float %2656, %2656
  %2660 = fmul fast float %2659, %2658
  %2661 = fdiv fast float %2648, %2638
  %2662 = call float @dx.op.unary.f32(i32 7, float %2661)  ; Saturate(value)
  %2663 = fmul fast float %2662, 2.000000e+00
  %2664 = fsub fast float 3.000000e+00, %2663
  %2665 = fmul fast float %2662, %2662
  %2666 = fmul fast float %2665, %2664
  br label %2695

; <label>:2667                                    ; preds = %2626
  %2668 = fadd fast float %2636, %2627
  %2669 = fadd fast float %2636, %2628
  %2670 = fadd fast float %2636, %2628
  %2671 = call float @dx.op.unary.f32(i32 7, float %2668)  ; Saturate(value)
  %2672 = call float @dx.op.unary.f32(i32 7, float %2669)  ; Saturate(value)
  %2673 = call float @dx.op.unary.f32(i32 7, float %2670)  ; Saturate(value)
  %2674 = fdiv fast float %2671, %2638
  %2675 = call float @dx.op.unary.f32(i32 7, float %2674)  ; Saturate(value)
  %2676 = fmul fast float %2675, 2.000000e+00
  %2677 = fsub fast float 3.000000e+00, %2676
  %2678 = fdiv fast float %2672, %2638
  %2679 = call float @dx.op.unary.f32(i32 7, float %2678)  ; Saturate(value)
  %2680 = fmul fast float %2679, 2.000000e+00
  %2681 = fsub fast float 3.000000e+00, %2680
  %2682 = fdiv fast float %2673, %2638
  %2683 = call float @dx.op.unary.f32(i32 7, float %2682)  ; Saturate(value)
  %2684 = fmul fast float %2683, 2.000000e+00
  %2685 = fsub fast float 3.000000e+00, %2684
  %2686 = fmul fast float %2675, %2675
  %2687 = fmul fast float %2686, %2623
  %2688 = fmul fast float %2687, %2677
  %2689 = fmul fast float %2679, %2679
  %2690 = fmul fast float %2689, %2623
  %2691 = fmul fast float %2690, %2681
  %2692 = fmul fast float %2683, %2683
  %2693 = fmul fast float %2692, %2623
  %2694 = fmul fast float %2693, %2685
  br label %2695

; <label>:2695                                    ; preds = %2667, %2639
  %2696 = phi float [ %2654, %2639 ], [ %2688, %2667 ]
  %2697 = phi float [ %2660, %2639 ], [ %2691, %2667 ]
  %2698 = phi float [ %2666, %2639 ], [ %2694, %2667 ]
  %2699 = fmul fast float %2632, %2157
  %2700 = fmul fast float %1393, 2.000000e+00
  %2701 = fmul fast float %1394, 2.000000e+00
  %2702 = fmul fast float %1275, 2.000000e+00
  %2703 = fmul fast float %2702, %2629
  %2704 = fmul fast float %1276, 2.000000e+00
  %2705 = fmul fast float %2704, %2630
  %2706 = fmul fast float %1277, 2.000000e+00
  %2707 = fmul fast float %2706, %2631
  %2708 = fcmp fast ogt float %1400, 0.000000e+00
  br i1 %2708, label %2710, label %2709, !dx.controlflow.hints !91

; <label>:2709                                    ; preds = %2695
  br label %2710

; <label>:2710                                    ; preds = %2709, %2695
  %2711 = phi float [ 0.000000e+00, %2709 ], [ %2454, %2695 ]
  %2712 = phi float [ 0.000000e+00, %2709 ], [ %2455, %2695 ]
  %2713 = phi float [ 1.000000e+00, %2709 ], [ %2456, %2695 ]
  %2714 = fmul fast float %2700, %2214
  %2715 = fmul fast float %2703, %2703
  %2716 = fmul fast float %2705, %2705
  %2717 = fmul fast float %2707, %2707
  %2718 = fmul fast float %2219, %2701
  %2719 = fmul fast float %2220, %2701
  %2720 = fadd fast float %2711, %2718
  %2721 = fadd fast float %2712, %2719
  %2722 = call float @dx.op.dot3.f32(i32 55, float %2720, float %2721, float %2713, float %2720, float %2721, float %2713)  ; Dot3(ax,ay,az,bx,by,bz)
  %2723 = call float @dx.op.unary.f32(i32 25, float %2722)  ; Rsqrt(value)
  %2724 = fmul fast float %2723, %2720
  %2725 = fmul fast float %2723, %2721
  %2726 = fmul fast float %2723, %2713
  %2727 = fsub fast float %2699, %2435
  %2728 = fmul fast float %2727, %1303
  %2729 = fmul fast float %2728, %2696
  %2730 = fadd fast float %2729, %2435
  %2731 = fsub fast float %2715, %2445
  %2732 = fsub fast float %2716, %2446
  %2733 = fsub fast float %2717, %2447
  %2734 = fmul fast float %2731, %1278
  %2735 = fmul fast float %2734, %2696
  %2736 = fmul fast float %2732, %1278
  %2737 = fmul fast float %2736, %2697
  %2738 = fmul fast float %2733, %1278
  %2739 = fmul fast float %2738, %2698
  %2740 = fadd fast float %2735, %2445
  %2741 = fadd fast float %2737, %2446
  %2742 = fadd fast float %2739, %2447
  %2743 = fsub fast float %2724, %2454
  %2744 = fsub fast float %2725, %2455
  %2745 = fsub fast float %2726, %2456
  %2746 = fmul fast float %2743, %2696
  %2747 = fmul fast float %2744, %2697
  %2748 = fmul fast float %2745, %2698
  %2749 = fadd fast float %2746, %2454
  %2750 = fadd fast float %2747, %2455
  %2751 = fadd fast float %2748, %2456
  %2752 = fsub fast float %2714, %2459
  %2753 = fmul fast float %2696, %2752
  %2754 = fadd fast float %2753, %2459
  %2755 = fsub fast float 1.000000e+00, %2227
  %2756 = uitofp i32 %151 to float
  %2757 = fptoui float %2756 to i32
  %2758 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6, i32 %2757, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2759 = extractvalue %dx.types.ResRet.i32 %2758, 0
  %2760 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %32, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2761 = extractvalue %dx.types.CBufRet.f32 %2760, 2
  %2762 = fptoui float %2761 to i32
  %2763 = icmp eq i32 %2759, 0
  %2764 = icmp uge i32 %2759, %2762
  %2765 = or i1 %2763, %2764
  br i1 %2765, label %2772, label %2766

; <label>:2766                                    ; preds = %2710
  %2767 = extractvalue %dx.types.CBufRet.f32 %2760, 1
  %2768 = fptosi float %2767 to i32
  %2769 = shl i32 %2759, 2
  %2770 = mul i32 %2769, %2768
  %2771 = uitofp i32 %2770 to float
  br label %2772

; <label>:2772                                    ; preds = %2766, %2710
  %2773 = phi float [ 0.000000e+00, %2710 ], [ %2771, %2766 ]
  %2774 = call float @dx.op.binary.f32(i32 35, float %2271, float %2401)  ; FMax(a,b)
  %2775 = call float @dx.op.binary.f32(i32 35, float %2271, float %2402)  ; FMax(a,b)
  %2776 = call float @dx.op.binary.f32(i32 35, float %2271, float %2403)  ; FMax(a,b)
  %2777 = call float @dx.op.binary.f32(i32 35, float %2696, float 0.000000e+00)  ; FMax(a,b)
  %2778 = call float @dx.op.binary.f32(i32 35, float %2697, float 0.000000e+00)  ; FMax(a,b)
  %2779 = call float @dx.op.binary.f32(i32 35, float %2698, float 0.000000e+00)  ; FMax(a,b)
  %2780 = call float @dx.op.binary.f32(i32 35, float %2777, float %2774)  ; FMax(a,b)
  %2781 = call float @dx.op.binary.f32(i32 35, float %2778, float %2775)  ; FMax(a,b)
  %2782 = call float @dx.op.binary.f32(i32 35, float %2779, float %2776)  ; FMax(a,b)
  %2783 = fmul fast float %2755, %1328
  %2784 = fmul fast float %1839, 2.000000e+00
  %2785 = fmul fast float %2784, %2730
  %2786 = select i1 %2221, float %2785, float %2730
  %2787 = fsub fast float %2786, %1839
  %2788 = fmul fast float %2780, %2787
  %2789 = fadd fast float %2788, %1839
  %2790 = fmul fast float %1323, 2.000000e+00
  %2791 = fmul fast float %2790, %2754
  %2792 = select i1 %2221, float %2791, float %2754
  %2793 = fsub fast float %2792, %1323
  %2794 = fmul fast float %2780, %2793
  %2795 = fadd fast float %2794, %1323
  %2796 = fmul fast float %1803, 2.000000e+00
  %2797 = fmul fast float %2796, %2740
  %2798 = fmul fast float %1804, 2.000000e+00
  %2799 = fmul fast float %2798, %2741
  %2800 = fmul fast float %1805, 2.000000e+00
  %2801 = fmul fast float %2800, %2742
  %2802 = select i1 %2221, float %2797, float %2740
  %2803 = select i1 %2221, float %2799, float %2741
  %2804 = select i1 %2221, float %2801, float %2742
  %2805 = fsub fast float %2802, %1803
  %2806 = fsub fast float %2803, %1804
  %2807 = fsub fast float %2804, %1805
  %2808 = fmul fast float %2780, %2805
  %2809 = fmul fast float %2781, %2806
  %2810 = fmul fast float %2782, %2807
  %2811 = fadd fast float %2808, %1803
  %2812 = fadd fast float %2809, %1804
  %2813 = fadd fast float %2810, %1805
  %2814 = fmul fast float %1410, 2.000000e+00
  %2815 = fsub fast float %2159, %2604
  %2816 = fmul fast float %2696, %2815
  %2817 = fadd fast float %2814, -1.000000e+00
  %2818 = fadd fast float %2817, %2604
  %2819 = fadd fast float %2818, %2816
  %2820 = call float @dx.op.unary.f32(i32 7, float %2819)  ; Saturate(value)
  %2821 = fsub fast float %2511, %2820
  %2822 = call float @dx.op.unary.f32(i32 7, float %2821)  ; Saturate(value)
  %2823 = fcmp fast ogt float %1410, 0.000000e+00
  br i1 %2823, label %2825, label %2824, !dx.controlflow.hints !90

; <label>:2824                                    ; preds = %2772
  br label %2825

; <label>:2825                                    ; preds = %2824, %2772
  %2826 = phi float [ %2511, %2824 ], [ %2822, %2772 ]
  %2827 = fcmp fast ogt float %1366, 0.000000e+00
  br i1 %2827, label %2828, label %2829, !dx.controlflow.hints !87

; <label>:2828                                    ; preds = %2825
  br label %2829

; <label>:2829                                    ; preds = %2828, %2825
  %2830 = phi float [ %1879, %2828 ], [ 0.000000e+00, %2825 ]
  %2831 = fcmp fast ogt float %1409, 0.000000e+00
  br i1 %2831, label %2833, label %2832, !dx.controlflow.hints !88

; <label>:2832                                    ; preds = %2829
  br label %2833

; <label>:2833                                    ; preds = %2832, %2829
  %2834 = phi float [ 1.000000e+00, %2832 ], [ %2826, %2829 ]
  %2835 = call float @dx.op.unary.f32(i32 24, float %2562)  ; Sqrt(value)
  %2836 = call float @dx.op.unary.f32(i32 24, float %2563)  ; Sqrt(value)
  %2837 = call float @dx.op.unary.f32(i32 24, float %2564)  ; Sqrt(value)
  %2838 = fmul fast float %1404, 2.000000e+00
  %2839 = fsub fast float 1.000000e+00, %1407
  %2840 = fadd fast float %1408, 1.000000e+00
  %2841 = fmul fast float %2840, %2839
  %2842 = fsub fast float %1408, %2841
  %2843 = fcmp fast oeq float %1408, 0.000000e+00
  %2844 = select i1 %2843, float 0x3F1A36E2E0000000, float %1408
  br i1 %2243, label %2845, label %2882, !dx.controlflow.hints !89

; <label>:2845                                    ; preds = %2833
  %2846 = fmul fast float %2834, %2830
  %2847 = fmul fast float %2834, %2830
  %2848 = fmul fast float %2834, %2830
  %2849 = fmul fast float %2834, %2830
  %2850 = fadd fast float %2842, %2846
  %2851 = fadd fast float %2842, %2847
  %2852 = fadd fast float %2842, %2848
  %2853 = fadd fast float %2842, %2849
  %2854 = call float @dx.op.unary.f32(i32 7, float %2850)  ; Saturate(value)
  %2855 = call float @dx.op.unary.f32(i32 7, float %2851)  ; Saturate(value)
  %2856 = call float @dx.op.unary.f32(i32 7, float %2852)  ; Saturate(value)
  %2857 = call float @dx.op.unary.f32(i32 7, float %2853)  ; Saturate(value)
  %2858 = fdiv fast float %2854, %2844
  %2859 = call float @dx.op.unary.f32(i32 7, float %2858)  ; Saturate(value)
  %2860 = fmul fast float %2859, 2.000000e+00
  %2861 = fsub fast float 3.000000e+00, %2860
  %2862 = fmul fast float %2859, %2859
  %2863 = fmul fast float %2862, %2861
  %2864 = fdiv fast float %2855, %2844
  %2865 = call float @dx.op.unary.f32(i32 7, float %2864)  ; Saturate(value)
  %2866 = fmul fast float %2865, 2.000000e+00
  %2867 = fsub fast float 3.000000e+00, %2866
  %2868 = fmul fast float %2865, %2865
  %2869 = fmul fast float %2868, %2867
  %2870 = fdiv fast float %2856, %2844
  %2871 = call float @dx.op.unary.f32(i32 7, float %2870)  ; Saturate(value)
  %2872 = fmul fast float %2871, 2.000000e+00
  %2873 = fsub fast float 3.000000e+00, %2872
  %2874 = fmul fast float %2871, %2871
  %2875 = fmul fast float %2874, %2873
  %2876 = fdiv fast float %2857, %2844
  %2877 = call float @dx.op.unary.f32(i32 7, float %2876)  ; Saturate(value)
  %2878 = fmul fast float %2877, 2.000000e+00
  %2879 = fsub fast float 3.000000e+00, %2878
  %2880 = fmul fast float %2877, %2877
  %2881 = fmul fast float %2880, %2879
  br label %2919

; <label>:2882                                    ; preds = %2833
  %2883 = fadd fast float %2842, %2834
  %2884 = fadd fast float %2842, %2834
  %2885 = fadd fast float %2842, %2834
  %2886 = fadd fast float %2842, %2834
  %2887 = call float @dx.op.unary.f32(i32 7, float %2883)  ; Saturate(value)
  %2888 = call float @dx.op.unary.f32(i32 7, float %2884)  ; Saturate(value)
  %2889 = call float @dx.op.unary.f32(i32 7, float %2885)  ; Saturate(value)
  %2890 = call float @dx.op.unary.f32(i32 7, float %2886)  ; Saturate(value)
  %2891 = fdiv fast float %2887, %2844
  %2892 = call float @dx.op.unary.f32(i32 7, float %2891)  ; Saturate(value)
  %2893 = fmul fast float %2892, 2.000000e+00
  %2894 = fsub fast float 3.000000e+00, %2893
  %2895 = fdiv fast float %2888, %2844
  %2896 = call float @dx.op.unary.f32(i32 7, float %2895)  ; Saturate(value)
  %2897 = fmul fast float %2896, 2.000000e+00
  %2898 = fsub fast float 3.000000e+00, %2897
  %2899 = fdiv fast float %2889, %2844
  %2900 = call float @dx.op.unary.f32(i32 7, float %2899)  ; Saturate(value)
  %2901 = fmul fast float %2900, 2.000000e+00
  %2902 = fsub fast float 3.000000e+00, %2901
  %2903 = fdiv fast float %2890, %2844
  %2904 = call float @dx.op.unary.f32(i32 7, float %2903)  ; Saturate(value)
  %2905 = fmul fast float %2904, 2.000000e+00
  %2906 = fsub fast float 3.000000e+00, %2905
  %2907 = fmul fast float %2892, %2892
  %2908 = fmul fast float %2907, %2830
  %2909 = fmul fast float %2908, %2894
  %2910 = fmul fast float %2896, %2896
  %2911 = fmul fast float %2910, %2830
  %2912 = fmul fast float %2911, %2898
  %2913 = fmul fast float %2900, %2900
  %2914 = fmul fast float %2913, %2830
  %2915 = fmul fast float %2914, %2902
  %2916 = fmul fast float %2904, %2904
  %2917 = fmul fast float %2916, %2830
  %2918 = fmul fast float %2917, %2906
  br label %2919

; <label>:2919                                    ; preds = %2882, %2845
  %2920 = phi float [ %2863, %2845 ], [ %2909, %2882 ]
  %2921 = phi float [ %2869, %2845 ], [ %2912, %2882 ]
  %2922 = phi float [ %2875, %2845 ], [ %2915, %2882 ]
  %2923 = phi float [ %2881, %2845 ], [ %2918, %2882 ]
  %2924 = fmul fast float %2838, %2509
  %2925 = fmul fast float %1405, 2.000000e+00
  %2926 = fmul fast float %1406, 2.000000e+00
  %2927 = fmul fast float %1283, 2.000000e+00
  %2928 = fmul fast float %2927, %2835
  %2929 = fmul fast float %1284, 2.000000e+00
  %2930 = fmul fast float %2929, %2836
  %2931 = fmul fast float %1285, 2.000000e+00
  %2932 = fmul fast float %2931, %2837
  %2933 = fcmp fast ogt float %1412, 0.000000e+00
  br i1 %2933, label %2935, label %2934, !dx.controlflow.hints !91

; <label>:2934                                    ; preds = %2919
  br label %2935

; <label>:2935                                    ; preds = %2934, %2919
  %2936 = phi float [ 0.000000e+00, %2934 ], [ %2749, %2919 ]
  %2937 = phi float [ 0.000000e+00, %2934 ], [ %2750, %2919 ]
  %2938 = phi float [ 1.000000e+00, %2934 ], [ %2751, %2919 ]
  %2939 = fmul fast float %2925, %2566
  %2940 = fmul fast float %2928, %2928
  %2941 = fmul fast float %2930, %2930
  %2942 = fmul fast float %2932, %2932
  %2943 = fmul fast float %2571, %2926
  %2944 = fmul fast float %2572, %2926
  %2945 = fadd fast float %2936, %2943
  %2946 = fadd fast float %2937, %2944
  %2947 = call float @dx.op.dot3.f32(i32 55, float %2945, float %2946, float %2938, float %2945, float %2946, float %2938)  ; Dot3(ax,ay,az,bx,by,bz)
  %2948 = call float @dx.op.unary.f32(i32 25, float %2947)  ; Rsqrt(value)
  %2949 = fmul fast float %2948, %2945
  %2950 = fmul fast float %2948, %2946
  %2951 = fsub fast float %2924, %2789
  %2952 = fmul fast float %2951, %1304
  %2953 = fmul fast float %2952, %2920
  %2954 = fadd fast float %2953, %2789
  %2955 = fsub fast float %2940, %2811
  %2956 = fsub fast float %2941, %2812
  %2957 = fsub fast float %2942, %2813
  %2958 = fmul fast float %2955, %1286
  %2959 = fmul fast float %2958, %2920
  %2960 = fmul fast float %2956, %1286
  %2961 = fmul fast float %2960, %2921
  %2962 = fmul fast float %2957, %1286
  %2963 = fmul fast float %2962, %2922
  %2964 = fadd fast float %2959, %2811
  %2965 = fadd fast float %2961, %2812
  %2966 = fadd fast float %2963, %2813
  %2967 = fsub fast float %2949, %2749
  %2968 = fsub fast float %2950, %2750
  %2969 = fmul fast float %2967, %2920
  %2970 = fmul fast float %2968, %2921
  %2971 = fadd fast float %2969, %2749
  %2972 = fadd fast float %2970, %2750
  %2973 = fsub fast float %2939, %2795
  %2974 = fmul fast float %2920, %2973
  %2975 = fadd fast float %2974, %2795
  %2976 = fsub fast float 1.000000e+00, %1363
  %2977 = fsub fast float 1.000000e+00, %1364
  %2978 = fsub fast float 1.000000e+00, %1365
  %2979 = fsub fast float 1.000000e+00, %1366
  %2980 = fcmp fast oeq float %2773, 0.000000e+00
  br i1 %2980, label %2996, label %2981

; <label>:2981                                    ; preds = %2935
  %2982 = fadd fast float %2773, 8.000000e+00
  %2983 = fptoui float %2982 to i32
  %2984 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1700, i32 %2983, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2985 = extractvalue %dx.types.ResRet.i32 %2984, 0
  %2986 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %32, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %2987 = extractvalue %dx.types.CBufRet.f32 %2986, 2
  %2988 = fptoui float %2987 to i32
  %2989 = icmp ult i32 %2985, %2988
  br i1 %2989, label %2990, label %2996

; <label>:2990                                    ; preds = %2981
  %2991 = extractvalue %dx.types.CBufRet.f32 %2986, 1
  %2992 = fptoui float %2991 to i32
  %2993 = shl i32 %2985, 2
  %2994 = mul i32 %2993, %2992
  %2995 = uitofp i32 %2994 to float
  br label %2996

; <label>:2996                                    ; preds = %2990, %2981, %2935
  %2997 = phi float [ 0.000000e+00, %2935 ], [ 0.000000e+00, %2981 ], [ %2995, %2990 ]
  %2998 = call float @dx.op.binary.f32(i32 35, float %1376, float %2976)  ; FMax(a,b)
  %2999 = call float @dx.op.binary.f32(i32 35, float %1387, float %2977)  ; FMax(a,b)
  %3000 = call float @dx.op.binary.f32(i32 35, float %1399, float %2978)  ; FMax(a,b)
  %3001 = call float @dx.op.binary.f32(i32 35, float %1411, float %2979)  ; FMax(a,b)
  %3002 = fadd fast float %2998, -1.000000e+00
  %3003 = fmul fast float %3002, %2271
  %3004 = fadd fast float %3003, 1.000000e+00
  %3005 = fsub fast float %2999, %3004
  %3006 = fmul fast float %3005, %2402
  %3007 = fadd fast float %3006, %3004
  %3008 = fsub fast float %3000, %3007
  %3009 = fmul fast float %3008, %2698
  %3010 = fadd fast float %3009, %3007
  %3011 = fsub fast float %3001, %3010
  %3012 = fmul fast float %3011, %2923
  %3013 = fadd fast float %3012, %3010
  %3014 = fadd fast float %1802, -1.000000e+00
  %3015 = fmul fast float %3013, %1800
  %3016 = fmul fast float %3013, %1801
  %3017 = fmul fast float %3013, %3014
  %3018 = fadd fast float %3017, 1.000000e+00
  %3019 = call float @dx.op.dot3.f32(i32 55, float %3015, float %3016, float %3018, float %3015, float %3016, float %3018)  ; Dot3(ax,ay,az,bx,by,bz)
  %3020 = call float @dx.op.unary.f32(i32 25, float %3019)  ; Rsqrt(value)
  %3021 = fmul fast float %3015, %3020
  %3022 = fmul fast float %3016, %3020
  %3023 = fmul fast float %3018, %3020
  %3024 = fmul fast float %3013, %2783
  %3025 = fadd fast float %2971, %3021
  %3026 = fadd fast float %2972, %3022
  %3027 = call float @dx.op.dot4.f32(i32 56, float %3025, float %3026, float %3023, float 0.000000e+00, float %3025, float %3026, float %3023, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %3028 = call float @dx.op.unary.f32(i32 25, float %3027)  ; Rsqrt(value)
  %3029 = fmul fast float %3025, %3028
  %3030 = fmul fast float %3026, %3028
  %3031 = fmul fast float %3023, %3028
  %3032 = fcmp fast oeq float %2997, 0.000000e+00
  br i1 %3032, label %3042, label %3033

; <label>:3033                                    ; preds = %2996
  %3034 = fadd fast float %2997, 2.400000e+01
  %3035 = fptoui float %3034 to i32
  %3036 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1698, i32 %3035, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3037 = extractvalue %dx.types.ResRet.i32 %3036, 0
  %3038 = lshr i32 %3037, 16
  %3039 = and i32 %3038, 255
  %3040 = uitofp i32 %3039 to float
  %3041 = fmul fast float %3040, 0x3F70101020000000
  br label %3042

; <label>:3042                                    ; preds = %3033, %2996
  %3043 = phi float [ 1.000000e+00, %2996 ], [ %3041, %3033 ]
  %3044 = icmp ne i32 %1445, -1
  %3045 = and i32 %2596, 65535
  %3046 = icmp eq i32 %1445, %3045
  %3047 = and i1 %3044, %3046
  br i1 %3047, label %3048, label %3066

; <label>:3048                                    ; preds = %3042
  %3049 = call float @dx.op.dot2.f32(i32 54, float %1716, float %1717, float %1716, float %1717)  ; Dot2(ax,ay,bx,by)
  %3050 = call float @dx.op.dot2.f32(i32 54, float %1719, float %1720, float %1719, float %1720)  ; Dot2(ax,ay,bx,by)
  %3051 = call float @dx.op.unary.f32(i32 24, float %3049)  ; Sqrt(value)
  %3052 = call float @dx.op.unary.f32(i32 24, float %3050)  ; Sqrt(value)
  %3053 = call float @dx.op.binary.f32(i32 35, float %3051, float %3052)  ; FMax(a,b)
  %3054 = call float @dx.op.binary.f32(i32 36, float %3051, float %3052)  ; FMin(a,b)
  %3055 = fdiv fast float %3053, %3054
  %3056 = call float @dx.op.unary.f32(i32 28, float %3055)  ; Round_pi(value)
  %3057 = call float @dx.op.binary.f32(i32 36, float %3056, float 4.000000e+00)  ; FMin(a,b)
  %3058 = fmul fast float %3053, 8.192000e+03
  %3059 = fdiv fast float %3058, %3057
  %3060 = call float @dx.op.unary.f32(i32 23, float %3059)  ; Log(value)
  %3061 = fptoui float %3060 to i32
  %3062 = shl i32 %3061, 20
  %3063 = and i32 %3062, 15728640
  %3064 = and i32 %2596, -15728641
  %3065 = or i32 %3063, %3064
  br label %3066

; <label>:3066                                    ; preds = %3048, %3042
  %3067 = phi i32 [ %3065, %3048 ], [ %2596, %3042 ]
  %3068 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1544, %dx.types.Handle %19, float %1708, float %1709, float undef, float undef, i32 0, i32 0, i32 undef, float %1716, float %1717, float undef, float %1719, float %1720, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3069 = extractvalue %dx.types.ResRet.f32 %3068, 0
  %3070 = extractvalue %dx.types.ResRet.f32 %3068, 1
  %3071 = extractvalue %dx.types.ResRet.f32 %3068, 2
  %3072 = extractvalue %dx.types.ResRet.f32 %3068, 3
  %3073 = fcmp fast ogt float %1359, 0.000000e+00
  %3074 = select i1 %3073, float %2964, float %1803
  %3075 = select i1 %3073, float %2965, float %1804
  %3076 = select i1 %3073, float %2966, float %1805
  %3077 = select i1 %3073, float %3029, float %1800
  %3078 = select i1 %3073, float %3030, float %1801
  %3079 = select i1 %3073, float %3031, float %1802
  %3080 = fmul fast float %3043, %1337
  %3081 = call float @dx.op.unary.f32(i32 21, float %1336)  ; Exp(value)
  %3082 = fmul fast float %2598, %1241
  %3083 = fmul fast float %3082, %3080
  %3084 = fmul fast float %3083, %3081
  %3085 = fmul fast float %2599, %1242
  %3086 = fmul fast float %3085, %3080
  %3087 = fmul fast float %3086, %3081
  %3088 = fmul fast float %2600, %1243
  %3089 = fmul fast float %3088, %3080
  %3090 = fmul fast float %3089, %3081
  %3091 = fcmp fast ogt float %1338, 0.000000e+00
  br i1 %3091, label %3092, label %3130

; <label>:3092                                    ; preds = %3066
  %3093 = call float @dx.op.binary.f32(i32 35, float %1339, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %3094 = call float @dx.op.unary.f32(i32 23, float %3093)  ; Log(value)
  %3095 = fmul fast float %3094, 3.000000e+00
  %3096 = call float @dx.op.unary.f32(i32 21, float %3095)  ; Exp(value)
  %3097 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %29, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3098 = extractvalue %dx.types.CBufRet.f32 %3097, 0
  %3099 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %31, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3100 = extractvalue %dx.types.CBufRet.f32 %3099, 1
  %3101 = fmul fast float %3100, %3098
  %3102 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %29, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3103 = extractvalue %dx.types.CBufRet.i32 %3102, 1
  %3104 = icmp eq i32 %3103, 0
  br i1 %3104, label %3109, label %3105

; <label>:3105                                    ; preds = %3092
  %3106 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %14, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3107 = extractvalue %dx.types.ResRet.i32 %3106, 0
  %3108 = bitcast i32 %3107 to float
  br label %3109

; <label>:3109                                    ; preds = %3105, %3092
  %3110 = phi float [ %3108, %3105 ], [ 1.000000e+00, %3092 ]
  %3111 = fmul fast float %3101, %3110
  %3112 = extractvalue %dx.types.CBufRet.f32 %3099, 0
  %3113 = fmul fast float %3111, %3112
  %3114 = fdiv fast float %3084, %3113
  %3115 = fdiv fast float %3087, %3113
  %3116 = fdiv fast float %3090, %3113
  %3117 = call float @dx.op.binary.f32(i32 35, float %3114, float 0.000000e+00)  ; FMax(a,b)
  %3118 = call float @dx.op.binary.f32(i32 35, float %3115, float 0.000000e+00)  ; FMax(a,b)
  %3119 = call float @dx.op.binary.f32(i32 35, float %3116, float 0.000000e+00)  ; FMax(a,b)
  %3120 = fmul fast float %3096, %3096
  %3121 = fsub fast float %3117, %3084
  %3122 = fsub fast float %3118, %3087
  %3123 = fsub fast float %3119, %3090
  %3124 = fmul fast float %3121, %3120
  %3125 = fmul fast float %3122, %3120
  %3126 = fmul fast float %3123, %3120
  %3127 = fadd fast float %3124, %3084
  %3128 = fadd fast float %3125, %3087
  %3129 = fadd fast float %3126, %3090
  br label %3130

; <label>:3130                                    ; preds = %3109, %3066
  %3131 = phi float [ %3127, %3109 ], [ %3084, %3066 ]
  %3132 = phi float [ %3128, %3109 ], [ %3087, %3066 ]
  %3133 = phi float [ %3129, %3109 ], [ %3090, %3066 ]
  %3134 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %32, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3135 = extractvalue %dx.types.CBufRet.f32 %3134, 0
  %3136 = fcmp fast ogt float %1353, 0.000000e+00
  %3137 = select i1 %3136, float %2756, float 0.000000e+00
  %3138 = fmul fast float %3135, 0x3F50624DE0000000
  %3139 = fadd fast float %3138, %3137
  %3140 = fmul fast float %3139, %1349
  %3141 = fcmp fast une float %1348, 1.000000e+00
  br i1 %3141, label %3142, label %3157

; <label>:3142                                    ; preds = %3130
  %3143 = fcmp fast une float %1350, 0.000000e+00
  %3144 = fadd fast float %3140, %3071
  %3145 = fmul fast float %3144, %1352
  %3146 = select i1 %3143, float %3145, float %3140
  %3147 = call float @dx.op.unary.f32(i32 13, float %3146)  ; Sin(value)
  %3148 = fmul fast float %3147, 5.000000e-01
  %3149 = fadd fast float %3148, 5.000000e-01
  %3150 = fadd fast float %1348, -1.000000e+00
  %3151 = fmul fast float %3149, %3150
  %3152 = fadd fast float %3151, 1.000000e+00
  %3153 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3152)  ; FMax(a,b)
  %3154 = fmul fast float %3153, %3131
  %3155 = fmul fast float %3153, %3132
  %3156 = fmul fast float %3153, %3133
  br label %3157

; <label>:3157                                    ; preds = %3142, %3130
  %3158 = phi float [ %3154, %3142 ], [ %3131, %3130 ]
  %3159 = phi float [ %3155, %3142 ], [ %3132, %3130 ]
  %3160 = phi float [ %3156, %3142 ], [ %3133, %3130 ]
  %3161 = fcmp fast une float %1298, 0.000000e+00
  br i1 %3161, label %3162, label %3171

; <label>:3162                                    ; preds = %3157
  %3163 = fadd fast float %3071, %1355
  %3164 = call float @dx.op.binary.f32(i32 35, float %1356, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3165 = fdiv fast float %3163, %3164
  %3166 = call float @dx.op.unary.f32(i32 12, float %3165)  ; Cos(value)
  %3167 = fmul fast float %3166, 5.000000e-01
  %3168 = fadd fast float %3167, 5.000000e-01
  %3169 = fmul fast float %3168, %3168
  %3170 = fmul fast float %3169, %3168
  br label %3187

; <label>:3171                                    ; preds = %3157
  %3172 = fadd fast float %1356, 1.000000e+00
  %3173 = fsub fast float 1.000000e+00, %1355
  %3174 = fmul fast float %3172, %3173
  %3175 = fsub fast float %1356, %3174
  %3176 = fadd fast float %3175, %3071
  %3177 = call float @dx.op.unary.f32(i32 7, float %3176)  ; Saturate(value)
  %3178 = fdiv fast float %3177, %1356
  %3179 = call float @dx.op.unary.f32(i32 7, float %3178)  ; Saturate(value)
  %3180 = fmul fast float %3179, 2.000000e+00
  %3181 = fsub fast float 3.000000e+00, %3180
  %3182 = fmul fast float %3179, %3179
  %3183 = fmul fast float %3182, %3181
  %3184 = fsub fast float 1.000000e+00, %3183
  %3185 = fmul fast float %3183, 4.000000e+00
  %3186 = fmul fast float %3185, %3184
  br label %3187

; <label>:3187                                    ; preds = %3171, %3162
  %3188 = phi float [ %3170, %3162 ], [ %3186, %3171 ]
  %3189 = fmul fast float %3188, %3131
  %3190 = fmul fast float %3188, %3132
  %3191 = fmul fast float %3188, %3133
  %3192 = fcmp fast ogt float %1354, 0.000000e+00
  %3193 = select i1 %3192, float %3189, float %3158
  %3194 = select i1 %3192, float %3190, float %3159
  %3195 = select i1 %3192, float %3191, float %3160
  %3196 = fcmp fast ogt float %1297, 0.000000e+00
  br i1 %3196, label %3197, label %3217

; <label>:3197                                    ; preds = %3187
  %3198 = fcmp fast oeq float %1297, 0.000000e+00
  %3199 = select i1 %3198, float 0x3F1A36E2E0000000, float %1297
  %3200 = fdiv fast float %3071, %3199
  %3201 = call float @dx.op.unary.f32(i32 7, float %3200)  ; Saturate(value)
  %3202 = fmul fast float %3201, 2.000000e+00
  %3203 = fsub fast float 3.000000e+00, %3202
  %3204 = fsub fast float %3131, %3193
  %3205 = fsub fast float %3132, %3194
  %3206 = fsub fast float %3133, %3195
  %3207 = fmul fast float %3201, %3201
  %3208 = fmul fast float %3207, %3204
  %3209 = fmul fast float %3208, %3203
  %3210 = fmul fast float %3207, %3205
  %3211 = fmul fast float %3210, %3203
  %3212 = fmul fast float %3207, %3206
  %3213 = fmul fast float %3212, %3203
  %3214 = fadd fast float %3209, %3193
  %3215 = fadd fast float %3211, %3194
  %3216 = fadd fast float %3213, %3195
  br label %3217

; <label>:3217                                    ; preds = %3197, %3187
  %3218 = phi float [ %3214, %3197 ], [ %3193, %3187 ]
  %3219 = phi float [ %3215, %3197 ], [ %3194, %3187 ]
  %3220 = phi float [ %3216, %3197 ], [ %3195, %3187 ]
  %3221 = call float @dx.op.dot3.f32(i32 55, float %825, float %826, float %827, float %825, float %826, float %827)  ; Dot3(ax,ay,az,bx,by,bz)
  %3222 = call float @dx.op.unary.f32(i32 25, float %3221)  ; Rsqrt(value)
  %3223 = call float @dx.op.dot3.f32(i32 55, float %841, float %842, float %843, float %841, float %842, float %843)  ; Dot3(ax,ay,az,bx,by,bz)
  %3224 = call float @dx.op.unary.f32(i32 25, float %3223)  ; Rsqrt(value)
  %3225 = fmul fast float %3224, %841
  %3226 = fmul fast float %3224, %842
  %3227 = fmul fast float %3224, %843
  %3228 = call float @dx.op.dot3.f32(i32 55, float %861, float %862, float %863, float %861, float %862, float %863)  ; Dot3(ax,ay,az,bx,by,bz)
  %3229 = call float @dx.op.unary.f32(i32 25, float %3228)  ; Rsqrt(value)
  %3230 = fmul fast float %3229, %861
  %3231 = fmul fast float %3229, %862
  %3232 = fmul fast float %3229, %863
  %3233 = fmul fast float %3077, %825
  %3234 = fmul fast float %3233, %3222
  %3235 = call float @dx.op.tertiary.f32(i32 46, float %3078, float %3225, float %3234)  ; FMad(a,b,c)
  %3236 = call float @dx.op.tertiary.f32(i32 46, float %3079, float %3230, float %3235)  ; FMad(a,b,c)
  %3237 = fmul fast float %3077, %826
  %3238 = fmul fast float %3237, %3222
  %3239 = call float @dx.op.tertiary.f32(i32 46, float %3078, float %3226, float %3238)  ; FMad(a,b,c)
  %3240 = call float @dx.op.tertiary.f32(i32 46, float %3079, float %3231, float %3239)  ; FMad(a,b,c)
  %3241 = fmul fast float %3077, %827
  %3242 = fmul fast float %3241, %3222
  %3243 = call float @dx.op.tertiary.f32(i32 46, float %3078, float %3227, float %3242)  ; FMad(a,b,c)
  %3244 = call float @dx.op.tertiary.f32(i32 46, float %3079, float %3232, float %3243)  ; FMad(a,b,c)
  %3245 = call float @dx.op.dot3.f32(i32 55, float %3236, float %3240, float %3244, float %3236, float %3240, float %3244)  ; Dot3(ax,ay,az,bx,by,bz)
  %3246 = call float @dx.op.unary.f32(i32 25, float %3245)  ; Rsqrt(value)
  %3247 = fmul fast float %3246, %3236
  %3248 = fmul fast float %3246, %3240
  %3249 = fmul fast float %3246, %3244
  %3250 = select i1 %3073, float %2954, float %1839
  %3251 = fcmp fast ogt float %1415, 0.000000e+00
  br i1 %3251, label %3252, label %3367

; <label>:3252                                    ; preds = %3217
  %3253 = fsub fast float -0.000000e+00, %237
  %3254 = fsub fast float -0.000000e+00, %238
  %3255 = fsub fast float -0.000000e+00, %239
  %3256 = call float @dx.op.dot3.f32(i32 55, float %3253, float %3254, float %3255, float %3247, float %3248, float %3249)  ; Dot3(ax,ay,az,bx,by,bz)
  %3257 = fmul fast float %3069, %1413
  %3258 = call float @dx.op.unary.f32(i32 7, float %3257)  ; Saturate(value)
  %3259 = call float @dx.op.unary.f32(i32 6, float %3256)  ; FAbs(value)
  %3260 = call float @dx.op.binary.f32(i32 35, float %3075, float %3076)  ; FMax(a,b)
  %3261 = call float @dx.op.binary.f32(i32 35, float %3074, float %3260)  ; FMax(a,b)
  %3262 = call float @dx.op.binary.f32(i32 36, float %3075, float %3076)  ; FMin(a,b)
  %3263 = call float @dx.op.binary.f32(i32 36, float %3074, float %3262)  ; FMin(a,b)
  %3264 = fsub fast float %3261, %3263
  %3265 = fadd fast float %3264, 0x3EB0C6F7A0000000
  %3266 = fcmp fast une float %3261, 0.000000e+00
  %3267 = fdiv fast float %3265, %3261
  %3268 = select i1 %3266, float %3267, float 0.000000e+00
  %3269 = fcmp fast oeq float %3074, %3261
  br i1 %3269, label %3270, label %3273

; <label>:3270                                    ; preds = %3252
  %3271 = fsub fast float %3075, %3076
  %3272 = fdiv fast float %3271, %3265
  br label %3283

; <label>:3273                                    ; preds = %3252
  %3274 = fcmp fast oeq float %3075, %3261
  br i1 %3274, label %3275, label %3279

; <label>:3275                                    ; preds = %3273
  %3276 = fsub fast float %3076, %3074
  %3277 = fdiv fast float %3276, %3265
  %3278 = fadd fast float %3277, 2.000000e+00
  br label %3283

; <label>:3279                                    ; preds = %3273
  %3280 = fsub fast float %3074, %3075
  %3281 = fdiv fast float %3280, %3265
  %3282 = fadd fast float %3281, 4.000000e+00
  br label %3283

; <label>:3283                                    ; preds = %3279, %3275, %3270
  %3284 = phi float [ %3272, %3270 ], [ %3278, %3275 ], [ %3282, %3279 ]
  %3285 = fmul fast float %3284, 0x3FC5555560000000
  %3286 = call float @dx.op.unary.f32(i32 22, float %3285)  ; Frc(value)
  %3287 = fmul fast float %3286, 3.000000e+00
  %3288 = fsub fast float 1.000000e+00, %3287
  %3289 = call float @dx.op.unary.f32(i32 6, float %3288)  ; FAbs(value)
  %3290 = call float @dx.op.unary.f32(i32 7, float %3289)  ; Saturate(value)
  %3291 = fmul fast float %3290, 0x3FBF7CED80000000
  %3292 = fadd fast float %3287, -2.000000e+00
  %3293 = call float @dx.op.unary.f32(i32 6, float %3292)  ; FAbs(value)
  %3294 = call float @dx.op.unary.f32(i32 7, float %3293)  ; Saturate(value)
  %3295 = fsub fast float 0x3FA70A3E00000000, %3291
  %3296 = fmul fast float %3294, %3295
  %3297 = fadd fast float %3296, 0x3FB3F7CE80000000
  %3298 = fmul fast float %3297, %3268
  %3299 = fadd fast float %1414, 0xBF80624C00000000
  %3300 = fadd fast float %3299, %3298
  %3301 = fmul fast float %3259, %3258
  %3302 = fcmp fast ogt float %1305, 0.000000e+00
  %3303 = select i1 %3302, float %3300, float %1414
  %3304 = fadd fast float %3301, -5.000000e-01
  %3305 = fadd fast float %3304, %3303
  %3306 = fmul fast float %3305, 3.500000e+01
  %3307 = fmul fast float %3305, 0x4038D99980000000
  %3308 = fmul fast float %3305, 0x403E733340000000
  %3309 = call float @dx.op.unary.f32(i32 12, float %3307)  ; Cos(value)
  %3310 = call float @dx.op.unary.f32(i32 12, float %3308)  ; Cos(value)
  %3311 = call float @dx.op.unary.f32(i32 12, float %3306)  ; Cos(value)
  %3312 = fmul fast float %3309, -5.000000e-01
  %3313 = fmul fast float %3310, -5.000000e-01
  %3314 = fmul fast float %3311, -5.000000e-01
  %3315 = fadd fast float %3312, 5.000000e-01
  %3316 = fadd fast float %3313, 5.000000e-01
  %3317 = fadd fast float %3314, 5.000000e-01
  %3318 = fmul fast float %3312, %3301
  %3319 = fmul fast float %3313, %3301
  %3320 = fmul fast float %3314, %3301
  %3321 = fsub fast float %3315, %3318
  %3322 = fsub fast float %3316, %3319
  %3323 = fsub fast float %3317, %3320
  %3324 = fmul fast float %3074, 4.000000e+00
  %3325 = fmul fast float %3321, %3321
  %3326 = fmul fast float %3325, %3324
  %3327 = fmul fast float %3075, 4.000000e+00
  %3328 = fmul fast float %3322, %3322
  %3329 = fmul fast float %3328, %3327
  %3330 = fmul fast float %3076, 4.000000e+00
  %3331 = fmul fast float %3323, %3323
  %3332 = fmul fast float %3331, %3330
  %3333 = fcmp fast ogt float %1306, 0.000000e+00
  br i1 %3333, label %3367, label %3334, !dx.controlflow.hints !92

; <label>:3334                                    ; preds = %3283
  br i1 %3302, label %3335, label %3354

; <label>:3335                                    ; preds = %3334
  %3336 = fmul fast float %3323, %3261
  %3337 = fsub fast float %3336, %3076
  %3338 = fmul fast float %3322, %3261
  %3339 = fsub fast float %3338, %3075
  %3340 = fmul fast float %3321, %3261
  %3341 = fsub fast float %3340, %3074
  %3342 = call float @dx.op.unary.f32(i32 6, float %1415)  ; FAbs(value)
  %3343 = fmul fast float %3259, %3259
  %3344 = fmul fast float %3343, %3259
  %3345 = fsub fast float 1.000000e+00, %3344
  %3346 = fmul fast float %3345, %3069
  %3347 = fmul fast float %3346, %3342
  %3348 = fmul fast float %3347, %3341
  %3349 = fmul fast float %3347, %3339
  %3350 = fmul fast float %3347, %3337
  %3351 = fadd fast float %3348, %3074
  %3352 = fadd fast float %3349, %3075
  %3353 = fadd fast float %3350, %3076
  br label %3367

; <label>:3354                                    ; preds = %3334
  %3355 = fsub fast float %3326, %3074
  %3356 = fsub fast float %3329, %3075
  %3357 = fsub fast float %3332, %3076
  %3358 = fmul fast float %3355, %3069
  %3359 = fmul fast float %3358, %1415
  %3360 = fmul fast float %3356, %3069
  %3361 = fmul fast float %3360, %1415
  %3362 = fmul fast float %3357, %3069
  %3363 = fmul fast float %3362, %1415
  %3364 = fadd fast float %3359, %3074
  %3365 = fadd fast float %3361, %3075
  %3366 = fadd fast float %3363, %3076
  br label %3367

; <label>:3367                                    ; preds = %3354, %3335, %3283, %3217
  %3368 = phi float [ %3326, %3283 ], [ %3351, %3335 ], [ %3364, %3354 ], [ %3074, %3217 ]
  %3369 = phi float [ %3329, %3283 ], [ %3352, %3335 ], [ %3365, %3354 ], [ %3075, %3217 ]
  %3370 = phi float [ %3332, %3283 ], [ %3353, %3335 ], [ %3366, %3354 ], [ %3076, %3217 ]
  %3371 = fmul fast float %3070, %1416
  %3372 = fcmp fast ogt float %3371, 0.000000e+00
  br i1 %3372, label %3373, label %3457

; <label>:3373                                    ; preds = %3367
  %3374 = fmul fast float %3247, %1417
  %3375 = fmul fast float %3248, %1417
  %3376 = fmul fast float %3249, %1417
  %3377 = fsub fast float %237, %3374
  %3378 = fsub fast float %238, %3375
  %3379 = fsub fast float %239, %3376
  %3380 = call float @dx.op.dot3.f32(i32 55, float %3377, float %3378, float %3379, float %3377, float %3378, float %3379)  ; Dot3(ax,ay,az,bx,by,bz)
  %3381 = call float @dx.op.unary.f32(i32 25, float %3380)  ; Rsqrt(value)
  %3382 = fmul fast float %3381, %3377
  %3383 = fmul fast float %3381, %3378
  %3384 = fmul fast float %3381, %3379
  %3385 = fdiv fast float %3384, %3382
  %3386 = call float @dx.op.unary.f32(i32 17, float %3385)  ; Atan(value)
  %3387 = fadd fast float %3386, 0x400921FB60000000
  %3388 = fadd fast float %3386, 0xC00921FB60000000
  %3389 = fcmp fast olt float %3382, 0.000000e+00
  %3390 = fcmp fast oeq float %3382, 0.000000e+00
  %3391 = fcmp fast oge float %3384, 0.000000e+00
  %3392 = fcmp fast olt float %3384, 0.000000e+00
  %3393 = and i1 %3389, %3391
  %3394 = select i1 %3393, float %3387, float %3386
  %3395 = and i1 %3389, %3392
  %3396 = select i1 %3395, float %3388, float %3394
  %3397 = and i1 %3390, %3392
  %3398 = and i1 %3390, %3391
  %3399 = fmul fast float %3396, 0x3FC45F3060000000
  %3400 = fadd fast float %3399, 5.000000e-01
  %3401 = select i1 %3397, float 2.500000e-01, float %3400
  %3402 = select i1 %3398, float 7.500000e-01, float %3401
  %3403 = call float @dx.op.unary.f32(i32 22, float %3402)  ; Frc(value)
  %3404 = call float @dx.op.unary.f32(i32 15, float %3383)  ; Acos(value)
  %3405 = fmul fast float %3404, 0x3FD45F3060000000
  %3406 = call float @dx.op.unary.f32(i32 84, float %3403)  ; DerivCoarseY(value)
  %3407 = call float @dx.op.unary.f32(i32 84, float %3405)  ; DerivCoarseY(value)
  %3408 = call float @dx.op.unary.f32(i32 83, float %3403)  ; DerivCoarseX(value)
  %3409 = call float @dx.op.unary.f32(i32 83, float %3405)  ; DerivCoarseX(value)
  %3410 = fmul fast float %1715, %3408
  %3411 = fmul fast float %1715, %3409
  %3412 = fmul fast float %1718, %3406
  %3413 = fmul fast float %1718, %3407
  %3414 = icmp ne i32 %1469, -1
  %3415 = and i32 %3067, 65535
  %3416 = icmp eq i32 %1469, %3415
  %3417 = and i1 %3414, %3416
  br i1 %3417, label %3418, label %3436

; <label>:3418                                    ; preds = %3373
  %3419 = call float @dx.op.dot2.f32(i32 54, float %3410, float %3411, float %3410, float %3411)  ; Dot2(ax,ay,bx,by)
  %3420 = call float @dx.op.dot2.f32(i32 54, float %3412, float %3413, float %3412, float %3413)  ; Dot2(ax,ay,bx,by)
  %3421 = call float @dx.op.unary.f32(i32 24, float %3419)  ; Sqrt(value)
  %3422 = call float @dx.op.unary.f32(i32 24, float %3420)  ; Sqrt(value)
  %3423 = call float @dx.op.binary.f32(i32 35, float %3421, float %3422)  ; FMax(a,b)
  %3424 = call float @dx.op.binary.f32(i32 36, float %3421, float %3422)  ; FMin(a,b)
  %3425 = fdiv fast float %3423, %3424
  %3426 = call float @dx.op.unary.f32(i32 28, float %3425)  ; Round_pi(value)
  %3427 = call float @dx.op.binary.f32(i32 36, float %3426, float 4.000000e+00)  ; FMin(a,b)
  %3428 = fmul fast float %3423, 8.192000e+03
  %3429 = fdiv fast float %3428, %3427
  %3430 = call float @dx.op.unary.f32(i32 23, float %3429)  ; Log(value)
  %3431 = fptoui float %3430 to i32
  %3432 = shl i32 %3431, 20
  %3433 = and i32 %3432, 15728640
  %3434 = and i32 %3067, -15728641
  %3435 = or i32 %3433, %3434
  br label %3436

; <label>:3436                                    ; preds = %3418, %3373
  %3437 = phi i32 [ %3435, %3418 ], [ %3067, %3373 ]
  %3438 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1664, %dx.types.Handle %22, float %3403, float %3405, float undef, float undef, i32 0, i32 0, i32 undef, float %3410, float %3411, float undef, float %3412, float %3413, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3439 = extractvalue %dx.types.ResRet.f32 %3438, 0
  %3440 = extractvalue %dx.types.ResRet.f32 %3438, 1
  %3441 = extractvalue %dx.types.ResRet.f32 %3438, 2
  %3442 = fmul fast float %3368, 2.000000e+00
  %3443 = fmul fast float %3442, %3439
  %3444 = fmul fast float %3369, 2.000000e+00
  %3445 = fmul fast float %3444, %3440
  %3446 = fmul fast float %3370, 2.000000e+00
  %3447 = fmul fast float %3446, %3441
  %3448 = fsub fast float %3443, %3368
  %3449 = fsub fast float %3445, %3369
  %3450 = fsub fast float %3447, %3370
  %3451 = fmul fast float %3448, %3371
  %3452 = fmul fast float %3371, %3449
  %3453 = fmul fast float %3371, %3450
  %3454 = fadd fast float %3451, %3368
  %3455 = fadd fast float %3452, %3369
  %3456 = fadd fast float %3453, %3370
  br label %3457

; <label>:3457                                    ; preds = %3436, %3367
  %3458 = phi i32 [ %3437, %3436 ], [ %3067, %3367 ]
  %3459 = phi float [ %3454, %3436 ], [ %3368, %3367 ]
  %3460 = phi float [ %3455, %3436 ], [ %3369, %3367 ]
  %3461 = phi float [ %3456, %3436 ], [ %3370, %3367 ]
  %3462 = call float @dx.op.dot3.f32(i32 55, float %3247, float %3248, float %3249, float %237, float %238, float %239)  ; Dot3(ax,ay,az,bx,by,bz)
  %3463 = call float @dx.op.unary.f32(i32 6, float %3462)  ; FAbs(value)
  %3464 = fsub fast float 1.000000e+00, %3463
  %3465 = fmul fast float %3464, %3464
  %3466 = fmul fast float %3465, %3072
  %3467 = fmul fast float %3466, %1418
  %3468 = fmul fast float %3459, 7.000000e+00
  %3469 = fmul fast float %3460, 7.000000e+00
  %3470 = fmul fast float %3461, 7.000000e+00
  %3471 = fmul fast float %3468, %3467
  %3472 = fmul fast float %3469, %3467
  %3473 = fmul fast float %3470, %3467
  %3474 = fadd fast float %3471, %3459
  %3475 = fadd fast float %3472, %3460
  %3476 = fadd fast float %3473, %3461
  %3477 = call float @dx.op.unary.f32(i32 7, float %3474)  ; Saturate(value)
  %3478 = call float @dx.op.unary.f32(i32 7, float %3475)  ; Saturate(value)
  %3479 = call float @dx.op.unary.f32(i32 7, float %3476)  ; Saturate(value)
  %3480 = fsub fast float 1.000000e+00, %3466
  %3481 = fmul fast float %3466, %1419
  %3482 = fadd fast float %3480, %3481
  %3483 = fmul fast float %3482, %3250
  %3484 = select i1 %3073, float %2975, float %1323
  %3485 = fcmp fast une float %1331, 0.000000e+00
  br i1 %3485, label %3486, label %3578

; <label>:3486                                    ; preds = %3457
  %3487 = call float @dx.op.binary.f32(i32 35, float %3218, float %3219)  ; FMax(a,b)
  %3488 = call float @dx.op.binary.f32(i32 35, float %3487, float %3220)  ; FMax(a,b)
  %3489 = call float @dx.op.binary.f32(i32 35, float %3080, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3490 = fmul fast float %3081, %3489
  %3491 = fdiv fast float %3488, %3490
  %3492 = fcmp fast olt float %1244, 1.000000e+00
  br i1 %3492, label %3493, label %3498

; <label>:3493                                    ; preds = %3486
  %3494 = call float @dx.op.binary.f32(i32 35, float %2598, float %2599)  ; FMax(a,b)
  %3495 = call float @dx.op.binary.f32(i32 35, float %3494, float %2600)  ; FMax(a,b)
  %3496 = fcmp fast olt float %3495, %1244
  %3497 = select i1 %3496, float 0.000000e+00, float 1.000000e+00
  br label %3498

; <label>:3498                                    ; preds = %3493, %3486
  %3499 = phi float [ %3497, %3493 ], [ %3491, %3486 ]
  %3500 = call float @dx.op.unary.f32(i32 7, float %3499)  ; Saturate(value)
  %3501 = fcmp fast une float %1333, 0.000000e+00
  br i1 %3501, label %3502, label %3515

; <label>:3502                                    ; preds = %3498
  %3503 = call float @dx.op.binary.f32(i32 35, float %3477, float %3478)  ; FMax(a,b)
  %3504 = call float @dx.op.binary.f32(i32 35, float %3503, float %3479)  ; FMax(a,b)
  %3505 = fsub fast float %1335, %1334
  %3506 = fsub fast float %3504, %1334
  %3507 = fdiv fast float %3506, %3505
  %3508 = call float @dx.op.unary.f32(i32 7, float %3507)  ; Saturate(value)
  %3509 = fmul fast float %3508, 2.000000e+00
  %3510 = fsub fast float 3.000000e+00, %3509
  %3511 = fmul fast float %3508, %3508
  %3512 = fmul fast float %3511, %3499
  %3513 = fmul fast float %3512, %3510
  %3514 = fmul fast float %3513, %3500
  br label %3515

; <label>:3515                                    ; preds = %3502, %3498
  %3516 = phi float [ %3513, %3502 ], [ %3499, %3498 ]
  %3517 = phi float [ %3514, %3502 ], [ %3500, %3498 ]
  %3518 = fcmp fast une float %1332, 0.000000e+00
  br i1 %3518, label %3526, label %3519

; <label>:3519                                    ; preds = %3515
  %3520 = fmul fast float %3517, %3477
  %3521 = fmul fast float %3517, %3478
  %3522 = fmul fast float %3517, %3479
  %3523 = fsub fast float %3477, %3520
  %3524 = fsub fast float %3478, %3521
  %3525 = fsub fast float %3479, %3522
  br label %3526

; <label>:3526                                    ; preds = %3519, %3515
  %3527 = phi float [ %3477, %3515 ], [ %3523, %3519 ]
  %3528 = phi float [ %3478, %3515 ], [ %3524, %3519 ]
  %3529 = phi float [ %3479, %3515 ], [ %3525, %3519 ]
  %3530 = fmul fast float %3477, %3080
  %3531 = fmul fast float %3530, %3516
  %3532 = fmul fast float %3531, %3081
  %3533 = fmul fast float %3478, %3080
  %3534 = fmul fast float %3533, %3516
  %3535 = fmul fast float %3534, %3081
  %3536 = fmul fast float %3479, %3080
  %3537 = fmul fast float %3536, %3516
  %3538 = fmul fast float %3537, %3081
  %3539 = fcmp fast une float %1338, 0.000000e+00
  %3540 = and i1 %3492, %3539
  br i1 %3540, label %3541, label %3578

; <label>:3541                                    ; preds = %3526
  %3542 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %29, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3543 = extractvalue %dx.types.CBufRet.f32 %3542, 0
  %3544 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %31, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3545 = extractvalue %dx.types.CBufRet.f32 %3544, 1
  %3546 = fmul fast float %3545, %3543
  %3547 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %29, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3548 = extractvalue %dx.types.CBufRet.i32 %3547, 1
  %3549 = icmp eq i32 %3548, 0
  br i1 %3549, label %3554, label %3550

; <label>:3550                                    ; preds = %3541
  %3551 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %14, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3552 = extractvalue %dx.types.ResRet.i32 %3551, 0
  %3553 = bitcast i32 %3552 to float
  br label %3554

; <label>:3554                                    ; preds = %3550, %3541
  %3555 = phi float [ %3553, %3550 ], [ 1.000000e+00, %3541 ]
  %3556 = fmul fast float %3546, %3555
  %3557 = extractvalue %dx.types.CBufRet.f32 %3544, 0
  %3558 = fmul fast float %3556, %3557
  %3559 = fdiv fast float %3532, %3558
  %3560 = fdiv fast float %3535, %3558
  %3561 = fdiv fast float %3538, %3558
  %3562 = call float @dx.op.binary.f32(i32 35, float %3559, float 0.000000e+00)  ; FMax(a,b)
  %3563 = call float @dx.op.binary.f32(i32 35, float %3560, float 0.000000e+00)  ; FMax(a,b)
  %3564 = call float @dx.op.binary.f32(i32 35, float %3561, float 0.000000e+00)  ; FMax(a,b)
  %3565 = call float @dx.op.unary.f32(i32 23, float %1339)  ; Log(value)
  %3566 = fmul fast float %3565, 3.000000e+00
  %3567 = call float @dx.op.unary.f32(i32 21, float %3566)  ; Exp(value)
  %3568 = fmul fast float %3567, %3567
  %3569 = fsub fast float %3562, %3532
  %3570 = fsub fast float %3563, %3535
  %3571 = fsub fast float %3564, %3538
  %3572 = fmul fast float %3568, %3569
  %3573 = fmul fast float %3568, %3570
  %3574 = fmul fast float %3568, %3571
  %3575 = fadd fast float %3572, %3532
  %3576 = fadd fast float %3573, %3535
  %3577 = fadd fast float %3574, %3538
  br label %3578

; <label>:3578                                    ; preds = %3554, %3526, %3457
  %3579 = phi float [ %3575, %3554 ], [ %3532, %3526 ], [ %3218, %3457 ]
  %3580 = phi float [ %3576, %3554 ], [ %3535, %3526 ], [ %3219, %3457 ]
  %3581 = phi float [ %3577, %3554 ], [ %3538, %3526 ], [ %3220, %3457 ]
  %3582 = phi float [ %3527, %3554 ], [ %3527, %3526 ], [ %3477, %3457 ]
  %3583 = phi float [ %3528, %3554 ], [ %3528, %3526 ], [ %3478, %3457 ]
  %3584 = phi float [ %3529, %3554 ], [ %3529, %3526 ], [ %3479, %3457 ]
  %3585 = fcmp fast une float %1313, 0.000000e+00
  br i1 %3585, label %3586, label %3783

; <label>:3586                                    ; preds = %3578
  %3587 = call float @dx.op.binary.f32(i32 35, float %1233, float %1234)  ; FMax(a,b)
  %3588 = call float @dx.op.binary.f32(i32 35, float %1232, float %3587)  ; FMax(a,b)
  %3589 = call float @dx.op.binary.f32(i32 36, float %1233, float %1234)  ; FMin(a,b)
  %3590 = call float @dx.op.binary.f32(i32 36, float %1232, float %3589)  ; FMin(a,b)
  %3591 = fsub fast float %3588, %3590
  %3592 = fdiv fast float 1.000000e+00, %3591
  %3593 = fcmp fast oeq float %3591, 0.000000e+00
  %3594 = select i1 %3593, float 0.000000e+00, float %3592
  %3595 = fcmp fast oeq float %1232, %3588
  br i1 %3595, label %3596, label %3599

; <label>:3596                                    ; preds = %3586
  %3597 = fsub fast float %1233, %1234
  %3598 = fmul fast float %3594, %3597
  br label %3609

; <label>:3599                                    ; preds = %3586
  %3600 = fcmp fast oeq float %1233, %3588
  br i1 %3600, label %3601, label %3605

; <label>:3601                                    ; preds = %3599
  %3602 = fsub fast float %1234, %1232
  %3603 = fmul fast float %3594, %3602
  %3604 = fadd fast float %3603, 2.000000e+00
  br label %3609

; <label>:3605                                    ; preds = %3599
  %3606 = fsub fast float %1232, %1233
  %3607 = fmul fast float %3594, %3606
  %3608 = fadd fast float %3607, 4.000000e+00
  br label %3609

; <label>:3609                                    ; preds = %3605, %3601, %3596
  %3610 = phi float [ %3598, %3596 ], [ %3604, %3601 ], [ %3608, %3605 ]
  %3611 = fmul fast float %3610, 0x3FC5555560000000
  %3612 = call float @dx.op.unary.f32(i32 22, float %3611)  ; Frc(value)
  %3613 = call float @dx.op.binary.f32(i32 35, float %3583, float %3584)  ; FMax(a,b)
  %3614 = call float @dx.op.binary.f32(i32 35, float %3582, float %3613)  ; FMax(a,b)
  %3615 = call float @dx.op.binary.f32(i32 36, float %3583, float %3584)  ; FMin(a,b)
  %3616 = call float @dx.op.binary.f32(i32 36, float %3582, float %3615)  ; FMin(a,b)
  %3617 = fsub fast float %3614, %3616
  %3618 = fdiv fast float 1.000000e+00, %3617
  %3619 = fcmp fast oeq float %3617, 0.000000e+00
  %3620 = select i1 %3619, float 0.000000e+00, float %3618
  %3621 = fcmp fast oeq float %3582, %3614
  br i1 %3621, label %3622, label %3625

; <label>:3622                                    ; preds = %3609
  %3623 = fsub fast float %3583, %3584
  %3624 = fmul fast float %3620, %3623
  br label %3635

; <label>:3625                                    ; preds = %3609
  %3626 = fcmp fast oeq float %3583, %3614
  br i1 %3626, label %3627, label %3631

; <label>:3627                                    ; preds = %3625
  %3628 = fsub fast float %3584, %3582
  %3629 = fmul fast float %3620, %3628
  %3630 = fadd fast float %3629, 2.000000e+00
  br label %3635

; <label>:3631                                    ; preds = %3625
  %3632 = fsub fast float %3582, %3583
  %3633 = fmul fast float %3620, %3632
  %3634 = fadd fast float %3633, 4.000000e+00
  br label %3635

; <label>:3635                                    ; preds = %3631, %3627, %3622
  %3636 = phi float [ %3624, %3622 ], [ %3630, %3627 ], [ %3634, %3631 ]
  %3637 = fmul fast float %3636, 0x3FC5555560000000
  %3638 = call float @dx.op.unary.f32(i32 22, float %3637)  ; Frc(value)
  %3639 = fcmp fast ogt float %3612, 5.000000e-01
  %3640 = fsub fast float 1.000000e+00, %3612
  %3641 = select i1 %3639, float %3640, float %3612
  %3642 = fcmp fast ogt float %3638, 5.000000e-01
  %3643 = fsub fast float 1.000000e+00, %3638
  %3644 = select i1 %3642, float %3643, float %3638
  %3645 = fsub fast float %3641, %3644
  %3646 = call float @dx.op.unary.f32(i32 6, float %3645)  ; FAbs(value)
  %3647 = call float @dx.op.binary.f32(i32 35, float %3646, float %1329)  ; FMax(a,b)
  %3648 = fsub fast float %3647, %3646
  %3649 = fmul fast float %3648, %1320
  %3650 = fadd fast float %1315, 1.000000e+00
  %3651 = fsub fast float 1.000000e+00, %1314
  %3652 = fmul fast float %3650, %3651
  %3653 = fsub fast float %3650, %3652
  %3654 = fsub fast float %3653, %3646
  %3655 = fsub fast float %3654, %3649
  %3656 = call float @dx.op.unary.f32(i32 7, float %3655)  ; Saturate(value)
  %3657 = fdiv fast float %3656, %1315
  %3658 = call float @dx.op.unary.f32(i32 7, float %3657)  ; Saturate(value)
  %3659 = fmul fast float %3658, 2.000000e+00
  %3660 = fsub fast float 3.000000e+00, %3659
  %3661 = fmul fast float %3658, %3658
  %3662 = fmul fast float %3661, %3660
  %3663 = fcmp fast une float %3614, 0.000000e+00
  %3664 = fdiv fast float %3617, %3614
  %3665 = select i1 %3663, float %3664, float 0.000000e+00
  br i1 %3621, label %3666, label %3669

; <label>:3666                                    ; preds = %3635
  %3667 = fsub fast float %3583, %3584
  %3668 = fmul fast float %3620, %3667
  br label %3679

; <label>:3669                                    ; preds = %3635
  %3670 = fcmp fast oeq float %3583, %3614
  br i1 %3670, label %3671, label %3675

; <label>:3671                                    ; preds = %3669
  %3672 = fsub fast float %3584, %3582
  %3673 = fmul fast float %3620, %3672
  %3674 = fadd fast float %3673, 2.000000e+00
  br label %3679

; <label>:3675                                    ; preds = %3669
  %3676 = fsub fast float %3582, %3583
  %3677 = fmul fast float %3620, %3676
  %3678 = fadd fast float %3677, 4.000000e+00
  br label %3679

; <label>:3679                                    ; preds = %3675, %3671, %3666
  %3680 = phi float [ %3668, %3666 ], [ %3674, %3671 ], [ %3678, %3675 ]
  %3681 = fmul fast float %3680, 0x3FC5555560000000
  %3682 = call float @dx.op.unary.f32(i32 22, float %3681)  ; Frc(value)
  %3683 = fadd fast float %3682, %1235
  %3684 = fadd fast float %3665, %1236
  %3685 = fadd fast float %3614, %1237
  %3686 = call float @dx.op.unary.f32(i32 22, float %3683)  ; Frc(value)
  %3687 = call float @dx.op.unary.f32(i32 7, float %3686)  ; Saturate(value)
  %3688 = call float @dx.op.unary.f32(i32 7, float %3684)  ; Saturate(value)
  %3689 = call float @dx.op.unary.f32(i32 7, float %3685)  ; Saturate(value)
  %3690 = fadd fast float %3687, 0x3FE5555560000000
  %3691 = fadd fast float %3687, 0x3FD5555560000000
  %3692 = call float @dx.op.unary.f32(i32 22, float %3687)  ; Frc(value)
  %3693 = call float @dx.op.unary.f32(i32 22, float %3690)  ; Frc(value)
  %3694 = call float @dx.op.unary.f32(i32 22, float %3691)  ; Frc(value)
  %3695 = fmul fast float %3692, 2.000000e+00
  %3696 = fmul fast float %3693, 2.000000e+00
  %3697 = fmul fast float %3694, 2.000000e+00
  %3698 = fadd fast float %3695, -1.000000e+00
  %3699 = fadd fast float %3696, -1.000000e+00
  %3700 = fadd fast float %3697, -1.000000e+00
  %3701 = call float @dx.op.unary.f32(i32 6, float %3698)  ; FAbs(value)
  %3702 = call float @dx.op.unary.f32(i32 6, float %3699)  ; FAbs(value)
  %3703 = call float @dx.op.unary.f32(i32 6, float %3700)  ; FAbs(value)
  %3704 = fmul fast float %3701, 3.000000e+00
  %3705 = fmul fast float %3702, 3.000000e+00
  %3706 = fmul fast float %3703, 3.000000e+00
  %3707 = fadd fast float %3704, -1.000000e+00
  %3708 = fadd fast float %3705, -1.000000e+00
  %3709 = fadd fast float %3706, -1.000000e+00
  %3710 = call float @dx.op.unary.f32(i32 7, float %3707)  ; Saturate(value)
  %3711 = call float @dx.op.unary.f32(i32 7, float %3708)  ; Saturate(value)
  %3712 = call float @dx.op.unary.f32(i32 7, float %3709)  ; Saturate(value)
  %3713 = fadd fast float %3710, -1.000000e+00
  %3714 = fadd fast float %3711, -1.000000e+00
  %3715 = fadd fast float %3712, -1.000000e+00
  %3716 = fmul fast float %3713, %3688
  %3717 = fmul fast float %3714, %3688
  %3718 = fmul fast float %3715, %3688
  %3719 = fadd fast float %3716, 1.000000e+00
  %3720 = fadd fast float %3717, 1.000000e+00
  %3721 = fadd fast float %3718, 1.000000e+00
  %3722 = fmul fast float %3719, %3689
  %3723 = fmul fast float %3720, %3689
  %3724 = fmul fast float %3721, %3689
  %3725 = fsub fast float %3722, %3582
  %3726 = fsub fast float %3723, %3583
  %3727 = fsub fast float %3724, %3584
  %3728 = fmul fast float %3725, %3662
  %3729 = fmul fast float %3726, %3662
  %3730 = fmul fast float %3727, %3662
  %3731 = fadd fast float %3728, %3582
  %3732 = fadd fast float %3729, %3583
  %3733 = fadd fast float %3730, %3584
  %3734 = call float @dx.op.dot3.f32(i32 55, float %237, float %238, float %239, float %3247, float %3248, float %3249)  ; Dot3(ax,ay,az,bx,by,bz)
  %3735 = call float @dx.op.unary.f32(i32 6, float %3734)  ; FAbs(value)
  %3736 = fmul fast float %3484, %1317
  %3737 = fmul fast float %3736, %3735
  %3738 = fadd fast float %1318, -5.000000e-01
  %3739 = fadd fast float %3738, %3737
  %3740 = fmul fast float %3739, 3.500000e+01
  %3741 = fmul fast float %3739, 0x4038D99980000000
  %3742 = fmul fast float %3739, 0x403E733340000000
  %3743 = call float @dx.op.unary.f32(i32 12, float %3741)  ; Cos(value)
  %3744 = call float @dx.op.unary.f32(i32 12, float %3742)  ; Cos(value)
  %3745 = call float @dx.op.unary.f32(i32 12, float %3740)  ; Cos(value)
  %3746 = fmul fast float %3743, -5.000000e-01
  %3747 = fmul fast float %3744, -5.000000e-01
  %3748 = fmul fast float %3745, -5.000000e-01
  %3749 = fadd fast float %3746, 5.000000e-01
  %3750 = fadd fast float %3747, 5.000000e-01
  %3751 = fadd fast float %3748, 5.000000e-01
  %3752 = fmul fast float %3746, %3737
  %3753 = fmul fast float %3747, %3737
  %3754 = fmul fast float %3748, %3737
  %3755 = fsub fast float %3749, %3752
  %3756 = fsub fast float %3750, %3753
  %3757 = fsub fast float %3751, %3754
  %3758 = fmul fast float %3484, %1319
  %3759 = fmul fast float %3731, 2.000000e+00
  %3760 = fmul fast float %3755, %3755
  %3761 = fmul fast float %3760, %3759
  %3762 = fmul fast float %3732, 2.000000e+00
  %3763 = fmul fast float %3756, %3756
  %3764 = fmul fast float %3763, %3762
  %3765 = fmul fast float %3733, 2.000000e+00
  %3766 = fmul fast float %3757, %3757
  %3767 = fmul fast float %3766, %3765
  %3768 = fsub fast float %3761, %3731
  %3769 = fsub fast float %3764, %3732
  %3770 = fsub fast float %3767, %3733
  %3771 = fmul fast float %3768, %3758
  %3772 = fmul fast float %3769, %3758
  %3773 = fmul fast float %3770, %3758
  %3774 = fadd fast float %3771, %3731
  %3775 = fadd fast float %3772, %3732
  %3776 = fadd fast float %3773, %3733
  %3777 = fmul fast float %3662, %1321
  %3778 = call float @dx.op.binary.f32(i32 35, float %3484, float %3777)  ; FMax(a,b)
  %3779 = fmul fast float %3483, %1316
  %3780 = fsub fast float %3779, %3483
  %3781 = fmul fast float %3662, %3780
  %3782 = fadd fast float %3781, %3483
  br label %3783

; <label>:3783                                    ; preds = %3679, %3578
  %3784 = phi float [ %3782, %3679 ], [ %3483, %3578 ]
  %3785 = phi float [ %3778, %3679 ], [ %3484, %3578 ]
  %3786 = phi float [ %3774, %3679 ], [ %3582, %3578 ]
  %3787 = phi float [ %3775, %3679 ], [ %3583, %3578 ]
  %3788 = phi float [ %3776, %3679 ], [ %3584, %3578 ]
  %3789 = select i1 %3073, float %3024, float %2783
  %3790 = fsub float 1.000000e+00, %3789
  %3791 = icmp ne i32 %1435, -1
  %3792 = and i32 %3458, 65535
  %3793 = icmp eq i32 %1435, %3792
  %3794 = and i1 %3791, %3793
  br i1 %3794, label %3795, label %3813

; <label>:3795                                    ; preds = %3783
  %3796 = call float @dx.op.dot2.f32(i32 54, float %1810, float %1811, float %1810, float %1811)  ; Dot2(ax,ay,bx,by)
  %3797 = call float @dx.op.dot2.f32(i32 54, float %1812, float %1813, float %1812, float %1813)  ; Dot2(ax,ay,bx,by)
  %3798 = call float @dx.op.unary.f32(i32 24, float %3796)  ; Sqrt(value)
  %3799 = call float @dx.op.unary.f32(i32 24, float %3797)  ; Sqrt(value)
  %3800 = call float @dx.op.binary.f32(i32 35, float %3798, float %3799)  ; FMax(a,b)
  %3801 = call float @dx.op.binary.f32(i32 36, float %3798, float %3799)  ; FMin(a,b)
  %3802 = fdiv fast float %3800, %3801
  %3803 = call float @dx.op.unary.f32(i32 28, float %3802)  ; Round_pi(value)
  %3804 = call float @dx.op.binary.f32(i32 36, float %3803, float 4.000000e+00)  ; FMin(a,b)
  %3805 = fmul fast float %3800, 8.192000e+03
  %3806 = fdiv fast float %3805, %3804
  %3807 = call float @dx.op.unary.f32(i32 23, float %3806)  ; Log(value)
  %3808 = fptoui float %3807 to i32
  %3809 = shl i32 %3808, 20
  %3810 = and i32 %3809, 15728640
  %3811 = and i32 %3458, -15728641
  %3812 = or i32 %3810, %3811
  br label %3813

; <label>:3813                                    ; preds = %3795, %3783
  %3814 = phi i32 [ %3812, %3795 ], [ %3458, %3783 ]
  %3815 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1487, %dx.types.Handle %22, float %816, float %817, float undef, float undef, i32 0, i32 0, i32 undef, float %1810, float %1811, float undef, float %1812, float %1813, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3816 = extractvalue %dx.types.ResRet.f32 %3815, 0
  %3817 = extractvalue %dx.types.ResRet.f32 %3815, 1
  %3818 = extractvalue %dx.types.ResRet.f32 %3815, 2
  %3819 = icmp ne i32 %1436, -1
  %3820 = and i32 %3814, 65535
  %3821 = icmp eq i32 %1436, %3820
  %3822 = and i1 %3819, %3821
  br i1 %3822, label %3823, label %3841

; <label>:3823                                    ; preds = %3813
  %3824 = call float @dx.op.dot2.f32(i32 54, float %1810, float %1811, float %1810, float %1811)  ; Dot2(ax,ay,bx,by)
  %3825 = call float @dx.op.dot2.f32(i32 54, float %1812, float %1813, float %1812, float %1813)  ; Dot2(ax,ay,bx,by)
  %3826 = call float @dx.op.unary.f32(i32 24, float %3824)  ; Sqrt(value)
  %3827 = call float @dx.op.unary.f32(i32 24, float %3825)  ; Sqrt(value)
  %3828 = call float @dx.op.binary.f32(i32 35, float %3826, float %3827)  ; FMax(a,b)
  %3829 = call float @dx.op.binary.f32(i32 36, float %3826, float %3827)  ; FMin(a,b)
  %3830 = fdiv fast float %3828, %3829
  %3831 = call float @dx.op.unary.f32(i32 28, float %3830)  ; Round_pi(value)
  %3832 = call float @dx.op.binary.f32(i32 36, float %3831, float 4.000000e+00)  ; FMin(a,b)
  %3833 = fmul fast float %3828, 8.192000e+03
  %3834 = fdiv fast float %3833, %3832
  %3835 = call float @dx.op.unary.f32(i32 23, float %3834)  ; Log(value)
  %3836 = fptoui float %3835 to i32
  %3837 = shl i32 %3836, 20
  %3838 = and i32 %3837, 15728640
  %3839 = and i32 %3814, -15728641
  %3840 = or i32 %3838, %3839
  br label %3841

; <label>:3841                                    ; preds = %3823, %3813
  %3842 = phi i32 [ %3840, %3823 ], [ %3814, %3813 ]
  %3843 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1495, %dx.types.Handle %22, float %816, float %817, float undef, float undef, i32 0, i32 0, i32 undef, float %1810, float %1811, float undef, float %1812, float %1813, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3844 = extractvalue %dx.types.ResRet.f32 %3843, 3
  %3845 = fcmp fast ult float %1312, 1.000000e+00
  br i1 %3845, label %4037, label %3846

; <label>:3846                                    ; preds = %3841
  %3847 = extractvalue %dx.types.ResRet.f32 %3843, 2
  %3848 = extractvalue %dx.types.ResRet.f32 %3843, 1
  %3849 = extractvalue %dx.types.ResRet.f32 %3843, 0
  %3850 = fmul fast float %3849, 2.000000e+00
  %3851 = fmul fast float %3848, 2.000000e+00
  %3852 = fmul fast float %3847, 2.000000e+00
  %3853 = fadd fast float %3850, -1.000000e+00
  %3854 = fadd fast float %3851, -1.000000e+00
  %3855 = fadd fast float %3852, -1.000000e+00
  %3856 = fmul fast float %1312, 1.600000e+01
  %3857 = fptoui float %3856 to i32
  %3858 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1696, i32 %3857, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3859 = extractvalue %dx.types.ResRet.i32 %3858, 0
  %3860 = extractvalue %dx.types.ResRet.i32 %3858, 1
  %3861 = zext i32 %3859 to i64
  %3862 = zext i32 %3860 to i64
  %3863 = shl nuw i64 %3862, 32
  %3864 = or i64 %3863, %3861
  br label %3865

; <label>:3865                                    ; preds = %3868, %3846
  %3866 = phi i64 [ %3864, %3846 ], [ %3874, %3868 ]
  %3867 = icmp eq i64 %3866, 0
  br i1 %3867, label %4027, label %3868

; <label>:3868                                    ; preds = %3865
  %3869 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3866)  ; FirstbitLo(value)
  %3870 = zext i32 %3869 to i64
  %3871 = and i64 %3870, 63
  %3872 = shl i64 1, %3871
  %3873 = xor i64 %3872, -1
  %3874 = and i64 %3866, %3873
  %3875 = mul i32 %3869, 5
  %3876 = uitofp i32 %3875 to float
  %3877 = fadd fast float %3876, %1312
  %3878 = fadd fast float %3877, 1.000000e+00
  %3879 = fadd fast float %3877, 2.000000e+00
  %3880 = fmul fast float %3879, 1.600000e+01
  %3881 = fptoui float %3880 to i32
  %3882 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1696, i32 %3881, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3883 = extractvalue %dx.types.ResRet.i32 %3882, 0
  %3884 = extractvalue %dx.types.ResRet.i32 %3882, 1
  %3885 = extractvalue %dx.types.ResRet.i32 %3882, 2
  %3886 = extractvalue %dx.types.ResRet.i32 %3882, 3
  %3887 = bitcast i32 %3883 to float
  %3888 = bitcast i32 %3884 to float
  %3889 = bitcast i32 %3885 to float
  %3890 = bitcast i32 %3886 to float
  %3891 = fadd fast float %3877, 3.000000e+00
  %3892 = fmul fast float %3891, 1.600000e+01
  %3893 = fptoui float %3892 to i32
  %3894 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1696, i32 %3893, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3895 = extractvalue %dx.types.ResRet.i32 %3894, 0
  %3896 = extractvalue %dx.types.ResRet.i32 %3894, 1
  %3897 = extractvalue %dx.types.ResRet.i32 %3894, 2
  %3898 = extractvalue %dx.types.ResRet.i32 %3894, 3
  %3899 = bitcast i32 %3895 to float
  %3900 = bitcast i32 %3896 to float
  %3901 = bitcast i32 %3897 to float
  %3902 = bitcast i32 %3898 to float
  %3903 = fadd fast float %3877, 4.000000e+00
  %3904 = fmul fast float %3903, 1.600000e+01
  %3905 = fptoui float %3904 to i32
  %3906 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1696, i32 %3905, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3907 = extractvalue %dx.types.ResRet.i32 %3906, 0
  %3908 = extractvalue %dx.types.ResRet.i32 %3906, 1
  %3909 = extractvalue %dx.types.ResRet.i32 %3906, 2
  %3910 = extractvalue %dx.types.ResRet.i32 %3906, 3
  %3911 = bitcast i32 %3907 to float
  %3912 = bitcast i32 %3908 to float
  %3913 = bitcast i32 %3909 to float
  %3914 = bitcast i32 %3910 to float
  %3915 = fmul fast float %3878, 1.600000e+01
  %3916 = fptoui float %3915 to i32
  %3917 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1696, i32 %3916, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3918 = extractvalue %dx.types.ResRet.i32 %3917, 1
  %3919 = extractvalue %dx.types.ResRet.i32 %3917, 2
  %3920 = bitcast i32 %3918 to float
  %3921 = bitcast i32 %3919 to float
  %3922 = fmul fast float %3887, %3816
  %3923 = call float @dx.op.tertiary.f32(i32 46, float %3817, float %3899, float %3922)  ; FMad(a,b,c)
  %3924 = call float @dx.op.tertiary.f32(i32 46, float %3818, float %3911, float %3923)  ; FMad(a,b,c)
  %3925 = fmul fast float %3888, %3816
  %3926 = call float @dx.op.tertiary.f32(i32 46, float %3817, float %3900, float %3925)  ; FMad(a,b,c)
  %3927 = call float @dx.op.tertiary.f32(i32 46, float %3818, float %3912, float %3926)  ; FMad(a,b,c)
  %3928 = fmul fast float %3889, %3816
  %3929 = call float @dx.op.tertiary.f32(i32 46, float %3817, float %3901, float %3928)  ; FMad(a,b,c)
  %3930 = call float @dx.op.tertiary.f32(i32 46, float %3818, float %3913, float %3929)  ; FMad(a,b,c)
  %3931 = fadd fast float %3890, 1.000000e+00
  %3932 = fadd fast float %3902, 1.000000e+00
  %3933 = fadd fast float %3914, 1.000000e+00
  %3934 = fadd fast float %3931, %3924
  %3935 = fadd fast float %3932, %3927
  %3936 = fadd fast float %3933, %3930
  %3937 = fmul fast float %3934, 5.000000e-01
  %3938 = fmul fast float %3935, 5.000000e-01
  %3939 = fmul fast float %3936, 5.000000e-01
  %3940 = call float @dx.op.unary.f32(i32 27, float %3937)  ; Round_ni(value)
  %3941 = call float @dx.op.unary.f32(i32 27, float %3938)  ; Round_ni(value)
  %3942 = call float @dx.op.unary.f32(i32 27, float %3939)  ; Round_ni(value)
  %3943 = fmul fast float %3940, %3940
  %3944 = fmul fast float %3941, %3941
  %3945 = fadd fast float %3944, %3943
  %3946 = fmul fast float %3942, %3942
  %3947 = fadd fast float %3945, %3946
  %3948 = call float @dx.op.unary.f32(i32 24, float %3947)  ; Sqrt(value)
  %3949 = fcmp fast oeq float %3948, 0.000000e+00
  br i1 %3949, label %3950, label %3865

; <label>:3950                                    ; preds = %3868
  %3951 = call float @dx.op.unary.f32(i32 84, float %3937)  ; DerivCoarseY(value)
  %3952 = call float @dx.op.unary.f32(i32 84, float %3939)  ; DerivCoarseY(value)
  %3953 = call float @dx.op.unary.f32(i32 83, float %3937)  ; DerivCoarseX(value)
  %3954 = call float @dx.op.unary.f32(i32 83, float %3939)  ; DerivCoarseX(value)
  %3955 = fmul fast float %1715, %3953
  %3956 = fmul fast float %1715, %3954
  %3957 = fmul fast float %1718, %3951
  %3958 = fmul fast float %1718, %3952
  %3959 = icmp ne i32 %1437, -1
  %3960 = and i32 %3842, 65535
  %3961 = icmp eq i32 %1437, %3960
  %3962 = and i1 %3959, %3961
  br i1 %3962, label %3963, label %3981

; <label>:3963                                    ; preds = %3950
  %3964 = call float @dx.op.dot2.f32(i32 54, float %3955, float %3956, float %3955, float %3956)  ; Dot2(ax,ay,bx,by)
  %3965 = call float @dx.op.dot2.f32(i32 54, float %3957, float %3958, float %3957, float %3958)  ; Dot2(ax,ay,bx,by)
  %3966 = call float @dx.op.unary.f32(i32 24, float %3964)  ; Sqrt(value)
  %3967 = call float @dx.op.unary.f32(i32 24, float %3965)  ; Sqrt(value)
  %3968 = call float @dx.op.binary.f32(i32 35, float %3966, float %3967)  ; FMax(a,b)
  %3969 = call float @dx.op.binary.f32(i32 36, float %3966, float %3967)  ; FMin(a,b)
  %3970 = fdiv fast float %3968, %3969
  %3971 = call float @dx.op.unary.f32(i32 28, float %3970)  ; Round_pi(value)
  %3972 = call float @dx.op.binary.f32(i32 36, float %3971, float 4.000000e+00)  ; FMin(a,b)
  %3973 = fmul fast float %3968, 8.192000e+03
  %3974 = fdiv fast float %3973, %3972
  %3975 = call float @dx.op.unary.f32(i32 23, float %3974)  ; Log(value)
  %3976 = fptoui float %3975 to i32
  %3977 = shl i32 %3976, 20
  %3978 = and i32 %3977, 15728640
  %3979 = and i32 %3842, -15728641
  %3980 = or i32 %3978, %3979
  br label %3981

; <label>:3981                                    ; preds = %3963, %3950
  %3982 = phi i32 [ %3980, %3963 ], [ %3842, %3950 ]
  %3983 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1504, %dx.types.Handle %18, float %3937, float %3939, float %3920, float undef, i32 0, i32 0, i32 undef, float %3955, float %3956, float undef, float %3957, float %3958, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3984 = fadd fast float %3877, 5.000000e+00
  %3985 = fmul fast float %3984, 1.600000e+01
  %3986 = fptoui float %3985 to i32
  %3987 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1696, i32 %3986, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3988 = extractvalue %dx.types.ResRet.i32 %3987, 0
  %3989 = extractvalue %dx.types.ResRet.i32 %3987, 1
  %3990 = extractvalue %dx.types.ResRet.i32 %3987, 2
  %3991 = bitcast i32 %3988 to float
  %3992 = bitcast i32 %3989 to float
  %3993 = bitcast i32 %3990 to float
  %3994 = call float @dx.op.dot3.f32(i32 55, float %3991, float %3992, float %3993, float %3991, float %3992, float %3993)  ; Dot3(ax,ay,az,bx,by,bz)
  %3995 = call float @dx.op.unary.f32(i32 25, float %3994)  ; Rsqrt(value)
  %3996 = fmul fast float %3991, %3995
  %3997 = fmul fast float %3992, %3995
  %3998 = fmul fast float %3993, %3995
  %3999 = call float @dx.op.dot3.f32(i32 55, float %3996, float %3997, float %3998, float %3853, float %3854, float %3855)  ; Dot3(ax,ay,az,bx,by,bz)
  %4000 = fcmp fast olt float %3999, 0.000000e+00
  br i1 %4000, label %4001, label %4028

; <label>:4001                                    ; preds = %3981
  %4002 = extractvalue %dx.types.ResRet.f32 %3983, 3
  %4003 = extractvalue %dx.types.ResRet.f32 %3983, 2
  %4004 = extractvalue %dx.types.ResRet.f32 %3983, 1
  %4005 = extractvalue %dx.types.ResRet.f32 %3983, 0
  %4006 = fadd fast float %3999, 5.000000e-01
  %4007 = fmul fast float %4006, 0x4014000020000000
  %4008 = call float @dx.op.unary.f32(i32 7, float %4007)  ; Saturate(value)
  %4009 = fmul fast float %4008, 2.000000e+00
  %4010 = fsub fast float 3.000000e+00, %4009
  %4011 = fmul fast float %4008, %4008
  %4012 = fmul fast float %4011, %4010
  %4013 = fsub fast float 1.000000e+00, %4012
  %4014 = fmul fast float %3921, %3844
  %4015 = fmul fast float %4014, %4002
  %4016 = fmul fast float %4015, %4013
  %4017 = fsub fast float %4005, %3786
  %4018 = fsub fast float %4004, %3787
  %4019 = fsub fast float %4003, %3788
  %4020 = fmul fast float %4016, %4017
  %4021 = fmul fast float %4016, %4018
  %4022 = fmul fast float %4016, %4019
  %4023 = fadd fast float %4020, %3786
  %4024 = fadd fast float %4021, %3787
  %4025 = fadd fast float %4022, %3788
  %4026 = fsub fast float 1.000000e+00, %4016
  br label %4028

; <label>:4027                                    ; preds = %3865
  br label %4028

; <label>:4028                                    ; preds = %4027, %4001, %3981
  %4029 = phi i32 [ %3982, %4001 ], [ %3982, %3981 ], [ %3842, %4027 ]
  %4030 = phi float [ %4026, %4001 ], [ 1.000000e+00, %3981 ], [ 1.000000e+00, %4027 ]
  %4031 = phi float [ %4023, %4001 ], [ %3786, %3981 ], [ %3786, %4027 ]
  %4032 = phi float [ %4024, %4001 ], [ %3787, %3981 ], [ %3787, %4027 ]
  %4033 = phi float [ %4025, %4001 ], [ %3788, %3981 ], [ %3788, %4027 ]
  %4034 = fmul fast float %4030, %3579
  %4035 = fmul fast float %4030, %3580
  %4036 = fmul fast float %4030, %3581
  br label %4037

; <label>:4037                                    ; preds = %4028, %3841
  %4038 = phi i32 [ %4029, %4028 ], [ %3842, %3841 ]
  %4039 = phi float [ %4030, %4028 ], [ 1.000000e+00, %3841 ]
  %4040 = phi float [ %4034, %4028 ], [ %3579, %3841 ]
  %4041 = phi float [ %4035, %4028 ], [ %3580, %3841 ]
  %4042 = phi float [ %4036, %4028 ], [ %3581, %3841 ]
  %4043 = phi float [ %4031, %4028 ], [ %3786, %3841 ]
  %4044 = phi float [ %4032, %4028 ], [ %3787, %3841 ]
  %4045 = phi float [ %4033, %4028 ], [ %3788, %3841 ]
  %4046 = fmul fast float %1310, 4.800000e+01
  %4047 = fptosi float %4046 to i32
  %4048 = shl nsw i32 %4047, 2
  %4049 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4048, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4050 = extractvalue %dx.types.ResRet.i32 %4049, 0
  %4051 = extractvalue %dx.types.ResRet.i32 %4049, 1
  %4052 = extractvalue %dx.types.ResRet.i32 %4049, 3
  %4053 = bitcast i32 %4050 to float
  %4054 = bitcast i32 %4051 to float
  %4055 = bitcast i32 %4052 to float
  %4056 = fadd fast float %4046, 4.000000e+00
  %4057 = fptosi float %4056 to i32
  %4058 = shl nsw i32 %4057, 2
  %4059 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4058, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4060 = extractvalue %dx.types.ResRet.i32 %4059, 0
  %4061 = extractvalue %dx.types.ResRet.i32 %4059, 1
  %4062 = bitcast i32 %4060 to float
  %4063 = bitcast i32 %4061 to float
  %4064 = fadd fast float %4046, 8.000000e+00
  %4065 = fptosi float %4064 to i32
  %4066 = shl nsw i32 %4065, 2
  %4067 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4066, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4068 = extractvalue %dx.types.ResRet.i32 %4067, 0
  %4069 = extractvalue %dx.types.ResRet.i32 %4067, 1
  %4070 = extractvalue %dx.types.ResRet.i32 %4067, 2
  %4071 = extractvalue %dx.types.ResRet.i32 %4067, 3
  %4072 = bitcast i32 %4068 to float
  %4073 = bitcast i32 %4069 to float
  %4074 = bitcast i32 %4070 to float
  %4075 = bitcast i32 %4071 to float
  %4076 = fadd fast float %4046, 1.200000e+01
  %4077 = fptosi float %4076 to i32
  %4078 = shl nsw i32 %4077, 2
  %4079 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4078, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4080 = extractvalue %dx.types.ResRet.i32 %4079, 0
  %4081 = extractvalue %dx.types.ResRet.i32 %4079, 1
  %4082 = extractvalue %dx.types.ResRet.i32 %4079, 2
  %4083 = extractvalue %dx.types.ResRet.i32 %4079, 3
  %4084 = bitcast i32 %4080 to float
  %4085 = bitcast i32 %4081 to float
  %4086 = bitcast i32 %4082 to float
  %4087 = bitcast i32 %4083 to float
  %4088 = fadd fast float %4046, 1.600000e+01
  %4089 = fptosi float %4088 to i32
  %4090 = shl nsw i32 %4089, 2
  %4091 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4090, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4092 = extractvalue %dx.types.ResRet.i32 %4091, 0
  %4093 = extractvalue %dx.types.ResRet.i32 %4091, 1
  %4094 = bitcast i32 %4092 to float
  %4095 = bitcast i32 %4093 to float
  %4096 = fadd fast float %4046, 2.000000e+01
  %4097 = fptosi float %4096 to i32
  %4098 = shl nsw i32 %4097, 2
  %4099 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4098, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4100 = extractvalue %dx.types.ResRet.i32 %4099, 0
  %4101 = extractvalue %dx.types.ResRet.i32 %4099, 1
  %4102 = extractvalue %dx.types.ResRet.i32 %4099, 2
  %4103 = extractvalue %dx.types.ResRet.i32 %4099, 3
  %4104 = bitcast i32 %4100 to float
  %4105 = bitcast i32 %4101 to float
  %4106 = bitcast i32 %4102 to float
  %4107 = bitcast i32 %4103 to float
  %4108 = fadd fast float %4046, 2.400000e+01
  %4109 = fptosi float %4108 to i32
  %4110 = shl nsw i32 %4109, 2
  %4111 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4110, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4112 = extractvalue %dx.types.ResRet.i32 %4111, 0
  %4113 = extractvalue %dx.types.ResRet.i32 %4111, 1
  %4114 = extractvalue %dx.types.ResRet.i32 %4111, 2
  %4115 = bitcast i32 %4112 to float
  %4116 = bitcast i32 %4113 to float
  %4117 = bitcast i32 %4114 to float
  %4118 = fadd fast float %4046, 2.800000e+01
  %4119 = fptosi float %4118 to i32
  %4120 = shl nsw i32 %4119, 2
  %4121 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4120, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4122 = extractvalue %dx.types.ResRet.i32 %4121, 0
  %4123 = extractvalue %dx.types.ResRet.i32 %4121, 1
  %4124 = extractvalue %dx.types.ResRet.i32 %4121, 2
  %4125 = extractvalue %dx.types.ResRet.i32 %4121, 3
  %4126 = bitcast i32 %4122 to float
  %4127 = bitcast i32 %4123 to float
  %4128 = bitcast i32 %4124 to float
  %4129 = bitcast i32 %4125 to float
  %4130 = fadd fast float %4046, 3.200000e+01
  %4131 = fptosi float %4130 to i32
  %4132 = shl nsw i32 %4131, 2
  %4133 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4132, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4134 = extractvalue %dx.types.ResRet.i32 %4133, 0
  %4135 = bitcast i32 %4134 to float
  %4136 = fadd fast float %4046, 3.600000e+01
  %4137 = fptosi float %4136 to i32
  %4138 = shl nsw i32 %4137, 2
  %4139 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4138, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4140 = extractvalue %dx.types.ResRet.i32 %4139, 0
  %4141 = extractvalue %dx.types.ResRet.i32 %4139, 1
  %4142 = extractvalue %dx.types.ResRet.i32 %4139, 2
  %4143 = extractvalue %dx.types.ResRet.i32 %4139, 3
  %4144 = bitcast i32 %4140 to float
  %4145 = bitcast i32 %4141 to float
  %4146 = bitcast i32 %4142 to float
  %4147 = bitcast i32 %4143 to float
  %4148 = fadd fast float %4046, 4.000000e+01
  %4149 = fptosi float %4148 to i32
  %4150 = shl nsw i32 %4149, 2
  %4151 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4150, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4152 = extractvalue %dx.types.ResRet.i32 %4151, 0
  %4153 = bitcast i32 %4152 to float
  %4154 = fadd fast float %4046, 4.400000e+01
  %4155 = fptosi float %4154 to i32
  %4156 = shl nsw i32 %4155, 2
  %4157 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1694, i32 %4156, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4158 = extractvalue %dx.types.ResRet.i32 %4157, 0
  %4159 = extractvalue %dx.types.ResRet.i32 %4157, 1
  %4160 = extractvalue %dx.types.ResRet.i32 %4157, 2
  %4161 = extractvalue %dx.types.ResRet.i32 %4157, 3
  %4162 = bitcast i32 %4158 to float
  %4163 = bitcast i32 %4159 to float
  %4164 = bitcast i32 %4160 to float
  %4165 = bitcast i32 %4161 to float
  br i1 %2980, label %4179, label %4166

; <label>:4166                                    ; preds = %4037
  %4167 = fptoui float %2773 to i32
  %4168 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1700, i32 %4167, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4169 = extractvalue %dx.types.ResRet.i32 %4168, 0
  %4170 = lshr i32 %4169, 16
  %4171 = and i32 %4170, 255
  %4172 = uitofp i32 %4171 to float
  %4173 = fmul fast float %4172, 0x3F70101020000000
  %4174 = call float @dx.op.binary.f32(i32 35, float %1345, float %4173)  ; FMax(a,b)
  %4175 = lshr i32 %4169, 24
  %4176 = uitofp i32 %4175 to float
  %4177 = fmul fast float %4176, 0x3F70101020000000
  %4178 = call float @dx.op.binary.f32(i32 35, float %1347, float %4177)  ; FMax(a,b)
  br label %4179

; <label>:4179                                    ; preds = %4166, %4037
  %4180 = phi float [ %1347, %4037 ], [ %4178, %4166 ]
  %4181 = phi float [ %1345, %4037 ], [ %4174, %4166 ]
  %4182 = fcmp fast ogt float %1429, 0.000000e+00
  br i1 %4182, label %4183, label %4287

; <label>:4183                                    ; preds = %4179
  %4184 = call float @dx.op.binary.f32(i32 35, float %4044, float %4045)  ; FMax(a,b)
  %4185 = call float @dx.op.binary.f32(i32 35, float %4043, float %4184)  ; FMax(a,b)
  %4186 = call float @dx.op.binary.f32(i32 36, float %4044, float %4045)  ; FMin(a,b)
  %4187 = call float @dx.op.binary.f32(i32 36, float %4043, float %4186)  ; FMin(a,b)
  %4188 = fsub fast float %4185, %4187
  %4189 = fcmp fast une float %4185, 0.000000e+00
  %4190 = fdiv fast float %4188, %4185
  %4191 = select i1 %4189, float %4190, float 0.000000e+00
  %4192 = fdiv fast float 1.000000e+00, %4188
  %4193 = fcmp fast oeq float %4188, 0.000000e+00
  %4194 = select i1 %4193, float 0.000000e+00, float %4192
  %4195 = fcmp fast oeq float %4043, %4185
  br i1 %4195, label %4196, label %4199

; <label>:4196                                    ; preds = %4183
  %4197 = fsub fast float %4044, %4045
  %4198 = fmul fast float %4194, %4197
  br label %4209

; <label>:4199                                    ; preds = %4183
  %4200 = fcmp fast oeq float %4044, %4185
  br i1 %4200, label %4201, label %4205

; <label>:4201                                    ; preds = %4199
  %4202 = fsub fast float %4045, %4043
  %4203 = fmul fast float %4194, %4202
  %4204 = fadd fast float %4203, 2.000000e+00
  br label %4209

; <label>:4205                                    ; preds = %4199
  %4206 = fsub fast float %4043, %4044
  %4207 = fmul fast float %4194, %4206
  %4208 = fadd fast float %4207, 4.000000e+00
  br label %4209

; <label>:4209                                    ; preds = %4205, %4201, %4196
  %4210 = phi float [ %4198, %4196 ], [ %4204, %4201 ], [ %4208, %4205 ]
  %4211 = fmul fast float %4210, 0x3FC5555560000000
  %4212 = call float @dx.op.unary.f32(i32 22, float %4211)  ; Frc(value)
  %4213 = fmul fast float %4212, %1290
  %4214 = fmul fast float %4191, %1291
  %4215 = fmul fast float %4185, %1292
  %4216 = fadd fast float %4213, 0x3FE5555560000000
  %4217 = fadd fast float %4213, 0x3FD5555560000000
  %4218 = call float @dx.op.unary.f32(i32 22, float %4213)  ; Frc(value)
  %4219 = call float @dx.op.unary.f32(i32 22, float %4216)  ; Frc(value)
  %4220 = call float @dx.op.unary.f32(i32 22, float %4217)  ; Frc(value)
  %4221 = fmul fast float %4218, 2.000000e+00
  %4222 = fmul fast float %4219, 2.000000e+00
  %4223 = fmul fast float %4220, 2.000000e+00
  %4224 = fadd fast float %4221, -1.000000e+00
  %4225 = fadd fast float %4222, -1.000000e+00
  %4226 = fadd fast float %4223, -1.000000e+00
  %4227 = call float @dx.op.unary.f32(i32 6, float %4224)  ; FAbs(value)
  %4228 = call float @dx.op.unary.f32(i32 6, float %4225)  ; FAbs(value)
  %4229 = call float @dx.op.unary.f32(i32 6, float %4226)  ; FAbs(value)
  %4230 = fmul fast float %4227, 3.000000e+00
  %4231 = fmul fast float %4228, 3.000000e+00
  %4232 = fmul fast float %4229, 3.000000e+00
  %4233 = fadd fast float %4230, -1.000000e+00
  %4234 = fadd fast float %4231, -1.000000e+00
  %4235 = fadd fast float %4232, -1.000000e+00
  %4236 = call float @dx.op.unary.f32(i32 7, float %4233)  ; Saturate(value)
  %4237 = call float @dx.op.unary.f32(i32 7, float %4234)  ; Saturate(value)
  %4238 = call float @dx.op.unary.f32(i32 7, float %4235)  ; Saturate(value)
  %4239 = fadd fast float %4236, -1.000000e+00
  %4240 = fadd fast float %4237, -1.000000e+00
  %4241 = fadd fast float %4238, -1.000000e+00
  %4242 = fmul fast float %4239, %4214
  %4243 = fmul fast float %4240, %4214
  %4244 = fmul fast float %4241, %4214
  %4245 = fadd fast float %4242, 1.000000e+00
  %4246 = fadd fast float %4243, 1.000000e+00
  %4247 = fadd fast float %4244, 1.000000e+00
  %4248 = fmul fast float %4245, %4215
  %4249 = fmul fast float %4246, %4215
  %4250 = fmul fast float %4247, %4215
  %4251 = fmul fast float %3784, %1427
  %4252 = fsub fast float %4248, %4043
  %4253 = fsub fast float %4249, %4044
  %4254 = fsub fast float %4250, %4045
  %4255 = fmul fast float %4252, %1429
  %4256 = fmul fast float %4253, %1429
  %4257 = fmul fast float %4254, %1429
  %4258 = fadd fast float %4255, %4043
  %4259 = fadd fast float %4256, %4044
  %4260 = fadd fast float %4257, %4045
  %4261 = fsub fast float %4251, %3784
  %4262 = fmul fast float %4261, %1429
  %4263 = fadd fast float %4262, %3784
  %4264 = fsub fast float %3247, %861
  %4265 = fsub fast float %3248, %862
  %4266 = fsub fast float %3249, %863
  %4267 = fmul fast float %4264, %1428
  %4268 = fmul fast float %4265, %1428
  %4269 = fmul fast float %4266, %1428
  %4270 = fsub fast float %861, %3247
  %4271 = fadd fast float %4270, %4267
  %4272 = fsub fast float %862, %3248
  %4273 = fadd fast float %4272, %4268
  %4274 = fsub fast float %863, %3249
  %4275 = fadd fast float %4274, %4269
  %4276 = fmul fast float %4271, %1429
  %4277 = fmul fast float %4273, %1429
  %4278 = fmul fast float %4275, %1429
  %4279 = fadd fast float %4276, %3247
  %4280 = fadd fast float %4277, %3248
  %4281 = fadd fast float %4278, %3249
  %4282 = call float @dx.op.dot3.f32(i32 55, float %4279, float %4280, float %4281, float %4279, float %4280, float %4281)  ; Dot3(ax,ay,az,bx,by,bz)
  %4283 = call float @dx.op.unary.f32(i32 25, float %4282)  ; Rsqrt(value)
  %4284 = fmul fast float %4283, %4279
  %4285 = fmul fast float %4283, %4280
  %4286 = fmul fast float %4283, %4281
  br label %4287

; <label>:4287                                    ; preds = %4209, %4179
  %4288 = phi float [ %4284, %4209 ], [ %3247, %4179 ]
  %4289 = phi float [ %4285, %4209 ], [ %3248, %4179 ]
  %4290 = phi float [ %4286, %4209 ], [ %3249, %4179 ]
  %4291 = phi float [ %4258, %4209 ], [ %4043, %4179 ]
  %4292 = phi float [ %4259, %4209 ], [ %4044, %4179 ]
  %4293 = phi float [ %4260, %4209 ], [ %4045, %4179 ]
  %4294 = phi float [ %4263, %4209 ], [ %3784, %4179 ]
  %4295 = fmul fast float %4039, %3785
  %4296 = fsub fast float %3816, %1248
  %4297 = fsub fast float %3817, %1249
  %4298 = fsub fast float %3818, %1250
  %4299 = fmul fast float %4180, %1420
  %4300 = fmul fast float %4055, %4296
  %4301 = fmul fast float %4055, %4297
  %4302 = fmul fast float %4055, %4298
  %4303 = call float @dx.op.unary.f32(i32 7, float %4299)  ; Saturate(value)
  %4304 = fcmp fast ogt float %4303, 0.000000e+00
  br i1 %4304, label %4305, label %4328

; <label>:4305                                    ; preds = %4287
  %4306 = call float @dx.op.dot3.f32(i32 55, float %3247, float %3248, float %3249, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4307 = fmul fast float %4306, 0x3FC99999A0000000
  %4308 = fmul fast float %4306, 0x3FD3333340000000
  %4309 = fadd fast float %4307, 5.000000e-01
  %4310 = fadd fast float %4309, %4308
  %4311 = call float @dx.op.unary.f32(i32 7, float %4310)  ; Saturate(value)
  %4312 = fmul fast float %4311, %4311
  %4313 = fmul fast float %4312, %4303
  %4314 = fsub fast float 0x3FD9D9D9E0000000, %4291
  %4315 = fsub fast float 0x3FD4141420000000, %4292
  %4316 = fsub fast float 0x3FCD9D9DA0000000, %4293
  %4317 = fmul fast float %4313, %4314
  %4318 = fmul fast float %4313, %4315
  %4319 = fmul fast float %4313, %4316
  %4320 = fadd fast float %4317, %4291
  %4321 = fadd fast float %4318, %4292
  %4322 = fadd fast float %4319, %4293
  %4323 = fsub fast float 1.000000e+00, %4294
  %4324 = fmul fast float %4313, %4323
  %4325 = fadd fast float %4324, %4294
  %4326 = fmul fast float %4313, %4295
  %4327 = fsub fast float %4295, %4326
  br label %4328

; <label>:4328                                    ; preds = %4305, %4287
  %4329 = phi float [ %4327, %4305 ], [ %4295, %4287 ]
  %4330 = phi float [ %4325, %4305 ], [ %4294, %4287 ]
  %4331 = phi float [ %4320, %4305 ], [ %4291, %4287 ]
  %4332 = phi float [ %4321, %4305 ], [ %4292, %4287 ]
  %4333 = phi float [ %4322, %4305 ], [ %4293, %4287 ]
  %4334 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6, i32 %2757, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4335 = extractvalue %dx.types.ResRet.f32 %4334, 3
  %4336 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6, i32 %2757, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4337 = extractvalue %dx.types.ResRet.f32 %4336, 3
  %4338 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6, i32 %2757, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4339 = extractvalue %dx.types.ResRet.f32 %4338, 3
  %4340 = fcmp fast ogt float %4135, 0.000000e+00
  %4341 = fcmp fast ogt float %4153, 0.000000e+00
  %4342 = or i1 %4340, %4341
  %4343 = fcmp fast ogt float %4163, 0.000000e+00
  %4344 = or i1 %4342, %4343
  br i1 %4344, label %4345, label %4489

; <label>:4345                                    ; preds = %4328
  %4346 = fadd fast float %4302, %1247
  %4347 = fadd fast float %4301, %1246
  %4348 = fadd fast float %4300, %1245
  %4349 = call float @dx.op.dot3.f32(i32 55, float %4126, float %4127, float %4128, float %4348, float %4347, float %4346)  ; Dot3(ax,ay,az,bx,by,bz)
  %4350 = fsub fast float %4349, %4129
  %4351 = fdiv fast float %4350, %4162
  %4352 = call float @dx.op.unary.f32(i32 7, float %4351)  ; Saturate(value)
  %4353 = fmul fast float %4352, 2.000000e+00
  %4354 = fsub fast float 3.000000e+00, %4353
  %4355 = fmul fast float %4352, %4352
  %4356 = fmul fast float %4355, %4354
  %4357 = fsub fast float 1.000000e+00, %4356
  %4358 = fmul fast float %4357, %4135
  %4359 = fcmp fast olt float %4053, 1.000000e+00
  %4360 = fcmp fast ogt float %4117, 0.000000e+00
  %4361 = or i1 %4359, %4360
  br i1 %4361, label %4362, label %4433

; <label>:4362                                    ; preds = %4345
  %4363 = fmul fast float %1311, %766
  %4364 = fmul fast float %1311, %767
  %4365 = call float @dx.op.unary.f32(i32 84, float %4363)  ; DerivCoarseY(value)
  %4366 = call float @dx.op.unary.f32(i32 84, float %4364)  ; DerivCoarseY(value)
  %4367 = call float @dx.op.unary.f32(i32 83, float %4363)  ; DerivCoarseX(value)
  %4368 = call float @dx.op.unary.f32(i32 83, float %4364)  ; DerivCoarseX(value)
  %4369 = fmul fast float %1715, %4367
  %4370 = fmul fast float %1715, %4368
  %4371 = fmul fast float %1718, %4365
  %4372 = fmul fast float %1718, %4366
  %4373 = icmp ne i32 %1438, -1
  %4374 = and i32 %4038, 65535
  %4375 = icmp eq i32 %1438, %4374
  %4376 = and i1 %4373, %4375
  br i1 %4376, label %4377, label %4395

; <label>:4377                                    ; preds = %4362
  %4378 = call float @dx.op.dot2.f32(i32 54, float %4369, float %4370, float %4369, float %4370)  ; Dot2(ax,ay,bx,by)
  %4379 = call float @dx.op.dot2.f32(i32 54, float %4371, float %4372, float %4371, float %4372)  ; Dot2(ax,ay,bx,by)
  %4380 = call float @dx.op.unary.f32(i32 24, float %4378)  ; Sqrt(value)
  %4381 = call float @dx.op.unary.f32(i32 24, float %4379)  ; Sqrt(value)
  %4382 = call float @dx.op.binary.f32(i32 35, float %4380, float %4381)  ; FMax(a,b)
  %4383 = call float @dx.op.binary.f32(i32 36, float %4380, float %4381)  ; FMin(a,b)
  %4384 = fdiv fast float %4382, %4383
  %4385 = call float @dx.op.unary.f32(i32 28, float %4384)  ; Round_pi(value)
  %4386 = call float @dx.op.binary.f32(i32 36, float %4385, float 4.000000e+00)  ; FMin(a,b)
  %4387 = fmul fast float %4382, 8.192000e+03
  %4388 = fdiv fast float %4387, %4386
  %4389 = call float @dx.op.unary.f32(i32 23, float %4388)  ; Log(value)
  %4390 = fptoui float %4389 to i32
  %4391 = shl i32 %4390, 20
  %4392 = and i32 %4391, 15728640
  %4393 = and i32 %4038, -15728641
  %4394 = or i32 %4392, %4393
  br label %4395

; <label>:4395                                    ; preds = %4377, %4362
  %4396 = phi i32 [ %4394, %4377 ], [ %4038, %4362 ]
  %4397 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1514, %dx.types.Handle %19, float %4363, float %4364, float undef, float undef, i32 0, i32 0, i32 undef, float %4369, float %4370, float undef, float %4371, float %4372, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4398 = extractvalue %dx.types.ResRet.f32 %4397, 2
  %4399 = extractvalue %dx.types.ResRet.f32 %4397, 3
  br i1 %4360, label %4400, label %4414

; <label>:4400                                    ; preds = %4395
  %4401 = fmul fast float %4398, %4398
  %4402 = fmul fast float %4401, %4104
  %4403 = fmul fast float %4401, %4105
  %4404 = fmul fast float %4401, %4106
  %4405 = fsub fast float %4402, %4104
  %4406 = fsub fast float %4403, %4105
  %4407 = fsub fast float %4404, %4106
  %4408 = fmul fast float %4405, %4117
  %4409 = fmul fast float %4406, %4117
  %4410 = fmul fast float %4407, %4117
  %4411 = fadd fast float %4408, %4104
  %4412 = fadd fast float %4409, %4105
  %4413 = fadd fast float %4410, %4106
  br label %4414

; <label>:4414                                    ; preds = %4400, %4395
  %4415 = phi float [ %4411, %4400 ], [ %4104, %4395 ]
  %4416 = phi float [ %4412, %4400 ], [ %4105, %4395 ]
  %4417 = phi float [ %4413, %4400 ], [ %4106, %4395 ]
  br i1 %4359, label %4418, label %4433

; <label>:4418                                    ; preds = %4414
  %4419 = fmul fast float %4053, %1309
  %4420 = fsub fast float 1.000000e+00, %4054
  %4421 = fsub fast float 2.000000e+00, %4054
  %4422 = fsub fast float 1.000000e+00, %4419
  %4423 = fmul fast float %4422, %4421
  %4424 = fsub fast float %4420, %4423
  %4425 = fadd fast float %4424, %4399
  %4426 = call float @dx.op.unary.f32(i32 7, float %4425)  ; Saturate(value)
  %4427 = fdiv fast float %4426, %4420
  %4428 = call float @dx.op.unary.f32(i32 7, float %4427)  ; Saturate(value)
  %4429 = fmul fast float %4428, 2.000000e+00
  %4430 = fsub fast float 3.000000e+00, %4429
  %4431 = fmul fast float %4428, %4428
  %4432 = fmul fast float %4431, %4430
  br label %4433

; <label>:4433                                    ; preds = %4418, %4414, %4345
  %4434 = phi i32 [ %4396, %4418 ], [ %4396, %4414 ], [ %4038, %4345 ]
  %4435 = phi float [ %4415, %4418 ], [ %4415, %4414 ], [ %4104, %4345 ]
  %4436 = phi float [ %4416, %4418 ], [ %4416, %4414 ], [ %4105, %4345 ]
  %4437 = phi float [ %4417, %4418 ], [ %4417, %4414 ], [ %4106, %4345 ]
  %4438 = phi float [ %4432, %4418 ], [ 1.000000e+00, %4414 ], [ 1.000000e+00, %4345 ]
  %4439 = fadd fast float %1245, %560
  %4440 = fsub fast float %4439, %4335
  %4441 = fadd fast float %1246, %561
  %4442 = fsub fast float %4441, %4337
  %4443 = fadd fast float %1247, %562
  %4444 = fsub fast float %4443, %4339
  %4445 = call float @dx.op.dot3.f32(i32 55, float %4440, float %4442, float %4444, float %4144, float %4145, float %4146)  ; Dot3(ax,ay,az,bx,by,bz)
  %4446 = fsub fast float %4445, %4147
  %4447 = fdiv fast float %4446, %4162
  %4448 = call float @dx.op.unary.f32(i32 7, float %4447)  ; Saturate(value)
  %4449 = fmul fast float %4448, 2.000000e+00
  %4450 = fsub fast float 3.000000e+00, %4449
  %4451 = fmul fast float %4448, %4448
  %4452 = fmul fast float %4451, %4450
  %4453 = fsub fast float 1.000000e+00, %4452
  %4454 = fmul fast float %4453, %4153
  %4455 = call float @dx.op.binary.f32(i32 35, float %4358, float %4454)  ; FMax(a,b)
  %4456 = call float @dx.op.binary.f32(i32 35, float %4455, float %4163)  ; FMax(a,b)
  %4457 = call float @dx.op.dot3.f32(i32 55, float %3247, float %3248, float %3249, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4458 = fmul fast float %4457, 5.000000e-01
  %4459 = fadd fast float %4458, 5.000000e-01
  %4460 = call float @dx.op.unary.f32(i32 7, float %4459)  ; Saturate(value)
  %4461 = fmul fast float %4164, %3789
  %4462 = fsub fast float 1.000000e+00, %4461
  %4463 = fmul fast float %4460, %4462
  %4464 = fadd fast float %4463, -1.000000e+00
  %4465 = fmul fast float %4464, %4165
  %4466 = fadd fast float %4465, 1.000000e+00
  %4467 = fmul fast float %4456, %4107
  %4468 = fmul fast float %4467, %4466
  %4469 = fcmp fast oeq float %4053, 1.000000e+00
  %4470 = fmul fast float %4468, %1309
  %4471 = select i1 %4469, float %4470, float %4468
  %4472 = fmul fast float %4471, %4438
  %4473 = fsub fast float %4435, %4331
  %4474 = fsub fast float %4436, %4332
  %4475 = fsub fast float %4437, %4333
  %4476 = fmul fast float %4472, %4473
  %4477 = fmul fast float %4472, %4474
  %4478 = fmul fast float %4472, %4475
  %4479 = fadd fast float %4476, %4331
  %4480 = fadd fast float %4477, %4332
  %4481 = fadd fast float %4478, %4333
  %4482 = fsub fast float %4115, %4330
  %4483 = fmul fast float %4472, %4482
  %4484 = fadd fast float %4483, %4330
  %4485 = fsub fast float %4116, %4329
  %4486 = fmul fast float %4472, %4485
  %4487 = fadd fast float %4486, %4329
  %4488 = fsub fast float 1.000000e+00, %4472
  br label %4489

; <label>:4489                                    ; preds = %4433, %4328
  %4490 = phi i32 [ %4434, %4433 ], [ %4038, %4328 ]
  %4491 = phi float [ %4487, %4433 ], [ %4329, %4328 ]
  %4492 = phi float [ %4484, %4433 ], [ %4330, %4328 ]
  %4493 = phi float [ %4479, %4433 ], [ %4331, %4328 ]
  %4494 = phi float [ %4480, %4433 ], [ %4332, %4328 ]
  %4495 = phi float [ %4481, %4433 ], [ %4333, %4328 ]
  %4496 = phi float [ %4488, %4433 ], [ 1.000000e+00, %4328 ]
  %4497 = fmul fast float %4496, %4040
  %4498 = fmul fast float %4496, %4041
  %4499 = fmul fast float %4496, %4042
  %4500 = fcmp fast ogt float %1310, 0.000000e+00
  %4501 = select i1 %4500, float %4095, float %1351
  %4502 = fcmp fast ogt float %1430, 0.000000e+00
  br i1 %4502, label %4503, label %4593

; <label>:4503                                    ; preds = %4489
  %4504 = fmul fast float %560, 0x3FB99999A0000000
  %4505 = fmul fast float %561, 0x3FB99999A0000000
  %4506 = fmul fast float %562, 0x3FB99999A0000000
  %4507 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1684, %dx.types.Handle %22, float %4504, float %4505, float %4506, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4508 = extractvalue %dx.types.ResRet.f32 %4507, 0
  %4509 = extractvalue %dx.types.ResRet.f32 %4507, 1
  %4510 = extractvalue %dx.types.ResRet.f32 %4507, 2
  %4511 = extractvalue %dx.types.ResRet.f32 %4507, 3
  %4512 = fadd fast float %4508, -5.000000e-01
  %4513 = fadd fast float %4509, -5.000000e-01
  %4514 = fadd fast float %4510, -5.000000e-01
  %4515 = fadd fast float %4511, -5.000000e-01
  %4516 = fmul fast float %4512, 2.000000e+00
  %4517 = fmul fast float %4513, 2.000000e+00
  %4518 = fmul fast float %4514, 2.000000e+00
  %4519 = fmul fast float %4515, 2.000000e+00
  %4520 = fmul fast float %4288, 5.000000e-01
  %4521 = fmul fast float %4289, 5.000000e-01
  %4522 = fmul fast float %4290, 5.000000e-01
  %4523 = fsub fast float %560, %1293
  %4524 = fadd fast float %4523, %4520
  %4525 = fadd fast float %4524, %4516
  %4526 = fsub fast float %561, %1294
  %4527 = fadd fast float %4526, %4521
  %4528 = fadd fast float %4527, %4517
  %4529 = fsub fast float %562, %1295
  %4530 = fadd fast float %4529, %4522
  %4531 = fadd fast float %4530, %4518
  %4532 = fsub fast float %4519, %1296
  %4533 = fmul fast float %4525, %4525
  %4534 = fmul fast float %4528, %4528
  %4535 = fmul fast float %4531, %4531
  %4536 = fmul fast float %4532, %4532
  %4537 = fadd fast float %4534, %4536
  %4538 = fadd fast float %4537, %4533
  %4539 = fadd fast float %4538, %4535
  %4540 = call float @dx.op.unary.f32(i32 24, float %4539)  ; Sqrt(value)
  %4541 = fmul fast float %4540, 5.000000e-01
  %4542 = fmul fast float %3135, 0x3F2A36E2E0000000
  %4543 = fsub fast float %4541, %4542
  %4544 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1674, %dx.types.Handle %22, float %4543, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4545 = extractvalue %dx.types.ResRet.f32 %4544, 0
  %4546 = extractvalue %dx.types.ResRet.f32 %4544, 1
  %4547 = extractvalue %dx.types.ResRet.f32 %4544, 2
  %4548 = fsub fast float 1.000000e+00, %3079
  %4549 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %32, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4550 = extractvalue %dx.types.CBufRet.f32 %4549, 3
  %4551 = fmul fast float %1229, 2.000000e+00
  %4552 = fmul fast float %4551, %1430
  %4553 = fmul fast float %4552, %4548
  %4554 = fmul fast float %4553, %4545
  %4555 = fmul fast float %1230, 2.000000e+00
  %4556 = fmul fast float %4555, %1430
  %4557 = fmul fast float %4556, %4548
  %4558 = fmul fast float %4557, %4546
  %4559 = fmul fast float %1231, 2.000000e+00
  %4560 = fmul fast float %4559, %1430
  %4561 = fmul fast float %4560, %4548
  %4562 = fmul fast float %4561, %4547
  %4563 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %29, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4564 = extractvalue %dx.types.CBufRet.f32 %4563, 0
  %4565 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %31, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4566 = extractvalue %dx.types.CBufRet.f32 %4565, 1
  %4567 = fmul fast float %4566, %4564
  %4568 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %29, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4569 = extractvalue %dx.types.CBufRet.i32 %4568, 1
  %4570 = icmp eq i32 %4569, 0
  br i1 %4570, label %4575, label %4571

; <label>:4571                                    ; preds = %4503
  %4572 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %14, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4573 = extractvalue %dx.types.ResRet.i32 %4572, 0
  %4574 = bitcast i32 %4573 to float
  br label %4575

; <label>:4575                                    ; preds = %4571, %4503
  %4576 = phi float [ %4574, %4571 ], [ 1.000000e+00, %4503 ]
  %4577 = fmul fast float %4567, %4576
  %4578 = extractvalue %dx.types.CBufRet.f32 %4565, 0
  %4579 = fmul fast float %4577, %4578
  %4580 = fdiv fast float %4554, %4579
  %4581 = fdiv fast float %4558, %4579
  %4582 = fdiv fast float %4562, %4579
  %4583 = call float @dx.op.binary.f32(i32 35, float %4580, float 0.000000e+00)  ; FMax(a,b)
  %4584 = call float @dx.op.binary.f32(i32 35, float %4581, float 0.000000e+00)  ; FMax(a,b)
  %4585 = call float @dx.op.binary.f32(i32 35, float %4582, float 0.000000e+00)  ; FMax(a,b)
  %4586 = fadd fast float %4550, 1.000000e+00
  %4587 = fmul fast float %4583, %4586
  %4588 = fmul fast float %4584, %4586
  %4589 = fmul fast float %4585, %4586
  %4590 = fadd fast float %4587, %4497
  %4591 = fadd fast float %4588, %4498
  %4592 = fadd fast float %4589, %4499
  br label %4593

; <label>:4593                                    ; preds = %4575, %4489
  %4594 = phi float [ %4590, %4575 ], [ %4497, %4489 ]
  %4595 = phi float [ %4591, %4575 ], [ %4498, %4489 ]
  %4596 = phi float [ %4592, %4575 ], [ %4499, %4489 ]
  %4597 = call float @dx.op.dot3.f32(i32 55, float %4072, float %4073, float %4074, float %4300, float %4301, float %4302)  ; Dot3(ax,ay,az,bx,by,bz)
  %4598 = fadd fast float %4501, %4063
  %4599 = fcmp fast oeq float %4063, %4598
  %4600 = fadd fast float %4063, 0x3F1A36E2E0000000
  %4601 = select i1 %4599, float %4600, float %4598
  %4602 = fsub fast float %4601, %4063
  %4603 = fsub fast float %4597, %4063
  %4604 = fdiv fast float %4603, %4602
  %4605 = call float @dx.op.unary.f32(i32 7, float %4604)  ; Saturate(value)
  %4606 = fmul fast float %4605, 2.000000e+00
  %4607 = fsub fast float 3.000000e+00, %4606
  %4608 = fmul fast float %4605, %4605
  %4609 = fmul fast float %4608, %4607
  %4610 = fsub fast float 1.000000e+00, %4609
  %4611 = fmul fast float %4610, %4075
  %4612 = fadd fast float %1245, %560
  %4613 = fsub fast float %4612, %4335
  %4614 = fadd fast float %1246, %561
  %4615 = fsub fast float %4614, %4337
  %4616 = fadd fast float %1247, %562
  %4617 = fsub fast float %4616, %4339
  %4618 = call float @dx.op.dot3.f32(i32 55, float %4084, float %4085, float %4086, float %4613, float %4615, float %4617)  ; Dot3(ax,ay,az,bx,by,bz)
  %4619 = fadd fast float %4095, %4087
  %4620 = fcmp fast oeq float %4087, %4619
  %4621 = fadd fast float %4087, 0x3F1A36E2E0000000
  %4622 = select i1 %4620, float %4621, float %4619
  %4623 = fsub fast float %4622, %4087
  %4624 = fsub fast float %4618, %4087
  %4625 = fdiv fast float %4624, %4623
  %4626 = call float @dx.op.unary.f32(i32 7, float %4625)  ; Saturate(value)
  %4627 = fmul fast float %4626, 2.000000e+00
  %4628 = fsub fast float 3.000000e+00, %4627
  %4629 = fmul fast float %4626, %4626
  %4630 = fmul fast float %4629, %4628
  %4631 = fsub fast float 1.000000e+00, %4630
  %4632 = fmul fast float %4631, %4094
  %4633 = call float @dx.op.binary.f32(i32 35, float %4611, float %4632)  ; FMax(a,b)
  %4634 = fmul fast float %4594, 0x3F30624DE0000000
  %4635 = fmul fast float %4595, 0x3F30624DE0000000
  %4636 = fmul fast float %4596, 0x3F30624DE0000000
  %4637 = fcmp fast ogt float %4094, 0.000000e+00
  %4638 = select i1 %4637, float %4633, float %4611
  %4639 = fadd fast float %4634, %1287
  %4640 = fadd fast float %4635, %1288
  %4641 = fadd fast float %4636, %1289
  %4642 = fcmp fast ogt float %4062, 0.000000e+00
  %4643 = select i1 %4642, float %4638, float 0.000000e+00
  %4644 = fsub fast float -0.000000e+00, %237
  %4645 = fsub fast float -0.000000e+00, %238
  %4646 = fsub fast float -0.000000e+00, %239
  %4647 = call float @dx.op.dot3.f32(i32 55, float %4644, float %4645, float %4646, float %861, float %862, float %863)  ; Dot3(ax,ay,az,bx,by,bz)
  %4648 = call float @dx.op.unary.f32(i32 6, float %4647)  ; FAbs(value)
  %4649 = call float @dx.op.binary.f32(i32 35, float %4648, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4650 = fdiv fast float 1.000000e+00, %4649
  %4651 = fmul fast float %4650, %1357
  %4652 = fdiv fast float %4651, %1424
  %4653 = fptosi float %100 to i32
  %4654 = fptosi float %101 to i32
  %4655 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %16, i32 0, i32 %4653, i32 %4654, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4656 = extractvalue %dx.types.ResRet.f32 %4655, 0
  %4657 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4658 = extractvalue %dx.types.CBufRet.f32 %4657, 2
  %4659 = extractvalue %dx.types.CBufRet.f32 %4657, 0
  %4660 = extractvalue %dx.types.CBufRet.f32 %4657, 1
  %4661 = fmul fast float %4660, %4656
  %4662 = fsub fast float %4659, %4661
  %4663 = fdiv fast float %4658, %4662
  %4664 = fmul fast float %4660, %176
  %4665 = fsub fast float %4659, %4664
  %4666 = fdiv fast float %4658, %4665
  %4667 = fsub fast float %4663, %4666
  %4668 = fdiv fast float 1.000000e+00, %4652
  %4669 = fmul fast float %4667, %4668
  %4670 = call float @dx.op.unary.f32(i32 7, float %4669)  ; Saturate(value)
  %4671 = fsub fast float %3247, %861
  %4672 = fsub fast float %3248, %862
  %4673 = fsub fast float %3249, %863
  %4674 = fmul fast float %1421, 1.080000e+03
  %4675 = call float @dx.op.dot3.f32(i32 55, float %237, float %238, float %239, float %3247, float %3248, float %3249)  ; Dot3(ax,ay,az,bx,by,bz)
  %4676 = fmul fast float %4675, %4675
  %4677 = fcmp fast oge float %4676, 0.000000e+00
  %4678 = call float @dx.op.unary.f32(i32 24, float %4676)  ; Sqrt(value)
  %4679 = fsub fast float %4678, %4675
  %4680 = fmul fast float %4679, %3247
  %4681 = fmul fast float %4679, %3248
  %4682 = fmul fast float %4679, %3249
  %4683 = fsub fast float %4644, %4680
  %4684 = fsub fast float %4645, %4681
  %4685 = fsub fast float %4646, %4682
  %4686 = select i1 %4677, float %4683, float 0.000000e+00
  %4687 = select i1 %4677, float %4684, float 0.000000e+00
  %4688 = select i1 %4677, float %4685, float 0.000000e+00
  %4689 = fmul fast float %4671, 1.000000e+01
  %4690 = fmul fast float %4672, 1.000000e+01
  %4691 = fmul fast float %4673, 1.000000e+01
  %4692 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4693 = extractvalue %dx.types.CBufRet.f32 %4692, 3
  %4694 = fmul fast float %4693, 1.080000e+03
  %4695 = fmul fast float %4674, %4670
  %4696 = fcmp fast ogt float %1425, 0.000000e+00
  %4697 = select i1 %4696, float %4689, float %4686
  %4698 = select i1 %4696, float %4690, float %4687
  %4699 = select i1 %4696, float %4691, float %4688
  %4700 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4701 = extractvalue %dx.types.CBufRet.f32 %4700, 0
  %4702 = fmul fast float %4665, %4701
  %4703 = fdiv fast float %4658, %4702
  %4704 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4705 = extractvalue %dx.types.CBufRet.f32 %4704, 0
  %4706 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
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
  %4722 = fadd fast float %4720, %100
  %4723 = fsub fast float %101, %4721
  %4724 = fptosi float %4722 to i32
  %4725 = fptosi float %4723 to i32
  %4726 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %16, i32 0, i32 %4724, i32 %4725, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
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
  %4742 = select i1 %4741, float %100, float %4722
  %4743 = select i1 %4741, float %101, float %4723
  %4744 = fptosi float %4742 to i32
  %4745 = fptosi float %4743 to i32
  %4746 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %16, i32 0, i32 %4744, i32 %4745, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4747 = extractvalue %dx.types.ResRet.f32 %4746, 0
  %4748 = fmul fast float %4660, %4747
  %4749 = fsub fast float %4659, %4748
  %4750 = fdiv fast float %4658, %4749
  %4751 = fsub fast float %4750, %4666
  %4752 = fmul fast float %4751, %4668
  %4753 = call float @dx.op.unary.f32(i32 7, float %4752)  ; Saturate(value)
  %4754 = fmul fast float %4753, %4753
  %4755 = fmul fast float %4754, %4754
  %4756 = fcmp fast ogt float %1426, 0.000000e+00
  %4757 = fmul fast float %4732, %4742
  %4758 = fmul fast float %4693, %4743
  %4759 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %31, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4760 = extractvalue %dx.types.CBufRet.f32 %4759, 1
  br i1 %4756, label %4761, label %4769, !dx.controlflow.hints !93

; <label>:4761                                    ; preds = %4593
  %4762 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %8, %dx.types.Handle %21, float %4757, float %4758, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4763 = extractvalue %dx.types.ResRet.f32 %4762, 0
  %4764 = extractvalue %dx.types.ResRet.f32 %4762, 1
  %4765 = extractvalue %dx.types.ResRet.f32 %4762, 2
  %4766 = fmul fast float %4760, %4763
  %4767 = fmul fast float %4760, %4764
  %4768 = fmul fast float %4760, %4765
  br label %5564

; <label>:4769                                    ; preds = %4593
  %4770 = fdiv fast float %1422, %4718
  %4771 = fmul fast float %4770, %4753
  %4772 = fptoui float %4742 to i32
  %4773 = fptoui float %4743 to i32
  %4774 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %16, i32 0, i32 %4772, i32 %4773, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4775 = extractvalue %dx.types.ResRet.f32 %4774, 0
  %4776 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4777 = extractvalue %dx.types.CBufRet.f32 %4776, 0
  %4778 = extractvalue %dx.types.CBufRet.f32 %4776, 1
  %4779 = extractvalue %dx.types.CBufRet.f32 %4776, 2
  %4780 = extractvalue %dx.types.CBufRet.f32 %4776, 3
  %4781 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4782 = extractvalue %dx.types.CBufRet.f32 %4781, 0
  %4783 = extractvalue %dx.types.CBufRet.f32 %4781, 1
  %4784 = extractvalue %dx.types.CBufRet.f32 %4781, 2
  %4785 = extractvalue %dx.types.CBufRet.f32 %4781, 3
  %4786 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4787 = extractvalue %dx.types.CBufRet.f32 %4786, 0
  %4788 = extractvalue %dx.types.CBufRet.f32 %4786, 1
  %4789 = extractvalue %dx.types.CBufRet.f32 %4786, 2
  %4790 = extractvalue %dx.types.CBufRet.f32 %4786, 3
  %4791 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4792 = extractvalue %dx.types.CBufRet.f32 %4791, 0
  %4793 = extractvalue %dx.types.CBufRet.f32 %4791, 1
  %4794 = extractvalue %dx.types.CBufRet.f32 %4791, 2
  %4795 = extractvalue %dx.types.CBufRet.f32 %4791, 3
  %4796 = uitofp i32 %4772 to float
  %4797 = uitofp i32 %4773 to float
  %4798 = fmul fast float %4796, 2.000000e+00
  %4799 = fmul fast float %4798, %4732
  %4800 = fmul fast float %4797, 2.000000e+00
  %4801 = fmul fast float %4800, %4693
  %4802 = fadd fast float %4799, -1.000000e+00
  %4803 = fsub fast float 1.000000e+00, %4801
  %4804 = fmul fast float %4802, %4777
  %4805 = call float @dx.op.tertiary.f32(i32 46, float %4803, float %4782, float %4804)  ; FMad(a,b,c)
  %4806 = call float @dx.op.tertiary.f32(i32 46, float %4775, float %4787, float %4805)  ; FMad(a,b,c)
  %4807 = fadd fast float %4806, %4792
  %4808 = fmul fast float %4802, %4778
  %4809 = call float @dx.op.tertiary.f32(i32 46, float %4803, float %4783, float %4808)  ; FMad(a,b,c)
  %4810 = call float @dx.op.tertiary.f32(i32 46, float %4775, float %4788, float %4809)  ; FMad(a,b,c)
  %4811 = fadd fast float %4810, %4793
  %4812 = fmul fast float %4802, %4779
  %4813 = call float @dx.op.tertiary.f32(i32 46, float %4803, float %4784, float %4812)  ; FMad(a,b,c)
  %4814 = call float @dx.op.tertiary.f32(i32 46, float %4775, float %4789, float %4813)  ; FMad(a,b,c)
  %4815 = fadd fast float %4814, %4794
  %4816 = fmul fast float %4802, %4780
  %4817 = call float @dx.op.tertiary.f32(i32 46, float %4803, float %4785, float %4816)  ; FMad(a,b,c)
  %4818 = call float @dx.op.tertiary.f32(i32 46, float %4775, float %4790, float %4817)  ; FMad(a,b,c)
  %4819 = fadd fast float %4818, %4795
  %4820 = fdiv fast float %4807, %4819
  %4821 = fdiv fast float %4811, %4819
  %4822 = fdiv fast float %4815, %4819
  %4823 = fsub fast float %560, %4820
  %4824 = fsub fast float %561, %4821
  %4825 = fsub fast float %562, %4822
  %4826 = fmul fast float %4823, %4823
  %4827 = fmul fast float %4824, %4824
  %4828 = fadd fast float %4827, %4826
  %4829 = fmul fast float %4825, %4825
  %4830 = fadd fast float %4828, %4829
  %4831 = call float @dx.op.unary.f32(i32 24, float %4830)  ; Sqrt(value)
  %4832 = fsub fast float 1.000000e+00, %1423
  %4833 = fmul fast float %4771, %4832
  %4834 = fmul fast float %4771, %1424
  %4835 = fmul fast float %4834, %4831
  %4836 = call float @dx.op.binary.f32(i32 35, float %4835, float 0.000000e+00)  ; FMax(a,b)
  %4837 = call float @dx.op.binary.f32(i32 36, float %4836, float %4771)  ; FMin(a,b)
  %4838 = fsub fast float %4771, %4837
  %4839 = fmul fast float %4833, %4838
  %4840 = fadd fast float %4839, %4837
  %4841 = fmul fast float %4840, 4.000000e+00
  %4842 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %10, %dx.types.Handle %20, float %4757, float %4758, float undef, float undef, i32 0, i32 0, i32 undef, float %4841, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4843 = extractvalue %dx.types.ResRet.f32 %4842, 0
  %4844 = extractvalue %dx.types.ResRet.f32 %4842, 1
  %4845 = extractvalue %dx.types.ResRet.f32 %4842, 2
  %4846 = fmul fast float %4760, %4843
  %4847 = fmul fast float %4760, %4844
  %4848 = fmul fast float %4760, %4845
  %4849 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %26, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4850 = extractvalue %dx.types.CBufRet.i32 %4849, 3
  %4851 = and i32 %4850, 1
  %4852 = icmp eq i32 %4851, 0
  br i1 %4852, label %5331, label %4853

; <label>:4853                                    ; preds = %4769
  %4854 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4855 = extractvalue %dx.types.CBufRet.f32 %4854, 0
  %4856 = extractvalue %dx.types.CBufRet.f32 %4854, 1
  %4857 = extractvalue %dx.types.CBufRet.f32 %4854, 3
  %4858 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4859 = extractvalue %dx.types.CBufRet.f32 %4858, 0
  %4860 = extractvalue %dx.types.CBufRet.f32 %4858, 1
  %4861 = extractvalue %dx.types.CBufRet.f32 %4858, 3
  %4862 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4863 = extractvalue %dx.types.CBufRet.f32 %4862, 0
  %4864 = extractvalue %dx.types.CBufRet.f32 %4862, 1
  %4865 = extractvalue %dx.types.CBufRet.f32 %4862, 3
  %4866 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4867 = extractvalue %dx.types.CBufRet.f32 %4866, 0
  %4868 = extractvalue %dx.types.CBufRet.f32 %4866, 1
  %4869 = extractvalue %dx.types.CBufRet.f32 %4866, 3
  %4870 = fmul fast float %4855, %560
  %4871 = call float @dx.op.tertiary.f32(i32 46, float %561, float %4859, float %4870)  ; FMad(a,b,c)
  %4872 = call float @dx.op.tertiary.f32(i32 46, float %562, float %4863, float %4871)  ; FMad(a,b,c)
  %4873 = fadd fast float %4872, %4867
  %4874 = fmul fast float %4856, %560
  %4875 = call float @dx.op.tertiary.f32(i32 46, float %561, float %4860, float %4874)  ; FMad(a,b,c)
  %4876 = call float @dx.op.tertiary.f32(i32 46, float %562, float %4864, float %4875)  ; FMad(a,b,c)
  %4877 = fadd fast float %4876, %4868
  %4878 = fmul fast float %4857, %560
  %4879 = call float @dx.op.tertiary.f32(i32 46, float %561, float %4861, float %4878)  ; FMad(a,b,c)
  %4880 = call float @dx.op.tertiary.f32(i32 46, float %562, float %4865, float %4879)  ; FMad(a,b,c)
  %4881 = fadd fast float %4880, %4869
  %4882 = fdiv fast float %4873, %4881
  %4883 = fdiv fast float %4877, %4881
  %4884 = fmul fast float %4882, 5.000000e-01
  %4885 = fmul fast float %4883, 5.000000e-01
  %4886 = fadd fast float %4884, 5.000000e-01
  %4887 = fsub fast float 5.000000e-01, %4885
  %4888 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4889 = extractvalue %dx.types.CBufRet.f32 %4888, 3
  %4890 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4891 = extractvalue %dx.types.CBufRet.f32 %4890, 3
  %4892 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4893 = extractvalue %dx.types.CBufRet.f32 %4892, 3
  %4894 = fsub fast float %560, %4889
  %4895 = fsub fast float %561, %4891
  %4896 = fsub fast float %562, %4893
  %4897 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4898 = extractvalue %dx.types.CBufRet.f32 %4897, 0
  %4899 = extractvalue %dx.types.CBufRet.f32 %4897, 1
  %4900 = extractvalue %dx.types.CBufRet.f32 %4897, 2
  %4901 = fmul fast float %4894, %4894
  %4902 = fmul fast float %4895, %4895
  %4903 = fadd fast float %4902, %4901
  %4904 = fmul fast float %4896, %4896
  %4905 = fadd fast float %4903, %4904
  %4906 = call float @dx.op.unary.f32(i32 24, float %4905)  ; Sqrt(value)
  %4907 = fsub fast float %4906, %4899
  %4908 = call float @dx.op.binary.f32(i32 35, float %4907, float 0.000000e+00)  ; FMax(a,b)
  %4909 = call float @dx.op.unary.f32(i32 23, float %4908)  ; Log(value)
  %4910 = fmul fast float %4909, %4900
  %4911 = fadd fast float %4910, %4898
  %4912 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4913 = extractvalue %dx.types.CBufRet.f32 %4912, 0
  %4914 = extractvalue %dx.types.CBufRet.f32 %4912, 1
  %4915 = fadd fast float %4886, %4913
  %4916 = fadd fast float %4887, %4914
  %4917 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %9, %dx.types.Handle %21, float %4915, float %4916, float %4911, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4918 = extractvalue %dx.types.ResRet.f32 %4917, 0
  %4919 = extractvalue %dx.types.ResRet.f32 %4917, 1
  %4920 = extractvalue %dx.types.ResRet.f32 %4917, 2
  %4921 = extractvalue %dx.types.ResRet.f32 %4917, 3
  %4922 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %26, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4923 = extractvalue %dx.types.CBufRet.i32 %4922, 0
  %4924 = and i32 %4923, 1
  %4925 = icmp eq i32 %4924, 0
  br i1 %4925, label %5331, label %4926

; <label>:4926                                    ; preds = %4853
  %4927 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4928 = extractvalue %dx.types.CBufRet.f32 %4927, 3
  %4929 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4930 = extractvalue %dx.types.CBufRet.f32 %4929, 3
  %4931 = fsub fast float 1.000000e+00, %4930
  %4932 = fmul fast float %4931, %4928
  %4933 = fdiv fast float %4894, %4906
  %4934 = fdiv fast float %4895, %4906
  %4935 = fdiv fast float %4896, %4906
  %4936 = call float @dx.op.binary.f32(i32 36, float %4906, float %4932)  ; FMin(a,b)
  %4937 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4936)  ; FMax(a,b)
  %4938 = fmul fast float %4937, %4933
  %4939 = fmul fast float %4937, %4934
  %4940 = fmul fast float %4937, %4935
  %4941 = fadd fast float %4938, %4889
  %4942 = fadd fast float %4939, %4891
  %4943 = fadd fast float %4940, %4893
  %4944 = fmul fast float %4941, %4855
  %4945 = call float @dx.op.tertiary.f32(i32 46, float %4942, float %4859, float %4944)  ; FMad(a,b,c)
  %4946 = call float @dx.op.tertiary.f32(i32 46, float %4943, float %4863, float %4945)  ; FMad(a,b,c)
  %4947 = fadd fast float %4946, %4867
  %4948 = fmul fast float %4941, %4856
  %4949 = call float @dx.op.tertiary.f32(i32 46, float %4942, float %4860, float %4948)  ; FMad(a,b,c)
  %4950 = call float @dx.op.tertiary.f32(i32 46, float %4943, float %4864, float %4949)  ; FMad(a,b,c)
  %4951 = fadd fast float %4950, %4868
  %4952 = fmul fast float %4941, %4857
  %4953 = call float @dx.op.tertiary.f32(i32 46, float %4942, float %4861, float %4952)  ; FMad(a,b,c)
  %4954 = call float @dx.op.tertiary.f32(i32 46, float %4943, float %4865, float %4953)  ; FMad(a,b,c)
  %4955 = fadd fast float %4954, %4869
  %4956 = fdiv fast float %4947, %4955
  %4957 = fdiv fast float %4951, %4955
  %4958 = fmul fast float %4956, 5.000000e-01
  %4959 = fmul fast float %4957, 5.000000e-01
  %4960 = fadd fast float %4958, 5.000000e-01
  %4961 = fsub fast float 5.000000e-01, %4959
  %4962 = fmul fast float %4938, %4938
  %4963 = fmul fast float %4939, %4939
  %4964 = fadd fast float %4963, %4962
  %4965 = fmul fast float %4940, %4940
  %4966 = fadd fast float %4964, %4965
  %4967 = call float @dx.op.unary.f32(i32 24, float %4966)  ; Sqrt(value)
  %4968 = fsub fast float %4967, %4899
  %4969 = call float @dx.op.binary.f32(i32 35, float %4968, float 0.000000e+00)  ; FMax(a,b)
  %4970 = call float @dx.op.unary.f32(i32 23, float %4969)  ; Log(value)
  %4971 = fmul fast float %4970, %4900
  %4972 = fadd fast float %4971, %4898
  %4973 = fadd fast float %4960, %4913
  %4974 = fadd fast float %4961, %4914
  %4975 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %9, %dx.types.Handle %21, float %4973, float %4974, float %4972, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4976 = extractvalue %dx.types.ResRet.f32 %4975, 0
  %4977 = extractvalue %dx.types.ResRet.f32 %4975, 1
  %4978 = extractvalue %dx.types.ResRet.f32 %4975, 2
  %4979 = extractvalue %dx.types.ResRet.f32 %4975, 3
  %4980 = extractvalue %dx.types.CBufRet.f32 %4929, 2
  %4981 = call float @dx.op.binary.f32(i32 36, float %4906, float %4980)  ; FMin(a,b)
  %4982 = fsub fast float %4981, %4932
  %4983 = fcmp fast ogt float %4982, 0.000000e+00
  br i1 %4983, label %4984, label %5331

; <label>:4984                                    ; preds = %4926
  %4985 = extractvalue %dx.types.CBufRet.i32 %4922, 1
  %4986 = lshr i32 %4985, 16
  %4987 = and i32 %4986, 255
  %4988 = uitofp i32 %4987 to float
  %4989 = lshr i32 %4985, 8
  %4990 = and i32 %4989, 255
  %4991 = uitofp i32 %4990 to float
  %4992 = and i32 %4985, 255
  %4993 = uitofp i32 %4992 to float
  %4994 = fmul fast float %4993, 0x3F70101020000000
  %4995 = fmul fast float %4991, 0x3F70101020000000
  %4996 = fmul fast float %4988, 0x3F70101020000000
  %4997 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4998 = extractvalue %dx.types.CBufRet.f32 %4997, 3
  %4999 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %26, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5000 = extractvalue %dx.types.CBufRet.i32 %4999, 0
  %5001 = lshr i32 %5000, 16
  %5002 = and i32 %5001, 255
  %5003 = uitofp i32 %5002 to float
  %5004 = lshr i32 %5000, 8
  %5005 = and i32 %5004, 255
  %5006 = uitofp i32 %5005 to float
  %5007 = and i32 %5000, 255
  %5008 = uitofp i32 %5007 to float
  %5009 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5010 = extractvalue %dx.types.CBufRet.f32 %5009, 1
  %5011 = fmul fast float %5010, 0x3F70101020000000
  %5012 = fmul fast float %5011, %5008
  %5013 = fmul fast float %5011, %5006
  %5014 = fmul fast float %5011, %5003
  %5015 = extractvalue %dx.types.CBufRet.f32 %5009, 2
  %5016 = extractvalue %dx.types.CBufRet.f32 %5009, 3
  %5017 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %5018 = extractvalue %dx.types.CBufRet.f32 %5017, 2
  %5019 = call float @dx.op.binary.f32(i32 36, float %4982, float %5018)  ; FMin(a,b)
  %5020 = extractvalue %dx.types.CBufRet.f32 %5017, 3
  %5021 = call float @dx.op.binary.f32(i32 36, float %4982, float %5020)  ; FMin(a,b)
  %5022 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %5023 = extractvalue %dx.types.CBufRet.f32 %5022, 0
  %5024 = fmul fast float %5023, %5019
  %5025 = fmul fast float %5023, %5021
  %5026 = extractvalue %dx.types.CBufRet.f32 %5022, 1
  %5027 = fadd fast float %5024, %5026
  %5028 = fadd fast float %5025, %5026
  %5029 = fmul fast float %5027, %5027
  %5030 = fmul fast float %5029, %5027
  %5031 = fmul fast float %5028, %5028
  %5032 = fmul fast float %5031, %5028
  %5033 = fcmp fast une float %5015, 0.000000e+00
  %5034 = extractvalue %dx.types.CBufRet.f32 %5022, 2
  br i1 %5033, label %5035, label %5163

; <label>:5035                                    ; preds = %4984
  %5036 = fmul fast float %5015, %4934
  %5037 = fdiv fast float 1.000000e+00, %5036
  %5038 = fcmp fast ogt float %5034, 0.000000e+00
  br i1 %5038, label %5039, label %5051

; <label>:5039                                    ; preds = %5035
  %5040 = fmul fast float %5019, %4934
  %5041 = fsub fast float %4942, %5016
  %5042 = fadd fast float %5041, %5040
  %5043 = fmul fast float %5015, 0xBFF7154760000000
  %5044 = fmul fast float %5043, %5042
  %5045 = call float @dx.op.unary.f32(i32 21, float %5044)  ; Exp(value)
  %5046 = fmul fast float %5043, %5041
  %5047 = call float @dx.op.unary.f32(i32 21, float %5046)  ; Exp(value)
  %5048 = fsub fast float %5045, %5047
  %5049 = fmul fast float %5034, %5037
  %5050 = fmul fast float %5049, %5048
  br label %5051

; <label>:5051                                    ; preds = %5039, %5035
  %5052 = phi float [ %5050, %5039 ], [ 0.000000e+00, %5035 ]
  %5053 = call float @dx.op.unary.f32(i32 6, float %5036)  ; FAbs(value)
  %5054 = fcmp fast olt float %5053, 0x3F489374C0000000
  %5055 = fsub fast float %4942, %5016
  %5056 = fmul fast float %5015, 0xBFF7154760000000
  %5057 = fmul fast float %5019, %4934
  %5058 = fadd fast float %5055, %5057
  %5059 = fmul fast float %5056, %5058
  %5060 = call float @dx.op.unary.f32(i32 21, float %5059)  ; Exp(value)
  br i1 %5054, label %5061, label %5111

; <label>:5061                                    ; preds = %5051
  %5062 = fsub fast float %5021, %5019
  %5063 = fmul fast float %5062, %5036
  %5064 = fmul fast float %5063, %5063
  %5065 = fmul fast float %5064, 5.000000e-01
  %5066 = fsub fast float 1.000000e+00, %5063
  %5067 = fadd fast float %5065, %5066
  %5068 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %5069 = extractvalue %dx.types.CBufRet.f32 %5068, 0
  %5070 = extractvalue %dx.types.CBufRet.f32 %5068, 1
  %5071 = extractvalue %dx.types.CBufRet.f32 %5068, 2
  %5072 = fmul fast float %5036, %5036
  %5073 = fmul fast float %5070, %5036
  %5074 = fmul fast float %5072, %5071
  %5075 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %5076 = extractvalue %dx.types.CBufRet.f32 %5075, 0
  %5077 = extractvalue %dx.types.CBufRet.f32 %5075, 1
  %5078 = extractvalue %dx.types.CBufRet.f32 %5075, 2
  %5079 = extractvalue %dx.types.CBufRet.f32 %5075, 3
  %5080 = fmul fast float %5032, %5028
  %5081 = call float @dx.op.dot4.f32(i32 56, float %5080, float %5032, float %5031, float %5028, float %5076, float %5077, float %5078, float %5079)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5082 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %5083 = extractvalue %dx.types.CBufRet.f32 %5082, 0
  %5084 = extractvalue %dx.types.CBufRet.f32 %5082, 1
  %5085 = extractvalue %dx.types.CBufRet.f32 %5082, 2
  %5086 = extractvalue %dx.types.CBufRet.f32 %5082, 3
  %5087 = fmul fast float %5032, %5031
  %5088 = fmul fast float %5031, %5031
  %5089 = call float @dx.op.dot4.f32(i32 56, float %5087, float %5088, float %5032, float %5031, float %5083, float %5084, float %5085, float %5086)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5090 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %5091 = extractvalue %dx.types.CBufRet.f32 %5090, 0
  %5092 = extractvalue %dx.types.CBufRet.f32 %5090, 1
  %5093 = extractvalue %dx.types.CBufRet.f32 %5090, 2
  %5094 = extractvalue %dx.types.CBufRet.f32 %5090, 3
  %5095 = fmul fast float %5032, %5032
  %5096 = call float @dx.op.dot4.f32(i32 56, float %5095, float %5087, float %5080, float %5032, float %5091, float %5092, float %5093, float %5094)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5097 = fmul fast float %5069, %5067
  %5098 = fmul fast float %5073, %5066
  %5099 = call float @dx.op.dot3.f32(i32 55, float %5097, float %5098, float %5074, float %5081, float %5089, float %5096)  ; Dot3(ax,ay,az,bx,by,bz)
  %5100 = fmul fast float %5030, %5027
  %5101 = call float @dx.op.dot4.f32(i32 56, float %5100, float %5030, float %5029, float %5027, float %5076, float %5077, float %5078, float %5079)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5102 = fmul fast float %5030, %5029
  %5103 = fmul fast float %5029, %5029
  %5104 = call float @dx.op.dot4.f32(i32 56, float %5102, float %5103, float %5030, float %5029, float %5083, float %5084, float %5085, float %5086)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5105 = fmul fast float %5030, %5030
  %5106 = call float @dx.op.dot4.f32(i32 56, float %5105, float %5102, float %5100, float %5030, float %5091, float %5092, float %5093, float %5094)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5107 = call float @dx.op.dot3.f32(i32 55, float %5069, float %5073, float %5074, float %5101, float %5104, float %5106)  ; Dot3(ax,ay,az,bx,by,bz)
  %5108 = fsub fast float %5099, %5107
  %5109 = fmul fast float %5060, %5108
  %5110 = fsub fast float -0.000000e+00, %5109
  br label %5142

; <label>:5111                                    ; preds = %5051
  %5112 = fmul fast float %5037, %5037
  %5113 = fmul fast float %5112, %5037
  %5114 = fmul fast float %5113, %5037
  %5115 = fmul fast float %5021, %4934
  %5116 = fadd fast float %5055, %5115
  %5117 = fmul fast float %5056, %5116
  %5118 = call float @dx.op.unary.f32(i32 21, float %5117)  ; Exp(value)
  %5119 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5120 = extractvalue %dx.types.CBufRet.f32 %5119, 0
  %5121 = extractvalue %dx.types.CBufRet.f32 %5119, 1
  %5122 = extractvalue %dx.types.CBufRet.f32 %5119, 2
  %5123 = extractvalue %dx.types.CBufRet.f32 %5119, 3
  %5124 = call float @dx.op.dot4.f32(i32 56, float %5032, float %5031, float %5028, float 1.000000e+00, float %5120, float %5121, float %5122, float %5123)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5125 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5126 = extractvalue %dx.types.CBufRet.f32 %5125, 0
  %5127 = extractvalue %dx.types.CBufRet.f32 %5125, 1
  %5128 = extractvalue %dx.types.CBufRet.f32 %5125, 2
  %5129 = call float @dx.op.dot3.f32(i32 55, float %5031, float %5028, float 1.000000e+00, float %5126, float %5127, float %5128)  ; Dot3(ax,ay,az,bx,by,bz)
  %5130 = extractvalue %dx.types.CBufRet.f32 %5017, 0
  %5131 = extractvalue %dx.types.CBufRet.f32 %5017, 1
  %5132 = call float @dx.op.dot2.f32(i32 54, float %5028, float 1.000000e+00, float %5130, float %5131)  ; Dot2(ax,ay,bx,by)
  %5133 = extractvalue %dx.types.CBufRet.f32 %5125, 3
  %5134 = call float @dx.op.dot4.f32(i32 56, float %5037, float %5112, float %5113, float %5114, float %5124, float %5129, float %5132, float %5133)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5135 = fmul fast float %5134, %5118
  %5136 = call float @dx.op.dot4.f32(i32 56, float %5030, float %5029, float %5027, float 1.000000e+00, float %5120, float %5121, float %5122, float %5123)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5137 = call float @dx.op.dot3.f32(i32 55, float %5029, float %5027, float 1.000000e+00, float %5126, float %5127, float %5128)  ; Dot3(ax,ay,az,bx,by,bz)
  %5138 = call float @dx.op.dot2.f32(i32 54, float %5027, float 1.000000e+00, float %5130, float %5131)  ; Dot2(ax,ay,bx,by)
  %5139 = call float @dx.op.dot4.f32(i32 56, float %5037, float %5112, float %5113, float %5114, float %5136, float %5137, float %5138, float %5133)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5140 = fmul fast float %5139, %5060
  %5141 = fsub fast float %5135, %5140
  br label %5142

; <label>:5142                                    ; preds = %5111, %5061
  %5143 = phi float [ %5110, %5061 ], [ %5141, %5111 ]
  %5144 = fadd fast float %5143, %5052
  %5145 = extractvalue %dx.types.CBufRet.f32 %5022, 3
  %5146 = fcmp fast ogt float %5145, 0.000000e+00
  br i1 %5146, label %5147, label %5180

; <label>:5147                                    ; preds = %5142
  %5148 = fmul fast float %4982, %4934
  %5149 = fadd fast float %5148, %4942
  %5150 = fsub fast float %5149, %5016
  %5151 = fmul fast float %5015, 0xBFF7154760000000
  %5152 = fmul fast float %5151, %5150
  %5153 = call float @dx.op.unary.f32(i32 21, float %5152)  ; Exp(value)
  %5154 = fmul fast float %5021, %4934
  %5155 = fsub fast float %4942, %5016
  %5156 = fadd fast float %5155, %5154
  %5157 = fmul fast float %5151, %5156
  %5158 = call float @dx.op.unary.f32(i32 21, float %5157)  ; Exp(value)
  %5159 = fsub fast float %5153, %5158
  %5160 = fmul fast float %5145, %5037
  %5161 = fmul fast float %5160, %5159
  %5162 = fadd fast float %5161, %5144
  br label %5180

; <label>:5163                                    ; preds = %4984
  %5164 = fmul fast float %5034, %5019
  %5165 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5166 = extractvalue %dx.types.CBufRet.f32 %5165, 0
  %5167 = extractvalue %dx.types.CBufRet.f32 %5165, 1
  %5168 = extractvalue %dx.types.CBufRet.f32 %5165, 2
  %5169 = extractvalue %dx.types.CBufRet.f32 %5165, 3
  %5170 = call float @dx.op.dot4.f32(i32 56, float %5166, float %5167, float %5168, float %5169, float %5032, float %5031, float %5028, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5171 = fmul fast float %5170, %5028
  %5172 = call float @dx.op.dot4.f32(i32 56, float %5166, float %5167, float %5168, float %5169, float %5030, float %5029, float %5027, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5173 = fmul fast float %5172, %5027
  %5174 = fadd fast float %5164, %5171
  %5175 = fsub fast float %5173, %5174
  %5176 = extractvalue %dx.types.CBufRet.f32 %5022, 3
  %5177 = fsub fast float %4982, %5021
  %5178 = fmul fast float %5176, %5177
  %5179 = fsub fast float %5175, %5178
  br label %5180

; <label>:5180                                    ; preds = %5163, %5147, %5142
  %5181 = phi float [ %5162, %5147 ], [ %5144, %5142 ], [ %5179, %5163 ]
  %5182 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5181)  ; IsFinite(value)
  br i1 %5182, label %5183, label %5186

; <label>:5183                                    ; preds = %5180
  %5184 = fmul fast float %5181, 0x3FF7154760000000
  %5185 = call float @dx.op.unary.f32(i32 21, float %5184)  ; Exp(value)
  br label %5186

; <label>:5186                                    ; preds = %5183, %5180
  %5187 = phi float [ %5185, %5183 ], [ 0.000000e+00, %5180 ]
  %5188 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %27, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5189 = extractvalue %dx.types.CBufRet.i32 %5188, 3
  %5190 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %33, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5191 = extractvalue %dx.types.CBufRet.i32 %5190, 2
  %5192 = and i32 %5189, 255
  %5193 = and i32 %5192, %5191
  %5194 = icmp eq i32 %5193, 0
  br i1 %5194, label %5300, label %5195

; <label>:5195                                    ; preds = %5186
  %5196 = fsub fast float -0.000000e+00, %4933
  %5197 = fsub fast float -0.000000e+00, %4934
  %5198 = fsub fast float -0.000000e+00, %4935
  %5199 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %27, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5200 = extractvalue %dx.types.CBufRet.f32 %5199, 0
  %5201 = extractvalue %dx.types.CBufRet.f32 %5199, 1
  %5202 = extractvalue %dx.types.CBufRet.f32 %5199, 2
  %5203 = call float @dx.op.dot3.f32(i32 55, float %5200, float %5201, float %5202, float %5196, float %5197, float %5198)  ; Dot3(ax,ay,az,bx,by,bz)
  %5204 = fmul fast float %4998, %4998
  %5205 = fadd fast float %5204, 1.000000e+00
  %5206 = fmul fast float %4998, 2.000000e+00
  %5207 = fmul fast float %5206, %5203
  %5208 = fadd fast float %5205, %5207
  %5209 = fsub fast float 1.000000e+00, %5204
  %5210 = fmul fast float %5209, 0x3FB45F3060000000
  %5211 = call float @dx.op.unary.f32(i32 24, float %5208)  ; Sqrt(value)
  %5212 = fmul fast float %5208, %5211
  %5213 = call float @dx.op.binary.f32(i32 35, float %5212, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5214 = fdiv fast float %5210, %5213
  %5215 = fmul fast float %4994, %5214
  %5216 = fmul fast float %4995, %5214
  %5217 = fmul fast float %4996, %5214
  %5218 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %27, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5219 = extractvalue %dx.types.CBufRet.f32 %5218, 0
  %5220 = extractvalue %dx.types.CBufRet.f32 %5218, 1
  %5221 = extractvalue %dx.types.CBufRet.f32 %5218, 2
  %5222 = fmul fast float %5215, %5219
  %5223 = fmul fast float %5216, %5220
  %5224 = fmul fast float %5217, %5221
  %5225 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %27, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5226 = extractvalue %dx.types.CBufRet.i32 %5225, 3
  %5227 = icmp eq i32 %5226, 0
  br i1 %5227, label %5293, label %5228

; <label>:5228                                    ; preds = %5195
  %5229 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5230 = extractvalue %dx.types.CBufRet.f32 %5229, 3
  %5231 = fadd fast float %5230, %4942
  %5232 = fmul fast float %4941, 0x3F50624DE0000000
  %5233 = fmul fast float %4943, 0x3F50624DE0000000
  %5234 = fmul fast float %5231, 0x3F50624DE0000000
  %5235 = fmul fast float %5232, %5232
  %5236 = fmul fast float %5233, %5233
  %5237 = fadd fast float %5235, %5236
  %5238 = fmul fast float %5234, %5234
  %5239 = fadd fast float %5237, %5238
  %5240 = call float @dx.op.unary.f32(i32 24, float %5239)  ; Sqrt(value)
  %5241 = fdiv fast float %5232, %5240
  %5242 = fdiv fast float %5233, %5240
  %5243 = fdiv fast float %5234, %5240
  %5244 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5245 = extractvalue %dx.types.CBufRet.f32 %5244, 0
  %5246 = extractvalue %dx.types.CBufRet.f32 %5244, 1
  %5247 = extractvalue %dx.types.CBufRet.f32 %5244, 2
  %5248 = call float @dx.op.dot3.f32(i32 55, float %5245, float %5247, float %5246, float %5241, float %5242, float %5243)  ; Dot3(ax,ay,az,bx,by,bz)
  %5249 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5250 = extractvalue %dx.types.CBufRet.f32 %5249, 3
  %5251 = fmul fast float %5250, 0x3F50624DE0000000
  %5252 = fmul fast float %5230, 0x3F50624DE0000000
  %5253 = fmul fast float %5251, %5251
  %5254 = fmul fast float %5252, %5252
  %5255 = fsub fast float %5253, %5254
  %5256 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5255)  ; FMax(a,b)
  %5257 = call float @dx.op.unary.f32(i32 24, float %5256)  ; Sqrt(value)
  %5258 = fmul fast float %5240, %5240
  %5259 = fsub fast float %5258, %5254
  %5260 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5259)  ; FMax(a,b)
  %5261 = call float @dx.op.unary.f32(i32 24, float %5260)  ; Sqrt(value)
  %5262 = fmul fast float %5248, %5248
  %5263 = fadd fast float %5262, -1.000000e+00
  %5264 = fmul fast float %5258, %5263
  %5265 = fadd fast float %5253, %5264
  %5266 = fmul fast float %5248, %5240
  %5267 = call float @dx.op.unary.f32(i32 24, float %5265)  ; Sqrt(value)
  %5268 = fsub fast float %5267, %5266
  %5269 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5268)  ; FMax(a,b)
  %5270 = fsub fast float %5251, %5240
  %5271 = fsub fast float %5269, %5270
  %5272 = fsub fast float %5257, %5270
  %5273 = fadd fast float %5272, %5261
  %5274 = fdiv fast float %5271, %5273
  %5275 = fcmp fast ogt float %5274, 1.000000e+00
  br i1 %5275, label %5293, label %5276

; <label>:5276                                    ; preds = %5228
  %5277 = fdiv fast float %5261, %5257
  %5278 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %11, %dx.types.Handle %21, float %5274, float %5277, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5279 = extractvalue %dx.types.ResRet.f32 %5278, 0
  %5280 = extractvalue %dx.types.ResRet.f32 %5278, 1
  %5281 = extractvalue %dx.types.ResRet.f32 %5278, 2
  %5282 = extractvalue %dx.types.CBufRet.f32 %5249, 1
  %5283 = fmul fast float %5282, %5279
  %5284 = fmul fast float %5282, %5280
  %5285 = fmul fast float %5282, %5281
  %5286 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5287 = extractvalue %dx.types.CBufRet.f32 %5286, 0
  %5288 = extractvalue %dx.types.CBufRet.f32 %5286, 1
  %5289 = extractvalue %dx.types.CBufRet.f32 %5286, 2
  %5290 = fadd fast float %5283, %5287
  %5291 = fadd fast float %5284, %5288
  %5292 = fadd fast float %5285, %5289
  br label %5293

; <label>:5293                                    ; preds = %5276, %5228, %5195
  %5294 = phi float [ %5290, %5276 ], [ 1.000000e+00, %5195 ], [ 0.000000e+00, %5228 ]
  %5295 = phi float [ %5291, %5276 ], [ 1.000000e+00, %5195 ], [ 0.000000e+00, %5228 ]
  %5296 = phi float [ %5292, %5276 ], [ 1.000000e+00, %5195 ], [ 0.000000e+00, %5228 ]
  %5297 = fmul fast float %5222, %5294
  %5298 = fmul fast float %5223, %5295
  %5299 = fmul fast float %5224, %5296
  br label %5300

; <label>:5300                                    ; preds = %5293, %5186
  %5301 = phi float [ %5297, %5293 ], [ 0.000000e+00, %5186 ]
  %5302 = phi float [ %5298, %5293 ], [ 0.000000e+00, %5186 ]
  %5303 = phi float [ %5299, %5293 ], [ 0.000000e+00, %5186 ]
  %5304 = fadd fast float %5301, %5012
  %5305 = fadd fast float %5302, %5013
  %5306 = fadd fast float %5303, %5014
  %5307 = fsub fast float 1.000000e+00, %5187
  %5308 = fmul fast float %5307, %4979
  %5309 = fmul fast float %5308, %5304
  %5310 = fmul fast float %5308, %5305
  %5311 = fmul fast float %5308, %5306
  %5312 = fmul fast float %5187, %4979
  %5313 = fmul fast float %4930, %4928
  %5314 = fdiv fast float %4982, %5313
  %5315 = call float @dx.op.unary.f32(i32 7, float %5314)  ; Saturate(value)
  %5316 = fsub fast float %4976, %4918
  %5317 = fadd fast float %5316, %5309
  %5318 = fsub fast float %4977, %4919
  %5319 = fadd fast float %5318, %5310
  %5320 = fsub fast float %4978, %4920
  %5321 = fadd fast float %5320, %5311
  %5322 = fsub fast float %5312, %4921
  %5323 = fmul fast float %5315, %5317
  %5324 = fmul fast float %5315, %5319
  %5325 = fmul fast float %5315, %5321
  %5326 = fmul fast float %5315, %5322
  %5327 = fadd fast float %5323, %4918
  %5328 = fadd fast float %5324, %4919
  %5329 = fadd fast float %5325, %4920
  %5330 = fadd fast float %5326, %4921
  br label %5331

; <label>:5331                                    ; preds = %5300, %4926, %4853, %4769
  %5332 = phi float [ 1.000000e+00, %4769 ], [ %4921, %4853 ], [ %5330, %5300 ], [ %4979, %4926 ]
  %5333 = phi float [ 0.000000e+00, %4769 ], [ %4918, %4853 ], [ %5327, %5300 ], [ %4976, %4926 ]
  %5334 = phi float [ 0.000000e+00, %4769 ], [ %4919, %4853 ], [ %5328, %5300 ], [ %4977, %4926 ]
  %5335 = phi float [ 0.000000e+00, %4769 ], [ %4920, %4853 ], [ %5329, %5300 ], [ %4978, %4926 ]
  %5336 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %25, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5337 = extractvalue %dx.types.CBufRet.f32 %5336, 1
  %5338 = extractvalue %dx.types.CBufRet.f32 %5336, 0
  %5339 = fcmp fast ogt float %5337, 0.000000e+00
  br i1 %5339, label %5340, label %5391

; <label>:5340                                    ; preds = %5331
  %5341 = extractvalue %dx.types.CBufRet.f32 %5336, 3
  %5342 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5343 = extractvalue %dx.types.CBufRet.f32 %5342, 3
  %5344 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5345 = extractvalue %dx.types.CBufRet.f32 %5344, 3
  %5346 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5347 = extractvalue %dx.types.CBufRet.f32 %5346, 3
  %5348 = fsub fast float %560, %5343
  %5349 = fsub fast float %561, %5345
  %5350 = fsub fast float %562, %5347
  %5351 = call float @dx.op.dot3.f32(i32 55, float %5348, float %5349, float %5350, float %5348, float %5349, float %5350)  ; Dot3(ax,ay,az,bx,by,bz)
  %5352 = call float @dx.op.unary.f32(i32 25, float %5351)  ; Rsqrt(value)
  %5353 = fmul fast float %5352, %5349
  %5354 = call float @dx.op.unary.f32(i32 6, float %5353)  ; FAbs(value)
  %5355 = fcmp fast olt float %5354, 0x3F1A36E2E0000000
  %5356 = select i1 %5355, float 0x3F1A36E2E0000000, float %5353
  %5357 = fmul fast float %5352, %5351
  %5358 = extractvalue %dx.types.CBufRet.f32 %5336, 2
  %5359 = fsub fast float %5357, %5358
  %5360 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5359)  ; FMax(a,b)
  %5361 = fsub fast float %561, %5341
  %5362 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5361)  ; FMax(a,b)
  %5363 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %25, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5364 = extractvalue %dx.types.CBufRet.f32 %5363, 3
  %5365 = fmul fast float %5360, %5356
  %5366 = fmul fast float %5365, %5364
  %5367 = fsub fast float -0.000000e+00, %5366
  %5368 = call float @dx.op.unary.f32(i32 6, float %5367)  ; FAbs(value)
  %5369 = fcmp fast ogt float %5368, 0x3EE4F8B580000000
  br i1 %5369, label %5370, label %5375

; <label>:5370                                    ; preds = %5340
  %5371 = fmul fast float %5366, 0xBFF7154760000000
  %5372 = call float @dx.op.unary.f32(i32 21, float %5371)  ; Exp(value)
  %5373 = fsub fast float 1.000000e+00, %5372
  %5374 = fdiv fast float %5373, %5356
  br label %5377

; <label>:5375                                    ; preds = %5340
  %5376 = fmul fast float %5364, %5360
  br label %5377

; <label>:5377                                    ; preds = %5375, %5370
  %5378 = phi float [ %5374, %5370 ], [ %5376, %5375 ]
  %5379 = fmul fast float %5338, 0xBFF7154760000000
  %5380 = fmul fast float %5379, %5362
  %5381 = call float @dx.op.unary.f32(i32 21, float %5380)  ; Exp(value)
  %5382 = fmul fast float %5381, %5378
  %5383 = call float @dx.op.binary.f32(i32 36, float %5337, float %5382)  ; FMin(a,b)
  %5384 = extractvalue %dx.types.CBufRet.f32 %5363, 0
  %5385 = extractvalue %dx.types.CBufRet.f32 %5363, 1
  %5386 = extractvalue %dx.types.CBufRet.f32 %5363, 2
  %5387 = fmul fast float %5384, %5383
  %5388 = fmul fast float %5385, %5383
  %5389 = fmul fast float %5386, %5383
  %5390 = fsub fast float 1.000000e+00, %5383
  br label %5391

; <label>:5391                                    ; preds = %5377, %5331
  %5392 = phi float [ %5387, %5377 ], [ 0.000000e+00, %5331 ]
  %5393 = phi float [ %5388, %5377 ], [ 0.000000e+00, %5331 ]
  %5394 = phi float [ %5389, %5377 ], [ 0.000000e+00, %5331 ]
  %5395 = phi float [ %5390, %5377 ], [ 1.000000e+00, %5331 ]
  %5396 = fadd fast float %5392, %5333
  %5397 = fadd fast float %5393, %5334
  %5398 = fadd fast float %5394, %5335
  %5399 = fmul fast float %5395, %5332
  %5400 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %26, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5401 = extractvalue %dx.types.CBufRet.i32 %5400, 3
  %5402 = and i32 %5401, 2
  %5403 = icmp eq i32 %5402, 0
  br i1 %5403, label %5538, label %5404

; <label>:5404                                    ; preds = %5391
  %5405 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5406 = extractvalue %dx.types.CBufRet.f32 %5405, 3
  %5407 = fmul fast float %560, 0x3F50624DE0000000
  %5408 = fmul fast float %562, 0x3F50624DE0000000
  %5409 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5410 = extractvalue %dx.types.CBufRet.f32 %5409, 3
  %5411 = fadd fast float %5410, %561
  %5412 = fmul fast float %5411, 0x3F50624DE0000000
  %5413 = fmul fast float %5407, %5407
  %5414 = fmul fast float %5412, %5412
  %5415 = fmul fast float %5408, %5408
  %5416 = fadd fast float %5415, %5413
  %5417 = fadd fast float %5416, %5414
  %5418 = call float @dx.op.unary.f32(i32 24, float %5417)  ; Sqrt(value)
  %5419 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5420 = extractvalue %dx.types.CBufRet.f32 %5419, 3
  %5421 = fmul fast float %5420, 0x3F50624DE0000000
  %5422 = fcmp ult float %5418, %5421
  %5423 = fcmp fast une float %176, 0.000000e+00
  %5424 = and i1 %5423, %5422
  br i1 %5424, label %5425, label %5526

; <label>:5425                                    ; preds = %5404
  %5426 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5427 = extractvalue %dx.types.CBufRet.f32 %5426, 0
  %5428 = extractvalue %dx.types.CBufRet.f32 %5426, 1
  %5429 = extractvalue %dx.types.CBufRet.f32 %5426, 2
  %5430 = fsub fast float %560, %5427
  %5431 = fsub fast float %561, %5428
  %5432 = fsub fast float %562, %5429
  %5433 = fmul fast float %5430, %5430
  %5434 = fmul fast float %5431, %5431
  %5435 = fadd fast float %5433, %5434
  %5436 = fmul fast float %5432, %5432
  %5437 = fadd fast float %5435, %5436
  %5438 = call float @dx.op.unary.f32(i32 24, float %5437)  ; Sqrt(value)
  %5439 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5440 = extractvalue %dx.types.CBufRet.f32 %5439, 0
  %5441 = extractvalue %dx.types.CBufRet.f32 %5439, 1
  %5442 = extractvalue %dx.types.CBufRet.f32 %5439, 3
  %5443 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5444 = extractvalue %dx.types.CBufRet.f32 %5443, 0
  %5445 = extractvalue %dx.types.CBufRet.f32 %5443, 1
  %5446 = extractvalue %dx.types.CBufRet.f32 %5443, 3
  %5447 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5448 = extractvalue %dx.types.CBufRet.f32 %5447, 0
  %5449 = extractvalue %dx.types.CBufRet.f32 %5447, 1
  %5450 = extractvalue %dx.types.CBufRet.f32 %5447, 3
  %5451 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5452 = extractvalue %dx.types.CBufRet.f32 %5451, 0
  %5453 = extractvalue %dx.types.CBufRet.f32 %5451, 1
  %5454 = extractvalue %dx.types.CBufRet.f32 %5451, 3
  %5455 = fmul fast float %5440, %560
  %5456 = call float @dx.op.tertiary.f32(i32 46, float %561, float %5444, float %5455)  ; FMad(a,b,c)
  %5457 = call float @dx.op.tertiary.f32(i32 46, float %562, float %5448, float %5456)  ; FMad(a,b,c)
  %5458 = fadd fast float %5457, %5452
  %5459 = fmul fast float %5441, %560
  %5460 = call float @dx.op.tertiary.f32(i32 46, float %561, float %5445, float %5459)  ; FMad(a,b,c)
  %5461 = call float @dx.op.tertiary.f32(i32 46, float %562, float %5449, float %5460)  ; FMad(a,b,c)
  %5462 = fadd fast float %5461, %5453
  %5463 = fmul fast float %5442, %560
  %5464 = call float @dx.op.tertiary.f32(i32 46, float %561, float %5446, float %5463)  ; FMad(a,b,c)
  %5465 = call float @dx.op.tertiary.f32(i32 46, float %562, float %5450, float %5464)  ; FMad(a,b,c)
  %5466 = fadd fast float %5465, %5454
  %5467 = fdiv fast float %5458, %5466
  %5468 = fdiv fast float %5462, %5466
  %5469 = fmul fast float %5467, 5.000000e-01
  %5470 = fmul fast float %5468, 5.000000e-01
  %5471 = fadd fast float %5469, 5.000000e-01
  %5472 = fsub fast float 5.000000e-01, %5470
  %5473 = fmul fast float %5438, 0x3F50624DE0000000
  %5474 = extractvalue %dx.types.CBufRet.f32 %5419, 0
  %5475 = fsub fast float %5473, %5474
  %5476 = fcmp fast ugt float %5475, 0.000000e+00
  br i1 %5476, label %5477, label %5526

; <label>:5477                                    ; preds = %5425
  %5478 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5479 = extractvalue %dx.types.CBufRet.f32 %5478, 3
  %5480 = fmul fast float %5479, %5475
  %5481 = call float @dx.op.unary.f32(i32 7, float %5480)  ; Saturate(value)
  %5482 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5483 = extractvalue %dx.types.CBufRet.f32 %5482, 3
  %5484 = fcmp fast olt float %5438, %5483
  br i1 %5484, label %5485, label %5488

; <label>:5485                                    ; preds = %5477
  %5486 = fdiv fast float %5438, %5483
  %5487 = fmul fast float %5486, 2.400000e+01
  br label %5495

; <label>:5488                                    ; preds = %5477
  %5489 = fsub fast float %5438, %5483
  %5490 = fsub fast float %5420, %5410
  %5491 = fsub fast float %5490, %5483
  %5492 = fdiv fast float %5489, %5491
  %5493 = fmul fast float %5492, 8.000000e+00
  %5494 = fadd fast float %5493, 2.400000e+01
  br label %5495

; <label>:5495                                    ; preds = %5488, %5485
  %5496 = phi float [ %5487, %5485 ], [ %5494, %5488 ]
  %5497 = fcmp fast olt float %5496, 5.000000e-01
  br i1 %5497, label %5498, label %5501

; <label>:5498                                    ; preds = %5495
  %5499 = fmul fast float %5496, 2.000000e+00
  %5500 = call float @dx.op.unary.f32(i32 7, float %5499)  ; Saturate(value)
  br label %5501

; <label>:5501                                    ; preds = %5498, %5495
  %5502 = phi float [ 5.000000e-01, %5498 ], [ %5496, %5495 ]
  %5503 = phi float [ %5500, %5498 ], [ 1.000000e+00, %5495 ]
  %5504 = fmul fast float %5502, 3.125000e-02
  %5505 = call float @dx.op.unary.f32(i32 24, float %5504)  ; Sqrt(value)
  %5506 = fmul fast float %5503, %5481
  %5507 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %12, %dx.types.Handle %21, float %5471, float %5472, float %5505, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5508 = extractvalue %dx.types.ResRet.f32 %5507, 0
  %5509 = extractvalue %dx.types.ResRet.f32 %5507, 1
  %5510 = extractvalue %dx.types.ResRet.f32 %5507, 2
  %5511 = extractvalue %dx.types.ResRet.f32 %5507, 3
  %5512 = fmul fast float %5511, %5506
  %5513 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %26, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5514 = extractvalue %dx.types.CBufRet.f32 %5513, 0
  %5515 = extractvalue %dx.types.CBufRet.f32 %5513, 1
  %5516 = extractvalue %dx.types.CBufRet.f32 %5513, 2
  %5517 = fmul fast float %5506, %5406
  %5518 = fmul fast float %5517, %5508
  %5519 = fmul fast float %5518, %5514
  %5520 = fmul fast float %5517, %5509
  %5521 = fmul fast float %5520, %5515
  %5522 = fmul fast float %5517, %5510
  %5523 = fmul fast float %5522, %5516
  %5524 = fsub fast float 1.000000e+00, %5512
  %5525 = call float @dx.op.unary.f32(i32 7, float %5524)  ; Saturate(value)
  br label %5526

; <label>:5526                                    ; preds = %5501, %5425, %5404
  %5527 = phi float [ 0.000000e+00, %5404 ], [ %5519, %5501 ], [ 0.000000e+00, %5425 ]
  %5528 = phi float [ 0.000000e+00, %5404 ], [ %5521, %5501 ], [ 0.000000e+00, %5425 ]
  %5529 = phi float [ 0.000000e+00, %5404 ], [ %5523, %5501 ], [ 0.000000e+00, %5425 ]
  %5530 = phi float [ 1.000000e+00, %5404 ], [ %5525, %5501 ], [ 1.000000e+00, %5425 ]
  %5531 = fmul fast float %5527, %5399
  %5532 = fmul fast float %5528, %5399
  %5533 = fmul fast float %5529, %5399
  %5534 = fadd fast float %5531, %5396
  %5535 = fadd fast float %5532, %5397
  %5536 = fadd fast float %5533, %5398
  %5537 = fmul fast float %5530, %5399
  br label %5538

; <label>:5538                                    ; preds = %5526, %5391
  %5539 = phi float [ %5537, %5526 ], [ %5399, %5391 ]
  %5540 = phi float [ %5534, %5526 ], [ %5396, %5391 ]
  %5541 = phi float [ %5535, %5526 ], [ %5397, %5391 ]
  %5542 = phi float [ %5536, %5526 ], [ %5398, %5391 ]
  %5543 = fcmp fast ogt float %5539, 0x3EE4F8B580000000
  %5544 = fsub fast float %4846, %5540
  %5545 = fdiv fast float %5544, %5539
  %5546 = select i1 %5543, float %5545, float %5540
  %5547 = fcmp fast ogt float %5539, 0x3EE4F8B580000000
  %5548 = fsub fast float %4847, %5541
  %5549 = fdiv fast float %5548, %5539
  %5550 = select i1 %5547, float %5549, float %5541
  %5551 = fcmp fast ogt float %5539, 0x3EE4F8B580000000
  %5552 = fsub fast float %4848, %5542
  %5553 = fdiv fast float %5552, %5539
  %5554 = select i1 %5551, float %5553, float %5542
  %5555 = fmul fast float %5539, %4639
  %5556 = fmul fast float %5555, %5546
  %5557 = fmul fast float %5539, %4640
  %5558 = fmul fast float %5557, %5550
  %5559 = fmul fast float %5539, %4641
  %5560 = fmul fast float %5559, %5554
  %5561 = fadd fast float %5556, %5540
  %5562 = fadd fast float %5558, %5541
  %5563 = fadd fast float %5560, %5542
  br label %5564

; <label>:5564                                    ; preds = %5538, %4761
  %5565 = phi float [ %4766, %4761 ], [ %5561, %5538 ]
  %5566 = phi float [ %4767, %4761 ], [ %5562, %5538 ]
  %5567 = phi float [ %4768, %4761 ], [ %5563, %5538 ]
  %5568 = call float @dx.op.binary.f32(i32 35, float %4181, float %4643)  ; FMax(a,b)
  %5569 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5570 = extractvalue %dx.types.CBufRet.f32 %5569, 3
  %5571 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5572 = extractvalue %dx.types.CBufRet.f32 %5571, 3
  %5573 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5574 = extractvalue %dx.types.CBufRet.f32 %5573, 3
  %5575 = call float @dx.op.unary.f32(i32 7, float %4491)  ; Saturate(value)
  %5576 = fsub fast float %560, %5570
  %5577 = fsub fast float %561, %5572
  %5578 = fsub fast float %562, %5574
  %5579 = fmul fast float %5576, %5576
  %5580 = fmul fast float %5577, %5577
  %5581 = fadd fast float %5580, %5579
  %5582 = fmul fast float %5578, %5578
  %5583 = fadd fast float %5581, %5582
  %5584 = call float @dx.op.unary.f32(i32 24, float %5583)  ; Sqrt(value)
  %5585 = fadd fast float %5584, -1.000000e+01
  %5586 = fmul fast float %5585, 0x3FA99999A0000000
  %5587 = call float @dx.op.unary.f32(i32 7, float %5586)  ; Saturate(value)
  %5588 = fmul fast float %5587, 2.000000e+00
  %5589 = fsub fast float 3.000000e+00, %5588
  %5590 = fsub fast float %4492, %1299
  %5591 = fmul fast float %5587, %5587
  %5592 = fmul fast float %5591, %5590
  %5593 = fmul fast float %5592, %5589
  %5594 = fsub fast float 1.000000e+00, %4492
  %5595 = call float @dx.op.binary.f32(i32 35, float %5575, float %5594)  ; FMax(a,b)
  %5596 = fmul fast float %4493, %4493
  %5597 = fmul fast float %4494, %4494
  %5598 = fmul fast float %4495, %4495
  %5599 = fsub fast float %4493, %5596
  %5600 = fsub fast float %4494, %5597
  %5601 = fsub fast float %4495, %5598
  %5602 = fmul fast float %5595, %5599
  %5603 = fmul fast float %5595, %5600
  %5604 = fmul fast float %5595, %5601
  %5605 = fsub fast float 1.000000e+00, %1300
  %5606 = fmul fast float %5568, %5605
  %5607 = fsub fast float %5596, %4493
  %5608 = fadd fast float %5607, %5602
  %5609 = fsub fast float %5597, %4494
  %5610 = fadd fast float %5609, %5603
  %5611 = fsub fast float %5598, %4495
  %5612 = fadd fast float %5611, %5604
  %5613 = fmul fast float %5608, %5606
  %5614 = fmul fast float %5610, %5606
  %5615 = fmul fast float %5612, %5606
  %5616 = fadd fast float %5613, %4493
  %5617 = fadd fast float %5614, %4494
  %5618 = fadd fast float %5615, %4495
  %5619 = fsub fast float %1299, %4492
  %5620 = fadd fast float %5619, %5593
  %5621 = fmul fast float %5620, %5568
  %5622 = fadd fast float %5621, %4492
  %5623 = fmul fast float %5621, %5575
  %5624 = fsub fast float %5622, %5623
  %5625 = fmul fast float %4671, %1327
  %5626 = fmul fast float %4672, %1327
  %5627 = fmul fast float %4673, %1327
  %5628 = fadd fast float %5625, %861
  %5629 = fadd fast float %5626, %862
  %5630 = fadd fast float %5627, %863
  %5631 = call float @dx.op.dot3.f32(i32 55, float %5628, float %5629, float %5630, float %5628, float %5629, float %5630)  ; Dot3(ax,ay,az,bx,by,bz)
  %5632 = call float @dx.op.unary.f32(i32 25, float %5631)  ; Rsqrt(value)
  %5633 = fmul fast float %5632, %5628
  %5634 = fmul fast float %5632, %5629
  %5635 = fmul fast float %5632, %5630
  %5636 = call float @dx.op.dot3.f32(i32 55, float %5633, float %5634, float %5635, float %237, float %238, float %239)  ; Dot3(ax,ay,az,bx,by,bz)
  %5637 = call float @dx.op.unary.f32(i32 6, float %5636)  ; FAbs(value)
  %5638 = fsub fast float 1.000000e+00, %5637
  %5639 = call float @dx.op.unary.f32(i32 23, float %5638)  ; Log(value)
  %5640 = fmul fast float %5639, %1326
  %5641 = call float @dx.op.unary.f32(i32 21, float %5640)  ; Exp(value)
  %5642 = fmul fast float %5641, %1324
  %5643 = fsub fast float %5642, %1324
  %5644 = fmul fast float %5643, %1325
  %5645 = fadd fast float %5644, %1324
  %5646 = fcmp fast ogt float %1342, 0.000000e+00
  br i1 %5646, label %5647, label %5655

; <label>:5647                                    ; preds = %5564
  %5648 = fmul fast float %1342, 1.250000e-01
  %5649 = fdiv fast float %2227, %5648
  %5650 = call float @dx.op.unary.f32(i32 7, float %5649)  ; Saturate(value)
  %5651 = fmul fast float %5650, 2.000000e+00
  %5652 = fsub fast float 3.000000e+00, %5651
  %5653 = fmul fast float %5650, %5650
  %5654 = fmul fast float %5653, %5652
  br label %5655

; <label>:5655                                    ; preds = %5647, %5564
  %5656 = phi float [ %5654, %5647 ], [ 1.000000e+00, %5564 ]
  %5657 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %32, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5658 = extractvalue %dx.types.CBufRet.i32 %5657, 1
  %5659 = add i32 %5658, 6
  %5660 = and i32 %5659, 31
  %5661 = uitofp i32 %5660 to float
  %5662 = fadd fast float %5661, %100
  %5663 = fadd fast float %5661, %101
  %5664 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %32, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5665 = extractvalue %dx.types.CBufRet.f32 %5664, 0
  %5666 = udiv i32 %5658, 5
  %5667 = uitofp i32 %5666 to float
  %5668 = call float @dx.op.unary.f32(i32 27, float %5667)  ; Round_ni(value)
  %5669 = fadd fast float %5668, %100
  %5670 = udiv i32 %5658, 25
  %5671 = uitofp i32 %5670 to float
  %5672 = call float @dx.op.unary.f32(i32 27, float %5671)  ; Round_ni(value)
  %5673 = fadd fast float %5672, %101
  %5674 = fmul fast float %5663, 2.000000e+00
  %5675 = fmul fast float %5669, 3.125000e-02
  %5676 = fmul fast float %5673, 3.125000e-02
  %5677 = fadd fast float %1340, 4.000000e+00
  %5678 = fadd fast float %5662, %5674
  %5679 = call float @dx.op.unary.f32(i32 84, float %5675)  ; DerivCoarseY(value)
  %5680 = call float @dx.op.unary.f32(i32 84, float %5676)  ; DerivCoarseY(value)
  %5681 = call float @dx.op.unary.f32(i32 83, float %5675)  ; DerivCoarseX(value)
  %5682 = call float @dx.op.unary.f32(i32 83, float %5676)  ; DerivCoarseX(value)
  %5683 = fmul fast float %1715, %5681
  %5684 = fmul fast float %1715, %5682
  %5685 = fmul fast float %1718, %5679
  %5686 = fmul fast float %1718, %5680
  %5687 = icmp ne i32 %1451, -1
  %5688 = and i32 %4490, 65535
  %5689 = icmp eq i32 %1451, %5688
  %5690 = and i1 %5687, %5689
  br i1 %5690, label %5691, label %5709

; <label>:5691                                    ; preds = %5655
  %5692 = call float @dx.op.dot2.f32(i32 54, float %5683, float %5684, float %5683, float %5684)  ; Dot2(ax,ay,bx,by)
  %5693 = call float @dx.op.dot2.f32(i32 54, float %5685, float %5686, float %5685, float %5686)  ; Dot2(ax,ay,bx,by)
  %5694 = call float @dx.op.unary.f32(i32 24, float %5692)  ; Sqrt(value)
  %5695 = call float @dx.op.unary.f32(i32 24, float %5693)  ; Sqrt(value)
  %5696 = call float @dx.op.binary.f32(i32 35, float %5694, float %5695)  ; FMax(a,b)
  %5697 = call float @dx.op.binary.f32(i32 36, float %5694, float %5695)  ; FMin(a,b)
  %5698 = fdiv fast float %5696, %5697
  %5699 = call float @dx.op.unary.f32(i32 28, float %5698)  ; Round_pi(value)
  %5700 = call float @dx.op.binary.f32(i32 36, float %5699, float 4.000000e+00)  ; FMin(a,b)
  %5701 = fmul fast float %5696, 8.192000e+03
  %5702 = fdiv fast float %5701, %5700
  %5703 = call float @dx.op.unary.f32(i32 23, float %5702)  ; Log(value)
  %5704 = fptoui float %5703 to i32
  %5705 = shl i32 %5704, 20
  %5706 = and i32 %5705, 15728640
  %5707 = and i32 %4490, -15728641
  %5708 = or i32 %5706, %5707
  br label %5709

; <label>:5709                                    ; preds = %5691, %5655
  %5710 = phi i32 [ %5708, %5691 ], [ %4490, %5655 ]
  %5711 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1564, %dx.types.Handle %23, float %5675, float %5676, float undef, float undef, i32 0, i32 0, i32 undef, float %5683, float %5684, float undef, float %5685, float %5686, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5712 = extractvalue %dx.types.ResRet.f32 %5711, 0
  %5713 = fadd fast float %5677, %5665
  %5714 = fdiv fast float %5678, %5713
  %5715 = fsub fast float -0.000000e+00, %5714
  %5716 = fcmp fast oge float %5714, %5715
  %5717 = call float @dx.op.unary.f32(i32 6, float %5714)  ; FAbs(value)
  %5718 = call float @dx.op.unary.f32(i32 22, float %5717)  ; Frc(value)
  %5719 = fsub fast float -0.000000e+00, %5718
  %5720 = select i1 %5716, float %5718, float %5719
  %5721 = fmul fast float %5720, %5713
  %5722 = fadd fast float %5721, %5712
  %5723 = fadd fast float %5713, 1.000000e+00
  %5724 = fdiv fast float %5722, %5723
  %5725 = fmul fast float %5645, 2.000000e+00
  %5726 = fmul fast float %5725, %5724
  %5727 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %32, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5728 = extractvalue %dx.types.CBufRet.f32 %5727, 0
  %5729 = extractvalue %dx.types.CBufRet.f32 %5727, 1
  %5730 = extractvalue %dx.types.CBufRet.f32 %5727, 2
  %5731 = extractvalue %dx.types.CBufRet.f32 %5727, 3
  %5732 = fcmp oeq float %5728, 0.000000e+00
  br i1 %5732, label %5743, label %5733

; <label>:5733                                    ; preds = %5709
  %5734 = fsub fast float 0x3FCBE76C80000000, %5616
  %5735 = fsub fast float 0x3FCBE76C80000000, %5617
  %5736 = fsub fast float 0x3FCBE76C80000000, %5618
  %5737 = fmul fast float %5728, %5734
  %5738 = fmul fast float %5728, %5735
  %5739 = fmul fast float %5728, %5736
  %5740 = fadd fast float %5737, %5616
  %5741 = fadd fast float %5738, %5617
  %5742 = fadd fast float %5739, %5618
  br label %5743

; <label>:5743                                    ; preds = %5733, %5709
  %5744 = phi float [ %5740, %5733 ], [ %5616, %5709 ]
  %5745 = phi float [ %5741, %5733 ], [ %5617, %5709 ]
  %5746 = phi float [ %5742, %5733 ], [ %5618, %5709 ]
  %5747 = fcmp oeq float %5729, 0.000000e+00
  br i1 %5747, label %5753, label %5748

; <label>:5748                                    ; preds = %5743
  %5749 = fadd fast float %5729, 1.000000e+00
  %5750 = fmul fast float %5744, %5749
  %5751 = fmul fast float %5745, %5749
  %5752 = fmul fast float %5746, %5749
  br label %5753

; <label>:5753                                    ; preds = %5748, %5743
  %5754 = phi float [ %5750, %5748 ], [ %5744, %5743 ]
  %5755 = phi float [ %5751, %5748 ], [ %5745, %5743 ]
  %5756 = phi float [ %5752, %5748 ], [ %5746, %5743 ]
  %5757 = fcmp oeq float %5730, 0.000000e+00
  br i1 %5757, label %5769, label %5758

; <label>:5758                                    ; preds = %5753
  %5759 = fadd fast float %5730, 1.000000e+00
  %5760 = call float @dx.op.unary.f32(i32 23, float %5754)  ; Log(value)
  %5761 = call float @dx.op.unary.f32(i32 23, float %5755)  ; Log(value)
  %5762 = call float @dx.op.unary.f32(i32 23, float %5756)  ; Log(value)
  %5763 = fmul fast float %5760, %5759
  %5764 = fmul fast float %5761, %5759
  %5765 = fmul fast float %5762, %5759
  %5766 = call float @dx.op.unary.f32(i32 21, float %5763)  ; Exp(value)
  %5767 = call float @dx.op.unary.f32(i32 21, float %5764)  ; Exp(value)
  %5768 = call float @dx.op.unary.f32(i32 21, float %5765)  ; Exp(value)
  br label %5769

; <label>:5769                                    ; preds = %5758, %5753
  %5770 = phi float [ %5766, %5758 ], [ %5754, %5753 ]
  %5771 = phi float [ %5767, %5758 ], [ %5755, %5753 ]
  %5772 = phi float [ %5768, %5758 ], [ %5756, %5753 ]
  %5773 = fcmp oeq float %5731, 0.000000e+00
  br i1 %5773, label %5839, label %5774

; <label>:5774                                    ; preds = %5769
  %5775 = call float @dx.op.binary.f32(i32 35, float %5771, float %5772)  ; FMax(a,b)
  %5776 = call float @dx.op.binary.f32(i32 35, float %5770, float %5775)  ; FMax(a,b)
  %5777 = call float @dx.op.binary.f32(i32 36, float %5771, float %5772)  ; FMin(a,b)
  %5778 = call float @dx.op.binary.f32(i32 36, float %5770, float %5777)  ; FMin(a,b)
  %5779 = fsub fast float %5776, %5778
  %5780 = fadd fast float %5779, 0x3EB0C6F7A0000000
  %5781 = fcmp fast une float %5776, 0.000000e+00
  %5782 = fdiv fast float %5780, %5776
  %5783 = select i1 %5781, float %5782, float 0.000000e+00
  %5784 = fcmp fast oeq float %5770, %5776
  br i1 %5784, label %5785, label %5788

; <label>:5785                                    ; preds = %5774
  %5786 = fsub fast float %5771, %5772
  %5787 = fdiv fast float %5786, %5780
  br label %5798

; <label>:5788                                    ; preds = %5774
  %5789 = fcmp fast oeq float %5771, %5776
  br i1 %5789, label %5790, label %5794

; <label>:5790                                    ; preds = %5788
  %5791 = fsub fast float %5772, %5770
  %5792 = fdiv fast float %5791, %5780
  %5793 = fadd fast float %5792, 2.000000e+00
  br label %5798

; <label>:5794                                    ; preds = %5788
  %5795 = fsub fast float %5770, %5771
  %5796 = fdiv fast float %5795, %5780
  %5797 = fadd fast float %5796, 4.000000e+00
  br label %5798

; <label>:5798                                    ; preds = %5794, %5790, %5785
  %5799 = phi float [ %5787, %5785 ], [ %5793, %5790 ], [ %5797, %5794 ]
  %5800 = fmul fast float %5799, 0x3FC5555560000000
  %5801 = call float @dx.op.unary.f32(i32 22, float %5800)  ; Frc(value)
  %5802 = fadd fast float %5731, 1.000000e+00
  %5803 = fmul fast float %5783, %5802
  %5804 = fadd fast float %5801, 0x3FE5555560000000
  %5805 = fadd fast float %5801, 0x3FD5555560000000
  %5806 = call float @dx.op.unary.f32(i32 22, float %5801)  ; Frc(value)
  %5807 = call float @dx.op.unary.f32(i32 22, float %5804)  ; Frc(value)
  %5808 = call float @dx.op.unary.f32(i32 22, float %5805)  ; Frc(value)
  %5809 = fmul fast float %5806, 2.000000e+00
  %5810 = fmul fast float %5807, 2.000000e+00
  %5811 = fmul fast float %5808, 2.000000e+00
  %5812 = fadd fast float %5809, -1.000000e+00
  %5813 = fadd fast float %5810, -1.000000e+00
  %5814 = fadd fast float %5811, -1.000000e+00
  %5815 = call float @dx.op.unary.f32(i32 6, float %5812)  ; FAbs(value)
  %5816 = call float @dx.op.unary.f32(i32 6, float %5813)  ; FAbs(value)
  %5817 = call float @dx.op.unary.f32(i32 6, float %5814)  ; FAbs(value)
  %5818 = fmul fast float %5815, 3.000000e+00
  %5819 = fmul fast float %5816, 3.000000e+00
  %5820 = fmul fast float %5817, 3.000000e+00
  %5821 = fadd fast float %5818, -1.000000e+00
  %5822 = fadd fast float %5819, -1.000000e+00
  %5823 = fadd fast float %5820, -1.000000e+00
  %5824 = call float @dx.op.unary.f32(i32 7, float %5821)  ; Saturate(value)
  %5825 = call float @dx.op.unary.f32(i32 7, float %5822)  ; Saturate(value)
  %5826 = call float @dx.op.unary.f32(i32 7, float %5823)  ; Saturate(value)
  %5827 = fadd fast float %5824, -1.000000e+00
  %5828 = fadd fast float %5825, -1.000000e+00
  %5829 = fadd fast float %5826, -1.000000e+00
  %5830 = fmul fast float %5827, %5803
  %5831 = fmul fast float %5828, %5803
  %5832 = fmul fast float %5829, %5803
  %5833 = fadd fast float %5830, 1.000000e+00
  %5834 = fadd fast float %5831, 1.000000e+00
  %5835 = fadd fast float %5832, 1.000000e+00
  %5836 = fmul fast float %5833, %5776
  %5837 = fmul fast float %5834, %5776
  %5838 = fmul fast float %5835, %5776
  br label %5839

; <label>:5839                                    ; preds = %5798, %5769
  %5840 = phi float [ %5836, %5798 ], [ %5770, %5769 ]
  %5841 = phi float [ %5837, %5798 ], [ %5771, %5769 ]
  %5842 = phi float [ %5838, %5798 ], [ %5772, %5769 ]
  %5843 = fmul fast float %3069, %1307
  %5844 = fcmp fast une float %1346, 0.000000e+00
  br i1 %5844, label %5845, label %5860

; <label>:5845                                    ; preds = %5839
  %5846 = fmul fast float %5624, 0x3FCD70A380000000
  %5847 = fsub fast float 0x3FE8F5C280000000, %5846
  %5848 = fdiv fast float %5840, %5847
  %5849 = fdiv fast float %5841, %5847
  %5850 = fdiv fast float %5842, %5847
  %5851 = fsub fast float %5848, %5840
  %5852 = fsub fast float %5849, %5841
  %5853 = fsub fast float %5850, %5842
  %5854 = fmul fast float %5851, %5726
  %5855 = fmul fast float %5852, %5726
  %5856 = fmul fast float %5853, %5726
  %5857 = fadd fast float %5854, %5840
  %5858 = fadd fast float %5855, %5841
  %5859 = fadd fast float %5856, %5842
  br label %5860

; <label>:5860                                    ; preds = %5845, %5839
  %5861 = phi float [ %5857, %5845 ], [ %5840, %5839 ]
  %5862 = phi float [ %5858, %5845 ], [ %5841, %5839 ]
  %5863 = phi float [ %5859, %5845 ], [ %5842, %5839 ]
  %5864 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %13, i32 0, i32 %4653, i32 %4654, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5865 = extractvalue %dx.types.ResRet.f32 %5864, 0
  %5866 = extractvalue %dx.types.ResRet.f32 %5864, 1
  %5867 = fmul fast float %5865, 2.000000e+00
  %5868 = fmul fast float %5866, 2.000000e+00
  %5869 = fadd fast float %5867, -1.000000e+00
  %5870 = fadd fast float %5868, -1.000000e+00
  %5871 = call float @dx.op.unary.f32(i32 6, float %5869)  ; FAbs(value)
  %5872 = fsub fast float 1.000000e+00, %5871
  %5873 = call float @dx.op.unary.f32(i32 6, float %5870)  ; FAbs(value)
  %5874 = fsub fast float %5872, %5873
  %5875 = fcmp fast olt float %5874, 0.000000e+00
  br i1 %5875, label %5876, label %5884

; <label>:5876                                    ; preds = %5860
  %5877 = fsub fast float 1.000000e+00, %5873
  %5878 = fcmp fast oge float %5869, 0.000000e+00
  %5879 = fsub fast float -0.000000e+00, %5877
  %5880 = select i1 %5878, float %5877, float %5879
  %5881 = fcmp fast oge float %5870, 0.000000e+00
  %5882 = fsub fast float -0.000000e+00, %5872
  %5883 = select i1 %5881, float %5872, float %5882
  br label %5884

; <label>:5884                                    ; preds = %5876, %5860
  %5885 = phi float [ %5880, %5876 ], [ %5869, %5860 ]
  %5886 = phi float [ %5883, %5876 ], [ %5870, %5860 ]
  %5887 = call float @dx.op.dot3.f32(i32 55, float %5885, float %5886, float %5874, float %5885, float %5886, float %5874)  ; Dot3(ax,ay,az,bx,by,bz)
  %5888 = call float @dx.op.unary.f32(i32 25, float %5887)  ; Rsqrt(value)
  %5889 = fmul fast float %5888, %5885
  %5890 = fmul fast float %5888, %5886
  %5891 = fmul fast float %5888, %5874
  %5892 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %33, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5893 = extractvalue %dx.types.CBufRet.f32 %5892, 0
  %5894 = extractvalue %dx.types.CBufRet.f32 %5892, 1
  %5895 = extractvalue %dx.types.CBufRet.f32 %5892, 2
  %5896 = fmul fast float %4705, %5889
  %5897 = call float @dx.op.tertiary.f32(i32 46, float %5890, float %4707, float %5896)  ; FMad(a,b,c)
  %5898 = call float @dx.op.tertiary.f32(i32 46, float %5891, float %5893, float %5897)  ; FMad(a,b,c)
  %5899 = fmul fast float %4708, %5889
  %5900 = call float @dx.op.tertiary.f32(i32 46, float %5890, float %4709, float %5899)  ; FMad(a,b,c)
  %5901 = call float @dx.op.tertiary.f32(i32 46, float %5891, float %5894, float %5900)  ; FMad(a,b,c)
  %5902 = fmul fast float %4710, %5889
  %5903 = call float @dx.op.tertiary.f32(i32 46, float %5890, float %4711, float %5902)  ; FMad(a,b,c)
  %5904 = call float @dx.op.tertiary.f32(i32 46, float %5891, float %5895, float %5903)  ; FMad(a,b,c)
  %5905 = fadd fast float %1330, -1.000000e+00
  %5906 = call float @dx.op.unary.f32(i32 7, float %1330)  ; Saturate(value)
  %5907 = fmul fast float %5905, 0x3FC24924A0000000
  %5908 = fadd fast float %5907, -1.000000e+00
  %5909 = fmul fast float %5906, %5908
  %5910 = fadd fast float %5909, 1.000000e+00
  %5911 = fmul fast float %4755, 0x3FA47AE140000000
  %5912 = call float @dx.op.dot3.f32(i32 55, float %237, float %238, float %239, float %5898, float %5901, float %5904)  ; Dot3(ax,ay,az,bx,by,bz)
  %5913 = fmul fast float %5912, 2.000000e+00
  %5914 = fmul fast float %5913, %5898
  %5915 = fmul fast float %5913, %5901
  %5916 = fmul fast float %5913, %5904
  %5917 = fsub fast float %237, %5914
  %5918 = fsub fast float %238, %5915
  %5919 = fsub fast float %239, %5916
  %5920 = call float @dx.op.dot3.f32(i32 55, float %5917, float %5918, float %5919, float %861, float %862, float %863)  ; Dot3(ax,ay,az,bx,by,bz)
  %5921 = fmul fast float %5920, %1344
  %5922 = fadd fast float %5921, 1.000000e+00
  %5923 = call float @dx.op.unary.f32(i32 7, float %5922)  ; Saturate(value)
  %5924 = fmul fast float %5923, %5923
  %5925 = fmul fast float %5924, %5656
  %5926 = fmul fast float %888, 3.906250e-03
  %5927 = fadd fast float %5926, -1.953125e-03
  %5928 = fmul fast float %889, 3.906250e-03
  %5929 = fadd fast float %5928, -1.953125e-03
  %5930 = fmul fast float %894, 3.906250e-03
  %5931 = fadd fast float %5930, -1.953125e-03
  %5932 = fadd fast float %5927, %5898
  %5933 = fadd fast float %5929, %5901
  %5934 = fadd fast float %5931, %5904
  %5935 = call float @dx.op.dot3.f32(i32 55, float %5932, float %5933, float %5934, float %5932, float %5933, float %5934)  ; Dot3(ax,ay,az,bx,by,bz)
  %5936 = call float @dx.op.unary.f32(i32 25, float %5935)  ; Rsqrt(value)
  %5937 = fmul fast float %5936, %5932
  %5938 = fmul fast float %5936, %5933
  %5939 = fmul fast float %5936, %5934
  %5940 = call float @dx.op.binary.f32(i32 35, float %5565, float %5566)  ; FMax(a,b)
  %5941 = call float @dx.op.binary.f32(i32 35, float %5940, float %5567)  ; FMax(a,b)
  %5942 = fcmp fast ogt float %5941, 0.000000e+00
  br i1 %5942, label %5943, label %5972

; <label>:5943                                    ; preds = %5884
  %5944 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %31, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5945 = extractvalue %dx.types.CBufRet.f32 %5944, 0
  %5946 = fmul fast float %5945, %5565
  %5947 = fmul fast float %5945, %5566
  %5948 = fmul fast float %5945, %5567
  %5949 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %29, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5950 = extractvalue %dx.types.CBufRet.f32 %5949, 0
  %5951 = extractvalue %dx.types.CBufRet.f32 %5944, 1
  %5952 = fmul fast float %5951, %5950
  %5953 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %29, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5954 = extractvalue %dx.types.CBufRet.i32 %5953, 1
  %5955 = icmp eq i32 %5954, 0
  br i1 %5955, label %5960, label %5956

; <label>:5956                                    ; preds = %5943
  %5957 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %14, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %5958 = extractvalue %dx.types.ResRet.i32 %5957, 0
  %5959 = bitcast i32 %5958 to float
  br label %5960

; <label>:5960                                    ; preds = %5956, %5943
  %5961 = phi float [ %5959, %5956 ], [ 1.000000e+00, %5943 ]
  %5962 = fmul fast float %5952, %5961
  %5963 = fmul fast float %5946, %5962
  %5964 = fmul fast float %5947, %5962
  %5965 = fmul fast float %5948, %5962
  %5966 = call float @dx.op.binary.f32(i32 35, float %5963, float %5964)  ; FMax(a,b)
  %5967 = call float @dx.op.binary.f32(i32 35, float %5966, float %5965)  ; FMax(a,b)
  %5968 = fadd fast float %5967, 1.000000e+00
  %5969 = fdiv fast float %5963, %5968
  %5970 = fdiv fast float %5964, %5968
  %5971 = fdiv fast float %5965, %5968
  br label %5979

; <label>:5972                                    ; preds = %5884
  %5973 = fcmp fast une float %1329, 1.000000e+00
  %5974 = fcmp fast une float %5925, 1.000000e+00
  %5975 = or i1 %5973, %5974
  %5976 = select i1 %5975, float %1329, float 0.000000e+00
  %5977 = select i1 %5975, float %5925, float 0.000000e+00
  %5978 = select i1 %5975, float 1.000000e+00, float 0.000000e+00
  br label %5979

; <label>:5979                                    ; preds = %5972, %5960
  %5980 = phi float [ %5969, %5960 ], [ %5976, %5972 ]
  %5981 = phi float [ %5970, %5960 ], [ 0.000000e+00, %5972 ]
  %5982 = phi float [ %5971, %5960 ], [ %5977, %5972 ]
  %5983 = phi float [ 0x3FD5C28F60000000, %5960 ], [ %5978, %5972 ]
  %5984 = fcmp fast ogt float %4491, 0.000000e+00
  %5985 = fcmp fast ole float %5726, 0x3FA1111120000000
  %5986 = or i1 %5984, %5985
  br i1 %5986, label %5987, label %5990

; <label>:5987                                    ; preds = %5979
  %5988 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5911)  ; FMin(a,b)
  %5989 = call float @dx.op.binary.f32(i32 35, float %5988, float %4491)  ; FMax(a,b)
  br label %6006

; <label>:5990                                    ; preds = %5979
  %5991 = fadd fast float %888, -5.000000e-01
  %5992 = fmul fast float %5991, 0x3FC1111120000000
  %5993 = fadd fast float %5726, %5992
  %5994 = call float @dx.op.unary.f32(i32 7, float %5993)  ; Saturate(value)
  %5995 = fmul fast float %5994, 0x402EFAE140000000
  %5996 = fadd fast float %5995, 5.000000e-01
  %5997 = call float @dx.op.unary.f32(i32 27, float %5996)  ; Round_ni(value)
  %5998 = fmul fast float %5997, 0x3FB0101020000000
  %5999 = fmul fast float %4755, 5.000000e-01
  %6000 = call float @dx.op.unary.f32(i32 7, float %5999)  ; Saturate(value)
  %6001 = fmul fast float %6000, 0x402EFAE140000000
  %6002 = fadd fast float %6001, 5.000000e-01
  %6003 = call float @dx.op.unary.f32(i32 27, float %6002)  ; Round_ni(value)
  %6004 = fmul fast float %6003, 0x3F70101020000000
  %6005 = fadd fast float %6004, %5998
  br label %6006

; <label>:6006                                    ; preds = %5990, %5987
  %6007 = phi float [ %5989, %5987 ], [ %6005, %5990 ]
  %6008 = phi float [ 0x3FE5555600000000, %5987 ], [ 0.000000e+00, %5990 ]
  %6009 = fmul fast float %4705, %5937
  %6010 = call float @dx.op.tertiary.f32(i32 46, float %5938, float %4708, float %6009)  ; FMad(a,b,c)
  %6011 = call float @dx.op.tertiary.f32(i32 46, float %5939, float %4710, float %6010)  ; FMad(a,b,c)
  %6012 = fmul fast float %4707, %5937
  %6013 = call float @dx.op.tertiary.f32(i32 46, float %5938, float %4709, float %6012)  ; FMad(a,b,c)
  %6014 = call float @dx.op.tertiary.f32(i32 46, float %5939, float %4711, float %6013)  ; FMad(a,b,c)
  %6015 = fmul fast float %5893, %5937
  %6016 = call float @dx.op.tertiary.f32(i32 46, float %5938, float %5894, float %6015)  ; FMad(a,b,c)
  %6017 = call float @dx.op.tertiary.f32(i32 46, float %5939, float %5895, float %6016)  ; FMad(a,b,c)
  %6018 = call float @dx.op.unary.f32(i32 6, float %6011)  ; FAbs(value)
  %6019 = call float @dx.op.unary.f32(i32 6, float %6014)  ; FAbs(value)
  %6020 = fadd fast float %6019, %6018
  %6021 = call float @dx.op.unary.f32(i32 6, float %6017)  ; FAbs(value)
  %6022 = fadd fast float %6020, %6021
  %6023 = fdiv fast float 1.000000e+00, %6022
  %6024 = fmul fast float %6023, %6011
  %6025 = fmul fast float %6023, %6014
  %6026 = fcmp fast ugt float %6017, 0.000000e+00
  br i1 %6026, label %6038, label %6027

; <label>:6027                                    ; preds = %6006
  %6028 = call float @dx.op.unary.f32(i32 6, float %6025)  ; FAbs(value)
  %6029 = call float @dx.op.unary.f32(i32 6, float %6024)  ; FAbs(value)
  %6030 = fsub fast float 1.000000e+00, %6028
  %6031 = fsub fast float 1.000000e+00, %6029
  %6032 = fcmp fast oge float %6024, 0.000000e+00
  %6033 = fsub fast float -0.000000e+00, %6030
  %6034 = select i1 %6032, float %6030, float %6033
  %6035 = fcmp fast oge float %6025, 0.000000e+00
  %6036 = fsub fast float -0.000000e+00, %6031
  %6037 = select i1 %6035, float %6031, float %6036
  br label %6038

; <label>:6038                                    ; preds = %6027, %6006
  %6039 = phi float [ %6034, %6027 ], [ %6024, %6006 ]
  %6040 = phi float [ %6037, %6027 ], [ %6025, %6006 ]
  %6041 = fmul fast float %6039, 5.000000e-01
  %6042 = fmul fast float %6040, 5.000000e-01
  %6043 = fadd fast float %6041, 5.000000e-01
  %6044 = fadd fast float %6042, 5.000000e-01
  %6045 = select i1 %896, float 0x3FD5555560000000, float 0.000000e+00
  %6046 = fcmp fast ogt float %5843, 0.000000e+00
  br i1 %6046, label %6047, label %6057

; <label>:6047                                    ; preds = %6038
  %6048 = call float @dx.op.binary.f32(i32 36, float 3.000000e+00, float %1308)  ; FMin(a,b)
  %6049 = fmul fast float %5843, 0x3F35D867C0000000
  %6050 = fmul fast float %6049, %6048
  %6051 = call float @dx.op.unary.f32(i32 7, float %6050)  ; Saturate(value)
  %6052 = fadd fast float %1308, -1.000000e+00
  %6053 = fmul fast float %6052, 5.000000e-01
  %6054 = call float @dx.op.unary.f32(i32 7, float %6053)  ; Saturate(value)
  %6055 = fmul float %6051, 0x3FDFDFE320000000
  %6056 = fmul float %6054, 0x3FDFDFE320000000
  br label %6057

; <label>:6057                                    ; preds = %6047, %6038
  %6058 = phi float [ %6055, %6047 ], [ 0.000000e+00, %6038 ]
  %6059 = phi float [ %6056, %6047 ], [ 0.000000e+00, %6038 ]
  %6060 = select i1 %6046, float 0x3FE0100E60000000, float 0.000000e+00
  %6061 = fadd fast float %6058, %6060
  %6062 = fadd fast float %6008, %6045
  %6063 = fmul fast float %5910, 7.000000e+00
  %6064 = call float @dx.op.unary.f32(i32 26, float %6063)  ; Round_ne(value)
  %6065 = call float @dx.op.unary.f32(i32 7, float %1329)  ; Saturate(value)
  %6066 = fmul fast float %6065, 0x3FEF5C2900000000
  %6067 = fadd fast float %6064, 0x3F847AE140000000
  %6068 = fadd fast float %6067, %6066
  %6069 = fmul fast float %6068, 1.250000e-01
  %6070 = and i32 %5710, 15728640
  %6071 = icmp eq i32 %6070, 15728640
  br i1 %6071, label %6088, label %6072

; <label>:6072                                    ; preds = %6057
  %6073 = call float @dx.op.unary.f32(i32 6, float %875)  ; FAbs(value)
  %6074 = fmul fast float %6073, 0x3F7B4E81C0000000
  %6075 = fadd fast float %6074, 1.000000e+00
  %6076 = call float @dx.op.unary.f32(i32 23, float %6075)  ; Log(value)
  %6077 = call float @dx.op.unary.f32(i32 7, float %6076)  ; Saturate(value)
  %6078 = fmul fast float %6077, 1.500000e+01
  %6079 = fptoui float %6078 to i32
  %6080 = shl i32 %6079, 16
  %6081 = and i32 %6080, 983040
  %6082 = or i32 %6081, %6070
  %6083 = lshr exact i32 %6082, 16
  %6084 = and i32 %6083, 255
  %6085 = shl i32 %5710, 2
  %6086 = and i32 %6085, 262140
  %6087 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %1, i32 6, i32 %6086, i32 undef, i32 undef, i32 %6084)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %6088

; <label>:6088                                    ; preds = %6072, %6057
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %5980, float %5981, float %5982, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %5980
  %toon_g = fmul fast float %toon_ratio, %5981
  %toon_b = fmul fast float %toon_ratio, %5982
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float %5983)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 0, float %5861)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 1, float %5862)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 2, float %5863)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 3, float %6007)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 0, float %6043)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 1, float %6044)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 2, float %5624)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 3, float %6062)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 0, float %621)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 1, float %622)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 2, float %3790)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 3, float %6069)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 2, float %6061)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 3, float %6059)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %6089

; <label>:6089                                    ; preds = %6088, %910
  ret void
}

; Function Attrs: nounwind readnone
declare i32 @dx.op.sampleIndex.i32(i32) #0

; Function Attrs: nounwind readnone
declare float @dx.op.loadInput.f32(i32, i32, i32, i8, i32) #0

; Function Attrs: nounwind
declare void @dx.op.storeOutput.f32(i32, i32, i32, i8, float) #1

; Function Attrs: nounwind readnone
declare float @dx.op.unary.f32(i32, float) #0

; Function Attrs: nounwind readnone
declare float @dx.op.binary.f32(i32, float, float) #0

; Function Attrs: nounwind readonly
declare %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32, %dx.types.Handle, i32, i32, i32, i32, i32, i32, i32) #2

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
!dx.viewIdState = !{!51}
!dx.entryPoints = !{!52}

!0 = !{!"dxcoob 1.8.2403.34 (c9660a8c0)"}
!1 = !{i32 1, i32 2}
!2 = !{i32 1, i32 8}
!3 = !{!"ps", i32 6, i32 2}
!4 = !{!5, !31, !33, !44}
!5 = !{!6, !8, !9, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !26, !27, !29, !30}
!6 = !{i32 0, %"class.Texture2DArray<vector<float, 2> >"* undef, !"", i32 0, i32 0, i32 1, i32 7, i32 0, !7}
!7 = !{i32 0, i32 9}
!8 = !{i32 1, %"class.Texture2D<float>"* undef, !"", i32 0, i32 1, i32 1, i32 2, i32 0, !7}
!9 = !{i32 2, %"class.StructuredBuffer<MemoryBlock>"* undef, !"", i32 0, i32 2, i32 1, i32 12, i32 0, !10}
!10 = !{i32 1, i32 16}
!11 = !{i32 3, [0 x %struct.ByteAddressBuffer]* undef, !"", i32 1, i32 0, i32 -1, i32 11, i32 0, null}
!12 = !{i32 4, [0 x %"class.Texture1D<vector<float, 4> >"]* undef, !"", i32 2, i32 0, i32 -1, i32 1, i32 0, !7}
!13 = !{i32 5, [0 x %"class.Texture2D<vector<float, 4> >"]* undef, !"", i32 4, i32 0, i32 -1, i32 2, i32 0, !7}
!14 = !{i32 6, [0 x %"class.Texture2DArray<vector<float, 4> >"]* undef, !"", i32 5, i32 0, i32 -1, i32 7, i32 0, !7}
!15 = !{i32 7, [0 x %"class.Texture3D<vector<float, 4> >"]* undef, !"", i32 6, i32 0, i32 -1, i32 4, i32 0, !7}
!16 = !{i32 8, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 3, i32 1, i32 11, i32 0, null}
!17 = !{i32 9, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 4, i32 1, i32 2, i32 0, !7}
!18 = !{i32 10, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 5, i32 1, i32 4, i32 0, !7}
!19 = !{i32 11, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 6, i32 1, i32 2, i32 0, !7}
!20 = !{i32 12, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 7, i32 1, i32 2, i32 0, !7}
!21 = !{i32 13, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 8, i32 1, i32 4, i32 0, !7}
!22 = !{i32 14, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 9, i32 1, i32 2, i32 0, !7}
!23 = !{i32 15, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 10, i32 1, i32 11, i32 0, null}
!24 = !{i32 16, %"hostlayout.class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 11, i32 1, i32 12, i32 0, !25}
!25 = !{i32 1, i32 80}
!26 = !{i32 17, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 12, i32 1, i32 12, i32 0, !2}
!27 = !{i32 18, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 13, i32 1, i32 2, i32 0, !28}
!28 = !{i32 0, i32 5}
!29 = !{i32 19, %"class.Texture2D<float>"* undef, !"", i32 0, i32 14, i32 1, i32 2, i32 0, !7}
!30 = !{i32 20, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 15, i32 1, i32 2, i32 0, !28}
!31 = !{!32}
!32 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!33 = !{!34, !35, !36, !37, !38, !39, !40, !41, !42, !43}
!34 = !{i32 0, %hostlayout.SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!35 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!36 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!37 = !{i32 3, %RootConstant* undef, !"", i32 0, i32 3, i32 1, i32 4, null}
!38 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 4, i32 1, i32 96, null}
!39 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 5, i32 1, i32 16, null}
!40 = !{i32 6, %hostlayout.LightInfo* undef, !"", i32 0, i32 6, i32 1, i32 784, null}
!41 = !{i32 7, %hostlayout.VolumetricParams* undef, !"", i32 0, i32 7, i32 1, i32 720, null}
!42 = !{i32 8, %FogParam* undef, !"", i32 0, i32 8, i32 1, i32 208, null}
!43 = !{i32 9, %hostlayout.MesheltShadowControl* undef, !"", i32 0, i32 9, i32 1, i32 144, null}
!44 = !{!45, !46, !47, !48, !49, !50}
!45 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!46 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!47 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!48 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!49 = !{i32 4, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!50 = !{i32 5, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!51 = !{[6 x i32] [i32 4, i32 20, i32 1048575, i32 1048575, i32 0, i32 0]}
!52 = !{void ()* @PS_VisibleGBuffer, !"PS_VisibleGBuffer", !53, !4, !70}
!53 = !{!54, !59, null}
!54 = !{!55, !58}
!55 = !{i32 0, !"SV_Position", i8 9, i8 3, !56, i8 4, i32 1, i8 4, i32 0, i8 0, !57}
!56 = !{i32 0}
!57 = !{i32 3, i32 3}
!58 = !{i32 1, !"SV_SampleIndex", i8 5, i8 12, !56, i8 1, i32 1, i8 1, i32 -1, i8 -1, null}
!59 = !{!60, !62, !64, !66, !68}
!60 = !{i32 0, !"SV_Target", i8 9, i8 16, !56, i8 0, i32 1, i8 4, i32 0, i8 0, !61}
!61 = !{i32 3, i32 15}
!62 = !{i32 1, !"SV_Target", i8 9, i8 16, !63, i8 0, i32 1, i8 4, i32 1, i8 0, !61}
!63 = !{i32 1}
!64 = !{i32 2, !"SV_Target", i8 9, i8 16, !65, i8 0, i32 1, i8 4, i32 2, i8 0, !61}
!65 = !{i32 2}
!66 = !{i32 3, !"SV_Target", i8 9, i8 16, !67, i8 0, i32 1, i8 4, i32 3, i8 0, !61}
!67 = !{i32 3}
!68 = !{i32 4, !"SV_Target", i8 9, i8 16, !69, i8 0, i32 1, i8 4, i32 4, i8 0, !61}
!69 = !{i32 4}
!70 = !{i32 0, i64 1573176}
!71 = !{!72, !72, i64 0}
!72 = !{!"int", !73, i64 0}
!73 = !{!"omnipotent char", !74, i64 0}
!74 = !{!"Simple C/C++ TBAA"}
!75 = !{!76, !78, !80, !81}
!76 = distinct !{!76, !77, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!77 = distinct !{!77, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!78 = distinct !{!78, !79, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!79 = distinct !{!79, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!80 = distinct !{!80, !79, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!81 = distinct !{!81, !79, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!82 = distinct !{!82, !"dx.controlflow.hints", i32 1}
!83 = distinct !{!83, !"dx.controlflow.hints", i32 1}
!84 = distinct !{!84, !"dx.controlflow.hints", i32 1}
!85 = distinct !{!85, !"dx.controlflow.hints", i32 1}
!86 = distinct !{!86, !"dx.controlflow.hints", i32 1}
!87 = distinct !{!87, !"dx.controlflow.hints", i32 1}
!88 = distinct !{!88, !"dx.controlflow.hints", i32 1}
!89 = distinct !{!89, !"dx.controlflow.hints", i32 1}
!90 = distinct !{!90, !"dx.controlflow.hints", i32 1}
!91 = distinct !{!91, !"dx.controlflow.hints", i32 1}
!92 = distinct !{!92, !"dx.controlflow.hints", i32 1}
!93 = distinct !{!93, !"dx.controlflow.hints", i32 1}
