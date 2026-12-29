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
; shader hash: bfa12425cd15fe9b1772357934ea6512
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
; WhitePtSrv                        texture    byte         r/o      T3             t3     1
; SolidGBufferNormalRoughnessSRV    texture     f32          2d      T4             t4     1
; AerialPerspectiveTexture          texture     f32          3d      T5             t5     1
; AtmosphereTransmittanceCopiedTexture   texture     f32          2d      T6             t6     1
; BlurredSolid                      texture     f32          2d      T7             t7     1
; VolumetricFogTexture              texture     f32          3d      T8             t8     1
; RE_SceneColorTex                  texture     f32          2d      T9             t9     1
; DeferredTexturingTransformedBufferSRV   texture    byte         r/o     T10            t10     1
; Instances                         texture  struct         r/o     T11            t11     1
; CulledMeshlet                     texture  struct         r/o     T12            t12     1
; VisibilityBuffer                  texture     u32          2d     T13            t13     1
; MaterialID                        texture     f32          2d     T14            t14     1
; DeferredIndexSRV                  texture     u32          2d     T15            t15     1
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
  %2 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 15, i32 15, i32 0, i8 0 }, i32 15, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %3 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 14, i32 14, i32 0, i8 0 }, i32 14, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %4 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 13, i32 13, i32 0, i8 0 }, i32 13, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %5 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 12, i32 12, i32 0, i8 0 }, i32 12, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %6 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 11, i32 11, i32 0, i8 0 }, i32 11, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %7 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 10, i32 10, i32 0, i8 0 }, i32 10, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %8 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 0, i8 0 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %9 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 0 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %10 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 0 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %11 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 0 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %12 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 0 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %13 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 0 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %14 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 0 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %15 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 0 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %16 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 0 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %17 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind zeroinitializer, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %18 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 3 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %19 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %20 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 32, i8 3 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %21 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 32, i8 3 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %22 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 32, i8 3 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %23 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %24 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 2 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %25 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 2 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %26 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 2 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %27 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 2 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %28 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 2 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %29 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 2 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %30 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %31 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 2 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %32 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 2 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %33 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %34 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %24, %dx.types.ResourceProperties { i32 13, i32 144 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %35 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 13, i32 208 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %36 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 13, i32 720 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %37 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %27, %dx.types.ResourceProperties { i32 13, i32 784 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %38 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %28, %dx.types.ResourceProperties { i32 13, i32 16 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %39 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %29, %dx.types.ResourceProperties { i32 13, i32 96 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %40 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %30, %dx.types.ResourceProperties { i32 13, i32 4 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %41 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %31, %dx.types.ResourceProperties { i32 13, i32 32 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %42 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 13, i32 5216 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %43 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 13, i32 632 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %44 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %45 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %46 = call i32 @dx.op.sampleIndex.i32(i32 90)  ; SampleIndex()
  %47 = alloca [4 x i32], align 4
  %48 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %34, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %49 = extractvalue %dx.types.CBufRet.i32 %48, 0
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %91, label %51

; <label>:51                                      ; preds = %0
  %52 = call float @dx.op.unary.f32(i32 22, float %44)  ; Frc(value)
  %53 = call float @dx.op.unary.f32(i32 22, float %45)  ; Frc(value)
  %54 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %55 = extractvalue %dx.types.CBufRet.f32 %54, 2
  %56 = extractvalue %dx.types.CBufRet.f32 %54, 3
  %57 = fmul fast float %44, 2.000000e+00
  %58 = fmul fast float %57, %55
  %59 = fmul fast float %45, 2.000000e+00
  %60 = fmul fast float %59, %56
  %61 = call float @dx.op.unary.f32(i32 27, float %58)  ; Round_ni(value)
  %62 = call float @dx.op.unary.f32(i32 27, float %60)  ; Round_ni(value)
  %63 = extractvalue %dx.types.CBufRet.f32 %54, 0
  %64 = extractvalue %dx.types.CBufRet.f32 %54, 1
  %65 = fmul fast float %63, 5.000000e-01
  %66 = fmul fast float %64, 5.000000e-01
  %67 = fdiv fast float %44, %65
  %68 = fdiv fast float %45, %66
  %69 = fsub fast float -0.000000e+00, %67
  %70 = fsub fast float -0.000000e+00, %68
  %71 = fcmp fast oge float %67, %69
  %72 = fcmp fast oge float %68, %70
  %73 = call float @dx.op.unary.f32(i32 6, float %67)  ; FAbs(value)
  %74 = call float @dx.op.unary.f32(i32 6, float %68)  ; FAbs(value)
  %75 = call float @dx.op.unary.f32(i32 22, float %73)  ; Frc(value)
  %76 = call float @dx.op.unary.f32(i32 22, float %74)  ; Frc(value)
  %77 = fsub fast float -0.000000e+00, %75
  %78 = fsub fast float -0.000000e+00, %76
  %79 = select i1 %71, float %75, float %77
  %80 = select i1 %72, float %76, float %78
  %81 = fmul fast float %79, %65
  %82 = fmul fast float %80, %66
  %83 = call float @dx.op.unary.f32(i32 27, float %81)  ; Round_ni(value)
  %84 = call float @dx.op.unary.f32(i32 27, float %82)  ; Round_ni(value)
  %85 = fmul fast float %83, 2.000000e+00
  %86 = fmul fast float %84, 2.000000e+00
  %87 = fadd fast float %61, %52
  %88 = fadd fast float %87, %85
  %89 = fadd fast float %62, %53
  %90 = fadd fast float %89, %86
  br label %91

; <label>:91                                      ; preds = %51, %0
  %92 = phi float [ %88, %51 ], [ %44, %0 ]
  %93 = phi float [ %90, %51 ], [ %45, %0 ]
  %94 = extractvalue %dx.types.CBufRet.i32 %48, 1
  %95 = icmp eq i32 %94, 0
  br i1 %95, label %109, label %96

; <label>:96                                      ; preds = %91
  %97 = call float @dx.op.unary.f32(i32 27, float %92)  ; Round_ni(value)
  %98 = call float @dx.op.unary.f32(i32 27, float %93)  ; Round_ni(value)
  %99 = fmul fast float %97, 2.000000e+00
  %100 = fmul fast float %98, 2.000000e+00
  %101 = and i32 %46, 1
  %102 = icmp ne i32 %101, 0
  %103 = select i1 %102, float 1.500000e+00, float 5.000000e-01
  %104 = fadd float %103, %99
  %105 = and i32 %46, 2
  %106 = icmp ne i32 %105, 0
  %107 = select i1 %106, float 1.500000e+00, float 5.000000e-01
  %108 = fadd float %107, %100
  br label %109

; <label>:109                                     ; preds = %96, %91
  %110 = phi float [ %92, %91 ], [ %104, %96 ]
  %111 = phi float [ %93, %91 ], [ %108, %96 ]
  %112 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %113 = extractvalue %dx.types.CBufRet.f32 %112, 0
  %114 = extractvalue %dx.types.CBufRet.f32 %112, 1
  %115 = fadd fast float %113, -1.000000e+00
  %116 = fadd fast float %114, -1.000000e+00
  %117 = call float @dx.op.binary.f32(i32 36, float %110, float %115)  ; FMin(a,b)
  %118 = call float @dx.op.binary.f32(i32 36, float %111, float %116)  ; FMin(a,b)
  %119 = fptosi float %117 to i32
  %120 = fptosi float %118 to i32
  %121 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %4, %dx.types.ResourceProperties { i32 2, i32 517 })  ; AnnotateHandle(res,props)  resource: Texture2D<2xU32>
  %122 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %121, i32 0, i32 %119, i32 %120, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %123 = extractvalue %dx.types.ResRet.i32 %122, 0
  %124 = extractvalue %dx.types.ResRet.i32 %122, 1
  %125 = fptosi float %110 to i32
  %126 = fptosi float %111 to i32
  %127 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %2, %dx.types.ResourceProperties { i32 2, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture2D<U32>
  %128 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %127, i32 0, i32 %125, i32 %126, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %129 = extractvalue %dx.types.ResRet.i32 %128, 0
  %130 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %3, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %131 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %130, i32 0, i32 %119, i32 %120, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %132 = extractvalue %dx.types.ResRet.f32 %131, 0
  %133 = fmul fast float %132, 6.553500e+04
  %134 = call float @dx.op.unary.f32(i32 26, float %133)  ; Round_ne(value)
  %135 = fptoui float %134 to i32
  %136 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %137 = extractvalue %dx.types.CBufRet.i32 %136, 0
  %138 = icmp ne i32 %135, %137
  %139 = select i1 %138, i32 -1, i32 %123
  %140 = call i32 @dx.op.quadOp.i32(i32 123, i32 %139, i8 2)  ; QuadOp(value,op)
  %141 = call i32 @dx.op.quadOp.i32(i32 123, i32 %139, i8 1)  ; QuadOp(value,op)
  %142 = call i32 @dx.op.quadOp.i32(i32 123, i32 %139, i8 0)  ; QuadOp(value,op)
  %143 = call i32 @dx.op.binary.i32(i32 40, i32 %142, i32 %141)  ; UMin(a,b)
  %144 = call i32 @dx.op.binary.i32(i32 40, i32 %143, i32 %140)  ; UMin(a,b)
  %145 = call i32 @dx.op.quadOp.i32(i32 123, i32 %129, i8 2)  ; QuadOp(value,op)
  %146 = call i32 @dx.op.quadOp.i32(i32 123, i32 %129, i8 1)  ; QuadOp(value,op)
  %147 = call i32 @dx.op.quadOp.i32(i32 123, i32 %129, i8 0)  ; QuadOp(value,op)
  %148 = call i32 @dx.op.binary.i32(i32 40, i32 %147, i32 %146)  ; UMin(a,b)
  %149 = call i32 @dx.op.binary.i32(i32 40, i32 %148, i32 %145)  ; UMin(a,b)
  %150 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %139, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %151 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %129, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %152 = icmp eq i32 %139, -1
  %153 = select i1 %152, i32 %144, i32 %139
  %154 = select i1 %152, i32 %149, i32 %129
  %155 = icmp eq i32 %153, -1
  %156 = select i1 %155, i32 %150, i32 %153
  %157 = select i1 %155, i32 %151, i32 %154
  %158 = lshr i32 %156, 7
  %159 = and i32 %156, 127
  %160 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %5, %dx.types.ResourceProperties { i32 524, i32 8 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=8>
  %161 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %160, i32 %158, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %162 = extractvalue %dx.types.ResRet.i32 %161, 0
  %163 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %160, i32 %158, i32 4, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %164 = extractvalue %dx.types.ResRet.i32 %163, 0
  %165 = and i32 %162, 16777215
  %166 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %167 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %166, i32 %165, i32 48, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %168 = extractvalue %dx.types.ResRet.i32 %167, 0
  %169 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %166, i32 %165, i32 52, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %170 = extractvalue %dx.types.ResRet.i32 %169, 0
  %171 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %166, i32 %165, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %172 = extractvalue %dx.types.ResRet.i32 %171, 0
  %173 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %168, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %174 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %173, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %175 = shl i32 %164, 2
  %176 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %175, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %177 = extractvalue %dx.types.ResRet.i32 %176, 3
  %178 = lshr i32 %177, 16
  %179 = and i32 %178, 255
  %180 = add nuw nsw i32 %179, 1
  %181 = lshr i32 %180, 1
  %182 = shl nuw nsw i32 %181, 4
  %183 = add i32 %182, %170
  %184 = lshr i32 %183, 4
  %185 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %186 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %185, i32 %184, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %187 = extractvalue %dx.types.ResRet.i32 %186, 0
  %188 = extractvalue %dx.types.ResRet.i32 %186, 2
  %189 = and i32 %178, 1
  %190 = icmp ne i32 %189, 0
  %191 = select i1 %190, i32 %187, i32 %188
  %192 = bitcast i32 %124 to float
  %193 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %194 = extractvalue %dx.types.CBufRet.f32 %193, 2
  %195 = extractvalue %dx.types.CBufRet.f32 %193, 3
  %196 = fmul fast float %110, 2.000000e+00
  %197 = fmul fast float %196, %194
  %198 = fmul fast float %111, 2.000000e+00
  %199 = fmul fast float %198, %195
  %200 = fadd fast float %197, -1.000000e+00
  %201 = fsub fast float 1.000000e+00, %199
  %202 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %203 = extractvalue %dx.types.CBufRet.f32 %202, 0
  %204 = extractvalue %dx.types.CBufRet.f32 %202, 1
  %205 = extractvalue %dx.types.CBufRet.f32 %202, 2
  %206 = extractvalue %dx.types.CBufRet.f32 %202, 3
  %207 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %208 = extractvalue %dx.types.CBufRet.f32 %207, 0
  %209 = extractvalue %dx.types.CBufRet.f32 %207, 1
  %210 = extractvalue %dx.types.CBufRet.f32 %207, 2
  %211 = extractvalue %dx.types.CBufRet.f32 %207, 3
  %212 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %213 = extractvalue %dx.types.CBufRet.f32 %212, 0
  %214 = extractvalue %dx.types.CBufRet.f32 %212, 1
  %215 = extractvalue %dx.types.CBufRet.f32 %212, 2
  %216 = extractvalue %dx.types.CBufRet.f32 %212, 3
  %217 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %218 = extractvalue %dx.types.CBufRet.f32 %217, 0
  %219 = extractvalue %dx.types.CBufRet.f32 %217, 1
  %220 = extractvalue %dx.types.CBufRet.f32 %217, 2
  %221 = extractvalue %dx.types.CBufRet.f32 %217, 3
  %222 = fmul fast float %200, %203
  %223 = call float @dx.op.tertiary.f32(i32 46, float %201, float %208, float %222)  ; FMad(a,b,c)
  %224 = call float @dx.op.tertiary.f32(i32 46, float %192, float %213, float %223)  ; FMad(a,b,c)
  %225 = fadd fast float %224, %218
  %226 = fmul fast float %200, %204
  %227 = call float @dx.op.tertiary.f32(i32 46, float %201, float %209, float %226)  ; FMad(a,b,c)
  %228 = call float @dx.op.tertiary.f32(i32 46, float %192, float %214, float %227)  ; FMad(a,b,c)
  %229 = fadd fast float %228, %219
  %230 = fmul fast float %200, %205
  %231 = call float @dx.op.tertiary.f32(i32 46, float %201, float %210, float %230)  ; FMad(a,b,c)
  %232 = call float @dx.op.tertiary.f32(i32 46, float %192, float %215, float %231)  ; FMad(a,b,c)
  %233 = fadd fast float %232, %220
  %234 = fmul fast float %200, %206
  %235 = call float @dx.op.tertiary.f32(i32 46, float %201, float %211, float %234)  ; FMad(a,b,c)
  %236 = call float @dx.op.tertiary.f32(i32 46, float %192, float %216, float %235)  ; FMad(a,b,c)
  %237 = fadd fast float %236, %221
  %238 = fdiv fast float 1.000000e+00, %237
  %239 = fmul fast float %238, %225
  %240 = fmul fast float %238, %229
  %241 = fmul fast float %238, %233
  %242 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %243 = extractvalue %dx.types.CBufRet.f32 %242, 3
  %244 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %245 = extractvalue %dx.types.CBufRet.f32 %244, 3
  %246 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %247 = extractvalue %dx.types.CBufRet.f32 %246, 3
  %248 = fsub fast float %239, %243
  %249 = fsub fast float %240, %245
  %250 = fsub fast float %241, %247
  %251 = call float @dx.op.dot3.f32(i32 55, float %248, float %249, float %250, float %248, float %249, float %250)  ; Dot3(ax,ay,az,bx,by,bz)
  %252 = call float @dx.op.unary.f32(i32 25, float %251)  ; Rsqrt(value)
  %253 = fmul fast float %252, %248
  %254 = fmul fast float %252, %249
  %255 = fmul fast float %250, %252
  %256 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %175, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %257 = extractvalue %dx.types.ResRet.i32 %256, 3
  %258 = add i32 %175, 16
  %259 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %258, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %260 = extractvalue %dx.types.ResRet.i32 %259, 3
  %261 = and i32 %257, 255
  %262 = lshr i32 %257, 8
  %263 = and i32 %262, 255
  %264 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %265 = extractvalue %dx.types.CBufRet.f32 %264, 2
  %266 = extractvalue %dx.types.CBufRet.f32 %264, 3
  %267 = fmul fast float %196, %265
  %268 = fmul fast float %198, %266
  %269 = add i32 %175, 32
  %270 = mul nuw nsw i32 %159, 3
  %271 = add i32 %269, %270
  %272 = and i32 %271, -4
  %273 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %272, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %274 = extractvalue %dx.types.ResRet.i32 %273, 0
  %275 = extractvalue %dx.types.ResRet.i32 %273, 1
  %276 = shl i32 %271, 3
  %277 = and i32 %276, 24
  %278 = lshr i32 %274, %277
  %279 = and i32 %278, 127
  %280 = add i32 %271, 1
  %281 = and i32 %280, 3
  %282 = icmp eq i32 %281, 0
  %283 = select i1 %282, i32 %275, i32 %274
  %284 = shl nuw nsw i32 %281, 3
  %285 = lshr i32 %283, %284
  %286 = and i32 %285, 127
  %287 = add i32 %271, 2
  %288 = and i32 %287, 3
  %289 = icmp eq i32 %288, 0
  %290 = select i1 %289, i32 %275, i32 %283
  %291 = shl nuw nsw i32 %288, 3
  %292 = lshr i32 %290, %291
  %293 = and i32 %292, 127
  %294 = mul nuw nsw i32 %263, 3
  %295 = add nuw nsw i32 %294, 3
  %296 = and i32 %295, 2044
  %297 = mul i32 %157, 48
  %298 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %299 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %298, i32 %297, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %300 = extractvalue %dx.types.ResRet.i32 %299, 0
  %301 = extractvalue %dx.types.ResRet.i32 %299, 1
  %302 = extractvalue %dx.types.ResRet.i32 %299, 2
  %303 = extractvalue %dx.types.ResRet.i32 %299, 3
  %304 = and i32 %300, 65535
  %305 = call float @dx.op.legacyF16ToF32(i32 131, i32 %304)  ; LegacyF16ToF32(value)
  %306 = lshr i32 %300, 16
  %307 = call float @dx.op.legacyF16ToF32(i32 131, i32 %306)  ; LegacyF16ToF32(value)
  %308 = bitcast i32 %301 to float
  %309 = shl i32 %302, 6
  %310 = and i32 %309, 65472
  %311 = call float @dx.op.legacyF16ToF32(i32 131, i32 %310)  ; LegacyF16ToF32(value)
  %312 = lshr i32 %302, 4
  %313 = and i32 %312, 65472
  %314 = call float @dx.op.legacyF16ToF32(i32 131, i32 %313)  ; LegacyF16ToF32(value)
  %315 = lshr i32 %302, 20
  %316 = shl nuw nsw i32 %315, 4
  %317 = call float @dx.op.legacyF16ToF32(i32 131, i32 %316)  ; LegacyF16ToF32(value)
  %318 = fadd fast float %311, %305
  %319 = fadd fast float %314, %307
  %320 = fadd fast float %317, %308
  %321 = and i32 %303, 1023
  %322 = uitofp i32 %321 to float
  %323 = lshr i32 %303, 10
  %324 = and i32 %323, 1023
  %325 = uitofp i32 %324 to float
  %326 = lshr i32 %303, 20
  %327 = uitofp i32 %326 to float
  %328 = fadd fast float %322, -5.120000e+02
  %329 = fadd fast float %325, -5.120000e+02
  %330 = fadd fast float %327, -5.120000e+02
  %331 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %332 = extractvalue %dx.types.CBufRet.f32 %331, 3
  %333 = fsub fast float %308, %332
  %334 = extractvalue %dx.types.CBufRet.f32 %331, 1
  %335 = fdiv fast float %333, %334
  %336 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %337 = extractvalue %dx.types.CBufRet.f32 %336, 2
  %338 = fmul fast float %337, %335
  %339 = fsub fast float %305, %338
  %340 = extractvalue %dx.types.CBufRet.f32 %336, 0
  %341 = fdiv fast float %339, %340
  %342 = extractvalue %dx.types.CBufRet.f32 %336, 3
  %343 = fmul fast float %342, %335
  %344 = fsub fast float %307, %343
  %345 = extractvalue %dx.types.CBufRet.f32 %336, 1
  %346 = fdiv fast float %344, %345
  %347 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %348 = extractvalue %dx.types.CBufRet.f32 %347, 0
  %349 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %350 = extractvalue %dx.types.CBufRet.f32 %349, 0
  %351 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %352 = extractvalue %dx.types.CBufRet.f32 %351, 0
  %353 = extractvalue %dx.types.CBufRet.f32 %347, 1
  %354 = extractvalue %dx.types.CBufRet.f32 %349, 1
  %355 = extractvalue %dx.types.CBufRet.f32 %351, 1
  %356 = extractvalue %dx.types.CBufRet.f32 %347, 2
  %357 = extractvalue %dx.types.CBufRet.f32 %349, 2
  %358 = extractvalue %dx.types.CBufRet.f32 %351, 2
  %359 = extractvalue %dx.types.CBufRet.f32 %347, 3
  %360 = extractvalue %dx.types.CBufRet.f32 %349, 3
  %361 = extractvalue %dx.types.CBufRet.f32 %351, 3
  %362 = fmul fast float %348, %341
  %363 = call float @dx.op.tertiary.f32(i32 46, float %346, float %353, float %362)  ; FMad(a,b,c)
  %364 = call float @dx.op.tertiary.f32(i32 46, float %335, float %356, float %363)  ; FMad(a,b,c)
  %365 = fadd fast float %364, %359
  %366 = fmul fast float %350, %341
  %367 = call float @dx.op.tertiary.f32(i32 46, float %346, float %354, float %366)  ; FMad(a,b,c)
  %368 = call float @dx.op.tertiary.f32(i32 46, float %335, float %357, float %367)  ; FMad(a,b,c)
  %369 = fadd fast float %368, %360
  %370 = fmul fast float %352, %341
  %371 = call float @dx.op.tertiary.f32(i32 46, float %346, float %355, float %370)  ; FMad(a,b,c)
  %372 = call float @dx.op.tertiary.f32(i32 46, float %335, float %358, float %371)  ; FMad(a,b,c)
  %373 = fadd fast float %372, %361
  %374 = add i32 %297, 16
  %375 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %298, i32 %374, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %376 = extractvalue %dx.types.ResRet.i32 %375, 0
  %377 = extractvalue %dx.types.ResRet.i32 %375, 1
  %378 = extractvalue %dx.types.ResRet.i32 %375, 2
  %379 = extractvalue %dx.types.ResRet.i32 %375, 3
  %380 = and i32 %376, 65535
  %381 = call float @dx.op.legacyF16ToF32(i32 131, i32 %380)  ; LegacyF16ToF32(value)
  %382 = lshr i32 %376, 16
  %383 = call float @dx.op.legacyF16ToF32(i32 131, i32 %382)  ; LegacyF16ToF32(value)
  %384 = bitcast i32 %377 to float
  %385 = shl i32 %378, 6
  %386 = and i32 %385, 65472
  %387 = call float @dx.op.legacyF16ToF32(i32 131, i32 %386)  ; LegacyF16ToF32(value)
  %388 = lshr i32 %378, 4
  %389 = and i32 %388, 65472
  %390 = call float @dx.op.legacyF16ToF32(i32 131, i32 %389)  ; LegacyF16ToF32(value)
  %391 = lshr i32 %378, 20
  %392 = shl nuw nsw i32 %391, 4
  %393 = call float @dx.op.legacyF16ToF32(i32 131, i32 %392)  ; LegacyF16ToF32(value)
  %394 = fadd fast float %387, %381
  %395 = fadd fast float %390, %383
  %396 = fadd fast float %393, %384
  %397 = and i32 %379, 1023
  %398 = uitofp i32 %397 to float
  %399 = lshr i32 %379, 10
  %400 = and i32 %399, 1023
  %401 = uitofp i32 %400 to float
  %402 = lshr i32 %379, 20
  %403 = uitofp i32 %402 to float
  %404 = fadd fast float %398, -5.120000e+02
  %405 = fadd fast float %401, -5.120000e+02
  %406 = fadd fast float %403, -5.120000e+02
  %407 = fsub fast float %384, %332
  %408 = fdiv fast float %407, %334
  %409 = fmul fast float %337, %408
  %410 = fsub fast float %381, %409
  %411 = fdiv fast float %410, %340
  %412 = fmul fast float %342, %408
  %413 = fsub fast float %383, %412
  %414 = fdiv fast float %413, %345
  %415 = fmul fast float %348, %411
  %416 = call float @dx.op.tertiary.f32(i32 46, float %414, float %353, float %415)  ; FMad(a,b,c)
  %417 = call float @dx.op.tertiary.f32(i32 46, float %408, float %356, float %416)  ; FMad(a,b,c)
  %418 = fadd fast float %417, %359
  %419 = fmul fast float %350, %411
  %420 = call float @dx.op.tertiary.f32(i32 46, float %414, float %354, float %419)  ; FMad(a,b,c)
  %421 = call float @dx.op.tertiary.f32(i32 46, float %408, float %357, float %420)  ; FMad(a,b,c)
  %422 = fadd fast float %421, %360
  %423 = fmul fast float %352, %411
  %424 = call float @dx.op.tertiary.f32(i32 46, float %414, float %355, float %423)  ; FMad(a,b,c)
  %425 = call float @dx.op.tertiary.f32(i32 46, float %408, float %358, float %424)  ; FMad(a,b,c)
  %426 = fadd fast float %425, %361
  %427 = add i32 %297, 32
  %428 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %298, i32 %427, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %429 = extractvalue %dx.types.ResRet.i32 %428, 0
  %430 = extractvalue %dx.types.ResRet.i32 %428, 1
  %431 = extractvalue %dx.types.ResRet.i32 %428, 2
  %432 = extractvalue %dx.types.ResRet.i32 %428, 3
  %433 = and i32 %429, 65535
  %434 = call float @dx.op.legacyF16ToF32(i32 131, i32 %433)  ; LegacyF16ToF32(value)
  %435 = lshr i32 %429, 16
  %436 = call float @dx.op.legacyF16ToF32(i32 131, i32 %435)  ; LegacyF16ToF32(value)
  %437 = bitcast i32 %430 to float
  %438 = shl i32 %431, 6
  %439 = and i32 %438, 65472
  %440 = call float @dx.op.legacyF16ToF32(i32 131, i32 %439)  ; LegacyF16ToF32(value)
  %441 = lshr i32 %431, 4
  %442 = and i32 %441, 65472
  %443 = call float @dx.op.legacyF16ToF32(i32 131, i32 %442)  ; LegacyF16ToF32(value)
  %444 = lshr i32 %431, 20
  %445 = shl nuw nsw i32 %444, 4
  %446 = call float @dx.op.legacyF16ToF32(i32 131, i32 %445)  ; LegacyF16ToF32(value)
  %447 = fadd fast float %440, %434
  %448 = fadd fast float %443, %436
  %449 = fadd fast float %446, %437
  %450 = and i32 %432, 1023
  %451 = uitofp i32 %450 to float
  %452 = lshr i32 %432, 10
  %453 = and i32 %452, 1023
  %454 = uitofp i32 %453 to float
  %455 = lshr i32 %432, 20
  %456 = uitofp i32 %455 to float
  %457 = fadd fast float %451, -5.120000e+02
  %458 = fadd fast float %454, -5.120000e+02
  %459 = fadd fast float %456, -5.120000e+02
  %460 = fsub fast float %437, %332
  %461 = fdiv fast float %460, %334
  %462 = fmul fast float %337, %461
  %463 = fsub fast float %434, %462
  %464 = fdiv fast float %463, %340
  %465 = fmul fast float %342, %461
  %466 = fsub fast float %436, %465
  %467 = fdiv fast float %466, %345
  %468 = fmul fast float %348, %464
  %469 = call float @dx.op.tertiary.f32(i32 46, float %467, float %353, float %468)  ; FMad(a,b,c)
  %470 = call float @dx.op.tertiary.f32(i32 46, float %461, float %356, float %469)  ; FMad(a,b,c)
  %471 = fadd fast float %470, %359
  %472 = fmul fast float %350, %464
  %473 = call float @dx.op.tertiary.f32(i32 46, float %467, float %354, float %472)  ; FMad(a,b,c)
  %474 = call float @dx.op.tertiary.f32(i32 46, float %461, float %357, float %473)  ; FMad(a,b,c)
  %475 = fadd fast float %474, %360
  %476 = fmul fast float %352, %464
  %477 = call float @dx.op.tertiary.f32(i32 46, float %467, float %355, float %476)  ; FMad(a,b,c)
  %478 = call float @dx.op.tertiary.f32(i32 46, float %461, float %358, float %477)  ; FMad(a,b,c)
  %479 = fadd fast float %478, %361
  %480 = fadd fast float %267, -1.000000e+00
  %481 = fsub fast float 1.000000e+00, %268
  %482 = fdiv fast float 1.000000e+00, %308
  %483 = fdiv fast float 1.000000e+00, %384
  %484 = fdiv fast float 1.000000e+00, %437
  %485 = fmul fast float %482, %305
  %486 = fmul fast float %482, %307
  %487 = fmul fast float %483, %381
  %488 = fmul fast float %483, %383
  %489 = fmul fast float %484, %434
  %490 = fmul fast float %484, %436
  %491 = fsub fast float %489, %487
  %492 = fsub fast float %490, %488
  %493 = fsub fast float %485, %487
  %494 = fsub fast float %486, %488
  %495 = fmul fast float %491, %494
  %496 = fmul fast float %492, %493
  %497 = fsub fast float %495, %496
  %498 = fdiv fast float 1.000000e+00, %497
  %499 = fsub fast float %488, %490
  %500 = fsub fast float %490, %486
  %501 = fmul fast float %498, %482
  %502 = fmul fast float %501, %499
  %503 = fmul fast float %498, %483
  %504 = fmul fast float %503, %500
  %505 = fmul fast float %498, %484
  %506 = fmul fast float %505, %494
  %507 = fsub fast float %485, %489
  %508 = fsub fast float %487, %485
  %509 = fmul fast float %501, %491
  %510 = fmul fast float %503, %507
  %511 = fmul fast float %505, %508
  %512 = call float @dx.op.dot3.f32(i32 55, float %502, float %504, float %506, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %513 = call float @dx.op.dot3.f32(i32 55, float %509, float %510, float %511, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %514 = fsub fast float %480, %485
  %515 = fsub fast float %481, %486
  %516 = fsub fast float %480, %487
  %517 = fsub fast float %481, %488
  %518 = fsub fast float %480, %489
  %519 = fsub fast float %481, %490
  %520 = call float @dx.op.unary.f32(i32 6, float %514)  ; FAbs(value)
  %521 = call float @dx.op.unary.f32(i32 6, float %515)  ; FAbs(value)
  %522 = fadd fast float %521, %520
  %523 = call float @dx.op.unary.f32(i32 6, float %516)  ; FAbs(value)
  %524 = call float @dx.op.unary.f32(i32 6, float %517)  ; FAbs(value)
  %525 = fadd fast float %524, %523
  %526 = call float @dx.op.unary.f32(i32 6, float %518)  ; FAbs(value)
  %527 = call float @dx.op.unary.f32(i32 6, float %519)  ; FAbs(value)
  %528 = fadd fast float %527, %526
  %529 = fcmp fast olt float %522, %525
  %530 = fcmp fast olt float %522, %528
  %531 = and i1 %529, %530
  br i1 %531, label %535, label %532

; <label>:532                                     ; preds = %109
  %533 = fcmp fast olt float %525, %528
  br i1 %533, label %535, label %534

; <label>:534                                     ; preds = %532
  br label %535

; <label>:535                                     ; preds = %534, %532, %109
  %536 = phi float [ 0.000000e+00, %534 ], [ %482, %109 ], [ 0.000000e+00, %532 ]
  %537 = phi float [ 0.000000e+00, %534 ], [ 0.000000e+00, %109 ], [ %483, %532 ]
  %538 = phi float [ %484, %534 ], [ 0.000000e+00, %109 ], [ 0.000000e+00, %532 ]
  %539 = phi float [ %489, %534 ], [ %485, %109 ], [ %487, %532 ]
  %540 = phi float [ %490, %534 ], [ %486, %109 ], [ %488, %532 ]
  %541 = fsub float %481, %540
  %542 = fsub float %480, %539
  %543 = call float @dx.op.dot3.f32(i32 55, float %536, float %537, float %538, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %544 = fmul fast float %542, %512
  %545 = fadd fast float %543, %544
  %546 = fmul fast float %541, %513
  %547 = fadd fast float %545, %546
  %548 = fdiv fast float 1.000000e+00, %547
  %549 = fmul fast float %542, %502
  %550 = fadd fast float %549, %536
  %551 = fmul fast float %541, %509
  %552 = fadd fast float %550, %551
  %553 = fmul fast float %552, %548
  %554 = fmul fast float %542, %504
  %555 = fadd fast float %554, %537
  %556 = fmul fast float %541, %510
  %557 = fadd fast float %555, %556
  %558 = fmul fast float %557, %548
  %559 = fmul fast float %542, %506
  %560 = fadd fast float %559, %538
  %561 = fmul fast float %541, %511
  %562 = fadd fast float %560, %561
  %563 = fmul fast float %562, %548
  %564 = fsub fast float %417, %364
  %565 = fsub fast float %421, %368
  %566 = fsub fast float %425, %372
  %567 = fptrunc float %564 to half
  %568 = fptrunc float %565 to half
  %569 = fptrunc float %566 to half
  %570 = fsub fast float %470, %364
  %571 = fsub fast float %474, %368
  %572 = fsub fast float %478, %372
  %573 = fptrunc float %570 to half
  %574 = fptrunc float %571 to half
  %575 = fptrunc float %572 to half
  %576 = call float @dx.op.dot3.f32(i32 55, float %365, float %418, float %471, float %553, float %558, float %563)  ; Dot3(ax,ay,az,bx,by,bz)
  %577 = call float @dx.op.dot3.f32(i32 55, float %369, float %422, float %475, float %553, float %558, float %563)  ; Dot3(ax,ay,az,bx,by,bz)
  %578 = call float @dx.op.dot3.f32(i32 55, float %373, float %426, float %479, float %553, float %558, float %563)  ; Dot3(ax,ay,az,bx,by,bz)
  %579 = and i32 %260, 12288
  %580 = icmp eq i32 %579, 0
  br i1 %580, label %581, label %585

; <label>:581                                     ; preds = %535
  %582 = mul nuw nsw i32 %261, 6
  %583 = add nuw nsw i32 %582, 2
  %584 = and i32 %583, 4092
  br label %593

; <label>:585                                     ; preds = %535
  %586 = icmp eq i32 %579, 4096
  br i1 %586, label %587, label %589

; <label>:587                                     ; preds = %585
  %588 = shl nuw nsw i32 %261, 2
  br label %593

; <label>:589                                     ; preds = %585
  %590 = mul nuw nsw i32 %261, 3
  %591 = add nuw nsw i32 %590, 3
  %592 = and i32 %591, 2044
  br label %593

; <label>:593                                     ; preds = %589, %587, %581
  %594 = phi i32 [ %584, %581 ], [ %588, %587 ], [ %592, %589 ]
  %595 = fmul fast float %553, %328
  %596 = fmul fast float %553, %329
  %597 = fmul fast float %553, %330
  %598 = fmul fast float %558, %404
  %599 = fmul fast float %558, %405
  %600 = fmul fast float %558, %406
  %601 = fmul fast float %563, %457
  %602 = fmul fast float %563, %458
  %603 = fmul fast float %563, %459
  %604 = fadd fast float %601, %595
  %605 = fadd fast float %604, %598
  %606 = fmul fast float %605, 0x3F60080400000000
  %607 = fadd fast float %602, %596
  %608 = fadd fast float %607, %599
  %609 = fmul fast float %608, 0x3F60080400000000
  %610 = fadd fast float %603, %597
  %611 = fadd fast float %610, %600
  %612 = fmul fast float %611, 0x3F60080400000000
  %613 = fmul fast float %553, %318
  %614 = fmul fast float %553, %319
  %615 = fmul fast float %553, %320
  %616 = fmul fast float %558, %394
  %617 = fmul fast float %558, %395
  %618 = fmul fast float %558, %396
  %619 = fadd fast float %613, %616
  %620 = fadd fast float %614, %617
  %621 = fadd fast float %615, %618
  %622 = fmul fast float %563, %447
  %623 = fmul fast float %563, %448
  %624 = fmul fast float %563, %449
  %625 = fadd fast float %619, %622
  %626 = fadd fast float %620, %623
  %627 = fadd fast float %621, %624
  %628 = fdiv fast float %625, %627
  %629 = fdiv fast float %626, %627
  %630 = fsub fast float 1.000000e+00, %267
  %631 = fadd fast float %630, %628
  %632 = fadd fast float %268, -1.000000e+00
  %633 = fadd fast float %632, %629
  %634 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %635 = extractvalue %dx.types.CBufRet.f32 %634, 0
  %636 = extractvalue %dx.types.CBufRet.f32 %634, 1
  %637 = fadd fast float %631, %635
  %638 = fadd fast float %633, %636
  %639 = and i32 %260, 1
  %640 = icmp ne i32 %639, 0
  %641 = shl nuw nsw i32 %261, 2
  %642 = select i1 %640, i32 4, i32 %641
  %643 = add i32 %642, %269
  %644 = add i32 %643, %296
  %645 = add i32 %644, %594
  %646 = and i32 %260, 49152
  %647 = icmp eq i32 %646, 32768
  br i1 %647, label %648, label %692

; <label>:648                                     ; preds = %593
  %649 = add nuw nsw i32 %261, 31
  %650 = lshr i32 %649, 5
  %651 = bitcast [4 x i32]* %47 to i8*
  call void @llvm.lifetime.start(i64 16, i8* %651) #0, !noalias !66
  %652 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %645, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %653 = extractvalue %dx.types.ResRet.i32 %652, 0
  %654 = extractvalue %dx.types.ResRet.i32 %652, 1
  %655 = extractvalue %dx.types.ResRet.i32 %652, 2
  %656 = extractvalue %dx.types.ResRet.i32 %652, 3
  %657 = getelementptr inbounds [4 x i32], [4 x i32]* %47, i32 0, i32 0
  store i32 %653, i32* %657, align 4
  %658 = getelementptr inbounds [4 x i32], [4 x i32]* %47, i32 0, i32 1
  store i32 %654, i32* %658, align 4
  %659 = getelementptr inbounds [4 x i32], [4 x i32]* %47, i32 0, i32 2
  store i32 %655, i32* %659, align 4
  %660 = getelementptr inbounds [4 x i32], [4 x i32]* %47, i32 0, i32 3
  store i32 %656, i32* %660, align 4
  %661 = lshr i32 %279, 5
  %662 = getelementptr [4 x i32], [4 x i32]* %47, i32 0, i32 %661
  %663 = load i32, i32* %662, align 4, !tbaa !73, !noalias !66
  %664 = and i32 %278, 31
  %665 = shl i32 1, %664
  %666 = and i32 %663, %665
  %667 = icmp ne i32 %666, 0
  %668 = fsub fast float -0.000000e+00, %553
  %669 = select i1 %667, float %668, float %553
  %670 = lshr i32 %286, 5
  %671 = getelementptr [4 x i32], [4 x i32]* %47, i32 0, i32 %670
  %672 = load i32, i32* %671, align 4, !tbaa !73, !noalias !66
  %673 = and i32 %285, 31
  %674 = shl i32 1, %673
  %675 = and i32 %672, %674
  %676 = icmp ne i32 %675, 0
  %677 = fsub fast float -0.000000e+00, %558
  %678 = select i1 %676, float %677, float %558
  %679 = fadd fast float %678, %669
  %680 = lshr i32 %293, 5
  %681 = getelementptr [4 x i32], [4 x i32]* %47, i32 0, i32 %680
  %682 = load i32, i32* %681, align 4, !tbaa !73, !noalias !66
  %683 = and i32 %292, 31
  %684 = shl i32 1, %683
  %685 = and i32 %682, %684
  %686 = icmp ne i32 %685, 0
  %687 = fsub fast float -0.000000e+00, %563
  %688 = select i1 %686, float %687, float %563
  %689 = fadd fast float %679, %688
  %690 = shl nuw nsw i32 %650, 2
  %691 = add i32 %645, %690
  call void @llvm.lifetime.end(i64 16, i8* %651) #0, !noalias !66
  br label %695

; <label>:692                                     ; preds = %593
  %693 = icmp ne i32 %646, 0
  %694 = select i1 %693, float -1.000000e+00, float 1.000000e+00
  br label %695

; <label>:695                                     ; preds = %692, %648
  %696 = phi i32 [ %691, %648 ], [ %645, %692 ]
  %697 = phi float [ %689, %648 ], [ %694, %692 ]
  %698 = fpext half %567 to float
  %699 = fpext half %568 to float
  %700 = fpext half %569 to float
  %701 = and i32 %260, 2
  %702 = icmp eq i32 %701, 0
  br i1 %702, label %711, label %703

; <label>:703                                     ; preds = %695
  %704 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %696, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %705 = extractvalue %dx.types.ResRet.i32 %704, 0
  %706 = and i32 %705, 65535
  %707 = call float @dx.op.legacyF16ToF32(i32 131, i32 %706)  ; LegacyF16ToF32(value)
  %708 = lshr i32 %705, 16
  %709 = call float @dx.op.legacyF16ToF32(i32 131, i32 %708)  ; LegacyF16ToF32(value)
  %710 = add i32 %696, 4
  br label %779

; <label>:711                                     ; preds = %695
  %712 = shl nuw nsw i32 %279, 2
  %713 = add i32 %696, %712
  %714 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %713, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %715 = extractvalue %dx.types.ResRet.i32 %714, 0
  %716 = and i32 %715, 65535
  %717 = call float @dx.op.legacyF16ToF32(i32 131, i32 %716)  ; LegacyF16ToF32(value)
  %718 = lshr i32 %715, 16
  %719 = call float @dx.op.legacyF16ToF32(i32 131, i32 %718)  ; LegacyF16ToF32(value)
  %720 = shl nuw nsw i32 %286, 2
  %721 = add i32 %696, %720
  %722 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %721, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %723 = extractvalue %dx.types.ResRet.i32 %722, 0
  %724 = and i32 %723, 65535
  %725 = call float @dx.op.legacyF16ToF32(i32 131, i32 %724)  ; LegacyF16ToF32(value)
  %726 = lshr i32 %723, 16
  %727 = call float @dx.op.legacyF16ToF32(i32 131, i32 %726)  ; LegacyF16ToF32(value)
  %728 = shl nuw nsw i32 %293, 2
  %729 = add i32 %696, %728
  %730 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %729, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %731 = extractvalue %dx.types.ResRet.i32 %730, 0
  %732 = and i32 %731, 65535
  %733 = call float @dx.op.legacyF16ToF32(i32 131, i32 %732)  ; LegacyF16ToF32(value)
  %734 = lshr i32 %731, 16
  %735 = call float @dx.op.legacyF16ToF32(i32 131, i32 %734)  ; LegacyF16ToF32(value)
  %736 = fsub fast float %725, %717
  %737 = fsub fast float %733, %717
  %738 = fsub fast float %727, %719
  %739 = fsub fast float %735, %719
  %740 = fmul fast float %739, %736
  %741 = fmul fast float %737, %738
  %742 = fsub fast float %740, %741
  %743 = fdiv fast float 1.000000e+00, %742
  %744 = fmul fast float %739, %743
  %745 = fmul fast float %738, %743
  %746 = fsub fast float -0.000000e+00, %745
  %747 = call float @dx.op.unary.f32(i32 6, float %746)  ; FAbs(value)
  %748 = call float @dx.op.unary.f32(i32 6, float %744)  ; FAbs(value)
  %749 = call float @dx.op.binary.f32(i32 35, float %748, float %747)  ; FMax(a,b)
  %750 = fcmp fast ogt float %749, 0x3F50624DE0000000
  br i1 %750, label %751, label %764

; <label>:751                                     ; preds = %711
  %752 = fpext half %573 to float
  %753 = fpext half %574 to float
  %754 = fpext half %575 to float
  %755 = fmul fast float %752, %746
  %756 = fmul fast float %753, %746
  %757 = fmul fast float %754, %746
  %758 = fmul fast float %744, %698
  %759 = fmul fast float %744, %699
  %760 = fmul fast float %744, %700
  %761 = fadd fast float %758, %755
  %762 = fadd fast float %759, %756
  %763 = fadd fast float %760, %757
  br label %764

; <label>:764                                     ; preds = %751, %711
  %765 = phi float [ %761, %751 ], [ %698, %711 ]
  %766 = phi float [ %762, %751 ], [ %699, %711 ]
  %767 = phi float [ %763, %751 ], [ %700, %711 ]
  %768 = fmul fast float %717, %553
  %769 = fmul fast float %719, %553
  %770 = fmul fast float %725, %558
  %771 = fmul fast float %727, %558
  %772 = fadd fast float %770, %768
  %773 = fadd fast float %771, %769
  %774 = fmul fast float %733, %563
  %775 = fmul fast float %735, %563
  %776 = fadd fast float %772, %774
  %777 = fadd fast float %773, %775
  %778 = add i32 %696, %641
  br label %779

; <label>:779                                     ; preds = %764, %703
  %780 = phi i32 [ %710, %703 ], [ %778, %764 ]
  %781 = phi float [ %698, %703 ], [ %765, %764 ]
  %782 = phi float [ %699, %703 ], [ %766, %764 ]
  %783 = phi float [ %700, %703 ], [ %767, %764 ]
  %784 = phi float [ %707, %703 ], [ %776, %764 ]
  %785 = phi float [ %709, %703 ], [ %777, %764 ]
  %786 = and i32 %260, 512
  %787 = icmp eq i32 %786, 0
  br i1 %787, label %833, label %788

; <label>:788                                     ; preds = %779
  %789 = and i32 %260, 4
  %790 = icmp eq i32 %789, 0
  br i1 %790, label %798, label %791

; <label>:791                                     ; preds = %788
  %792 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %780, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %793 = extractvalue %dx.types.ResRet.i32 %792, 0
  %794 = and i32 %793, 65535
  %795 = call float @dx.op.legacyF16ToF32(i32 131, i32 %794)  ; LegacyF16ToF32(value)
  %796 = lshr i32 %793, 16
  %797 = call float @dx.op.legacyF16ToF32(i32 131, i32 %796)  ; LegacyF16ToF32(value)
  br label %833

; <label>:798                                     ; preds = %788
  %799 = shl nuw nsw i32 %279, 2
  %800 = add i32 %780, %799
  %801 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %800, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %802 = extractvalue %dx.types.ResRet.i32 %801, 0
  %803 = and i32 %802, 65535
  %804 = call float @dx.op.legacyF16ToF32(i32 131, i32 %803)  ; LegacyF16ToF32(value)
  %805 = lshr i32 %802, 16
  %806 = call float @dx.op.legacyF16ToF32(i32 131, i32 %805)  ; LegacyF16ToF32(value)
  %807 = shl nuw nsw i32 %286, 2
  %808 = add i32 %780, %807
  %809 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %808, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %810 = extractvalue %dx.types.ResRet.i32 %809, 0
  %811 = and i32 %810, 65535
  %812 = call float @dx.op.legacyF16ToF32(i32 131, i32 %811)  ; LegacyF16ToF32(value)
  %813 = lshr i32 %810, 16
  %814 = call float @dx.op.legacyF16ToF32(i32 131, i32 %813)  ; LegacyF16ToF32(value)
  %815 = shl nuw nsw i32 %293, 2
  %816 = add i32 %780, %815
  %817 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %174, i32 %816, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %818 = extractvalue %dx.types.ResRet.i32 %817, 0
  %819 = and i32 %818, 65535
  %820 = call float @dx.op.legacyF16ToF32(i32 131, i32 %819)  ; LegacyF16ToF32(value)
  %821 = lshr i32 %818, 16
  %822 = call float @dx.op.legacyF16ToF32(i32 131, i32 %821)  ; LegacyF16ToF32(value)
  %823 = fmul fast float %804, %553
  %824 = fmul fast float %806, %553
  %825 = fmul fast float %812, %558
  %826 = fmul fast float %814, %558
  %827 = fadd fast float %825, %823
  %828 = fadd fast float %826, %824
  %829 = fmul fast float %820, %563
  %830 = fmul fast float %822, %563
  %831 = fadd fast float %827, %829
  %832 = fadd fast float %828, %830
  br label %833

; <label>:833                                     ; preds = %798, %791, %779
  %834 = phi float [ %795, %791 ], [ %831, %798 ], [ %784, %779 ]
  %835 = phi float [ %797, %791 ], [ %832, %798 ], [ %785, %779 ]
  %836 = call float @dx.op.dot3.f32(i32 55, float %606, float %609, float %612, float %606, float %609, float %612)  ; Dot3(ax,ay,az,bx,by,bz)
  %837 = call float @dx.op.unary.f32(i32 25, float %836)  ; Rsqrt(value)
  %838 = fmul fast float %837, %606
  %839 = fmul fast float %837, %609
  %840 = fmul fast float %837, %612
  %841 = call float @dx.op.dot3.f32(i32 55, float %781, float %782, float %783, float %781, float %782, float %783)  ; Dot3(ax,ay,az,bx,by,bz)
  %842 = call float @dx.op.unary.f32(i32 25, float %841)  ; Rsqrt(value)
  %843 = fmul fast float %842, %781
  %844 = fmul fast float %842, %782
  %845 = fmul fast float %842, %783
  %846 = fmul fast float %845, %839
  %847 = fmul fast float %844, %840
  %848 = fsub fast float %846, %847
  %849 = fmul fast float %843, %840
  %850 = fmul fast float %845, %838
  %851 = fsub fast float %849, %850
  %852 = fmul fast float %844, %838
  %853 = fmul fast float %843, %839
  %854 = fsub fast float %852, %853
  %855 = fcmp fast olt float %697, 0.000000e+00
  %856 = fsub fast float -0.000000e+00, %848
  %857 = fsub fast float -0.000000e+00, %851
  %858 = fsub fast float -0.000000e+00, %854
  %859 = select i1 %855, float %856, float %848
  %860 = select i1 %855, float %857, float %851
  %861 = select i1 %855, float %858, float %854
  %862 = fmul fast float %572, %565
  %863 = fmul fast float %571, %566
  %864 = fsub fast float %862, %863
  %865 = fmul fast float %570, %566
  %866 = fmul fast float %572, %564
  %867 = fsub fast float %865, %866
  %868 = fmul fast float %571, %564
  %869 = fmul fast float %570, %565
  %870 = fsub fast float %868, %869
  %871 = call float @dx.op.dot3.f32(i32 55, float %864, float %867, float %870, float %864, float %867, float %870)  ; Dot3(ax,ay,az,bx,by,bz)
  %872 = call float @dx.op.unary.f32(i32 25, float %871)  ; Rsqrt(value)
  %873 = fmul fast float %872, %864
  %874 = fmul fast float %872, %867
  %875 = fmul fast float %872, %870
  %876 = call float @dx.op.dot3.f32(i32 55, float %873, float %874, float %875, float %253, float %254, float %255)  ; Dot3(ax,ay,az,bx,by,bz)
  %877 = fcmp fast ogt float %876, 0.000000e+00
  %878 = select i1 %877, float -1.000000e+00, float 1.000000e+00
  %879 = fmul fast float %878, %838
  %880 = fmul fast float %878, %839
  %881 = fmul fast float %878, %840
  %882 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %883 = extractvalue %dx.types.CBufRet.f32 %882, 3
  %884 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %885 = extractvalue %dx.types.CBufRet.f32 %884, 3
  %886 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %887 = extractvalue %dx.types.CBufRet.f32 %886, 3
  %888 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %889 = extractvalue %dx.types.CBufRet.f32 %888, 3
  %890 = fmul fast float %883, %576
  %891 = call float @dx.op.tertiary.f32(i32 46, float %577, float %885, float %890)  ; FMad(a,b,c)
  %892 = call float @dx.op.tertiary.f32(i32 46, float %578, float %887, float %891)  ; FMad(a,b,c)
  %893 = fadd fast float %892, %889
  %894 = fptoui float %110 to i32
  %895 = lshr i32 %894, 4
  %896 = fptoui float %111 to i32
  %897 = lshr i32 %896, 4
  %898 = add nuw nsw i32 %897, %895
  %899 = and i32 %894, 15
  %900 = and i32 %896, 15
  %901 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %902 = extractvalue %dx.types.CBufRet.i32 %901, 1
  %903 = add i32 %902, %898
  %904 = and i32 %903, 63
  %905 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 521 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<2xF32>
  %906 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %905, i32 0, i32 %899, i32 %900, i32 %904, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %907 = extractvalue %dx.types.ResRet.f32 %906, 0
  %908 = extractvalue %dx.types.ResRet.f32 %906, 1
  %909 = add nuw nsw i32 %898, 1
  %910 = add i32 %909, %902
  %911 = and i32 %910, 63
  %912 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %905, i32 0, i32 %899, i32 %900, i32 %911, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %913 = extractvalue %dx.types.ResRet.f32 %912, 0
  %914 = and i32 %172, 1073741824
  %915 = icmp ne i32 %914, 0
  %916 = shl i32 %896, 4
  %917 = or i32 %916, %899
  %918 = add i32 %902, %917
  %919 = shl i32 %918, 24
  %920 = lshr i32 %191, 4
  %921 = add nuw nsw i32 %920, 89
  %922 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %923 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %922, i32 %921, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %924 = extractvalue %dx.types.ResRet.i32 %923, 0
  %925 = icmp eq i32 %924, 1073415
  br i1 %925, label %928, label %926

; <label>:926                                     ; preds = %833
  %927 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 -1, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  br label %931

; <label>:928                                     ; preds = %833
  %929 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %191, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %930 = icmp eq i32 %191, -1
  br i1 %930, label %931, label %935

; <label>:931                                     ; preds = %928, %926
  %932 = phi i32 [ %927, %926 ], [ %929, %928 ]
  %933 = icmp eq i32 %932, -1
  br i1 %933, label %934, label %935

; <label>:934                                     ; preds = %931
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
  br label %6137

; <label>:935                                     ; preds = %931, %928
  %936 = phi i32 [ %932, %931 ], [ %191, %928 ]
  %937 = lshr i32 %936, 4
  %938 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %939 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %937, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %940 = extractvalue %dx.types.ResRet.i32 %939, 0
  %941 = extractvalue %dx.types.ResRet.i32 %939, 1
  %942 = extractvalue %dx.types.ResRet.i32 %939, 2
  %943 = add nuw nsw i32 %937, 1
  %944 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %943, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %945 = extractvalue %dx.types.ResRet.i32 %944, 0
  %946 = extractvalue %dx.types.ResRet.i32 %944, 1
  %947 = extractvalue %dx.types.ResRet.i32 %944, 2
  %948 = add nuw nsw i32 %937, 2
  %949 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %948, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %950 = extractvalue %dx.types.ResRet.i32 %949, 0
  %951 = extractvalue %dx.types.ResRet.i32 %949, 1
  %952 = extractvalue %dx.types.ResRet.i32 %949, 2
  %953 = add nuw nsw i32 %937, 3
  %954 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %953, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %955 = extractvalue %dx.types.ResRet.i32 %954, 0
  %956 = extractvalue %dx.types.ResRet.i32 %954, 1
  %957 = extractvalue %dx.types.ResRet.i32 %954, 2
  %958 = add nuw nsw i32 %937, 4
  %959 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %958, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %960 = extractvalue %dx.types.ResRet.i32 %959, 0
  %961 = extractvalue %dx.types.ResRet.i32 %959, 1
  %962 = extractvalue %dx.types.ResRet.i32 %959, 2
  %963 = extractvalue %dx.types.ResRet.i32 %959, 3
  %964 = add nuw nsw i32 %937, 5
  %965 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %964, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %966 = extractvalue %dx.types.ResRet.i32 %965, 0
  %967 = extractvalue %dx.types.ResRet.i32 %965, 1
  %968 = extractvalue %dx.types.ResRet.i32 %965, 2
  %969 = add nuw nsw i32 %937, 7
  %970 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %969, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %971 = extractvalue %dx.types.ResRet.i32 %970, 0
  %972 = extractvalue %dx.types.ResRet.i32 %970, 1
  %973 = extractvalue %dx.types.ResRet.i32 %970, 2
  %974 = add nuw nsw i32 %937, 9
  %975 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %974, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %976 = extractvalue %dx.types.ResRet.i32 %975, 0
  %977 = extractvalue %dx.types.ResRet.i32 %975, 1
  %978 = extractvalue %dx.types.ResRet.i32 %975, 2
  %979 = extractvalue %dx.types.ResRet.i32 %975, 3
  %980 = add nuw nsw i32 %937, 10
  %981 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %980, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %982 = extractvalue %dx.types.ResRet.i32 %981, 0
  %983 = extractvalue %dx.types.ResRet.i32 %981, 1
  %984 = extractvalue %dx.types.ResRet.i32 %981, 2
  %985 = extractvalue %dx.types.ResRet.i32 %981, 3
  %986 = add nuw nsw i32 %937, 11
  %987 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %986, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %988 = extractvalue %dx.types.ResRet.i32 %987, 0
  %989 = extractvalue %dx.types.ResRet.i32 %987, 1
  %990 = extractvalue %dx.types.ResRet.i32 %987, 2
  %991 = extractvalue %dx.types.ResRet.i32 %987, 3
  %992 = add nuw nsw i32 %937, 12
  %993 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %992, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %994 = extractvalue %dx.types.ResRet.i32 %993, 0
  %995 = extractvalue %dx.types.ResRet.i32 %993, 1
  %996 = extractvalue %dx.types.ResRet.i32 %993, 2
  %997 = extractvalue %dx.types.ResRet.i32 %993, 3
  %998 = add nuw nsw i32 %937, 13
  %999 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %998, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1000 = extractvalue %dx.types.ResRet.i32 %999, 0
  %1001 = extractvalue %dx.types.ResRet.i32 %999, 1
  %1002 = extractvalue %dx.types.ResRet.i32 %999, 2
  %1003 = extractvalue %dx.types.ResRet.i32 %999, 3
  %1004 = add nuw nsw i32 %937, 14
  %1005 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1004, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1006 = extractvalue %dx.types.ResRet.i32 %1005, 0
  %1007 = extractvalue %dx.types.ResRet.i32 %1005, 1
  %1008 = extractvalue %dx.types.ResRet.i32 %1005, 2
  %1009 = extractvalue %dx.types.ResRet.i32 %1005, 3
  %1010 = add nuw nsw i32 %937, 15
  %1011 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1010, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1012 = extractvalue %dx.types.ResRet.i32 %1011, 0
  %1013 = extractvalue %dx.types.ResRet.i32 %1011, 1
  %1014 = extractvalue %dx.types.ResRet.i32 %1011, 2
  %1015 = extractvalue %dx.types.ResRet.i32 %1011, 3
  %1016 = add nuw nsw i32 %937, 16
  %1017 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1016, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1018 = extractvalue %dx.types.ResRet.i32 %1017, 0
  %1019 = extractvalue %dx.types.ResRet.i32 %1017, 1
  %1020 = extractvalue %dx.types.ResRet.i32 %1017, 2
  %1021 = extractvalue %dx.types.ResRet.i32 %1017, 3
  %1022 = add nuw nsw i32 %937, 17
  %1023 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1022, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1024 = extractvalue %dx.types.ResRet.i32 %1023, 0
  %1025 = extractvalue %dx.types.ResRet.i32 %1023, 1
  %1026 = extractvalue %dx.types.ResRet.i32 %1023, 2
  %1027 = extractvalue %dx.types.ResRet.i32 %1023, 3
  %1028 = add nuw nsw i32 %937, 18
  %1029 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1028, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1030 = extractvalue %dx.types.ResRet.i32 %1029, 0
  %1031 = extractvalue %dx.types.ResRet.i32 %1029, 1
  %1032 = extractvalue %dx.types.ResRet.i32 %1029, 2
  %1033 = add nuw nsw i32 %937, 19
  %1034 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1033, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1035 = extractvalue %dx.types.ResRet.i32 %1034, 0
  %1036 = extractvalue %dx.types.ResRet.i32 %1034, 1
  %1037 = extractvalue %dx.types.ResRet.i32 %1034, 2
  %1038 = add nuw nsw i32 %937, 20
  %1039 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1038, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1040 = extractvalue %dx.types.ResRet.i32 %1039, 0
  %1041 = extractvalue %dx.types.ResRet.i32 %1039, 1
  %1042 = extractvalue %dx.types.ResRet.i32 %1039, 2
  %1043 = extractvalue %dx.types.ResRet.i32 %1039, 3
  %1044 = add nuw nsw i32 %937, 21
  %1045 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1044, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1046 = extractvalue %dx.types.ResRet.i32 %1045, 0
  %1047 = extractvalue %dx.types.ResRet.i32 %1045, 1
  %1048 = extractvalue %dx.types.ResRet.i32 %1045, 2
  %1049 = extractvalue %dx.types.ResRet.i32 %1045, 3
  %1050 = add nuw nsw i32 %937, 22
  %1051 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1050, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1052 = extractvalue %dx.types.ResRet.i32 %1051, 0
  %1053 = extractvalue %dx.types.ResRet.i32 %1051, 3
  %1054 = add nuw nsw i32 %937, 23
  %1055 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1054, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1056 = extractvalue %dx.types.ResRet.i32 %1055, 2
  %1057 = add nuw nsw i32 %937, 24
  %1058 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1057, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1059 = extractvalue %dx.types.ResRet.i32 %1058, 1
  %1060 = add nuw nsw i32 %937, 25
  %1061 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1060, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1062 = extractvalue %dx.types.ResRet.i32 %1061, 0
  %1063 = extractvalue %dx.types.ResRet.i32 %1061, 1
  %1064 = extractvalue %dx.types.ResRet.i32 %1061, 2
  %1065 = extractvalue %dx.types.ResRet.i32 %1061, 3
  %1066 = add nuw nsw i32 %937, 26
  %1067 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1066, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1068 = extractvalue %dx.types.ResRet.i32 %1067, 0
  %1069 = extractvalue %dx.types.ResRet.i32 %1067, 1
  %1070 = extractvalue %dx.types.ResRet.i32 %1067, 2
  %1071 = extractvalue %dx.types.ResRet.i32 %1067, 3
  %1072 = add nuw nsw i32 %937, 27
  %1073 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1072, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1074 = extractvalue %dx.types.ResRet.i32 %1073, 0
  %1075 = extractvalue %dx.types.ResRet.i32 %1073, 1
  %1076 = extractvalue %dx.types.ResRet.i32 %1073, 2
  %1077 = extractvalue %dx.types.ResRet.i32 %1073, 3
  %1078 = add nuw nsw i32 %937, 28
  %1079 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1078, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1080 = extractvalue %dx.types.ResRet.i32 %1079, 0
  %1081 = extractvalue %dx.types.ResRet.i32 %1079, 1
  %1082 = extractvalue %dx.types.ResRet.i32 %1079, 2
  %1083 = extractvalue %dx.types.ResRet.i32 %1079, 3
  %1084 = add nuw nsw i32 %937, 29
  %1085 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1084, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1086 = extractvalue %dx.types.ResRet.i32 %1085, 0
  %1087 = extractvalue %dx.types.ResRet.i32 %1085, 1
  %1088 = extractvalue %dx.types.ResRet.i32 %1085, 2
  %1089 = extractvalue %dx.types.ResRet.i32 %1085, 3
  %1090 = add nuw nsw i32 %937, 30
  %1091 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1090, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1092 = extractvalue %dx.types.ResRet.i32 %1091, 0
  %1093 = extractvalue %dx.types.ResRet.i32 %1091, 1
  %1094 = extractvalue %dx.types.ResRet.i32 %1091, 2
  %1095 = extractvalue %dx.types.ResRet.i32 %1091, 3
  %1096 = add nuw nsw i32 %937, 31
  %1097 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1096, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1098 = extractvalue %dx.types.ResRet.i32 %1097, 0
  %1099 = extractvalue %dx.types.ResRet.i32 %1097, 1
  %1100 = extractvalue %dx.types.ResRet.i32 %1097, 2
  %1101 = extractvalue %dx.types.ResRet.i32 %1097, 3
  %1102 = add nuw nsw i32 %937, 32
  %1103 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1102, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1104 = extractvalue %dx.types.ResRet.i32 %1103, 0
  %1105 = extractvalue %dx.types.ResRet.i32 %1103, 1
  %1106 = extractvalue %dx.types.ResRet.i32 %1103, 2
  %1107 = extractvalue %dx.types.ResRet.i32 %1103, 3
  %1108 = add nuw nsw i32 %937, 33
  %1109 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1108, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1110 = extractvalue %dx.types.ResRet.i32 %1109, 0
  %1111 = extractvalue %dx.types.ResRet.i32 %1109, 1
  %1112 = extractvalue %dx.types.ResRet.i32 %1109, 2
  %1113 = add nuw nsw i32 %937, 34
  %1114 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1113, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1115 = extractvalue %dx.types.ResRet.i32 %1114, 2
  %1116 = extractvalue %dx.types.ResRet.i32 %1114, 3
  %1117 = add nuw nsw i32 %937, 35
  %1118 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1117, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1119 = extractvalue %dx.types.ResRet.i32 %1118, 0
  %1120 = extractvalue %dx.types.ResRet.i32 %1118, 2
  %1121 = extractvalue %dx.types.ResRet.i32 %1118, 3
  %1122 = add nuw nsw i32 %937, 36
  %1123 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1122, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1124 = extractvalue %dx.types.ResRet.i32 %1123, 0
  %1125 = extractvalue %dx.types.ResRet.i32 %1123, 1
  %1126 = extractvalue %dx.types.ResRet.i32 %1123, 2
  %1127 = add nuw nsw i32 %937, 37
  %1128 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1127, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1129 = extractvalue %dx.types.ResRet.i32 %1128, 0
  %1130 = extractvalue %dx.types.ResRet.i32 %1128, 2
  %1131 = extractvalue %dx.types.ResRet.i32 %1128, 3
  %1132 = add nuw nsw i32 %937, 38
  %1133 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1132, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1134 = extractvalue %dx.types.ResRet.i32 %1133, 0
  %1135 = extractvalue %dx.types.ResRet.i32 %1133, 1
  %1136 = extractvalue %dx.types.ResRet.i32 %1133, 3
  %1137 = add nuw nsw i32 %937, 39
  %1138 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1137, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1139 = extractvalue %dx.types.ResRet.i32 %1138, 0
  %1140 = extractvalue %dx.types.ResRet.i32 %1138, 1
  %1141 = extractvalue %dx.types.ResRet.i32 %1138, 2
  %1142 = extractvalue %dx.types.ResRet.i32 %1138, 3
  %1143 = add nuw nsw i32 %937, 40
  %1144 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1143, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1145 = extractvalue %dx.types.ResRet.i32 %1144, 0
  %1146 = extractvalue %dx.types.ResRet.i32 %1144, 1
  %1147 = extractvalue %dx.types.ResRet.i32 %1144, 2
  %1148 = extractvalue %dx.types.ResRet.i32 %1144, 3
  %1149 = add nuw nsw i32 %937, 41
  %1150 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1149, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1151 = extractvalue %dx.types.ResRet.i32 %1150, 0
  %1152 = extractvalue %dx.types.ResRet.i32 %1150, 1
  %1153 = extractvalue %dx.types.ResRet.i32 %1150, 2
  %1154 = extractvalue %dx.types.ResRet.i32 %1150, 3
  %1155 = add nuw nsw i32 %937, 42
  %1156 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1155, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1157 = extractvalue %dx.types.ResRet.i32 %1156, 0
  %1158 = extractvalue %dx.types.ResRet.i32 %1156, 1
  %1159 = extractvalue %dx.types.ResRet.i32 %1156, 2
  %1160 = extractvalue %dx.types.ResRet.i32 %1156, 3
  %1161 = add nuw nsw i32 %937, 43
  %1162 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1161, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1163 = extractvalue %dx.types.ResRet.i32 %1162, 0
  %1164 = extractvalue %dx.types.ResRet.i32 %1162, 1
  %1165 = extractvalue %dx.types.ResRet.i32 %1162, 2
  %1166 = extractvalue %dx.types.ResRet.i32 %1162, 3
  %1167 = add nuw nsw i32 %937, 44
  %1168 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1167, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1169 = extractvalue %dx.types.ResRet.i32 %1168, 0
  %1170 = extractvalue %dx.types.ResRet.i32 %1168, 1
  %1171 = extractvalue %dx.types.ResRet.i32 %1168, 2
  %1172 = extractvalue %dx.types.ResRet.i32 %1168, 3
  %1173 = add nuw nsw i32 %937, 45
  %1174 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1173, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1175 = extractvalue %dx.types.ResRet.i32 %1174, 0
  %1176 = extractvalue %dx.types.ResRet.i32 %1174, 1
  %1177 = extractvalue %dx.types.ResRet.i32 %1174, 2
  %1178 = extractvalue %dx.types.ResRet.i32 %1174, 3
  %1179 = add nuw nsw i32 %937, 46
  %1180 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1179, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1181 = extractvalue %dx.types.ResRet.i32 %1180, 0
  %1182 = extractvalue %dx.types.ResRet.i32 %1180, 1
  %1183 = extractvalue %dx.types.ResRet.i32 %1180, 2
  %1184 = extractvalue %dx.types.ResRet.i32 %1180, 3
  %1185 = add nuw nsw i32 %937, 47
  %1186 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1185, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1187 = extractvalue %dx.types.ResRet.i32 %1186, 0
  %1188 = extractvalue %dx.types.ResRet.i32 %1186, 1
  %1189 = extractvalue %dx.types.ResRet.i32 %1186, 2
  %1190 = extractvalue %dx.types.ResRet.i32 %1186, 3
  %1191 = add nuw nsw i32 %937, 48
  %1192 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1191, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1193 = extractvalue %dx.types.ResRet.i32 %1192, 0
  %1194 = extractvalue %dx.types.ResRet.i32 %1192, 1
  %1195 = extractvalue %dx.types.ResRet.i32 %1192, 2
  %1196 = extractvalue %dx.types.ResRet.i32 %1192, 3
  %1197 = add nuw nsw i32 %937, 49
  %1198 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1197, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1199 = extractvalue %dx.types.ResRet.i32 %1198, 0
  %1200 = extractvalue %dx.types.ResRet.i32 %1198, 1
  %1201 = extractvalue %dx.types.ResRet.i32 %1198, 2
  %1202 = extractvalue %dx.types.ResRet.i32 %1198, 3
  %1203 = add nuw nsw i32 %937, 50
  %1204 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1203, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1205 = extractvalue %dx.types.ResRet.i32 %1204, 0
  %1206 = extractvalue %dx.types.ResRet.i32 %1204, 1
  %1207 = extractvalue %dx.types.ResRet.i32 %1204, 2
  %1208 = extractvalue %dx.types.ResRet.i32 %1204, 3
  %1209 = add nuw nsw i32 %937, 51
  %1210 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1209, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1211 = extractvalue %dx.types.ResRet.i32 %1210, 0
  %1212 = extractvalue %dx.types.ResRet.i32 %1210, 1
  %1213 = extractvalue %dx.types.ResRet.i32 %1210, 2
  %1214 = extractvalue %dx.types.ResRet.i32 %1210, 3
  %1215 = add nuw nsw i32 %937, 52
  %1216 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1215, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1217 = extractvalue %dx.types.ResRet.i32 %1216, 0
  %1218 = extractvalue %dx.types.ResRet.i32 %1216, 1
  %1219 = extractvalue %dx.types.ResRet.i32 %1216, 2
  %1220 = extractvalue %dx.types.ResRet.i32 %1216, 3
  %1221 = add nuw nsw i32 %937, 53
  %1222 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1221, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1223 = extractvalue %dx.types.ResRet.i32 %1222, 0
  %1224 = extractvalue %dx.types.ResRet.i32 %1222, 1
  %1225 = extractvalue %dx.types.ResRet.i32 %1222, 2
  %1226 = extractvalue %dx.types.ResRet.i32 %1222, 3
  %1227 = add nuw nsw i32 %937, 54
  %1228 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1227, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1229 = extractvalue %dx.types.ResRet.i32 %1228, 0
  %1230 = extractvalue %dx.types.ResRet.i32 %1228, 1
  %1231 = extractvalue %dx.types.ResRet.i32 %1228, 2
  %1232 = extractvalue %dx.types.ResRet.i32 %1228, 3
  %1233 = add nuw nsw i32 %937, 55
  %1234 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1233, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1235 = extractvalue %dx.types.ResRet.i32 %1234, 0
  %1236 = extractvalue %dx.types.ResRet.i32 %1234, 1
  %1237 = extractvalue %dx.types.ResRet.i32 %1234, 2
  %1238 = extractvalue %dx.types.ResRet.i32 %1234, 3
  %1239 = add nuw nsw i32 %937, 56
  %1240 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1239, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1241 = extractvalue %dx.types.ResRet.i32 %1240, 0
  %1242 = extractvalue %dx.types.ResRet.i32 %1240, 1
  %1243 = extractvalue %dx.types.ResRet.i32 %1240, 2
  %1244 = extractvalue %dx.types.ResRet.i32 %1240, 3
  %1245 = add nuw nsw i32 %937, 57
  %1246 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1245, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1247 = extractvalue %dx.types.ResRet.i32 %1246, 0
  %1248 = extractvalue %dx.types.ResRet.i32 %1246, 1
  %1249 = extractvalue %dx.types.ResRet.i32 %1246, 2
  %1250 = extractvalue %dx.types.ResRet.i32 %1246, 3
  %1251 = add nuw nsw i32 %937, 58
  %1252 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %938, i32 %1251, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1253 = extractvalue %dx.types.ResRet.i32 %1252, 0
  %1254 = bitcast i32 %940 to float
  %1255 = bitcast i32 %941 to float
  %1256 = bitcast i32 %942 to float
  %1257 = bitcast i32 %945 to float
  %1258 = bitcast i32 %946 to float
  %1259 = bitcast i32 %947 to float
  %1260 = bitcast i32 %950 to float
  %1261 = bitcast i32 %951 to float
  %1262 = bitcast i32 %952 to float
  %1263 = bitcast i32 %955 to float
  %1264 = bitcast i32 %956 to float
  %1265 = bitcast i32 %957 to float
  %1266 = bitcast i32 %960 to float
  %1267 = bitcast i32 %961 to float
  %1268 = bitcast i32 %962 to float
  %1269 = bitcast i32 %963 to float
  %1270 = bitcast i32 %966 to float
  %1271 = bitcast i32 %967 to float
  %1272 = bitcast i32 %968 to float
  %1273 = bitcast i32 %971 to float
  %1274 = bitcast i32 %972 to float
  %1275 = bitcast i32 %973 to float
  %1276 = bitcast i32 %976 to float
  %1277 = bitcast i32 %977 to float
  %1278 = bitcast i32 %978 to float
  %1279 = bitcast i32 %979 to float
  %1280 = bitcast i32 %982 to float
  %1281 = bitcast i32 %983 to float
  %1282 = bitcast i32 %984 to float
  %1283 = bitcast i32 %985 to float
  %1284 = bitcast i32 %988 to float
  %1285 = bitcast i32 %989 to float
  %1286 = bitcast i32 %990 to float
  %1287 = bitcast i32 %991 to float
  %1288 = bitcast i32 %994 to float
  %1289 = bitcast i32 %995 to float
  %1290 = bitcast i32 %996 to float
  %1291 = bitcast i32 %997 to float
  %1292 = bitcast i32 %1000 to float
  %1293 = bitcast i32 %1001 to float
  %1294 = bitcast i32 %1002 to float
  %1295 = bitcast i32 %1003 to float
  %1296 = bitcast i32 %1006 to float
  %1297 = bitcast i32 %1007 to float
  %1298 = bitcast i32 %1008 to float
  %1299 = bitcast i32 %1009 to float
  %1300 = bitcast i32 %1012 to float
  %1301 = bitcast i32 %1013 to float
  %1302 = bitcast i32 %1014 to float
  %1303 = bitcast i32 %1015 to float
  %1304 = bitcast i32 %1018 to float
  %1305 = bitcast i32 %1019 to float
  %1306 = bitcast i32 %1020 to float
  %1307 = bitcast i32 %1021 to float
  %1308 = bitcast i32 %1024 to float
  %1309 = bitcast i32 %1025 to float
  %1310 = bitcast i32 %1026 to float
  %1311 = bitcast i32 %1027 to float
  %1312 = bitcast i32 %1030 to float
  %1313 = bitcast i32 %1031 to float
  %1314 = bitcast i32 %1032 to float
  %1315 = bitcast i32 %1035 to float
  %1316 = bitcast i32 %1036 to float
  %1317 = bitcast i32 %1037 to float
  %1318 = bitcast i32 %1040 to float
  %1319 = bitcast i32 %1041 to float
  %1320 = bitcast i32 %1042 to float
  %1321 = bitcast i32 %1043 to float
  %1322 = bitcast i32 %1046 to float
  %1323 = bitcast i32 %1047 to float
  %1324 = bitcast i32 %1048 to float
  %1325 = bitcast i32 %1049 to float
  %1326 = bitcast i32 %1052 to float
  %1327 = bitcast i32 %1053 to float
  %1328 = bitcast i32 %1056 to float
  %1329 = bitcast i32 %1059 to float
  %1330 = bitcast i32 %1062 to float
  %1331 = bitcast i32 %1063 to float
  %1332 = bitcast i32 %1064 to float
  %1333 = bitcast i32 %1065 to float
  %1334 = bitcast i32 %1068 to float
  %1335 = bitcast i32 %1069 to float
  %1336 = bitcast i32 %1070 to float
  %1337 = bitcast i32 %1071 to float
  %1338 = bitcast i32 %1074 to float
  %1339 = bitcast i32 %1075 to float
  %1340 = bitcast i32 %1076 to float
  %1341 = bitcast i32 %1077 to float
  %1342 = bitcast i32 %1080 to float
  %1343 = bitcast i32 %1081 to float
  %1344 = bitcast i32 %1082 to float
  %1345 = bitcast i32 %1083 to float
  %1346 = bitcast i32 %1086 to float
  %1347 = bitcast i32 %1087 to float
  %1348 = bitcast i32 %1088 to float
  %1349 = bitcast i32 %1089 to float
  %1350 = bitcast i32 %1092 to float
  %1351 = bitcast i32 %1093 to float
  %1352 = bitcast i32 %1094 to float
  %1353 = bitcast i32 %1095 to float
  %1354 = bitcast i32 %1098 to float
  %1355 = bitcast i32 %1099 to float
  %1356 = bitcast i32 %1100 to float
  %1357 = bitcast i32 %1101 to float
  %1358 = bitcast i32 %1104 to float
  %1359 = bitcast i32 %1105 to float
  %1360 = bitcast i32 %1106 to float
  %1361 = bitcast i32 %1107 to float
  %1362 = bitcast i32 %1110 to float
  %1363 = bitcast i32 %1111 to float
  %1364 = bitcast i32 %1112 to float
  %1365 = bitcast i32 %1115 to float
  %1366 = bitcast i32 %1116 to float
  %1367 = bitcast i32 %1119 to float
  %1368 = bitcast i32 %1120 to float
  %1369 = bitcast i32 %1121 to float
  %1370 = bitcast i32 %1124 to float
  %1371 = bitcast i32 %1125 to float
  %1372 = bitcast i32 %1126 to float
  %1373 = bitcast i32 %1129 to float
  %1374 = bitcast i32 %1130 to float
  %1375 = bitcast i32 %1131 to float
  %1376 = bitcast i32 %1134 to float
  %1377 = bitcast i32 %1135 to float
  %1378 = bitcast i32 %1136 to float
  %1379 = bitcast i32 %1139 to float
  %1380 = bitcast i32 %1140 to float
  %1381 = bitcast i32 %1141 to float
  %1382 = bitcast i32 %1142 to float
  %1383 = bitcast i32 %1145 to float
  %1384 = bitcast i32 %1146 to float
  %1385 = bitcast i32 %1147 to float
  %1386 = bitcast i32 %1148 to float
  %1387 = bitcast i32 %1151 to float
  %1388 = bitcast i32 %1152 to float
  %1389 = bitcast i32 %1153 to float
  %1390 = bitcast i32 %1154 to float
  %1391 = bitcast i32 %1157 to float
  %1392 = bitcast i32 %1158 to float
  %1393 = bitcast i32 %1159 to float
  %1394 = bitcast i32 %1160 to float
  %1395 = bitcast i32 %1163 to float
  %1396 = bitcast i32 %1164 to float
  %1397 = bitcast i32 %1165 to float
  %1398 = bitcast i32 %1166 to float
  %1399 = bitcast i32 %1169 to float
  %1400 = bitcast i32 %1170 to float
  %1401 = bitcast i32 %1171 to float
  %1402 = bitcast i32 %1172 to float
  %1403 = bitcast i32 %1175 to float
  %1404 = bitcast i32 %1176 to float
  %1405 = bitcast i32 %1177 to float
  %1406 = bitcast i32 %1178 to float
  %1407 = bitcast i32 %1181 to float
  %1408 = bitcast i32 %1182 to float
  %1409 = bitcast i32 %1183 to float
  %1410 = bitcast i32 %1184 to float
  %1411 = bitcast i32 %1187 to float
  %1412 = bitcast i32 %1188 to float
  %1413 = bitcast i32 %1189 to float
  %1414 = bitcast i32 %1190 to float
  %1415 = bitcast i32 %1193 to float
  %1416 = bitcast i32 %1194 to float
  %1417 = bitcast i32 %1195 to float
  %1418 = bitcast i32 %1196 to float
  %1419 = bitcast i32 %1199 to float
  %1420 = bitcast i32 %1200 to float
  %1421 = bitcast i32 %1201 to float
  %1422 = bitcast i32 %1202 to float
  %1423 = bitcast i32 %1205 to float
  %1424 = bitcast i32 %1206 to float
  %1425 = bitcast i32 %1207 to float
  %1426 = bitcast i32 %1208 to float
  %1427 = bitcast i32 %1211 to float
  %1428 = bitcast i32 %1212 to float
  %1429 = bitcast i32 %1213 to float
  %1430 = bitcast i32 %1214 to float
  %1431 = bitcast i32 %1217 to float
  %1432 = bitcast i32 %1218 to float
  %1433 = bitcast i32 %1219 to float
  %1434 = bitcast i32 %1220 to float
  %1435 = bitcast i32 %1223 to float
  %1436 = bitcast i32 %1224 to float
  %1437 = bitcast i32 %1225 to float
  %1438 = bitcast i32 %1226 to float
  %1439 = bitcast i32 %1229 to float
  %1440 = bitcast i32 %1230 to float
  %1441 = bitcast i32 %1231 to float
  %1442 = bitcast i32 %1232 to float
  %1443 = bitcast i32 %1235 to float
  %1444 = bitcast i32 %1236 to float
  %1445 = bitcast i32 %1237 to float
  %1446 = bitcast i32 %1238 to float
  %1447 = bitcast i32 %1241 to float
  %1448 = bitcast i32 %1242 to float
  %1449 = bitcast i32 %1243 to float
  %1450 = bitcast i32 %1244 to float
  %1451 = bitcast i32 %1247 to float
  %1452 = bitcast i32 %1248 to float
  %1453 = bitcast i32 %1249 to float
  %1454 = bitcast i32 %1250 to float
  %1455 = bitcast i32 %1253 to float
  %1456 = add nuw nsw i32 %937, 59
  %1457 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %1458 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1456, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1459 = add i32 %937, 82
  %1460 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1459, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1461 = extractvalue %dx.types.ResRet.i32 %1460, 0
  %1462 = extractvalue %dx.types.ResRet.i32 %1460, 1
  %1463 = extractvalue %dx.types.ResRet.i32 %1460, 2
  %1464 = extractvalue %dx.types.ResRet.i32 %1460, 3
  %1465 = add nuw nsw i32 %937, 60
  %1466 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1465, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1467 = add i32 %937, 83
  %1468 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1467, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1469 = extractvalue %dx.types.ResRet.i32 %1468, 0
  %1470 = extractvalue %dx.types.ResRet.i32 %1468, 1
  %1471 = extractvalue %dx.types.ResRet.i32 %1468, 2
  %1472 = extractvalue %dx.types.ResRet.i32 %1468, 3
  %1473 = add nuw nsw i32 %937, 61
  %1474 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1473, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1475 = add i32 %937, 84
  %1476 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1475, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1477 = extractvalue %dx.types.ResRet.i32 %1476, 0
  %1478 = extractvalue %dx.types.ResRet.i32 %1476, 1
  %1479 = extractvalue %dx.types.ResRet.i32 %1476, 2
  %1480 = extractvalue %dx.types.ResRet.i32 %1476, 3
  %1481 = add nuw nsw i32 %937, 62
  %1482 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1481, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1483 = add i32 %937, 85
  %1484 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1483, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1485 = extractvalue %dx.types.ResRet.i32 %1484, 0
  %1486 = extractvalue %dx.types.ResRet.i32 %1484, 1
  %1487 = extractvalue %dx.types.ResRet.i32 %1484, 2
  %1488 = extractvalue %dx.types.ResRet.i32 %1484, 3
  %1489 = add nuw nsw i32 %937, 63
  %1490 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1489, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1491 = add i32 %937, 86
  %1492 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1491, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1493 = extractvalue %dx.types.ResRet.i32 %1492, 0
  %1494 = extractvalue %dx.types.ResRet.i32 %1492, 1
  %1495 = extractvalue %dx.types.ResRet.i32 %1492, 2
  %1496 = extractvalue %dx.types.ResRet.i32 %1492, 3
  %1497 = add nuw nsw i32 %937, 64
  %1498 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1497, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1499 = add i32 %937, 87
  %1500 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1499, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1501 = add i32 %937, 88
  %1502 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1501, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1503 = extractvalue %dx.types.ResRet.i32 %1500, 0
  %1504 = extractvalue %dx.types.ResRet.i32 %1502, 0
  %1505 = extractvalue %dx.types.ResRet.i32 %1502, 1
  %1506 = extractvalue %dx.types.ResRet.i32 %1502, 2
  %1507 = add nuw nsw i32 %937, 65
  %1508 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1507, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1509 = add i32 %937, 88
  %1510 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1457, i32 %1509, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1511 = extractvalue %dx.types.ResRet.i32 %1510, 3
  %1512 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1461, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1513 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1512, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1514 = and i32 %918, 255
  %1515 = icmp eq i32 %1514, 0
  %1516 = and i32 %1461, 65535
  %1517 = select i1 %1515, i32 %1516, i32 0
  %1518 = or i32 %919, %1517
  %1519 = or i32 %1518, 16711680
  %1520 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1462, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1521 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1520, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1522 = icmp eq i32 %1514, 1
  br i1 %1522, label %1523, label %1527

; <label>:1523                                    ; preds = %935
  %1524 = and i32 %1462, 65535
  %1525 = and i32 %1519, -65536
  %1526 = or i32 %1525, %1524
  br label %1527

; <label>:1527                                    ; preds = %1523, %935
  %1528 = phi i32 [ %1526, %1523 ], [ %1519, %935 ]
  %1529 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1463, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1530 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1529, %dx.types.ResourceProperties { i32 7, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<4xF32>
  %1531 = and i32 %1528, -16777216
  %1532 = icmp eq i32 %1531, 33554432
  br i1 %1532, label %1533, label %1537

; <label>:1533                                    ; preds = %1527
  %1534 = and i32 %1463, 65535
  %1535 = and i32 %1528, -65536
  %1536 = or i32 %1535, %1534
  br label %1537

; <label>:1537                                    ; preds = %1533, %1527
  %1538 = phi i32 [ %1536, %1533 ], [ %1528, %1527 ]
  %1539 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1464, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1540 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1539, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1541 = and i32 %1538, -16777216
  %1542 = icmp eq i32 %1541, 50331648
  br i1 %1542, label %1543, label %1547

; <label>:1543                                    ; preds = %1537
  %1544 = and i32 %1464, 65535
  %1545 = and i32 %1538, -65536
  %1546 = or i32 %1545, %1544
  br label %1547

; <label>:1547                                    ; preds = %1543, %1537
  %1548 = phi i32 [ %1546, %1543 ], [ %1538, %1537 ]
  %1549 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1469, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1550 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1549, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1551 = and i32 %1548, -16777216
  %1552 = icmp eq i32 %1551, 67108864
  br i1 %1552, label %1553, label %1557

; <label>:1553                                    ; preds = %1547
  %1554 = and i32 %1469, 65535
  %1555 = and i32 %1548, -65536
  %1556 = or i32 %1555, %1554
  br label %1557

; <label>:1557                                    ; preds = %1553, %1547
  %1558 = phi i32 [ %1556, %1553 ], [ %1548, %1547 ]
  %1559 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1470, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1560 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1559, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1561 = and i32 %1558, -16777216
  %1562 = icmp eq i32 %1561, 83886080
  br i1 %1562, label %1563, label %1567

; <label>:1563                                    ; preds = %1557
  %1564 = and i32 %1470, 65535
  %1565 = and i32 %1558, -65536
  %1566 = or i32 %1565, %1564
  br label %1567

; <label>:1567                                    ; preds = %1563, %1557
  %1568 = phi i32 [ %1566, %1563 ], [ %1558, %1557 ]
  %1569 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1471, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1570 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1569, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1571 = and i32 %1568, -16777216
  %1572 = icmp eq i32 %1571, 100663296
  br i1 %1572, label %1573, label %1577

; <label>:1573                                    ; preds = %1567
  %1574 = and i32 %1471, 65535
  %1575 = and i32 %1568, -65536
  %1576 = or i32 %1575, %1574
  br label %1577

; <label>:1577                                    ; preds = %1573, %1567
  %1578 = phi i32 [ %1576, %1573 ], [ %1568, %1567 ]
  %1579 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1472, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1580 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1579, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1581 = and i32 %1578, -16777216
  %1582 = icmp eq i32 %1581, 117440512
  br i1 %1582, label %1583, label %1587

; <label>:1583                                    ; preds = %1577
  %1584 = and i32 %1472, 65535
  %1585 = and i32 %1578, -65536
  %1586 = or i32 %1585, %1584
  br label %1587

; <label>:1587                                    ; preds = %1583, %1577
  %1588 = phi i32 [ %1586, %1583 ], [ %1578, %1577 ]
  %1589 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1477, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1590 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1589, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1591 = and i32 %1588, -16777216
  %1592 = icmp eq i32 %1591, 134217728
  br i1 %1592, label %1593, label %1597

; <label>:1593                                    ; preds = %1587
  %1594 = and i32 %1477, 65535
  %1595 = and i32 %1588, -65536
  %1596 = or i32 %1595, %1594
  br label %1597

; <label>:1597                                    ; preds = %1593, %1587
  %1598 = phi i32 [ %1596, %1593 ], [ %1588, %1587 ]
  %1599 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1478, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1600 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1599, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1601 = and i32 %1598, -16777216
  %1602 = icmp eq i32 %1601, 150994944
  br i1 %1602, label %1603, label %1607

; <label>:1603                                    ; preds = %1597
  %1604 = and i32 %1478, 65535
  %1605 = and i32 %1598, -65536
  %1606 = or i32 %1605, %1604
  br label %1607

; <label>:1607                                    ; preds = %1603, %1597
  %1608 = phi i32 [ %1606, %1603 ], [ %1598, %1597 ]
  %1609 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1479, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1610 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1609, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1611 = and i32 %1608, -16777216
  %1612 = icmp eq i32 %1611, 167772160
  br i1 %1612, label %1613, label %1617

; <label>:1613                                    ; preds = %1607
  %1614 = and i32 %1479, 65535
  %1615 = and i32 %1608, -65536
  %1616 = or i32 %1615, %1614
  br label %1617

; <label>:1617                                    ; preds = %1613, %1607
  %1618 = phi i32 [ %1616, %1613 ], [ %1608, %1607 ]
  %1619 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1480, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1620 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1619, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1621 = and i32 %1618, -16777216
  %1622 = icmp eq i32 %1621, 184549376
  br i1 %1622, label %1623, label %1627

; <label>:1623                                    ; preds = %1617
  %1624 = and i32 %1480, 65535
  %1625 = and i32 %1618, -65536
  %1626 = or i32 %1625, %1624
  br label %1627

; <label>:1627                                    ; preds = %1623, %1617
  %1628 = phi i32 [ %1626, %1623 ], [ %1618, %1617 ]
  %1629 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1485, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1630 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1629, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1631 = and i32 %1628, -16777216
  %1632 = icmp eq i32 %1631, 201326592
  br i1 %1632, label %1633, label %1637

; <label>:1633                                    ; preds = %1627
  %1634 = and i32 %1485, 65535
  %1635 = and i32 %1628, -65536
  %1636 = or i32 %1635, %1634
  br label %1637

; <label>:1637                                    ; preds = %1633, %1627
  %1638 = phi i32 [ %1636, %1633 ], [ %1628, %1627 ]
  %1639 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1486, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1640 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1639, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1641 = and i32 %1638, -16777216
  %1642 = icmp eq i32 %1641, 218103808
  br i1 %1642, label %1643, label %1647

; <label>:1643                                    ; preds = %1637
  %1644 = and i32 %1486, 65535
  %1645 = and i32 %1638, -65536
  %1646 = or i32 %1645, %1644
  br label %1647

; <label>:1647                                    ; preds = %1643, %1637
  %1648 = phi i32 [ %1646, %1643 ], [ %1638, %1637 ]
  %1649 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1487, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1650 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1649, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1651 = and i32 %1648, -16777216
  %1652 = icmp eq i32 %1651, 234881024
  br i1 %1652, label %1653, label %1657

; <label>:1653                                    ; preds = %1647
  %1654 = and i32 %1487, 65535
  %1655 = and i32 %1648, -65536
  %1656 = or i32 %1655, %1654
  br label %1657

; <label>:1657                                    ; preds = %1653, %1647
  %1658 = phi i32 [ %1656, %1653 ], [ %1648, %1647 ]
  %1659 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1488, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1660 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1659, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1661 = and i32 %1658, -16777216
  %1662 = icmp eq i32 %1661, 251658240
  br i1 %1662, label %1663, label %1667

; <label>:1663                                    ; preds = %1657
  %1664 = and i32 %1488, 65535
  %1665 = and i32 %1658, -65536
  %1666 = or i32 %1665, %1664
  br label %1667

; <label>:1667                                    ; preds = %1663, %1657
  %1668 = phi i32 [ %1666, %1663 ], [ %1658, %1657 ]
  %1669 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1493, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1670 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1669, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1671 = and i32 %1668, -16777216
  %1672 = icmp eq i32 %1671, 268435456
  br i1 %1672, label %1673, label %1677

; <label>:1673                                    ; preds = %1667
  %1674 = and i32 %1493, 65535
  %1675 = and i32 %1668, -65536
  %1676 = or i32 %1675, %1674
  br label %1677

; <label>:1677                                    ; preds = %1673, %1667
  %1678 = phi i32 [ %1676, %1673 ], [ %1668, %1667 ]
  %1679 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1494, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1680 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1679, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1681 = and i32 %1678, -16777216
  %1682 = icmp eq i32 %1681, 285212672
  br i1 %1682, label %1683, label %1687

; <label>:1683                                    ; preds = %1677
  %1684 = and i32 %1494, 65535
  %1685 = and i32 %1678, -65536
  %1686 = or i32 %1685, %1684
  br label %1687

; <label>:1687                                    ; preds = %1683, %1677
  %1688 = phi i32 [ %1686, %1683 ], [ %1678, %1677 ]
  %1689 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1495, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1690 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1689, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1691 = and i32 %1688, -16777216
  %1692 = icmp eq i32 %1691, 301989888
  br i1 %1692, label %1693, label %1697

; <label>:1693                                    ; preds = %1687
  %1694 = and i32 %1495, 65535
  %1695 = and i32 %1688, -65536
  %1696 = or i32 %1695, %1694
  br label %1697

; <label>:1697                                    ; preds = %1693, %1687
  %1698 = phi i32 [ %1696, %1693 ], [ %1688, %1687 ]
  %1699 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1496, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1700 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1699, %dx.types.ResourceProperties { i32 1, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture1D<4xF32>
  %1701 = and i32 %1698, -16777216
  %1702 = icmp eq i32 %1701, 318767104
  br i1 %1702, label %1703, label %1707

; <label>:1703                                    ; preds = %1697
  %1704 = and i32 %1496, 65535
  %1705 = and i32 %1698, -65536
  %1706 = or i32 %1705, %1704
  br label %1707

; <label>:1707                                    ; preds = %1703, %1697
  %1708 = phi i32 [ %1706, %1703 ], [ %1698, %1697 ]
  %1709 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1503, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1710 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1709, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %1711 = and i32 %1708, -16777216
  %1712 = icmp eq i32 %1711, 335544320
  br i1 %1712, label %1713, label %1717

; <label>:1713                                    ; preds = %1707
  %1714 = and i32 %1503, 65535
  %1715 = and i32 %1708, -65536
  %1716 = or i32 %1715, %1714
  br label %1717

; <label>:1717                                    ; preds = %1713, %1707
  %1718 = phi i32 [ %1716, %1713 ], [ %1708, %1707 ]
  %1719 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1504, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1720 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1719, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1721 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1505, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1722 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1721, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1723 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1506, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1724 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1723, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1725 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1511, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1726 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1725, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1727 = fcmp fast ogt float %1368, 0.000000e+00
  %1728 = select i1 %1727, float %834, float %784
  %1729 = select i1 %1727, float %835, float %785
  %1730 = fmul fast float %1728, %1276
  %1731 = fmul fast float %1730, %1383
  %1732 = fmul fast float %1729, %1277
  %1733 = fmul fast float %1732, %1383
  %1734 = fadd fast float %1731, %1278
  %1735 = fadd fast float %1733, %1279
  %1736 = call float @dx.op.unary.f32(i32 84, float %1734)  ; DerivCoarseY(value)
  %1737 = call float @dx.op.unary.f32(i32 84, float %1735)  ; DerivCoarseY(value)
  %1738 = call float @dx.op.unary.f32(i32 83, float %1734)  ; DerivCoarseX(value)
  %1739 = call float @dx.op.unary.f32(i32 83, float %1735)  ; DerivCoarseX(value)
  %1740 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %38, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1741 = extractvalue %dx.types.CBufRet.f32 %1740, 0
  %1742 = fmul fast float %1741, %1738
  %1743 = fmul fast float %1741, %1739
  %1744 = extractvalue %dx.types.CBufRet.f32 %1740, 1
  %1745 = fmul fast float %1744, %1736
  %1746 = fmul fast float %1744, %1737
  %1747 = icmp ne i32 %1472, -1
  %1748 = and i32 %1718, 65535
  %1749 = icmp eq i32 %1472, %1748
  %1750 = and i1 %1747, %1749
  br i1 %1750, label %1751, label %1769

; <label>:1751                                    ; preds = %1717
  %1752 = call float @dx.op.dot2.f32(i32 54, float %1742, float %1743, float %1742, float %1743)  ; Dot2(ax,ay,bx,by)
  %1753 = call float @dx.op.dot2.f32(i32 54, float %1745, float %1746, float %1745, float %1746)  ; Dot2(ax,ay,bx,by)
  %1754 = call float @dx.op.unary.f32(i32 24, float %1752)  ; Sqrt(value)
  %1755 = call float @dx.op.unary.f32(i32 24, float %1753)  ; Sqrt(value)
  %1756 = call float @dx.op.binary.f32(i32 35, float %1754, float %1755)  ; FMax(a,b)
  %1757 = call float @dx.op.binary.f32(i32 36, float %1754, float %1755)  ; FMin(a,b)
  %1758 = fdiv fast float %1756, %1757
  %1759 = call float @dx.op.unary.f32(i32 28, float %1758)  ; Round_pi(value)
  %1760 = call float @dx.op.binary.f32(i32 36, float %1759, float 4.000000e+00)  ; FMin(a,b)
  %1761 = fmul fast float %1756, 8.192000e+03
  %1762 = fdiv fast float %1761, %1760
  %1763 = call float @dx.op.unary.f32(i32 23, float %1762)  ; Log(value)
  %1764 = fptoui float %1763 to i32
  %1765 = shl i32 %1764, 20
  %1766 = and i32 %1765, 15728640
  %1767 = and i32 %1718, -15728641
  %1768 = or i32 %1766, %1767
  br label %1769

; <label>:1769                                    ; preds = %1751, %1717
  %1770 = phi i32 [ %1768, %1751 ], [ %1718, %1717 ]
  %1771 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1772 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1580, %dx.types.Handle %1771, float %1734, float %1735, float undef, float undef, i32 0, i32 0, i32 undef, float %1742, float %1743, float undef, float %1745, float %1746, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1773 = extractvalue %dx.types.ResRet.f32 %1772, 0
  %1774 = extractvalue %dx.types.ResRet.f32 %1772, 1
  %1775 = extractvalue %dx.types.ResRet.f32 %1772, 2
  %1776 = icmp ne i32 %1469, -1
  %1777 = and i32 %1770, 65535
  %1778 = icmp eq i32 %1469, %1777
  %1779 = and i1 %1776, %1778
  br i1 %1779, label %1780, label %1798

; <label>:1780                                    ; preds = %1769
  %1781 = call float @dx.op.dot2.f32(i32 54, float %1742, float %1743, float %1742, float %1743)  ; Dot2(ax,ay,bx,by)
  %1782 = call float @dx.op.dot2.f32(i32 54, float %1745, float %1746, float %1745, float %1746)  ; Dot2(ax,ay,bx,by)
  %1783 = call float @dx.op.unary.f32(i32 24, float %1781)  ; Sqrt(value)
  %1784 = call float @dx.op.unary.f32(i32 24, float %1782)  ; Sqrt(value)
  %1785 = call float @dx.op.binary.f32(i32 35, float %1783, float %1784)  ; FMax(a,b)
  %1786 = call float @dx.op.binary.f32(i32 36, float %1783, float %1784)  ; FMin(a,b)
  %1787 = fdiv fast float %1785, %1786
  %1788 = call float @dx.op.unary.f32(i32 28, float %1787)  ; Round_pi(value)
  %1789 = call float @dx.op.binary.f32(i32 36, float %1788, float 4.000000e+00)  ; FMin(a,b)
  %1790 = fmul fast float %1785, 8.192000e+03
  %1791 = fdiv fast float %1790, %1789
  %1792 = call float @dx.op.unary.f32(i32 23, float %1791)  ; Log(value)
  %1793 = fptoui float %1792 to i32
  %1794 = shl i32 %1793, 20
  %1795 = and i32 %1794, 15728640
  %1796 = and i32 %1770, -15728641
  %1797 = or i32 %1795, %1796
  br label %1798

; <label>:1798                                    ; preds = %1780, %1769
  %1799 = phi i32 [ %1797, %1780 ], [ %1770, %1769 ]
  %1800 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1550, %dx.types.Handle %1771, float %1734, float %1735, float undef, float undef, i32 0, i32 0, i32 undef, float %1742, float %1743, float undef, float %1745, float %1746, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1801 = extractvalue %dx.types.ResRet.f32 %1800, 0
  %1802 = extractvalue %dx.types.ResRet.f32 %1800, 1
  %1803 = extractvalue %dx.types.ResRet.f32 %1800, 2
  %1804 = extractvalue %dx.types.ResRet.f32 %1800, 3
  %1805 = fmul fast float %1802, 2.000000e+00
  %1806 = fmul fast float %1804, 2.000000e+00
  %1807 = fadd fast float %1805, -1.000000e+00
  %1808 = fadd fast float %1806, -1.000000e+00
  %1809 = fmul fast float %1807, %1807
  %1810 = fcmp fast ogt float %1807, 0.000000e+00
  %1811 = fsub fast float -0.000000e+00, %1809
  %1812 = select i1 %1810, float %1809, float %1811
  %1813 = fmul fast float %1808, %1808
  %1814 = fcmp fast ogt float %1808, 0.000000e+00
  %1815 = fsub fast float -0.000000e+00, %1813
  %1816 = select i1 %1814, float %1813, float %1815
  %1817 = fadd fast float %1812, %1816
  %1818 = fmul fast float %1817, 5.000000e-01
  %1819 = fsub fast float %1812, %1816
  %1820 = fmul fast float %1819, 5.000000e-01
  %1821 = call float @dx.op.unary.f32(i32 6, float %1818)  ; FAbs(value)
  %1822 = fsub fast float 1.000000e+00, %1821
  %1823 = call float @dx.op.unary.f32(i32 6, float %1820)  ; FAbs(value)
  %1824 = fsub fast float %1822, %1823
  %1825 = call float @dx.op.dot3.f32(i32 55, float %1818, float %1820, float %1824, float %1818, float %1820, float %1824)  ; Dot3(ax,ay,az,bx,by,bz)
  %1826 = call float @dx.op.unary.f32(i32 25, float %1825)  ; Rsqrt(value)
  %1827 = fmul fast float %1818, %1826
  %1828 = fmul fast float %1820, %1826
  %1829 = fmul fast float %1826, %1824
  %1830 = fmul fast float %1773, %1263
  %1831 = fmul fast float %1774, %1264
  %1832 = fmul fast float %1775, %1265
  %1833 = call float @dx.op.unary.f32(i32 84, float %834)  ; DerivCoarseY(value)
  %1834 = call float @dx.op.unary.f32(i32 84, float %835)  ; DerivCoarseY(value)
  %1835 = call float @dx.op.unary.f32(i32 83, float %834)  ; DerivCoarseX(value)
  %1836 = call float @dx.op.unary.f32(i32 83, float %835)  ; DerivCoarseX(value)
  %1837 = fmul fast float %1741, %1835
  %1838 = fmul fast float %1741, %1836
  %1839 = fmul fast float %1744, %1833
  %1840 = fmul fast float %1744, %1834
  %1841 = and i32 %1799, 65535
  %1842 = icmp eq i32 %1469, %1841
  %1843 = and i1 %1776, %1842
  br i1 %1843, label %1844, label %1862

; <label>:1844                                    ; preds = %1798
  %1845 = call float @dx.op.dot2.f32(i32 54, float %1837, float %1838, float %1837, float %1838)  ; Dot2(ax,ay,bx,by)
  %1846 = call float @dx.op.dot2.f32(i32 54, float %1839, float %1840, float %1839, float %1840)  ; Dot2(ax,ay,bx,by)
  %1847 = call float @dx.op.unary.f32(i32 24, float %1845)  ; Sqrt(value)
  %1848 = call float @dx.op.unary.f32(i32 24, float %1846)  ; Sqrt(value)
  %1849 = call float @dx.op.binary.f32(i32 35, float %1847, float %1848)  ; FMax(a,b)
  %1850 = call float @dx.op.binary.f32(i32 36, float %1847, float %1848)  ; FMin(a,b)
  %1851 = fdiv fast float %1849, %1850
  %1852 = call float @dx.op.unary.f32(i32 28, float %1851)  ; Round_pi(value)
  %1853 = call float @dx.op.binary.f32(i32 36, float %1852, float 4.000000e+00)  ; FMin(a,b)
  %1854 = fmul fast float %1849, 8.192000e+03
  %1855 = fdiv fast float %1854, %1853
  %1856 = call float @dx.op.unary.f32(i32 23, float %1855)  ; Log(value)
  %1857 = fptoui float %1856 to i32
  %1858 = shl i32 %1857, 20
  %1859 = and i32 %1858, 15728640
  %1860 = and i32 %1799, -15728641
  %1861 = or i32 %1859, %1860
  br label %1862

; <label>:1862                                    ; preds = %1844, %1798
  %1863 = phi i32 [ %1861, %1844 ], [ %1799, %1798 ]
  %1864 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1550, %dx.types.Handle %1771, float %834, float %835, float undef, float undef, i32 0, i32 0, i32 undef, float %1837, float %1838, float undef, float %1839, float %1840, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1865 = extractvalue %dx.types.ResRet.f32 %1864, 2
  %1866 = fmul fast float %1801, %1347
  %1867 = fcmp fast ogt float %1385, 0.000000e+00
  %1868 = select i1 %1867, float %834, float %1734
  %1869 = select i1 %1867, float %835, float %1735
  %1870 = call float @dx.op.unary.f32(i32 84, float %1868)  ; DerivCoarseY(value)
  %1871 = call float @dx.op.unary.f32(i32 84, float %1869)  ; DerivCoarseY(value)
  %1872 = call float @dx.op.unary.f32(i32 83, float %1868)  ; DerivCoarseX(value)
  %1873 = call float @dx.op.unary.f32(i32 83, float %1869)  ; DerivCoarseX(value)
  %1874 = fmul fast float %1741, %1872
  %1875 = fmul fast float %1741, %1873
  %1876 = fmul fast float %1744, %1870
  %1877 = fmul fast float %1744, %1871
  %1878 = icmp ne i32 %1478, -1
  %1879 = and i32 %1863, 65535
  %1880 = icmp eq i32 %1478, %1879
  %1881 = and i1 %1878, %1880
  br i1 %1881, label %1882, label %1900

; <label>:1882                                    ; preds = %1862
  %1883 = call float @dx.op.dot2.f32(i32 54, float %1874, float %1875, float %1874, float %1875)  ; Dot2(ax,ay,bx,by)
  %1884 = call float @dx.op.dot2.f32(i32 54, float %1876, float %1877, float %1876, float %1877)  ; Dot2(ax,ay,bx,by)
  %1885 = call float @dx.op.unary.f32(i32 24, float %1883)  ; Sqrt(value)
  %1886 = call float @dx.op.unary.f32(i32 24, float %1884)  ; Sqrt(value)
  %1887 = call float @dx.op.binary.f32(i32 35, float %1885, float %1886)  ; FMax(a,b)
  %1888 = call float @dx.op.binary.f32(i32 36, float %1885, float %1886)  ; FMin(a,b)
  %1889 = fdiv fast float %1887, %1888
  %1890 = call float @dx.op.unary.f32(i32 28, float %1889)  ; Round_pi(value)
  %1891 = call float @dx.op.binary.f32(i32 36, float %1890, float 4.000000e+00)  ; FMin(a,b)
  %1892 = fmul fast float %1887, 8.192000e+03
  %1893 = fdiv fast float %1892, %1891
  %1894 = call float @dx.op.unary.f32(i32 23, float %1893)  ; Log(value)
  %1895 = fptoui float %1894 to i32
  %1896 = shl i32 %1895, 20
  %1897 = and i32 %1896, 15728640
  %1898 = and i32 %1863, -15728641
  %1899 = or i32 %1897, %1898
  br label %1900

; <label>:1900                                    ; preds = %1882, %1862
  %1901 = phi i32 [ %1899, %1882 ], [ %1863, %1862 ]
  %1902 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1600, %dx.types.Handle %1771, float %1868, float %1869, float undef, float undef, i32 0, i32 0, i32 undef, float %1874, float %1875, float undef, float %1876, float %1877, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1903 = extractvalue %dx.types.ResRet.f32 %1902, 0
  %1904 = extractvalue %dx.types.ResRet.f32 %1902, 1
  %1905 = extractvalue %dx.types.ResRet.f32 %1902, 2
  %1906 = extractvalue %dx.types.ResRet.f32 %1902, 3
  %1907 = fcmp fast ogt float %1366, 0.000000e+00
  %1908 = select i1 %1907, float %1865, float %1803
  %1909 = fcmp fast ogt float %1393, 0.000000e+00
  br i1 %1909, label %1911, label %1910, !dx.controlflow.hints !77

; <label>:1910                                    ; preds = %1900
  br label %1911

; <label>:1911                                    ; preds = %1910, %1900
  %1912 = phi float [ %1734, %1910 ], [ %1735, %1900 ]
  %1913 = phi float [ %1735, %1910 ], [ %1734, %1900 ]
  %1914 = fmul fast float %1912, %1392
  %1915 = fmul fast float %1913, %1392
  %1916 = fcmp fast ogt float %1394, 0.000000e+00
  br i1 %1916, label %1917, label %1922, !dx.controlflow.hints !78

; <label>:1917                                    ; preds = %1911
  %1918 = fmul fast float %1914, %1280
  %1919 = fmul fast float %1915, %1281
  %1920 = fadd fast float %1918, %1282
  %1921 = fadd fast float %1919, %1283
  br label %1922

; <label>:1922                                    ; preds = %1917, %1911
  %1923 = phi float [ %1920, %1917 ], [ %1914, %1911 ]
  %1924 = phi float [ %1921, %1917 ], [ %1915, %1911 ]
  %1925 = call float @dx.op.unary.f32(i32 84, float %1923)  ; DerivCoarseY(value)
  %1926 = call float @dx.op.unary.f32(i32 84, float %1924)  ; DerivCoarseY(value)
  %1927 = call float @dx.op.unary.f32(i32 83, float %1923)  ; DerivCoarseX(value)
  %1928 = call float @dx.op.unary.f32(i32 83, float %1924)  ; DerivCoarseX(value)
  %1929 = fmul fast float %1741, %1927
  %1930 = fmul fast float %1741, %1928
  %1931 = fmul fast float %1744, %1925
  %1932 = fmul fast float %1744, %1926
  %1933 = icmp ne i32 %1480, -1
  %1934 = and i32 %1901, 65535
  %1935 = icmp eq i32 %1480, %1934
  %1936 = and i1 %1933, %1935
  br i1 %1936, label %1937, label %1955

; <label>:1937                                    ; preds = %1922
  %1938 = call float @dx.op.dot2.f32(i32 54, float %1929, float %1930, float %1929, float %1930)  ; Dot2(ax,ay,bx,by)
  %1939 = call float @dx.op.dot2.f32(i32 54, float %1931, float %1932, float %1931, float %1932)  ; Dot2(ax,ay,bx,by)
  %1940 = call float @dx.op.unary.f32(i32 24, float %1938)  ; Sqrt(value)
  %1941 = call float @dx.op.unary.f32(i32 24, float %1939)  ; Sqrt(value)
  %1942 = call float @dx.op.binary.f32(i32 35, float %1940, float %1941)  ; FMax(a,b)
  %1943 = call float @dx.op.binary.f32(i32 36, float %1940, float %1941)  ; FMin(a,b)
  %1944 = fdiv fast float %1942, %1943
  %1945 = call float @dx.op.unary.f32(i32 28, float %1944)  ; Round_pi(value)
  %1946 = call float @dx.op.binary.f32(i32 36, float %1945, float 4.000000e+00)  ; FMin(a,b)
  %1947 = fmul fast float %1942, 8.192000e+03
  %1948 = fdiv fast float %1947, %1946
  %1949 = call float @dx.op.unary.f32(i32 23, float %1948)  ; Log(value)
  %1950 = fptoui float %1949 to i32
  %1951 = shl i32 %1950, 20
  %1952 = and i32 %1951, 15728640
  %1953 = and i32 %1901, -15728641
  %1954 = or i32 %1952, %1953
  br label %1955

; <label>:1955                                    ; preds = %1937, %1922
  %1956 = phi i32 [ %1954, %1937 ], [ %1901, %1922 ]
  %1957 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1620, %dx.types.Handle %1771, float %1923, float %1924, float undef, float undef, i32 0, i32 0, i32 undef, float %1929, float %1930, float undef, float %1931, float %1932, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1958 = extractvalue %dx.types.ResRet.f32 %1957, 0
  %1959 = extractvalue %dx.types.ResRet.f32 %1957, 1
  %1960 = extractvalue %dx.types.ResRet.f32 %1957, 2
  %1961 = extractvalue %dx.types.ResRet.f32 %1957, 3
  %1962 = fmul fast float %1959, 2.000000e+00
  %1963 = fmul fast float %1961, 2.000000e+00
  %1964 = fadd fast float %1962, -1.000000e+00
  %1965 = fadd fast float %1963, -1.000000e+00
  %1966 = fmul fast float %1964, %1964
  %1967 = fcmp fast ogt float %1964, 0.000000e+00
  %1968 = fsub fast float -0.000000e+00, %1966
  %1969 = select i1 %1967, float %1966, float %1968
  %1970 = fmul fast float %1965, %1965
  %1971 = fcmp fast ogt float %1965, 0.000000e+00
  %1972 = fsub fast float -0.000000e+00, %1970
  %1973 = select i1 %1971, float %1970, float %1972
  %1974 = fadd fast float %1969, %1973
  %1975 = fmul fast float %1974, 5.000000e-01
  %1976 = fsub fast float %1969, %1973
  %1977 = fmul fast float %1976, 5.000000e-01
  %1978 = call float @dx.op.unary.f32(i32 6, float %1975)  ; FAbs(value)
  %1979 = fsub fast float 1.000000e+00, %1978
  %1980 = call float @dx.op.unary.f32(i32 6, float %1977)  ; FAbs(value)
  %1981 = fsub fast float %1979, %1980
  %1982 = call float @dx.op.dot3.f32(i32 55, float %1975, float %1977, float %1981, float %1975, float %1977, float %1981)  ; Dot3(ax,ay,az,bx,by,bz)
  %1983 = call float @dx.op.unary.f32(i32 25, float %1982)  ; Rsqrt(value)
  %1984 = fmul fast float %1975, %1983
  %1985 = fmul fast float %1977, %1983
  %1986 = icmp ne i32 %1479, -1
  %1987 = and i32 %1956, 65535
  %1988 = icmp eq i32 %1479, %1987
  %1989 = and i1 %1986, %1988
  br i1 %1989, label %1990, label %2008

; <label>:1990                                    ; preds = %1955
  %1991 = call float @dx.op.dot2.f32(i32 54, float %1929, float %1930, float %1929, float %1930)  ; Dot2(ax,ay,bx,by)
  %1992 = call float @dx.op.dot2.f32(i32 54, float %1931, float %1932, float %1931, float %1932)  ; Dot2(ax,ay,bx,by)
  %1993 = call float @dx.op.unary.f32(i32 24, float %1991)  ; Sqrt(value)
  %1994 = call float @dx.op.unary.f32(i32 24, float %1992)  ; Sqrt(value)
  %1995 = call float @dx.op.binary.f32(i32 35, float %1993, float %1994)  ; FMax(a,b)
  %1996 = call float @dx.op.binary.f32(i32 36, float %1993, float %1994)  ; FMin(a,b)
  %1997 = fdiv fast float %1995, %1996
  %1998 = call float @dx.op.unary.f32(i32 28, float %1997)  ; Round_pi(value)
  %1999 = call float @dx.op.binary.f32(i32 36, float %1998, float 4.000000e+00)  ; FMin(a,b)
  %2000 = fmul fast float %1995, 8.192000e+03
  %2001 = fdiv fast float %2000, %1999
  %2002 = call float @dx.op.unary.f32(i32 23, float %2001)  ; Log(value)
  %2003 = fptoui float %2002 to i32
  %2004 = shl i32 %2003, 20
  %2005 = and i32 %2004, 15728640
  %2006 = and i32 %1956, -15728641
  %2007 = or i32 %2005, %2006
  br label %2008

; <label>:2008                                    ; preds = %1990, %1955
  %2009 = phi i32 [ %2007, %1990 ], [ %1956, %1955 ]
  %2010 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1610, %dx.types.Handle %1771, float %1923, float %1924, float undef, float undef, i32 0, i32 0, i32 undef, float %1929, float %1930, float undef, float %1931, float %1932, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2011 = extractvalue %dx.types.ResRet.f32 %2010, 0
  %2012 = extractvalue %dx.types.ResRet.f32 %2010, 1
  %2013 = extractvalue %dx.types.ResRet.f32 %2010, 2
  %2014 = extractvalue %dx.types.ResRet.f32 %2010, 3
  %2015 = fsub fast float 1.000000e+00, %2014
  br i1 %1909, label %2016, label %2019, !dx.controlflow.hints !79

; <label>:2016                                    ; preds = %2008
  %2017 = fsub fast float -0.000000e+00, %1985
  %2018 = fsub fast float -0.000000e+00, %1984
  br label %2019

; <label>:2019                                    ; preds = %2016, %2008
  %2020 = phi float [ %2017, %2016 ], [ %1984, %2008 ]
  %2021 = phi float [ %2018, %2016 ], [ %1985, %2008 ]
  %2022 = fcmp fast ogt float %1403, 0.000000e+00
  br i1 %2022, label %2024, label %2023, !dx.controlflow.hints !77

; <label>:2023                                    ; preds = %2019
  br label %2024

; <label>:2024                                    ; preds = %2023, %2019
  %2025 = phi float [ %1734, %2023 ], [ %1735, %2019 ]
  %2026 = phi float [ %1735, %2023 ], [ %1734, %2019 ]
  %2027 = fmul fast float %2025, %1402
  %2028 = fmul fast float %2026, %1402
  %2029 = fcmp fast ogt float %1404, 0.000000e+00
  br i1 %2029, label %2030, label %2035, !dx.controlflow.hints !78

; <label>:2030                                    ; preds = %2024
  %2031 = fmul fast float %2027, %1288
  %2032 = fmul fast float %2028, %1289
  %2033 = fadd fast float %2031, %1290
  %2034 = fadd fast float %2032, %1291
  br label %2035

; <label>:2035                                    ; preds = %2030, %2024
  %2036 = phi float [ %2033, %2030 ], [ %2027, %2024 ]
  %2037 = phi float [ %2034, %2030 ], [ %2028, %2024 ]
  %2038 = call float @dx.op.unary.f32(i32 84, float %2036)  ; DerivCoarseY(value)
  %2039 = call float @dx.op.unary.f32(i32 84, float %2037)  ; DerivCoarseY(value)
  %2040 = call float @dx.op.unary.f32(i32 83, float %2036)  ; DerivCoarseX(value)
  %2041 = call float @dx.op.unary.f32(i32 83, float %2037)  ; DerivCoarseX(value)
  %2042 = fmul fast float %1741, %2040
  %2043 = fmul fast float %1741, %2041
  %2044 = fmul fast float %1744, %2038
  %2045 = fmul fast float %1744, %2039
  %2046 = icmp ne i32 %1486, -1
  %2047 = and i32 %2009, 65535
  %2048 = icmp eq i32 %1486, %2047
  %2049 = and i1 %2046, %2048
  br i1 %2049, label %2050, label %2068

; <label>:2050                                    ; preds = %2035
  %2051 = call float @dx.op.dot2.f32(i32 54, float %2042, float %2043, float %2042, float %2043)  ; Dot2(ax,ay,bx,by)
  %2052 = call float @dx.op.dot2.f32(i32 54, float %2044, float %2045, float %2044, float %2045)  ; Dot2(ax,ay,bx,by)
  %2053 = call float @dx.op.unary.f32(i32 24, float %2051)  ; Sqrt(value)
  %2054 = call float @dx.op.unary.f32(i32 24, float %2052)  ; Sqrt(value)
  %2055 = call float @dx.op.binary.f32(i32 35, float %2053, float %2054)  ; FMax(a,b)
  %2056 = call float @dx.op.binary.f32(i32 36, float %2053, float %2054)  ; FMin(a,b)
  %2057 = fdiv fast float %2055, %2056
  %2058 = call float @dx.op.unary.f32(i32 28, float %2057)  ; Round_pi(value)
  %2059 = call float @dx.op.binary.f32(i32 36, float %2058, float 4.000000e+00)  ; FMin(a,b)
  %2060 = fmul fast float %2055, 8.192000e+03
  %2061 = fdiv fast float %2060, %2059
  %2062 = call float @dx.op.unary.f32(i32 23, float %2061)  ; Log(value)
  %2063 = fptoui float %2062 to i32
  %2064 = shl i32 %2063, 20
  %2065 = and i32 %2064, 15728640
  %2066 = and i32 %2009, -15728641
  %2067 = or i32 %2065, %2066
  br label %2068

; <label>:2068                                    ; preds = %2050, %2035
  %2069 = phi i32 [ %2067, %2050 ], [ %2009, %2035 ]
  %2070 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1640, %dx.types.Handle %1771, float %2036, float %2037, float undef, float undef, i32 0, i32 0, i32 undef, float %2042, float %2043, float undef, float %2044, float %2045, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2071 = extractvalue %dx.types.ResRet.f32 %2070, 0
  %2072 = extractvalue %dx.types.ResRet.f32 %2070, 1
  %2073 = extractvalue %dx.types.ResRet.f32 %2070, 2
  %2074 = extractvalue %dx.types.ResRet.f32 %2070, 3
  %2075 = fmul fast float %2072, 2.000000e+00
  %2076 = fmul fast float %2074, 2.000000e+00
  %2077 = fadd fast float %2075, -1.000000e+00
  %2078 = fadd fast float %2076, -1.000000e+00
  %2079 = fmul fast float %2077, %2077
  %2080 = fcmp fast ogt float %2077, 0.000000e+00
  %2081 = fsub fast float -0.000000e+00, %2079
  %2082 = select i1 %2080, float %2079, float %2081
  %2083 = fmul fast float %2078, %2078
  %2084 = fcmp fast ogt float %2078, 0.000000e+00
  %2085 = fsub fast float -0.000000e+00, %2083
  %2086 = select i1 %2084, float %2083, float %2085
  %2087 = fadd fast float %2082, %2086
  %2088 = fmul fast float %2087, 5.000000e-01
  %2089 = fsub fast float %2082, %2086
  %2090 = fmul fast float %2089, 5.000000e-01
  %2091 = call float @dx.op.unary.f32(i32 6, float %2088)  ; FAbs(value)
  %2092 = fsub fast float 1.000000e+00, %2091
  %2093 = call float @dx.op.unary.f32(i32 6, float %2090)  ; FAbs(value)
  %2094 = fsub fast float %2092, %2093
  %2095 = call float @dx.op.dot3.f32(i32 55, float %2088, float %2090, float %2094, float %2088, float %2090, float %2094)  ; Dot3(ax,ay,az,bx,by,bz)
  %2096 = call float @dx.op.unary.f32(i32 25, float %2095)  ; Rsqrt(value)
  %2097 = fmul fast float %2088, %2096
  %2098 = fmul fast float %2090, %2096
  %2099 = icmp ne i32 %1485, -1
  %2100 = and i32 %2069, 65535
  %2101 = icmp eq i32 %1485, %2100
  %2102 = and i1 %2099, %2101
  br i1 %2102, label %2103, label %2121

; <label>:2103                                    ; preds = %2068
  %2104 = call float @dx.op.dot2.f32(i32 54, float %2042, float %2043, float %2042, float %2043)  ; Dot2(ax,ay,bx,by)
  %2105 = call float @dx.op.dot2.f32(i32 54, float %2044, float %2045, float %2044, float %2045)  ; Dot2(ax,ay,bx,by)
  %2106 = call float @dx.op.unary.f32(i32 24, float %2104)  ; Sqrt(value)
  %2107 = call float @dx.op.unary.f32(i32 24, float %2105)  ; Sqrt(value)
  %2108 = call float @dx.op.binary.f32(i32 35, float %2106, float %2107)  ; FMax(a,b)
  %2109 = call float @dx.op.binary.f32(i32 36, float %2106, float %2107)  ; FMin(a,b)
  %2110 = fdiv fast float %2108, %2109
  %2111 = call float @dx.op.unary.f32(i32 28, float %2110)  ; Round_pi(value)
  %2112 = call float @dx.op.binary.f32(i32 36, float %2111, float 4.000000e+00)  ; FMin(a,b)
  %2113 = fmul fast float %2108, 8.192000e+03
  %2114 = fdiv fast float %2113, %2112
  %2115 = call float @dx.op.unary.f32(i32 23, float %2114)  ; Log(value)
  %2116 = fptoui float %2115 to i32
  %2117 = shl i32 %2116, 20
  %2118 = and i32 %2117, 15728640
  %2119 = and i32 %2069, -15728641
  %2120 = or i32 %2118, %2119
  br label %2121

; <label>:2121                                    ; preds = %2103, %2068
  %2122 = phi i32 [ %2120, %2103 ], [ %2069, %2068 ]
  %2123 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1630, %dx.types.Handle %1771, float %2036, float %2037, float undef, float undef, i32 0, i32 0, i32 undef, float %2042, float %2043, float undef, float %2044, float %2045, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2124 = extractvalue %dx.types.ResRet.f32 %2123, 0
  %2125 = extractvalue %dx.types.ResRet.f32 %2123, 1
  %2126 = extractvalue %dx.types.ResRet.f32 %2123, 2
  %2127 = extractvalue %dx.types.ResRet.f32 %2123, 3
  %2128 = fsub fast float 1.000000e+00, %2127
  br i1 %2022, label %2129, label %2132, !dx.controlflow.hints !79

; <label>:2129                                    ; preds = %2121
  %2130 = fsub fast float -0.000000e+00, %2098
  %2131 = fsub fast float -0.000000e+00, %2097
  br label %2132

; <label>:2132                                    ; preds = %2129, %2121
  %2133 = phi float [ %2130, %2129 ], [ %2097, %2121 ]
  %2134 = phi float [ %2131, %2129 ], [ %2098, %2121 ]
  %2135 = fcmp fast ogt float %1415, 0.000000e+00
  br i1 %2135, label %2137, label %2136, !dx.controlflow.hints !77

; <label>:2136                                    ; preds = %2132
  br label %2137

; <label>:2137                                    ; preds = %2136, %2132
  %2138 = phi float [ %1734, %2136 ], [ %1735, %2132 ]
  %2139 = phi float [ %1735, %2136 ], [ %1734, %2132 ]
  %2140 = fmul fast float %2138, %1414
  %2141 = fmul fast float %2139, %1414
  %2142 = fcmp fast ogt float %1416, 0.000000e+00
  br i1 %2142, label %2143, label %2148, !dx.controlflow.hints !78

; <label>:2143                                    ; preds = %2137
  %2144 = fmul fast float %2140, %1296
  %2145 = fmul fast float %2141, %1297
  %2146 = fadd fast float %2144, %1298
  %2147 = fadd fast float %2145, %1299
  br label %2148

; <label>:2148                                    ; preds = %2143, %2137
  %2149 = phi float [ %2146, %2143 ], [ %2140, %2137 ]
  %2150 = phi float [ %2147, %2143 ], [ %2141, %2137 ]
  %2151 = call float @dx.op.unary.f32(i32 84, float %2149)  ; DerivCoarseY(value)
  %2152 = call float @dx.op.unary.f32(i32 84, float %2150)  ; DerivCoarseY(value)
  %2153 = call float @dx.op.unary.f32(i32 83, float %2149)  ; DerivCoarseX(value)
  %2154 = call float @dx.op.unary.f32(i32 83, float %2150)  ; DerivCoarseX(value)
  %2155 = fmul fast float %1741, %2153
  %2156 = fmul fast float %1741, %2154
  %2157 = fmul fast float %1744, %2151
  %2158 = fmul fast float %1744, %2152
  %2159 = icmp ne i32 %1488, -1
  %2160 = and i32 %2122, 65535
  %2161 = icmp eq i32 %1488, %2160
  %2162 = and i1 %2159, %2161
  br i1 %2162, label %2163, label %2181

; <label>:2163                                    ; preds = %2148
  %2164 = call float @dx.op.dot2.f32(i32 54, float %2155, float %2156, float %2155, float %2156)  ; Dot2(ax,ay,bx,by)
  %2165 = call float @dx.op.dot2.f32(i32 54, float %2157, float %2158, float %2157, float %2158)  ; Dot2(ax,ay,bx,by)
  %2166 = call float @dx.op.unary.f32(i32 24, float %2164)  ; Sqrt(value)
  %2167 = call float @dx.op.unary.f32(i32 24, float %2165)  ; Sqrt(value)
  %2168 = call float @dx.op.binary.f32(i32 35, float %2166, float %2167)  ; FMax(a,b)
  %2169 = call float @dx.op.binary.f32(i32 36, float %2166, float %2167)  ; FMin(a,b)
  %2170 = fdiv fast float %2168, %2169
  %2171 = call float @dx.op.unary.f32(i32 28, float %2170)  ; Round_pi(value)
  %2172 = call float @dx.op.binary.f32(i32 36, float %2171, float 4.000000e+00)  ; FMin(a,b)
  %2173 = fmul fast float %2168, 8.192000e+03
  %2174 = fdiv fast float %2173, %2172
  %2175 = call float @dx.op.unary.f32(i32 23, float %2174)  ; Log(value)
  %2176 = fptoui float %2175 to i32
  %2177 = shl i32 %2176, 20
  %2178 = and i32 %2177, 15728640
  %2179 = and i32 %2122, -15728641
  %2180 = or i32 %2178, %2179
  br label %2181

; <label>:2181                                    ; preds = %2163, %2148
  %2182 = phi i32 [ %2180, %2163 ], [ %2122, %2148 ]
  %2183 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1660, %dx.types.Handle %1771, float %2149, float %2150, float undef, float undef, i32 0, i32 0, i32 undef, float %2155, float %2156, float undef, float %2157, float %2158, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2184 = extractvalue %dx.types.ResRet.f32 %2183, 0
  %2185 = extractvalue %dx.types.ResRet.f32 %2183, 1
  %2186 = extractvalue %dx.types.ResRet.f32 %2183, 2
  %2187 = extractvalue %dx.types.ResRet.f32 %2183, 3
  %2188 = fmul fast float %2185, 2.000000e+00
  %2189 = fmul fast float %2187, 2.000000e+00
  %2190 = fadd fast float %2188, -1.000000e+00
  %2191 = fadd fast float %2189, -1.000000e+00
  %2192 = fmul fast float %2190, %2190
  %2193 = fcmp fast ogt float %2190, 0.000000e+00
  %2194 = fsub fast float -0.000000e+00, %2192
  %2195 = select i1 %2193, float %2192, float %2194
  %2196 = fmul fast float %2191, %2191
  %2197 = fcmp fast ogt float %2191, 0.000000e+00
  %2198 = fsub fast float -0.000000e+00, %2196
  %2199 = select i1 %2197, float %2196, float %2198
  %2200 = fadd fast float %2195, %2199
  %2201 = fmul fast float %2200, 5.000000e-01
  %2202 = fsub fast float %2195, %2199
  %2203 = fmul fast float %2202, 5.000000e-01
  %2204 = call float @dx.op.unary.f32(i32 6, float %2201)  ; FAbs(value)
  %2205 = fsub fast float 1.000000e+00, %2204
  %2206 = call float @dx.op.unary.f32(i32 6, float %2203)  ; FAbs(value)
  %2207 = fsub fast float %2205, %2206
  %2208 = call float @dx.op.dot3.f32(i32 55, float %2201, float %2203, float %2207, float %2201, float %2203, float %2207)  ; Dot3(ax,ay,az,bx,by,bz)
  %2209 = call float @dx.op.unary.f32(i32 25, float %2208)  ; Rsqrt(value)
  %2210 = fmul fast float %2201, %2209
  %2211 = fmul fast float %2203, %2209
  %2212 = icmp ne i32 %1487, -1
  %2213 = and i32 %2182, 65535
  %2214 = icmp eq i32 %1487, %2213
  %2215 = and i1 %2212, %2214
  br i1 %2215, label %2216, label %2234

; <label>:2216                                    ; preds = %2181
  %2217 = call float @dx.op.dot2.f32(i32 54, float %2155, float %2156, float %2155, float %2156)  ; Dot2(ax,ay,bx,by)
  %2218 = call float @dx.op.dot2.f32(i32 54, float %2157, float %2158, float %2157, float %2158)  ; Dot2(ax,ay,bx,by)
  %2219 = call float @dx.op.unary.f32(i32 24, float %2217)  ; Sqrt(value)
  %2220 = call float @dx.op.unary.f32(i32 24, float %2218)  ; Sqrt(value)
  %2221 = call float @dx.op.binary.f32(i32 35, float %2219, float %2220)  ; FMax(a,b)
  %2222 = call float @dx.op.binary.f32(i32 36, float %2219, float %2220)  ; FMin(a,b)
  %2223 = fdiv fast float %2221, %2222
  %2224 = call float @dx.op.unary.f32(i32 28, float %2223)  ; Round_pi(value)
  %2225 = call float @dx.op.binary.f32(i32 36, float %2224, float 4.000000e+00)  ; FMin(a,b)
  %2226 = fmul fast float %2221, 8.192000e+03
  %2227 = fdiv fast float %2226, %2225
  %2228 = call float @dx.op.unary.f32(i32 23, float %2227)  ; Log(value)
  %2229 = fptoui float %2228 to i32
  %2230 = shl i32 %2229, 20
  %2231 = and i32 %2230, 15728640
  %2232 = and i32 %2182, -15728641
  %2233 = or i32 %2231, %2232
  br label %2234

; <label>:2234                                    ; preds = %2216, %2181
  %2235 = phi i32 [ %2233, %2216 ], [ %2182, %2181 ]
  %2236 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1650, %dx.types.Handle %1771, float %2149, float %2150, float undef, float undef, i32 0, i32 0, i32 undef, float %2155, float %2156, float undef, float %2157, float %2158, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2237 = extractvalue %dx.types.ResRet.f32 %2236, 0
  %2238 = extractvalue %dx.types.ResRet.f32 %2236, 1
  %2239 = extractvalue %dx.types.ResRet.f32 %2236, 2
  %2240 = extractvalue %dx.types.ResRet.f32 %2236, 3
  %2241 = fsub fast float 1.000000e+00, %2240
  br i1 %2135, label %2242, label %2245, !dx.controlflow.hints !79

; <label>:2242                                    ; preds = %2234
  %2243 = fsub fast float -0.000000e+00, %2211
  %2244 = fsub fast float -0.000000e+00, %2210
  br label %2245

; <label>:2245                                    ; preds = %2242, %2234
  %2246 = phi float [ %2243, %2242 ], [ %2210, %2234 ]
  %2247 = phi float [ %2244, %2242 ], [ %2211, %2234 ]
  %2248 = fcmp fast ogt float %1386, 0.000000e+00
  br i1 %2248, label %2250, label %2249, !dx.controlflow.hints !80

; <label>:2249                                    ; preds = %2245
  br label %2250

; <label>:2250                                    ; preds = %2249, %2245
  %2251 = phi float [ %1830, %2249 ], [ 5.000000e-01, %2245 ]
  %2252 = phi float [ %1831, %2249 ], [ 5.000000e-01, %2245 ]
  %2253 = phi float [ %1832, %2249 ], [ 5.000000e-01, %2245 ]
  %2254 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1908)  ; FMin(a,b)
  br i1 %2248, label %2256, label %2255, !dx.controlflow.hints !81

; <label>:2255                                    ; preds = %2250
  br label %2256

; <label>:2256                                    ; preds = %2255, %2250
  %2257 = phi float [ %1866, %2255 ], [ 5.000000e-01, %2250 ]
  %2258 = fcmp fast ogt float %1388, 0.000000e+00
  br i1 %2258, label %2259, label %2260, !dx.controlflow.hints !82

; <label>:2259                                    ; preds = %2256
  br label %2260

; <label>:2260                                    ; preds = %2259, %2256
  %2261 = phi float [ %1903, %2259 ], [ 0.000000e+00, %2256 ]
  %2262 = fcmp fast ogt float %1400, 0.000000e+00
  br i1 %2262, label %2264, label %2263, !dx.controlflow.hints !83

; <label>:2263                                    ; preds = %2260
  br label %2264

; <label>:2264                                    ; preds = %2263, %2260
  %2265 = phi float [ 1.000000e+00, %2263 ], [ %1960, %2260 ]
  %2266 = call float @dx.op.unary.f32(i32 24, float %2011)  ; Sqrt(value)
  %2267 = call float @dx.op.unary.f32(i32 24, float %2012)  ; Sqrt(value)
  %2268 = call float @dx.op.unary.f32(i32 24, float %2013)  ; Sqrt(value)
  %2269 = fmul fast float %1395, 2.000000e+00
  %2270 = fcmp fast ogt float %1387, 0.000000e+00
  %2271 = fsub fast float 1.000000e+00, %1398
  %2272 = fadd fast float %1399, 1.000000e+00
  %2273 = fmul fast float %2272, %2271
  %2274 = fsub fast float %1399, %2273
  %2275 = fcmp fast oeq float %1399, 0.000000e+00
  %2276 = select i1 %2275, float 0x3F1A36E2E0000000, float %1399
  br i1 %2270, label %2277, label %2287, !dx.controlflow.hints !84

; <label>:2277                                    ; preds = %2264
  %2278 = fmul fast float %2265, %2261
  %2279 = fadd fast float %2274, %2278
  %2280 = call float @dx.op.unary.f32(i32 7, float %2279)  ; Saturate(value)
  %2281 = fdiv fast float %2280, %2276
  %2282 = call float @dx.op.unary.f32(i32 7, float %2281)  ; Saturate(value)
  %2283 = fmul fast float %2282, 2.000000e+00
  %2284 = fsub fast float 3.000000e+00, %2283
  %2285 = fmul fast float %2282, %2282
  %2286 = fmul fast float %2285, %2284
  br label %2297

; <label>:2287                                    ; preds = %2264
  %2288 = fadd fast float %2274, %2265
  %2289 = call float @dx.op.unary.f32(i32 7, float %2288)  ; Saturate(value)
  %2290 = fdiv fast float %2289, %2276
  %2291 = call float @dx.op.unary.f32(i32 7, float %2290)  ; Saturate(value)
  %2292 = fmul fast float %2291, 2.000000e+00
  %2293 = fsub fast float 3.000000e+00, %2292
  %2294 = fmul fast float %2291, %2291
  %2295 = fmul fast float %2294, %2261
  %2296 = fmul fast float %2295, %2293
  br label %2297

; <label>:2297                                    ; preds = %2287, %2277
  %2298 = phi float [ %2286, %2277 ], [ %2296, %2287 ]
  %2299 = fmul fast float %2269, %1958
  %2300 = fmul fast float %1396, 2.000000e+00
  %2301 = fmul fast float %1397, 2.000000e+00
  %2302 = fmul fast float %1284, 2.000000e+00
  %2303 = fmul fast float %2302, %2266
  %2304 = fmul fast float %1285, 2.000000e+00
  %2305 = fmul fast float %2304, %2267
  %2306 = fmul fast float %1286, 2.000000e+00
  %2307 = fmul fast float %2306, %2268
  %2308 = fmul fast float %2300, %2015
  %2309 = fmul fast float %2303, %2303
  %2310 = fmul fast float %2305, %2305
  %2311 = fmul fast float %2307, %2307
  %2312 = fmul fast float %2020, %2301
  %2313 = fmul fast float %2021, %2301
  %2314 = call float @dx.op.dot3.f32(i32 55, float %2312, float %2313, float 1.000000e+00, float %2312, float %2313, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2315 = call float @dx.op.unary.f32(i32 25, float %2314)  ; Rsqrt(value)
  %2316 = fsub fast float %2299, %2257
  %2317 = fmul fast float %2316, %1326
  %2318 = fmul fast float %2317, %2298
  %2319 = fadd fast float %2318, %2257
  %2320 = fsub fast float %2309, %2251
  %2321 = fsub fast float %2310, %2252
  %2322 = fsub fast float %2311, %2253
  %2323 = fmul fast float %2320, %1287
  %2324 = fmul fast float %2323, %2298
  %2325 = fmul fast float %2321, %1287
  %2326 = fmul fast float %2325, %2298
  %2327 = fmul fast float %2322, %1287
  %2328 = fmul fast float %2327, %2298
  %2329 = fadd fast float %2324, %2251
  %2330 = fadd fast float %2326, %2252
  %2331 = fadd fast float %2328, %2253
  %2332 = fadd fast float %2315, -1.000000e+00
  %2333 = fmul fast float %2298, %2312
  %2334 = fmul fast float %2333, %2315
  %2335 = fmul fast float %2298, %2313
  %2336 = fmul fast float %2335, %2315
  %2337 = fmul fast float %2332, %2298
  %2338 = fadd fast float %2337, 1.000000e+00
  %2339 = fsub fast float %2308, %1348
  %2340 = fmul fast float %2298, %2339
  %2341 = fadd fast float %2340, %1348
  %2342 = fmul fast float %1411, 2.000000e+00
  %2343 = fmul fast float %2298, %1960
  %2344 = fadd fast float %2342, -1.000000e+00
  %2345 = fadd fast float %2344, %2343
  %2346 = call float @dx.op.unary.f32(i32 7, float %2345)  ; Saturate(value)
  %2347 = fsub fast float %2073, %2346
  %2348 = call float @dx.op.unary.f32(i32 7, float %2347)  ; Saturate(value)
  %2349 = fcmp fast ogt float %1411, 0.000000e+00
  br i1 %2349, label %2351, label %2350, !dx.controlflow.hints !85

; <label>:2350                                    ; preds = %2297
  br label %2351

; <label>:2351                                    ; preds = %2350, %2297
  %2352 = phi float [ %2073, %2350 ], [ %2348, %2297 ]
  %2353 = fcmp fast ogt float %1389, 0.000000e+00
  br i1 %2353, label %2354, label %2355, !dx.controlflow.hints !82

; <label>:2354                                    ; preds = %2351
  br label %2355

; <label>:2355                                    ; preds = %2354, %2351
  %2356 = phi float [ %1904, %2354 ], [ 0.000000e+00, %2351 ]
  %2357 = fcmp fast ogt float %1410, 0.000000e+00
  br i1 %2357, label %2359, label %2358, !dx.controlflow.hints !83

; <label>:2358                                    ; preds = %2355
  br label %2359

; <label>:2359                                    ; preds = %2358, %2355
  %2360 = phi float [ 1.000000e+00, %2358 ], [ %2352, %2355 ]
  %2361 = call float @dx.op.unary.f32(i32 24, float %2124)  ; Sqrt(value)
  %2362 = call float @dx.op.unary.f32(i32 24, float %2125)  ; Sqrt(value)
  %2363 = call float @dx.op.unary.f32(i32 24, float %2126)  ; Sqrt(value)
  %2364 = fmul fast float %1405, 2.000000e+00
  %2365 = fsub fast float 1.000000e+00, %1408
  %2366 = fadd fast float %1409, 1.000000e+00
  %2367 = fmul fast float %2366, %2365
  %2368 = fsub fast float %1409, %2367
  %2369 = fcmp fast oeq float %1409, 0.000000e+00
  %2370 = select i1 %2369, float 0x3F1A36E2E0000000, float %1409
  br i1 %2270, label %2371, label %2399, !dx.controlflow.hints !84

; <label>:2371                                    ; preds = %2359
  %2372 = fmul fast float %2360, %2356
  %2373 = fmul fast float %2360, %2356
  %2374 = fmul fast float %2360, %2356
  %2375 = fadd fast float %2368, %2372
  %2376 = fadd fast float %2368, %2373
  %2377 = fadd fast float %2368, %2374
  %2378 = call float @dx.op.unary.f32(i32 7, float %2375)  ; Saturate(value)
  %2379 = call float @dx.op.unary.f32(i32 7, float %2376)  ; Saturate(value)
  %2380 = call float @dx.op.unary.f32(i32 7, float %2377)  ; Saturate(value)
  %2381 = fdiv fast float %2378, %2370
  %2382 = call float @dx.op.unary.f32(i32 7, float %2381)  ; Saturate(value)
  %2383 = fmul fast float %2382, 2.000000e+00
  %2384 = fsub fast float 3.000000e+00, %2383
  %2385 = fmul fast float %2382, %2382
  %2386 = fmul fast float %2385, %2384
  %2387 = fdiv fast float %2379, %2370
  %2388 = call float @dx.op.unary.f32(i32 7, float %2387)  ; Saturate(value)
  %2389 = fmul fast float %2388, 2.000000e+00
  %2390 = fsub fast float 3.000000e+00, %2389
  %2391 = fmul fast float %2388, %2388
  %2392 = fmul fast float %2391, %2390
  %2393 = fdiv fast float %2380, %2370
  %2394 = call float @dx.op.unary.f32(i32 7, float %2393)  ; Saturate(value)
  %2395 = fmul fast float %2394, 2.000000e+00
  %2396 = fsub fast float 3.000000e+00, %2395
  %2397 = fmul fast float %2394, %2394
  %2398 = fmul fast float %2397, %2396
  br label %2427

; <label>:2399                                    ; preds = %2359
  %2400 = fadd fast float %2368, %2360
  %2401 = fadd fast float %2368, %2360
  %2402 = fadd fast float %2368, %2360
  %2403 = call float @dx.op.unary.f32(i32 7, float %2400)  ; Saturate(value)
  %2404 = call float @dx.op.unary.f32(i32 7, float %2401)  ; Saturate(value)
  %2405 = call float @dx.op.unary.f32(i32 7, float %2402)  ; Saturate(value)
  %2406 = fdiv fast float %2403, %2370
  %2407 = call float @dx.op.unary.f32(i32 7, float %2406)  ; Saturate(value)
  %2408 = fmul fast float %2407, 2.000000e+00
  %2409 = fsub fast float 3.000000e+00, %2408
  %2410 = fdiv fast float %2404, %2370
  %2411 = call float @dx.op.unary.f32(i32 7, float %2410)  ; Saturate(value)
  %2412 = fmul fast float %2411, 2.000000e+00
  %2413 = fsub fast float 3.000000e+00, %2412
  %2414 = fdiv fast float %2405, %2370
  %2415 = call float @dx.op.unary.f32(i32 7, float %2414)  ; Saturate(value)
  %2416 = fmul fast float %2415, 2.000000e+00
  %2417 = fsub fast float 3.000000e+00, %2416
  %2418 = fmul fast float %2407, %2407
  %2419 = fmul fast float %2418, %2356
  %2420 = fmul fast float %2419, %2409
  %2421 = fmul fast float %2411, %2411
  %2422 = fmul fast float %2421, %2356
  %2423 = fmul fast float %2422, %2413
  %2424 = fmul fast float %2415, %2415
  %2425 = fmul fast float %2424, %2356
  %2426 = fmul fast float %2425, %2417
  br label %2427

; <label>:2427                                    ; preds = %2399, %2371
  %2428 = phi float [ %2386, %2371 ], [ %2420, %2399 ]
  %2429 = phi float [ %2392, %2371 ], [ %2423, %2399 ]
  %2430 = phi float [ %2398, %2371 ], [ %2426, %2399 ]
  %2431 = fmul fast float %2364, %2071
  %2432 = fmul fast float %1406, 2.000000e+00
  %2433 = fmul fast float %1407, 2.000000e+00
  %2434 = fmul fast float %1292, 2.000000e+00
  %2435 = fmul fast float %2434, %2361
  %2436 = fmul fast float %1293, 2.000000e+00
  %2437 = fmul fast float %2436, %2362
  %2438 = fmul fast float %1294, 2.000000e+00
  %2439 = fmul fast float %2438, %2363
  %2440 = fcmp fast ogt float %1413, 0.000000e+00
  br i1 %2440, label %2442, label %2441, !dx.controlflow.hints !86

; <label>:2441                                    ; preds = %2427
  br label %2442

; <label>:2442                                    ; preds = %2441, %2427
  %2443 = phi float [ 0.000000e+00, %2441 ], [ %2334, %2427 ]
  %2444 = phi float [ 0.000000e+00, %2441 ], [ %2336, %2427 ]
  %2445 = phi float [ 1.000000e+00, %2441 ], [ %2338, %2427 ]
  %2446 = fmul fast float %2432, %2128
  %2447 = fmul fast float %2435, %2435
  %2448 = fmul fast float %2437, %2437
  %2449 = fmul fast float %2439, %2439
  %2450 = fmul fast float %2133, %2433
  %2451 = fmul fast float %2134, %2433
  %2452 = fadd fast float %2443, %2450
  %2453 = fadd fast float %2444, %2451
  %2454 = call float @dx.op.dot3.f32(i32 55, float %2452, float %2453, float %2445, float %2452, float %2453, float %2445)  ; Dot3(ax,ay,az,bx,by,bz)
  %2455 = call float @dx.op.unary.f32(i32 25, float %2454)  ; Rsqrt(value)
  %2456 = fmul fast float %2455, %2452
  %2457 = fmul fast float %2455, %2453
  %2458 = fmul fast float %2455, %2445
  %2459 = fsub fast float %2431, %2319
  %2460 = fmul fast float %2459, %1327
  %2461 = fmul fast float %2460, %2428
  %2462 = fadd fast float %2461, %2319
  %2463 = fsub fast float %2447, %2329
  %2464 = fsub fast float %2448, %2330
  %2465 = fsub fast float %2449, %2331
  %2466 = fmul fast float %2463, %1295
  %2467 = fmul fast float %2466, %2428
  %2468 = fmul fast float %2464, %1295
  %2469 = fmul fast float %2468, %2429
  %2470 = fmul fast float %2465, %1295
  %2471 = fmul fast float %2470, %2430
  %2472 = fadd fast float %2467, %2329
  %2473 = fadd fast float %2469, %2330
  %2474 = fadd fast float %2471, %2331
  %2475 = fsub fast float %2456, %2334
  %2476 = fsub fast float %2457, %2336
  %2477 = fsub fast float %2458, %2338
  %2478 = fmul fast float %2475, %2428
  %2479 = fmul fast float %2476, %2429
  %2480 = fmul fast float %2477, %2430
  %2481 = fadd fast float %2478, %2334
  %2482 = fadd fast float %2479, %2336
  %2483 = fadd fast float %2480, %2338
  %2484 = fsub fast float %2446, %2341
  %2485 = fmul fast float %2428, %2484
  %2486 = fadd fast float %2485, %2341
  %2487 = fcmp fast ogt float %1427, 0.000000e+00
  br i1 %2487, label %2489, label %2488, !dx.controlflow.hints !77

; <label>:2488                                    ; preds = %2442
  br label %2489

; <label>:2489                                    ; preds = %2488, %2442
  %2490 = phi float [ %1734, %2488 ], [ %1735, %2442 ]
  %2491 = phi float [ %1735, %2488 ], [ %1734, %2442 ]
  %2492 = fmul fast float %2490, %1426
  %2493 = fmul fast float %2491, %1426
  %2494 = fcmp fast ogt float %1428, 0.000000e+00
  br i1 %2494, label %2495, label %2500, !dx.controlflow.hints !78

; <label>:2495                                    ; preds = %2489
  %2496 = fmul fast float %2492, %1304
  %2497 = fmul fast float %2493, %1305
  %2498 = fadd fast float %2496, %1306
  %2499 = fadd fast float %2497, %1307
  br label %2500

; <label>:2500                                    ; preds = %2495, %2489
  %2501 = phi float [ %2498, %2495 ], [ %2492, %2489 ]
  %2502 = phi float [ %2499, %2495 ], [ %2493, %2489 ]
  %2503 = call float @dx.op.unary.f32(i32 84, float %2501)  ; DerivCoarseY(value)
  %2504 = call float @dx.op.unary.f32(i32 84, float %2502)  ; DerivCoarseY(value)
  %2505 = call float @dx.op.unary.f32(i32 83, float %2501)  ; DerivCoarseX(value)
  %2506 = call float @dx.op.unary.f32(i32 83, float %2502)  ; DerivCoarseX(value)
  %2507 = fmul fast float %1741, %2505
  %2508 = fmul fast float %1741, %2506
  %2509 = fmul fast float %1744, %2503
  %2510 = fmul fast float %1744, %2504
  %2511 = icmp ne i32 %1494, -1
  %2512 = and i32 %2235, 65535
  %2513 = icmp eq i32 %1494, %2512
  %2514 = and i1 %2511, %2513
  br i1 %2514, label %2515, label %2533

; <label>:2515                                    ; preds = %2500
  %2516 = call float @dx.op.dot2.f32(i32 54, float %2507, float %2508, float %2507, float %2508)  ; Dot2(ax,ay,bx,by)
  %2517 = call float @dx.op.dot2.f32(i32 54, float %2509, float %2510, float %2509, float %2510)  ; Dot2(ax,ay,bx,by)
  %2518 = call float @dx.op.unary.f32(i32 24, float %2516)  ; Sqrt(value)
  %2519 = call float @dx.op.unary.f32(i32 24, float %2517)  ; Sqrt(value)
  %2520 = call float @dx.op.binary.f32(i32 35, float %2518, float %2519)  ; FMax(a,b)
  %2521 = call float @dx.op.binary.f32(i32 36, float %2518, float %2519)  ; FMin(a,b)
  %2522 = fdiv fast float %2520, %2521
  %2523 = call float @dx.op.unary.f32(i32 28, float %2522)  ; Round_pi(value)
  %2524 = call float @dx.op.binary.f32(i32 36, float %2523, float 4.000000e+00)  ; FMin(a,b)
  %2525 = fmul fast float %2520, 8.192000e+03
  %2526 = fdiv fast float %2525, %2524
  %2527 = call float @dx.op.unary.f32(i32 23, float %2526)  ; Log(value)
  %2528 = fptoui float %2527 to i32
  %2529 = shl i32 %2528, 20
  %2530 = and i32 %2529, 15728640
  %2531 = and i32 %2235, -15728641
  %2532 = or i32 %2530, %2531
  br label %2533

; <label>:2533                                    ; preds = %2515, %2500
  %2534 = phi i32 [ %2532, %2515 ], [ %2235, %2500 ]
  %2535 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1680, %dx.types.Handle %1771, float %2501, float %2502, float undef, float undef, i32 0, i32 0, i32 undef, float %2507, float %2508, float undef, float %2509, float %2510, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2536 = extractvalue %dx.types.ResRet.f32 %2535, 0
  %2537 = extractvalue %dx.types.ResRet.f32 %2535, 1
  %2538 = extractvalue %dx.types.ResRet.f32 %2535, 2
  %2539 = extractvalue %dx.types.ResRet.f32 %2535, 3
  %2540 = fmul fast float %2537, 2.000000e+00
  %2541 = fmul fast float %2539, 2.000000e+00
  %2542 = fadd fast float %2540, -1.000000e+00
  %2543 = fadd fast float %2541, -1.000000e+00
  %2544 = fmul fast float %2542, %2542
  %2545 = fcmp fast ogt float %2542, 0.000000e+00
  %2546 = fsub fast float -0.000000e+00, %2544
  %2547 = select i1 %2545, float %2544, float %2546
  %2548 = fmul fast float %2543, %2543
  %2549 = fcmp fast ogt float %2543, 0.000000e+00
  %2550 = fsub fast float -0.000000e+00, %2548
  %2551 = select i1 %2549, float %2548, float %2550
  %2552 = fadd fast float %2547, %2551
  %2553 = fmul fast float %2552, 5.000000e-01
  %2554 = fsub fast float %2547, %2551
  %2555 = fmul fast float %2554, 5.000000e-01
  %2556 = call float @dx.op.unary.f32(i32 6, float %2553)  ; FAbs(value)
  %2557 = fsub fast float 1.000000e+00, %2556
  %2558 = call float @dx.op.unary.f32(i32 6, float %2555)  ; FAbs(value)
  %2559 = fsub fast float %2557, %2558
  %2560 = call float @dx.op.dot3.f32(i32 55, float %2553, float %2555, float %2559, float %2553, float %2555, float %2559)  ; Dot3(ax,ay,az,bx,by,bz)
  %2561 = call float @dx.op.unary.f32(i32 25, float %2560)  ; Rsqrt(value)
  %2562 = fmul fast float %2553, %2561
  %2563 = fmul fast float %2555, %2561
  %2564 = icmp ne i32 %1493, -1
  %2565 = and i32 %2534, 65535
  %2566 = icmp eq i32 %1493, %2565
  %2567 = and i1 %2564, %2566
  br i1 %2567, label %2568, label %2586

; <label>:2568                                    ; preds = %2533
  %2569 = call float @dx.op.dot2.f32(i32 54, float %2507, float %2508, float %2507, float %2508)  ; Dot2(ax,ay,bx,by)
  %2570 = call float @dx.op.dot2.f32(i32 54, float %2509, float %2510, float %2509, float %2510)  ; Dot2(ax,ay,bx,by)
  %2571 = call float @dx.op.unary.f32(i32 24, float %2569)  ; Sqrt(value)
  %2572 = call float @dx.op.unary.f32(i32 24, float %2570)  ; Sqrt(value)
  %2573 = call float @dx.op.binary.f32(i32 35, float %2571, float %2572)  ; FMax(a,b)
  %2574 = call float @dx.op.binary.f32(i32 36, float %2571, float %2572)  ; FMin(a,b)
  %2575 = fdiv fast float %2573, %2574
  %2576 = call float @dx.op.unary.f32(i32 28, float %2575)  ; Round_pi(value)
  %2577 = call float @dx.op.binary.f32(i32 36, float %2576, float 4.000000e+00)  ; FMin(a,b)
  %2578 = fmul fast float %2573, 8.192000e+03
  %2579 = fdiv fast float %2578, %2577
  %2580 = call float @dx.op.unary.f32(i32 23, float %2579)  ; Log(value)
  %2581 = fptoui float %2580 to i32
  %2582 = shl i32 %2581, 20
  %2583 = and i32 %2582, 15728640
  %2584 = and i32 %2534, -15728641
  %2585 = or i32 %2583, %2584
  br label %2586

; <label>:2586                                    ; preds = %2568, %2533
  %2587 = phi i32 [ %2585, %2568 ], [ %2534, %2533 ]
  %2588 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1670, %dx.types.Handle %1771, float %2501, float %2502, float undef, float undef, i32 0, i32 0, i32 undef, float %2507, float %2508, float undef, float %2509, float %2510, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2589 = extractvalue %dx.types.ResRet.f32 %2588, 0
  %2590 = extractvalue %dx.types.ResRet.f32 %2588, 1
  %2591 = extractvalue %dx.types.ResRet.f32 %2588, 2
  %2592 = extractvalue %dx.types.ResRet.f32 %2588, 3
  %2593 = fsub fast float 1.000000e+00, %2592
  br i1 %2487, label %2594, label %2597, !dx.controlflow.hints !79

; <label>:2594                                    ; preds = %2586
  %2595 = fsub fast float -0.000000e+00, %2563
  %2596 = fsub fast float -0.000000e+00, %2562
  br label %2597

; <label>:2597                                    ; preds = %2594, %2586
  %2598 = phi float [ %2595, %2594 ], [ %2562, %2586 ]
  %2599 = phi float [ %2596, %2594 ], [ %2563, %2586 ]
  %2600 = icmp ne i32 %1470, -1
  %2601 = and i32 %2587, 65535
  %2602 = icmp eq i32 %1470, %2601
  %2603 = and i1 %2600, %2602
  br i1 %2603, label %2604, label %2622

; <label>:2604                                    ; preds = %2597
  %2605 = call float @dx.op.dot2.f32(i32 54, float %1742, float %1743, float %1742, float %1743)  ; Dot2(ax,ay,bx,by)
  %2606 = call float @dx.op.dot2.f32(i32 54, float %1745, float %1746, float %1745, float %1746)  ; Dot2(ax,ay,bx,by)
  %2607 = call float @dx.op.unary.f32(i32 24, float %2605)  ; Sqrt(value)
  %2608 = call float @dx.op.unary.f32(i32 24, float %2606)  ; Sqrt(value)
  %2609 = call float @dx.op.binary.f32(i32 35, float %2607, float %2608)  ; FMax(a,b)
  %2610 = call float @dx.op.binary.f32(i32 36, float %2607, float %2608)  ; FMin(a,b)
  %2611 = fdiv fast float %2609, %2610
  %2612 = call float @dx.op.unary.f32(i32 28, float %2611)  ; Round_pi(value)
  %2613 = call float @dx.op.binary.f32(i32 36, float %2612, float 4.000000e+00)  ; FMin(a,b)
  %2614 = fmul fast float %2609, 8.192000e+03
  %2615 = fdiv fast float %2614, %2613
  %2616 = call float @dx.op.unary.f32(i32 23, float %2615)  ; Log(value)
  %2617 = fptoui float %2616 to i32
  %2618 = shl i32 %2617, 20
  %2619 = and i32 %2618, 15728640
  %2620 = and i32 %2587, -15728641
  %2621 = or i32 %2619, %2620
  br label %2622

; <label>:2622                                    ; preds = %2604, %2597
  %2623 = phi i32 [ %2621, %2604 ], [ %2587, %2597 ]
  %2624 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1560, %dx.types.Handle %1771, float %1734, float %1735, float undef, float undef, i32 0, i32 0, i32 undef, float %1742, float %1743, float undef, float %1745, float %1746, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2625 = extractvalue %dx.types.ResRet.f32 %2624, 0
  %2626 = extractvalue %dx.types.ResRet.f32 %2624, 1
  %2627 = extractvalue %dx.types.ResRet.f32 %2624, 2
  %2628 = fmul fast float %1423, 2.000000e+00
  %2629 = fsub fast float %2073, %2343
  %2630 = fmul fast float %2428, %2629
  %2631 = fadd fast float %2630, %2343
  %2632 = fadd fast float %2628, -1.000000e+00
  %2633 = fadd fast float %2632, %2631
  %2634 = fadd fast float %2632, %2343
  %2635 = fadd fast float %2634, %2630
  %2636 = call float @dx.op.unary.f32(i32 7, float %2633)  ; Saturate(value)
  %2637 = call float @dx.op.unary.f32(i32 7, float %2635)  ; Saturate(value)
  %2638 = fsub fast float %2186, %2636
  %2639 = fsub fast float %2186, %2637
  %2640 = call float @dx.op.unary.f32(i32 7, float %2638)  ; Saturate(value)
  %2641 = call float @dx.op.unary.f32(i32 7, float %2639)  ; Saturate(value)
  %2642 = fcmp fast ogt float %1423, 0.000000e+00
  br i1 %2642, label %2644, label %2643, !dx.controlflow.hints !85

; <label>:2643                                    ; preds = %2622
  br label %2644

; <label>:2644                                    ; preds = %2643, %2622
  %2645 = phi float [ %2186, %2643 ], [ %2640, %2622 ]
  %2646 = phi float [ %2186, %2643 ], [ %2641, %2622 ]
  %2647 = fcmp fast ogt float %1390, 0.000000e+00
  br i1 %2647, label %2648, label %2649, !dx.controlflow.hints !82

; <label>:2648                                    ; preds = %2644
  br label %2649

; <label>:2649                                    ; preds = %2648, %2644
  %2650 = phi float [ %1905, %2648 ], [ 0.000000e+00, %2644 ]
  %2651 = fcmp fast ogt float %1422, 0.000000e+00
  br i1 %2651, label %2653, label %2652, !dx.controlflow.hints !83

; <label>:2652                                    ; preds = %2649
  br label %2653

; <label>:2653                                    ; preds = %2652, %2649
  %2654 = phi float [ 1.000000e+00, %2652 ], [ %2645, %2649 ]
  %2655 = phi float [ 1.000000e+00, %2652 ], [ %2646, %2649 ]
  %2656 = call float @dx.op.unary.f32(i32 24, float %2237)  ; Sqrt(value)
  %2657 = call float @dx.op.unary.f32(i32 24, float %2238)  ; Sqrt(value)
  %2658 = call float @dx.op.unary.f32(i32 24, float %2239)  ; Sqrt(value)
  %2659 = fmul fast float %1417, 2.000000e+00
  %2660 = fsub fast float 1.000000e+00, %1420
  %2661 = fadd fast float %1421, 1.000000e+00
  %2662 = fmul fast float %2661, %2660
  %2663 = fsub fast float %1421, %2662
  %2664 = fcmp fast oeq float %1421, 0.000000e+00
  %2665 = select i1 %2664, float 0x3F1A36E2E0000000, float %1421
  br i1 %2270, label %2666, label %2694, !dx.controlflow.hints !84

; <label>:2666                                    ; preds = %2653
  %2667 = fmul fast float %2654, %2650
  %2668 = fmul fast float %2655, %2650
  %2669 = fmul fast float %2655, %2650
  %2670 = fadd fast float %2663, %2667
  %2671 = fadd fast float %2663, %2668
  %2672 = fadd fast float %2663, %2669
  %2673 = call float @dx.op.unary.f32(i32 7, float %2670)  ; Saturate(value)
  %2674 = call float @dx.op.unary.f32(i32 7, float %2671)  ; Saturate(value)
  %2675 = call float @dx.op.unary.f32(i32 7, float %2672)  ; Saturate(value)
  %2676 = fdiv fast float %2673, %2665
  %2677 = call float @dx.op.unary.f32(i32 7, float %2676)  ; Saturate(value)
  %2678 = fmul fast float %2677, 2.000000e+00
  %2679 = fsub fast float 3.000000e+00, %2678
  %2680 = fmul fast float %2677, %2677
  %2681 = fmul fast float %2680, %2679
  %2682 = fdiv fast float %2674, %2665
  %2683 = call float @dx.op.unary.f32(i32 7, float %2682)  ; Saturate(value)
  %2684 = fmul fast float %2683, 2.000000e+00
  %2685 = fsub fast float 3.000000e+00, %2684
  %2686 = fmul fast float %2683, %2683
  %2687 = fmul fast float %2686, %2685
  %2688 = fdiv fast float %2675, %2665
  %2689 = call float @dx.op.unary.f32(i32 7, float %2688)  ; Saturate(value)
  %2690 = fmul fast float %2689, 2.000000e+00
  %2691 = fsub fast float 3.000000e+00, %2690
  %2692 = fmul fast float %2689, %2689
  %2693 = fmul fast float %2692, %2691
  br label %2722

; <label>:2694                                    ; preds = %2653
  %2695 = fadd fast float %2663, %2654
  %2696 = fadd fast float %2663, %2655
  %2697 = fadd fast float %2663, %2655
  %2698 = call float @dx.op.unary.f32(i32 7, float %2695)  ; Saturate(value)
  %2699 = call float @dx.op.unary.f32(i32 7, float %2696)  ; Saturate(value)
  %2700 = call float @dx.op.unary.f32(i32 7, float %2697)  ; Saturate(value)
  %2701 = fdiv fast float %2698, %2665
  %2702 = call float @dx.op.unary.f32(i32 7, float %2701)  ; Saturate(value)
  %2703 = fmul fast float %2702, 2.000000e+00
  %2704 = fsub fast float 3.000000e+00, %2703
  %2705 = fdiv fast float %2699, %2665
  %2706 = call float @dx.op.unary.f32(i32 7, float %2705)  ; Saturate(value)
  %2707 = fmul fast float %2706, 2.000000e+00
  %2708 = fsub fast float 3.000000e+00, %2707
  %2709 = fdiv fast float %2700, %2665
  %2710 = call float @dx.op.unary.f32(i32 7, float %2709)  ; Saturate(value)
  %2711 = fmul fast float %2710, 2.000000e+00
  %2712 = fsub fast float 3.000000e+00, %2711
  %2713 = fmul fast float %2702, %2702
  %2714 = fmul fast float %2713, %2650
  %2715 = fmul fast float %2714, %2704
  %2716 = fmul fast float %2706, %2706
  %2717 = fmul fast float %2716, %2650
  %2718 = fmul fast float %2717, %2708
  %2719 = fmul fast float %2710, %2710
  %2720 = fmul fast float %2719, %2650
  %2721 = fmul fast float %2720, %2712
  br label %2722

; <label>:2722                                    ; preds = %2694, %2666
  %2723 = phi float [ %2681, %2666 ], [ %2715, %2694 ]
  %2724 = phi float [ %2687, %2666 ], [ %2718, %2694 ]
  %2725 = phi float [ %2693, %2666 ], [ %2721, %2694 ]
  %2726 = fmul fast float %2659, %2184
  %2727 = fmul fast float %1418, 2.000000e+00
  %2728 = fmul fast float %1419, 2.000000e+00
  %2729 = fmul fast float %1300, 2.000000e+00
  %2730 = fmul fast float %2729, %2656
  %2731 = fmul fast float %1301, 2.000000e+00
  %2732 = fmul fast float %2731, %2657
  %2733 = fmul fast float %1302, 2.000000e+00
  %2734 = fmul fast float %2733, %2658
  %2735 = fcmp fast ogt float %1425, 0.000000e+00
  br i1 %2735, label %2737, label %2736, !dx.controlflow.hints !86

; <label>:2736                                    ; preds = %2722
  br label %2737

; <label>:2737                                    ; preds = %2736, %2722
  %2738 = phi float [ 0.000000e+00, %2736 ], [ %2481, %2722 ]
  %2739 = phi float [ 0.000000e+00, %2736 ], [ %2482, %2722 ]
  %2740 = phi float [ 1.000000e+00, %2736 ], [ %2483, %2722 ]
  %2741 = fmul fast float %2727, %2241
  %2742 = fmul fast float %2730, %2730
  %2743 = fmul fast float %2732, %2732
  %2744 = fmul fast float %2734, %2734
  %2745 = fmul fast float %2246, %2728
  %2746 = fmul fast float %2247, %2728
  %2747 = fadd fast float %2738, %2745
  %2748 = fadd fast float %2739, %2746
  %2749 = call float @dx.op.dot3.f32(i32 55, float %2747, float %2748, float %2740, float %2747, float %2748, float %2740)  ; Dot3(ax,ay,az,bx,by,bz)
  %2750 = call float @dx.op.unary.f32(i32 25, float %2749)  ; Rsqrt(value)
  %2751 = fmul fast float %2750, %2747
  %2752 = fmul fast float %2750, %2748
  %2753 = fmul fast float %2750, %2740
  %2754 = fsub fast float %2726, %2462
  %2755 = fmul fast float %2754, %1328
  %2756 = fmul fast float %2755, %2723
  %2757 = fadd fast float %2756, %2462
  %2758 = fsub fast float %2742, %2472
  %2759 = fsub fast float %2743, %2473
  %2760 = fsub fast float %2744, %2474
  %2761 = fmul fast float %2758, %1303
  %2762 = fmul fast float %2761, %2723
  %2763 = fmul fast float %2759, %1303
  %2764 = fmul fast float %2763, %2724
  %2765 = fmul fast float %2760, %1303
  %2766 = fmul fast float %2765, %2725
  %2767 = fadd fast float %2762, %2472
  %2768 = fadd fast float %2764, %2473
  %2769 = fadd fast float %2766, %2474
  %2770 = fsub fast float %2751, %2481
  %2771 = fsub fast float %2752, %2482
  %2772 = fsub fast float %2753, %2483
  %2773 = fmul fast float %2770, %2723
  %2774 = fmul fast float %2771, %2724
  %2775 = fmul fast float %2772, %2725
  %2776 = fadd fast float %2773, %2481
  %2777 = fadd fast float %2774, %2482
  %2778 = fadd fast float %2775, %2483
  %2779 = fsub fast float %2741, %2486
  %2780 = fmul fast float %2723, %2779
  %2781 = fadd fast float %2780, %2486
  %2782 = fsub fast float 1.000000e+00, %2254
  %2783 = uitofp i32 %165 to float
  %2784 = fptoui float %2783 to i32
  %2785 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %2786 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2785, i32 %2784, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2787 = extractvalue %dx.types.ResRet.i32 %2786, 0
  %2788 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2789 = extractvalue %dx.types.CBufRet.f32 %2788, 2
  %2790 = fptoui float %2789 to i32
  %2791 = icmp eq i32 %2787, 0
  %2792 = icmp uge i32 %2787, %2790
  %2793 = or i1 %2791, %2792
  br i1 %2793, label %2800, label %2794

; <label>:2794                                    ; preds = %2737
  %2795 = extractvalue %dx.types.CBufRet.f32 %2788, 1
  %2796 = fptosi float %2795 to i32
  %2797 = shl i32 %2787, 2
  %2798 = mul i32 %2797, %2796
  %2799 = uitofp i32 %2798 to float
  br label %2800

; <label>:2800                                    ; preds = %2794, %2737
  %2801 = phi float [ %2799, %2794 ], [ 0.000000e+00, %2737 ]
  %2802 = call float @dx.op.binary.f32(i32 35, float %2298, float %2428)  ; FMax(a,b)
  %2803 = call float @dx.op.binary.f32(i32 35, float %2298, float %2429)  ; FMax(a,b)
  %2804 = call float @dx.op.binary.f32(i32 35, float %2298, float %2430)  ; FMax(a,b)
  %2805 = call float @dx.op.binary.f32(i32 35, float %2723, float 0.000000e+00)  ; FMax(a,b)
  %2806 = call float @dx.op.binary.f32(i32 35, float %2724, float 0.000000e+00)  ; FMax(a,b)
  %2807 = call float @dx.op.binary.f32(i32 35, float %2725, float 0.000000e+00)  ; FMax(a,b)
  %2808 = call float @dx.op.binary.f32(i32 35, float %2805, float %2802)  ; FMax(a,b)
  %2809 = call float @dx.op.binary.f32(i32 35, float %2806, float %2803)  ; FMax(a,b)
  %2810 = call float @dx.op.binary.f32(i32 35, float %2807, float %2804)  ; FMax(a,b)
  %2811 = fmul fast float %2782, %1353
  %2812 = fmul fast float %1866, 2.000000e+00
  %2813 = fmul fast float %2812, %2757
  %2814 = select i1 %2248, float %2813, float %2757
  %2815 = fsub fast float %2814, %1866
  %2816 = fmul fast float %2808, %2815
  %2817 = fadd fast float %2816, %1866
  %2818 = fmul fast float %1348, 2.000000e+00
  %2819 = fmul fast float %2818, %2781
  %2820 = select i1 %2248, float %2819, float %2781
  %2821 = fsub fast float %2820, %1348
  %2822 = fmul fast float %2808, %2821
  %2823 = fadd fast float %2822, %1348
  %2824 = fmul fast float %1830, 2.000000e+00
  %2825 = fmul fast float %2824, %2767
  %2826 = fmul fast float %1831, 2.000000e+00
  %2827 = fmul fast float %2826, %2768
  %2828 = fmul fast float %1832, 2.000000e+00
  %2829 = fmul fast float %2828, %2769
  %2830 = select i1 %2248, float %2825, float %2767
  %2831 = select i1 %2248, float %2827, float %2768
  %2832 = select i1 %2248, float %2829, float %2769
  %2833 = fsub fast float %2830, %1830
  %2834 = fsub fast float %2831, %1831
  %2835 = fsub fast float %2832, %1832
  %2836 = fmul fast float %2808, %2833
  %2837 = fmul fast float %2809, %2834
  %2838 = fmul fast float %2810, %2835
  %2839 = fadd fast float %2836, %1830
  %2840 = fadd fast float %2837, %1831
  %2841 = fadd fast float %2838, %1832
  %2842 = fmul fast float %1435, 2.000000e+00
  %2843 = fsub fast float %2186, %2631
  %2844 = fmul fast float %2723, %2843
  %2845 = fadd fast float %2842, -1.000000e+00
  %2846 = fadd fast float %2845, %2631
  %2847 = fadd fast float %2846, %2844
  %2848 = call float @dx.op.unary.f32(i32 7, float %2847)  ; Saturate(value)
  %2849 = fsub fast float %2538, %2848
  %2850 = call float @dx.op.unary.f32(i32 7, float %2849)  ; Saturate(value)
  %2851 = fcmp fast ogt float %1435, 0.000000e+00
  br i1 %2851, label %2853, label %2852, !dx.controlflow.hints !85

; <label>:2852                                    ; preds = %2800
  br label %2853

; <label>:2853                                    ; preds = %2852, %2800
  %2854 = phi float [ %2538, %2852 ], [ %2850, %2800 ]
  %2855 = fcmp fast ogt float %1391, 0.000000e+00
  br i1 %2855, label %2856, label %2857, !dx.controlflow.hints !82

; <label>:2856                                    ; preds = %2853
  br label %2857

; <label>:2857                                    ; preds = %2856, %2853
  %2858 = phi float [ %1906, %2856 ], [ 0.000000e+00, %2853 ]
  %2859 = fcmp fast ogt float %1434, 0.000000e+00
  br i1 %2859, label %2861, label %2860, !dx.controlflow.hints !83

; <label>:2860                                    ; preds = %2857
  br label %2861

; <label>:2861                                    ; preds = %2860, %2857
  %2862 = phi float [ 1.000000e+00, %2860 ], [ %2854, %2857 ]
  %2863 = call float @dx.op.unary.f32(i32 24, float %2589)  ; Sqrt(value)
  %2864 = call float @dx.op.unary.f32(i32 24, float %2590)  ; Sqrt(value)
  %2865 = call float @dx.op.unary.f32(i32 24, float %2591)  ; Sqrt(value)
  %2866 = fmul fast float %1429, 2.000000e+00
  %2867 = fsub fast float 1.000000e+00, %1432
  %2868 = fadd fast float %1433, 1.000000e+00
  %2869 = fmul fast float %2868, %2867
  %2870 = fsub fast float %1433, %2869
  %2871 = fcmp fast oeq float %1433, 0.000000e+00
  %2872 = select i1 %2871, float 0x3F1A36E2E0000000, float %1433
  br i1 %2270, label %2873, label %2910, !dx.controlflow.hints !84

; <label>:2873                                    ; preds = %2861
  %2874 = fmul fast float %2862, %2858
  %2875 = fmul fast float %2862, %2858
  %2876 = fmul fast float %2862, %2858
  %2877 = fmul fast float %2862, %2858
  %2878 = fadd fast float %2870, %2874
  %2879 = fadd fast float %2870, %2875
  %2880 = fadd fast float %2870, %2876
  %2881 = fadd fast float %2870, %2877
  %2882 = call float @dx.op.unary.f32(i32 7, float %2878)  ; Saturate(value)
  %2883 = call float @dx.op.unary.f32(i32 7, float %2879)  ; Saturate(value)
  %2884 = call float @dx.op.unary.f32(i32 7, float %2880)  ; Saturate(value)
  %2885 = call float @dx.op.unary.f32(i32 7, float %2881)  ; Saturate(value)
  %2886 = fdiv fast float %2882, %2872
  %2887 = call float @dx.op.unary.f32(i32 7, float %2886)  ; Saturate(value)
  %2888 = fmul fast float %2887, 2.000000e+00
  %2889 = fsub fast float 3.000000e+00, %2888
  %2890 = fmul fast float %2887, %2887
  %2891 = fmul fast float %2890, %2889
  %2892 = fdiv fast float %2883, %2872
  %2893 = call float @dx.op.unary.f32(i32 7, float %2892)  ; Saturate(value)
  %2894 = fmul fast float %2893, 2.000000e+00
  %2895 = fsub fast float 3.000000e+00, %2894
  %2896 = fmul fast float %2893, %2893
  %2897 = fmul fast float %2896, %2895
  %2898 = fdiv fast float %2884, %2872
  %2899 = call float @dx.op.unary.f32(i32 7, float %2898)  ; Saturate(value)
  %2900 = fmul fast float %2899, 2.000000e+00
  %2901 = fsub fast float 3.000000e+00, %2900
  %2902 = fmul fast float %2899, %2899
  %2903 = fmul fast float %2902, %2901
  %2904 = fdiv fast float %2885, %2872
  %2905 = call float @dx.op.unary.f32(i32 7, float %2904)  ; Saturate(value)
  %2906 = fmul fast float %2905, 2.000000e+00
  %2907 = fsub fast float 3.000000e+00, %2906
  %2908 = fmul fast float %2905, %2905
  %2909 = fmul fast float %2908, %2907
  br label %2947

; <label>:2910                                    ; preds = %2861
  %2911 = fadd fast float %2870, %2862
  %2912 = fadd fast float %2870, %2862
  %2913 = fadd fast float %2870, %2862
  %2914 = fadd fast float %2870, %2862
  %2915 = call float @dx.op.unary.f32(i32 7, float %2911)  ; Saturate(value)
  %2916 = call float @dx.op.unary.f32(i32 7, float %2912)  ; Saturate(value)
  %2917 = call float @dx.op.unary.f32(i32 7, float %2913)  ; Saturate(value)
  %2918 = call float @dx.op.unary.f32(i32 7, float %2914)  ; Saturate(value)
  %2919 = fdiv fast float %2915, %2872
  %2920 = call float @dx.op.unary.f32(i32 7, float %2919)  ; Saturate(value)
  %2921 = fmul fast float %2920, 2.000000e+00
  %2922 = fsub fast float 3.000000e+00, %2921
  %2923 = fdiv fast float %2916, %2872
  %2924 = call float @dx.op.unary.f32(i32 7, float %2923)  ; Saturate(value)
  %2925 = fmul fast float %2924, 2.000000e+00
  %2926 = fsub fast float 3.000000e+00, %2925
  %2927 = fdiv fast float %2917, %2872
  %2928 = call float @dx.op.unary.f32(i32 7, float %2927)  ; Saturate(value)
  %2929 = fmul fast float %2928, 2.000000e+00
  %2930 = fsub fast float 3.000000e+00, %2929
  %2931 = fdiv fast float %2918, %2872
  %2932 = call float @dx.op.unary.f32(i32 7, float %2931)  ; Saturate(value)
  %2933 = fmul fast float %2932, 2.000000e+00
  %2934 = fsub fast float 3.000000e+00, %2933
  %2935 = fmul fast float %2920, %2920
  %2936 = fmul fast float %2935, %2858
  %2937 = fmul fast float %2936, %2922
  %2938 = fmul fast float %2924, %2924
  %2939 = fmul fast float %2938, %2858
  %2940 = fmul fast float %2939, %2926
  %2941 = fmul fast float %2928, %2928
  %2942 = fmul fast float %2941, %2858
  %2943 = fmul fast float %2942, %2930
  %2944 = fmul fast float %2932, %2932
  %2945 = fmul fast float %2944, %2858
  %2946 = fmul fast float %2945, %2934
  br label %2947

; <label>:2947                                    ; preds = %2910, %2873
  %2948 = phi float [ %2891, %2873 ], [ %2937, %2910 ]
  %2949 = phi float [ %2897, %2873 ], [ %2940, %2910 ]
  %2950 = phi float [ %2903, %2873 ], [ %2943, %2910 ]
  %2951 = phi float [ %2909, %2873 ], [ %2946, %2910 ]
  %2952 = fmul fast float %2866, %2536
  %2953 = fmul fast float %1430, 2.000000e+00
  %2954 = fmul fast float %1431, 2.000000e+00
  %2955 = fmul fast float %1308, 2.000000e+00
  %2956 = fmul fast float %2955, %2863
  %2957 = fmul fast float %1309, 2.000000e+00
  %2958 = fmul fast float %2957, %2864
  %2959 = fmul fast float %1310, 2.000000e+00
  %2960 = fmul fast float %2959, %2865
  %2961 = fcmp fast ogt float %1437, 0.000000e+00
  br i1 %2961, label %2963, label %2962, !dx.controlflow.hints !86

; <label>:2962                                    ; preds = %2947
  br label %2963

; <label>:2963                                    ; preds = %2962, %2947
  %2964 = phi float [ 0.000000e+00, %2962 ], [ %2776, %2947 ]
  %2965 = phi float [ 0.000000e+00, %2962 ], [ %2777, %2947 ]
  %2966 = phi float [ 1.000000e+00, %2962 ], [ %2778, %2947 ]
  %2967 = fmul fast float %2953, %2593
  %2968 = fmul fast float %2956, %2956
  %2969 = fmul fast float %2958, %2958
  %2970 = fmul fast float %2960, %2960
  %2971 = fmul fast float %2598, %2954
  %2972 = fmul fast float %2599, %2954
  %2973 = fadd fast float %2964, %2971
  %2974 = fadd fast float %2965, %2972
  %2975 = call float @dx.op.dot3.f32(i32 55, float %2973, float %2974, float %2966, float %2973, float %2974, float %2966)  ; Dot3(ax,ay,az,bx,by,bz)
  %2976 = call float @dx.op.unary.f32(i32 25, float %2975)  ; Rsqrt(value)
  %2977 = fmul fast float %2976, %2973
  %2978 = fmul fast float %2976, %2974
  %2979 = fsub fast float %2952, %2817
  %2980 = fmul fast float %2979, %1329
  %2981 = fmul fast float %2980, %2948
  %2982 = fadd fast float %2981, %2817
  %2983 = fsub fast float %2968, %2839
  %2984 = fsub fast float %2969, %2840
  %2985 = fsub fast float %2970, %2841
  %2986 = fmul fast float %2983, %1311
  %2987 = fmul fast float %2986, %2948
  %2988 = fmul fast float %2984, %1311
  %2989 = fmul fast float %2988, %2949
  %2990 = fmul fast float %2985, %1311
  %2991 = fmul fast float %2990, %2950
  %2992 = fadd fast float %2987, %2839
  %2993 = fadd fast float %2989, %2840
  %2994 = fadd fast float %2991, %2841
  %2995 = fsub fast float %2977, %2776
  %2996 = fsub fast float %2978, %2777
  %2997 = fmul fast float %2995, %2948
  %2998 = fmul fast float %2996, %2949
  %2999 = fadd fast float %2997, %2776
  %3000 = fadd fast float %2998, %2777
  %3001 = fsub fast float %2967, %2823
  %3002 = fmul fast float %2948, %3001
  %3003 = fadd fast float %3002, %2823
  %3004 = fsub fast float 1.000000e+00, %1388
  %3005 = fsub fast float 1.000000e+00, %1389
  %3006 = fsub fast float 1.000000e+00, %1390
  %3007 = fsub fast float 1.000000e+00, %1391
  %3008 = fcmp fast oeq float %2801, 0.000000e+00
  br i1 %3008, label %3024, label %3009

; <label>:3009                                    ; preds = %2963
  %3010 = fadd fast float %2801, 8.000000e+00
  %3011 = fptoui float %3010 to i32
  %3012 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1726, i32 %3011, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3013 = extractvalue %dx.types.ResRet.i32 %3012, 0
  %3014 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %3015 = extractvalue %dx.types.CBufRet.f32 %3014, 2
  %3016 = fptoui float %3015 to i32
  %3017 = icmp ult i32 %3013, %3016
  br i1 %3017, label %3018, label %3024

; <label>:3018                                    ; preds = %3009
  %3019 = extractvalue %dx.types.CBufRet.f32 %3014, 1
  %3020 = fptoui float %3019 to i32
  %3021 = shl i32 %3013, 2
  %3022 = mul i32 %3021, %3020
  %3023 = uitofp i32 %3022 to float
  br label %3024

; <label>:3024                                    ; preds = %3018, %3009, %2963
  %3025 = phi float [ 0.000000e+00, %2963 ], [ %3023, %3018 ], [ 0.000000e+00, %3009 ]
  %3026 = call float @dx.op.binary.f32(i32 35, float %1401, float %3004)  ; FMax(a,b)
  %3027 = call float @dx.op.binary.f32(i32 35, float %1412, float %3005)  ; FMax(a,b)
  %3028 = call float @dx.op.binary.f32(i32 35, float %1424, float %3006)  ; FMax(a,b)
  %3029 = call float @dx.op.binary.f32(i32 35, float %1436, float %3007)  ; FMax(a,b)
  %3030 = fadd fast float %3026, -1.000000e+00
  %3031 = fmul fast float %3030, %2298
  %3032 = fadd fast float %3031, 1.000000e+00
  %3033 = fsub fast float %3027, %3032
  %3034 = fmul fast float %3033, %2429
  %3035 = fadd fast float %3034, %3032
  %3036 = fsub fast float %3028, %3035
  %3037 = fmul fast float %3036, %2725
  %3038 = fadd fast float %3037, %3035
  %3039 = fsub fast float %3029, %3038
  %3040 = fmul fast float %3039, %2951
  %3041 = fadd fast float %3040, %3038
  %3042 = fadd fast float %1829, -1.000000e+00
  %3043 = fmul fast float %3041, %1827
  %3044 = fmul fast float %3041, %1828
  %3045 = fmul fast float %3041, %3042
  %3046 = fadd fast float %3045, 1.000000e+00
  %3047 = call float @dx.op.dot3.f32(i32 55, float %3043, float %3044, float %3046, float %3043, float %3044, float %3046)  ; Dot3(ax,ay,az,bx,by,bz)
  %3048 = call float @dx.op.unary.f32(i32 25, float %3047)  ; Rsqrt(value)
  %3049 = fmul fast float %3043, %3048
  %3050 = fmul fast float %3044, %3048
  %3051 = fmul fast float %3046, %3048
  %3052 = fmul fast float %3041, %2811
  %3053 = fadd fast float %2999, %3049
  %3054 = fadd fast float %3000, %3050
  %3055 = call float @dx.op.dot4.f32(i32 56, float %3053, float %3054, float %3051, float 0.000000e+00, float %3053, float %3054, float %3051, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %3056 = call float @dx.op.unary.f32(i32 25, float %3055)  ; Rsqrt(value)
  %3057 = fmul fast float %3053, %3056
  %3058 = fmul fast float %3054, %3056
  %3059 = fmul fast float %3051, %3056
  %3060 = fcmp fast oeq float %3025, 0.000000e+00
  br i1 %3060, label %3070, label %3061

; <label>:3061                                    ; preds = %3024
  %3062 = fadd fast float %3025, 2.400000e+01
  %3063 = fptoui float %3062 to i32
  %3064 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1724, i32 %3063, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3065 = extractvalue %dx.types.ResRet.i32 %3064, 0
  %3066 = lshr i32 %3065, 16
  %3067 = and i32 %3066, 255
  %3068 = uitofp i32 %3067 to float
  %3069 = fmul fast float %3068, 0x3F70101020000000
  br label %3070

; <label>:3070                                    ; preds = %3061, %3024
  %3071 = phi float [ 1.000000e+00, %3024 ], [ %3069, %3061 ]
  %3072 = icmp ne i32 %1471, -1
  %3073 = and i32 %2623, 65535
  %3074 = icmp eq i32 %1471, %3073
  %3075 = and i1 %3072, %3074
  br i1 %3075, label %3076, label %3094

; <label>:3076                                    ; preds = %3070
  %3077 = call float @dx.op.dot2.f32(i32 54, float %1742, float %1743, float %1742, float %1743)  ; Dot2(ax,ay,bx,by)
  %3078 = call float @dx.op.dot2.f32(i32 54, float %1745, float %1746, float %1745, float %1746)  ; Dot2(ax,ay,bx,by)
  %3079 = call float @dx.op.unary.f32(i32 24, float %3077)  ; Sqrt(value)
  %3080 = call float @dx.op.unary.f32(i32 24, float %3078)  ; Sqrt(value)
  %3081 = call float @dx.op.binary.f32(i32 35, float %3079, float %3080)  ; FMax(a,b)
  %3082 = call float @dx.op.binary.f32(i32 36, float %3079, float %3080)  ; FMin(a,b)
  %3083 = fdiv fast float %3081, %3082
  %3084 = call float @dx.op.unary.f32(i32 28, float %3083)  ; Round_pi(value)
  %3085 = call float @dx.op.binary.f32(i32 36, float %3084, float 4.000000e+00)  ; FMin(a,b)
  %3086 = fmul fast float %3081, 8.192000e+03
  %3087 = fdiv fast float %3086, %3085
  %3088 = call float @dx.op.unary.f32(i32 23, float %3087)  ; Log(value)
  %3089 = fptoui float %3088 to i32
  %3090 = shl i32 %3089, 20
  %3091 = and i32 %3090, 15728640
  %3092 = and i32 %2623, -15728641
  %3093 = or i32 %3091, %3092
  br label %3094

; <label>:3094                                    ; preds = %3076, %3070
  %3095 = phi i32 [ %3093, %3076 ], [ %2623, %3070 ]
  %3096 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1570, %dx.types.Handle %1771, float %1734, float %1735, float undef, float undef, i32 0, i32 0, i32 undef, float %1742, float %1743, float undef, float %1745, float %1746, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3097 = extractvalue %dx.types.ResRet.f32 %3096, 0
  %3098 = extractvalue %dx.types.ResRet.f32 %3096, 1
  %3099 = extractvalue %dx.types.ResRet.f32 %3096, 2
  %3100 = extractvalue %dx.types.ResRet.f32 %3096, 3
  %3101 = fcmp fast ogt float %1384, 0.000000e+00
  %3102 = select i1 %3101, float %2992, float %1830
  %3103 = select i1 %3101, float %2993, float %1831
  %3104 = select i1 %3101, float %2994, float %1832
  %3105 = select i1 %3101, float %3057, float %1827
  %3106 = select i1 %3101, float %3058, float %1828
  %3107 = select i1 %3101, float %3059, float %1829
  %3108 = fmul fast float %3071, %1362
  %3109 = call float @dx.op.unary.f32(i32 21, float %1361)  ; Exp(value)
  %3110 = fmul fast float %2625, %1266
  %3111 = fmul fast float %3110, %3108
  %3112 = fmul fast float %3111, %3109
  %3113 = fmul fast float %2626, %1267
  %3114 = fmul fast float %3113, %3108
  %3115 = fmul fast float %3114, %3109
  %3116 = fmul fast float %2627, %1268
  %3117 = fmul fast float %3116, %3108
  %3118 = fmul fast float %3117, %3109
  %3119 = fcmp fast ogt float %1363, 0.000000e+00
  br i1 %3119, label %3120, label %3159

; <label>:3120                                    ; preds = %3094
  %3121 = call float @dx.op.binary.f32(i32 35, float %1364, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %3122 = call float @dx.op.unary.f32(i32 23, float %3121)  ; Log(value)
  %3123 = fmul fast float %3122, 3.000000e+00
  %3124 = call float @dx.op.unary.f32(i32 21, float %3123)  ; Exp(value)
  %3125 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3126 = extractvalue %dx.types.CBufRet.f32 %3125, 0
  %3127 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3128 = extractvalue %dx.types.CBufRet.f32 %3127, 1
  %3129 = fmul fast float %3128, %3126
  %3130 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %39, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3131 = extractvalue %dx.types.CBufRet.i32 %3130, 1
  %3132 = icmp eq i32 %3131, 0
  br i1 %3132, label %3138, label %3133

; <label>:3133                                    ; preds = %3120
  %3134 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3135 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3134, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3136 = extractvalue %dx.types.ResRet.i32 %3135, 0
  %3137 = bitcast i32 %3136 to float
  br label %3138

; <label>:3138                                    ; preds = %3133, %3120
  %3139 = phi float [ %3137, %3133 ], [ 1.000000e+00, %3120 ]
  %3140 = fmul fast float %3129, %3139
  %3141 = extractvalue %dx.types.CBufRet.f32 %3127, 0
  %3142 = fmul fast float %3140, %3141
  %3143 = fdiv fast float %3112, %3142
  %3144 = fdiv fast float %3115, %3142
  %3145 = fdiv fast float %3118, %3142
  %3146 = call float @dx.op.binary.f32(i32 35, float %3143, float 0.000000e+00)  ; FMax(a,b)
  %3147 = call float @dx.op.binary.f32(i32 35, float %3144, float 0.000000e+00)  ; FMax(a,b)
  %3148 = call float @dx.op.binary.f32(i32 35, float %3145, float 0.000000e+00)  ; FMax(a,b)
  %3149 = fmul fast float %3124, %3124
  %3150 = fsub fast float %3146, %3112
  %3151 = fsub fast float %3147, %3115
  %3152 = fsub fast float %3148, %3118
  %3153 = fmul fast float %3150, %3149
  %3154 = fmul fast float %3151, %3149
  %3155 = fmul fast float %3152, %3149
  %3156 = fadd fast float %3153, %3112
  %3157 = fadd fast float %3154, %3115
  %3158 = fadd fast float %3155, %3118
  br label %3159

; <label>:3159                                    ; preds = %3138, %3094
  %3160 = phi float [ %3156, %3138 ], [ %3112, %3094 ]
  %3161 = phi float [ %3157, %3138 ], [ %3115, %3094 ]
  %3162 = phi float [ %3158, %3138 ], [ %3118, %3094 ]
  %3163 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3164 = extractvalue %dx.types.CBufRet.f32 %3163, 0
  %3165 = fcmp fast ogt float %1378, 0.000000e+00
  %3166 = select i1 %3165, float %2783, float 0.000000e+00
  %3167 = fmul fast float %3164, 0x3F50624DE0000000
  %3168 = fadd fast float %3167, %3166
  %3169 = fmul fast float %3168, %1374
  %3170 = fcmp fast une float %1373, 1.000000e+00
  br i1 %3170, label %3171, label %3186

; <label>:3171                                    ; preds = %3159
  %3172 = fcmp fast une float %1375, 0.000000e+00
  %3173 = fadd fast float %3169, %3099
  %3174 = fmul fast float %3173, %1377
  %3175 = select i1 %3172, float %3174, float %3169
  %3176 = call float @dx.op.unary.f32(i32 13, float %3175)  ; Sin(value)
  %3177 = fmul fast float %3176, 5.000000e-01
  %3178 = fadd fast float %3177, 5.000000e-01
  %3179 = fadd fast float %1373, -1.000000e+00
  %3180 = fmul fast float %3178, %3179
  %3181 = fadd fast float %3180, 1.000000e+00
  %3182 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3181)  ; FMax(a,b)
  %3183 = fmul fast float %3182, %3160
  %3184 = fmul fast float %3182, %3161
  %3185 = fmul fast float %3182, %3162
  br label %3186

; <label>:3186                                    ; preds = %3171, %3159
  %3187 = phi float [ %3183, %3171 ], [ %3160, %3159 ]
  %3188 = phi float [ %3184, %3171 ], [ %3161, %3159 ]
  %3189 = phi float [ %3185, %3171 ], [ %3162, %3159 ]
  %3190 = fcmp fast une float %1323, 0.000000e+00
  br i1 %3190, label %3191, label %3200

; <label>:3191                                    ; preds = %3186
  %3192 = fadd fast float %3099, %1380
  %3193 = call float @dx.op.binary.f32(i32 35, float %1381, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3194 = fdiv fast float %3192, %3193
  %3195 = call float @dx.op.unary.f32(i32 12, float %3194)  ; Cos(value)
  %3196 = fmul fast float %3195, 5.000000e-01
  %3197 = fadd fast float %3196, 5.000000e-01
  %3198 = fmul fast float %3197, %3197
  %3199 = fmul fast float %3198, %3197
  br label %3216

; <label>:3200                                    ; preds = %3186
  %3201 = fadd fast float %1381, 1.000000e+00
  %3202 = fsub fast float 1.000000e+00, %1380
  %3203 = fmul fast float %3201, %3202
  %3204 = fsub fast float %1381, %3203
  %3205 = fadd fast float %3204, %3099
  %3206 = call float @dx.op.unary.f32(i32 7, float %3205)  ; Saturate(value)
  %3207 = fdiv fast float %3206, %1381
  %3208 = call float @dx.op.unary.f32(i32 7, float %3207)  ; Saturate(value)
  %3209 = fmul fast float %3208, 2.000000e+00
  %3210 = fsub fast float 3.000000e+00, %3209
  %3211 = fmul fast float %3208, %3208
  %3212 = fmul fast float %3211, %3210
  %3213 = fsub fast float 1.000000e+00, %3212
  %3214 = fmul fast float %3212, 4.000000e+00
  %3215 = fmul fast float %3214, %3213
  br label %3216

; <label>:3216                                    ; preds = %3200, %3191
  %3217 = phi float [ %3199, %3191 ], [ %3215, %3200 ]
  %3218 = fmul fast float %3217, %3160
  %3219 = fmul fast float %3217, %3161
  %3220 = fmul fast float %3217, %3162
  %3221 = fcmp fast ogt float %1379, 0.000000e+00
  %3222 = select i1 %3221, float %3218, float %3187
  %3223 = select i1 %3221, float %3219, float %3188
  %3224 = select i1 %3221, float %3220, float %3189
  %3225 = fcmp fast ogt float %1322, 0.000000e+00
  br i1 %3225, label %3226, label %3246

; <label>:3226                                    ; preds = %3216
  %3227 = fcmp fast oeq float %1322, 0.000000e+00
  %3228 = select i1 %3227, float 0x3F1A36E2E0000000, float %1322
  %3229 = fdiv fast float %3099, %3228
  %3230 = call float @dx.op.unary.f32(i32 7, float %3229)  ; Saturate(value)
  %3231 = fmul fast float %3230, 2.000000e+00
  %3232 = fsub fast float 3.000000e+00, %3231
  %3233 = fsub fast float %3160, %3222
  %3234 = fsub fast float %3161, %3223
  %3235 = fsub fast float %3162, %3224
  %3236 = fmul fast float %3230, %3230
  %3237 = fmul fast float %3236, %3233
  %3238 = fmul fast float %3237, %3232
  %3239 = fmul fast float %3236, %3234
  %3240 = fmul fast float %3239, %3232
  %3241 = fmul fast float %3236, %3235
  %3242 = fmul fast float %3241, %3232
  %3243 = fadd fast float %3238, %3222
  %3244 = fadd fast float %3240, %3223
  %3245 = fadd fast float %3242, %3224
  br label %3246

; <label>:3246                                    ; preds = %3226, %3216
  %3247 = phi float [ %3243, %3226 ], [ %3222, %3216 ]
  %3248 = phi float [ %3244, %3226 ], [ %3223, %3216 ]
  %3249 = phi float [ %3245, %3226 ], [ %3224, %3216 ]
  %3250 = call float @dx.op.dot3.f32(i32 55, float %843, float %844, float %845, float %843, float %844, float %845)  ; Dot3(ax,ay,az,bx,by,bz)
  %3251 = call float @dx.op.unary.f32(i32 25, float %3250)  ; Rsqrt(value)
  %3252 = call float @dx.op.dot3.f32(i32 55, float %859, float %860, float %861, float %859, float %860, float %861)  ; Dot3(ax,ay,az,bx,by,bz)
  %3253 = call float @dx.op.unary.f32(i32 25, float %3252)  ; Rsqrt(value)
  %3254 = fmul fast float %3253, %859
  %3255 = fmul fast float %3253, %860
  %3256 = fmul fast float %3253, %861
  %3257 = call float @dx.op.dot3.f32(i32 55, float %879, float %880, float %881, float %879, float %880, float %881)  ; Dot3(ax,ay,az,bx,by,bz)
  %3258 = call float @dx.op.unary.f32(i32 25, float %3257)  ; Rsqrt(value)
  %3259 = fmul fast float %3258, %879
  %3260 = fmul fast float %3258, %880
  %3261 = fmul fast float %3258, %881
  %3262 = fmul fast float %3105, %843
  %3263 = fmul fast float %3262, %3251
  %3264 = call float @dx.op.tertiary.f32(i32 46, float %3106, float %3254, float %3263)  ; FMad(a,b,c)
  %3265 = call float @dx.op.tertiary.f32(i32 46, float %3107, float %3259, float %3264)  ; FMad(a,b,c)
  %3266 = fmul fast float %3105, %844
  %3267 = fmul fast float %3266, %3251
  %3268 = call float @dx.op.tertiary.f32(i32 46, float %3106, float %3255, float %3267)  ; FMad(a,b,c)
  %3269 = call float @dx.op.tertiary.f32(i32 46, float %3107, float %3260, float %3268)  ; FMad(a,b,c)
  %3270 = fmul fast float %3105, %845
  %3271 = fmul fast float %3270, %3251
  %3272 = call float @dx.op.tertiary.f32(i32 46, float %3106, float %3256, float %3271)  ; FMad(a,b,c)
  %3273 = call float @dx.op.tertiary.f32(i32 46, float %3107, float %3261, float %3272)  ; FMad(a,b,c)
  %3274 = call float @dx.op.dot3.f32(i32 55, float %3265, float %3269, float %3273, float %3265, float %3269, float %3273)  ; Dot3(ax,ay,az,bx,by,bz)
  %3275 = call float @dx.op.unary.f32(i32 25, float %3274)  ; Rsqrt(value)
  %3276 = fmul fast float %3275, %3265
  %3277 = fmul fast float %3275, %3269
  %3278 = fmul fast float %3275, %3273
  %3279 = select i1 %3101, float %2982, float %1866
  %3280 = fcmp fast ogt float %1440, 0.000000e+00
  br i1 %3280, label %3281, label %3396

; <label>:3281                                    ; preds = %3246
  %3282 = fsub fast float -0.000000e+00, %253
  %3283 = fsub fast float -0.000000e+00, %254
  %3284 = fsub fast float -0.000000e+00, %255
  %3285 = call float @dx.op.dot3.f32(i32 55, float %3282, float %3283, float %3284, float %3276, float %3277, float %3278)  ; Dot3(ax,ay,az,bx,by,bz)
  %3286 = fmul fast float %3097, %1438
  %3287 = call float @dx.op.unary.f32(i32 7, float %3286)  ; Saturate(value)
  %3288 = call float @dx.op.unary.f32(i32 6, float %3285)  ; FAbs(value)
  %3289 = call float @dx.op.binary.f32(i32 35, float %3103, float %3104)  ; FMax(a,b)
  %3290 = call float @dx.op.binary.f32(i32 35, float %3102, float %3289)  ; FMax(a,b)
  %3291 = call float @dx.op.binary.f32(i32 36, float %3103, float %3104)  ; FMin(a,b)
  %3292 = call float @dx.op.binary.f32(i32 36, float %3102, float %3291)  ; FMin(a,b)
  %3293 = fsub fast float %3290, %3292
  %3294 = fadd fast float %3293, 0x3EB0C6F7A0000000
  %3295 = fcmp fast une float %3290, 0.000000e+00
  %3296 = fdiv fast float %3294, %3290
  %3297 = select i1 %3295, float %3296, float 0.000000e+00
  %3298 = fcmp fast oeq float %3102, %3290
  br i1 %3298, label %3299, label %3302

; <label>:3299                                    ; preds = %3281
  %3300 = fsub fast float %3103, %3104
  %3301 = fdiv fast float %3300, %3294
  br label %3312

; <label>:3302                                    ; preds = %3281
  %3303 = fcmp fast oeq float %3103, %3290
  br i1 %3303, label %3304, label %3308

; <label>:3304                                    ; preds = %3302
  %3305 = fsub fast float %3104, %3102
  %3306 = fdiv fast float %3305, %3294
  %3307 = fadd fast float %3306, 2.000000e+00
  br label %3312

; <label>:3308                                    ; preds = %3302
  %3309 = fsub fast float %3102, %3103
  %3310 = fdiv fast float %3309, %3294
  %3311 = fadd fast float %3310, 4.000000e+00
  br label %3312

; <label>:3312                                    ; preds = %3308, %3304, %3299
  %3313 = phi float [ %3301, %3299 ], [ %3307, %3304 ], [ %3311, %3308 ]
  %3314 = fmul fast float %3313, 0x3FC5555560000000
  %3315 = call float @dx.op.unary.f32(i32 22, float %3314)  ; Frc(value)
  %3316 = fmul fast float %3315, 3.000000e+00
  %3317 = fsub fast float 1.000000e+00, %3316
  %3318 = call float @dx.op.unary.f32(i32 6, float %3317)  ; FAbs(value)
  %3319 = call float @dx.op.unary.f32(i32 7, float %3318)  ; Saturate(value)
  %3320 = fmul fast float %3319, 0x3FBF7CED80000000
  %3321 = fadd fast float %3316, -2.000000e+00
  %3322 = call float @dx.op.unary.f32(i32 6, float %3321)  ; FAbs(value)
  %3323 = call float @dx.op.unary.f32(i32 7, float %3322)  ; Saturate(value)
  %3324 = fsub fast float 0x3FA70A3E00000000, %3320
  %3325 = fmul fast float %3323, %3324
  %3326 = fadd fast float %3325, 0x3FB3F7CE80000000
  %3327 = fmul fast float %3326, %3297
  %3328 = fadd fast float %1439, 0xBF80624C00000000
  %3329 = fadd fast float %3328, %3327
  %3330 = fmul fast float %3288, %3287
  %3331 = fcmp fast ogt float %1330, 0.000000e+00
  %3332 = select i1 %3331, float %3329, float %1439
  %3333 = fadd fast float %3330, -5.000000e-01
  %3334 = fadd fast float %3333, %3332
  %3335 = fmul fast float %3334, 3.500000e+01
  %3336 = fmul fast float %3334, 0x4038D99980000000
  %3337 = fmul fast float %3334, 0x403E733340000000
  %3338 = call float @dx.op.unary.f32(i32 12, float %3336)  ; Cos(value)
  %3339 = call float @dx.op.unary.f32(i32 12, float %3337)  ; Cos(value)
  %3340 = call float @dx.op.unary.f32(i32 12, float %3335)  ; Cos(value)
  %3341 = fmul fast float %3338, -5.000000e-01
  %3342 = fmul fast float %3339, -5.000000e-01
  %3343 = fmul fast float %3340, -5.000000e-01
  %3344 = fadd fast float %3341, 5.000000e-01
  %3345 = fadd fast float %3342, 5.000000e-01
  %3346 = fadd fast float %3343, 5.000000e-01
  %3347 = fmul fast float %3341, %3330
  %3348 = fmul fast float %3342, %3330
  %3349 = fmul fast float %3343, %3330
  %3350 = fsub fast float %3344, %3347
  %3351 = fsub fast float %3345, %3348
  %3352 = fsub fast float %3346, %3349
  %3353 = fmul fast float %3102, 4.000000e+00
  %3354 = fmul fast float %3350, %3350
  %3355 = fmul fast float %3354, %3353
  %3356 = fmul fast float %3103, 4.000000e+00
  %3357 = fmul fast float %3351, %3351
  %3358 = fmul fast float %3357, %3356
  %3359 = fmul fast float %3104, 4.000000e+00
  %3360 = fmul fast float %3352, %3352
  %3361 = fmul fast float %3360, %3359
  %3362 = fcmp fast ogt float %1331, 0.000000e+00
  br i1 %3362, label %3396, label %3363, !dx.controlflow.hints !87

; <label>:3363                                    ; preds = %3312
  br i1 %3331, label %3364, label %3383

; <label>:3364                                    ; preds = %3363
  %3365 = fmul fast float %3352, %3290
  %3366 = fsub fast float %3365, %3104
  %3367 = fmul fast float %3351, %3290
  %3368 = fsub fast float %3367, %3103
  %3369 = fmul fast float %3350, %3290
  %3370 = fsub fast float %3369, %3102
  %3371 = call float @dx.op.unary.f32(i32 6, float %1440)  ; FAbs(value)
  %3372 = fmul fast float %3288, %3288
  %3373 = fmul fast float %3372, %3288
  %3374 = fsub fast float 1.000000e+00, %3373
  %3375 = fmul fast float %3374, %3097
  %3376 = fmul fast float %3375, %3371
  %3377 = fmul fast float %3376, %3370
  %3378 = fmul fast float %3376, %3368
  %3379 = fmul fast float %3376, %3366
  %3380 = fadd fast float %3377, %3102
  %3381 = fadd fast float %3378, %3103
  %3382 = fadd fast float %3379, %3104
  br label %3396

; <label>:3383                                    ; preds = %3363
  %3384 = fsub fast float %3355, %3102
  %3385 = fsub fast float %3358, %3103
  %3386 = fsub fast float %3361, %3104
  %3387 = fmul fast float %3384, %3097
  %3388 = fmul fast float %3387, %1440
  %3389 = fmul fast float %3385, %3097
  %3390 = fmul fast float %3389, %1440
  %3391 = fmul fast float %3386, %3097
  %3392 = fmul fast float %3391, %1440
  %3393 = fadd fast float %3388, %3102
  %3394 = fadd fast float %3390, %3103
  %3395 = fadd fast float %3392, %3104
  br label %3396

; <label>:3396                                    ; preds = %3383, %3364, %3312, %3246
  %3397 = phi float [ %3355, %3312 ], [ %3380, %3364 ], [ %3393, %3383 ], [ %3102, %3246 ]
  %3398 = phi float [ %3358, %3312 ], [ %3381, %3364 ], [ %3394, %3383 ], [ %3103, %3246 ]
  %3399 = phi float [ %3361, %3312 ], [ %3382, %3364 ], [ %3395, %3383 ], [ %3104, %3246 ]
  %3400 = fmul fast float %3098, %1441
  %3401 = fcmp fast ogt float %3400, 0.000000e+00
  br i1 %3401, label %3402, label %3487

; <label>:3402                                    ; preds = %3396
  %3403 = fmul fast float %3276, %1442
  %3404 = fmul fast float %3277, %1442
  %3405 = fmul fast float %3278, %1442
  %3406 = fsub fast float %253, %3403
  %3407 = fsub fast float %254, %3404
  %3408 = fsub fast float %255, %3405
  %3409 = call float @dx.op.dot3.f32(i32 55, float %3406, float %3407, float %3408, float %3406, float %3407, float %3408)  ; Dot3(ax,ay,az,bx,by,bz)
  %3410 = call float @dx.op.unary.f32(i32 25, float %3409)  ; Rsqrt(value)
  %3411 = fmul fast float %3410, %3406
  %3412 = fmul fast float %3410, %3407
  %3413 = fmul fast float %3410, %3408
  %3414 = fdiv fast float %3413, %3411
  %3415 = call float @dx.op.unary.f32(i32 17, float %3414)  ; Atan(value)
  %3416 = fadd fast float %3415, 0x400921FB60000000
  %3417 = fadd fast float %3415, 0xC00921FB60000000
  %3418 = fcmp fast olt float %3411, 0.000000e+00
  %3419 = fcmp fast oeq float %3411, 0.000000e+00
  %3420 = fcmp fast oge float %3413, 0.000000e+00
  %3421 = fcmp fast olt float %3413, 0.000000e+00
  %3422 = and i1 %3418, %3420
  %3423 = select i1 %3422, float %3416, float %3415
  %3424 = and i1 %3418, %3421
  %3425 = select i1 %3424, float %3417, float %3423
  %3426 = and i1 %3419, %3421
  %3427 = and i1 %3419, %3420
  %3428 = fmul fast float %3425, 0x3FC45F3060000000
  %3429 = fadd fast float %3428, 5.000000e-01
  %3430 = select i1 %3426, float 2.500000e-01, float %3429
  %3431 = select i1 %3427, float 7.500000e-01, float %3430
  %3432 = call float @dx.op.unary.f32(i32 22, float %3431)  ; Frc(value)
  %3433 = call float @dx.op.unary.f32(i32 15, float %3412)  ; Acos(value)
  %3434 = fmul fast float %3433, 0x3FD45F3060000000
  %3435 = call float @dx.op.unary.f32(i32 84, float %3432)  ; DerivCoarseY(value)
  %3436 = call float @dx.op.unary.f32(i32 84, float %3434)  ; DerivCoarseY(value)
  %3437 = call float @dx.op.unary.f32(i32 83, float %3432)  ; DerivCoarseX(value)
  %3438 = call float @dx.op.unary.f32(i32 83, float %3434)  ; DerivCoarseX(value)
  %3439 = fmul fast float %1741, %3437
  %3440 = fmul fast float %1741, %3438
  %3441 = fmul fast float %1744, %3435
  %3442 = fmul fast float %1744, %3436
  %3443 = icmp ne i32 %1495, -1
  %3444 = and i32 %3095, 65535
  %3445 = icmp eq i32 %1495, %3444
  %3446 = and i1 %3443, %3445
  br i1 %3446, label %3447, label %3465

; <label>:3447                                    ; preds = %3402
  %3448 = call float @dx.op.dot2.f32(i32 54, float %3439, float %3440, float %3439, float %3440)  ; Dot2(ax,ay,bx,by)
  %3449 = call float @dx.op.dot2.f32(i32 54, float %3441, float %3442, float %3441, float %3442)  ; Dot2(ax,ay,bx,by)
  %3450 = call float @dx.op.unary.f32(i32 24, float %3448)  ; Sqrt(value)
  %3451 = call float @dx.op.unary.f32(i32 24, float %3449)  ; Sqrt(value)
  %3452 = call float @dx.op.binary.f32(i32 35, float %3450, float %3451)  ; FMax(a,b)
  %3453 = call float @dx.op.binary.f32(i32 36, float %3450, float %3451)  ; FMin(a,b)
  %3454 = fdiv fast float %3452, %3453
  %3455 = call float @dx.op.unary.f32(i32 28, float %3454)  ; Round_pi(value)
  %3456 = call float @dx.op.binary.f32(i32 36, float %3455, float 4.000000e+00)  ; FMin(a,b)
  %3457 = fmul fast float %3452, 8.192000e+03
  %3458 = fdiv fast float %3457, %3456
  %3459 = call float @dx.op.unary.f32(i32 23, float %3458)  ; Log(value)
  %3460 = fptoui float %3459 to i32
  %3461 = shl i32 %3460, 20
  %3462 = and i32 %3461, 15728640
  %3463 = and i32 %3095, -15728641
  %3464 = or i32 %3462, %3463
  br label %3465

; <label>:3465                                    ; preds = %3447, %3402
  %3466 = phi i32 [ %3464, %3447 ], [ %3095, %3402 ]
  %3467 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3468 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1690, %dx.types.Handle %3467, float %3432, float %3434, float undef, float undef, i32 0, i32 0, i32 undef, float %3439, float %3440, float undef, float %3441, float %3442, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3469 = extractvalue %dx.types.ResRet.f32 %3468, 0
  %3470 = extractvalue %dx.types.ResRet.f32 %3468, 1
  %3471 = extractvalue %dx.types.ResRet.f32 %3468, 2
  %3472 = fmul fast float %3397, 2.000000e+00
  %3473 = fmul fast float %3472, %3469
  %3474 = fmul fast float %3398, 2.000000e+00
  %3475 = fmul fast float %3474, %3470
  %3476 = fmul fast float %3399, 2.000000e+00
  %3477 = fmul fast float %3476, %3471
  %3478 = fsub fast float %3473, %3397
  %3479 = fsub fast float %3475, %3398
  %3480 = fsub fast float %3477, %3399
  %3481 = fmul fast float %3478, %3400
  %3482 = fmul fast float %3400, %3479
  %3483 = fmul fast float %3400, %3480
  %3484 = fadd fast float %3481, %3397
  %3485 = fadd fast float %3482, %3398
  %3486 = fadd fast float %3483, %3399
  br label %3487

; <label>:3487                                    ; preds = %3465, %3396
  %3488 = phi i32 [ %3466, %3465 ], [ %3095, %3396 ]
  %3489 = phi float [ %3484, %3465 ], [ %3397, %3396 ]
  %3490 = phi float [ %3485, %3465 ], [ %3398, %3396 ]
  %3491 = phi float [ %3486, %3465 ], [ %3399, %3396 ]
  %3492 = call float @dx.op.dot3.f32(i32 55, float %3276, float %3277, float %3278, float %253, float %254, float %255)  ; Dot3(ax,ay,az,bx,by,bz)
  %3493 = call float @dx.op.unary.f32(i32 6, float %3492)  ; FAbs(value)
  %3494 = fsub fast float 1.000000e+00, %3493
  %3495 = fmul fast float %3494, %3494
  %3496 = fmul fast float %3495, %3100
  %3497 = fmul fast float %3496, %1443
  %3498 = fmul fast float %3489, 7.000000e+00
  %3499 = fmul fast float %3490, 7.000000e+00
  %3500 = fmul fast float %3491, 7.000000e+00
  %3501 = fmul fast float %3498, %3497
  %3502 = fmul fast float %3499, %3497
  %3503 = fmul fast float %3500, %3497
  %3504 = fadd fast float %3501, %3489
  %3505 = fadd fast float %3502, %3490
  %3506 = fadd fast float %3503, %3491
  %3507 = call float @dx.op.unary.f32(i32 7, float %3504)  ; Saturate(value)
  %3508 = call float @dx.op.unary.f32(i32 7, float %3505)  ; Saturate(value)
  %3509 = call float @dx.op.unary.f32(i32 7, float %3506)  ; Saturate(value)
  %3510 = fsub fast float 1.000000e+00, %3496
  %3511 = fmul fast float %3496, %1444
  %3512 = fadd fast float %3510, %3511
  %3513 = fmul fast float %3512, %3279
  %3514 = select i1 %3101, float %3003, float %1348
  %3515 = fcmp fast une float %1356, 0.000000e+00
  br i1 %3515, label %3516, label %3609

; <label>:3516                                    ; preds = %3487
  %3517 = call float @dx.op.binary.f32(i32 35, float %3247, float %3248)  ; FMax(a,b)
  %3518 = call float @dx.op.binary.f32(i32 35, float %3517, float %3249)  ; FMax(a,b)
  %3519 = call float @dx.op.binary.f32(i32 35, float %3108, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3520 = fmul fast float %3109, %3519
  %3521 = fdiv fast float %3518, %3520
  %3522 = fcmp fast olt float %1269, 1.000000e+00
  br i1 %3522, label %3523, label %3528

; <label>:3523                                    ; preds = %3516
  %3524 = call float @dx.op.binary.f32(i32 35, float %2625, float %2626)  ; FMax(a,b)
  %3525 = call float @dx.op.binary.f32(i32 35, float %3524, float %2627)  ; FMax(a,b)
  %3526 = fcmp fast olt float %3525, %1269
  %3527 = select i1 %3526, float 0.000000e+00, float 1.000000e+00
  br label %3528

; <label>:3528                                    ; preds = %3523, %3516
  %3529 = phi float [ %3527, %3523 ], [ %3521, %3516 ]
  %3530 = call float @dx.op.unary.f32(i32 7, float %3529)  ; Saturate(value)
  %3531 = fcmp fast une float %1358, 0.000000e+00
  br i1 %3531, label %3532, label %3545

; <label>:3532                                    ; preds = %3528
  %3533 = call float @dx.op.binary.f32(i32 35, float %3507, float %3508)  ; FMax(a,b)
  %3534 = call float @dx.op.binary.f32(i32 35, float %3533, float %3509)  ; FMax(a,b)
  %3535 = fsub fast float %1360, %1359
  %3536 = fsub fast float %3534, %1359
  %3537 = fdiv fast float %3536, %3535
  %3538 = call float @dx.op.unary.f32(i32 7, float %3537)  ; Saturate(value)
  %3539 = fmul fast float %3538, 2.000000e+00
  %3540 = fsub fast float 3.000000e+00, %3539
  %3541 = fmul fast float %3538, %3538
  %3542 = fmul fast float %3541, %3529
  %3543 = fmul fast float %3542, %3540
  %3544 = fmul fast float %3543, %3530
  br label %3545

; <label>:3545                                    ; preds = %3532, %3528
  %3546 = phi float [ %3543, %3532 ], [ %3529, %3528 ]
  %3547 = phi float [ %3544, %3532 ], [ %3530, %3528 ]
  %3548 = fcmp fast une float %1357, 0.000000e+00
  br i1 %3548, label %3556, label %3549

; <label>:3549                                    ; preds = %3545
  %3550 = fmul fast float %3547, %3507
  %3551 = fmul fast float %3547, %3508
  %3552 = fmul fast float %3547, %3509
  %3553 = fsub fast float %3507, %3550
  %3554 = fsub fast float %3508, %3551
  %3555 = fsub fast float %3509, %3552
  br label %3556

; <label>:3556                                    ; preds = %3549, %3545
  %3557 = phi float [ %3507, %3545 ], [ %3553, %3549 ]
  %3558 = phi float [ %3508, %3545 ], [ %3554, %3549 ]
  %3559 = phi float [ %3509, %3545 ], [ %3555, %3549 ]
  %3560 = fmul fast float %3507, %3108
  %3561 = fmul fast float %3560, %3546
  %3562 = fmul fast float %3561, %3109
  %3563 = fmul fast float %3508, %3108
  %3564 = fmul fast float %3563, %3546
  %3565 = fmul fast float %3564, %3109
  %3566 = fmul fast float %3509, %3108
  %3567 = fmul fast float %3566, %3546
  %3568 = fmul fast float %3567, %3109
  %3569 = fcmp fast une float %1363, 0.000000e+00
  %3570 = and i1 %3522, %3569
  br i1 %3570, label %3571, label %3609

; <label>:3571                                    ; preds = %3556
  %3572 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3573 = extractvalue %dx.types.CBufRet.f32 %3572, 0
  %3574 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3575 = extractvalue %dx.types.CBufRet.f32 %3574, 1
  %3576 = fmul fast float %3575, %3573
  %3577 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %39, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3578 = extractvalue %dx.types.CBufRet.i32 %3577, 1
  %3579 = icmp eq i32 %3578, 0
  br i1 %3579, label %3585, label %3580

; <label>:3580                                    ; preds = %3571
  %3581 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3582 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3581, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3583 = extractvalue %dx.types.ResRet.i32 %3582, 0
  %3584 = bitcast i32 %3583 to float
  br label %3585

; <label>:3585                                    ; preds = %3580, %3571
  %3586 = phi float [ %3584, %3580 ], [ 1.000000e+00, %3571 ]
  %3587 = fmul fast float %3576, %3586
  %3588 = extractvalue %dx.types.CBufRet.f32 %3574, 0
  %3589 = fmul fast float %3587, %3588
  %3590 = fdiv fast float %3562, %3589
  %3591 = fdiv fast float %3565, %3589
  %3592 = fdiv fast float %3568, %3589
  %3593 = call float @dx.op.binary.f32(i32 35, float %3590, float 0.000000e+00)  ; FMax(a,b)
  %3594 = call float @dx.op.binary.f32(i32 35, float %3591, float 0.000000e+00)  ; FMax(a,b)
  %3595 = call float @dx.op.binary.f32(i32 35, float %3592, float 0.000000e+00)  ; FMax(a,b)
  %3596 = call float @dx.op.unary.f32(i32 23, float %1364)  ; Log(value)
  %3597 = fmul fast float %3596, 3.000000e+00
  %3598 = call float @dx.op.unary.f32(i32 21, float %3597)  ; Exp(value)
  %3599 = fmul fast float %3598, %3598
  %3600 = fsub fast float %3593, %3562
  %3601 = fsub fast float %3594, %3565
  %3602 = fsub fast float %3595, %3568
  %3603 = fmul fast float %3599, %3600
  %3604 = fmul fast float %3599, %3601
  %3605 = fmul fast float %3599, %3602
  %3606 = fadd fast float %3603, %3562
  %3607 = fadd fast float %3604, %3565
  %3608 = fadd fast float %3605, %3568
  br label %3609

; <label>:3609                                    ; preds = %3585, %3556, %3487
  %3610 = phi float [ %3247, %3487 ], [ %3606, %3585 ], [ %3562, %3556 ]
  %3611 = phi float [ %3248, %3487 ], [ %3607, %3585 ], [ %3565, %3556 ]
  %3612 = phi float [ %3249, %3487 ], [ %3608, %3585 ], [ %3568, %3556 ]
  %3613 = phi float [ %3507, %3487 ], [ %3557, %3585 ], [ %3557, %3556 ]
  %3614 = phi float [ %3508, %3487 ], [ %3558, %3585 ], [ %3558, %3556 ]
  %3615 = phi float [ %3509, %3487 ], [ %3559, %3585 ], [ %3559, %3556 ]
  %3616 = fcmp fast une float %1338, 0.000000e+00
  br i1 %3616, label %3617, label %3814

; <label>:3617                                    ; preds = %3609
  %3618 = call float @dx.op.binary.f32(i32 35, float %1258, float %1259)  ; FMax(a,b)
  %3619 = call float @dx.op.binary.f32(i32 35, float %1257, float %3618)  ; FMax(a,b)
  %3620 = call float @dx.op.binary.f32(i32 36, float %1258, float %1259)  ; FMin(a,b)
  %3621 = call float @dx.op.binary.f32(i32 36, float %1257, float %3620)  ; FMin(a,b)
  %3622 = fsub fast float %3619, %3621
  %3623 = fdiv fast float 1.000000e+00, %3622
  %3624 = fcmp fast oeq float %3622, 0.000000e+00
  %3625 = select i1 %3624, float 0.000000e+00, float %3623
  %3626 = fcmp fast oeq float %1257, %3619
  br i1 %3626, label %3627, label %3630

; <label>:3627                                    ; preds = %3617
  %3628 = fsub fast float %1258, %1259
  %3629 = fmul fast float %3625, %3628
  br label %3640

; <label>:3630                                    ; preds = %3617
  %3631 = fcmp fast oeq float %1258, %3619
  br i1 %3631, label %3632, label %3636

; <label>:3632                                    ; preds = %3630
  %3633 = fsub fast float %1259, %1257
  %3634 = fmul fast float %3625, %3633
  %3635 = fadd fast float %3634, 2.000000e+00
  br label %3640

; <label>:3636                                    ; preds = %3630
  %3637 = fsub fast float %1257, %1258
  %3638 = fmul fast float %3625, %3637
  %3639 = fadd fast float %3638, 4.000000e+00
  br label %3640

; <label>:3640                                    ; preds = %3636, %3632, %3627
  %3641 = phi float [ %3629, %3627 ], [ %3635, %3632 ], [ %3639, %3636 ]
  %3642 = fmul fast float %3641, 0x3FC5555560000000
  %3643 = call float @dx.op.unary.f32(i32 22, float %3642)  ; Frc(value)
  %3644 = call float @dx.op.binary.f32(i32 35, float %3614, float %3615)  ; FMax(a,b)
  %3645 = call float @dx.op.binary.f32(i32 35, float %3613, float %3644)  ; FMax(a,b)
  %3646 = call float @dx.op.binary.f32(i32 36, float %3614, float %3615)  ; FMin(a,b)
  %3647 = call float @dx.op.binary.f32(i32 36, float %3613, float %3646)  ; FMin(a,b)
  %3648 = fsub fast float %3645, %3647
  %3649 = fdiv fast float 1.000000e+00, %3648
  %3650 = fcmp fast oeq float %3648, 0.000000e+00
  %3651 = select i1 %3650, float 0.000000e+00, float %3649
  %3652 = fcmp fast oeq float %3613, %3645
  br i1 %3652, label %3653, label %3656

; <label>:3653                                    ; preds = %3640
  %3654 = fsub fast float %3614, %3615
  %3655 = fmul fast float %3651, %3654
  br label %3666

; <label>:3656                                    ; preds = %3640
  %3657 = fcmp fast oeq float %3614, %3645
  br i1 %3657, label %3658, label %3662

; <label>:3658                                    ; preds = %3656
  %3659 = fsub fast float %3615, %3613
  %3660 = fmul fast float %3651, %3659
  %3661 = fadd fast float %3660, 2.000000e+00
  br label %3666

; <label>:3662                                    ; preds = %3656
  %3663 = fsub fast float %3613, %3614
  %3664 = fmul fast float %3651, %3663
  %3665 = fadd fast float %3664, 4.000000e+00
  br label %3666

; <label>:3666                                    ; preds = %3662, %3658, %3653
  %3667 = phi float [ %3655, %3653 ], [ %3661, %3658 ], [ %3665, %3662 ]
  %3668 = fmul fast float %3667, 0x3FC5555560000000
  %3669 = call float @dx.op.unary.f32(i32 22, float %3668)  ; Frc(value)
  %3670 = fcmp fast ogt float %3643, 5.000000e-01
  %3671 = fsub fast float 1.000000e+00, %3643
  %3672 = select i1 %3670, float %3671, float %3643
  %3673 = fcmp fast ogt float %3669, 5.000000e-01
  %3674 = fsub fast float 1.000000e+00, %3669
  %3675 = select i1 %3673, float %3674, float %3669
  %3676 = fsub fast float %3672, %3675
  %3677 = call float @dx.op.unary.f32(i32 6, float %3676)  ; FAbs(value)
  %3678 = call float @dx.op.binary.f32(i32 35, float %3677, float %1354)  ; FMax(a,b)
  %3679 = fsub fast float %3678, %3677
  %3680 = fmul fast float %3679, %1345
  %3681 = fadd fast float %1340, 1.000000e+00
  %3682 = fsub fast float 1.000000e+00, %1339
  %3683 = fmul fast float %3681, %3682
  %3684 = fsub fast float %3681, %3683
  %3685 = fsub fast float %3684, %3677
  %3686 = fsub fast float %3685, %3680
  %3687 = call float @dx.op.unary.f32(i32 7, float %3686)  ; Saturate(value)
  %3688 = fdiv fast float %3687, %1340
  %3689 = call float @dx.op.unary.f32(i32 7, float %3688)  ; Saturate(value)
  %3690 = fmul fast float %3689, 2.000000e+00
  %3691 = fsub fast float 3.000000e+00, %3690
  %3692 = fmul fast float %3689, %3689
  %3693 = fmul fast float %3692, %3691
  %3694 = fcmp fast une float %3645, 0.000000e+00
  %3695 = fdiv fast float %3648, %3645
  %3696 = select i1 %3694, float %3695, float 0.000000e+00
  br i1 %3652, label %3697, label %3700

; <label>:3697                                    ; preds = %3666
  %3698 = fsub fast float %3614, %3615
  %3699 = fmul fast float %3651, %3698
  br label %3710

; <label>:3700                                    ; preds = %3666
  %3701 = fcmp fast oeq float %3614, %3645
  br i1 %3701, label %3702, label %3706

; <label>:3702                                    ; preds = %3700
  %3703 = fsub fast float %3615, %3613
  %3704 = fmul fast float %3651, %3703
  %3705 = fadd fast float %3704, 2.000000e+00
  br label %3710

; <label>:3706                                    ; preds = %3700
  %3707 = fsub fast float %3613, %3614
  %3708 = fmul fast float %3651, %3707
  %3709 = fadd fast float %3708, 4.000000e+00
  br label %3710

; <label>:3710                                    ; preds = %3706, %3702, %3697
  %3711 = phi float [ %3699, %3697 ], [ %3705, %3702 ], [ %3709, %3706 ]
  %3712 = fmul fast float %3711, 0x3FC5555560000000
  %3713 = call float @dx.op.unary.f32(i32 22, float %3712)  ; Frc(value)
  %3714 = fadd fast float %3713, %1260
  %3715 = fadd fast float %3696, %1261
  %3716 = fadd fast float %3645, %1262
  %3717 = call float @dx.op.unary.f32(i32 22, float %3714)  ; Frc(value)
  %3718 = call float @dx.op.unary.f32(i32 7, float %3717)  ; Saturate(value)
  %3719 = call float @dx.op.unary.f32(i32 7, float %3715)  ; Saturate(value)
  %3720 = call float @dx.op.unary.f32(i32 7, float %3716)  ; Saturate(value)
  %3721 = fadd fast float %3718, 0x3FE5555560000000
  %3722 = fadd fast float %3718, 0x3FD5555560000000
  %3723 = call float @dx.op.unary.f32(i32 22, float %3718)  ; Frc(value)
  %3724 = call float @dx.op.unary.f32(i32 22, float %3721)  ; Frc(value)
  %3725 = call float @dx.op.unary.f32(i32 22, float %3722)  ; Frc(value)
  %3726 = fmul fast float %3723, 2.000000e+00
  %3727 = fmul fast float %3724, 2.000000e+00
  %3728 = fmul fast float %3725, 2.000000e+00
  %3729 = fadd fast float %3726, -1.000000e+00
  %3730 = fadd fast float %3727, -1.000000e+00
  %3731 = fadd fast float %3728, -1.000000e+00
  %3732 = call float @dx.op.unary.f32(i32 6, float %3729)  ; FAbs(value)
  %3733 = call float @dx.op.unary.f32(i32 6, float %3730)  ; FAbs(value)
  %3734 = call float @dx.op.unary.f32(i32 6, float %3731)  ; FAbs(value)
  %3735 = fmul fast float %3732, 3.000000e+00
  %3736 = fmul fast float %3733, 3.000000e+00
  %3737 = fmul fast float %3734, 3.000000e+00
  %3738 = fadd fast float %3735, -1.000000e+00
  %3739 = fadd fast float %3736, -1.000000e+00
  %3740 = fadd fast float %3737, -1.000000e+00
  %3741 = call float @dx.op.unary.f32(i32 7, float %3738)  ; Saturate(value)
  %3742 = call float @dx.op.unary.f32(i32 7, float %3739)  ; Saturate(value)
  %3743 = call float @dx.op.unary.f32(i32 7, float %3740)  ; Saturate(value)
  %3744 = fadd fast float %3741, -1.000000e+00
  %3745 = fadd fast float %3742, -1.000000e+00
  %3746 = fadd fast float %3743, -1.000000e+00
  %3747 = fmul fast float %3744, %3719
  %3748 = fmul fast float %3745, %3719
  %3749 = fmul fast float %3746, %3719
  %3750 = fadd fast float %3747, 1.000000e+00
  %3751 = fadd fast float %3748, 1.000000e+00
  %3752 = fadd fast float %3749, 1.000000e+00
  %3753 = fmul fast float %3750, %3720
  %3754 = fmul fast float %3751, %3720
  %3755 = fmul fast float %3752, %3720
  %3756 = fsub fast float %3753, %3613
  %3757 = fsub fast float %3754, %3614
  %3758 = fsub fast float %3755, %3615
  %3759 = fmul fast float %3756, %3693
  %3760 = fmul fast float %3757, %3693
  %3761 = fmul fast float %3758, %3693
  %3762 = fadd fast float %3759, %3613
  %3763 = fadd fast float %3760, %3614
  %3764 = fadd fast float %3761, %3615
  %3765 = call float @dx.op.dot3.f32(i32 55, float %253, float %254, float %255, float %3276, float %3277, float %3278)  ; Dot3(ax,ay,az,bx,by,bz)
  %3766 = call float @dx.op.unary.f32(i32 6, float %3765)  ; FAbs(value)
  %3767 = fmul fast float %3514, %1342
  %3768 = fmul fast float %3767, %3766
  %3769 = fadd fast float %1343, -5.000000e-01
  %3770 = fadd fast float %3769, %3768
  %3771 = fmul fast float %3770, 3.500000e+01
  %3772 = fmul fast float %3770, 0x4038D99980000000
  %3773 = fmul fast float %3770, 0x403E733340000000
  %3774 = call float @dx.op.unary.f32(i32 12, float %3772)  ; Cos(value)
  %3775 = call float @dx.op.unary.f32(i32 12, float %3773)  ; Cos(value)
  %3776 = call float @dx.op.unary.f32(i32 12, float %3771)  ; Cos(value)
  %3777 = fmul fast float %3774, -5.000000e-01
  %3778 = fmul fast float %3775, -5.000000e-01
  %3779 = fmul fast float %3776, -5.000000e-01
  %3780 = fadd fast float %3777, 5.000000e-01
  %3781 = fadd fast float %3778, 5.000000e-01
  %3782 = fadd fast float %3779, 5.000000e-01
  %3783 = fmul fast float %3777, %3768
  %3784 = fmul fast float %3778, %3768
  %3785 = fmul fast float %3779, %3768
  %3786 = fsub fast float %3780, %3783
  %3787 = fsub fast float %3781, %3784
  %3788 = fsub fast float %3782, %3785
  %3789 = fmul fast float %3514, %1344
  %3790 = fmul fast float %3762, 2.000000e+00
  %3791 = fmul fast float %3786, %3786
  %3792 = fmul fast float %3791, %3790
  %3793 = fmul fast float %3763, 2.000000e+00
  %3794 = fmul fast float %3787, %3787
  %3795 = fmul fast float %3794, %3793
  %3796 = fmul fast float %3764, 2.000000e+00
  %3797 = fmul fast float %3788, %3788
  %3798 = fmul fast float %3797, %3796
  %3799 = fsub fast float %3792, %3762
  %3800 = fsub fast float %3795, %3763
  %3801 = fsub fast float %3798, %3764
  %3802 = fmul fast float %3799, %3789
  %3803 = fmul fast float %3800, %3789
  %3804 = fmul fast float %3801, %3789
  %3805 = fadd fast float %3802, %3762
  %3806 = fadd fast float %3803, %3763
  %3807 = fadd fast float %3804, %3764
  %3808 = fmul fast float %3693, %1346
  %3809 = call float @dx.op.binary.f32(i32 35, float %3514, float %3808)  ; FMax(a,b)
  %3810 = fmul fast float %3513, %1341
  %3811 = fsub fast float %3810, %3513
  %3812 = fmul fast float %3693, %3811
  %3813 = fadd fast float %3812, %3513
  br label %3814

; <label>:3814                                    ; preds = %3710, %3609
  %3815 = phi float [ %3813, %3710 ], [ %3513, %3609 ]
  %3816 = phi float [ %3809, %3710 ], [ %3514, %3609 ]
  %3817 = phi float [ %3805, %3710 ], [ %3613, %3609 ]
  %3818 = phi float [ %3806, %3710 ], [ %3614, %3609 ]
  %3819 = phi float [ %3807, %3710 ], [ %3615, %3609 ]
  %3820 = select i1 %3101, float %3052, float %2811
  %3821 = fsub float 1.000000e+00, %3820
  %3822 = icmp ne i32 %1461, -1
  %3823 = and i32 %3488, 65535
  %3824 = icmp eq i32 %1461, %3823
  %3825 = and i1 %3822, %3824
  br i1 %3825, label %3826, label %3844

; <label>:3826                                    ; preds = %3814
  %3827 = call float @dx.op.dot2.f32(i32 54, float %1837, float %1838, float %1837, float %1838)  ; Dot2(ax,ay,bx,by)
  %3828 = call float @dx.op.dot2.f32(i32 54, float %1839, float %1840, float %1839, float %1840)  ; Dot2(ax,ay,bx,by)
  %3829 = call float @dx.op.unary.f32(i32 24, float %3827)  ; Sqrt(value)
  %3830 = call float @dx.op.unary.f32(i32 24, float %3828)  ; Sqrt(value)
  %3831 = call float @dx.op.binary.f32(i32 35, float %3829, float %3830)  ; FMax(a,b)
  %3832 = call float @dx.op.binary.f32(i32 36, float %3829, float %3830)  ; FMin(a,b)
  %3833 = fdiv fast float %3831, %3832
  %3834 = call float @dx.op.unary.f32(i32 28, float %3833)  ; Round_pi(value)
  %3835 = call float @dx.op.binary.f32(i32 36, float %3834, float 4.000000e+00)  ; FMin(a,b)
  %3836 = fmul fast float %3831, 8.192000e+03
  %3837 = fdiv fast float %3836, %3835
  %3838 = call float @dx.op.unary.f32(i32 23, float %3837)  ; Log(value)
  %3839 = fptoui float %3838 to i32
  %3840 = shl i32 %3839, 20
  %3841 = and i32 %3840, 15728640
  %3842 = and i32 %3488, -15728641
  %3843 = or i32 %3841, %3842
  br label %3844

; <label>:3844                                    ; preds = %3826, %3814
  %3845 = phi i32 [ %3843, %3826 ], [ %3488, %3814 ]
  %3846 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3847 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1513, %dx.types.Handle %3846, float %834, float %835, float undef, float undef, i32 0, i32 0, i32 undef, float %1837, float %1838, float undef, float %1839, float %1840, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3848 = extractvalue %dx.types.ResRet.f32 %3847, 0
  %3849 = extractvalue %dx.types.ResRet.f32 %3847, 1
  %3850 = extractvalue %dx.types.ResRet.f32 %3847, 2
  %3851 = icmp ne i32 %1462, -1
  %3852 = and i32 %3845, 65535
  %3853 = icmp eq i32 %1462, %3852
  %3854 = and i1 %3851, %3853
  br i1 %3854, label %3855, label %3873

; <label>:3855                                    ; preds = %3844
  %3856 = call float @dx.op.dot2.f32(i32 54, float %1837, float %1838, float %1837, float %1838)  ; Dot2(ax,ay,bx,by)
  %3857 = call float @dx.op.dot2.f32(i32 54, float %1839, float %1840, float %1839, float %1840)  ; Dot2(ax,ay,bx,by)
  %3858 = call float @dx.op.unary.f32(i32 24, float %3856)  ; Sqrt(value)
  %3859 = call float @dx.op.unary.f32(i32 24, float %3857)  ; Sqrt(value)
  %3860 = call float @dx.op.binary.f32(i32 35, float %3858, float %3859)  ; FMax(a,b)
  %3861 = call float @dx.op.binary.f32(i32 36, float %3858, float %3859)  ; FMin(a,b)
  %3862 = fdiv fast float %3860, %3861
  %3863 = call float @dx.op.unary.f32(i32 28, float %3862)  ; Round_pi(value)
  %3864 = call float @dx.op.binary.f32(i32 36, float %3863, float 4.000000e+00)  ; FMin(a,b)
  %3865 = fmul fast float %3860, 8.192000e+03
  %3866 = fdiv fast float %3865, %3864
  %3867 = call float @dx.op.unary.f32(i32 23, float %3866)  ; Log(value)
  %3868 = fptoui float %3867 to i32
  %3869 = shl i32 %3868, 20
  %3870 = and i32 %3869, 15728640
  %3871 = and i32 %3845, -15728641
  %3872 = or i32 %3870, %3871
  br label %3873

; <label>:3873                                    ; preds = %3855, %3844
  %3874 = phi i32 [ %3872, %3855 ], [ %3845, %3844 ]
  %3875 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1521, %dx.types.Handle %3846, float %834, float %835, float undef, float undef, i32 0, i32 0, i32 undef, float %1837, float %1838, float undef, float %1839, float %1840, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3876 = extractvalue %dx.types.ResRet.f32 %3875, 3
  %3877 = fcmp fast ult float %1337, 1.000000e+00
  br i1 %3877, label %4070, label %3878

; <label>:3878                                    ; preds = %3873
  %3879 = extractvalue %dx.types.ResRet.f32 %3875, 2
  %3880 = extractvalue %dx.types.ResRet.f32 %3875, 1
  %3881 = extractvalue %dx.types.ResRet.f32 %3875, 0
  %3882 = fmul fast float %3881, 2.000000e+00
  %3883 = fmul fast float %3880, 2.000000e+00
  %3884 = fmul fast float %3879, 2.000000e+00
  %3885 = fadd fast float %3882, -1.000000e+00
  %3886 = fadd fast float %3883, -1.000000e+00
  %3887 = fadd fast float %3884, -1.000000e+00
  %3888 = fmul fast float %1337, 1.600000e+01
  %3889 = fptoui float %3888 to i32
  %3890 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1722, i32 %3889, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3891 = extractvalue %dx.types.ResRet.i32 %3890, 0
  %3892 = extractvalue %dx.types.ResRet.i32 %3890, 1
  %3893 = zext i32 %3891 to i64
  %3894 = zext i32 %3892 to i64
  %3895 = shl nuw i64 %3894, 32
  %3896 = or i64 %3895, %3893
  br label %3897

; <label>:3897                                    ; preds = %3900, %3878
  %3898 = phi i64 [ %3896, %3878 ], [ %3906, %3900 ]
  %3899 = icmp eq i64 %3898, 0
  br i1 %3899, label %4060, label %3900

; <label>:3900                                    ; preds = %3897
  %3901 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3898)  ; FirstbitLo(value)
  %3902 = zext i32 %3901 to i64
  %3903 = and i64 %3902, 63
  %3904 = shl i64 1, %3903
  %3905 = xor i64 %3904, -1
  %3906 = and i64 %3898, %3905
  %3907 = mul i32 %3901, 5
  %3908 = uitofp i32 %3907 to float
  %3909 = fadd fast float %3908, %1337
  %3910 = fadd fast float %3909, 1.000000e+00
  %3911 = fadd fast float %3909, 2.000000e+00
  %3912 = fmul fast float %3911, 1.600000e+01
  %3913 = fptoui float %3912 to i32
  %3914 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1722, i32 %3913, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3915 = extractvalue %dx.types.ResRet.i32 %3914, 0
  %3916 = extractvalue %dx.types.ResRet.i32 %3914, 1
  %3917 = extractvalue %dx.types.ResRet.i32 %3914, 2
  %3918 = extractvalue %dx.types.ResRet.i32 %3914, 3
  %3919 = bitcast i32 %3915 to float
  %3920 = bitcast i32 %3916 to float
  %3921 = bitcast i32 %3917 to float
  %3922 = bitcast i32 %3918 to float
  %3923 = fadd fast float %3909, 3.000000e+00
  %3924 = fmul fast float %3923, 1.600000e+01
  %3925 = fptoui float %3924 to i32
  %3926 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1722, i32 %3925, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3927 = extractvalue %dx.types.ResRet.i32 %3926, 0
  %3928 = extractvalue %dx.types.ResRet.i32 %3926, 1
  %3929 = extractvalue %dx.types.ResRet.i32 %3926, 2
  %3930 = extractvalue %dx.types.ResRet.i32 %3926, 3
  %3931 = bitcast i32 %3927 to float
  %3932 = bitcast i32 %3928 to float
  %3933 = bitcast i32 %3929 to float
  %3934 = bitcast i32 %3930 to float
  %3935 = fadd fast float %3909, 4.000000e+00
  %3936 = fmul fast float %3935, 1.600000e+01
  %3937 = fptoui float %3936 to i32
  %3938 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1722, i32 %3937, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3939 = extractvalue %dx.types.ResRet.i32 %3938, 0
  %3940 = extractvalue %dx.types.ResRet.i32 %3938, 1
  %3941 = extractvalue %dx.types.ResRet.i32 %3938, 2
  %3942 = extractvalue %dx.types.ResRet.i32 %3938, 3
  %3943 = bitcast i32 %3939 to float
  %3944 = bitcast i32 %3940 to float
  %3945 = bitcast i32 %3941 to float
  %3946 = bitcast i32 %3942 to float
  %3947 = fmul fast float %3910, 1.600000e+01
  %3948 = fptoui float %3947 to i32
  %3949 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1722, i32 %3948, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3950 = extractvalue %dx.types.ResRet.i32 %3949, 1
  %3951 = extractvalue %dx.types.ResRet.i32 %3949, 2
  %3952 = bitcast i32 %3950 to float
  %3953 = bitcast i32 %3951 to float
  %3954 = fmul fast float %3919, %3848
  %3955 = call float @dx.op.tertiary.f32(i32 46, float %3849, float %3931, float %3954)  ; FMad(a,b,c)
  %3956 = call float @dx.op.tertiary.f32(i32 46, float %3850, float %3943, float %3955)  ; FMad(a,b,c)
  %3957 = fmul fast float %3920, %3848
  %3958 = call float @dx.op.tertiary.f32(i32 46, float %3849, float %3932, float %3957)  ; FMad(a,b,c)
  %3959 = call float @dx.op.tertiary.f32(i32 46, float %3850, float %3944, float %3958)  ; FMad(a,b,c)
  %3960 = fmul fast float %3921, %3848
  %3961 = call float @dx.op.tertiary.f32(i32 46, float %3849, float %3933, float %3960)  ; FMad(a,b,c)
  %3962 = call float @dx.op.tertiary.f32(i32 46, float %3850, float %3945, float %3961)  ; FMad(a,b,c)
  %3963 = fadd fast float %3922, 1.000000e+00
  %3964 = fadd fast float %3934, 1.000000e+00
  %3965 = fadd fast float %3946, 1.000000e+00
  %3966 = fadd fast float %3963, %3956
  %3967 = fadd fast float %3964, %3959
  %3968 = fadd fast float %3965, %3962
  %3969 = fmul fast float %3966, 5.000000e-01
  %3970 = fmul fast float %3967, 5.000000e-01
  %3971 = fmul fast float %3968, 5.000000e-01
  %3972 = call float @dx.op.unary.f32(i32 27, float %3969)  ; Round_ni(value)
  %3973 = call float @dx.op.unary.f32(i32 27, float %3970)  ; Round_ni(value)
  %3974 = call float @dx.op.unary.f32(i32 27, float %3971)  ; Round_ni(value)
  %3975 = fmul fast float %3972, %3972
  %3976 = fmul fast float %3973, %3973
  %3977 = fadd fast float %3976, %3975
  %3978 = fmul fast float %3974, %3974
  %3979 = fadd fast float %3977, %3978
  %3980 = call float @dx.op.unary.f32(i32 24, float %3979)  ; Sqrt(value)
  %3981 = fcmp fast oeq float %3980, 0.000000e+00
  br i1 %3981, label %3982, label %3897

; <label>:3982                                    ; preds = %3900
  %3983 = call float @dx.op.unary.f32(i32 84, float %3969)  ; DerivCoarseY(value)
  %3984 = call float @dx.op.unary.f32(i32 84, float %3971)  ; DerivCoarseY(value)
  %3985 = call float @dx.op.unary.f32(i32 83, float %3969)  ; DerivCoarseX(value)
  %3986 = call float @dx.op.unary.f32(i32 83, float %3971)  ; DerivCoarseX(value)
  %3987 = fmul fast float %1741, %3985
  %3988 = fmul fast float %1741, %3986
  %3989 = fmul fast float %1744, %3983
  %3990 = fmul fast float %1744, %3984
  %3991 = icmp ne i32 %1463, -1
  %3992 = and i32 %3874, 65535
  %3993 = icmp eq i32 %1463, %3992
  %3994 = and i1 %3991, %3993
  br i1 %3994, label %3995, label %4013

; <label>:3995                                    ; preds = %3982
  %3996 = call float @dx.op.dot2.f32(i32 54, float %3987, float %3988, float %3987, float %3988)  ; Dot2(ax,ay,bx,by)
  %3997 = call float @dx.op.dot2.f32(i32 54, float %3989, float %3990, float %3989, float %3990)  ; Dot2(ax,ay,bx,by)
  %3998 = call float @dx.op.unary.f32(i32 24, float %3996)  ; Sqrt(value)
  %3999 = call float @dx.op.unary.f32(i32 24, float %3997)  ; Sqrt(value)
  %4000 = call float @dx.op.binary.f32(i32 35, float %3998, float %3999)  ; FMax(a,b)
  %4001 = call float @dx.op.binary.f32(i32 36, float %3998, float %3999)  ; FMin(a,b)
  %4002 = fdiv fast float %4000, %4001
  %4003 = call float @dx.op.unary.f32(i32 28, float %4002)  ; Round_pi(value)
  %4004 = call float @dx.op.binary.f32(i32 36, float %4003, float 4.000000e+00)  ; FMin(a,b)
  %4005 = fmul fast float %4000, 8.192000e+03
  %4006 = fdiv fast float %4005, %4004
  %4007 = call float @dx.op.unary.f32(i32 23, float %4006)  ; Log(value)
  %4008 = fptoui float %4007 to i32
  %4009 = shl i32 %4008, 20
  %4010 = and i32 %4009, 15728640
  %4011 = and i32 %3874, -15728641
  %4012 = or i32 %4010, %4011
  br label %4013

; <label>:4013                                    ; preds = %3995, %3982
  %4014 = phi i32 [ %4012, %3995 ], [ %3874, %3982 ]
  %4015 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4016 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1530, %dx.types.Handle %4015, float %3969, float %3971, float %3952, float undef, i32 0, i32 0, i32 undef, float %3987, float %3988, float undef, float %3989, float %3990, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4017 = fadd fast float %3909, 5.000000e+00
  %4018 = fmul fast float %4017, 1.600000e+01
  %4019 = fptoui float %4018 to i32
  %4020 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1722, i32 %4019, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4021 = extractvalue %dx.types.ResRet.i32 %4020, 0
  %4022 = extractvalue %dx.types.ResRet.i32 %4020, 1
  %4023 = extractvalue %dx.types.ResRet.i32 %4020, 2
  %4024 = bitcast i32 %4021 to float
  %4025 = bitcast i32 %4022 to float
  %4026 = bitcast i32 %4023 to float
  %4027 = call float @dx.op.dot3.f32(i32 55, float %4024, float %4025, float %4026, float %4024, float %4025, float %4026)  ; Dot3(ax,ay,az,bx,by,bz)
  %4028 = call float @dx.op.unary.f32(i32 25, float %4027)  ; Rsqrt(value)
  %4029 = fmul fast float %4024, %4028
  %4030 = fmul fast float %4025, %4028
  %4031 = fmul fast float %4026, %4028
  %4032 = call float @dx.op.dot3.f32(i32 55, float %4029, float %4030, float %4031, float %3885, float %3886, float %3887)  ; Dot3(ax,ay,az,bx,by,bz)
  %4033 = fcmp fast olt float %4032, 0.000000e+00
  br i1 %4033, label %4034, label %4061

; <label>:4034                                    ; preds = %4013
  %4035 = extractvalue %dx.types.ResRet.f32 %4016, 3
  %4036 = extractvalue %dx.types.ResRet.f32 %4016, 2
  %4037 = extractvalue %dx.types.ResRet.f32 %4016, 1
  %4038 = extractvalue %dx.types.ResRet.f32 %4016, 0
  %4039 = fadd fast float %4032, 5.000000e-01
  %4040 = fmul fast float %4039, 0x4014000020000000
  %4041 = call float @dx.op.unary.f32(i32 7, float %4040)  ; Saturate(value)
  %4042 = fmul fast float %4041, 2.000000e+00
  %4043 = fsub fast float 3.000000e+00, %4042
  %4044 = fmul fast float %4041, %4041
  %4045 = fmul fast float %4044, %4043
  %4046 = fsub fast float 1.000000e+00, %4045
  %4047 = fmul fast float %3953, %3876
  %4048 = fmul fast float %4047, %4035
  %4049 = fmul fast float %4048, %4046
  %4050 = fsub fast float %4038, %3817
  %4051 = fsub fast float %4037, %3818
  %4052 = fsub fast float %4036, %3819
  %4053 = fmul fast float %4049, %4050
  %4054 = fmul fast float %4049, %4051
  %4055 = fmul fast float %4049, %4052
  %4056 = fadd fast float %4053, %3817
  %4057 = fadd fast float %4054, %3818
  %4058 = fadd fast float %4055, %3819
  %4059 = fsub fast float 1.000000e+00, %4049
  br label %4061

; <label>:4060                                    ; preds = %3897
  br label %4061

; <label>:4061                                    ; preds = %4060, %4034, %4013
  %4062 = phi i32 [ %4014, %4034 ], [ %4014, %4013 ], [ %3874, %4060 ]
  %4063 = phi float [ %4059, %4034 ], [ 1.000000e+00, %4013 ], [ 1.000000e+00, %4060 ]
  %4064 = phi float [ %4056, %4034 ], [ %3817, %4013 ], [ %3817, %4060 ]
  %4065 = phi float [ %4057, %4034 ], [ %3818, %4013 ], [ %3818, %4060 ]
  %4066 = phi float [ %4058, %4034 ], [ %3819, %4013 ], [ %3819, %4060 ]
  %4067 = fmul fast float %4063, %3610
  %4068 = fmul fast float %4063, %3611
  %4069 = fmul fast float %4063, %3612
  br label %4070

; <label>:4070                                    ; preds = %4061, %3873
  %4071 = phi i32 [ %4062, %4061 ], [ %3874, %3873 ]
  %4072 = phi float [ %4063, %4061 ], [ 1.000000e+00, %3873 ]
  %4073 = phi float [ %4067, %4061 ], [ %3610, %3873 ]
  %4074 = phi float [ %4068, %4061 ], [ %3611, %3873 ]
  %4075 = phi float [ %4069, %4061 ], [ %3612, %3873 ]
  %4076 = phi float [ %4064, %4061 ], [ %3817, %3873 ]
  %4077 = phi float [ %4065, %4061 ], [ %3818, %3873 ]
  %4078 = phi float [ %4066, %4061 ], [ %3819, %3873 ]
  %4079 = fmul fast float %1335, 4.800000e+01
  %4080 = fptosi float %4079 to i32
  %4081 = shl nsw i32 %4080, 2
  %4082 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4081, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4083 = extractvalue %dx.types.ResRet.i32 %4082, 0
  %4084 = extractvalue %dx.types.ResRet.i32 %4082, 1
  %4085 = extractvalue %dx.types.ResRet.i32 %4082, 3
  %4086 = bitcast i32 %4083 to float
  %4087 = bitcast i32 %4084 to float
  %4088 = bitcast i32 %4085 to float
  %4089 = fadd fast float %4079, 4.000000e+00
  %4090 = fptosi float %4089 to i32
  %4091 = shl nsw i32 %4090, 2
  %4092 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4091, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4093 = extractvalue %dx.types.ResRet.i32 %4092, 0
  %4094 = extractvalue %dx.types.ResRet.i32 %4092, 1
  %4095 = bitcast i32 %4093 to float
  %4096 = bitcast i32 %4094 to float
  %4097 = fadd fast float %4079, 8.000000e+00
  %4098 = fptosi float %4097 to i32
  %4099 = shl nsw i32 %4098, 2
  %4100 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4099, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4101 = extractvalue %dx.types.ResRet.i32 %4100, 0
  %4102 = extractvalue %dx.types.ResRet.i32 %4100, 1
  %4103 = extractvalue %dx.types.ResRet.i32 %4100, 2
  %4104 = extractvalue %dx.types.ResRet.i32 %4100, 3
  %4105 = bitcast i32 %4101 to float
  %4106 = bitcast i32 %4102 to float
  %4107 = bitcast i32 %4103 to float
  %4108 = bitcast i32 %4104 to float
  %4109 = fadd fast float %4079, 1.200000e+01
  %4110 = fptosi float %4109 to i32
  %4111 = shl nsw i32 %4110, 2
  %4112 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4111, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4113 = extractvalue %dx.types.ResRet.i32 %4112, 0
  %4114 = extractvalue %dx.types.ResRet.i32 %4112, 1
  %4115 = extractvalue %dx.types.ResRet.i32 %4112, 2
  %4116 = extractvalue %dx.types.ResRet.i32 %4112, 3
  %4117 = bitcast i32 %4113 to float
  %4118 = bitcast i32 %4114 to float
  %4119 = bitcast i32 %4115 to float
  %4120 = bitcast i32 %4116 to float
  %4121 = fadd fast float %4079, 1.600000e+01
  %4122 = fptosi float %4121 to i32
  %4123 = shl nsw i32 %4122, 2
  %4124 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4123, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4125 = extractvalue %dx.types.ResRet.i32 %4124, 0
  %4126 = extractvalue %dx.types.ResRet.i32 %4124, 1
  %4127 = bitcast i32 %4125 to float
  %4128 = bitcast i32 %4126 to float
  %4129 = fadd fast float %4079, 2.000000e+01
  %4130 = fptosi float %4129 to i32
  %4131 = shl nsw i32 %4130, 2
  %4132 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4131, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4133 = extractvalue %dx.types.ResRet.i32 %4132, 0
  %4134 = extractvalue %dx.types.ResRet.i32 %4132, 1
  %4135 = extractvalue %dx.types.ResRet.i32 %4132, 2
  %4136 = extractvalue %dx.types.ResRet.i32 %4132, 3
  %4137 = bitcast i32 %4133 to float
  %4138 = bitcast i32 %4134 to float
  %4139 = bitcast i32 %4135 to float
  %4140 = bitcast i32 %4136 to float
  %4141 = fadd fast float %4079, 2.400000e+01
  %4142 = fptosi float %4141 to i32
  %4143 = shl nsw i32 %4142, 2
  %4144 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4143, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4145 = extractvalue %dx.types.ResRet.i32 %4144, 0
  %4146 = extractvalue %dx.types.ResRet.i32 %4144, 1
  %4147 = extractvalue %dx.types.ResRet.i32 %4144, 2
  %4148 = bitcast i32 %4145 to float
  %4149 = bitcast i32 %4146 to float
  %4150 = bitcast i32 %4147 to float
  %4151 = fadd fast float %4079, 2.800000e+01
  %4152 = fptosi float %4151 to i32
  %4153 = shl nsw i32 %4152, 2
  %4154 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4153, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4155 = extractvalue %dx.types.ResRet.i32 %4154, 0
  %4156 = extractvalue %dx.types.ResRet.i32 %4154, 1
  %4157 = extractvalue %dx.types.ResRet.i32 %4154, 2
  %4158 = extractvalue %dx.types.ResRet.i32 %4154, 3
  %4159 = bitcast i32 %4155 to float
  %4160 = bitcast i32 %4156 to float
  %4161 = bitcast i32 %4157 to float
  %4162 = bitcast i32 %4158 to float
  %4163 = fadd fast float %4079, 3.200000e+01
  %4164 = fptosi float %4163 to i32
  %4165 = shl nsw i32 %4164, 2
  %4166 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4165, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4167 = extractvalue %dx.types.ResRet.i32 %4166, 0
  %4168 = bitcast i32 %4167 to float
  %4169 = fadd fast float %4079, 3.600000e+01
  %4170 = fptosi float %4169 to i32
  %4171 = shl nsw i32 %4170, 2
  %4172 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4171, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4173 = extractvalue %dx.types.ResRet.i32 %4172, 0
  %4174 = extractvalue %dx.types.ResRet.i32 %4172, 1
  %4175 = extractvalue %dx.types.ResRet.i32 %4172, 2
  %4176 = extractvalue %dx.types.ResRet.i32 %4172, 3
  %4177 = bitcast i32 %4173 to float
  %4178 = bitcast i32 %4174 to float
  %4179 = bitcast i32 %4175 to float
  %4180 = bitcast i32 %4176 to float
  %4181 = fadd fast float %4079, 4.000000e+01
  %4182 = fptosi float %4181 to i32
  %4183 = shl nsw i32 %4182, 2
  %4184 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4183, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4185 = extractvalue %dx.types.ResRet.i32 %4184, 0
  %4186 = bitcast i32 %4185 to float
  %4187 = fadd fast float %4079, 4.400000e+01
  %4188 = fptosi float %4187 to i32
  %4189 = shl nsw i32 %4188, 2
  %4190 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1720, i32 %4189, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4191 = extractvalue %dx.types.ResRet.i32 %4190, 0
  %4192 = extractvalue %dx.types.ResRet.i32 %4190, 1
  %4193 = extractvalue %dx.types.ResRet.i32 %4190, 2
  %4194 = extractvalue %dx.types.ResRet.i32 %4190, 3
  %4195 = bitcast i32 %4191 to float
  %4196 = bitcast i32 %4192 to float
  %4197 = bitcast i32 %4193 to float
  %4198 = bitcast i32 %4194 to float
  br i1 %3008, label %4212, label %4199

; <label>:4199                                    ; preds = %4070
  %4200 = fptoui float %2801 to i32
  %4201 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1726, i32 %4200, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4202 = extractvalue %dx.types.ResRet.i32 %4201, 0
  %4203 = lshr i32 %4202, 16
  %4204 = and i32 %4203, 255
  %4205 = uitofp i32 %4204 to float
  %4206 = fmul fast float %4205, 0x3F70101020000000
  %4207 = call float @dx.op.binary.f32(i32 35, float %1370, float %4206)  ; FMax(a,b)
  %4208 = lshr i32 %4202, 24
  %4209 = uitofp i32 %4208 to float
  %4210 = fmul fast float %4209, 0x3F70101020000000
  %4211 = call float @dx.op.binary.f32(i32 35, float %1372, float %4210)  ; FMax(a,b)
  br label %4212

; <label>:4212                                    ; preds = %4199, %4070
  %4213 = phi float [ %1372, %4070 ], [ %4211, %4199 ]
  %4214 = phi float [ %1370, %4070 ], [ %4207, %4199 ]
  %4215 = fcmp fast ogt float %1454, 0.000000e+00
  br i1 %4215, label %4216, label %4320

; <label>:4216                                    ; preds = %4212
  %4217 = call float @dx.op.binary.f32(i32 35, float %4077, float %4078)  ; FMax(a,b)
  %4218 = call float @dx.op.binary.f32(i32 35, float %4076, float %4217)  ; FMax(a,b)
  %4219 = call float @dx.op.binary.f32(i32 36, float %4077, float %4078)  ; FMin(a,b)
  %4220 = call float @dx.op.binary.f32(i32 36, float %4076, float %4219)  ; FMin(a,b)
  %4221 = fsub fast float %4218, %4220
  %4222 = fcmp fast une float %4218, 0.000000e+00
  %4223 = fdiv fast float %4221, %4218
  %4224 = select i1 %4222, float %4223, float 0.000000e+00
  %4225 = fdiv fast float 1.000000e+00, %4221
  %4226 = fcmp fast oeq float %4221, 0.000000e+00
  %4227 = select i1 %4226, float 0.000000e+00, float %4225
  %4228 = fcmp fast oeq float %4076, %4218
  br i1 %4228, label %4229, label %4232

; <label>:4229                                    ; preds = %4216
  %4230 = fsub fast float %4077, %4078
  %4231 = fmul fast float %4227, %4230
  br label %4242

; <label>:4232                                    ; preds = %4216
  %4233 = fcmp fast oeq float %4077, %4218
  br i1 %4233, label %4234, label %4238

; <label>:4234                                    ; preds = %4232
  %4235 = fsub fast float %4078, %4076
  %4236 = fmul fast float %4227, %4235
  %4237 = fadd fast float %4236, 2.000000e+00
  br label %4242

; <label>:4238                                    ; preds = %4232
  %4239 = fsub fast float %4076, %4077
  %4240 = fmul fast float %4227, %4239
  %4241 = fadd fast float %4240, 4.000000e+00
  br label %4242

; <label>:4242                                    ; preds = %4238, %4234, %4229
  %4243 = phi float [ %4231, %4229 ], [ %4237, %4234 ], [ %4241, %4238 ]
  %4244 = fmul fast float %4243, 0x3FC5555560000000
  %4245 = call float @dx.op.unary.f32(i32 22, float %4244)  ; Frc(value)
  %4246 = fmul fast float %4245, %1315
  %4247 = fmul fast float %4224, %1316
  %4248 = fmul fast float %4218, %1317
  %4249 = fadd fast float %4246, 0x3FE5555560000000
  %4250 = fadd fast float %4246, 0x3FD5555560000000
  %4251 = call float @dx.op.unary.f32(i32 22, float %4246)  ; Frc(value)
  %4252 = call float @dx.op.unary.f32(i32 22, float %4249)  ; Frc(value)
  %4253 = call float @dx.op.unary.f32(i32 22, float %4250)  ; Frc(value)
  %4254 = fmul fast float %4251, 2.000000e+00
  %4255 = fmul fast float %4252, 2.000000e+00
  %4256 = fmul fast float %4253, 2.000000e+00
  %4257 = fadd fast float %4254, -1.000000e+00
  %4258 = fadd fast float %4255, -1.000000e+00
  %4259 = fadd fast float %4256, -1.000000e+00
  %4260 = call float @dx.op.unary.f32(i32 6, float %4257)  ; FAbs(value)
  %4261 = call float @dx.op.unary.f32(i32 6, float %4258)  ; FAbs(value)
  %4262 = call float @dx.op.unary.f32(i32 6, float %4259)  ; FAbs(value)
  %4263 = fmul fast float %4260, 3.000000e+00
  %4264 = fmul fast float %4261, 3.000000e+00
  %4265 = fmul fast float %4262, 3.000000e+00
  %4266 = fadd fast float %4263, -1.000000e+00
  %4267 = fadd fast float %4264, -1.000000e+00
  %4268 = fadd fast float %4265, -1.000000e+00
  %4269 = call float @dx.op.unary.f32(i32 7, float %4266)  ; Saturate(value)
  %4270 = call float @dx.op.unary.f32(i32 7, float %4267)  ; Saturate(value)
  %4271 = call float @dx.op.unary.f32(i32 7, float %4268)  ; Saturate(value)
  %4272 = fadd fast float %4269, -1.000000e+00
  %4273 = fadd fast float %4270, -1.000000e+00
  %4274 = fadd fast float %4271, -1.000000e+00
  %4275 = fmul fast float %4272, %4247
  %4276 = fmul fast float %4273, %4247
  %4277 = fmul fast float %4274, %4247
  %4278 = fadd fast float %4275, 1.000000e+00
  %4279 = fadd fast float %4276, 1.000000e+00
  %4280 = fadd fast float %4277, 1.000000e+00
  %4281 = fmul fast float %4278, %4248
  %4282 = fmul fast float %4279, %4248
  %4283 = fmul fast float %4280, %4248
  %4284 = fmul fast float %3815, %1452
  %4285 = fsub fast float %4281, %4076
  %4286 = fsub fast float %4282, %4077
  %4287 = fsub fast float %4283, %4078
  %4288 = fmul fast float %4285, %1454
  %4289 = fmul fast float %4286, %1454
  %4290 = fmul fast float %4287, %1454
  %4291 = fadd fast float %4288, %4076
  %4292 = fadd fast float %4289, %4077
  %4293 = fadd fast float %4290, %4078
  %4294 = fsub fast float %4284, %3815
  %4295 = fmul fast float %4294, %1454
  %4296 = fadd fast float %4295, %3815
  %4297 = fsub fast float %3276, %879
  %4298 = fsub fast float %3277, %880
  %4299 = fsub fast float %3278, %881
  %4300 = fmul fast float %4297, %1453
  %4301 = fmul fast float %4298, %1453
  %4302 = fmul fast float %4299, %1453
  %4303 = fsub fast float %879, %3276
  %4304 = fadd fast float %4303, %4300
  %4305 = fsub fast float %880, %3277
  %4306 = fadd fast float %4305, %4301
  %4307 = fsub fast float %881, %3278
  %4308 = fadd fast float %4307, %4302
  %4309 = fmul fast float %4304, %1454
  %4310 = fmul fast float %4306, %1454
  %4311 = fmul fast float %4308, %1454
  %4312 = fadd fast float %4309, %3276
  %4313 = fadd fast float %4310, %3277
  %4314 = fadd fast float %4311, %3278
  %4315 = call float @dx.op.dot3.f32(i32 55, float %4312, float %4313, float %4314, float %4312, float %4313, float %4314)  ; Dot3(ax,ay,az,bx,by,bz)
  %4316 = call float @dx.op.unary.f32(i32 25, float %4315)  ; Rsqrt(value)
  %4317 = fmul fast float %4316, %4312
  %4318 = fmul fast float %4316, %4313
  %4319 = fmul fast float %4316, %4314
  br label %4320

; <label>:4320                                    ; preds = %4242, %4212
  %4321 = phi float [ %4317, %4242 ], [ %3276, %4212 ]
  %4322 = phi float [ %4318, %4242 ], [ %3277, %4212 ]
  %4323 = phi float [ %4319, %4242 ], [ %3278, %4212 ]
  %4324 = phi float [ %4291, %4242 ], [ %4076, %4212 ]
  %4325 = phi float [ %4292, %4242 ], [ %4077, %4212 ]
  %4326 = phi float [ %4293, %4242 ], [ %4078, %4212 ]
  %4327 = phi float [ %4296, %4242 ], [ %3815, %4212 ]
  %4328 = fmul fast float %4072, %3816
  %4329 = fsub fast float %3848, %1273
  %4330 = fsub fast float %3849, %1274
  %4331 = fsub fast float %3850, %1275
  %4332 = fmul fast float %4213, %1445
  %4333 = fmul fast float %4088, %4329
  %4334 = fmul fast float %4088, %4330
  %4335 = fmul fast float %4088, %4331
  %4336 = call float @dx.op.unary.f32(i32 7, float %4332)  ; Saturate(value)
  %4337 = fcmp fast ogt float %4336, 0.000000e+00
  br i1 %4337, label %4338, label %4361

; <label>:4338                                    ; preds = %4320
  %4339 = call float @dx.op.dot3.f32(i32 55, float %3276, float %3277, float %3278, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4340 = fmul fast float %4339, 0x3FC99999A0000000
  %4341 = fmul fast float %4339, 0x3FD3333340000000
  %4342 = fadd fast float %4340, 5.000000e-01
  %4343 = fadd fast float %4342, %4341
  %4344 = call float @dx.op.unary.f32(i32 7, float %4343)  ; Saturate(value)
  %4345 = fmul fast float %4344, %4344
  %4346 = fmul fast float %4345, %4336
  %4347 = fsub fast float 0x3FD9D9D9E0000000, %4324
  %4348 = fsub fast float 0x3FD4141420000000, %4325
  %4349 = fsub fast float 0x3FCD9D9DA0000000, %4326
  %4350 = fmul fast float %4346, %4347
  %4351 = fmul fast float %4346, %4348
  %4352 = fmul fast float %4346, %4349
  %4353 = fadd fast float %4350, %4324
  %4354 = fadd fast float %4351, %4325
  %4355 = fadd fast float %4352, %4326
  %4356 = fsub fast float 1.000000e+00, %4327
  %4357 = fmul fast float %4346, %4356
  %4358 = fadd fast float %4357, %4327
  %4359 = fmul fast float %4346, %4328
  %4360 = fsub fast float %4328, %4359
  br label %4361

; <label>:4361                                    ; preds = %4338, %4320
  %4362 = phi float [ %4360, %4338 ], [ %4328, %4320 ]
  %4363 = phi float [ %4358, %4338 ], [ %4327, %4320 ]
  %4364 = phi float [ %4353, %4338 ], [ %4324, %4320 ]
  %4365 = phi float [ %4354, %4338 ], [ %4325, %4320 ]
  %4366 = phi float [ %4355, %4338 ], [ %4326, %4320 ]
  %4367 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2785, i32 %2784, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4368 = extractvalue %dx.types.ResRet.f32 %4367, 3
  %4369 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2785, i32 %2784, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4370 = extractvalue %dx.types.ResRet.f32 %4369, 3
  %4371 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2785, i32 %2784, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4372 = extractvalue %dx.types.ResRet.f32 %4371, 3
  %4373 = fcmp fast ogt float %4168, 0.000000e+00
  %4374 = fcmp fast ogt float %4186, 0.000000e+00
  %4375 = or i1 %4373, %4374
  %4376 = fcmp fast ogt float %4196, 0.000000e+00
  %4377 = or i1 %4375, %4376
  br i1 %4377, label %4378, label %4522

; <label>:4378                                    ; preds = %4361
  %4379 = fadd fast float %4335, %1272
  %4380 = fadd fast float %4334, %1271
  %4381 = fadd fast float %4333, %1270
  %4382 = call float @dx.op.dot3.f32(i32 55, float %4159, float %4160, float %4161, float %4381, float %4380, float %4379)  ; Dot3(ax,ay,az,bx,by,bz)
  %4383 = fsub fast float %4382, %4162
  %4384 = fdiv fast float %4383, %4195
  %4385 = call float @dx.op.unary.f32(i32 7, float %4384)  ; Saturate(value)
  %4386 = fmul fast float %4385, 2.000000e+00
  %4387 = fsub fast float 3.000000e+00, %4386
  %4388 = fmul fast float %4385, %4385
  %4389 = fmul fast float %4388, %4387
  %4390 = fsub fast float 1.000000e+00, %4389
  %4391 = fmul fast float %4390, %4168
  %4392 = fcmp fast olt float %4086, 1.000000e+00
  %4393 = fcmp fast ogt float %4150, 0.000000e+00
  %4394 = or i1 %4392, %4393
  br i1 %4394, label %4395, label %4466

; <label>:4395                                    ; preds = %4378
  %4396 = fmul fast float %1336, %784
  %4397 = fmul fast float %1336, %785
  %4398 = call float @dx.op.unary.f32(i32 84, float %4396)  ; DerivCoarseY(value)
  %4399 = call float @dx.op.unary.f32(i32 84, float %4397)  ; DerivCoarseY(value)
  %4400 = call float @dx.op.unary.f32(i32 83, float %4396)  ; DerivCoarseX(value)
  %4401 = call float @dx.op.unary.f32(i32 83, float %4397)  ; DerivCoarseX(value)
  %4402 = fmul fast float %1741, %4400
  %4403 = fmul fast float %1741, %4401
  %4404 = fmul fast float %1744, %4398
  %4405 = fmul fast float %1744, %4399
  %4406 = icmp ne i32 %1464, -1
  %4407 = and i32 %4071, 65535
  %4408 = icmp eq i32 %1464, %4407
  %4409 = and i1 %4406, %4408
  br i1 %4409, label %4410, label %4428

; <label>:4410                                    ; preds = %4395
  %4411 = call float @dx.op.dot2.f32(i32 54, float %4402, float %4403, float %4402, float %4403)  ; Dot2(ax,ay,bx,by)
  %4412 = call float @dx.op.dot2.f32(i32 54, float %4404, float %4405, float %4404, float %4405)  ; Dot2(ax,ay,bx,by)
  %4413 = call float @dx.op.unary.f32(i32 24, float %4411)  ; Sqrt(value)
  %4414 = call float @dx.op.unary.f32(i32 24, float %4412)  ; Sqrt(value)
  %4415 = call float @dx.op.binary.f32(i32 35, float %4413, float %4414)  ; FMax(a,b)
  %4416 = call float @dx.op.binary.f32(i32 36, float %4413, float %4414)  ; FMin(a,b)
  %4417 = fdiv fast float %4415, %4416
  %4418 = call float @dx.op.unary.f32(i32 28, float %4417)  ; Round_pi(value)
  %4419 = call float @dx.op.binary.f32(i32 36, float %4418, float 4.000000e+00)  ; FMin(a,b)
  %4420 = fmul fast float %4415, 8.192000e+03
  %4421 = fdiv fast float %4420, %4419
  %4422 = call float @dx.op.unary.f32(i32 23, float %4421)  ; Log(value)
  %4423 = fptoui float %4422 to i32
  %4424 = shl i32 %4423, 20
  %4425 = and i32 %4424, 15728640
  %4426 = and i32 %4071, -15728641
  %4427 = or i32 %4425, %4426
  br label %4428

; <label>:4428                                    ; preds = %4410, %4395
  %4429 = phi i32 [ %4427, %4410 ], [ %4071, %4395 ]
  %4430 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1540, %dx.types.Handle %1771, float %4396, float %4397, float undef, float undef, i32 0, i32 0, i32 undef, float %4402, float %4403, float undef, float %4404, float %4405, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4431 = extractvalue %dx.types.ResRet.f32 %4430, 2
  %4432 = extractvalue %dx.types.ResRet.f32 %4430, 3
  br i1 %4393, label %4433, label %4447

; <label>:4433                                    ; preds = %4428
  %4434 = fmul fast float %4431, %4431
  %4435 = fmul fast float %4434, %4137
  %4436 = fmul fast float %4434, %4138
  %4437 = fmul fast float %4434, %4139
  %4438 = fsub fast float %4435, %4137
  %4439 = fsub fast float %4436, %4138
  %4440 = fsub fast float %4437, %4139
  %4441 = fmul fast float %4438, %4150
  %4442 = fmul fast float %4439, %4150
  %4443 = fmul fast float %4440, %4150
  %4444 = fadd fast float %4441, %4137
  %4445 = fadd fast float %4442, %4138
  %4446 = fadd fast float %4443, %4139
  br label %4447

; <label>:4447                                    ; preds = %4433, %4428
  %4448 = phi float [ %4444, %4433 ], [ %4137, %4428 ]
  %4449 = phi float [ %4445, %4433 ], [ %4138, %4428 ]
  %4450 = phi float [ %4446, %4433 ], [ %4139, %4428 ]
  br i1 %4392, label %4451, label %4466

; <label>:4451                                    ; preds = %4447
  %4452 = fmul fast float %4086, %1334
  %4453 = fsub fast float 1.000000e+00, %4087
  %4454 = fsub fast float 2.000000e+00, %4087
  %4455 = fsub fast float 1.000000e+00, %4452
  %4456 = fmul fast float %4455, %4454
  %4457 = fsub fast float %4453, %4456
  %4458 = fadd fast float %4457, %4432
  %4459 = call float @dx.op.unary.f32(i32 7, float %4458)  ; Saturate(value)
  %4460 = fdiv fast float %4459, %4453
  %4461 = call float @dx.op.unary.f32(i32 7, float %4460)  ; Saturate(value)
  %4462 = fmul fast float %4461, 2.000000e+00
  %4463 = fsub fast float 3.000000e+00, %4462
  %4464 = fmul fast float %4461, %4461
  %4465 = fmul fast float %4464, %4463
  br label %4466

; <label>:4466                                    ; preds = %4451, %4447, %4378
  %4467 = phi i32 [ %4429, %4451 ], [ %4429, %4447 ], [ %4071, %4378 ]
  %4468 = phi float [ %4448, %4451 ], [ %4448, %4447 ], [ %4137, %4378 ]
  %4469 = phi float [ %4449, %4451 ], [ %4449, %4447 ], [ %4138, %4378 ]
  %4470 = phi float [ %4450, %4451 ], [ %4450, %4447 ], [ %4139, %4378 ]
  %4471 = phi float [ %4465, %4451 ], [ 1.000000e+00, %4447 ], [ 1.000000e+00, %4378 ]
  %4472 = fadd fast float %1270, %576
  %4473 = fsub fast float %4472, %4368
  %4474 = fadd fast float %1271, %577
  %4475 = fsub fast float %4474, %4370
  %4476 = fadd fast float %1272, %578
  %4477 = fsub fast float %4476, %4372
  %4478 = call float @dx.op.dot3.f32(i32 55, float %4473, float %4475, float %4477, float %4177, float %4178, float %4179)  ; Dot3(ax,ay,az,bx,by,bz)
  %4479 = fsub fast float %4478, %4180
  %4480 = fdiv fast float %4479, %4195
  %4481 = call float @dx.op.unary.f32(i32 7, float %4480)  ; Saturate(value)
  %4482 = fmul fast float %4481, 2.000000e+00
  %4483 = fsub fast float 3.000000e+00, %4482
  %4484 = fmul fast float %4481, %4481
  %4485 = fmul fast float %4484, %4483
  %4486 = fsub fast float 1.000000e+00, %4485
  %4487 = fmul fast float %4486, %4186
  %4488 = call float @dx.op.binary.f32(i32 35, float %4391, float %4487)  ; FMax(a,b)
  %4489 = call float @dx.op.binary.f32(i32 35, float %4488, float %4196)  ; FMax(a,b)
  %4490 = call float @dx.op.dot3.f32(i32 55, float %3276, float %3277, float %3278, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4491 = fmul fast float %4490, 5.000000e-01
  %4492 = fadd fast float %4491, 5.000000e-01
  %4493 = call float @dx.op.unary.f32(i32 7, float %4492)  ; Saturate(value)
  %4494 = fmul fast float %4197, %3820
  %4495 = fsub fast float 1.000000e+00, %4494
  %4496 = fmul fast float %4493, %4495
  %4497 = fadd fast float %4496, -1.000000e+00
  %4498 = fmul fast float %4497, %4198
  %4499 = fadd fast float %4498, 1.000000e+00
  %4500 = fmul fast float %4489, %4140
  %4501 = fmul fast float %4500, %4499
  %4502 = fcmp fast oeq float %4086, 1.000000e+00
  %4503 = fmul fast float %4501, %1334
  %4504 = select i1 %4502, float %4503, float %4501
  %4505 = fmul fast float %4504, %4471
  %4506 = fsub fast float %4468, %4364
  %4507 = fsub fast float %4469, %4365
  %4508 = fsub fast float %4470, %4366
  %4509 = fmul fast float %4505, %4506
  %4510 = fmul fast float %4505, %4507
  %4511 = fmul fast float %4505, %4508
  %4512 = fadd fast float %4509, %4364
  %4513 = fadd fast float %4510, %4365
  %4514 = fadd fast float %4511, %4366
  %4515 = fsub fast float %4148, %4363
  %4516 = fmul fast float %4505, %4515
  %4517 = fadd fast float %4516, %4363
  %4518 = fsub fast float %4149, %4362
  %4519 = fmul fast float %4505, %4518
  %4520 = fadd fast float %4519, %4362
  %4521 = fsub fast float 1.000000e+00, %4505
  br label %4522

; <label>:4522                                    ; preds = %4466, %4361
  %4523 = phi i32 [ %4467, %4466 ], [ %4071, %4361 ]
  %4524 = phi float [ %4520, %4466 ], [ %4362, %4361 ]
  %4525 = phi float [ %4517, %4466 ], [ %4363, %4361 ]
  %4526 = phi float [ %4512, %4466 ], [ %4364, %4361 ]
  %4527 = phi float [ %4513, %4466 ], [ %4365, %4361 ]
  %4528 = phi float [ %4514, %4466 ], [ %4366, %4361 ]
  %4529 = phi float [ %4521, %4466 ], [ 1.000000e+00, %4361 ]
  %4530 = fmul fast float %4529, %4073
  %4531 = fmul fast float %4529, %4074
  %4532 = fmul fast float %4529, %4075
  %4533 = fcmp fast ogt float %1335, 0.000000e+00
  %4534 = select i1 %4533, float %4128, float %1376
  %4535 = fcmp fast ogt float %1455, 0.000000e+00
  br i1 %4535, label %4536, label %4627

; <label>:4536                                    ; preds = %4522
  %4537 = fmul fast float %576, 0x3FB99999A0000000
  %4538 = fmul fast float %577, 0x3FB99999A0000000
  %4539 = fmul fast float %578, 0x3FB99999A0000000
  %4540 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1710, %dx.types.Handle %3846, float %4537, float %4538, float %4539, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4541 = extractvalue %dx.types.ResRet.f32 %4540, 0
  %4542 = extractvalue %dx.types.ResRet.f32 %4540, 1
  %4543 = extractvalue %dx.types.ResRet.f32 %4540, 2
  %4544 = extractvalue %dx.types.ResRet.f32 %4540, 3
  %4545 = fadd fast float %4541, -5.000000e-01
  %4546 = fadd fast float %4542, -5.000000e-01
  %4547 = fadd fast float %4543, -5.000000e-01
  %4548 = fadd fast float %4544, -5.000000e-01
  %4549 = fmul fast float %4545, 2.000000e+00
  %4550 = fmul fast float %4546, 2.000000e+00
  %4551 = fmul fast float %4547, 2.000000e+00
  %4552 = fmul fast float %4548, 2.000000e+00
  %4553 = fmul fast float %4321, 5.000000e-01
  %4554 = fmul fast float %4322, 5.000000e-01
  %4555 = fmul fast float %4323, 5.000000e-01
  %4556 = fsub fast float %576, %1318
  %4557 = fadd fast float %4556, %4553
  %4558 = fadd fast float %4557, %4549
  %4559 = fsub fast float %577, %1319
  %4560 = fadd fast float %4559, %4554
  %4561 = fadd fast float %4560, %4550
  %4562 = fsub fast float %578, %1320
  %4563 = fadd fast float %4562, %4555
  %4564 = fadd fast float %4563, %4551
  %4565 = fsub fast float %4552, %1321
  %4566 = fmul fast float %4558, %4558
  %4567 = fmul fast float %4561, %4561
  %4568 = fmul fast float %4564, %4564
  %4569 = fmul fast float %4565, %4565
  %4570 = fadd fast float %4567, %4569
  %4571 = fadd fast float %4570, %4566
  %4572 = fadd fast float %4571, %4568
  %4573 = call float @dx.op.unary.f32(i32 24, float %4572)  ; Sqrt(value)
  %4574 = fmul fast float %4573, 5.000000e-01
  %4575 = fmul fast float %3164, 0x3F2A36E2E0000000
  %4576 = fsub fast float %4574, %4575
  %4577 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1700, %dx.types.Handle %3846, float %4576, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4578 = extractvalue %dx.types.ResRet.f32 %4577, 0
  %4579 = extractvalue %dx.types.ResRet.f32 %4577, 1
  %4580 = extractvalue %dx.types.ResRet.f32 %4577, 2
  %4581 = fsub fast float 1.000000e+00, %3107
  %4582 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4583 = extractvalue %dx.types.CBufRet.f32 %4582, 3
  %4584 = fmul fast float %1254, 2.000000e+00
  %4585 = fmul fast float %4584, %1455
  %4586 = fmul fast float %4585, %4581
  %4587 = fmul fast float %4586, %4578
  %4588 = fmul fast float %1255, 2.000000e+00
  %4589 = fmul fast float %4588, %1455
  %4590 = fmul fast float %4589, %4581
  %4591 = fmul fast float %4590, %4579
  %4592 = fmul fast float %1256, 2.000000e+00
  %4593 = fmul fast float %4592, %1455
  %4594 = fmul fast float %4593, %4581
  %4595 = fmul fast float %4594, %4580
  %4596 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4597 = extractvalue %dx.types.CBufRet.f32 %4596, 0
  %4598 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4599 = extractvalue %dx.types.CBufRet.f32 %4598, 1
  %4600 = fmul fast float %4599, %4597
  %4601 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %39, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4602 = extractvalue %dx.types.CBufRet.i32 %4601, 1
  %4603 = icmp eq i32 %4602, 0
  br i1 %4603, label %4609, label %4604

; <label>:4604                                    ; preds = %4536
  %4605 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %4606 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %4605, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4607 = extractvalue %dx.types.ResRet.i32 %4606, 0
  %4608 = bitcast i32 %4607 to float
  br label %4609

; <label>:4609                                    ; preds = %4604, %4536
  %4610 = phi float [ %4608, %4604 ], [ 1.000000e+00, %4536 ]
  %4611 = fmul fast float %4600, %4610
  %4612 = extractvalue %dx.types.CBufRet.f32 %4598, 0
  %4613 = fmul fast float %4611, %4612
  %4614 = fdiv fast float %4587, %4613
  %4615 = fdiv fast float %4591, %4613
  %4616 = fdiv fast float %4595, %4613
  %4617 = call float @dx.op.binary.f32(i32 35, float %4614, float 0.000000e+00)  ; FMax(a,b)
  %4618 = call float @dx.op.binary.f32(i32 35, float %4615, float 0.000000e+00)  ; FMax(a,b)
  %4619 = call float @dx.op.binary.f32(i32 35, float %4616, float 0.000000e+00)  ; FMax(a,b)
  %4620 = fadd fast float %4583, 1.000000e+00
  %4621 = fmul fast float %4617, %4620
  %4622 = fmul fast float %4618, %4620
  %4623 = fmul fast float %4619, %4620
  %4624 = fadd fast float %4621, %4530
  %4625 = fadd fast float %4622, %4531
  %4626 = fadd fast float %4623, %4532
  br label %4627

; <label>:4627                                    ; preds = %4609, %4522
  %4628 = phi float [ %4624, %4609 ], [ %4530, %4522 ]
  %4629 = phi float [ %4625, %4609 ], [ %4531, %4522 ]
  %4630 = phi float [ %4626, %4609 ], [ %4532, %4522 ]
  %4631 = call float @dx.op.dot3.f32(i32 55, float %4105, float %4106, float %4107, float %4333, float %4334, float %4335)  ; Dot3(ax,ay,az,bx,by,bz)
  %4632 = fadd fast float %4534, %4096
  %4633 = fcmp fast oeq float %4096, %4632
  %4634 = fadd fast float %4096, 0x3F1A36E2E0000000
  %4635 = select i1 %4633, float %4634, float %4632
  %4636 = fsub fast float %4635, %4096
  %4637 = fsub fast float %4631, %4096
  %4638 = fdiv fast float %4637, %4636
  %4639 = call float @dx.op.unary.f32(i32 7, float %4638)  ; Saturate(value)
  %4640 = fmul fast float %4639, 2.000000e+00
  %4641 = fsub fast float 3.000000e+00, %4640
  %4642 = fmul fast float %4639, %4639
  %4643 = fmul fast float %4642, %4641
  %4644 = fsub fast float 1.000000e+00, %4643
  %4645 = fmul fast float %4644, %4108
  %4646 = fadd fast float %1270, %576
  %4647 = fsub fast float %4646, %4368
  %4648 = fadd fast float %1271, %577
  %4649 = fsub fast float %4648, %4370
  %4650 = fadd fast float %1272, %578
  %4651 = fsub fast float %4650, %4372
  %4652 = call float @dx.op.dot3.f32(i32 55, float %4117, float %4118, float %4119, float %4647, float %4649, float %4651)  ; Dot3(ax,ay,az,bx,by,bz)
  %4653 = fadd fast float %4128, %4120
  %4654 = fcmp fast oeq float %4120, %4653
  %4655 = fadd fast float %4120, 0x3F1A36E2E0000000
  %4656 = select i1 %4654, float %4655, float %4653
  %4657 = fsub fast float %4656, %4120
  %4658 = fsub fast float %4652, %4120
  %4659 = fdiv fast float %4658, %4657
  %4660 = call float @dx.op.unary.f32(i32 7, float %4659)  ; Saturate(value)
  %4661 = fmul fast float %4660, 2.000000e+00
  %4662 = fsub fast float 3.000000e+00, %4661
  %4663 = fmul fast float %4660, %4660
  %4664 = fmul fast float %4663, %4662
  %4665 = fsub fast float 1.000000e+00, %4664
  %4666 = fmul fast float %4665, %4127
  %4667 = call float @dx.op.binary.f32(i32 35, float %4645, float %4666)  ; FMax(a,b)
  %4668 = fmul fast float %4628, 0x3F30624DE0000000
  %4669 = fmul fast float %4629, 0x3F30624DE0000000
  %4670 = fmul fast float %4630, 0x3F30624DE0000000
  %4671 = fcmp fast ogt float %4127, 0.000000e+00
  %4672 = select i1 %4671, float %4667, float %4645
  %4673 = fadd fast float %4668, %1312
  %4674 = fadd fast float %4669, %1313
  %4675 = fadd fast float %4670, %1314
  %4676 = fcmp fast ogt float %4095, 0.000000e+00
  %4677 = select i1 %4676, float %4672, float 0.000000e+00
  %4678 = fsub fast float -0.000000e+00, %253
  %4679 = fsub fast float -0.000000e+00, %254
  %4680 = fsub fast float -0.000000e+00, %255
  %4681 = call float @dx.op.dot3.f32(i32 55, float %4678, float %4679, float %4680, float %879, float %880, float %881)  ; Dot3(ax,ay,az,bx,by,bz)
  %4682 = call float @dx.op.unary.f32(i32 6, float %4681)  ; FAbs(value)
  %4683 = call float @dx.op.binary.f32(i32 35, float %4682, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4684 = fdiv fast float 1.000000e+00, %4683
  %4685 = fmul fast float %4684, %1382
  %4686 = fdiv fast float %4685, %1449
  %4687 = fptosi float %110 to i32
  %4688 = fptosi float %111 to i32
  %4689 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %16, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %4690 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4689, i32 0, i32 %4687, i32 %4688, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4691 = extractvalue %dx.types.ResRet.f32 %4690, 0
  %4692 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4693 = extractvalue %dx.types.CBufRet.f32 %4692, 2
  %4694 = extractvalue %dx.types.CBufRet.f32 %4692, 0
  %4695 = extractvalue %dx.types.CBufRet.f32 %4692, 1
  %4696 = fmul fast float %4695, %4691
  %4697 = fsub fast float %4694, %4696
  %4698 = fdiv fast float %4693, %4697
  %4699 = fmul fast float %4695, %192
  %4700 = fsub fast float %4694, %4699
  %4701 = fdiv fast float %4693, %4700
  %4702 = fsub fast float %4698, %4701
  %4703 = fdiv fast float 1.000000e+00, %4686
  %4704 = fmul fast float %4702, %4703
  %4705 = call float @dx.op.unary.f32(i32 7, float %4704)  ; Saturate(value)
  %4706 = fsub fast float %3276, %879
  %4707 = fsub fast float %3277, %880
  %4708 = fsub fast float %3278, %881
  %4709 = fmul fast float %1446, 1.080000e+03
  %4710 = call float @dx.op.dot3.f32(i32 55, float %253, float %254, float %255, float %3276, float %3277, float %3278)  ; Dot3(ax,ay,az,bx,by,bz)
  %4711 = fmul fast float %4710, %4710
  %4712 = fcmp fast oge float %4711, 0.000000e+00
  %4713 = call float @dx.op.unary.f32(i32 24, float %4711)  ; Sqrt(value)
  %4714 = fsub fast float %4713, %4710
  %4715 = fmul fast float %4714, %3276
  %4716 = fmul fast float %4714, %3277
  %4717 = fmul fast float %4714, %3278
  %4718 = fsub fast float %4678, %4715
  %4719 = fsub fast float %4679, %4716
  %4720 = fsub fast float %4680, %4717
  %4721 = select i1 %4712, float %4718, float 0.000000e+00
  %4722 = select i1 %4712, float %4719, float 0.000000e+00
  %4723 = select i1 %4712, float %4720, float 0.000000e+00
  %4724 = fmul fast float %4706, 1.000000e+01
  %4725 = fmul fast float %4707, 1.000000e+01
  %4726 = fmul fast float %4708, 1.000000e+01
  %4727 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4728 = extractvalue %dx.types.CBufRet.f32 %4727, 3
  %4729 = fmul fast float %4728, 1.080000e+03
  %4730 = fmul fast float %4709, %4705
  %4731 = fcmp fast ogt float %1450, 0.000000e+00
  %4732 = select i1 %4731, float %4724, float %4721
  %4733 = select i1 %4731, float %4725, float %4722
  %4734 = select i1 %4731, float %4726, float %4723
  %4735 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4736 = extractvalue %dx.types.CBufRet.f32 %4735, 0
  %4737 = fmul fast float %4700, %4736
  %4738 = fdiv fast float %4693, %4737
  %4739 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4740 = extractvalue %dx.types.CBufRet.f32 %4739, 0
  %4741 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4742 = extractvalue %dx.types.CBufRet.f32 %4741, 0
  %4743 = extractvalue %dx.types.CBufRet.f32 %4739, 1
  %4744 = extractvalue %dx.types.CBufRet.f32 %4741, 1
  %4745 = extractvalue %dx.types.CBufRet.f32 %4739, 2
  %4746 = extractvalue %dx.types.CBufRet.f32 %4741, 2
  %4747 = fmul fast float %4740, %4732
  %4748 = call float @dx.op.tertiary.f32(i32 46, float %4733, float %4743, float %4747)  ; FMad(a,b,c)
  %4749 = call float @dx.op.tertiary.f32(i32 46, float %4734, float %4745, float %4748)  ; FMad(a,b,c)
  %4750 = fmul fast float %4742, %4732
  %4751 = call float @dx.op.tertiary.f32(i32 46, float %4733, float %4744, float %4750)  ; FMad(a,b,c)
  %4752 = call float @dx.op.tertiary.f32(i32 46, float %4734, float %4746, float %4751)  ; FMad(a,b,c)
  %4753 = fmul fast float %4738, %4729
  %4754 = fdiv fast float %4730, %4753
  %4755 = fmul fast float %4754, %4749
  %4756 = fmul fast float %4754, %4752
  %4757 = fadd fast float %4755, %110
  %4758 = fsub fast float %111, %4756
  %4759 = fptosi float %4757 to i32
  %4760 = fptosi float %4758 to i32
  %4761 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4689, i32 0, i32 %4759, i32 %4760, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4762 = extractvalue %dx.types.ResRet.f32 %4761, 0
  %4763 = fmul fast float %4695, %4762
  %4764 = fsub fast float %4694, %4763
  %4765 = fdiv fast float %4693, %4764
  %4766 = fsub fast float %4701, %4765
  %4767 = extractvalue %dx.types.CBufRet.f32 %4727, 2
  %4768 = fmul fast float %4767, %4757
  %4769 = fmul fast float %4728, %4758
  %4770 = call float @dx.op.unary.f32(i32 27, float %4768)  ; Round_ni(value)
  %4771 = call float @dx.op.unary.f32(i32 27, float %4769)  ; Round_ni(value)
  %4772 = call float @dx.op.unary.f32(i32 6, float %4770)  ; FAbs(value)
  %4773 = call float @dx.op.unary.f32(i32 6, float %4771)  ; FAbs(value)
  %4774 = call float @dx.op.binary.f32(i32 35, float %4772, float %4773)  ; FMax(a,b)
  %4775 = call float @dx.op.binary.f32(i32 35, float %4766, float %4774)  ; FMax(a,b)
  %4776 = fcmp fast ogt float %4775, 0.000000e+00
  %4777 = select i1 %4776, float %110, float %4757
  %4778 = select i1 %4776, float %111, float %4758
  %4779 = fptosi float %4777 to i32
  %4780 = fptosi float %4778 to i32
  %4781 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4689, i32 0, i32 %4779, i32 %4780, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4782 = extractvalue %dx.types.ResRet.f32 %4781, 0
  %4783 = fmul fast float %4695, %4782
  %4784 = fsub fast float %4694, %4783
  %4785 = fdiv fast float %4693, %4784
  %4786 = fsub fast float %4785, %4701
  %4787 = fmul fast float %4786, %4703
  %4788 = call float @dx.op.unary.f32(i32 7, float %4787)  ; Saturate(value)
  %4789 = fmul fast float %4788, %4788
  %4790 = fmul fast float %4789, %4789
  %4791 = fcmp fast ogt float %1451, 0.000000e+00
  %4792 = fmul fast float %4767, %4777
  %4793 = fmul fast float %4728, %4778
  %4794 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4795 = extractvalue %dx.types.CBufRet.f32 %4794, 1
  br i1 %4791, label %4796, label %4806, !dx.controlflow.hints !88

; <label>:4796                                    ; preds = %4627
  %4797 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %4798 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4799 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %4797, %dx.types.Handle %4798, float %4792, float %4793, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4800 = extractvalue %dx.types.ResRet.f32 %4799, 0
  %4801 = extractvalue %dx.types.ResRet.f32 %4799, 1
  %4802 = extractvalue %dx.types.ResRet.f32 %4799, 2
  %4803 = fmul fast float %4795, %4800
  %4804 = fmul fast float %4795, %4801
  %4805 = fmul fast float %4795, %4802
  br label %5608

; <label>:4806                                    ; preds = %4627
  %4807 = fdiv fast float %1447, %4753
  %4808 = fmul fast float %4807, %4788
  %4809 = fptoui float %4777 to i32
  %4810 = fptoui float %4778 to i32
  %4811 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4689, i32 0, i32 %4809, i32 %4810, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4812 = extractvalue %dx.types.ResRet.f32 %4811, 0
  %4813 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4814 = extractvalue %dx.types.CBufRet.f32 %4813, 0
  %4815 = extractvalue %dx.types.CBufRet.f32 %4813, 1
  %4816 = extractvalue %dx.types.CBufRet.f32 %4813, 2
  %4817 = extractvalue %dx.types.CBufRet.f32 %4813, 3
  %4818 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4819 = extractvalue %dx.types.CBufRet.f32 %4818, 0
  %4820 = extractvalue %dx.types.CBufRet.f32 %4818, 1
  %4821 = extractvalue %dx.types.CBufRet.f32 %4818, 2
  %4822 = extractvalue %dx.types.CBufRet.f32 %4818, 3
  %4823 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4824 = extractvalue %dx.types.CBufRet.f32 %4823, 0
  %4825 = extractvalue %dx.types.CBufRet.f32 %4823, 1
  %4826 = extractvalue %dx.types.CBufRet.f32 %4823, 2
  %4827 = extractvalue %dx.types.CBufRet.f32 %4823, 3
  %4828 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4829 = extractvalue %dx.types.CBufRet.f32 %4828, 0
  %4830 = extractvalue %dx.types.CBufRet.f32 %4828, 1
  %4831 = extractvalue %dx.types.CBufRet.f32 %4828, 2
  %4832 = extractvalue %dx.types.CBufRet.f32 %4828, 3
  %4833 = uitofp i32 %4809 to float
  %4834 = uitofp i32 %4810 to float
  %4835 = fmul fast float %4833, 2.000000e+00
  %4836 = fmul fast float %4835, %4767
  %4837 = fmul fast float %4834, 2.000000e+00
  %4838 = fmul fast float %4837, %4728
  %4839 = fadd fast float %4836, -1.000000e+00
  %4840 = fsub fast float 1.000000e+00, %4838
  %4841 = fmul fast float %4839, %4814
  %4842 = call float @dx.op.tertiary.f32(i32 46, float %4840, float %4819, float %4841)  ; FMad(a,b,c)
  %4843 = call float @dx.op.tertiary.f32(i32 46, float %4812, float %4824, float %4842)  ; FMad(a,b,c)
  %4844 = fadd fast float %4843, %4829
  %4845 = fmul fast float %4839, %4815
  %4846 = call float @dx.op.tertiary.f32(i32 46, float %4840, float %4820, float %4845)  ; FMad(a,b,c)
  %4847 = call float @dx.op.tertiary.f32(i32 46, float %4812, float %4825, float %4846)  ; FMad(a,b,c)
  %4848 = fadd fast float %4847, %4830
  %4849 = fmul fast float %4839, %4816
  %4850 = call float @dx.op.tertiary.f32(i32 46, float %4840, float %4821, float %4849)  ; FMad(a,b,c)
  %4851 = call float @dx.op.tertiary.f32(i32 46, float %4812, float %4826, float %4850)  ; FMad(a,b,c)
  %4852 = fadd fast float %4851, %4831
  %4853 = fmul fast float %4839, %4817
  %4854 = call float @dx.op.tertiary.f32(i32 46, float %4840, float %4822, float %4853)  ; FMad(a,b,c)
  %4855 = call float @dx.op.tertiary.f32(i32 46, float %4812, float %4827, float %4854)  ; FMad(a,b,c)
  %4856 = fadd fast float %4855, %4832
  %4857 = fdiv fast float %4844, %4856
  %4858 = fdiv fast float %4848, %4856
  %4859 = fdiv fast float %4852, %4856
  %4860 = fsub fast float %576, %4857
  %4861 = fsub fast float %577, %4858
  %4862 = fsub fast float %578, %4859
  %4863 = fmul fast float %4860, %4860
  %4864 = fmul fast float %4861, %4861
  %4865 = fadd fast float %4864, %4863
  %4866 = fmul fast float %4862, %4862
  %4867 = fadd fast float %4865, %4866
  %4868 = call float @dx.op.unary.f32(i32 24, float %4867)  ; Sqrt(value)
  %4869 = fsub fast float 1.000000e+00, %1448
  %4870 = fmul fast float %4808, %4869
  %4871 = fmul fast float %4808, %1449
  %4872 = fmul fast float %4871, %4868
  %4873 = call float @dx.op.binary.f32(i32 35, float %4872, float 0.000000e+00)  ; FMax(a,b)
  %4874 = call float @dx.op.binary.f32(i32 36, float %4873, float %4808)  ; FMin(a,b)
  %4875 = fsub fast float %4808, %4874
  %4876 = fmul fast float %4870, %4875
  %4877 = fadd fast float %4876, %4874
  %4878 = fmul fast float %4877, 4.000000e+00
  %4879 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %10, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %4880 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4881 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %4879, %dx.types.Handle %4880, float %4792, float %4793, float undef, float undef, i32 0, i32 0, i32 undef, float %4878, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4882 = extractvalue %dx.types.ResRet.f32 %4881, 0
  %4883 = extractvalue %dx.types.ResRet.f32 %4881, 1
  %4884 = extractvalue %dx.types.ResRet.f32 %4881, 2
  %4885 = fmul fast float %4795, %4882
  %4886 = fmul fast float %4795, %4883
  %4887 = fmul fast float %4795, %4884
  %4888 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %36, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4889 = extractvalue %dx.types.CBufRet.i32 %4888, 3
  %4890 = and i32 %4889, 1
  %4891 = icmp eq i32 %4890, 0
  br i1 %4891, label %5373, label %4892

; <label>:4892                                    ; preds = %4806
  %4893 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4894 = extractvalue %dx.types.CBufRet.f32 %4893, 0
  %4895 = extractvalue %dx.types.CBufRet.f32 %4893, 1
  %4896 = extractvalue %dx.types.CBufRet.f32 %4893, 3
  %4897 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4898 = extractvalue %dx.types.CBufRet.f32 %4897, 0
  %4899 = extractvalue %dx.types.CBufRet.f32 %4897, 1
  %4900 = extractvalue %dx.types.CBufRet.f32 %4897, 3
  %4901 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4902 = extractvalue %dx.types.CBufRet.f32 %4901, 0
  %4903 = extractvalue %dx.types.CBufRet.f32 %4901, 1
  %4904 = extractvalue %dx.types.CBufRet.f32 %4901, 3
  %4905 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4906 = extractvalue %dx.types.CBufRet.f32 %4905, 0
  %4907 = extractvalue %dx.types.CBufRet.f32 %4905, 1
  %4908 = extractvalue %dx.types.CBufRet.f32 %4905, 3
  %4909 = fmul fast float %4894, %576
  %4910 = call float @dx.op.tertiary.f32(i32 46, float %577, float %4898, float %4909)  ; FMad(a,b,c)
  %4911 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4902, float %4910)  ; FMad(a,b,c)
  %4912 = fadd fast float %4911, %4906
  %4913 = fmul fast float %4895, %576
  %4914 = call float @dx.op.tertiary.f32(i32 46, float %577, float %4899, float %4913)  ; FMad(a,b,c)
  %4915 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4903, float %4914)  ; FMad(a,b,c)
  %4916 = fadd fast float %4915, %4907
  %4917 = fmul fast float %4896, %576
  %4918 = call float @dx.op.tertiary.f32(i32 46, float %577, float %4900, float %4917)  ; FMad(a,b,c)
  %4919 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4904, float %4918)  ; FMad(a,b,c)
  %4920 = fadd fast float %4919, %4908
  %4921 = fdiv fast float %4912, %4920
  %4922 = fdiv fast float %4916, %4920
  %4923 = fmul fast float %4921, 5.000000e-01
  %4924 = fmul fast float %4922, 5.000000e-01
  %4925 = fadd fast float %4923, 5.000000e-01
  %4926 = fsub fast float 5.000000e-01, %4924
  %4927 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4928 = extractvalue %dx.types.CBufRet.f32 %4927, 3
  %4929 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4930 = extractvalue %dx.types.CBufRet.f32 %4929, 3
  %4931 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4932 = extractvalue %dx.types.CBufRet.f32 %4931, 3
  %4933 = fsub fast float %576, %4928
  %4934 = fsub fast float %577, %4930
  %4935 = fsub fast float %578, %4932
  %4936 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4937 = extractvalue %dx.types.CBufRet.f32 %4936, 0
  %4938 = extractvalue %dx.types.CBufRet.f32 %4936, 1
  %4939 = extractvalue %dx.types.CBufRet.f32 %4936, 2
  %4940 = fmul fast float %4933, %4933
  %4941 = fmul fast float %4934, %4934
  %4942 = fadd fast float %4941, %4940
  %4943 = fmul fast float %4935, %4935
  %4944 = fadd fast float %4942, %4943
  %4945 = call float @dx.op.unary.f32(i32 24, float %4944)  ; Sqrt(value)
  %4946 = fsub fast float %4945, %4938
  %4947 = call float @dx.op.binary.f32(i32 35, float %4946, float 0.000000e+00)  ; FMax(a,b)
  %4948 = call float @dx.op.unary.f32(i32 23, float %4947)  ; Log(value)
  %4949 = fmul fast float %4948, %4939
  %4950 = fadd fast float %4949, %4937
  %4951 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4952 = extractvalue %dx.types.CBufRet.f32 %4951, 0
  %4953 = extractvalue %dx.types.CBufRet.f32 %4951, 1
  %4954 = fadd fast float %4925, %4952
  %4955 = fadd fast float %4926, %4953
  %4956 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %9, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %4957 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4958 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4956, %dx.types.Handle %4957, float %4954, float %4955, float %4950, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4959 = extractvalue %dx.types.ResRet.f32 %4958, 0
  %4960 = extractvalue %dx.types.ResRet.f32 %4958, 1
  %4961 = extractvalue %dx.types.ResRet.f32 %4958, 2
  %4962 = extractvalue %dx.types.ResRet.f32 %4958, 3
  %4963 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %36, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4964 = extractvalue %dx.types.CBufRet.i32 %4963, 0
  %4965 = and i32 %4964, 1
  %4966 = icmp eq i32 %4965, 0
  br i1 %4966, label %5373, label %4967

; <label>:4967                                    ; preds = %4892
  %4968 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4969 = extractvalue %dx.types.CBufRet.f32 %4968, 3
  %4970 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4971 = extractvalue %dx.types.CBufRet.f32 %4970, 3
  %4972 = fsub fast float 1.000000e+00, %4971
  %4973 = fmul fast float %4972, %4969
  %4974 = fdiv fast float %4933, %4945
  %4975 = fdiv fast float %4934, %4945
  %4976 = fdiv fast float %4935, %4945
  %4977 = call float @dx.op.binary.f32(i32 36, float %4945, float %4973)  ; FMin(a,b)
  %4978 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4977)  ; FMax(a,b)
  %4979 = fmul fast float %4978, %4974
  %4980 = fmul fast float %4978, %4975
  %4981 = fmul fast float %4978, %4976
  %4982 = fadd fast float %4979, %4928
  %4983 = fadd fast float %4980, %4930
  %4984 = fadd fast float %4981, %4932
  %4985 = fmul fast float %4982, %4894
  %4986 = call float @dx.op.tertiary.f32(i32 46, float %4983, float %4898, float %4985)  ; FMad(a,b,c)
  %4987 = call float @dx.op.tertiary.f32(i32 46, float %4984, float %4902, float %4986)  ; FMad(a,b,c)
  %4988 = fadd fast float %4987, %4906
  %4989 = fmul fast float %4982, %4895
  %4990 = call float @dx.op.tertiary.f32(i32 46, float %4983, float %4899, float %4989)  ; FMad(a,b,c)
  %4991 = call float @dx.op.tertiary.f32(i32 46, float %4984, float %4903, float %4990)  ; FMad(a,b,c)
  %4992 = fadd fast float %4991, %4907
  %4993 = fmul fast float %4982, %4896
  %4994 = call float @dx.op.tertiary.f32(i32 46, float %4983, float %4900, float %4993)  ; FMad(a,b,c)
  %4995 = call float @dx.op.tertiary.f32(i32 46, float %4984, float %4904, float %4994)  ; FMad(a,b,c)
  %4996 = fadd fast float %4995, %4908
  %4997 = fdiv fast float %4988, %4996
  %4998 = fdiv fast float %4992, %4996
  %4999 = fmul fast float %4997, 5.000000e-01
  %5000 = fmul fast float %4998, 5.000000e-01
  %5001 = fadd fast float %4999, 5.000000e-01
  %5002 = fsub fast float 5.000000e-01, %5000
  %5003 = fmul fast float %4979, %4979
  %5004 = fmul fast float %4980, %4980
  %5005 = fadd fast float %5004, %5003
  %5006 = fmul fast float %4981, %4981
  %5007 = fadd fast float %5005, %5006
  %5008 = call float @dx.op.unary.f32(i32 24, float %5007)  ; Sqrt(value)
  %5009 = fsub fast float %5008, %4938
  %5010 = call float @dx.op.binary.f32(i32 35, float %5009, float 0.000000e+00)  ; FMax(a,b)
  %5011 = call float @dx.op.unary.f32(i32 23, float %5010)  ; Log(value)
  %5012 = fmul fast float %5011, %4939
  %5013 = fadd fast float %5012, %4937
  %5014 = fadd fast float %5001, %4952
  %5015 = fadd fast float %5002, %4953
  %5016 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4956, %dx.types.Handle %4957, float %5014, float %5015, float %5013, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5017 = extractvalue %dx.types.ResRet.f32 %5016, 0
  %5018 = extractvalue %dx.types.ResRet.f32 %5016, 1
  %5019 = extractvalue %dx.types.ResRet.f32 %5016, 2
  %5020 = extractvalue %dx.types.ResRet.f32 %5016, 3
  %5021 = extractvalue %dx.types.CBufRet.f32 %4970, 2
  %5022 = call float @dx.op.binary.f32(i32 36, float %4945, float %5021)  ; FMin(a,b)
  %5023 = fsub fast float %5022, %4973
  %5024 = fcmp fast ogt float %5023, 0.000000e+00
  br i1 %5024, label %5025, label %5373

; <label>:5025                                    ; preds = %4967
  %5026 = extractvalue %dx.types.CBufRet.i32 %4963, 1
  %5027 = lshr i32 %5026, 16
  %5028 = and i32 %5027, 255
  %5029 = uitofp i32 %5028 to float
  %5030 = lshr i32 %5026, 8
  %5031 = and i32 %5030, 255
  %5032 = uitofp i32 %5031 to float
  %5033 = and i32 %5026, 255
  %5034 = uitofp i32 %5033 to float
  %5035 = fmul fast float %5034, 0x3F70101020000000
  %5036 = fmul fast float %5032, 0x3F70101020000000
  %5037 = fmul fast float %5029, 0x3F70101020000000
  %5038 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5039 = extractvalue %dx.types.CBufRet.f32 %5038, 3
  %5040 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %36, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5041 = extractvalue %dx.types.CBufRet.i32 %5040, 0
  %5042 = lshr i32 %5041, 16
  %5043 = and i32 %5042, 255
  %5044 = uitofp i32 %5043 to float
  %5045 = lshr i32 %5041, 8
  %5046 = and i32 %5045, 255
  %5047 = uitofp i32 %5046 to float
  %5048 = and i32 %5041, 255
  %5049 = uitofp i32 %5048 to float
  %5050 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5051 = extractvalue %dx.types.CBufRet.f32 %5050, 1
  %5052 = fmul fast float %5051, 0x3F70101020000000
  %5053 = fmul fast float %5052, %5049
  %5054 = fmul fast float %5052, %5047
  %5055 = fmul fast float %5052, %5044
  %5056 = extractvalue %dx.types.CBufRet.f32 %5050, 2
  %5057 = extractvalue %dx.types.CBufRet.f32 %5050, 3
  %5058 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %5059 = extractvalue %dx.types.CBufRet.f32 %5058, 2
  %5060 = call float @dx.op.binary.f32(i32 36, float %5023, float %5059)  ; FMin(a,b)
  %5061 = extractvalue %dx.types.CBufRet.f32 %5058, 3
  %5062 = call float @dx.op.binary.f32(i32 36, float %5023, float %5061)  ; FMin(a,b)
  %5063 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %5064 = extractvalue %dx.types.CBufRet.f32 %5063, 0
  %5065 = fmul fast float %5064, %5060
  %5066 = fmul fast float %5064, %5062
  %5067 = extractvalue %dx.types.CBufRet.f32 %5063, 1
  %5068 = fadd fast float %5065, %5067
  %5069 = fadd fast float %5066, %5067
  %5070 = fmul fast float %5068, %5068
  %5071 = fmul fast float %5070, %5068
  %5072 = fmul fast float %5069, %5069
  %5073 = fmul fast float %5072, %5069
  %5074 = fcmp fast une float %5056, 0.000000e+00
  %5075 = extractvalue %dx.types.CBufRet.f32 %5063, 2
  br i1 %5074, label %5076, label %5204

; <label>:5076                                    ; preds = %5025
  %5077 = fmul fast float %5056, %4975
  %5078 = fdiv fast float 1.000000e+00, %5077
  %5079 = fcmp fast ogt float %5075, 0.000000e+00
  br i1 %5079, label %5080, label %5092

; <label>:5080                                    ; preds = %5076
  %5081 = fmul fast float %5060, %4975
  %5082 = fsub fast float %4983, %5057
  %5083 = fadd fast float %5082, %5081
  %5084 = fmul fast float %5056, 0xBFF7154760000000
  %5085 = fmul fast float %5084, %5083
  %5086 = call float @dx.op.unary.f32(i32 21, float %5085)  ; Exp(value)
  %5087 = fmul fast float %5084, %5082
  %5088 = call float @dx.op.unary.f32(i32 21, float %5087)  ; Exp(value)
  %5089 = fsub fast float %5086, %5088
  %5090 = fmul fast float %5075, %5078
  %5091 = fmul fast float %5090, %5089
  br label %5092

; <label>:5092                                    ; preds = %5080, %5076
  %5093 = phi float [ %5091, %5080 ], [ 0.000000e+00, %5076 ]
  %5094 = call float @dx.op.unary.f32(i32 6, float %5077)  ; FAbs(value)
  %5095 = fcmp fast olt float %5094, 0x3F489374C0000000
  %5096 = fsub fast float %4983, %5057
  %5097 = fmul fast float %5056, 0xBFF7154760000000
  %5098 = fmul fast float %5060, %4975
  %5099 = fadd fast float %5096, %5098
  %5100 = fmul fast float %5097, %5099
  %5101 = call float @dx.op.unary.f32(i32 21, float %5100)  ; Exp(value)
  br i1 %5095, label %5102, label %5152

; <label>:5102                                    ; preds = %5092
  %5103 = fsub fast float %5062, %5060
  %5104 = fmul fast float %5103, %5077
  %5105 = fmul fast float %5104, %5104
  %5106 = fmul fast float %5105, 5.000000e-01
  %5107 = fsub fast float 1.000000e+00, %5104
  %5108 = fadd fast float %5106, %5107
  %5109 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %5110 = extractvalue %dx.types.CBufRet.f32 %5109, 0
  %5111 = extractvalue %dx.types.CBufRet.f32 %5109, 1
  %5112 = extractvalue %dx.types.CBufRet.f32 %5109, 2
  %5113 = fmul fast float %5077, %5077
  %5114 = fmul fast float %5111, %5077
  %5115 = fmul fast float %5113, %5112
  %5116 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %5117 = extractvalue %dx.types.CBufRet.f32 %5116, 0
  %5118 = extractvalue %dx.types.CBufRet.f32 %5116, 1
  %5119 = extractvalue %dx.types.CBufRet.f32 %5116, 2
  %5120 = extractvalue %dx.types.CBufRet.f32 %5116, 3
  %5121 = fmul fast float %5073, %5069
  %5122 = call float @dx.op.dot4.f32(i32 56, float %5121, float %5073, float %5072, float %5069, float %5117, float %5118, float %5119, float %5120)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5123 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %5124 = extractvalue %dx.types.CBufRet.f32 %5123, 0
  %5125 = extractvalue %dx.types.CBufRet.f32 %5123, 1
  %5126 = extractvalue %dx.types.CBufRet.f32 %5123, 2
  %5127 = extractvalue %dx.types.CBufRet.f32 %5123, 3
  %5128 = fmul fast float %5073, %5072
  %5129 = fmul fast float %5072, %5072
  %5130 = call float @dx.op.dot4.f32(i32 56, float %5128, float %5129, float %5073, float %5072, float %5124, float %5125, float %5126, float %5127)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5131 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %5132 = extractvalue %dx.types.CBufRet.f32 %5131, 0
  %5133 = extractvalue %dx.types.CBufRet.f32 %5131, 1
  %5134 = extractvalue %dx.types.CBufRet.f32 %5131, 2
  %5135 = extractvalue %dx.types.CBufRet.f32 %5131, 3
  %5136 = fmul fast float %5073, %5073
  %5137 = call float @dx.op.dot4.f32(i32 56, float %5136, float %5128, float %5121, float %5073, float %5132, float %5133, float %5134, float %5135)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5138 = fmul fast float %5110, %5108
  %5139 = fmul fast float %5114, %5107
  %5140 = call float @dx.op.dot3.f32(i32 55, float %5138, float %5139, float %5115, float %5122, float %5130, float %5137)  ; Dot3(ax,ay,az,bx,by,bz)
  %5141 = fmul fast float %5071, %5068
  %5142 = call float @dx.op.dot4.f32(i32 56, float %5141, float %5071, float %5070, float %5068, float %5117, float %5118, float %5119, float %5120)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5143 = fmul fast float %5071, %5070
  %5144 = fmul fast float %5070, %5070
  %5145 = call float @dx.op.dot4.f32(i32 56, float %5143, float %5144, float %5071, float %5070, float %5124, float %5125, float %5126, float %5127)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5146 = fmul fast float %5071, %5071
  %5147 = call float @dx.op.dot4.f32(i32 56, float %5146, float %5143, float %5141, float %5071, float %5132, float %5133, float %5134, float %5135)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5148 = call float @dx.op.dot3.f32(i32 55, float %5110, float %5114, float %5115, float %5142, float %5145, float %5147)  ; Dot3(ax,ay,az,bx,by,bz)
  %5149 = fsub fast float %5140, %5148
  %5150 = fmul fast float %5101, %5149
  %5151 = fsub fast float -0.000000e+00, %5150
  br label %5183

; <label>:5152                                    ; preds = %5092
  %5153 = fmul fast float %5078, %5078
  %5154 = fmul fast float %5153, %5078
  %5155 = fmul fast float %5154, %5078
  %5156 = fmul fast float %5062, %4975
  %5157 = fadd fast float %5096, %5156
  %5158 = fmul fast float %5097, %5157
  %5159 = call float @dx.op.unary.f32(i32 21, float %5158)  ; Exp(value)
  %5160 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5161 = extractvalue %dx.types.CBufRet.f32 %5160, 0
  %5162 = extractvalue %dx.types.CBufRet.f32 %5160, 1
  %5163 = extractvalue %dx.types.CBufRet.f32 %5160, 2
  %5164 = extractvalue %dx.types.CBufRet.f32 %5160, 3
  %5165 = call float @dx.op.dot4.f32(i32 56, float %5073, float %5072, float %5069, float 1.000000e+00, float %5161, float %5162, float %5163, float %5164)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5166 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5167 = extractvalue %dx.types.CBufRet.f32 %5166, 0
  %5168 = extractvalue %dx.types.CBufRet.f32 %5166, 1
  %5169 = extractvalue %dx.types.CBufRet.f32 %5166, 2
  %5170 = call float @dx.op.dot3.f32(i32 55, float %5072, float %5069, float 1.000000e+00, float %5167, float %5168, float %5169)  ; Dot3(ax,ay,az,bx,by,bz)
  %5171 = extractvalue %dx.types.CBufRet.f32 %5058, 0
  %5172 = extractvalue %dx.types.CBufRet.f32 %5058, 1
  %5173 = call float @dx.op.dot2.f32(i32 54, float %5069, float 1.000000e+00, float %5171, float %5172)  ; Dot2(ax,ay,bx,by)
  %5174 = extractvalue %dx.types.CBufRet.f32 %5166, 3
  %5175 = call float @dx.op.dot4.f32(i32 56, float %5078, float %5153, float %5154, float %5155, float %5165, float %5170, float %5173, float %5174)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5176 = fmul fast float %5175, %5159
  %5177 = call float @dx.op.dot4.f32(i32 56, float %5071, float %5070, float %5068, float 1.000000e+00, float %5161, float %5162, float %5163, float %5164)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5178 = call float @dx.op.dot3.f32(i32 55, float %5070, float %5068, float 1.000000e+00, float %5167, float %5168, float %5169)  ; Dot3(ax,ay,az,bx,by,bz)
  %5179 = call float @dx.op.dot2.f32(i32 54, float %5068, float 1.000000e+00, float %5171, float %5172)  ; Dot2(ax,ay,bx,by)
  %5180 = call float @dx.op.dot4.f32(i32 56, float %5078, float %5153, float %5154, float %5155, float %5177, float %5178, float %5179, float %5174)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5181 = fmul fast float %5180, %5101
  %5182 = fsub fast float %5176, %5181
  br label %5183

; <label>:5183                                    ; preds = %5152, %5102
  %5184 = phi float [ %5151, %5102 ], [ %5182, %5152 ]
  %5185 = fadd fast float %5184, %5093
  %5186 = extractvalue %dx.types.CBufRet.f32 %5063, 3
  %5187 = fcmp fast ogt float %5186, 0.000000e+00
  br i1 %5187, label %5188, label %5221

; <label>:5188                                    ; preds = %5183
  %5189 = fmul fast float %5023, %4975
  %5190 = fadd fast float %5189, %4983
  %5191 = fsub fast float %5190, %5057
  %5192 = fmul fast float %5056, 0xBFF7154760000000
  %5193 = fmul fast float %5192, %5191
  %5194 = call float @dx.op.unary.f32(i32 21, float %5193)  ; Exp(value)
  %5195 = fmul fast float %5062, %4975
  %5196 = fsub fast float %4983, %5057
  %5197 = fadd fast float %5196, %5195
  %5198 = fmul fast float %5192, %5197
  %5199 = call float @dx.op.unary.f32(i32 21, float %5198)  ; Exp(value)
  %5200 = fsub fast float %5194, %5199
  %5201 = fmul fast float %5186, %5078
  %5202 = fmul fast float %5201, %5200
  %5203 = fadd fast float %5202, %5185
  br label %5221

; <label>:5204                                    ; preds = %5025
  %5205 = fmul fast float %5075, %5060
  %5206 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5207 = extractvalue %dx.types.CBufRet.f32 %5206, 0
  %5208 = extractvalue %dx.types.CBufRet.f32 %5206, 1
  %5209 = extractvalue %dx.types.CBufRet.f32 %5206, 2
  %5210 = extractvalue %dx.types.CBufRet.f32 %5206, 3
  %5211 = call float @dx.op.dot4.f32(i32 56, float %5207, float %5208, float %5209, float %5210, float %5073, float %5072, float %5069, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5212 = fmul fast float %5211, %5069
  %5213 = call float @dx.op.dot4.f32(i32 56, float %5207, float %5208, float %5209, float %5210, float %5071, float %5070, float %5068, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5214 = fmul fast float %5213, %5068
  %5215 = fadd fast float %5205, %5212
  %5216 = fsub fast float %5214, %5215
  %5217 = extractvalue %dx.types.CBufRet.f32 %5063, 3
  %5218 = fsub fast float %5023, %5062
  %5219 = fmul fast float %5217, %5218
  %5220 = fsub fast float %5216, %5219
  br label %5221

; <label>:5221                                    ; preds = %5204, %5188, %5183
  %5222 = phi float [ %5220, %5204 ], [ %5203, %5188 ], [ %5185, %5183 ]
  %5223 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5222)  ; IsFinite(value)
  br i1 %5223, label %5224, label %5227

; <label>:5224                                    ; preds = %5221
  %5225 = fmul fast float %5222, 0x3FF7154760000000
  %5226 = call float @dx.op.unary.f32(i32 21, float %5225)  ; Exp(value)
  br label %5227

; <label>:5227                                    ; preds = %5224, %5221
  %5228 = phi float [ %5226, %5224 ], [ 0.000000e+00, %5221 ]
  %5229 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5230 = extractvalue %dx.types.CBufRet.i32 %5229, 3
  %5231 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5232 = extractvalue %dx.types.CBufRet.i32 %5231, 2
  %5233 = and i32 %5230, 255
  %5234 = and i32 %5233, %5232
  %5235 = icmp eq i32 %5234, 0
  br i1 %5235, label %5342, label %5236

; <label>:5236                                    ; preds = %5227
  %5237 = fsub fast float -0.000000e+00, %4974
  %5238 = fsub fast float -0.000000e+00, %4975
  %5239 = fsub fast float -0.000000e+00, %4976
  %5240 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5241 = extractvalue %dx.types.CBufRet.f32 %5240, 0
  %5242 = extractvalue %dx.types.CBufRet.f32 %5240, 1
  %5243 = extractvalue %dx.types.CBufRet.f32 %5240, 2
  %5244 = call float @dx.op.dot3.f32(i32 55, float %5241, float %5242, float %5243, float %5237, float %5238, float %5239)  ; Dot3(ax,ay,az,bx,by,bz)
  %5245 = fmul fast float %5039, %5039
  %5246 = fadd fast float %5245, 1.000000e+00
  %5247 = fmul fast float %5039, 2.000000e+00
  %5248 = fmul fast float %5247, %5244
  %5249 = fadd fast float %5246, %5248
  %5250 = fsub fast float 1.000000e+00, %5245
  %5251 = fmul fast float %5250, 0x3FB45F3060000000
  %5252 = call float @dx.op.unary.f32(i32 24, float %5249)  ; Sqrt(value)
  %5253 = fmul fast float %5249, %5252
  %5254 = call float @dx.op.binary.f32(i32 35, float %5253, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5255 = fdiv fast float %5251, %5254
  %5256 = fmul fast float %5035, %5255
  %5257 = fmul fast float %5036, %5255
  %5258 = fmul fast float %5037, %5255
  %5259 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5260 = extractvalue %dx.types.CBufRet.f32 %5259, 0
  %5261 = extractvalue %dx.types.CBufRet.f32 %5259, 1
  %5262 = extractvalue %dx.types.CBufRet.f32 %5259, 2
  %5263 = fmul fast float %5256, %5260
  %5264 = fmul fast float %5257, %5261
  %5265 = fmul fast float %5258, %5262
  %5266 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5267 = extractvalue %dx.types.CBufRet.i32 %5266, 3
  %5268 = icmp eq i32 %5267, 0
  br i1 %5268, label %5335, label %5269

; <label>:5269                                    ; preds = %5236
  %5270 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5271 = extractvalue %dx.types.CBufRet.f32 %5270, 3
  %5272 = fadd fast float %5271, %4983
  %5273 = fmul fast float %4982, 0x3F50624DE0000000
  %5274 = fmul fast float %4984, 0x3F50624DE0000000
  %5275 = fmul fast float %5272, 0x3F50624DE0000000
  %5276 = fmul fast float %5273, %5273
  %5277 = fmul fast float %5274, %5274
  %5278 = fadd fast float %5276, %5277
  %5279 = fmul fast float %5275, %5275
  %5280 = fadd fast float %5278, %5279
  %5281 = call float @dx.op.unary.f32(i32 24, float %5280)  ; Sqrt(value)
  %5282 = fdiv fast float %5273, %5281
  %5283 = fdiv fast float %5274, %5281
  %5284 = fdiv fast float %5275, %5281
  %5285 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5286 = extractvalue %dx.types.CBufRet.f32 %5285, 0
  %5287 = extractvalue %dx.types.CBufRet.f32 %5285, 1
  %5288 = extractvalue %dx.types.CBufRet.f32 %5285, 2
  %5289 = call float @dx.op.dot3.f32(i32 55, float %5286, float %5288, float %5287, float %5282, float %5283, float %5284)  ; Dot3(ax,ay,az,bx,by,bz)
  %5290 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5291 = extractvalue %dx.types.CBufRet.f32 %5290, 3
  %5292 = fmul fast float %5291, 0x3F50624DE0000000
  %5293 = fmul fast float %5271, 0x3F50624DE0000000
  %5294 = fmul fast float %5292, %5292
  %5295 = fmul fast float %5293, %5293
  %5296 = fsub fast float %5294, %5295
  %5297 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5296)  ; FMax(a,b)
  %5298 = call float @dx.op.unary.f32(i32 24, float %5297)  ; Sqrt(value)
  %5299 = fmul fast float %5281, %5281
  %5300 = fsub fast float %5299, %5295
  %5301 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5300)  ; FMax(a,b)
  %5302 = call float @dx.op.unary.f32(i32 24, float %5301)  ; Sqrt(value)
  %5303 = fmul fast float %5289, %5289
  %5304 = fadd fast float %5303, -1.000000e+00
  %5305 = fmul fast float %5299, %5304
  %5306 = fadd fast float %5294, %5305
  %5307 = fmul fast float %5289, %5281
  %5308 = call float @dx.op.unary.f32(i32 24, float %5306)  ; Sqrt(value)
  %5309 = fsub fast float %5308, %5307
  %5310 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5309)  ; FMax(a,b)
  %5311 = fsub fast float %5292, %5281
  %5312 = fsub fast float %5310, %5311
  %5313 = fsub fast float %5298, %5311
  %5314 = fadd fast float %5313, %5302
  %5315 = fdiv fast float %5312, %5314
  %5316 = fcmp fast ogt float %5315, 1.000000e+00
  br i1 %5316, label %5335, label %5317

; <label>:5317                                    ; preds = %5269
  %5318 = fdiv fast float %5302, %5298
  %5319 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %11, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %5320 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5319, %dx.types.Handle %4957, float %5315, float %5318, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5321 = extractvalue %dx.types.ResRet.f32 %5320, 0
  %5322 = extractvalue %dx.types.ResRet.f32 %5320, 1
  %5323 = extractvalue %dx.types.ResRet.f32 %5320, 2
  %5324 = extractvalue %dx.types.CBufRet.f32 %5290, 1
  %5325 = fmul fast float %5324, %5321
  %5326 = fmul fast float %5324, %5322
  %5327 = fmul fast float %5324, %5323
  %5328 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5329 = extractvalue %dx.types.CBufRet.f32 %5328, 0
  %5330 = extractvalue %dx.types.CBufRet.f32 %5328, 1
  %5331 = extractvalue %dx.types.CBufRet.f32 %5328, 2
  %5332 = fadd fast float %5325, %5329
  %5333 = fadd fast float %5326, %5330
  %5334 = fadd fast float %5327, %5331
  br label %5335

; <label>:5335                                    ; preds = %5317, %5269, %5236
  %5336 = phi float [ 1.000000e+00, %5236 ], [ %5332, %5317 ], [ 0.000000e+00, %5269 ]
  %5337 = phi float [ 1.000000e+00, %5236 ], [ %5333, %5317 ], [ 0.000000e+00, %5269 ]
  %5338 = phi float [ 1.000000e+00, %5236 ], [ %5334, %5317 ], [ 0.000000e+00, %5269 ]
  %5339 = fmul fast float %5263, %5336
  %5340 = fmul fast float %5264, %5337
  %5341 = fmul fast float %5265, %5338
  br label %5342

; <label>:5342                                    ; preds = %5335, %5227
  %5343 = phi float [ %5339, %5335 ], [ 0.000000e+00, %5227 ]
  %5344 = phi float [ %5340, %5335 ], [ 0.000000e+00, %5227 ]
  %5345 = phi float [ %5341, %5335 ], [ 0.000000e+00, %5227 ]
  %5346 = fadd fast float %5343, %5053
  %5347 = fadd fast float %5344, %5054
  %5348 = fadd fast float %5345, %5055
  %5349 = fsub fast float 1.000000e+00, %5228
  %5350 = fmul fast float %5349, %5020
  %5351 = fmul fast float %5350, %5346
  %5352 = fmul fast float %5350, %5347
  %5353 = fmul fast float %5350, %5348
  %5354 = fmul fast float %5228, %5020
  %5355 = fmul fast float %4971, %4969
  %5356 = fdiv fast float %5023, %5355
  %5357 = call float @dx.op.unary.f32(i32 7, float %5356)  ; Saturate(value)
  %5358 = fsub fast float %5017, %4959
  %5359 = fadd fast float %5358, %5351
  %5360 = fsub fast float %5018, %4960
  %5361 = fadd fast float %5360, %5352
  %5362 = fsub fast float %5019, %4961
  %5363 = fadd fast float %5362, %5353
  %5364 = fsub fast float %5354, %4962
  %5365 = fmul fast float %5357, %5359
  %5366 = fmul fast float %5357, %5361
  %5367 = fmul fast float %5357, %5363
  %5368 = fmul fast float %5357, %5364
  %5369 = fadd fast float %5365, %4959
  %5370 = fadd fast float %5366, %4960
  %5371 = fadd fast float %5367, %4961
  %5372 = fadd fast float %5368, %4962
  br label %5373

; <label>:5373                                    ; preds = %5342, %4967, %4892, %4806
  %5374 = phi float [ 1.000000e+00, %4806 ], [ %4962, %4892 ], [ %5372, %5342 ], [ %5020, %4967 ]
  %5375 = phi float [ 0.000000e+00, %4806 ], [ %4959, %4892 ], [ %5369, %5342 ], [ %5017, %4967 ]
  %5376 = phi float [ 0.000000e+00, %4806 ], [ %4960, %4892 ], [ %5370, %5342 ], [ %5018, %4967 ]
  %5377 = phi float [ 0.000000e+00, %4806 ], [ %4961, %4892 ], [ %5371, %5342 ], [ %5019, %4967 ]
  %5378 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %35, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5379 = extractvalue %dx.types.CBufRet.f32 %5378, 1
  %5380 = extractvalue %dx.types.CBufRet.f32 %5378, 0
  %5381 = fcmp fast ogt float %5379, 0.000000e+00
  br i1 %5381, label %5382, label %5433

; <label>:5382                                    ; preds = %5373
  %5383 = extractvalue %dx.types.CBufRet.f32 %5378, 3
  %5384 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5385 = extractvalue %dx.types.CBufRet.f32 %5384, 3
  %5386 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5387 = extractvalue %dx.types.CBufRet.f32 %5386, 3
  %5388 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5389 = extractvalue %dx.types.CBufRet.f32 %5388, 3
  %5390 = fsub fast float %576, %5385
  %5391 = fsub fast float %577, %5387
  %5392 = fsub fast float %578, %5389
  %5393 = call float @dx.op.dot3.f32(i32 55, float %5390, float %5391, float %5392, float %5390, float %5391, float %5392)  ; Dot3(ax,ay,az,bx,by,bz)
  %5394 = call float @dx.op.unary.f32(i32 25, float %5393)  ; Rsqrt(value)
  %5395 = fmul fast float %5394, %5391
  %5396 = call float @dx.op.unary.f32(i32 6, float %5395)  ; FAbs(value)
  %5397 = fcmp fast olt float %5396, 0x3F1A36E2E0000000
  %5398 = select i1 %5397, float 0x3F1A36E2E0000000, float %5395
  %5399 = fmul fast float %5394, %5393
  %5400 = extractvalue %dx.types.CBufRet.f32 %5378, 2
  %5401 = fsub fast float %5399, %5400
  %5402 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5401)  ; FMax(a,b)
  %5403 = fsub fast float %577, %5383
  %5404 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5403)  ; FMax(a,b)
  %5405 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %35, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5406 = extractvalue %dx.types.CBufRet.f32 %5405, 3
  %5407 = fmul fast float %5402, %5398
  %5408 = fmul fast float %5407, %5406
  %5409 = fsub fast float -0.000000e+00, %5408
  %5410 = call float @dx.op.unary.f32(i32 6, float %5409)  ; FAbs(value)
  %5411 = fcmp fast ogt float %5410, 0x3EE4F8B580000000
  br i1 %5411, label %5412, label %5417

; <label>:5412                                    ; preds = %5382
  %5413 = fmul fast float %5408, 0xBFF7154760000000
  %5414 = call float @dx.op.unary.f32(i32 21, float %5413)  ; Exp(value)
  %5415 = fsub fast float 1.000000e+00, %5414
  %5416 = fdiv fast float %5415, %5398
  br label %5419

; <label>:5417                                    ; preds = %5382
  %5418 = fmul fast float %5406, %5402
  br label %5419

; <label>:5419                                    ; preds = %5417, %5412
  %5420 = phi float [ %5416, %5412 ], [ %5418, %5417 ]
  %5421 = fmul fast float %5380, 0xBFF7154760000000
  %5422 = fmul fast float %5421, %5404
  %5423 = call float @dx.op.unary.f32(i32 21, float %5422)  ; Exp(value)
  %5424 = fmul fast float %5423, %5420
  %5425 = call float @dx.op.binary.f32(i32 36, float %5379, float %5424)  ; FMin(a,b)
  %5426 = extractvalue %dx.types.CBufRet.f32 %5405, 0
  %5427 = extractvalue %dx.types.CBufRet.f32 %5405, 1
  %5428 = extractvalue %dx.types.CBufRet.f32 %5405, 2
  %5429 = fmul fast float %5426, %5425
  %5430 = fmul fast float %5427, %5425
  %5431 = fmul fast float %5428, %5425
  %5432 = fsub fast float 1.000000e+00, %5425
  br label %5433

; <label>:5433                                    ; preds = %5419, %5373
  %5434 = phi float [ %5429, %5419 ], [ 0.000000e+00, %5373 ]
  %5435 = phi float [ %5430, %5419 ], [ 0.000000e+00, %5373 ]
  %5436 = phi float [ %5431, %5419 ], [ 0.000000e+00, %5373 ]
  %5437 = phi float [ %5432, %5419 ], [ 1.000000e+00, %5373 ]
  %5438 = fadd fast float %5434, %5375
  %5439 = fadd fast float %5435, %5376
  %5440 = fadd fast float %5436, %5377
  %5441 = fmul fast float %5437, %5374
  %5442 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %36, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5443 = extractvalue %dx.types.CBufRet.i32 %5442, 3
  %5444 = and i32 %5443, 2
  %5445 = icmp eq i32 %5444, 0
  br i1 %5445, label %5582, label %5446

; <label>:5446                                    ; preds = %5433
  %5447 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5448 = extractvalue %dx.types.CBufRet.f32 %5447, 3
  %5449 = fmul fast float %576, 0x3F50624DE0000000
  %5450 = fmul fast float %578, 0x3F50624DE0000000
  %5451 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5452 = extractvalue %dx.types.CBufRet.f32 %5451, 3
  %5453 = fadd fast float %5452, %577
  %5454 = fmul fast float %5453, 0x3F50624DE0000000
  %5455 = fmul fast float %5449, %5449
  %5456 = fmul fast float %5454, %5454
  %5457 = fmul fast float %5450, %5450
  %5458 = fadd fast float %5457, %5455
  %5459 = fadd fast float %5458, %5456
  %5460 = call float @dx.op.unary.f32(i32 24, float %5459)  ; Sqrt(value)
  %5461 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5462 = extractvalue %dx.types.CBufRet.f32 %5461, 3
  %5463 = fmul fast float %5462, 0x3F50624DE0000000
  %5464 = fcmp ult float %5460, %5463
  %5465 = fcmp fast une float %192, 0.000000e+00
  %5466 = and i1 %5465, %5464
  br i1 %5466, label %5467, label %5570

; <label>:5467                                    ; preds = %5446
  %5468 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5469 = extractvalue %dx.types.CBufRet.f32 %5468, 0
  %5470 = extractvalue %dx.types.CBufRet.f32 %5468, 1
  %5471 = extractvalue %dx.types.CBufRet.f32 %5468, 2
  %5472 = fsub fast float %576, %5469
  %5473 = fsub fast float %577, %5470
  %5474 = fsub fast float %578, %5471
  %5475 = fmul fast float %5472, %5472
  %5476 = fmul fast float %5473, %5473
  %5477 = fadd fast float %5475, %5476
  %5478 = fmul fast float %5474, %5474
  %5479 = fadd fast float %5477, %5478
  %5480 = call float @dx.op.unary.f32(i32 24, float %5479)  ; Sqrt(value)
  %5481 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5482 = extractvalue %dx.types.CBufRet.f32 %5481, 0
  %5483 = extractvalue %dx.types.CBufRet.f32 %5481, 1
  %5484 = extractvalue %dx.types.CBufRet.f32 %5481, 3
  %5485 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5486 = extractvalue %dx.types.CBufRet.f32 %5485, 0
  %5487 = extractvalue %dx.types.CBufRet.f32 %5485, 1
  %5488 = extractvalue %dx.types.CBufRet.f32 %5485, 3
  %5489 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5490 = extractvalue %dx.types.CBufRet.f32 %5489, 0
  %5491 = extractvalue %dx.types.CBufRet.f32 %5489, 1
  %5492 = extractvalue %dx.types.CBufRet.f32 %5489, 3
  %5493 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5494 = extractvalue %dx.types.CBufRet.f32 %5493, 0
  %5495 = extractvalue %dx.types.CBufRet.f32 %5493, 1
  %5496 = extractvalue %dx.types.CBufRet.f32 %5493, 3
  %5497 = fmul fast float %5482, %576
  %5498 = call float @dx.op.tertiary.f32(i32 46, float %577, float %5486, float %5497)  ; FMad(a,b,c)
  %5499 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5490, float %5498)  ; FMad(a,b,c)
  %5500 = fadd fast float %5499, %5494
  %5501 = fmul fast float %5483, %576
  %5502 = call float @dx.op.tertiary.f32(i32 46, float %577, float %5487, float %5501)  ; FMad(a,b,c)
  %5503 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5491, float %5502)  ; FMad(a,b,c)
  %5504 = fadd fast float %5503, %5495
  %5505 = fmul fast float %5484, %576
  %5506 = call float @dx.op.tertiary.f32(i32 46, float %577, float %5488, float %5505)  ; FMad(a,b,c)
  %5507 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5492, float %5506)  ; FMad(a,b,c)
  %5508 = fadd fast float %5507, %5496
  %5509 = fdiv fast float %5500, %5508
  %5510 = fdiv fast float %5504, %5508
  %5511 = fmul fast float %5509, 5.000000e-01
  %5512 = fmul fast float %5510, 5.000000e-01
  %5513 = fadd fast float %5511, 5.000000e-01
  %5514 = fsub fast float 5.000000e-01, %5512
  %5515 = fmul fast float %5480, 0x3F50624DE0000000
  %5516 = extractvalue %dx.types.CBufRet.f32 %5461, 0
  %5517 = fsub fast float %5515, %5516
  %5518 = fcmp fast ugt float %5517, 0.000000e+00
  br i1 %5518, label %5519, label %5570

; <label>:5519                                    ; preds = %5467
  %5520 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5521 = extractvalue %dx.types.CBufRet.f32 %5520, 3
  %5522 = fmul fast float %5521, %5517
  %5523 = call float @dx.op.unary.f32(i32 7, float %5522)  ; Saturate(value)
  %5524 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5525 = extractvalue %dx.types.CBufRet.f32 %5524, 3
  %5526 = fcmp fast olt float %5480, %5525
  br i1 %5526, label %5527, label %5530

; <label>:5527                                    ; preds = %5519
  %5528 = fdiv fast float %5480, %5525
  %5529 = fmul fast float %5528, 2.400000e+01
  br label %5537

; <label>:5530                                    ; preds = %5519
  %5531 = fsub fast float %5480, %5525
  %5532 = fsub fast float %5462, %5452
  %5533 = fsub fast float %5532, %5525
  %5534 = fdiv fast float %5531, %5533
  %5535 = fmul fast float %5534, 8.000000e+00
  %5536 = fadd fast float %5535, 2.400000e+01
  br label %5537

; <label>:5537                                    ; preds = %5530, %5527
  %5538 = phi float [ %5529, %5527 ], [ %5536, %5530 ]
  %5539 = fcmp fast olt float %5538, 5.000000e-01
  br i1 %5539, label %5540, label %5543

; <label>:5540                                    ; preds = %5537
  %5541 = fmul fast float %5538, 2.000000e+00
  %5542 = call float @dx.op.unary.f32(i32 7, float %5541)  ; Saturate(value)
  br label %5543

; <label>:5543                                    ; preds = %5540, %5537
  %5544 = phi float [ 5.000000e-01, %5540 ], [ %5538, %5537 ]
  %5545 = phi float [ %5542, %5540 ], [ 1.000000e+00, %5537 ]
  %5546 = fmul fast float %5544, 3.125000e-02
  %5547 = call float @dx.op.unary.f32(i32 24, float %5546)  ; Sqrt(value)
  %5548 = fmul fast float %5545, %5523
  %5549 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %12, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5550 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5551 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5549, %dx.types.Handle %5550, float %5513, float %5514, float %5547, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5552 = extractvalue %dx.types.ResRet.f32 %5551, 0
  %5553 = extractvalue %dx.types.ResRet.f32 %5551, 1
  %5554 = extractvalue %dx.types.ResRet.f32 %5551, 2
  %5555 = extractvalue %dx.types.ResRet.f32 %5551, 3
  %5556 = fmul fast float %5555, %5548
  %5557 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5558 = extractvalue %dx.types.CBufRet.f32 %5557, 0
  %5559 = extractvalue %dx.types.CBufRet.f32 %5557, 1
  %5560 = extractvalue %dx.types.CBufRet.f32 %5557, 2
  %5561 = fmul fast float %5548, %5448
  %5562 = fmul fast float %5561, %5552
  %5563 = fmul fast float %5562, %5558
  %5564 = fmul fast float %5561, %5553
  %5565 = fmul fast float %5564, %5559
  %5566 = fmul fast float %5561, %5554
  %5567 = fmul fast float %5566, %5560
  %5568 = fsub fast float 1.000000e+00, %5556
  %5569 = call float @dx.op.unary.f32(i32 7, float %5568)  ; Saturate(value)
  br label %5570

; <label>:5570                                    ; preds = %5543, %5467, %5446
  %5571 = phi float [ 0.000000e+00, %5446 ], [ %5563, %5543 ], [ 0.000000e+00, %5467 ]
  %5572 = phi float [ 0.000000e+00, %5446 ], [ %5565, %5543 ], [ 0.000000e+00, %5467 ]
  %5573 = phi float [ 0.000000e+00, %5446 ], [ %5567, %5543 ], [ 0.000000e+00, %5467 ]
  %5574 = phi float [ 1.000000e+00, %5446 ], [ %5569, %5543 ], [ 1.000000e+00, %5467 ]
  %5575 = fmul fast float %5571, %5441
  %5576 = fmul fast float %5572, %5441
  %5577 = fmul fast float %5573, %5441
  %5578 = fadd fast float %5575, %5438
  %5579 = fadd fast float %5576, %5439
  %5580 = fadd fast float %5577, %5440
  %5581 = fmul fast float %5574, %5441
  br label %5582

; <label>:5582                                    ; preds = %5570, %5433
  %5583 = phi float [ %5581, %5570 ], [ %5441, %5433 ]
  %5584 = phi float [ %5578, %5570 ], [ %5438, %5433 ]
  %5585 = phi float [ %5579, %5570 ], [ %5439, %5433 ]
  %5586 = phi float [ %5580, %5570 ], [ %5440, %5433 ]
  %5587 = fcmp fast ogt float %5583, 0x3EE4F8B580000000
  %5588 = fsub fast float %4885, %5584
  %5589 = fdiv fast float %5588, %5583
  %5590 = select i1 %5587, float %5589, float %5584
  %5591 = fcmp fast ogt float %5583, 0x3EE4F8B580000000
  %5592 = fsub fast float %4886, %5585
  %5593 = fdiv fast float %5592, %5583
  %5594 = select i1 %5591, float %5593, float %5585
  %5595 = fcmp fast ogt float %5583, 0x3EE4F8B580000000
  %5596 = fsub fast float %4887, %5586
  %5597 = fdiv fast float %5596, %5583
  %5598 = select i1 %5595, float %5597, float %5586
  %5599 = fmul fast float %5583, %4673
  %5600 = fmul fast float %5599, %5590
  %5601 = fmul fast float %5583, %4674
  %5602 = fmul fast float %5601, %5594
  %5603 = fmul fast float %5583, %4675
  %5604 = fmul fast float %5603, %5598
  %5605 = fadd fast float %5600, %5584
  %5606 = fadd fast float %5602, %5585
  %5607 = fadd fast float %5604, %5586
  br label %5608

; <label>:5608                                    ; preds = %5582, %4796
  %5609 = phi float [ %4803, %4796 ], [ %5605, %5582 ]
  %5610 = phi float [ %4804, %4796 ], [ %5606, %5582 ]
  %5611 = phi float [ %4805, %4796 ], [ %5607, %5582 ]
  %5612 = call float @dx.op.binary.f32(i32 35, float %4214, float %4677)  ; FMax(a,b)
  %5613 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5614 = extractvalue %dx.types.CBufRet.f32 %5613, 3
  %5615 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5616 = extractvalue %dx.types.CBufRet.f32 %5615, 3
  %5617 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5618 = extractvalue %dx.types.CBufRet.f32 %5617, 3
  %5619 = call float @dx.op.unary.f32(i32 7, float %4524)  ; Saturate(value)
  %5620 = fsub fast float %576, %5614
  %5621 = fsub fast float %577, %5616
  %5622 = fsub fast float %578, %5618
  %5623 = fmul fast float %5620, %5620
  %5624 = fmul fast float %5621, %5621
  %5625 = fadd fast float %5624, %5623
  %5626 = fmul fast float %5622, %5622
  %5627 = fadd fast float %5625, %5626
  %5628 = call float @dx.op.unary.f32(i32 24, float %5627)  ; Sqrt(value)
  %5629 = fadd fast float %5628, -1.000000e+01
  %5630 = fmul fast float %5629, 0x3FA99999A0000000
  %5631 = call float @dx.op.unary.f32(i32 7, float %5630)  ; Saturate(value)
  %5632 = fmul fast float %5631, 2.000000e+00
  %5633 = fsub fast float 3.000000e+00, %5632
  %5634 = fsub fast float %4525, %1324
  %5635 = fmul fast float %5631, %5631
  %5636 = fmul fast float %5635, %5634
  %5637 = fmul fast float %5636, %5633
  %5638 = fsub fast float 1.000000e+00, %4525
  %5639 = call float @dx.op.binary.f32(i32 35, float %5619, float %5638)  ; FMax(a,b)
  %5640 = fmul fast float %4526, %4526
  %5641 = fmul fast float %4527, %4527
  %5642 = fmul fast float %4528, %4528
  %5643 = fsub fast float %4526, %5640
  %5644 = fsub fast float %4527, %5641
  %5645 = fsub fast float %4528, %5642
  %5646 = fmul fast float %5639, %5643
  %5647 = fmul fast float %5639, %5644
  %5648 = fmul fast float %5639, %5645
  %5649 = fsub fast float 1.000000e+00, %1325
  %5650 = fmul fast float %5612, %5649
  %5651 = fsub fast float %5640, %4526
  %5652 = fadd fast float %5651, %5646
  %5653 = fsub fast float %5641, %4527
  %5654 = fadd fast float %5653, %5647
  %5655 = fsub fast float %5642, %4528
  %5656 = fadd fast float %5655, %5648
  %5657 = fmul fast float %5652, %5650
  %5658 = fmul fast float %5654, %5650
  %5659 = fmul fast float %5656, %5650
  %5660 = fadd fast float %5657, %4526
  %5661 = fadd fast float %5658, %4527
  %5662 = fadd fast float %5659, %4528
  %5663 = fsub fast float %1324, %4525
  %5664 = fadd fast float %5663, %5637
  %5665 = fmul fast float %5664, %5612
  %5666 = fadd fast float %5665, %4525
  %5667 = fmul fast float %5665, %5619
  %5668 = fsub fast float %5666, %5667
  %5669 = fmul fast float %4706, %1352
  %5670 = fmul fast float %4707, %1352
  %5671 = fmul fast float %4708, %1352
  %5672 = fadd fast float %5669, %879
  %5673 = fadd fast float %5670, %880
  %5674 = fadd fast float %5671, %881
  %5675 = call float @dx.op.dot3.f32(i32 55, float %5672, float %5673, float %5674, float %5672, float %5673, float %5674)  ; Dot3(ax,ay,az,bx,by,bz)
  %5676 = call float @dx.op.unary.f32(i32 25, float %5675)  ; Rsqrt(value)
  %5677 = fmul fast float %5676, %5672
  %5678 = fmul fast float %5676, %5673
  %5679 = fmul fast float %5676, %5674
  %5680 = call float @dx.op.dot3.f32(i32 55, float %5677, float %5678, float %5679, float %253, float %254, float %255)  ; Dot3(ax,ay,az,bx,by,bz)
  %5681 = call float @dx.op.unary.f32(i32 6, float %5680)  ; FAbs(value)
  %5682 = fsub fast float 1.000000e+00, %5681
  %5683 = call float @dx.op.unary.f32(i32 23, float %5682)  ; Log(value)
  %5684 = fmul fast float %5683, %1351
  %5685 = call float @dx.op.unary.f32(i32 21, float %5684)  ; Exp(value)
  %5686 = fmul fast float %5685, %1349
  %5687 = fsub fast float %5686, %1349
  %5688 = fmul fast float %5687, %1350
  %5689 = fadd fast float %5688, %1349
  %5690 = fcmp fast ogt float %1367, 0.000000e+00
  br i1 %5690, label %5691, label %5699

; <label>:5691                                    ; preds = %5608
  %5692 = fmul fast float %1367, 1.250000e-01
  %5693 = fdiv fast float %2254, %5692
  %5694 = call float @dx.op.unary.f32(i32 7, float %5693)  ; Saturate(value)
  %5695 = fmul fast float %5694, 2.000000e+00
  %5696 = fsub fast float 3.000000e+00, %5695
  %5697 = fmul fast float %5694, %5694
  %5698 = fmul fast float %5697, %5696
  br label %5699

; <label>:5699                                    ; preds = %5691, %5608
  %5700 = phi float [ %5698, %5691 ], [ 1.000000e+00, %5608 ]
  %5701 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5702 = extractvalue %dx.types.CBufRet.i32 %5701, 1
  %5703 = add i32 %5702, 6
  %5704 = and i32 %5703, 31
  %5705 = uitofp i32 %5704 to float
  %5706 = fadd fast float %5705, %110
  %5707 = fadd fast float %5705, %111
  %5708 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5709 = extractvalue %dx.types.CBufRet.f32 %5708, 0
  %5710 = udiv i32 %5702, 5
  %5711 = uitofp i32 %5710 to float
  %5712 = call float @dx.op.unary.f32(i32 27, float %5711)  ; Round_ni(value)
  %5713 = fadd fast float %5712, %110
  %5714 = udiv i32 %5702, 25
  %5715 = uitofp i32 %5714 to float
  %5716 = call float @dx.op.unary.f32(i32 27, float %5715)  ; Round_ni(value)
  %5717 = fadd fast float %5716, %111
  %5718 = fmul fast float %5707, 2.000000e+00
  %5719 = fmul fast float %5713, 3.125000e-02
  %5720 = fmul fast float %5717, 3.125000e-02
  %5721 = fadd fast float %1365, 4.000000e+00
  %5722 = fadd fast float %5706, %5718
  %5723 = call float @dx.op.unary.f32(i32 84, float %5719)  ; DerivCoarseY(value)
  %5724 = call float @dx.op.unary.f32(i32 84, float %5720)  ; DerivCoarseY(value)
  %5725 = call float @dx.op.unary.f32(i32 83, float %5719)  ; DerivCoarseX(value)
  %5726 = call float @dx.op.unary.f32(i32 83, float %5720)  ; DerivCoarseX(value)
  %5727 = fmul fast float %1741, %5725
  %5728 = fmul fast float %1741, %5726
  %5729 = fmul fast float %1744, %5723
  %5730 = fmul fast float %1744, %5724
  %5731 = icmp ne i32 %1477, -1
  %5732 = and i32 %4523, 65535
  %5733 = icmp eq i32 %1477, %5732
  %5734 = and i1 %5731, %5733
  br i1 %5734, label %5735, label %5753

; <label>:5735                                    ; preds = %5699
  %5736 = call float @dx.op.dot2.f32(i32 54, float %5727, float %5728, float %5727, float %5728)  ; Dot2(ax,ay,bx,by)
  %5737 = call float @dx.op.dot2.f32(i32 54, float %5729, float %5730, float %5729, float %5730)  ; Dot2(ax,ay,bx,by)
  %5738 = call float @dx.op.unary.f32(i32 24, float %5736)  ; Sqrt(value)
  %5739 = call float @dx.op.unary.f32(i32 24, float %5737)  ; Sqrt(value)
  %5740 = call float @dx.op.binary.f32(i32 35, float %5738, float %5739)  ; FMax(a,b)
  %5741 = call float @dx.op.binary.f32(i32 36, float %5738, float %5739)  ; FMin(a,b)
  %5742 = fdiv fast float %5740, %5741
  %5743 = call float @dx.op.unary.f32(i32 28, float %5742)  ; Round_pi(value)
  %5744 = call float @dx.op.binary.f32(i32 36, float %5743, float 4.000000e+00)  ; FMin(a,b)
  %5745 = fmul fast float %5740, 8.192000e+03
  %5746 = fdiv fast float %5745, %5744
  %5747 = call float @dx.op.unary.f32(i32 23, float %5746)  ; Log(value)
  %5748 = fptoui float %5747 to i32
  %5749 = shl i32 %5748, 20
  %5750 = and i32 %5749, 15728640
  %5751 = and i32 %4523, -15728641
  %5752 = or i32 %5750, %5751
  br label %5753

; <label>:5753                                    ; preds = %5735, %5699
  %5754 = phi i32 [ %5752, %5735 ], [ %4523, %5699 ]
  %5755 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5756 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1590, %dx.types.Handle %5755, float %5719, float %5720, float undef, float undef, i32 0, i32 0, i32 undef, float %5727, float %5728, float undef, float %5729, float %5730, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5757 = extractvalue %dx.types.ResRet.f32 %5756, 0
  %5758 = fadd fast float %5721, %5709
  %5759 = fdiv fast float %5722, %5758
  %5760 = fsub fast float -0.000000e+00, %5759
  %5761 = fcmp fast oge float %5759, %5760
  %5762 = call float @dx.op.unary.f32(i32 6, float %5759)  ; FAbs(value)
  %5763 = call float @dx.op.unary.f32(i32 22, float %5762)  ; Frc(value)
  %5764 = fsub fast float -0.000000e+00, %5763
  %5765 = select i1 %5761, float %5763, float %5764
  %5766 = fmul fast float %5765, %5758
  %5767 = fadd fast float %5766, %5757
  %5768 = fadd fast float %5758, 1.000000e+00
  %5769 = fdiv fast float %5767, %5768
  %5770 = fmul fast float %5689, 2.000000e+00
  %5771 = fmul fast float %5770, %5769
  %5772 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5773 = extractvalue %dx.types.CBufRet.f32 %5772, 0
  %5774 = extractvalue %dx.types.CBufRet.f32 %5772, 1
  %5775 = extractvalue %dx.types.CBufRet.f32 %5772, 2
  %5776 = extractvalue %dx.types.CBufRet.f32 %5772, 3
  %5777 = fcmp oeq float %5773, 0.000000e+00
  br i1 %5777, label %5788, label %5778

; <label>:5778                                    ; preds = %5753
  %5779 = fsub fast float 0x3FCBE76C80000000, %5660
  %5780 = fsub fast float 0x3FCBE76C80000000, %5661
  %5781 = fsub fast float 0x3FCBE76C80000000, %5662
  %5782 = fmul fast float %5773, %5779
  %5783 = fmul fast float %5773, %5780
  %5784 = fmul fast float %5773, %5781
  %5785 = fadd fast float %5782, %5660
  %5786 = fadd fast float %5783, %5661
  %5787 = fadd fast float %5784, %5662
  br label %5788

; <label>:5788                                    ; preds = %5778, %5753
  %5789 = phi float [ %5785, %5778 ], [ %5660, %5753 ]
  %5790 = phi float [ %5786, %5778 ], [ %5661, %5753 ]
  %5791 = phi float [ %5787, %5778 ], [ %5662, %5753 ]
  %5792 = fcmp oeq float %5774, 0.000000e+00
  br i1 %5792, label %5798, label %5793

; <label>:5793                                    ; preds = %5788
  %5794 = fadd fast float %5774, 1.000000e+00
  %5795 = fmul fast float %5789, %5794
  %5796 = fmul fast float %5790, %5794
  %5797 = fmul fast float %5791, %5794
  br label %5798

; <label>:5798                                    ; preds = %5793, %5788
  %5799 = phi float [ %5795, %5793 ], [ %5789, %5788 ]
  %5800 = phi float [ %5796, %5793 ], [ %5790, %5788 ]
  %5801 = phi float [ %5797, %5793 ], [ %5791, %5788 ]
  %5802 = fcmp oeq float %5775, 0.000000e+00
  br i1 %5802, label %5814, label %5803

; <label>:5803                                    ; preds = %5798
  %5804 = fadd fast float %5775, 1.000000e+00
  %5805 = call float @dx.op.unary.f32(i32 23, float %5799)  ; Log(value)
  %5806 = call float @dx.op.unary.f32(i32 23, float %5800)  ; Log(value)
  %5807 = call float @dx.op.unary.f32(i32 23, float %5801)  ; Log(value)
  %5808 = fmul fast float %5805, %5804
  %5809 = fmul fast float %5806, %5804
  %5810 = fmul fast float %5807, %5804
  %5811 = call float @dx.op.unary.f32(i32 21, float %5808)  ; Exp(value)
  %5812 = call float @dx.op.unary.f32(i32 21, float %5809)  ; Exp(value)
  %5813 = call float @dx.op.unary.f32(i32 21, float %5810)  ; Exp(value)
  br label %5814

; <label>:5814                                    ; preds = %5803, %5798
  %5815 = phi float [ %5811, %5803 ], [ %5799, %5798 ]
  %5816 = phi float [ %5812, %5803 ], [ %5800, %5798 ]
  %5817 = phi float [ %5813, %5803 ], [ %5801, %5798 ]
  %5818 = fcmp oeq float %5776, 0.000000e+00
  br i1 %5818, label %5884, label %5819

; <label>:5819                                    ; preds = %5814
  %5820 = call float @dx.op.binary.f32(i32 35, float %5816, float %5817)  ; FMax(a,b)
  %5821 = call float @dx.op.binary.f32(i32 35, float %5815, float %5820)  ; FMax(a,b)
  %5822 = call float @dx.op.binary.f32(i32 36, float %5816, float %5817)  ; FMin(a,b)
  %5823 = call float @dx.op.binary.f32(i32 36, float %5815, float %5822)  ; FMin(a,b)
  %5824 = fsub fast float %5821, %5823
  %5825 = fadd fast float %5824, 0x3EB0C6F7A0000000
  %5826 = fcmp fast une float %5821, 0.000000e+00
  %5827 = fdiv fast float %5825, %5821
  %5828 = select i1 %5826, float %5827, float 0.000000e+00
  %5829 = fcmp fast oeq float %5815, %5821
  br i1 %5829, label %5830, label %5833

; <label>:5830                                    ; preds = %5819
  %5831 = fsub fast float %5816, %5817
  %5832 = fdiv fast float %5831, %5825
  br label %5843

; <label>:5833                                    ; preds = %5819
  %5834 = fcmp fast oeq float %5816, %5821
  br i1 %5834, label %5835, label %5839

; <label>:5835                                    ; preds = %5833
  %5836 = fsub fast float %5817, %5815
  %5837 = fdiv fast float %5836, %5825
  %5838 = fadd fast float %5837, 2.000000e+00
  br label %5843

; <label>:5839                                    ; preds = %5833
  %5840 = fsub fast float %5815, %5816
  %5841 = fdiv fast float %5840, %5825
  %5842 = fadd fast float %5841, 4.000000e+00
  br label %5843

; <label>:5843                                    ; preds = %5839, %5835, %5830
  %5844 = phi float [ %5832, %5830 ], [ %5838, %5835 ], [ %5842, %5839 ]
  %5845 = fmul fast float %5844, 0x3FC5555560000000
  %5846 = call float @dx.op.unary.f32(i32 22, float %5845)  ; Frc(value)
  %5847 = fadd fast float %5776, 1.000000e+00
  %5848 = fmul fast float %5828, %5847
  %5849 = fadd fast float %5846, 0x3FE5555560000000
  %5850 = fadd fast float %5846, 0x3FD5555560000000
  %5851 = call float @dx.op.unary.f32(i32 22, float %5846)  ; Frc(value)
  %5852 = call float @dx.op.unary.f32(i32 22, float %5849)  ; Frc(value)
  %5853 = call float @dx.op.unary.f32(i32 22, float %5850)  ; Frc(value)
  %5854 = fmul fast float %5851, 2.000000e+00
  %5855 = fmul fast float %5852, 2.000000e+00
  %5856 = fmul fast float %5853, 2.000000e+00
  %5857 = fadd fast float %5854, -1.000000e+00
  %5858 = fadd fast float %5855, -1.000000e+00
  %5859 = fadd fast float %5856, -1.000000e+00
  %5860 = call float @dx.op.unary.f32(i32 6, float %5857)  ; FAbs(value)
  %5861 = call float @dx.op.unary.f32(i32 6, float %5858)  ; FAbs(value)
  %5862 = call float @dx.op.unary.f32(i32 6, float %5859)  ; FAbs(value)
  %5863 = fmul fast float %5860, 3.000000e+00
  %5864 = fmul fast float %5861, 3.000000e+00
  %5865 = fmul fast float %5862, 3.000000e+00
  %5866 = fadd fast float %5863, -1.000000e+00
  %5867 = fadd fast float %5864, -1.000000e+00
  %5868 = fadd fast float %5865, -1.000000e+00
  %5869 = call float @dx.op.unary.f32(i32 7, float %5866)  ; Saturate(value)
  %5870 = call float @dx.op.unary.f32(i32 7, float %5867)  ; Saturate(value)
  %5871 = call float @dx.op.unary.f32(i32 7, float %5868)  ; Saturate(value)
  %5872 = fadd fast float %5869, -1.000000e+00
  %5873 = fadd fast float %5870, -1.000000e+00
  %5874 = fadd fast float %5871, -1.000000e+00
  %5875 = fmul fast float %5872, %5848
  %5876 = fmul fast float %5873, %5848
  %5877 = fmul fast float %5874, %5848
  %5878 = fadd fast float %5875, 1.000000e+00
  %5879 = fadd fast float %5876, 1.000000e+00
  %5880 = fadd fast float %5877, 1.000000e+00
  %5881 = fmul fast float %5878, %5821
  %5882 = fmul fast float %5879, %5821
  %5883 = fmul fast float %5880, %5821
  br label %5884

; <label>:5884                                    ; preds = %5843, %5814
  %5885 = phi float [ %5881, %5843 ], [ %5815, %5814 ]
  %5886 = phi float [ %5882, %5843 ], [ %5816, %5814 ]
  %5887 = phi float [ %5883, %5843 ], [ %5817, %5814 ]
  %5888 = fmul fast float %3097, %1332
  %5889 = fcmp fast une float %1371, 0.000000e+00
  br i1 %5889, label %5890, label %5905

; <label>:5890                                    ; preds = %5884
  %5891 = fmul fast float %5668, 0x3FCD70A380000000
  %5892 = fsub fast float 0x3FE8F5C280000000, %5891
  %5893 = fdiv fast float %5885, %5892
  %5894 = fdiv fast float %5886, %5892
  %5895 = fdiv fast float %5887, %5892
  %5896 = fsub fast float %5893, %5885
  %5897 = fsub fast float %5894, %5886
  %5898 = fsub fast float %5895, %5887
  %5899 = fmul fast float %5896, %5771
  %5900 = fmul fast float %5897, %5771
  %5901 = fmul fast float %5898, %5771
  %5902 = fadd fast float %5899, %5885
  %5903 = fadd fast float %5900, %5886
  %5904 = fadd fast float %5901, %5887
  br label %5905

; <label>:5905                                    ; preds = %5890, %5884
  %5906 = phi float [ %5902, %5890 ], [ %5885, %5884 ]
  %5907 = phi float [ %5903, %5890 ], [ %5886, %5884 ]
  %5908 = phi float [ %5904, %5890 ], [ %5887, %5884 ]
  %5909 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %5910 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %5909, i32 0, i32 %4687, i32 %4688, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5911 = extractvalue %dx.types.ResRet.f32 %5910, 0
  %5912 = extractvalue %dx.types.ResRet.f32 %5910, 1
  %5913 = fmul fast float %5911, 2.000000e+00
  %5914 = fmul fast float %5912, 2.000000e+00
  %5915 = fadd fast float %5913, -1.000000e+00
  %5916 = fadd fast float %5914, -1.000000e+00
  %5917 = call float @dx.op.unary.f32(i32 6, float %5915)  ; FAbs(value)
  %5918 = fsub fast float 1.000000e+00, %5917
  %5919 = call float @dx.op.unary.f32(i32 6, float %5916)  ; FAbs(value)
  %5920 = fsub fast float %5918, %5919
  %5921 = fcmp fast olt float %5920, 0.000000e+00
  br i1 %5921, label %5922, label %5930

; <label>:5922                                    ; preds = %5905
  %5923 = fsub fast float 1.000000e+00, %5919
  %5924 = fcmp fast oge float %5915, 0.000000e+00
  %5925 = fsub fast float -0.000000e+00, %5923
  %5926 = select i1 %5924, float %5923, float %5925
  %5927 = fcmp fast oge float %5916, 0.000000e+00
  %5928 = fsub fast float -0.000000e+00, %5918
  %5929 = select i1 %5927, float %5918, float %5928
  br label %5930

; <label>:5930                                    ; preds = %5922, %5905
  %5931 = phi float [ %5926, %5922 ], [ %5915, %5905 ]
  %5932 = phi float [ %5929, %5922 ], [ %5916, %5905 ]
  %5933 = call float @dx.op.dot3.f32(i32 55, float %5931, float %5932, float %5920, float %5931, float %5932, float %5920)  ; Dot3(ax,ay,az,bx,by,bz)
  %5934 = call float @dx.op.unary.f32(i32 25, float %5933)  ; Rsqrt(value)
  %5935 = fmul fast float %5934, %5931
  %5936 = fmul fast float %5934, %5932
  %5937 = fmul fast float %5934, %5920
  %5938 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5939 = extractvalue %dx.types.CBufRet.f32 %5938, 0
  %5940 = extractvalue %dx.types.CBufRet.f32 %5938, 1
  %5941 = extractvalue %dx.types.CBufRet.f32 %5938, 2
  %5942 = fmul fast float %4740, %5935
  %5943 = call float @dx.op.tertiary.f32(i32 46, float %5936, float %4742, float %5942)  ; FMad(a,b,c)
  %5944 = call float @dx.op.tertiary.f32(i32 46, float %5937, float %5939, float %5943)  ; FMad(a,b,c)
  %5945 = fmul fast float %4743, %5935
  %5946 = call float @dx.op.tertiary.f32(i32 46, float %5936, float %4744, float %5945)  ; FMad(a,b,c)
  %5947 = call float @dx.op.tertiary.f32(i32 46, float %5937, float %5940, float %5946)  ; FMad(a,b,c)
  %5948 = fmul fast float %4745, %5935
  %5949 = call float @dx.op.tertiary.f32(i32 46, float %5936, float %4746, float %5948)  ; FMad(a,b,c)
  %5950 = call float @dx.op.tertiary.f32(i32 46, float %5937, float %5941, float %5949)  ; FMad(a,b,c)
  %5951 = fadd fast float %1355, -1.000000e+00
  %5952 = call float @dx.op.unary.f32(i32 7, float %1355)  ; Saturate(value)
  %5953 = fmul fast float %5951, 0x3FC24924A0000000
  %5954 = fadd fast float %5953, -1.000000e+00
  %5955 = fmul fast float %5952, %5954
  %5956 = fadd fast float %5955, 1.000000e+00
  %5957 = fmul fast float %4790, 0x3FA47AE140000000
  %5958 = call float @dx.op.dot3.f32(i32 55, float %253, float %254, float %255, float %5944, float %5947, float %5950)  ; Dot3(ax,ay,az,bx,by,bz)
  %5959 = fmul fast float %5958, 2.000000e+00
  %5960 = fmul fast float %5959, %5944
  %5961 = fmul fast float %5959, %5947
  %5962 = fmul fast float %5959, %5950
  %5963 = fsub fast float %253, %5960
  %5964 = fsub fast float %254, %5961
  %5965 = fsub fast float %255, %5962
  %5966 = call float @dx.op.dot3.f32(i32 55, float %5963, float %5964, float %5965, float %879, float %880, float %881)  ; Dot3(ax,ay,az,bx,by,bz)
  %5967 = fmul fast float %5966, %1369
  %5968 = fadd fast float %5967, 1.000000e+00
  %5969 = call float @dx.op.unary.f32(i32 7, float %5968)  ; Saturate(value)
  %5970 = fmul fast float %5969, %5969
  %5971 = fmul fast float %5970, %5700
  %5972 = fmul fast float %907, 3.906250e-03
  %5973 = fadd fast float %5972, -1.953125e-03
  %5974 = fmul fast float %908, 3.906250e-03
  %5975 = fadd fast float %5974, -1.953125e-03
  %5976 = fmul fast float %913, 3.906250e-03
  %5977 = fadd fast float %5976, -1.953125e-03
  %5978 = fadd fast float %5973, %5944
  %5979 = fadd fast float %5975, %5947
  %5980 = fadd fast float %5977, %5950
  %5981 = call float @dx.op.dot3.f32(i32 55, float %5978, float %5979, float %5980, float %5978, float %5979, float %5980)  ; Dot3(ax,ay,az,bx,by,bz)
  %5982 = call float @dx.op.unary.f32(i32 25, float %5981)  ; Rsqrt(value)
  %5983 = fmul fast float %5982, %5978
  %5984 = fmul fast float %5982, %5979
  %5985 = fmul fast float %5982, %5980
  %5986 = call float @dx.op.binary.f32(i32 35, float %5609, float %5610)  ; FMax(a,b)
  %5987 = call float @dx.op.binary.f32(i32 35, float %5986, float %5611)  ; FMax(a,b)
  %5988 = fcmp fast ogt float %5987, 0.000000e+00
  br i1 %5988, label %5989, label %6019

; <label>:5989                                    ; preds = %5930
  %5990 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %41, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5991 = extractvalue %dx.types.CBufRet.f32 %5990, 0
  %5992 = fmul fast float %5991, %5609
  %5993 = fmul fast float %5991, %5610
  %5994 = fmul fast float %5991, %5611
  %5995 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5996 = extractvalue %dx.types.CBufRet.f32 %5995, 0
  %5997 = extractvalue %dx.types.CBufRet.f32 %5990, 1
  %5998 = fmul fast float %5997, %5996
  %5999 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %39, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %6000 = extractvalue %dx.types.CBufRet.i32 %5999, 1
  %6001 = icmp eq i32 %6000, 0
  br i1 %6001, label %6007, label %6002

; <label>:6002                                    ; preds = %5989
  %6003 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %6004 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6003, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6005 = extractvalue %dx.types.ResRet.i32 %6004, 0
  %6006 = bitcast i32 %6005 to float
  br label %6007

; <label>:6007                                    ; preds = %6002, %5989
  %6008 = phi float [ %6006, %6002 ], [ 1.000000e+00, %5989 ]
  %6009 = fmul fast float %5998, %6008
  %6010 = fmul fast float %5992, %6009
  %6011 = fmul fast float %5993, %6009
  %6012 = fmul fast float %5994, %6009
  %6013 = call float @dx.op.binary.f32(i32 35, float %6010, float %6011)  ; FMax(a,b)
  %6014 = call float @dx.op.binary.f32(i32 35, float %6013, float %6012)  ; FMax(a,b)
  %6015 = fadd fast float %6014, 1.000000e+00
  %6016 = fdiv fast float %6010, %6015
  %6017 = fdiv fast float %6011, %6015
  %6018 = fdiv fast float %6012, %6015
  br label %6026

; <label>:6019                                    ; preds = %5930
  %6020 = fcmp fast une float %1354, 1.000000e+00
  %6021 = fcmp fast une float %5971, 1.000000e+00
  %6022 = or i1 %6020, %6021
  %6023 = select i1 %6022, float %1354, float 0.000000e+00
  %6024 = select i1 %6022, float %5971, float 0.000000e+00
  %6025 = select i1 %6022, float 1.000000e+00, float 0.000000e+00
  br label %6026

; <label>:6026                                    ; preds = %6019, %6007
  %6027 = phi float [ %6016, %6007 ], [ %6023, %6019 ]
  %6028 = phi float [ %6017, %6007 ], [ 0.000000e+00, %6019 ]
  %6029 = phi float [ %6018, %6007 ], [ %6024, %6019 ]
  %6030 = phi float [ 0x3FD5C28F60000000, %6007 ], [ %6025, %6019 ]
  %6031 = fcmp fast ogt float %4524, 0.000000e+00
  %6032 = fcmp fast ole float %5771, 0x3FA1111120000000
  %6033 = or i1 %6031, %6032
  br i1 %6033, label %6034, label %6037

; <label>:6034                                    ; preds = %6026
  %6035 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5957)  ; FMin(a,b)
  %6036 = call float @dx.op.binary.f32(i32 35, float %6035, float %4524)  ; FMax(a,b)
  br label %6053

; <label>:6037                                    ; preds = %6026
  %6038 = fadd fast float %907, -5.000000e-01
  %6039 = fmul fast float %6038, 0x3FC1111120000000
  %6040 = fadd fast float %5771, %6039
  %6041 = call float @dx.op.unary.f32(i32 7, float %6040)  ; Saturate(value)
  %6042 = fmul fast float %6041, 0x402EFAE140000000
  %6043 = fadd fast float %6042, 5.000000e-01
  %6044 = call float @dx.op.unary.f32(i32 27, float %6043)  ; Round_ni(value)
  %6045 = fmul fast float %6044, 0x3FB0101020000000
  %6046 = fmul fast float %4790, 5.000000e-01
  %6047 = call float @dx.op.unary.f32(i32 7, float %6046)  ; Saturate(value)
  %6048 = fmul fast float %6047, 0x402EFAE140000000
  %6049 = fadd fast float %6048, 5.000000e-01
  %6050 = call float @dx.op.unary.f32(i32 27, float %6049)  ; Round_ni(value)
  %6051 = fmul fast float %6050, 0x3F70101020000000
  %6052 = fadd fast float %6051, %6045
  br label %6053

; <label>:6053                                    ; preds = %6037, %6034
  %6054 = phi float [ %6036, %6034 ], [ %6052, %6037 ]
  %6055 = phi float [ 0x3FE5555600000000, %6034 ], [ 0.000000e+00, %6037 ]
  %6056 = fmul fast float %4740, %5983
  %6057 = call float @dx.op.tertiary.f32(i32 46, float %5984, float %4743, float %6056)  ; FMad(a,b,c)
  %6058 = call float @dx.op.tertiary.f32(i32 46, float %5985, float %4745, float %6057)  ; FMad(a,b,c)
  %6059 = fmul fast float %4742, %5983
  %6060 = call float @dx.op.tertiary.f32(i32 46, float %5984, float %4744, float %6059)  ; FMad(a,b,c)
  %6061 = call float @dx.op.tertiary.f32(i32 46, float %5985, float %4746, float %6060)  ; FMad(a,b,c)
  %6062 = fmul fast float %5939, %5983
  %6063 = call float @dx.op.tertiary.f32(i32 46, float %5984, float %5940, float %6062)  ; FMad(a,b,c)
  %6064 = call float @dx.op.tertiary.f32(i32 46, float %5985, float %5941, float %6063)  ; FMad(a,b,c)
  %6065 = call float @dx.op.unary.f32(i32 6, float %6058)  ; FAbs(value)
  %6066 = call float @dx.op.unary.f32(i32 6, float %6061)  ; FAbs(value)
  %6067 = fadd fast float %6066, %6065
  %6068 = call float @dx.op.unary.f32(i32 6, float %6064)  ; FAbs(value)
  %6069 = fadd fast float %6067, %6068
  %6070 = fdiv fast float 1.000000e+00, %6069
  %6071 = fmul fast float %6070, %6058
  %6072 = fmul fast float %6070, %6061
  %6073 = fcmp fast ugt float %6064, 0.000000e+00
  br i1 %6073, label %6085, label %6074

; <label>:6074                                    ; preds = %6053
  %6075 = call float @dx.op.unary.f32(i32 6, float %6072)  ; FAbs(value)
  %6076 = call float @dx.op.unary.f32(i32 6, float %6071)  ; FAbs(value)
  %6077 = fsub fast float 1.000000e+00, %6075
  %6078 = fsub fast float 1.000000e+00, %6076
  %6079 = fcmp fast oge float %6071, 0.000000e+00
  %6080 = fsub fast float -0.000000e+00, %6077
  %6081 = select i1 %6079, float %6077, float %6080
  %6082 = fcmp fast oge float %6072, 0.000000e+00
  %6083 = fsub fast float -0.000000e+00, %6078
  %6084 = select i1 %6082, float %6078, float %6083
  br label %6085

; <label>:6085                                    ; preds = %6074, %6053
  %6086 = phi float [ %6081, %6074 ], [ %6071, %6053 ]
  %6087 = phi float [ %6084, %6074 ], [ %6072, %6053 ]
  %6088 = fmul fast float %6086, 5.000000e-01
  %6089 = fmul fast float %6087, 5.000000e-01
  %6090 = fadd fast float %6088, 5.000000e-01
  %6091 = fadd fast float %6089, 5.000000e-01
  %6092 = select i1 %915, float 0x3FD5555560000000, float 0.000000e+00
  %6093 = fcmp fast ogt float %5888, 0.000000e+00
  br i1 %6093, label %6094, label %6104

; <label>:6094                                    ; preds = %6085
  %6095 = call float @dx.op.binary.f32(i32 36, float 3.000000e+00, float %1333)  ; FMin(a,b)
  %6096 = fmul fast float %5888, 0x3F35D867C0000000
  %6097 = fmul fast float %6096, %6095
  %6098 = call float @dx.op.unary.f32(i32 7, float %6097)  ; Saturate(value)
  %6099 = fadd fast float %1333, -1.000000e+00
  %6100 = fmul fast float %6099, 5.000000e-01
  %6101 = call float @dx.op.unary.f32(i32 7, float %6100)  ; Saturate(value)
  %6102 = fmul float %6098, 0x3FDFDFE320000000
  %6103 = fmul float %6101, 0x3FDFDFE320000000
  br label %6104

; <label>:6104                                    ; preds = %6094, %6085
  %6105 = phi float [ %6102, %6094 ], [ 0.000000e+00, %6085 ]
  %6106 = phi float [ %6103, %6094 ], [ 0.000000e+00, %6085 ]
  %6107 = select i1 %6093, float 0x3FE0100E60000000, float 0.000000e+00
  %6108 = fadd fast float %6105, %6107
  %6109 = fadd fast float %6055, %6092
  %6110 = fmul fast float %5956, 7.000000e+00
  %6111 = call float @dx.op.unary.f32(i32 26, float %6110)  ; Round_ne(value)
  %6112 = call float @dx.op.unary.f32(i32 7, float %1354)  ; Saturate(value)
  %6113 = fmul fast float %6112, 0x3FEF5C2900000000
  %6114 = fadd fast float %6111, 0x3F847AE140000000
  %6115 = fadd fast float %6114, %6113
  %6116 = fmul fast float %6115, 1.250000e-01
  %6117 = and i32 %5754, 15728640
  %6118 = icmp eq i32 %6117, 15728640
  br i1 %6118, label %6136, label %6119

; <label>:6119                                    ; preds = %6104
  %6120 = call float @dx.op.unary.f32(i32 6, float %893)  ; FAbs(value)
  %6121 = fmul fast float %6120, 0x3F7B4E81C0000000
  %6122 = fadd fast float %6121, 1.000000e+00
  %6123 = call float @dx.op.unary.f32(i32 23, float %6122)  ; Log(value)
  %6124 = call float @dx.op.unary.f32(i32 7, float %6123)  ; Saturate(value)
  %6125 = fmul fast float %6124, 1.500000e+01
  %6126 = fptoui float %6125 to i32
  %6127 = shl i32 %6126, 16
  %6128 = and i32 %6127, 983040
  %6129 = or i32 %6128, %6117
  %6130 = lshr exact i32 %6129, 16
  %6131 = and i32 %6130, 255
  %6132 = shl i32 %5754, 2
  %6133 = and i32 %6132, 262140
  %6134 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1, %dx.types.ResourceProperties { i32 4107, i32 0 })  ; AnnotateHandle(res,props)  resource: RWByteAddressBuffer
  %6135 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %6134, i32 6, i32 %6133, i32 undef, i32 undef, i32 %6131)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %6136

; <label>:6136                                    ; preds = %6119, %6104
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %6027, float %6028, float %6029, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %6027
  %toon_g = fmul fast float %toon_ratio, %6028
  %toon_b = fmul fast float %toon_ratio, %6029
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float %6030)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 0, float %5906)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 1, float %5907)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 2, float %5908)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 3, float %6054)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 0, float %6090)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 1, float %6091)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 2, float %5668)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 3, float %6109)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 0, float %637)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 1, float %638)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 2, float %3821)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 3, float %6116)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 2, float %6108)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 3, float %6106)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %6137

; <label>:6137                                    ; preds = %6136, %934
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

; Function Attrs: nounwind readonly
declare %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32, %dx.types.Handle, i32) #2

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
!dx.viewIdState = !{!46}
!dx.entryPoints = !{!47}

!0 = !{!"dxcoob 1.8.2403.34 (c9660a8c0)"}
!1 = !{i32 1, i32 6}
!2 = !{i32 1, i32 8}
!3 = !{!"ps", i32 6, i32 6}
!4 = !{!5, !26, !28, !39}
!5 = !{!6, !8, !9, !11, !12, !13, !14, !15, !16, !17, !18, !19, !21, !22, !24, !25}
!6 = !{i32 0, %"class.Texture2DArray<vector<float, 2> >"* undef, !"", i32 0, i32 0, i32 1, i32 7, i32 0, !7}
!7 = !{i32 0, i32 9}
!8 = !{i32 1, %"class.Texture2D<float>"* undef, !"", i32 0, i32 1, i32 1, i32 2, i32 0, !7}
!9 = !{i32 2, %"class.StructuredBuffer<MemoryBlock>"* undef, !"", i32 0, i32 2, i32 1, i32 12, i32 0, !10}
!10 = !{i32 1, i32 16}
!11 = !{i32 3, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 3, i32 1, i32 11, i32 0, null}
!12 = !{i32 4, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 4, i32 1, i32 2, i32 0, !7}
!13 = !{i32 5, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 5, i32 1, i32 4, i32 0, !7}
!14 = !{i32 6, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 6, i32 1, i32 2, i32 0, !7}
!15 = !{i32 7, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 7, i32 1, i32 2, i32 0, !7}
!16 = !{i32 8, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 8, i32 1, i32 4, i32 0, !7}
!17 = !{i32 9, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 9, i32 1, i32 2, i32 0, !7}
!18 = !{i32 10, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 10, i32 1, i32 11, i32 0, null}
!19 = !{i32 11, %"hostlayout.class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 11, i32 1, i32 12, i32 0, !20}
!20 = !{i32 1, i32 80}
!21 = !{i32 12, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 12, i32 1, i32 12, i32 0, !2}
!22 = !{i32 13, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 13, i32 1, i32 2, i32 0, !23}
!23 = !{i32 0, i32 5}
!24 = !{i32 14, %"class.Texture2D<float>"* undef, !"", i32 0, i32 14, i32 1, i32 2, i32 0, !7}
!25 = !{i32 15, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 15, i32 1, i32 2, i32 0, !23}
!26 = !{!27}
!27 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!28 = !{!29, !30, !31, !32, !33, !34, !35, !36, !37, !38}
!29 = !{i32 0, %hostlayout.SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!30 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!31 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!32 = !{i32 3, %RootConstant* undef, !"", i32 32, i32 0, i32 1, i32 4, null}
!33 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 3, i32 1, i32 96, null}
!34 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 4, i32 1, i32 16, null}
!35 = !{i32 6, %hostlayout.LightInfo* undef, !"", i32 0, i32 5, i32 1, i32 784, null}
!36 = !{i32 7, %hostlayout.VolumetricParams* undef, !"", i32 0, i32 6, i32 1, i32 720, null}
!37 = !{i32 8, %FogParam* undef, !"", i32 0, i32 7, i32 1, i32 208, null}
!38 = !{i32 9, %hostlayout.MesheltShadowControl* undef, !"", i32 0, i32 8, i32 1, i32 144, null}
!39 = !{!40, !41, !42, !43, !44, !45}
!40 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!41 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!42 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!43 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!44 = !{i32 4, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!45 = !{i32 5, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!46 = !{[6 x i32] [i32 4, i32 20, i32 1048575, i32 1048575, i32 0, i32 0]}
!47 = !{void ()* @PS_VisibleGBuffer, !"PS_VisibleGBuffer", !48, !4, !65}
!48 = !{!49, !54, null}
!49 = !{!50, !53}
!50 = !{i32 0, !"SV_Position", i8 9, i8 3, !51, i8 4, i32 1, i8 4, i32 0, i8 0, !52}
!51 = !{i32 0}
!52 = !{i32 3, i32 3}
!53 = !{i32 1, !"SV_SampleIndex", i8 5, i8 12, !51, i8 1, i32 1, i8 1, i32 -1, i8 -1, null}
!54 = !{!55, !57, !59, !61, !63}
!55 = !{i32 0, !"SV_Target", i8 9, i8 16, !51, i8 0, i32 1, i8 4, i32 0, i8 0, !56}
!56 = !{i32 3, i32 15}
!57 = !{i32 1, !"SV_Target", i8 9, i8 16, !58, i8 0, i32 1, i8 4, i32 1, i8 0, !56}
!58 = !{i32 1}
!59 = !{i32 2, !"SV_Target", i8 9, i8 16, !60, i8 0, i32 1, i8 4, i32 2, i8 0, !56}
!60 = !{i32 2}
!61 = !{i32 3, !"SV_Target", i8 9, i8 16, !62, i8 0, i32 1, i8 4, i32 3, i8 0, !56}
!62 = !{i32 3}
!63 = !{i32 4, !"SV_Target", i8 9, i8 16, !64, i8 0, i32 1, i8 4, i32 4, i8 0, !56}
!64 = !{i32 4}
!65 = !{i32 0, i64 1075315000, i32 5, !51}
!66 = !{!67, !69, !71, !72}
!67 = distinct !{!67, !68, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!68 = distinct !{!68, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!69 = distinct !{!69, !70, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!70 = distinct !{!70, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!71 = distinct !{!71, !70, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!72 = distinct !{!72, !70, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!73 = !{!74, !74, i64 0}
!74 = !{!"int", !75, i64 0}
!75 = !{!"omnipotent char", !76, i64 0}
!76 = !{!"Simple C/C++ TBAA"}
!77 = distinct !{!77, !"dx.controlflow.hints", i32 1}
!78 = distinct !{!78, !"dx.controlflow.hints", i32 1}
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
