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
; SV_Target                4   xyzw        4   TARGET   float     zw
;
; shader hash: dd64cf8961460c17def8b6effabd8c26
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
; cbuffer MesheltShadowControl
; {
;
;   struct MesheltShadowControl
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
;   output 18 depends on inputs: { 0, 1 }
;   output 19 depends on inputs: { 0, 1 }
;
target datalayout = "e-m:e-p:32:32-i1:32-i8:8-i16:16-i32:32-i64:64-f16:16-f32:32-f64:64-n8:16:32:64"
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
%class.matrix.float.4.4 = type { [4 x <4 x float>] }
%EnvironmentInfo = type { i32, i32, i32, i32, float, float, float, float, i32, i32, i32, i32, float, float, i32, i32, i32, i32, i32, i32, i32, i32, float, float, [32 x <4 x float>], [256 x <4 x i32>], [32 x <4 x i32>] }
%RangeCompressInfo = type { float, float, float, float, float, float, float, float }
%RootConstant = type { i32 }
%Tonemap = type { float, float, float, float, float, i32, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, i32, <2 x i32> }
%CheckerBoardInfo = type { <2 x float>, float, float }
%LightInfo = type { i32, i32, i32, i32, <2 x float>, <2 x float>, float, i32, i32, i32, i32, i32, float, i32, <2 x float>, <2 x float>, <3 x float>, i32, <3 x float>, float, <3 x float>, float, %class.matrix.float.4.4, i32, float, float, float, i32, i32, i32, float, float, i32, float, float, %class.matrix.float.4.4, %class.matrix.float.4.4, i32, i32, float, float, <4 x float>, <2 x i32>, <2 x i32>, <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, float, i32, <4 x float>, float, float, float, float, <3 x float>, i32, <3 x float>, float, float, float, float, i32, i32, i32, i32, i32, float, float, float, i32, <3 x float>, i32, <3 x float>, float, [8 x <4 x float>], i32, <3 x i32> }
%VolumetricParams = type { <3 x float>, i32, float, float, float, float, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, float, [4 x <4 x float>], <3 x i32>, float, <3 x float>, float, <4 x float>, <4 x float>, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, i32, <3 x float>, float, <2 x i32>, float, i32, %class.matrix.float.4.4, [4 x <4 x float>], <4 x float>, <4 x float>, <3 x i32>, i32, <3 x float>, float, <2 x float>, <2 x float>, i32, i32, float, float, i32, float, float, float, <2 x float>, float, float, <4 x float>, <4 x float>, <3 x float>, float, <2 x float>, <2 x float>, <2 x float>, <2 x float>, [3 x <4 x float>], <3 x float>, float }
%FogParam = type { <3 x float>, float, float, float, float, float, <3 x float>, float, float, float, float, float, <3 x float>, float, float, float, float, float, <3 x float>, float, <3 x float>, float, float, float, float, float, <3 x float>, float, <3 x float>, float, <3 x float>, float, <2 x float>, float, float }
%MesheltShadowControl = type { i32, i32, float, i32, %class.matrix.float.4.4, <2 x float>, <2 x float>, i32, i32, i32, i32, <3 x float>, float, float, i32, i32, i32 }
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
  call void @llvm.lifetime.start(i64 16, i8* %652) #0, !noalias !69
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
  %664 = load i32, i32* %663, align 4, !tbaa !76, !noalias !69
  %665 = and i32 %279, 31
  %666 = shl i32 1, %665
  %667 = and i32 %664, %666
  %668 = icmp ne i32 %667, 0
  %669 = fsub fast float -0.000000e+00, %554
  %670 = select i1 %668, float %669, float %554
  %671 = lshr i32 %287, 5
  %672 = getelementptr [4 x i32], [4 x i32]* %48, i32 0, i32 %671
  %673 = load i32, i32* %672, align 4, !tbaa !76, !noalias !69
  %674 = and i32 %286, 31
  %675 = shl i32 1, %674
  %676 = and i32 %673, %675
  %677 = icmp ne i32 %676, 0
  %678 = fsub fast float -0.000000e+00, %559
  %679 = select i1 %677, float %678, float %559
  %680 = fadd fast float %679, %670
  %681 = lshr i32 %294, 5
  %682 = getelementptr [4 x i32], [4 x i32]* %48, i32 0, i32 %681
  %683 = load i32, i32* %682, align 4, !tbaa !76, !noalias !69
  %684 = and i32 %293, 31
  %685 = shl i32 1, %684
  %686 = and i32 %683, %685
  %687 = icmp ne i32 %686, 0
  %688 = fsub fast float -0.000000e+00, %564
  %689 = select i1 %687, float %688, float %564
  %690 = fadd fast float %680, %689
  %691 = shl nuw nsw i32 %651, 2
  %692 = add i32 %646, %691
  call void @llvm.lifetime.end(i64 16, i8* %652) #0, !noalias !69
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
  %921 = lshr i32 %192, 8
  %922 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 12, i32 4 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=4>
  %923 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %922, i32 %921, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %924 = extractvalue %dx.types.ResRet.i32 %923, 0
  %925 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %924, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %926 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %925, %dx.types.ResourceProperties { i32 13, i32 32768 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %927 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %928 = extractvalue %dx.types.CBufRet.i32 %927, 0
  %929 = extractvalue %dx.types.CBufRet.i32 %927, 1
  %930 = extractvalue %dx.types.CBufRet.i32 %927, 2
  %931 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %932 = extractvalue %dx.types.CBufRet.i32 %931, 0
  %933 = extractvalue %dx.types.CBufRet.i32 %931, 1
  %934 = extractvalue %dx.types.CBufRet.i32 %931, 2
  %935 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %936 = extractvalue %dx.types.CBufRet.i32 %935, 0
  %937 = extractvalue %dx.types.CBufRet.i32 %935, 1
  %938 = extractvalue %dx.types.CBufRet.i32 %935, 2
  %939 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %940 = extractvalue %dx.types.CBufRet.i32 %939, 0
  %941 = extractvalue %dx.types.CBufRet.i32 %939, 1
  %942 = extractvalue %dx.types.CBufRet.i32 %939, 2
  %943 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %944 = extractvalue %dx.types.CBufRet.i32 %943, 0
  %945 = extractvalue %dx.types.CBufRet.i32 %943, 1
  %946 = extractvalue %dx.types.CBufRet.i32 %943, 2
  %947 = extractvalue %dx.types.CBufRet.i32 %943, 3
  %948 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %949 = extractvalue %dx.types.CBufRet.i32 %948, 0
  %950 = extractvalue %dx.types.CBufRet.i32 %948, 1
  %951 = extractvalue %dx.types.CBufRet.i32 %948, 2
  %952 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %953 = extractvalue %dx.types.CBufRet.i32 %952, 0
  %954 = extractvalue %dx.types.CBufRet.i32 %952, 1
  %955 = extractvalue %dx.types.CBufRet.i32 %952, 2
  %956 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %957 = extractvalue %dx.types.CBufRet.i32 %956, 0
  %958 = extractvalue %dx.types.CBufRet.i32 %956, 1
  %959 = extractvalue %dx.types.CBufRet.i32 %956, 2
  %960 = extractvalue %dx.types.CBufRet.i32 %956, 3
  %961 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %962 = extractvalue %dx.types.CBufRet.i32 %961, 0
  %963 = extractvalue %dx.types.CBufRet.i32 %961, 1
  %964 = extractvalue %dx.types.CBufRet.i32 %961, 2
  %965 = extractvalue %dx.types.CBufRet.i32 %961, 3
  %966 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %967 = extractvalue %dx.types.CBufRet.i32 %966, 0
  %968 = extractvalue %dx.types.CBufRet.i32 %966, 1
  %969 = extractvalue %dx.types.CBufRet.i32 %966, 2
  %970 = extractvalue %dx.types.CBufRet.i32 %966, 3
  %971 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %972 = extractvalue %dx.types.CBufRet.i32 %971, 0
  %973 = extractvalue %dx.types.CBufRet.i32 %971, 1
  %974 = extractvalue %dx.types.CBufRet.i32 %971, 2
  %975 = extractvalue %dx.types.CBufRet.i32 %971, 3
  %976 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %977 = extractvalue %dx.types.CBufRet.i32 %976, 0
  %978 = extractvalue %dx.types.CBufRet.i32 %976, 1
  %979 = extractvalue %dx.types.CBufRet.i32 %976, 2
  %980 = extractvalue %dx.types.CBufRet.i32 %976, 3
  %981 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %982 = extractvalue %dx.types.CBufRet.i32 %981, 0
  %983 = extractvalue %dx.types.CBufRet.i32 %981, 1
  %984 = extractvalue %dx.types.CBufRet.i32 %981, 2
  %985 = extractvalue %dx.types.CBufRet.i32 %981, 3
  %986 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %987 = extractvalue %dx.types.CBufRet.i32 %986, 0
  %988 = extractvalue %dx.types.CBufRet.i32 %986, 1
  %989 = extractvalue %dx.types.CBufRet.i32 %986, 2
  %990 = extractvalue %dx.types.CBufRet.i32 %986, 3
  %991 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %992 = extractvalue %dx.types.CBufRet.i32 %991, 0
  %993 = extractvalue %dx.types.CBufRet.i32 %991, 1
  %994 = extractvalue %dx.types.CBufRet.i32 %991, 2
  %995 = extractvalue %dx.types.CBufRet.i32 %991, 3
  %996 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %997 = extractvalue %dx.types.CBufRet.i32 %996, 0
  %998 = extractvalue %dx.types.CBufRet.i32 %996, 1
  %999 = extractvalue %dx.types.CBufRet.i32 %996, 2
  %1000 = extractvalue %dx.types.CBufRet.i32 %996, 3
  %1001 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %1002 = extractvalue %dx.types.CBufRet.i32 %1001, 0
  %1003 = extractvalue %dx.types.CBufRet.i32 %1001, 1
  %1004 = extractvalue %dx.types.CBufRet.i32 %1001, 2
  %1005 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %1006 = extractvalue %dx.types.CBufRet.i32 %1005, 0
  %1007 = extractvalue %dx.types.CBufRet.i32 %1005, 1
  %1008 = extractvalue %dx.types.CBufRet.i32 %1005, 2
  %1009 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %1010 = extractvalue %dx.types.CBufRet.i32 %1009, 0
  %1011 = extractvalue %dx.types.CBufRet.i32 %1009, 1
  %1012 = extractvalue %dx.types.CBufRet.i32 %1009, 2
  %1013 = extractvalue %dx.types.CBufRet.i32 %1009, 3
  %1014 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %1015 = extractvalue %dx.types.CBufRet.i32 %1014, 0
  %1016 = extractvalue %dx.types.CBufRet.i32 %1014, 1
  %1017 = extractvalue %dx.types.CBufRet.i32 %1014, 2
  %1018 = extractvalue %dx.types.CBufRet.i32 %1014, 3
  %1019 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %1020 = extractvalue %dx.types.CBufRet.i32 %1019, 0
  %1021 = extractvalue %dx.types.CBufRet.i32 %1019, 3
  %1022 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %1023 = extractvalue %dx.types.CBufRet.i32 %1022, 2
  %1024 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %1025 = extractvalue %dx.types.CBufRet.i32 %1024, 1
  %1026 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 25)  ; CBufferLoadLegacy(handle,regIndex)
  %1027 = extractvalue %dx.types.CBufRet.i32 %1026, 0
  %1028 = extractvalue %dx.types.CBufRet.i32 %1026, 1
  %1029 = extractvalue %dx.types.CBufRet.i32 %1026, 2
  %1030 = extractvalue %dx.types.CBufRet.i32 %1026, 3
  %1031 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %1032 = extractvalue %dx.types.CBufRet.i32 %1031, 0
  %1033 = extractvalue %dx.types.CBufRet.i32 %1031, 1
  %1034 = extractvalue %dx.types.CBufRet.i32 %1031, 2
  %1035 = extractvalue %dx.types.CBufRet.i32 %1031, 3
  %1036 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %1037 = extractvalue %dx.types.CBufRet.i32 %1036, 0
  %1038 = extractvalue %dx.types.CBufRet.i32 %1036, 1
  %1039 = extractvalue %dx.types.CBufRet.i32 %1036, 2
  %1040 = extractvalue %dx.types.CBufRet.i32 %1036, 3
  %1041 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %1042 = extractvalue %dx.types.CBufRet.i32 %1041, 0
  %1043 = extractvalue %dx.types.CBufRet.i32 %1041, 1
  %1044 = extractvalue %dx.types.CBufRet.i32 %1041, 2
  %1045 = extractvalue %dx.types.CBufRet.i32 %1041, 3
  %1046 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %1047 = extractvalue %dx.types.CBufRet.i32 %1046, 0
  %1048 = extractvalue %dx.types.CBufRet.i32 %1046, 1
  %1049 = extractvalue %dx.types.CBufRet.i32 %1046, 2
  %1050 = extractvalue %dx.types.CBufRet.i32 %1046, 3
  %1051 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %1052 = extractvalue %dx.types.CBufRet.i32 %1051, 0
  %1053 = extractvalue %dx.types.CBufRet.i32 %1051, 1
  %1054 = extractvalue %dx.types.CBufRet.i32 %1051, 2
  %1055 = extractvalue %dx.types.CBufRet.i32 %1051, 3
  %1056 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %1057 = extractvalue %dx.types.CBufRet.i32 %1056, 0
  %1058 = extractvalue %dx.types.CBufRet.i32 %1056, 1
  %1059 = extractvalue %dx.types.CBufRet.i32 %1056, 2
  %1060 = extractvalue %dx.types.CBufRet.i32 %1056, 3
  %1061 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %1062 = extractvalue %dx.types.CBufRet.i32 %1061, 0
  %1063 = extractvalue %dx.types.CBufRet.i32 %1061, 1
  %1064 = extractvalue %dx.types.CBufRet.i32 %1061, 2
  %1065 = extractvalue %dx.types.CBufRet.i32 %1061, 3
  %1066 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %1067 = extractvalue %dx.types.CBufRet.i32 %1066, 0
  %1068 = extractvalue %dx.types.CBufRet.i32 %1066, 1
  %1069 = extractvalue %dx.types.CBufRet.i32 %1066, 2
  %1070 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %1071 = extractvalue %dx.types.CBufRet.i32 %1070, 2
  %1072 = extractvalue %dx.types.CBufRet.i32 %1070, 3
  %1073 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %1074 = extractvalue %dx.types.CBufRet.i32 %1073, 0
  %1075 = extractvalue %dx.types.CBufRet.i32 %1073, 2
  %1076 = extractvalue %dx.types.CBufRet.i32 %1073, 3
  %1077 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %1078 = extractvalue %dx.types.CBufRet.i32 %1077, 0
  %1079 = extractvalue %dx.types.CBufRet.i32 %1077, 1
  %1080 = extractvalue %dx.types.CBufRet.i32 %1077, 2
  %1081 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %1082 = extractvalue %dx.types.CBufRet.i32 %1081, 0
  %1083 = extractvalue %dx.types.CBufRet.i32 %1081, 2
  %1084 = extractvalue %dx.types.CBufRet.i32 %1081, 3
  %1085 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %1086 = extractvalue %dx.types.CBufRet.i32 %1085, 0
  %1087 = extractvalue %dx.types.CBufRet.i32 %1085, 1
  %1088 = extractvalue %dx.types.CBufRet.i32 %1085, 3
  %1089 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %1090 = extractvalue %dx.types.CBufRet.i32 %1089, 0
  %1091 = extractvalue %dx.types.CBufRet.i32 %1089, 1
  %1092 = extractvalue %dx.types.CBufRet.i32 %1089, 2
  %1093 = extractvalue %dx.types.CBufRet.i32 %1089, 3
  %1094 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %1095 = extractvalue %dx.types.CBufRet.i32 %1094, 0
  %1096 = extractvalue %dx.types.CBufRet.i32 %1094, 1
  %1097 = extractvalue %dx.types.CBufRet.i32 %1094, 2
  %1098 = extractvalue %dx.types.CBufRet.i32 %1094, 3
  %1099 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %1100 = extractvalue %dx.types.CBufRet.i32 %1099, 0
  %1101 = extractvalue %dx.types.CBufRet.i32 %1099, 1
  %1102 = extractvalue %dx.types.CBufRet.i32 %1099, 2
  %1103 = extractvalue %dx.types.CBufRet.i32 %1099, 3
  %1104 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %1105 = extractvalue %dx.types.CBufRet.i32 %1104, 0
  %1106 = extractvalue %dx.types.CBufRet.i32 %1104, 1
  %1107 = extractvalue %dx.types.CBufRet.i32 %1104, 2
  %1108 = extractvalue %dx.types.CBufRet.i32 %1104, 3
  %1109 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %1110 = extractvalue %dx.types.CBufRet.i32 %1109, 0
  %1111 = extractvalue %dx.types.CBufRet.i32 %1109, 1
  %1112 = extractvalue %dx.types.CBufRet.i32 %1109, 2
  %1113 = extractvalue %dx.types.CBufRet.i32 %1109, 3
  %1114 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %1115 = extractvalue %dx.types.CBufRet.i32 %1114, 0
  %1116 = extractvalue %dx.types.CBufRet.i32 %1114, 1
  %1117 = extractvalue %dx.types.CBufRet.i32 %1114, 2
  %1118 = extractvalue %dx.types.CBufRet.i32 %1114, 3
  %1119 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 45)  ; CBufferLoadLegacy(handle,regIndex)
  %1120 = extractvalue %dx.types.CBufRet.i32 %1119, 0
  %1121 = extractvalue %dx.types.CBufRet.i32 %1119, 1
  %1122 = extractvalue %dx.types.CBufRet.i32 %1119, 2
  %1123 = extractvalue %dx.types.CBufRet.i32 %1119, 3
  %1124 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 46)  ; CBufferLoadLegacy(handle,regIndex)
  %1125 = extractvalue %dx.types.CBufRet.i32 %1124, 0
  %1126 = extractvalue %dx.types.CBufRet.i32 %1124, 1
  %1127 = extractvalue %dx.types.CBufRet.i32 %1124, 2
  %1128 = extractvalue %dx.types.CBufRet.i32 %1124, 3
  %1129 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 47)  ; CBufferLoadLegacy(handle,regIndex)
  %1130 = extractvalue %dx.types.CBufRet.i32 %1129, 0
  %1131 = extractvalue %dx.types.CBufRet.i32 %1129, 1
  %1132 = extractvalue %dx.types.CBufRet.i32 %1129, 2
  %1133 = extractvalue %dx.types.CBufRet.i32 %1129, 3
  %1134 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 48)  ; CBufferLoadLegacy(handle,regIndex)
  %1135 = extractvalue %dx.types.CBufRet.i32 %1134, 0
  %1136 = extractvalue %dx.types.CBufRet.i32 %1134, 1
  %1137 = extractvalue %dx.types.CBufRet.i32 %1134, 2
  %1138 = extractvalue %dx.types.CBufRet.i32 %1134, 3
  %1139 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 49)  ; CBufferLoadLegacy(handle,regIndex)
  %1140 = extractvalue %dx.types.CBufRet.i32 %1139, 0
  %1141 = extractvalue %dx.types.CBufRet.i32 %1139, 1
  %1142 = extractvalue %dx.types.CBufRet.i32 %1139, 2
  %1143 = extractvalue %dx.types.CBufRet.i32 %1139, 3
  %1144 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 50)  ; CBufferLoadLegacy(handle,regIndex)
  %1145 = extractvalue %dx.types.CBufRet.i32 %1144, 0
  %1146 = extractvalue %dx.types.CBufRet.i32 %1144, 1
  %1147 = extractvalue %dx.types.CBufRet.i32 %1144, 2
  %1148 = extractvalue %dx.types.CBufRet.i32 %1144, 3
  %1149 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 51)  ; CBufferLoadLegacy(handle,regIndex)
  %1150 = extractvalue %dx.types.CBufRet.i32 %1149, 0
  %1151 = extractvalue %dx.types.CBufRet.i32 %1149, 1
  %1152 = extractvalue %dx.types.CBufRet.i32 %1149, 2
  %1153 = extractvalue %dx.types.CBufRet.i32 %1149, 3
  %1154 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 52)  ; CBufferLoadLegacy(handle,regIndex)
  %1155 = extractvalue %dx.types.CBufRet.i32 %1154, 0
  %1156 = extractvalue %dx.types.CBufRet.i32 %1154, 1
  %1157 = extractvalue %dx.types.CBufRet.i32 %1154, 2
  %1158 = extractvalue %dx.types.CBufRet.i32 %1154, 3
  %1159 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 53)  ; CBufferLoadLegacy(handle,regIndex)
  %1160 = extractvalue %dx.types.CBufRet.i32 %1159, 0
  %1161 = extractvalue %dx.types.CBufRet.i32 %1159, 1
  %1162 = extractvalue %dx.types.CBufRet.i32 %1159, 2
  %1163 = extractvalue %dx.types.CBufRet.i32 %1159, 3
  %1164 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 54)  ; CBufferLoadLegacy(handle,regIndex)
  %1165 = extractvalue %dx.types.CBufRet.i32 %1164, 0
  %1166 = extractvalue %dx.types.CBufRet.i32 %1164, 1
  %1167 = extractvalue %dx.types.CBufRet.i32 %1164, 2
  %1168 = extractvalue %dx.types.CBufRet.i32 %1164, 3
  %1169 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 55)  ; CBufferLoadLegacy(handle,regIndex)
  %1170 = extractvalue %dx.types.CBufRet.i32 %1169, 0
  %1171 = extractvalue %dx.types.CBufRet.i32 %1169, 1
  %1172 = extractvalue %dx.types.CBufRet.i32 %1169, 2
  %1173 = extractvalue %dx.types.CBufRet.i32 %1169, 3
  %1174 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 56)  ; CBufferLoadLegacy(handle,regIndex)
  %1175 = extractvalue %dx.types.CBufRet.i32 %1174, 0
  %1176 = extractvalue %dx.types.CBufRet.i32 %1174, 1
  %1177 = extractvalue %dx.types.CBufRet.i32 %1174, 2
  %1178 = extractvalue %dx.types.CBufRet.i32 %1174, 3
  %1179 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 57)  ; CBufferLoadLegacy(handle,regIndex)
  %1180 = extractvalue %dx.types.CBufRet.i32 %1179, 0
  %1181 = extractvalue %dx.types.CBufRet.i32 %1179, 1
  %1182 = extractvalue %dx.types.CBufRet.i32 %1179, 2
  %1183 = extractvalue %dx.types.CBufRet.i32 %1179, 3
  %1184 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %926, i32 58)  ; CBufferLoadLegacy(handle,regIndex)
  %1185 = extractvalue %dx.types.CBufRet.i32 %1184, 0
  %1186 = bitcast i32 %928 to float
  %1187 = bitcast i32 %929 to float
  %1188 = bitcast i32 %930 to float
  %1189 = bitcast i32 %932 to float
  %1190 = bitcast i32 %933 to float
  %1191 = bitcast i32 %934 to float
  %1192 = bitcast i32 %936 to float
  %1193 = bitcast i32 %937 to float
  %1194 = bitcast i32 %938 to float
  %1195 = bitcast i32 %940 to float
  %1196 = bitcast i32 %941 to float
  %1197 = bitcast i32 %942 to float
  %1198 = bitcast i32 %944 to float
  %1199 = bitcast i32 %945 to float
  %1200 = bitcast i32 %946 to float
  %1201 = bitcast i32 %947 to float
  %1202 = bitcast i32 %949 to float
  %1203 = bitcast i32 %950 to float
  %1204 = bitcast i32 %951 to float
  %1205 = bitcast i32 %953 to float
  %1206 = bitcast i32 %954 to float
  %1207 = bitcast i32 %955 to float
  %1208 = bitcast i32 %957 to float
  %1209 = bitcast i32 %958 to float
  %1210 = bitcast i32 %959 to float
  %1211 = bitcast i32 %960 to float
  %1212 = bitcast i32 %962 to float
  %1213 = bitcast i32 %963 to float
  %1214 = bitcast i32 %964 to float
  %1215 = bitcast i32 %965 to float
  %1216 = bitcast i32 %967 to float
  %1217 = bitcast i32 %968 to float
  %1218 = bitcast i32 %969 to float
  %1219 = bitcast i32 %970 to float
  %1220 = bitcast i32 %972 to float
  %1221 = bitcast i32 %973 to float
  %1222 = bitcast i32 %974 to float
  %1223 = bitcast i32 %975 to float
  %1224 = bitcast i32 %977 to float
  %1225 = bitcast i32 %978 to float
  %1226 = bitcast i32 %979 to float
  %1227 = bitcast i32 %980 to float
  %1228 = bitcast i32 %982 to float
  %1229 = bitcast i32 %983 to float
  %1230 = bitcast i32 %984 to float
  %1231 = bitcast i32 %985 to float
  %1232 = bitcast i32 %987 to float
  %1233 = bitcast i32 %988 to float
  %1234 = bitcast i32 %989 to float
  %1235 = bitcast i32 %990 to float
  %1236 = bitcast i32 %992 to float
  %1237 = bitcast i32 %993 to float
  %1238 = bitcast i32 %994 to float
  %1239 = bitcast i32 %995 to float
  %1240 = bitcast i32 %997 to float
  %1241 = bitcast i32 %998 to float
  %1242 = bitcast i32 %999 to float
  %1243 = bitcast i32 %1000 to float
  %1244 = bitcast i32 %1002 to float
  %1245 = bitcast i32 %1003 to float
  %1246 = bitcast i32 %1004 to float
  %1247 = bitcast i32 %1006 to float
  %1248 = bitcast i32 %1007 to float
  %1249 = bitcast i32 %1008 to float
  %1250 = bitcast i32 %1010 to float
  %1251 = bitcast i32 %1011 to float
  %1252 = bitcast i32 %1012 to float
  %1253 = bitcast i32 %1013 to float
  %1254 = bitcast i32 %1015 to float
  %1255 = bitcast i32 %1016 to float
  %1256 = bitcast i32 %1017 to float
  %1257 = bitcast i32 %1018 to float
  %1258 = bitcast i32 %1020 to float
  %1259 = bitcast i32 %1021 to float
  %1260 = bitcast i32 %1023 to float
  %1261 = bitcast i32 %1025 to float
  %1262 = bitcast i32 %1027 to float
  %1263 = bitcast i32 %1028 to float
  %1264 = bitcast i32 %1029 to float
  %1265 = bitcast i32 %1030 to float
  %1266 = bitcast i32 %1032 to float
  %1267 = bitcast i32 %1033 to float
  %1268 = bitcast i32 %1034 to float
  %1269 = bitcast i32 %1035 to float
  %1270 = bitcast i32 %1037 to float
  %1271 = bitcast i32 %1038 to float
  %1272 = bitcast i32 %1039 to float
  %1273 = bitcast i32 %1040 to float
  %1274 = bitcast i32 %1042 to float
  %1275 = bitcast i32 %1043 to float
  %1276 = bitcast i32 %1044 to float
  %1277 = bitcast i32 %1045 to float
  %1278 = bitcast i32 %1047 to float
  %1279 = bitcast i32 %1048 to float
  %1280 = bitcast i32 %1049 to float
  %1281 = bitcast i32 %1050 to float
  %1282 = bitcast i32 %1052 to float
  %1283 = bitcast i32 %1053 to float
  %1284 = bitcast i32 %1054 to float
  %1285 = bitcast i32 %1055 to float
  %1286 = bitcast i32 %1057 to float
  %1287 = bitcast i32 %1058 to float
  %1288 = bitcast i32 %1059 to float
  %1289 = bitcast i32 %1060 to float
  %1290 = bitcast i32 %1062 to float
  %1291 = bitcast i32 %1063 to float
  %1292 = bitcast i32 %1064 to float
  %1293 = bitcast i32 %1065 to float
  %1294 = bitcast i32 %1067 to float
  %1295 = bitcast i32 %1068 to float
  %1296 = bitcast i32 %1069 to float
  %1297 = bitcast i32 %1071 to float
  %1298 = bitcast i32 %1072 to float
  %1299 = bitcast i32 %1074 to float
  %1300 = bitcast i32 %1075 to float
  %1301 = bitcast i32 %1076 to float
  %1302 = bitcast i32 %1078 to float
  %1303 = bitcast i32 %1079 to float
  %1304 = bitcast i32 %1080 to float
  %1305 = bitcast i32 %1082 to float
  %1306 = bitcast i32 %1083 to float
  %1307 = bitcast i32 %1084 to float
  %1308 = bitcast i32 %1086 to float
  %1309 = bitcast i32 %1087 to float
  %1310 = bitcast i32 %1088 to float
  %1311 = bitcast i32 %1090 to float
  %1312 = bitcast i32 %1091 to float
  %1313 = bitcast i32 %1092 to float
  %1314 = bitcast i32 %1093 to float
  %1315 = bitcast i32 %1095 to float
  %1316 = bitcast i32 %1096 to float
  %1317 = bitcast i32 %1097 to float
  %1318 = bitcast i32 %1098 to float
  %1319 = bitcast i32 %1100 to float
  %1320 = bitcast i32 %1101 to float
  %1321 = bitcast i32 %1102 to float
  %1322 = bitcast i32 %1103 to float
  %1323 = bitcast i32 %1105 to float
  %1324 = bitcast i32 %1106 to float
  %1325 = bitcast i32 %1107 to float
  %1326 = bitcast i32 %1108 to float
  %1327 = bitcast i32 %1110 to float
  %1328 = bitcast i32 %1111 to float
  %1329 = bitcast i32 %1112 to float
  %1330 = bitcast i32 %1113 to float
  %1331 = bitcast i32 %1115 to float
  %1332 = bitcast i32 %1116 to float
  %1333 = bitcast i32 %1117 to float
  %1334 = bitcast i32 %1118 to float
  %1335 = bitcast i32 %1120 to float
  %1336 = bitcast i32 %1121 to float
  %1337 = bitcast i32 %1122 to float
  %1338 = bitcast i32 %1123 to float
  %1339 = bitcast i32 %1125 to float
  %1340 = bitcast i32 %1126 to float
  %1341 = bitcast i32 %1127 to float
  %1342 = bitcast i32 %1128 to float
  %1343 = bitcast i32 %1130 to float
  %1344 = bitcast i32 %1131 to float
  %1345 = bitcast i32 %1132 to float
  %1346 = bitcast i32 %1133 to float
  %1347 = bitcast i32 %1135 to float
  %1348 = bitcast i32 %1136 to float
  %1349 = bitcast i32 %1137 to float
  %1350 = bitcast i32 %1138 to float
  %1351 = bitcast i32 %1140 to float
  %1352 = bitcast i32 %1141 to float
  %1353 = bitcast i32 %1142 to float
  %1354 = bitcast i32 %1143 to float
  %1355 = bitcast i32 %1145 to float
  %1356 = bitcast i32 %1146 to float
  %1357 = bitcast i32 %1147 to float
  %1358 = bitcast i32 %1148 to float
  %1359 = bitcast i32 %1150 to float
  %1360 = bitcast i32 %1151 to float
  %1361 = bitcast i32 %1152 to float
  %1362 = bitcast i32 %1153 to float
  %1363 = bitcast i32 %1155 to float
  %1364 = bitcast i32 %1156 to float
  %1365 = bitcast i32 %1157 to float
  %1366 = bitcast i32 %1158 to float
  %1367 = bitcast i32 %1160 to float
  %1368 = bitcast i32 %1161 to float
  %1369 = bitcast i32 %1162 to float
  %1370 = bitcast i32 %1163 to float
  %1371 = bitcast i32 %1165 to float
  %1372 = bitcast i32 %1166 to float
  %1373 = bitcast i32 %1167 to float
  %1374 = bitcast i32 %1168 to float
  %1375 = bitcast i32 %1170 to float
  %1376 = bitcast i32 %1171 to float
  %1377 = bitcast i32 %1172 to float
  %1378 = bitcast i32 %1173 to float
  %1379 = bitcast i32 %1175 to float
  %1380 = bitcast i32 %1176 to float
  %1381 = bitcast i32 %1177 to float
  %1382 = bitcast i32 %1178 to float
  %1383 = bitcast i32 %1180 to float
  %1384 = bitcast i32 %1181 to float
  %1385 = bitcast i32 %1182 to float
  %1386 = bitcast i32 %1183 to float
  %1387 = bitcast i32 %1185 to float
  %1388 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 12, i32 4 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=4>
  %1389 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1388, i32 %921, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1390 = extractvalue %dx.types.ResRet.i32 %1389, 0
  %1391 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1390, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1392 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1391, %dx.types.ResourceProperties { i32 13, i32 32768 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %1393 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 59)  ; CBufferLoadLegacy(handle,regIndex)
  %1394 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 82)  ; CBufferLoadLegacy(handle,regIndex)
  %1395 = extractvalue %dx.types.CBufRet.i32 %1394, 0
  %1396 = extractvalue %dx.types.CBufRet.i32 %1394, 1
  %1397 = extractvalue %dx.types.CBufRet.i32 %1394, 2
  %1398 = extractvalue %dx.types.CBufRet.i32 %1394, 3
  %1399 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 60)  ; CBufferLoadLegacy(handle,regIndex)
  %1400 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 83)  ; CBufferLoadLegacy(handle,regIndex)
  %1401 = extractvalue %dx.types.CBufRet.i32 %1400, 0
  %1402 = extractvalue %dx.types.CBufRet.i32 %1400, 1
  %1403 = extractvalue %dx.types.CBufRet.i32 %1400, 2
  %1404 = extractvalue %dx.types.CBufRet.i32 %1400, 3
  %1405 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 61)  ; CBufferLoadLegacy(handle,regIndex)
  %1406 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 84)  ; CBufferLoadLegacy(handle,regIndex)
  %1407 = extractvalue %dx.types.CBufRet.i32 %1406, 0
  %1408 = extractvalue %dx.types.CBufRet.i32 %1406, 1
  %1409 = extractvalue %dx.types.CBufRet.i32 %1406, 2
  %1410 = extractvalue %dx.types.CBufRet.i32 %1406, 3
  %1411 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 62)  ; CBufferLoadLegacy(handle,regIndex)
  %1412 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 85)  ; CBufferLoadLegacy(handle,regIndex)
  %1413 = extractvalue %dx.types.CBufRet.i32 %1412, 0
  %1414 = extractvalue %dx.types.CBufRet.i32 %1412, 1
  %1415 = extractvalue %dx.types.CBufRet.i32 %1412, 2
  %1416 = extractvalue %dx.types.CBufRet.i32 %1412, 3
  %1417 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 63)  ; CBufferLoadLegacy(handle,regIndex)
  %1418 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 86)  ; CBufferLoadLegacy(handle,regIndex)
  %1419 = extractvalue %dx.types.CBufRet.i32 %1418, 0
  %1420 = extractvalue %dx.types.CBufRet.i32 %1418, 1
  %1421 = extractvalue %dx.types.CBufRet.i32 %1418, 2
  %1422 = extractvalue %dx.types.CBufRet.i32 %1418, 3
  %1423 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 64)  ; CBufferLoadLegacy(handle,regIndex)
  %1424 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 87)  ; CBufferLoadLegacy(handle,regIndex)
  %1425 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1426 = extractvalue %dx.types.CBufRet.i32 %1424, 0
  %1427 = extractvalue %dx.types.CBufRet.i32 %1425, 0
  %1428 = extractvalue %dx.types.CBufRet.i32 %1425, 1
  %1429 = extractvalue %dx.types.CBufRet.i32 %1425, 2
  %1430 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 65)  ; CBufferLoadLegacy(handle,regIndex)
  %1431 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %1392, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1432 = extractvalue %dx.types.CBufRet.i32 %1431, 3
  %1433 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1395, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1434 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1433, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1435 = and i32 %919, 255
  %1436 = icmp eq i32 %1435, 0
  %1437 = and i32 %1395, 65535
  %1438 = select i1 %1436, i32 %1437, i32 0
  %1439 = or i32 %920, %1438
  %1440 = or i32 %1439, 16711680
  %1441 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1396, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1442 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1441, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1443 = icmp eq i32 %1435, 1
  br i1 %1443, label %1444, label %1448

; <label>:1444                                    ; preds = %834
  %1445 = and i32 %1396, 65535
  %1446 = and i32 %1440, -65536
  %1447 = or i32 %1446, %1445
  br label %1448

; <label>:1448                                    ; preds = %1444, %834
  %1449 = phi i32 [ %1447, %1444 ], [ %1440, %834 ]
  %1450 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1397, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1451 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1450, %dx.types.ResourceProperties { i32 7, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<4xF32>
  %1452 = and i32 %1449, -16777216
  %1453 = icmp eq i32 %1452, 33554432
  br i1 %1453, label %1454, label %1458

; <label>:1454                                    ; preds = %1448
  %1455 = and i32 %1397, 65535
  %1456 = and i32 %1449, -65536
  %1457 = or i32 %1456, %1455
  br label %1458

; <label>:1458                                    ; preds = %1454, %1448
  %1459 = phi i32 [ %1457, %1454 ], [ %1449, %1448 ]
  %1460 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1398, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1461 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1460, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1462 = and i32 %1459, -16777216
  %1463 = icmp eq i32 %1462, 50331648
  br i1 %1463, label %1464, label %1468

; <label>:1464                                    ; preds = %1458
  %1465 = and i32 %1398, 65535
  %1466 = and i32 %1459, -65536
  %1467 = or i32 %1466, %1465
  br label %1468

; <label>:1468                                    ; preds = %1464, %1458
  %1469 = phi i32 [ %1467, %1464 ], [ %1459, %1458 ]
  %1470 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1401, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1471 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1470, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1472 = and i32 %1469, -16777216
  %1473 = icmp eq i32 %1472, 67108864
  br i1 %1473, label %1474, label %1478

; <label>:1474                                    ; preds = %1468
  %1475 = and i32 %1401, 65535
  %1476 = and i32 %1469, -65536
  %1477 = or i32 %1476, %1475
  br label %1478

; <label>:1478                                    ; preds = %1474, %1468
  %1479 = phi i32 [ %1477, %1474 ], [ %1469, %1468 ]
  %1480 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1402, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1481 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1480, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1482 = and i32 %1479, -16777216
  %1483 = icmp eq i32 %1482, 83886080
  br i1 %1483, label %1484, label %1488

; <label>:1484                                    ; preds = %1478
  %1485 = and i32 %1402, 65535
  %1486 = and i32 %1479, -65536
  %1487 = or i32 %1486, %1485
  br label %1488

; <label>:1488                                    ; preds = %1484, %1478
  %1489 = phi i32 [ %1487, %1484 ], [ %1479, %1478 ]
  %1490 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1403, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1491 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1490, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1492 = and i32 %1489, -16777216
  %1493 = icmp eq i32 %1492, 100663296
  br i1 %1493, label %1494, label %1498

; <label>:1494                                    ; preds = %1488
  %1495 = and i32 %1403, 65535
  %1496 = and i32 %1489, -65536
  %1497 = or i32 %1496, %1495
  br label %1498

; <label>:1498                                    ; preds = %1494, %1488
  %1499 = phi i32 [ %1497, %1494 ], [ %1489, %1488 ]
  %1500 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1404, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1501 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1500, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1502 = and i32 %1499, -16777216
  %1503 = icmp eq i32 %1502, 117440512
  br i1 %1503, label %1504, label %1508

; <label>:1504                                    ; preds = %1498
  %1505 = and i32 %1404, 65535
  %1506 = and i32 %1499, -65536
  %1507 = or i32 %1506, %1505
  br label %1508

; <label>:1508                                    ; preds = %1504, %1498
  %1509 = phi i32 [ %1507, %1504 ], [ %1499, %1498 ]
  %1510 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1407, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1511 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1510, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1512 = and i32 %1509, -16777216
  %1513 = icmp eq i32 %1512, 134217728
  br i1 %1513, label %1514, label %1518

; <label>:1514                                    ; preds = %1508
  %1515 = and i32 %1407, 65535
  %1516 = and i32 %1509, -65536
  %1517 = or i32 %1516, %1515
  br label %1518

; <label>:1518                                    ; preds = %1514, %1508
  %1519 = phi i32 [ %1517, %1514 ], [ %1509, %1508 ]
  %1520 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1408, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1521 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1520, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1522 = and i32 %1519, -16777216
  %1523 = icmp eq i32 %1522, 150994944
  br i1 %1523, label %1524, label %1528

; <label>:1524                                    ; preds = %1518
  %1525 = and i32 %1408, 65535
  %1526 = and i32 %1519, -65536
  %1527 = or i32 %1526, %1525
  br label %1528

; <label>:1528                                    ; preds = %1524, %1518
  %1529 = phi i32 [ %1527, %1524 ], [ %1519, %1518 ]
  %1530 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1409, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1531 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1530, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1532 = and i32 %1529, -16777216
  %1533 = icmp eq i32 %1532, 167772160
  br i1 %1533, label %1534, label %1538

; <label>:1534                                    ; preds = %1528
  %1535 = and i32 %1409, 65535
  %1536 = and i32 %1529, -65536
  %1537 = or i32 %1536, %1535
  br label %1538

; <label>:1538                                    ; preds = %1534, %1528
  %1539 = phi i32 [ %1537, %1534 ], [ %1529, %1528 ]
  %1540 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1410, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1541 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1540, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1542 = and i32 %1539, -16777216
  %1543 = icmp eq i32 %1542, 184549376
  br i1 %1543, label %1544, label %1548

; <label>:1544                                    ; preds = %1538
  %1545 = and i32 %1410, 65535
  %1546 = and i32 %1539, -65536
  %1547 = or i32 %1546, %1545
  br label %1548

; <label>:1548                                    ; preds = %1544, %1538
  %1549 = phi i32 [ %1547, %1544 ], [ %1539, %1538 ]
  %1550 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1413, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1551 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1550, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1552 = and i32 %1549, -16777216
  %1553 = icmp eq i32 %1552, 201326592
  br i1 %1553, label %1554, label %1558

; <label>:1554                                    ; preds = %1548
  %1555 = and i32 %1413, 65535
  %1556 = and i32 %1549, -65536
  %1557 = or i32 %1556, %1555
  br label %1558

; <label>:1558                                    ; preds = %1554, %1548
  %1559 = phi i32 [ %1557, %1554 ], [ %1549, %1548 ]
  %1560 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1414, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1561 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1560, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1562 = and i32 %1559, -16777216
  %1563 = icmp eq i32 %1562, 218103808
  br i1 %1563, label %1564, label %1568

; <label>:1564                                    ; preds = %1558
  %1565 = and i32 %1414, 65535
  %1566 = and i32 %1559, -65536
  %1567 = or i32 %1566, %1565
  br label %1568

; <label>:1568                                    ; preds = %1564, %1558
  %1569 = phi i32 [ %1567, %1564 ], [ %1559, %1558 ]
  %1570 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1415, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1571 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1570, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1572 = and i32 %1569, -16777216
  %1573 = icmp eq i32 %1572, 234881024
  br i1 %1573, label %1574, label %1578

; <label>:1574                                    ; preds = %1568
  %1575 = and i32 %1415, 65535
  %1576 = and i32 %1569, -65536
  %1577 = or i32 %1576, %1575
  br label %1578

; <label>:1578                                    ; preds = %1574, %1568
  %1579 = phi i32 [ %1577, %1574 ], [ %1569, %1568 ]
  %1580 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1416, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1581 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1580, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1582 = and i32 %1579, -16777216
  %1583 = icmp eq i32 %1582, 251658240
  br i1 %1583, label %1584, label %1588

; <label>:1584                                    ; preds = %1578
  %1585 = and i32 %1416, 65535
  %1586 = and i32 %1579, -65536
  %1587 = or i32 %1586, %1585
  br label %1588

; <label>:1588                                    ; preds = %1584, %1578
  %1589 = phi i32 [ %1587, %1584 ], [ %1579, %1578 ]
  %1590 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1419, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1591 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1590, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1592 = and i32 %1589, -16777216
  %1593 = icmp eq i32 %1592, 268435456
  br i1 %1593, label %1594, label %1598

; <label>:1594                                    ; preds = %1588
  %1595 = and i32 %1419, 65535
  %1596 = and i32 %1589, -65536
  %1597 = or i32 %1596, %1595
  br label %1598

; <label>:1598                                    ; preds = %1594, %1588
  %1599 = phi i32 [ %1597, %1594 ], [ %1589, %1588 ]
  %1600 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1420, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1601 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1600, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1602 = and i32 %1599, -16777216
  %1603 = icmp eq i32 %1602, 285212672
  br i1 %1603, label %1604, label %1608

; <label>:1604                                    ; preds = %1598
  %1605 = and i32 %1420, 65535
  %1606 = and i32 %1599, -65536
  %1607 = or i32 %1606, %1605
  br label %1608

; <label>:1608                                    ; preds = %1604, %1598
  %1609 = phi i32 [ %1607, %1604 ], [ %1599, %1598 ]
  %1610 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1421, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1611 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1610, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1612 = and i32 %1609, -16777216
  %1613 = icmp eq i32 %1612, 301989888
  br i1 %1613, label %1614, label %1618

; <label>:1614                                    ; preds = %1608
  %1615 = and i32 %1421, 65535
  %1616 = and i32 %1609, -65536
  %1617 = or i32 %1616, %1615
  br label %1618

; <label>:1618                                    ; preds = %1614, %1608
  %1619 = phi i32 [ %1617, %1614 ], [ %1609, %1608 ]
  %1620 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1422, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1621 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1620, %dx.types.ResourceProperties { i32 1, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture1D<4xF32>
  %1622 = and i32 %1619, -16777216
  %1623 = icmp eq i32 %1622, 318767104
  br i1 %1623, label %1624, label %1628

; <label>:1624                                    ; preds = %1618
  %1625 = and i32 %1422, 65535
  %1626 = and i32 %1619, -65536
  %1627 = or i32 %1626, %1625
  br label %1628

; <label>:1628                                    ; preds = %1624, %1618
  %1629 = phi i32 [ %1627, %1624 ], [ %1619, %1618 ]
  %1630 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1426, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1631 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1630, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %1632 = and i32 %1629, -16777216
  %1633 = icmp eq i32 %1632, 335544320
  br i1 %1633, label %1634, label %1638

; <label>:1634                                    ; preds = %1628
  %1635 = and i32 %1426, 65535
  %1636 = and i32 %1629, -65536
  %1637 = or i32 %1636, %1635
  br label %1638

; <label>:1638                                    ; preds = %1634, %1628
  %1639 = phi i32 [ %1637, %1634 ], [ %1629, %1628 ]
  %1640 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1427, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1641 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1640, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1642 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1428, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1643 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1642, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1644 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1429, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1645 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1644, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1646 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1432, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1647 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1646, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1648 = fcmp fast ogt float %1300, 0.000000e+00
  %1649 = select i1 %1648, float %835, float %785
  %1650 = select i1 %1648, float %836, float %786
  %1651 = fmul fast float %1649, %1208
  %1652 = fmul fast float %1651, %1315
  %1653 = fmul fast float %1650, %1209
  %1654 = fmul fast float %1653, %1315
  %1655 = fadd fast float %1652, %1210
  %1656 = fadd fast float %1654, %1211
  %1657 = call float @dx.op.unary.f32(i32 84, float %1655)  ; DerivCoarseY(value)
  %1658 = call float @dx.op.unary.f32(i32 84, float %1656)  ; DerivCoarseY(value)
  %1659 = call float @dx.op.unary.f32(i32 83, float %1655)  ; DerivCoarseX(value)
  %1660 = call float @dx.op.unary.f32(i32 83, float %1656)  ; DerivCoarseX(value)
  %1661 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1662 = extractvalue %dx.types.CBufRet.f32 %1661, 0
  %1663 = fmul fast float %1662, %1659
  %1664 = fmul fast float %1662, %1660
  %1665 = extractvalue %dx.types.CBufRet.f32 %1661, 1
  %1666 = fmul fast float %1665, %1657
  %1667 = fmul fast float %1665, %1658
  %1668 = icmp ne i32 %1404, -1
  %1669 = and i32 %1639, 65535
  %1670 = icmp eq i32 %1404, %1669
  %1671 = and i1 %1668, %1670
  br i1 %1671, label %1672, label %1690

; <label>:1672                                    ; preds = %1638
  %1673 = call float @dx.op.dot2.f32(i32 54, float %1663, float %1664, float %1663, float %1664)  ; Dot2(ax,ay,bx,by)
  %1674 = call float @dx.op.dot2.f32(i32 54, float %1666, float %1667, float %1666, float %1667)  ; Dot2(ax,ay,bx,by)
  %1675 = call float @dx.op.unary.f32(i32 24, float %1673)  ; Sqrt(value)
  %1676 = call float @dx.op.unary.f32(i32 24, float %1674)  ; Sqrt(value)
  %1677 = call float @dx.op.binary.f32(i32 35, float %1675, float %1676)  ; FMax(a,b)
  %1678 = call float @dx.op.binary.f32(i32 36, float %1675, float %1676)  ; FMin(a,b)
  %1679 = fdiv fast float %1677, %1678
  %1680 = call float @dx.op.unary.f32(i32 28, float %1679)  ; Round_pi(value)
  %1681 = call float @dx.op.binary.f32(i32 36, float %1680, float 4.000000e+00)  ; FMin(a,b)
  %1682 = fmul fast float %1677, 8.192000e+03
  %1683 = fdiv fast float %1682, %1681
  %1684 = call float @dx.op.unary.f32(i32 23, float %1683)  ; Log(value)
  %1685 = fptoui float %1684 to i32
  %1686 = shl i32 %1685, 20
  %1687 = and i32 %1686, 15728640
  %1688 = and i32 %1639, -15728641
  %1689 = or i32 %1687, %1688
  br label %1690

; <label>:1690                                    ; preds = %1672, %1638
  %1691 = phi i32 [ %1689, %1672 ], [ %1639, %1638 ]
  %1692 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1693 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1501, %dx.types.Handle %1692, float %1655, float %1656, float undef, float undef, i32 0, i32 0, i32 undef, float %1663, float %1664, float undef, float %1666, float %1667, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1694 = extractvalue %dx.types.ResRet.f32 %1693, 0
  %1695 = extractvalue %dx.types.ResRet.f32 %1693, 1
  %1696 = extractvalue %dx.types.ResRet.f32 %1693, 2
  %1697 = call float @dx.op.unary.f32(i32 84, float %1655)  ; DerivCoarseY(value)
  %1698 = call float @dx.op.unary.f32(i32 84, float %1656)  ; DerivCoarseY(value)
  %1699 = call float @dx.op.unary.f32(i32 83, float %1655)  ; DerivCoarseX(value)
  %1700 = call float @dx.op.unary.f32(i32 83, float %1656)  ; DerivCoarseX(value)
  %1701 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1702 = extractvalue %dx.types.CBufRet.f32 %1701, 0
  %1703 = fmul fast float %1702, %1699
  %1704 = fmul fast float %1702, %1700
  %1705 = extractvalue %dx.types.CBufRet.f32 %1701, 1
  %1706 = fmul fast float %1705, %1697
  %1707 = fmul fast float %1705, %1698
  %1708 = icmp ne i32 %1401, -1
  %1709 = and i32 %1691, 65535
  %1710 = icmp eq i32 %1401, %1709
  %1711 = and i1 %1708, %1710
  br i1 %1711, label %1712, label %1730

; <label>:1712                                    ; preds = %1690
  %1713 = call float @dx.op.dot2.f32(i32 54, float %1703, float %1704, float %1703, float %1704)  ; Dot2(ax,ay,bx,by)
  %1714 = call float @dx.op.dot2.f32(i32 54, float %1706, float %1707, float %1706, float %1707)  ; Dot2(ax,ay,bx,by)
  %1715 = call float @dx.op.unary.f32(i32 24, float %1713)  ; Sqrt(value)
  %1716 = call float @dx.op.unary.f32(i32 24, float %1714)  ; Sqrt(value)
  %1717 = call float @dx.op.binary.f32(i32 35, float %1715, float %1716)  ; FMax(a,b)
  %1718 = call float @dx.op.binary.f32(i32 36, float %1715, float %1716)  ; FMin(a,b)
  %1719 = fdiv fast float %1717, %1718
  %1720 = call float @dx.op.unary.f32(i32 28, float %1719)  ; Round_pi(value)
  %1721 = call float @dx.op.binary.f32(i32 36, float %1720, float 4.000000e+00)  ; FMin(a,b)
  %1722 = fmul fast float %1717, 8.192000e+03
  %1723 = fdiv fast float %1722, %1721
  %1724 = call float @dx.op.unary.f32(i32 23, float %1723)  ; Log(value)
  %1725 = fptoui float %1724 to i32
  %1726 = shl i32 %1725, 20
  %1727 = and i32 %1726, 15728640
  %1728 = and i32 %1691, -15728641
  %1729 = or i32 %1727, %1728
  br label %1730

; <label>:1730                                    ; preds = %1712, %1690
  %1731 = phi i32 [ %1729, %1712 ], [ %1691, %1690 ]
  %1732 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1733 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1471, %dx.types.Handle %1732, float %1655, float %1656, float undef, float undef, i32 0, i32 0, i32 undef, float %1703, float %1704, float undef, float %1706, float %1707, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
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
  %1763 = fmul fast float %1694, %1195
  %1764 = fmul fast float %1695, %1196
  %1765 = fmul fast float %1696, %1197
  %1766 = call float @dx.op.unary.f32(i32 84, float %835)  ; DerivCoarseY(value)
  %1767 = call float @dx.op.unary.f32(i32 84, float %836)  ; DerivCoarseY(value)
  %1768 = call float @dx.op.unary.f32(i32 83, float %835)  ; DerivCoarseX(value)
  %1769 = call float @dx.op.unary.f32(i32 83, float %836)  ; DerivCoarseX(value)
  %1770 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1771 = extractvalue %dx.types.CBufRet.f32 %1770, 0
  %1772 = fmul fast float %1771, %1768
  %1773 = fmul fast float %1771, %1769
  %1774 = extractvalue %dx.types.CBufRet.f32 %1770, 1
  %1775 = fmul fast float %1774, %1766
  %1776 = fmul fast float %1774, %1767
  %1777 = and i32 %1731, 65535
  %1778 = icmp eq i32 %1401, %1777
  %1779 = and i1 %1708, %1778
  br i1 %1779, label %1780, label %1798

; <label>:1780                                    ; preds = %1730
  %1781 = call float @dx.op.dot2.f32(i32 54, float %1772, float %1773, float %1772, float %1773)  ; Dot2(ax,ay,bx,by)
  %1782 = call float @dx.op.dot2.f32(i32 54, float %1775, float %1776, float %1775, float %1776)  ; Dot2(ax,ay,bx,by)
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
  %1796 = and i32 %1731, -15728641
  %1797 = or i32 %1795, %1796
  br label %1798

; <label>:1798                                    ; preds = %1780, %1730
  %1799 = phi i32 [ %1797, %1780 ], [ %1731, %1730 ]
  %1800 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1801 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1471, %dx.types.Handle %1800, float %835, float %836, float undef, float undef, i32 0, i32 0, i32 undef, float %1772, float %1773, float undef, float %1775, float %1776, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1802 = extractvalue %dx.types.ResRet.f32 %1801, 2
  %1803 = fmul fast float %1734, %1279
  %1804 = fcmp fast ogt float %1317, 0.000000e+00
  %1805 = select i1 %1804, float %835, float %1655
  %1806 = select i1 %1804, float %836, float %1656
  %1807 = call float @dx.op.unary.f32(i32 84, float %1805)  ; DerivCoarseY(value)
  %1808 = call float @dx.op.unary.f32(i32 84, float %1806)  ; DerivCoarseY(value)
  %1809 = call float @dx.op.unary.f32(i32 83, float %1805)  ; DerivCoarseX(value)
  %1810 = call float @dx.op.unary.f32(i32 83, float %1806)  ; DerivCoarseX(value)
  %1811 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1812 = extractvalue %dx.types.CBufRet.f32 %1811, 0
  %1813 = fmul fast float %1812, %1809
  %1814 = fmul fast float %1812, %1810
  %1815 = extractvalue %dx.types.CBufRet.f32 %1811, 1
  %1816 = fmul fast float %1815, %1807
  %1817 = fmul fast float %1815, %1808
  %1818 = icmp ne i32 %1408, -1
  %1819 = and i32 %1799, 65535
  %1820 = icmp eq i32 %1408, %1819
  %1821 = and i1 %1818, %1820
  br i1 %1821, label %1822, label %1840

; <label>:1822                                    ; preds = %1798
  %1823 = call float @dx.op.dot2.f32(i32 54, float %1813, float %1814, float %1813, float %1814)  ; Dot2(ax,ay,bx,by)
  %1824 = call float @dx.op.dot2.f32(i32 54, float %1816, float %1817, float %1816, float %1817)  ; Dot2(ax,ay,bx,by)
  %1825 = call float @dx.op.unary.f32(i32 24, float %1823)  ; Sqrt(value)
  %1826 = call float @dx.op.unary.f32(i32 24, float %1824)  ; Sqrt(value)
  %1827 = call float @dx.op.binary.f32(i32 35, float %1825, float %1826)  ; FMax(a,b)
  %1828 = call float @dx.op.binary.f32(i32 36, float %1825, float %1826)  ; FMin(a,b)
  %1829 = fdiv fast float %1827, %1828
  %1830 = call float @dx.op.unary.f32(i32 28, float %1829)  ; Round_pi(value)
  %1831 = call float @dx.op.binary.f32(i32 36, float %1830, float 4.000000e+00)  ; FMin(a,b)
  %1832 = fmul fast float %1827, 8.192000e+03
  %1833 = fdiv fast float %1832, %1831
  %1834 = call float @dx.op.unary.f32(i32 23, float %1833)  ; Log(value)
  %1835 = fptoui float %1834 to i32
  %1836 = shl i32 %1835, 20
  %1837 = and i32 %1836, 15728640
  %1838 = and i32 %1799, -15728641
  %1839 = or i32 %1837, %1838
  br label %1840

; <label>:1840                                    ; preds = %1822, %1798
  %1841 = phi i32 [ %1839, %1822 ], [ %1799, %1798 ]
  %1842 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1843 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1521, %dx.types.Handle %1842, float %1805, float %1806, float undef, float undef, i32 0, i32 0, i32 undef, float %1813, float %1814, float undef, float %1816, float %1817, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1844 = extractvalue %dx.types.ResRet.f32 %1843, 0
  %1845 = extractvalue %dx.types.ResRet.f32 %1843, 1
  %1846 = extractvalue %dx.types.ResRet.f32 %1843, 2
  %1847 = extractvalue %dx.types.ResRet.f32 %1843, 3
  %1848 = fcmp fast ogt float %1298, 0.000000e+00
  %1849 = select i1 %1848, float %1802, float %1736
  %1850 = fcmp fast ogt float %1325, 0.000000e+00
  br i1 %1850, label %1852, label %1851, !dx.controlflow.hints !80

; <label>:1851                                    ; preds = %1840
  br label %1852

; <label>:1852                                    ; preds = %1851, %1840
  %1853 = phi float [ %1655, %1851 ], [ %1656, %1840 ]
  %1854 = phi float [ %1656, %1851 ], [ %1655, %1840 ]
  %1855 = fmul fast float %1853, %1324
  %1856 = fmul fast float %1854, %1324
  %1857 = fcmp fast ogt float %1326, 0.000000e+00
  br i1 %1857, label %1858, label %1863, !dx.controlflow.hints !81

; <label>:1858                                    ; preds = %1852
  %1859 = fmul fast float %1855, %1212
  %1860 = fmul fast float %1856, %1213
  %1861 = fadd fast float %1859, %1214
  %1862 = fadd fast float %1860, %1215
  br label %1863

; <label>:1863                                    ; preds = %1858, %1852
  %1864 = phi float [ %1861, %1858 ], [ %1855, %1852 ]
  %1865 = phi float [ %1862, %1858 ], [ %1856, %1852 ]
  %1866 = call float @dx.op.unary.f32(i32 84, float %1864)  ; DerivCoarseY(value)
  %1867 = call float @dx.op.unary.f32(i32 84, float %1865)  ; DerivCoarseY(value)
  %1868 = call float @dx.op.unary.f32(i32 83, float %1864)  ; DerivCoarseX(value)
  %1869 = call float @dx.op.unary.f32(i32 83, float %1865)  ; DerivCoarseX(value)
  %1870 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1871 = extractvalue %dx.types.CBufRet.f32 %1870, 0
  %1872 = fmul fast float %1871, %1868
  %1873 = fmul fast float %1871, %1869
  %1874 = extractvalue %dx.types.CBufRet.f32 %1870, 1
  %1875 = fmul fast float %1874, %1866
  %1876 = fmul fast float %1874, %1867
  %1877 = icmp ne i32 %1410, -1
  %1878 = and i32 %1841, 65535
  %1879 = icmp eq i32 %1410, %1878
  %1880 = and i1 %1877, %1879
  br i1 %1880, label %1881, label %1899

; <label>:1881                                    ; preds = %1863
  %1882 = call float @dx.op.dot2.f32(i32 54, float %1872, float %1873, float %1872, float %1873)  ; Dot2(ax,ay,bx,by)
  %1883 = call float @dx.op.dot2.f32(i32 54, float %1875, float %1876, float %1875, float %1876)  ; Dot2(ax,ay,bx,by)
  %1884 = call float @dx.op.unary.f32(i32 24, float %1882)  ; Sqrt(value)
  %1885 = call float @dx.op.unary.f32(i32 24, float %1883)  ; Sqrt(value)
  %1886 = call float @dx.op.binary.f32(i32 35, float %1884, float %1885)  ; FMax(a,b)
  %1887 = call float @dx.op.binary.f32(i32 36, float %1884, float %1885)  ; FMin(a,b)
  %1888 = fdiv fast float %1886, %1887
  %1889 = call float @dx.op.unary.f32(i32 28, float %1888)  ; Round_pi(value)
  %1890 = call float @dx.op.binary.f32(i32 36, float %1889, float 4.000000e+00)  ; FMin(a,b)
  %1891 = fmul fast float %1886, 8.192000e+03
  %1892 = fdiv fast float %1891, %1890
  %1893 = call float @dx.op.unary.f32(i32 23, float %1892)  ; Log(value)
  %1894 = fptoui float %1893 to i32
  %1895 = shl i32 %1894, 20
  %1896 = and i32 %1895, 15728640
  %1897 = and i32 %1841, -15728641
  %1898 = or i32 %1896, %1897
  br label %1899

; <label>:1899                                    ; preds = %1881, %1863
  %1900 = phi i32 [ %1898, %1881 ], [ %1841, %1863 ]
  %1901 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1902 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1541, %dx.types.Handle %1901, float %1864, float %1865, float undef, float undef, i32 0, i32 0, i32 undef, float %1872, float %1873, float undef, float %1875, float %1876, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1903 = extractvalue %dx.types.ResRet.f32 %1902, 0
  %1904 = extractvalue %dx.types.ResRet.f32 %1902, 1
  %1905 = extractvalue %dx.types.ResRet.f32 %1902, 2
  %1906 = extractvalue %dx.types.ResRet.f32 %1902, 3
  %1907 = fmul fast float %1904, 2.000000e+00
  %1908 = fmul fast float %1906, 2.000000e+00
  %1909 = fadd fast float %1907, -1.000000e+00
  %1910 = fadd fast float %1908, -1.000000e+00
  %1911 = fmul fast float %1909, %1909
  %1912 = fcmp fast ogt float %1909, 0.000000e+00
  %1913 = fsub fast float -0.000000e+00, %1911
  %1914 = select i1 %1912, float %1911, float %1913
  %1915 = fmul fast float %1910, %1910
  %1916 = fcmp fast ogt float %1910, 0.000000e+00
  %1917 = fsub fast float -0.000000e+00, %1915
  %1918 = select i1 %1916, float %1915, float %1917
  %1919 = fadd fast float %1914, %1918
  %1920 = fmul fast float %1919, 5.000000e-01
  %1921 = fsub fast float %1914, %1918
  %1922 = fmul fast float %1921, 5.000000e-01
  %1923 = call float @dx.op.unary.f32(i32 6, float %1920)  ; FAbs(value)
  %1924 = fsub fast float 1.000000e+00, %1923
  %1925 = call float @dx.op.unary.f32(i32 6, float %1922)  ; FAbs(value)
  %1926 = fsub fast float %1924, %1925
  %1927 = call float @dx.op.dot3.f32(i32 55, float %1920, float %1922, float %1926, float %1920, float %1922, float %1926)  ; Dot3(ax,ay,az,bx,by,bz)
  %1928 = call float @dx.op.unary.f32(i32 25, float %1927)  ; Rsqrt(value)
  %1929 = fmul fast float %1920, %1928
  %1930 = fmul fast float %1922, %1928
  %1931 = call float @dx.op.unary.f32(i32 84, float %1864)  ; DerivCoarseY(value)
  %1932 = call float @dx.op.unary.f32(i32 84, float %1865)  ; DerivCoarseY(value)
  %1933 = call float @dx.op.unary.f32(i32 83, float %1864)  ; DerivCoarseX(value)
  %1934 = call float @dx.op.unary.f32(i32 83, float %1865)  ; DerivCoarseX(value)
  %1935 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1936 = extractvalue %dx.types.CBufRet.f32 %1935, 0
  %1937 = fmul fast float %1936, %1933
  %1938 = fmul fast float %1936, %1934
  %1939 = extractvalue %dx.types.CBufRet.f32 %1935, 1
  %1940 = fmul fast float %1939, %1931
  %1941 = fmul fast float %1939, %1932
  %1942 = icmp ne i32 %1409, -1
  %1943 = and i32 %1900, 65535
  %1944 = icmp eq i32 %1409, %1943
  %1945 = and i1 %1942, %1944
  br i1 %1945, label %1946, label %1964

; <label>:1946                                    ; preds = %1899
  %1947 = call float @dx.op.dot2.f32(i32 54, float %1937, float %1938, float %1937, float %1938)  ; Dot2(ax,ay,bx,by)
  %1948 = call float @dx.op.dot2.f32(i32 54, float %1940, float %1941, float %1940, float %1941)  ; Dot2(ax,ay,bx,by)
  %1949 = call float @dx.op.unary.f32(i32 24, float %1947)  ; Sqrt(value)
  %1950 = call float @dx.op.unary.f32(i32 24, float %1948)  ; Sqrt(value)
  %1951 = call float @dx.op.binary.f32(i32 35, float %1949, float %1950)  ; FMax(a,b)
  %1952 = call float @dx.op.binary.f32(i32 36, float %1949, float %1950)  ; FMin(a,b)
  %1953 = fdiv fast float %1951, %1952
  %1954 = call float @dx.op.unary.f32(i32 28, float %1953)  ; Round_pi(value)
  %1955 = call float @dx.op.binary.f32(i32 36, float %1954, float 4.000000e+00)  ; FMin(a,b)
  %1956 = fmul fast float %1951, 8.192000e+03
  %1957 = fdiv fast float %1956, %1955
  %1958 = call float @dx.op.unary.f32(i32 23, float %1957)  ; Log(value)
  %1959 = fptoui float %1958 to i32
  %1960 = shl i32 %1959, 20
  %1961 = and i32 %1960, 15728640
  %1962 = and i32 %1900, -15728641
  %1963 = or i32 %1961, %1962
  br label %1964

; <label>:1964                                    ; preds = %1946, %1899
  %1965 = phi i32 [ %1963, %1946 ], [ %1900, %1899 ]
  %1966 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1967 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1531, %dx.types.Handle %1966, float %1864, float %1865, float undef, float undef, i32 0, i32 0, i32 undef, float %1937, float %1938, float undef, float %1940, float %1941, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1968 = extractvalue %dx.types.ResRet.f32 %1967, 0
  %1969 = extractvalue %dx.types.ResRet.f32 %1967, 1
  %1970 = extractvalue %dx.types.ResRet.f32 %1967, 2
  %1971 = extractvalue %dx.types.ResRet.f32 %1967, 3
  %1972 = fsub fast float 1.000000e+00, %1971
  br i1 %1850, label %1973, label %1976, !dx.controlflow.hints !82

; <label>:1973                                    ; preds = %1964
  %1974 = fsub fast float -0.000000e+00, %1930
  %1975 = fsub fast float -0.000000e+00, %1929
  br label %1976

; <label>:1976                                    ; preds = %1973, %1964
  %1977 = phi float [ %1974, %1973 ], [ %1929, %1964 ]
  %1978 = phi float [ %1975, %1973 ], [ %1930, %1964 ]
  %1979 = fcmp fast ogt float %1335, 0.000000e+00
  br i1 %1979, label %1981, label %1980, !dx.controlflow.hints !80

; <label>:1980                                    ; preds = %1976
  br label %1981

; <label>:1981                                    ; preds = %1980, %1976
  %1982 = phi float [ %1655, %1980 ], [ %1656, %1976 ]
  %1983 = phi float [ %1656, %1980 ], [ %1655, %1976 ]
  %1984 = fmul fast float %1982, %1334
  %1985 = fmul fast float %1983, %1334
  %1986 = fcmp fast ogt float %1336, 0.000000e+00
  br i1 %1986, label %1987, label %1992, !dx.controlflow.hints !81

; <label>:1987                                    ; preds = %1981
  %1988 = fmul fast float %1984, %1220
  %1989 = fmul fast float %1985, %1221
  %1990 = fadd fast float %1988, %1222
  %1991 = fadd fast float %1989, %1223
  br label %1992

; <label>:1992                                    ; preds = %1987, %1981
  %1993 = phi float [ %1990, %1987 ], [ %1984, %1981 ]
  %1994 = phi float [ %1991, %1987 ], [ %1985, %1981 ]
  %1995 = call float @dx.op.unary.f32(i32 84, float %1993)  ; DerivCoarseY(value)
  %1996 = call float @dx.op.unary.f32(i32 84, float %1994)  ; DerivCoarseY(value)
  %1997 = call float @dx.op.unary.f32(i32 83, float %1993)  ; DerivCoarseX(value)
  %1998 = call float @dx.op.unary.f32(i32 83, float %1994)  ; DerivCoarseX(value)
  %1999 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2000 = extractvalue %dx.types.CBufRet.f32 %1999, 0
  %2001 = fmul fast float %2000, %1997
  %2002 = fmul fast float %2000, %1998
  %2003 = extractvalue %dx.types.CBufRet.f32 %1999, 1
  %2004 = fmul fast float %2003, %1995
  %2005 = fmul fast float %2003, %1996
  %2006 = icmp ne i32 %1414, -1
  %2007 = and i32 %1965, 65535
  %2008 = icmp eq i32 %1414, %2007
  %2009 = and i1 %2006, %2008
  br i1 %2009, label %2010, label %2028

; <label>:2010                                    ; preds = %1992
  %2011 = call float @dx.op.dot2.f32(i32 54, float %2001, float %2002, float %2001, float %2002)  ; Dot2(ax,ay,bx,by)
  %2012 = call float @dx.op.dot2.f32(i32 54, float %2004, float %2005, float %2004, float %2005)  ; Dot2(ax,ay,bx,by)
  %2013 = call float @dx.op.unary.f32(i32 24, float %2011)  ; Sqrt(value)
  %2014 = call float @dx.op.unary.f32(i32 24, float %2012)  ; Sqrt(value)
  %2015 = call float @dx.op.binary.f32(i32 35, float %2013, float %2014)  ; FMax(a,b)
  %2016 = call float @dx.op.binary.f32(i32 36, float %2013, float %2014)  ; FMin(a,b)
  %2017 = fdiv fast float %2015, %2016
  %2018 = call float @dx.op.unary.f32(i32 28, float %2017)  ; Round_pi(value)
  %2019 = call float @dx.op.binary.f32(i32 36, float %2018, float 4.000000e+00)  ; FMin(a,b)
  %2020 = fmul fast float %2015, 8.192000e+03
  %2021 = fdiv fast float %2020, %2019
  %2022 = call float @dx.op.unary.f32(i32 23, float %2021)  ; Log(value)
  %2023 = fptoui float %2022 to i32
  %2024 = shl i32 %2023, 20
  %2025 = and i32 %2024, 15728640
  %2026 = and i32 %1965, -15728641
  %2027 = or i32 %2025, %2026
  br label %2028

; <label>:2028                                    ; preds = %2010, %1992
  %2029 = phi i32 [ %2027, %2010 ], [ %1965, %1992 ]
  %2030 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2031 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1561, %dx.types.Handle %2030, float %1993, float %1994, float undef, float undef, i32 0, i32 0, i32 undef, float %2001, float %2002, float undef, float %2004, float %2005, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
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
  %2060 = call float @dx.op.unary.f32(i32 84, float %1993)  ; DerivCoarseY(value)
  %2061 = call float @dx.op.unary.f32(i32 84, float %1994)  ; DerivCoarseY(value)
  %2062 = call float @dx.op.unary.f32(i32 83, float %1993)  ; DerivCoarseX(value)
  %2063 = call float @dx.op.unary.f32(i32 83, float %1994)  ; DerivCoarseX(value)
  %2064 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2065 = extractvalue %dx.types.CBufRet.f32 %2064, 0
  %2066 = fmul fast float %2065, %2062
  %2067 = fmul fast float %2065, %2063
  %2068 = extractvalue %dx.types.CBufRet.f32 %2064, 1
  %2069 = fmul fast float %2068, %2060
  %2070 = fmul fast float %2068, %2061
  %2071 = icmp ne i32 %1413, -1
  %2072 = and i32 %2029, 65535
  %2073 = icmp eq i32 %1413, %2072
  %2074 = and i1 %2071, %2073
  br i1 %2074, label %2075, label %2093

; <label>:2075                                    ; preds = %2028
  %2076 = call float @dx.op.dot2.f32(i32 54, float %2066, float %2067, float %2066, float %2067)  ; Dot2(ax,ay,bx,by)
  %2077 = call float @dx.op.dot2.f32(i32 54, float %2069, float %2070, float %2069, float %2070)  ; Dot2(ax,ay,bx,by)
  %2078 = call float @dx.op.unary.f32(i32 24, float %2076)  ; Sqrt(value)
  %2079 = call float @dx.op.unary.f32(i32 24, float %2077)  ; Sqrt(value)
  %2080 = call float @dx.op.binary.f32(i32 35, float %2078, float %2079)  ; FMax(a,b)
  %2081 = call float @dx.op.binary.f32(i32 36, float %2078, float %2079)  ; FMin(a,b)
  %2082 = fdiv fast float %2080, %2081
  %2083 = call float @dx.op.unary.f32(i32 28, float %2082)  ; Round_pi(value)
  %2084 = call float @dx.op.binary.f32(i32 36, float %2083, float 4.000000e+00)  ; FMin(a,b)
  %2085 = fmul fast float %2080, 8.192000e+03
  %2086 = fdiv fast float %2085, %2084
  %2087 = call float @dx.op.unary.f32(i32 23, float %2086)  ; Log(value)
  %2088 = fptoui float %2087 to i32
  %2089 = shl i32 %2088, 20
  %2090 = and i32 %2089, 15728640
  %2091 = and i32 %2029, -15728641
  %2092 = or i32 %2090, %2091
  br label %2093

; <label>:2093                                    ; preds = %2075, %2028
  %2094 = phi i32 [ %2092, %2075 ], [ %2029, %2028 ]
  %2095 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2096 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1551, %dx.types.Handle %2095, float %1993, float %1994, float undef, float undef, i32 0, i32 0, i32 undef, float %2066, float %2067, float undef, float %2069, float %2070, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2097 = extractvalue %dx.types.ResRet.f32 %2096, 0
  %2098 = extractvalue %dx.types.ResRet.f32 %2096, 1
  %2099 = extractvalue %dx.types.ResRet.f32 %2096, 2
  %2100 = extractvalue %dx.types.ResRet.f32 %2096, 3
  %2101 = fsub fast float 1.000000e+00, %2100
  br i1 %1979, label %2102, label %2105, !dx.controlflow.hints !82

; <label>:2102                                    ; preds = %2093
  %2103 = fsub fast float -0.000000e+00, %2059
  %2104 = fsub fast float -0.000000e+00, %2058
  br label %2105

; <label>:2105                                    ; preds = %2102, %2093
  %2106 = phi float [ %2103, %2102 ], [ %2058, %2093 ]
  %2107 = phi float [ %2104, %2102 ], [ %2059, %2093 ]
  %2108 = fcmp fast ogt float %1347, 0.000000e+00
  br i1 %2108, label %2110, label %2109, !dx.controlflow.hints !80

; <label>:2109                                    ; preds = %2105
  br label %2110

; <label>:2110                                    ; preds = %2109, %2105
  %2111 = phi float [ %1655, %2109 ], [ %1656, %2105 ]
  %2112 = phi float [ %1656, %2109 ], [ %1655, %2105 ]
  %2113 = fmul fast float %2111, %1346
  %2114 = fmul fast float %2112, %1346
  %2115 = fcmp fast ogt float %1348, 0.000000e+00
  br i1 %2115, label %2116, label %2121, !dx.controlflow.hints !81

; <label>:2116                                    ; preds = %2110
  %2117 = fmul fast float %2113, %1228
  %2118 = fmul fast float %2114, %1229
  %2119 = fadd fast float %2117, %1230
  %2120 = fadd fast float %2118, %1231
  br label %2121

; <label>:2121                                    ; preds = %2116, %2110
  %2122 = phi float [ %2119, %2116 ], [ %2113, %2110 ]
  %2123 = phi float [ %2120, %2116 ], [ %2114, %2110 ]
  %2124 = call float @dx.op.unary.f32(i32 84, float %2122)  ; DerivCoarseY(value)
  %2125 = call float @dx.op.unary.f32(i32 84, float %2123)  ; DerivCoarseY(value)
  %2126 = call float @dx.op.unary.f32(i32 83, float %2122)  ; DerivCoarseX(value)
  %2127 = call float @dx.op.unary.f32(i32 83, float %2123)  ; DerivCoarseX(value)
  %2128 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2129 = extractvalue %dx.types.CBufRet.f32 %2128, 0
  %2130 = fmul fast float %2129, %2126
  %2131 = fmul fast float %2129, %2127
  %2132 = extractvalue %dx.types.CBufRet.f32 %2128, 1
  %2133 = fmul fast float %2132, %2124
  %2134 = fmul fast float %2132, %2125
  %2135 = icmp ne i32 %1416, -1
  %2136 = and i32 %2094, 65535
  %2137 = icmp eq i32 %1416, %2136
  %2138 = and i1 %2135, %2137
  br i1 %2138, label %2139, label %2157

; <label>:2139                                    ; preds = %2121
  %2140 = call float @dx.op.dot2.f32(i32 54, float %2130, float %2131, float %2130, float %2131)  ; Dot2(ax,ay,bx,by)
  %2141 = call float @dx.op.dot2.f32(i32 54, float %2133, float %2134, float %2133, float %2134)  ; Dot2(ax,ay,bx,by)
  %2142 = call float @dx.op.unary.f32(i32 24, float %2140)  ; Sqrt(value)
  %2143 = call float @dx.op.unary.f32(i32 24, float %2141)  ; Sqrt(value)
  %2144 = call float @dx.op.binary.f32(i32 35, float %2142, float %2143)  ; FMax(a,b)
  %2145 = call float @dx.op.binary.f32(i32 36, float %2142, float %2143)  ; FMin(a,b)
  %2146 = fdiv fast float %2144, %2145
  %2147 = call float @dx.op.unary.f32(i32 28, float %2146)  ; Round_pi(value)
  %2148 = call float @dx.op.binary.f32(i32 36, float %2147, float 4.000000e+00)  ; FMin(a,b)
  %2149 = fmul fast float %2144, 8.192000e+03
  %2150 = fdiv fast float %2149, %2148
  %2151 = call float @dx.op.unary.f32(i32 23, float %2150)  ; Log(value)
  %2152 = fptoui float %2151 to i32
  %2153 = shl i32 %2152, 20
  %2154 = and i32 %2153, 15728640
  %2155 = and i32 %2094, -15728641
  %2156 = or i32 %2154, %2155
  br label %2157

; <label>:2157                                    ; preds = %2139, %2121
  %2158 = phi i32 [ %2156, %2139 ], [ %2094, %2121 ]
  %2159 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2160 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1581, %dx.types.Handle %2159, float %2122, float %2123, float undef, float undef, i32 0, i32 0, i32 undef, float %2130, float %2131, float undef, float %2133, float %2134, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2161 = extractvalue %dx.types.ResRet.f32 %2160, 0
  %2162 = extractvalue %dx.types.ResRet.f32 %2160, 1
  %2163 = extractvalue %dx.types.ResRet.f32 %2160, 2
  %2164 = extractvalue %dx.types.ResRet.f32 %2160, 3
  %2165 = fmul fast float %2162, 2.000000e+00
  %2166 = fmul fast float %2164, 2.000000e+00
  %2167 = fadd fast float %2165, -1.000000e+00
  %2168 = fadd fast float %2166, -1.000000e+00
  %2169 = fmul fast float %2167, %2167
  %2170 = fcmp fast ogt float %2167, 0.000000e+00
  %2171 = fsub fast float -0.000000e+00, %2169
  %2172 = select i1 %2170, float %2169, float %2171
  %2173 = fmul fast float %2168, %2168
  %2174 = fcmp fast ogt float %2168, 0.000000e+00
  %2175 = fsub fast float -0.000000e+00, %2173
  %2176 = select i1 %2174, float %2173, float %2175
  %2177 = fadd fast float %2172, %2176
  %2178 = fmul fast float %2177, 5.000000e-01
  %2179 = fsub fast float %2172, %2176
  %2180 = fmul fast float %2179, 5.000000e-01
  %2181 = call float @dx.op.unary.f32(i32 6, float %2178)  ; FAbs(value)
  %2182 = fsub fast float 1.000000e+00, %2181
  %2183 = call float @dx.op.unary.f32(i32 6, float %2180)  ; FAbs(value)
  %2184 = fsub fast float %2182, %2183
  %2185 = call float @dx.op.dot3.f32(i32 55, float %2178, float %2180, float %2184, float %2178, float %2180, float %2184)  ; Dot3(ax,ay,az,bx,by,bz)
  %2186 = call float @dx.op.unary.f32(i32 25, float %2185)  ; Rsqrt(value)
  %2187 = fmul fast float %2178, %2186
  %2188 = fmul fast float %2180, %2186
  %2189 = call float @dx.op.unary.f32(i32 84, float %2122)  ; DerivCoarseY(value)
  %2190 = call float @dx.op.unary.f32(i32 84, float %2123)  ; DerivCoarseY(value)
  %2191 = call float @dx.op.unary.f32(i32 83, float %2122)  ; DerivCoarseX(value)
  %2192 = call float @dx.op.unary.f32(i32 83, float %2123)  ; DerivCoarseX(value)
  %2193 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2194 = extractvalue %dx.types.CBufRet.f32 %2193, 0
  %2195 = fmul fast float %2194, %2191
  %2196 = fmul fast float %2194, %2192
  %2197 = extractvalue %dx.types.CBufRet.f32 %2193, 1
  %2198 = fmul fast float %2197, %2189
  %2199 = fmul fast float %2197, %2190
  %2200 = icmp ne i32 %1415, -1
  %2201 = and i32 %2158, 65535
  %2202 = icmp eq i32 %1415, %2201
  %2203 = and i1 %2200, %2202
  br i1 %2203, label %2204, label %2222

; <label>:2204                                    ; preds = %2157
  %2205 = call float @dx.op.dot2.f32(i32 54, float %2195, float %2196, float %2195, float %2196)  ; Dot2(ax,ay,bx,by)
  %2206 = call float @dx.op.dot2.f32(i32 54, float %2198, float %2199, float %2198, float %2199)  ; Dot2(ax,ay,bx,by)
  %2207 = call float @dx.op.unary.f32(i32 24, float %2205)  ; Sqrt(value)
  %2208 = call float @dx.op.unary.f32(i32 24, float %2206)  ; Sqrt(value)
  %2209 = call float @dx.op.binary.f32(i32 35, float %2207, float %2208)  ; FMax(a,b)
  %2210 = call float @dx.op.binary.f32(i32 36, float %2207, float %2208)  ; FMin(a,b)
  %2211 = fdiv fast float %2209, %2210
  %2212 = call float @dx.op.unary.f32(i32 28, float %2211)  ; Round_pi(value)
  %2213 = call float @dx.op.binary.f32(i32 36, float %2212, float 4.000000e+00)  ; FMin(a,b)
  %2214 = fmul fast float %2209, 8.192000e+03
  %2215 = fdiv fast float %2214, %2213
  %2216 = call float @dx.op.unary.f32(i32 23, float %2215)  ; Log(value)
  %2217 = fptoui float %2216 to i32
  %2218 = shl i32 %2217, 20
  %2219 = and i32 %2218, 15728640
  %2220 = and i32 %2158, -15728641
  %2221 = or i32 %2219, %2220
  br label %2222

; <label>:2222                                    ; preds = %2204, %2157
  %2223 = phi i32 [ %2221, %2204 ], [ %2158, %2157 ]
  %2224 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2225 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1571, %dx.types.Handle %2224, float %2122, float %2123, float undef, float undef, i32 0, i32 0, i32 undef, float %2195, float %2196, float undef, float %2198, float %2199, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2226 = extractvalue %dx.types.ResRet.f32 %2225, 0
  %2227 = extractvalue %dx.types.ResRet.f32 %2225, 1
  %2228 = extractvalue %dx.types.ResRet.f32 %2225, 2
  %2229 = extractvalue %dx.types.ResRet.f32 %2225, 3
  %2230 = fsub fast float 1.000000e+00, %2229
  br i1 %2108, label %2231, label %2234, !dx.controlflow.hints !82

; <label>:2231                                    ; preds = %2222
  %2232 = fsub fast float -0.000000e+00, %2188
  %2233 = fsub fast float -0.000000e+00, %2187
  br label %2234

; <label>:2234                                    ; preds = %2231, %2222
  %2235 = phi float [ %2232, %2231 ], [ %2187, %2222 ]
  %2236 = phi float [ %2233, %2231 ], [ %2188, %2222 ]
  %2237 = fcmp fast ogt float %1318, 0.000000e+00
  br i1 %2237, label %2239, label %2238, !dx.controlflow.hints !83

; <label>:2238                                    ; preds = %2234
  br label %2239

; <label>:2239                                    ; preds = %2238, %2234
  %2240 = phi float [ %1763, %2238 ], [ 5.000000e-01, %2234 ]
  %2241 = phi float [ %1764, %2238 ], [ 5.000000e-01, %2234 ]
  %2242 = phi float [ %1765, %2238 ], [ 5.000000e-01, %2234 ]
  %2243 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1849)  ; FMin(a,b)
  br i1 %2237, label %2245, label %2244, !dx.controlflow.hints !84

; <label>:2244                                    ; preds = %2239
  br label %2245

; <label>:2245                                    ; preds = %2244, %2239
  %2246 = phi float [ %1803, %2244 ], [ 5.000000e-01, %2239 ]
  %2247 = fcmp fast ogt float %1320, 0.000000e+00
  br i1 %2247, label %2248, label %2249, !dx.controlflow.hints !85

; <label>:2248                                    ; preds = %2245
  br label %2249

; <label>:2249                                    ; preds = %2248, %2245
  %2250 = phi float [ %1844, %2248 ], [ 0.000000e+00, %2245 ]
  %2251 = fcmp fast ogt float %1332, 0.000000e+00
  br i1 %2251, label %2253, label %2252, !dx.controlflow.hints !86

; <label>:2252                                    ; preds = %2249
  br label %2253

; <label>:2253                                    ; preds = %2252, %2249
  %2254 = phi float [ 1.000000e+00, %2252 ], [ %1905, %2249 ]
  %2255 = call float @dx.op.unary.f32(i32 24, float %1968)  ; Sqrt(value)
  %2256 = call float @dx.op.unary.f32(i32 24, float %1969)  ; Sqrt(value)
  %2257 = call float @dx.op.unary.f32(i32 24, float %1970)  ; Sqrt(value)
  %2258 = fmul fast float %1327, 2.000000e+00
  %2259 = fcmp fast ogt float %1319, 0.000000e+00
  %2260 = fsub fast float 1.000000e+00, %1330
  %2261 = fadd fast float %1331, 1.000000e+00
  %2262 = fmul fast float %2261, %2260
  %2263 = fsub fast float %1331, %2262
  %2264 = fcmp fast oeq float %1331, 0.000000e+00
  %2265 = select i1 %2264, float 0x3F1A36E2E0000000, float %1331
  br i1 %2259, label %2266, label %2276, !dx.controlflow.hints !87

; <label>:2266                                    ; preds = %2253
  %2267 = fmul fast float %2254, %2250
  %2268 = fadd fast float %2263, %2267
  %2269 = call float @dx.op.unary.f32(i32 7, float %2268)  ; Saturate(value)
  %2270 = fdiv fast float %2269, %2265
  %2271 = call float @dx.op.unary.f32(i32 7, float %2270)  ; Saturate(value)
  %2272 = fmul fast float %2271, 2.000000e+00
  %2273 = fsub fast float 3.000000e+00, %2272
  %2274 = fmul fast float %2271, %2271
  %2275 = fmul fast float %2274, %2273
  br label %2286

; <label>:2276                                    ; preds = %2253
  %2277 = fadd fast float %2263, %2254
  %2278 = call float @dx.op.unary.f32(i32 7, float %2277)  ; Saturate(value)
  %2279 = fdiv fast float %2278, %2265
  %2280 = call float @dx.op.unary.f32(i32 7, float %2279)  ; Saturate(value)
  %2281 = fmul fast float %2280, 2.000000e+00
  %2282 = fsub fast float 3.000000e+00, %2281
  %2283 = fmul fast float %2280, %2280
  %2284 = fmul fast float %2283, %2250
  %2285 = fmul fast float %2284, %2282
  br label %2286

; <label>:2286                                    ; preds = %2276, %2266
  %2287 = phi float [ %2275, %2266 ], [ %2285, %2276 ]
  %2288 = fmul fast float %2258, %1903
  %2289 = fmul fast float %1328, 2.000000e+00
  %2290 = fmul fast float %1329, 2.000000e+00
  %2291 = fmul fast float %1216, 2.000000e+00
  %2292 = fmul fast float %2291, %2255
  %2293 = fmul fast float %1217, 2.000000e+00
  %2294 = fmul fast float %2293, %2256
  %2295 = fmul fast float %1218, 2.000000e+00
  %2296 = fmul fast float %2295, %2257
  %2297 = fmul fast float %2289, %1972
  %2298 = fmul fast float %2292, %2292
  %2299 = fmul fast float %2294, %2294
  %2300 = fmul fast float %2296, %2296
  %2301 = fmul fast float %1977, %2290
  %2302 = fmul fast float %1978, %2290
  %2303 = call float @dx.op.dot3.f32(i32 55, float %2301, float %2302, float 1.000000e+00, float %2301, float %2302, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2304 = call float @dx.op.unary.f32(i32 25, float %2303)  ; Rsqrt(value)
  %2305 = fsub fast float %2288, %2246
  %2306 = fmul fast float %2305, %1258
  %2307 = fmul fast float %2306, %2287
  %2308 = fadd fast float %2307, %2246
  %2309 = fsub fast float %2298, %2240
  %2310 = fsub fast float %2299, %2241
  %2311 = fsub fast float %2300, %2242
  %2312 = fmul fast float %2309, %1219
  %2313 = fmul fast float %2312, %2287
  %2314 = fmul fast float %2310, %1219
  %2315 = fmul fast float %2314, %2287
  %2316 = fmul fast float %2311, %1219
  %2317 = fmul fast float %2316, %2287
  %2318 = fadd fast float %2313, %2240
  %2319 = fadd fast float %2315, %2241
  %2320 = fadd fast float %2317, %2242
  %2321 = fadd fast float %2304, -1.000000e+00
  %2322 = fmul fast float %2287, %2301
  %2323 = fmul fast float %2322, %2304
  %2324 = fmul fast float %2287, %2302
  %2325 = fmul fast float %2324, %2304
  %2326 = fmul fast float %2321, %2287
  %2327 = fadd fast float %2326, 1.000000e+00
  %2328 = fsub fast float %2297, %1280
  %2329 = fmul fast float %2287, %2328
  %2330 = fadd fast float %2329, %1280
  %2331 = fmul fast float %1343, 2.000000e+00
  %2332 = fmul fast float %2287, %1905
  %2333 = fadd fast float %2331, -1.000000e+00
  %2334 = fadd fast float %2333, %2332
  %2335 = call float @dx.op.unary.f32(i32 7, float %2334)  ; Saturate(value)
  %2336 = fsub fast float %2034, %2335
  %2337 = call float @dx.op.unary.f32(i32 7, float %2336)  ; Saturate(value)
  %2338 = fcmp fast ogt float %1343, 0.000000e+00
  br i1 %2338, label %2340, label %2339, !dx.controlflow.hints !88

; <label>:2339                                    ; preds = %2286
  br label %2340

; <label>:2340                                    ; preds = %2339, %2286
  %2341 = phi float [ %2034, %2339 ], [ %2337, %2286 ]
  %2342 = fcmp fast ogt float %1321, 0.000000e+00
  br i1 %2342, label %2343, label %2344, !dx.controlflow.hints !85

; <label>:2343                                    ; preds = %2340
  br label %2344

; <label>:2344                                    ; preds = %2343, %2340
  %2345 = phi float [ %1845, %2343 ], [ 0.000000e+00, %2340 ]
  %2346 = fcmp fast ogt float %1342, 0.000000e+00
  br i1 %2346, label %2348, label %2347, !dx.controlflow.hints !86

; <label>:2347                                    ; preds = %2344
  br label %2348

; <label>:2348                                    ; preds = %2347, %2344
  %2349 = phi float [ 1.000000e+00, %2347 ], [ %2341, %2344 ]
  %2350 = call float @dx.op.unary.f32(i32 24, float %2097)  ; Sqrt(value)
  %2351 = call float @dx.op.unary.f32(i32 24, float %2098)  ; Sqrt(value)
  %2352 = call float @dx.op.unary.f32(i32 24, float %2099)  ; Sqrt(value)
  %2353 = fmul fast float %1337, 2.000000e+00
  %2354 = fsub fast float 1.000000e+00, %1340
  %2355 = fadd fast float %1341, 1.000000e+00
  %2356 = fmul fast float %2355, %2354
  %2357 = fsub fast float %1341, %2356
  %2358 = fcmp fast oeq float %1341, 0.000000e+00
  %2359 = select i1 %2358, float 0x3F1A36E2E0000000, float %1341
  br i1 %2259, label %2360, label %2388, !dx.controlflow.hints !87

; <label>:2360                                    ; preds = %2348
  %2361 = fmul fast float %2349, %2345
  %2362 = fmul fast float %2349, %2345
  %2363 = fmul fast float %2349, %2345
  %2364 = fadd fast float %2357, %2361
  %2365 = fadd fast float %2357, %2362
  %2366 = fadd fast float %2357, %2363
  %2367 = call float @dx.op.unary.f32(i32 7, float %2364)  ; Saturate(value)
  %2368 = call float @dx.op.unary.f32(i32 7, float %2365)  ; Saturate(value)
  %2369 = call float @dx.op.unary.f32(i32 7, float %2366)  ; Saturate(value)
  %2370 = fdiv fast float %2367, %2359
  %2371 = call float @dx.op.unary.f32(i32 7, float %2370)  ; Saturate(value)
  %2372 = fmul fast float %2371, 2.000000e+00
  %2373 = fsub fast float 3.000000e+00, %2372
  %2374 = fmul fast float %2371, %2371
  %2375 = fmul fast float %2374, %2373
  %2376 = fdiv fast float %2368, %2359
  %2377 = call float @dx.op.unary.f32(i32 7, float %2376)  ; Saturate(value)
  %2378 = fmul fast float %2377, 2.000000e+00
  %2379 = fsub fast float 3.000000e+00, %2378
  %2380 = fmul fast float %2377, %2377
  %2381 = fmul fast float %2380, %2379
  %2382 = fdiv fast float %2369, %2359
  %2383 = call float @dx.op.unary.f32(i32 7, float %2382)  ; Saturate(value)
  %2384 = fmul fast float %2383, 2.000000e+00
  %2385 = fsub fast float 3.000000e+00, %2384
  %2386 = fmul fast float %2383, %2383
  %2387 = fmul fast float %2386, %2385
  br label %2416

; <label>:2388                                    ; preds = %2348
  %2389 = fadd fast float %2357, %2349
  %2390 = fadd fast float %2357, %2349
  %2391 = fadd fast float %2357, %2349
  %2392 = call float @dx.op.unary.f32(i32 7, float %2389)  ; Saturate(value)
  %2393 = call float @dx.op.unary.f32(i32 7, float %2390)  ; Saturate(value)
  %2394 = call float @dx.op.unary.f32(i32 7, float %2391)  ; Saturate(value)
  %2395 = fdiv fast float %2392, %2359
  %2396 = call float @dx.op.unary.f32(i32 7, float %2395)  ; Saturate(value)
  %2397 = fmul fast float %2396, 2.000000e+00
  %2398 = fsub fast float 3.000000e+00, %2397
  %2399 = fdiv fast float %2393, %2359
  %2400 = call float @dx.op.unary.f32(i32 7, float %2399)  ; Saturate(value)
  %2401 = fmul fast float %2400, 2.000000e+00
  %2402 = fsub fast float 3.000000e+00, %2401
  %2403 = fdiv fast float %2394, %2359
  %2404 = call float @dx.op.unary.f32(i32 7, float %2403)  ; Saturate(value)
  %2405 = fmul fast float %2404, 2.000000e+00
  %2406 = fsub fast float 3.000000e+00, %2405
  %2407 = fmul fast float %2396, %2396
  %2408 = fmul fast float %2407, %2345
  %2409 = fmul fast float %2408, %2398
  %2410 = fmul fast float %2400, %2400
  %2411 = fmul fast float %2410, %2345
  %2412 = fmul fast float %2411, %2402
  %2413 = fmul fast float %2404, %2404
  %2414 = fmul fast float %2413, %2345
  %2415 = fmul fast float %2414, %2406
  br label %2416

; <label>:2416                                    ; preds = %2388, %2360
  %2417 = phi float [ %2375, %2360 ], [ %2409, %2388 ]
  %2418 = phi float [ %2381, %2360 ], [ %2412, %2388 ]
  %2419 = phi float [ %2387, %2360 ], [ %2415, %2388 ]
  %2420 = fmul fast float %2353, %2032
  %2421 = fmul fast float %1338, 2.000000e+00
  %2422 = fmul fast float %1339, 2.000000e+00
  %2423 = fmul fast float %1224, 2.000000e+00
  %2424 = fmul fast float %2423, %2350
  %2425 = fmul fast float %1225, 2.000000e+00
  %2426 = fmul fast float %2425, %2351
  %2427 = fmul fast float %1226, 2.000000e+00
  %2428 = fmul fast float %2427, %2352
  %2429 = fcmp fast ogt float %1345, 0.000000e+00
  br i1 %2429, label %2431, label %2430, !dx.controlflow.hints !89

; <label>:2430                                    ; preds = %2416
  br label %2431

; <label>:2431                                    ; preds = %2430, %2416
  %2432 = phi float [ 0.000000e+00, %2430 ], [ %2323, %2416 ]
  %2433 = phi float [ 0.000000e+00, %2430 ], [ %2325, %2416 ]
  %2434 = phi float [ 1.000000e+00, %2430 ], [ %2327, %2416 ]
  %2435 = fmul fast float %2421, %2101
  %2436 = fmul fast float %2424, %2424
  %2437 = fmul fast float %2426, %2426
  %2438 = fmul fast float %2428, %2428
  %2439 = fmul fast float %2106, %2422
  %2440 = fmul fast float %2107, %2422
  %2441 = fadd fast float %2432, %2439
  %2442 = fadd fast float %2433, %2440
  %2443 = call float @dx.op.dot3.f32(i32 55, float %2441, float %2442, float %2434, float %2441, float %2442, float %2434)  ; Dot3(ax,ay,az,bx,by,bz)
  %2444 = call float @dx.op.unary.f32(i32 25, float %2443)  ; Rsqrt(value)
  %2445 = fmul fast float %2444, %2441
  %2446 = fmul fast float %2444, %2442
  %2447 = fmul fast float %2444, %2434
  %2448 = fsub fast float %2420, %2308
  %2449 = fmul fast float %2448, %1259
  %2450 = fmul fast float %2449, %2417
  %2451 = fadd fast float %2450, %2308
  %2452 = fsub fast float %2436, %2318
  %2453 = fsub fast float %2437, %2319
  %2454 = fsub fast float %2438, %2320
  %2455 = fmul fast float %2452, %1227
  %2456 = fmul fast float %2455, %2417
  %2457 = fmul fast float %2453, %1227
  %2458 = fmul fast float %2457, %2418
  %2459 = fmul fast float %2454, %1227
  %2460 = fmul fast float %2459, %2419
  %2461 = fadd fast float %2456, %2318
  %2462 = fadd fast float %2458, %2319
  %2463 = fadd fast float %2460, %2320
  %2464 = fsub fast float %2445, %2323
  %2465 = fsub fast float %2446, %2325
  %2466 = fsub fast float %2447, %2327
  %2467 = fmul fast float %2464, %2417
  %2468 = fmul fast float %2465, %2418
  %2469 = fmul fast float %2466, %2419
  %2470 = fadd fast float %2467, %2323
  %2471 = fadd fast float %2468, %2325
  %2472 = fadd fast float %2469, %2327
  %2473 = fsub fast float %2435, %2330
  %2474 = fmul fast float %2417, %2473
  %2475 = fadd fast float %2474, %2330
  %2476 = fcmp fast ogt float %1359, 0.000000e+00
  br i1 %2476, label %2478, label %2477, !dx.controlflow.hints !80

; <label>:2477                                    ; preds = %2431
  br label %2478

; <label>:2478                                    ; preds = %2477, %2431
  %2479 = phi float [ %1655, %2477 ], [ %1656, %2431 ]
  %2480 = phi float [ %1656, %2477 ], [ %1655, %2431 ]
  %2481 = fmul fast float %2479, %1358
  %2482 = fmul fast float %2480, %1358
  %2483 = fcmp fast ogt float %1360, 0.000000e+00
  br i1 %2483, label %2484, label %2489, !dx.controlflow.hints !81

; <label>:2484                                    ; preds = %2478
  %2485 = fmul fast float %2481, %1236
  %2486 = fmul fast float %2482, %1237
  %2487 = fadd fast float %2485, %1238
  %2488 = fadd fast float %2486, %1239
  br label %2489

; <label>:2489                                    ; preds = %2484, %2478
  %2490 = phi float [ %2487, %2484 ], [ %2481, %2478 ]
  %2491 = phi float [ %2488, %2484 ], [ %2482, %2478 ]
  %2492 = call float @dx.op.unary.f32(i32 84, float %2490)  ; DerivCoarseY(value)
  %2493 = call float @dx.op.unary.f32(i32 84, float %2491)  ; DerivCoarseY(value)
  %2494 = call float @dx.op.unary.f32(i32 83, float %2490)  ; DerivCoarseX(value)
  %2495 = call float @dx.op.unary.f32(i32 83, float %2491)  ; DerivCoarseX(value)
  %2496 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2497 = extractvalue %dx.types.CBufRet.f32 %2496, 0
  %2498 = fmul fast float %2497, %2494
  %2499 = fmul fast float %2497, %2495
  %2500 = extractvalue %dx.types.CBufRet.f32 %2496, 1
  %2501 = fmul fast float %2500, %2492
  %2502 = fmul fast float %2500, %2493
  %2503 = icmp ne i32 %1420, -1
  %2504 = and i32 %2223, 65535
  %2505 = icmp eq i32 %1420, %2504
  %2506 = and i1 %2503, %2505
  br i1 %2506, label %2507, label %2525

; <label>:2507                                    ; preds = %2489
  %2508 = call float @dx.op.dot2.f32(i32 54, float %2498, float %2499, float %2498, float %2499)  ; Dot2(ax,ay,bx,by)
  %2509 = call float @dx.op.dot2.f32(i32 54, float %2501, float %2502, float %2501, float %2502)  ; Dot2(ax,ay,bx,by)
  %2510 = call float @dx.op.unary.f32(i32 24, float %2508)  ; Sqrt(value)
  %2511 = call float @dx.op.unary.f32(i32 24, float %2509)  ; Sqrt(value)
  %2512 = call float @dx.op.binary.f32(i32 35, float %2510, float %2511)  ; FMax(a,b)
  %2513 = call float @dx.op.binary.f32(i32 36, float %2510, float %2511)  ; FMin(a,b)
  %2514 = fdiv fast float %2512, %2513
  %2515 = call float @dx.op.unary.f32(i32 28, float %2514)  ; Round_pi(value)
  %2516 = call float @dx.op.binary.f32(i32 36, float %2515, float 4.000000e+00)  ; FMin(a,b)
  %2517 = fmul fast float %2512, 8.192000e+03
  %2518 = fdiv fast float %2517, %2516
  %2519 = call float @dx.op.unary.f32(i32 23, float %2518)  ; Log(value)
  %2520 = fptoui float %2519 to i32
  %2521 = shl i32 %2520, 20
  %2522 = and i32 %2521, 15728640
  %2523 = and i32 %2223, -15728641
  %2524 = or i32 %2522, %2523
  br label %2525

; <label>:2525                                    ; preds = %2507, %2489
  %2526 = phi i32 [ %2524, %2507 ], [ %2223, %2489 ]
  %2527 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2528 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1601, %dx.types.Handle %2527, float %2490, float %2491, float undef, float undef, i32 0, i32 0, i32 undef, float %2498, float %2499, float undef, float %2501, float %2502, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2529 = extractvalue %dx.types.ResRet.f32 %2528, 0
  %2530 = extractvalue %dx.types.ResRet.f32 %2528, 1
  %2531 = extractvalue %dx.types.ResRet.f32 %2528, 2
  %2532 = extractvalue %dx.types.ResRet.f32 %2528, 3
  %2533 = fmul fast float %2530, 2.000000e+00
  %2534 = fmul fast float %2532, 2.000000e+00
  %2535 = fadd fast float %2533, -1.000000e+00
  %2536 = fadd fast float %2534, -1.000000e+00
  %2537 = fmul fast float %2535, %2535
  %2538 = fcmp fast ogt float %2535, 0.000000e+00
  %2539 = fsub fast float -0.000000e+00, %2537
  %2540 = select i1 %2538, float %2537, float %2539
  %2541 = fmul fast float %2536, %2536
  %2542 = fcmp fast ogt float %2536, 0.000000e+00
  %2543 = fsub fast float -0.000000e+00, %2541
  %2544 = select i1 %2542, float %2541, float %2543
  %2545 = fadd fast float %2540, %2544
  %2546 = fmul fast float %2545, 5.000000e-01
  %2547 = fsub fast float %2540, %2544
  %2548 = fmul fast float %2547, 5.000000e-01
  %2549 = call float @dx.op.unary.f32(i32 6, float %2546)  ; FAbs(value)
  %2550 = fsub fast float 1.000000e+00, %2549
  %2551 = call float @dx.op.unary.f32(i32 6, float %2548)  ; FAbs(value)
  %2552 = fsub fast float %2550, %2551
  %2553 = call float @dx.op.dot3.f32(i32 55, float %2546, float %2548, float %2552, float %2546, float %2548, float %2552)  ; Dot3(ax,ay,az,bx,by,bz)
  %2554 = call float @dx.op.unary.f32(i32 25, float %2553)  ; Rsqrt(value)
  %2555 = fmul fast float %2546, %2554
  %2556 = fmul fast float %2548, %2554
  %2557 = call float @dx.op.unary.f32(i32 84, float %2490)  ; DerivCoarseY(value)
  %2558 = call float @dx.op.unary.f32(i32 84, float %2491)  ; DerivCoarseY(value)
  %2559 = call float @dx.op.unary.f32(i32 83, float %2490)  ; DerivCoarseX(value)
  %2560 = call float @dx.op.unary.f32(i32 83, float %2491)  ; DerivCoarseX(value)
  %2561 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2562 = extractvalue %dx.types.CBufRet.f32 %2561, 0
  %2563 = fmul fast float %2562, %2559
  %2564 = fmul fast float %2562, %2560
  %2565 = extractvalue %dx.types.CBufRet.f32 %2561, 1
  %2566 = fmul fast float %2565, %2557
  %2567 = fmul fast float %2565, %2558
  %2568 = icmp ne i32 %1419, -1
  %2569 = and i32 %2526, 65535
  %2570 = icmp eq i32 %1419, %2569
  %2571 = and i1 %2568, %2570
  br i1 %2571, label %2572, label %2590

; <label>:2572                                    ; preds = %2525
  %2573 = call float @dx.op.dot2.f32(i32 54, float %2563, float %2564, float %2563, float %2564)  ; Dot2(ax,ay,bx,by)
  %2574 = call float @dx.op.dot2.f32(i32 54, float %2566, float %2567, float %2566, float %2567)  ; Dot2(ax,ay,bx,by)
  %2575 = call float @dx.op.unary.f32(i32 24, float %2573)  ; Sqrt(value)
  %2576 = call float @dx.op.unary.f32(i32 24, float %2574)  ; Sqrt(value)
  %2577 = call float @dx.op.binary.f32(i32 35, float %2575, float %2576)  ; FMax(a,b)
  %2578 = call float @dx.op.binary.f32(i32 36, float %2575, float %2576)  ; FMin(a,b)
  %2579 = fdiv fast float %2577, %2578
  %2580 = call float @dx.op.unary.f32(i32 28, float %2579)  ; Round_pi(value)
  %2581 = call float @dx.op.binary.f32(i32 36, float %2580, float 4.000000e+00)  ; FMin(a,b)
  %2582 = fmul fast float %2577, 8.192000e+03
  %2583 = fdiv fast float %2582, %2581
  %2584 = call float @dx.op.unary.f32(i32 23, float %2583)  ; Log(value)
  %2585 = fptoui float %2584 to i32
  %2586 = shl i32 %2585, 20
  %2587 = and i32 %2586, 15728640
  %2588 = and i32 %2526, -15728641
  %2589 = or i32 %2587, %2588
  br label %2590

; <label>:2590                                    ; preds = %2572, %2525
  %2591 = phi i32 [ %2589, %2572 ], [ %2526, %2525 ]
  %2592 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2593 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1591, %dx.types.Handle %2592, float %2490, float %2491, float undef, float undef, i32 0, i32 0, i32 undef, float %2563, float %2564, float undef, float %2566, float %2567, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2594 = extractvalue %dx.types.ResRet.f32 %2593, 0
  %2595 = extractvalue %dx.types.ResRet.f32 %2593, 1
  %2596 = extractvalue %dx.types.ResRet.f32 %2593, 2
  %2597 = extractvalue %dx.types.ResRet.f32 %2593, 3
  %2598 = fsub fast float 1.000000e+00, %2597
  br i1 %2476, label %2599, label %2602, !dx.controlflow.hints !82

; <label>:2599                                    ; preds = %2590
  %2600 = fsub fast float -0.000000e+00, %2556
  %2601 = fsub fast float -0.000000e+00, %2555
  br label %2602

; <label>:2602                                    ; preds = %2599, %2590
  %2603 = phi float [ %2600, %2599 ], [ %2555, %2590 ]
  %2604 = phi float [ %2601, %2599 ], [ %2556, %2590 ]
  %2605 = call float @dx.op.unary.f32(i32 84, float %1655)  ; DerivCoarseY(value)
  %2606 = call float @dx.op.unary.f32(i32 84, float %1656)  ; DerivCoarseY(value)
  %2607 = call float @dx.op.unary.f32(i32 83, float %1655)  ; DerivCoarseX(value)
  %2608 = call float @dx.op.unary.f32(i32 83, float %1656)  ; DerivCoarseX(value)
  %2609 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2610 = extractvalue %dx.types.CBufRet.f32 %2609, 0
  %2611 = fmul fast float %2610, %2607
  %2612 = fmul fast float %2610, %2608
  %2613 = extractvalue %dx.types.CBufRet.f32 %2609, 1
  %2614 = fmul fast float %2613, %2605
  %2615 = fmul fast float %2613, %2606
  %2616 = icmp ne i32 %1402, -1
  %2617 = and i32 %2591, 65535
  %2618 = icmp eq i32 %1402, %2617
  %2619 = and i1 %2616, %2618
  br i1 %2619, label %2620, label %2638

; <label>:2620                                    ; preds = %2602
  %2621 = call float @dx.op.dot2.f32(i32 54, float %2611, float %2612, float %2611, float %2612)  ; Dot2(ax,ay,bx,by)
  %2622 = call float @dx.op.dot2.f32(i32 54, float %2614, float %2615, float %2614, float %2615)  ; Dot2(ax,ay,bx,by)
  %2623 = call float @dx.op.unary.f32(i32 24, float %2621)  ; Sqrt(value)
  %2624 = call float @dx.op.unary.f32(i32 24, float %2622)  ; Sqrt(value)
  %2625 = call float @dx.op.binary.f32(i32 35, float %2623, float %2624)  ; FMax(a,b)
  %2626 = call float @dx.op.binary.f32(i32 36, float %2623, float %2624)  ; FMin(a,b)
  %2627 = fdiv fast float %2625, %2626
  %2628 = call float @dx.op.unary.f32(i32 28, float %2627)  ; Round_pi(value)
  %2629 = call float @dx.op.binary.f32(i32 36, float %2628, float 4.000000e+00)  ; FMin(a,b)
  %2630 = fmul fast float %2625, 8.192000e+03
  %2631 = fdiv fast float %2630, %2629
  %2632 = call float @dx.op.unary.f32(i32 23, float %2631)  ; Log(value)
  %2633 = fptoui float %2632 to i32
  %2634 = shl i32 %2633, 20
  %2635 = and i32 %2634, 15728640
  %2636 = and i32 %2591, -15728641
  %2637 = or i32 %2635, %2636
  br label %2638

; <label>:2638                                    ; preds = %2620, %2602
  %2639 = phi i32 [ %2637, %2620 ], [ %2591, %2602 ]
  %2640 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %2641 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1481, %dx.types.Handle %2640, float %1655, float %1656, float undef, float undef, i32 0, i32 0, i32 undef, float %2611, float %2612, float undef, float %2614, float %2615, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2642 = extractvalue %dx.types.ResRet.f32 %2641, 0
  %2643 = extractvalue %dx.types.ResRet.f32 %2641, 1
  %2644 = extractvalue %dx.types.ResRet.f32 %2641, 2
  %2645 = fmul fast float %1355, 2.000000e+00
  %2646 = fsub fast float %2034, %2332
  %2647 = fmul fast float %2417, %2646
  %2648 = fadd fast float %2647, %2332
  %2649 = fadd fast float %2645, -1.000000e+00
  %2650 = fadd fast float %2649, %2648
  %2651 = fadd fast float %2649, %2332
  %2652 = fadd fast float %2651, %2647
  %2653 = call float @dx.op.unary.f32(i32 7, float %2650)  ; Saturate(value)
  %2654 = call float @dx.op.unary.f32(i32 7, float %2652)  ; Saturate(value)
  %2655 = fsub fast float %2163, %2653
  %2656 = fsub fast float %2163, %2654
  %2657 = call float @dx.op.unary.f32(i32 7, float %2655)  ; Saturate(value)
  %2658 = call float @dx.op.unary.f32(i32 7, float %2656)  ; Saturate(value)
  %2659 = fcmp fast ogt float %1355, 0.000000e+00
  br i1 %2659, label %2661, label %2660, !dx.controlflow.hints !88

; <label>:2660                                    ; preds = %2638
  br label %2661

; <label>:2661                                    ; preds = %2660, %2638
  %2662 = phi float [ %2163, %2660 ], [ %2657, %2638 ]
  %2663 = phi float [ %2163, %2660 ], [ %2658, %2638 ]
  %2664 = fcmp fast ogt float %1322, 0.000000e+00
  br i1 %2664, label %2665, label %2666, !dx.controlflow.hints !85

; <label>:2665                                    ; preds = %2661
  br label %2666

; <label>:2666                                    ; preds = %2665, %2661
  %2667 = phi float [ %1846, %2665 ], [ 0.000000e+00, %2661 ]
  %2668 = fcmp fast ogt float %1354, 0.000000e+00
  br i1 %2668, label %2670, label %2669, !dx.controlflow.hints !86

; <label>:2669                                    ; preds = %2666
  br label %2670

; <label>:2670                                    ; preds = %2669, %2666
  %2671 = phi float [ 1.000000e+00, %2669 ], [ %2662, %2666 ]
  %2672 = phi float [ 1.000000e+00, %2669 ], [ %2663, %2666 ]
  %2673 = call float @dx.op.unary.f32(i32 24, float %2226)  ; Sqrt(value)
  %2674 = call float @dx.op.unary.f32(i32 24, float %2227)  ; Sqrt(value)
  %2675 = call float @dx.op.unary.f32(i32 24, float %2228)  ; Sqrt(value)
  %2676 = fmul fast float %1349, 2.000000e+00
  %2677 = fsub fast float 1.000000e+00, %1352
  %2678 = fadd fast float %1353, 1.000000e+00
  %2679 = fmul fast float %2678, %2677
  %2680 = fsub fast float %1353, %2679
  %2681 = fcmp fast oeq float %1353, 0.000000e+00
  %2682 = select i1 %2681, float 0x3F1A36E2E0000000, float %1353
  br i1 %2259, label %2683, label %2711, !dx.controlflow.hints !87

; <label>:2683                                    ; preds = %2670
  %2684 = fmul fast float %2671, %2667
  %2685 = fmul fast float %2672, %2667
  %2686 = fmul fast float %2672, %2667
  %2687 = fadd fast float %2680, %2684
  %2688 = fadd fast float %2680, %2685
  %2689 = fadd fast float %2680, %2686
  %2690 = call float @dx.op.unary.f32(i32 7, float %2687)  ; Saturate(value)
  %2691 = call float @dx.op.unary.f32(i32 7, float %2688)  ; Saturate(value)
  %2692 = call float @dx.op.unary.f32(i32 7, float %2689)  ; Saturate(value)
  %2693 = fdiv fast float %2690, %2682
  %2694 = call float @dx.op.unary.f32(i32 7, float %2693)  ; Saturate(value)
  %2695 = fmul fast float %2694, 2.000000e+00
  %2696 = fsub fast float 3.000000e+00, %2695
  %2697 = fmul fast float %2694, %2694
  %2698 = fmul fast float %2697, %2696
  %2699 = fdiv fast float %2691, %2682
  %2700 = call float @dx.op.unary.f32(i32 7, float %2699)  ; Saturate(value)
  %2701 = fmul fast float %2700, 2.000000e+00
  %2702 = fsub fast float 3.000000e+00, %2701
  %2703 = fmul fast float %2700, %2700
  %2704 = fmul fast float %2703, %2702
  %2705 = fdiv fast float %2692, %2682
  %2706 = call float @dx.op.unary.f32(i32 7, float %2705)  ; Saturate(value)
  %2707 = fmul fast float %2706, 2.000000e+00
  %2708 = fsub fast float 3.000000e+00, %2707
  %2709 = fmul fast float %2706, %2706
  %2710 = fmul fast float %2709, %2708
  br label %2739

; <label>:2711                                    ; preds = %2670
  %2712 = fadd fast float %2680, %2671
  %2713 = fadd fast float %2680, %2672
  %2714 = fadd fast float %2680, %2672
  %2715 = call float @dx.op.unary.f32(i32 7, float %2712)  ; Saturate(value)
  %2716 = call float @dx.op.unary.f32(i32 7, float %2713)  ; Saturate(value)
  %2717 = call float @dx.op.unary.f32(i32 7, float %2714)  ; Saturate(value)
  %2718 = fdiv fast float %2715, %2682
  %2719 = call float @dx.op.unary.f32(i32 7, float %2718)  ; Saturate(value)
  %2720 = fmul fast float %2719, 2.000000e+00
  %2721 = fsub fast float 3.000000e+00, %2720
  %2722 = fdiv fast float %2716, %2682
  %2723 = call float @dx.op.unary.f32(i32 7, float %2722)  ; Saturate(value)
  %2724 = fmul fast float %2723, 2.000000e+00
  %2725 = fsub fast float 3.000000e+00, %2724
  %2726 = fdiv fast float %2717, %2682
  %2727 = call float @dx.op.unary.f32(i32 7, float %2726)  ; Saturate(value)
  %2728 = fmul fast float %2727, 2.000000e+00
  %2729 = fsub fast float 3.000000e+00, %2728
  %2730 = fmul fast float %2719, %2719
  %2731 = fmul fast float %2730, %2667
  %2732 = fmul fast float %2731, %2721
  %2733 = fmul fast float %2723, %2723
  %2734 = fmul fast float %2733, %2667
  %2735 = fmul fast float %2734, %2725
  %2736 = fmul fast float %2727, %2727
  %2737 = fmul fast float %2736, %2667
  %2738 = fmul fast float %2737, %2729
  br label %2739

; <label>:2739                                    ; preds = %2711, %2683
  %2740 = phi float [ %2698, %2683 ], [ %2732, %2711 ]
  %2741 = phi float [ %2704, %2683 ], [ %2735, %2711 ]
  %2742 = phi float [ %2710, %2683 ], [ %2738, %2711 ]
  %2743 = fmul fast float %2676, %2161
  %2744 = fmul fast float %1350, 2.000000e+00
  %2745 = fmul fast float %1351, 2.000000e+00
  %2746 = fmul fast float %1232, 2.000000e+00
  %2747 = fmul fast float %2746, %2673
  %2748 = fmul fast float %1233, 2.000000e+00
  %2749 = fmul fast float %2748, %2674
  %2750 = fmul fast float %1234, 2.000000e+00
  %2751 = fmul fast float %2750, %2675
  %2752 = fcmp fast ogt float %1357, 0.000000e+00
  br i1 %2752, label %2754, label %2753, !dx.controlflow.hints !89

; <label>:2753                                    ; preds = %2739
  br label %2754

; <label>:2754                                    ; preds = %2753, %2739
  %2755 = phi float [ 0.000000e+00, %2753 ], [ %2470, %2739 ]
  %2756 = phi float [ 0.000000e+00, %2753 ], [ %2471, %2739 ]
  %2757 = phi float [ 1.000000e+00, %2753 ], [ %2472, %2739 ]
  %2758 = fmul fast float %2744, %2230
  %2759 = fmul fast float %2747, %2747
  %2760 = fmul fast float %2749, %2749
  %2761 = fmul fast float %2751, %2751
  %2762 = fmul fast float %2235, %2745
  %2763 = fmul fast float %2236, %2745
  %2764 = fadd fast float %2755, %2762
  %2765 = fadd fast float %2756, %2763
  %2766 = call float @dx.op.dot3.f32(i32 55, float %2764, float %2765, float %2757, float %2764, float %2765, float %2757)  ; Dot3(ax,ay,az,bx,by,bz)
  %2767 = call float @dx.op.unary.f32(i32 25, float %2766)  ; Rsqrt(value)
  %2768 = fmul fast float %2767, %2764
  %2769 = fmul fast float %2767, %2765
  %2770 = fmul fast float %2767, %2757
  %2771 = fsub fast float %2743, %2451
  %2772 = fmul fast float %2771, %1260
  %2773 = fmul fast float %2772, %2740
  %2774 = fadd fast float %2773, %2451
  %2775 = fsub fast float %2759, %2461
  %2776 = fsub fast float %2760, %2462
  %2777 = fsub fast float %2761, %2463
  %2778 = fmul fast float %2775, %1235
  %2779 = fmul fast float %2778, %2740
  %2780 = fmul fast float %2776, %1235
  %2781 = fmul fast float %2780, %2741
  %2782 = fmul fast float %2777, %1235
  %2783 = fmul fast float %2782, %2742
  %2784 = fadd fast float %2779, %2461
  %2785 = fadd fast float %2781, %2462
  %2786 = fadd fast float %2783, %2463
  %2787 = fsub fast float %2768, %2470
  %2788 = fsub fast float %2769, %2471
  %2789 = fsub fast float %2770, %2472
  %2790 = fmul fast float %2787, %2740
  %2791 = fmul fast float %2788, %2741
  %2792 = fmul fast float %2789, %2742
  %2793 = fadd fast float %2790, %2470
  %2794 = fadd fast float %2791, %2471
  %2795 = fadd fast float %2792, %2472
  %2796 = fsub fast float %2758, %2475
  %2797 = fmul fast float %2740, %2796
  %2798 = fadd fast float %2797, %2475
  %2799 = fsub fast float 1.000000e+00, %2243
  %2800 = uitofp i32 %166 to float
  %2801 = fptoui float %2800 to i32
  %2802 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %2803 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2802, i32 %2801, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2804 = extractvalue %dx.types.ResRet.i32 %2803, 0
  %2805 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2806 = extractvalue %dx.types.CBufRet.f32 %2805, 2
  %2807 = fptoui float %2806 to i32
  %2808 = icmp eq i32 %2804, 0
  %2809 = icmp uge i32 %2804, %2807
  %2810 = or i1 %2808, %2809
  br i1 %2810, label %2817, label %2811

; <label>:2811                                    ; preds = %2754
  %2812 = extractvalue %dx.types.CBufRet.f32 %2805, 1
  %2813 = fptosi float %2812 to i32
  %2814 = shl i32 %2804, 2
  %2815 = mul i32 %2814, %2813
  %2816 = uitofp i32 %2815 to float
  br label %2817

; <label>:2817                                    ; preds = %2811, %2754
  %2818 = phi float [ %2816, %2811 ], [ 0.000000e+00, %2754 ]
  %2819 = call float @dx.op.binary.f32(i32 35, float %2287, float %2417)  ; FMax(a,b)
  %2820 = call float @dx.op.binary.f32(i32 35, float %2287, float %2418)  ; FMax(a,b)
  %2821 = call float @dx.op.binary.f32(i32 35, float %2287, float %2419)  ; FMax(a,b)
  %2822 = call float @dx.op.binary.f32(i32 35, float %2740, float 0.000000e+00)  ; FMax(a,b)
  %2823 = call float @dx.op.binary.f32(i32 35, float %2741, float 0.000000e+00)  ; FMax(a,b)
  %2824 = call float @dx.op.binary.f32(i32 35, float %2742, float 0.000000e+00)  ; FMax(a,b)
  %2825 = call float @dx.op.binary.f32(i32 35, float %2822, float %2819)  ; FMax(a,b)
  %2826 = call float @dx.op.binary.f32(i32 35, float %2823, float %2820)  ; FMax(a,b)
  %2827 = call float @dx.op.binary.f32(i32 35, float %2824, float %2821)  ; FMax(a,b)
  %2828 = fmul fast float %2799, %1285
  %2829 = fmul fast float %1803, 2.000000e+00
  %2830 = fmul fast float %2829, %2774
  %2831 = select i1 %2237, float %2830, float %2774
  %2832 = fsub fast float %2831, %1803
  %2833 = fmul fast float %2825, %2832
  %2834 = fadd fast float %2833, %1803
  %2835 = fmul fast float %1280, 2.000000e+00
  %2836 = fmul fast float %2835, %2798
  %2837 = select i1 %2237, float %2836, float %2798
  %2838 = fsub fast float %2837, %1280
  %2839 = fmul fast float %2825, %2838
  %2840 = fadd fast float %2839, %1280
  %2841 = fmul fast float %1763, 2.000000e+00
  %2842 = fmul fast float %2841, %2784
  %2843 = fmul fast float %1764, 2.000000e+00
  %2844 = fmul fast float %2843, %2785
  %2845 = fmul fast float %1765, 2.000000e+00
  %2846 = fmul fast float %2845, %2786
  %2847 = select i1 %2237, float %2842, float %2784
  %2848 = select i1 %2237, float %2844, float %2785
  %2849 = select i1 %2237, float %2846, float %2786
  %2850 = fsub fast float %2847, %1763
  %2851 = fsub fast float %2848, %1764
  %2852 = fsub fast float %2849, %1765
  %2853 = fmul fast float %2825, %2850
  %2854 = fmul fast float %2826, %2851
  %2855 = fmul fast float %2827, %2852
  %2856 = fadd fast float %2853, %1763
  %2857 = fadd fast float %2854, %1764
  %2858 = fadd fast float %2855, %1765
  %2859 = fmul fast float %1367, 2.000000e+00
  %2860 = fsub fast float %2163, %2648
  %2861 = fmul fast float %2740, %2860
  %2862 = fadd fast float %2859, -1.000000e+00
  %2863 = fadd fast float %2862, %2648
  %2864 = fadd fast float %2863, %2861
  %2865 = call float @dx.op.unary.f32(i32 7, float %2864)  ; Saturate(value)
  %2866 = fsub fast float %2531, %2865
  %2867 = call float @dx.op.unary.f32(i32 7, float %2866)  ; Saturate(value)
  %2868 = fcmp fast ogt float %1367, 0.000000e+00
  br i1 %2868, label %2870, label %2869, !dx.controlflow.hints !88

; <label>:2869                                    ; preds = %2817
  br label %2870

; <label>:2870                                    ; preds = %2869, %2817
  %2871 = phi float [ %2531, %2869 ], [ %2867, %2817 ]
  %2872 = fcmp fast ogt float %1323, 0.000000e+00
  br i1 %2872, label %2873, label %2874, !dx.controlflow.hints !85

; <label>:2873                                    ; preds = %2870
  br label %2874

; <label>:2874                                    ; preds = %2873, %2870
  %2875 = phi float [ %1847, %2873 ], [ 0.000000e+00, %2870 ]
  %2876 = fcmp fast ogt float %1366, 0.000000e+00
  br i1 %2876, label %2878, label %2877, !dx.controlflow.hints !86

; <label>:2877                                    ; preds = %2874
  br label %2878

; <label>:2878                                    ; preds = %2877, %2874
  %2879 = phi float [ 1.000000e+00, %2877 ], [ %2871, %2874 ]
  %2880 = call float @dx.op.unary.f32(i32 24, float %2594)  ; Sqrt(value)
  %2881 = call float @dx.op.unary.f32(i32 24, float %2595)  ; Sqrt(value)
  %2882 = call float @dx.op.unary.f32(i32 24, float %2596)  ; Sqrt(value)
  %2883 = fmul fast float %1361, 2.000000e+00
  %2884 = fsub fast float 1.000000e+00, %1364
  %2885 = fadd fast float %1365, 1.000000e+00
  %2886 = fmul fast float %2885, %2884
  %2887 = fsub fast float %1365, %2886
  %2888 = fcmp fast oeq float %1365, 0.000000e+00
  %2889 = select i1 %2888, float 0x3F1A36E2E0000000, float %1365
  br i1 %2259, label %2890, label %2927, !dx.controlflow.hints !87

; <label>:2890                                    ; preds = %2878
  %2891 = fmul fast float %2879, %2875
  %2892 = fmul fast float %2879, %2875
  %2893 = fmul fast float %2879, %2875
  %2894 = fmul fast float %2879, %2875
  %2895 = fadd fast float %2887, %2891
  %2896 = fadd fast float %2887, %2892
  %2897 = fadd fast float %2887, %2893
  %2898 = fadd fast float %2887, %2894
  %2899 = call float @dx.op.unary.f32(i32 7, float %2895)  ; Saturate(value)
  %2900 = call float @dx.op.unary.f32(i32 7, float %2896)  ; Saturate(value)
  %2901 = call float @dx.op.unary.f32(i32 7, float %2897)  ; Saturate(value)
  %2902 = call float @dx.op.unary.f32(i32 7, float %2898)  ; Saturate(value)
  %2903 = fdiv fast float %2899, %2889
  %2904 = call float @dx.op.unary.f32(i32 7, float %2903)  ; Saturate(value)
  %2905 = fmul fast float %2904, 2.000000e+00
  %2906 = fsub fast float 3.000000e+00, %2905
  %2907 = fmul fast float %2904, %2904
  %2908 = fmul fast float %2907, %2906
  %2909 = fdiv fast float %2900, %2889
  %2910 = call float @dx.op.unary.f32(i32 7, float %2909)  ; Saturate(value)
  %2911 = fmul fast float %2910, 2.000000e+00
  %2912 = fsub fast float 3.000000e+00, %2911
  %2913 = fmul fast float %2910, %2910
  %2914 = fmul fast float %2913, %2912
  %2915 = fdiv fast float %2901, %2889
  %2916 = call float @dx.op.unary.f32(i32 7, float %2915)  ; Saturate(value)
  %2917 = fmul fast float %2916, 2.000000e+00
  %2918 = fsub fast float 3.000000e+00, %2917
  %2919 = fmul fast float %2916, %2916
  %2920 = fmul fast float %2919, %2918
  %2921 = fdiv fast float %2902, %2889
  %2922 = call float @dx.op.unary.f32(i32 7, float %2921)  ; Saturate(value)
  %2923 = fmul fast float %2922, 2.000000e+00
  %2924 = fsub fast float 3.000000e+00, %2923
  %2925 = fmul fast float %2922, %2922
  %2926 = fmul fast float %2925, %2924
  br label %2964

; <label>:2927                                    ; preds = %2878
  %2928 = fadd fast float %2887, %2879
  %2929 = fadd fast float %2887, %2879
  %2930 = fadd fast float %2887, %2879
  %2931 = fadd fast float %2887, %2879
  %2932 = call float @dx.op.unary.f32(i32 7, float %2928)  ; Saturate(value)
  %2933 = call float @dx.op.unary.f32(i32 7, float %2929)  ; Saturate(value)
  %2934 = call float @dx.op.unary.f32(i32 7, float %2930)  ; Saturate(value)
  %2935 = call float @dx.op.unary.f32(i32 7, float %2931)  ; Saturate(value)
  %2936 = fdiv fast float %2932, %2889
  %2937 = call float @dx.op.unary.f32(i32 7, float %2936)  ; Saturate(value)
  %2938 = fmul fast float %2937, 2.000000e+00
  %2939 = fsub fast float 3.000000e+00, %2938
  %2940 = fdiv fast float %2933, %2889
  %2941 = call float @dx.op.unary.f32(i32 7, float %2940)  ; Saturate(value)
  %2942 = fmul fast float %2941, 2.000000e+00
  %2943 = fsub fast float 3.000000e+00, %2942
  %2944 = fdiv fast float %2934, %2889
  %2945 = call float @dx.op.unary.f32(i32 7, float %2944)  ; Saturate(value)
  %2946 = fmul fast float %2945, 2.000000e+00
  %2947 = fsub fast float 3.000000e+00, %2946
  %2948 = fdiv fast float %2935, %2889
  %2949 = call float @dx.op.unary.f32(i32 7, float %2948)  ; Saturate(value)
  %2950 = fmul fast float %2949, 2.000000e+00
  %2951 = fsub fast float 3.000000e+00, %2950
  %2952 = fmul fast float %2937, %2937
  %2953 = fmul fast float %2952, %2875
  %2954 = fmul fast float %2953, %2939
  %2955 = fmul fast float %2941, %2941
  %2956 = fmul fast float %2955, %2875
  %2957 = fmul fast float %2956, %2943
  %2958 = fmul fast float %2945, %2945
  %2959 = fmul fast float %2958, %2875
  %2960 = fmul fast float %2959, %2947
  %2961 = fmul fast float %2949, %2949
  %2962 = fmul fast float %2961, %2875
  %2963 = fmul fast float %2962, %2951
  br label %2964

; <label>:2964                                    ; preds = %2927, %2890
  %2965 = phi float [ %2908, %2890 ], [ %2954, %2927 ]
  %2966 = phi float [ %2914, %2890 ], [ %2957, %2927 ]
  %2967 = phi float [ %2920, %2890 ], [ %2960, %2927 ]
  %2968 = phi float [ %2926, %2890 ], [ %2963, %2927 ]
  %2969 = fmul fast float %2883, %2529
  %2970 = fmul fast float %1362, 2.000000e+00
  %2971 = fmul fast float %1363, 2.000000e+00
  %2972 = fmul fast float %1240, 2.000000e+00
  %2973 = fmul fast float %2972, %2880
  %2974 = fmul fast float %1241, 2.000000e+00
  %2975 = fmul fast float %2974, %2881
  %2976 = fmul fast float %1242, 2.000000e+00
  %2977 = fmul fast float %2976, %2882
  %2978 = fcmp fast ogt float %1369, 0.000000e+00
  br i1 %2978, label %2980, label %2979, !dx.controlflow.hints !89

; <label>:2979                                    ; preds = %2964
  br label %2980

; <label>:2980                                    ; preds = %2979, %2964
  %2981 = phi float [ 0.000000e+00, %2979 ], [ %2793, %2964 ]
  %2982 = phi float [ 0.000000e+00, %2979 ], [ %2794, %2964 ]
  %2983 = phi float [ 1.000000e+00, %2979 ], [ %2795, %2964 ]
  %2984 = fmul fast float %2970, %2598
  %2985 = fmul fast float %2973, %2973
  %2986 = fmul fast float %2975, %2975
  %2987 = fmul fast float %2977, %2977
  %2988 = fmul fast float %2603, %2971
  %2989 = fmul fast float %2604, %2971
  %2990 = fadd fast float %2981, %2988
  %2991 = fadd fast float %2982, %2989
  %2992 = call float @dx.op.dot3.f32(i32 55, float %2990, float %2991, float %2983, float %2990, float %2991, float %2983)  ; Dot3(ax,ay,az,bx,by,bz)
  %2993 = call float @dx.op.unary.f32(i32 25, float %2992)  ; Rsqrt(value)
  %2994 = fmul fast float %2993, %2990
  %2995 = fmul fast float %2993, %2991
  %2996 = fsub fast float %2969, %2834
  %2997 = fmul fast float %2996, %1261
  %2998 = fmul fast float %2997, %2965
  %2999 = fadd fast float %2998, %2834
  %3000 = fsub fast float %2985, %2856
  %3001 = fsub fast float %2986, %2857
  %3002 = fsub fast float %2987, %2858
  %3003 = fmul fast float %3000, %1243
  %3004 = fmul fast float %3003, %2965
  %3005 = fmul fast float %3001, %1243
  %3006 = fmul fast float %3005, %2966
  %3007 = fmul fast float %3002, %1243
  %3008 = fmul fast float %3007, %2967
  %3009 = fadd fast float %3004, %2856
  %3010 = fadd fast float %3006, %2857
  %3011 = fadd fast float %3008, %2858
  %3012 = fsub fast float %2994, %2793
  %3013 = fsub fast float %2995, %2794
  %3014 = fmul fast float %3012, %2965
  %3015 = fmul fast float %3013, %2966
  %3016 = fadd fast float %3014, %2793
  %3017 = fadd fast float %3015, %2794
  %3018 = fsub fast float %2984, %2840
  %3019 = fmul fast float %2965, %3018
  %3020 = fadd fast float %3019, %2840
  %3021 = fsub fast float 1.000000e+00, %1320
  %3022 = fsub fast float 1.000000e+00, %1321
  %3023 = fsub fast float 1.000000e+00, %1322
  %3024 = fsub fast float 1.000000e+00, %1323
  %3025 = fcmp fast oeq float %2818, 0.000000e+00
  br i1 %3025, label %3041, label %3026

; <label>:3026                                    ; preds = %2980
  %3027 = fadd fast float %2818, 8.000000e+00
  %3028 = fptoui float %3027 to i32
  %3029 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1647, i32 %3028, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3030 = extractvalue %dx.types.ResRet.i32 %3029, 0
  %3031 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %3032 = extractvalue %dx.types.CBufRet.f32 %3031, 2
  %3033 = fptoui float %3032 to i32
  %3034 = icmp ult i32 %3030, %3033
  br i1 %3034, label %3035, label %3041

; <label>:3035                                    ; preds = %3026
  %3036 = extractvalue %dx.types.CBufRet.f32 %3031, 1
  %3037 = fptoui float %3036 to i32
  %3038 = shl i32 %3030, 2
  %3039 = mul i32 %3038, %3037
  %3040 = uitofp i32 %3039 to float
  br label %3041

; <label>:3041                                    ; preds = %3035, %3026, %2980
  %3042 = phi float [ 0.000000e+00, %2980 ], [ %3040, %3035 ], [ 0.000000e+00, %3026 ]
  %3043 = call float @dx.op.binary.f32(i32 35, float %1333, float %3021)  ; FMax(a,b)
  %3044 = call float @dx.op.binary.f32(i32 35, float %1344, float %3022)  ; FMax(a,b)
  %3045 = call float @dx.op.binary.f32(i32 35, float %1356, float %3023)  ; FMax(a,b)
  %3046 = call float @dx.op.binary.f32(i32 35, float %1368, float %3024)  ; FMax(a,b)
  %3047 = fadd fast float %3043, -1.000000e+00
  %3048 = fmul fast float %3047, %2287
  %3049 = fadd fast float %3048, 1.000000e+00
  %3050 = fsub fast float %3044, %3049
  %3051 = fmul fast float %3050, %2418
  %3052 = fadd fast float %3051, %3049
  %3053 = fsub fast float %3045, %3052
  %3054 = fmul fast float %3053, %2742
  %3055 = fadd fast float %3054, %3052
  %3056 = fsub fast float %3046, %3055
  %3057 = fmul fast float %3056, %2968
  %3058 = fadd fast float %3057, %3055
  %3059 = fadd fast float %1762, -1.000000e+00
  %3060 = fmul fast float %3058, %1760
  %3061 = fmul fast float %3058, %1761
  %3062 = fmul fast float %3058, %3059
  %3063 = fadd fast float %3062, 1.000000e+00
  %3064 = call float @dx.op.dot3.f32(i32 55, float %3060, float %3061, float %3063, float %3060, float %3061, float %3063)  ; Dot3(ax,ay,az,bx,by,bz)
  %3065 = call float @dx.op.unary.f32(i32 25, float %3064)  ; Rsqrt(value)
  %3066 = fmul fast float %3060, %3065
  %3067 = fmul fast float %3061, %3065
  %3068 = fmul fast float %3063, %3065
  %3069 = fmul fast float %3058, %2828
  %3070 = fadd fast float %3016, %3066
  %3071 = fadd fast float %3017, %3067
  %3072 = call float @dx.op.dot4.f32(i32 56, float %3070, float %3071, float %3068, float 0.000000e+00, float %3070, float %3071, float %3068, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %3073 = call float @dx.op.unary.f32(i32 25, float %3072)  ; Rsqrt(value)
  %3074 = fmul fast float %3070, %3073
  %3075 = fmul fast float %3071, %3073
  %3076 = fmul fast float %3068, %3073
  %3077 = fcmp fast oeq float %3042, 0.000000e+00
  br i1 %3077, label %3087, label %3078

; <label>:3078                                    ; preds = %3041
  %3079 = fadd fast float %3042, 2.400000e+01
  %3080 = fptoui float %3079 to i32
  %3081 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1645, i32 %3080, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3082 = extractvalue %dx.types.ResRet.i32 %3081, 0
  %3083 = lshr i32 %3082, 16
  %3084 = and i32 %3083, 255
  %3085 = uitofp i32 %3084 to float
  %3086 = fmul fast float %3085, 0x3F70101020000000
  br label %3087

; <label>:3087                                    ; preds = %3078, %3041
  %3088 = phi float [ 1.000000e+00, %3041 ], [ %3086, %3078 ]
  %3089 = call float @dx.op.unary.f32(i32 84, float %1655)  ; DerivCoarseY(value)
  %3090 = call float @dx.op.unary.f32(i32 84, float %1656)  ; DerivCoarseY(value)
  %3091 = call float @dx.op.unary.f32(i32 83, float %1655)  ; DerivCoarseX(value)
  %3092 = call float @dx.op.unary.f32(i32 83, float %1656)  ; DerivCoarseX(value)
  %3093 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3094 = extractvalue %dx.types.CBufRet.f32 %3093, 0
  %3095 = fmul fast float %3094, %3091
  %3096 = fmul fast float %3094, %3092
  %3097 = extractvalue %dx.types.CBufRet.f32 %3093, 1
  %3098 = fmul fast float %3097, %3089
  %3099 = fmul fast float %3097, %3090
  %3100 = icmp ne i32 %1403, -1
  %3101 = and i32 %2639, 65535
  %3102 = icmp eq i32 %1403, %3101
  %3103 = and i1 %3100, %3102
  br i1 %3103, label %3104, label %3122

; <label>:3104                                    ; preds = %3087
  %3105 = call float @dx.op.dot2.f32(i32 54, float %3095, float %3096, float %3095, float %3096)  ; Dot2(ax,ay,bx,by)
  %3106 = call float @dx.op.dot2.f32(i32 54, float %3098, float %3099, float %3098, float %3099)  ; Dot2(ax,ay,bx,by)
  %3107 = call float @dx.op.unary.f32(i32 24, float %3105)  ; Sqrt(value)
  %3108 = call float @dx.op.unary.f32(i32 24, float %3106)  ; Sqrt(value)
  %3109 = call float @dx.op.binary.f32(i32 35, float %3107, float %3108)  ; FMax(a,b)
  %3110 = call float @dx.op.binary.f32(i32 36, float %3107, float %3108)  ; FMin(a,b)
  %3111 = fdiv fast float %3109, %3110
  %3112 = call float @dx.op.unary.f32(i32 28, float %3111)  ; Round_pi(value)
  %3113 = call float @dx.op.binary.f32(i32 36, float %3112, float 4.000000e+00)  ; FMin(a,b)
  %3114 = fmul fast float %3109, 8.192000e+03
  %3115 = fdiv fast float %3114, %3113
  %3116 = call float @dx.op.unary.f32(i32 23, float %3115)  ; Log(value)
  %3117 = fptoui float %3116 to i32
  %3118 = shl i32 %3117, 20
  %3119 = and i32 %3118, 15728640
  %3120 = and i32 %2639, -15728641
  %3121 = or i32 %3119, %3120
  br label %3122

; <label>:3122                                    ; preds = %3104, %3087
  %3123 = phi i32 [ %3121, %3104 ], [ %2639, %3087 ]
  %3124 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3125 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1491, %dx.types.Handle %3124, float %1655, float %1656, float undef, float undef, i32 0, i32 0, i32 undef, float %3095, float %3096, float undef, float %3098, float %3099, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3126 = extractvalue %dx.types.ResRet.f32 %3125, 0
  %3127 = extractvalue %dx.types.ResRet.f32 %3125, 1
  %3128 = extractvalue %dx.types.ResRet.f32 %3125, 2
  %3129 = extractvalue %dx.types.ResRet.f32 %3125, 3
  %3130 = fcmp fast ogt float %1316, 0.000000e+00
  %3131 = select i1 %3130, float %3009, float %1763
  %3132 = select i1 %3130, float %3010, float %1764
  %3133 = select i1 %3130, float %3011, float %1765
  %3134 = select i1 %3130, float %3074, float %1760
  %3135 = select i1 %3130, float %3075, float %1761
  %3136 = select i1 %3130, float %3076, float %1762
  %3137 = fmul fast float %3088, %1294
  %3138 = call float @dx.op.unary.f32(i32 21, float %1293)  ; Exp(value)
  %3139 = fmul fast float %2642, %1198
  %3140 = fmul fast float %3139, %3137
  %3141 = fmul fast float %3140, %3138
  %3142 = fmul fast float %2643, %1199
  %3143 = fmul fast float %3142, %3137
  %3144 = fmul fast float %3143, %3138
  %3145 = fmul fast float %2644, %1200
  %3146 = fmul fast float %3145, %3137
  %3147 = fmul fast float %3146, %3138
  %3148 = fcmp fast ogt float %1295, 0.000000e+00
  br i1 %3148, label %3149, label %3188

; <label>:3149                                    ; preds = %3122
  %3150 = call float @dx.op.binary.f32(i32 35, float %1296, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %3151 = call float @dx.op.unary.f32(i32 23, float %3150)  ; Log(value)
  %3152 = fmul fast float %3151, 3.000000e+00
  %3153 = call float @dx.op.unary.f32(i32 21, float %3152)  ; Exp(value)
  %3154 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3155 = extractvalue %dx.types.CBufRet.f32 %3154, 0
  %3156 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3157 = extractvalue %dx.types.CBufRet.f32 %3156, 1
  %3158 = fmul fast float %3157, %3155
  %3159 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3160 = extractvalue %dx.types.CBufRet.i32 %3159, 1
  %3161 = icmp eq i32 %3160, 0
  br i1 %3161, label %3167, label %3162

; <label>:3162                                    ; preds = %3149
  %3163 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3164 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3163, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3165 = extractvalue %dx.types.ResRet.i32 %3164, 0
  %3166 = bitcast i32 %3165 to float
  br label %3167

; <label>:3167                                    ; preds = %3162, %3149
  %3168 = phi float [ %3166, %3162 ], [ 1.000000e+00, %3149 ]
  %3169 = fmul fast float %3158, %3168
  %3170 = extractvalue %dx.types.CBufRet.f32 %3156, 0
  %3171 = fmul fast float %3169, %3170
  %3172 = fdiv fast float %3141, %3171
  %3173 = fdiv fast float %3144, %3171
  %3174 = fdiv fast float %3147, %3171
  %3175 = call float @dx.op.binary.f32(i32 35, float %3172, float 0.000000e+00)  ; FMax(a,b)
  %3176 = call float @dx.op.binary.f32(i32 35, float %3173, float 0.000000e+00)  ; FMax(a,b)
  %3177 = call float @dx.op.binary.f32(i32 35, float %3174, float 0.000000e+00)  ; FMax(a,b)
  %3178 = fmul fast float %3153, %3153
  %3179 = fsub fast float %3175, %3141
  %3180 = fsub fast float %3176, %3144
  %3181 = fsub fast float %3177, %3147
  %3182 = fmul fast float %3179, %3178
  %3183 = fmul fast float %3180, %3178
  %3184 = fmul fast float %3181, %3178
  %3185 = fadd fast float %3182, %3141
  %3186 = fadd fast float %3183, %3144
  %3187 = fadd fast float %3184, %3147
  br label %3188

; <label>:3188                                    ; preds = %3167, %3122
  %3189 = phi float [ %3185, %3167 ], [ %3141, %3122 ]
  %3190 = phi float [ %3186, %3167 ], [ %3144, %3122 ]
  %3191 = phi float [ %3187, %3167 ], [ %3147, %3122 ]
  %3192 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3193 = extractvalue %dx.types.CBufRet.f32 %3192, 0
  %3194 = fcmp fast ogt float %1310, 0.000000e+00
  %3195 = select i1 %3194, float %2800, float 0.000000e+00
  %3196 = fmul fast float %3193, 0x3F50624DE0000000
  %3197 = fadd fast float %3196, %3195
  %3198 = fmul fast float %3197, %1306
  %3199 = fcmp fast une float %1305, 1.000000e+00
  br i1 %3199, label %3200, label %3215

; <label>:3200                                    ; preds = %3188
  %3201 = fcmp fast une float %1307, 0.000000e+00
  %3202 = fadd fast float %3198, %3128
  %3203 = fmul fast float %3202, %1309
  %3204 = select i1 %3201, float %3203, float %3198
  %3205 = call float @dx.op.unary.f32(i32 13, float %3204)  ; Sin(value)
  %3206 = fmul fast float %3205, 5.000000e-01
  %3207 = fadd fast float %3206, 5.000000e-01
  %3208 = fadd fast float %1305, -1.000000e+00
  %3209 = fmul fast float %3207, %3208
  %3210 = fadd fast float %3209, 1.000000e+00
  %3211 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3210)  ; FMax(a,b)
  %3212 = fmul fast float %3211, %3189
  %3213 = fmul fast float %3211, %3190
  %3214 = fmul fast float %3211, %3191
  br label %3215

; <label>:3215                                    ; preds = %3200, %3188
  %3216 = phi float [ %3212, %3200 ], [ %3189, %3188 ]
  %3217 = phi float [ %3213, %3200 ], [ %3190, %3188 ]
  %3218 = phi float [ %3214, %3200 ], [ %3191, %3188 ]
  %3219 = fcmp fast une float %1255, 0.000000e+00
  br i1 %3219, label %3220, label %3229

; <label>:3220                                    ; preds = %3215
  %3221 = fadd fast float %3128, %1312
  %3222 = call float @dx.op.binary.f32(i32 35, float %1313, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3223 = fdiv fast float %3221, %3222
  %3224 = call float @dx.op.unary.f32(i32 12, float %3223)  ; Cos(value)
  %3225 = fmul fast float %3224, 5.000000e-01
  %3226 = fadd fast float %3225, 5.000000e-01
  %3227 = fmul fast float %3226, %3226
  %3228 = fmul fast float %3227, %3226
  br label %3245

; <label>:3229                                    ; preds = %3215
  %3230 = fadd fast float %1313, 1.000000e+00
  %3231 = fsub fast float 1.000000e+00, %1312
  %3232 = fmul fast float %3230, %3231
  %3233 = fsub fast float %1313, %3232
  %3234 = fadd fast float %3233, %3128
  %3235 = call float @dx.op.unary.f32(i32 7, float %3234)  ; Saturate(value)
  %3236 = fdiv fast float %3235, %1313
  %3237 = call float @dx.op.unary.f32(i32 7, float %3236)  ; Saturate(value)
  %3238 = fmul fast float %3237, 2.000000e+00
  %3239 = fsub fast float 3.000000e+00, %3238
  %3240 = fmul fast float %3237, %3237
  %3241 = fmul fast float %3240, %3239
  %3242 = fsub fast float 1.000000e+00, %3241
  %3243 = fmul fast float %3241, 4.000000e+00
  %3244 = fmul fast float %3243, %3242
  br label %3245

; <label>:3245                                    ; preds = %3229, %3220
  %3246 = phi float [ %3228, %3220 ], [ %3244, %3229 ]
  %3247 = fmul fast float %3246, %3189
  %3248 = fmul fast float %3246, %3190
  %3249 = fmul fast float %3246, %3191
  %3250 = fcmp fast ogt float %1311, 0.000000e+00
  %3251 = select i1 %3250, float %3247, float %3216
  %3252 = select i1 %3250, float %3248, float %3217
  %3253 = select i1 %3250, float %3249, float %3218
  %3254 = fcmp fast ogt float %1254, 0.000000e+00
  br i1 %3254, label %3255, label %3275

; <label>:3255                                    ; preds = %3245
  %3256 = fcmp fast oeq float %1254, 0.000000e+00
  %3257 = select i1 %3256, float 0x3F1A36E2E0000000, float %1254
  %3258 = fdiv fast float %3128, %3257
  %3259 = call float @dx.op.unary.f32(i32 7, float %3258)  ; Saturate(value)
  %3260 = fmul fast float %3259, 2.000000e+00
  %3261 = fsub fast float 3.000000e+00, %3260
  %3262 = fsub fast float %3189, %3251
  %3263 = fsub fast float %3190, %3252
  %3264 = fsub fast float %3191, %3253
  %3265 = fmul fast float %3259, %3259
  %3266 = fmul fast float %3265, %3262
  %3267 = fmul fast float %3266, %3261
  %3268 = fmul fast float %3265, %3263
  %3269 = fmul fast float %3268, %3261
  %3270 = fmul fast float %3265, %3264
  %3271 = fmul fast float %3270, %3261
  %3272 = fadd fast float %3267, %3251
  %3273 = fadd fast float %3269, %3252
  %3274 = fadd fast float %3271, %3253
  br label %3275

; <label>:3275                                    ; preds = %3255, %3245
  %3276 = phi float [ %3272, %3255 ], [ %3251, %3245 ]
  %3277 = phi float [ %3273, %3255 ], [ %3252, %3245 ]
  %3278 = phi float [ %3274, %3255 ], [ %3253, %3245 ]
  %3279 = call float @dx.op.dot3.f32(i32 55, float %844, float %845, float %846, float %844, float %845, float %846)  ; Dot3(ax,ay,az,bx,by,bz)
  %3280 = call float @dx.op.unary.f32(i32 25, float %3279)  ; Rsqrt(value)
  %3281 = call float @dx.op.dot3.f32(i32 55, float %860, float %861, float %862, float %860, float %861, float %862)  ; Dot3(ax,ay,az,bx,by,bz)
  %3282 = call float @dx.op.unary.f32(i32 25, float %3281)  ; Rsqrt(value)
  %3283 = fmul fast float %3282, %860
  %3284 = fmul fast float %3282, %861
  %3285 = fmul fast float %3282, %862
  %3286 = call float @dx.op.dot3.f32(i32 55, float %880, float %881, float %882, float %880, float %881, float %882)  ; Dot3(ax,ay,az,bx,by,bz)
  %3287 = call float @dx.op.unary.f32(i32 25, float %3286)  ; Rsqrt(value)
  %3288 = fmul fast float %3287, %880
  %3289 = fmul fast float %3287, %881
  %3290 = fmul fast float %3287, %882
  %3291 = fmul fast float %3134, %844
  %3292 = fmul fast float %3291, %3280
  %3293 = call float @dx.op.tertiary.f32(i32 46, float %3135, float %3283, float %3292)  ; FMad(a,b,c)
  %3294 = call float @dx.op.tertiary.f32(i32 46, float %3136, float %3288, float %3293)  ; FMad(a,b,c)
  %3295 = fmul fast float %3134, %845
  %3296 = fmul fast float %3295, %3280
  %3297 = call float @dx.op.tertiary.f32(i32 46, float %3135, float %3284, float %3296)  ; FMad(a,b,c)
  %3298 = call float @dx.op.tertiary.f32(i32 46, float %3136, float %3289, float %3297)  ; FMad(a,b,c)
  %3299 = fmul fast float %3134, %846
  %3300 = fmul fast float %3299, %3280
  %3301 = call float @dx.op.tertiary.f32(i32 46, float %3135, float %3285, float %3300)  ; FMad(a,b,c)
  %3302 = call float @dx.op.tertiary.f32(i32 46, float %3136, float %3290, float %3301)  ; FMad(a,b,c)
  %3303 = call float @dx.op.dot3.f32(i32 55, float %3294, float %3298, float %3302, float %3294, float %3298, float %3302)  ; Dot3(ax,ay,az,bx,by,bz)
  %3304 = call float @dx.op.unary.f32(i32 25, float %3303)  ; Rsqrt(value)
  %3305 = fmul fast float %3304, %3294
  %3306 = fmul fast float %3304, %3298
  %3307 = fmul fast float %3304, %3302
  %3308 = select i1 %3130, float %2999, float %1803
  %3309 = fcmp fast ogt float %1372, 0.000000e+00
  br i1 %3309, label %3310, label %3425

; <label>:3310                                    ; preds = %3275
  %3311 = fsub fast float -0.000000e+00, %254
  %3312 = fsub fast float -0.000000e+00, %255
  %3313 = fsub fast float -0.000000e+00, %256
  %3314 = call float @dx.op.dot3.f32(i32 55, float %3311, float %3312, float %3313, float %3305, float %3306, float %3307)  ; Dot3(ax,ay,az,bx,by,bz)
  %3315 = fmul fast float %3126, %1370
  %3316 = call float @dx.op.unary.f32(i32 7, float %3315)  ; Saturate(value)
  %3317 = call float @dx.op.unary.f32(i32 6, float %3314)  ; FAbs(value)
  %3318 = call float @dx.op.binary.f32(i32 35, float %3132, float %3133)  ; FMax(a,b)
  %3319 = call float @dx.op.binary.f32(i32 35, float %3131, float %3318)  ; FMax(a,b)
  %3320 = call float @dx.op.binary.f32(i32 36, float %3132, float %3133)  ; FMin(a,b)
  %3321 = call float @dx.op.binary.f32(i32 36, float %3131, float %3320)  ; FMin(a,b)
  %3322 = fsub fast float %3319, %3321
  %3323 = fadd fast float %3322, 0x3EB0C6F7A0000000
  %3324 = fcmp fast une float %3319, 0.000000e+00
  %3325 = fdiv fast float %3323, %3319
  %3326 = select i1 %3324, float %3325, float 0.000000e+00
  %3327 = fcmp fast oeq float %3131, %3319
  br i1 %3327, label %3328, label %3331

; <label>:3328                                    ; preds = %3310
  %3329 = fsub fast float %3132, %3133
  %3330 = fdiv fast float %3329, %3323
  br label %3341

; <label>:3331                                    ; preds = %3310
  %3332 = fcmp fast oeq float %3132, %3319
  br i1 %3332, label %3333, label %3337

; <label>:3333                                    ; preds = %3331
  %3334 = fsub fast float %3133, %3131
  %3335 = fdiv fast float %3334, %3323
  %3336 = fadd fast float %3335, 2.000000e+00
  br label %3341

; <label>:3337                                    ; preds = %3331
  %3338 = fsub fast float %3131, %3132
  %3339 = fdiv fast float %3338, %3323
  %3340 = fadd fast float %3339, 4.000000e+00
  br label %3341

; <label>:3341                                    ; preds = %3337, %3333, %3328
  %3342 = phi float [ %3330, %3328 ], [ %3336, %3333 ], [ %3340, %3337 ]
  %3343 = fmul fast float %3342, 0x3FC5555560000000
  %3344 = call float @dx.op.unary.f32(i32 22, float %3343)  ; Frc(value)
  %3345 = fmul fast float %3344, 3.000000e+00
  %3346 = fsub fast float 1.000000e+00, %3345
  %3347 = call float @dx.op.unary.f32(i32 6, float %3346)  ; FAbs(value)
  %3348 = call float @dx.op.unary.f32(i32 7, float %3347)  ; Saturate(value)
  %3349 = fmul fast float %3348, 0x3FBF7CED80000000
  %3350 = fadd fast float %3345, -2.000000e+00
  %3351 = call float @dx.op.unary.f32(i32 6, float %3350)  ; FAbs(value)
  %3352 = call float @dx.op.unary.f32(i32 7, float %3351)  ; Saturate(value)
  %3353 = fsub fast float 0x3FA70A3E00000000, %3349
  %3354 = fmul fast float %3352, %3353
  %3355 = fadd fast float %3354, 0x3FB3F7CE80000000
  %3356 = fmul fast float %3355, %3326
  %3357 = fadd fast float %1371, 0xBF80624C00000000
  %3358 = fadd fast float %3357, %3356
  %3359 = fmul fast float %3317, %3316
  %3360 = fcmp fast ogt float %1262, 0.000000e+00
  %3361 = select i1 %3360, float %3358, float %1371
  %3362 = fadd fast float %3359, -5.000000e-01
  %3363 = fadd fast float %3362, %3361
  %3364 = fmul fast float %3363, 3.500000e+01
  %3365 = fmul fast float %3363, 0x4038D99980000000
  %3366 = fmul fast float %3363, 0x403E733340000000
  %3367 = call float @dx.op.unary.f32(i32 12, float %3365)  ; Cos(value)
  %3368 = call float @dx.op.unary.f32(i32 12, float %3366)  ; Cos(value)
  %3369 = call float @dx.op.unary.f32(i32 12, float %3364)  ; Cos(value)
  %3370 = fmul fast float %3367, -5.000000e-01
  %3371 = fmul fast float %3368, -5.000000e-01
  %3372 = fmul fast float %3369, -5.000000e-01
  %3373 = fadd fast float %3370, 5.000000e-01
  %3374 = fadd fast float %3371, 5.000000e-01
  %3375 = fadd fast float %3372, 5.000000e-01
  %3376 = fmul fast float %3370, %3359
  %3377 = fmul fast float %3371, %3359
  %3378 = fmul fast float %3372, %3359
  %3379 = fsub fast float %3373, %3376
  %3380 = fsub fast float %3374, %3377
  %3381 = fsub fast float %3375, %3378
  %3382 = fmul fast float %3131, 4.000000e+00
  %3383 = fmul fast float %3379, %3379
  %3384 = fmul fast float %3383, %3382
  %3385 = fmul fast float %3132, 4.000000e+00
  %3386 = fmul fast float %3380, %3380
  %3387 = fmul fast float %3386, %3385
  %3388 = fmul fast float %3133, 4.000000e+00
  %3389 = fmul fast float %3381, %3381
  %3390 = fmul fast float %3389, %3388
  %3391 = fcmp fast ogt float %1263, 0.000000e+00
  br i1 %3391, label %3425, label %3392, !dx.controlflow.hints !90

; <label>:3392                                    ; preds = %3341
  br i1 %3360, label %3393, label %3412

; <label>:3393                                    ; preds = %3392
  %3394 = fmul fast float %3381, %3319
  %3395 = fsub fast float %3394, %3133
  %3396 = fmul fast float %3380, %3319
  %3397 = fsub fast float %3396, %3132
  %3398 = fmul fast float %3379, %3319
  %3399 = fsub fast float %3398, %3131
  %3400 = call float @dx.op.unary.f32(i32 6, float %1372)  ; FAbs(value)
  %3401 = fmul fast float %3317, %3317
  %3402 = fmul fast float %3401, %3317
  %3403 = fsub fast float 1.000000e+00, %3402
  %3404 = fmul fast float %3403, %3126
  %3405 = fmul fast float %3404, %3400
  %3406 = fmul fast float %3405, %3399
  %3407 = fmul fast float %3405, %3397
  %3408 = fmul fast float %3405, %3395
  %3409 = fadd fast float %3406, %3131
  %3410 = fadd fast float %3407, %3132
  %3411 = fadd fast float %3408, %3133
  br label %3425

; <label>:3412                                    ; preds = %3392
  %3413 = fsub fast float %3384, %3131
  %3414 = fsub fast float %3387, %3132
  %3415 = fsub fast float %3390, %3133
  %3416 = fmul fast float %3413, %3126
  %3417 = fmul fast float %3416, %1372
  %3418 = fmul fast float %3414, %3126
  %3419 = fmul fast float %3418, %1372
  %3420 = fmul fast float %3415, %3126
  %3421 = fmul fast float %3420, %1372
  %3422 = fadd fast float %3417, %3131
  %3423 = fadd fast float %3419, %3132
  %3424 = fadd fast float %3421, %3133
  br label %3425

; <label>:3425                                    ; preds = %3412, %3393, %3341, %3275
  %3426 = phi float [ %3384, %3341 ], [ %3409, %3393 ], [ %3422, %3412 ], [ %3131, %3275 ]
  %3427 = phi float [ %3387, %3341 ], [ %3410, %3393 ], [ %3423, %3412 ], [ %3132, %3275 ]
  %3428 = phi float [ %3390, %3341 ], [ %3411, %3393 ], [ %3424, %3412 ], [ %3133, %3275 ]
  %3429 = fmul fast float %3127, %1373
  %3430 = fcmp fast ogt float %3429, 0.000000e+00
  br i1 %3430, label %3431, label %3519

; <label>:3431                                    ; preds = %3425
  %3432 = fmul fast float %3305, %1374
  %3433 = fmul fast float %3306, %1374
  %3434 = fmul fast float %3307, %1374
  %3435 = fsub fast float %254, %3432
  %3436 = fsub fast float %255, %3433
  %3437 = fsub fast float %256, %3434
  %3438 = call float @dx.op.dot3.f32(i32 55, float %3435, float %3436, float %3437, float %3435, float %3436, float %3437)  ; Dot3(ax,ay,az,bx,by,bz)
  %3439 = call float @dx.op.unary.f32(i32 25, float %3438)  ; Rsqrt(value)
  %3440 = fmul fast float %3439, %3435
  %3441 = fmul fast float %3439, %3436
  %3442 = fmul fast float %3439, %3437
  %3443 = fdiv fast float %3442, %3440
  %3444 = call float @dx.op.unary.f32(i32 17, float %3443)  ; Atan(value)
  %3445 = fadd fast float %3444, 0x400921FB60000000
  %3446 = fadd fast float %3444, 0xC00921FB60000000
  %3447 = fcmp fast olt float %3440, 0.000000e+00
  %3448 = fcmp fast oeq float %3440, 0.000000e+00
  %3449 = fcmp fast oge float %3442, 0.000000e+00
  %3450 = fcmp fast olt float %3442, 0.000000e+00
  %3451 = and i1 %3447, %3449
  %3452 = select i1 %3451, float %3445, float %3444
  %3453 = and i1 %3447, %3450
  %3454 = select i1 %3453, float %3446, float %3452
  %3455 = and i1 %3448, %3450
  %3456 = and i1 %3448, %3449
  %3457 = fmul fast float %3454, 0x3FC45F3060000000
  %3458 = fadd fast float %3457, 5.000000e-01
  %3459 = select i1 %3455, float 2.500000e-01, float %3458
  %3460 = select i1 %3456, float 7.500000e-01, float %3459
  %3461 = call float @dx.op.unary.f32(i32 22, float %3460)  ; Frc(value)
  %3462 = call float @dx.op.unary.f32(i32 15, float %3441)  ; Acos(value)
  %3463 = fmul fast float %3462, 0x3FD45F3060000000
  %3464 = call float @dx.op.unary.f32(i32 84, float %3461)  ; DerivCoarseY(value)
  %3465 = call float @dx.op.unary.f32(i32 84, float %3463)  ; DerivCoarseY(value)
  %3466 = call float @dx.op.unary.f32(i32 83, float %3461)  ; DerivCoarseX(value)
  %3467 = call float @dx.op.unary.f32(i32 83, float %3463)  ; DerivCoarseX(value)
  %3468 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3469 = extractvalue %dx.types.CBufRet.f32 %3468, 0
  %3470 = fmul fast float %3469, %3466
  %3471 = fmul fast float %3469, %3467
  %3472 = extractvalue %dx.types.CBufRet.f32 %3468, 1
  %3473 = fmul fast float %3472, %3464
  %3474 = fmul fast float %3472, %3465
  %3475 = icmp ne i32 %1421, -1
  %3476 = and i32 %3123, 65535
  %3477 = icmp eq i32 %1421, %3476
  %3478 = and i1 %3475, %3477
  br i1 %3478, label %3479, label %3497

; <label>:3479                                    ; preds = %3431
  %3480 = call float @dx.op.dot2.f32(i32 54, float %3470, float %3471, float %3470, float %3471)  ; Dot2(ax,ay,bx,by)
  %3481 = call float @dx.op.dot2.f32(i32 54, float %3473, float %3474, float %3473, float %3474)  ; Dot2(ax,ay,bx,by)
  %3482 = call float @dx.op.unary.f32(i32 24, float %3480)  ; Sqrt(value)
  %3483 = call float @dx.op.unary.f32(i32 24, float %3481)  ; Sqrt(value)
  %3484 = call float @dx.op.binary.f32(i32 35, float %3482, float %3483)  ; FMax(a,b)
  %3485 = call float @dx.op.binary.f32(i32 36, float %3482, float %3483)  ; FMin(a,b)
  %3486 = fdiv fast float %3484, %3485
  %3487 = call float @dx.op.unary.f32(i32 28, float %3486)  ; Round_pi(value)
  %3488 = call float @dx.op.binary.f32(i32 36, float %3487, float 4.000000e+00)  ; FMin(a,b)
  %3489 = fmul fast float %3484, 8.192000e+03
  %3490 = fdiv fast float %3489, %3488
  %3491 = call float @dx.op.unary.f32(i32 23, float %3490)  ; Log(value)
  %3492 = fptoui float %3491 to i32
  %3493 = shl i32 %3492, 20
  %3494 = and i32 %3493, 15728640
  %3495 = and i32 %3123, -15728641
  %3496 = or i32 %3494, %3495
  br label %3497

; <label>:3497                                    ; preds = %3479, %3431
  %3498 = phi i32 [ %3496, %3479 ], [ %3123, %3431 ]
  %3499 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3500 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1611, %dx.types.Handle %3499, float %3461, float %3463, float undef, float undef, i32 0, i32 0, i32 undef, float %3470, float %3471, float undef, float %3473, float %3474, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3501 = extractvalue %dx.types.ResRet.f32 %3500, 0
  %3502 = extractvalue %dx.types.ResRet.f32 %3500, 1
  %3503 = extractvalue %dx.types.ResRet.f32 %3500, 2
  %3504 = fmul fast float %3426, 2.000000e+00
  %3505 = fmul fast float %3504, %3501
  %3506 = fmul fast float %3427, 2.000000e+00
  %3507 = fmul fast float %3506, %3502
  %3508 = fmul fast float %3428, 2.000000e+00
  %3509 = fmul fast float %3508, %3503
  %3510 = fsub fast float %3505, %3426
  %3511 = fsub fast float %3507, %3427
  %3512 = fsub fast float %3509, %3428
  %3513 = fmul fast float %3510, %3429
  %3514 = fmul fast float %3429, %3511
  %3515 = fmul fast float %3429, %3512
  %3516 = fadd fast float %3513, %3426
  %3517 = fadd fast float %3514, %3427
  %3518 = fadd fast float %3515, %3428
  br label %3519

; <label>:3519                                    ; preds = %3497, %3425
  %3520 = phi i32 [ %3498, %3497 ], [ %3123, %3425 ]
  %3521 = phi float [ %3516, %3497 ], [ %3426, %3425 ]
  %3522 = phi float [ %3517, %3497 ], [ %3427, %3425 ]
  %3523 = phi float [ %3518, %3497 ], [ %3428, %3425 ]
  %3524 = call float @dx.op.dot3.f32(i32 55, float %3305, float %3306, float %3307, float %254, float %255, float %256)  ; Dot3(ax,ay,az,bx,by,bz)
  %3525 = call float @dx.op.unary.f32(i32 6, float %3524)  ; FAbs(value)
  %3526 = fsub fast float 1.000000e+00, %3525
  %3527 = fmul fast float %3526, %3526
  %3528 = fmul fast float %3527, %3129
  %3529 = fmul fast float %3528, %1375
  %3530 = fmul fast float %3521, 7.000000e+00
  %3531 = fmul fast float %3522, 7.000000e+00
  %3532 = fmul fast float %3523, 7.000000e+00
  %3533 = fmul fast float %3530, %3529
  %3534 = fmul fast float %3531, %3529
  %3535 = fmul fast float %3532, %3529
  %3536 = fadd fast float %3533, %3521
  %3537 = fadd fast float %3534, %3522
  %3538 = fadd fast float %3535, %3523
  %3539 = call float @dx.op.unary.f32(i32 7, float %3536)  ; Saturate(value)
  %3540 = call float @dx.op.unary.f32(i32 7, float %3537)  ; Saturate(value)
  %3541 = call float @dx.op.unary.f32(i32 7, float %3538)  ; Saturate(value)
  %3542 = fsub fast float 1.000000e+00, %3528
  %3543 = fmul fast float %3528, %1376
  %3544 = fadd fast float %3542, %3543
  %3545 = fmul fast float %3544, %3308
  %3546 = select i1 %3130, float %3020, float %1280
  %3547 = fcmp fast une float %1288, 0.000000e+00
  br i1 %3547, label %3548, label %3641

; <label>:3548                                    ; preds = %3519
  %3549 = call float @dx.op.binary.f32(i32 35, float %3276, float %3277)  ; FMax(a,b)
  %3550 = call float @dx.op.binary.f32(i32 35, float %3549, float %3278)  ; FMax(a,b)
  %3551 = call float @dx.op.binary.f32(i32 35, float %3137, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3552 = fmul fast float %3138, %3551
  %3553 = fdiv fast float %3550, %3552
  %3554 = fcmp fast olt float %1201, 1.000000e+00
  br i1 %3554, label %3555, label %3560

; <label>:3555                                    ; preds = %3548
  %3556 = call float @dx.op.binary.f32(i32 35, float %2642, float %2643)  ; FMax(a,b)
  %3557 = call float @dx.op.binary.f32(i32 35, float %3556, float %2644)  ; FMax(a,b)
  %3558 = fcmp fast olt float %3557, %1201
  %3559 = select i1 %3558, float 0.000000e+00, float 1.000000e+00
  br label %3560

; <label>:3560                                    ; preds = %3555, %3548
  %3561 = phi float [ %3559, %3555 ], [ %3553, %3548 ]
  %3562 = call float @dx.op.unary.f32(i32 7, float %3561)  ; Saturate(value)
  %3563 = fcmp fast une float %1290, 0.000000e+00
  br i1 %3563, label %3564, label %3577

; <label>:3564                                    ; preds = %3560
  %3565 = call float @dx.op.binary.f32(i32 35, float %3539, float %3540)  ; FMax(a,b)
  %3566 = call float @dx.op.binary.f32(i32 35, float %3565, float %3541)  ; FMax(a,b)
  %3567 = fsub fast float %1292, %1291
  %3568 = fsub fast float %3566, %1291
  %3569 = fdiv fast float %3568, %3567
  %3570 = call float @dx.op.unary.f32(i32 7, float %3569)  ; Saturate(value)
  %3571 = fmul fast float %3570, 2.000000e+00
  %3572 = fsub fast float 3.000000e+00, %3571
  %3573 = fmul fast float %3570, %3570
  %3574 = fmul fast float %3573, %3561
  %3575 = fmul fast float %3574, %3572
  %3576 = fmul fast float %3575, %3562
  br label %3577

; <label>:3577                                    ; preds = %3564, %3560
  %3578 = phi float [ %3575, %3564 ], [ %3561, %3560 ]
  %3579 = phi float [ %3576, %3564 ], [ %3562, %3560 ]
  %3580 = fcmp fast une float %1289, 0.000000e+00
  br i1 %3580, label %3588, label %3581

; <label>:3581                                    ; preds = %3577
  %3582 = fmul fast float %3579, %3539
  %3583 = fmul fast float %3579, %3540
  %3584 = fmul fast float %3579, %3541
  %3585 = fsub fast float %3539, %3582
  %3586 = fsub fast float %3540, %3583
  %3587 = fsub fast float %3541, %3584
  br label %3588

; <label>:3588                                    ; preds = %3581, %3577
  %3589 = phi float [ %3539, %3577 ], [ %3585, %3581 ]
  %3590 = phi float [ %3540, %3577 ], [ %3586, %3581 ]
  %3591 = phi float [ %3541, %3577 ], [ %3587, %3581 ]
  %3592 = fmul fast float %3539, %3137
  %3593 = fmul fast float %3592, %3578
  %3594 = fmul fast float %3593, %3138
  %3595 = fmul fast float %3540, %3137
  %3596 = fmul fast float %3595, %3578
  %3597 = fmul fast float %3596, %3138
  %3598 = fmul fast float %3541, %3137
  %3599 = fmul fast float %3598, %3578
  %3600 = fmul fast float %3599, %3138
  %3601 = fcmp fast une float %1295, 0.000000e+00
  %3602 = and i1 %3554, %3601
  br i1 %3602, label %3603, label %3641

; <label>:3603                                    ; preds = %3588
  %3604 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3605 = extractvalue %dx.types.CBufRet.f32 %3604, 0
  %3606 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3607 = extractvalue %dx.types.CBufRet.f32 %3606, 1
  %3608 = fmul fast float %3607, %3605
  %3609 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3610 = extractvalue %dx.types.CBufRet.i32 %3609, 1
  %3611 = icmp eq i32 %3610, 0
  br i1 %3611, label %3617, label %3612

; <label>:3612                                    ; preds = %3603
  %3613 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3614 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3613, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3615 = extractvalue %dx.types.ResRet.i32 %3614, 0
  %3616 = bitcast i32 %3615 to float
  br label %3617

; <label>:3617                                    ; preds = %3612, %3603
  %3618 = phi float [ %3616, %3612 ], [ 1.000000e+00, %3603 ]
  %3619 = fmul fast float %3608, %3618
  %3620 = extractvalue %dx.types.CBufRet.f32 %3606, 0
  %3621 = fmul fast float %3619, %3620
  %3622 = fdiv fast float %3594, %3621
  %3623 = fdiv fast float %3597, %3621
  %3624 = fdiv fast float %3600, %3621
  %3625 = call float @dx.op.binary.f32(i32 35, float %3622, float 0.000000e+00)  ; FMax(a,b)
  %3626 = call float @dx.op.binary.f32(i32 35, float %3623, float 0.000000e+00)  ; FMax(a,b)
  %3627 = call float @dx.op.binary.f32(i32 35, float %3624, float 0.000000e+00)  ; FMax(a,b)
  %3628 = call float @dx.op.unary.f32(i32 23, float %1296)  ; Log(value)
  %3629 = fmul fast float %3628, 3.000000e+00
  %3630 = call float @dx.op.unary.f32(i32 21, float %3629)  ; Exp(value)
  %3631 = fmul fast float %3630, %3630
  %3632 = fsub fast float %3625, %3594
  %3633 = fsub fast float %3626, %3597
  %3634 = fsub fast float %3627, %3600
  %3635 = fmul fast float %3631, %3632
  %3636 = fmul fast float %3631, %3633
  %3637 = fmul fast float %3631, %3634
  %3638 = fadd fast float %3635, %3594
  %3639 = fadd fast float %3636, %3597
  %3640 = fadd fast float %3637, %3600
  br label %3641

; <label>:3641                                    ; preds = %3617, %3588, %3519
  %3642 = phi float [ %3276, %3519 ], [ %3638, %3617 ], [ %3594, %3588 ]
  %3643 = phi float [ %3277, %3519 ], [ %3639, %3617 ], [ %3597, %3588 ]
  %3644 = phi float [ %3278, %3519 ], [ %3640, %3617 ], [ %3600, %3588 ]
  %3645 = phi float [ %3539, %3519 ], [ %3589, %3617 ], [ %3589, %3588 ]
  %3646 = phi float [ %3540, %3519 ], [ %3590, %3617 ], [ %3590, %3588 ]
  %3647 = phi float [ %3541, %3519 ], [ %3591, %3617 ], [ %3591, %3588 ]
  %3648 = fcmp fast une float %1270, 0.000000e+00
  br i1 %3648, label %3649, label %3846

; <label>:3649                                    ; preds = %3641
  %3650 = call float @dx.op.binary.f32(i32 35, float %1190, float %1191)  ; FMax(a,b)
  %3651 = call float @dx.op.binary.f32(i32 35, float %1189, float %3650)  ; FMax(a,b)
  %3652 = call float @dx.op.binary.f32(i32 36, float %1190, float %1191)  ; FMin(a,b)
  %3653 = call float @dx.op.binary.f32(i32 36, float %1189, float %3652)  ; FMin(a,b)
  %3654 = fsub fast float %3651, %3653
  %3655 = fdiv fast float 1.000000e+00, %3654
  %3656 = fcmp fast oeq float %3654, 0.000000e+00
  %3657 = select i1 %3656, float 0.000000e+00, float %3655
  %3658 = fcmp fast oeq float %1189, %3651
  br i1 %3658, label %3659, label %3662

; <label>:3659                                    ; preds = %3649
  %3660 = fsub fast float %1190, %1191
  %3661 = fmul fast float %3657, %3660
  br label %3672

; <label>:3662                                    ; preds = %3649
  %3663 = fcmp fast oeq float %1190, %3651
  br i1 %3663, label %3664, label %3668

; <label>:3664                                    ; preds = %3662
  %3665 = fsub fast float %1191, %1189
  %3666 = fmul fast float %3657, %3665
  %3667 = fadd fast float %3666, 2.000000e+00
  br label %3672

; <label>:3668                                    ; preds = %3662
  %3669 = fsub fast float %1189, %1190
  %3670 = fmul fast float %3657, %3669
  %3671 = fadd fast float %3670, 4.000000e+00
  br label %3672

; <label>:3672                                    ; preds = %3668, %3664, %3659
  %3673 = phi float [ %3661, %3659 ], [ %3667, %3664 ], [ %3671, %3668 ]
  %3674 = fmul fast float %3673, 0x3FC5555560000000
  %3675 = call float @dx.op.unary.f32(i32 22, float %3674)  ; Frc(value)
  %3676 = call float @dx.op.binary.f32(i32 35, float %3646, float %3647)  ; FMax(a,b)
  %3677 = call float @dx.op.binary.f32(i32 35, float %3645, float %3676)  ; FMax(a,b)
  %3678 = call float @dx.op.binary.f32(i32 36, float %3646, float %3647)  ; FMin(a,b)
  %3679 = call float @dx.op.binary.f32(i32 36, float %3645, float %3678)  ; FMin(a,b)
  %3680 = fsub fast float %3677, %3679
  %3681 = fdiv fast float 1.000000e+00, %3680
  %3682 = fcmp fast oeq float %3680, 0.000000e+00
  %3683 = select i1 %3682, float 0.000000e+00, float %3681
  %3684 = fcmp fast oeq float %3645, %3677
  br i1 %3684, label %3685, label %3688

; <label>:3685                                    ; preds = %3672
  %3686 = fsub fast float %3646, %3647
  %3687 = fmul fast float %3683, %3686
  br label %3698

; <label>:3688                                    ; preds = %3672
  %3689 = fcmp fast oeq float %3646, %3677
  br i1 %3689, label %3690, label %3694

; <label>:3690                                    ; preds = %3688
  %3691 = fsub fast float %3647, %3645
  %3692 = fmul fast float %3683, %3691
  %3693 = fadd fast float %3692, 2.000000e+00
  br label %3698

; <label>:3694                                    ; preds = %3688
  %3695 = fsub fast float %3645, %3646
  %3696 = fmul fast float %3683, %3695
  %3697 = fadd fast float %3696, 4.000000e+00
  br label %3698

; <label>:3698                                    ; preds = %3694, %3690, %3685
  %3699 = phi float [ %3687, %3685 ], [ %3693, %3690 ], [ %3697, %3694 ]
  %3700 = fmul fast float %3699, 0x3FC5555560000000
  %3701 = call float @dx.op.unary.f32(i32 22, float %3700)  ; Frc(value)
  %3702 = fcmp fast ogt float %3675, 5.000000e-01
  %3703 = fsub fast float 1.000000e+00, %3675
  %3704 = select i1 %3702, float %3703, float %3675
  %3705 = fcmp fast ogt float %3701, 5.000000e-01
  %3706 = fsub fast float 1.000000e+00, %3701
  %3707 = select i1 %3705, float %3706, float %3701
  %3708 = fsub fast float %3704, %3707
  %3709 = call float @dx.op.unary.f32(i32 6, float %3708)  ; FAbs(value)
  %3710 = call float @dx.op.binary.f32(i32 35, float %3709, float %1286)  ; FMax(a,b)
  %3711 = fsub fast float %3710, %3709
  %3712 = fmul fast float %3711, %1277
  %3713 = fadd fast float %1272, 1.000000e+00
  %3714 = fsub fast float 1.000000e+00, %1271
  %3715 = fmul fast float %3713, %3714
  %3716 = fsub fast float %3713, %3715
  %3717 = fsub fast float %3716, %3709
  %3718 = fsub fast float %3717, %3712
  %3719 = call float @dx.op.unary.f32(i32 7, float %3718)  ; Saturate(value)
  %3720 = fdiv fast float %3719, %1272
  %3721 = call float @dx.op.unary.f32(i32 7, float %3720)  ; Saturate(value)
  %3722 = fmul fast float %3721, 2.000000e+00
  %3723 = fsub fast float 3.000000e+00, %3722
  %3724 = fmul fast float %3721, %3721
  %3725 = fmul fast float %3724, %3723
  %3726 = fcmp fast une float %3677, 0.000000e+00
  %3727 = fdiv fast float %3680, %3677
  %3728 = select i1 %3726, float %3727, float 0.000000e+00
  br i1 %3684, label %3729, label %3732

; <label>:3729                                    ; preds = %3698
  %3730 = fsub fast float %3646, %3647
  %3731 = fmul fast float %3683, %3730
  br label %3742

; <label>:3732                                    ; preds = %3698
  %3733 = fcmp fast oeq float %3646, %3677
  br i1 %3733, label %3734, label %3738

; <label>:3734                                    ; preds = %3732
  %3735 = fsub fast float %3647, %3645
  %3736 = fmul fast float %3683, %3735
  %3737 = fadd fast float %3736, 2.000000e+00
  br label %3742

; <label>:3738                                    ; preds = %3732
  %3739 = fsub fast float %3645, %3646
  %3740 = fmul fast float %3683, %3739
  %3741 = fadd fast float %3740, 4.000000e+00
  br label %3742

; <label>:3742                                    ; preds = %3738, %3734, %3729
  %3743 = phi float [ %3731, %3729 ], [ %3737, %3734 ], [ %3741, %3738 ]
  %3744 = fmul fast float %3743, 0x3FC5555560000000
  %3745 = call float @dx.op.unary.f32(i32 22, float %3744)  ; Frc(value)
  %3746 = fadd fast float %3745, %1192
  %3747 = fadd fast float %3728, %1193
  %3748 = fadd fast float %3677, %1194
  %3749 = call float @dx.op.unary.f32(i32 22, float %3746)  ; Frc(value)
  %3750 = call float @dx.op.unary.f32(i32 7, float %3749)  ; Saturate(value)
  %3751 = call float @dx.op.unary.f32(i32 7, float %3747)  ; Saturate(value)
  %3752 = call float @dx.op.unary.f32(i32 7, float %3748)  ; Saturate(value)
  %3753 = fadd fast float %3750, 0x3FE5555560000000
  %3754 = fadd fast float %3750, 0x3FD5555560000000
  %3755 = call float @dx.op.unary.f32(i32 22, float %3750)  ; Frc(value)
  %3756 = call float @dx.op.unary.f32(i32 22, float %3753)  ; Frc(value)
  %3757 = call float @dx.op.unary.f32(i32 22, float %3754)  ; Frc(value)
  %3758 = fmul fast float %3755, 2.000000e+00
  %3759 = fmul fast float %3756, 2.000000e+00
  %3760 = fmul fast float %3757, 2.000000e+00
  %3761 = fadd fast float %3758, -1.000000e+00
  %3762 = fadd fast float %3759, -1.000000e+00
  %3763 = fadd fast float %3760, -1.000000e+00
  %3764 = call float @dx.op.unary.f32(i32 6, float %3761)  ; FAbs(value)
  %3765 = call float @dx.op.unary.f32(i32 6, float %3762)  ; FAbs(value)
  %3766 = call float @dx.op.unary.f32(i32 6, float %3763)  ; FAbs(value)
  %3767 = fmul fast float %3764, 3.000000e+00
  %3768 = fmul fast float %3765, 3.000000e+00
  %3769 = fmul fast float %3766, 3.000000e+00
  %3770 = fadd fast float %3767, -1.000000e+00
  %3771 = fadd fast float %3768, -1.000000e+00
  %3772 = fadd fast float %3769, -1.000000e+00
  %3773 = call float @dx.op.unary.f32(i32 7, float %3770)  ; Saturate(value)
  %3774 = call float @dx.op.unary.f32(i32 7, float %3771)  ; Saturate(value)
  %3775 = call float @dx.op.unary.f32(i32 7, float %3772)  ; Saturate(value)
  %3776 = fadd fast float %3773, -1.000000e+00
  %3777 = fadd fast float %3774, -1.000000e+00
  %3778 = fadd fast float %3775, -1.000000e+00
  %3779 = fmul fast float %3776, %3751
  %3780 = fmul fast float %3777, %3751
  %3781 = fmul fast float %3778, %3751
  %3782 = fadd fast float %3779, 1.000000e+00
  %3783 = fadd fast float %3780, 1.000000e+00
  %3784 = fadd fast float %3781, 1.000000e+00
  %3785 = fmul fast float %3782, %3752
  %3786 = fmul fast float %3783, %3752
  %3787 = fmul fast float %3784, %3752
  %3788 = fsub fast float %3785, %3645
  %3789 = fsub fast float %3786, %3646
  %3790 = fsub fast float %3787, %3647
  %3791 = fmul fast float %3788, %3725
  %3792 = fmul fast float %3789, %3725
  %3793 = fmul fast float %3790, %3725
  %3794 = fadd fast float %3791, %3645
  %3795 = fadd fast float %3792, %3646
  %3796 = fadd fast float %3793, %3647
  %3797 = call float @dx.op.dot3.f32(i32 55, float %254, float %255, float %256, float %3305, float %3306, float %3307)  ; Dot3(ax,ay,az,bx,by,bz)
  %3798 = call float @dx.op.unary.f32(i32 6, float %3797)  ; FAbs(value)
  %3799 = fmul fast float %3546, %1274
  %3800 = fmul fast float %3799, %3798
  %3801 = fadd fast float %1275, -5.000000e-01
  %3802 = fadd fast float %3801, %3800
  %3803 = fmul fast float %3802, 3.500000e+01
  %3804 = fmul fast float %3802, 0x4038D99980000000
  %3805 = fmul fast float %3802, 0x403E733340000000
  %3806 = call float @dx.op.unary.f32(i32 12, float %3804)  ; Cos(value)
  %3807 = call float @dx.op.unary.f32(i32 12, float %3805)  ; Cos(value)
  %3808 = call float @dx.op.unary.f32(i32 12, float %3803)  ; Cos(value)
  %3809 = fmul fast float %3806, -5.000000e-01
  %3810 = fmul fast float %3807, -5.000000e-01
  %3811 = fmul fast float %3808, -5.000000e-01
  %3812 = fadd fast float %3809, 5.000000e-01
  %3813 = fadd fast float %3810, 5.000000e-01
  %3814 = fadd fast float %3811, 5.000000e-01
  %3815 = fmul fast float %3809, %3800
  %3816 = fmul fast float %3810, %3800
  %3817 = fmul fast float %3811, %3800
  %3818 = fsub fast float %3812, %3815
  %3819 = fsub fast float %3813, %3816
  %3820 = fsub fast float %3814, %3817
  %3821 = fmul fast float %3546, %1276
  %3822 = fmul fast float %3794, 2.000000e+00
  %3823 = fmul fast float %3818, %3818
  %3824 = fmul fast float %3823, %3822
  %3825 = fmul fast float %3795, 2.000000e+00
  %3826 = fmul fast float %3819, %3819
  %3827 = fmul fast float %3826, %3825
  %3828 = fmul fast float %3796, 2.000000e+00
  %3829 = fmul fast float %3820, %3820
  %3830 = fmul fast float %3829, %3828
  %3831 = fsub fast float %3824, %3794
  %3832 = fsub fast float %3827, %3795
  %3833 = fsub fast float %3830, %3796
  %3834 = fmul fast float %3831, %3821
  %3835 = fmul fast float %3832, %3821
  %3836 = fmul fast float %3833, %3821
  %3837 = fadd fast float %3834, %3794
  %3838 = fadd fast float %3835, %3795
  %3839 = fadd fast float %3836, %3796
  %3840 = fmul fast float %3725, %1278
  %3841 = call float @dx.op.binary.f32(i32 35, float %3546, float %3840)  ; FMax(a,b)
  %3842 = fmul fast float %3545, %1273
  %3843 = fsub fast float %3842, %3545
  %3844 = fmul fast float %3725, %3843
  %3845 = fadd fast float %3844, %3545
  br label %3846

; <label>:3846                                    ; preds = %3742, %3641
  %3847 = phi float [ %3845, %3742 ], [ %3545, %3641 ]
  %3848 = phi float [ %3841, %3742 ], [ %3546, %3641 ]
  %3849 = phi float [ %3837, %3742 ], [ %3645, %3641 ]
  %3850 = phi float [ %3838, %3742 ], [ %3646, %3641 ]
  %3851 = phi float [ %3839, %3742 ], [ %3647, %3641 ]
  %3852 = select i1 %3130, float %3069, float %2828
  %3853 = fsub float 1.000000e+00, %3852
  %3854 = call float @dx.op.unary.f32(i32 84, float %835)  ; DerivCoarseY(value)
  %3855 = call float @dx.op.unary.f32(i32 84, float %836)  ; DerivCoarseY(value)
  %3856 = call float @dx.op.unary.f32(i32 83, float %835)  ; DerivCoarseX(value)
  %3857 = call float @dx.op.unary.f32(i32 83, float %836)  ; DerivCoarseX(value)
  %3858 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3859 = extractvalue %dx.types.CBufRet.f32 %3858, 0
  %3860 = fmul fast float %3859, %3856
  %3861 = fmul fast float %3859, %3857
  %3862 = extractvalue %dx.types.CBufRet.f32 %3858, 1
  %3863 = fmul fast float %3862, %3854
  %3864 = fmul fast float %3862, %3855
  %3865 = icmp ne i32 %1395, -1
  %3866 = and i32 %3520, 65535
  %3867 = icmp eq i32 %1395, %3866
  %3868 = and i1 %3865, %3867
  br i1 %3868, label %3869, label %3887

; <label>:3869                                    ; preds = %3846
  %3870 = call float @dx.op.dot2.f32(i32 54, float %3860, float %3861, float %3860, float %3861)  ; Dot2(ax,ay,bx,by)
  %3871 = call float @dx.op.dot2.f32(i32 54, float %3863, float %3864, float %3863, float %3864)  ; Dot2(ax,ay,bx,by)
  %3872 = call float @dx.op.unary.f32(i32 24, float %3870)  ; Sqrt(value)
  %3873 = call float @dx.op.unary.f32(i32 24, float %3871)  ; Sqrt(value)
  %3874 = call float @dx.op.binary.f32(i32 35, float %3872, float %3873)  ; FMax(a,b)
  %3875 = call float @dx.op.binary.f32(i32 36, float %3872, float %3873)  ; FMin(a,b)
  %3876 = fdiv fast float %3874, %3875
  %3877 = call float @dx.op.unary.f32(i32 28, float %3876)  ; Round_pi(value)
  %3878 = call float @dx.op.binary.f32(i32 36, float %3877, float 4.000000e+00)  ; FMin(a,b)
  %3879 = fmul fast float %3874, 8.192000e+03
  %3880 = fdiv fast float %3879, %3878
  %3881 = call float @dx.op.unary.f32(i32 23, float %3880)  ; Log(value)
  %3882 = fptoui float %3881 to i32
  %3883 = shl i32 %3882, 20
  %3884 = and i32 %3883, 15728640
  %3885 = and i32 %3520, -15728641
  %3886 = or i32 %3884, %3885
  br label %3887

; <label>:3887                                    ; preds = %3869, %3846
  %3888 = phi i32 [ %3886, %3869 ], [ %3520, %3846 ]
  %3889 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3890 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1434, %dx.types.Handle %3889, float %835, float %836, float undef, float undef, i32 0, i32 0, i32 undef, float %3860, float %3861, float undef, float %3863, float %3864, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3891 = extractvalue %dx.types.ResRet.f32 %3890, 0
  %3892 = extractvalue %dx.types.ResRet.f32 %3890, 1
  %3893 = extractvalue %dx.types.ResRet.f32 %3890, 2
  %3894 = call float @dx.op.unary.f32(i32 84, float %835)  ; DerivCoarseY(value)
  %3895 = call float @dx.op.unary.f32(i32 84, float %836)  ; DerivCoarseY(value)
  %3896 = call float @dx.op.unary.f32(i32 83, float %835)  ; DerivCoarseX(value)
  %3897 = call float @dx.op.unary.f32(i32 83, float %836)  ; DerivCoarseX(value)
  %3898 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3899 = extractvalue %dx.types.CBufRet.f32 %3898, 0
  %3900 = fmul fast float %3899, %3896
  %3901 = fmul fast float %3899, %3897
  %3902 = extractvalue %dx.types.CBufRet.f32 %3898, 1
  %3903 = fmul fast float %3902, %3894
  %3904 = fmul fast float %3902, %3895
  %3905 = icmp ne i32 %1396, -1
  %3906 = and i32 %3888, 65535
  %3907 = icmp eq i32 %1396, %3906
  %3908 = and i1 %3905, %3907
  br i1 %3908, label %3909, label %3927

; <label>:3909                                    ; preds = %3887
  %3910 = call float @dx.op.dot2.f32(i32 54, float %3900, float %3901, float %3900, float %3901)  ; Dot2(ax,ay,bx,by)
  %3911 = call float @dx.op.dot2.f32(i32 54, float %3903, float %3904, float %3903, float %3904)  ; Dot2(ax,ay,bx,by)
  %3912 = call float @dx.op.unary.f32(i32 24, float %3910)  ; Sqrt(value)
  %3913 = call float @dx.op.unary.f32(i32 24, float %3911)  ; Sqrt(value)
  %3914 = call float @dx.op.binary.f32(i32 35, float %3912, float %3913)  ; FMax(a,b)
  %3915 = call float @dx.op.binary.f32(i32 36, float %3912, float %3913)  ; FMin(a,b)
  %3916 = fdiv fast float %3914, %3915
  %3917 = call float @dx.op.unary.f32(i32 28, float %3916)  ; Round_pi(value)
  %3918 = call float @dx.op.binary.f32(i32 36, float %3917, float 4.000000e+00)  ; FMin(a,b)
  %3919 = fmul fast float %3914, 8.192000e+03
  %3920 = fdiv fast float %3919, %3918
  %3921 = call float @dx.op.unary.f32(i32 23, float %3920)  ; Log(value)
  %3922 = fptoui float %3921 to i32
  %3923 = shl i32 %3922, 20
  %3924 = and i32 %3923, 15728640
  %3925 = and i32 %3888, -15728641
  %3926 = or i32 %3924, %3925
  br label %3927

; <label>:3927                                    ; preds = %3909, %3887
  %3928 = phi i32 [ %3926, %3909 ], [ %3888, %3887 ]
  %3929 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3930 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1442, %dx.types.Handle %3929, float %835, float %836, float undef, float undef, i32 0, i32 0, i32 undef, float %3900, float %3901, float undef, float %3903, float %3904, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3931 = extractvalue %dx.types.ResRet.f32 %3930, 3
  %3932 = fcmp fast ult float %1269, 1.000000e+00
  br i1 %3932, label %4125, label %3933

; <label>:3933                                    ; preds = %3927
  %3934 = extractvalue %dx.types.ResRet.f32 %3930, 2
  %3935 = extractvalue %dx.types.ResRet.f32 %3930, 1
  %3936 = extractvalue %dx.types.ResRet.f32 %3930, 0
  %3937 = fmul fast float %3936, 2.000000e+00
  %3938 = fmul fast float %3935, 2.000000e+00
  %3939 = fmul fast float %3934, 2.000000e+00
  %3940 = fadd fast float %3937, -1.000000e+00
  %3941 = fadd fast float %3938, -1.000000e+00
  %3942 = fadd fast float %3939, -1.000000e+00
  %3943 = fmul fast float %1269, 1.600000e+01
  %3944 = fptoui float %3943 to i32
  %3945 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1643, i32 %3944, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3946 = extractvalue %dx.types.ResRet.i32 %3945, 0
  %3947 = extractvalue %dx.types.ResRet.i32 %3945, 1
  %3948 = zext i32 %3946 to i64
  %3949 = zext i32 %3947 to i64
  %3950 = shl nuw i64 %3949, 32
  %3951 = or i64 %3950, %3948
  br label %3952

; <label>:3952                                    ; preds = %3955, %3933
  %3953 = phi i64 [ %3951, %3933 ], [ %3961, %3955 ]
  %3954 = icmp eq i64 %3953, 0
  br i1 %3954, label %4115, label %3955

; <label>:3955                                    ; preds = %3952
  %3956 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3953)  ; FirstbitLo(value)
  %3957 = zext i32 %3956 to i64
  %3958 = and i64 %3957, 63
  %3959 = shl i64 1, %3958
  %3960 = xor i64 %3959, -1
  %3961 = and i64 %3953, %3960
  %3962 = mul i32 %3956, 5
  %3963 = uitofp i32 %3962 to float
  %3964 = fadd fast float %3963, %1269
  %3965 = fadd fast float %3964, 1.000000e+00
  %3966 = fadd fast float %3964, 2.000000e+00
  %3967 = fmul fast float %3966, 1.600000e+01
  %3968 = fptoui float %3967 to i32
  %3969 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1643, i32 %3968, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3970 = extractvalue %dx.types.ResRet.i32 %3969, 0
  %3971 = extractvalue %dx.types.ResRet.i32 %3969, 1
  %3972 = extractvalue %dx.types.ResRet.i32 %3969, 2
  %3973 = extractvalue %dx.types.ResRet.i32 %3969, 3
  %3974 = bitcast i32 %3970 to float
  %3975 = bitcast i32 %3971 to float
  %3976 = bitcast i32 %3972 to float
  %3977 = bitcast i32 %3973 to float
  %3978 = fadd fast float %3964, 3.000000e+00
  %3979 = fmul fast float %3978, 1.600000e+01
  %3980 = fptoui float %3979 to i32
  %3981 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1643, i32 %3980, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3982 = extractvalue %dx.types.ResRet.i32 %3981, 0
  %3983 = extractvalue %dx.types.ResRet.i32 %3981, 1
  %3984 = extractvalue %dx.types.ResRet.i32 %3981, 2
  %3985 = extractvalue %dx.types.ResRet.i32 %3981, 3
  %3986 = bitcast i32 %3982 to float
  %3987 = bitcast i32 %3983 to float
  %3988 = bitcast i32 %3984 to float
  %3989 = bitcast i32 %3985 to float
  %3990 = fadd fast float %3964, 4.000000e+00
  %3991 = fmul fast float %3990, 1.600000e+01
  %3992 = fptoui float %3991 to i32
  %3993 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1643, i32 %3992, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3994 = extractvalue %dx.types.ResRet.i32 %3993, 0
  %3995 = extractvalue %dx.types.ResRet.i32 %3993, 1
  %3996 = extractvalue %dx.types.ResRet.i32 %3993, 2
  %3997 = extractvalue %dx.types.ResRet.i32 %3993, 3
  %3998 = bitcast i32 %3994 to float
  %3999 = bitcast i32 %3995 to float
  %4000 = bitcast i32 %3996 to float
  %4001 = bitcast i32 %3997 to float
  %4002 = fmul fast float %3965, 1.600000e+01
  %4003 = fptoui float %4002 to i32
  %4004 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1643, i32 %4003, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4005 = extractvalue %dx.types.ResRet.i32 %4004, 1
  %4006 = extractvalue %dx.types.ResRet.i32 %4004, 2
  %4007 = bitcast i32 %4005 to float
  %4008 = bitcast i32 %4006 to float
  %4009 = fmul fast float %3974, %3891
  %4010 = call float @dx.op.tertiary.f32(i32 46, float %3892, float %3986, float %4009)  ; FMad(a,b,c)
  %4011 = call float @dx.op.tertiary.f32(i32 46, float %3893, float %3998, float %4010)  ; FMad(a,b,c)
  %4012 = fmul fast float %3975, %3891
  %4013 = call float @dx.op.tertiary.f32(i32 46, float %3892, float %3987, float %4012)  ; FMad(a,b,c)
  %4014 = call float @dx.op.tertiary.f32(i32 46, float %3893, float %3999, float %4013)  ; FMad(a,b,c)
  %4015 = fmul fast float %3976, %3891
  %4016 = call float @dx.op.tertiary.f32(i32 46, float %3892, float %3988, float %4015)  ; FMad(a,b,c)
  %4017 = call float @dx.op.tertiary.f32(i32 46, float %3893, float %4000, float %4016)  ; FMad(a,b,c)
  %4018 = fadd fast float %3977, 1.000000e+00
  %4019 = fadd fast float %3989, 1.000000e+00
  %4020 = fadd fast float %4001, 1.000000e+00
  %4021 = fadd fast float %4018, %4011
  %4022 = fadd fast float %4019, %4014
  %4023 = fadd fast float %4020, %4017
  %4024 = fmul fast float %4021, 5.000000e-01
  %4025 = fmul fast float %4022, 5.000000e-01
  %4026 = fmul fast float %4023, 5.000000e-01
  %4027 = call float @dx.op.unary.f32(i32 27, float %4024)  ; Round_ni(value)
  %4028 = call float @dx.op.unary.f32(i32 27, float %4025)  ; Round_ni(value)
  %4029 = call float @dx.op.unary.f32(i32 27, float %4026)  ; Round_ni(value)
  %4030 = fmul fast float %4027, %4027
  %4031 = fmul fast float %4028, %4028
  %4032 = fadd fast float %4031, %4030
  %4033 = fmul fast float %4029, %4029
  %4034 = fadd fast float %4032, %4033
  %4035 = call float @dx.op.unary.f32(i32 24, float %4034)  ; Sqrt(value)
  %4036 = fcmp fast oeq float %4035, 0.000000e+00
  br i1 %4036, label %4037, label %3952

; <label>:4037                                    ; preds = %3955
  %4038 = call float @dx.op.unary.f32(i32 84, float %4024)  ; DerivCoarseY(value)
  %4039 = call float @dx.op.unary.f32(i32 84, float %4026)  ; DerivCoarseY(value)
  %4040 = call float @dx.op.unary.f32(i32 83, float %4024)  ; DerivCoarseX(value)
  %4041 = call float @dx.op.unary.f32(i32 83, float %4026)  ; DerivCoarseX(value)
  %4042 = fmul fast float %3899, %4040
  %4043 = fmul fast float %3899, %4041
  %4044 = fmul fast float %3902, %4038
  %4045 = fmul fast float %3902, %4039
  %4046 = icmp ne i32 %1397, -1
  %4047 = and i32 %3928, 65535
  %4048 = icmp eq i32 %1397, %4047
  %4049 = and i1 %4046, %4048
  br i1 %4049, label %4050, label %4068

; <label>:4050                                    ; preds = %4037
  %4051 = call float @dx.op.dot2.f32(i32 54, float %4042, float %4043, float %4042, float %4043)  ; Dot2(ax,ay,bx,by)
  %4052 = call float @dx.op.dot2.f32(i32 54, float %4044, float %4045, float %4044, float %4045)  ; Dot2(ax,ay,bx,by)
  %4053 = call float @dx.op.unary.f32(i32 24, float %4051)  ; Sqrt(value)
  %4054 = call float @dx.op.unary.f32(i32 24, float %4052)  ; Sqrt(value)
  %4055 = call float @dx.op.binary.f32(i32 35, float %4053, float %4054)  ; FMax(a,b)
  %4056 = call float @dx.op.binary.f32(i32 36, float %4053, float %4054)  ; FMin(a,b)
  %4057 = fdiv fast float %4055, %4056
  %4058 = call float @dx.op.unary.f32(i32 28, float %4057)  ; Round_pi(value)
  %4059 = call float @dx.op.binary.f32(i32 36, float %4058, float 4.000000e+00)  ; FMin(a,b)
  %4060 = fmul fast float %4055, 8.192000e+03
  %4061 = fdiv fast float %4060, %4059
  %4062 = call float @dx.op.unary.f32(i32 23, float %4061)  ; Log(value)
  %4063 = fptoui float %4062 to i32
  %4064 = shl i32 %4063, 20
  %4065 = and i32 %4064, 15728640
  %4066 = and i32 %3928, -15728641
  %4067 = or i32 %4065, %4066
  br label %4068

; <label>:4068                                    ; preds = %4050, %4037
  %4069 = phi i32 [ %4067, %4050 ], [ %3928, %4037 ]
  %4070 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4071 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1451, %dx.types.Handle %4070, float %4024, float %4026, float %4007, float undef, i32 0, i32 0, i32 undef, float %4042, float %4043, float undef, float %4044, float %4045, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4072 = fadd fast float %3964, 5.000000e+00
  %4073 = fmul fast float %4072, 1.600000e+01
  %4074 = fptoui float %4073 to i32
  %4075 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1643, i32 %4074, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4076 = extractvalue %dx.types.ResRet.i32 %4075, 0
  %4077 = extractvalue %dx.types.ResRet.i32 %4075, 1
  %4078 = extractvalue %dx.types.ResRet.i32 %4075, 2
  %4079 = bitcast i32 %4076 to float
  %4080 = bitcast i32 %4077 to float
  %4081 = bitcast i32 %4078 to float
  %4082 = call float @dx.op.dot3.f32(i32 55, float %4079, float %4080, float %4081, float %4079, float %4080, float %4081)  ; Dot3(ax,ay,az,bx,by,bz)
  %4083 = call float @dx.op.unary.f32(i32 25, float %4082)  ; Rsqrt(value)
  %4084 = fmul fast float %4079, %4083
  %4085 = fmul fast float %4080, %4083
  %4086 = fmul fast float %4081, %4083
  %4087 = call float @dx.op.dot3.f32(i32 55, float %4084, float %4085, float %4086, float %3940, float %3941, float %3942)  ; Dot3(ax,ay,az,bx,by,bz)
  %4088 = fcmp fast olt float %4087, 0.000000e+00
  br i1 %4088, label %4089, label %4116

; <label>:4089                                    ; preds = %4068
  %4090 = extractvalue %dx.types.ResRet.f32 %4071, 3
  %4091 = extractvalue %dx.types.ResRet.f32 %4071, 2
  %4092 = extractvalue %dx.types.ResRet.f32 %4071, 1
  %4093 = extractvalue %dx.types.ResRet.f32 %4071, 0
  %4094 = fadd fast float %4087, 5.000000e-01
  %4095 = fmul fast float %4094, 0x4014000020000000
  %4096 = call float @dx.op.unary.f32(i32 7, float %4095)  ; Saturate(value)
  %4097 = fmul fast float %4096, 2.000000e+00
  %4098 = fsub fast float 3.000000e+00, %4097
  %4099 = fmul fast float %4096, %4096
  %4100 = fmul fast float %4099, %4098
  %4101 = fsub fast float 1.000000e+00, %4100
  %4102 = fmul fast float %4008, %3931
  %4103 = fmul fast float %4102, %4090
  %4104 = fmul fast float %4103, %4101
  %4105 = fsub fast float %4093, %3849
  %4106 = fsub fast float %4092, %3850
  %4107 = fsub fast float %4091, %3851
  %4108 = fmul fast float %4104, %4105
  %4109 = fmul fast float %4104, %4106
  %4110 = fmul fast float %4104, %4107
  %4111 = fadd fast float %4108, %3849
  %4112 = fadd fast float %4109, %3850
  %4113 = fadd fast float %4110, %3851
  %4114 = fsub fast float 1.000000e+00, %4104
  br label %4116

; <label>:4115                                    ; preds = %3952
  br label %4116

; <label>:4116                                    ; preds = %4115, %4089, %4068
  %4117 = phi i32 [ %4069, %4089 ], [ %4069, %4068 ], [ %3928, %4115 ]
  %4118 = phi float [ %4114, %4089 ], [ 1.000000e+00, %4068 ], [ 1.000000e+00, %4115 ]
  %4119 = phi float [ %4111, %4089 ], [ %3849, %4068 ], [ %3849, %4115 ]
  %4120 = phi float [ %4112, %4089 ], [ %3850, %4068 ], [ %3850, %4115 ]
  %4121 = phi float [ %4113, %4089 ], [ %3851, %4068 ], [ %3851, %4115 ]
  %4122 = fmul fast float %4118, %3642
  %4123 = fmul fast float %4118, %3643
  %4124 = fmul fast float %4118, %3644
  br label %4125

; <label>:4125                                    ; preds = %4116, %3927
  %4126 = phi i32 [ %4117, %4116 ], [ %3928, %3927 ]
  %4127 = phi float [ %4118, %4116 ], [ 1.000000e+00, %3927 ]
  %4128 = phi float [ %4122, %4116 ], [ %3642, %3927 ]
  %4129 = phi float [ %4123, %4116 ], [ %3643, %3927 ]
  %4130 = phi float [ %4124, %4116 ], [ %3644, %3927 ]
  %4131 = phi float [ %4119, %4116 ], [ %3849, %3927 ]
  %4132 = phi float [ %4120, %4116 ], [ %3850, %3927 ]
  %4133 = phi float [ %4121, %4116 ], [ %3851, %3927 ]
  %4134 = fmul fast float %1267, 4.800000e+01
  %4135 = fptosi float %4134 to i32
  %4136 = shl nsw i32 %4135, 2
  %4137 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4136, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4138 = extractvalue %dx.types.ResRet.i32 %4137, 0
  %4139 = extractvalue %dx.types.ResRet.i32 %4137, 1
  %4140 = extractvalue %dx.types.ResRet.i32 %4137, 3
  %4141 = bitcast i32 %4138 to float
  %4142 = bitcast i32 %4139 to float
  %4143 = bitcast i32 %4140 to float
  %4144 = fadd fast float %4134, 4.000000e+00
  %4145 = fptosi float %4144 to i32
  %4146 = shl nsw i32 %4145, 2
  %4147 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4146, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4148 = extractvalue %dx.types.ResRet.i32 %4147, 0
  %4149 = extractvalue %dx.types.ResRet.i32 %4147, 1
  %4150 = bitcast i32 %4148 to float
  %4151 = bitcast i32 %4149 to float
  %4152 = fadd fast float %4134, 8.000000e+00
  %4153 = fptosi float %4152 to i32
  %4154 = shl nsw i32 %4153, 2
  %4155 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4154, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4156 = extractvalue %dx.types.ResRet.i32 %4155, 0
  %4157 = extractvalue %dx.types.ResRet.i32 %4155, 1
  %4158 = extractvalue %dx.types.ResRet.i32 %4155, 2
  %4159 = extractvalue %dx.types.ResRet.i32 %4155, 3
  %4160 = bitcast i32 %4156 to float
  %4161 = bitcast i32 %4157 to float
  %4162 = bitcast i32 %4158 to float
  %4163 = bitcast i32 %4159 to float
  %4164 = fadd fast float %4134, 1.200000e+01
  %4165 = fptosi float %4164 to i32
  %4166 = shl nsw i32 %4165, 2
  %4167 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4166, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4168 = extractvalue %dx.types.ResRet.i32 %4167, 0
  %4169 = extractvalue %dx.types.ResRet.i32 %4167, 1
  %4170 = extractvalue %dx.types.ResRet.i32 %4167, 2
  %4171 = extractvalue %dx.types.ResRet.i32 %4167, 3
  %4172 = bitcast i32 %4168 to float
  %4173 = bitcast i32 %4169 to float
  %4174 = bitcast i32 %4170 to float
  %4175 = bitcast i32 %4171 to float
  %4176 = fadd fast float %4134, 1.600000e+01
  %4177 = fptosi float %4176 to i32
  %4178 = shl nsw i32 %4177, 2
  %4179 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4178, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4180 = extractvalue %dx.types.ResRet.i32 %4179, 0
  %4181 = extractvalue %dx.types.ResRet.i32 %4179, 1
  %4182 = bitcast i32 %4180 to float
  %4183 = bitcast i32 %4181 to float
  %4184 = fadd fast float %4134, 2.000000e+01
  %4185 = fptosi float %4184 to i32
  %4186 = shl nsw i32 %4185, 2
  %4187 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4186, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4188 = extractvalue %dx.types.ResRet.i32 %4187, 0
  %4189 = extractvalue %dx.types.ResRet.i32 %4187, 1
  %4190 = extractvalue %dx.types.ResRet.i32 %4187, 2
  %4191 = extractvalue %dx.types.ResRet.i32 %4187, 3
  %4192 = bitcast i32 %4188 to float
  %4193 = bitcast i32 %4189 to float
  %4194 = bitcast i32 %4190 to float
  %4195 = bitcast i32 %4191 to float
  %4196 = fadd fast float %4134, 2.400000e+01
  %4197 = fptosi float %4196 to i32
  %4198 = shl nsw i32 %4197, 2
  %4199 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4198, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4200 = extractvalue %dx.types.ResRet.i32 %4199, 0
  %4201 = extractvalue %dx.types.ResRet.i32 %4199, 1
  %4202 = extractvalue %dx.types.ResRet.i32 %4199, 2
  %4203 = bitcast i32 %4200 to float
  %4204 = bitcast i32 %4201 to float
  %4205 = bitcast i32 %4202 to float
  %4206 = fadd fast float %4134, 2.800000e+01
  %4207 = fptosi float %4206 to i32
  %4208 = shl nsw i32 %4207, 2
  %4209 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4208, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4210 = extractvalue %dx.types.ResRet.i32 %4209, 0
  %4211 = extractvalue %dx.types.ResRet.i32 %4209, 1
  %4212 = extractvalue %dx.types.ResRet.i32 %4209, 2
  %4213 = extractvalue %dx.types.ResRet.i32 %4209, 3
  %4214 = bitcast i32 %4210 to float
  %4215 = bitcast i32 %4211 to float
  %4216 = bitcast i32 %4212 to float
  %4217 = bitcast i32 %4213 to float
  %4218 = fadd fast float %4134, 3.200000e+01
  %4219 = fptosi float %4218 to i32
  %4220 = shl nsw i32 %4219, 2
  %4221 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4220, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4222 = extractvalue %dx.types.ResRet.i32 %4221, 0
  %4223 = bitcast i32 %4222 to float
  %4224 = fadd fast float %4134, 3.600000e+01
  %4225 = fptosi float %4224 to i32
  %4226 = shl nsw i32 %4225, 2
  %4227 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4226, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4228 = extractvalue %dx.types.ResRet.i32 %4227, 0
  %4229 = extractvalue %dx.types.ResRet.i32 %4227, 1
  %4230 = extractvalue %dx.types.ResRet.i32 %4227, 2
  %4231 = extractvalue %dx.types.ResRet.i32 %4227, 3
  %4232 = bitcast i32 %4228 to float
  %4233 = bitcast i32 %4229 to float
  %4234 = bitcast i32 %4230 to float
  %4235 = bitcast i32 %4231 to float
  %4236 = fadd fast float %4134, 4.000000e+01
  %4237 = fptosi float %4236 to i32
  %4238 = shl nsw i32 %4237, 2
  %4239 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4238, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4240 = extractvalue %dx.types.ResRet.i32 %4239, 0
  %4241 = bitcast i32 %4240 to float
  %4242 = fadd fast float %4134, 4.400000e+01
  %4243 = fptosi float %4242 to i32
  %4244 = shl nsw i32 %4243, 2
  %4245 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1641, i32 %4244, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4246 = extractvalue %dx.types.ResRet.i32 %4245, 0
  %4247 = extractvalue %dx.types.ResRet.i32 %4245, 1
  %4248 = extractvalue %dx.types.ResRet.i32 %4245, 2
  %4249 = extractvalue %dx.types.ResRet.i32 %4245, 3
  %4250 = bitcast i32 %4246 to float
  %4251 = bitcast i32 %4247 to float
  %4252 = bitcast i32 %4248 to float
  %4253 = bitcast i32 %4249 to float
  br i1 %3025, label %4267, label %4254

; <label>:4254                                    ; preds = %4125
  %4255 = fptoui float %2818 to i32
  %4256 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1647, i32 %4255, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4257 = extractvalue %dx.types.ResRet.i32 %4256, 0
  %4258 = lshr i32 %4257, 16
  %4259 = and i32 %4258, 255
  %4260 = uitofp i32 %4259 to float
  %4261 = fmul fast float %4260, 0x3F70101020000000
  %4262 = call float @dx.op.binary.f32(i32 35, float %1302, float %4261)  ; FMax(a,b)
  %4263 = lshr i32 %4257, 24
  %4264 = uitofp i32 %4263 to float
  %4265 = fmul fast float %4264, 0x3F70101020000000
  %4266 = call float @dx.op.binary.f32(i32 35, float %1304, float %4265)  ; FMax(a,b)
  br label %4267

; <label>:4267                                    ; preds = %4254, %4125
  %4268 = phi float [ %1304, %4125 ], [ %4266, %4254 ]
  %4269 = phi float [ %1302, %4125 ], [ %4262, %4254 ]
  %4270 = fcmp fast ogt float %1386, 0.000000e+00
  br i1 %4270, label %4271, label %4375

; <label>:4271                                    ; preds = %4267
  %4272 = call float @dx.op.binary.f32(i32 35, float %4132, float %4133)  ; FMax(a,b)
  %4273 = call float @dx.op.binary.f32(i32 35, float %4131, float %4272)  ; FMax(a,b)
  %4274 = call float @dx.op.binary.f32(i32 36, float %4132, float %4133)  ; FMin(a,b)
  %4275 = call float @dx.op.binary.f32(i32 36, float %4131, float %4274)  ; FMin(a,b)
  %4276 = fsub fast float %4273, %4275
  %4277 = fcmp fast une float %4273, 0.000000e+00
  %4278 = fdiv fast float %4276, %4273
  %4279 = select i1 %4277, float %4278, float 0.000000e+00
  %4280 = fdiv fast float 1.000000e+00, %4276
  %4281 = fcmp fast oeq float %4276, 0.000000e+00
  %4282 = select i1 %4281, float 0.000000e+00, float %4280
  %4283 = fcmp fast oeq float %4131, %4273
  br i1 %4283, label %4284, label %4287

; <label>:4284                                    ; preds = %4271
  %4285 = fsub fast float %4132, %4133
  %4286 = fmul fast float %4282, %4285
  br label %4297

; <label>:4287                                    ; preds = %4271
  %4288 = fcmp fast oeq float %4132, %4273
  br i1 %4288, label %4289, label %4293

; <label>:4289                                    ; preds = %4287
  %4290 = fsub fast float %4133, %4131
  %4291 = fmul fast float %4282, %4290
  %4292 = fadd fast float %4291, 2.000000e+00
  br label %4297

; <label>:4293                                    ; preds = %4287
  %4294 = fsub fast float %4131, %4132
  %4295 = fmul fast float %4282, %4294
  %4296 = fadd fast float %4295, 4.000000e+00
  br label %4297

; <label>:4297                                    ; preds = %4293, %4289, %4284
  %4298 = phi float [ %4286, %4284 ], [ %4292, %4289 ], [ %4296, %4293 ]
  %4299 = fmul fast float %4298, 0x3FC5555560000000
  %4300 = call float @dx.op.unary.f32(i32 22, float %4299)  ; Frc(value)
  %4301 = fmul fast float %4300, %1247
  %4302 = fmul fast float %4279, %1248
  %4303 = fmul fast float %4273, %1249
  %4304 = fadd fast float %4301, 0x3FE5555560000000
  %4305 = fadd fast float %4301, 0x3FD5555560000000
  %4306 = call float @dx.op.unary.f32(i32 22, float %4301)  ; Frc(value)
  %4307 = call float @dx.op.unary.f32(i32 22, float %4304)  ; Frc(value)
  %4308 = call float @dx.op.unary.f32(i32 22, float %4305)  ; Frc(value)
  %4309 = fmul fast float %4306, 2.000000e+00
  %4310 = fmul fast float %4307, 2.000000e+00
  %4311 = fmul fast float %4308, 2.000000e+00
  %4312 = fadd fast float %4309, -1.000000e+00
  %4313 = fadd fast float %4310, -1.000000e+00
  %4314 = fadd fast float %4311, -1.000000e+00
  %4315 = call float @dx.op.unary.f32(i32 6, float %4312)  ; FAbs(value)
  %4316 = call float @dx.op.unary.f32(i32 6, float %4313)  ; FAbs(value)
  %4317 = call float @dx.op.unary.f32(i32 6, float %4314)  ; FAbs(value)
  %4318 = fmul fast float %4315, 3.000000e+00
  %4319 = fmul fast float %4316, 3.000000e+00
  %4320 = fmul fast float %4317, 3.000000e+00
  %4321 = fadd fast float %4318, -1.000000e+00
  %4322 = fadd fast float %4319, -1.000000e+00
  %4323 = fadd fast float %4320, -1.000000e+00
  %4324 = call float @dx.op.unary.f32(i32 7, float %4321)  ; Saturate(value)
  %4325 = call float @dx.op.unary.f32(i32 7, float %4322)  ; Saturate(value)
  %4326 = call float @dx.op.unary.f32(i32 7, float %4323)  ; Saturate(value)
  %4327 = fadd fast float %4324, -1.000000e+00
  %4328 = fadd fast float %4325, -1.000000e+00
  %4329 = fadd fast float %4326, -1.000000e+00
  %4330 = fmul fast float %4327, %4302
  %4331 = fmul fast float %4328, %4302
  %4332 = fmul fast float %4329, %4302
  %4333 = fadd fast float %4330, 1.000000e+00
  %4334 = fadd fast float %4331, 1.000000e+00
  %4335 = fadd fast float %4332, 1.000000e+00
  %4336 = fmul fast float %4333, %4303
  %4337 = fmul fast float %4334, %4303
  %4338 = fmul fast float %4335, %4303
  %4339 = fmul fast float %3847, %1384
  %4340 = fsub fast float %4336, %4131
  %4341 = fsub fast float %4337, %4132
  %4342 = fsub fast float %4338, %4133
  %4343 = fmul fast float %4340, %1386
  %4344 = fmul fast float %4341, %1386
  %4345 = fmul fast float %4342, %1386
  %4346 = fadd fast float %4343, %4131
  %4347 = fadd fast float %4344, %4132
  %4348 = fadd fast float %4345, %4133
  %4349 = fsub fast float %4339, %3847
  %4350 = fmul fast float %4349, %1386
  %4351 = fadd fast float %4350, %3847
  %4352 = fsub fast float %3305, %880
  %4353 = fsub fast float %3306, %881
  %4354 = fsub fast float %3307, %882
  %4355 = fmul fast float %4352, %1385
  %4356 = fmul fast float %4353, %1385
  %4357 = fmul fast float %4354, %1385
  %4358 = fsub fast float %880, %3305
  %4359 = fadd fast float %4358, %4355
  %4360 = fsub fast float %881, %3306
  %4361 = fadd fast float %4360, %4356
  %4362 = fsub fast float %882, %3307
  %4363 = fadd fast float %4362, %4357
  %4364 = fmul fast float %4359, %1386
  %4365 = fmul fast float %4361, %1386
  %4366 = fmul fast float %4363, %1386
  %4367 = fadd fast float %4364, %3305
  %4368 = fadd fast float %4365, %3306
  %4369 = fadd fast float %4366, %3307
  %4370 = call float @dx.op.dot3.f32(i32 55, float %4367, float %4368, float %4369, float %4367, float %4368, float %4369)  ; Dot3(ax,ay,az,bx,by,bz)
  %4371 = call float @dx.op.unary.f32(i32 25, float %4370)  ; Rsqrt(value)
  %4372 = fmul fast float %4371, %4367
  %4373 = fmul fast float %4371, %4368
  %4374 = fmul fast float %4371, %4369
  br label %4375

; <label>:4375                                    ; preds = %4297, %4267
  %4376 = phi float [ %4372, %4297 ], [ %3305, %4267 ]
  %4377 = phi float [ %4373, %4297 ], [ %3306, %4267 ]
  %4378 = phi float [ %4374, %4297 ], [ %3307, %4267 ]
  %4379 = phi float [ %4346, %4297 ], [ %4131, %4267 ]
  %4380 = phi float [ %4347, %4297 ], [ %4132, %4267 ]
  %4381 = phi float [ %4348, %4297 ], [ %4133, %4267 ]
  %4382 = phi float [ %4351, %4297 ], [ %3847, %4267 ]
  %4383 = fmul fast float %4127, %3848
  %4384 = fsub fast float %3891, %1205
  %4385 = fsub fast float %3892, %1206
  %4386 = fsub fast float %3893, %1207
  %4387 = fmul fast float %4268, %1377
  %4388 = fmul fast float %4143, %4384
  %4389 = fmul fast float %4143, %4385
  %4390 = fmul fast float %4143, %4386
  %4391 = call float @dx.op.unary.f32(i32 7, float %4387)  ; Saturate(value)
  %4392 = fcmp fast ogt float %4391, 0.000000e+00
  br i1 %4392, label %4393, label %4416

; <label>:4393                                    ; preds = %4375
  %4394 = call float @dx.op.dot3.f32(i32 55, float %3305, float %3306, float %3307, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4395 = fmul fast float %4394, 0x3FC99999A0000000
  %4396 = fmul fast float %4394, 0x3FD3333340000000
  %4397 = fadd fast float %4395, 5.000000e-01
  %4398 = fadd fast float %4397, %4396
  %4399 = call float @dx.op.unary.f32(i32 7, float %4398)  ; Saturate(value)
  %4400 = fmul fast float %4399, %4399
  %4401 = fmul fast float %4400, %4391
  %4402 = fsub fast float 0x3FD9D9D9E0000000, %4379
  %4403 = fsub fast float 0x3FD4141420000000, %4380
  %4404 = fsub fast float 0x3FCD9D9DA0000000, %4381
  %4405 = fmul fast float %4401, %4402
  %4406 = fmul fast float %4401, %4403
  %4407 = fmul fast float %4401, %4404
  %4408 = fadd fast float %4405, %4379
  %4409 = fadd fast float %4406, %4380
  %4410 = fadd fast float %4407, %4381
  %4411 = fsub fast float 1.000000e+00, %4382
  %4412 = fmul fast float %4401, %4411
  %4413 = fadd fast float %4412, %4382
  %4414 = fmul fast float %4401, %4383
  %4415 = fsub fast float %4383, %4414
  br label %4416

; <label>:4416                                    ; preds = %4393, %4375
  %4417 = phi float [ %4415, %4393 ], [ %4383, %4375 ]
  %4418 = phi float [ %4413, %4393 ], [ %4382, %4375 ]
  %4419 = phi float [ %4408, %4393 ], [ %4379, %4375 ]
  %4420 = phi float [ %4409, %4393 ], [ %4380, %4375 ]
  %4421 = phi float [ %4410, %4393 ], [ %4381, %4375 ]
  %4422 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %4423 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4422, i32 %2801, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4424 = extractvalue %dx.types.ResRet.f32 %4423, 3
  %4425 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4422, i32 %2801, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4426 = extractvalue %dx.types.ResRet.f32 %4425, 3
  %4427 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4422, i32 %2801, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4428 = extractvalue %dx.types.ResRet.f32 %4427, 3
  %4429 = fcmp fast ogt float %4223, 0.000000e+00
  %4430 = fcmp fast ogt float %4241, 0.000000e+00
  %4431 = or i1 %4429, %4430
  %4432 = fcmp fast ogt float %4251, 0.000000e+00
  %4433 = or i1 %4431, %4432
  br i1 %4433, label %4434, label %4579

; <label>:4434                                    ; preds = %4416
  %4435 = fadd fast float %4390, %1204
  %4436 = fadd fast float %4389, %1203
  %4437 = fadd fast float %4388, %1202
  %4438 = call float @dx.op.dot3.f32(i32 55, float %4214, float %4215, float %4216, float %4437, float %4436, float %4435)  ; Dot3(ax,ay,az,bx,by,bz)
  %4439 = fsub fast float %4438, %4217
  %4440 = fdiv fast float %4439, %4250
  %4441 = call float @dx.op.unary.f32(i32 7, float %4440)  ; Saturate(value)
  %4442 = fmul fast float %4441, 2.000000e+00
  %4443 = fsub fast float 3.000000e+00, %4442
  %4444 = fmul fast float %4441, %4441
  %4445 = fmul fast float %4444, %4443
  %4446 = fsub fast float 1.000000e+00, %4445
  %4447 = fmul fast float %4446, %4223
  %4448 = fcmp fast olt float %4141, 1.000000e+00
  %4449 = fcmp fast ogt float %4205, 0.000000e+00
  %4450 = or i1 %4448, %4449
  br i1 %4450, label %4451, label %4523

; <label>:4451                                    ; preds = %4434
  %4452 = fmul fast float %1268, %785
  %4453 = fmul fast float %1268, %786
  %4454 = call float @dx.op.unary.f32(i32 84, float %4452)  ; DerivCoarseY(value)
  %4455 = call float @dx.op.unary.f32(i32 84, float %4453)  ; DerivCoarseY(value)
  %4456 = call float @dx.op.unary.f32(i32 83, float %4452)  ; DerivCoarseX(value)
  %4457 = call float @dx.op.unary.f32(i32 83, float %4453)  ; DerivCoarseX(value)
  %4458 = fmul fast float %3899, %4456
  %4459 = fmul fast float %3899, %4457
  %4460 = fmul fast float %3902, %4454
  %4461 = fmul fast float %3902, %4455
  %4462 = icmp ne i32 %1398, -1
  %4463 = and i32 %4126, 65535
  %4464 = icmp eq i32 %1398, %4463
  %4465 = and i1 %4462, %4464
  br i1 %4465, label %4466, label %4484

; <label>:4466                                    ; preds = %4451
  %4467 = call float @dx.op.dot2.f32(i32 54, float %4458, float %4459, float %4458, float %4459)  ; Dot2(ax,ay,bx,by)
  %4468 = call float @dx.op.dot2.f32(i32 54, float %4460, float %4461, float %4460, float %4461)  ; Dot2(ax,ay,bx,by)
  %4469 = call float @dx.op.unary.f32(i32 24, float %4467)  ; Sqrt(value)
  %4470 = call float @dx.op.unary.f32(i32 24, float %4468)  ; Sqrt(value)
  %4471 = call float @dx.op.binary.f32(i32 35, float %4469, float %4470)  ; FMax(a,b)
  %4472 = call float @dx.op.binary.f32(i32 36, float %4469, float %4470)  ; FMin(a,b)
  %4473 = fdiv fast float %4471, %4472
  %4474 = call float @dx.op.unary.f32(i32 28, float %4473)  ; Round_pi(value)
  %4475 = call float @dx.op.binary.f32(i32 36, float %4474, float 4.000000e+00)  ; FMin(a,b)
  %4476 = fmul fast float %4471, 8.192000e+03
  %4477 = fdiv fast float %4476, %4475
  %4478 = call float @dx.op.unary.f32(i32 23, float %4477)  ; Log(value)
  %4479 = fptoui float %4478 to i32
  %4480 = shl i32 %4479, 20
  %4481 = and i32 %4480, 15728640
  %4482 = and i32 %4126, -15728641
  %4483 = or i32 %4481, %4482
  br label %4484

; <label>:4484                                    ; preds = %4466, %4451
  %4485 = phi i32 [ %4483, %4466 ], [ %4126, %4451 ]
  %4486 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4487 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1461, %dx.types.Handle %4486, float %4452, float %4453, float undef, float undef, i32 0, i32 0, i32 undef, float %4458, float %4459, float undef, float %4460, float %4461, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4488 = extractvalue %dx.types.ResRet.f32 %4487, 2
  %4489 = extractvalue %dx.types.ResRet.f32 %4487, 3
  br i1 %4449, label %4490, label %4504

; <label>:4490                                    ; preds = %4484
  %4491 = fmul fast float %4488, %4488
  %4492 = fmul fast float %4491, %4192
  %4493 = fmul fast float %4491, %4193
  %4494 = fmul fast float %4491, %4194
  %4495 = fsub fast float %4492, %4192
  %4496 = fsub fast float %4493, %4193
  %4497 = fsub fast float %4494, %4194
  %4498 = fmul fast float %4495, %4205
  %4499 = fmul fast float %4496, %4205
  %4500 = fmul fast float %4497, %4205
  %4501 = fadd fast float %4498, %4192
  %4502 = fadd fast float %4499, %4193
  %4503 = fadd fast float %4500, %4194
  br label %4504

; <label>:4504                                    ; preds = %4490, %4484
  %4505 = phi float [ %4501, %4490 ], [ %4192, %4484 ]
  %4506 = phi float [ %4502, %4490 ], [ %4193, %4484 ]
  %4507 = phi float [ %4503, %4490 ], [ %4194, %4484 ]
  br i1 %4448, label %4508, label %4523

; <label>:4508                                    ; preds = %4504
  %4509 = fmul fast float %4141, %1266
  %4510 = fsub fast float 1.000000e+00, %4142
  %4511 = fsub fast float 2.000000e+00, %4142
  %4512 = fsub fast float 1.000000e+00, %4509
  %4513 = fmul fast float %4512, %4511
  %4514 = fsub fast float %4510, %4513
  %4515 = fadd fast float %4514, %4489
  %4516 = call float @dx.op.unary.f32(i32 7, float %4515)  ; Saturate(value)
  %4517 = fdiv fast float %4516, %4510
  %4518 = call float @dx.op.unary.f32(i32 7, float %4517)  ; Saturate(value)
  %4519 = fmul fast float %4518, 2.000000e+00
  %4520 = fsub fast float 3.000000e+00, %4519
  %4521 = fmul fast float %4518, %4518
  %4522 = fmul fast float %4521, %4520
  br label %4523

; <label>:4523                                    ; preds = %4508, %4504, %4434
  %4524 = phi i32 [ %4485, %4508 ], [ %4485, %4504 ], [ %4126, %4434 ]
  %4525 = phi float [ %4505, %4508 ], [ %4505, %4504 ], [ %4192, %4434 ]
  %4526 = phi float [ %4506, %4508 ], [ %4506, %4504 ], [ %4193, %4434 ]
  %4527 = phi float [ %4507, %4508 ], [ %4507, %4504 ], [ %4194, %4434 ]
  %4528 = phi float [ %4522, %4508 ], [ 1.000000e+00, %4504 ], [ 1.000000e+00, %4434 ]
  %4529 = fadd fast float %1202, %577
  %4530 = fsub fast float %4529, %4424
  %4531 = fadd fast float %1203, %578
  %4532 = fsub fast float %4531, %4426
  %4533 = fadd fast float %1204, %579
  %4534 = fsub fast float %4533, %4428
  %4535 = call float @dx.op.dot3.f32(i32 55, float %4530, float %4532, float %4534, float %4232, float %4233, float %4234)  ; Dot3(ax,ay,az,bx,by,bz)
  %4536 = fsub fast float %4535, %4235
  %4537 = fdiv fast float %4536, %4250
  %4538 = call float @dx.op.unary.f32(i32 7, float %4537)  ; Saturate(value)
  %4539 = fmul fast float %4538, 2.000000e+00
  %4540 = fsub fast float 3.000000e+00, %4539
  %4541 = fmul fast float %4538, %4538
  %4542 = fmul fast float %4541, %4540
  %4543 = fsub fast float 1.000000e+00, %4542
  %4544 = fmul fast float %4543, %4241
  %4545 = call float @dx.op.binary.f32(i32 35, float %4447, float %4544)  ; FMax(a,b)
  %4546 = call float @dx.op.binary.f32(i32 35, float %4545, float %4251)  ; FMax(a,b)
  %4547 = call float @dx.op.dot3.f32(i32 55, float %3305, float %3306, float %3307, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4548 = fmul fast float %4547, 5.000000e-01
  %4549 = fadd fast float %4548, 5.000000e-01
  %4550 = call float @dx.op.unary.f32(i32 7, float %4549)  ; Saturate(value)
  %4551 = fmul fast float %4252, %3852
  %4552 = fsub fast float 1.000000e+00, %4551
  %4553 = fmul fast float %4550, %4552
  %4554 = fadd fast float %4553, -1.000000e+00
  %4555 = fmul fast float %4554, %4253
  %4556 = fadd fast float %4555, 1.000000e+00
  %4557 = fmul fast float %4546, %4195
  %4558 = fmul fast float %4557, %4556
  %4559 = fcmp fast oeq float %4141, 1.000000e+00
  %4560 = fmul fast float %4558, %1266
  %4561 = select i1 %4559, float %4560, float %4558
  %4562 = fmul fast float %4561, %4528
  %4563 = fsub fast float %4525, %4419
  %4564 = fsub fast float %4526, %4420
  %4565 = fsub fast float %4527, %4421
  %4566 = fmul fast float %4562, %4563
  %4567 = fmul fast float %4562, %4564
  %4568 = fmul fast float %4562, %4565
  %4569 = fadd fast float %4566, %4419
  %4570 = fadd fast float %4567, %4420
  %4571 = fadd fast float %4568, %4421
  %4572 = fsub fast float %4203, %4418
  %4573 = fmul fast float %4562, %4572
  %4574 = fadd fast float %4573, %4418
  %4575 = fsub fast float %4204, %4417
  %4576 = fmul fast float %4562, %4575
  %4577 = fadd fast float %4576, %4417
  %4578 = fsub fast float 1.000000e+00, %4562
  br label %4579

; <label>:4579                                    ; preds = %4523, %4416
  %4580 = phi i32 [ %4524, %4523 ], [ %4126, %4416 ]
  %4581 = phi float [ %4577, %4523 ], [ %4417, %4416 ]
  %4582 = phi float [ %4574, %4523 ], [ %4418, %4416 ]
  %4583 = phi float [ %4569, %4523 ], [ %4419, %4416 ]
  %4584 = phi float [ %4570, %4523 ], [ %4420, %4416 ]
  %4585 = phi float [ %4571, %4523 ], [ %4421, %4416 ]
  %4586 = phi float [ %4578, %4523 ], [ 1.000000e+00, %4416 ]
  %4587 = fmul fast float %4586, %4128
  %4588 = fmul fast float %4586, %4129
  %4589 = fmul fast float %4586, %4130
  %4590 = fcmp fast ogt float %1267, 0.000000e+00
  %4591 = select i1 %4590, float %4183, float %1308
  %4592 = fcmp fast ogt float %1387, 0.000000e+00
  br i1 %4592, label %4593, label %4687

; <label>:4593                                    ; preds = %4579
  %4594 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %4595 = extractvalue %dx.types.CBufRet.f32 %4594, 0
  %4596 = fmul fast float %577, 0x3FB99999A0000000
  %4597 = fmul fast float %578, 0x3FB99999A0000000
  %4598 = fmul fast float %579, 0x3FB99999A0000000
  %4599 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4600 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1631, %dx.types.Handle %4599, float %4596, float %4597, float %4598, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4601 = extractvalue %dx.types.ResRet.f32 %4600, 0
  %4602 = extractvalue %dx.types.ResRet.f32 %4600, 1
  %4603 = extractvalue %dx.types.ResRet.f32 %4600, 2
  %4604 = extractvalue %dx.types.ResRet.f32 %4600, 3
  %4605 = fadd fast float %4601, -5.000000e-01
  %4606 = fadd fast float %4602, -5.000000e-01
  %4607 = fadd fast float %4603, -5.000000e-01
  %4608 = fadd fast float %4604, -5.000000e-01
  %4609 = fmul fast float %4605, 2.000000e+00
  %4610 = fmul fast float %4606, 2.000000e+00
  %4611 = fmul fast float %4607, 2.000000e+00
  %4612 = fmul fast float %4608, 2.000000e+00
  %4613 = fmul fast float %4376, 5.000000e-01
  %4614 = fmul fast float %4377, 5.000000e-01
  %4615 = fmul fast float %4378, 5.000000e-01
  %4616 = fsub fast float %577, %1250
  %4617 = fadd fast float %4616, %4613
  %4618 = fadd fast float %4617, %4609
  %4619 = fsub fast float %578, %1251
  %4620 = fadd fast float %4619, %4614
  %4621 = fadd fast float %4620, %4610
  %4622 = fsub fast float %579, %1252
  %4623 = fadd fast float %4622, %4615
  %4624 = fadd fast float %4623, %4611
  %4625 = fsub fast float %4612, %1253
  %4626 = fmul fast float %4618, %4618
  %4627 = fmul fast float %4621, %4621
  %4628 = fmul fast float %4624, %4624
  %4629 = fmul fast float %4625, %4625
  %4630 = fadd fast float %4627, %4629
  %4631 = fadd fast float %4630, %4626
  %4632 = fadd fast float %4631, %4628
  %4633 = call float @dx.op.unary.f32(i32 24, float %4632)  ; Sqrt(value)
  %4634 = fmul fast float %4633, 5.000000e-01
  %4635 = fmul fast float %4595, 0x3F2A36E2E0000000
  %4636 = fsub fast float %4634, %4635
  %4637 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1621, %dx.types.Handle %4599, float %4636, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4638 = extractvalue %dx.types.ResRet.f32 %4637, 0
  %4639 = extractvalue %dx.types.ResRet.f32 %4637, 1
  %4640 = extractvalue %dx.types.ResRet.f32 %4637, 2
  %4641 = fsub fast float 1.000000e+00, %3136
  %4642 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4643 = extractvalue %dx.types.CBufRet.f32 %4642, 3
  %4644 = fmul fast float %1186, 2.000000e+00
  %4645 = fmul fast float %4644, %1387
  %4646 = fmul fast float %4645, %4641
  %4647 = fmul fast float %4646, %4638
  %4648 = fmul fast float %1187, 2.000000e+00
  %4649 = fmul fast float %4648, %1387
  %4650 = fmul fast float %4649, %4641
  %4651 = fmul fast float %4650, %4639
  %4652 = fmul fast float %1188, 2.000000e+00
  %4653 = fmul fast float %4652, %1387
  %4654 = fmul fast float %4653, %4641
  %4655 = fmul fast float %4654, %4640
  %4656 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4657 = extractvalue %dx.types.CBufRet.f32 %4656, 0
  %4658 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4659 = extractvalue %dx.types.CBufRet.f32 %4658, 1
  %4660 = fmul fast float %4659, %4657
  %4661 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4662 = extractvalue %dx.types.CBufRet.i32 %4661, 1
  %4663 = icmp eq i32 %4662, 0
  br i1 %4663, label %4669, label %4664

; <label>:4664                                    ; preds = %4593
  %4665 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %4666 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %4665, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4667 = extractvalue %dx.types.ResRet.i32 %4666, 0
  %4668 = bitcast i32 %4667 to float
  br label %4669

; <label>:4669                                    ; preds = %4664, %4593
  %4670 = phi float [ %4668, %4664 ], [ 1.000000e+00, %4593 ]
  %4671 = fmul fast float %4660, %4670
  %4672 = extractvalue %dx.types.CBufRet.f32 %4658, 0
  %4673 = fmul fast float %4671, %4672
  %4674 = fdiv fast float %4647, %4673
  %4675 = fdiv fast float %4651, %4673
  %4676 = fdiv fast float %4655, %4673
  %4677 = call float @dx.op.binary.f32(i32 35, float %4674, float 0.000000e+00)  ; FMax(a,b)
  %4678 = call float @dx.op.binary.f32(i32 35, float %4675, float 0.000000e+00)  ; FMax(a,b)
  %4679 = call float @dx.op.binary.f32(i32 35, float %4676, float 0.000000e+00)  ; FMax(a,b)
  %4680 = fadd fast float %4643, 1.000000e+00
  %4681 = fmul fast float %4677, %4680
  %4682 = fmul fast float %4678, %4680
  %4683 = fmul fast float %4679, %4680
  %4684 = fadd fast float %4681, %4587
  %4685 = fadd fast float %4682, %4588
  %4686 = fadd fast float %4683, %4589
  br label %4687

; <label>:4687                                    ; preds = %4669, %4579
  %4688 = phi float [ %4684, %4669 ], [ %4587, %4579 ]
  %4689 = phi float [ %4685, %4669 ], [ %4588, %4579 ]
  %4690 = phi float [ %4686, %4669 ], [ %4589, %4579 ]
  %4691 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %4692 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4691, i32 %2801, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4693 = extractvalue %dx.types.ResRet.f32 %4692, 3
  %4694 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4691, i32 %2801, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4695 = extractvalue %dx.types.ResRet.f32 %4694, 3
  %4696 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %4691, i32 %2801, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4697 = extractvalue %dx.types.ResRet.f32 %4696, 3
  %4698 = call float @dx.op.dot3.f32(i32 55, float %4160, float %4161, float %4162, float %4388, float %4389, float %4390)  ; Dot3(ax,ay,az,bx,by,bz)
  %4699 = fadd fast float %4591, %4151
  %4700 = fcmp fast oeq float %4151, %4699
  %4701 = fadd fast float %4151, 0x3F1A36E2E0000000
  %4702 = select i1 %4700, float %4701, float %4699
  %4703 = fsub fast float %4702, %4151
  %4704 = fsub fast float %4698, %4151
  %4705 = fdiv fast float %4704, %4703
  %4706 = call float @dx.op.unary.f32(i32 7, float %4705)  ; Saturate(value)
  %4707 = fmul fast float %4706, 2.000000e+00
  %4708 = fsub fast float 3.000000e+00, %4707
  %4709 = fmul fast float %4706, %4706
  %4710 = fmul fast float %4709, %4708
  %4711 = fsub fast float 1.000000e+00, %4710
  %4712 = fmul fast float %4711, %4163
  %4713 = fadd fast float %1202, %577
  %4714 = fsub fast float %4713, %4693
  %4715 = fadd fast float %1203, %578
  %4716 = fsub fast float %4715, %4695
  %4717 = fadd fast float %1204, %579
  %4718 = fsub fast float %4717, %4697
  %4719 = call float @dx.op.dot3.f32(i32 55, float %4172, float %4173, float %4174, float %4714, float %4716, float %4718)  ; Dot3(ax,ay,az,bx,by,bz)
  %4720 = fadd fast float %4183, %4175
  %4721 = fcmp fast oeq float %4175, %4720
  %4722 = fadd fast float %4175, 0x3F1A36E2E0000000
  %4723 = select i1 %4721, float %4722, float %4720
  %4724 = fsub fast float %4723, %4175
  %4725 = fsub fast float %4719, %4175
  %4726 = fdiv fast float %4725, %4724
  %4727 = call float @dx.op.unary.f32(i32 7, float %4726)  ; Saturate(value)
  %4728 = fmul fast float %4727, 2.000000e+00
  %4729 = fsub fast float 3.000000e+00, %4728
  %4730 = fmul fast float %4727, %4727
  %4731 = fmul fast float %4730, %4729
  %4732 = fsub fast float 1.000000e+00, %4731
  %4733 = fmul fast float %4732, %4182
  %4734 = call float @dx.op.binary.f32(i32 35, float %4712, float %4733)  ; FMax(a,b)
  %4735 = fmul fast float %4688, 0x3F30624DE0000000
  %4736 = fmul fast float %4689, 0x3F30624DE0000000
  %4737 = fmul fast float %4690, 0x3F30624DE0000000
  %4738 = fcmp fast ogt float %4182, 0.000000e+00
  %4739 = select i1 %4738, float %4734, float %4712
  %4740 = fadd fast float %4735, %1244
  %4741 = fadd fast float %4736, %1245
  %4742 = fadd fast float %4737, %1246
  %4743 = fcmp fast ogt float %4150, 0.000000e+00
  %4744 = select i1 %4743, float %4739, float 0.000000e+00
  %4745 = fsub fast float -0.000000e+00, %254
  %4746 = fsub fast float -0.000000e+00, %255
  %4747 = fsub fast float -0.000000e+00, %256
  %4748 = call float @dx.op.dot3.f32(i32 55, float %4745, float %4746, float %4747, float %880, float %881, float %882)  ; Dot3(ax,ay,az,bx,by,bz)
  %4749 = call float @dx.op.unary.f32(i32 6, float %4748)  ; FAbs(value)
  %4750 = call float @dx.op.binary.f32(i32 35, float %4749, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4751 = fdiv fast float 1.000000e+00, %4750
  %4752 = fmul fast float %4751, %1314
  %4753 = fdiv fast float %4752, %1381
  %4754 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %4755 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4754, i32 0, i32 %126, i32 %127, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4756 = extractvalue %dx.types.ResRet.f32 %4755, 0
  %4757 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4758 = extractvalue %dx.types.CBufRet.f32 %4757, 2
  %4759 = extractvalue %dx.types.CBufRet.f32 %4757, 0
  %4760 = extractvalue %dx.types.CBufRet.f32 %4757, 1
  %4761 = fmul fast float %4760, %4756
  %4762 = fsub fast float %4759, %4761
  %4763 = fdiv fast float %4758, %4762
  %4764 = fmul fast float %4760, %193
  %4765 = fsub fast float %4759, %4764
  %4766 = fdiv fast float %4758, %4765
  %4767 = fsub fast float %4763, %4766
  %4768 = fdiv fast float 1.000000e+00, %4753
  %4769 = fmul fast float %4767, %4768
  %4770 = call float @dx.op.unary.f32(i32 7, float %4769)  ; Saturate(value)
  %4771 = fsub fast float %3305, %880
  %4772 = fsub fast float %3306, %881
  %4773 = fsub fast float %3307, %882
  %4774 = fmul fast float %1378, 1.080000e+03
  %4775 = call float @dx.op.dot3.f32(i32 55, float %254, float %255, float %256, float %3305, float %3306, float %3307)  ; Dot3(ax,ay,az,bx,by,bz)
  %4776 = fmul fast float %4775, %4775
  %4777 = fcmp fast oge float %4776, 0.000000e+00
  %4778 = call float @dx.op.unary.f32(i32 24, float %4776)  ; Sqrt(value)
  %4779 = fsub fast float %4778, %4775
  %4780 = fmul fast float %4779, %3305
  %4781 = fmul fast float %4779, %3306
  %4782 = fmul fast float %4779, %3307
  %4783 = fsub fast float %4745, %4780
  %4784 = fsub fast float %4746, %4781
  %4785 = fsub fast float %4747, %4782
  %4786 = select i1 %4777, float %4783, float 0.000000e+00
  %4787 = select i1 %4777, float %4784, float 0.000000e+00
  %4788 = select i1 %4777, float %4785, float 0.000000e+00
  %4789 = fmul fast float %4771, 1.000000e+01
  %4790 = fmul fast float %4772, 1.000000e+01
  %4791 = fmul fast float %4773, 1.000000e+01
  %4792 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4793 = extractvalue %dx.types.CBufRet.f32 %4792, 3
  %4794 = fmul fast float %4793, 1.080000e+03
  %4795 = fmul fast float %4774, %4770
  %4796 = fcmp fast ogt float %1382, 0.000000e+00
  %4797 = select i1 %4796, float %4789, float %4786
  %4798 = select i1 %4796, float %4790, float %4787
  %4799 = select i1 %4796, float %4791, float %4788
  %4800 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4801 = extractvalue %dx.types.CBufRet.f32 %4800, 0
  %4802 = fmul fast float %4765, %4801
  %4803 = fdiv fast float %4758, %4802
  %4804 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4805 = extractvalue %dx.types.CBufRet.f32 %4804, 0
  %4806 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4807 = extractvalue %dx.types.CBufRet.f32 %4806, 0
  %4808 = extractvalue %dx.types.CBufRet.f32 %4804, 1
  %4809 = extractvalue %dx.types.CBufRet.f32 %4806, 1
  %4810 = extractvalue %dx.types.CBufRet.f32 %4804, 2
  %4811 = extractvalue %dx.types.CBufRet.f32 %4806, 2
  %4812 = fmul fast float %4805, %4797
  %4813 = call float @dx.op.tertiary.f32(i32 46, float %4798, float %4808, float %4812)  ; FMad(a,b,c)
  %4814 = call float @dx.op.tertiary.f32(i32 46, float %4799, float %4810, float %4813)  ; FMad(a,b,c)
  %4815 = fmul fast float %4807, %4797
  %4816 = call float @dx.op.tertiary.f32(i32 46, float %4798, float %4809, float %4815)  ; FMad(a,b,c)
  %4817 = call float @dx.op.tertiary.f32(i32 46, float %4799, float %4811, float %4816)  ; FMad(a,b,c)
  %4818 = fmul fast float %4803, %4794
  %4819 = fdiv fast float %4795, %4818
  %4820 = fmul fast float %4819, %4814
  %4821 = fmul fast float %4819, %4817
  %4822 = fadd fast float %4820, %111
  %4823 = fsub fast float %112, %4821
  %4824 = fptosi float %4822 to i32
  %4825 = fptosi float %4823 to i32
  %4826 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4754, i32 0, i32 %4824, i32 %4825, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4827 = extractvalue %dx.types.ResRet.f32 %4826, 0
  %4828 = fmul fast float %4760, %4827
  %4829 = fsub fast float %4759, %4828
  %4830 = fdiv fast float %4758, %4829
  %4831 = fsub fast float %4766, %4830
  %4832 = extractvalue %dx.types.CBufRet.f32 %4792, 2
  %4833 = fmul fast float %4832, %4822
  %4834 = fmul fast float %4793, %4823
  %4835 = call float @dx.op.unary.f32(i32 27, float %4833)  ; Round_ni(value)
  %4836 = call float @dx.op.unary.f32(i32 27, float %4834)  ; Round_ni(value)
  %4837 = call float @dx.op.unary.f32(i32 6, float %4835)  ; FAbs(value)
  %4838 = call float @dx.op.unary.f32(i32 6, float %4836)  ; FAbs(value)
  %4839 = call float @dx.op.binary.f32(i32 35, float %4837, float %4838)  ; FMax(a,b)
  %4840 = call float @dx.op.binary.f32(i32 35, float %4831, float %4839)  ; FMax(a,b)
  %4841 = fcmp fast ogt float %4840, 0.000000e+00
  %4842 = select i1 %4841, float %111, float %4822
  %4843 = select i1 %4841, float %112, float %4823
  %4844 = fptosi float %4842 to i32
  %4845 = fptosi float %4843 to i32
  %4846 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4754, i32 0, i32 %4844, i32 %4845, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4847 = extractvalue %dx.types.ResRet.f32 %4846, 0
  %4848 = fmul fast float %4760, %4847
  %4849 = fsub fast float %4759, %4848
  %4850 = fdiv fast float %4758, %4849
  %4851 = fsub fast float %4850, %4766
  %4852 = fmul fast float %4851, %4768
  %4853 = call float @dx.op.unary.f32(i32 7, float %4852)  ; Saturate(value)
  %4854 = fmul fast float %4853, %4853
  %4855 = fmul fast float %4854, %4854
  %4856 = fcmp fast ogt float %1383, 0.000000e+00
  %4857 = fmul fast float %4832, %4842
  %4858 = fmul fast float %4793, %4843
  %4859 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4860 = extractvalue %dx.types.CBufRet.f32 %4859, 1
  br i1 %4856, label %4861, label %4871, !dx.controlflow.hints !91

; <label>:4861                                    ; preds = %4687
  %4862 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %4863 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4864 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %4862, %dx.types.Handle %4863, float %4857, float %4858, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4865 = extractvalue %dx.types.ResRet.f32 %4864, 0
  %4866 = extractvalue %dx.types.ResRet.f32 %4864, 1
  %4867 = extractvalue %dx.types.ResRet.f32 %4864, 2
  %4868 = fmul fast float %4860, %4865
  %4869 = fmul fast float %4860, %4866
  %4870 = fmul fast float %4860, %4867
  br label %5673

; <label>:4871                                    ; preds = %4687
  %4872 = fdiv fast float %1379, %4818
  %4873 = fmul fast float %4872, %4853
  %4874 = fptoui float %4842 to i32
  %4875 = fptoui float %4843 to i32
  %4876 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4754, i32 0, i32 %4874, i32 %4875, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4877 = extractvalue %dx.types.ResRet.f32 %4876, 0
  %4878 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4879 = extractvalue %dx.types.CBufRet.f32 %4878, 0
  %4880 = extractvalue %dx.types.CBufRet.f32 %4878, 1
  %4881 = extractvalue %dx.types.CBufRet.f32 %4878, 2
  %4882 = extractvalue %dx.types.CBufRet.f32 %4878, 3
  %4883 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4884 = extractvalue %dx.types.CBufRet.f32 %4883, 0
  %4885 = extractvalue %dx.types.CBufRet.f32 %4883, 1
  %4886 = extractvalue %dx.types.CBufRet.f32 %4883, 2
  %4887 = extractvalue %dx.types.CBufRet.f32 %4883, 3
  %4888 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4889 = extractvalue %dx.types.CBufRet.f32 %4888, 0
  %4890 = extractvalue %dx.types.CBufRet.f32 %4888, 1
  %4891 = extractvalue %dx.types.CBufRet.f32 %4888, 2
  %4892 = extractvalue %dx.types.CBufRet.f32 %4888, 3
  %4893 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4894 = extractvalue %dx.types.CBufRet.f32 %4893, 0
  %4895 = extractvalue %dx.types.CBufRet.f32 %4893, 1
  %4896 = extractvalue %dx.types.CBufRet.f32 %4893, 2
  %4897 = extractvalue %dx.types.CBufRet.f32 %4893, 3
  %4898 = uitofp i32 %4874 to float
  %4899 = uitofp i32 %4875 to float
  %4900 = fmul fast float %4898, 2.000000e+00
  %4901 = fmul fast float %4900, %4832
  %4902 = fmul fast float %4899, 2.000000e+00
  %4903 = fmul fast float %4902, %4793
  %4904 = fadd fast float %4901, -1.000000e+00
  %4905 = fsub fast float 1.000000e+00, %4903
  %4906 = fmul fast float %4904, %4879
  %4907 = call float @dx.op.tertiary.f32(i32 46, float %4905, float %4884, float %4906)  ; FMad(a,b,c)
  %4908 = call float @dx.op.tertiary.f32(i32 46, float %4877, float %4889, float %4907)  ; FMad(a,b,c)
  %4909 = fadd fast float %4908, %4894
  %4910 = fmul fast float %4904, %4880
  %4911 = call float @dx.op.tertiary.f32(i32 46, float %4905, float %4885, float %4910)  ; FMad(a,b,c)
  %4912 = call float @dx.op.tertiary.f32(i32 46, float %4877, float %4890, float %4911)  ; FMad(a,b,c)
  %4913 = fadd fast float %4912, %4895
  %4914 = fmul fast float %4904, %4881
  %4915 = call float @dx.op.tertiary.f32(i32 46, float %4905, float %4886, float %4914)  ; FMad(a,b,c)
  %4916 = call float @dx.op.tertiary.f32(i32 46, float %4877, float %4891, float %4915)  ; FMad(a,b,c)
  %4917 = fadd fast float %4916, %4896
  %4918 = fmul fast float %4904, %4882
  %4919 = call float @dx.op.tertiary.f32(i32 46, float %4905, float %4887, float %4918)  ; FMad(a,b,c)
  %4920 = call float @dx.op.tertiary.f32(i32 46, float %4877, float %4892, float %4919)  ; FMad(a,b,c)
  %4921 = fadd fast float %4920, %4897
  %4922 = fdiv fast float %4909, %4921
  %4923 = fdiv fast float %4913, %4921
  %4924 = fdiv fast float %4917, %4921
  %4925 = fsub fast float %577, %4922
  %4926 = fsub fast float %578, %4923
  %4927 = fsub fast float %579, %4924
  %4928 = fmul fast float %4925, %4925
  %4929 = fmul fast float %4926, %4926
  %4930 = fadd fast float %4929, %4928
  %4931 = fmul fast float %4927, %4927
  %4932 = fadd fast float %4930, %4931
  %4933 = call float @dx.op.unary.f32(i32 24, float %4932)  ; Sqrt(value)
  %4934 = fsub fast float 1.000000e+00, %1380
  %4935 = fmul fast float %4873, %4934
  %4936 = fmul fast float %4873, %1381
  %4937 = fmul fast float %4936, %4933
  %4938 = call float @dx.op.binary.f32(i32 35, float %4937, float 0.000000e+00)  ; FMax(a,b)
  %4939 = call float @dx.op.binary.f32(i32 36, float %4938, float %4873)  ; FMin(a,b)
  %4940 = fsub fast float %4873, %4939
  %4941 = fmul fast float %4935, %4940
  %4942 = fadd fast float %4941, %4939
  %4943 = fmul fast float %4942, 4.000000e+00
  %4944 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %10, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %4945 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4946 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %4944, %dx.types.Handle %4945, float %4857, float %4858, float undef, float undef, i32 0, i32 0, i32 undef, float %4943, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4947 = extractvalue %dx.types.ResRet.f32 %4946, 0
  %4948 = extractvalue %dx.types.ResRet.f32 %4946, 1
  %4949 = extractvalue %dx.types.ResRet.f32 %4946, 2
  %4950 = fmul fast float %4860, %4947
  %4951 = fmul fast float %4860, %4948
  %4952 = fmul fast float %4860, %4949
  %4953 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4954 = extractvalue %dx.types.CBufRet.i32 %4953, 3
  %4955 = and i32 %4954, 1
  %4956 = icmp eq i32 %4955, 0
  br i1 %4956, label %5438, label %4957

; <label>:4957                                    ; preds = %4871
  %4958 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4959 = extractvalue %dx.types.CBufRet.f32 %4958, 0
  %4960 = extractvalue %dx.types.CBufRet.f32 %4958, 1
  %4961 = extractvalue %dx.types.CBufRet.f32 %4958, 3
  %4962 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4963 = extractvalue %dx.types.CBufRet.f32 %4962, 0
  %4964 = extractvalue %dx.types.CBufRet.f32 %4962, 1
  %4965 = extractvalue %dx.types.CBufRet.f32 %4962, 3
  %4966 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4967 = extractvalue %dx.types.CBufRet.f32 %4966, 0
  %4968 = extractvalue %dx.types.CBufRet.f32 %4966, 1
  %4969 = extractvalue %dx.types.CBufRet.f32 %4966, 3
  %4970 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4971 = extractvalue %dx.types.CBufRet.f32 %4970, 0
  %4972 = extractvalue %dx.types.CBufRet.f32 %4970, 1
  %4973 = extractvalue %dx.types.CBufRet.f32 %4970, 3
  %4974 = fmul fast float %4959, %577
  %4975 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4963, float %4974)  ; FMad(a,b,c)
  %4976 = call float @dx.op.tertiary.f32(i32 46, float %579, float %4967, float %4975)  ; FMad(a,b,c)
  %4977 = fadd fast float %4976, %4971
  %4978 = fmul fast float %4960, %577
  %4979 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4964, float %4978)  ; FMad(a,b,c)
  %4980 = call float @dx.op.tertiary.f32(i32 46, float %579, float %4968, float %4979)  ; FMad(a,b,c)
  %4981 = fadd fast float %4980, %4972
  %4982 = fmul fast float %4961, %577
  %4983 = call float @dx.op.tertiary.f32(i32 46, float %578, float %4965, float %4982)  ; FMad(a,b,c)
  %4984 = call float @dx.op.tertiary.f32(i32 46, float %579, float %4969, float %4983)  ; FMad(a,b,c)
  %4985 = fadd fast float %4984, %4973
  %4986 = fdiv fast float %4977, %4985
  %4987 = fdiv fast float %4981, %4985
  %4988 = fmul fast float %4986, 5.000000e-01
  %4989 = fmul fast float %4987, 5.000000e-01
  %4990 = fadd fast float %4988, 5.000000e-01
  %4991 = fsub fast float 5.000000e-01, %4989
  %4992 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4993 = extractvalue %dx.types.CBufRet.f32 %4992, 3
  %4994 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4995 = extractvalue %dx.types.CBufRet.f32 %4994, 3
  %4996 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4997 = extractvalue %dx.types.CBufRet.f32 %4996, 3
  %4998 = fsub fast float %577, %4993
  %4999 = fsub fast float %578, %4995
  %5000 = fsub fast float %579, %4997
  %5001 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %5002 = extractvalue %dx.types.CBufRet.f32 %5001, 0
  %5003 = extractvalue %dx.types.CBufRet.f32 %5001, 1
  %5004 = extractvalue %dx.types.CBufRet.f32 %5001, 2
  %5005 = fmul fast float %4998, %4998
  %5006 = fmul fast float %4999, %4999
  %5007 = fadd fast float %5006, %5005
  %5008 = fmul fast float %5000, %5000
  %5009 = fadd fast float %5007, %5008
  %5010 = call float @dx.op.unary.f32(i32 24, float %5009)  ; Sqrt(value)
  %5011 = fsub fast float %5010, %5003
  %5012 = call float @dx.op.binary.f32(i32 35, float %5011, float 0.000000e+00)  ; FMax(a,b)
  %5013 = call float @dx.op.unary.f32(i32 23, float %5012)  ; Log(value)
  %5014 = fmul fast float %5013, %5004
  %5015 = fadd fast float %5014, %5002
  %5016 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %5017 = extractvalue %dx.types.CBufRet.f32 %5016, 0
  %5018 = extractvalue %dx.types.CBufRet.f32 %5016, 1
  %5019 = fadd fast float %4990, %5017
  %5020 = fadd fast float %4991, %5018
  %5021 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %9, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5022 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5023 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5021, %dx.types.Handle %5022, float %5019, float %5020, float %5015, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5024 = extractvalue %dx.types.ResRet.f32 %5023, 0
  %5025 = extractvalue %dx.types.ResRet.f32 %5023, 1
  %5026 = extractvalue %dx.types.ResRet.f32 %5023, 2
  %5027 = extractvalue %dx.types.ResRet.f32 %5023, 3
  %5028 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5029 = extractvalue %dx.types.CBufRet.i32 %5028, 0
  %5030 = and i32 %5029, 1
  %5031 = icmp eq i32 %5030, 0
  br i1 %5031, label %5438, label %5032

; <label>:5032                                    ; preds = %4957
  %5033 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %5034 = extractvalue %dx.types.CBufRet.f32 %5033, 3
  %5035 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %5036 = extractvalue %dx.types.CBufRet.f32 %5035, 3
  %5037 = fsub fast float 1.000000e+00, %5036
  %5038 = fmul fast float %5037, %5034
  %5039 = fdiv fast float %4998, %5010
  %5040 = fdiv fast float %4999, %5010
  %5041 = fdiv fast float %5000, %5010
  %5042 = call float @dx.op.binary.f32(i32 36, float %5010, float %5038)  ; FMin(a,b)
  %5043 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %5042)  ; FMax(a,b)
  %5044 = fmul fast float %5043, %5039
  %5045 = fmul fast float %5043, %5040
  %5046 = fmul fast float %5043, %5041
  %5047 = fadd fast float %5044, %4993
  %5048 = fadd fast float %5045, %4995
  %5049 = fadd fast float %5046, %4997
  %5050 = fmul fast float %5047, %4959
  %5051 = call float @dx.op.tertiary.f32(i32 46, float %5048, float %4963, float %5050)  ; FMad(a,b,c)
  %5052 = call float @dx.op.tertiary.f32(i32 46, float %5049, float %4967, float %5051)  ; FMad(a,b,c)
  %5053 = fadd fast float %5052, %4971
  %5054 = fmul fast float %5047, %4960
  %5055 = call float @dx.op.tertiary.f32(i32 46, float %5048, float %4964, float %5054)  ; FMad(a,b,c)
  %5056 = call float @dx.op.tertiary.f32(i32 46, float %5049, float %4968, float %5055)  ; FMad(a,b,c)
  %5057 = fadd fast float %5056, %4972
  %5058 = fmul fast float %5047, %4961
  %5059 = call float @dx.op.tertiary.f32(i32 46, float %5048, float %4965, float %5058)  ; FMad(a,b,c)
  %5060 = call float @dx.op.tertiary.f32(i32 46, float %5049, float %4969, float %5059)  ; FMad(a,b,c)
  %5061 = fadd fast float %5060, %4973
  %5062 = fdiv fast float %5053, %5061
  %5063 = fdiv fast float %5057, %5061
  %5064 = fmul fast float %5062, 5.000000e-01
  %5065 = fmul fast float %5063, 5.000000e-01
  %5066 = fadd fast float %5064, 5.000000e-01
  %5067 = fsub fast float 5.000000e-01, %5065
  %5068 = fmul fast float %5044, %5044
  %5069 = fmul fast float %5045, %5045
  %5070 = fadd fast float %5069, %5068
  %5071 = fmul fast float %5046, %5046
  %5072 = fadd fast float %5070, %5071
  %5073 = call float @dx.op.unary.f32(i32 24, float %5072)  ; Sqrt(value)
  %5074 = fsub fast float %5073, %5003
  %5075 = call float @dx.op.binary.f32(i32 35, float %5074, float 0.000000e+00)  ; FMax(a,b)
  %5076 = call float @dx.op.unary.f32(i32 23, float %5075)  ; Log(value)
  %5077 = fmul fast float %5076, %5004
  %5078 = fadd fast float %5077, %5002
  %5079 = fadd fast float %5066, %5017
  %5080 = fadd fast float %5067, %5018
  %5081 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5021, %dx.types.Handle %5022, float %5079, float %5080, float %5078, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5082 = extractvalue %dx.types.ResRet.f32 %5081, 0
  %5083 = extractvalue %dx.types.ResRet.f32 %5081, 1
  %5084 = extractvalue %dx.types.ResRet.f32 %5081, 2
  %5085 = extractvalue %dx.types.ResRet.f32 %5081, 3
  %5086 = extractvalue %dx.types.CBufRet.f32 %5035, 2
  %5087 = call float @dx.op.binary.f32(i32 36, float %5010, float %5086)  ; FMin(a,b)
  %5088 = fsub fast float %5087, %5038
  %5089 = fcmp fast ogt float %5088, 0.000000e+00
  br i1 %5089, label %5090, label %5438

; <label>:5090                                    ; preds = %5032
  %5091 = extractvalue %dx.types.CBufRet.i32 %5028, 1
  %5092 = lshr i32 %5091, 16
  %5093 = and i32 %5092, 255
  %5094 = uitofp i32 %5093 to float
  %5095 = lshr i32 %5091, 8
  %5096 = and i32 %5095, 255
  %5097 = uitofp i32 %5096 to float
  %5098 = and i32 %5091, 255
  %5099 = uitofp i32 %5098 to float
  %5100 = fmul fast float %5099, 0x3F70101020000000
  %5101 = fmul fast float %5097, 0x3F70101020000000
  %5102 = fmul fast float %5094, 0x3F70101020000000
  %5103 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5104 = extractvalue %dx.types.CBufRet.f32 %5103, 3
  %5105 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5106 = extractvalue %dx.types.CBufRet.i32 %5105, 0
  %5107 = lshr i32 %5106, 16
  %5108 = and i32 %5107, 255
  %5109 = uitofp i32 %5108 to float
  %5110 = lshr i32 %5106, 8
  %5111 = and i32 %5110, 255
  %5112 = uitofp i32 %5111 to float
  %5113 = and i32 %5106, 255
  %5114 = uitofp i32 %5113 to float
  %5115 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5116 = extractvalue %dx.types.CBufRet.f32 %5115, 1
  %5117 = fmul fast float %5116, 0x3F70101020000000
  %5118 = fmul fast float %5117, %5114
  %5119 = fmul fast float %5117, %5112
  %5120 = fmul fast float %5117, %5109
  %5121 = extractvalue %dx.types.CBufRet.f32 %5115, 2
  %5122 = extractvalue %dx.types.CBufRet.f32 %5115, 3
  %5123 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %5124 = extractvalue %dx.types.CBufRet.f32 %5123, 2
  %5125 = call float @dx.op.binary.f32(i32 36, float %5088, float %5124)  ; FMin(a,b)
  %5126 = extractvalue %dx.types.CBufRet.f32 %5123, 3
  %5127 = call float @dx.op.binary.f32(i32 36, float %5088, float %5126)  ; FMin(a,b)
  %5128 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %5129 = extractvalue %dx.types.CBufRet.f32 %5128, 0
  %5130 = fmul fast float %5129, %5125
  %5131 = fmul fast float %5129, %5127
  %5132 = extractvalue %dx.types.CBufRet.f32 %5128, 1
  %5133 = fadd fast float %5130, %5132
  %5134 = fadd fast float %5131, %5132
  %5135 = fmul fast float %5133, %5133
  %5136 = fmul fast float %5135, %5133
  %5137 = fmul fast float %5134, %5134
  %5138 = fmul fast float %5137, %5134
  %5139 = fcmp fast une float %5121, 0.000000e+00
  %5140 = extractvalue %dx.types.CBufRet.f32 %5128, 2
  br i1 %5139, label %5141, label %5269

; <label>:5141                                    ; preds = %5090
  %5142 = fmul fast float %5121, %5040
  %5143 = fdiv fast float 1.000000e+00, %5142
  %5144 = fcmp fast ogt float %5140, 0.000000e+00
  br i1 %5144, label %5145, label %5157

; <label>:5145                                    ; preds = %5141
  %5146 = fmul fast float %5125, %5040
  %5147 = fsub fast float %5048, %5122
  %5148 = fadd fast float %5147, %5146
  %5149 = fmul fast float %5121, 0xBFF7154760000000
  %5150 = fmul fast float %5149, %5148
  %5151 = call float @dx.op.unary.f32(i32 21, float %5150)  ; Exp(value)
  %5152 = fmul fast float %5149, %5147
  %5153 = call float @dx.op.unary.f32(i32 21, float %5152)  ; Exp(value)
  %5154 = fsub fast float %5151, %5153
  %5155 = fmul fast float %5140, %5143
  %5156 = fmul fast float %5155, %5154
  br label %5157

; <label>:5157                                    ; preds = %5145, %5141
  %5158 = phi float [ %5156, %5145 ], [ 0.000000e+00, %5141 ]
  %5159 = call float @dx.op.unary.f32(i32 6, float %5142)  ; FAbs(value)
  %5160 = fcmp fast olt float %5159, 0x3F489374C0000000
  %5161 = fsub fast float %5048, %5122
  %5162 = fmul fast float %5121, 0xBFF7154760000000
  %5163 = fmul fast float %5125, %5040
  %5164 = fadd fast float %5161, %5163
  %5165 = fmul fast float %5162, %5164
  %5166 = call float @dx.op.unary.f32(i32 21, float %5165)  ; Exp(value)
  br i1 %5160, label %5167, label %5217

; <label>:5167                                    ; preds = %5157
  %5168 = fsub fast float %5127, %5125
  %5169 = fmul fast float %5168, %5142
  %5170 = fmul fast float %5169, %5169
  %5171 = fmul fast float %5170, 5.000000e-01
  %5172 = fsub fast float 1.000000e+00, %5169
  %5173 = fadd fast float %5171, %5172
  %5174 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %5175 = extractvalue %dx.types.CBufRet.f32 %5174, 0
  %5176 = extractvalue %dx.types.CBufRet.f32 %5174, 1
  %5177 = extractvalue %dx.types.CBufRet.f32 %5174, 2
  %5178 = fmul fast float %5142, %5142
  %5179 = fmul fast float %5176, %5142
  %5180 = fmul fast float %5178, %5177
  %5181 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %5182 = extractvalue %dx.types.CBufRet.f32 %5181, 0
  %5183 = extractvalue %dx.types.CBufRet.f32 %5181, 1
  %5184 = extractvalue %dx.types.CBufRet.f32 %5181, 2
  %5185 = extractvalue %dx.types.CBufRet.f32 %5181, 3
  %5186 = fmul fast float %5138, %5134
  %5187 = call float @dx.op.dot4.f32(i32 56, float %5186, float %5138, float %5137, float %5134, float %5182, float %5183, float %5184, float %5185)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5188 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %5189 = extractvalue %dx.types.CBufRet.f32 %5188, 0
  %5190 = extractvalue %dx.types.CBufRet.f32 %5188, 1
  %5191 = extractvalue %dx.types.CBufRet.f32 %5188, 2
  %5192 = extractvalue %dx.types.CBufRet.f32 %5188, 3
  %5193 = fmul fast float %5138, %5137
  %5194 = fmul fast float %5137, %5137
  %5195 = call float @dx.op.dot4.f32(i32 56, float %5193, float %5194, float %5138, float %5137, float %5189, float %5190, float %5191, float %5192)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5196 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %5197 = extractvalue %dx.types.CBufRet.f32 %5196, 0
  %5198 = extractvalue %dx.types.CBufRet.f32 %5196, 1
  %5199 = extractvalue %dx.types.CBufRet.f32 %5196, 2
  %5200 = extractvalue %dx.types.CBufRet.f32 %5196, 3
  %5201 = fmul fast float %5138, %5138
  %5202 = call float @dx.op.dot4.f32(i32 56, float %5201, float %5193, float %5186, float %5138, float %5197, float %5198, float %5199, float %5200)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5203 = fmul fast float %5175, %5173
  %5204 = fmul fast float %5179, %5172
  %5205 = call float @dx.op.dot3.f32(i32 55, float %5203, float %5204, float %5180, float %5187, float %5195, float %5202)  ; Dot3(ax,ay,az,bx,by,bz)
  %5206 = fmul fast float %5136, %5133
  %5207 = call float @dx.op.dot4.f32(i32 56, float %5206, float %5136, float %5135, float %5133, float %5182, float %5183, float %5184, float %5185)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5208 = fmul fast float %5136, %5135
  %5209 = fmul fast float %5135, %5135
  %5210 = call float @dx.op.dot4.f32(i32 56, float %5208, float %5209, float %5136, float %5135, float %5189, float %5190, float %5191, float %5192)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5211 = fmul fast float %5136, %5136
  %5212 = call float @dx.op.dot4.f32(i32 56, float %5211, float %5208, float %5206, float %5136, float %5197, float %5198, float %5199, float %5200)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5213 = call float @dx.op.dot3.f32(i32 55, float %5175, float %5179, float %5180, float %5207, float %5210, float %5212)  ; Dot3(ax,ay,az,bx,by,bz)
  %5214 = fsub fast float %5205, %5213
  %5215 = fmul fast float %5166, %5214
  %5216 = fsub fast float -0.000000e+00, %5215
  br label %5248

; <label>:5217                                    ; preds = %5157
  %5218 = fmul fast float %5143, %5143
  %5219 = fmul fast float %5218, %5143
  %5220 = fmul fast float %5219, %5143
  %5221 = fmul fast float %5127, %5040
  %5222 = fadd fast float %5161, %5221
  %5223 = fmul fast float %5162, %5222
  %5224 = call float @dx.op.unary.f32(i32 21, float %5223)  ; Exp(value)
  %5225 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5226 = extractvalue %dx.types.CBufRet.f32 %5225, 0
  %5227 = extractvalue %dx.types.CBufRet.f32 %5225, 1
  %5228 = extractvalue %dx.types.CBufRet.f32 %5225, 2
  %5229 = extractvalue %dx.types.CBufRet.f32 %5225, 3
  %5230 = call float @dx.op.dot4.f32(i32 56, float %5138, float %5137, float %5134, float 1.000000e+00, float %5226, float %5227, float %5228, float %5229)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5231 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5232 = extractvalue %dx.types.CBufRet.f32 %5231, 0
  %5233 = extractvalue %dx.types.CBufRet.f32 %5231, 1
  %5234 = extractvalue %dx.types.CBufRet.f32 %5231, 2
  %5235 = call float @dx.op.dot3.f32(i32 55, float %5137, float %5134, float 1.000000e+00, float %5232, float %5233, float %5234)  ; Dot3(ax,ay,az,bx,by,bz)
  %5236 = extractvalue %dx.types.CBufRet.f32 %5123, 0
  %5237 = extractvalue %dx.types.CBufRet.f32 %5123, 1
  %5238 = call float @dx.op.dot2.f32(i32 54, float %5134, float 1.000000e+00, float %5236, float %5237)  ; Dot2(ax,ay,bx,by)
  %5239 = extractvalue %dx.types.CBufRet.f32 %5231, 3
  %5240 = call float @dx.op.dot4.f32(i32 56, float %5143, float %5218, float %5219, float %5220, float %5230, float %5235, float %5238, float %5239)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5241 = fmul fast float %5240, %5224
  %5242 = call float @dx.op.dot4.f32(i32 56, float %5136, float %5135, float %5133, float 1.000000e+00, float %5226, float %5227, float %5228, float %5229)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5243 = call float @dx.op.dot3.f32(i32 55, float %5135, float %5133, float 1.000000e+00, float %5232, float %5233, float %5234)  ; Dot3(ax,ay,az,bx,by,bz)
  %5244 = call float @dx.op.dot2.f32(i32 54, float %5133, float 1.000000e+00, float %5236, float %5237)  ; Dot2(ax,ay,bx,by)
  %5245 = call float @dx.op.dot4.f32(i32 56, float %5143, float %5218, float %5219, float %5220, float %5242, float %5243, float %5244, float %5239)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5246 = fmul fast float %5245, %5166
  %5247 = fsub fast float %5241, %5246
  br label %5248

; <label>:5248                                    ; preds = %5217, %5167
  %5249 = phi float [ %5216, %5167 ], [ %5247, %5217 ]
  %5250 = fadd fast float %5249, %5158
  %5251 = extractvalue %dx.types.CBufRet.f32 %5128, 3
  %5252 = fcmp fast ogt float %5251, 0.000000e+00
  br i1 %5252, label %5253, label %5286

; <label>:5253                                    ; preds = %5248
  %5254 = fmul fast float %5088, %5040
  %5255 = fadd fast float %5254, %5048
  %5256 = fsub fast float %5255, %5122
  %5257 = fmul fast float %5121, 0xBFF7154760000000
  %5258 = fmul fast float %5257, %5256
  %5259 = call float @dx.op.unary.f32(i32 21, float %5258)  ; Exp(value)
  %5260 = fmul fast float %5127, %5040
  %5261 = fsub fast float %5048, %5122
  %5262 = fadd fast float %5261, %5260
  %5263 = fmul fast float %5257, %5262
  %5264 = call float @dx.op.unary.f32(i32 21, float %5263)  ; Exp(value)
  %5265 = fsub fast float %5259, %5264
  %5266 = fmul fast float %5251, %5143
  %5267 = fmul fast float %5266, %5265
  %5268 = fadd fast float %5267, %5250
  br label %5286

; <label>:5269                                    ; preds = %5090
  %5270 = fmul fast float %5140, %5125
  %5271 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5272 = extractvalue %dx.types.CBufRet.f32 %5271, 0
  %5273 = extractvalue %dx.types.CBufRet.f32 %5271, 1
  %5274 = extractvalue %dx.types.CBufRet.f32 %5271, 2
  %5275 = extractvalue %dx.types.CBufRet.f32 %5271, 3
  %5276 = call float @dx.op.dot4.f32(i32 56, float %5272, float %5273, float %5274, float %5275, float %5138, float %5137, float %5134, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5277 = fmul fast float %5276, %5134
  %5278 = call float @dx.op.dot4.f32(i32 56, float %5272, float %5273, float %5274, float %5275, float %5136, float %5135, float %5133, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5279 = fmul fast float %5278, %5133
  %5280 = fadd fast float %5270, %5277
  %5281 = fsub fast float %5279, %5280
  %5282 = extractvalue %dx.types.CBufRet.f32 %5128, 3
  %5283 = fsub fast float %5088, %5127
  %5284 = fmul fast float %5282, %5283
  %5285 = fsub fast float %5281, %5284
  br label %5286

; <label>:5286                                    ; preds = %5269, %5253, %5248
  %5287 = phi float [ %5285, %5269 ], [ %5268, %5253 ], [ %5250, %5248 ]
  %5288 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5287)  ; IsFinite(value)
  br i1 %5288, label %5289, label %5292

; <label>:5289                                    ; preds = %5286
  %5290 = fmul fast float %5287, 0x3FF7154760000000
  %5291 = call float @dx.op.unary.f32(i32 21, float %5290)  ; Exp(value)
  br label %5292

; <label>:5292                                    ; preds = %5289, %5286
  %5293 = phi float [ %5291, %5289 ], [ 0.000000e+00, %5286 ]
  %5294 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %38, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5295 = extractvalue %dx.types.CBufRet.i32 %5294, 3
  %5296 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %44, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5297 = extractvalue %dx.types.CBufRet.i32 %5296, 2
  %5298 = and i32 %5295, 255
  %5299 = and i32 %5298, %5297
  %5300 = icmp eq i32 %5299, 0
  br i1 %5300, label %5407, label %5301

; <label>:5301                                    ; preds = %5292
  %5302 = fsub fast float -0.000000e+00, %5039
  %5303 = fsub fast float -0.000000e+00, %5040
  %5304 = fsub fast float -0.000000e+00, %5041
  %5305 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %38, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5306 = extractvalue %dx.types.CBufRet.f32 %5305, 0
  %5307 = extractvalue %dx.types.CBufRet.f32 %5305, 1
  %5308 = extractvalue %dx.types.CBufRet.f32 %5305, 2
  %5309 = call float @dx.op.dot3.f32(i32 55, float %5306, float %5307, float %5308, float %5302, float %5303, float %5304)  ; Dot3(ax,ay,az,bx,by,bz)
  %5310 = fmul fast float %5104, %5104
  %5311 = fadd fast float %5310, 1.000000e+00
  %5312 = fmul fast float %5104, 2.000000e+00
  %5313 = fmul fast float %5312, %5309
  %5314 = fadd fast float %5311, %5313
  %5315 = fsub fast float 1.000000e+00, %5310
  %5316 = fmul fast float %5315, 0x3FB45F3060000000
  %5317 = call float @dx.op.unary.f32(i32 24, float %5314)  ; Sqrt(value)
  %5318 = fmul fast float %5314, %5317
  %5319 = call float @dx.op.binary.f32(i32 35, float %5318, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5320 = fdiv fast float %5316, %5319
  %5321 = fmul fast float %5100, %5320
  %5322 = fmul fast float %5101, %5320
  %5323 = fmul fast float %5102, %5320
  %5324 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %38, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5325 = extractvalue %dx.types.CBufRet.f32 %5324, 0
  %5326 = extractvalue %dx.types.CBufRet.f32 %5324, 1
  %5327 = extractvalue %dx.types.CBufRet.f32 %5324, 2
  %5328 = fmul fast float %5321, %5325
  %5329 = fmul fast float %5322, %5326
  %5330 = fmul fast float %5323, %5327
  %5331 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %38, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5332 = extractvalue %dx.types.CBufRet.i32 %5331, 3
  %5333 = icmp eq i32 %5332, 0
  br i1 %5333, label %5400, label %5334

; <label>:5334                                    ; preds = %5301
  %5335 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5336 = extractvalue %dx.types.CBufRet.f32 %5335, 3
  %5337 = fadd fast float %5336, %5048
  %5338 = fmul fast float %5047, 0x3F50624DE0000000
  %5339 = fmul fast float %5049, 0x3F50624DE0000000
  %5340 = fmul fast float %5337, 0x3F50624DE0000000
  %5341 = fmul fast float %5338, %5338
  %5342 = fmul fast float %5339, %5339
  %5343 = fadd fast float %5341, %5342
  %5344 = fmul fast float %5340, %5340
  %5345 = fadd fast float %5343, %5344
  %5346 = call float @dx.op.unary.f32(i32 24, float %5345)  ; Sqrt(value)
  %5347 = fdiv fast float %5338, %5346
  %5348 = fdiv fast float %5339, %5346
  %5349 = fdiv fast float %5340, %5346
  %5350 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5351 = extractvalue %dx.types.CBufRet.f32 %5350, 0
  %5352 = extractvalue %dx.types.CBufRet.f32 %5350, 1
  %5353 = extractvalue %dx.types.CBufRet.f32 %5350, 2
  %5354 = call float @dx.op.dot3.f32(i32 55, float %5351, float %5353, float %5352, float %5347, float %5348, float %5349)  ; Dot3(ax,ay,az,bx,by,bz)
  %5355 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5356 = extractvalue %dx.types.CBufRet.f32 %5355, 3
  %5357 = fmul fast float %5356, 0x3F50624DE0000000
  %5358 = fmul fast float %5336, 0x3F50624DE0000000
  %5359 = fmul fast float %5357, %5357
  %5360 = fmul fast float %5358, %5358
  %5361 = fsub fast float %5359, %5360
  %5362 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5361)  ; FMax(a,b)
  %5363 = call float @dx.op.unary.f32(i32 24, float %5362)  ; Sqrt(value)
  %5364 = fmul fast float %5346, %5346
  %5365 = fsub fast float %5364, %5360
  %5366 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5365)  ; FMax(a,b)
  %5367 = call float @dx.op.unary.f32(i32 24, float %5366)  ; Sqrt(value)
  %5368 = fmul fast float %5354, %5354
  %5369 = fadd fast float %5368, -1.000000e+00
  %5370 = fmul fast float %5364, %5369
  %5371 = fadd fast float %5359, %5370
  %5372 = fmul fast float %5354, %5346
  %5373 = call float @dx.op.unary.f32(i32 24, float %5371)  ; Sqrt(value)
  %5374 = fsub fast float %5373, %5372
  %5375 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5374)  ; FMax(a,b)
  %5376 = fsub fast float %5357, %5346
  %5377 = fsub fast float %5375, %5376
  %5378 = fsub fast float %5363, %5376
  %5379 = fadd fast float %5378, %5367
  %5380 = fdiv fast float %5377, %5379
  %5381 = fcmp fast ogt float %5380, 1.000000e+00
  br i1 %5381, label %5400, label %5382

; <label>:5382                                    ; preds = %5334
  %5383 = fdiv fast float %5367, %5363
  %5384 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %11, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %5385 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5384, %dx.types.Handle %5022, float %5380, float %5383, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5386 = extractvalue %dx.types.ResRet.f32 %5385, 0
  %5387 = extractvalue %dx.types.ResRet.f32 %5385, 1
  %5388 = extractvalue %dx.types.ResRet.f32 %5385, 2
  %5389 = extractvalue %dx.types.CBufRet.f32 %5355, 1
  %5390 = fmul fast float %5389, %5386
  %5391 = fmul fast float %5389, %5387
  %5392 = fmul fast float %5389, %5388
  %5393 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5394 = extractvalue %dx.types.CBufRet.f32 %5393, 0
  %5395 = extractvalue %dx.types.CBufRet.f32 %5393, 1
  %5396 = extractvalue %dx.types.CBufRet.f32 %5393, 2
  %5397 = fadd fast float %5390, %5394
  %5398 = fadd fast float %5391, %5395
  %5399 = fadd fast float %5392, %5396
  br label %5400

; <label>:5400                                    ; preds = %5382, %5334, %5301
  %5401 = phi float [ 1.000000e+00, %5301 ], [ %5397, %5382 ], [ 0.000000e+00, %5334 ]
  %5402 = phi float [ 1.000000e+00, %5301 ], [ %5398, %5382 ], [ 0.000000e+00, %5334 ]
  %5403 = phi float [ 1.000000e+00, %5301 ], [ %5399, %5382 ], [ 0.000000e+00, %5334 ]
  %5404 = fmul fast float %5328, %5401
  %5405 = fmul fast float %5329, %5402
  %5406 = fmul fast float %5330, %5403
  br label %5407

; <label>:5407                                    ; preds = %5400, %5292
  %5408 = phi float [ %5404, %5400 ], [ 0.000000e+00, %5292 ]
  %5409 = phi float [ %5405, %5400 ], [ 0.000000e+00, %5292 ]
  %5410 = phi float [ %5406, %5400 ], [ 0.000000e+00, %5292 ]
  %5411 = fadd fast float %5408, %5118
  %5412 = fadd fast float %5409, %5119
  %5413 = fadd fast float %5410, %5120
  %5414 = fsub fast float 1.000000e+00, %5293
  %5415 = fmul fast float %5414, %5085
  %5416 = fmul fast float %5415, %5411
  %5417 = fmul fast float %5415, %5412
  %5418 = fmul fast float %5415, %5413
  %5419 = fmul fast float %5293, %5085
  %5420 = fmul fast float %5036, %5034
  %5421 = fdiv fast float %5088, %5420
  %5422 = call float @dx.op.unary.f32(i32 7, float %5421)  ; Saturate(value)
  %5423 = fsub fast float %5082, %5024
  %5424 = fadd fast float %5423, %5416
  %5425 = fsub fast float %5083, %5025
  %5426 = fadd fast float %5425, %5417
  %5427 = fsub fast float %5084, %5026
  %5428 = fadd fast float %5427, %5418
  %5429 = fsub fast float %5419, %5027
  %5430 = fmul fast float %5422, %5424
  %5431 = fmul fast float %5422, %5426
  %5432 = fmul fast float %5422, %5428
  %5433 = fmul fast float %5422, %5429
  %5434 = fadd fast float %5430, %5024
  %5435 = fadd fast float %5431, %5025
  %5436 = fadd fast float %5432, %5026
  %5437 = fadd fast float %5433, %5027
  br label %5438

; <label>:5438                                    ; preds = %5407, %5032, %4957, %4871
  %5439 = phi float [ 1.000000e+00, %4871 ], [ %5027, %4957 ], [ %5437, %5407 ], [ %5085, %5032 ]
  %5440 = phi float [ 0.000000e+00, %4871 ], [ %5024, %4957 ], [ %5434, %5407 ], [ %5082, %5032 ]
  %5441 = phi float [ 0.000000e+00, %4871 ], [ %5025, %4957 ], [ %5435, %5407 ], [ %5083, %5032 ]
  %5442 = phi float [ 0.000000e+00, %4871 ], [ %5026, %4957 ], [ %5436, %5407 ], [ %5084, %5032 ]
  %5443 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5444 = extractvalue %dx.types.CBufRet.f32 %5443, 1
  %5445 = extractvalue %dx.types.CBufRet.f32 %5443, 0
  %5446 = fcmp fast ogt float %5444, 0.000000e+00
  br i1 %5446, label %5447, label %5498

; <label>:5447                                    ; preds = %5438
  %5448 = extractvalue %dx.types.CBufRet.f32 %5443, 3
  %5449 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5450 = extractvalue %dx.types.CBufRet.f32 %5449, 3
  %5451 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5452 = extractvalue %dx.types.CBufRet.f32 %5451, 3
  %5453 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5454 = extractvalue %dx.types.CBufRet.f32 %5453, 3
  %5455 = fsub fast float %577, %5450
  %5456 = fsub fast float %578, %5452
  %5457 = fsub fast float %579, %5454
  %5458 = call float @dx.op.dot3.f32(i32 55, float %5455, float %5456, float %5457, float %5455, float %5456, float %5457)  ; Dot3(ax,ay,az,bx,by,bz)
  %5459 = call float @dx.op.unary.f32(i32 25, float %5458)  ; Rsqrt(value)
  %5460 = fmul fast float %5459, %5456
  %5461 = call float @dx.op.unary.f32(i32 6, float %5460)  ; FAbs(value)
  %5462 = fcmp fast olt float %5461, 0x3F1A36E2E0000000
  %5463 = select i1 %5462, float 0x3F1A36E2E0000000, float %5460
  %5464 = fmul fast float %5459, %5458
  %5465 = extractvalue %dx.types.CBufRet.f32 %5443, 2
  %5466 = fsub fast float %5464, %5465
  %5467 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5466)  ; FMax(a,b)
  %5468 = fsub fast float %578, %5448
  %5469 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5468)  ; FMax(a,b)
  %5470 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %36, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5471 = extractvalue %dx.types.CBufRet.f32 %5470, 3
  %5472 = fmul fast float %5467, %5463
  %5473 = fmul fast float %5472, %5471
  %5474 = fsub fast float -0.000000e+00, %5473
  %5475 = call float @dx.op.unary.f32(i32 6, float %5474)  ; FAbs(value)
  %5476 = fcmp fast ogt float %5475, 0x3EE4F8B580000000
  br i1 %5476, label %5477, label %5482

; <label>:5477                                    ; preds = %5447
  %5478 = fmul fast float %5473, 0xBFF7154760000000
  %5479 = call float @dx.op.unary.f32(i32 21, float %5478)  ; Exp(value)
  %5480 = fsub fast float 1.000000e+00, %5479
  %5481 = fdiv fast float %5480, %5463
  br label %5484

; <label>:5482                                    ; preds = %5447
  %5483 = fmul fast float %5471, %5467
  br label %5484

; <label>:5484                                    ; preds = %5482, %5477
  %5485 = phi float [ %5481, %5477 ], [ %5483, %5482 ]
  %5486 = fmul fast float %5445, 0xBFF7154760000000
  %5487 = fmul fast float %5486, %5469
  %5488 = call float @dx.op.unary.f32(i32 21, float %5487)  ; Exp(value)
  %5489 = fmul fast float %5488, %5485
  %5490 = call float @dx.op.binary.f32(i32 36, float %5444, float %5489)  ; FMin(a,b)
  %5491 = extractvalue %dx.types.CBufRet.f32 %5470, 0
  %5492 = extractvalue %dx.types.CBufRet.f32 %5470, 1
  %5493 = extractvalue %dx.types.CBufRet.f32 %5470, 2
  %5494 = fmul fast float %5491, %5490
  %5495 = fmul fast float %5492, %5490
  %5496 = fmul fast float %5493, %5490
  %5497 = fsub fast float 1.000000e+00, %5490
  br label %5498

; <label>:5498                                    ; preds = %5484, %5438
  %5499 = phi float [ %5494, %5484 ], [ 0.000000e+00, %5438 ]
  %5500 = phi float [ %5495, %5484 ], [ 0.000000e+00, %5438 ]
  %5501 = phi float [ %5496, %5484 ], [ 0.000000e+00, %5438 ]
  %5502 = phi float [ %5497, %5484 ], [ 1.000000e+00, %5438 ]
  %5503 = fadd fast float %5499, %5440
  %5504 = fadd fast float %5500, %5441
  %5505 = fadd fast float %5501, %5442
  %5506 = fmul fast float %5502, %5439
  %5507 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %37, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5508 = extractvalue %dx.types.CBufRet.i32 %5507, 3
  %5509 = and i32 %5508, 2
  %5510 = icmp eq i32 %5509, 0
  br i1 %5510, label %5647, label %5511

; <label>:5511                                    ; preds = %5498
  %5512 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5513 = extractvalue %dx.types.CBufRet.f32 %5512, 3
  %5514 = fmul fast float %577, 0x3F50624DE0000000
  %5515 = fmul fast float %579, 0x3F50624DE0000000
  %5516 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5517 = extractvalue %dx.types.CBufRet.f32 %5516, 3
  %5518 = fadd fast float %5517, %578
  %5519 = fmul fast float %5518, 0x3F50624DE0000000
  %5520 = fmul fast float %5514, %5514
  %5521 = fmul fast float %5519, %5519
  %5522 = fmul fast float %5515, %5515
  %5523 = fadd fast float %5522, %5520
  %5524 = fadd fast float %5523, %5521
  %5525 = call float @dx.op.unary.f32(i32 24, float %5524)  ; Sqrt(value)
  %5526 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5527 = extractvalue %dx.types.CBufRet.f32 %5526, 3
  %5528 = fmul fast float %5527, 0x3F50624DE0000000
  %5529 = fcmp ult float %5525, %5528
  %5530 = fcmp fast une float %193, 0.000000e+00
  %5531 = and i1 %5530, %5529
  br i1 %5531, label %5532, label %5635

; <label>:5532                                    ; preds = %5511
  %5533 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5534 = extractvalue %dx.types.CBufRet.f32 %5533, 0
  %5535 = extractvalue %dx.types.CBufRet.f32 %5533, 1
  %5536 = extractvalue %dx.types.CBufRet.f32 %5533, 2
  %5537 = fsub fast float %577, %5534
  %5538 = fsub fast float %578, %5535
  %5539 = fsub fast float %579, %5536
  %5540 = fmul fast float %5537, %5537
  %5541 = fmul fast float %5538, %5538
  %5542 = fadd fast float %5540, %5541
  %5543 = fmul fast float %5539, %5539
  %5544 = fadd fast float %5542, %5543
  %5545 = call float @dx.op.unary.f32(i32 24, float %5544)  ; Sqrt(value)
  %5546 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5547 = extractvalue %dx.types.CBufRet.f32 %5546, 0
  %5548 = extractvalue %dx.types.CBufRet.f32 %5546, 1
  %5549 = extractvalue %dx.types.CBufRet.f32 %5546, 3
  %5550 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5551 = extractvalue %dx.types.CBufRet.f32 %5550, 0
  %5552 = extractvalue %dx.types.CBufRet.f32 %5550, 1
  %5553 = extractvalue %dx.types.CBufRet.f32 %5550, 3
  %5554 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5555 = extractvalue %dx.types.CBufRet.f32 %5554, 0
  %5556 = extractvalue %dx.types.CBufRet.f32 %5554, 1
  %5557 = extractvalue %dx.types.CBufRet.f32 %5554, 3
  %5558 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5559 = extractvalue %dx.types.CBufRet.f32 %5558, 0
  %5560 = extractvalue %dx.types.CBufRet.f32 %5558, 1
  %5561 = extractvalue %dx.types.CBufRet.f32 %5558, 3
  %5562 = fmul fast float %5547, %577
  %5563 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5551, float %5562)  ; FMad(a,b,c)
  %5564 = call float @dx.op.tertiary.f32(i32 46, float %579, float %5555, float %5563)  ; FMad(a,b,c)
  %5565 = fadd fast float %5564, %5559
  %5566 = fmul fast float %5548, %577
  %5567 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5552, float %5566)  ; FMad(a,b,c)
  %5568 = call float @dx.op.tertiary.f32(i32 46, float %579, float %5556, float %5567)  ; FMad(a,b,c)
  %5569 = fadd fast float %5568, %5560
  %5570 = fmul fast float %5549, %577
  %5571 = call float @dx.op.tertiary.f32(i32 46, float %578, float %5553, float %5570)  ; FMad(a,b,c)
  %5572 = call float @dx.op.tertiary.f32(i32 46, float %579, float %5557, float %5571)  ; FMad(a,b,c)
  %5573 = fadd fast float %5572, %5561
  %5574 = fdiv fast float %5565, %5573
  %5575 = fdiv fast float %5569, %5573
  %5576 = fmul fast float %5574, 5.000000e-01
  %5577 = fmul fast float %5575, 5.000000e-01
  %5578 = fadd fast float %5576, 5.000000e-01
  %5579 = fsub fast float 5.000000e-01, %5577
  %5580 = fmul fast float %5545, 0x3F50624DE0000000
  %5581 = extractvalue %dx.types.CBufRet.f32 %5526, 0
  %5582 = fsub fast float %5580, %5581
  %5583 = fcmp fast ugt float %5582, 0.000000e+00
  br i1 %5583, label %5584, label %5635

; <label>:5584                                    ; preds = %5532
  %5585 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5586 = extractvalue %dx.types.CBufRet.f32 %5585, 3
  %5587 = fmul fast float %5586, %5582
  %5588 = call float @dx.op.unary.f32(i32 7, float %5587)  ; Saturate(value)
  %5589 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5590 = extractvalue %dx.types.CBufRet.f32 %5589, 3
  %5591 = fcmp fast olt float %5545, %5590
  br i1 %5591, label %5592, label %5595

; <label>:5592                                    ; preds = %5584
  %5593 = fdiv fast float %5545, %5590
  %5594 = fmul fast float %5593, 2.400000e+01
  br label %5602

; <label>:5595                                    ; preds = %5584
  %5596 = fsub fast float %5545, %5590
  %5597 = fsub fast float %5527, %5517
  %5598 = fsub fast float %5597, %5590
  %5599 = fdiv fast float %5596, %5598
  %5600 = fmul fast float %5599, 8.000000e+00
  %5601 = fadd fast float %5600, 2.400000e+01
  br label %5602

; <label>:5602                                    ; preds = %5595, %5592
  %5603 = phi float [ %5594, %5592 ], [ %5601, %5595 ]
  %5604 = fcmp fast olt float %5603, 5.000000e-01
  br i1 %5604, label %5605, label %5608

; <label>:5605                                    ; preds = %5602
  %5606 = fmul fast float %5603, 2.000000e+00
  %5607 = call float @dx.op.unary.f32(i32 7, float %5606)  ; Saturate(value)
  br label %5608

; <label>:5608                                    ; preds = %5605, %5602
  %5609 = phi float [ 5.000000e-01, %5605 ], [ %5603, %5602 ]
  %5610 = phi float [ %5607, %5605 ], [ 1.000000e+00, %5602 ]
  %5611 = fmul fast float %5609, 3.125000e-02
  %5612 = call float @dx.op.unary.f32(i32 24, float %5611)  ; Sqrt(value)
  %5613 = fmul fast float %5610, %5588
  %5614 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %12, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5615 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5616 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5614, %dx.types.Handle %5615, float %5578, float %5579, float %5612, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5617 = extractvalue %dx.types.ResRet.f32 %5616, 0
  %5618 = extractvalue %dx.types.ResRet.f32 %5616, 1
  %5619 = extractvalue %dx.types.ResRet.f32 %5616, 2
  %5620 = extractvalue %dx.types.ResRet.f32 %5616, 3
  %5621 = fmul fast float %5620, %5613
  %5622 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %37, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5623 = extractvalue %dx.types.CBufRet.f32 %5622, 0
  %5624 = extractvalue %dx.types.CBufRet.f32 %5622, 1
  %5625 = extractvalue %dx.types.CBufRet.f32 %5622, 2
  %5626 = fmul fast float %5613, %5513
  %5627 = fmul fast float %5626, %5617
  %5628 = fmul fast float %5627, %5623
  %5629 = fmul fast float %5626, %5618
  %5630 = fmul fast float %5629, %5624
  %5631 = fmul fast float %5626, %5619
  %5632 = fmul fast float %5631, %5625
  %5633 = fsub fast float 1.000000e+00, %5621
  %5634 = call float @dx.op.unary.f32(i32 7, float %5633)  ; Saturate(value)
  br label %5635

; <label>:5635                                    ; preds = %5608, %5532, %5511
  %5636 = phi float [ 0.000000e+00, %5511 ], [ %5628, %5608 ], [ 0.000000e+00, %5532 ]
  %5637 = phi float [ 0.000000e+00, %5511 ], [ %5630, %5608 ], [ 0.000000e+00, %5532 ]
  %5638 = phi float [ 0.000000e+00, %5511 ], [ %5632, %5608 ], [ 0.000000e+00, %5532 ]
  %5639 = phi float [ 1.000000e+00, %5511 ], [ %5634, %5608 ], [ 1.000000e+00, %5532 ]
  %5640 = fmul fast float %5636, %5506
  %5641 = fmul fast float %5637, %5506
  %5642 = fmul fast float %5638, %5506
  %5643 = fadd fast float %5640, %5503
  %5644 = fadd fast float %5641, %5504
  %5645 = fadd fast float %5642, %5505
  %5646 = fmul fast float %5639, %5506
  br label %5647

; <label>:5647                                    ; preds = %5635, %5498
  %5648 = phi float [ %5646, %5635 ], [ %5506, %5498 ]
  %5649 = phi float [ %5643, %5635 ], [ %5503, %5498 ]
  %5650 = phi float [ %5644, %5635 ], [ %5504, %5498 ]
  %5651 = phi float [ %5645, %5635 ], [ %5505, %5498 ]
  %5652 = fcmp fast ogt float %5648, 0x3EE4F8B580000000
  %5653 = fsub fast float %4950, %5649
  %5654 = fdiv fast float %5653, %5648
  %5655 = select i1 %5652, float %5654, float %5649
  %5656 = fcmp fast ogt float %5648, 0x3EE4F8B580000000
  %5657 = fsub fast float %4951, %5650
  %5658 = fdiv fast float %5657, %5648
  %5659 = select i1 %5656, float %5658, float %5650
  %5660 = fcmp fast ogt float %5648, 0x3EE4F8B580000000
  %5661 = fsub fast float %4952, %5651
  %5662 = fdiv fast float %5661, %5648
  %5663 = select i1 %5660, float %5662, float %5651
  %5664 = fmul fast float %5648, %4740
  %5665 = fmul fast float %5664, %5655
  %5666 = fmul fast float %5648, %4741
  %5667 = fmul fast float %5666, %5659
  %5668 = fmul fast float %5648, %4742
  %5669 = fmul fast float %5668, %5663
  %5670 = fadd fast float %5665, %5649
  %5671 = fadd fast float %5667, %5650
  %5672 = fadd fast float %5669, %5651
  br label %5673

; <label>:5673                                    ; preds = %5647, %4861
  %5674 = phi float [ %4868, %4861 ], [ %5670, %5647 ]
  %5675 = phi float [ %4869, %4861 ], [ %5671, %5647 ]
  %5676 = phi float [ %4870, %4861 ], [ %5672, %5647 ]
  %5677 = call float @dx.op.binary.f32(i32 35, float %4269, float %4744)  ; FMax(a,b)
  %5678 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5679 = extractvalue %dx.types.CBufRet.f32 %5678, 3
  %5680 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5681 = extractvalue %dx.types.CBufRet.f32 %5680, 3
  %5682 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5683 = extractvalue %dx.types.CBufRet.f32 %5682, 3
  %5684 = call float @dx.op.unary.f32(i32 7, float %4581)  ; Saturate(value)
  %5685 = fsub fast float %577, %5679
  %5686 = fsub fast float %578, %5681
  %5687 = fsub fast float %579, %5683
  %5688 = fmul fast float %5685, %5685
  %5689 = fmul fast float %5686, %5686
  %5690 = fadd fast float %5689, %5688
  %5691 = fmul fast float %5687, %5687
  %5692 = fadd fast float %5690, %5691
  %5693 = call float @dx.op.unary.f32(i32 24, float %5692)  ; Sqrt(value)
  %5694 = fadd fast float %5693, -1.000000e+01
  %5695 = fmul fast float %5694, 0x3FA99999A0000000
  %5696 = call float @dx.op.unary.f32(i32 7, float %5695)  ; Saturate(value)
  %5697 = fmul fast float %5696, 2.000000e+00
  %5698 = fsub fast float 3.000000e+00, %5697
  %5699 = fsub fast float %4582, %1256
  %5700 = fmul fast float %5696, %5696
  %5701 = fmul fast float %5700, %5699
  %5702 = fmul fast float %5701, %5698
  %5703 = fsub fast float 1.000000e+00, %4582
  %5704 = call float @dx.op.binary.f32(i32 35, float %5684, float %5703)  ; FMax(a,b)
  %5705 = fmul fast float %4583, %4583
  %5706 = fmul fast float %4584, %4584
  %5707 = fmul fast float %4585, %4585
  %5708 = fsub fast float %4583, %5705
  %5709 = fsub fast float %4584, %5706
  %5710 = fsub fast float %4585, %5707
  %5711 = fmul fast float %5704, %5708
  %5712 = fmul fast float %5704, %5709
  %5713 = fmul fast float %5704, %5710
  %5714 = fsub fast float 1.000000e+00, %1257
  %5715 = fmul fast float %5677, %5714
  %5716 = fsub fast float %5705, %4583
  %5717 = fadd fast float %5716, %5711
  %5718 = fsub fast float %5706, %4584
  %5719 = fadd fast float %5718, %5712
  %5720 = fsub fast float %5707, %4585
  %5721 = fadd fast float %5720, %5713
  %5722 = fmul fast float %5717, %5715
  %5723 = fmul fast float %5719, %5715
  %5724 = fmul fast float %5721, %5715
  %5725 = fadd fast float %5722, %4583
  %5726 = fadd fast float %5723, %4584
  %5727 = fadd fast float %5724, %4585
  %5728 = fsub fast float %1256, %4582
  %5729 = fadd fast float %5728, %5702
  %5730 = fmul fast float %5729, %5677
  %5731 = fadd fast float %5730, %4582
  %5732 = fmul fast float %5730, %5684
  %5733 = fsub fast float %5731, %5732
  %5734 = fmul fast float %4771, %1284
  %5735 = fmul fast float %4772, %1284
  %5736 = fmul fast float %4773, %1284
  %5737 = fadd fast float %5734, %880
  %5738 = fadd fast float %5735, %881
  %5739 = fadd fast float %5736, %882
  %5740 = call float @dx.op.dot3.f32(i32 55, float %5737, float %5738, float %5739, float %5737, float %5738, float %5739)  ; Dot3(ax,ay,az,bx,by,bz)
  %5741 = call float @dx.op.unary.f32(i32 25, float %5740)  ; Rsqrt(value)
  %5742 = fmul fast float %5741, %5737
  %5743 = fmul fast float %5741, %5738
  %5744 = fmul fast float %5741, %5739
  %5745 = call float @dx.op.dot3.f32(i32 55, float %5742, float %5743, float %5744, float %254, float %255, float %256)  ; Dot3(ax,ay,az,bx,by,bz)
  %5746 = call float @dx.op.unary.f32(i32 6, float %5745)  ; FAbs(value)
  %5747 = fsub fast float 1.000000e+00, %5746
  %5748 = call float @dx.op.unary.f32(i32 23, float %5747)  ; Log(value)
  %5749 = fmul fast float %5748, %1283
  %5750 = call float @dx.op.unary.f32(i32 21, float %5749)  ; Exp(value)
  %5751 = fmul fast float %5750, %1281
  %5752 = fsub fast float %5751, %1281
  %5753 = fmul fast float %5752, %1282
  %5754 = fadd fast float %5753, %1281
  %5755 = fcmp fast ogt float %1299, 0.000000e+00
  br i1 %5755, label %5756, label %5764

; <label>:5756                                    ; preds = %5673
  %5757 = fmul fast float %1299, 1.250000e-01
  %5758 = fdiv fast float %2243, %5757
  %5759 = call float @dx.op.unary.f32(i32 7, float %5758)  ; Saturate(value)
  %5760 = fmul fast float %5759, 2.000000e+00
  %5761 = fsub fast float 3.000000e+00, %5760
  %5762 = fmul fast float %5759, %5759
  %5763 = fmul fast float %5762, %5761
  br label %5764

; <label>:5764                                    ; preds = %5756, %5673
  %5765 = phi float [ %5763, %5756 ], [ 1.000000e+00, %5673 ]
  %5766 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %43, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5767 = extractvalue %dx.types.CBufRet.i32 %5766, 1
  %5768 = add i32 %5767, 6
  %5769 = and i32 %5768, 31
  %5770 = uitofp i32 %5769 to float
  %5771 = fadd fast float %5770, %111
  %5772 = fadd fast float %5770, %112
  %5773 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5774 = extractvalue %dx.types.CBufRet.f32 %5773, 0
  %5775 = udiv i32 %5767, 5
  %5776 = uitofp i32 %5775 to float
  %5777 = call float @dx.op.unary.f32(i32 27, float %5776)  ; Round_ni(value)
  %5778 = fadd fast float %5777, %111
  %5779 = udiv i32 %5767, 25
  %5780 = uitofp i32 %5779 to float
  %5781 = call float @dx.op.unary.f32(i32 27, float %5780)  ; Round_ni(value)
  %5782 = fadd fast float %5781, %112
  %5783 = fmul fast float %5772, 2.000000e+00
  %5784 = fmul fast float %5778, 3.125000e-02
  %5785 = fmul fast float %5782, 3.125000e-02
  %5786 = fadd fast float %1297, 4.000000e+00
  %5787 = fadd fast float %5771, %5783
  %5788 = call float @dx.op.unary.f32(i32 84, float %5784)  ; DerivCoarseY(value)
  %5789 = call float @dx.op.unary.f32(i32 84, float %5785)  ; DerivCoarseY(value)
  %5790 = call float @dx.op.unary.f32(i32 83, float %5784)  ; DerivCoarseX(value)
  %5791 = call float @dx.op.unary.f32(i32 83, float %5785)  ; DerivCoarseX(value)
  %5792 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %39, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5793 = extractvalue %dx.types.CBufRet.f32 %5792, 0
  %5794 = fmul fast float %5793, %5790
  %5795 = fmul fast float %5793, %5791
  %5796 = extractvalue %dx.types.CBufRet.f32 %5792, 1
  %5797 = fmul fast float %5796, %5788
  %5798 = fmul fast float %5796, %5789
  %5799 = icmp ne i32 %1407, -1
  %5800 = and i32 %4580, 65535
  %5801 = icmp eq i32 %1407, %5800
  %5802 = and i1 %5799, %5801
  br i1 %5802, label %5803, label %5821

; <label>:5803                                    ; preds = %5764
  %5804 = call float @dx.op.dot2.f32(i32 54, float %5794, float %5795, float %5794, float %5795)  ; Dot2(ax,ay,bx,by)
  %5805 = call float @dx.op.dot2.f32(i32 54, float %5797, float %5798, float %5797, float %5798)  ; Dot2(ax,ay,bx,by)
  %5806 = call float @dx.op.unary.f32(i32 24, float %5804)  ; Sqrt(value)
  %5807 = call float @dx.op.unary.f32(i32 24, float %5805)  ; Sqrt(value)
  %5808 = call float @dx.op.binary.f32(i32 35, float %5806, float %5807)  ; FMax(a,b)
  %5809 = call float @dx.op.binary.f32(i32 36, float %5806, float %5807)  ; FMin(a,b)
  %5810 = fdiv fast float %5808, %5809
  %5811 = call float @dx.op.unary.f32(i32 28, float %5810)  ; Round_pi(value)
  %5812 = call float @dx.op.binary.f32(i32 36, float %5811, float 4.000000e+00)  ; FMin(a,b)
  %5813 = fmul fast float %5808, 8.192000e+03
  %5814 = fdiv fast float %5813, %5812
  %5815 = call float @dx.op.unary.f32(i32 23, float %5814)  ; Log(value)
  %5816 = fptoui float %5815 to i32
  %5817 = shl i32 %5816, 20
  %5818 = and i32 %5817, 15728640
  %5819 = and i32 %4580, -15728641
  %5820 = or i32 %5818, %5819
  br label %5821

; <label>:5821                                    ; preds = %5803, %5764
  %5822 = phi i32 [ %5820, %5803 ], [ %4580, %5764 ]
  %5823 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %24, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5824 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1511, %dx.types.Handle %5823, float %5784, float %5785, float undef, float undef, i32 0, i32 0, i32 undef, float %5794, float %5795, float undef, float %5797, float %5798, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5825 = extractvalue %dx.types.ResRet.f32 %5824, 0
  %5826 = fadd fast float %5786, %5774
  %5827 = fdiv fast float %5787, %5826
  %5828 = fsub fast float -0.000000e+00, %5827
  %5829 = fcmp fast oge float %5827, %5828
  %5830 = call float @dx.op.unary.f32(i32 6, float %5827)  ; FAbs(value)
  %5831 = call float @dx.op.unary.f32(i32 22, float %5830)  ; Frc(value)
  %5832 = fsub fast float -0.000000e+00, %5831
  %5833 = select i1 %5829, float %5831, float %5832
  %5834 = fmul fast float %5833, %5826
  %5835 = fadd fast float %5834, %5825
  %5836 = fadd fast float %5826, 1.000000e+00
  %5837 = fdiv fast float %5835, %5836
  %5838 = fmul fast float %5754, 2.000000e+00
  %5839 = fmul fast float %5838, %5837
  %5840 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %43, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5841 = extractvalue %dx.types.CBufRet.f32 %5840, 0
  %5842 = extractvalue %dx.types.CBufRet.f32 %5840, 1
  %5843 = extractvalue %dx.types.CBufRet.f32 %5840, 2
  %5844 = extractvalue %dx.types.CBufRet.f32 %5840, 3
  %5845 = fcmp oeq float %5841, 0.000000e+00
  br i1 %5845, label %5856, label %5846

; <label>:5846                                    ; preds = %5821
  %5847 = fsub fast float 0x3FCBE76C80000000, %5725
  %5848 = fsub fast float 0x3FCBE76C80000000, %5726
  %5849 = fsub fast float 0x3FCBE76C80000000, %5727
  %5850 = fmul fast float %5841, %5847
  %5851 = fmul fast float %5841, %5848
  %5852 = fmul fast float %5841, %5849
  %5853 = fadd fast float %5850, %5725
  %5854 = fadd fast float %5851, %5726
  %5855 = fadd fast float %5852, %5727
  br label %5856

; <label>:5856                                    ; preds = %5846, %5821
  %5857 = phi float [ %5853, %5846 ], [ %5725, %5821 ]
  %5858 = phi float [ %5854, %5846 ], [ %5726, %5821 ]
  %5859 = phi float [ %5855, %5846 ], [ %5727, %5821 ]
  %5860 = fcmp oeq float %5842, 0.000000e+00
  br i1 %5860, label %5866, label %5861

; <label>:5861                                    ; preds = %5856
  %5862 = fadd fast float %5842, 1.000000e+00
  %5863 = fmul fast float %5857, %5862
  %5864 = fmul fast float %5858, %5862
  %5865 = fmul fast float %5859, %5862
  br label %5866

; <label>:5866                                    ; preds = %5861, %5856
  %5867 = phi float [ %5863, %5861 ], [ %5857, %5856 ]
  %5868 = phi float [ %5864, %5861 ], [ %5858, %5856 ]
  %5869 = phi float [ %5865, %5861 ], [ %5859, %5856 ]
  %5870 = fcmp oeq float %5843, 0.000000e+00
  br i1 %5870, label %5882, label %5871

; <label>:5871                                    ; preds = %5866
  %5872 = fadd fast float %5843, 1.000000e+00
  %5873 = call float @dx.op.unary.f32(i32 23, float %5867)  ; Log(value)
  %5874 = call float @dx.op.unary.f32(i32 23, float %5868)  ; Log(value)
  %5875 = call float @dx.op.unary.f32(i32 23, float %5869)  ; Log(value)
  %5876 = fmul fast float %5873, %5872
  %5877 = fmul fast float %5874, %5872
  %5878 = fmul fast float %5875, %5872
  %5879 = call float @dx.op.unary.f32(i32 21, float %5876)  ; Exp(value)
  %5880 = call float @dx.op.unary.f32(i32 21, float %5877)  ; Exp(value)
  %5881 = call float @dx.op.unary.f32(i32 21, float %5878)  ; Exp(value)
  br label %5882

; <label>:5882                                    ; preds = %5871, %5866
  %5883 = phi float [ %5879, %5871 ], [ %5867, %5866 ]
  %5884 = phi float [ %5880, %5871 ], [ %5868, %5866 ]
  %5885 = phi float [ %5881, %5871 ], [ %5869, %5866 ]
  %5886 = fcmp oeq float %5844, 0.000000e+00
  br i1 %5886, label %5952, label %5887

; <label>:5887                                    ; preds = %5882
  %5888 = call float @dx.op.binary.f32(i32 35, float %5884, float %5885)  ; FMax(a,b)
  %5889 = call float @dx.op.binary.f32(i32 35, float %5883, float %5888)  ; FMax(a,b)
  %5890 = call float @dx.op.binary.f32(i32 36, float %5884, float %5885)  ; FMin(a,b)
  %5891 = call float @dx.op.binary.f32(i32 36, float %5883, float %5890)  ; FMin(a,b)
  %5892 = fsub fast float %5889, %5891
  %5893 = fadd fast float %5892, 0x3EB0C6F7A0000000
  %5894 = fcmp fast une float %5889, 0.000000e+00
  %5895 = fdiv fast float %5893, %5889
  %5896 = select i1 %5894, float %5895, float 0.000000e+00
  %5897 = fcmp fast oeq float %5883, %5889
  br i1 %5897, label %5898, label %5901

; <label>:5898                                    ; preds = %5887
  %5899 = fsub fast float %5884, %5885
  %5900 = fdiv fast float %5899, %5893
  br label %5911

; <label>:5901                                    ; preds = %5887
  %5902 = fcmp fast oeq float %5884, %5889
  br i1 %5902, label %5903, label %5907

; <label>:5903                                    ; preds = %5901
  %5904 = fsub fast float %5885, %5883
  %5905 = fdiv fast float %5904, %5893
  %5906 = fadd fast float %5905, 2.000000e+00
  br label %5911

; <label>:5907                                    ; preds = %5901
  %5908 = fsub fast float %5883, %5884
  %5909 = fdiv fast float %5908, %5893
  %5910 = fadd fast float %5909, 4.000000e+00
  br label %5911

; <label>:5911                                    ; preds = %5907, %5903, %5898
  %5912 = phi float [ %5900, %5898 ], [ %5906, %5903 ], [ %5910, %5907 ]
  %5913 = fmul fast float %5912, 0x3FC5555560000000
  %5914 = call float @dx.op.unary.f32(i32 22, float %5913)  ; Frc(value)
  %5915 = fadd fast float %5844, 1.000000e+00
  %5916 = fmul fast float %5896, %5915
  %5917 = fadd fast float %5914, 0x3FE5555560000000
  %5918 = fadd fast float %5914, 0x3FD5555560000000
  %5919 = call float @dx.op.unary.f32(i32 22, float %5914)  ; Frc(value)
  %5920 = call float @dx.op.unary.f32(i32 22, float %5917)  ; Frc(value)
  %5921 = call float @dx.op.unary.f32(i32 22, float %5918)  ; Frc(value)
  %5922 = fmul fast float %5919, 2.000000e+00
  %5923 = fmul fast float %5920, 2.000000e+00
  %5924 = fmul fast float %5921, 2.000000e+00
  %5925 = fadd fast float %5922, -1.000000e+00
  %5926 = fadd fast float %5923, -1.000000e+00
  %5927 = fadd fast float %5924, -1.000000e+00
  %5928 = call float @dx.op.unary.f32(i32 6, float %5925)  ; FAbs(value)
  %5929 = call float @dx.op.unary.f32(i32 6, float %5926)  ; FAbs(value)
  %5930 = call float @dx.op.unary.f32(i32 6, float %5927)  ; FAbs(value)
  %5931 = fmul fast float %5928, 3.000000e+00
  %5932 = fmul fast float %5929, 3.000000e+00
  %5933 = fmul fast float %5930, 3.000000e+00
  %5934 = fadd fast float %5931, -1.000000e+00
  %5935 = fadd fast float %5932, -1.000000e+00
  %5936 = fadd fast float %5933, -1.000000e+00
  %5937 = call float @dx.op.unary.f32(i32 7, float %5934)  ; Saturate(value)
  %5938 = call float @dx.op.unary.f32(i32 7, float %5935)  ; Saturate(value)
  %5939 = call float @dx.op.unary.f32(i32 7, float %5936)  ; Saturate(value)
  %5940 = fadd fast float %5937, -1.000000e+00
  %5941 = fadd fast float %5938, -1.000000e+00
  %5942 = fadd fast float %5939, -1.000000e+00
  %5943 = fmul fast float %5940, %5916
  %5944 = fmul fast float %5941, %5916
  %5945 = fmul fast float %5942, %5916
  %5946 = fadd fast float %5943, 1.000000e+00
  %5947 = fadd fast float %5944, 1.000000e+00
  %5948 = fadd fast float %5945, 1.000000e+00
  %5949 = fmul fast float %5946, %5889
  %5950 = fmul fast float %5947, %5889
  %5951 = fmul fast float %5948, %5889
  br label %5952

; <label>:5952                                    ; preds = %5911, %5882
  %5953 = phi float [ %5949, %5911 ], [ %5883, %5882 ]
  %5954 = phi float [ %5950, %5911 ], [ %5884, %5882 ]
  %5955 = phi float [ %5951, %5911 ], [ %5885, %5882 ]
  %5956 = fmul fast float %3126, %1264
  %5957 = fcmp fast une float %1303, 0.000000e+00
  br i1 %5957, label %5958, label %5973

; <label>:5958                                    ; preds = %5952
  %5959 = fmul fast float %5733, 0x3FCD70A380000000
  %5960 = fsub fast float 0x3FE8F5C280000000, %5959
  %5961 = fdiv fast float %5953, %5960
  %5962 = fdiv fast float %5954, %5960
  %5963 = fdiv fast float %5955, %5960
  %5964 = fsub fast float %5961, %5953
  %5965 = fsub fast float %5962, %5954
  %5966 = fsub fast float %5963, %5955
  %5967 = fmul fast float %5964, %5839
  %5968 = fmul fast float %5965, %5839
  %5969 = fmul fast float %5966, %5839
  %5970 = fadd fast float %5967, %5953
  %5971 = fadd fast float %5968, %5954
  %5972 = fadd fast float %5969, %5955
  br label %5973

; <label>:5973                                    ; preds = %5958, %5952
  %5974 = phi float [ %5970, %5958 ], [ %5953, %5952 ]
  %5975 = phi float [ %5971, %5958 ], [ %5954, %5952 ]
  %5976 = phi float [ %5972, %5958 ], [ %5955, %5952 ]
  %5977 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %5978 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %5977, i32 0, i32 %126, i32 %127, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5979 = extractvalue %dx.types.ResRet.f32 %5978, 0
  %5980 = extractvalue %dx.types.ResRet.f32 %5978, 1
  %5981 = fmul fast float %5979, 2.000000e+00
  %5982 = fmul fast float %5980, 2.000000e+00
  %5983 = fadd fast float %5981, -1.000000e+00
  %5984 = fadd fast float %5982, -1.000000e+00
  %5985 = call float @dx.op.unary.f32(i32 6, float %5983)  ; FAbs(value)
  %5986 = fsub fast float 1.000000e+00, %5985
  %5987 = call float @dx.op.unary.f32(i32 6, float %5984)  ; FAbs(value)
  %5988 = fsub fast float %5986, %5987
  %5989 = fcmp fast olt float %5988, 0.000000e+00
  br i1 %5989, label %5990, label %5998

; <label>:5990                                    ; preds = %5973
  %5991 = fsub fast float 1.000000e+00, %5987
  %5992 = fcmp fast oge float %5983, 0.000000e+00
  %5993 = fsub fast float -0.000000e+00, %5991
  %5994 = select i1 %5992, float %5991, float %5993
  %5995 = fcmp fast oge float %5984, 0.000000e+00
  %5996 = fsub fast float -0.000000e+00, %5986
  %5997 = select i1 %5995, float %5986, float %5996
  br label %5998

; <label>:5998                                    ; preds = %5990, %5973
  %5999 = phi float [ %5994, %5990 ], [ %5983, %5973 ]
  %6000 = phi float [ %5997, %5990 ], [ %5984, %5973 ]
  %6001 = call float @dx.op.dot3.f32(i32 55, float %5999, float %6000, float %5988, float %5999, float %6000, float %5988)  ; Dot3(ax,ay,az,bx,by,bz)
  %6002 = call float @dx.op.unary.f32(i32 25, float %6001)  ; Rsqrt(value)
  %6003 = fmul fast float %6002, %5999
  %6004 = fmul fast float %6002, %6000
  %6005 = fmul fast float %6002, %5988
  %6006 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6007 = extractvalue %dx.types.CBufRet.f32 %6006, 0
  %6008 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6009 = extractvalue %dx.types.CBufRet.f32 %6008, 0
  %6010 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %44, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %6011 = extractvalue %dx.types.CBufRet.f32 %6010, 0
  %6012 = extractvalue %dx.types.CBufRet.f32 %6006, 1
  %6013 = extractvalue %dx.types.CBufRet.f32 %6008, 1
  %6014 = extractvalue %dx.types.CBufRet.f32 %6010, 1
  %6015 = extractvalue %dx.types.CBufRet.f32 %6006, 2
  %6016 = extractvalue %dx.types.CBufRet.f32 %6008, 2
  %6017 = extractvalue %dx.types.CBufRet.f32 %6010, 2
  %6018 = fmul fast float %6007, %6003
  %6019 = call float @dx.op.tertiary.f32(i32 46, float %6004, float %6009, float %6018)  ; FMad(a,b,c)
  %6020 = call float @dx.op.tertiary.f32(i32 46, float %6005, float %6011, float %6019)  ; FMad(a,b,c)
  %6021 = fmul fast float %6012, %6003
  %6022 = call float @dx.op.tertiary.f32(i32 46, float %6004, float %6013, float %6021)  ; FMad(a,b,c)
  %6023 = call float @dx.op.tertiary.f32(i32 46, float %6005, float %6014, float %6022)  ; FMad(a,b,c)
  %6024 = fmul fast float %6015, %6003
  %6025 = call float @dx.op.tertiary.f32(i32 46, float %6004, float %6016, float %6024)  ; FMad(a,b,c)
  %6026 = call float @dx.op.tertiary.f32(i32 46, float %6005, float %6017, float %6025)  ; FMad(a,b,c)
  %6027 = fadd fast float %1287, -1.000000e+00
  %6028 = call float @dx.op.unary.f32(i32 7, float %1287)  ; Saturate(value)
  %6029 = fmul fast float %6027, 0x3FC24924A0000000
  %6030 = fadd fast float %6029, -1.000000e+00
  %6031 = fmul fast float %6028, %6030
  %6032 = fadd fast float %6031, 1.000000e+00
  %6033 = fmul fast float %4855, 0x3FA47AE140000000
  %6034 = call float @dx.op.dot3.f32(i32 55, float %254, float %255, float %256, float %6020, float %6023, float %6026)  ; Dot3(ax,ay,az,bx,by,bz)
  %6035 = fmul fast float %6034, 2.000000e+00
  %6036 = fmul fast float %6035, %6020
  %6037 = fmul fast float %6035, %6023
  %6038 = fmul fast float %6035, %6026
  %6039 = fsub fast float %254, %6036
  %6040 = fsub fast float %255, %6037
  %6041 = fsub fast float %256, %6038
  %6042 = call float @dx.op.dot3.f32(i32 55, float %6039, float %6040, float %6041, float %880, float %881, float %882)  ; Dot3(ax,ay,az,bx,by,bz)
  %6043 = fmul fast float %6042, %1301
  %6044 = fadd fast float %6043, 1.000000e+00
  %6045 = call float @dx.op.unary.f32(i32 7, float %6044)  ; Saturate(value)
  %6046 = fmul fast float %6045, %6045
  %6047 = fmul fast float %6046, %5765
  %6048 = fmul fast float %908, 3.906250e-03
  %6049 = fadd fast float %6048, -1.953125e-03
  %6050 = fmul fast float %909, 3.906250e-03
  %6051 = fadd fast float %6050, -1.953125e-03
  %6052 = fmul fast float %914, 3.906250e-03
  %6053 = fadd fast float %6052, -1.953125e-03
  %6054 = fadd fast float %6049, %6020
  %6055 = fadd fast float %6051, %6023
  %6056 = fadd fast float %6053, %6026
  %6057 = call float @dx.op.dot3.f32(i32 55, float %6054, float %6055, float %6056, float %6054, float %6055, float %6056)  ; Dot3(ax,ay,az,bx,by,bz)
  %6058 = call float @dx.op.unary.f32(i32 25, float %6057)  ; Rsqrt(value)
  %6059 = fmul fast float %6058, %6054
  %6060 = fmul fast float %6058, %6055
  %6061 = fmul fast float %6058, %6056
  %6062 = call float @dx.op.binary.f32(i32 35, float %5674, float %5675)  ; FMax(a,b)
  %6063 = call float @dx.op.binary.f32(i32 35, float %6062, float %5676)  ; FMax(a,b)
  %6064 = fcmp fast ogt float %6063, 0.000000e+00
  br i1 %6064, label %6065, label %6095

; <label>:6065                                    ; preds = %5998
  %6066 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %42, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6067 = extractvalue %dx.types.CBufRet.f32 %6066, 0
  %6068 = fmul fast float %6067, %5674
  %6069 = fmul fast float %6067, %5675
  %6070 = fmul fast float %6067, %5676
  %6071 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %40, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6072 = extractvalue %dx.types.CBufRet.f32 %6071, 0
  %6073 = extractvalue %dx.types.CBufRet.f32 %6066, 1
  %6074 = fmul fast float %6073, %6072
  %6075 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %40, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %6076 = extractvalue %dx.types.CBufRet.i32 %6075, 1
  %6077 = icmp eq i32 %6076, 0
  br i1 %6077, label %6083, label %6078

; <label>:6078                                    ; preds = %6065
  %6079 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %6080 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %6079, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6081 = extractvalue %dx.types.ResRet.i32 %6080, 0
  %6082 = bitcast i32 %6081 to float
  br label %6083

; <label>:6083                                    ; preds = %6078, %6065
  %6084 = phi float [ %6082, %6078 ], [ 1.000000e+00, %6065 ]
  %6085 = fmul fast float %6074, %6084
  %6086 = fmul fast float %6068, %6085
  %6087 = fmul fast float %6069, %6085
  %6088 = fmul fast float %6070, %6085
  %6089 = call float @dx.op.binary.f32(i32 35, float %6086, float %6087)  ; FMax(a,b)
  %6090 = call float @dx.op.binary.f32(i32 35, float %6089, float %6088)  ; FMax(a,b)
  %6091 = fadd fast float %6090, 1.000000e+00
  %6092 = fdiv fast float %6086, %6091
  %6093 = fdiv fast float %6087, %6091
  %6094 = fdiv fast float %6088, %6091
  br label %6102

; <label>:6095                                    ; preds = %5998
  %6096 = fcmp fast une float %1286, 1.000000e+00
  %6097 = fcmp fast une float %6047, 1.000000e+00
  %6098 = or i1 %6096, %6097
  %6099 = select i1 %6098, float %1286, float 0.000000e+00
  %6100 = select i1 %6098, float %6047, float 0.000000e+00
  %6101 = select i1 %6098, float 1.000000e+00, float 0.000000e+00
  br label %6102

; <label>:6102                                    ; preds = %6095, %6083
  %6103 = phi float [ %6092, %6083 ], [ %6099, %6095 ]
  %6104 = phi float [ %6093, %6083 ], [ 0.000000e+00, %6095 ]
  %6105 = phi float [ %6094, %6083 ], [ %6100, %6095 ]
  %6106 = phi float [ 0x3FD5C28F60000000, %6083 ], [ %6101, %6095 ]
  %6107 = fcmp fast ogt float %4581, 0.000000e+00
  %6108 = fcmp fast ole float %5839, 0x3FA1111120000000
  %6109 = or i1 %6107, %6108
  br i1 %6109, label %6110, label %6113

; <label>:6110                                    ; preds = %6102
  %6111 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %6033)  ; FMin(a,b)
  %6112 = call float @dx.op.binary.f32(i32 35, float %6111, float %4581)  ; FMax(a,b)
  br label %6129

; <label>:6113                                    ; preds = %6102
  %6114 = fadd fast float %908, -5.000000e-01
  %6115 = fmul fast float %6114, 0x3FC1111120000000
  %6116 = fadd fast float %5839, %6115
  %6117 = call float @dx.op.unary.f32(i32 7, float %6116)  ; Saturate(value)
  %6118 = fmul fast float %6117, 0x402EFAE140000000
  %6119 = fadd fast float %6118, 5.000000e-01
  %6120 = call float @dx.op.unary.f32(i32 27, float %6119)  ; Round_ni(value)
  %6121 = fmul fast float %6120, 0x3FB0101020000000
  %6122 = fmul fast float %4855, 5.000000e-01
  %6123 = call float @dx.op.unary.f32(i32 7, float %6122)  ; Saturate(value)
  %6124 = fmul fast float %6123, 0x402EFAE140000000
  %6125 = fadd fast float %6124, 5.000000e-01
  %6126 = call float @dx.op.unary.f32(i32 27, float %6125)  ; Round_ni(value)
  %6127 = fmul fast float %6126, 0x3F70101020000000
  %6128 = fadd fast float %6127, %6121
  br label %6129

; <label>:6129                                    ; preds = %6113, %6110
  %6130 = phi float [ %6112, %6110 ], [ %6128, %6113 ]
  %6131 = phi float [ 0x3FE5555600000000, %6110 ], [ 0.000000e+00, %6113 ]
  %6132 = fmul fast float %6007, %6059
  %6133 = call float @dx.op.tertiary.f32(i32 46, float %6060, float %6012, float %6132)  ; FMad(a,b,c)
  %6134 = call float @dx.op.tertiary.f32(i32 46, float %6061, float %6015, float %6133)  ; FMad(a,b,c)
  %6135 = fmul fast float %6009, %6059
  %6136 = call float @dx.op.tertiary.f32(i32 46, float %6060, float %6013, float %6135)  ; FMad(a,b,c)
  %6137 = call float @dx.op.tertiary.f32(i32 46, float %6061, float %6016, float %6136)  ; FMad(a,b,c)
  %6138 = fmul fast float %6011, %6059
  %6139 = call float @dx.op.tertiary.f32(i32 46, float %6060, float %6014, float %6138)  ; FMad(a,b,c)
  %6140 = call float @dx.op.tertiary.f32(i32 46, float %6061, float %6017, float %6139)  ; FMad(a,b,c)
  %6141 = call float @dx.op.unary.f32(i32 6, float %6134)  ; FAbs(value)
  %6142 = call float @dx.op.unary.f32(i32 6, float %6137)  ; FAbs(value)
  %6143 = fadd fast float %6142, %6141
  %6144 = call float @dx.op.unary.f32(i32 6, float %6140)  ; FAbs(value)
  %6145 = fadd fast float %6143, %6144
  %6146 = fdiv fast float 1.000000e+00, %6145
  %6147 = fmul fast float %6146, %6134
  %6148 = fmul fast float %6146, %6137
  %6149 = fcmp fast ugt float %6140, 0.000000e+00
  br i1 %6149, label %6161, label %6150

; <label>:6150                                    ; preds = %6129
  %6151 = call float @dx.op.unary.f32(i32 6, float %6148)  ; FAbs(value)
  %6152 = call float @dx.op.unary.f32(i32 6, float %6147)  ; FAbs(value)
  %6153 = fsub fast float 1.000000e+00, %6151
  %6154 = fsub fast float 1.000000e+00, %6152
  %6155 = fcmp fast oge float %6147, 0.000000e+00
  %6156 = fsub fast float -0.000000e+00, %6153
  %6157 = select i1 %6155, float %6153, float %6156
  %6158 = fcmp fast oge float %6148, 0.000000e+00
  %6159 = fsub fast float -0.000000e+00, %6154
  %6160 = select i1 %6158, float %6154, float %6159
  br label %6161

; <label>:6161                                    ; preds = %6150, %6129
  %6162 = phi float [ %6157, %6150 ], [ %6147, %6129 ]
  %6163 = phi float [ %6160, %6150 ], [ %6148, %6129 ]
  %6164 = fmul fast float %6162, 5.000000e-01
  %6165 = fmul fast float %6163, 5.000000e-01
  %6166 = fadd fast float %6164, 5.000000e-01
  %6167 = fadd fast float %6165, 5.000000e-01
  %6168 = select i1 %916, float 0x3FD5555560000000, float 0.000000e+00
  %6169 = fcmp fast ogt float %5956, 0.000000e+00
  br i1 %6169, label %6170, label %6180

; <label>:6170                                    ; preds = %6161
  %6171 = call float @dx.op.binary.f32(i32 36, float 3.000000e+00, float %1265)  ; FMin(a,b)
  %6172 = fmul fast float %5956, 0x3F35D867C0000000
  %6173 = fmul fast float %6172, %6171
  %6174 = call float @dx.op.unary.f32(i32 7, float %6173)  ; Saturate(value)
  %6175 = fadd fast float %1265, -1.000000e+00
  %6176 = fmul fast float %6175, 5.000000e-01
  %6177 = call float @dx.op.unary.f32(i32 7, float %6176)  ; Saturate(value)
  %6178 = fmul float %6174, 0x3FDFDFE320000000
  %6179 = fmul float %6177, 0x3FDFDFE320000000
  br label %6180

; <label>:6180                                    ; preds = %6170, %6161
  %6181 = phi float [ %6178, %6170 ], [ 0.000000e+00, %6161 ]
  %6182 = phi float [ %6179, %6170 ], [ 0.000000e+00, %6161 ]
  %6183 = select i1 %6169, float 0x3FE0100E60000000, float 0.000000e+00
  %6184 = fadd fast float %6181, %6183
  %6185 = fadd fast float %6131, %6168
  %6186 = fmul fast float %6032, 7.000000e+00
  %6187 = call float @dx.op.unary.f32(i32 26, float %6186)  ; Round_ne(value)
  %6188 = call float @dx.op.unary.f32(i32 7, float %1286)  ; Saturate(value)
  %6189 = fmul fast float %6188, 0x3FEF5C2900000000
  %6190 = fadd fast float %6187, 0x3F847AE140000000
  %6191 = fadd fast float %6190, %6189
  %6192 = fmul fast float %6191, 1.250000e-01
  %6193 = and i32 %5822, 15728640
  %6194 = icmp eq i32 %6193, 15728640
  br i1 %6194, label %6212, label %6195

; <label>:6195                                    ; preds = %6180
  %6196 = call float @dx.op.unary.f32(i32 6, float %894)  ; FAbs(value)
  %6197 = fmul fast float %6196, 0x3F7B4E81C0000000
  %6198 = fadd fast float %6197, 1.000000e+00
  %6199 = call float @dx.op.unary.f32(i32 23, float %6198)  ; Log(value)
  %6200 = call float @dx.op.unary.f32(i32 7, float %6199)  ; Saturate(value)
  %6201 = fmul fast float %6200, 1.500000e+01
  %6202 = fptoui float %6201 to i32
  %6203 = shl i32 %6202, 16
  %6204 = and i32 %6203, 983040
  %6205 = or i32 %6204, %6193
  %6206 = lshr exact i32 %6205, 16
  %6207 = and i32 %6206, 255
  %6208 = shl i32 %5822, 2
  %6209 = and i32 %6208, 262140
  %6210 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1, %dx.types.ResourceProperties { i32 4107, i32 0 })  ; AnnotateHandle(res,props)  resource: RWByteAddressBuffer
  %6211 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %6210, i32 6, i32 %6209, i32 undef, i32 undef, i32 %6207)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %6212

; <label>:6212                                    ; preds = %6195, %6180
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %6103, float %6104, float %6105, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %6103
  %toon_g = fmul fast float %toon_ratio, %6104
  %toon_b = fmul fast float %toon_ratio, %6105
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float %6106)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 0, float %5974)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 1, float %5975)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 2, float %5976)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 1, i32 0, i8 3, float %6130)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 0, float %6166)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 1, float %6167)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 2, float %5733)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 2, i32 0, i8 3, float %6185)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 0, float %638)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 1, float %639)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 2, float %3853)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 3, i32 0, i8 3, float %6192)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 2, float %6184)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 4, i32 0, i8 3, float %6182)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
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
!21 = !{i32 12, %"class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 12, i32 1, i32 12, i32 0, !22}
!22 = !{i32 1, i32 80}
!23 = !{i32 13, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 13, i32 1, i32 12, i32 0, !2}
!24 = !{i32 14, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 14, i32 1, i32 2, i32 0, !25}
!25 = !{i32 0, i32 5}
!26 = !{i32 15, %"class.Texture2D<float>"* undef, !"", i32 0, i32 15, i32 1, i32 2, i32 0, !7}
!27 = !{i32 16, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 16, i32 1, i32 2, i32 0, !25}
!28 = !{!29}
!29 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!30 = !{!31, !32, !33, !34, !35, !36, !37, !38, !39, !40}
!31 = !{i32 0, %SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!32 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!33 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!34 = !{i32 3, %RootConstant* undef, !"", i32 32, i32 0, i32 1, i32 4, null}
!35 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 3, i32 1, i32 96, null}
!36 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 4, i32 1, i32 16, null}
!37 = !{i32 6, %LightInfo* undef, !"", i32 0, i32 5, i32 1, i32 784, null}
!38 = !{i32 7, %VolumetricParams* undef, !"", i32 0, i32 6, i32 1, i32 720, null}
!39 = !{i32 8, %FogParam* undef, !"", i32 0, i32 7, i32 1, i32 208, null}
!40 = !{i32 9, %MesheltShadowControl* undef, !"", i32 0, i32 8, i32 1, i32 144, null}
!41 = !{!42, !43, !44, !45, !46, !47}
!42 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!43 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!44 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!45 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!46 = !{i32 4, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!47 = !{i32 5, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!48 = !{[6 x i32] [i32 4, i32 20, i32 851967, i32 851967, i32 0, i32 0]}
!49 = !{void ()* @PS_VisibleGBuffer, !"PS_VisibleGBuffer", !50, !4, !68}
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
!65 = !{i32 4, !"SV_Target", i8 9, i8 16, !66, i8 0, i32 1, i8 4, i32 4, i8 0, !67}
!66 = !{i32 4}
!67 = !{i32 3, i32 12}
!68 = !{i32 0, i64 1083703608, i32 5, !53}
!69 = !{!70, !72, !74, !75}
!70 = distinct !{!70, !71, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!71 = distinct !{!71, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!72 = distinct !{!72, !73, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!73 = distinct !{!73, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!74 = distinct !{!74, !73, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!75 = distinct !{!75, !73, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!76 = !{!77, !77, i64 0}
!77 = !{!"int", !78, i64 0}
!78 = !{!"omnipotent char", !79, i64 0}
!79 = !{!"Simple C/C++ TBAA"}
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
!91 = distinct !{!91, !"dx.controlflow.hints", i32 1}
