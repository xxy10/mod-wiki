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
;
;
; Output signature:
;
; Name                 Index   Mask Register SysValue  Format   Used
; -------------------- ----- ------ -------- -------- ------- ------
; SV_Target                0   xyzw        0   TARGET   float   xyzw
;
; shader hash: 417546f6e7a788b96a0ef4c5196c909d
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
; WhitePtSrv                        texture    byte         r/o      T4             t4     1
; SolidGBufferNormalRoughnessSRV    texture     f32          2d      T5             t5     1
; LightParameterSRV                 texture  struct         r/o      T6             t6     1
; ShadowParameterSRV                texture  struct         r/o      T7             t7     1
; LightCullingVolumeSRV             texture     u32          3d      T8             t8     1
; LightCullingListSRV               texture    byte         r/o      T9             t9     1
; AmbientBRDF                       texture     f32          2d     T10            t10     1
; StaticShadowMapSRV                texture     f32     2darray     T11            t11     1
; ShadowMapSRV                      texture     f32     2darray     T12            t12     1
; SSSProfiles                       texture  struct         r/o     T13            t13     1
; IESLightTableSRV                  texture     f32     1darray     T14            t14     1
; AerialPerspectiveTexture          texture     f32          3d     T15            t15     1
; AtmosphereTransmittanceCopiedTexture   texture     f32          2d     T16            t16     1
; BlurredSolid                      texture     f32          2d     T17            t17     1
; VolumetricFogTexture              texture     f32          3d     T18            t18     1
; DPGIGIDSRV3                       texture     f32          2d     T19            t19     1
; DPGIGISSRV3                       texture     f32          2d     T20            t20     1
; RE_SceneColorTex                  texture     f32          2d     T21            t21     1
; DeferredTexturingTransformedBufferSRV   texture    byte         r/o     T22            t22     1
; Instances                         texture  struct         r/o     T23            t23     1
; CulledMeshlet                     texture  struct         r/o     T24            t24     1
; VisibilityBuffer                  texture     u32          2d     T25            t25     1
; MaterialID                        texture     f32          2d     T26            t26     1
; DeferredIndexSRV                  texture     u32          2d     T27            t27     1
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
%struct.ByteAddressBuffer = type { i32 }
%"class.Texture2D<vector<float, 4> >" = type { <4 x float>, %"class.Texture2D<vector<float, 4> >::mips_type" }
%"class.Texture2D<vector<float, 4> >::mips_type" = type { i32 }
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
%"class.Texture3D<vector<float, 4> >" = type { <4 x float>, %"class.Texture3D<vector<float, 4> >::mips_type" }
%"class.Texture3D<vector<float, 4> >::mips_type" = type { i32 }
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

; Function Attrs: nounwind
declare void @llvm.lifetime.start(i64, i8* nocapture) #0

; Function Attrs: nounwind
declare void @llvm.lifetime.end(i64, i8* nocapture) #0

define void @PS_VisibleForward() {
  %1 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 1 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %2 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 27, i32 27, i32 0, i8 0 }, i32 27, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %3 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 26, i32 26, i32 0, i8 0 }, i32 26, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %4 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 25, i32 25, i32 0, i8 0 }, i32 25, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %5 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 24, i32 24, i32 0, i8 0 }, i32 24, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %6 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 23, i32 23, i32 0, i8 0 }, i32 23, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %7 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 22, i32 22, i32 0, i8 0 }, i32 22, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %8 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 21, i32 21, i32 0, i8 0 }, i32 21, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %9 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 20, i32 20, i32 0, i8 0 }, i32 20, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %10 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 19, i32 19, i32 0, i8 0 }, i32 19, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %11 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 18, i32 18, i32 0, i8 0 }, i32 18, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %12 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 17, i32 17, i32 0, i8 0 }, i32 17, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %13 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 16, i32 16, i32 0, i8 0 }, i32 16, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %14 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 15, i32 15, i32 0, i8 0 }, i32 15, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %15 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 14, i32 14, i32 0, i8 0 }, i32 14, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %16 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 13, i32 13, i32 0, i8 0 }, i32 13, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %17 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 12, i32 12, i32 0, i8 0 }, i32 12, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %18 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 11, i32 11, i32 0, i8 0 }, i32 11, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %19 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 10, i32 10, i32 0, i8 0 }, i32 10, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %20 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 0, i8 0 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %21 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 0 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %22 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 0 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %23 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 0 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %24 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 0 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %25 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 0 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %26 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 0 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %27 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 0 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %28 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 0 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %29 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind zeroinitializer, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %30 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 3 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %31 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %32 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 11, i32 11, i32 32, i8 3 }, i32 11, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %33 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 9, i32 9, i32 32, i8 3 }, i32 9, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %34 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 32, i8 3 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %35 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 32, i8 3 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %36 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 32, i8 3 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %37 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 3 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %38 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 8, i32 8, i32 0, i8 2 }, i32 8, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %39 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 7, i32 7, i32 0, i8 2 }, i32 7, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %40 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 6, i32 6, i32 0, i8 2 }, i32 6, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %41 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 5, i32 5, i32 0, i8 2 }, i32 5, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %42 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 4, i32 4, i32 0, i8 2 }, i32 4, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %43 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 3, i32 3, i32 0, i8 2 }, i32 3, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %44 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 32, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %45 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 2, i32 2, i32 0, i8 2 }, i32 2, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %46 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 1, i32 1, i32 0, i8 2 }, i32 1, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %47 = call %dx.types.Handle @dx.op.createHandleFromBinding(i32 217, %dx.types.ResBind { i32 0, i32 0, i32 0, i8 2 }, i32 0, i1 false)  ; CreateHandleFromBinding(bind,index,nonUniformIndex)
  %48 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %38, %dx.types.ResourceProperties { i32 13, i32 8 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %49 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %39, %dx.types.ResourceProperties { i32 13, i32 208 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %50 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %40, %dx.types.ResourceProperties { i32 13, i32 720 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %51 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %41, %dx.types.ResourceProperties { i32 13, i32 784 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %52 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %42, %dx.types.ResourceProperties { i32 13, i32 16 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %53 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %43, %dx.types.ResourceProperties { i32 13, i32 96 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %54 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %44, %dx.types.ResourceProperties { i32 13, i32 4 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %55 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %45, %dx.types.ResourceProperties { i32 13, i32 32 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %56 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %46, %dx.types.ResourceProperties { i32 13, i32 5216 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %57 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %47, %dx.types.ResourceProperties { i32 13, i32 632 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %58 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 0, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %59 = call float @dx.op.loadInput.f32(i32 4, i32 0, i32 0, i8 1, i32 undef)  ; LoadInput(inputSigId,rowIndex,colIndex,gsVertexAxis)
  %60 = alloca [4 x i32], align 4
  %61 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %62 = extractvalue %dx.types.CBufRet.f32 %61, 0
  %63 = extractvalue %dx.types.CBufRet.f32 %61, 1
  %64 = fadd fast float %62, -1.000000e+00
  %65 = fadd fast float %63, -1.000000e+00
  %66 = call float @dx.op.binary.f32(i32 36, float %58, float %64)  ; FMin(a,b)
  %67 = call float @dx.op.binary.f32(i32 36, float %59, float %65)  ; FMin(a,b)
  %68 = fptosi float %66 to i32
  %69 = fptosi float %67 to i32
  %70 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %4, %dx.types.ResourceProperties { i32 2, i32 517 })  ; AnnotateHandle(res,props)  resource: Texture2D<2xU32>
  %71 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %70, i32 0, i32 %68, i32 %69, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %72 = extractvalue %dx.types.ResRet.i32 %71, 0
  %73 = extractvalue %dx.types.ResRet.i32 %71, 1
  %74 = fptosi float %58 to i32
  %75 = fptosi float %59 to i32
  %76 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %2, %dx.types.ResourceProperties { i32 2, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture2D<U32>
  %77 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %76, i32 0, i32 %74, i32 %75, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %78 = extractvalue %dx.types.ResRet.i32 %77, 0
  %79 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %3, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %80 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %79, i32 0, i32 %68, i32 %69, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %81 = extractvalue %dx.types.ResRet.f32 %80, 0
  %82 = fmul fast float %81, 6.553500e+04
  %83 = call float @dx.op.unary.f32(i32 26, float %82)  ; Round_ne(value)
  %84 = fptoui float %83 to i32
  %85 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %86 = extractvalue %dx.types.CBufRet.i32 %85, 0
  %87 = icmp ne i32 %84, %86
  %88 = select i1 %87, i32 -1, i32 %72
  %89 = call i32 @dx.op.quadOp.i32(i32 123, i32 %88, i8 2)  ; QuadOp(value,op)
  %90 = call i32 @dx.op.quadOp.i32(i32 123, i32 %88, i8 1)  ; QuadOp(value,op)
  %91 = call i32 @dx.op.quadOp.i32(i32 123, i32 %88, i8 0)  ; QuadOp(value,op)
  %92 = call i32 @dx.op.binary.i32(i32 40, i32 %91, i32 %90)  ; UMin(a,b)
  %93 = call i32 @dx.op.binary.i32(i32 40, i32 %92, i32 %89)  ; UMin(a,b)
  %94 = call i32 @dx.op.quadOp.i32(i32 123, i32 %78, i8 2)  ; QuadOp(value,op)
  %95 = call i32 @dx.op.quadOp.i32(i32 123, i32 %78, i8 1)  ; QuadOp(value,op)
  %96 = call i32 @dx.op.quadOp.i32(i32 123, i32 %78, i8 0)  ; QuadOp(value,op)
  %97 = call i32 @dx.op.binary.i32(i32 40, i32 %96, i32 %95)  ; UMin(a,b)
  %98 = call i32 @dx.op.binary.i32(i32 40, i32 %97, i32 %94)  ; UMin(a,b)
  %99 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %88, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %100 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %78, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %101 = icmp eq i32 %88, -1
  %102 = select i1 %101, i32 %93, i32 %88
  %103 = select i1 %101, i32 %98, i32 %78
  %104 = icmp eq i32 %102, -1
  %105 = select i1 %104, i32 %99, i32 %102
  %106 = select i1 %104, i32 %100, i32 %103
  %107 = lshr i32 %105, 7
  %108 = and i32 %105, 127
  %109 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %5, %dx.types.ResourceProperties { i32 524, i32 8 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=8>
  %110 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %109, i32 %107, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %111 = extractvalue %dx.types.ResRet.i32 %110, 0
  %112 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %109, i32 %107, i32 4, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %113 = extractvalue %dx.types.ResRet.i32 %112, 0
  %114 = and i32 %111, 16777215
  %115 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %116 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %115, i32 %114, i32 48, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %117 = extractvalue %dx.types.ResRet.i32 %116, 0
  %118 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %115, i32 %114, i32 52, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %119 = extractvalue %dx.types.ResRet.i32 %118, 0
  %120 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %117, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %121 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %120, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %122 = shl i32 %113, 2
  %123 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %122, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %124 = extractvalue %dx.types.ResRet.i32 %123, 3
  %125 = lshr i32 %124, 16
  %126 = and i32 %125, 255
  %127 = add nuw nsw i32 %126, 1
  %128 = lshr i32 %127, 1
  %129 = shl nuw nsw i32 %128, 4
  %130 = add i32 %129, %119
  %131 = lshr i32 %130, 4
  %132 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %133 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %132, i32 %131, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %134 = extractvalue %dx.types.ResRet.i32 %133, 0
  %135 = extractvalue %dx.types.ResRet.i32 %133, 2
  %136 = and i32 %125, 1
  %137 = icmp ne i32 %136, 0
  %138 = select i1 %137, i32 %134, i32 %135
  %139 = bitcast i32 %73 to float
  %140 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %141 = extractvalue %dx.types.CBufRet.f32 %140, 2
  %142 = extractvalue %dx.types.CBufRet.f32 %140, 3
  %143 = fmul fast float %58, 2.000000e+00
  %144 = fmul fast float %143, %141
  %145 = fmul fast float %59, 2.000000e+00
  %146 = fmul fast float %145, %142
  %147 = fadd fast float %144, -1.000000e+00
  %148 = fsub fast float 1.000000e+00, %146
  %149 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %150 = extractvalue %dx.types.CBufRet.f32 %149, 0
  %151 = extractvalue %dx.types.CBufRet.f32 %149, 1
  %152 = extractvalue %dx.types.CBufRet.f32 %149, 2
  %153 = extractvalue %dx.types.CBufRet.f32 %149, 3
  %154 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %155 = extractvalue %dx.types.CBufRet.f32 %154, 0
  %156 = extractvalue %dx.types.CBufRet.f32 %154, 1
  %157 = extractvalue %dx.types.CBufRet.f32 %154, 2
  %158 = extractvalue %dx.types.CBufRet.f32 %154, 3
  %159 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %160 = extractvalue %dx.types.CBufRet.f32 %159, 0
  %161 = extractvalue %dx.types.CBufRet.f32 %159, 1
  %162 = extractvalue %dx.types.CBufRet.f32 %159, 2
  %163 = extractvalue %dx.types.CBufRet.f32 %159, 3
  %164 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %165 = extractvalue %dx.types.CBufRet.f32 %164, 0
  %166 = extractvalue %dx.types.CBufRet.f32 %164, 1
  %167 = extractvalue %dx.types.CBufRet.f32 %164, 2
  %168 = extractvalue %dx.types.CBufRet.f32 %164, 3
  %169 = fmul fast float %147, %150
  %170 = call float @dx.op.tertiary.f32(i32 46, float %148, float %155, float %169)  ; FMad(a,b,c)
  %171 = call float @dx.op.tertiary.f32(i32 46, float %139, float %160, float %170)  ; FMad(a,b,c)
  %172 = fadd fast float %171, %165
  %173 = fmul fast float %147, %151
  %174 = call float @dx.op.tertiary.f32(i32 46, float %148, float %156, float %173)  ; FMad(a,b,c)
  %175 = call float @dx.op.tertiary.f32(i32 46, float %139, float %161, float %174)  ; FMad(a,b,c)
  %176 = fadd fast float %175, %166
  %177 = fmul fast float %147, %152
  %178 = call float @dx.op.tertiary.f32(i32 46, float %148, float %157, float %177)  ; FMad(a,b,c)
  %179 = call float @dx.op.tertiary.f32(i32 46, float %139, float %162, float %178)  ; FMad(a,b,c)
  %180 = fadd fast float %179, %167
  %181 = fmul fast float %147, %153
  %182 = call float @dx.op.tertiary.f32(i32 46, float %148, float %158, float %181)  ; FMad(a,b,c)
  %183 = call float @dx.op.tertiary.f32(i32 46, float %139, float %163, float %182)  ; FMad(a,b,c)
  %184 = fadd fast float %183, %168
  %185 = fdiv fast float 1.000000e+00, %184
  %186 = fmul fast float %185, %172
  %187 = fmul fast float %185, %176
  %188 = fmul fast float %185, %180
  %189 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %190 = extractvalue %dx.types.CBufRet.f32 %189, 3
  %191 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %192 = extractvalue %dx.types.CBufRet.f32 %191, 3
  %193 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %194 = extractvalue %dx.types.CBufRet.f32 %193, 3
  %195 = fsub fast float %186, %190
  %196 = fsub fast float %187, %192
  %197 = fsub fast float %188, %194
  %198 = call float @dx.op.dot3.f32(i32 55, float %195, float %196, float %197, float %195, float %196, float %197)  ; Dot3(ax,ay,az,bx,by,bz)
  %199 = call float @dx.op.unary.f32(i32 25, float %198)  ; Rsqrt(value)
  %200 = fmul fast float %199, %195
  %201 = fmul fast float %199, %196
  %202 = fmul fast float %197, %199
  %203 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %122, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %204 = extractvalue %dx.types.ResRet.i32 %203, 3
  %205 = add i32 %122, 16
  %206 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %205, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %207 = extractvalue %dx.types.ResRet.i32 %206, 3
  %208 = and i32 %204, 255
  %209 = lshr i32 %204, 8
  %210 = and i32 %209, 255
  %211 = add i32 %122, 32
  %212 = mul nuw nsw i32 %108, 3
  %213 = add i32 %211, %212
  %214 = and i32 %213, -4
  %215 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %214, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %216 = extractvalue %dx.types.ResRet.i32 %215, 0
  %217 = extractvalue %dx.types.ResRet.i32 %215, 1
  %218 = shl i32 %213, 3
  %219 = and i32 %218, 24
  %220 = lshr i32 %216, %219
  %221 = and i32 %220, 127
  %222 = add i32 %213, 1
  %223 = and i32 %222, 3
  %224 = icmp eq i32 %223, 0
  %225 = select i1 %224, i32 %217, i32 %216
  %226 = shl nuw nsw i32 %223, 3
  %227 = lshr i32 %225, %226
  %228 = and i32 %227, 127
  %229 = add i32 %213, 2
  %230 = and i32 %229, 3
  %231 = icmp eq i32 %230, 0
  %232 = select i1 %231, i32 %217, i32 %225
  %233 = shl nuw nsw i32 %230, 3
  %234 = lshr i32 %232, %233
  %235 = and i32 %234, 127
  %236 = mul nuw nsw i32 %210, 3
  %237 = add nuw nsw i32 %236, 3
  %238 = and i32 %237, 2044
  %239 = mul i32 %106, 48
  %240 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %241 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %240, i32 %239, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %242 = extractvalue %dx.types.ResRet.i32 %241, 0
  %243 = extractvalue %dx.types.ResRet.i32 %241, 1
  %244 = extractvalue %dx.types.ResRet.i32 %241, 3
  %245 = and i32 %242, 65535
  %246 = call float @dx.op.legacyF16ToF32(i32 131, i32 %245)  ; LegacyF16ToF32(value)
  %247 = lshr i32 %242, 16
  %248 = call float @dx.op.legacyF16ToF32(i32 131, i32 %247)  ; LegacyF16ToF32(value)
  %249 = bitcast i32 %243 to float
  %250 = and i32 %244, 1023
  %251 = uitofp i32 %250 to float
  %252 = lshr i32 %244, 10
  %253 = and i32 %252, 1023
  %254 = uitofp i32 %253 to float
  %255 = lshr i32 %244, 20
  %256 = uitofp i32 %255 to float
  %257 = fadd fast float %251, -5.120000e+02
  %258 = fadd fast float %254, -5.120000e+02
  %259 = fadd fast float %256, -5.120000e+02
  %260 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %261 = extractvalue %dx.types.CBufRet.f32 %260, 3
  %262 = fsub fast float %249, %261
  %263 = extractvalue %dx.types.CBufRet.f32 %260, 1
  %264 = fdiv fast float %262, %263
  %265 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %266 = extractvalue %dx.types.CBufRet.f32 %265, 2
  %267 = fmul fast float %266, %264
  %268 = fsub fast float %246, %267
  %269 = extractvalue %dx.types.CBufRet.f32 %265, 0
  %270 = fdiv fast float %268, %269
  %271 = extractvalue %dx.types.CBufRet.f32 %265, 3
  %272 = fmul fast float %271, %264
  %273 = fsub fast float %248, %272
  %274 = extractvalue %dx.types.CBufRet.f32 %265, 1
  %275 = fdiv fast float %273, %274
  %276 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %277 = extractvalue %dx.types.CBufRet.f32 %276, 0
  %278 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %279 = extractvalue %dx.types.CBufRet.f32 %278, 0
  %280 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %281 = extractvalue %dx.types.CBufRet.f32 %280, 0
  %282 = extractvalue %dx.types.CBufRet.f32 %276, 1
  %283 = extractvalue %dx.types.CBufRet.f32 %278, 1
  %284 = extractvalue %dx.types.CBufRet.f32 %280, 1
  %285 = extractvalue %dx.types.CBufRet.f32 %276, 2
  %286 = extractvalue %dx.types.CBufRet.f32 %278, 2
  %287 = extractvalue %dx.types.CBufRet.f32 %280, 2
  %288 = extractvalue %dx.types.CBufRet.f32 %276, 3
  %289 = extractvalue %dx.types.CBufRet.f32 %278, 3
  %290 = extractvalue %dx.types.CBufRet.f32 %280, 3
  %291 = fmul fast float %277, %270
  %292 = call float @dx.op.tertiary.f32(i32 46, float %275, float %282, float %291)  ; FMad(a,b,c)
  %293 = call float @dx.op.tertiary.f32(i32 46, float %264, float %285, float %292)  ; FMad(a,b,c)
  %294 = fadd fast float %293, %288
  %295 = fmul fast float %279, %270
  %296 = call float @dx.op.tertiary.f32(i32 46, float %275, float %283, float %295)  ; FMad(a,b,c)
  %297 = call float @dx.op.tertiary.f32(i32 46, float %264, float %286, float %296)  ; FMad(a,b,c)
  %298 = fadd fast float %297, %289
  %299 = fmul fast float %281, %270
  %300 = call float @dx.op.tertiary.f32(i32 46, float %275, float %284, float %299)  ; FMad(a,b,c)
  %301 = call float @dx.op.tertiary.f32(i32 46, float %264, float %287, float %300)  ; FMad(a,b,c)
  %302 = fadd fast float %301, %290
  %303 = add i32 %239, 16
  %304 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %240, i32 %303, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %305 = extractvalue %dx.types.ResRet.i32 %304, 0
  %306 = extractvalue %dx.types.ResRet.i32 %304, 1
  %307 = extractvalue %dx.types.ResRet.i32 %304, 3
  %308 = and i32 %305, 65535
  %309 = call float @dx.op.legacyF16ToF32(i32 131, i32 %308)  ; LegacyF16ToF32(value)
  %310 = lshr i32 %305, 16
  %311 = call float @dx.op.legacyF16ToF32(i32 131, i32 %310)  ; LegacyF16ToF32(value)
  %312 = bitcast i32 %306 to float
  %313 = and i32 %307, 1023
  %314 = uitofp i32 %313 to float
  %315 = lshr i32 %307, 10
  %316 = and i32 %315, 1023
  %317 = uitofp i32 %316 to float
  %318 = lshr i32 %307, 20
  %319 = uitofp i32 %318 to float
  %320 = fadd fast float %314, -5.120000e+02
  %321 = fadd fast float %317, -5.120000e+02
  %322 = fadd fast float %319, -5.120000e+02
  %323 = fsub fast float %312, %261
  %324 = fdiv fast float %323, %263
  %325 = fmul fast float %266, %324
  %326 = fsub fast float %309, %325
  %327 = fdiv fast float %326, %269
  %328 = fmul fast float %271, %324
  %329 = fsub fast float %311, %328
  %330 = fdiv fast float %329, %274
  %331 = fmul fast float %277, %327
  %332 = call float @dx.op.tertiary.f32(i32 46, float %330, float %282, float %331)  ; FMad(a,b,c)
  %333 = call float @dx.op.tertiary.f32(i32 46, float %324, float %285, float %332)  ; FMad(a,b,c)
  %334 = fadd fast float %333, %288
  %335 = fmul fast float %279, %327
  %336 = call float @dx.op.tertiary.f32(i32 46, float %330, float %283, float %335)  ; FMad(a,b,c)
  %337 = call float @dx.op.tertiary.f32(i32 46, float %324, float %286, float %336)  ; FMad(a,b,c)
  %338 = fadd fast float %337, %289
  %339 = fmul fast float %281, %327
  %340 = call float @dx.op.tertiary.f32(i32 46, float %330, float %284, float %339)  ; FMad(a,b,c)
  %341 = call float @dx.op.tertiary.f32(i32 46, float %324, float %287, float %340)  ; FMad(a,b,c)
  %342 = fadd fast float %341, %290
  %343 = add i32 %239, 32
  %344 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %240, i32 %343, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %345 = extractvalue %dx.types.ResRet.i32 %344, 0
  %346 = extractvalue %dx.types.ResRet.i32 %344, 1
  %347 = extractvalue %dx.types.ResRet.i32 %344, 3
  %348 = and i32 %345, 65535
  %349 = call float @dx.op.legacyF16ToF32(i32 131, i32 %348)  ; LegacyF16ToF32(value)
  %350 = lshr i32 %345, 16
  %351 = call float @dx.op.legacyF16ToF32(i32 131, i32 %350)  ; LegacyF16ToF32(value)
  %352 = bitcast i32 %346 to float
  %353 = and i32 %347, 1023
  %354 = uitofp i32 %353 to float
  %355 = lshr i32 %347, 10
  %356 = and i32 %355, 1023
  %357 = uitofp i32 %356 to float
  %358 = lshr i32 %347, 20
  %359 = uitofp i32 %358 to float
  %360 = fadd fast float %354, -5.120000e+02
  %361 = fadd fast float %357, -5.120000e+02
  %362 = fadd fast float %359, -5.120000e+02
  %363 = fsub fast float %352, %261
  %364 = fdiv fast float %363, %263
  %365 = fmul fast float %266, %364
  %366 = fsub fast float %349, %365
  %367 = fdiv fast float %366, %269
  %368 = fmul fast float %271, %364
  %369 = fsub fast float %351, %368
  %370 = fdiv fast float %369, %274
  %371 = fmul fast float %277, %367
  %372 = call float @dx.op.tertiary.f32(i32 46, float %370, float %282, float %371)  ; FMad(a,b,c)
  %373 = call float @dx.op.tertiary.f32(i32 46, float %364, float %285, float %372)  ; FMad(a,b,c)
  %374 = fadd fast float %373, %288
  %375 = fmul fast float %279, %367
  %376 = call float @dx.op.tertiary.f32(i32 46, float %370, float %283, float %375)  ; FMad(a,b,c)
  %377 = call float @dx.op.tertiary.f32(i32 46, float %364, float %286, float %376)  ; FMad(a,b,c)
  %378 = fadd fast float %377, %289
  %379 = fmul fast float %281, %367
  %380 = call float @dx.op.tertiary.f32(i32 46, float %370, float %284, float %379)  ; FMad(a,b,c)
  %381 = call float @dx.op.tertiary.f32(i32 46, float %364, float %287, float %380)  ; FMad(a,b,c)
  %382 = fadd fast float %381, %290
  %383 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %384 = extractvalue %dx.types.CBufRet.f32 %383, 2
  %385 = extractvalue %dx.types.CBufRet.f32 %383, 3
  %386 = fmul fast float %143, %384
  %387 = fmul fast float %145, %385
  %388 = fadd fast float %386, -1.000000e+00
  %389 = fsub fast float 1.000000e+00, %387
  %390 = fdiv fast float 1.000000e+00, %249
  %391 = fdiv fast float 1.000000e+00, %312
  %392 = fdiv fast float 1.000000e+00, %352
  %393 = fmul fast float %390, %246
  %394 = fmul fast float %390, %248
  %395 = fmul fast float %391, %309
  %396 = fmul fast float %391, %311
  %397 = fmul fast float %392, %349
  %398 = fmul fast float %392, %351
  %399 = fsub fast float %397, %395
  %400 = fsub fast float %398, %396
  %401 = fsub fast float %393, %395
  %402 = fsub fast float %394, %396
  %403 = fmul fast float %399, %402
  %404 = fmul fast float %400, %401
  %405 = fsub fast float %403, %404
  %406 = fdiv fast float 1.000000e+00, %405
  %407 = fsub fast float %396, %398
  %408 = fsub fast float %398, %394
  %409 = fmul fast float %406, %390
  %410 = fmul fast float %409, %407
  %411 = fmul fast float %406, %391
  %412 = fmul fast float %411, %408
  %413 = fmul fast float %406, %392
  %414 = fmul fast float %413, %402
  %415 = fsub fast float %393, %397
  %416 = fsub fast float %395, %393
  %417 = fmul fast float %409, %399
  %418 = fmul fast float %411, %415
  %419 = fmul fast float %413, %416
  %420 = call float @dx.op.dot3.f32(i32 55, float %410, float %412, float %414, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %421 = call float @dx.op.dot3.f32(i32 55, float %417, float %418, float %419, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %422 = fsub fast float %388, %393
  %423 = fsub fast float %389, %394
  %424 = fsub fast float %388, %395
  %425 = fsub fast float %389, %396
  %426 = fsub fast float %388, %397
  %427 = fsub fast float %389, %398
  %428 = call float @dx.op.unary.f32(i32 6, float %422)  ; FAbs(value)
  %429 = call float @dx.op.unary.f32(i32 6, float %423)  ; FAbs(value)
  %430 = fadd fast float %429, %428
  %431 = call float @dx.op.unary.f32(i32 6, float %424)  ; FAbs(value)
  %432 = call float @dx.op.unary.f32(i32 6, float %425)  ; FAbs(value)
  %433 = fadd fast float %432, %431
  %434 = call float @dx.op.unary.f32(i32 6, float %426)  ; FAbs(value)
  %435 = call float @dx.op.unary.f32(i32 6, float %427)  ; FAbs(value)
  %436 = fadd fast float %435, %434
  %437 = fcmp fast olt float %430, %433
  %438 = fcmp fast olt float %430, %436
  %439 = and i1 %437, %438
  br i1 %439, label %443, label %440

; <label>:440                                     ; preds = %0
  %441 = fcmp fast olt float %433, %436
  br i1 %441, label %443, label %442

; <label>:442                                     ; preds = %440
  br label %443

; <label>:443                                     ; preds = %442, %440, %0
  %444 = phi float [ 0.000000e+00, %442 ], [ %390, %0 ], [ 0.000000e+00, %440 ]
  %445 = phi float [ 0.000000e+00, %442 ], [ 0.000000e+00, %0 ], [ %391, %440 ]
  %446 = phi float [ %392, %442 ], [ 0.000000e+00, %0 ], [ 0.000000e+00, %440 ]
  %447 = phi float [ %397, %442 ], [ %393, %0 ], [ %395, %440 ]
  %448 = phi float [ %398, %442 ], [ %394, %0 ], [ %396, %440 ]
  %449 = fsub float %389, %448
  %450 = fsub float %388, %447
  %451 = call float @dx.op.dot3.f32(i32 55, float %444, float %445, float %446, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %452 = fmul fast float %450, %420
  %453 = fadd fast float %451, %452
  %454 = fmul fast float %449, %421
  %455 = fadd fast float %453, %454
  %456 = fdiv fast float 1.000000e+00, %455
  %457 = fmul fast float %450, %410
  %458 = fadd fast float %457, %444
  %459 = fmul fast float %449, %417
  %460 = fadd fast float %458, %459
  %461 = fmul fast float %460, %456
  %462 = fmul fast float %450, %412
  %463 = fadd fast float %462, %445
  %464 = fmul fast float %449, %418
  %465 = fadd fast float %463, %464
  %466 = fmul fast float %465, %456
  %467 = fmul fast float %450, %414
  %468 = fadd fast float %467, %446
  %469 = fmul fast float %449, %419
  %470 = fadd fast float %468, %469
  %471 = fmul fast float %470, %456
  %472 = fsub fast float %333, %293
  %473 = fsub fast float %337, %297
  %474 = fsub fast float %341, %301
  %475 = fptrunc float %472 to half
  %476 = fptrunc float %473 to half
  %477 = fptrunc float %474 to half
  %478 = fsub fast float %373, %293
  %479 = fsub fast float %377, %297
  %480 = fsub fast float %381, %301
  %481 = fptrunc float %478 to half
  %482 = fptrunc float %479 to half
  %483 = fptrunc float %480 to half
  %484 = call float @dx.op.dot3.f32(i32 55, float %294, float %334, float %374, float %461, float %466, float %471)  ; Dot3(ax,ay,az,bx,by,bz)
  %485 = call float @dx.op.dot3.f32(i32 55, float %298, float %338, float %378, float %461, float %466, float %471)  ; Dot3(ax,ay,az,bx,by,bz)
  %486 = call float @dx.op.dot3.f32(i32 55, float %302, float %342, float %382, float %461, float %466, float %471)  ; Dot3(ax,ay,az,bx,by,bz)
  %487 = and i32 %207, 12288
  %488 = icmp eq i32 %487, 0
  br i1 %488, label %489, label %493

; <label>:489                                     ; preds = %443
  %490 = mul nuw nsw i32 %208, 6
  %491 = add nuw nsw i32 %490, 2
  %492 = and i32 %491, 4092
  br label %501

; <label>:493                                     ; preds = %443
  %494 = icmp eq i32 %487, 4096
  br i1 %494, label %495, label %497

; <label>:495                                     ; preds = %493
  %496 = shl nuw nsw i32 %208, 2
  br label %501

; <label>:497                                     ; preds = %493
  %498 = mul nuw nsw i32 %208, 3
  %499 = add nuw nsw i32 %498, 3
  %500 = and i32 %499, 2044
  br label %501

; <label>:501                                     ; preds = %497, %495, %489
  %502 = phi i32 [ %492, %489 ], [ %496, %495 ], [ %500, %497 ]
  %503 = fmul fast float %461, %257
  %504 = fmul fast float %461, %258
  %505 = fmul fast float %461, %259
  %506 = fmul fast float %466, %320
  %507 = fmul fast float %466, %321
  %508 = fmul fast float %466, %322
  %509 = fmul fast float %471, %360
  %510 = fmul fast float %471, %361
  %511 = fmul fast float %471, %362
  %512 = fadd fast float %509, %503
  %513 = fadd fast float %512, %506
  %514 = fmul fast float %513, 0x3F60080400000000
  %515 = fadd fast float %510, %504
  %516 = fadd fast float %515, %507
  %517 = fmul fast float %516, 0x3F60080400000000
  %518 = fadd fast float %511, %505
  %519 = fadd fast float %518, %508
  %520 = fmul fast float %519, 0x3F60080400000000
  %521 = and i32 %207, 1
  %522 = icmp ne i32 %521, 0
  %523 = shl nuw nsw i32 %208, 2
  %524 = select i1 %522, i32 4, i32 %523
  %525 = add i32 %524, %211
  %526 = add i32 %525, %238
  %527 = add i32 %526, %502
  %528 = and i32 %207, 49152
  %529 = icmp eq i32 %528, 32768
  br i1 %529, label %530, label %574

; <label>:530                                     ; preds = %501
  %531 = add nuw nsw i32 %208, 31
  %532 = lshr i32 %531, 5
  %533 = bitcast [4 x i32]* %60 to i8*
  call void @llvm.lifetime.start(i64 16, i8* %533) #0, !noalias !72
  %534 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %527, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %535 = extractvalue %dx.types.ResRet.i32 %534, 0
  %536 = extractvalue %dx.types.ResRet.i32 %534, 1
  %537 = extractvalue %dx.types.ResRet.i32 %534, 2
  %538 = extractvalue %dx.types.ResRet.i32 %534, 3
  %539 = getelementptr inbounds [4 x i32], [4 x i32]* %60, i32 0, i32 0
  store i32 %535, i32* %539, align 4
  %540 = getelementptr inbounds [4 x i32], [4 x i32]* %60, i32 0, i32 1
  store i32 %536, i32* %540, align 4
  %541 = getelementptr inbounds [4 x i32], [4 x i32]* %60, i32 0, i32 2
  store i32 %537, i32* %541, align 4
  %542 = getelementptr inbounds [4 x i32], [4 x i32]* %60, i32 0, i32 3
  store i32 %538, i32* %542, align 4
  %543 = lshr i32 %221, 5
  %544 = getelementptr [4 x i32], [4 x i32]* %60, i32 0, i32 %543
  %545 = load i32, i32* %544, align 4, !tbaa !79, !noalias !72
  %546 = and i32 %220, 31
  %547 = shl i32 1, %546
  %548 = and i32 %545, %547
  %549 = icmp ne i32 %548, 0
  %550 = fsub fast float -0.000000e+00, %461
  %551 = select i1 %549, float %550, float %461
  %552 = lshr i32 %228, 5
  %553 = getelementptr [4 x i32], [4 x i32]* %60, i32 0, i32 %552
  %554 = load i32, i32* %553, align 4, !tbaa !79, !noalias !72
  %555 = and i32 %227, 31
  %556 = shl i32 1, %555
  %557 = and i32 %554, %556
  %558 = icmp ne i32 %557, 0
  %559 = fsub fast float -0.000000e+00, %466
  %560 = select i1 %558, float %559, float %466
  %561 = fadd fast float %560, %551
  %562 = lshr i32 %235, 5
  %563 = getelementptr [4 x i32], [4 x i32]* %60, i32 0, i32 %562
  %564 = load i32, i32* %563, align 4, !tbaa !79, !noalias !72
  %565 = and i32 %234, 31
  %566 = shl i32 1, %565
  %567 = and i32 %564, %566
  %568 = icmp ne i32 %567, 0
  %569 = fsub fast float -0.000000e+00, %471
  %570 = select i1 %568, float %569, float %471
  %571 = fadd fast float %561, %570
  %572 = shl nuw nsw i32 %532, 2
  %573 = add i32 %527, %572
  call void @llvm.lifetime.end(i64 16, i8* %533) #0, !noalias !72
  br label %577

; <label>:574                                     ; preds = %501
  %575 = icmp ne i32 %528, 0
  %576 = select i1 %575, float -1.000000e+00, float 1.000000e+00
  br label %577

; <label>:577                                     ; preds = %574, %530
  %578 = phi i32 [ %573, %530 ], [ %527, %574 ]
  %579 = phi float [ %571, %530 ], [ %576, %574 ]
  %580 = fpext half %475 to float
  %581 = fpext half %476 to float
  %582 = fpext half %477 to float
  %583 = and i32 %207, 2
  %584 = icmp eq i32 %583, 0
  br i1 %584, label %593, label %585

; <label>:585                                     ; preds = %577
  %586 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %578, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %587 = extractvalue %dx.types.ResRet.i32 %586, 0
  %588 = and i32 %587, 65535
  %589 = call float @dx.op.legacyF16ToF32(i32 131, i32 %588)  ; LegacyF16ToF32(value)
  %590 = lshr i32 %587, 16
  %591 = call float @dx.op.legacyF16ToF32(i32 131, i32 %590)  ; LegacyF16ToF32(value)
  %592 = add i32 %578, 4
  br label %661

; <label>:593                                     ; preds = %577
  %594 = shl nuw nsw i32 %221, 2
  %595 = add i32 %578, %594
  %596 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %595, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %597 = extractvalue %dx.types.ResRet.i32 %596, 0
  %598 = and i32 %597, 65535
  %599 = call float @dx.op.legacyF16ToF32(i32 131, i32 %598)  ; LegacyF16ToF32(value)
  %600 = lshr i32 %597, 16
  %601 = call float @dx.op.legacyF16ToF32(i32 131, i32 %600)  ; LegacyF16ToF32(value)
  %602 = shl nuw nsw i32 %228, 2
  %603 = add i32 %578, %602
  %604 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %603, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %605 = extractvalue %dx.types.ResRet.i32 %604, 0
  %606 = and i32 %605, 65535
  %607 = call float @dx.op.legacyF16ToF32(i32 131, i32 %606)  ; LegacyF16ToF32(value)
  %608 = lshr i32 %605, 16
  %609 = call float @dx.op.legacyF16ToF32(i32 131, i32 %608)  ; LegacyF16ToF32(value)
  %610 = shl nuw nsw i32 %235, 2
  %611 = add i32 %578, %610
  %612 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %611, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %613 = extractvalue %dx.types.ResRet.i32 %612, 0
  %614 = and i32 %613, 65535
  %615 = call float @dx.op.legacyF16ToF32(i32 131, i32 %614)  ; LegacyF16ToF32(value)
  %616 = lshr i32 %613, 16
  %617 = call float @dx.op.legacyF16ToF32(i32 131, i32 %616)  ; LegacyF16ToF32(value)
  %618 = fsub fast float %607, %599
  %619 = fsub fast float %615, %599
  %620 = fsub fast float %609, %601
  %621 = fsub fast float %617, %601
  %622 = fmul fast float %621, %618
  %623 = fmul fast float %619, %620
  %624 = fsub fast float %622, %623
  %625 = fdiv fast float 1.000000e+00, %624
  %626 = fmul fast float %621, %625
  %627 = fmul fast float %620, %625
  %628 = fsub fast float -0.000000e+00, %627
  %629 = call float @dx.op.unary.f32(i32 6, float %628)  ; FAbs(value)
  %630 = call float @dx.op.unary.f32(i32 6, float %626)  ; FAbs(value)
  %631 = call float @dx.op.binary.f32(i32 35, float %630, float %629)  ; FMax(a,b)
  %632 = fcmp fast ogt float %631, 0x3F50624DE0000000
  br i1 %632, label %633, label %646

; <label>:633                                     ; preds = %593
  %634 = fpext half %481 to float
  %635 = fpext half %482 to float
  %636 = fpext half %483 to float
  %637 = fmul fast float %634, %628
  %638 = fmul fast float %635, %628
  %639 = fmul fast float %636, %628
  %640 = fmul fast float %626, %580
  %641 = fmul fast float %626, %581
  %642 = fmul fast float %626, %582
  %643 = fadd fast float %640, %637
  %644 = fadd fast float %641, %638
  %645 = fadd fast float %642, %639
  br label %646

; <label>:646                                     ; preds = %633, %593
  %647 = phi float [ %643, %633 ], [ %580, %593 ]
  %648 = phi float [ %644, %633 ], [ %581, %593 ]
  %649 = phi float [ %645, %633 ], [ %582, %593 ]
  %650 = fmul fast float %599, %461
  %651 = fmul fast float %601, %461
  %652 = fmul fast float %607, %466
  %653 = fmul fast float %609, %466
  %654 = fadd fast float %652, %650
  %655 = fadd fast float %653, %651
  %656 = fmul fast float %615, %471
  %657 = fmul fast float %617, %471
  %658 = fadd fast float %654, %656
  %659 = fadd fast float %655, %657
  %660 = add i32 %578, %523
  br label %661

; <label>:661                                     ; preds = %646, %585
  %662 = phi i32 [ %592, %585 ], [ %660, %646 ]
  %663 = phi float [ %580, %585 ], [ %647, %646 ]
  %664 = phi float [ %581, %585 ], [ %648, %646 ]
  %665 = phi float [ %582, %585 ], [ %649, %646 ]
  %666 = phi float [ %589, %585 ], [ %658, %646 ]
  %667 = phi float [ %591, %585 ], [ %659, %646 ]
  %668 = and i32 %207, 512
  %669 = icmp eq i32 %668, 0
  br i1 %669, label %715, label %670

; <label>:670                                     ; preds = %661
  %671 = and i32 %207, 4
  %672 = icmp eq i32 %671, 0
  br i1 %672, label %680, label %673

; <label>:673                                     ; preds = %670
  %674 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %662, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %675 = extractvalue %dx.types.ResRet.i32 %674, 0
  %676 = and i32 %675, 65535
  %677 = call float @dx.op.legacyF16ToF32(i32 131, i32 %676)  ; LegacyF16ToF32(value)
  %678 = lshr i32 %675, 16
  %679 = call float @dx.op.legacyF16ToF32(i32 131, i32 %678)  ; LegacyF16ToF32(value)
  br label %715

; <label>:680                                     ; preds = %670
  %681 = shl nuw nsw i32 %221, 2
  %682 = add i32 %662, %681
  %683 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %682, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %684 = extractvalue %dx.types.ResRet.i32 %683, 0
  %685 = and i32 %684, 65535
  %686 = call float @dx.op.legacyF16ToF32(i32 131, i32 %685)  ; LegacyF16ToF32(value)
  %687 = lshr i32 %684, 16
  %688 = call float @dx.op.legacyF16ToF32(i32 131, i32 %687)  ; LegacyF16ToF32(value)
  %689 = shl nuw nsw i32 %228, 2
  %690 = add i32 %662, %689
  %691 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %690, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %692 = extractvalue %dx.types.ResRet.i32 %691, 0
  %693 = and i32 %692, 65535
  %694 = call float @dx.op.legacyF16ToF32(i32 131, i32 %693)  ; LegacyF16ToF32(value)
  %695 = lshr i32 %692, 16
  %696 = call float @dx.op.legacyF16ToF32(i32 131, i32 %695)  ; LegacyF16ToF32(value)
  %697 = shl nuw nsw i32 %235, 2
  %698 = add i32 %662, %697
  %699 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %121, i32 %698, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %700 = extractvalue %dx.types.ResRet.i32 %699, 0
  %701 = and i32 %700, 65535
  %702 = call float @dx.op.legacyF16ToF32(i32 131, i32 %701)  ; LegacyF16ToF32(value)
  %703 = lshr i32 %700, 16
  %704 = call float @dx.op.legacyF16ToF32(i32 131, i32 %703)  ; LegacyF16ToF32(value)
  %705 = fmul fast float %686, %461
  %706 = fmul fast float %688, %461
  %707 = fmul fast float %694, %466
  %708 = fmul fast float %696, %466
  %709 = fadd fast float %707, %705
  %710 = fadd fast float %708, %706
  %711 = fmul fast float %702, %471
  %712 = fmul fast float %704, %471
  %713 = fadd fast float %709, %711
  %714 = fadd fast float %710, %712
  br label %715

; <label>:715                                     ; preds = %680, %673, %661
  %716 = phi float [ %677, %673 ], [ %713, %680 ], [ %666, %661 ]
  %717 = phi float [ %679, %673 ], [ %714, %680 ], [ %667, %661 ]
  %718 = call float @dx.op.dot3.f32(i32 55, float %514, float %517, float %520, float %514, float %517, float %520)  ; Dot3(ax,ay,az,bx,by,bz)
  %719 = call float @dx.op.unary.f32(i32 25, float %718)  ; Rsqrt(value)
  %720 = fmul fast float %719, %514
  %721 = fmul fast float %719, %517
  %722 = fmul fast float %719, %520
  %723 = call float @dx.op.dot3.f32(i32 55, float %663, float %664, float %665, float %663, float %664, float %665)  ; Dot3(ax,ay,az,bx,by,bz)
  %724 = call float @dx.op.unary.f32(i32 25, float %723)  ; Rsqrt(value)
  %725 = fmul fast float %724, %663
  %726 = fmul fast float %724, %664
  %727 = fmul fast float %724, %665
  %728 = fmul fast float %727, %721
  %729 = fmul fast float %726, %722
  %730 = fsub fast float %728, %729
  %731 = fmul fast float %725, %722
  %732 = fmul fast float %727, %720
  %733 = fsub fast float %731, %732
  %734 = fmul fast float %726, %720
  %735 = fmul fast float %725, %721
  %736 = fsub fast float %734, %735
  %737 = fcmp fast olt float %579, 0.000000e+00
  %738 = fsub fast float -0.000000e+00, %730
  %739 = fsub fast float -0.000000e+00, %733
  %740 = fsub fast float -0.000000e+00, %736
  %741 = select i1 %737, float %738, float %730
  %742 = select i1 %737, float %739, float %733
  %743 = select i1 %737, float %740, float %736
  %744 = fmul fast float %480, %473
  %745 = fmul fast float %479, %474
  %746 = fsub fast float %744, %745
  %747 = fmul fast float %478, %474
  %748 = fmul fast float %480, %472
  %749 = fsub fast float %747, %748
  %750 = fmul fast float %479, %472
  %751 = fmul fast float %478, %473
  %752 = fsub fast float %750, %751
  %753 = call float @dx.op.dot3.f32(i32 55, float %746, float %749, float %752, float %746, float %749, float %752)  ; Dot3(ax,ay,az,bx,by,bz)
  %754 = call float @dx.op.unary.f32(i32 25, float %753)  ; Rsqrt(value)
  %755 = fmul fast float %754, %746
  %756 = fmul fast float %754, %749
  %757 = fmul fast float %754, %752
  %758 = call float @dx.op.dot3.f32(i32 55, float %755, float %756, float %757, float %200, float %201, float %202)  ; Dot3(ax,ay,az,bx,by,bz)
  %759 = fcmp fast ogt float %758, 0.000000e+00
  %760 = select i1 %759, float -1.000000e+00, float 1.000000e+00
  %761 = fmul fast float %760, %720
  %762 = fmul fast float %760, %721
  %763 = fmul fast float %760, %722
  %764 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %765 = extractvalue %dx.types.CBufRet.f32 %764, 3
  %766 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %767 = extractvalue %dx.types.CBufRet.f32 %766, 3
  %768 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %769 = extractvalue %dx.types.CBufRet.f32 %768, 3
  %770 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %771 = extractvalue %dx.types.CBufRet.f32 %770, 3
  %772 = fmul fast float %765, %484
  %773 = call float @dx.op.tertiary.f32(i32 46, float %485, float %767, float %772)  ; FMad(a,b,c)
  %774 = call float @dx.op.tertiary.f32(i32 46, float %486, float %769, float %773)  ; FMad(a,b,c)
  %775 = fadd fast float %774, %771
  %776 = fptoui float %58 to i32
  %777 = fptoui float %59 to i32
  %778 = and i32 %776, 15
  %779 = shl i32 %777, 4
  %780 = or i32 %779, %778
  %781 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %782 = extractvalue %dx.types.CBufRet.i32 %781, 1
  %783 = add i32 %782, %780
  %784 = shl i32 %783, 24
  %785 = lshr i32 %138, 4
  %786 = add nuw nsw i32 %785, 89
  %787 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %788 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %787, i32 %786, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %789 = extractvalue %dx.types.ResRet.i32 %788, 0
  %790 = icmp eq i32 %789, 1073415
  br i1 %790, label %793, label %791

; <label>:791                                     ; preds = %715
  %792 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 -1, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  br label %796

; <label>:793                                     ; preds = %715
  %794 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %138, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %795 = icmp eq i32 %138, -1
  br i1 %795, label %796, label %800

; <label>:796                                     ; preds = %793, %791
  %797 = phi i32 [ %792, %791 ], [ %794, %793 ]
  %798 = icmp eq i32 %797, -1
  br i1 %798, label %799, label %800

; <label>:799                                     ; preds = %796
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %8622

; <label>:800                                     ; preds = %796, %793
  %801 = phi i32 [ %797, %796 ], [ %138, %793 ]
  %802 = lshr i32 %801, 4
  %803 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %804 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %802, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %805 = extractvalue %dx.types.ResRet.i32 %804, 0
  %806 = extractvalue %dx.types.ResRet.i32 %804, 1
  %807 = extractvalue %dx.types.ResRet.i32 %804, 2
  %808 = add nuw nsw i32 %802, 1
  %809 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %808, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %810 = extractvalue %dx.types.ResRet.i32 %809, 0
  %811 = extractvalue %dx.types.ResRet.i32 %809, 1
  %812 = extractvalue %dx.types.ResRet.i32 %809, 2
  %813 = add nuw nsw i32 %802, 2
  %814 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %813, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %815 = extractvalue %dx.types.ResRet.i32 %814, 0
  %816 = extractvalue %dx.types.ResRet.i32 %814, 1
  %817 = extractvalue %dx.types.ResRet.i32 %814, 2
  %818 = add nuw nsw i32 %802, 3
  %819 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %818, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %820 = extractvalue %dx.types.ResRet.i32 %819, 0
  %821 = extractvalue %dx.types.ResRet.i32 %819, 1
  %822 = extractvalue %dx.types.ResRet.i32 %819, 2
  %823 = extractvalue %dx.types.ResRet.i32 %819, 3
  %824 = add nuw nsw i32 %802, 4
  %825 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %824, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %826 = extractvalue %dx.types.ResRet.i32 %825, 0
  %827 = extractvalue %dx.types.ResRet.i32 %825, 1
  %828 = extractvalue %dx.types.ResRet.i32 %825, 2
  %829 = extractvalue %dx.types.ResRet.i32 %825, 3
  %830 = add nuw nsw i32 %802, 5
  %831 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %830, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %832 = extractvalue %dx.types.ResRet.i32 %831, 0
  %833 = extractvalue %dx.types.ResRet.i32 %831, 1
  %834 = extractvalue %dx.types.ResRet.i32 %831, 2
  %835 = add nuw nsw i32 %802, 7
  %836 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %835, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %837 = extractvalue %dx.types.ResRet.i32 %836, 0
  %838 = extractvalue %dx.types.ResRet.i32 %836, 1
  %839 = extractvalue %dx.types.ResRet.i32 %836, 2
  %840 = add nuw nsw i32 %802, 9
  %841 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %840, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %842 = extractvalue %dx.types.ResRet.i32 %841, 0
  %843 = extractvalue %dx.types.ResRet.i32 %841, 1
  %844 = extractvalue %dx.types.ResRet.i32 %841, 2
  %845 = extractvalue %dx.types.ResRet.i32 %841, 3
  %846 = add nuw nsw i32 %802, 10
  %847 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %846, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %848 = extractvalue %dx.types.ResRet.i32 %847, 0
  %849 = extractvalue %dx.types.ResRet.i32 %847, 1
  %850 = extractvalue %dx.types.ResRet.i32 %847, 2
  %851 = extractvalue %dx.types.ResRet.i32 %847, 3
  %852 = add nuw nsw i32 %802, 11
  %853 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %852, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %854 = extractvalue %dx.types.ResRet.i32 %853, 0
  %855 = extractvalue %dx.types.ResRet.i32 %853, 1
  %856 = extractvalue %dx.types.ResRet.i32 %853, 2
  %857 = extractvalue %dx.types.ResRet.i32 %853, 3
  %858 = add nuw nsw i32 %802, 12
  %859 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %858, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %860 = extractvalue %dx.types.ResRet.i32 %859, 0
  %861 = extractvalue %dx.types.ResRet.i32 %859, 1
  %862 = extractvalue %dx.types.ResRet.i32 %859, 2
  %863 = extractvalue %dx.types.ResRet.i32 %859, 3
  %864 = add nuw nsw i32 %802, 13
  %865 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %864, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %866 = extractvalue %dx.types.ResRet.i32 %865, 0
  %867 = extractvalue %dx.types.ResRet.i32 %865, 1
  %868 = extractvalue %dx.types.ResRet.i32 %865, 2
  %869 = extractvalue %dx.types.ResRet.i32 %865, 3
  %870 = add nuw nsw i32 %802, 14
  %871 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %870, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %872 = extractvalue %dx.types.ResRet.i32 %871, 0
  %873 = extractvalue %dx.types.ResRet.i32 %871, 1
  %874 = extractvalue %dx.types.ResRet.i32 %871, 2
  %875 = extractvalue %dx.types.ResRet.i32 %871, 3
  %876 = add nuw nsw i32 %802, 15
  %877 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %876, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %878 = extractvalue %dx.types.ResRet.i32 %877, 0
  %879 = extractvalue %dx.types.ResRet.i32 %877, 1
  %880 = extractvalue %dx.types.ResRet.i32 %877, 2
  %881 = extractvalue %dx.types.ResRet.i32 %877, 3
  %882 = add nuw nsw i32 %802, 16
  %883 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %882, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %884 = extractvalue %dx.types.ResRet.i32 %883, 0
  %885 = extractvalue %dx.types.ResRet.i32 %883, 1
  %886 = extractvalue %dx.types.ResRet.i32 %883, 2
  %887 = extractvalue %dx.types.ResRet.i32 %883, 3
  %888 = add nuw nsw i32 %802, 17
  %889 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %888, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %890 = extractvalue %dx.types.ResRet.i32 %889, 0
  %891 = extractvalue %dx.types.ResRet.i32 %889, 1
  %892 = extractvalue %dx.types.ResRet.i32 %889, 2
  %893 = extractvalue %dx.types.ResRet.i32 %889, 3
  %894 = add nuw nsw i32 %802, 18
  %895 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %894, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %896 = extractvalue %dx.types.ResRet.i32 %895, 0
  %897 = extractvalue %dx.types.ResRet.i32 %895, 1
  %898 = extractvalue %dx.types.ResRet.i32 %895, 2
  %899 = add nuw nsw i32 %802, 19
  %900 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %899, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %901 = extractvalue %dx.types.ResRet.i32 %900, 0
  %902 = extractvalue %dx.types.ResRet.i32 %900, 1
  %903 = extractvalue %dx.types.ResRet.i32 %900, 2
  %904 = add nuw nsw i32 %802, 20
  %905 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %904, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %906 = extractvalue %dx.types.ResRet.i32 %905, 0
  %907 = extractvalue %dx.types.ResRet.i32 %905, 1
  %908 = extractvalue %dx.types.ResRet.i32 %905, 2
  %909 = extractvalue %dx.types.ResRet.i32 %905, 3
  %910 = add nuw nsw i32 %802, 21
  %911 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %910, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %912 = extractvalue %dx.types.ResRet.i32 %911, 0
  %913 = extractvalue %dx.types.ResRet.i32 %911, 1
  %914 = extractvalue %dx.types.ResRet.i32 %911, 2
  %915 = extractvalue %dx.types.ResRet.i32 %911, 3
  %916 = add nuw nsw i32 %802, 22
  %917 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %916, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %918 = extractvalue %dx.types.ResRet.i32 %917, 0
  %919 = extractvalue %dx.types.ResRet.i32 %917, 3
  %920 = add nuw nsw i32 %802, 23
  %921 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %920, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %922 = extractvalue %dx.types.ResRet.i32 %921, 2
  %923 = add nuw nsw i32 %802, 24
  %924 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %923, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %925 = extractvalue %dx.types.ResRet.i32 %924, 1
  %926 = add nuw nsw i32 %802, 25
  %927 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %926, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %928 = extractvalue %dx.types.ResRet.i32 %927, 0
  %929 = extractvalue %dx.types.ResRet.i32 %927, 1
  %930 = extractvalue %dx.types.ResRet.i32 %927, 2
  %931 = extractvalue %dx.types.ResRet.i32 %927, 3
  %932 = add nuw nsw i32 %802, 26
  %933 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %932, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %934 = extractvalue %dx.types.ResRet.i32 %933, 0
  %935 = extractvalue %dx.types.ResRet.i32 %933, 1
  %936 = extractvalue %dx.types.ResRet.i32 %933, 2
  %937 = extractvalue %dx.types.ResRet.i32 %933, 3
  %938 = add nuw nsw i32 %802, 27
  %939 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %938, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %940 = extractvalue %dx.types.ResRet.i32 %939, 0
  %941 = extractvalue %dx.types.ResRet.i32 %939, 1
  %942 = extractvalue %dx.types.ResRet.i32 %939, 2
  %943 = extractvalue %dx.types.ResRet.i32 %939, 3
  %944 = add nuw nsw i32 %802, 28
  %945 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %944, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %946 = extractvalue %dx.types.ResRet.i32 %945, 0
  %947 = extractvalue %dx.types.ResRet.i32 %945, 1
  %948 = extractvalue %dx.types.ResRet.i32 %945, 2
  %949 = extractvalue %dx.types.ResRet.i32 %945, 3
  %950 = add nuw nsw i32 %802, 29
  %951 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %950, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %952 = extractvalue %dx.types.ResRet.i32 %951, 0
  %953 = extractvalue %dx.types.ResRet.i32 %951, 1
  %954 = extractvalue %dx.types.ResRet.i32 %951, 2
  %955 = extractvalue %dx.types.ResRet.i32 %951, 3
  %956 = add nuw nsw i32 %802, 30
  %957 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %956, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %958 = extractvalue %dx.types.ResRet.i32 %957, 0
  %959 = extractvalue %dx.types.ResRet.i32 %957, 1
  %960 = extractvalue %dx.types.ResRet.i32 %957, 2
  %961 = extractvalue %dx.types.ResRet.i32 %957, 3
  %962 = add nuw nsw i32 %802, 31
  %963 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %962, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %964 = extractvalue %dx.types.ResRet.i32 %963, 0
  %965 = extractvalue %dx.types.ResRet.i32 %963, 1
  %966 = extractvalue %dx.types.ResRet.i32 %963, 2
  %967 = extractvalue %dx.types.ResRet.i32 %963, 3
  %968 = add nuw nsw i32 %802, 32
  %969 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %968, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %970 = extractvalue %dx.types.ResRet.i32 %969, 0
  %971 = extractvalue %dx.types.ResRet.i32 %969, 1
  %972 = extractvalue %dx.types.ResRet.i32 %969, 2
  %973 = extractvalue %dx.types.ResRet.i32 %969, 3
  %974 = add nuw nsw i32 %802, 33
  %975 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %974, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %976 = extractvalue %dx.types.ResRet.i32 %975, 0
  %977 = extractvalue %dx.types.ResRet.i32 %975, 1
  %978 = extractvalue %dx.types.ResRet.i32 %975, 2
  %979 = extractvalue %dx.types.ResRet.i32 %975, 3
  %980 = add nuw nsw i32 %802, 34
  %981 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %980, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %982 = extractvalue %dx.types.ResRet.i32 %981, 2
  %983 = extractvalue %dx.types.ResRet.i32 %981, 3
  %984 = add nuw nsw i32 %802, 35
  %985 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %984, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %986 = extractvalue %dx.types.ResRet.i32 %985, 0
  %987 = extractvalue %dx.types.ResRet.i32 %985, 2
  %988 = extractvalue %dx.types.ResRet.i32 %985, 3
  %989 = add nuw nsw i32 %802, 36
  %990 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %989, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %991 = extractvalue %dx.types.ResRet.i32 %990, 0
  %992 = extractvalue %dx.types.ResRet.i32 %990, 1
  %993 = extractvalue %dx.types.ResRet.i32 %990, 2
  %994 = extractvalue %dx.types.ResRet.i32 %990, 3
  %995 = add nuw nsw i32 %802, 37
  %996 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %995, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %997 = extractvalue %dx.types.ResRet.i32 %996, 0
  %998 = extractvalue %dx.types.ResRet.i32 %996, 1
  %999 = extractvalue %dx.types.ResRet.i32 %996, 2
  %1000 = extractvalue %dx.types.ResRet.i32 %996, 3
  %1001 = add nuw nsw i32 %802, 38
  %1002 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1001, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1003 = extractvalue %dx.types.ResRet.i32 %1002, 0
  %1004 = extractvalue %dx.types.ResRet.i32 %1002, 1
  %1005 = extractvalue %dx.types.ResRet.i32 %1002, 3
  %1006 = add nuw nsw i32 %802, 39
  %1007 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1006, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1008 = extractvalue %dx.types.ResRet.i32 %1007, 0
  %1009 = extractvalue %dx.types.ResRet.i32 %1007, 1
  %1010 = extractvalue %dx.types.ResRet.i32 %1007, 2
  %1011 = extractvalue %dx.types.ResRet.i32 %1007, 3
  %1012 = add nuw nsw i32 %802, 40
  %1013 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1012, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1014 = extractvalue %dx.types.ResRet.i32 %1013, 0
  %1015 = extractvalue %dx.types.ResRet.i32 %1013, 1
  %1016 = extractvalue %dx.types.ResRet.i32 %1013, 2
  %1017 = extractvalue %dx.types.ResRet.i32 %1013, 3
  %1018 = add nuw nsw i32 %802, 41
  %1019 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1018, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1020 = extractvalue %dx.types.ResRet.i32 %1019, 0
  %1021 = extractvalue %dx.types.ResRet.i32 %1019, 1
  %1022 = extractvalue %dx.types.ResRet.i32 %1019, 2
  %1023 = extractvalue %dx.types.ResRet.i32 %1019, 3
  %1024 = add nuw nsw i32 %802, 42
  %1025 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1024, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1026 = extractvalue %dx.types.ResRet.i32 %1025, 0
  %1027 = extractvalue %dx.types.ResRet.i32 %1025, 1
  %1028 = extractvalue %dx.types.ResRet.i32 %1025, 2
  %1029 = extractvalue %dx.types.ResRet.i32 %1025, 3
  %1030 = add nuw nsw i32 %802, 43
  %1031 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1030, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1032 = extractvalue %dx.types.ResRet.i32 %1031, 0
  %1033 = extractvalue %dx.types.ResRet.i32 %1031, 1
  %1034 = extractvalue %dx.types.ResRet.i32 %1031, 2
  %1035 = extractvalue %dx.types.ResRet.i32 %1031, 3
  %1036 = add nuw nsw i32 %802, 44
  %1037 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1036, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1038 = extractvalue %dx.types.ResRet.i32 %1037, 0
  %1039 = extractvalue %dx.types.ResRet.i32 %1037, 1
  %1040 = extractvalue %dx.types.ResRet.i32 %1037, 2
  %1041 = extractvalue %dx.types.ResRet.i32 %1037, 3
  %1042 = add nuw nsw i32 %802, 45
  %1043 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1042, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1044 = extractvalue %dx.types.ResRet.i32 %1043, 0
  %1045 = extractvalue %dx.types.ResRet.i32 %1043, 1
  %1046 = extractvalue %dx.types.ResRet.i32 %1043, 2
  %1047 = extractvalue %dx.types.ResRet.i32 %1043, 3
  %1048 = add nuw nsw i32 %802, 46
  %1049 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1048, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1050 = extractvalue %dx.types.ResRet.i32 %1049, 0
  %1051 = extractvalue %dx.types.ResRet.i32 %1049, 1
  %1052 = extractvalue %dx.types.ResRet.i32 %1049, 2
  %1053 = extractvalue %dx.types.ResRet.i32 %1049, 3
  %1054 = add nuw nsw i32 %802, 47
  %1055 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1054, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1056 = extractvalue %dx.types.ResRet.i32 %1055, 0
  %1057 = extractvalue %dx.types.ResRet.i32 %1055, 1
  %1058 = extractvalue %dx.types.ResRet.i32 %1055, 2
  %1059 = extractvalue %dx.types.ResRet.i32 %1055, 3
  %1060 = add nuw nsw i32 %802, 48
  %1061 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1060, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1062 = extractvalue %dx.types.ResRet.i32 %1061, 0
  %1063 = extractvalue %dx.types.ResRet.i32 %1061, 1
  %1064 = extractvalue %dx.types.ResRet.i32 %1061, 2
  %1065 = extractvalue %dx.types.ResRet.i32 %1061, 3
  %1066 = add nuw nsw i32 %802, 49
  %1067 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1066, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1068 = extractvalue %dx.types.ResRet.i32 %1067, 0
  %1069 = extractvalue %dx.types.ResRet.i32 %1067, 1
  %1070 = extractvalue %dx.types.ResRet.i32 %1067, 2
  %1071 = extractvalue %dx.types.ResRet.i32 %1067, 3
  %1072 = add nuw nsw i32 %802, 50
  %1073 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1072, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1074 = extractvalue %dx.types.ResRet.i32 %1073, 0
  %1075 = extractvalue %dx.types.ResRet.i32 %1073, 1
  %1076 = extractvalue %dx.types.ResRet.i32 %1073, 2
  %1077 = extractvalue %dx.types.ResRet.i32 %1073, 3
  %1078 = add nuw nsw i32 %802, 51
  %1079 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1078, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1080 = extractvalue %dx.types.ResRet.i32 %1079, 0
  %1081 = extractvalue %dx.types.ResRet.i32 %1079, 1
  %1082 = extractvalue %dx.types.ResRet.i32 %1079, 2
  %1083 = extractvalue %dx.types.ResRet.i32 %1079, 3
  %1084 = add nuw nsw i32 %802, 52
  %1085 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1084, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1086 = extractvalue %dx.types.ResRet.i32 %1085, 0
  %1087 = extractvalue %dx.types.ResRet.i32 %1085, 1
  %1088 = extractvalue %dx.types.ResRet.i32 %1085, 2
  %1089 = extractvalue %dx.types.ResRet.i32 %1085, 3
  %1090 = add nuw nsw i32 %802, 53
  %1091 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1090, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1092 = extractvalue %dx.types.ResRet.i32 %1091, 0
  %1093 = extractvalue %dx.types.ResRet.i32 %1091, 1
  %1094 = extractvalue %dx.types.ResRet.i32 %1091, 2
  %1095 = extractvalue %dx.types.ResRet.i32 %1091, 3
  %1096 = add nuw nsw i32 %802, 54
  %1097 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1096, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1098 = extractvalue %dx.types.ResRet.i32 %1097, 0
  %1099 = extractvalue %dx.types.ResRet.i32 %1097, 1
  %1100 = extractvalue %dx.types.ResRet.i32 %1097, 2
  %1101 = extractvalue %dx.types.ResRet.i32 %1097, 3
  %1102 = add nuw nsw i32 %802, 55
  %1103 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1102, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1104 = extractvalue %dx.types.ResRet.i32 %1103, 0
  %1105 = extractvalue %dx.types.ResRet.i32 %1103, 1
  %1106 = extractvalue %dx.types.ResRet.i32 %1103, 2
  %1107 = extractvalue %dx.types.ResRet.i32 %1103, 3
  %1108 = add nuw nsw i32 %802, 56
  %1109 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1108, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1110 = extractvalue %dx.types.ResRet.i32 %1109, 0
  %1111 = extractvalue %dx.types.ResRet.i32 %1109, 1
  %1112 = extractvalue %dx.types.ResRet.i32 %1109, 2
  %1113 = extractvalue %dx.types.ResRet.i32 %1109, 3
  %1114 = add nuw nsw i32 %802, 57
  %1115 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1114, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1116 = extractvalue %dx.types.ResRet.i32 %1115, 0
  %1117 = extractvalue %dx.types.ResRet.i32 %1115, 1
  %1118 = extractvalue %dx.types.ResRet.i32 %1115, 2
  %1119 = extractvalue %dx.types.ResRet.i32 %1115, 3
  %1120 = add nuw nsw i32 %802, 58
  %1121 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %803, i32 %1120, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1122 = extractvalue %dx.types.ResRet.i32 %1121, 0
  %1123 = bitcast i32 %805 to float
  %1124 = bitcast i32 %806 to float
  %1125 = bitcast i32 %807 to float
  %1126 = bitcast i32 %810 to float
  %1127 = bitcast i32 %811 to float
  %1128 = bitcast i32 %812 to float
  %1129 = bitcast i32 %815 to float
  %1130 = bitcast i32 %816 to float
  %1131 = bitcast i32 %817 to float
  %1132 = bitcast i32 %820 to float
  %1133 = bitcast i32 %821 to float
  %1134 = bitcast i32 %822 to float
  %1135 = bitcast i32 %823 to float
  %1136 = bitcast i32 %826 to float
  %1137 = bitcast i32 %827 to float
  %1138 = bitcast i32 %828 to float
  %1139 = bitcast i32 %829 to float
  %1140 = bitcast i32 %832 to float
  %1141 = bitcast i32 %833 to float
  %1142 = bitcast i32 %834 to float
  %1143 = bitcast i32 %837 to float
  %1144 = bitcast i32 %838 to float
  %1145 = bitcast i32 %839 to float
  %1146 = bitcast i32 %842 to float
  %1147 = bitcast i32 %843 to float
  %1148 = bitcast i32 %844 to float
  %1149 = bitcast i32 %845 to float
  %1150 = bitcast i32 %848 to float
  %1151 = bitcast i32 %849 to float
  %1152 = bitcast i32 %850 to float
  %1153 = bitcast i32 %851 to float
  %1154 = bitcast i32 %854 to float
  %1155 = bitcast i32 %855 to float
  %1156 = bitcast i32 %856 to float
  %1157 = bitcast i32 %857 to float
  %1158 = bitcast i32 %860 to float
  %1159 = bitcast i32 %861 to float
  %1160 = bitcast i32 %862 to float
  %1161 = bitcast i32 %863 to float
  %1162 = bitcast i32 %866 to float
  %1163 = bitcast i32 %867 to float
  %1164 = bitcast i32 %868 to float
  %1165 = bitcast i32 %869 to float
  %1166 = bitcast i32 %872 to float
  %1167 = bitcast i32 %873 to float
  %1168 = bitcast i32 %874 to float
  %1169 = bitcast i32 %875 to float
  %1170 = bitcast i32 %878 to float
  %1171 = bitcast i32 %879 to float
  %1172 = bitcast i32 %880 to float
  %1173 = bitcast i32 %881 to float
  %1174 = bitcast i32 %884 to float
  %1175 = bitcast i32 %885 to float
  %1176 = bitcast i32 %886 to float
  %1177 = bitcast i32 %887 to float
  %1178 = bitcast i32 %890 to float
  %1179 = bitcast i32 %891 to float
  %1180 = bitcast i32 %892 to float
  %1181 = bitcast i32 %893 to float
  %1182 = bitcast i32 %896 to float
  %1183 = bitcast i32 %897 to float
  %1184 = bitcast i32 %898 to float
  %1185 = bitcast i32 %901 to float
  %1186 = bitcast i32 %902 to float
  %1187 = bitcast i32 %903 to float
  %1188 = bitcast i32 %906 to float
  %1189 = bitcast i32 %907 to float
  %1190 = bitcast i32 %908 to float
  %1191 = bitcast i32 %909 to float
  %1192 = bitcast i32 %912 to float
  %1193 = bitcast i32 %913 to float
  %1194 = bitcast i32 %914 to float
  %1195 = bitcast i32 %915 to float
  %1196 = bitcast i32 %918 to float
  %1197 = bitcast i32 %919 to float
  %1198 = bitcast i32 %922 to float
  %1199 = bitcast i32 %925 to float
  %1200 = bitcast i32 %928 to float
  %1201 = bitcast i32 %929 to float
  %1202 = bitcast i32 %930 to float
  %1203 = bitcast i32 %931 to float
  %1204 = bitcast i32 %934 to float
  %1205 = bitcast i32 %935 to float
  %1206 = bitcast i32 %936 to float
  %1207 = bitcast i32 %937 to float
  %1208 = bitcast i32 %940 to float
  %1209 = bitcast i32 %941 to float
  %1210 = bitcast i32 %942 to float
  %1211 = bitcast i32 %943 to float
  %1212 = bitcast i32 %946 to float
  %1213 = bitcast i32 %947 to float
  %1214 = bitcast i32 %948 to float
  %1215 = bitcast i32 %949 to float
  %1216 = bitcast i32 %952 to float
  %1217 = bitcast i32 %953 to float
  %1218 = bitcast i32 %954 to float
  %1219 = bitcast i32 %955 to float
  %1220 = bitcast i32 %958 to float
  %1221 = bitcast i32 %959 to float
  %1222 = bitcast i32 %960 to float
  %1223 = bitcast i32 %961 to float
  %1224 = bitcast i32 %964 to float
  %1225 = bitcast i32 %965 to float
  %1226 = bitcast i32 %966 to float
  %1227 = bitcast i32 %967 to float
  %1228 = bitcast i32 %970 to float
  %1229 = bitcast i32 %971 to float
  %1230 = bitcast i32 %972 to float
  %1231 = bitcast i32 %973 to float
  %1232 = bitcast i32 %976 to float
  %1233 = bitcast i32 %977 to float
  %1234 = bitcast i32 %978 to float
  %1235 = bitcast i32 %979 to float
  %1236 = bitcast i32 %982 to float
  %1237 = bitcast i32 %983 to float
  %1238 = bitcast i32 %986 to float
  %1239 = bitcast i32 %987 to float
  %1240 = bitcast i32 %988 to float
  %1241 = bitcast i32 %991 to float
  %1242 = bitcast i32 %992 to float
  %1243 = bitcast i32 %993 to float
  %1244 = bitcast i32 %994 to float
  %1245 = bitcast i32 %997 to float
  %1246 = bitcast i32 %998 to float
  %1247 = bitcast i32 %999 to float
  %1248 = bitcast i32 %1000 to float
  %1249 = bitcast i32 %1003 to float
  %1250 = bitcast i32 %1004 to float
  %1251 = bitcast i32 %1005 to float
  %1252 = bitcast i32 %1008 to float
  %1253 = bitcast i32 %1009 to float
  %1254 = bitcast i32 %1010 to float
  %1255 = bitcast i32 %1011 to float
  %1256 = bitcast i32 %1014 to float
  %1257 = bitcast i32 %1015 to float
  %1258 = bitcast i32 %1016 to float
  %1259 = bitcast i32 %1017 to float
  %1260 = bitcast i32 %1020 to float
  %1261 = bitcast i32 %1021 to float
  %1262 = bitcast i32 %1022 to float
  %1263 = bitcast i32 %1023 to float
  %1264 = bitcast i32 %1026 to float
  %1265 = bitcast i32 %1027 to float
  %1266 = bitcast i32 %1028 to float
  %1267 = bitcast i32 %1029 to float
  %1268 = bitcast i32 %1032 to float
  %1269 = bitcast i32 %1033 to float
  %1270 = bitcast i32 %1034 to float
  %1271 = bitcast i32 %1035 to float
  %1272 = bitcast i32 %1038 to float
  %1273 = bitcast i32 %1039 to float
  %1274 = bitcast i32 %1040 to float
  %1275 = bitcast i32 %1041 to float
  %1276 = bitcast i32 %1044 to float
  %1277 = bitcast i32 %1045 to float
  %1278 = bitcast i32 %1046 to float
  %1279 = bitcast i32 %1047 to float
  %1280 = bitcast i32 %1050 to float
  %1281 = bitcast i32 %1051 to float
  %1282 = bitcast i32 %1052 to float
  %1283 = bitcast i32 %1053 to float
  %1284 = bitcast i32 %1056 to float
  %1285 = bitcast i32 %1057 to float
  %1286 = bitcast i32 %1058 to float
  %1287 = bitcast i32 %1059 to float
  %1288 = bitcast i32 %1062 to float
  %1289 = bitcast i32 %1063 to float
  %1290 = bitcast i32 %1064 to float
  %1291 = bitcast i32 %1065 to float
  %1292 = bitcast i32 %1068 to float
  %1293 = bitcast i32 %1069 to float
  %1294 = bitcast i32 %1070 to float
  %1295 = bitcast i32 %1071 to float
  %1296 = bitcast i32 %1074 to float
  %1297 = bitcast i32 %1075 to float
  %1298 = bitcast i32 %1076 to float
  %1299 = bitcast i32 %1077 to float
  %1300 = bitcast i32 %1080 to float
  %1301 = bitcast i32 %1081 to float
  %1302 = bitcast i32 %1082 to float
  %1303 = bitcast i32 %1083 to float
  %1304 = bitcast i32 %1086 to float
  %1305 = bitcast i32 %1087 to float
  %1306 = bitcast i32 %1088 to float
  %1307 = bitcast i32 %1089 to float
  %1308 = bitcast i32 %1092 to float
  %1309 = bitcast i32 %1093 to float
  %1310 = bitcast i32 %1094 to float
  %1311 = bitcast i32 %1095 to float
  %1312 = bitcast i32 %1098 to float
  %1313 = bitcast i32 %1099 to float
  %1314 = bitcast i32 %1100 to float
  %1315 = bitcast i32 %1101 to float
  %1316 = bitcast i32 %1104 to float
  %1317 = bitcast i32 %1105 to float
  %1318 = bitcast i32 %1106 to float
  %1319 = bitcast i32 %1107 to float
  %1320 = bitcast i32 %1110 to float
  %1321 = bitcast i32 %1111 to float
  %1322 = bitcast i32 %1112 to float
  %1323 = bitcast i32 %1113 to float
  %1324 = bitcast i32 %1116 to float
  %1325 = bitcast i32 %1117 to float
  %1326 = bitcast i32 %1118 to float
  %1327 = bitcast i32 %1119 to float
  %1328 = bitcast i32 %1122 to float
  %1329 = add nuw nsw i32 %802, 59
  %1330 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %1331 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1329, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1332 = add i32 %802, 82
  %1333 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1332, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1334 = extractvalue %dx.types.ResRet.i32 %1333, 0
  %1335 = extractvalue %dx.types.ResRet.i32 %1333, 1
  %1336 = extractvalue %dx.types.ResRet.i32 %1333, 2
  %1337 = extractvalue %dx.types.ResRet.i32 %1333, 3
  %1338 = add nuw nsw i32 %802, 60
  %1339 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1338, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1340 = add i32 %802, 83
  %1341 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1340, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1342 = extractvalue %dx.types.ResRet.i32 %1341, 0
  %1343 = extractvalue %dx.types.ResRet.i32 %1341, 1
  %1344 = extractvalue %dx.types.ResRet.i32 %1341, 2
  %1345 = extractvalue %dx.types.ResRet.i32 %1341, 3
  %1346 = add nuw nsw i32 %802, 61
  %1347 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1346, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1348 = add i32 %802, 84
  %1349 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1348, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1350 = extractvalue %dx.types.ResRet.i32 %1349, 0
  %1351 = extractvalue %dx.types.ResRet.i32 %1349, 1
  %1352 = extractvalue %dx.types.ResRet.i32 %1349, 2
  %1353 = extractvalue %dx.types.ResRet.i32 %1349, 3
  %1354 = add nuw nsw i32 %802, 62
  %1355 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1354, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1356 = add i32 %802, 85
  %1357 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1356, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1358 = extractvalue %dx.types.ResRet.i32 %1357, 0
  %1359 = extractvalue %dx.types.ResRet.i32 %1357, 1
  %1360 = extractvalue %dx.types.ResRet.i32 %1357, 2
  %1361 = extractvalue %dx.types.ResRet.i32 %1357, 3
  %1362 = add nuw nsw i32 %802, 63
  %1363 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1362, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1364 = add i32 %802, 86
  %1365 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1364, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1366 = extractvalue %dx.types.ResRet.i32 %1365, 0
  %1367 = extractvalue %dx.types.ResRet.i32 %1365, 1
  %1368 = extractvalue %dx.types.ResRet.i32 %1365, 2
  %1369 = extractvalue %dx.types.ResRet.i32 %1365, 3
  %1370 = add nuw nsw i32 %802, 64
  %1371 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1370, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1372 = add i32 %802, 87
  %1373 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1372, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1374 = add i32 %802, 88
  %1375 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1374, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1376 = extractvalue %dx.types.ResRet.i32 %1373, 0
  %1377 = extractvalue %dx.types.ResRet.i32 %1375, 0
  %1378 = extractvalue %dx.types.ResRet.i32 %1375, 1
  %1379 = extractvalue %dx.types.ResRet.i32 %1375, 2
  %1380 = add nuw nsw i32 %802, 65
  %1381 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1380, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1382 = add i32 %802, 88
  %1383 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1330, i32 %1382, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %1384 = extractvalue %dx.types.ResRet.i32 %1383, 3
  %1385 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1334, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1386 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1385, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1387 = and i32 %783, 255
  %1388 = icmp eq i32 %1387, 0
  %1389 = and i32 %1334, 65535
  %1390 = select i1 %1388, i32 %1389, i32 0
  %1391 = or i32 %784, %1390
  %1392 = or i32 %1391, 16711680
  %1393 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1335, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1394 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1393, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1395 = icmp eq i32 %1387, 1
  br i1 %1395, label %1396, label %1400

; <label>:1396                                    ; preds = %800
  %1397 = and i32 %1335, 65535
  %1398 = and i32 %1392, -65536
  %1399 = or i32 %1398, %1397
  br label %1400

; <label>:1400                                    ; preds = %1396, %800
  %1401 = phi i32 [ %1399, %1396 ], [ %1392, %800 ]
  %1402 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1336, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1403 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1402, %dx.types.ResourceProperties { i32 7, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<4xF32>
  %1404 = and i32 %1401, -16777216
  %1405 = icmp eq i32 %1404, 33554432
  br i1 %1405, label %1406, label %1410

; <label>:1406                                    ; preds = %1400
  %1407 = and i32 %1336, 65535
  %1408 = and i32 %1401, -65536
  %1409 = or i32 %1408, %1407
  br label %1410

; <label>:1410                                    ; preds = %1406, %1400
  %1411 = phi i32 [ %1409, %1406 ], [ %1401, %1400 ]
  %1412 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1337, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1413 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1412, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1414 = and i32 %1411, -16777216
  %1415 = icmp eq i32 %1414, 50331648
  br i1 %1415, label %1416, label %1420

; <label>:1416                                    ; preds = %1410
  %1417 = and i32 %1337, 65535
  %1418 = and i32 %1411, -65536
  %1419 = or i32 %1418, %1417
  br label %1420

; <label>:1420                                    ; preds = %1416, %1410
  %1421 = phi i32 [ %1419, %1416 ], [ %1411, %1410 ]
  %1422 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1342, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1423 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1422, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1424 = and i32 %1421, -16777216
  %1425 = icmp eq i32 %1424, 67108864
  br i1 %1425, label %1426, label %1430

; <label>:1426                                    ; preds = %1420
  %1427 = and i32 %1342, 65535
  %1428 = and i32 %1421, -65536
  %1429 = or i32 %1428, %1427
  br label %1430

; <label>:1430                                    ; preds = %1426, %1420
  %1431 = phi i32 [ %1429, %1426 ], [ %1421, %1420 ]
  %1432 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1343, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1433 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1432, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1434 = and i32 %1431, -16777216
  %1435 = icmp eq i32 %1434, 83886080
  br i1 %1435, label %1436, label %1440

; <label>:1436                                    ; preds = %1430
  %1437 = and i32 %1343, 65535
  %1438 = and i32 %1431, -65536
  %1439 = or i32 %1438, %1437
  br label %1440

; <label>:1440                                    ; preds = %1436, %1430
  %1441 = phi i32 [ %1439, %1436 ], [ %1431, %1430 ]
  %1442 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1344, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1443 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1442, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1444 = and i32 %1441, -16777216
  %1445 = icmp eq i32 %1444, 100663296
  br i1 %1445, label %1446, label %1450

; <label>:1446                                    ; preds = %1440
  %1447 = and i32 %1344, 65535
  %1448 = and i32 %1441, -65536
  %1449 = or i32 %1448, %1447
  br label %1450

; <label>:1450                                    ; preds = %1446, %1440
  %1451 = phi i32 [ %1449, %1446 ], [ %1441, %1440 ]
  %1452 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1345, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1453 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1452, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1454 = and i32 %1451, -16777216
  %1455 = icmp eq i32 %1454, 117440512
  br i1 %1455, label %1456, label %1460

; <label>:1456                                    ; preds = %1450
  %1457 = and i32 %1345, 65535
  %1458 = and i32 %1451, -65536
  %1459 = or i32 %1458, %1457
  br label %1460

; <label>:1460                                    ; preds = %1456, %1450
  %1461 = phi i32 [ %1459, %1456 ], [ %1451, %1450 ]
  %1462 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1350, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1463 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1462, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1464 = and i32 %1461, -16777216
  %1465 = icmp eq i32 %1464, 134217728
  br i1 %1465, label %1466, label %1470

; <label>:1466                                    ; preds = %1460
  %1467 = and i32 %1350, 65535
  %1468 = and i32 %1461, -65536
  %1469 = or i32 %1468, %1467
  br label %1470

; <label>:1470                                    ; preds = %1466, %1460
  %1471 = phi i32 [ %1469, %1466 ], [ %1461, %1460 ]
  %1472 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1351, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1473 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1472, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1474 = and i32 %1471, -16777216
  %1475 = icmp eq i32 %1474, 150994944
  br i1 %1475, label %1476, label %1480

; <label>:1476                                    ; preds = %1470
  %1477 = and i32 %1351, 65535
  %1478 = and i32 %1471, -65536
  %1479 = or i32 %1478, %1477
  br label %1480

; <label>:1480                                    ; preds = %1476, %1470
  %1481 = phi i32 [ %1479, %1476 ], [ %1471, %1470 ]
  %1482 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1352, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1483 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1482, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1484 = and i32 %1481, -16777216
  %1485 = icmp eq i32 %1484, 167772160
  br i1 %1485, label %1486, label %1490

; <label>:1486                                    ; preds = %1480
  %1487 = and i32 %1352, 65535
  %1488 = and i32 %1481, -65536
  %1489 = or i32 %1488, %1487
  br label %1490

; <label>:1490                                    ; preds = %1486, %1480
  %1491 = phi i32 [ %1489, %1486 ], [ %1481, %1480 ]
  %1492 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1353, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1493 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1492, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1494 = and i32 %1491, -16777216
  %1495 = icmp eq i32 %1494, 184549376
  br i1 %1495, label %1496, label %1500

; <label>:1496                                    ; preds = %1490
  %1497 = and i32 %1353, 65535
  %1498 = and i32 %1491, -65536
  %1499 = or i32 %1498, %1497
  br label %1500

; <label>:1500                                    ; preds = %1496, %1490
  %1501 = phi i32 [ %1499, %1496 ], [ %1491, %1490 ]
  %1502 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1358, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1503 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1502, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1504 = and i32 %1501, -16777216
  %1505 = icmp eq i32 %1504, 201326592
  br i1 %1505, label %1506, label %1510

; <label>:1506                                    ; preds = %1500
  %1507 = and i32 %1358, 65535
  %1508 = and i32 %1501, -65536
  %1509 = or i32 %1508, %1507
  br label %1510

; <label>:1510                                    ; preds = %1506, %1500
  %1511 = phi i32 [ %1509, %1506 ], [ %1501, %1500 ]
  %1512 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1359, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1513 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1512, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1514 = and i32 %1511, -16777216
  %1515 = icmp eq i32 %1514, 218103808
  br i1 %1515, label %1516, label %1520

; <label>:1516                                    ; preds = %1510
  %1517 = and i32 %1359, 65535
  %1518 = and i32 %1511, -65536
  %1519 = or i32 %1518, %1517
  br label %1520

; <label>:1520                                    ; preds = %1516, %1510
  %1521 = phi i32 [ %1519, %1516 ], [ %1511, %1510 ]
  %1522 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1360, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1523 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1522, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1524 = and i32 %1521, -16777216
  %1525 = icmp eq i32 %1524, 234881024
  br i1 %1525, label %1526, label %1530

; <label>:1526                                    ; preds = %1520
  %1527 = and i32 %1360, 65535
  %1528 = and i32 %1521, -65536
  %1529 = or i32 %1528, %1527
  br label %1530

; <label>:1530                                    ; preds = %1526, %1520
  %1531 = phi i32 [ %1529, %1526 ], [ %1521, %1520 ]
  %1532 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1361, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1533 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1532, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1534 = and i32 %1531, -16777216
  %1535 = icmp eq i32 %1534, 251658240
  br i1 %1535, label %1536, label %1540

; <label>:1536                                    ; preds = %1530
  %1537 = and i32 %1361, 65535
  %1538 = and i32 %1531, -65536
  %1539 = or i32 %1538, %1537
  br label %1540

; <label>:1540                                    ; preds = %1536, %1530
  %1541 = phi i32 [ %1539, %1536 ], [ %1531, %1530 ]
  %1542 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1366, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1543 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1542, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1544 = and i32 %1541, -16777216
  %1545 = icmp eq i32 %1544, 268435456
  br i1 %1545, label %1546, label %1550

; <label>:1546                                    ; preds = %1540
  %1547 = and i32 %1366, 65535
  %1548 = and i32 %1541, -65536
  %1549 = or i32 %1548, %1547
  br label %1550

; <label>:1550                                    ; preds = %1546, %1540
  %1551 = phi i32 [ %1549, %1546 ], [ %1541, %1540 ]
  %1552 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1367, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1553 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1552, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1554 = and i32 %1551, -16777216
  %1555 = icmp eq i32 %1554, 285212672
  br i1 %1555, label %1556, label %1560

; <label>:1556                                    ; preds = %1550
  %1557 = and i32 %1367, 65535
  %1558 = and i32 %1551, -65536
  %1559 = or i32 %1558, %1557
  br label %1560

; <label>:1560                                    ; preds = %1556, %1550
  %1561 = phi i32 [ %1559, %1556 ], [ %1551, %1550 ]
  %1562 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1368, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1563 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1562, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1564 = and i32 %1561, -16777216
  %1565 = icmp eq i32 %1564, 301989888
  br i1 %1565, label %1566, label %1570

; <label>:1566                                    ; preds = %1560
  %1567 = and i32 %1368, 65535
  %1568 = and i32 %1561, -65536
  %1569 = or i32 %1568, %1567
  br label %1570

; <label>:1570                                    ; preds = %1566, %1560
  %1571 = phi i32 [ %1569, %1566 ], [ %1561, %1560 ]
  %1572 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1369, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1573 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1572, %dx.types.ResourceProperties { i32 1, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture1D<4xF32>
  %1574 = and i32 %1571, -16777216
  %1575 = icmp eq i32 %1574, 318767104
  br i1 %1575, label %1576, label %1580

; <label>:1576                                    ; preds = %1570
  %1577 = and i32 %1369, 65535
  %1578 = and i32 %1571, -65536
  %1579 = or i32 %1578, %1577
  br label %1580

; <label>:1580                                    ; preds = %1576, %1570
  %1581 = phi i32 [ %1579, %1576 ], [ %1571, %1570 ]
  %1582 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1376, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1583 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1582, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %1584 = and i32 %1581, -16777216
  %1585 = icmp eq i32 %1584, 335544320
  br i1 %1585, label %1586, label %1590

; <label>:1586                                    ; preds = %1580
  %1587 = and i32 %1376, 65535
  %1588 = and i32 %1581, -65536
  %1589 = or i32 %1588, %1587
  br label %1590

; <label>:1590                                    ; preds = %1586, %1580
  %1591 = phi i32 [ %1589, %1586 ], [ %1581, %1580 ]
  %1592 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1377, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1593 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1592, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1594 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1378, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1595 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1594, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1596 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1379, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1597 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1596, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1598 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1384, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1599 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1598, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1600 = fcmp fast ogt float %1239, 0.000000e+00
  %1601 = select i1 %1600, float %716, float %666
  %1602 = select i1 %1600, float %717, float %667
  %1603 = fmul fast float %1601, %1146
  %1604 = fmul fast float %1603, %1256
  %1605 = fmul fast float %1602, %1147
  %1606 = fmul fast float %1605, %1256
  %1607 = fadd fast float %1604, %1148
  %1608 = fadd fast float %1606, %1149
  %1609 = call float @dx.op.unary.f32(i32 84, float %1607)  ; DerivCoarseY(value)
  %1610 = call float @dx.op.unary.f32(i32 84, float %1608)  ; DerivCoarseY(value)
  %1611 = call float @dx.op.unary.f32(i32 83, float %1607)  ; DerivCoarseX(value)
  %1612 = call float @dx.op.unary.f32(i32 83, float %1608)  ; DerivCoarseX(value)
  %1613 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1614 = extractvalue %dx.types.CBufRet.f32 %1613, 0
  %1615 = fmul fast float %1614, %1611
  %1616 = fmul fast float %1614, %1612
  %1617 = extractvalue %dx.types.CBufRet.f32 %1613, 1
  %1618 = fmul fast float %1617, %1609
  %1619 = fmul fast float %1617, %1610
  %1620 = icmp ne i32 %1345, -1
  %1621 = and i32 %1591, 65535
  %1622 = icmp eq i32 %1345, %1621
  %1623 = and i1 %1620, %1622
  br i1 %1623, label %1624, label %1642

; <label>:1624                                    ; preds = %1590
  %1625 = call float @dx.op.dot2.f32(i32 54, float %1615, float %1616, float %1615, float %1616)  ; Dot2(ax,ay,bx,by)
  %1626 = call float @dx.op.dot2.f32(i32 54, float %1618, float %1619, float %1618, float %1619)  ; Dot2(ax,ay,bx,by)
  %1627 = call float @dx.op.unary.f32(i32 24, float %1625)  ; Sqrt(value)
  %1628 = call float @dx.op.unary.f32(i32 24, float %1626)  ; Sqrt(value)
  %1629 = call float @dx.op.binary.f32(i32 35, float %1627, float %1628)  ; FMax(a,b)
  %1630 = call float @dx.op.binary.f32(i32 36, float %1627, float %1628)  ; FMin(a,b)
  %1631 = fdiv fast float %1629, %1630
  %1632 = call float @dx.op.unary.f32(i32 28, float %1631)  ; Round_pi(value)
  %1633 = call float @dx.op.binary.f32(i32 36, float %1632, float 4.000000e+00)  ; FMin(a,b)
  %1634 = fmul fast float %1629, 8.192000e+03
  %1635 = fdiv fast float %1634, %1633
  %1636 = call float @dx.op.unary.f32(i32 23, float %1635)  ; Log(value)
  %1637 = fptoui float %1636 to i32
  %1638 = shl i32 %1637, 20
  %1639 = and i32 %1638, 15728640
  %1640 = and i32 %1591, -15728641
  %1641 = or i32 %1639, %1640
  br label %1642

; <label>:1642                                    ; preds = %1624, %1590
  %1643 = phi i32 [ %1641, %1624 ], [ %1591, %1590 ]
  %1644 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %31, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1645 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1453, %dx.types.Handle %1644, float %1607, float %1608, float undef, float undef, i32 0, i32 0, i32 undef, float %1615, float %1616, float undef, float %1618, float %1619, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1646 = extractvalue %dx.types.ResRet.f32 %1645, 0
  %1647 = extractvalue %dx.types.ResRet.f32 %1645, 1
  %1648 = extractvalue %dx.types.ResRet.f32 %1645, 2
  %1649 = extractvalue %dx.types.ResRet.f32 %1645, 3
  %1650 = icmp ne i32 %1342, -1
  %1651 = and i32 %1643, 65535
  %1652 = icmp eq i32 %1342, %1651
  %1653 = and i1 %1650, %1652
  br i1 %1653, label %1654, label %1672

; <label>:1654                                    ; preds = %1642
  %1655 = call float @dx.op.dot2.f32(i32 54, float %1615, float %1616, float %1615, float %1616)  ; Dot2(ax,ay,bx,by)
  %1656 = call float @dx.op.dot2.f32(i32 54, float %1618, float %1619, float %1618, float %1619)  ; Dot2(ax,ay,bx,by)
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
  %1670 = and i32 %1643, -15728641
  %1671 = or i32 %1669, %1670
  br label %1672

; <label>:1672                                    ; preds = %1654, %1642
  %1673 = phi i32 [ %1671, %1654 ], [ %1643, %1642 ]
  %1674 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1423, %dx.types.Handle %1644, float %1607, float %1608, float undef, float undef, i32 0, i32 0, i32 undef, float %1615, float %1616, float undef, float %1618, float %1619, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1675 = extractvalue %dx.types.ResRet.f32 %1674, 0
  %1676 = extractvalue %dx.types.ResRet.f32 %1674, 1
  %1677 = extractvalue %dx.types.ResRet.f32 %1674, 2
  %1678 = extractvalue %dx.types.ResRet.f32 %1674, 3
  %1679 = fmul fast float %1676, 2.000000e+00
  %1680 = fmul fast float %1678, 2.000000e+00
  %1681 = fadd fast float %1679, -1.000000e+00
  %1682 = fadd fast float %1680, -1.000000e+00
  %1683 = fmul fast float %1681, %1681
  %1684 = fcmp fast ogt float %1681, 0.000000e+00
  %1685 = fsub fast float -0.000000e+00, %1683
  %1686 = select i1 %1684, float %1683, float %1685
  %1687 = fmul fast float %1682, %1682
  %1688 = fcmp fast ogt float %1682, 0.000000e+00
  %1689 = fsub fast float -0.000000e+00, %1687
  %1690 = select i1 %1688, float %1687, float %1689
  %1691 = fadd fast float %1686, %1690
  %1692 = fmul fast float %1691, 5.000000e-01
  %1693 = fsub fast float %1686, %1690
  %1694 = fmul fast float %1693, 5.000000e-01
  %1695 = call float @dx.op.unary.f32(i32 6, float %1692)  ; FAbs(value)
  %1696 = fsub fast float 1.000000e+00, %1695
  %1697 = call float @dx.op.unary.f32(i32 6, float %1694)  ; FAbs(value)
  %1698 = fsub fast float %1696, %1697
  %1699 = call float @dx.op.dot3.f32(i32 55, float %1692, float %1694, float %1698, float %1692, float %1694, float %1698)  ; Dot3(ax,ay,az,bx,by,bz)
  %1700 = call float @dx.op.unary.f32(i32 25, float %1699)  ; Rsqrt(value)
  %1701 = fmul fast float %1692, %1700
  %1702 = fmul fast float %1694, %1700
  %1703 = fmul fast float %1700, %1698
  %1704 = fmul fast float %1646, %1132
  %1705 = fmul fast float %1647, %1133
  %1706 = fmul fast float %1648, %1134
  %1707 = call float @dx.op.unary.f32(i32 84, float %716)  ; DerivCoarseY(value)
  %1708 = call float @dx.op.unary.f32(i32 84, float %717)  ; DerivCoarseY(value)
  %1709 = call float @dx.op.unary.f32(i32 83, float %716)  ; DerivCoarseX(value)
  %1710 = call float @dx.op.unary.f32(i32 83, float %717)  ; DerivCoarseX(value)
  %1711 = fmul fast float %1614, %1709
  %1712 = fmul fast float %1614, %1710
  %1713 = fmul fast float %1617, %1707
  %1714 = fmul fast float %1617, %1708
  %1715 = and i32 %1673, 65535
  %1716 = icmp eq i32 %1342, %1715
  %1717 = and i1 %1650, %1716
  br i1 %1717, label %1718, label %1736

; <label>:1718                                    ; preds = %1672
  %1719 = call float @dx.op.dot2.f32(i32 54, float %1711, float %1712, float %1711, float %1712)  ; Dot2(ax,ay,bx,by)
  %1720 = call float @dx.op.dot2.f32(i32 54, float %1713, float %1714, float %1713, float %1714)  ; Dot2(ax,ay,bx,by)
  %1721 = call float @dx.op.unary.f32(i32 24, float %1719)  ; Sqrt(value)
  %1722 = call float @dx.op.unary.f32(i32 24, float %1720)  ; Sqrt(value)
  %1723 = call float @dx.op.binary.f32(i32 35, float %1721, float %1722)  ; FMax(a,b)
  %1724 = call float @dx.op.binary.f32(i32 36, float %1721, float %1722)  ; FMin(a,b)
  %1725 = fdiv fast float %1723, %1724
  %1726 = call float @dx.op.unary.f32(i32 28, float %1725)  ; Round_pi(value)
  %1727 = call float @dx.op.binary.f32(i32 36, float %1726, float 4.000000e+00)  ; FMin(a,b)
  %1728 = fmul fast float %1723, 8.192000e+03
  %1729 = fdiv fast float %1728, %1727
  %1730 = call float @dx.op.unary.f32(i32 23, float %1729)  ; Log(value)
  %1731 = fptoui float %1730 to i32
  %1732 = shl i32 %1731, 20
  %1733 = and i32 %1732, 15728640
  %1734 = and i32 %1673, -15728641
  %1735 = or i32 %1733, %1734
  br label %1736

; <label>:1736                                    ; preds = %1718, %1672
  %1737 = phi i32 [ %1735, %1718 ], [ %1673, %1672 ]
  %1738 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1423, %dx.types.Handle %1644, float %716, float %717, float undef, float undef, i32 0, i32 0, i32 undef, float %1711, float %1712, float undef, float %1713, float %1714, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1739 = extractvalue %dx.types.ResRet.f32 %1738, 2
  %1740 = fmul fast float %1675, %1217
  %1741 = fcmp fast ogt float %1258, 0.000000e+00
  %1742 = select i1 %1741, float %716, float %1607
  %1743 = select i1 %1741, float %717, float %1608
  %1744 = call float @dx.op.unary.f32(i32 84, float %1742)  ; DerivCoarseY(value)
  %1745 = call float @dx.op.unary.f32(i32 84, float %1743)  ; DerivCoarseY(value)
  %1746 = call float @dx.op.unary.f32(i32 83, float %1742)  ; DerivCoarseX(value)
  %1747 = call float @dx.op.unary.f32(i32 83, float %1743)  ; DerivCoarseX(value)
  %1748 = fmul fast float %1614, %1746
  %1749 = fmul fast float %1614, %1747
  %1750 = fmul fast float %1617, %1744
  %1751 = fmul fast float %1617, %1745
  %1752 = icmp ne i32 %1351, -1
  %1753 = and i32 %1737, 65535
  %1754 = icmp eq i32 %1351, %1753
  %1755 = and i1 %1752, %1754
  br i1 %1755, label %1756, label %1774

; <label>:1756                                    ; preds = %1736
  %1757 = call float @dx.op.dot2.f32(i32 54, float %1748, float %1749, float %1748, float %1749)  ; Dot2(ax,ay,bx,by)
  %1758 = call float @dx.op.dot2.f32(i32 54, float %1750, float %1751, float %1750, float %1751)  ; Dot2(ax,ay,bx,by)
  %1759 = call float @dx.op.unary.f32(i32 24, float %1757)  ; Sqrt(value)
  %1760 = call float @dx.op.unary.f32(i32 24, float %1758)  ; Sqrt(value)
  %1761 = call float @dx.op.binary.f32(i32 35, float %1759, float %1760)  ; FMax(a,b)
  %1762 = call float @dx.op.binary.f32(i32 36, float %1759, float %1760)  ; FMin(a,b)
  %1763 = fdiv fast float %1761, %1762
  %1764 = call float @dx.op.unary.f32(i32 28, float %1763)  ; Round_pi(value)
  %1765 = call float @dx.op.binary.f32(i32 36, float %1764, float 4.000000e+00)  ; FMin(a,b)
  %1766 = fmul fast float %1761, 8.192000e+03
  %1767 = fdiv fast float %1766, %1765
  %1768 = call float @dx.op.unary.f32(i32 23, float %1767)  ; Log(value)
  %1769 = fptoui float %1768 to i32
  %1770 = shl i32 %1769, 20
  %1771 = and i32 %1770, 15728640
  %1772 = and i32 %1737, -15728641
  %1773 = or i32 %1771, %1772
  br label %1774

; <label>:1774                                    ; preds = %1756, %1736
  %1775 = phi i32 [ %1773, %1756 ], [ %1737, %1736 ]
  %1776 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1473, %dx.types.Handle %1644, float %1742, float %1743, float undef, float undef, i32 0, i32 0, i32 undef, float %1748, float %1749, float undef, float %1750, float %1751, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1777 = extractvalue %dx.types.ResRet.f32 %1776, 0
  %1778 = extractvalue %dx.types.ResRet.f32 %1776, 1
  %1779 = extractvalue %dx.types.ResRet.f32 %1776, 2
  %1780 = extractvalue %dx.types.ResRet.f32 %1776, 3
  %1781 = fcmp fast ogt float %1237, 0.000000e+00
  %1782 = select i1 %1781, float %1739, float %1677
  %1783 = fcmp fast ogt float %1266, 0.000000e+00
  br i1 %1783, label %1785, label %1784, !dx.controlflow.hints !83

; <label>:1784                                    ; preds = %1774
  br label %1785

; <label>:1785                                    ; preds = %1784, %1774
  %1786 = phi float [ %1607, %1784 ], [ %1608, %1774 ]
  %1787 = phi float [ %1608, %1784 ], [ %1607, %1774 ]
  %1788 = fmul fast float %1786, %1265
  %1789 = fmul fast float %1787, %1265
  %1790 = fcmp fast ogt float %1267, 0.000000e+00
  br i1 %1790, label %1791, label %1796, !dx.controlflow.hints !84

; <label>:1791                                    ; preds = %1785
  %1792 = fmul fast float %1788, %1150
  %1793 = fmul fast float %1789, %1151
  %1794 = fadd fast float %1792, %1152
  %1795 = fadd fast float %1793, %1153
  br label %1796

; <label>:1796                                    ; preds = %1791, %1785
  %1797 = phi float [ %1794, %1791 ], [ %1788, %1785 ]
  %1798 = phi float [ %1795, %1791 ], [ %1789, %1785 ]
  %1799 = call float @dx.op.unary.f32(i32 84, float %1797)  ; DerivCoarseY(value)
  %1800 = call float @dx.op.unary.f32(i32 84, float %1798)  ; DerivCoarseY(value)
  %1801 = call float @dx.op.unary.f32(i32 83, float %1797)  ; DerivCoarseX(value)
  %1802 = call float @dx.op.unary.f32(i32 83, float %1798)  ; DerivCoarseX(value)
  %1803 = fmul fast float %1614, %1801
  %1804 = fmul fast float %1614, %1802
  %1805 = fmul fast float %1617, %1799
  %1806 = fmul fast float %1617, %1800
  %1807 = icmp ne i32 %1353, -1
  %1808 = and i32 %1775, 65535
  %1809 = icmp eq i32 %1353, %1808
  %1810 = and i1 %1807, %1809
  br i1 %1810, label %1811, label %1829

; <label>:1811                                    ; preds = %1796
  %1812 = call float @dx.op.dot2.f32(i32 54, float %1803, float %1804, float %1803, float %1804)  ; Dot2(ax,ay,bx,by)
  %1813 = call float @dx.op.dot2.f32(i32 54, float %1805, float %1806, float %1805, float %1806)  ; Dot2(ax,ay,bx,by)
  %1814 = call float @dx.op.unary.f32(i32 24, float %1812)  ; Sqrt(value)
  %1815 = call float @dx.op.unary.f32(i32 24, float %1813)  ; Sqrt(value)
  %1816 = call float @dx.op.binary.f32(i32 35, float %1814, float %1815)  ; FMax(a,b)
  %1817 = call float @dx.op.binary.f32(i32 36, float %1814, float %1815)  ; FMin(a,b)
  %1818 = fdiv fast float %1816, %1817
  %1819 = call float @dx.op.unary.f32(i32 28, float %1818)  ; Round_pi(value)
  %1820 = call float @dx.op.binary.f32(i32 36, float %1819, float 4.000000e+00)  ; FMin(a,b)
  %1821 = fmul fast float %1816, 8.192000e+03
  %1822 = fdiv fast float %1821, %1820
  %1823 = call float @dx.op.unary.f32(i32 23, float %1822)  ; Log(value)
  %1824 = fptoui float %1823 to i32
  %1825 = shl i32 %1824, 20
  %1826 = and i32 %1825, 15728640
  %1827 = and i32 %1775, -15728641
  %1828 = or i32 %1826, %1827
  br label %1829

; <label>:1829                                    ; preds = %1811, %1796
  %1830 = phi i32 [ %1828, %1811 ], [ %1775, %1796 ]
  %1831 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1493, %dx.types.Handle %1644, float %1797, float %1798, float undef, float undef, i32 0, i32 0, i32 undef, float %1803, float %1804, float undef, float %1805, float %1806, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1832 = extractvalue %dx.types.ResRet.f32 %1831, 0
  %1833 = extractvalue %dx.types.ResRet.f32 %1831, 1
  %1834 = extractvalue %dx.types.ResRet.f32 %1831, 2
  %1835 = extractvalue %dx.types.ResRet.f32 %1831, 3
  %1836 = fmul fast float %1833, 2.000000e+00
  %1837 = fmul fast float %1835, 2.000000e+00
  %1838 = fadd fast float %1836, -1.000000e+00
  %1839 = fadd fast float %1837, -1.000000e+00
  %1840 = fmul fast float %1838, %1838
  %1841 = fcmp fast ogt float %1838, 0.000000e+00
  %1842 = fsub fast float -0.000000e+00, %1840
  %1843 = select i1 %1841, float %1840, float %1842
  %1844 = fmul fast float %1839, %1839
  %1845 = fcmp fast ogt float %1839, 0.000000e+00
  %1846 = fsub fast float -0.000000e+00, %1844
  %1847 = select i1 %1845, float %1844, float %1846
  %1848 = fadd fast float %1843, %1847
  %1849 = fmul fast float %1848, 5.000000e-01
  %1850 = fsub fast float %1843, %1847
  %1851 = fmul fast float %1850, 5.000000e-01
  %1852 = call float @dx.op.unary.f32(i32 6, float %1849)  ; FAbs(value)
  %1853 = fsub fast float 1.000000e+00, %1852
  %1854 = call float @dx.op.unary.f32(i32 6, float %1851)  ; FAbs(value)
  %1855 = fsub fast float %1853, %1854
  %1856 = call float @dx.op.dot3.f32(i32 55, float %1849, float %1851, float %1855, float %1849, float %1851, float %1855)  ; Dot3(ax,ay,az,bx,by,bz)
  %1857 = call float @dx.op.unary.f32(i32 25, float %1856)  ; Rsqrt(value)
  %1858 = fmul fast float %1849, %1857
  %1859 = fmul fast float %1851, %1857
  %1860 = icmp ne i32 %1352, -1
  %1861 = and i32 %1830, 65535
  %1862 = icmp eq i32 %1352, %1861
  %1863 = and i1 %1860, %1862
  br i1 %1863, label %1864, label %1882

; <label>:1864                                    ; preds = %1829
  %1865 = call float @dx.op.dot2.f32(i32 54, float %1803, float %1804, float %1803, float %1804)  ; Dot2(ax,ay,bx,by)
  %1866 = call float @dx.op.dot2.f32(i32 54, float %1805, float %1806, float %1805, float %1806)  ; Dot2(ax,ay,bx,by)
  %1867 = call float @dx.op.unary.f32(i32 24, float %1865)  ; Sqrt(value)
  %1868 = call float @dx.op.unary.f32(i32 24, float %1866)  ; Sqrt(value)
  %1869 = call float @dx.op.binary.f32(i32 35, float %1867, float %1868)  ; FMax(a,b)
  %1870 = call float @dx.op.binary.f32(i32 36, float %1867, float %1868)  ; FMin(a,b)
  %1871 = fdiv fast float %1869, %1870
  %1872 = call float @dx.op.unary.f32(i32 28, float %1871)  ; Round_pi(value)
  %1873 = call float @dx.op.binary.f32(i32 36, float %1872, float 4.000000e+00)  ; FMin(a,b)
  %1874 = fmul fast float %1869, 8.192000e+03
  %1875 = fdiv fast float %1874, %1873
  %1876 = call float @dx.op.unary.f32(i32 23, float %1875)  ; Log(value)
  %1877 = fptoui float %1876 to i32
  %1878 = shl i32 %1877, 20
  %1879 = and i32 %1878, 15728640
  %1880 = and i32 %1830, -15728641
  %1881 = or i32 %1879, %1880
  br label %1882

; <label>:1882                                    ; preds = %1864, %1829
  %1883 = phi i32 [ %1881, %1864 ], [ %1830, %1829 ]
  %1884 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1483, %dx.types.Handle %1644, float %1797, float %1798, float undef, float undef, i32 0, i32 0, i32 undef, float %1803, float %1804, float undef, float %1805, float %1806, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1885 = extractvalue %dx.types.ResRet.f32 %1884, 0
  %1886 = extractvalue %dx.types.ResRet.f32 %1884, 1
  %1887 = extractvalue %dx.types.ResRet.f32 %1884, 2
  %1888 = extractvalue %dx.types.ResRet.f32 %1884, 3
  %1889 = fsub fast float 1.000000e+00, %1888
  br i1 %1783, label %1890, label %1893, !dx.controlflow.hints !85

; <label>:1890                                    ; preds = %1882
  %1891 = fsub fast float -0.000000e+00, %1859
  %1892 = fsub fast float -0.000000e+00, %1858
  br label %1893

; <label>:1893                                    ; preds = %1890, %1882
  %1894 = phi float [ %1891, %1890 ], [ %1858, %1882 ]
  %1895 = phi float [ %1892, %1890 ], [ %1859, %1882 ]
  %1896 = fcmp fast ogt float %1276, 0.000000e+00
  br i1 %1896, label %1898, label %1897, !dx.controlflow.hints !83

; <label>:1897                                    ; preds = %1893
  br label %1898

; <label>:1898                                    ; preds = %1897, %1893
  %1899 = phi float [ %1607, %1897 ], [ %1608, %1893 ]
  %1900 = phi float [ %1608, %1897 ], [ %1607, %1893 ]
  %1901 = fmul fast float %1899, %1275
  %1902 = fmul fast float %1900, %1275
  %1903 = fcmp fast ogt float %1277, 0.000000e+00
  br i1 %1903, label %1904, label %1909, !dx.controlflow.hints !84

; <label>:1904                                    ; preds = %1898
  %1905 = fmul fast float %1901, %1158
  %1906 = fmul fast float %1902, %1159
  %1907 = fadd fast float %1905, %1160
  %1908 = fadd fast float %1906, %1161
  br label %1909

; <label>:1909                                    ; preds = %1904, %1898
  %1910 = phi float [ %1907, %1904 ], [ %1901, %1898 ]
  %1911 = phi float [ %1908, %1904 ], [ %1902, %1898 ]
  %1912 = call float @dx.op.unary.f32(i32 84, float %1910)  ; DerivCoarseY(value)
  %1913 = call float @dx.op.unary.f32(i32 84, float %1911)  ; DerivCoarseY(value)
  %1914 = call float @dx.op.unary.f32(i32 83, float %1910)  ; DerivCoarseX(value)
  %1915 = call float @dx.op.unary.f32(i32 83, float %1911)  ; DerivCoarseX(value)
  %1916 = fmul fast float %1614, %1914
  %1917 = fmul fast float %1614, %1915
  %1918 = fmul fast float %1617, %1912
  %1919 = fmul fast float %1617, %1913
  %1920 = icmp ne i32 %1359, -1
  %1921 = and i32 %1883, 65535
  %1922 = icmp eq i32 %1359, %1921
  %1923 = and i1 %1920, %1922
  br i1 %1923, label %1924, label %1942

; <label>:1924                                    ; preds = %1909
  %1925 = call float @dx.op.dot2.f32(i32 54, float %1916, float %1917, float %1916, float %1917)  ; Dot2(ax,ay,bx,by)
  %1926 = call float @dx.op.dot2.f32(i32 54, float %1918, float %1919, float %1918, float %1919)  ; Dot2(ax,ay,bx,by)
  %1927 = call float @dx.op.unary.f32(i32 24, float %1925)  ; Sqrt(value)
  %1928 = call float @dx.op.unary.f32(i32 24, float %1926)  ; Sqrt(value)
  %1929 = call float @dx.op.binary.f32(i32 35, float %1927, float %1928)  ; FMax(a,b)
  %1930 = call float @dx.op.binary.f32(i32 36, float %1927, float %1928)  ; FMin(a,b)
  %1931 = fdiv fast float %1929, %1930
  %1932 = call float @dx.op.unary.f32(i32 28, float %1931)  ; Round_pi(value)
  %1933 = call float @dx.op.binary.f32(i32 36, float %1932, float 4.000000e+00)  ; FMin(a,b)
  %1934 = fmul fast float %1929, 8.192000e+03
  %1935 = fdiv fast float %1934, %1933
  %1936 = call float @dx.op.unary.f32(i32 23, float %1935)  ; Log(value)
  %1937 = fptoui float %1936 to i32
  %1938 = shl i32 %1937, 20
  %1939 = and i32 %1938, 15728640
  %1940 = and i32 %1883, -15728641
  %1941 = or i32 %1939, %1940
  br label %1942

; <label>:1942                                    ; preds = %1924, %1909
  %1943 = phi i32 [ %1941, %1924 ], [ %1883, %1909 ]
  %1944 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1513, %dx.types.Handle %1644, float %1910, float %1911, float undef, float undef, i32 0, i32 0, i32 undef, float %1916, float %1917, float undef, float %1918, float %1919, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1945 = extractvalue %dx.types.ResRet.f32 %1944, 0
  %1946 = extractvalue %dx.types.ResRet.f32 %1944, 1
  %1947 = extractvalue %dx.types.ResRet.f32 %1944, 2
  %1948 = extractvalue %dx.types.ResRet.f32 %1944, 3
  %1949 = fmul fast float %1946, 2.000000e+00
  %1950 = fmul fast float %1948, 2.000000e+00
  %1951 = fadd fast float %1949, -1.000000e+00
  %1952 = fadd fast float %1950, -1.000000e+00
  %1953 = fmul fast float %1951, %1951
  %1954 = fcmp fast ogt float %1951, 0.000000e+00
  %1955 = fsub fast float -0.000000e+00, %1953
  %1956 = select i1 %1954, float %1953, float %1955
  %1957 = fmul fast float %1952, %1952
  %1958 = fcmp fast ogt float %1952, 0.000000e+00
  %1959 = fsub fast float -0.000000e+00, %1957
  %1960 = select i1 %1958, float %1957, float %1959
  %1961 = fadd fast float %1956, %1960
  %1962 = fmul fast float %1961, 5.000000e-01
  %1963 = fsub fast float %1956, %1960
  %1964 = fmul fast float %1963, 5.000000e-01
  %1965 = call float @dx.op.unary.f32(i32 6, float %1962)  ; FAbs(value)
  %1966 = fsub fast float 1.000000e+00, %1965
  %1967 = call float @dx.op.unary.f32(i32 6, float %1964)  ; FAbs(value)
  %1968 = fsub fast float %1966, %1967
  %1969 = call float @dx.op.dot3.f32(i32 55, float %1962, float %1964, float %1968, float %1962, float %1964, float %1968)  ; Dot3(ax,ay,az,bx,by,bz)
  %1970 = call float @dx.op.unary.f32(i32 25, float %1969)  ; Rsqrt(value)
  %1971 = fmul fast float %1962, %1970
  %1972 = fmul fast float %1964, %1970
  %1973 = icmp ne i32 %1358, -1
  %1974 = and i32 %1943, 65535
  %1975 = icmp eq i32 %1358, %1974
  %1976 = and i1 %1973, %1975
  br i1 %1976, label %1977, label %1995

; <label>:1977                                    ; preds = %1942
  %1978 = call float @dx.op.dot2.f32(i32 54, float %1916, float %1917, float %1916, float %1917)  ; Dot2(ax,ay,bx,by)
  %1979 = call float @dx.op.dot2.f32(i32 54, float %1918, float %1919, float %1918, float %1919)  ; Dot2(ax,ay,bx,by)
  %1980 = call float @dx.op.unary.f32(i32 24, float %1978)  ; Sqrt(value)
  %1981 = call float @dx.op.unary.f32(i32 24, float %1979)  ; Sqrt(value)
  %1982 = call float @dx.op.binary.f32(i32 35, float %1980, float %1981)  ; FMax(a,b)
  %1983 = call float @dx.op.binary.f32(i32 36, float %1980, float %1981)  ; FMin(a,b)
  %1984 = fdiv fast float %1982, %1983
  %1985 = call float @dx.op.unary.f32(i32 28, float %1984)  ; Round_pi(value)
  %1986 = call float @dx.op.binary.f32(i32 36, float %1985, float 4.000000e+00)  ; FMin(a,b)
  %1987 = fmul fast float %1982, 8.192000e+03
  %1988 = fdiv fast float %1987, %1986
  %1989 = call float @dx.op.unary.f32(i32 23, float %1988)  ; Log(value)
  %1990 = fptoui float %1989 to i32
  %1991 = shl i32 %1990, 20
  %1992 = and i32 %1991, 15728640
  %1993 = and i32 %1943, -15728641
  %1994 = or i32 %1992, %1993
  br label %1995

; <label>:1995                                    ; preds = %1977, %1942
  %1996 = phi i32 [ %1994, %1977 ], [ %1943, %1942 ]
  %1997 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1503, %dx.types.Handle %1644, float %1910, float %1911, float undef, float undef, i32 0, i32 0, i32 undef, float %1916, float %1917, float undef, float %1918, float %1919, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1998 = extractvalue %dx.types.ResRet.f32 %1997, 0
  %1999 = extractvalue %dx.types.ResRet.f32 %1997, 1
  %2000 = extractvalue %dx.types.ResRet.f32 %1997, 2
  %2001 = extractvalue %dx.types.ResRet.f32 %1997, 3
  %2002 = fsub fast float 1.000000e+00, %2001
  br i1 %1896, label %2003, label %2006, !dx.controlflow.hints !85

; <label>:2003                                    ; preds = %1995
  %2004 = fsub fast float -0.000000e+00, %1972
  %2005 = fsub fast float -0.000000e+00, %1971
  br label %2006

; <label>:2006                                    ; preds = %2003, %1995
  %2007 = phi float [ %2004, %2003 ], [ %1971, %1995 ]
  %2008 = phi float [ %2005, %2003 ], [ %1972, %1995 ]
  %2009 = fcmp fast ogt float %1288, 0.000000e+00
  br i1 %2009, label %2011, label %2010, !dx.controlflow.hints !83

; <label>:2010                                    ; preds = %2006
  br label %2011

; <label>:2011                                    ; preds = %2010, %2006
  %2012 = phi float [ %1607, %2010 ], [ %1608, %2006 ]
  %2013 = phi float [ %1608, %2010 ], [ %1607, %2006 ]
  %2014 = fmul fast float %2012, %1287
  %2015 = fmul fast float %2013, %1287
  %2016 = fcmp fast ogt float %1289, 0.000000e+00
  br i1 %2016, label %2017, label %2022, !dx.controlflow.hints !84

; <label>:2017                                    ; preds = %2011
  %2018 = fmul fast float %2014, %1166
  %2019 = fmul fast float %2015, %1167
  %2020 = fadd fast float %2018, %1168
  %2021 = fadd fast float %2019, %1169
  br label %2022

; <label>:2022                                    ; preds = %2017, %2011
  %2023 = phi float [ %2020, %2017 ], [ %2014, %2011 ]
  %2024 = phi float [ %2021, %2017 ], [ %2015, %2011 ]
  %2025 = call float @dx.op.unary.f32(i32 84, float %2023)  ; DerivCoarseY(value)
  %2026 = call float @dx.op.unary.f32(i32 84, float %2024)  ; DerivCoarseY(value)
  %2027 = call float @dx.op.unary.f32(i32 83, float %2023)  ; DerivCoarseX(value)
  %2028 = call float @dx.op.unary.f32(i32 83, float %2024)  ; DerivCoarseX(value)
  %2029 = fmul fast float %1614, %2027
  %2030 = fmul fast float %1614, %2028
  %2031 = fmul fast float %1617, %2025
  %2032 = fmul fast float %1617, %2026
  %2033 = icmp ne i32 %1361, -1
  %2034 = and i32 %1996, 65535
  %2035 = icmp eq i32 %1361, %2034
  %2036 = and i1 %2033, %2035
  br i1 %2036, label %2037, label %2055

; <label>:2037                                    ; preds = %2022
  %2038 = call float @dx.op.dot2.f32(i32 54, float %2029, float %2030, float %2029, float %2030)  ; Dot2(ax,ay,bx,by)
  %2039 = call float @dx.op.dot2.f32(i32 54, float %2031, float %2032, float %2031, float %2032)  ; Dot2(ax,ay,bx,by)
  %2040 = call float @dx.op.unary.f32(i32 24, float %2038)  ; Sqrt(value)
  %2041 = call float @dx.op.unary.f32(i32 24, float %2039)  ; Sqrt(value)
  %2042 = call float @dx.op.binary.f32(i32 35, float %2040, float %2041)  ; FMax(a,b)
  %2043 = call float @dx.op.binary.f32(i32 36, float %2040, float %2041)  ; FMin(a,b)
  %2044 = fdiv fast float %2042, %2043
  %2045 = call float @dx.op.unary.f32(i32 28, float %2044)  ; Round_pi(value)
  %2046 = call float @dx.op.binary.f32(i32 36, float %2045, float 4.000000e+00)  ; FMin(a,b)
  %2047 = fmul fast float %2042, 8.192000e+03
  %2048 = fdiv fast float %2047, %2046
  %2049 = call float @dx.op.unary.f32(i32 23, float %2048)  ; Log(value)
  %2050 = fptoui float %2049 to i32
  %2051 = shl i32 %2050, 20
  %2052 = and i32 %2051, 15728640
  %2053 = and i32 %1996, -15728641
  %2054 = or i32 %2052, %2053
  br label %2055

; <label>:2055                                    ; preds = %2037, %2022
  %2056 = phi i32 [ %2054, %2037 ], [ %1996, %2022 ]
  %2057 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1533, %dx.types.Handle %1644, float %2023, float %2024, float undef, float undef, i32 0, i32 0, i32 undef, float %2029, float %2030, float undef, float %2031, float %2032, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2058 = extractvalue %dx.types.ResRet.f32 %2057, 0
  %2059 = extractvalue %dx.types.ResRet.f32 %2057, 1
  %2060 = extractvalue %dx.types.ResRet.f32 %2057, 2
  %2061 = extractvalue %dx.types.ResRet.f32 %2057, 3
  %2062 = fmul fast float %2059, 2.000000e+00
  %2063 = fmul fast float %2061, 2.000000e+00
  %2064 = fadd fast float %2062, -1.000000e+00
  %2065 = fadd fast float %2063, -1.000000e+00
  %2066 = fmul fast float %2064, %2064
  %2067 = fcmp fast ogt float %2064, 0.000000e+00
  %2068 = fsub fast float -0.000000e+00, %2066
  %2069 = select i1 %2067, float %2066, float %2068
  %2070 = fmul fast float %2065, %2065
  %2071 = fcmp fast ogt float %2065, 0.000000e+00
  %2072 = fsub fast float -0.000000e+00, %2070
  %2073 = select i1 %2071, float %2070, float %2072
  %2074 = fadd fast float %2069, %2073
  %2075 = fmul fast float %2074, 5.000000e-01
  %2076 = fsub fast float %2069, %2073
  %2077 = fmul fast float %2076, 5.000000e-01
  %2078 = call float @dx.op.unary.f32(i32 6, float %2075)  ; FAbs(value)
  %2079 = fsub fast float 1.000000e+00, %2078
  %2080 = call float @dx.op.unary.f32(i32 6, float %2077)  ; FAbs(value)
  %2081 = fsub fast float %2079, %2080
  %2082 = call float @dx.op.dot3.f32(i32 55, float %2075, float %2077, float %2081, float %2075, float %2077, float %2081)  ; Dot3(ax,ay,az,bx,by,bz)
  %2083 = call float @dx.op.unary.f32(i32 25, float %2082)  ; Rsqrt(value)
  %2084 = fmul fast float %2075, %2083
  %2085 = fmul fast float %2077, %2083
  %2086 = icmp ne i32 %1360, -1
  %2087 = and i32 %2056, 65535
  %2088 = icmp eq i32 %1360, %2087
  %2089 = and i1 %2086, %2088
  br i1 %2089, label %2090, label %2108

; <label>:2090                                    ; preds = %2055
  %2091 = call float @dx.op.dot2.f32(i32 54, float %2029, float %2030, float %2029, float %2030)  ; Dot2(ax,ay,bx,by)
  %2092 = call float @dx.op.dot2.f32(i32 54, float %2031, float %2032, float %2031, float %2032)  ; Dot2(ax,ay,bx,by)
  %2093 = call float @dx.op.unary.f32(i32 24, float %2091)  ; Sqrt(value)
  %2094 = call float @dx.op.unary.f32(i32 24, float %2092)  ; Sqrt(value)
  %2095 = call float @dx.op.binary.f32(i32 35, float %2093, float %2094)  ; FMax(a,b)
  %2096 = call float @dx.op.binary.f32(i32 36, float %2093, float %2094)  ; FMin(a,b)
  %2097 = fdiv fast float %2095, %2096
  %2098 = call float @dx.op.unary.f32(i32 28, float %2097)  ; Round_pi(value)
  %2099 = call float @dx.op.binary.f32(i32 36, float %2098, float 4.000000e+00)  ; FMin(a,b)
  %2100 = fmul fast float %2095, 8.192000e+03
  %2101 = fdiv fast float %2100, %2099
  %2102 = call float @dx.op.unary.f32(i32 23, float %2101)  ; Log(value)
  %2103 = fptoui float %2102 to i32
  %2104 = shl i32 %2103, 20
  %2105 = and i32 %2104, 15728640
  %2106 = and i32 %2056, -15728641
  %2107 = or i32 %2105, %2106
  br label %2108

; <label>:2108                                    ; preds = %2090, %2055
  %2109 = phi i32 [ %2107, %2090 ], [ %2056, %2055 ]
  %2110 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1523, %dx.types.Handle %1644, float %2023, float %2024, float undef, float undef, i32 0, i32 0, i32 undef, float %2029, float %2030, float undef, float %2031, float %2032, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2111 = extractvalue %dx.types.ResRet.f32 %2110, 0
  %2112 = extractvalue %dx.types.ResRet.f32 %2110, 1
  %2113 = extractvalue %dx.types.ResRet.f32 %2110, 2
  %2114 = extractvalue %dx.types.ResRet.f32 %2110, 3
  %2115 = fsub fast float 1.000000e+00, %2114
  br i1 %2009, label %2116, label %2119, !dx.controlflow.hints !85

; <label>:2116                                    ; preds = %2108
  %2117 = fsub fast float -0.000000e+00, %2085
  %2118 = fsub fast float -0.000000e+00, %2084
  br label %2119

; <label>:2119                                    ; preds = %2116, %2108
  %2120 = phi float [ %2117, %2116 ], [ %2084, %2108 ]
  %2121 = phi float [ %2118, %2116 ], [ %2085, %2108 ]
  %2122 = fcmp fast ogt float %1259, 0.000000e+00
  br i1 %2122, label %2124, label %2123, !dx.controlflow.hints !86

; <label>:2123                                    ; preds = %2119
  br label %2124

; <label>:2124                                    ; preds = %2123, %2119
  %2125 = phi float [ %1704, %2123 ], [ 5.000000e-01, %2119 ]
  %2126 = phi float [ %1705, %2123 ], [ 5.000000e-01, %2119 ]
  %2127 = phi float [ %1706, %2123 ], [ 5.000000e-01, %2119 ]
  %2128 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1782)  ; FMin(a,b)
  br i1 %2122, label %2130, label %2129, !dx.controlflow.hints !87

; <label>:2129                                    ; preds = %2124
  br label %2130

; <label>:2130                                    ; preds = %2129, %2124
  %2131 = phi float [ %1740, %2129 ], [ 5.000000e-01, %2124 ]
  %2132 = fcmp fast ogt float %1261, 0.000000e+00
  br i1 %2132, label %2133, label %2134, !dx.controlflow.hints !88

; <label>:2133                                    ; preds = %2130
  br label %2134

; <label>:2134                                    ; preds = %2133, %2130
  %2135 = phi float [ %1777, %2133 ], [ 0.000000e+00, %2130 ]
  %2136 = fcmp fast ogt float %1273, 0.000000e+00
  br i1 %2136, label %2138, label %2137, !dx.controlflow.hints !89

; <label>:2137                                    ; preds = %2134
  br label %2138

; <label>:2138                                    ; preds = %2137, %2134
  %2139 = phi float [ 1.000000e+00, %2137 ], [ %1834, %2134 ]
  %2140 = call float @dx.op.unary.f32(i32 24, float %1885)  ; Sqrt(value)
  %2141 = call float @dx.op.unary.f32(i32 24, float %1886)  ; Sqrt(value)
  %2142 = call float @dx.op.unary.f32(i32 24, float %1887)  ; Sqrt(value)
  %2143 = fmul fast float %1268, 2.000000e+00
  %2144 = fcmp fast ogt float %1260, 0.000000e+00
  %2145 = fsub fast float 1.000000e+00, %1271
  %2146 = fadd fast float %1272, 1.000000e+00
  %2147 = fmul fast float %2146, %2145
  %2148 = fsub fast float %1272, %2147
  %2149 = fcmp fast oeq float %1272, 0.000000e+00
  %2150 = select i1 %2149, float 0x3F1A36E2E0000000, float %1272
  br i1 %2144, label %2151, label %2161, !dx.controlflow.hints !90

; <label>:2151                                    ; preds = %2138
  %2152 = fmul fast float %2139, %2135
  %2153 = fadd fast float %2148, %2152
  %2154 = call float @dx.op.unary.f32(i32 7, float %2153)  ; Saturate(value)
  %2155 = fdiv fast float %2154, %2150
  %2156 = call float @dx.op.unary.f32(i32 7, float %2155)  ; Saturate(value)
  %2157 = fmul fast float %2156, 2.000000e+00
  %2158 = fsub fast float 3.000000e+00, %2157
  %2159 = fmul fast float %2156, %2156
  %2160 = fmul fast float %2159, %2158
  br label %2171

; <label>:2161                                    ; preds = %2138
  %2162 = fadd fast float %2148, %2139
  %2163 = call float @dx.op.unary.f32(i32 7, float %2162)  ; Saturate(value)
  %2164 = fdiv fast float %2163, %2150
  %2165 = call float @dx.op.unary.f32(i32 7, float %2164)  ; Saturate(value)
  %2166 = fmul fast float %2165, 2.000000e+00
  %2167 = fsub fast float 3.000000e+00, %2166
  %2168 = fmul fast float %2165, %2165
  %2169 = fmul fast float %2168, %2135
  %2170 = fmul fast float %2169, %2167
  br label %2171

; <label>:2171                                    ; preds = %2161, %2151
  %2172 = phi float [ %2160, %2151 ], [ %2170, %2161 ]
  %2173 = fmul fast float %2143, %1832
  %2174 = fmul fast float %1269, 2.000000e+00
  %2175 = fmul fast float %1270, 2.000000e+00
  %2176 = fmul fast float %1154, 2.000000e+00
  %2177 = fmul fast float %2176, %2140
  %2178 = fmul fast float %1155, 2.000000e+00
  %2179 = fmul fast float %2178, %2141
  %2180 = fmul fast float %1156, 2.000000e+00
  %2181 = fmul fast float %2180, %2142
  %2182 = fmul fast float %2174, %1889
  %2183 = fmul fast float %2177, %2177
  %2184 = fmul fast float %2179, %2179
  %2185 = fmul fast float %2181, %2181
  %2186 = fmul fast float %1894, %2175
  %2187 = fmul fast float %1895, %2175
  %2188 = call float @dx.op.dot3.f32(i32 55, float %2186, float %2187, float 1.000000e+00, float %2186, float %2187, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2189 = call float @dx.op.unary.f32(i32 25, float %2188)  ; Rsqrt(value)
  %2190 = fsub fast float %2173, %2131
  %2191 = fmul fast float %2190, %1196
  %2192 = fmul fast float %2191, %2172
  %2193 = fadd fast float %2192, %2131
  %2194 = fsub fast float %2183, %2125
  %2195 = fsub fast float %2184, %2126
  %2196 = fsub fast float %2185, %2127
  %2197 = fmul fast float %2194, %1157
  %2198 = fmul fast float %2197, %2172
  %2199 = fmul fast float %2195, %1157
  %2200 = fmul fast float %2199, %2172
  %2201 = fmul fast float %2196, %1157
  %2202 = fmul fast float %2201, %2172
  %2203 = fadd fast float %2198, %2125
  %2204 = fadd fast float %2200, %2126
  %2205 = fadd fast float %2202, %2127
  %2206 = fadd fast float %2189, -1.000000e+00
  %2207 = fmul fast float %2172, %2186
  %2208 = fmul fast float %2207, %2189
  %2209 = fmul fast float %2172, %2187
  %2210 = fmul fast float %2209, %2189
  %2211 = fmul fast float %2206, %2172
  %2212 = fadd fast float %2211, 1.000000e+00
  %2213 = fsub fast float %2182, %1218
  %2214 = fmul fast float %2172, %2213
  %2215 = fadd fast float %2214, %1218
  %2216 = fmul fast float %1284, 2.000000e+00
  %2217 = fmul fast float %2172, %1834
  %2218 = fadd fast float %2216, -1.000000e+00
  %2219 = fadd fast float %2218, %2217
  %2220 = call float @dx.op.unary.f32(i32 7, float %2219)  ; Saturate(value)
  %2221 = fsub fast float %1947, %2220
  %2222 = call float @dx.op.unary.f32(i32 7, float %2221)  ; Saturate(value)
  %2223 = fcmp fast ogt float %1284, 0.000000e+00
  br i1 %2223, label %2225, label %2224, !dx.controlflow.hints !91

; <label>:2224                                    ; preds = %2171
  br label %2225

; <label>:2225                                    ; preds = %2224, %2171
  %2226 = phi float [ %1947, %2224 ], [ %2222, %2171 ]
  %2227 = fcmp fast ogt float %1262, 0.000000e+00
  br i1 %2227, label %2228, label %2229, !dx.controlflow.hints !88

; <label>:2228                                    ; preds = %2225
  br label %2229

; <label>:2229                                    ; preds = %2228, %2225
  %2230 = phi float [ %1778, %2228 ], [ 0.000000e+00, %2225 ]
  %2231 = fcmp fast ogt float %1283, 0.000000e+00
  br i1 %2231, label %2233, label %2232, !dx.controlflow.hints !89

; <label>:2232                                    ; preds = %2229
  br label %2233

; <label>:2233                                    ; preds = %2232, %2229
  %2234 = phi float [ 1.000000e+00, %2232 ], [ %2226, %2229 ]
  %2235 = call float @dx.op.unary.f32(i32 24, float %1998)  ; Sqrt(value)
  %2236 = call float @dx.op.unary.f32(i32 24, float %1999)  ; Sqrt(value)
  %2237 = call float @dx.op.unary.f32(i32 24, float %2000)  ; Sqrt(value)
  %2238 = fmul fast float %1278, 2.000000e+00
  %2239 = fsub fast float 1.000000e+00, %1281
  %2240 = fadd fast float %1282, 1.000000e+00
  %2241 = fmul fast float %2240, %2239
  %2242 = fsub fast float %1282, %2241
  %2243 = fcmp fast oeq float %1282, 0.000000e+00
  %2244 = select i1 %2243, float 0x3F1A36E2E0000000, float %1282
  br i1 %2144, label %2245, label %2273, !dx.controlflow.hints !90

; <label>:2245                                    ; preds = %2233
  %2246 = fmul fast float %2234, %2230
  %2247 = fmul fast float %2234, %2230
  %2248 = fmul fast float %2234, %2230
  %2249 = fadd fast float %2242, %2246
  %2250 = fadd fast float %2242, %2247
  %2251 = fadd fast float %2242, %2248
  %2252 = call float @dx.op.unary.f32(i32 7, float %2249)  ; Saturate(value)
  %2253 = call float @dx.op.unary.f32(i32 7, float %2250)  ; Saturate(value)
  %2254 = call float @dx.op.unary.f32(i32 7, float %2251)  ; Saturate(value)
  %2255 = fdiv fast float %2252, %2244
  %2256 = call float @dx.op.unary.f32(i32 7, float %2255)  ; Saturate(value)
  %2257 = fmul fast float %2256, 2.000000e+00
  %2258 = fsub fast float 3.000000e+00, %2257
  %2259 = fmul fast float %2256, %2256
  %2260 = fmul fast float %2259, %2258
  %2261 = fdiv fast float %2253, %2244
  %2262 = call float @dx.op.unary.f32(i32 7, float %2261)  ; Saturate(value)
  %2263 = fmul fast float %2262, 2.000000e+00
  %2264 = fsub fast float 3.000000e+00, %2263
  %2265 = fmul fast float %2262, %2262
  %2266 = fmul fast float %2265, %2264
  %2267 = fdiv fast float %2254, %2244
  %2268 = call float @dx.op.unary.f32(i32 7, float %2267)  ; Saturate(value)
  %2269 = fmul fast float %2268, 2.000000e+00
  %2270 = fsub fast float 3.000000e+00, %2269
  %2271 = fmul fast float %2268, %2268
  %2272 = fmul fast float %2271, %2270
  br label %2301

; <label>:2273                                    ; preds = %2233
  %2274 = fadd fast float %2242, %2234
  %2275 = fadd fast float %2242, %2234
  %2276 = fadd fast float %2242, %2234
  %2277 = call float @dx.op.unary.f32(i32 7, float %2274)  ; Saturate(value)
  %2278 = call float @dx.op.unary.f32(i32 7, float %2275)  ; Saturate(value)
  %2279 = call float @dx.op.unary.f32(i32 7, float %2276)  ; Saturate(value)
  %2280 = fdiv fast float %2277, %2244
  %2281 = call float @dx.op.unary.f32(i32 7, float %2280)  ; Saturate(value)
  %2282 = fmul fast float %2281, 2.000000e+00
  %2283 = fsub fast float 3.000000e+00, %2282
  %2284 = fdiv fast float %2278, %2244
  %2285 = call float @dx.op.unary.f32(i32 7, float %2284)  ; Saturate(value)
  %2286 = fmul fast float %2285, 2.000000e+00
  %2287 = fsub fast float 3.000000e+00, %2286
  %2288 = fdiv fast float %2279, %2244
  %2289 = call float @dx.op.unary.f32(i32 7, float %2288)  ; Saturate(value)
  %2290 = fmul fast float %2289, 2.000000e+00
  %2291 = fsub fast float 3.000000e+00, %2290
  %2292 = fmul fast float %2281, %2281
  %2293 = fmul fast float %2292, %2230
  %2294 = fmul fast float %2293, %2283
  %2295 = fmul fast float %2285, %2285
  %2296 = fmul fast float %2295, %2230
  %2297 = fmul fast float %2296, %2287
  %2298 = fmul fast float %2289, %2289
  %2299 = fmul fast float %2298, %2230
  %2300 = fmul fast float %2299, %2291
  br label %2301

; <label>:2301                                    ; preds = %2273, %2245
  %2302 = phi float [ %2260, %2245 ], [ %2294, %2273 ]
  %2303 = phi float [ %2266, %2245 ], [ %2297, %2273 ]
  %2304 = phi float [ %2272, %2245 ], [ %2300, %2273 ]
  %2305 = fmul fast float %2238, %1945
  %2306 = fmul fast float %1279, 2.000000e+00
  %2307 = fmul fast float %1280, 2.000000e+00
  %2308 = fmul fast float %1162, 2.000000e+00
  %2309 = fmul fast float %2308, %2235
  %2310 = fmul fast float %1163, 2.000000e+00
  %2311 = fmul fast float %2310, %2236
  %2312 = fmul fast float %1164, 2.000000e+00
  %2313 = fmul fast float %2312, %2237
  %2314 = fcmp fast ogt float %1286, 0.000000e+00
  br i1 %2314, label %2316, label %2315, !dx.controlflow.hints !92

; <label>:2315                                    ; preds = %2301
  br label %2316

; <label>:2316                                    ; preds = %2315, %2301
  %2317 = phi float [ 0.000000e+00, %2315 ], [ %2208, %2301 ]
  %2318 = phi float [ 0.000000e+00, %2315 ], [ %2210, %2301 ]
  %2319 = phi float [ 1.000000e+00, %2315 ], [ %2212, %2301 ]
  %2320 = fmul fast float %2306, %2002
  %2321 = fmul fast float %2309, %2309
  %2322 = fmul fast float %2311, %2311
  %2323 = fmul fast float %2313, %2313
  %2324 = fmul fast float %2007, %2307
  %2325 = fmul fast float %2008, %2307
  %2326 = fadd fast float %2317, %2324
  %2327 = fadd fast float %2318, %2325
  %2328 = call float @dx.op.dot3.f32(i32 55, float %2326, float %2327, float %2319, float %2326, float %2327, float %2319)  ; Dot3(ax,ay,az,bx,by,bz)
  %2329 = call float @dx.op.unary.f32(i32 25, float %2328)  ; Rsqrt(value)
  %2330 = fmul fast float %2329, %2326
  %2331 = fmul fast float %2329, %2327
  %2332 = fmul fast float %2329, %2319
  %2333 = fsub fast float %2305, %2193
  %2334 = fmul fast float %2333, %1197
  %2335 = fmul fast float %2334, %2302
  %2336 = fadd fast float %2335, %2193
  %2337 = fsub fast float %2321, %2203
  %2338 = fsub fast float %2322, %2204
  %2339 = fsub fast float %2323, %2205
  %2340 = fmul fast float %2337, %1165
  %2341 = fmul fast float %2340, %2302
  %2342 = fmul fast float %2338, %1165
  %2343 = fmul fast float %2342, %2303
  %2344 = fmul fast float %2339, %1165
  %2345 = fmul fast float %2344, %2304
  %2346 = fadd fast float %2341, %2203
  %2347 = fadd fast float %2343, %2204
  %2348 = fadd fast float %2345, %2205
  %2349 = fsub fast float %2330, %2208
  %2350 = fsub fast float %2331, %2210
  %2351 = fsub fast float %2332, %2212
  %2352 = fmul fast float %2349, %2302
  %2353 = fmul fast float %2350, %2303
  %2354 = fmul fast float %2351, %2304
  %2355 = fadd fast float %2352, %2208
  %2356 = fadd fast float %2353, %2210
  %2357 = fadd fast float %2354, %2212
  %2358 = fsub fast float %2320, %2215
  %2359 = fmul fast float %2302, %2358
  %2360 = fadd fast float %2359, %2215
  %2361 = fcmp fast ogt float %1300, 0.000000e+00
  br i1 %2361, label %2363, label %2362, !dx.controlflow.hints !83

; <label>:2362                                    ; preds = %2316
  br label %2363

; <label>:2363                                    ; preds = %2362, %2316
  %2364 = phi float [ %1607, %2362 ], [ %1608, %2316 ]
  %2365 = phi float [ %1608, %2362 ], [ %1607, %2316 ]
  %2366 = fmul fast float %2364, %1299
  %2367 = fmul fast float %2365, %1299
  %2368 = fcmp fast ogt float %1301, 0.000000e+00
  br i1 %2368, label %2369, label %2374, !dx.controlflow.hints !84

; <label>:2369                                    ; preds = %2363
  %2370 = fmul fast float %2366, %1174
  %2371 = fmul fast float %2367, %1175
  %2372 = fadd fast float %2370, %1176
  %2373 = fadd fast float %2371, %1177
  br label %2374

; <label>:2374                                    ; preds = %2369, %2363
  %2375 = phi float [ %2372, %2369 ], [ %2366, %2363 ]
  %2376 = phi float [ %2373, %2369 ], [ %2367, %2363 ]
  %2377 = call float @dx.op.unary.f32(i32 84, float %2375)  ; DerivCoarseY(value)
  %2378 = call float @dx.op.unary.f32(i32 84, float %2376)  ; DerivCoarseY(value)
  %2379 = call float @dx.op.unary.f32(i32 83, float %2375)  ; DerivCoarseX(value)
  %2380 = call float @dx.op.unary.f32(i32 83, float %2376)  ; DerivCoarseX(value)
  %2381 = fmul fast float %1614, %2379
  %2382 = fmul fast float %1614, %2380
  %2383 = fmul fast float %1617, %2377
  %2384 = fmul fast float %1617, %2378
  %2385 = icmp ne i32 %1367, -1
  %2386 = and i32 %2109, 65535
  %2387 = icmp eq i32 %1367, %2386
  %2388 = and i1 %2385, %2387
  br i1 %2388, label %2389, label %2407

; <label>:2389                                    ; preds = %2374
  %2390 = call float @dx.op.dot2.f32(i32 54, float %2381, float %2382, float %2381, float %2382)  ; Dot2(ax,ay,bx,by)
  %2391 = call float @dx.op.dot2.f32(i32 54, float %2383, float %2384, float %2383, float %2384)  ; Dot2(ax,ay,bx,by)
  %2392 = call float @dx.op.unary.f32(i32 24, float %2390)  ; Sqrt(value)
  %2393 = call float @dx.op.unary.f32(i32 24, float %2391)  ; Sqrt(value)
  %2394 = call float @dx.op.binary.f32(i32 35, float %2392, float %2393)  ; FMax(a,b)
  %2395 = call float @dx.op.binary.f32(i32 36, float %2392, float %2393)  ; FMin(a,b)
  %2396 = fdiv fast float %2394, %2395
  %2397 = call float @dx.op.unary.f32(i32 28, float %2396)  ; Round_pi(value)
  %2398 = call float @dx.op.binary.f32(i32 36, float %2397, float 4.000000e+00)  ; FMin(a,b)
  %2399 = fmul fast float %2394, 8.192000e+03
  %2400 = fdiv fast float %2399, %2398
  %2401 = call float @dx.op.unary.f32(i32 23, float %2400)  ; Log(value)
  %2402 = fptoui float %2401 to i32
  %2403 = shl i32 %2402, 20
  %2404 = and i32 %2403, 15728640
  %2405 = and i32 %2109, -15728641
  %2406 = or i32 %2404, %2405
  br label %2407

; <label>:2407                                    ; preds = %2389, %2374
  %2408 = phi i32 [ %2406, %2389 ], [ %2109, %2374 ]
  %2409 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1553, %dx.types.Handle %1644, float %2375, float %2376, float undef, float undef, i32 0, i32 0, i32 undef, float %2381, float %2382, float undef, float %2383, float %2384, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2410 = extractvalue %dx.types.ResRet.f32 %2409, 0
  %2411 = extractvalue %dx.types.ResRet.f32 %2409, 1
  %2412 = extractvalue %dx.types.ResRet.f32 %2409, 2
  %2413 = extractvalue %dx.types.ResRet.f32 %2409, 3
  %2414 = fmul fast float %2411, 2.000000e+00
  %2415 = fmul fast float %2413, 2.000000e+00
  %2416 = fadd fast float %2414, -1.000000e+00
  %2417 = fadd fast float %2415, -1.000000e+00
  %2418 = fmul fast float %2416, %2416
  %2419 = fcmp fast ogt float %2416, 0.000000e+00
  %2420 = fsub fast float -0.000000e+00, %2418
  %2421 = select i1 %2419, float %2418, float %2420
  %2422 = fmul fast float %2417, %2417
  %2423 = fcmp fast ogt float %2417, 0.000000e+00
  %2424 = fsub fast float -0.000000e+00, %2422
  %2425 = select i1 %2423, float %2422, float %2424
  %2426 = fadd fast float %2421, %2425
  %2427 = fmul fast float %2426, 5.000000e-01
  %2428 = fsub fast float %2421, %2425
  %2429 = fmul fast float %2428, 5.000000e-01
  %2430 = call float @dx.op.unary.f32(i32 6, float %2427)  ; FAbs(value)
  %2431 = fsub fast float 1.000000e+00, %2430
  %2432 = call float @dx.op.unary.f32(i32 6, float %2429)  ; FAbs(value)
  %2433 = fsub fast float %2431, %2432
  %2434 = call float @dx.op.dot3.f32(i32 55, float %2427, float %2429, float %2433, float %2427, float %2429, float %2433)  ; Dot3(ax,ay,az,bx,by,bz)
  %2435 = call float @dx.op.unary.f32(i32 25, float %2434)  ; Rsqrt(value)
  %2436 = fmul fast float %2427, %2435
  %2437 = fmul fast float %2429, %2435
  %2438 = icmp ne i32 %1366, -1
  %2439 = and i32 %2408, 65535
  %2440 = icmp eq i32 %1366, %2439
  %2441 = and i1 %2438, %2440
  br i1 %2441, label %2442, label %2460

; <label>:2442                                    ; preds = %2407
  %2443 = call float @dx.op.dot2.f32(i32 54, float %2381, float %2382, float %2381, float %2382)  ; Dot2(ax,ay,bx,by)
  %2444 = call float @dx.op.dot2.f32(i32 54, float %2383, float %2384, float %2383, float %2384)  ; Dot2(ax,ay,bx,by)
  %2445 = call float @dx.op.unary.f32(i32 24, float %2443)  ; Sqrt(value)
  %2446 = call float @dx.op.unary.f32(i32 24, float %2444)  ; Sqrt(value)
  %2447 = call float @dx.op.binary.f32(i32 35, float %2445, float %2446)  ; FMax(a,b)
  %2448 = call float @dx.op.binary.f32(i32 36, float %2445, float %2446)  ; FMin(a,b)
  %2449 = fdiv fast float %2447, %2448
  %2450 = call float @dx.op.unary.f32(i32 28, float %2449)  ; Round_pi(value)
  %2451 = call float @dx.op.binary.f32(i32 36, float %2450, float 4.000000e+00)  ; FMin(a,b)
  %2452 = fmul fast float %2447, 8.192000e+03
  %2453 = fdiv fast float %2452, %2451
  %2454 = call float @dx.op.unary.f32(i32 23, float %2453)  ; Log(value)
  %2455 = fptoui float %2454 to i32
  %2456 = shl i32 %2455, 20
  %2457 = and i32 %2456, 15728640
  %2458 = and i32 %2408, -15728641
  %2459 = or i32 %2457, %2458
  br label %2460

; <label>:2460                                    ; preds = %2442, %2407
  %2461 = phi i32 [ %2459, %2442 ], [ %2408, %2407 ]
  %2462 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1543, %dx.types.Handle %1644, float %2375, float %2376, float undef, float undef, i32 0, i32 0, i32 undef, float %2381, float %2382, float undef, float %2383, float %2384, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2463 = extractvalue %dx.types.ResRet.f32 %2462, 0
  %2464 = extractvalue %dx.types.ResRet.f32 %2462, 1
  %2465 = extractvalue %dx.types.ResRet.f32 %2462, 2
  %2466 = extractvalue %dx.types.ResRet.f32 %2462, 3
  %2467 = fsub fast float 1.000000e+00, %2466
  br i1 %2361, label %2468, label %2471, !dx.controlflow.hints !85

; <label>:2468                                    ; preds = %2460
  %2469 = fsub fast float -0.000000e+00, %2437
  %2470 = fsub fast float -0.000000e+00, %2436
  br label %2471

; <label>:2471                                    ; preds = %2468, %2460
  %2472 = phi float [ %2469, %2468 ], [ %2436, %2460 ]
  %2473 = phi float [ %2470, %2468 ], [ %2437, %2460 ]
  %2474 = icmp ne i32 %1343, -1
  %2475 = and i32 %2461, 65535
  %2476 = icmp eq i32 %1343, %2475
  %2477 = and i1 %2474, %2476
  br i1 %2477, label %2478, label %2496

; <label>:2478                                    ; preds = %2471
  %2479 = call float @dx.op.dot2.f32(i32 54, float %1615, float %1616, float %1615, float %1616)  ; Dot2(ax,ay,bx,by)
  %2480 = call float @dx.op.dot2.f32(i32 54, float %1618, float %1619, float %1618, float %1619)  ; Dot2(ax,ay,bx,by)
  %2481 = call float @dx.op.unary.f32(i32 24, float %2479)  ; Sqrt(value)
  %2482 = call float @dx.op.unary.f32(i32 24, float %2480)  ; Sqrt(value)
  %2483 = call float @dx.op.binary.f32(i32 35, float %2481, float %2482)  ; FMax(a,b)
  %2484 = call float @dx.op.binary.f32(i32 36, float %2481, float %2482)  ; FMin(a,b)
  %2485 = fdiv fast float %2483, %2484
  %2486 = call float @dx.op.unary.f32(i32 28, float %2485)  ; Round_pi(value)
  %2487 = call float @dx.op.binary.f32(i32 36, float %2486, float 4.000000e+00)  ; FMin(a,b)
  %2488 = fmul fast float %2483, 8.192000e+03
  %2489 = fdiv fast float %2488, %2487
  %2490 = call float @dx.op.unary.f32(i32 23, float %2489)  ; Log(value)
  %2491 = fptoui float %2490 to i32
  %2492 = shl i32 %2491, 20
  %2493 = and i32 %2492, 15728640
  %2494 = and i32 %2461, -15728641
  %2495 = or i32 %2493, %2494
  br label %2496

; <label>:2496                                    ; preds = %2478, %2471
  %2497 = phi i32 [ %2495, %2478 ], [ %2461, %2471 ]
  %2498 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1433, %dx.types.Handle %1644, float %1607, float %1608, float undef, float undef, i32 0, i32 0, i32 undef, float %1615, float %1616, float undef, float %1618, float %1619, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2499 = extractvalue %dx.types.ResRet.f32 %2498, 0
  %2500 = extractvalue %dx.types.ResRet.f32 %2498, 1
  %2501 = extractvalue %dx.types.ResRet.f32 %2498, 2
  %2502 = fmul fast float %1296, 2.000000e+00
  %2503 = fsub fast float %1947, %2217
  %2504 = fmul fast float %2302, %2503
  %2505 = fadd fast float %2504, %2217
  %2506 = fadd fast float %2502, -1.000000e+00
  %2507 = fadd fast float %2506, %2505
  %2508 = fadd fast float %2506, %2217
  %2509 = fadd fast float %2508, %2504
  %2510 = call float @dx.op.unary.f32(i32 7, float %2507)  ; Saturate(value)
  %2511 = call float @dx.op.unary.f32(i32 7, float %2509)  ; Saturate(value)
  %2512 = fsub fast float %2060, %2510
  %2513 = fsub fast float %2060, %2511
  %2514 = call float @dx.op.unary.f32(i32 7, float %2512)  ; Saturate(value)
  %2515 = call float @dx.op.unary.f32(i32 7, float %2513)  ; Saturate(value)
  %2516 = fcmp fast ogt float %1296, 0.000000e+00
  br i1 %2516, label %2518, label %2517, !dx.controlflow.hints !91

; <label>:2517                                    ; preds = %2496
  br label %2518

; <label>:2518                                    ; preds = %2517, %2496
  %2519 = phi float [ %2060, %2517 ], [ %2514, %2496 ]
  %2520 = phi float [ %2060, %2517 ], [ %2515, %2496 ]
  %2521 = fcmp fast ogt float %1263, 0.000000e+00
  br i1 %2521, label %2522, label %2523, !dx.controlflow.hints !88

; <label>:2522                                    ; preds = %2518
  br label %2523

; <label>:2523                                    ; preds = %2522, %2518
  %2524 = phi float [ %1779, %2522 ], [ 0.000000e+00, %2518 ]
  %2525 = fcmp fast ogt float %1295, 0.000000e+00
  br i1 %2525, label %2527, label %2526, !dx.controlflow.hints !89

; <label>:2526                                    ; preds = %2523
  br label %2527

; <label>:2527                                    ; preds = %2526, %2523
  %2528 = phi float [ 1.000000e+00, %2526 ], [ %2519, %2523 ]
  %2529 = phi float [ 1.000000e+00, %2526 ], [ %2520, %2523 ]
  %2530 = call float @dx.op.unary.f32(i32 24, float %2111)  ; Sqrt(value)
  %2531 = call float @dx.op.unary.f32(i32 24, float %2112)  ; Sqrt(value)
  %2532 = call float @dx.op.unary.f32(i32 24, float %2113)  ; Sqrt(value)
  %2533 = fmul fast float %1290, 2.000000e+00
  %2534 = fsub fast float 1.000000e+00, %1293
  %2535 = fadd fast float %1294, 1.000000e+00
  %2536 = fmul fast float %2535, %2534
  %2537 = fsub fast float %1294, %2536
  %2538 = fcmp fast oeq float %1294, 0.000000e+00
  %2539 = select i1 %2538, float 0x3F1A36E2E0000000, float %1294
  br i1 %2144, label %2540, label %2568, !dx.controlflow.hints !90

; <label>:2540                                    ; preds = %2527
  %2541 = fmul fast float %2528, %2524
  %2542 = fmul fast float %2529, %2524
  %2543 = fmul fast float %2529, %2524
  %2544 = fadd fast float %2537, %2541
  %2545 = fadd fast float %2537, %2542
  %2546 = fadd fast float %2537, %2543
  %2547 = call float @dx.op.unary.f32(i32 7, float %2544)  ; Saturate(value)
  %2548 = call float @dx.op.unary.f32(i32 7, float %2545)  ; Saturate(value)
  %2549 = call float @dx.op.unary.f32(i32 7, float %2546)  ; Saturate(value)
  %2550 = fdiv fast float %2547, %2539
  %2551 = call float @dx.op.unary.f32(i32 7, float %2550)  ; Saturate(value)
  %2552 = fmul fast float %2551, 2.000000e+00
  %2553 = fsub fast float 3.000000e+00, %2552
  %2554 = fmul fast float %2551, %2551
  %2555 = fmul fast float %2554, %2553
  %2556 = fdiv fast float %2548, %2539
  %2557 = call float @dx.op.unary.f32(i32 7, float %2556)  ; Saturate(value)
  %2558 = fmul fast float %2557, 2.000000e+00
  %2559 = fsub fast float 3.000000e+00, %2558
  %2560 = fmul fast float %2557, %2557
  %2561 = fmul fast float %2560, %2559
  %2562 = fdiv fast float %2549, %2539
  %2563 = call float @dx.op.unary.f32(i32 7, float %2562)  ; Saturate(value)
  %2564 = fmul fast float %2563, 2.000000e+00
  %2565 = fsub fast float 3.000000e+00, %2564
  %2566 = fmul fast float %2563, %2563
  %2567 = fmul fast float %2566, %2565
  br label %2596

; <label>:2568                                    ; preds = %2527
  %2569 = fadd fast float %2537, %2528
  %2570 = fadd fast float %2537, %2529
  %2571 = fadd fast float %2537, %2529
  %2572 = call float @dx.op.unary.f32(i32 7, float %2569)  ; Saturate(value)
  %2573 = call float @dx.op.unary.f32(i32 7, float %2570)  ; Saturate(value)
  %2574 = call float @dx.op.unary.f32(i32 7, float %2571)  ; Saturate(value)
  %2575 = fdiv fast float %2572, %2539
  %2576 = call float @dx.op.unary.f32(i32 7, float %2575)  ; Saturate(value)
  %2577 = fmul fast float %2576, 2.000000e+00
  %2578 = fsub fast float 3.000000e+00, %2577
  %2579 = fdiv fast float %2573, %2539
  %2580 = call float @dx.op.unary.f32(i32 7, float %2579)  ; Saturate(value)
  %2581 = fmul fast float %2580, 2.000000e+00
  %2582 = fsub fast float 3.000000e+00, %2581
  %2583 = fdiv fast float %2574, %2539
  %2584 = call float @dx.op.unary.f32(i32 7, float %2583)  ; Saturate(value)
  %2585 = fmul fast float %2584, 2.000000e+00
  %2586 = fsub fast float 3.000000e+00, %2585
  %2587 = fmul fast float %2576, %2576
  %2588 = fmul fast float %2587, %2524
  %2589 = fmul fast float %2588, %2578
  %2590 = fmul fast float %2580, %2580
  %2591 = fmul fast float %2590, %2524
  %2592 = fmul fast float %2591, %2582
  %2593 = fmul fast float %2584, %2584
  %2594 = fmul fast float %2593, %2524
  %2595 = fmul fast float %2594, %2586
  br label %2596

; <label>:2596                                    ; preds = %2568, %2540
  %2597 = phi float [ %2555, %2540 ], [ %2589, %2568 ]
  %2598 = phi float [ %2561, %2540 ], [ %2592, %2568 ]
  %2599 = phi float [ %2567, %2540 ], [ %2595, %2568 ]
  %2600 = fmul fast float %2533, %2058
  %2601 = fmul fast float %1291, 2.000000e+00
  %2602 = fmul fast float %1292, 2.000000e+00
  %2603 = fmul fast float %1170, 2.000000e+00
  %2604 = fmul fast float %2603, %2530
  %2605 = fmul fast float %1171, 2.000000e+00
  %2606 = fmul fast float %2605, %2531
  %2607 = fmul fast float %1172, 2.000000e+00
  %2608 = fmul fast float %2607, %2532
  %2609 = fcmp fast ogt float %1298, 0.000000e+00
  br i1 %2609, label %2611, label %2610, !dx.controlflow.hints !92

; <label>:2610                                    ; preds = %2596
  br label %2611

; <label>:2611                                    ; preds = %2610, %2596
  %2612 = phi float [ 0.000000e+00, %2610 ], [ %2355, %2596 ]
  %2613 = phi float [ 0.000000e+00, %2610 ], [ %2356, %2596 ]
  %2614 = phi float [ 1.000000e+00, %2610 ], [ %2357, %2596 ]
  %2615 = fmul fast float %2601, %2115
  %2616 = fmul fast float %2604, %2604
  %2617 = fmul fast float %2606, %2606
  %2618 = fmul fast float %2608, %2608
  %2619 = fmul fast float %2120, %2602
  %2620 = fmul fast float %2121, %2602
  %2621 = fadd fast float %2612, %2619
  %2622 = fadd fast float %2613, %2620
  %2623 = call float @dx.op.dot3.f32(i32 55, float %2621, float %2622, float %2614, float %2621, float %2622, float %2614)  ; Dot3(ax,ay,az,bx,by,bz)
  %2624 = call float @dx.op.unary.f32(i32 25, float %2623)  ; Rsqrt(value)
  %2625 = fmul fast float %2624, %2621
  %2626 = fmul fast float %2624, %2622
  %2627 = fmul fast float %2624, %2614
  %2628 = fsub fast float %2600, %2336
  %2629 = fmul fast float %2628, %1198
  %2630 = fmul fast float %2629, %2597
  %2631 = fadd fast float %2630, %2336
  %2632 = fsub fast float %2616, %2346
  %2633 = fsub fast float %2617, %2347
  %2634 = fsub fast float %2618, %2348
  %2635 = fmul fast float %2632, %1173
  %2636 = fmul fast float %2635, %2597
  %2637 = fmul fast float %2633, %1173
  %2638 = fmul fast float %2637, %2598
  %2639 = fmul fast float %2634, %1173
  %2640 = fmul fast float %2639, %2599
  %2641 = fadd fast float %2636, %2346
  %2642 = fadd fast float %2638, %2347
  %2643 = fadd fast float %2640, %2348
  %2644 = fsub fast float %2625, %2355
  %2645 = fsub fast float %2626, %2356
  %2646 = fsub fast float %2627, %2357
  %2647 = fmul fast float %2644, %2597
  %2648 = fmul fast float %2645, %2598
  %2649 = fmul fast float %2646, %2599
  %2650 = fadd fast float %2647, %2355
  %2651 = fadd fast float %2648, %2356
  %2652 = fadd fast float %2649, %2357
  %2653 = fsub fast float %2615, %2360
  %2654 = fmul fast float %2597, %2653
  %2655 = fadd fast float %2654, %2360
  %2656 = fsub fast float 1.000000e+00, %2128
  %2657 = uitofp i32 %114 to float
  %2658 = fptoui float %2657 to i32
  %2659 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %2660 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2659, i32 %2658, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2661 = extractvalue %dx.types.ResRet.i32 %2660, 0
  %2662 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2663 = extractvalue %dx.types.CBufRet.f32 %2662, 2
  %2664 = fptoui float %2663 to i32
  %2665 = icmp eq i32 %2661, 0
  %2666 = icmp uge i32 %2661, %2664
  %2667 = or i1 %2665, %2666
  br i1 %2667, label %2674, label %2668

; <label>:2668                                    ; preds = %2611
  %2669 = extractvalue %dx.types.CBufRet.f32 %2662, 1
  %2670 = fptosi float %2669 to i32
  %2671 = shl i32 %2661, 2
  %2672 = mul i32 %2671, %2670
  %2673 = uitofp i32 %2672 to float
  br label %2674

; <label>:2674                                    ; preds = %2668, %2611
  %2675 = phi float [ %2673, %2668 ], [ 0.000000e+00, %2611 ]
  %2676 = call float @dx.op.binary.f32(i32 35, float %2172, float %2302)  ; FMax(a,b)
  %2677 = call float @dx.op.binary.f32(i32 35, float %2172, float %2303)  ; FMax(a,b)
  %2678 = call float @dx.op.binary.f32(i32 35, float %2172, float %2304)  ; FMax(a,b)
  %2679 = call float @dx.op.binary.f32(i32 35, float %2597, float 0.000000e+00)  ; FMax(a,b)
  %2680 = call float @dx.op.binary.f32(i32 35, float %2598, float 0.000000e+00)  ; FMax(a,b)
  %2681 = call float @dx.op.binary.f32(i32 35, float %2599, float 0.000000e+00)  ; FMax(a,b)
  %2682 = call float @dx.op.binary.f32(i32 35, float %2679, float %2676)  ; FMax(a,b)
  %2683 = call float @dx.op.binary.f32(i32 35, float %2680, float %2677)  ; FMax(a,b)
  %2684 = call float @dx.op.binary.f32(i32 35, float %2681, float %2678)  ; FMax(a,b)
  %2685 = fmul fast float %2656, %1223
  %2686 = fmul fast float %1740, 2.000000e+00
  %2687 = fmul fast float %2686, %2631
  %2688 = select i1 %2122, float %2687, float %2631
  %2689 = fsub fast float %2688, %1740
  %2690 = fmul fast float %2682, %2689
  %2691 = fadd fast float %2690, %1740
  %2692 = fmul fast float %1218, 2.000000e+00
  %2693 = fmul fast float %2692, %2655
  %2694 = select i1 %2122, float %2693, float %2655
  %2695 = fsub fast float %2694, %1218
  %2696 = fmul fast float %2682, %2695
  %2697 = fadd fast float %2696, %1218
  %2698 = fmul fast float %1704, 2.000000e+00
  %2699 = fmul fast float %2698, %2641
  %2700 = fmul fast float %1705, 2.000000e+00
  %2701 = fmul fast float %2700, %2642
  %2702 = fmul fast float %1706, 2.000000e+00
  %2703 = fmul fast float %2702, %2643
  %2704 = select i1 %2122, float %2699, float %2641
  %2705 = select i1 %2122, float %2701, float %2642
  %2706 = select i1 %2122, float %2703, float %2643
  %2707 = fsub fast float %2704, %1704
  %2708 = fsub fast float %2705, %1705
  %2709 = fsub fast float %2706, %1706
  %2710 = fmul fast float %2682, %2707
  %2711 = fmul fast float %2683, %2708
  %2712 = fmul fast float %2684, %2709
  %2713 = fadd fast float %2710, %1704
  %2714 = fadd fast float %2711, %1705
  %2715 = fadd fast float %2712, %1706
  %2716 = fmul fast float %1308, 2.000000e+00
  %2717 = fsub fast float %2060, %2505
  %2718 = fmul fast float %2597, %2717
  %2719 = fadd fast float %2716, -1.000000e+00
  %2720 = fadd fast float %2719, %2505
  %2721 = fadd fast float %2720, %2718
  %2722 = call float @dx.op.unary.f32(i32 7, float %2721)  ; Saturate(value)
  %2723 = fsub fast float %2412, %2722
  %2724 = call float @dx.op.unary.f32(i32 7, float %2723)  ; Saturate(value)
  %2725 = fcmp fast ogt float %1308, 0.000000e+00
  br i1 %2725, label %2727, label %2726, !dx.controlflow.hints !91

; <label>:2726                                    ; preds = %2674
  br label %2727

; <label>:2727                                    ; preds = %2726, %2674
  %2728 = phi float [ %2412, %2726 ], [ %2724, %2674 ]
  %2729 = fcmp fast ogt float %1264, 0.000000e+00
  br i1 %2729, label %2730, label %2731, !dx.controlflow.hints !88

; <label>:2730                                    ; preds = %2727
  br label %2731

; <label>:2731                                    ; preds = %2730, %2727
  %2732 = phi float [ %1780, %2730 ], [ 0.000000e+00, %2727 ]
  %2733 = fcmp fast ogt float %1307, 0.000000e+00
  br i1 %2733, label %2735, label %2734, !dx.controlflow.hints !89

; <label>:2734                                    ; preds = %2731
  br label %2735

; <label>:2735                                    ; preds = %2734, %2731
  %2736 = phi float [ 1.000000e+00, %2734 ], [ %2728, %2731 ]
  %2737 = call float @dx.op.unary.f32(i32 24, float %2463)  ; Sqrt(value)
  %2738 = call float @dx.op.unary.f32(i32 24, float %2464)  ; Sqrt(value)
  %2739 = call float @dx.op.unary.f32(i32 24, float %2465)  ; Sqrt(value)
  %2740 = fmul fast float %1302, 2.000000e+00
  %2741 = fsub fast float 1.000000e+00, %1305
  %2742 = fadd fast float %1306, 1.000000e+00
  %2743 = fmul fast float %2742, %2741
  %2744 = fsub fast float %1306, %2743
  %2745 = fcmp fast oeq float %1306, 0.000000e+00
  %2746 = select i1 %2745, float 0x3F1A36E2E0000000, float %1306
  br i1 %2144, label %2747, label %2784, !dx.controlflow.hints !90

; <label>:2747                                    ; preds = %2735
  %2748 = fmul fast float %2736, %2732
  %2749 = fmul fast float %2736, %2732
  %2750 = fmul fast float %2736, %2732
  %2751 = fmul fast float %2736, %2732
  %2752 = fadd fast float %2744, %2748
  %2753 = fadd fast float %2744, %2749
  %2754 = fadd fast float %2744, %2750
  %2755 = fadd fast float %2744, %2751
  %2756 = call float @dx.op.unary.f32(i32 7, float %2752)  ; Saturate(value)
  %2757 = call float @dx.op.unary.f32(i32 7, float %2753)  ; Saturate(value)
  %2758 = call float @dx.op.unary.f32(i32 7, float %2754)  ; Saturate(value)
  %2759 = call float @dx.op.unary.f32(i32 7, float %2755)  ; Saturate(value)
  %2760 = fdiv fast float %2756, %2746
  %2761 = call float @dx.op.unary.f32(i32 7, float %2760)  ; Saturate(value)
  %2762 = fmul fast float %2761, 2.000000e+00
  %2763 = fsub fast float 3.000000e+00, %2762
  %2764 = fmul fast float %2761, %2761
  %2765 = fmul fast float %2764, %2763
  %2766 = fdiv fast float %2757, %2746
  %2767 = call float @dx.op.unary.f32(i32 7, float %2766)  ; Saturate(value)
  %2768 = fmul fast float %2767, 2.000000e+00
  %2769 = fsub fast float 3.000000e+00, %2768
  %2770 = fmul fast float %2767, %2767
  %2771 = fmul fast float %2770, %2769
  %2772 = fdiv fast float %2758, %2746
  %2773 = call float @dx.op.unary.f32(i32 7, float %2772)  ; Saturate(value)
  %2774 = fmul fast float %2773, 2.000000e+00
  %2775 = fsub fast float 3.000000e+00, %2774
  %2776 = fmul fast float %2773, %2773
  %2777 = fmul fast float %2776, %2775
  %2778 = fdiv fast float %2759, %2746
  %2779 = call float @dx.op.unary.f32(i32 7, float %2778)  ; Saturate(value)
  %2780 = fmul fast float %2779, 2.000000e+00
  %2781 = fsub fast float 3.000000e+00, %2780
  %2782 = fmul fast float %2779, %2779
  %2783 = fmul fast float %2782, %2781
  br label %2821

; <label>:2784                                    ; preds = %2735
  %2785 = fadd fast float %2744, %2736
  %2786 = fadd fast float %2744, %2736
  %2787 = fadd fast float %2744, %2736
  %2788 = fadd fast float %2744, %2736
  %2789 = call float @dx.op.unary.f32(i32 7, float %2785)  ; Saturate(value)
  %2790 = call float @dx.op.unary.f32(i32 7, float %2786)  ; Saturate(value)
  %2791 = call float @dx.op.unary.f32(i32 7, float %2787)  ; Saturate(value)
  %2792 = call float @dx.op.unary.f32(i32 7, float %2788)  ; Saturate(value)
  %2793 = fdiv fast float %2789, %2746
  %2794 = call float @dx.op.unary.f32(i32 7, float %2793)  ; Saturate(value)
  %2795 = fmul fast float %2794, 2.000000e+00
  %2796 = fsub fast float 3.000000e+00, %2795
  %2797 = fdiv fast float %2790, %2746
  %2798 = call float @dx.op.unary.f32(i32 7, float %2797)  ; Saturate(value)
  %2799 = fmul fast float %2798, 2.000000e+00
  %2800 = fsub fast float 3.000000e+00, %2799
  %2801 = fdiv fast float %2791, %2746
  %2802 = call float @dx.op.unary.f32(i32 7, float %2801)  ; Saturate(value)
  %2803 = fmul fast float %2802, 2.000000e+00
  %2804 = fsub fast float 3.000000e+00, %2803
  %2805 = fdiv fast float %2792, %2746
  %2806 = call float @dx.op.unary.f32(i32 7, float %2805)  ; Saturate(value)
  %2807 = fmul fast float %2806, 2.000000e+00
  %2808 = fsub fast float 3.000000e+00, %2807
  %2809 = fmul fast float %2794, %2794
  %2810 = fmul fast float %2809, %2732
  %2811 = fmul fast float %2810, %2796
  %2812 = fmul fast float %2798, %2798
  %2813 = fmul fast float %2812, %2732
  %2814 = fmul fast float %2813, %2800
  %2815 = fmul fast float %2802, %2802
  %2816 = fmul fast float %2815, %2732
  %2817 = fmul fast float %2816, %2804
  %2818 = fmul fast float %2806, %2806
  %2819 = fmul fast float %2818, %2732
  %2820 = fmul fast float %2819, %2808
  br label %2821

; <label>:2821                                    ; preds = %2784, %2747
  %2822 = phi float [ %2765, %2747 ], [ %2811, %2784 ]
  %2823 = phi float [ %2771, %2747 ], [ %2814, %2784 ]
  %2824 = phi float [ %2777, %2747 ], [ %2817, %2784 ]
  %2825 = phi float [ %2783, %2747 ], [ %2820, %2784 ]
  %2826 = fmul fast float %2740, %2410
  %2827 = fmul fast float %1303, 2.000000e+00
  %2828 = fmul fast float %1304, 2.000000e+00
  %2829 = fmul fast float %1178, 2.000000e+00
  %2830 = fmul fast float %2829, %2737
  %2831 = fmul fast float %1179, 2.000000e+00
  %2832 = fmul fast float %2831, %2738
  %2833 = fmul fast float %1180, 2.000000e+00
  %2834 = fmul fast float %2833, %2739
  %2835 = fcmp fast ogt float %1310, 0.000000e+00
  br i1 %2835, label %2837, label %2836, !dx.controlflow.hints !92

; <label>:2836                                    ; preds = %2821
  br label %2837

; <label>:2837                                    ; preds = %2836, %2821
  %2838 = phi float [ 0.000000e+00, %2836 ], [ %2650, %2821 ]
  %2839 = phi float [ 0.000000e+00, %2836 ], [ %2651, %2821 ]
  %2840 = phi float [ 1.000000e+00, %2836 ], [ %2652, %2821 ]
  %2841 = fmul fast float %2827, %2467
  %2842 = fmul fast float %2830, %2830
  %2843 = fmul fast float %2832, %2832
  %2844 = fmul fast float %2834, %2834
  %2845 = fmul fast float %2472, %2828
  %2846 = fmul fast float %2473, %2828
  %2847 = fadd fast float %2838, %2845
  %2848 = fadd fast float %2839, %2846
  %2849 = call float @dx.op.dot3.f32(i32 55, float %2847, float %2848, float %2840, float %2847, float %2848, float %2840)  ; Dot3(ax,ay,az,bx,by,bz)
  %2850 = call float @dx.op.unary.f32(i32 25, float %2849)  ; Rsqrt(value)
  %2851 = fmul fast float %2850, %2847
  %2852 = fmul fast float %2850, %2848
  %2853 = fsub fast float %2826, %2691
  %2854 = fmul fast float %2853, %1199
  %2855 = fmul fast float %2854, %2822
  %2856 = fadd fast float %2855, %2691
  %2857 = fsub fast float %2842, %2713
  %2858 = fsub fast float %2843, %2714
  %2859 = fsub fast float %2844, %2715
  %2860 = fmul fast float %2857, %1181
  %2861 = fmul fast float %2860, %2822
  %2862 = fmul fast float %2858, %1181
  %2863 = fmul fast float %2862, %2823
  %2864 = fmul fast float %2859, %1181
  %2865 = fmul fast float %2864, %2824
  %2866 = fadd fast float %2861, %2713
  %2867 = fadd fast float %2863, %2714
  %2868 = fadd fast float %2865, %2715
  %2869 = fsub fast float %2851, %2650
  %2870 = fsub fast float %2852, %2651
  %2871 = fmul fast float %2869, %2822
  %2872 = fmul fast float %2870, %2823
  %2873 = fadd fast float %2871, %2650
  %2874 = fadd fast float %2872, %2651
  %2875 = fsub fast float %2841, %2697
  %2876 = fmul fast float %2822, %2875
  %2877 = fadd fast float %2876, %2697
  %2878 = fsub fast float 1.000000e+00, %1261
  %2879 = fsub fast float 1.000000e+00, %1262
  %2880 = fsub fast float 1.000000e+00, %1263
  %2881 = fsub fast float 1.000000e+00, %1264
  %2882 = fcmp fast oeq float %2675, 0.000000e+00
  br i1 %2882, label %2898, label %2883

; <label>:2883                                    ; preds = %2837
  %2884 = fadd fast float %2675, 8.000000e+00
  %2885 = fptoui float %2884 to i32
  %2886 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1599, i32 %2885, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2887 = extractvalue %dx.types.ResRet.i32 %2886, 0
  %2888 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %2889 = extractvalue %dx.types.CBufRet.f32 %2888, 2
  %2890 = fptoui float %2889 to i32
  %2891 = icmp ult i32 %2887, %2890
  br i1 %2891, label %2892, label %2898

; <label>:2892                                    ; preds = %2883
  %2893 = extractvalue %dx.types.CBufRet.f32 %2888, 1
  %2894 = fptoui float %2893 to i32
  %2895 = shl i32 %2887, 2
  %2896 = mul i32 %2895, %2894
  %2897 = uitofp i32 %2896 to float
  br label %2898

; <label>:2898                                    ; preds = %2892, %2883, %2837
  %2899 = phi float [ 0.000000e+00, %2837 ], [ %2897, %2892 ], [ 0.000000e+00, %2883 ]
  %2900 = call float @dx.op.binary.f32(i32 35, float %1274, float %2878)  ; FMax(a,b)
  %2901 = call float @dx.op.binary.f32(i32 35, float %1285, float %2879)  ; FMax(a,b)
  %2902 = call float @dx.op.binary.f32(i32 35, float %1297, float %2880)  ; FMax(a,b)
  %2903 = call float @dx.op.binary.f32(i32 35, float %1309, float %2881)  ; FMax(a,b)
  %2904 = fadd fast float %2900, -1.000000e+00
  %2905 = fmul fast float %2904, %2172
  %2906 = fadd fast float %2905, 1.000000e+00
  %2907 = fsub fast float %2901, %2906
  %2908 = fmul fast float %2907, %2303
  %2909 = fadd fast float %2908, %2906
  %2910 = fsub fast float %2902, %2909
  %2911 = fmul fast float %2910, %2599
  %2912 = fadd fast float %2911, %2909
  %2913 = fsub fast float %2903, %2912
  %2914 = fmul fast float %2913, %2825
  %2915 = fadd fast float %2914, %2912
  %2916 = fadd fast float %1703, -1.000000e+00
  %2917 = fmul fast float %2915, %1701
  %2918 = fmul fast float %2915, %1702
  %2919 = fmul fast float %2915, %2916
  %2920 = fadd fast float %2919, 1.000000e+00
  %2921 = call float @dx.op.dot3.f32(i32 55, float %2917, float %2918, float %2920, float %2917, float %2918, float %2920)  ; Dot3(ax,ay,az,bx,by,bz)
  %2922 = call float @dx.op.unary.f32(i32 25, float %2921)  ; Rsqrt(value)
  %2923 = fmul fast float %2917, %2922
  %2924 = fmul fast float %2918, %2922
  %2925 = fmul fast float %2920, %2922
  %2926 = fmul fast float %2915, %2685
  %2927 = fadd fast float %2873, %2923
  %2928 = fadd fast float %2874, %2924
  %2929 = call float @dx.op.dot4.f32(i32 56, float %2927, float %2928, float %2925, float 0.000000e+00, float %2927, float %2928, float %2925, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %2930 = call float @dx.op.unary.f32(i32 25, float %2929)  ; Rsqrt(value)
  %2931 = fmul fast float %2927, %2930
  %2932 = fmul fast float %2928, %2930
  %2933 = fmul fast float %2925, %2930
  %2934 = fcmp fast oeq float %2899, 0.000000e+00
  br i1 %2934, label %2944, label %2935

; <label>:2935                                    ; preds = %2898
  %2936 = fadd fast float %2899, 2.400000e+01
  %2937 = fptoui float %2936 to i32
  %2938 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1597, i32 %2937, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2939 = extractvalue %dx.types.ResRet.i32 %2938, 0
  %2940 = lshr i32 %2939, 16
  %2941 = and i32 %2940, 255
  %2942 = uitofp i32 %2941 to float
  %2943 = fmul fast float %2942, 0x3F70101020000000
  br label %2944

; <label>:2944                                    ; preds = %2935, %2898
  %2945 = phi float [ 1.000000e+00, %2898 ], [ %2943, %2935 ]
  %2946 = icmp ne i32 %1344, -1
  %2947 = and i32 %2497, 65535
  %2948 = icmp eq i32 %1344, %2947
  %2949 = and i1 %2946, %2948
  br i1 %2949, label %2950, label %2968

; <label>:2950                                    ; preds = %2944
  %2951 = call float @dx.op.dot2.f32(i32 54, float %1615, float %1616, float %1615, float %1616)  ; Dot2(ax,ay,bx,by)
  %2952 = call float @dx.op.dot2.f32(i32 54, float %1618, float %1619, float %1618, float %1619)  ; Dot2(ax,ay,bx,by)
  %2953 = call float @dx.op.unary.f32(i32 24, float %2951)  ; Sqrt(value)
  %2954 = call float @dx.op.unary.f32(i32 24, float %2952)  ; Sqrt(value)
  %2955 = call float @dx.op.binary.f32(i32 35, float %2953, float %2954)  ; FMax(a,b)
  %2956 = call float @dx.op.binary.f32(i32 36, float %2953, float %2954)  ; FMin(a,b)
  %2957 = fdiv fast float %2955, %2956
  %2958 = call float @dx.op.unary.f32(i32 28, float %2957)  ; Round_pi(value)
  %2959 = call float @dx.op.binary.f32(i32 36, float %2958, float 4.000000e+00)  ; FMin(a,b)
  %2960 = fmul fast float %2955, 8.192000e+03
  %2961 = fdiv fast float %2960, %2959
  %2962 = call float @dx.op.unary.f32(i32 23, float %2961)  ; Log(value)
  %2963 = fptoui float %2962 to i32
  %2964 = shl i32 %2963, 20
  %2965 = and i32 %2964, 15728640
  %2966 = and i32 %2497, -15728641
  %2967 = or i32 %2965, %2966
  br label %2968

; <label>:2968                                    ; preds = %2950, %2944
  %2969 = phi i32 [ %2967, %2950 ], [ %2497, %2944 ]
  %2970 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1443, %dx.types.Handle %1644, float %1607, float %1608, float undef, float undef, i32 0, i32 0, i32 undef, float %1615, float %1616, float undef, float %1618, float %1619, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2971 = extractvalue %dx.types.ResRet.f32 %2970, 0
  %2972 = extractvalue %dx.types.ResRet.f32 %2970, 1
  %2973 = extractvalue %dx.types.ResRet.f32 %2970, 2
  %2974 = extractvalue %dx.types.ResRet.f32 %2970, 3
  %2975 = fcmp fast ogt float %1257, 0.000000e+00
  %2976 = select i1 %2975, float %2866, float %1704
  %2977 = select i1 %2975, float %2867, float %1705
  %2978 = select i1 %2975, float %2868, float %1706
  %2979 = select i1 %2975, float %2931, float %1701
  %2980 = select i1 %2975, float %2932, float %1702
  %2981 = select i1 %2975, float %2933, float %1703
  %2982 = fmul fast float %2945, %1232
  %2983 = call float @dx.op.unary.f32(i32 21, float %1231)  ; Exp(value)
  %2984 = fmul fast float %2499, %1136
  %2985 = fmul fast float %2984, %2982
  %2986 = fmul fast float %2985, %2983
  %2987 = fmul fast float %2500, %1137
  %2988 = fmul fast float %2987, %2982
  %2989 = fmul fast float %2988, %2983
  %2990 = fmul fast float %2501, %1138
  %2991 = fmul fast float %2990, %2982
  %2992 = fmul fast float %2991, %2983
  %2993 = fcmp fast ogt float %1233, 0.000000e+00
  br i1 %2993, label %2994, label %3033

; <label>:2994                                    ; preds = %2968
  %2995 = call float @dx.op.binary.f32(i32 35, float %1234, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %2996 = call float @dx.op.unary.f32(i32 23, float %2995)  ; Log(value)
  %2997 = fmul fast float %2996, 3.000000e+00
  %2998 = call float @dx.op.unary.f32(i32 21, float %2997)  ; Exp(value)
  %2999 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3000 = extractvalue %dx.types.CBufRet.f32 %2999, 0
  %3001 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3002 = extractvalue %dx.types.CBufRet.f32 %3001, 1
  %3003 = fmul fast float %3002, %3000
  %3004 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %53, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3005 = extractvalue %dx.types.CBufRet.i32 %3004, 1
  %3006 = icmp eq i32 %3005, 0
  br i1 %3006, label %3012, label %3007

; <label>:3007                                    ; preds = %2994
  %3008 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3009 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3008, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3010 = extractvalue %dx.types.ResRet.i32 %3009, 0
  %3011 = bitcast i32 %3010 to float
  br label %3012

; <label>:3012                                    ; preds = %3007, %2994
  %3013 = phi float [ %3011, %3007 ], [ 1.000000e+00, %2994 ]
  %3014 = fmul fast float %3003, %3013
  %3015 = extractvalue %dx.types.CBufRet.f32 %3001, 0
  %3016 = fmul fast float %3014, %3015
  %3017 = fdiv fast float %2986, %3016
  %3018 = fdiv fast float %2989, %3016
  %3019 = fdiv fast float %2992, %3016
  %3020 = call float @dx.op.binary.f32(i32 35, float %3017, float 0.000000e+00)  ; FMax(a,b)
  %3021 = call float @dx.op.binary.f32(i32 35, float %3018, float 0.000000e+00)  ; FMax(a,b)
  %3022 = call float @dx.op.binary.f32(i32 35, float %3019, float 0.000000e+00)  ; FMax(a,b)
  %3023 = fmul fast float %2998, %2998
  %3024 = fsub fast float %3020, %2986
  %3025 = fsub fast float %3021, %2989
  %3026 = fsub fast float %3022, %2992
  %3027 = fmul fast float %3024, %3023
  %3028 = fmul fast float %3025, %3023
  %3029 = fmul fast float %3026, %3023
  %3030 = fadd fast float %3027, %2986
  %3031 = fadd fast float %3028, %2989
  %3032 = fadd fast float %3029, %2992
  br label %3033

; <label>:3033                                    ; preds = %3012, %2968
  %3034 = phi float [ %3030, %3012 ], [ %2986, %2968 ]
  %3035 = phi float [ %3031, %3012 ], [ %2989, %2968 ]
  %3036 = phi float [ %3032, %3012 ], [ %2992, %2968 ]
  %3037 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %3038 = extractvalue %dx.types.CBufRet.f32 %3037, 0
  %3039 = fcmp fast ogt float %1251, 0.000000e+00
  %3040 = select i1 %3039, float %2657, float 0.000000e+00
  %3041 = fmul fast float %3038, 0x3F50624DE0000000
  %3042 = fadd fast float %3041, %3040
  %3043 = fmul fast float %3042, %1247
  %3044 = fcmp fast une float %1245, 1.000000e+00
  br i1 %3044, label %3045, label %3060

; <label>:3045                                    ; preds = %3033
  %3046 = fcmp fast une float %1248, 0.000000e+00
  %3047 = fadd fast float %3043, %2973
  %3048 = fmul fast float %3047, %1250
  %3049 = select i1 %3046, float %3048, float %3043
  %3050 = call float @dx.op.unary.f32(i32 13, float %3049)  ; Sin(value)
  %3051 = fmul fast float %3050, 5.000000e-01
  %3052 = fadd fast float %3051, 5.000000e-01
  %3053 = fadd fast float %1245, -1.000000e+00
  %3054 = fmul fast float %3052, %3053
  %3055 = fadd fast float %3054, 1.000000e+00
  %3056 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %3055)  ; FMax(a,b)
  %3057 = fmul fast float %3056, %3034
  %3058 = fmul fast float %3056, %3035
  %3059 = fmul fast float %3056, %3036
  br label %3060

; <label>:3060                                    ; preds = %3045, %3033
  %3061 = phi float [ %3057, %3045 ], [ %3034, %3033 ]
  %3062 = phi float [ %3058, %3045 ], [ %3035, %3033 ]
  %3063 = phi float [ %3059, %3045 ], [ %3036, %3033 ]
  %3064 = fcmp fast une float %1193, 0.000000e+00
  br i1 %3064, label %3065, label %3074

; <label>:3065                                    ; preds = %3060
  %3066 = fadd fast float %2973, %1253
  %3067 = call float @dx.op.binary.f32(i32 35, float %1254, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3068 = fdiv fast float %3066, %3067
  %3069 = call float @dx.op.unary.f32(i32 12, float %3068)  ; Cos(value)
  %3070 = fmul fast float %3069, 5.000000e-01
  %3071 = fadd fast float %3070, 5.000000e-01
  %3072 = fmul fast float %3071, %3071
  %3073 = fmul fast float %3072, %3071
  br label %3090

; <label>:3074                                    ; preds = %3060
  %3075 = fadd fast float %1254, 1.000000e+00
  %3076 = fsub fast float 1.000000e+00, %1253
  %3077 = fmul fast float %3075, %3076
  %3078 = fsub fast float %1254, %3077
  %3079 = fadd fast float %3078, %2973
  %3080 = call float @dx.op.unary.f32(i32 7, float %3079)  ; Saturate(value)
  %3081 = fdiv fast float %3080, %1254
  %3082 = call float @dx.op.unary.f32(i32 7, float %3081)  ; Saturate(value)
  %3083 = fmul fast float %3082, 2.000000e+00
  %3084 = fsub fast float 3.000000e+00, %3083
  %3085 = fmul fast float %3082, %3082
  %3086 = fmul fast float %3085, %3084
  %3087 = fsub fast float 1.000000e+00, %3086
  %3088 = fmul fast float %3086, 4.000000e+00
  %3089 = fmul fast float %3088, %3087
  br label %3090

; <label>:3090                                    ; preds = %3074, %3065
  %3091 = phi float [ %3073, %3065 ], [ %3089, %3074 ]
  %3092 = fmul fast float %3091, %3034
  %3093 = fmul fast float %3091, %3035
  %3094 = fmul fast float %3091, %3036
  %3095 = fcmp fast ogt float %1252, 0.000000e+00
  %3096 = select i1 %3095, float %3092, float %3061
  %3097 = select i1 %3095, float %3093, float %3062
  %3098 = select i1 %3095, float %3094, float %3063
  %3099 = fcmp fast ogt float %1192, 0.000000e+00
  br i1 %3099, label %3100, label %3120

; <label>:3100                                    ; preds = %3090
  %3101 = fcmp fast oeq float %1192, 0.000000e+00
  %3102 = select i1 %3101, float 0x3F1A36E2E0000000, float %1192
  %3103 = fdiv fast float %2973, %3102
  %3104 = call float @dx.op.unary.f32(i32 7, float %3103)  ; Saturate(value)
  %3105 = fmul fast float %3104, 2.000000e+00
  %3106 = fsub fast float 3.000000e+00, %3105
  %3107 = fsub fast float %3034, %3096
  %3108 = fsub fast float %3035, %3097
  %3109 = fsub fast float %3036, %3098
  %3110 = fmul fast float %3104, %3104
  %3111 = fmul fast float %3110, %3107
  %3112 = fmul fast float %3111, %3106
  %3113 = fmul fast float %3110, %3108
  %3114 = fmul fast float %3113, %3106
  %3115 = fmul fast float %3110, %3109
  %3116 = fmul fast float %3115, %3106
  %3117 = fadd fast float %3112, %3096
  %3118 = fadd fast float %3114, %3097
  %3119 = fadd fast float %3116, %3098
  br label %3120

; <label>:3120                                    ; preds = %3100, %3090
  %3121 = phi float [ %3117, %3100 ], [ %3096, %3090 ]
  %3122 = phi float [ %3118, %3100 ], [ %3097, %3090 ]
  %3123 = phi float [ %3119, %3100 ], [ %3098, %3090 ]
  %3124 = call float @dx.op.dot3.f32(i32 55, float %725, float %726, float %727, float %725, float %726, float %727)  ; Dot3(ax,ay,az,bx,by,bz)
  %3125 = call float @dx.op.unary.f32(i32 25, float %3124)  ; Rsqrt(value)
  %3126 = call float @dx.op.dot3.f32(i32 55, float %741, float %742, float %743, float %741, float %742, float %743)  ; Dot3(ax,ay,az,bx,by,bz)
  %3127 = call float @dx.op.unary.f32(i32 25, float %3126)  ; Rsqrt(value)
  %3128 = fmul fast float %3127, %741
  %3129 = fmul fast float %3127, %742
  %3130 = fmul fast float %3127, %743
  %3131 = call float @dx.op.dot3.f32(i32 55, float %761, float %762, float %763, float %761, float %762, float %763)  ; Dot3(ax,ay,az,bx,by,bz)
  %3132 = call float @dx.op.unary.f32(i32 25, float %3131)  ; Rsqrt(value)
  %3133 = fmul fast float %3132, %761
  %3134 = fmul fast float %3132, %762
  %3135 = fmul fast float %3132, %763
  %3136 = fmul fast float %2979, %725
  %3137 = fmul fast float %3136, %3125
  %3138 = call float @dx.op.tertiary.f32(i32 46, float %2980, float %3128, float %3137)  ; FMad(a,b,c)
  %3139 = call float @dx.op.tertiary.f32(i32 46, float %2981, float %3133, float %3138)  ; FMad(a,b,c)
  %3140 = fmul fast float %2979, %726
  %3141 = fmul fast float %3140, %3125
  %3142 = call float @dx.op.tertiary.f32(i32 46, float %2980, float %3129, float %3141)  ; FMad(a,b,c)
  %3143 = call float @dx.op.tertiary.f32(i32 46, float %2981, float %3134, float %3142)  ; FMad(a,b,c)
  %3144 = fmul fast float %2979, %727
  %3145 = fmul fast float %3144, %3125
  %3146 = call float @dx.op.tertiary.f32(i32 46, float %2980, float %3130, float %3145)  ; FMad(a,b,c)
  %3147 = call float @dx.op.tertiary.f32(i32 46, float %2981, float %3135, float %3146)  ; FMad(a,b,c)
  %3148 = call float @dx.op.dot3.f32(i32 55, float %3139, float %3143, float %3147, float %3139, float %3143, float %3147)  ; Dot3(ax,ay,az,bx,by,bz)
  %3149 = call float @dx.op.unary.f32(i32 25, float %3148)  ; Rsqrt(value)
  %3150 = fmul fast float %3149, %3139
  %3151 = fmul fast float %3149, %3143
  %3152 = fmul fast float %3149, %3147
  %3153 = select i1 %2975, float %2856, float %1740
  %3154 = fcmp fast ogt float %1313, 0.000000e+00
  br i1 %3154, label %3155, label %3270

; <label>:3155                                    ; preds = %3120
  %3156 = fsub fast float -0.000000e+00, %200
  %3157 = fsub fast float -0.000000e+00, %201
  %3158 = fsub fast float -0.000000e+00, %202
  %3159 = call float @dx.op.dot3.f32(i32 55, float %3156, float %3157, float %3158, float %3150, float %3151, float %3152)  ; Dot3(ax,ay,az,bx,by,bz)
  %3160 = fmul fast float %2971, %1311
  %3161 = call float @dx.op.unary.f32(i32 7, float %3160)  ; Saturate(value)
  %3162 = call float @dx.op.unary.f32(i32 6, float %3159)  ; FAbs(value)
  %3163 = call float @dx.op.binary.f32(i32 35, float %2977, float %2978)  ; FMax(a,b)
  %3164 = call float @dx.op.binary.f32(i32 35, float %2976, float %3163)  ; FMax(a,b)
  %3165 = call float @dx.op.binary.f32(i32 36, float %2977, float %2978)  ; FMin(a,b)
  %3166 = call float @dx.op.binary.f32(i32 36, float %2976, float %3165)  ; FMin(a,b)
  %3167 = fsub fast float %3164, %3166
  %3168 = fadd fast float %3167, 0x3EB0C6F7A0000000
  %3169 = fcmp fast une float %3164, 0.000000e+00
  %3170 = fdiv fast float %3168, %3164
  %3171 = select i1 %3169, float %3170, float 0.000000e+00
  %3172 = fcmp fast oeq float %2976, %3164
  br i1 %3172, label %3173, label %3176

; <label>:3173                                    ; preds = %3155
  %3174 = fsub fast float %2977, %2978
  %3175 = fdiv fast float %3174, %3168
  br label %3186

; <label>:3176                                    ; preds = %3155
  %3177 = fcmp fast oeq float %2977, %3164
  br i1 %3177, label %3178, label %3182

; <label>:3178                                    ; preds = %3176
  %3179 = fsub fast float %2978, %2976
  %3180 = fdiv fast float %3179, %3168
  %3181 = fadd fast float %3180, 2.000000e+00
  br label %3186

; <label>:3182                                    ; preds = %3176
  %3183 = fsub fast float %2976, %2977
  %3184 = fdiv fast float %3183, %3168
  %3185 = fadd fast float %3184, 4.000000e+00
  br label %3186

; <label>:3186                                    ; preds = %3182, %3178, %3173
  %3187 = phi float [ %3175, %3173 ], [ %3181, %3178 ], [ %3185, %3182 ]
  %3188 = fmul fast float %3187, 0x3FC5555560000000
  %3189 = call float @dx.op.unary.f32(i32 22, float %3188)  ; Frc(value)
  %3190 = fmul fast float %3189, 3.000000e+00
  %3191 = fsub fast float 1.000000e+00, %3190
  %3192 = call float @dx.op.unary.f32(i32 6, float %3191)  ; FAbs(value)
  %3193 = call float @dx.op.unary.f32(i32 7, float %3192)  ; Saturate(value)
  %3194 = fmul fast float %3193, 0x3FBF7CED80000000
  %3195 = fadd fast float %3190, -2.000000e+00
  %3196 = call float @dx.op.unary.f32(i32 6, float %3195)  ; FAbs(value)
  %3197 = call float @dx.op.unary.f32(i32 7, float %3196)  ; Saturate(value)
  %3198 = fsub fast float 0x3FA70A3E00000000, %3194
  %3199 = fmul fast float %3197, %3198
  %3200 = fadd fast float %3199, 0x3FB3F7CE80000000
  %3201 = fmul fast float %3200, %3171
  %3202 = fadd fast float %1312, 0xBF80624C00000000
  %3203 = fadd fast float %3202, %3201
  %3204 = fmul fast float %3162, %3161
  %3205 = fcmp fast ogt float %1200, 0.000000e+00
  %3206 = select i1 %3205, float %3203, float %1312
  %3207 = fadd fast float %3204, -5.000000e-01
  %3208 = fadd fast float %3207, %3206
  %3209 = fmul fast float %3208, 3.500000e+01
  %3210 = fmul fast float %3208, 0x4038D99980000000
  %3211 = fmul fast float %3208, 0x403E733340000000
  %3212 = call float @dx.op.unary.f32(i32 12, float %3210)  ; Cos(value)
  %3213 = call float @dx.op.unary.f32(i32 12, float %3211)  ; Cos(value)
  %3214 = call float @dx.op.unary.f32(i32 12, float %3209)  ; Cos(value)
  %3215 = fmul fast float %3212, -5.000000e-01
  %3216 = fmul fast float %3213, -5.000000e-01
  %3217 = fmul fast float %3214, -5.000000e-01
  %3218 = fadd fast float %3215, 5.000000e-01
  %3219 = fadd fast float %3216, 5.000000e-01
  %3220 = fadd fast float %3217, 5.000000e-01
  %3221 = fmul fast float %3215, %3204
  %3222 = fmul fast float %3216, %3204
  %3223 = fmul fast float %3217, %3204
  %3224 = fsub fast float %3218, %3221
  %3225 = fsub fast float %3219, %3222
  %3226 = fsub fast float %3220, %3223
  %3227 = fmul fast float %2976, 4.000000e+00
  %3228 = fmul fast float %3224, %3224
  %3229 = fmul fast float %3228, %3227
  %3230 = fmul fast float %2977, 4.000000e+00
  %3231 = fmul fast float %3225, %3225
  %3232 = fmul fast float %3231, %3230
  %3233 = fmul fast float %2978, 4.000000e+00
  %3234 = fmul fast float %3226, %3226
  %3235 = fmul fast float %3234, %3233
  %3236 = fcmp fast ogt float %1201, 0.000000e+00
  br i1 %3236, label %3270, label %3237, !dx.controlflow.hints !93

; <label>:3237                                    ; preds = %3186
  br i1 %3205, label %3238, label %3257

; <label>:3238                                    ; preds = %3237
  %3239 = fmul fast float %3226, %3164
  %3240 = fsub fast float %3239, %2978
  %3241 = fmul fast float %3225, %3164
  %3242 = fsub fast float %3241, %2977
  %3243 = fmul fast float %3224, %3164
  %3244 = fsub fast float %3243, %2976
  %3245 = call float @dx.op.unary.f32(i32 6, float %1313)  ; FAbs(value)
  %3246 = fmul fast float %3162, %3162
  %3247 = fmul fast float %3246, %3162
  %3248 = fsub fast float 1.000000e+00, %3247
  %3249 = fmul fast float %3248, %2971
  %3250 = fmul fast float %3249, %3245
  %3251 = fmul fast float %3250, %3244
  %3252 = fmul fast float %3250, %3242
  %3253 = fmul fast float %3250, %3240
  %3254 = fadd fast float %3251, %2976
  %3255 = fadd fast float %3252, %2977
  %3256 = fadd fast float %3253, %2978
  br label %3270

; <label>:3257                                    ; preds = %3237
  %3258 = fsub fast float %3229, %2976
  %3259 = fsub fast float %3232, %2977
  %3260 = fsub fast float %3235, %2978
  %3261 = fmul fast float %3258, %2971
  %3262 = fmul fast float %3261, %1313
  %3263 = fmul fast float %3259, %2971
  %3264 = fmul fast float %3263, %1313
  %3265 = fmul fast float %3260, %2971
  %3266 = fmul fast float %3265, %1313
  %3267 = fadd fast float %3262, %2976
  %3268 = fadd fast float %3264, %2977
  %3269 = fadd fast float %3266, %2978
  br label %3270

; <label>:3270                                    ; preds = %3257, %3238, %3186, %3120
  %3271 = phi float [ %3229, %3186 ], [ %3254, %3238 ], [ %3267, %3257 ], [ %2976, %3120 ]
  %3272 = phi float [ %3232, %3186 ], [ %3255, %3238 ], [ %3268, %3257 ], [ %2977, %3120 ]
  %3273 = phi float [ %3235, %3186 ], [ %3256, %3238 ], [ %3269, %3257 ], [ %2978, %3120 ]
  %3274 = fmul fast float %2972, %1314
  %3275 = fcmp fast ogt float %3274, 0.000000e+00
  br i1 %3275, label %3276, label %3361

; <label>:3276                                    ; preds = %3270
  %3277 = fmul fast float %3150, %1315
  %3278 = fmul fast float %3151, %1315
  %3279 = fmul fast float %3152, %1315
  %3280 = fsub fast float %200, %3277
  %3281 = fsub fast float %201, %3278
  %3282 = fsub fast float %202, %3279
  %3283 = call float @dx.op.dot3.f32(i32 55, float %3280, float %3281, float %3282, float %3280, float %3281, float %3282)  ; Dot3(ax,ay,az,bx,by,bz)
  %3284 = call float @dx.op.unary.f32(i32 25, float %3283)  ; Rsqrt(value)
  %3285 = fmul fast float %3284, %3280
  %3286 = fmul fast float %3284, %3281
  %3287 = fmul fast float %3284, %3282
  %3288 = fdiv fast float %3287, %3285
  %3289 = call float @dx.op.unary.f32(i32 17, float %3288)  ; Atan(value)
  %3290 = fadd fast float %3289, 0x400921FB60000000
  %3291 = fadd fast float %3289, 0xC00921FB60000000
  %3292 = fcmp fast olt float %3285, 0.000000e+00
  %3293 = fcmp fast oeq float %3285, 0.000000e+00
  %3294 = fcmp fast oge float %3287, 0.000000e+00
  %3295 = fcmp fast olt float %3287, 0.000000e+00
  %3296 = and i1 %3292, %3294
  %3297 = select i1 %3296, float %3290, float %3289
  %3298 = and i1 %3292, %3295
  %3299 = select i1 %3298, float %3291, float %3297
  %3300 = and i1 %3293, %3295
  %3301 = and i1 %3293, %3294
  %3302 = fmul fast float %3299, 0x3FC45F3060000000
  %3303 = fadd fast float %3302, 5.000000e-01
  %3304 = select i1 %3300, float 2.500000e-01, float %3303
  %3305 = select i1 %3301, float 7.500000e-01, float %3304
  %3306 = call float @dx.op.unary.f32(i32 22, float %3305)  ; Frc(value)
  %3307 = call float @dx.op.unary.f32(i32 15, float %3286)  ; Acos(value)
  %3308 = fmul fast float %3307, 0x3FD45F3060000000
  %3309 = call float @dx.op.unary.f32(i32 84, float %3306)  ; DerivCoarseY(value)
  %3310 = call float @dx.op.unary.f32(i32 84, float %3308)  ; DerivCoarseY(value)
  %3311 = call float @dx.op.unary.f32(i32 83, float %3306)  ; DerivCoarseX(value)
  %3312 = call float @dx.op.unary.f32(i32 83, float %3308)  ; DerivCoarseX(value)
  %3313 = fmul fast float %1614, %3311
  %3314 = fmul fast float %1614, %3312
  %3315 = fmul fast float %1617, %3309
  %3316 = fmul fast float %1617, %3310
  %3317 = icmp ne i32 %1368, -1
  %3318 = and i32 %2969, 65535
  %3319 = icmp eq i32 %1368, %3318
  %3320 = and i1 %3317, %3319
  br i1 %3320, label %3321, label %3339

; <label>:3321                                    ; preds = %3276
  %3322 = call float @dx.op.dot2.f32(i32 54, float %3313, float %3314, float %3313, float %3314)  ; Dot2(ax,ay,bx,by)
  %3323 = call float @dx.op.dot2.f32(i32 54, float %3315, float %3316, float %3315, float %3316)  ; Dot2(ax,ay,bx,by)
  %3324 = call float @dx.op.unary.f32(i32 24, float %3322)  ; Sqrt(value)
  %3325 = call float @dx.op.unary.f32(i32 24, float %3323)  ; Sqrt(value)
  %3326 = call float @dx.op.binary.f32(i32 35, float %3324, float %3325)  ; FMax(a,b)
  %3327 = call float @dx.op.binary.f32(i32 36, float %3324, float %3325)  ; FMin(a,b)
  %3328 = fdiv fast float %3326, %3327
  %3329 = call float @dx.op.unary.f32(i32 28, float %3328)  ; Round_pi(value)
  %3330 = call float @dx.op.binary.f32(i32 36, float %3329, float 4.000000e+00)  ; FMin(a,b)
  %3331 = fmul fast float %3326, 8.192000e+03
  %3332 = fdiv fast float %3331, %3330
  %3333 = call float @dx.op.unary.f32(i32 23, float %3332)  ; Log(value)
  %3334 = fptoui float %3333 to i32
  %3335 = shl i32 %3334, 20
  %3336 = and i32 %3335, 15728640
  %3337 = and i32 %2969, -15728641
  %3338 = or i32 %3336, %3337
  br label %3339

; <label>:3339                                    ; preds = %3321, %3276
  %3340 = phi i32 [ %3338, %3321 ], [ %2969, %3276 ]
  %3341 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3342 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1563, %dx.types.Handle %3341, float %3306, float %3308, float undef, float undef, i32 0, i32 0, i32 undef, float %3313, float %3314, float undef, float %3315, float %3316, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3343 = extractvalue %dx.types.ResRet.f32 %3342, 0
  %3344 = extractvalue %dx.types.ResRet.f32 %3342, 1
  %3345 = extractvalue %dx.types.ResRet.f32 %3342, 2
  %3346 = fmul fast float %3271, 2.000000e+00
  %3347 = fmul fast float %3346, %3343
  %3348 = fmul fast float %3272, 2.000000e+00
  %3349 = fmul fast float %3348, %3344
  %3350 = fmul fast float %3273, 2.000000e+00
  %3351 = fmul fast float %3350, %3345
  %3352 = fsub fast float %3347, %3271
  %3353 = fsub fast float %3349, %3272
  %3354 = fsub fast float %3351, %3273
  %3355 = fmul fast float %3352, %3274
  %3356 = fmul fast float %3274, %3353
  %3357 = fmul fast float %3274, %3354
  %3358 = fadd fast float %3355, %3271
  %3359 = fadd fast float %3356, %3272
  %3360 = fadd fast float %3357, %3273
  br label %3361

; <label>:3361                                    ; preds = %3339, %3270
  %3362 = phi i32 [ %3340, %3339 ], [ %2969, %3270 ]
  %3363 = phi float [ %3358, %3339 ], [ %3271, %3270 ]
  %3364 = phi float [ %3359, %3339 ], [ %3272, %3270 ]
  %3365 = phi float [ %3360, %3339 ], [ %3273, %3270 ]
  %3366 = call float @dx.op.dot3.f32(i32 55, float %3150, float %3151, float %3152, float %200, float %201, float %202)  ; Dot3(ax,ay,az,bx,by,bz)
  %3367 = call float @dx.op.unary.f32(i32 6, float %3366)  ; FAbs(value)
  %3368 = fsub fast float 1.000000e+00, %3367
  %3369 = fmul fast float %3368, %3368
  %3370 = fmul fast float %3369, %2974
  %3371 = fmul fast float %3370, %1316
  %3372 = fmul fast float %3363, 7.000000e+00
  %3373 = fmul fast float %3364, 7.000000e+00
  %3374 = fmul fast float %3365, 7.000000e+00
  %3375 = fmul fast float %3372, %3371
  %3376 = fmul fast float %3373, %3371
  %3377 = fmul fast float %3374, %3371
  %3378 = fadd fast float %3375, %3363
  %3379 = fadd fast float %3376, %3364
  %3380 = fadd fast float %3377, %3365
  %3381 = call float @dx.op.unary.f32(i32 7, float %3378)  ; Saturate(value)
  %3382 = call float @dx.op.unary.f32(i32 7, float %3379)  ; Saturate(value)
  %3383 = call float @dx.op.unary.f32(i32 7, float %3380)  ; Saturate(value)
  %3384 = fsub fast float 1.000000e+00, %3370
  %3385 = fmul fast float %3370, %1317
  %3386 = fadd fast float %3384, %3385
  %3387 = fmul fast float %3386, %3153
  %3388 = select i1 %2975, float %2877, float %1218
  %3389 = fmul fast float %1649, 2.000000e+00
  %3390 = fadd fast float %3389, -1.000000e+00
  %3391 = call float @dx.op.unary.f32(i32 7, float %3390)  ; Saturate(value)
  %3392 = fsub fast float 1.000000e+00, %1235
  %3393 = call float @dx.op.unary.f32(i32 7, float %3389)  ; Saturate(value)
  %3394 = fmul fast float %3391, %3392
  %3395 = fmul fast float %3393, %1235
  %3396 = fadd fast float %3395, %3394
  %3397 = fcmp fast une float %1226, 0.000000e+00
  br i1 %3397, label %3398, label %3491

; <label>:3398                                    ; preds = %3361
  %3399 = call float @dx.op.binary.f32(i32 35, float %3121, float %3122)  ; FMax(a,b)
  %3400 = call float @dx.op.binary.f32(i32 35, float %3399, float %3123)  ; FMax(a,b)
  %3401 = call float @dx.op.binary.f32(i32 35, float %2982, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3402 = fmul fast float %2983, %3401
  %3403 = fdiv fast float %3400, %3402
  %3404 = fcmp fast olt float %1139, 1.000000e+00
  br i1 %3404, label %3405, label %3410

; <label>:3405                                    ; preds = %3398
  %3406 = call float @dx.op.binary.f32(i32 35, float %2499, float %2500)  ; FMax(a,b)
  %3407 = call float @dx.op.binary.f32(i32 35, float %3406, float %2501)  ; FMax(a,b)
  %3408 = fcmp fast olt float %3407, %1139
  %3409 = select i1 %3408, float 0.000000e+00, float 1.000000e+00
  br label %3410

; <label>:3410                                    ; preds = %3405, %3398
  %3411 = phi float [ %3409, %3405 ], [ %3403, %3398 ]
  %3412 = call float @dx.op.unary.f32(i32 7, float %3411)  ; Saturate(value)
  %3413 = fcmp fast une float %1228, 0.000000e+00
  br i1 %3413, label %3414, label %3427

; <label>:3414                                    ; preds = %3410
  %3415 = call float @dx.op.binary.f32(i32 35, float %3381, float %3382)  ; FMax(a,b)
  %3416 = call float @dx.op.binary.f32(i32 35, float %3415, float %3383)  ; FMax(a,b)
  %3417 = fsub fast float %1230, %1229
  %3418 = fsub fast float %3416, %1229
  %3419 = fdiv fast float %3418, %3417
  %3420 = call float @dx.op.unary.f32(i32 7, float %3419)  ; Saturate(value)
  %3421 = fmul fast float %3420, 2.000000e+00
  %3422 = fsub fast float 3.000000e+00, %3421
  %3423 = fmul fast float %3420, %3420
  %3424 = fmul fast float %3423, %3411
  %3425 = fmul fast float %3424, %3422
  %3426 = fmul fast float %3425, %3412
  br label %3427

; <label>:3427                                    ; preds = %3414, %3410
  %3428 = phi float [ %3425, %3414 ], [ %3411, %3410 ]
  %3429 = phi float [ %3426, %3414 ], [ %3412, %3410 ]
  %3430 = fcmp fast une float %1227, 0.000000e+00
  br i1 %3430, label %3438, label %3431

; <label>:3431                                    ; preds = %3427
  %3432 = fmul fast float %3429, %3381
  %3433 = fmul fast float %3429, %3382
  %3434 = fmul fast float %3429, %3383
  %3435 = fsub fast float %3381, %3432
  %3436 = fsub fast float %3382, %3433
  %3437 = fsub fast float %3383, %3434
  br label %3438

; <label>:3438                                    ; preds = %3431, %3427
  %3439 = phi float [ %3381, %3427 ], [ %3435, %3431 ]
  %3440 = phi float [ %3382, %3427 ], [ %3436, %3431 ]
  %3441 = phi float [ %3383, %3427 ], [ %3437, %3431 ]
  %3442 = fmul fast float %3381, %2982
  %3443 = fmul fast float %3442, %3428
  %3444 = fmul fast float %3443, %2983
  %3445 = fmul fast float %3382, %2982
  %3446 = fmul fast float %3445, %3428
  %3447 = fmul fast float %3446, %2983
  %3448 = fmul fast float %3383, %2982
  %3449 = fmul fast float %3448, %3428
  %3450 = fmul fast float %3449, %2983
  %3451 = fcmp fast une float %1233, 0.000000e+00
  %3452 = and i1 %3404, %3451
  br i1 %3452, label %3453, label %3491

; <label>:3453                                    ; preds = %3438
  %3454 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3455 = extractvalue %dx.types.CBufRet.f32 %3454, 0
  %3456 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3457 = extractvalue %dx.types.CBufRet.f32 %3456, 1
  %3458 = fmul fast float %3457, %3455
  %3459 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %53, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3460 = extractvalue %dx.types.CBufRet.i32 %3459, 1
  %3461 = icmp eq i32 %3460, 0
  br i1 %3461, label %3467, label %3462

; <label>:3462                                    ; preds = %3453
  %3463 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3464 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3463, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3465 = extractvalue %dx.types.ResRet.i32 %3464, 0
  %3466 = bitcast i32 %3465 to float
  br label %3467

; <label>:3467                                    ; preds = %3462, %3453
  %3468 = phi float [ %3466, %3462 ], [ 1.000000e+00, %3453 ]
  %3469 = fmul fast float %3458, %3468
  %3470 = extractvalue %dx.types.CBufRet.f32 %3456, 0
  %3471 = fmul fast float %3469, %3470
  %3472 = fdiv fast float %3444, %3471
  %3473 = fdiv fast float %3447, %3471
  %3474 = fdiv fast float %3450, %3471
  %3475 = call float @dx.op.binary.f32(i32 35, float %3472, float 0.000000e+00)  ; FMax(a,b)
  %3476 = call float @dx.op.binary.f32(i32 35, float %3473, float 0.000000e+00)  ; FMax(a,b)
  %3477 = call float @dx.op.binary.f32(i32 35, float %3474, float 0.000000e+00)  ; FMax(a,b)
  %3478 = call float @dx.op.unary.f32(i32 23, float %1234)  ; Log(value)
  %3479 = fmul fast float %3478, 3.000000e+00
  %3480 = call float @dx.op.unary.f32(i32 21, float %3479)  ; Exp(value)
  %3481 = fmul fast float %3480, %3480
  %3482 = fsub fast float %3475, %3444
  %3483 = fsub fast float %3476, %3447
  %3484 = fsub fast float %3477, %3450
  %3485 = fmul fast float %3481, %3482
  %3486 = fmul fast float %3481, %3483
  %3487 = fmul fast float %3481, %3484
  %3488 = fadd fast float %3485, %3444
  %3489 = fadd fast float %3486, %3447
  %3490 = fadd fast float %3487, %3450
  br label %3491

; <label>:3491                                    ; preds = %3467, %3438, %3361
  %3492 = phi float [ %3121, %3361 ], [ %3488, %3467 ], [ %3444, %3438 ]
  %3493 = phi float [ %3122, %3361 ], [ %3489, %3467 ], [ %3447, %3438 ]
  %3494 = phi float [ %3123, %3361 ], [ %3490, %3467 ], [ %3450, %3438 ]
  %3495 = phi float [ %3381, %3361 ], [ %3439, %3467 ], [ %3439, %3438 ]
  %3496 = phi float [ %3382, %3361 ], [ %3440, %3467 ], [ %3440, %3438 ]
  %3497 = phi float [ %3383, %3361 ], [ %3441, %3467 ], [ %3441, %3438 ]
  %3498 = fmul fast float %3396, %1135
  %3499 = fcmp fast une float %1208, 0.000000e+00
  br i1 %3499, label %3500, label %3697

; <label>:3500                                    ; preds = %3491
  %3501 = call float @dx.op.binary.f32(i32 35, float %1127, float %1128)  ; FMax(a,b)
  %3502 = call float @dx.op.binary.f32(i32 35, float %1126, float %3501)  ; FMax(a,b)
  %3503 = call float @dx.op.binary.f32(i32 36, float %1127, float %1128)  ; FMin(a,b)
  %3504 = call float @dx.op.binary.f32(i32 36, float %1126, float %3503)  ; FMin(a,b)
  %3505 = fsub fast float %3502, %3504
  %3506 = fdiv fast float 1.000000e+00, %3505
  %3507 = fcmp fast oeq float %3505, 0.000000e+00
  %3508 = select i1 %3507, float 0.000000e+00, float %3506
  %3509 = fcmp fast oeq float %1126, %3502
  br i1 %3509, label %3510, label %3513

; <label>:3510                                    ; preds = %3500
  %3511 = fsub fast float %1127, %1128
  %3512 = fmul fast float %3508, %3511
  br label %3523

; <label>:3513                                    ; preds = %3500
  %3514 = fcmp fast oeq float %1127, %3502
  br i1 %3514, label %3515, label %3519

; <label>:3515                                    ; preds = %3513
  %3516 = fsub fast float %1128, %1126
  %3517 = fmul fast float %3508, %3516
  %3518 = fadd fast float %3517, 2.000000e+00
  br label %3523

; <label>:3519                                    ; preds = %3513
  %3520 = fsub fast float %1126, %1127
  %3521 = fmul fast float %3508, %3520
  %3522 = fadd fast float %3521, 4.000000e+00
  br label %3523

; <label>:3523                                    ; preds = %3519, %3515, %3510
  %3524 = phi float [ %3512, %3510 ], [ %3518, %3515 ], [ %3522, %3519 ]
  %3525 = fmul fast float %3524, 0x3FC5555560000000
  %3526 = call float @dx.op.unary.f32(i32 22, float %3525)  ; Frc(value)
  %3527 = call float @dx.op.binary.f32(i32 35, float %3496, float %3497)  ; FMax(a,b)
  %3528 = call float @dx.op.binary.f32(i32 35, float %3495, float %3527)  ; FMax(a,b)
  %3529 = call float @dx.op.binary.f32(i32 36, float %3496, float %3497)  ; FMin(a,b)
  %3530 = call float @dx.op.binary.f32(i32 36, float %3495, float %3529)  ; FMin(a,b)
  %3531 = fsub fast float %3528, %3530
  %3532 = fdiv fast float 1.000000e+00, %3531
  %3533 = fcmp fast oeq float %3531, 0.000000e+00
  %3534 = select i1 %3533, float 0.000000e+00, float %3532
  %3535 = fcmp fast oeq float %3495, %3528
  br i1 %3535, label %3536, label %3539

; <label>:3536                                    ; preds = %3523
  %3537 = fsub fast float %3496, %3497
  %3538 = fmul fast float %3534, %3537
  br label %3549

; <label>:3539                                    ; preds = %3523
  %3540 = fcmp fast oeq float %3496, %3528
  br i1 %3540, label %3541, label %3545

; <label>:3541                                    ; preds = %3539
  %3542 = fsub fast float %3497, %3495
  %3543 = fmul fast float %3534, %3542
  %3544 = fadd fast float %3543, 2.000000e+00
  br label %3549

; <label>:3545                                    ; preds = %3539
  %3546 = fsub fast float %3495, %3496
  %3547 = fmul fast float %3534, %3546
  %3548 = fadd fast float %3547, 4.000000e+00
  br label %3549

; <label>:3549                                    ; preds = %3545, %3541, %3536
  %3550 = phi float [ %3538, %3536 ], [ %3544, %3541 ], [ %3548, %3545 ]
  %3551 = fmul fast float %3550, 0x3FC5555560000000
  %3552 = call float @dx.op.unary.f32(i32 22, float %3551)  ; Frc(value)
  %3553 = fcmp fast ogt float %3526, 5.000000e-01
  %3554 = fsub fast float 1.000000e+00, %3526
  %3555 = select i1 %3553, float %3554, float %3526
  %3556 = fcmp fast ogt float %3552, 5.000000e-01
  %3557 = fsub fast float 1.000000e+00, %3552
  %3558 = select i1 %3556, float %3557, float %3552
  %3559 = fsub fast float %3555, %3558
  %3560 = call float @dx.op.unary.f32(i32 6, float %3559)  ; FAbs(value)
  %3561 = call float @dx.op.binary.f32(i32 35, float %3560, float %1224)  ; FMax(a,b)
  %3562 = fsub fast float %3561, %3560
  %3563 = fmul fast float %3562, %1215
  %3564 = fadd fast float %1210, 1.000000e+00
  %3565 = fsub fast float 1.000000e+00, %1209
  %3566 = fmul fast float %3564, %3565
  %3567 = fsub fast float %3564, %3566
  %3568 = fsub fast float %3567, %3560
  %3569 = fsub fast float %3568, %3563
  %3570 = call float @dx.op.unary.f32(i32 7, float %3569)  ; Saturate(value)
  %3571 = fdiv fast float %3570, %1210
  %3572 = call float @dx.op.unary.f32(i32 7, float %3571)  ; Saturate(value)
  %3573 = fmul fast float %3572, 2.000000e+00
  %3574 = fsub fast float 3.000000e+00, %3573
  %3575 = fmul fast float %3572, %3572
  %3576 = fmul fast float %3575, %3574
  %3577 = fcmp fast une float %3528, 0.000000e+00
  %3578 = fdiv fast float %3531, %3528
  %3579 = select i1 %3577, float %3578, float 0.000000e+00
  br i1 %3535, label %3580, label %3583

; <label>:3580                                    ; preds = %3549
  %3581 = fsub fast float %3496, %3497
  %3582 = fmul fast float %3534, %3581
  br label %3593

; <label>:3583                                    ; preds = %3549
  %3584 = fcmp fast oeq float %3496, %3528
  br i1 %3584, label %3585, label %3589

; <label>:3585                                    ; preds = %3583
  %3586 = fsub fast float %3497, %3495
  %3587 = fmul fast float %3534, %3586
  %3588 = fadd fast float %3587, 2.000000e+00
  br label %3593

; <label>:3589                                    ; preds = %3583
  %3590 = fsub fast float %3495, %3496
  %3591 = fmul fast float %3534, %3590
  %3592 = fadd fast float %3591, 4.000000e+00
  br label %3593

; <label>:3593                                    ; preds = %3589, %3585, %3580
  %3594 = phi float [ %3582, %3580 ], [ %3588, %3585 ], [ %3592, %3589 ]
  %3595 = fmul fast float %3594, 0x3FC5555560000000
  %3596 = call float @dx.op.unary.f32(i32 22, float %3595)  ; Frc(value)
  %3597 = fadd fast float %3596, %1129
  %3598 = fadd fast float %3579, %1130
  %3599 = fadd fast float %3528, %1131
  %3600 = call float @dx.op.unary.f32(i32 22, float %3597)  ; Frc(value)
  %3601 = call float @dx.op.unary.f32(i32 7, float %3600)  ; Saturate(value)
  %3602 = call float @dx.op.unary.f32(i32 7, float %3598)  ; Saturate(value)
  %3603 = call float @dx.op.unary.f32(i32 7, float %3599)  ; Saturate(value)
  %3604 = fadd fast float %3601, 0x3FE5555560000000
  %3605 = fadd fast float %3601, 0x3FD5555560000000
  %3606 = call float @dx.op.unary.f32(i32 22, float %3601)  ; Frc(value)
  %3607 = call float @dx.op.unary.f32(i32 22, float %3604)  ; Frc(value)
  %3608 = call float @dx.op.unary.f32(i32 22, float %3605)  ; Frc(value)
  %3609 = fmul fast float %3606, 2.000000e+00
  %3610 = fmul fast float %3607, 2.000000e+00
  %3611 = fmul fast float %3608, 2.000000e+00
  %3612 = fadd fast float %3609, -1.000000e+00
  %3613 = fadd fast float %3610, -1.000000e+00
  %3614 = fadd fast float %3611, -1.000000e+00
  %3615 = call float @dx.op.unary.f32(i32 6, float %3612)  ; FAbs(value)
  %3616 = call float @dx.op.unary.f32(i32 6, float %3613)  ; FAbs(value)
  %3617 = call float @dx.op.unary.f32(i32 6, float %3614)  ; FAbs(value)
  %3618 = fmul fast float %3615, 3.000000e+00
  %3619 = fmul fast float %3616, 3.000000e+00
  %3620 = fmul fast float %3617, 3.000000e+00
  %3621 = fadd fast float %3618, -1.000000e+00
  %3622 = fadd fast float %3619, -1.000000e+00
  %3623 = fadd fast float %3620, -1.000000e+00
  %3624 = call float @dx.op.unary.f32(i32 7, float %3621)  ; Saturate(value)
  %3625 = call float @dx.op.unary.f32(i32 7, float %3622)  ; Saturate(value)
  %3626 = call float @dx.op.unary.f32(i32 7, float %3623)  ; Saturate(value)
  %3627 = fadd fast float %3624, -1.000000e+00
  %3628 = fadd fast float %3625, -1.000000e+00
  %3629 = fadd fast float %3626, -1.000000e+00
  %3630 = fmul fast float %3627, %3602
  %3631 = fmul fast float %3628, %3602
  %3632 = fmul fast float %3629, %3602
  %3633 = fadd fast float %3630, 1.000000e+00
  %3634 = fadd fast float %3631, 1.000000e+00
  %3635 = fadd fast float %3632, 1.000000e+00
  %3636 = fmul fast float %3633, %3603
  %3637 = fmul fast float %3634, %3603
  %3638 = fmul fast float %3635, %3603
  %3639 = fsub fast float %3636, %3495
  %3640 = fsub fast float %3637, %3496
  %3641 = fsub fast float %3638, %3497
  %3642 = fmul fast float %3639, %3576
  %3643 = fmul fast float %3640, %3576
  %3644 = fmul fast float %3641, %3576
  %3645 = fadd fast float %3642, %3495
  %3646 = fadd fast float %3643, %3496
  %3647 = fadd fast float %3644, %3497
  %3648 = call float @dx.op.dot3.f32(i32 55, float %200, float %201, float %202, float %3150, float %3151, float %3152)  ; Dot3(ax,ay,az,bx,by,bz)
  %3649 = call float @dx.op.unary.f32(i32 6, float %3648)  ; FAbs(value)
  %3650 = fmul fast float %3388, %1212
  %3651 = fmul fast float %3650, %3649
  %3652 = fadd fast float %1213, -5.000000e-01
  %3653 = fadd fast float %3652, %3651
  %3654 = fmul fast float %3653, 3.500000e+01
  %3655 = fmul fast float %3653, 0x4038D99980000000
  %3656 = fmul fast float %3653, 0x403E733340000000
  %3657 = call float @dx.op.unary.f32(i32 12, float %3655)  ; Cos(value)
  %3658 = call float @dx.op.unary.f32(i32 12, float %3656)  ; Cos(value)
  %3659 = call float @dx.op.unary.f32(i32 12, float %3654)  ; Cos(value)
  %3660 = fmul fast float %3657, -5.000000e-01
  %3661 = fmul fast float %3658, -5.000000e-01
  %3662 = fmul fast float %3659, -5.000000e-01
  %3663 = fadd fast float %3660, 5.000000e-01
  %3664 = fadd fast float %3661, 5.000000e-01
  %3665 = fadd fast float %3662, 5.000000e-01
  %3666 = fmul fast float %3660, %3651
  %3667 = fmul fast float %3661, %3651
  %3668 = fmul fast float %3662, %3651
  %3669 = fsub fast float %3663, %3666
  %3670 = fsub fast float %3664, %3667
  %3671 = fsub fast float %3665, %3668
  %3672 = fmul fast float %3388, %1214
  %3673 = fmul fast float %3645, 2.000000e+00
  %3674 = fmul fast float %3669, %3669
  %3675 = fmul fast float %3674, %3673
  %3676 = fmul fast float %3646, 2.000000e+00
  %3677 = fmul fast float %3670, %3670
  %3678 = fmul fast float %3677, %3676
  %3679 = fmul fast float %3647, 2.000000e+00
  %3680 = fmul fast float %3671, %3671
  %3681 = fmul fast float %3680, %3679
  %3682 = fsub fast float %3675, %3645
  %3683 = fsub fast float %3678, %3646
  %3684 = fsub fast float %3681, %3647
  %3685 = fmul fast float %3682, %3672
  %3686 = fmul fast float %3683, %3672
  %3687 = fmul fast float %3684, %3672
  %3688 = fadd fast float %3685, %3645
  %3689 = fadd fast float %3686, %3646
  %3690 = fadd fast float %3687, %3647
  %3691 = fmul fast float %3576, %1216
  %3692 = call float @dx.op.binary.f32(i32 35, float %3388, float %3691)  ; FMax(a,b)
  %3693 = fmul fast float %3387, %1211
  %3694 = fsub fast float %3693, %3387
  %3695 = fmul fast float %3576, %3694
  %3696 = fadd fast float %3695, %3387
  br label %3697

; <label>:3697                                    ; preds = %3593, %3491
  %3698 = phi float [ %3696, %3593 ], [ %3387, %3491 ]
  %3699 = phi float [ %3692, %3593 ], [ %3388, %3491 ]
  %3700 = phi float [ %3688, %3593 ], [ %3495, %3491 ]
  %3701 = phi float [ %3689, %3593 ], [ %3496, %3491 ]
  %3702 = phi float [ %3690, %3593 ], [ %3497, %3491 ]
  %3703 = select i1 %2975, float %2926, float %2685
  %3704 = fsub float 1.000000e+00, %3703
  %3705 = icmp ne i32 %1334, -1
  %3706 = and i32 %3362, 65535
  %3707 = icmp eq i32 %1334, %3706
  %3708 = and i1 %3705, %3707
  br i1 %3708, label %3709, label %3727

; <label>:3709                                    ; preds = %3697
  %3710 = call float @dx.op.dot2.f32(i32 54, float %1711, float %1712, float %1711, float %1712)  ; Dot2(ax,ay,bx,by)
  %3711 = call float @dx.op.dot2.f32(i32 54, float %1713, float %1714, float %1713, float %1714)  ; Dot2(ax,ay,bx,by)
  %3712 = call float @dx.op.unary.f32(i32 24, float %3710)  ; Sqrt(value)
  %3713 = call float @dx.op.unary.f32(i32 24, float %3711)  ; Sqrt(value)
  %3714 = call float @dx.op.binary.f32(i32 35, float %3712, float %3713)  ; FMax(a,b)
  %3715 = call float @dx.op.binary.f32(i32 36, float %3712, float %3713)  ; FMin(a,b)
  %3716 = fdiv fast float %3714, %3715
  %3717 = call float @dx.op.unary.f32(i32 28, float %3716)  ; Round_pi(value)
  %3718 = call float @dx.op.binary.f32(i32 36, float %3717, float 4.000000e+00)  ; FMin(a,b)
  %3719 = fmul fast float %3714, 8.192000e+03
  %3720 = fdiv fast float %3719, %3718
  %3721 = call float @dx.op.unary.f32(i32 23, float %3720)  ; Log(value)
  %3722 = fptoui float %3721 to i32
  %3723 = shl i32 %3722, 20
  %3724 = and i32 %3723, 15728640
  %3725 = and i32 %3362, -15728641
  %3726 = or i32 %3724, %3725
  br label %3727

; <label>:3727                                    ; preds = %3709, %3697
  %3728 = phi i32 [ %3726, %3709 ], [ %3362, %3697 ]
  %3729 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3730 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1386, %dx.types.Handle %3729, float %716, float %717, float undef, float undef, i32 0, i32 0, i32 undef, float %1711, float %1712, float undef, float %1713, float %1714, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3731 = extractvalue %dx.types.ResRet.f32 %3730, 0
  %3732 = extractvalue %dx.types.ResRet.f32 %3730, 1
  %3733 = extractvalue %dx.types.ResRet.f32 %3730, 2
  %3734 = icmp ne i32 %1335, -1
  %3735 = and i32 %3728, 65535
  %3736 = icmp eq i32 %1335, %3735
  %3737 = and i1 %3734, %3736
  br i1 %3737, label %3738, label %3756

; <label>:3738                                    ; preds = %3727
  %3739 = call float @dx.op.dot2.f32(i32 54, float %1711, float %1712, float %1711, float %1712)  ; Dot2(ax,ay,bx,by)
  %3740 = call float @dx.op.dot2.f32(i32 54, float %1713, float %1714, float %1713, float %1714)  ; Dot2(ax,ay,bx,by)
  %3741 = call float @dx.op.unary.f32(i32 24, float %3739)  ; Sqrt(value)
  %3742 = call float @dx.op.unary.f32(i32 24, float %3740)  ; Sqrt(value)
  %3743 = call float @dx.op.binary.f32(i32 35, float %3741, float %3742)  ; FMax(a,b)
  %3744 = call float @dx.op.binary.f32(i32 36, float %3741, float %3742)  ; FMin(a,b)
  %3745 = fdiv fast float %3743, %3744
  %3746 = call float @dx.op.unary.f32(i32 28, float %3745)  ; Round_pi(value)
  %3747 = call float @dx.op.binary.f32(i32 36, float %3746, float 4.000000e+00)  ; FMin(a,b)
  %3748 = fmul fast float %3743, 8.192000e+03
  %3749 = fdiv fast float %3748, %3747
  %3750 = call float @dx.op.unary.f32(i32 23, float %3749)  ; Log(value)
  %3751 = fptoui float %3750 to i32
  %3752 = shl i32 %3751, 20
  %3753 = and i32 %3752, 15728640
  %3754 = and i32 %3728, -15728641
  %3755 = or i32 %3753, %3754
  br label %3756

; <label>:3756                                    ; preds = %3738, %3727
  %3757 = phi i32 [ %3755, %3738 ], [ %3728, %3727 ]
  %3758 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1394, %dx.types.Handle %3729, float %716, float %717, float undef, float undef, i32 0, i32 0, i32 undef, float %1711, float %1712, float undef, float %1713, float %1714, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3759 = extractvalue %dx.types.ResRet.f32 %3758, 3
  %3760 = fcmp fast ult float %1207, 1.000000e+00
  br i1 %3760, label %3953, label %3761

; <label>:3761                                    ; preds = %3756
  %3762 = extractvalue %dx.types.ResRet.f32 %3758, 2
  %3763 = extractvalue %dx.types.ResRet.f32 %3758, 1
  %3764 = extractvalue %dx.types.ResRet.f32 %3758, 0
  %3765 = fmul fast float %3764, 2.000000e+00
  %3766 = fmul fast float %3763, 2.000000e+00
  %3767 = fmul fast float %3762, 2.000000e+00
  %3768 = fadd fast float %3765, -1.000000e+00
  %3769 = fadd fast float %3766, -1.000000e+00
  %3770 = fadd fast float %3767, -1.000000e+00
  %3771 = fmul fast float %1207, 1.600000e+01
  %3772 = fptoui float %3771 to i32
  %3773 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1595, i32 %3772, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3774 = extractvalue %dx.types.ResRet.i32 %3773, 0
  %3775 = extractvalue %dx.types.ResRet.i32 %3773, 1
  %3776 = zext i32 %3774 to i64
  %3777 = zext i32 %3775 to i64
  %3778 = shl nuw i64 %3777, 32
  %3779 = or i64 %3778, %3776
  br label %3780

; <label>:3780                                    ; preds = %3783, %3761
  %3781 = phi i64 [ %3779, %3761 ], [ %3789, %3783 ]
  %3782 = icmp eq i64 %3781, 0
  br i1 %3782, label %3943, label %3783

; <label>:3783                                    ; preds = %3780
  %3784 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3781)  ; FirstbitLo(value)
  %3785 = zext i32 %3784 to i64
  %3786 = and i64 %3785, 63
  %3787 = shl i64 1, %3786
  %3788 = xor i64 %3787, -1
  %3789 = and i64 %3781, %3788
  %3790 = mul i32 %3784, 5
  %3791 = uitofp i32 %3790 to float
  %3792 = fadd fast float %3791, %1207
  %3793 = fadd fast float %3792, 1.000000e+00
  %3794 = fadd fast float %3792, 2.000000e+00
  %3795 = fmul fast float %3794, 1.600000e+01
  %3796 = fptoui float %3795 to i32
  %3797 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1595, i32 %3796, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3798 = extractvalue %dx.types.ResRet.i32 %3797, 0
  %3799 = extractvalue %dx.types.ResRet.i32 %3797, 1
  %3800 = extractvalue %dx.types.ResRet.i32 %3797, 2
  %3801 = extractvalue %dx.types.ResRet.i32 %3797, 3
  %3802 = bitcast i32 %3798 to float
  %3803 = bitcast i32 %3799 to float
  %3804 = bitcast i32 %3800 to float
  %3805 = bitcast i32 %3801 to float
  %3806 = fadd fast float %3792, 3.000000e+00
  %3807 = fmul fast float %3806, 1.600000e+01
  %3808 = fptoui float %3807 to i32
  %3809 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1595, i32 %3808, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3810 = extractvalue %dx.types.ResRet.i32 %3809, 0
  %3811 = extractvalue %dx.types.ResRet.i32 %3809, 1
  %3812 = extractvalue %dx.types.ResRet.i32 %3809, 2
  %3813 = extractvalue %dx.types.ResRet.i32 %3809, 3
  %3814 = bitcast i32 %3810 to float
  %3815 = bitcast i32 %3811 to float
  %3816 = bitcast i32 %3812 to float
  %3817 = bitcast i32 %3813 to float
  %3818 = fadd fast float %3792, 4.000000e+00
  %3819 = fmul fast float %3818, 1.600000e+01
  %3820 = fptoui float %3819 to i32
  %3821 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1595, i32 %3820, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3822 = extractvalue %dx.types.ResRet.i32 %3821, 0
  %3823 = extractvalue %dx.types.ResRet.i32 %3821, 1
  %3824 = extractvalue %dx.types.ResRet.i32 %3821, 2
  %3825 = extractvalue %dx.types.ResRet.i32 %3821, 3
  %3826 = bitcast i32 %3822 to float
  %3827 = bitcast i32 %3823 to float
  %3828 = bitcast i32 %3824 to float
  %3829 = bitcast i32 %3825 to float
  %3830 = fmul fast float %3793, 1.600000e+01
  %3831 = fptoui float %3830 to i32
  %3832 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1595, i32 %3831, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3833 = extractvalue %dx.types.ResRet.i32 %3832, 1
  %3834 = extractvalue %dx.types.ResRet.i32 %3832, 2
  %3835 = bitcast i32 %3833 to float
  %3836 = bitcast i32 %3834 to float
  %3837 = fmul fast float %3802, %3731
  %3838 = call float @dx.op.tertiary.f32(i32 46, float %3732, float %3814, float %3837)  ; FMad(a,b,c)
  %3839 = call float @dx.op.tertiary.f32(i32 46, float %3733, float %3826, float %3838)  ; FMad(a,b,c)
  %3840 = fmul fast float %3803, %3731
  %3841 = call float @dx.op.tertiary.f32(i32 46, float %3732, float %3815, float %3840)  ; FMad(a,b,c)
  %3842 = call float @dx.op.tertiary.f32(i32 46, float %3733, float %3827, float %3841)  ; FMad(a,b,c)
  %3843 = fmul fast float %3804, %3731
  %3844 = call float @dx.op.tertiary.f32(i32 46, float %3732, float %3816, float %3843)  ; FMad(a,b,c)
  %3845 = call float @dx.op.tertiary.f32(i32 46, float %3733, float %3828, float %3844)  ; FMad(a,b,c)
  %3846 = fadd fast float %3805, 1.000000e+00
  %3847 = fadd fast float %3817, 1.000000e+00
  %3848 = fadd fast float %3829, 1.000000e+00
  %3849 = fadd fast float %3846, %3839
  %3850 = fadd fast float %3847, %3842
  %3851 = fadd fast float %3848, %3845
  %3852 = fmul fast float %3849, 5.000000e-01
  %3853 = fmul fast float %3850, 5.000000e-01
  %3854 = fmul fast float %3851, 5.000000e-01
  %3855 = call float @dx.op.unary.f32(i32 27, float %3852)  ; Round_ni(value)
  %3856 = call float @dx.op.unary.f32(i32 27, float %3853)  ; Round_ni(value)
  %3857 = call float @dx.op.unary.f32(i32 27, float %3854)  ; Round_ni(value)
  %3858 = fmul fast float %3855, %3855
  %3859 = fmul fast float %3856, %3856
  %3860 = fadd fast float %3859, %3858
  %3861 = fmul fast float %3857, %3857
  %3862 = fadd fast float %3860, %3861
  %3863 = call float @dx.op.unary.f32(i32 24, float %3862)  ; Sqrt(value)
  %3864 = fcmp fast oeq float %3863, 0.000000e+00
  br i1 %3864, label %3865, label %3780

; <label>:3865                                    ; preds = %3783
  %3866 = call float @dx.op.unary.f32(i32 84, float %3852)  ; DerivCoarseY(value)
  %3867 = call float @dx.op.unary.f32(i32 84, float %3854)  ; DerivCoarseY(value)
  %3868 = call float @dx.op.unary.f32(i32 83, float %3852)  ; DerivCoarseX(value)
  %3869 = call float @dx.op.unary.f32(i32 83, float %3854)  ; DerivCoarseX(value)
  %3870 = fmul fast float %1614, %3868
  %3871 = fmul fast float %1614, %3869
  %3872 = fmul fast float %1617, %3866
  %3873 = fmul fast float %1617, %3867
  %3874 = icmp ne i32 %1336, -1
  %3875 = and i32 %3757, 65535
  %3876 = icmp eq i32 %1336, %3875
  %3877 = and i1 %3874, %3876
  br i1 %3877, label %3878, label %3896

; <label>:3878                                    ; preds = %3865
  %3879 = call float @dx.op.dot2.f32(i32 54, float %3870, float %3871, float %3870, float %3871)  ; Dot2(ax,ay,bx,by)
  %3880 = call float @dx.op.dot2.f32(i32 54, float %3872, float %3873, float %3872, float %3873)  ; Dot2(ax,ay,bx,by)
  %3881 = call float @dx.op.unary.f32(i32 24, float %3879)  ; Sqrt(value)
  %3882 = call float @dx.op.unary.f32(i32 24, float %3880)  ; Sqrt(value)
  %3883 = call float @dx.op.binary.f32(i32 35, float %3881, float %3882)  ; FMax(a,b)
  %3884 = call float @dx.op.binary.f32(i32 36, float %3881, float %3882)  ; FMin(a,b)
  %3885 = fdiv fast float %3883, %3884
  %3886 = call float @dx.op.unary.f32(i32 28, float %3885)  ; Round_pi(value)
  %3887 = call float @dx.op.binary.f32(i32 36, float %3886, float 4.000000e+00)  ; FMin(a,b)
  %3888 = fmul fast float %3883, 8.192000e+03
  %3889 = fdiv fast float %3888, %3887
  %3890 = call float @dx.op.unary.f32(i32 23, float %3889)  ; Log(value)
  %3891 = fptoui float %3890 to i32
  %3892 = shl i32 %3891, 20
  %3893 = and i32 %3892, 15728640
  %3894 = and i32 %3757, -15728641
  %3895 = or i32 %3893, %3894
  br label %3896

; <label>:3896                                    ; preds = %3878, %3865
  %3897 = phi i32 [ %3895, %3878 ], [ %3757, %3865 ]
  %3898 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %30, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3899 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1403, %dx.types.Handle %3898, float %3852, float %3854, float %3835, float undef, i32 0, i32 0, i32 undef, float %3870, float %3871, float undef, float %3872, float %3873, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3900 = fadd fast float %3792, 5.000000e+00
  %3901 = fmul fast float %3900, 1.600000e+01
  %3902 = fptoui float %3901 to i32
  %3903 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1595, i32 %3902, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3904 = extractvalue %dx.types.ResRet.i32 %3903, 0
  %3905 = extractvalue %dx.types.ResRet.i32 %3903, 1
  %3906 = extractvalue %dx.types.ResRet.i32 %3903, 2
  %3907 = bitcast i32 %3904 to float
  %3908 = bitcast i32 %3905 to float
  %3909 = bitcast i32 %3906 to float
  %3910 = call float @dx.op.dot3.f32(i32 55, float %3907, float %3908, float %3909, float %3907, float %3908, float %3909)  ; Dot3(ax,ay,az,bx,by,bz)
  %3911 = call float @dx.op.unary.f32(i32 25, float %3910)  ; Rsqrt(value)
  %3912 = fmul fast float %3907, %3911
  %3913 = fmul fast float %3908, %3911
  %3914 = fmul fast float %3909, %3911
  %3915 = call float @dx.op.dot3.f32(i32 55, float %3912, float %3913, float %3914, float %3768, float %3769, float %3770)  ; Dot3(ax,ay,az,bx,by,bz)
  %3916 = fcmp fast olt float %3915, 0.000000e+00
  br i1 %3916, label %3917, label %3944

; <label>:3917                                    ; preds = %3896
  %3918 = extractvalue %dx.types.ResRet.f32 %3899, 3
  %3919 = extractvalue %dx.types.ResRet.f32 %3899, 2
  %3920 = extractvalue %dx.types.ResRet.f32 %3899, 1
  %3921 = extractvalue %dx.types.ResRet.f32 %3899, 0
  %3922 = fadd fast float %3915, 5.000000e-01
  %3923 = fmul fast float %3922, 0x4014000020000000
  %3924 = call float @dx.op.unary.f32(i32 7, float %3923)  ; Saturate(value)
  %3925 = fmul fast float %3924, 2.000000e+00
  %3926 = fsub fast float 3.000000e+00, %3925
  %3927 = fmul fast float %3924, %3924
  %3928 = fmul fast float %3927, %3926
  %3929 = fsub fast float 1.000000e+00, %3928
  %3930 = fmul fast float %3836, %3759
  %3931 = fmul fast float %3930, %3918
  %3932 = fmul fast float %3931, %3929
  %3933 = fsub fast float %3921, %3700
  %3934 = fsub fast float %3920, %3701
  %3935 = fsub fast float %3919, %3702
  %3936 = fmul fast float %3932, %3933
  %3937 = fmul fast float %3932, %3934
  %3938 = fmul fast float %3932, %3935
  %3939 = fadd fast float %3936, %3700
  %3940 = fadd fast float %3937, %3701
  %3941 = fadd fast float %3938, %3702
  %3942 = fsub fast float 1.000000e+00, %3932
  br label %3944

; <label>:3943                                    ; preds = %3780
  br label %3944

; <label>:3944                                    ; preds = %3943, %3917, %3896
  %3945 = phi i32 [ %3897, %3917 ], [ %3897, %3896 ], [ %3757, %3943 ]
  %3946 = phi float [ %3942, %3917 ], [ 1.000000e+00, %3896 ], [ 1.000000e+00, %3943 ]
  %3947 = phi float [ %3939, %3917 ], [ %3700, %3896 ], [ %3700, %3943 ]
  %3948 = phi float [ %3940, %3917 ], [ %3701, %3896 ], [ %3701, %3943 ]
  %3949 = phi float [ %3941, %3917 ], [ %3702, %3896 ], [ %3702, %3943 ]
  %3950 = fmul fast float %3946, %3492
  %3951 = fmul fast float %3946, %3493
  %3952 = fmul fast float %3946, %3494
  br label %3953

; <label>:3953                                    ; preds = %3944, %3756
  %3954 = phi i32 [ %3945, %3944 ], [ %3757, %3756 ]
  %3955 = phi float [ %3946, %3944 ], [ 1.000000e+00, %3756 ]
  %3956 = phi float [ %3950, %3944 ], [ %3492, %3756 ]
  %3957 = phi float [ %3951, %3944 ], [ %3493, %3756 ]
  %3958 = phi float [ %3952, %3944 ], [ %3494, %3756 ]
  %3959 = phi float [ %3947, %3944 ], [ %3700, %3756 ]
  %3960 = phi float [ %3948, %3944 ], [ %3701, %3756 ]
  %3961 = phi float [ %3949, %3944 ], [ %3702, %3756 ]
  %3962 = fmul fast float %1205, 4.800000e+01
  %3963 = fptosi float %3962 to i32
  %3964 = shl nsw i32 %3963, 2
  %3965 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %3964, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3966 = extractvalue %dx.types.ResRet.i32 %3965, 0
  %3967 = extractvalue %dx.types.ResRet.i32 %3965, 1
  %3968 = extractvalue %dx.types.ResRet.i32 %3965, 3
  %3969 = bitcast i32 %3966 to float
  %3970 = bitcast i32 %3967 to float
  %3971 = bitcast i32 %3968 to float
  %3972 = fadd fast float %3962, 4.000000e+00
  %3973 = fptosi float %3972 to i32
  %3974 = shl nsw i32 %3973, 2
  %3975 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %3974, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3976 = extractvalue %dx.types.ResRet.i32 %3975, 0
  %3977 = extractvalue %dx.types.ResRet.i32 %3975, 1
  %3978 = bitcast i32 %3976 to float
  %3979 = bitcast i32 %3977 to float
  %3980 = fadd fast float %3962, 8.000000e+00
  %3981 = fptosi float %3980 to i32
  %3982 = shl nsw i32 %3981, 2
  %3983 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %3982, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3984 = extractvalue %dx.types.ResRet.i32 %3983, 0
  %3985 = extractvalue %dx.types.ResRet.i32 %3983, 1
  %3986 = extractvalue %dx.types.ResRet.i32 %3983, 2
  %3987 = extractvalue %dx.types.ResRet.i32 %3983, 3
  %3988 = bitcast i32 %3984 to float
  %3989 = bitcast i32 %3985 to float
  %3990 = bitcast i32 %3986 to float
  %3991 = bitcast i32 %3987 to float
  %3992 = fadd fast float %3962, 1.200000e+01
  %3993 = fptosi float %3992 to i32
  %3994 = shl nsw i32 %3993, 2
  %3995 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %3994, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3996 = extractvalue %dx.types.ResRet.i32 %3995, 0
  %3997 = extractvalue %dx.types.ResRet.i32 %3995, 1
  %3998 = extractvalue %dx.types.ResRet.i32 %3995, 2
  %3999 = extractvalue %dx.types.ResRet.i32 %3995, 3
  %4000 = bitcast i32 %3996 to float
  %4001 = bitcast i32 %3997 to float
  %4002 = bitcast i32 %3998 to float
  %4003 = bitcast i32 %3999 to float
  %4004 = fadd fast float %3962, 1.600000e+01
  %4005 = fptosi float %4004 to i32
  %4006 = shl nsw i32 %4005, 2
  %4007 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4006, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4008 = extractvalue %dx.types.ResRet.i32 %4007, 0
  %4009 = extractvalue %dx.types.ResRet.i32 %4007, 1
  %4010 = bitcast i32 %4008 to float
  %4011 = bitcast i32 %4009 to float
  %4012 = fadd fast float %3962, 2.000000e+01
  %4013 = fptosi float %4012 to i32
  %4014 = shl nsw i32 %4013, 2
  %4015 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4014, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4016 = extractvalue %dx.types.ResRet.i32 %4015, 0
  %4017 = extractvalue %dx.types.ResRet.i32 %4015, 1
  %4018 = extractvalue %dx.types.ResRet.i32 %4015, 2
  %4019 = extractvalue %dx.types.ResRet.i32 %4015, 3
  %4020 = bitcast i32 %4016 to float
  %4021 = bitcast i32 %4017 to float
  %4022 = bitcast i32 %4018 to float
  %4023 = bitcast i32 %4019 to float
  %4024 = fadd fast float %3962, 2.400000e+01
  %4025 = fptosi float %4024 to i32
  %4026 = shl nsw i32 %4025, 2
  %4027 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4026, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4028 = extractvalue %dx.types.ResRet.i32 %4027, 0
  %4029 = extractvalue %dx.types.ResRet.i32 %4027, 1
  %4030 = extractvalue %dx.types.ResRet.i32 %4027, 2
  %4031 = bitcast i32 %4028 to float
  %4032 = bitcast i32 %4029 to float
  %4033 = bitcast i32 %4030 to float
  %4034 = fadd fast float %3962, 2.800000e+01
  %4035 = fptosi float %4034 to i32
  %4036 = shl nsw i32 %4035, 2
  %4037 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4036, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4038 = extractvalue %dx.types.ResRet.i32 %4037, 0
  %4039 = extractvalue %dx.types.ResRet.i32 %4037, 1
  %4040 = extractvalue %dx.types.ResRet.i32 %4037, 2
  %4041 = extractvalue %dx.types.ResRet.i32 %4037, 3
  %4042 = bitcast i32 %4038 to float
  %4043 = bitcast i32 %4039 to float
  %4044 = bitcast i32 %4040 to float
  %4045 = bitcast i32 %4041 to float
  %4046 = fadd fast float %3962, 3.200000e+01
  %4047 = fptosi float %4046 to i32
  %4048 = shl nsw i32 %4047, 2
  %4049 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4048, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4050 = extractvalue %dx.types.ResRet.i32 %4049, 0
  %4051 = bitcast i32 %4050 to float
  %4052 = fadd fast float %3962, 3.600000e+01
  %4053 = fptosi float %4052 to i32
  %4054 = shl nsw i32 %4053, 2
  %4055 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4054, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4056 = extractvalue %dx.types.ResRet.i32 %4055, 0
  %4057 = extractvalue %dx.types.ResRet.i32 %4055, 1
  %4058 = extractvalue %dx.types.ResRet.i32 %4055, 2
  %4059 = extractvalue %dx.types.ResRet.i32 %4055, 3
  %4060 = bitcast i32 %4056 to float
  %4061 = bitcast i32 %4057 to float
  %4062 = bitcast i32 %4058 to float
  %4063 = bitcast i32 %4059 to float
  %4064 = fadd fast float %3962, 4.000000e+01
  %4065 = fptosi float %4064 to i32
  %4066 = shl nsw i32 %4065, 2
  %4067 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4066, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4068 = extractvalue %dx.types.ResRet.i32 %4067, 0
  %4069 = bitcast i32 %4068 to float
  %4070 = fadd fast float %3962, 4.400000e+01
  %4071 = fptosi float %4070 to i32
  %4072 = shl nsw i32 %4071, 2
  %4073 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1593, i32 %4072, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4074 = extractvalue %dx.types.ResRet.i32 %4073, 0
  %4075 = extractvalue %dx.types.ResRet.i32 %4073, 1
  %4076 = extractvalue %dx.types.ResRet.i32 %4073, 2
  %4077 = extractvalue %dx.types.ResRet.i32 %4073, 3
  %4078 = bitcast i32 %4074 to float
  %4079 = bitcast i32 %4075 to float
  %4080 = bitcast i32 %4076 to float
  %4081 = bitcast i32 %4077 to float
  br i1 %2882, label %4104, label %4082

; <label>:4082                                    ; preds = %3953
  %4083 = fptoui float %2675 to i32
  %4084 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1599, i32 %4083, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4085 = extractvalue %dx.types.ResRet.i32 %4084, 0
  %4086 = and i32 %4085, 255
  %4087 = uitofp i32 %4086 to float
  %4088 = fmul fast float %1246, 0x3F70101020000000
  %4089 = fmul fast float %4088, %4087
  %4090 = lshr i32 %4085, 8
  %4091 = and i32 %4090, 255
  %4092 = uitofp i32 %4091 to float
  %4093 = fmul fast float %4092, 0x3F70101020000000
  %4094 = call float @dx.op.binary.f32(i32 35, float %1244, float %4093)  ; FMax(a,b)
  %4095 = lshr i32 %4085, 16
  %4096 = and i32 %4095, 255
  %4097 = uitofp i32 %4096 to float
  %4098 = fmul fast float %4097, 0x3F70101020000000
  %4099 = call float @dx.op.binary.f32(i32 35, float %1241, float %4098)  ; FMax(a,b)
  %4100 = lshr i32 %4085, 24
  %4101 = uitofp i32 %4100 to float
  %4102 = fmul fast float %4101, 0x3F70101020000000
  %4103 = call float @dx.op.binary.f32(i32 35, float %1243, float %4102)  ; FMax(a,b)
  br label %4104

; <label>:4104                                    ; preds = %4082, %3953
  %4105 = phi float [ %1243, %3953 ], [ %4103, %4082 ]
  %4106 = phi float [ %1241, %3953 ], [ %4099, %4082 ]
  %4107 = phi float [ %1244, %3953 ], [ %4094, %4082 ]
  %4108 = phi float [ %1246, %3953 ], [ %4089, %4082 ]
  %4109 = fcmp fast ogt float %1327, 0.000000e+00
  br i1 %4109, label %4110, label %4214

; <label>:4110                                    ; preds = %4104
  %4111 = call float @dx.op.binary.f32(i32 35, float %3960, float %3961)  ; FMax(a,b)
  %4112 = call float @dx.op.binary.f32(i32 35, float %3959, float %4111)  ; FMax(a,b)
  %4113 = call float @dx.op.binary.f32(i32 36, float %3960, float %3961)  ; FMin(a,b)
  %4114 = call float @dx.op.binary.f32(i32 36, float %3959, float %4113)  ; FMin(a,b)
  %4115 = fsub fast float %4112, %4114
  %4116 = fcmp fast une float %4112, 0.000000e+00
  %4117 = fdiv fast float %4115, %4112
  %4118 = select i1 %4116, float %4117, float 0.000000e+00
  %4119 = fdiv fast float 1.000000e+00, %4115
  %4120 = fcmp fast oeq float %4115, 0.000000e+00
  %4121 = select i1 %4120, float 0.000000e+00, float %4119
  %4122 = fcmp fast oeq float %3959, %4112
  br i1 %4122, label %4123, label %4126

; <label>:4123                                    ; preds = %4110
  %4124 = fsub fast float %3960, %3961
  %4125 = fmul fast float %4121, %4124
  br label %4136

; <label>:4126                                    ; preds = %4110
  %4127 = fcmp fast oeq float %3960, %4112
  br i1 %4127, label %4128, label %4132

; <label>:4128                                    ; preds = %4126
  %4129 = fsub fast float %3961, %3959
  %4130 = fmul fast float %4121, %4129
  %4131 = fadd fast float %4130, 2.000000e+00
  br label %4136

; <label>:4132                                    ; preds = %4126
  %4133 = fsub fast float %3959, %3960
  %4134 = fmul fast float %4121, %4133
  %4135 = fadd fast float %4134, 4.000000e+00
  br label %4136

; <label>:4136                                    ; preds = %4132, %4128, %4123
  %4137 = phi float [ %4125, %4123 ], [ %4131, %4128 ], [ %4135, %4132 ]
  %4138 = fmul fast float %4137, 0x3FC5555560000000
  %4139 = call float @dx.op.unary.f32(i32 22, float %4138)  ; Frc(value)
  %4140 = fmul fast float %4139, %1185
  %4141 = fmul fast float %4118, %1186
  %4142 = fmul fast float %4112, %1187
  %4143 = fadd fast float %4140, 0x3FE5555560000000
  %4144 = fadd fast float %4140, 0x3FD5555560000000
  %4145 = call float @dx.op.unary.f32(i32 22, float %4140)  ; Frc(value)
  %4146 = call float @dx.op.unary.f32(i32 22, float %4143)  ; Frc(value)
  %4147 = call float @dx.op.unary.f32(i32 22, float %4144)  ; Frc(value)
  %4148 = fmul fast float %4145, 2.000000e+00
  %4149 = fmul fast float %4146, 2.000000e+00
  %4150 = fmul fast float %4147, 2.000000e+00
  %4151 = fadd fast float %4148, -1.000000e+00
  %4152 = fadd fast float %4149, -1.000000e+00
  %4153 = fadd fast float %4150, -1.000000e+00
  %4154 = call float @dx.op.unary.f32(i32 6, float %4151)  ; FAbs(value)
  %4155 = call float @dx.op.unary.f32(i32 6, float %4152)  ; FAbs(value)
  %4156 = call float @dx.op.unary.f32(i32 6, float %4153)  ; FAbs(value)
  %4157 = fmul fast float %4154, 3.000000e+00
  %4158 = fmul fast float %4155, 3.000000e+00
  %4159 = fmul fast float %4156, 3.000000e+00
  %4160 = fadd fast float %4157, -1.000000e+00
  %4161 = fadd fast float %4158, -1.000000e+00
  %4162 = fadd fast float %4159, -1.000000e+00
  %4163 = call float @dx.op.unary.f32(i32 7, float %4160)  ; Saturate(value)
  %4164 = call float @dx.op.unary.f32(i32 7, float %4161)  ; Saturate(value)
  %4165 = call float @dx.op.unary.f32(i32 7, float %4162)  ; Saturate(value)
  %4166 = fadd fast float %4163, -1.000000e+00
  %4167 = fadd fast float %4164, -1.000000e+00
  %4168 = fadd fast float %4165, -1.000000e+00
  %4169 = fmul fast float %4166, %4141
  %4170 = fmul fast float %4167, %4141
  %4171 = fmul fast float %4168, %4141
  %4172 = fadd fast float %4169, 1.000000e+00
  %4173 = fadd fast float %4170, 1.000000e+00
  %4174 = fadd fast float %4171, 1.000000e+00
  %4175 = fmul fast float %4172, %4142
  %4176 = fmul fast float %4173, %4142
  %4177 = fmul fast float %4174, %4142
  %4178 = fmul fast float %3698, %1325
  %4179 = fsub fast float %4175, %3959
  %4180 = fsub fast float %4176, %3960
  %4181 = fsub fast float %4177, %3961
  %4182 = fmul fast float %4179, %1327
  %4183 = fmul fast float %4180, %1327
  %4184 = fmul fast float %4181, %1327
  %4185 = fadd fast float %4182, %3959
  %4186 = fadd fast float %4183, %3960
  %4187 = fadd fast float %4184, %3961
  %4188 = fsub fast float %4178, %3698
  %4189 = fmul fast float %4188, %1327
  %4190 = fadd fast float %4189, %3698
  %4191 = fsub fast float %3150, %761
  %4192 = fsub fast float %3151, %762
  %4193 = fsub fast float %3152, %763
  %4194 = fmul fast float %4191, %1326
  %4195 = fmul fast float %4192, %1326
  %4196 = fmul fast float %4193, %1326
  %4197 = fsub fast float %761, %3150
  %4198 = fadd fast float %4197, %4194
  %4199 = fsub fast float %762, %3151
  %4200 = fadd fast float %4199, %4195
  %4201 = fsub fast float %763, %3152
  %4202 = fadd fast float %4201, %4196
  %4203 = fmul fast float %4198, %1327
  %4204 = fmul fast float %4200, %1327
  %4205 = fmul fast float %4202, %1327
  %4206 = fadd fast float %4203, %3150
  %4207 = fadd fast float %4204, %3151
  %4208 = fadd fast float %4205, %3152
  %4209 = call float @dx.op.dot3.f32(i32 55, float %4206, float %4207, float %4208, float %4206, float %4207, float %4208)  ; Dot3(ax,ay,az,bx,by,bz)
  %4210 = call float @dx.op.unary.f32(i32 25, float %4209)  ; Rsqrt(value)
  %4211 = fmul fast float %4210, %4206
  %4212 = fmul fast float %4210, %4207
  %4213 = fmul fast float %4210, %4208
  br label %4214

; <label>:4214                                    ; preds = %4136, %4104
  %4215 = phi float [ %4211, %4136 ], [ %3150, %4104 ]
  %4216 = phi float [ %4212, %4136 ], [ %3151, %4104 ]
  %4217 = phi float [ %4213, %4136 ], [ %3152, %4104 ]
  %4218 = phi float [ %4185, %4136 ], [ %3959, %4104 ]
  %4219 = phi float [ %4186, %4136 ], [ %3960, %4104 ]
  %4220 = phi float [ %4187, %4136 ], [ %3961, %4104 ]
  %4221 = phi float [ %4190, %4136 ], [ %3698, %4104 ]
  %4222 = fmul fast float %3955, %3699
  %4223 = fsub fast float %3731, %1143
  %4224 = fsub fast float %3732, %1144
  %4225 = fsub fast float %3733, %1145
  %4226 = fmul fast float %4105, %1318
  %4227 = fmul fast float %3971, %4223
  %4228 = fmul fast float %3971, %4224
  %4229 = fmul fast float %3971, %4225
  %4230 = call float @dx.op.unary.f32(i32 7, float %4226)  ; Saturate(value)
  %4231 = fcmp fast ogt float %4230, 0.000000e+00
  br i1 %4231, label %4232, label %4255

; <label>:4232                                    ; preds = %4214
  %4233 = call float @dx.op.dot3.f32(i32 55, float %3150, float %3151, float %3152, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4234 = fmul fast float %4233, 0x3FC99999A0000000
  %4235 = fmul fast float %4233, 0x3FD3333340000000
  %4236 = fadd fast float %4234, 5.000000e-01
  %4237 = fadd fast float %4236, %4235
  %4238 = call float @dx.op.unary.f32(i32 7, float %4237)  ; Saturate(value)
  %4239 = fmul fast float %4238, %4238
  %4240 = fmul fast float %4239, %4230
  %4241 = fsub fast float 0x3FD9D9D9E0000000, %4218
  %4242 = fsub fast float 0x3FD4141420000000, %4219
  %4243 = fsub fast float 0x3FCD9D9DA0000000, %4220
  %4244 = fmul fast float %4240, %4241
  %4245 = fmul fast float %4240, %4242
  %4246 = fmul fast float %4240, %4243
  %4247 = fadd fast float %4244, %4218
  %4248 = fadd fast float %4245, %4219
  %4249 = fadd fast float %4246, %4220
  %4250 = fsub fast float 1.000000e+00, %4221
  %4251 = fmul fast float %4240, %4250
  %4252 = fadd fast float %4251, %4221
  %4253 = fmul fast float %4240, %4222
  %4254 = fsub fast float %4222, %4253
  br label %4255

; <label>:4255                                    ; preds = %4232, %4214
  %4256 = phi float [ %4254, %4232 ], [ %4222, %4214 ]
  %4257 = phi float [ %4252, %4232 ], [ %4221, %4214 ]
  %4258 = phi float [ %4247, %4232 ], [ %4218, %4214 ]
  %4259 = phi float [ %4248, %4232 ], [ %4219, %4214 ]
  %4260 = phi float [ %4249, %4232 ], [ %4220, %4214 ]
  %4261 = phi float [ %4240, %4232 ], [ 0.000000e+00, %4214 ]
  %4262 = fsub fast float 1.000000e+00, %4261
  %4263 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2659, i32 %2658, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4264 = extractvalue %dx.types.ResRet.f32 %4263, 3
  %4265 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2659, i32 %2658, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4266 = extractvalue %dx.types.ResRet.f32 %4265, 3
  %4267 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2659, i32 %2658, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4268 = extractvalue %dx.types.ResRet.f32 %4267, 3
  %4269 = fcmp fast ogt float %4051, 0.000000e+00
  %4270 = fcmp fast ogt float %4069, 0.000000e+00
  %4271 = or i1 %4269, %4270
  %4272 = fcmp fast ogt float %4079, 0.000000e+00
  %4273 = or i1 %4271, %4272
  br i1 %4273, label %4274, label %4418

; <label>:4274                                    ; preds = %4255
  %4275 = fadd fast float %4229, %1142
  %4276 = fadd fast float %4228, %1141
  %4277 = fadd fast float %4227, %1140
  %4278 = call float @dx.op.dot3.f32(i32 55, float %4042, float %4043, float %4044, float %4277, float %4276, float %4275)  ; Dot3(ax,ay,az,bx,by,bz)
  %4279 = fsub fast float %4278, %4045
  %4280 = fdiv fast float %4279, %4078
  %4281 = call float @dx.op.unary.f32(i32 7, float %4280)  ; Saturate(value)
  %4282 = fmul fast float %4281, 2.000000e+00
  %4283 = fsub fast float 3.000000e+00, %4282
  %4284 = fmul fast float %4281, %4281
  %4285 = fmul fast float %4284, %4283
  %4286 = fsub fast float 1.000000e+00, %4285
  %4287 = fmul fast float %4286, %4051
  %4288 = fcmp fast olt float %3969, 1.000000e+00
  %4289 = fcmp fast ogt float %4033, 0.000000e+00
  %4290 = or i1 %4288, %4289
  br i1 %4290, label %4291, label %4362

; <label>:4291                                    ; preds = %4274
  %4292 = fmul fast float %1206, %666
  %4293 = fmul fast float %1206, %667
  %4294 = call float @dx.op.unary.f32(i32 84, float %4292)  ; DerivCoarseY(value)
  %4295 = call float @dx.op.unary.f32(i32 84, float %4293)  ; DerivCoarseY(value)
  %4296 = call float @dx.op.unary.f32(i32 83, float %4292)  ; DerivCoarseX(value)
  %4297 = call float @dx.op.unary.f32(i32 83, float %4293)  ; DerivCoarseX(value)
  %4298 = fmul fast float %1614, %4296
  %4299 = fmul fast float %1614, %4297
  %4300 = fmul fast float %1617, %4294
  %4301 = fmul fast float %1617, %4295
  %4302 = icmp ne i32 %1337, -1
  %4303 = and i32 %3954, 65535
  %4304 = icmp eq i32 %1337, %4303
  %4305 = and i1 %4302, %4304
  br i1 %4305, label %4306, label %4324

; <label>:4306                                    ; preds = %4291
  %4307 = call float @dx.op.dot2.f32(i32 54, float %4298, float %4299, float %4298, float %4299)  ; Dot2(ax,ay,bx,by)
  %4308 = call float @dx.op.dot2.f32(i32 54, float %4300, float %4301, float %4300, float %4301)  ; Dot2(ax,ay,bx,by)
  %4309 = call float @dx.op.unary.f32(i32 24, float %4307)  ; Sqrt(value)
  %4310 = call float @dx.op.unary.f32(i32 24, float %4308)  ; Sqrt(value)
  %4311 = call float @dx.op.binary.f32(i32 35, float %4309, float %4310)  ; FMax(a,b)
  %4312 = call float @dx.op.binary.f32(i32 36, float %4309, float %4310)  ; FMin(a,b)
  %4313 = fdiv fast float %4311, %4312
  %4314 = call float @dx.op.unary.f32(i32 28, float %4313)  ; Round_pi(value)
  %4315 = call float @dx.op.binary.f32(i32 36, float %4314, float 4.000000e+00)  ; FMin(a,b)
  %4316 = fmul fast float %4311, 8.192000e+03
  %4317 = fdiv fast float %4316, %4315
  %4318 = call float @dx.op.unary.f32(i32 23, float %4317)  ; Log(value)
  %4319 = fptoui float %4318 to i32
  %4320 = shl i32 %4319, 20
  %4321 = and i32 %4320, 15728640
  %4322 = and i32 %3954, -15728641
  %4323 = or i32 %4321, %4322
  br label %4324

; <label>:4324                                    ; preds = %4306, %4291
  %4325 = phi i32 [ %4323, %4306 ], [ %3954, %4291 ]
  %4326 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1413, %dx.types.Handle %1644, float %4292, float %4293, float undef, float undef, i32 0, i32 0, i32 undef, float %4298, float %4299, float undef, float %4300, float %4301, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4327 = extractvalue %dx.types.ResRet.f32 %4326, 2
  %4328 = extractvalue %dx.types.ResRet.f32 %4326, 3
  br i1 %4289, label %4329, label %4343

; <label>:4329                                    ; preds = %4324
  %4330 = fmul fast float %4327, %4327
  %4331 = fmul fast float %4330, %4020
  %4332 = fmul fast float %4330, %4021
  %4333 = fmul fast float %4330, %4022
  %4334 = fsub fast float %4331, %4020
  %4335 = fsub fast float %4332, %4021
  %4336 = fsub fast float %4333, %4022
  %4337 = fmul fast float %4334, %4033
  %4338 = fmul fast float %4335, %4033
  %4339 = fmul fast float %4336, %4033
  %4340 = fadd fast float %4337, %4020
  %4341 = fadd fast float %4338, %4021
  %4342 = fadd fast float %4339, %4022
  br label %4343

; <label>:4343                                    ; preds = %4329, %4324
  %4344 = phi float [ %4340, %4329 ], [ %4020, %4324 ]
  %4345 = phi float [ %4341, %4329 ], [ %4021, %4324 ]
  %4346 = phi float [ %4342, %4329 ], [ %4022, %4324 ]
  br i1 %4288, label %4347, label %4362

; <label>:4347                                    ; preds = %4343
  %4348 = fmul fast float %3969, %1204
  %4349 = fsub fast float 1.000000e+00, %3970
  %4350 = fsub fast float 2.000000e+00, %3970
  %4351 = fsub fast float 1.000000e+00, %4348
  %4352 = fmul fast float %4351, %4350
  %4353 = fsub fast float %4349, %4352
  %4354 = fadd fast float %4353, %4328
  %4355 = call float @dx.op.unary.f32(i32 7, float %4354)  ; Saturate(value)
  %4356 = fdiv fast float %4355, %4349
  %4357 = call float @dx.op.unary.f32(i32 7, float %4356)  ; Saturate(value)
  %4358 = fmul fast float %4357, 2.000000e+00
  %4359 = fsub fast float 3.000000e+00, %4358
  %4360 = fmul fast float %4357, %4357
  %4361 = fmul fast float %4360, %4359
  br label %4362

; <label>:4362                                    ; preds = %4347, %4343, %4274
  %4363 = phi i32 [ %4325, %4347 ], [ %4325, %4343 ], [ %3954, %4274 ]
  %4364 = phi float [ %4344, %4347 ], [ %4344, %4343 ], [ %4020, %4274 ]
  %4365 = phi float [ %4345, %4347 ], [ %4345, %4343 ], [ %4021, %4274 ]
  %4366 = phi float [ %4346, %4347 ], [ %4346, %4343 ], [ %4022, %4274 ]
  %4367 = phi float [ %4361, %4347 ], [ 1.000000e+00, %4343 ], [ 1.000000e+00, %4274 ]
  %4368 = fadd fast float %1140, %484
  %4369 = fsub fast float %4368, %4264
  %4370 = fadd fast float %1141, %485
  %4371 = fsub fast float %4370, %4266
  %4372 = fadd fast float %1142, %486
  %4373 = fsub fast float %4372, %4268
  %4374 = call float @dx.op.dot3.f32(i32 55, float %4369, float %4371, float %4373, float %4060, float %4061, float %4062)  ; Dot3(ax,ay,az,bx,by,bz)
  %4375 = fsub fast float %4374, %4063
  %4376 = fdiv fast float %4375, %4078
  %4377 = call float @dx.op.unary.f32(i32 7, float %4376)  ; Saturate(value)
  %4378 = fmul fast float %4377, 2.000000e+00
  %4379 = fsub fast float 3.000000e+00, %4378
  %4380 = fmul fast float %4377, %4377
  %4381 = fmul fast float %4380, %4379
  %4382 = fsub fast float 1.000000e+00, %4381
  %4383 = fmul fast float %4382, %4069
  %4384 = call float @dx.op.binary.f32(i32 35, float %4287, float %4383)  ; FMax(a,b)
  %4385 = call float @dx.op.binary.f32(i32 35, float %4384, float %4079)  ; FMax(a,b)
  %4386 = call float @dx.op.dot3.f32(i32 55, float %3150, float %3151, float %3152, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4387 = fmul fast float %4386, 5.000000e-01
  %4388 = fadd fast float %4387, 5.000000e-01
  %4389 = call float @dx.op.unary.f32(i32 7, float %4388)  ; Saturate(value)
  %4390 = fmul fast float %4080, %3703
  %4391 = fsub fast float 1.000000e+00, %4390
  %4392 = fmul fast float %4389, %4391
  %4393 = fadd fast float %4392, -1.000000e+00
  %4394 = fmul fast float %4393, %4081
  %4395 = fadd fast float %4394, 1.000000e+00
  %4396 = fmul fast float %4385, %4023
  %4397 = fmul fast float %4396, %4395
  %4398 = fcmp fast oeq float %3969, 1.000000e+00
  %4399 = fmul fast float %4397, %1204
  %4400 = select i1 %4398, float %4399, float %4397
  %4401 = fmul fast float %4400, %4367
  %4402 = fsub fast float %4364, %4258
  %4403 = fsub fast float %4365, %4259
  %4404 = fsub fast float %4366, %4260
  %4405 = fmul fast float %4401, %4402
  %4406 = fmul fast float %4401, %4403
  %4407 = fmul fast float %4401, %4404
  %4408 = fadd fast float %4405, %4258
  %4409 = fadd fast float %4406, %4259
  %4410 = fadd fast float %4407, %4260
  %4411 = fsub fast float %4031, %4257
  %4412 = fmul fast float %4401, %4411
  %4413 = fadd fast float %4412, %4257
  %4414 = fsub fast float %4032, %4256
  %4415 = fmul fast float %4401, %4414
  %4416 = fadd fast float %4415, %4256
  %4417 = fsub fast float 1.000000e+00, %4401
  br label %4418

; <label>:4418                                    ; preds = %4362, %4255
  %4419 = phi i32 [ %4363, %4362 ], [ %3954, %4255 ]
  %4420 = phi float [ %4416, %4362 ], [ %4256, %4255 ]
  %4421 = phi float [ %4413, %4362 ], [ %4257, %4255 ]
  %4422 = phi float [ %4408, %4362 ], [ %4258, %4255 ]
  %4423 = phi float [ %4409, %4362 ], [ %4259, %4255 ]
  %4424 = phi float [ %4410, %4362 ], [ %4260, %4255 ]
  %4425 = phi float [ %4401, %4362 ], [ 0.000000e+00, %4255 ]
  %4426 = phi float [ %4417, %4362 ], [ 1.000000e+00, %4255 ]
  %4427 = call float @dx.op.binary.f32(i32 35, float %4262, float %4425)  ; FMax(a,b)
  %4428 = fmul fast float %4426, %3956
  %4429 = fmul fast float %4426, %3957
  %4430 = fmul fast float %4426, %3958
  %4431 = fcmp fast ogt float %1205, 0.000000e+00
  %4432 = select i1 %4431, float %4011, float %1249
  %4433 = fcmp fast ogt float %1328, 0.000000e+00
  br i1 %4433, label %4434, label %4525

; <label>:4434                                    ; preds = %4418
  %4435 = fmul fast float %484, 0x3FB99999A0000000
  %4436 = fmul fast float %485, 0x3FB99999A0000000
  %4437 = fmul fast float %486, 0x3FB99999A0000000
  %4438 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1583, %dx.types.Handle %3729, float %4435, float %4436, float %4437, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4439 = extractvalue %dx.types.ResRet.f32 %4438, 0
  %4440 = extractvalue %dx.types.ResRet.f32 %4438, 1
  %4441 = extractvalue %dx.types.ResRet.f32 %4438, 2
  %4442 = extractvalue %dx.types.ResRet.f32 %4438, 3
  %4443 = fadd fast float %4439, -5.000000e-01
  %4444 = fadd fast float %4440, -5.000000e-01
  %4445 = fadd fast float %4441, -5.000000e-01
  %4446 = fadd fast float %4442, -5.000000e-01
  %4447 = fmul fast float %4443, 2.000000e+00
  %4448 = fmul fast float %4444, 2.000000e+00
  %4449 = fmul fast float %4445, 2.000000e+00
  %4450 = fmul fast float %4446, 2.000000e+00
  %4451 = fmul fast float %4215, 5.000000e-01
  %4452 = fmul fast float %4216, 5.000000e-01
  %4453 = fmul fast float %4217, 5.000000e-01
  %4454 = fsub fast float %484, %1188
  %4455 = fadd fast float %4454, %4451
  %4456 = fadd fast float %4455, %4447
  %4457 = fsub fast float %485, %1189
  %4458 = fadd fast float %4457, %4452
  %4459 = fadd fast float %4458, %4448
  %4460 = fsub fast float %486, %1190
  %4461 = fadd fast float %4460, %4453
  %4462 = fadd fast float %4461, %4449
  %4463 = fsub fast float %4450, %1191
  %4464 = fmul fast float %4456, %4456
  %4465 = fmul fast float %4459, %4459
  %4466 = fmul fast float %4462, %4462
  %4467 = fmul fast float %4463, %4463
  %4468 = fadd fast float %4465, %4467
  %4469 = fadd fast float %4468, %4464
  %4470 = fadd fast float %4469, %4466
  %4471 = call float @dx.op.unary.f32(i32 24, float %4470)  ; Sqrt(value)
  %4472 = fmul fast float %4471, 5.000000e-01
  %4473 = fmul fast float %3038, 0x3F2A36E2E0000000
  %4474 = fsub fast float %4472, %4473
  %4475 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1573, %dx.types.Handle %3729, float %4474, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4476 = extractvalue %dx.types.ResRet.f32 %4475, 0
  %4477 = extractvalue %dx.types.ResRet.f32 %4475, 1
  %4478 = extractvalue %dx.types.ResRet.f32 %4475, 2
  %4479 = fsub fast float 1.000000e+00, %2981
  %4480 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4481 = extractvalue %dx.types.CBufRet.f32 %4480, 3
  %4482 = fmul fast float %1123, 2.000000e+00
  %4483 = fmul fast float %4482, %1328
  %4484 = fmul fast float %4483, %4479
  %4485 = fmul fast float %4484, %4476
  %4486 = fmul fast float %1124, 2.000000e+00
  %4487 = fmul fast float %4486, %1328
  %4488 = fmul fast float %4487, %4479
  %4489 = fmul fast float %4488, %4477
  %4490 = fmul fast float %1125, 2.000000e+00
  %4491 = fmul fast float %4490, %1328
  %4492 = fmul fast float %4491, %4479
  %4493 = fmul fast float %4492, %4478
  %4494 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4495 = extractvalue %dx.types.CBufRet.f32 %4494, 0
  %4496 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4497 = extractvalue %dx.types.CBufRet.f32 %4496, 1
  %4498 = fmul fast float %4497, %4495
  %4499 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %53, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4500 = extractvalue %dx.types.CBufRet.i32 %4499, 1
  %4501 = icmp eq i32 %4500, 0
  br i1 %4501, label %4507, label %4502

; <label>:4502                                    ; preds = %4434
  %4503 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %4504 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %4503, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4505 = extractvalue %dx.types.ResRet.i32 %4504, 0
  %4506 = bitcast i32 %4505 to float
  br label %4507

; <label>:4507                                    ; preds = %4502, %4434
  %4508 = phi float [ %4506, %4502 ], [ 1.000000e+00, %4434 ]
  %4509 = fmul fast float %4498, %4508
  %4510 = extractvalue %dx.types.CBufRet.f32 %4496, 0
  %4511 = fmul fast float %4509, %4510
  %4512 = fdiv fast float %4485, %4511
  %4513 = fdiv fast float %4489, %4511
  %4514 = fdiv fast float %4493, %4511
  %4515 = call float @dx.op.binary.f32(i32 35, float %4512, float 0.000000e+00)  ; FMax(a,b)
  %4516 = call float @dx.op.binary.f32(i32 35, float %4513, float 0.000000e+00)  ; FMax(a,b)
  %4517 = call float @dx.op.binary.f32(i32 35, float %4514, float 0.000000e+00)  ; FMax(a,b)
  %4518 = fadd fast float %4481, 1.000000e+00
  %4519 = fmul fast float %4515, %4518
  %4520 = fmul fast float %4516, %4518
  %4521 = fmul fast float %4517, %4518
  %4522 = fadd fast float %4519, %4428
  %4523 = fadd fast float %4520, %4429
  %4524 = fadd fast float %4521, %4430
  br label %4525

; <label>:4525                                    ; preds = %4507, %4418
  %4526 = phi float [ %4522, %4507 ], [ %4428, %4418 ]
  %4527 = phi float [ %4523, %4507 ], [ %4429, %4418 ]
  %4528 = phi float [ %4524, %4507 ], [ %4430, %4418 ]
  %4529 = call float @dx.op.dot3.f32(i32 55, float %3988, float %3989, float %3990, float %4227, float %4228, float %4229)  ; Dot3(ax,ay,az,bx,by,bz)
  %4530 = fadd fast float %4432, %3979
  %4531 = fcmp fast oeq float %3979, %4530
  %4532 = fadd fast float %3979, 0x3F1A36E2E0000000
  %4533 = select i1 %4531, float %4532, float %4530
  %4534 = fsub fast float %4533, %3979
  %4535 = fsub fast float %4529, %3979
  %4536 = fdiv fast float %4535, %4534
  %4537 = call float @dx.op.unary.f32(i32 7, float %4536)  ; Saturate(value)
  %4538 = fmul fast float %4537, 2.000000e+00
  %4539 = fsub fast float 3.000000e+00, %4538
  %4540 = fmul fast float %4537, %4537
  %4541 = fmul fast float %4540, %4539
  %4542 = fsub fast float 1.000000e+00, %4541
  %4543 = fmul fast float %4542, %3991
  %4544 = fadd fast float %1140, %484
  %4545 = fsub fast float %4544, %4264
  %4546 = fadd fast float %1141, %485
  %4547 = fsub fast float %4546, %4266
  %4548 = fadd fast float %1142, %486
  %4549 = fsub fast float %4548, %4268
  %4550 = call float @dx.op.dot3.f32(i32 55, float %4000, float %4001, float %4002, float %4545, float %4547, float %4549)  ; Dot3(ax,ay,az,bx,by,bz)
  %4551 = fadd fast float %4011, %4003
  %4552 = fcmp fast oeq float %4003, %4551
  %4553 = fadd fast float %4003, 0x3F1A36E2E0000000
  %4554 = select i1 %4552, float %4553, float %4551
  %4555 = fsub fast float %4554, %4003
  %4556 = fsub fast float %4550, %4003
  %4557 = fdiv fast float %4556, %4555
  %4558 = call float @dx.op.unary.f32(i32 7, float %4557)  ; Saturate(value)
  %4559 = fmul fast float %4558, 2.000000e+00
  %4560 = fsub fast float 3.000000e+00, %4559
  %4561 = fmul fast float %4558, %4558
  %4562 = fmul fast float %4561, %4560
  %4563 = fsub fast float 1.000000e+00, %4562
  %4564 = fmul fast float %4563, %4010
  %4565 = call float @dx.op.binary.f32(i32 35, float %4543, float %4564)  ; FMax(a,b)
  %4566 = fmul fast float %4526, 0x3F30624DE0000000
  %4567 = fmul fast float %4527, 0x3F30624DE0000000
  %4568 = fmul fast float %4528, 0x3F30624DE0000000
  %4569 = fsub fast float 1.000000e+00, %4427
  %4570 = fcmp fast ogt float %4010, 0.000000e+00
  %4571 = select i1 %4570, float %4565, float %4543
  %4572 = fadd fast float %4566, %1182
  %4573 = fadd fast float %4567, %1183
  %4574 = fadd fast float %4568, %1184
  %4575 = fcmp fast ogt float %3978, 0.000000e+00
  %4576 = select i1 %4575, float %4571, float 0.000000e+00
  %4577 = call float @dx.op.binary.f32(i32 35, float %3498, float %4569)  ; FMax(a,b)
  %4578 = fsub fast float -0.000000e+00, %200
  %4579 = fsub fast float -0.000000e+00, %201
  %4580 = fsub fast float -0.000000e+00, %202
  %4581 = call float @dx.op.dot3.f32(i32 55, float %4578, float %4579, float %4580, float %761, float %762, float %763)  ; Dot3(ax,ay,az,bx,by,bz)
  %4582 = call float @dx.op.unary.f32(i32 6, float %4581)  ; FAbs(value)
  %4583 = call float @dx.op.binary.f32(i32 35, float %4582, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4584 = fdiv fast float 1.000000e+00, %4583
  %4585 = fmul fast float %4584, %1255
  %4586 = fdiv fast float %4585, %1322
  %4587 = fptosi float %58 to i32
  %4588 = fptosi float %59 to i32
  %4589 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %27, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %4590 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4589, i32 0, i32 %4587, i32 %4588, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4591 = extractvalue %dx.types.ResRet.f32 %4590, 0
  %4592 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4593 = extractvalue %dx.types.CBufRet.f32 %4592, 2
  %4594 = extractvalue %dx.types.CBufRet.f32 %4592, 0
  %4595 = extractvalue %dx.types.CBufRet.f32 %4592, 1
  %4596 = fmul fast float %4595, %4591
  %4597 = fsub fast float %4594, %4596
  %4598 = fdiv fast float %4593, %4597
  %4599 = fmul fast float %4595, %139
  %4600 = fsub fast float %4594, %4599
  %4601 = fdiv fast float %4593, %4600
  %4602 = fsub fast float %4598, %4601
  %4603 = fdiv fast float 1.000000e+00, %4586
  %4604 = fmul fast float %4602, %4603
  %4605 = call float @dx.op.unary.f32(i32 7, float %4604)  ; Saturate(value)
  %4606 = fsub fast float %3150, %761
  %4607 = fsub fast float %3151, %762
  %4608 = fsub fast float %3152, %763
  %4609 = fmul fast float %1319, 1.080000e+03
  %4610 = call float @dx.op.dot3.f32(i32 55, float %200, float %201, float %202, float %3150, float %3151, float %3152)  ; Dot3(ax,ay,az,bx,by,bz)
  %4611 = fmul fast float %4610, %4610
  %4612 = fcmp fast oge float %4611, 0.000000e+00
  %4613 = call float @dx.op.unary.f32(i32 24, float %4611)  ; Sqrt(value)
  %4614 = fsub fast float %4613, %4610
  %4615 = fmul fast float %4614, %3150
  %4616 = fmul fast float %4614, %3151
  %4617 = fmul fast float %4614, %3152
  %4618 = fsub fast float %4578, %4615
  %4619 = fsub fast float %4579, %4616
  %4620 = fsub fast float %4580, %4617
  %4621 = select i1 %4612, float %4618, float 0.000000e+00
  %4622 = select i1 %4612, float %4619, float 0.000000e+00
  %4623 = select i1 %4612, float %4620, float 0.000000e+00
  %4624 = fmul fast float %4606, 1.000000e+01
  %4625 = fmul fast float %4607, 1.000000e+01
  %4626 = fmul fast float %4608, 1.000000e+01
  %4627 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4628 = extractvalue %dx.types.CBufRet.f32 %4627, 3
  %4629 = fmul fast float %4628, 1.080000e+03
  %4630 = fmul fast float %4609, %4605
  %4631 = fcmp fast ogt float %1323, 0.000000e+00
  %4632 = select i1 %4631, float %4624, float %4621
  %4633 = select i1 %4631, float %4625, float %4622
  %4634 = select i1 %4631, float %4626, float %4623
  %4635 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4636 = extractvalue %dx.types.CBufRet.f32 %4635, 0
  %4637 = fmul fast float %4600, %4636
  %4638 = fdiv fast float %4593, %4637
  %4639 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4640 = extractvalue %dx.types.CBufRet.f32 %4639, 0
  %4641 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4642 = extractvalue %dx.types.CBufRet.f32 %4641, 0
  %4643 = extractvalue %dx.types.CBufRet.f32 %4639, 1
  %4644 = extractvalue %dx.types.CBufRet.f32 %4641, 1
  %4645 = extractvalue %dx.types.CBufRet.f32 %4639, 2
  %4646 = extractvalue %dx.types.CBufRet.f32 %4641, 2
  %4647 = fmul fast float %4640, %4632
  %4648 = call float @dx.op.tertiary.f32(i32 46, float %4633, float %4643, float %4647)  ; FMad(a,b,c)
  %4649 = call float @dx.op.tertiary.f32(i32 46, float %4634, float %4645, float %4648)  ; FMad(a,b,c)
  %4650 = fmul fast float %4642, %4632
  %4651 = call float @dx.op.tertiary.f32(i32 46, float %4633, float %4644, float %4650)  ; FMad(a,b,c)
  %4652 = call float @dx.op.tertiary.f32(i32 46, float %4634, float %4646, float %4651)  ; FMad(a,b,c)
  %4653 = fmul fast float %4638, %4629
  %4654 = fdiv fast float %4630, %4653
  %4655 = fmul fast float %4654, %4649
  %4656 = fmul fast float %4654, %4652
  %4657 = fadd fast float %4655, %58
  %4658 = fsub fast float %59, %4656
  %4659 = fptosi float %4657 to i32
  %4660 = fptosi float %4658 to i32
  %4661 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4589, i32 0, i32 %4659, i32 %4660, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4662 = extractvalue %dx.types.ResRet.f32 %4661, 0
  %4663 = fmul fast float %4595, %4662
  %4664 = fsub fast float %4594, %4663
  %4665 = fdiv fast float %4593, %4664
  %4666 = fsub fast float %4601, %4665
  %4667 = extractvalue %dx.types.CBufRet.f32 %4627, 2
  %4668 = fmul fast float %4667, %4657
  %4669 = fmul fast float %4628, %4658
  %4670 = call float @dx.op.unary.f32(i32 27, float %4668)  ; Round_ni(value)
  %4671 = call float @dx.op.unary.f32(i32 27, float %4669)  ; Round_ni(value)
  %4672 = call float @dx.op.unary.f32(i32 6, float %4670)  ; FAbs(value)
  %4673 = call float @dx.op.unary.f32(i32 6, float %4671)  ; FAbs(value)
  %4674 = call float @dx.op.binary.f32(i32 35, float %4672, float %4673)  ; FMax(a,b)
  %4675 = call float @dx.op.binary.f32(i32 35, float %4666, float %4674)  ; FMax(a,b)
  %4676 = fcmp fast ogt float %4675, 0.000000e+00
  %4677 = select i1 %4676, float %58, float %4657
  %4678 = select i1 %4676, float %59, float %4658
  %4679 = fptosi float %4677 to i32
  %4680 = fptosi float %4678 to i32
  %4681 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4589, i32 0, i32 %4679, i32 %4680, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4682 = extractvalue %dx.types.ResRet.f32 %4681, 0
  %4683 = fmul fast float %4595, %4682
  %4684 = fsub fast float %4594, %4683
  %4685 = fdiv fast float %4593, %4684
  %4686 = fsub fast float %4685, %4601
  %4687 = fmul fast float %4686, %4603
  %4688 = call float @dx.op.unary.f32(i32 7, float %4687)  ; Saturate(value)
  %4689 = fmul fast float %4688, %4688
  %4690 = fmul fast float %4688, %4577
  %4691 = fcmp fast ogt float %1324, 0.000000e+00
  %4692 = fmul fast float %4667, %4677
  %4693 = fmul fast float %4628, %4678
  %4694 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4695 = extractvalue %dx.types.CBufRet.f32 %4694, 1
  br i1 %4691, label %4696, label %4706, !dx.controlflow.hints !94

; <label>:4696                                    ; preds = %4525
  %4697 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %4698 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4699 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %4697, %dx.types.Handle %4698, float %4692, float %4693, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4700 = extractvalue %dx.types.ResRet.f32 %4699, 0
  %4701 = extractvalue %dx.types.ResRet.f32 %4699, 1
  %4702 = extractvalue %dx.types.ResRet.f32 %4699, 2
  %4703 = fmul fast float %4695, %4700
  %4704 = fmul fast float %4695, %4701
  %4705 = fmul fast float %4695, %4702
  br label %5508

; <label>:4706                                    ; preds = %4525
  %4707 = fdiv fast float %1320, %4653
  %4708 = fmul fast float %4707, %4688
  %4709 = fptoui float %4677 to i32
  %4710 = fptoui float %4678 to i32
  %4711 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4589, i32 0, i32 %4709, i32 %4710, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4712 = extractvalue %dx.types.ResRet.f32 %4711, 0
  %4713 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4714 = extractvalue %dx.types.CBufRet.f32 %4713, 0
  %4715 = extractvalue %dx.types.CBufRet.f32 %4713, 1
  %4716 = extractvalue %dx.types.CBufRet.f32 %4713, 2
  %4717 = extractvalue %dx.types.CBufRet.f32 %4713, 3
  %4718 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4719 = extractvalue %dx.types.CBufRet.f32 %4718, 0
  %4720 = extractvalue %dx.types.CBufRet.f32 %4718, 1
  %4721 = extractvalue %dx.types.CBufRet.f32 %4718, 2
  %4722 = extractvalue %dx.types.CBufRet.f32 %4718, 3
  %4723 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4724 = extractvalue %dx.types.CBufRet.f32 %4723, 0
  %4725 = extractvalue %dx.types.CBufRet.f32 %4723, 1
  %4726 = extractvalue %dx.types.CBufRet.f32 %4723, 2
  %4727 = extractvalue %dx.types.CBufRet.f32 %4723, 3
  %4728 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4729 = extractvalue %dx.types.CBufRet.f32 %4728, 0
  %4730 = extractvalue %dx.types.CBufRet.f32 %4728, 1
  %4731 = extractvalue %dx.types.CBufRet.f32 %4728, 2
  %4732 = extractvalue %dx.types.CBufRet.f32 %4728, 3
  %4733 = uitofp i32 %4709 to float
  %4734 = uitofp i32 %4710 to float
  %4735 = fmul fast float %4733, 2.000000e+00
  %4736 = fmul fast float %4735, %4667
  %4737 = fmul fast float %4734, 2.000000e+00
  %4738 = fmul fast float %4737, %4628
  %4739 = fadd fast float %4736, -1.000000e+00
  %4740 = fsub fast float 1.000000e+00, %4738
  %4741 = fmul fast float %4739, %4714
  %4742 = call float @dx.op.tertiary.f32(i32 46, float %4740, float %4719, float %4741)  ; FMad(a,b,c)
  %4743 = call float @dx.op.tertiary.f32(i32 46, float %4712, float %4724, float %4742)  ; FMad(a,b,c)
  %4744 = fadd fast float %4743, %4729
  %4745 = fmul fast float %4739, %4715
  %4746 = call float @dx.op.tertiary.f32(i32 46, float %4740, float %4720, float %4745)  ; FMad(a,b,c)
  %4747 = call float @dx.op.tertiary.f32(i32 46, float %4712, float %4725, float %4746)  ; FMad(a,b,c)
  %4748 = fadd fast float %4747, %4730
  %4749 = fmul fast float %4739, %4716
  %4750 = call float @dx.op.tertiary.f32(i32 46, float %4740, float %4721, float %4749)  ; FMad(a,b,c)
  %4751 = call float @dx.op.tertiary.f32(i32 46, float %4712, float %4726, float %4750)  ; FMad(a,b,c)
  %4752 = fadd fast float %4751, %4731
  %4753 = fmul fast float %4739, %4717
  %4754 = call float @dx.op.tertiary.f32(i32 46, float %4740, float %4722, float %4753)  ; FMad(a,b,c)
  %4755 = call float @dx.op.tertiary.f32(i32 46, float %4712, float %4727, float %4754)  ; FMad(a,b,c)
  %4756 = fadd fast float %4755, %4732
  %4757 = fdiv fast float %4744, %4756
  %4758 = fdiv fast float %4748, %4756
  %4759 = fdiv fast float %4752, %4756
  %4760 = fsub fast float %484, %4757
  %4761 = fsub fast float %485, %4758
  %4762 = fsub fast float %486, %4759
  %4763 = fmul fast float %4760, %4760
  %4764 = fmul fast float %4761, %4761
  %4765 = fadd fast float %4764, %4763
  %4766 = fmul fast float %4762, %4762
  %4767 = fadd fast float %4765, %4766
  %4768 = call float @dx.op.unary.f32(i32 24, float %4767)  ; Sqrt(value)
  %4769 = fsub fast float 1.000000e+00, %1321
  %4770 = fmul fast float %4708, %4769
  %4771 = fmul fast float %4708, %1322
  %4772 = fmul fast float %4771, %4768
  %4773 = call float @dx.op.binary.f32(i32 35, float %4772, float 0.000000e+00)  ; FMax(a,b)
  %4774 = call float @dx.op.binary.f32(i32 36, float %4773, float %4708)  ; FMin(a,b)
  %4775 = fsub fast float %4708, %4774
  %4776 = fmul fast float %4770, %4775
  %4777 = fadd fast float %4776, %4774
  %4778 = fmul fast float %4777, 4.000000e+00
  %4779 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %12, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %4780 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4781 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %4779, %dx.types.Handle %4780, float %4692, float %4693, float undef, float undef, i32 0, i32 0, i32 undef, float %4778, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4782 = extractvalue %dx.types.ResRet.f32 %4781, 0
  %4783 = extractvalue %dx.types.ResRet.f32 %4781, 1
  %4784 = extractvalue %dx.types.ResRet.f32 %4781, 2
  %4785 = fmul fast float %4695, %4782
  %4786 = fmul fast float %4695, %4783
  %4787 = fmul fast float %4695, %4784
  %4788 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %50, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4789 = extractvalue %dx.types.CBufRet.i32 %4788, 3
  %4790 = and i32 %4789, 1
  %4791 = icmp eq i32 %4790, 0
  br i1 %4791, label %5273, label %4792

; <label>:4792                                    ; preds = %4706
  %4793 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4794 = extractvalue %dx.types.CBufRet.f32 %4793, 0
  %4795 = extractvalue %dx.types.CBufRet.f32 %4793, 1
  %4796 = extractvalue %dx.types.CBufRet.f32 %4793, 3
  %4797 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4798 = extractvalue %dx.types.CBufRet.f32 %4797, 0
  %4799 = extractvalue %dx.types.CBufRet.f32 %4797, 1
  %4800 = extractvalue %dx.types.CBufRet.f32 %4797, 3
  %4801 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4802 = extractvalue %dx.types.CBufRet.f32 %4801, 0
  %4803 = extractvalue %dx.types.CBufRet.f32 %4801, 1
  %4804 = extractvalue %dx.types.CBufRet.f32 %4801, 3
  %4805 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4806 = extractvalue %dx.types.CBufRet.f32 %4805, 0
  %4807 = extractvalue %dx.types.CBufRet.f32 %4805, 1
  %4808 = extractvalue %dx.types.CBufRet.f32 %4805, 3
  %4809 = fmul fast float %4794, %484
  %4810 = call float @dx.op.tertiary.f32(i32 46, float %485, float %4798, float %4809)  ; FMad(a,b,c)
  %4811 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4802, float %4810)  ; FMad(a,b,c)
  %4812 = fadd fast float %4811, %4806
  %4813 = fmul fast float %4795, %484
  %4814 = call float @dx.op.tertiary.f32(i32 46, float %485, float %4799, float %4813)  ; FMad(a,b,c)
  %4815 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4803, float %4814)  ; FMad(a,b,c)
  %4816 = fadd fast float %4815, %4807
  %4817 = fmul fast float %4796, %484
  %4818 = call float @dx.op.tertiary.f32(i32 46, float %485, float %4800, float %4817)  ; FMad(a,b,c)
  %4819 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4804, float %4818)  ; FMad(a,b,c)
  %4820 = fadd fast float %4819, %4808
  %4821 = fdiv fast float %4812, %4820
  %4822 = fdiv fast float %4816, %4820
  %4823 = fmul fast float %4821, 5.000000e-01
  %4824 = fmul fast float %4822, 5.000000e-01
  %4825 = fadd fast float %4823, 5.000000e-01
  %4826 = fsub fast float 5.000000e-01, %4824
  %4827 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4828 = extractvalue %dx.types.CBufRet.f32 %4827, 3
  %4829 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4830 = extractvalue %dx.types.CBufRet.f32 %4829, 3
  %4831 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4832 = extractvalue %dx.types.CBufRet.f32 %4831, 3
  %4833 = fsub fast float %484, %4828
  %4834 = fsub fast float %485, %4830
  %4835 = fsub fast float %486, %4832
  %4836 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4837 = extractvalue %dx.types.CBufRet.f32 %4836, 0
  %4838 = extractvalue %dx.types.CBufRet.f32 %4836, 1
  %4839 = extractvalue %dx.types.CBufRet.f32 %4836, 2
  %4840 = fmul fast float %4833, %4833
  %4841 = fmul fast float %4834, %4834
  %4842 = fadd fast float %4841, %4840
  %4843 = fmul fast float %4835, %4835
  %4844 = fadd fast float %4842, %4843
  %4845 = call float @dx.op.unary.f32(i32 24, float %4844)  ; Sqrt(value)
  %4846 = fsub fast float %4845, %4838
  %4847 = call float @dx.op.binary.f32(i32 35, float %4846, float 0.000000e+00)  ; FMax(a,b)
  %4848 = call float @dx.op.unary.f32(i32 23, float %4847)  ; Log(value)
  %4849 = fmul fast float %4848, %4839
  %4850 = fadd fast float %4849, %4837
  %4851 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4852 = extractvalue %dx.types.CBufRet.f32 %4851, 0
  %4853 = extractvalue %dx.types.CBufRet.f32 %4851, 1
  %4854 = fadd fast float %4825, %4852
  %4855 = fadd fast float %4826, %4853
  %4856 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %11, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %4857 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4858 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4856, %dx.types.Handle %4857, float %4854, float %4855, float %4850, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4859 = extractvalue %dx.types.ResRet.f32 %4858, 0
  %4860 = extractvalue %dx.types.ResRet.f32 %4858, 1
  %4861 = extractvalue %dx.types.ResRet.f32 %4858, 2
  %4862 = extractvalue %dx.types.ResRet.f32 %4858, 3
  %4863 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %50, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4864 = extractvalue %dx.types.CBufRet.i32 %4863, 0
  %4865 = and i32 %4864, 1
  %4866 = icmp eq i32 %4865, 0
  br i1 %4866, label %5273, label %4867

; <label>:4867                                    ; preds = %4792
  %4868 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4869 = extractvalue %dx.types.CBufRet.f32 %4868, 3
  %4870 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4871 = extractvalue %dx.types.CBufRet.f32 %4870, 3
  %4872 = fsub fast float 1.000000e+00, %4871
  %4873 = fmul fast float %4872, %4869
  %4874 = fdiv fast float %4833, %4845
  %4875 = fdiv fast float %4834, %4845
  %4876 = fdiv fast float %4835, %4845
  %4877 = call float @dx.op.binary.f32(i32 36, float %4845, float %4873)  ; FMin(a,b)
  %4878 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4877)  ; FMax(a,b)
  %4879 = fmul fast float %4878, %4874
  %4880 = fmul fast float %4878, %4875
  %4881 = fmul fast float %4878, %4876
  %4882 = fadd fast float %4879, %4828
  %4883 = fadd fast float %4880, %4830
  %4884 = fadd fast float %4881, %4832
  %4885 = fmul fast float %4882, %4794
  %4886 = call float @dx.op.tertiary.f32(i32 46, float %4883, float %4798, float %4885)  ; FMad(a,b,c)
  %4887 = call float @dx.op.tertiary.f32(i32 46, float %4884, float %4802, float %4886)  ; FMad(a,b,c)
  %4888 = fadd fast float %4887, %4806
  %4889 = fmul fast float %4882, %4795
  %4890 = call float @dx.op.tertiary.f32(i32 46, float %4883, float %4799, float %4889)  ; FMad(a,b,c)
  %4891 = call float @dx.op.tertiary.f32(i32 46, float %4884, float %4803, float %4890)  ; FMad(a,b,c)
  %4892 = fadd fast float %4891, %4807
  %4893 = fmul fast float %4882, %4796
  %4894 = call float @dx.op.tertiary.f32(i32 46, float %4883, float %4800, float %4893)  ; FMad(a,b,c)
  %4895 = call float @dx.op.tertiary.f32(i32 46, float %4884, float %4804, float %4894)  ; FMad(a,b,c)
  %4896 = fadd fast float %4895, %4808
  %4897 = fdiv fast float %4888, %4896
  %4898 = fdiv fast float %4892, %4896
  %4899 = fmul fast float %4897, 5.000000e-01
  %4900 = fmul fast float %4898, 5.000000e-01
  %4901 = fadd fast float %4899, 5.000000e-01
  %4902 = fsub fast float 5.000000e-01, %4900
  %4903 = fmul fast float %4879, %4879
  %4904 = fmul fast float %4880, %4880
  %4905 = fadd fast float %4904, %4903
  %4906 = fmul fast float %4881, %4881
  %4907 = fadd fast float %4905, %4906
  %4908 = call float @dx.op.unary.f32(i32 24, float %4907)  ; Sqrt(value)
  %4909 = fsub fast float %4908, %4838
  %4910 = call float @dx.op.binary.f32(i32 35, float %4909, float 0.000000e+00)  ; FMax(a,b)
  %4911 = call float @dx.op.unary.f32(i32 23, float %4910)  ; Log(value)
  %4912 = fmul fast float %4911, %4839
  %4913 = fadd fast float %4912, %4837
  %4914 = fadd fast float %4901, %4852
  %4915 = fadd fast float %4902, %4853
  %4916 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4856, %dx.types.Handle %4857, float %4914, float %4915, float %4913, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4917 = extractvalue %dx.types.ResRet.f32 %4916, 0
  %4918 = extractvalue %dx.types.ResRet.f32 %4916, 1
  %4919 = extractvalue %dx.types.ResRet.f32 %4916, 2
  %4920 = extractvalue %dx.types.ResRet.f32 %4916, 3
  %4921 = extractvalue %dx.types.CBufRet.f32 %4870, 2
  %4922 = call float @dx.op.binary.f32(i32 36, float %4845, float %4921)  ; FMin(a,b)
  %4923 = fsub fast float %4922, %4873
  %4924 = fcmp fast ogt float %4923, 0.000000e+00
  br i1 %4924, label %4925, label %5273

; <label>:4925                                    ; preds = %4867
  %4926 = extractvalue %dx.types.CBufRet.i32 %4863, 1
  %4927 = lshr i32 %4926, 16
  %4928 = and i32 %4927, 255
  %4929 = uitofp i32 %4928 to float
  %4930 = lshr i32 %4926, 8
  %4931 = and i32 %4930, 255
  %4932 = uitofp i32 %4931 to float
  %4933 = and i32 %4926, 255
  %4934 = uitofp i32 %4933 to float
  %4935 = fmul fast float %4934, 0x3F70101020000000
  %4936 = fmul fast float %4932, 0x3F70101020000000
  %4937 = fmul fast float %4929, 0x3F70101020000000
  %4938 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4939 = extractvalue %dx.types.CBufRet.f32 %4938, 3
  %4940 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %50, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4941 = extractvalue %dx.types.CBufRet.i32 %4940, 0
  %4942 = lshr i32 %4941, 16
  %4943 = and i32 %4942, 255
  %4944 = uitofp i32 %4943 to float
  %4945 = lshr i32 %4941, 8
  %4946 = and i32 %4945, 255
  %4947 = uitofp i32 %4946 to float
  %4948 = and i32 %4941, 255
  %4949 = uitofp i32 %4948 to float
  %4950 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4951 = extractvalue %dx.types.CBufRet.f32 %4950, 1
  %4952 = fmul fast float %4951, 0x3F70101020000000
  %4953 = fmul fast float %4952, %4949
  %4954 = fmul fast float %4952, %4947
  %4955 = fmul fast float %4952, %4944
  %4956 = extractvalue %dx.types.CBufRet.f32 %4950, 2
  %4957 = extractvalue %dx.types.CBufRet.f32 %4950, 3
  %4958 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %4959 = extractvalue %dx.types.CBufRet.f32 %4958, 2
  %4960 = call float @dx.op.binary.f32(i32 36, float %4923, float %4959)  ; FMin(a,b)
  %4961 = extractvalue %dx.types.CBufRet.f32 %4958, 3
  %4962 = call float @dx.op.binary.f32(i32 36, float %4923, float %4961)  ; FMin(a,b)
  %4963 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %4964 = extractvalue %dx.types.CBufRet.f32 %4963, 0
  %4965 = fmul fast float %4964, %4960
  %4966 = fmul fast float %4964, %4962
  %4967 = extractvalue %dx.types.CBufRet.f32 %4963, 1
  %4968 = fadd fast float %4965, %4967
  %4969 = fadd fast float %4966, %4967
  %4970 = fmul fast float %4968, %4968
  %4971 = fmul fast float %4970, %4968
  %4972 = fmul fast float %4969, %4969
  %4973 = fmul fast float %4972, %4969
  %4974 = fcmp fast une float %4956, 0.000000e+00
  %4975 = extractvalue %dx.types.CBufRet.f32 %4963, 2
  br i1 %4974, label %4976, label %5104

; <label>:4976                                    ; preds = %4925
  %4977 = fmul fast float %4956, %4875
  %4978 = fdiv fast float 1.000000e+00, %4977
  %4979 = fcmp fast ogt float %4975, 0.000000e+00
  br i1 %4979, label %4980, label %4992

; <label>:4980                                    ; preds = %4976
  %4981 = fmul fast float %4960, %4875
  %4982 = fsub fast float %4883, %4957
  %4983 = fadd fast float %4982, %4981
  %4984 = fmul fast float %4956, 0xBFF7154760000000
  %4985 = fmul fast float %4984, %4983
  %4986 = call float @dx.op.unary.f32(i32 21, float %4985)  ; Exp(value)
  %4987 = fmul fast float %4984, %4982
  %4988 = call float @dx.op.unary.f32(i32 21, float %4987)  ; Exp(value)
  %4989 = fsub fast float %4986, %4988
  %4990 = fmul fast float %4975, %4978
  %4991 = fmul fast float %4990, %4989
  br label %4992

; <label>:4992                                    ; preds = %4980, %4976
  %4993 = phi float [ %4991, %4980 ], [ 0.000000e+00, %4976 ]
  %4994 = call float @dx.op.unary.f32(i32 6, float %4977)  ; FAbs(value)
  %4995 = fcmp fast olt float %4994, 0x3F489374C0000000
  %4996 = fsub fast float %4883, %4957
  %4997 = fmul fast float %4956, 0xBFF7154760000000
  %4998 = fmul fast float %4960, %4875
  %4999 = fadd fast float %4996, %4998
  %5000 = fmul fast float %4997, %4999
  %5001 = call float @dx.op.unary.f32(i32 21, float %5000)  ; Exp(value)
  br i1 %4995, label %5002, label %5052

; <label>:5002                                    ; preds = %4992
  %5003 = fsub fast float %4962, %4960
  %5004 = fmul fast float %5003, %4977
  %5005 = fmul fast float %5004, %5004
  %5006 = fmul fast float %5005, 5.000000e-01
  %5007 = fsub fast float 1.000000e+00, %5004
  %5008 = fadd fast float %5006, %5007
  %5009 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %5010 = extractvalue %dx.types.CBufRet.f32 %5009, 0
  %5011 = extractvalue %dx.types.CBufRet.f32 %5009, 1
  %5012 = extractvalue %dx.types.CBufRet.f32 %5009, 2
  %5013 = fmul fast float %4977, %4977
  %5014 = fmul fast float %5011, %4977
  %5015 = fmul fast float %5013, %5012
  %5016 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %5017 = extractvalue %dx.types.CBufRet.f32 %5016, 0
  %5018 = extractvalue %dx.types.CBufRet.f32 %5016, 1
  %5019 = extractvalue %dx.types.CBufRet.f32 %5016, 2
  %5020 = extractvalue %dx.types.CBufRet.f32 %5016, 3
  %5021 = fmul fast float %4973, %4969
  %5022 = call float @dx.op.dot4.f32(i32 56, float %5021, float %4973, float %4972, float %4969, float %5017, float %5018, float %5019, float %5020)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5023 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %5024 = extractvalue %dx.types.CBufRet.f32 %5023, 0
  %5025 = extractvalue %dx.types.CBufRet.f32 %5023, 1
  %5026 = extractvalue %dx.types.CBufRet.f32 %5023, 2
  %5027 = extractvalue %dx.types.CBufRet.f32 %5023, 3
  %5028 = fmul fast float %4973, %4972
  %5029 = fmul fast float %4972, %4972
  %5030 = call float @dx.op.dot4.f32(i32 56, float %5028, float %5029, float %4973, float %4972, float %5024, float %5025, float %5026, float %5027)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5031 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %5032 = extractvalue %dx.types.CBufRet.f32 %5031, 0
  %5033 = extractvalue %dx.types.CBufRet.f32 %5031, 1
  %5034 = extractvalue %dx.types.CBufRet.f32 %5031, 2
  %5035 = extractvalue %dx.types.CBufRet.f32 %5031, 3
  %5036 = fmul fast float %4973, %4973
  %5037 = call float @dx.op.dot4.f32(i32 56, float %5036, float %5028, float %5021, float %4973, float %5032, float %5033, float %5034, float %5035)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5038 = fmul fast float %5010, %5008
  %5039 = fmul fast float %5014, %5007
  %5040 = call float @dx.op.dot3.f32(i32 55, float %5038, float %5039, float %5015, float %5022, float %5030, float %5037)  ; Dot3(ax,ay,az,bx,by,bz)
  %5041 = fmul fast float %4971, %4968
  %5042 = call float @dx.op.dot4.f32(i32 56, float %5041, float %4971, float %4970, float %4968, float %5017, float %5018, float %5019, float %5020)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5043 = fmul fast float %4971, %4970
  %5044 = fmul fast float %4970, %4970
  %5045 = call float @dx.op.dot4.f32(i32 56, float %5043, float %5044, float %4971, float %4970, float %5024, float %5025, float %5026, float %5027)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5046 = fmul fast float %4971, %4971
  %5047 = call float @dx.op.dot4.f32(i32 56, float %5046, float %5043, float %5041, float %4971, float %5032, float %5033, float %5034, float %5035)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5048 = call float @dx.op.dot3.f32(i32 55, float %5010, float %5014, float %5015, float %5042, float %5045, float %5047)  ; Dot3(ax,ay,az,bx,by,bz)
  %5049 = fsub fast float %5040, %5048
  %5050 = fmul fast float %5001, %5049
  %5051 = fsub fast float -0.000000e+00, %5050
  br label %5083

; <label>:5052                                    ; preds = %4992
  %5053 = fmul fast float %4978, %4978
  %5054 = fmul fast float %5053, %4978
  %5055 = fmul fast float %5054, %4978
  %5056 = fmul fast float %4962, %4875
  %5057 = fadd fast float %4996, %5056
  %5058 = fmul fast float %4997, %5057
  %5059 = call float @dx.op.unary.f32(i32 21, float %5058)  ; Exp(value)
  %5060 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %5061 = extractvalue %dx.types.CBufRet.f32 %5060, 0
  %5062 = extractvalue %dx.types.CBufRet.f32 %5060, 1
  %5063 = extractvalue %dx.types.CBufRet.f32 %5060, 2
  %5064 = extractvalue %dx.types.CBufRet.f32 %5060, 3
  %5065 = call float @dx.op.dot4.f32(i32 56, float %4973, float %4972, float %4969, float 1.000000e+00, float %5061, float %5062, float %5063, float %5064)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5066 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5067 = extractvalue %dx.types.CBufRet.f32 %5066, 0
  %5068 = extractvalue %dx.types.CBufRet.f32 %5066, 1
  %5069 = extractvalue %dx.types.CBufRet.f32 %5066, 2
  %5070 = call float @dx.op.dot3.f32(i32 55, float %4972, float %4969, float 1.000000e+00, float %5067, float %5068, float %5069)  ; Dot3(ax,ay,az,bx,by,bz)
  %5071 = extractvalue %dx.types.CBufRet.f32 %4958, 0
  %5072 = extractvalue %dx.types.CBufRet.f32 %4958, 1
  %5073 = call float @dx.op.dot2.f32(i32 54, float %4969, float 1.000000e+00, float %5071, float %5072)  ; Dot2(ax,ay,bx,by)
  %5074 = extractvalue %dx.types.CBufRet.f32 %5066, 3
  %5075 = call float @dx.op.dot4.f32(i32 56, float %4978, float %5053, float %5054, float %5055, float %5065, float %5070, float %5073, float %5074)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5076 = fmul fast float %5075, %5059
  %5077 = call float @dx.op.dot4.f32(i32 56, float %4971, float %4970, float %4968, float 1.000000e+00, float %5061, float %5062, float %5063, float %5064)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5078 = call float @dx.op.dot3.f32(i32 55, float %4970, float %4968, float 1.000000e+00, float %5067, float %5068, float %5069)  ; Dot3(ax,ay,az,bx,by,bz)
  %5079 = call float @dx.op.dot2.f32(i32 54, float %4968, float 1.000000e+00, float %5071, float %5072)  ; Dot2(ax,ay,bx,by)
  %5080 = call float @dx.op.dot4.f32(i32 56, float %4978, float %5053, float %5054, float %5055, float %5077, float %5078, float %5079, float %5074)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5081 = fmul fast float %5080, %5001
  %5082 = fsub fast float %5076, %5081
  br label %5083

; <label>:5083                                    ; preds = %5052, %5002
  %5084 = phi float [ %5051, %5002 ], [ %5082, %5052 ]
  %5085 = fadd fast float %5084, %4993
  %5086 = extractvalue %dx.types.CBufRet.f32 %4963, 3
  %5087 = fcmp fast ogt float %5086, 0.000000e+00
  br i1 %5087, label %5088, label %5121

; <label>:5088                                    ; preds = %5083
  %5089 = fmul fast float %4923, %4875
  %5090 = fadd fast float %5089, %4883
  %5091 = fsub fast float %5090, %4957
  %5092 = fmul fast float %4956, 0xBFF7154760000000
  %5093 = fmul fast float %5092, %5091
  %5094 = call float @dx.op.unary.f32(i32 21, float %5093)  ; Exp(value)
  %5095 = fmul fast float %4962, %4875
  %5096 = fsub fast float %4883, %4957
  %5097 = fadd fast float %5096, %5095
  %5098 = fmul fast float %5092, %5097
  %5099 = call float @dx.op.unary.f32(i32 21, float %5098)  ; Exp(value)
  %5100 = fsub fast float %5094, %5099
  %5101 = fmul fast float %5086, %4978
  %5102 = fmul fast float %5101, %5100
  %5103 = fadd fast float %5102, %5085
  br label %5121

; <label>:5104                                    ; preds = %4925
  %5105 = fmul fast float %4975, %4960
  %5106 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5107 = extractvalue %dx.types.CBufRet.f32 %5106, 0
  %5108 = extractvalue %dx.types.CBufRet.f32 %5106, 1
  %5109 = extractvalue %dx.types.CBufRet.f32 %5106, 2
  %5110 = extractvalue %dx.types.CBufRet.f32 %5106, 3
  %5111 = call float @dx.op.dot4.f32(i32 56, float %5107, float %5108, float %5109, float %5110, float %4973, float %4972, float %4969, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5112 = fmul fast float %5111, %4969
  %5113 = call float @dx.op.dot4.f32(i32 56, float %5107, float %5108, float %5109, float %5110, float %4971, float %4970, float %4968, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5114 = fmul fast float %5113, %4968
  %5115 = fadd fast float %5105, %5112
  %5116 = fsub fast float %5114, %5115
  %5117 = extractvalue %dx.types.CBufRet.f32 %4963, 3
  %5118 = fsub fast float %4923, %4962
  %5119 = fmul fast float %5117, %5118
  %5120 = fsub fast float %5116, %5119
  br label %5121

; <label>:5121                                    ; preds = %5104, %5088, %5083
  %5122 = phi float [ %5120, %5104 ], [ %5103, %5088 ], [ %5085, %5083 ]
  %5123 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5122)  ; IsFinite(value)
  br i1 %5123, label %5124, label %5127

; <label>:5124                                    ; preds = %5121
  %5125 = fmul fast float %5122, 0x3FF7154760000000
  %5126 = call float @dx.op.unary.f32(i32 21, float %5125)  ; Exp(value)
  br label %5127

; <label>:5127                                    ; preds = %5124, %5121
  %5128 = phi float [ %5126, %5124 ], [ 0.000000e+00, %5121 ]
  %5129 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5130 = extractvalue %dx.types.CBufRet.i32 %5129, 3
  %5131 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %57, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5132 = extractvalue %dx.types.CBufRet.i32 %5131, 2
  %5133 = and i32 %5130, 255
  %5134 = and i32 %5133, %5132
  %5135 = icmp eq i32 %5134, 0
  br i1 %5135, label %5242, label %5136

; <label>:5136                                    ; preds = %5127
  %5137 = fsub fast float -0.000000e+00, %4874
  %5138 = fsub fast float -0.000000e+00, %4875
  %5139 = fsub fast float -0.000000e+00, %4876
  %5140 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5141 = extractvalue %dx.types.CBufRet.f32 %5140, 0
  %5142 = extractvalue %dx.types.CBufRet.f32 %5140, 1
  %5143 = extractvalue %dx.types.CBufRet.f32 %5140, 2
  %5144 = call float @dx.op.dot3.f32(i32 55, float %5141, float %5142, float %5143, float %5137, float %5138, float %5139)  ; Dot3(ax,ay,az,bx,by,bz)
  %5145 = fmul fast float %4939, %4939
  %5146 = fadd fast float %5145, 1.000000e+00
  %5147 = fmul fast float %4939, 2.000000e+00
  %5148 = fmul fast float %5147, %5144
  %5149 = fadd fast float %5146, %5148
  %5150 = fsub fast float 1.000000e+00, %5145
  %5151 = fmul fast float %5150, 0x3FB45F3060000000
  %5152 = call float @dx.op.unary.f32(i32 24, float %5149)  ; Sqrt(value)
  %5153 = fmul fast float %5149, %5152
  %5154 = call float @dx.op.binary.f32(i32 35, float %5153, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5155 = fdiv fast float %5151, %5154
  %5156 = fmul fast float %4935, %5155
  %5157 = fmul fast float %4936, %5155
  %5158 = fmul fast float %4937, %5155
  %5159 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5160 = extractvalue %dx.types.CBufRet.f32 %5159, 0
  %5161 = extractvalue %dx.types.CBufRet.f32 %5159, 1
  %5162 = extractvalue %dx.types.CBufRet.f32 %5159, 2
  %5163 = fmul fast float %5156, %5160
  %5164 = fmul fast float %5157, %5161
  %5165 = fmul fast float %5158, %5162
  %5166 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5167 = extractvalue %dx.types.CBufRet.i32 %5166, 3
  %5168 = icmp eq i32 %5167, 0
  br i1 %5168, label %5235, label %5169

; <label>:5169                                    ; preds = %5136
  %5170 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5171 = extractvalue %dx.types.CBufRet.f32 %5170, 3
  %5172 = fadd fast float %5171, %4883
  %5173 = fmul fast float %4882, 0x3F50624DE0000000
  %5174 = fmul fast float %4884, 0x3F50624DE0000000
  %5175 = fmul fast float %5172, 0x3F50624DE0000000
  %5176 = fmul fast float %5173, %5173
  %5177 = fmul fast float %5174, %5174
  %5178 = fadd fast float %5176, %5177
  %5179 = fmul fast float %5175, %5175
  %5180 = fadd fast float %5178, %5179
  %5181 = call float @dx.op.unary.f32(i32 24, float %5180)  ; Sqrt(value)
  %5182 = fdiv fast float %5173, %5181
  %5183 = fdiv fast float %5174, %5181
  %5184 = fdiv fast float %5175, %5181
  %5185 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5186 = extractvalue %dx.types.CBufRet.f32 %5185, 0
  %5187 = extractvalue %dx.types.CBufRet.f32 %5185, 1
  %5188 = extractvalue %dx.types.CBufRet.f32 %5185, 2
  %5189 = call float @dx.op.dot3.f32(i32 55, float %5186, float %5188, float %5187, float %5182, float %5183, float %5184)  ; Dot3(ax,ay,az,bx,by,bz)
  %5190 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5191 = extractvalue %dx.types.CBufRet.f32 %5190, 3
  %5192 = fmul fast float %5191, 0x3F50624DE0000000
  %5193 = fmul fast float %5171, 0x3F50624DE0000000
  %5194 = fmul fast float %5192, %5192
  %5195 = fmul fast float %5193, %5193
  %5196 = fsub fast float %5194, %5195
  %5197 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5196)  ; FMax(a,b)
  %5198 = call float @dx.op.unary.f32(i32 24, float %5197)  ; Sqrt(value)
  %5199 = fmul fast float %5181, %5181
  %5200 = fsub fast float %5199, %5195
  %5201 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5200)  ; FMax(a,b)
  %5202 = call float @dx.op.unary.f32(i32 24, float %5201)  ; Sqrt(value)
  %5203 = fmul fast float %5189, %5189
  %5204 = fadd fast float %5203, -1.000000e+00
  %5205 = fmul fast float %5199, %5204
  %5206 = fadd fast float %5194, %5205
  %5207 = fmul fast float %5189, %5181
  %5208 = call float @dx.op.unary.f32(i32 24, float %5206)  ; Sqrt(value)
  %5209 = fsub fast float %5208, %5207
  %5210 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5209)  ; FMax(a,b)
  %5211 = fsub fast float %5192, %5181
  %5212 = fsub fast float %5210, %5211
  %5213 = fsub fast float %5198, %5211
  %5214 = fadd fast float %5213, %5202
  %5215 = fdiv fast float %5212, %5214
  %5216 = fcmp fast ogt float %5215, 1.000000e+00
  br i1 %5216, label %5235, label %5217

; <label>:5217                                    ; preds = %5169
  %5218 = fdiv fast float %5202, %5198
  %5219 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %5220 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5219, %dx.types.Handle %4857, float %5215, float %5218, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5221 = extractvalue %dx.types.ResRet.f32 %5220, 0
  %5222 = extractvalue %dx.types.ResRet.f32 %5220, 1
  %5223 = extractvalue %dx.types.ResRet.f32 %5220, 2
  %5224 = extractvalue %dx.types.CBufRet.f32 %5190, 1
  %5225 = fmul fast float %5224, %5221
  %5226 = fmul fast float %5224, %5222
  %5227 = fmul fast float %5224, %5223
  %5228 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5229 = extractvalue %dx.types.CBufRet.f32 %5228, 0
  %5230 = extractvalue %dx.types.CBufRet.f32 %5228, 1
  %5231 = extractvalue %dx.types.CBufRet.f32 %5228, 2
  %5232 = fadd fast float %5225, %5229
  %5233 = fadd fast float %5226, %5230
  %5234 = fadd fast float %5227, %5231
  br label %5235

; <label>:5235                                    ; preds = %5217, %5169, %5136
  %5236 = phi float [ 1.000000e+00, %5136 ], [ %5232, %5217 ], [ 0.000000e+00, %5169 ]
  %5237 = phi float [ 1.000000e+00, %5136 ], [ %5233, %5217 ], [ 0.000000e+00, %5169 ]
  %5238 = phi float [ 1.000000e+00, %5136 ], [ %5234, %5217 ], [ 0.000000e+00, %5169 ]
  %5239 = fmul fast float %5163, %5236
  %5240 = fmul fast float %5164, %5237
  %5241 = fmul fast float %5165, %5238
  br label %5242

; <label>:5242                                    ; preds = %5235, %5127
  %5243 = phi float [ %5239, %5235 ], [ 0.000000e+00, %5127 ]
  %5244 = phi float [ %5240, %5235 ], [ 0.000000e+00, %5127 ]
  %5245 = phi float [ %5241, %5235 ], [ 0.000000e+00, %5127 ]
  %5246 = fadd fast float %5243, %4953
  %5247 = fadd fast float %5244, %4954
  %5248 = fadd fast float %5245, %4955
  %5249 = fsub fast float 1.000000e+00, %5128
  %5250 = fmul fast float %5249, %4920
  %5251 = fmul fast float %5250, %5246
  %5252 = fmul fast float %5250, %5247
  %5253 = fmul fast float %5250, %5248
  %5254 = fmul fast float %5128, %4920
  %5255 = fmul fast float %4871, %4869
  %5256 = fdiv fast float %4923, %5255
  %5257 = call float @dx.op.unary.f32(i32 7, float %5256)  ; Saturate(value)
  %5258 = fsub fast float %4917, %4859
  %5259 = fadd fast float %5258, %5251
  %5260 = fsub fast float %4918, %4860
  %5261 = fadd fast float %5260, %5252
  %5262 = fsub fast float %4919, %4861
  %5263 = fadd fast float %5262, %5253
  %5264 = fsub fast float %5254, %4862
  %5265 = fmul fast float %5257, %5259
  %5266 = fmul fast float %5257, %5261
  %5267 = fmul fast float %5257, %5263
  %5268 = fmul fast float %5257, %5264
  %5269 = fadd fast float %5265, %4859
  %5270 = fadd fast float %5266, %4860
  %5271 = fadd fast float %5267, %4861
  %5272 = fadd fast float %5268, %4862
  br label %5273

; <label>:5273                                    ; preds = %5242, %4867, %4792, %4706
  %5274 = phi float [ 1.000000e+00, %4706 ], [ %4862, %4792 ], [ %5272, %5242 ], [ %4920, %4867 ]
  %5275 = phi float [ 0.000000e+00, %4706 ], [ %4859, %4792 ], [ %5269, %5242 ], [ %4917, %4867 ]
  %5276 = phi float [ 0.000000e+00, %4706 ], [ %4860, %4792 ], [ %5270, %5242 ], [ %4918, %4867 ]
  %5277 = phi float [ 0.000000e+00, %4706 ], [ %4861, %4792 ], [ %5271, %5242 ], [ %4919, %4867 ]
  %5278 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %49, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5279 = extractvalue %dx.types.CBufRet.f32 %5278, 1
  %5280 = extractvalue %dx.types.CBufRet.f32 %5278, 0
  %5281 = fcmp fast ogt float %5279, 0.000000e+00
  br i1 %5281, label %5282, label %5333

; <label>:5282                                    ; preds = %5273
  %5283 = extractvalue %dx.types.CBufRet.f32 %5278, 3
  %5284 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5285 = extractvalue %dx.types.CBufRet.f32 %5284, 3
  %5286 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5287 = extractvalue %dx.types.CBufRet.f32 %5286, 3
  %5288 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5289 = extractvalue %dx.types.CBufRet.f32 %5288, 3
  %5290 = fsub fast float %484, %5285
  %5291 = fsub fast float %485, %5287
  %5292 = fsub fast float %486, %5289
  %5293 = call float @dx.op.dot3.f32(i32 55, float %5290, float %5291, float %5292, float %5290, float %5291, float %5292)  ; Dot3(ax,ay,az,bx,by,bz)
  %5294 = call float @dx.op.unary.f32(i32 25, float %5293)  ; Rsqrt(value)
  %5295 = fmul fast float %5294, %5291
  %5296 = call float @dx.op.unary.f32(i32 6, float %5295)  ; FAbs(value)
  %5297 = fcmp fast olt float %5296, 0x3F1A36E2E0000000
  %5298 = select i1 %5297, float 0x3F1A36E2E0000000, float %5295
  %5299 = fmul fast float %5294, %5293
  %5300 = extractvalue %dx.types.CBufRet.f32 %5278, 2
  %5301 = fsub fast float %5299, %5300
  %5302 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5301)  ; FMax(a,b)
  %5303 = fsub fast float %485, %5283
  %5304 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5303)  ; FMax(a,b)
  %5305 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %49, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5306 = extractvalue %dx.types.CBufRet.f32 %5305, 3
  %5307 = fmul fast float %5302, %5298
  %5308 = fmul fast float %5307, %5306
  %5309 = fsub fast float -0.000000e+00, %5308
  %5310 = call float @dx.op.unary.f32(i32 6, float %5309)  ; FAbs(value)
  %5311 = fcmp fast ogt float %5310, 0x3EE4F8B580000000
  br i1 %5311, label %5312, label %5317

; <label>:5312                                    ; preds = %5282
  %5313 = fmul fast float %5308, 0xBFF7154760000000
  %5314 = call float @dx.op.unary.f32(i32 21, float %5313)  ; Exp(value)
  %5315 = fsub fast float 1.000000e+00, %5314
  %5316 = fdiv fast float %5315, %5298
  br label %5319

; <label>:5317                                    ; preds = %5282
  %5318 = fmul fast float %5306, %5302
  br label %5319

; <label>:5319                                    ; preds = %5317, %5312
  %5320 = phi float [ %5316, %5312 ], [ %5318, %5317 ]
  %5321 = fmul fast float %5280, 0xBFF7154760000000
  %5322 = fmul fast float %5321, %5304
  %5323 = call float @dx.op.unary.f32(i32 21, float %5322)  ; Exp(value)
  %5324 = fmul fast float %5323, %5320
  %5325 = call float @dx.op.binary.f32(i32 36, float %5279, float %5324)  ; FMin(a,b)
  %5326 = extractvalue %dx.types.CBufRet.f32 %5305, 0
  %5327 = extractvalue %dx.types.CBufRet.f32 %5305, 1
  %5328 = extractvalue %dx.types.CBufRet.f32 %5305, 2
  %5329 = fmul fast float %5326, %5325
  %5330 = fmul fast float %5327, %5325
  %5331 = fmul fast float %5328, %5325
  %5332 = fsub fast float 1.000000e+00, %5325
  br label %5333

; <label>:5333                                    ; preds = %5319, %5273
  %5334 = phi float [ %5329, %5319 ], [ 0.000000e+00, %5273 ]
  %5335 = phi float [ %5330, %5319 ], [ 0.000000e+00, %5273 ]
  %5336 = phi float [ %5331, %5319 ], [ 0.000000e+00, %5273 ]
  %5337 = phi float [ %5332, %5319 ], [ 1.000000e+00, %5273 ]
  %5338 = fadd fast float %5334, %5275
  %5339 = fadd fast float %5335, %5276
  %5340 = fadd fast float %5336, %5277
  %5341 = fmul fast float %5337, %5274
  %5342 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %50, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5343 = extractvalue %dx.types.CBufRet.i32 %5342, 3
  %5344 = and i32 %5343, 2
  %5345 = icmp eq i32 %5344, 0
  br i1 %5345, label %5482, label %5346

; <label>:5346                                    ; preds = %5333
  %5347 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5348 = extractvalue %dx.types.CBufRet.f32 %5347, 3
  %5349 = fmul fast float %484, 0x3F50624DE0000000
  %5350 = fmul fast float %486, 0x3F50624DE0000000
  %5351 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5352 = extractvalue %dx.types.CBufRet.f32 %5351, 3
  %5353 = fadd fast float %5352, %485
  %5354 = fmul fast float %5353, 0x3F50624DE0000000
  %5355 = fmul fast float %5349, %5349
  %5356 = fmul fast float %5354, %5354
  %5357 = fmul fast float %5350, %5350
  %5358 = fadd fast float %5357, %5355
  %5359 = fadd fast float %5358, %5356
  %5360 = call float @dx.op.unary.f32(i32 24, float %5359)  ; Sqrt(value)
  %5361 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5362 = extractvalue %dx.types.CBufRet.f32 %5361, 3
  %5363 = fmul fast float %5362, 0x3F50624DE0000000
  %5364 = fcmp ult float %5360, %5363
  %5365 = fcmp fast une float %139, 0.000000e+00
  %5366 = and i1 %5365, %5364
  br i1 %5366, label %5367, label %5470

; <label>:5367                                    ; preds = %5346
  %5368 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5369 = extractvalue %dx.types.CBufRet.f32 %5368, 0
  %5370 = extractvalue %dx.types.CBufRet.f32 %5368, 1
  %5371 = extractvalue %dx.types.CBufRet.f32 %5368, 2
  %5372 = fsub fast float %484, %5369
  %5373 = fsub fast float %485, %5370
  %5374 = fsub fast float %486, %5371
  %5375 = fmul fast float %5372, %5372
  %5376 = fmul fast float %5373, %5373
  %5377 = fadd fast float %5375, %5376
  %5378 = fmul fast float %5374, %5374
  %5379 = fadd fast float %5377, %5378
  %5380 = call float @dx.op.unary.f32(i32 24, float %5379)  ; Sqrt(value)
  %5381 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5382 = extractvalue %dx.types.CBufRet.f32 %5381, 0
  %5383 = extractvalue %dx.types.CBufRet.f32 %5381, 1
  %5384 = extractvalue %dx.types.CBufRet.f32 %5381, 3
  %5385 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5386 = extractvalue %dx.types.CBufRet.f32 %5385, 0
  %5387 = extractvalue %dx.types.CBufRet.f32 %5385, 1
  %5388 = extractvalue %dx.types.CBufRet.f32 %5385, 3
  %5389 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5390 = extractvalue %dx.types.CBufRet.f32 %5389, 0
  %5391 = extractvalue %dx.types.CBufRet.f32 %5389, 1
  %5392 = extractvalue %dx.types.CBufRet.f32 %5389, 3
  %5393 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5394 = extractvalue %dx.types.CBufRet.f32 %5393, 0
  %5395 = extractvalue %dx.types.CBufRet.f32 %5393, 1
  %5396 = extractvalue %dx.types.CBufRet.f32 %5393, 3
  %5397 = fmul fast float %5382, %484
  %5398 = call float @dx.op.tertiary.f32(i32 46, float %485, float %5386, float %5397)  ; FMad(a,b,c)
  %5399 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5390, float %5398)  ; FMad(a,b,c)
  %5400 = fadd fast float %5399, %5394
  %5401 = fmul fast float %5383, %484
  %5402 = call float @dx.op.tertiary.f32(i32 46, float %485, float %5387, float %5401)  ; FMad(a,b,c)
  %5403 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5391, float %5402)  ; FMad(a,b,c)
  %5404 = fadd fast float %5403, %5395
  %5405 = fmul fast float %5384, %484
  %5406 = call float @dx.op.tertiary.f32(i32 46, float %485, float %5388, float %5405)  ; FMad(a,b,c)
  %5407 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5392, float %5406)  ; FMad(a,b,c)
  %5408 = fadd fast float %5407, %5396
  %5409 = fdiv fast float %5400, %5408
  %5410 = fdiv fast float %5404, %5408
  %5411 = fmul fast float %5409, 5.000000e-01
  %5412 = fmul fast float %5410, 5.000000e-01
  %5413 = fadd fast float %5411, 5.000000e-01
  %5414 = fsub fast float 5.000000e-01, %5412
  %5415 = fmul fast float %5380, 0x3F50624DE0000000
  %5416 = extractvalue %dx.types.CBufRet.f32 %5361, 0
  %5417 = fsub fast float %5415, %5416
  %5418 = fcmp fast ugt float %5417, 0.000000e+00
  br i1 %5418, label %5419, label %5470

; <label>:5419                                    ; preds = %5367
  %5420 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5421 = extractvalue %dx.types.CBufRet.f32 %5420, 3
  %5422 = fmul fast float %5421, %5417
  %5423 = call float @dx.op.unary.f32(i32 7, float %5422)  ; Saturate(value)
  %5424 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5425 = extractvalue %dx.types.CBufRet.f32 %5424, 3
  %5426 = fcmp fast olt float %5380, %5425
  br i1 %5426, label %5427, label %5430

; <label>:5427                                    ; preds = %5419
  %5428 = fdiv fast float %5380, %5425
  %5429 = fmul fast float %5428, 2.400000e+01
  br label %5437

; <label>:5430                                    ; preds = %5419
  %5431 = fsub fast float %5380, %5425
  %5432 = fsub fast float %5362, %5352
  %5433 = fsub fast float %5432, %5425
  %5434 = fdiv fast float %5431, %5433
  %5435 = fmul fast float %5434, 8.000000e+00
  %5436 = fadd fast float %5435, 2.400000e+01
  br label %5437

; <label>:5437                                    ; preds = %5430, %5427
  %5438 = phi float [ %5429, %5427 ], [ %5436, %5430 ]
  %5439 = fcmp fast olt float %5438, 5.000000e-01
  br i1 %5439, label %5440, label %5443

; <label>:5440                                    ; preds = %5437
  %5441 = fmul fast float %5438, 2.000000e+00
  %5442 = call float @dx.op.unary.f32(i32 7, float %5441)  ; Saturate(value)
  br label %5443

; <label>:5443                                    ; preds = %5440, %5437
  %5444 = phi float [ 5.000000e-01, %5440 ], [ %5438, %5437 ]
  %5445 = phi float [ %5442, %5440 ], [ 1.000000e+00, %5437 ]
  %5446 = fmul fast float %5444, 3.125000e-02
  %5447 = call float @dx.op.unary.f32(i32 24, float %5446)  ; Sqrt(value)
  %5448 = fmul fast float %5445, %5423
  %5449 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5450 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5451 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5449, %dx.types.Handle %5450, float %5413, float %5414, float %5447, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5452 = extractvalue %dx.types.ResRet.f32 %5451, 0
  %5453 = extractvalue %dx.types.ResRet.f32 %5451, 1
  %5454 = extractvalue %dx.types.ResRet.f32 %5451, 2
  %5455 = extractvalue %dx.types.ResRet.f32 %5451, 3
  %5456 = fmul fast float %5455, %5448
  %5457 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5458 = extractvalue %dx.types.CBufRet.f32 %5457, 0
  %5459 = extractvalue %dx.types.CBufRet.f32 %5457, 1
  %5460 = extractvalue %dx.types.CBufRet.f32 %5457, 2
  %5461 = fmul fast float %5448, %5348
  %5462 = fmul fast float %5461, %5452
  %5463 = fmul fast float %5462, %5458
  %5464 = fmul fast float %5461, %5453
  %5465 = fmul fast float %5464, %5459
  %5466 = fmul fast float %5461, %5454
  %5467 = fmul fast float %5466, %5460
  %5468 = fsub fast float 1.000000e+00, %5456
  %5469 = call float @dx.op.unary.f32(i32 7, float %5468)  ; Saturate(value)
  br label %5470

; <label>:5470                                    ; preds = %5443, %5367, %5346
  %5471 = phi float [ 0.000000e+00, %5346 ], [ %5463, %5443 ], [ 0.000000e+00, %5367 ]
  %5472 = phi float [ 0.000000e+00, %5346 ], [ %5465, %5443 ], [ 0.000000e+00, %5367 ]
  %5473 = phi float [ 0.000000e+00, %5346 ], [ %5467, %5443 ], [ 0.000000e+00, %5367 ]
  %5474 = phi float [ 1.000000e+00, %5346 ], [ %5469, %5443 ], [ 1.000000e+00, %5367 ]
  %5475 = fmul fast float %5471, %5341
  %5476 = fmul fast float %5472, %5341
  %5477 = fmul fast float %5473, %5341
  %5478 = fadd fast float %5475, %5338
  %5479 = fadd fast float %5476, %5339
  %5480 = fadd fast float %5477, %5340
  %5481 = fmul fast float %5474, %5341
  br label %5482

; <label>:5482                                    ; preds = %5470, %5333
  %5483 = phi float [ %5481, %5470 ], [ %5341, %5333 ]
  %5484 = phi float [ %5478, %5470 ], [ %5338, %5333 ]
  %5485 = phi float [ %5479, %5470 ], [ %5339, %5333 ]
  %5486 = phi float [ %5480, %5470 ], [ %5340, %5333 ]
  %5487 = fcmp fast ogt float %5483, 0x3EE4F8B580000000
  %5488 = fsub fast float %4785, %5484
  %5489 = fdiv fast float %5488, %5483
  %5490 = select i1 %5487, float %5489, float %5484
  %5491 = fcmp fast ogt float %5483, 0x3EE4F8B580000000
  %5492 = fsub fast float %4786, %5485
  %5493 = fdiv fast float %5492, %5483
  %5494 = select i1 %5491, float %5493, float %5485
  %5495 = fcmp fast ogt float %5483, 0x3EE4F8B580000000
  %5496 = fsub fast float %4787, %5486
  %5497 = fdiv fast float %5496, %5483
  %5498 = select i1 %5495, float %5497, float %5486
  %5499 = fmul fast float %5483, %4572
  %5500 = fmul fast float %5499, %5490
  %5501 = fmul fast float %5483, %4573
  %5502 = fmul fast float %5501, %5494
  %5503 = fmul fast float %5483, %4574
  %5504 = fmul fast float %5503, %5498
  %5505 = fadd fast float %5500, %5484
  %5506 = fadd fast float %5502, %5485
  %5507 = fadd fast float %5504, %5486
  br label %5508

; <label>:5508                                    ; preds = %5482, %4696
  %5509 = phi float [ %4703, %4696 ], [ %5505, %5482 ]
  %5510 = phi float [ %4704, %4696 ], [ %5506, %5482 ]
  %5511 = phi float [ %4705, %4696 ], [ %5507, %5482 ]
  %5512 = call float @dx.op.binary.f32(i32 35, float %4106, float %4576)  ; FMax(a,b)
  %5513 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5514 = extractvalue %dx.types.CBufRet.f32 %5513, 3
  %5515 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5516 = extractvalue %dx.types.CBufRet.f32 %5515, 3
  %5517 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5518 = extractvalue %dx.types.CBufRet.f32 %5517, 3
  %5519 = call float @dx.op.unary.f32(i32 7, float %4420)  ; Saturate(value)
  %5520 = fsub fast float %484, %5514
  %5521 = fsub fast float %485, %5516
  %5522 = fsub fast float %486, %5518
  %5523 = fmul fast float %5520, %5520
  %5524 = fmul fast float %5521, %5521
  %5525 = fadd fast float %5524, %5523
  %5526 = fmul fast float %5522, %5522
  %5527 = fadd fast float %5525, %5526
  %5528 = call float @dx.op.unary.f32(i32 24, float %5527)  ; Sqrt(value)
  %5529 = fadd fast float %5528, -1.000000e+01
  %5530 = fmul fast float %5529, 0x3FA99999A0000000
  %5531 = call float @dx.op.unary.f32(i32 7, float %5530)  ; Saturate(value)
  %5532 = fmul fast float %5531, 2.000000e+00
  %5533 = fsub fast float 3.000000e+00, %5532
  %5534 = fsub fast float %4421, %1194
  %5535 = fmul fast float %5531, %5531
  %5536 = fmul fast float %5535, %5534
  %5537 = fmul fast float %5536, %5533
  %5538 = fsub fast float 1.000000e+00, %4421
  %5539 = call float @dx.op.binary.f32(i32 35, float %5519, float %5538)  ; FMax(a,b)
  %5540 = fmul fast float %4422, %4422
  %5541 = fmul fast float %4423, %4423
  %5542 = fmul fast float %4424, %4424
  %5543 = fsub fast float %4422, %5540
  %5544 = fsub fast float %4423, %5541
  %5545 = fsub fast float %4424, %5542
  %5546 = fmul fast float %5539, %5543
  %5547 = fmul fast float %5539, %5544
  %5548 = fmul fast float %5539, %5545
  %5549 = fsub fast float 1.000000e+00, %1195
  %5550 = fmul fast float %5512, %5549
  %5551 = fsub fast float %5540, %4422
  %5552 = fadd fast float %5551, %5546
  %5553 = fsub fast float %5541, %4423
  %5554 = fadd fast float %5553, %5547
  %5555 = fsub fast float %5542, %4424
  %5556 = fadd fast float %5555, %5548
  %5557 = fmul fast float %5552, %5550
  %5558 = fmul fast float %5554, %5550
  %5559 = fmul fast float %5556, %5550
  %5560 = fadd fast float %5557, %4422
  %5561 = fadd fast float %5558, %4423
  %5562 = fadd fast float %5559, %4424
  %5563 = fsub fast float %1194, %4421
  %5564 = fadd fast float %5563, %5537
  %5565 = fmul fast float %5564, %5512
  %5566 = fadd fast float %5565, %4421
  %5567 = fmul fast float %5565, %5519
  %5568 = fsub fast float %5566, %5567
  %5569 = fmul fast float %4606, %1222
  %5570 = fmul fast float %4607, %1222
  %5571 = fmul fast float %4608, %1222
  %5572 = fadd fast float %5569, %761
  %5573 = fadd fast float %5570, %762
  %5574 = fadd fast float %5571, %763
  %5575 = call float @dx.op.dot3.f32(i32 55, float %5572, float %5573, float %5574, float %5572, float %5573, float %5574)  ; Dot3(ax,ay,az,bx,by,bz)
  %5576 = call float @dx.op.unary.f32(i32 25, float %5575)  ; Rsqrt(value)
  %5577 = fmul fast float %5576, %5572
  %5578 = fmul fast float %5576, %5573
  %5579 = fmul fast float %5576, %5574
  %5580 = call float @dx.op.dot3.f32(i32 55, float %5577, float %5578, float %5579, float %200, float %201, float %202)  ; Dot3(ax,ay,az,bx,by,bz)
  %5581 = call float @dx.op.unary.f32(i32 6, float %5580)  ; FAbs(value)
  %5582 = fsub fast float 1.000000e+00, %5581
  %5583 = call float @dx.op.unary.f32(i32 23, float %5582)  ; Log(value)
  %5584 = fmul fast float %5583, %1221
  %5585 = call float @dx.op.unary.f32(i32 21, float %5584)  ; Exp(value)
  %5586 = fmul fast float %5585, %1219
  %5587 = fsub fast float %5586, %1219
  %5588 = fmul fast float %5587, %1220
  %5589 = fadd fast float %5588, %1219
  %5590 = fcmp fast ogt float %1238, 0.000000e+00
  br i1 %5590, label %5591, label %5599

; <label>:5591                                    ; preds = %5508
  %5592 = fmul fast float %1238, 1.250000e-01
  %5593 = fdiv fast float %2128, %5592
  %5594 = call float @dx.op.unary.f32(i32 7, float %5593)  ; Saturate(value)
  %5595 = fmul fast float %5594, 2.000000e+00
  %5596 = fsub fast float 3.000000e+00, %5595
  %5597 = fmul fast float %5594, %5594
  %5598 = fmul fast float %5597, %5596
  br label %5599

; <label>:5599                                    ; preds = %5591, %5508
  %5600 = phi float [ %5598, %5591 ], [ 1.000000e+00, %5508 ]
  %5601 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5602 = extractvalue %dx.types.CBufRet.i32 %5601, 1
  %5603 = add i32 %5602, 6
  %5604 = and i32 %5603, 31
  %5605 = uitofp i32 %5604 to float
  %5606 = fadd fast float %5605, %58
  %5607 = fadd fast float %5605, %59
  %5608 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5609 = extractvalue %dx.types.CBufRet.f32 %5608, 0
  %5610 = udiv i32 %5602, 5
  %5611 = uitofp i32 %5610 to float
  %5612 = call float @dx.op.unary.f32(i32 27, float %5611)  ; Round_ni(value)
  %5613 = fadd fast float %5612, %58
  %5614 = udiv i32 %5602, 25
  %5615 = uitofp i32 %5614 to float
  %5616 = call float @dx.op.unary.f32(i32 27, float %5615)  ; Round_ni(value)
  %5617 = fadd fast float %5616, %59
  %5618 = fmul fast float %5607, 2.000000e+00
  %5619 = fmul fast float %5613, 3.125000e-02
  %5620 = fmul fast float %5617, 3.125000e-02
  %5621 = fadd fast float %1236, 4.000000e+00
  %5622 = fadd fast float %5606, %5618
  %5623 = call float @dx.op.unary.f32(i32 84, float %5619)  ; DerivCoarseY(value)
  %5624 = call float @dx.op.unary.f32(i32 84, float %5620)  ; DerivCoarseY(value)
  %5625 = call float @dx.op.unary.f32(i32 83, float %5619)  ; DerivCoarseX(value)
  %5626 = call float @dx.op.unary.f32(i32 83, float %5620)  ; DerivCoarseX(value)
  %5627 = fmul fast float %1614, %5625
  %5628 = fmul fast float %1614, %5626
  %5629 = fmul fast float %1617, %5623
  %5630 = fmul fast float %1617, %5624
  %5631 = icmp ne i32 %1350, -1
  %5632 = and i32 %4419, 65535
  %5633 = icmp eq i32 %1350, %5632
  %5634 = and i1 %5631, %5633
  br i1 %5634, label %5635, label %5653

; <label>:5635                                    ; preds = %5599
  %5636 = call float @dx.op.dot2.f32(i32 54, float %5627, float %5628, float %5627, float %5628)  ; Dot2(ax,ay,bx,by)
  %5637 = call float @dx.op.dot2.f32(i32 54, float %5629, float %5630, float %5629, float %5630)  ; Dot2(ax,ay,bx,by)
  %5638 = call float @dx.op.unary.f32(i32 24, float %5636)  ; Sqrt(value)
  %5639 = call float @dx.op.unary.f32(i32 24, float %5637)  ; Sqrt(value)
  %5640 = call float @dx.op.binary.f32(i32 35, float %5638, float %5639)  ; FMax(a,b)
  %5641 = call float @dx.op.binary.f32(i32 36, float %5638, float %5639)  ; FMin(a,b)
  %5642 = fdiv fast float %5640, %5641
  %5643 = call float @dx.op.unary.f32(i32 28, float %5642)  ; Round_pi(value)
  %5644 = call float @dx.op.binary.f32(i32 36, float %5643, float 4.000000e+00)  ; FMin(a,b)
  %5645 = fmul fast float %5640, 8.192000e+03
  %5646 = fdiv fast float %5645, %5644
  %5647 = call float @dx.op.unary.f32(i32 23, float %5646)  ; Log(value)
  %5648 = fptoui float %5647 to i32
  %5649 = shl i32 %5648, 20
  %5650 = and i32 %5649, 15728640
  %5651 = and i32 %4419, -15728641
  %5652 = or i32 %5650, %5651
  br label %5653

; <label>:5653                                    ; preds = %5635, %5599
  %5654 = phi i32 [ %5652, %5635 ], [ %4419, %5599 ]
  %5655 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5656 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1463, %dx.types.Handle %5655, float %5619, float %5620, float undef, float undef, i32 0, i32 0, i32 undef, float %5627, float %5628, float undef, float %5629, float %5630, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5657 = extractvalue %dx.types.ResRet.f32 %5656, 0
  %5658 = fadd fast float %5621, %5609
  %5659 = fdiv fast float %5622, %5658
  %5660 = fsub fast float -0.000000e+00, %5659
  %5661 = fcmp fast oge float %5659, %5660
  %5662 = call float @dx.op.unary.f32(i32 6, float %5659)  ; FAbs(value)
  %5663 = call float @dx.op.unary.f32(i32 22, float %5662)  ; Frc(value)
  %5664 = fsub fast float -0.000000e+00, %5663
  %5665 = select i1 %5661, float %5663, float %5664
  %5666 = fmul fast float %5665, %5658
  %5667 = fadd fast float %5666, %5657
  %5668 = fadd fast float %5658, 1.000000e+00
  %5669 = fdiv fast float %5667, %5668
  %5670 = fcmp fast oeq float %4107, 1.000000e+00
  br i1 %5670, label %5671, label %5695

; <label>:5671                                    ; preds = %5653
  %5672 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5673 = extractvalue %dx.types.CBufRet.f32 %5672, 0
  %5674 = extractvalue %dx.types.CBufRet.f32 %5672, 1
  %5675 = extractvalue %dx.types.CBufRet.f32 %5672, 2
  %5676 = extractvalue %dx.types.CBufRet.f32 %5672, 3
  %5677 = extractvalue %dx.types.CBufRet.f32 %2662, 0
  %5678 = fmul fast float %4667, %58
  %5679 = fadd fast float %5678, -5.000000e-01
  %5680 = fmul fast float %5679, %5679
  %5681 = fmul fast float %5680, %5677
  %5682 = fsub fast float %5673, %5681
  %5683 = fsub fast float %5674, %5681
  %5684 = fcmp fast ugt float %775, %5682
  br i1 %5684, label %5685, label %5695

; <label>:5685                                    ; preds = %5671
  %5686 = fcmp fast olt float %775, %5683
  br i1 %5686, label %5687, label %5695

; <label>:5687                                    ; preds = %5685
  %5688 = fsub fast float %775, %5683
  %5689 = fsub fast float %5673, %5674
  %5690 = fdiv fast float %5688, %5689
  %5691 = fsub fast float %5675, %5676
  %5692 = fmul fast float %5690, %5691
  %5693 = fadd fast float %5692, %5676
  %5694 = fmul fast float %5693, %4108
  br label %5695

; <label>:5695                                    ; preds = %5687, %5685, %5671, %5653
  %5696 = phi float [ %4108, %5653 ], [ %5694, %5687 ], [ %4108, %5685 ], [ 0.000000e+00, %5671 ]
  %5697 = fmul fast float %5589, 2.000000e+00
  %5698 = fmul fast float %5697, %5669
  %5699 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5700 = extractvalue %dx.types.CBufRet.f32 %5699, 0
  %5701 = extractvalue %dx.types.CBufRet.f32 %5699, 1
  %5702 = extractvalue %dx.types.CBufRet.f32 %5699, 2
  %5703 = extractvalue %dx.types.CBufRet.f32 %5699, 3
  %5704 = fmul fast float %4690, %5696
  %5705 = fcmp oeq float %5700, 0.000000e+00
  br i1 %5705, label %5716, label %5706

; <label>:5706                                    ; preds = %5695
  %5707 = fsub fast float 0x3FCBE76C80000000, %5560
  %5708 = fsub fast float 0x3FCBE76C80000000, %5561
  %5709 = fsub fast float 0x3FCBE76C80000000, %5562
  %5710 = fmul fast float %5700, %5707
  %5711 = fmul fast float %5700, %5708
  %5712 = fmul fast float %5700, %5709
  %5713 = fadd fast float %5710, %5560
  %5714 = fadd fast float %5711, %5561
  %5715 = fadd fast float %5712, %5562
  br label %5716

; <label>:5716                                    ; preds = %5706, %5695
  %5717 = phi float [ %5713, %5706 ], [ %5560, %5695 ]
  %5718 = phi float [ %5714, %5706 ], [ %5561, %5695 ]
  %5719 = phi float [ %5715, %5706 ], [ %5562, %5695 ]
  %5720 = fcmp oeq float %5701, 0.000000e+00
  br i1 %5720, label %5726, label %5721

; <label>:5721                                    ; preds = %5716
  %5722 = fadd fast float %5701, 1.000000e+00
  %5723 = fmul fast float %5717, %5722
  %5724 = fmul fast float %5718, %5722
  %5725 = fmul fast float %5719, %5722
  br label %5726

; <label>:5726                                    ; preds = %5721, %5716
  %5727 = phi float [ %5723, %5721 ], [ %5717, %5716 ]
  %5728 = phi float [ %5724, %5721 ], [ %5718, %5716 ]
  %5729 = phi float [ %5725, %5721 ], [ %5719, %5716 ]
  %5730 = fcmp oeq float %5702, 0.000000e+00
  br i1 %5730, label %5742, label %5731

; <label>:5731                                    ; preds = %5726
  %5732 = fadd fast float %5702, 1.000000e+00
  %5733 = call float @dx.op.unary.f32(i32 23, float %5727)  ; Log(value)
  %5734 = call float @dx.op.unary.f32(i32 23, float %5728)  ; Log(value)
  %5735 = call float @dx.op.unary.f32(i32 23, float %5729)  ; Log(value)
  %5736 = fmul fast float %5733, %5732
  %5737 = fmul fast float %5734, %5732
  %5738 = fmul fast float %5735, %5732
  %5739 = call float @dx.op.unary.f32(i32 21, float %5736)  ; Exp(value)
  %5740 = call float @dx.op.unary.f32(i32 21, float %5737)  ; Exp(value)
  %5741 = call float @dx.op.unary.f32(i32 21, float %5738)  ; Exp(value)
  br label %5742

; <label>:5742                                    ; preds = %5731, %5726
  %5743 = phi float [ %5739, %5731 ], [ %5727, %5726 ]
  %5744 = phi float [ %5740, %5731 ], [ %5728, %5726 ]
  %5745 = phi float [ %5741, %5731 ], [ %5729, %5726 ]
  %5746 = fcmp oeq float %5703, 0.000000e+00
  br i1 %5746, label %5812, label %5747

; <label>:5747                                    ; preds = %5742
  %5748 = call float @dx.op.binary.f32(i32 35, float %5744, float %5745)  ; FMax(a,b)
  %5749 = call float @dx.op.binary.f32(i32 35, float %5743, float %5748)  ; FMax(a,b)
  %5750 = call float @dx.op.binary.f32(i32 36, float %5744, float %5745)  ; FMin(a,b)
  %5751 = call float @dx.op.binary.f32(i32 36, float %5743, float %5750)  ; FMin(a,b)
  %5752 = fsub fast float %5749, %5751
  %5753 = fadd fast float %5752, 0x3EB0C6F7A0000000
  %5754 = fcmp fast une float %5749, 0.000000e+00
  %5755 = fdiv fast float %5753, %5749
  %5756 = select i1 %5754, float %5755, float 0.000000e+00
  %5757 = fcmp fast oeq float %5743, %5749
  br i1 %5757, label %5758, label %5761

; <label>:5758                                    ; preds = %5747
  %5759 = fsub fast float %5744, %5745
  %5760 = fdiv fast float %5759, %5753
  br label %5771

; <label>:5761                                    ; preds = %5747
  %5762 = fcmp fast oeq float %5744, %5749
  br i1 %5762, label %5763, label %5767

; <label>:5763                                    ; preds = %5761
  %5764 = fsub fast float %5745, %5743
  %5765 = fdiv fast float %5764, %5753
  %5766 = fadd fast float %5765, 2.000000e+00
  br label %5771

; <label>:5767                                    ; preds = %5761
  %5768 = fsub fast float %5743, %5744
  %5769 = fdiv fast float %5768, %5753
  %5770 = fadd fast float %5769, 4.000000e+00
  br label %5771

; <label>:5771                                    ; preds = %5767, %5763, %5758
  %5772 = phi float [ %5760, %5758 ], [ %5766, %5763 ], [ %5770, %5767 ]
  %5773 = fmul fast float %5772, 0x3FC5555560000000
  %5774 = call float @dx.op.unary.f32(i32 22, float %5773)  ; Frc(value)
  %5775 = fadd fast float %5703, 1.000000e+00
  %5776 = fmul fast float %5756, %5775
  %5777 = fadd fast float %5774, 0x3FE5555560000000
  %5778 = fadd fast float %5774, 0x3FD5555560000000
  %5779 = call float @dx.op.unary.f32(i32 22, float %5774)  ; Frc(value)
  %5780 = call float @dx.op.unary.f32(i32 22, float %5777)  ; Frc(value)
  %5781 = call float @dx.op.unary.f32(i32 22, float %5778)  ; Frc(value)
  %5782 = fmul fast float %5779, 2.000000e+00
  %5783 = fmul fast float %5780, 2.000000e+00
  %5784 = fmul fast float %5781, 2.000000e+00
  %5785 = fadd fast float %5782, -1.000000e+00
  %5786 = fadd fast float %5783, -1.000000e+00
  %5787 = fadd fast float %5784, -1.000000e+00
  %5788 = call float @dx.op.unary.f32(i32 6, float %5785)  ; FAbs(value)
  %5789 = call float @dx.op.unary.f32(i32 6, float %5786)  ; FAbs(value)
  %5790 = call float @dx.op.unary.f32(i32 6, float %5787)  ; FAbs(value)
  %5791 = fmul fast float %5788, 3.000000e+00
  %5792 = fmul fast float %5789, 3.000000e+00
  %5793 = fmul fast float %5790, 3.000000e+00
  %5794 = fadd fast float %5791, -1.000000e+00
  %5795 = fadd fast float %5792, -1.000000e+00
  %5796 = fadd fast float %5793, -1.000000e+00
  %5797 = call float @dx.op.unary.f32(i32 7, float %5794)  ; Saturate(value)
  %5798 = call float @dx.op.unary.f32(i32 7, float %5795)  ; Saturate(value)
  %5799 = call float @dx.op.unary.f32(i32 7, float %5796)  ; Saturate(value)
  %5800 = fadd fast float %5797, -1.000000e+00
  %5801 = fadd fast float %5798, -1.000000e+00
  %5802 = fadd fast float %5799, -1.000000e+00
  %5803 = fmul fast float %5800, %5776
  %5804 = fmul fast float %5801, %5776
  %5805 = fmul fast float %5802, %5776
  %5806 = fadd fast float %5803, 1.000000e+00
  %5807 = fadd fast float %5804, 1.000000e+00
  %5808 = fadd fast float %5805, 1.000000e+00
  %5809 = fmul fast float %5806, %5749
  %5810 = fmul fast float %5807, %5749
  %5811 = fmul fast float %5808, %5749
  br label %5812

; <label>:5812                                    ; preds = %5771, %5742
  %5813 = phi float [ %5809, %5771 ], [ %5743, %5742 ]
  %5814 = phi float [ %5810, %5771 ], [ %5744, %5742 ]
  %5815 = phi float [ %5811, %5771 ], [ %5745, %5742 ]
  %5816 = fmul fast float %2971, %1202
  %5817 = fcmp fast une float %1242, 0.000000e+00
  br i1 %5817, label %5818, label %5833

; <label>:5818                                    ; preds = %5812
  %5819 = fmul fast float %5568, 0x3FCD70A380000000
  %5820 = fsub fast float 0x3FE8F5C280000000, %5819
  %5821 = fdiv fast float %5813, %5820
  %5822 = fdiv fast float %5814, %5820
  %5823 = fdiv fast float %5815, %5820
  %5824 = fsub fast float %5821, %5813
  %5825 = fsub fast float %5822, %5814
  %5826 = fsub fast float %5823, %5815
  %5827 = fmul fast float %5824, %5698
  %5828 = fmul fast float %5825, %5698
  %5829 = fmul fast float %5826, %5698
  %5830 = fadd fast float %5827, %5813
  %5831 = fadd fast float %5828, %5814
  %5832 = fadd fast float %5829, %5815
  br label %5833

; <label>:5833                                    ; preds = %5818, %5812
  %5834 = phi float [ %5830, %5818 ], [ %5813, %5812 ]
  %5835 = phi float [ %5831, %5818 ], [ %5814, %5812 ]
  %5836 = phi float [ %5832, %5818 ], [ %5815, %5812 ]
  %5837 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %24, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %5838 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %5837, i32 0, i32 %4587, i32 %4588, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5839 = extractvalue %dx.types.ResRet.f32 %5838, 0
  %5840 = extractvalue %dx.types.ResRet.f32 %5838, 1
  %5841 = fmul fast float %5839, 2.000000e+00
  %5842 = fmul fast float %5840, 2.000000e+00
  %5843 = fadd fast float %5841, -1.000000e+00
  %5844 = fadd fast float %5842, -1.000000e+00
  %5845 = call float @dx.op.unary.f32(i32 6, float %5843)  ; FAbs(value)
  %5846 = fsub fast float 1.000000e+00, %5845
  %5847 = call float @dx.op.unary.f32(i32 6, float %5844)  ; FAbs(value)
  %5848 = fsub fast float %5846, %5847
  %5849 = fcmp fast olt float %5848, 0.000000e+00
  br i1 %5849, label %5850, label %5858

; <label>:5850                                    ; preds = %5833
  %5851 = fsub fast float 1.000000e+00, %5847
  %5852 = fcmp fast oge float %5843, 0.000000e+00
  %5853 = fsub fast float -0.000000e+00, %5851
  %5854 = select i1 %5852, float %5851, float %5853
  %5855 = fcmp fast oge float %5844, 0.000000e+00
  %5856 = fsub fast float -0.000000e+00, %5846
  %5857 = select i1 %5855, float %5846, float %5856
  br label %5858

; <label>:5858                                    ; preds = %5850, %5833
  %5859 = phi float [ %5854, %5850 ], [ %5843, %5833 ]
  %5860 = phi float [ %5857, %5850 ], [ %5844, %5833 ]
  %5861 = call float @dx.op.dot3.f32(i32 55, float %5859, float %5860, float %5848, float %5859, float %5860, float %5848)  ; Dot3(ax,ay,az,bx,by,bz)
  %5862 = call float @dx.op.unary.f32(i32 25, float %5861)  ; Rsqrt(value)
  %5863 = fmul fast float %5862, %5859
  %5864 = fmul fast float %5862, %5860
  %5865 = fmul fast float %5862, %5848
  %5866 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5867 = extractvalue %dx.types.CBufRet.f32 %5866, 0
  %5868 = extractvalue %dx.types.CBufRet.f32 %5866, 1
  %5869 = extractvalue %dx.types.CBufRet.f32 %5866, 2
  %5870 = fmul fast float %4640, %5863
  %5871 = call float @dx.op.tertiary.f32(i32 46, float %5864, float %4642, float %5870)  ; FMad(a,b,c)
  %5872 = call float @dx.op.tertiary.f32(i32 46, float %5865, float %5867, float %5871)  ; FMad(a,b,c)
  %5873 = fmul fast float %4643, %5863
  %5874 = call float @dx.op.tertiary.f32(i32 46, float %5864, float %4644, float %5873)  ; FMad(a,b,c)
  %5875 = call float @dx.op.tertiary.f32(i32 46, float %5865, float %5868, float %5874)  ; FMad(a,b,c)
  %5876 = fmul fast float %4645, %5863
  %5877 = call float @dx.op.tertiary.f32(i32 46, float %5864, float %4646, float %5876)  ; FMad(a,b,c)
  %5878 = call float @dx.op.tertiary.f32(i32 46, float %5865, float %5869, float %5877)  ; FMad(a,b,c)
  %5879 = fadd fast float %1225, -1.000000e+00
  %5880 = call float @dx.op.unary.f32(i32 7, float %1225)  ; Saturate(value)
  %5881 = fmul fast float %5879, 0x3FC24924A0000000
  %5882 = fadd fast float %5881, -1.000000e+00
  %5883 = fmul fast float %5880, %5882
  %5884 = fadd fast float %5883, 1.000000e+00
  %5885 = fmul fast float %4689, %4689
  %5886 = fmul fast float %5885, 0x3FA47AE140000000
  %5887 = call float @dx.op.dot3.f32(i32 55, float %200, float %201, float %202, float %5872, float %5875, float %5878)  ; Dot3(ax,ay,az,bx,by,bz)
  %5888 = fmul fast float %5887, 2.000000e+00
  %5889 = fmul fast float %5888, %5872
  %5890 = fmul fast float %5888, %5875
  %5891 = fmul fast float %5888, %5878
  %5892 = fsub fast float %200, %5889
  %5893 = fsub fast float %201, %5890
  %5894 = fsub fast float %202, %5891
  %5895 = call float @dx.op.dot3.f32(i32 55, float %5892, float %5893, float %5894, float %761, float %762, float %763)  ; Dot3(ax,ay,az,bx,by,bz)
  %5896 = fmul fast float %5895, %1240
  %5897 = fadd fast float %5896, 1.000000e+00
  %5898 = call float @dx.op.unary.f32(i32 7, float %5897)  ; Saturate(value)
  %5899 = fmul fast float %5898, %5898
  %5900 = fmul fast float %5899, %5600
  %5901 = call float @dx.op.unary.f32(i32 7, float %5834)  ; Saturate(value)
  %5902 = call float @dx.op.unary.f32(i32 7, float %5835)  ; Saturate(value)
  %5903 = call float @dx.op.unary.f32(i32 7, float %5836)  ; Saturate(value)
  %5904 = call float @dx.op.binary.f32(i32 35, float 0x3F847AE140000000, float %5568)  ; FMax(a,b)
  %5905 = call float @dx.op.unary.f32(i32 7, float %5904)  ; Saturate(value)
  %5906 = call float @dx.op.binary.f32(i32 35, float %5886, float %4420)  ; FMax(a,b)
  %5907 = call float @dx.op.unary.f32(i32 7, float %5906)  ; Saturate(value)
  %5908 = call float @dx.op.unary.f32(i32 7, float %3704)  ; Saturate(value)
  %5909 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5907)  ; FMin(a,b)
  %5910 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5509)  ; FMax(a,b)
  %5911 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5510)  ; FMax(a,b)
  %5912 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5511)  ; FMax(a,b)
  %5913 = call float @dx.op.unary.f32(i32 7, float %5698)  ; Saturate(value)
  %5914 = and i32 %5654, 15728640
  %5915 = icmp eq i32 %5914, 15728640
  br i1 %5915, label %5933, label %5916

; <label>:5916                                    ; preds = %5858
  %5917 = call float @dx.op.unary.f32(i32 6, float %775)  ; FAbs(value)
  %5918 = fmul fast float %5917, 0x3F7B4E81C0000000
  %5919 = fadd fast float %5918, 1.000000e+00
  %5920 = call float @dx.op.unary.f32(i32 23, float %5919)  ; Log(value)
  %5921 = call float @dx.op.unary.f32(i32 7, float %5920)  ; Saturate(value)
  %5922 = fmul fast float %5921, 1.500000e+01
  %5923 = fptoui float %5922 to i32
  %5924 = shl i32 %5923, 16
  %5925 = and i32 %5924, 983040
  %5926 = or i32 %5925, %5914
  %5927 = lshr exact i32 %5926, 16
  %5928 = and i32 %5927, 255
  %5929 = shl i32 %5654, 2
  %5930 = and i32 %5929, 262140
  %5931 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1, %dx.types.ResourceProperties { i32 4107, i32 0 })  ; AnnotateHandle(res,props)  resource: RWByteAddressBuffer
  %5932 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %5931, i32 6, i32 %5930, i32 undef, i32 undef, i32 %5928)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %5933

; <label>:5933                                    ; preds = %5916, %5858
  %5934 = fcmp fast ogt float %5908, 0.000000e+00
  %5935 = fcmp fast ogt float %5704, 0.000000e+00
  %5936 = and i1 %5935, %5934
  br i1 %5936, label %5937, label %6192

; <label>:5937                                    ; preds = %5933
  %5938 = fmul fast float %5909, 1.250000e+02
  %5939 = fadd fast float %5938, -2.500000e-01
  %5940 = call float @dx.op.unary.f32(i32 7, float %5939)  ; Saturate(value)
  %5941 = fsub fast float 1.000000e+00, %5907
  %5942 = fptrunc float %5907 to half
  %5943 = fptrunc float %5909 to half
  %5944 = fptrunc float %5901 to half
  %5945 = fptrunc float %5902 to half
  %5946 = fptrunc float %5903 to half
  %5947 = fsub fast half %5944, %5943
  %5948 = fsub fast half %5945, %5943
  %5949 = fsub fast half %5946, %5943
  %5950 = fmul fast half %5947, %5942
  %5951 = fmul fast half %5948, %5942
  %5952 = fmul fast half %5949, %5942
  %5953 = fadd fast half %5950, %5943
  %5954 = fadd fast half %5951, %5943
  %5955 = fadd fast half %5952, %5943
  %5956 = fpext half %5953 to float
  %5957 = fpext half %5954 to float
  %5958 = fpext half %5955 to float
  %5959 = fcmp fast oeq float %5816, 0.000000e+00
  br i1 %5959, label %6086, label %5960

; <label>:5960                                    ; preds = %5937
  %5961 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5962 = extractvalue %dx.types.CBufRet.f32 %5961, 3
  %5963 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5964 = extractvalue %dx.types.CBufRet.f32 %5963, 3
  %5965 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5966 = extractvalue %dx.types.CBufRet.f32 %5965, 3
  %5967 = fsub fast float %5962, %484
  %5968 = fsub fast float %5964, %485
  %5969 = fsub fast float %5966, %486
  %5970 = call float @dx.op.dot3.f32(i32 55, float %5967, float %5968, float %5969, float %5967, float %5968, float %5969)  ; Dot3(ax,ay,az,bx,by,bz)
  %5971 = call float @dx.op.unary.f32(i32 25, float %5970)  ; Rsqrt(value)
  %5972 = fmul fast float %5971, %5967
  %5973 = fmul fast float %5971, %5968
  %5974 = fmul fast float %5969, %5971
  %5975 = call float @dx.op.dot3.f32(i32 55, float %5972, float %5973, float %5974, float %5872, float %5875, float %5878)  ; Dot3(ax,ay,az,bx,by,bz)
  %5976 = call float @dx.op.binary.f32(i32 35, float %5975, float 0.000000e+00)  ; FMax(a,b)
  %5977 = call float @dx.op.binary.f32(i32 36, float %5976, float 1.000000e+00)  ; FMin(a,b)
  %5978 = call float @dx.op.binary.f32(i32 35, float %5907, float %5909)  ; FMax(a,b)
  %5979 = fmul fast float %5978, 1.000000e+01
  %5980 = fadd fast float %5979, 1.000000e+00
  %5981 = fdiv fast float 1.000000e+00, %1203
  %5982 = fmul fast float %5981, %5981
  %5983 = fmul fast float %5977, %5977
  %5984 = fsub fast float 1.000000e+00, %5983
  %5985 = fmul fast float %5982, %5984
  %5986 = fsub fast float 1.000000e+00, %5985
  %5987 = call float @dx.op.unary.f32(i32 6, float %5986)  ; FAbs(value)
  %5988 = call float @dx.op.unary.f32(i32 24, float %5987)  ; Sqrt(value)
  %5989 = fmul fast float %1203, 2.000000e+00
  %5990 = fmul fast float %5989, %5816
  %5991 = fmul fast float %5990, %5988
  %5992 = fcmp fast ogt float %5980, %1203
  %5993 = select i1 %5992, float 0x400921FB60000000, float 0.000000e+00
  %5994 = fmul fast float %5991, 0x401921FB60000000
  %5995 = fmul fast float %5991, 0x3F85A18C40000000
  %5996 = fmul fast float %5991, 0x3F871A1340000000
  %5997 = fmul fast float %5991, 0x3F8C6AE8A0000000
  %5998 = fadd fast float %5995, %5993
  %5999 = fadd fast float %5996, %5993
  %6000 = fadd fast float %5997, %5993
  %6001 = call float @dx.op.unary.f32(i32 12, float %5998)  ; Cos(value)
  %6002 = call float @dx.op.unary.f32(i32 12, float %5999)  ; Cos(value)
  %6003 = call float @dx.op.unary.f32(i32 12, float %6000)  ; Cos(value)
  %6004 = fmul fast float %6001, 0x3FEB1741E0000000
  %6005 = fmul fast float %5991, 0xBE650FC560000000
  %6006 = fmul fast float %6005, %5994
  %6007 = fmul fast float %5991, 0xBE76A40C40000000
  %6008 = fmul fast float %6007, %5994
  %6009 = fmul fast float %5991, 0xBE7016D420000000
  %6010 = fmul fast float %6009, %5994
  %6011 = call float @dx.op.unary.f32(i32 21, float %6006)  ; Exp(value)
  %6012 = call float @dx.op.unary.f32(i32 21, float %6008)  ; Exp(value)
  %6013 = call float @dx.op.unary.f32(i32 21, float %6010)  ; Exp(value)
  %6014 = fmul fast float %6004, %6011
  %6015 = fmul fast float %5991, 0x3F8CD2AD00000000
  %6016 = fadd fast float %6015, %5993
  %6017 = call float @dx.op.unary.f32(i32 12, float %6016)  ; Cos(value)
  %6018 = fmul fast float %6017, 0x3FC3B1AF40000000
  %6019 = fmul fast float %5991, 0xBE66097040000000
  %6020 = fmul fast float %6019, %5994
  %6021 = call float @dx.op.unary.f32(i32 21, float %6020)  ; Exp(value)
  %6022 = fmul fast float %6018, %6021
  %6023 = fadd fast float %6022, %6014
  %6024 = fmul fast float %6023, 0x3FC5555820000000
  %6025 = fmul fast float %6002, 0x3FC55661C0000000
  %6026 = fmul fast float %6025, %6012
  %6027 = fmul fast float %6003, 0x3FC55B7600000000
  %6028 = fmul fast float %6027, %6013
  %6029 = fsub fast float 0x3FE5555600000000, %6024
  %6030 = fsub fast float 0x3FE5555600000000, %6026
  %6031 = fsub fast float 0x3FE5555600000000, %6028
  %6032 = fsub fast float %6029, %6024
  %6033 = fsub fast float %6030, %6026
  %6034 = fsub fast float %6031, %6028
  %6035 = fmul fast float %5993, 2.000000e+00
  %6036 = fmul fast float %5991, 0x402921FB60000000
  %6037 = fmul fast float %5991, 0x3F95A18C40000000
  %6038 = fmul fast float %5991, 0x3F971A1340000000
  %6039 = fmul fast float %5991, 0x3F9C6AE8A0000000
  %6040 = fadd fast float %6037, %6035
  %6041 = fadd fast float %6038, %6035
  %6042 = fadd fast float %6039, %6035
  %6043 = call float @dx.op.unary.f32(i32 12, float %6040)  ; Cos(value)
  %6044 = call float @dx.op.unary.f32(i32 12, float %6041)  ; Cos(value)
  %6045 = call float @dx.op.unary.f32(i32 12, float %6042)  ; Cos(value)
  %6046 = fmul fast float %6043, 0x3FEB1741E0000000
  %6047 = fmul fast float %5991, 0xBE750FC560000000
  %6048 = fmul fast float %6047, %6036
  %6049 = fmul fast float %5991, 0xBE86A40C40000000
  %6050 = fmul fast float %6049, %6036
  %6051 = fmul fast float %5991, 0xBE8016D420000000
  %6052 = fmul fast float %6051, %6036
  %6053 = call float @dx.op.unary.f32(i32 21, float %6048)  ; Exp(value)
  %6054 = call float @dx.op.unary.f32(i32 21, float %6050)  ; Exp(value)
  %6055 = call float @dx.op.unary.f32(i32 21, float %6052)  ; Exp(value)
  %6056 = fmul fast float %6046, %6053
  %6057 = fmul fast float %5991, 0x3F9CD2AD00000000
  %6058 = fadd fast float %6057, %6035
  %6059 = call float @dx.op.unary.f32(i32 12, float %6058)  ; Cos(value)
  %6060 = fmul fast float %6059, 0x3FC3B1AF40000000
  %6061 = fmul fast float %5991, 0xBE76097040000000
  %6062 = fmul fast float %6061, %6036
  %6063 = call float @dx.op.unary.f32(i32 21, float %6062)  ; Exp(value)
  %6064 = fmul fast float %6060, %6063
  %6065 = fadd fast float %6064, %6056
  %6066 = fmul fast float %6065, 0x3FB55554C0000000
  %6067 = fmul fast float %6044, 0x3FB5565E60000000
  %6068 = fmul fast float %6067, %6054
  %6069 = fmul fast float %6045, 0x3FB55B72A0000000
  %6070 = fmul fast float %6069, %6055
  %6071 = fsub fast float %6032, %6066
  %6072 = fsub fast float %6033, %6068
  %6073 = fsub fast float %6034, %6070
  %6074 = fsub fast float %6071, %6066
  %6075 = fsub fast float %6072, %6068
  %6076 = fsub fast float %6073, %6070
  %6077 = fmul fast float %6074, 0x4002F72420000000
  %6078 = call float @dx.op.tertiary.f32(i32 46, float %6075, float 0xBFECCD21C0000000, float %6077)  ; FMad(a,b,c)
  %6079 = call float @dx.op.tertiary.f32(i32 46, float %6076, float 0xBFDE1EDD40000000, float %6078)  ; FMad(a,b,c)
  %6080 = fmul fast float %6074, 0xBFE071BF00000000
  %6081 = call float @dx.op.tertiary.f32(i32 46, float %6075, float 0x3FF6CE0B20000000, float %6080)  ; FMad(a,b,c)
  %6082 = call float @dx.op.tertiary.f32(i32 46, float %6076, float 0x3FB6AD4540000000, float %6081)  ; FMad(a,b,c)
  %6083 = fmul fast float %6074, 0x3F75B390C0000000
  %6084 = call float @dx.op.tertiary.f32(i32 46, float %6075, float 0xBF8E185C20000000, float %6083)  ; FMad(a,b,c)
  %6085 = call float @dx.op.tertiary.f32(i32 46, float %6076, float 0x3FF0267D40000000, float %6084)  ; FMad(a,b,c)
  br label %6086

; <label>:6086                                    ; preds = %5960, %5937
  %6087 = phi float [ %6079, %5960 ], [ 1.000000e+00, %5937 ]
  %6088 = phi float [ %6082, %5960 ], [ 1.000000e+00, %5937 ]
  %6089 = phi float [ %6085, %5960 ], [ 1.000000e+00, %5937 ]
  %6090 = fmul fast float %6087, %5956
  %6091 = fmul fast float %6088, %5957
  %6092 = fmul fast float %6089, %5958
  %6093 = call float @dx.op.binary.f32(i32 36, float %5900, float %5940)  ; FMin(a,b)
  %6094 = call float @dx.op.dot3.f32(i32 55, float %5872, float %5875, float %5878, float %4578, float %4579, float %4580)  ; Dot3(ax,ay,az,bx,by,bz)
  %6095 = call float @dx.op.unary.f32(i32 7, float %6094)  ; Saturate(value)
  %6096 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %48, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6097 = extractvalue %dx.types.CBufRet.i32 %6096, 0
  %6098 = icmp eq i32 %6097, 0
  br i1 %6098, label %6130, label %6099

; <label>:6099                                    ; preds = %6086
  %6100 = extractvalue %dx.types.CBufRet.i32 %6096, 1
  %6101 = icmp eq i32 %6100, 0
  br i1 %6101, label %6109, label %6102

; <label>:6102                                    ; preds = %6099
  %6103 = uitofp i32 %776 to float
  %6104 = uitofp i32 %777 to float
  %6105 = fmul fast float %6103, 5.000000e-01
  %6106 = fmul fast float %6104, 5.000000e-01
  %6107 = fptoui float %6105 to i32
  %6108 = fptoui float %6106 to i32
  br label %6109

; <label>:6109                                    ; preds = %6102, %6099
  %6110 = phi i32 [ %6107, %6102 ], [ %776, %6099 ]
  %6111 = phi i32 [ %6108, %6102 ], [ %777, %6099 ]
  %6112 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %10, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6113 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6112, i32 0, i32 %6110, i32 %6111, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6114 = extractvalue %dx.types.ResRet.f32 %6113, 0
  %6115 = extractvalue %dx.types.ResRet.f32 %6113, 1
  %6116 = extractvalue %dx.types.ResRet.f32 %6113, 2
  %6117 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %9, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6118 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6117, i32 0, i32 %6110, i32 %6111, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6119 = extractvalue %dx.types.ResRet.f32 %6118, 0
  %6120 = extractvalue %dx.types.ResRet.f32 %6118, 1
  %6121 = extractvalue %dx.types.ResRet.f32 %6118, 2
  %6122 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6123 = extractvalue %dx.types.CBufRet.f32 %6122, 1
  %6124 = fmul fast float %6123, %6114
  %6125 = fmul fast float %6123, %6115
  %6126 = fmul fast float %6123, %6116
  %6127 = fmul fast float %6123, %6119
  %6128 = fmul fast float %6123, %6120
  %6129 = fmul fast float %6123, %6121
  br label %6130

; <label>:6130                                    ; preds = %6109, %6086
  %6131 = phi float [ %6127, %6109 ], [ 0.000000e+00, %6086 ]
  %6132 = phi float [ %6128, %6109 ], [ 0.000000e+00, %6086 ]
  %6133 = phi float [ %6129, %6109 ], [ 0.000000e+00, %6086 ]
  %6134 = phi float [ %6124, %6109 ], [ 0.000000e+00, %6086 ]
  %6135 = phi float [ %6125, %6109 ], [ 0.000000e+00, %6086 ]
  %6136 = phi float [ %6126, %6109 ], [ 0.000000e+00, %6086 ]
  %6137 = fmul fast float %5901, %5941
  %6138 = fmul fast float %6137, %5908
  %6139 = fmul fast float %6138, %6134
  %6140 = fmul fast float %5902, %5941
  %6141 = fmul fast float %6140, %5908
  %6142 = fmul fast float %6141, %6135
  %6143 = fmul fast float %5903, %5941
  %6144 = fmul fast float %6143, %5908
  %6145 = fmul fast float %6144, %6136
  %6146 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6147 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6148 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6146, %dx.types.Handle %6147, float %6095, float %5905, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6149 = extractvalue %dx.types.ResRet.f32 %6148, 0
  %6150 = extractvalue %dx.types.ResRet.f32 %6148, 1
  %6151 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %6152 = extractvalue %dx.types.CBufRet.f32 %6151, 1
  %6153 = extractvalue %dx.types.CBufRet.f32 %6151, 2
  %6154 = fmul fast float %6149, %6090
  %6155 = fmul fast float %6149, %6091
  %6156 = fmul fast float %6149, %6092
  %6157 = call float @dx.op.dot3.f32(i32 55, float %6090, float %6091, float %6092, float 0x3FD51EB860000000, float 0x3FD51EB860000000, float 0x3FD51EB860000000)  ; Dot3(ax,ay,az,bx,by,bz)
  %6158 = fmul fast float %6157, 5.000000e+01
  %6159 = call float @dx.op.unary.f32(i32 7, float %6158)  ; Saturate(value)
  %6160 = fmul fast float %6159, %6150
  %6161 = fadd fast float %6152, %6154
  %6162 = fadd fast float %6161, %6160
  %6163 = fadd fast float %6152, %6155
  %6164 = fadd fast float %6163, %6160
  %6165 = fadd fast float %6152, %6156
  %6166 = fadd fast float %6165, %6160
  %6167 = call float @dx.op.unary.f32(i32 7, float %6162)  ; Saturate(value)
  %6168 = call float @dx.op.unary.f32(i32 7, float %6164)  ; Saturate(value)
  %6169 = call float @dx.op.unary.f32(i32 7, float %6166)  ; Saturate(value)
  %6170 = fadd fast float %6149, %6150
  %6171 = fdiv fast float 1.000000e+00, %6170
  %6172 = fadd fast float %6171, -1.000000e+00
  %6173 = fmul fast float %6172, %6090
  %6174 = fmul fast float %6172, %6091
  %6175 = fmul fast float %6172, %6092
  %6176 = fadd fast float %6173, 1.000000e+00
  %6177 = fadd fast float %6174, 1.000000e+00
  %6178 = fadd fast float %6175, 1.000000e+00
  %6179 = fmul fast float %5908, %6093
  %6180 = fmul fast float %6179, %6131
  %6181 = fmul fast float %6180, %6153
  %6182 = fmul fast float %6181, %6167
  %6183 = fmul fast float %6182, %6176
  %6184 = fmul fast float %6179, %6132
  %6185 = fmul fast float %6184, %6153
  %6186 = fmul fast float %6185, %6168
  %6187 = fmul fast float %6186, %6177
  %6188 = fmul fast float %6179, %6133
  %6189 = fmul fast float %6188, %6153
  %6190 = fmul fast float %6189, %6169
  %6191 = fmul fast float %6190, %6178
  br label %6192

; <label>:6192                                    ; preds = %6130, %5933
  %6193 = phi float [ %6139, %6130 ], [ 0.000000e+00, %5933 ]
  %6194 = phi float [ %6142, %6130 ], [ 0.000000e+00, %5933 ]
  %6195 = phi float [ %6145, %6130 ], [ 0.000000e+00, %5933 ]
  %6196 = phi float [ %6183, %6130 ], [ 0.000000e+00, %5933 ]
  %6197 = phi float [ %6187, %6130 ], [ 0.000000e+00, %5933 ]
  %6198 = phi float [ %6191, %6130 ], [ 0.000000e+00, %5933 ]
  br i1 %5935, label %6199, label %8595

; <label>:6199                                    ; preds = %6192
  %6200 = and i32 %776, 31
  %6201 = and i32 %777, 31
  %6202 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %29, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6203 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6202, i32 0, i32 %6200, i32 %6201, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6204 = extractvalue %dx.types.ResRet.f32 %6203, 0
  %6205 = fmul fast float %6204, 0x401921FB60000000
  %6206 = call float @dx.op.unary.f32(i32 13, float %6205)  ; Sin(value)
  %6207 = call float @dx.op.unary.f32(i32 12, float %6205)  ; Cos(value)
  %6208 = fmul fast float %5909, 1.250000e+02
  %6209 = fadd fast float %6208, -2.500000e-01
  %6210 = call float @dx.op.unary.f32(i32 7, float %6209)  ; Saturate(value)
  %6211 = fsub fast float 1.000000e+00, %5907
  %6212 = fptrunc float %5907 to half
  %6213 = fptrunc float %5909 to half
  %6214 = fptrunc float %5901 to half
  %6215 = fptrunc float %5902 to half
  %6216 = fptrunc float %5903 to half
  %6217 = fsub fast half %6214, %6213
  %6218 = fsub fast half %6215, %6213
  %6219 = fsub fast half %6216, %6213
  %6220 = fmul fast half %6217, %6212
  %6221 = fmul fast half %6218, %6212
  %6222 = fmul fast half %6219, %6212
  %6223 = fadd fast half %6220, %6213
  %6224 = fadd fast half %6221, %6213
  %6225 = fadd fast half %6222, %6213
  %6226 = fpext half %6223 to float
  %6227 = fpext half %6224 to float
  %6228 = fpext half %6225 to float
  %6229 = fcmp fast oeq float %5816, 0.000000e+00
  br i1 %6229, label %6356, label %6230

; <label>:6230                                    ; preds = %6199
  %6231 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6232 = extractvalue %dx.types.CBufRet.f32 %6231, 3
  %6233 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6234 = extractvalue %dx.types.CBufRet.f32 %6233, 3
  %6235 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6236 = extractvalue %dx.types.CBufRet.f32 %6235, 3
  %6237 = fsub fast float %6232, %484
  %6238 = fsub fast float %6234, %485
  %6239 = fsub fast float %6236, %486
  %6240 = call float @dx.op.dot3.f32(i32 55, float %6237, float %6238, float %6239, float %6237, float %6238, float %6239)  ; Dot3(ax,ay,az,bx,by,bz)
  %6241 = call float @dx.op.unary.f32(i32 25, float %6240)  ; Rsqrt(value)
  %6242 = fmul fast float %6241, %6237
  %6243 = fmul fast float %6241, %6238
  %6244 = fmul fast float %6239, %6241
  %6245 = call float @dx.op.dot3.f32(i32 55, float %6242, float %6243, float %6244, float %5872, float %5875, float %5878)  ; Dot3(ax,ay,az,bx,by,bz)
  %6246 = call float @dx.op.binary.f32(i32 35, float %6245, float 0.000000e+00)  ; FMax(a,b)
  %6247 = call float @dx.op.binary.f32(i32 36, float %6246, float 1.000000e+00)  ; FMin(a,b)
  %6248 = call float @dx.op.binary.f32(i32 35, float %5907, float %5909)  ; FMax(a,b)
  %6249 = fmul fast float %6248, 1.000000e+01
  %6250 = fadd fast float %6249, 1.000000e+00
  %6251 = fdiv fast float 1.000000e+00, %1203
  %6252 = fmul fast float %6251, %6251
  %6253 = fmul fast float %6247, %6247
  %6254 = fsub fast float 1.000000e+00, %6253
  %6255 = fmul fast float %6252, %6254
  %6256 = fsub fast float 1.000000e+00, %6255
  %6257 = call float @dx.op.unary.f32(i32 6, float %6256)  ; FAbs(value)
  %6258 = call float @dx.op.unary.f32(i32 24, float %6257)  ; Sqrt(value)
  %6259 = fmul fast float %1203, 2.000000e+00
  %6260 = fmul fast float %6259, %5816
  %6261 = fmul fast float %6260, %6258
  %6262 = fcmp fast ogt float %6250, %1203
  %6263 = select i1 %6262, float 0x400921FB60000000, float 0.000000e+00
  %6264 = fmul fast float %6261, 0x401921FB60000000
  %6265 = fmul fast float %6261, 0x3F85A18C40000000
  %6266 = fmul fast float %6261, 0x3F871A1340000000
  %6267 = fmul fast float %6261, 0x3F8C6AE8A0000000
  %6268 = fadd fast float %6265, %6263
  %6269 = fadd fast float %6266, %6263
  %6270 = fadd fast float %6267, %6263
  %6271 = call float @dx.op.unary.f32(i32 12, float %6268)  ; Cos(value)
  %6272 = call float @dx.op.unary.f32(i32 12, float %6269)  ; Cos(value)
  %6273 = call float @dx.op.unary.f32(i32 12, float %6270)  ; Cos(value)
  %6274 = fmul fast float %6271, 0x3FEB1741E0000000
  %6275 = fmul fast float %6261, 0xBE650FC560000000
  %6276 = fmul fast float %6275, %6264
  %6277 = fmul fast float %6261, 0xBE76A40C40000000
  %6278 = fmul fast float %6277, %6264
  %6279 = fmul fast float %6261, 0xBE7016D420000000
  %6280 = fmul fast float %6279, %6264
  %6281 = call float @dx.op.unary.f32(i32 21, float %6276)  ; Exp(value)
  %6282 = call float @dx.op.unary.f32(i32 21, float %6278)  ; Exp(value)
  %6283 = call float @dx.op.unary.f32(i32 21, float %6280)  ; Exp(value)
  %6284 = fmul fast float %6274, %6281
  %6285 = fmul fast float %6261, 0x3F8CD2AD00000000
  %6286 = fadd fast float %6285, %6263
  %6287 = call float @dx.op.unary.f32(i32 12, float %6286)  ; Cos(value)
  %6288 = fmul fast float %6287, 0x3FC3B1AF40000000
  %6289 = fmul fast float %6261, 0xBE66097040000000
  %6290 = fmul fast float %6289, %6264
  %6291 = call float @dx.op.unary.f32(i32 21, float %6290)  ; Exp(value)
  %6292 = fmul fast float %6288, %6291
  %6293 = fadd fast float %6292, %6284
  %6294 = fmul fast float %6293, 0x3FC5555820000000
  %6295 = fmul fast float %6272, 0x3FC55661C0000000
  %6296 = fmul fast float %6295, %6282
  %6297 = fmul fast float %6273, 0x3FC55B7600000000
  %6298 = fmul fast float %6297, %6283
  %6299 = fsub fast float 0x3FE5555600000000, %6294
  %6300 = fsub fast float 0x3FE5555600000000, %6296
  %6301 = fsub fast float 0x3FE5555600000000, %6298
  %6302 = fsub fast float %6299, %6294
  %6303 = fsub fast float %6300, %6296
  %6304 = fsub fast float %6301, %6298
  %6305 = fmul fast float %6263, 2.000000e+00
  %6306 = fmul fast float %6261, 0x402921FB60000000
  %6307 = fmul fast float %6261, 0x3F95A18C40000000
  %6308 = fmul fast float %6261, 0x3F971A1340000000
  %6309 = fmul fast float %6261, 0x3F9C6AE8A0000000
  %6310 = fadd fast float %6307, %6305
  %6311 = fadd fast float %6308, %6305
  %6312 = fadd fast float %6309, %6305
  %6313 = call float @dx.op.unary.f32(i32 12, float %6310)  ; Cos(value)
  %6314 = call float @dx.op.unary.f32(i32 12, float %6311)  ; Cos(value)
  %6315 = call float @dx.op.unary.f32(i32 12, float %6312)  ; Cos(value)
  %6316 = fmul fast float %6313, 0x3FEB1741E0000000
  %6317 = fmul fast float %6261, 0xBE750FC560000000
  %6318 = fmul fast float %6317, %6306
  %6319 = fmul fast float %6261, 0xBE86A40C40000000
  %6320 = fmul fast float %6319, %6306
  %6321 = fmul fast float %6261, 0xBE8016D420000000
  %6322 = fmul fast float %6321, %6306
  %6323 = call float @dx.op.unary.f32(i32 21, float %6318)  ; Exp(value)
  %6324 = call float @dx.op.unary.f32(i32 21, float %6320)  ; Exp(value)
  %6325 = call float @dx.op.unary.f32(i32 21, float %6322)  ; Exp(value)
  %6326 = fmul fast float %6316, %6323
  %6327 = fmul fast float %6261, 0x3F9CD2AD00000000
  %6328 = fadd fast float %6327, %6305
  %6329 = call float @dx.op.unary.f32(i32 12, float %6328)  ; Cos(value)
  %6330 = fmul fast float %6329, 0x3FC3B1AF40000000
  %6331 = fmul fast float %6261, 0xBE76097040000000
  %6332 = fmul fast float %6331, %6306
  %6333 = call float @dx.op.unary.f32(i32 21, float %6332)  ; Exp(value)
  %6334 = fmul fast float %6330, %6333
  %6335 = fadd fast float %6334, %6326
  %6336 = fmul fast float %6335, 0x3FB55554C0000000
  %6337 = fmul fast float %6314, 0x3FB5565E60000000
  %6338 = fmul fast float %6337, %6324
  %6339 = fmul fast float %6315, 0x3FB55B72A0000000
  %6340 = fmul fast float %6339, %6325
  %6341 = fsub fast float %6302, %6336
  %6342 = fsub fast float %6303, %6338
  %6343 = fsub fast float %6304, %6340
  %6344 = fsub fast float %6341, %6336
  %6345 = fsub fast float %6342, %6338
  %6346 = fsub fast float %6343, %6340
  %6347 = fmul fast float %6344, 0x4002F72420000000
  %6348 = call float @dx.op.tertiary.f32(i32 46, float %6345, float 0xBFECCD21C0000000, float %6347)  ; FMad(a,b,c)
  %6349 = call float @dx.op.tertiary.f32(i32 46, float %6346, float 0xBFDE1EDD40000000, float %6348)  ; FMad(a,b,c)
  %6350 = fmul fast float %6344, 0xBFE071BF00000000
  %6351 = call float @dx.op.tertiary.f32(i32 46, float %6345, float 0x3FF6CE0B20000000, float %6350)  ; FMad(a,b,c)
  %6352 = call float @dx.op.tertiary.f32(i32 46, float %6346, float 0x3FB6AD4540000000, float %6351)  ; FMad(a,b,c)
  %6353 = fmul fast float %6344, 0x3F75B390C0000000
  %6354 = call float @dx.op.tertiary.f32(i32 46, float %6345, float 0xBF8E185C20000000, float %6353)  ; FMad(a,b,c)
  %6355 = call float @dx.op.tertiary.f32(i32 46, float %6346, float 0x3FF0267D40000000, float %6354)  ; FMad(a,b,c)
  br label %6356

; <label>:6356                                    ; preds = %6230, %6199
  %6357 = phi float [ %6349, %6230 ], [ 1.000000e+00, %6199 ]
  %6358 = phi float [ %6352, %6230 ], [ 1.000000e+00, %6199 ]
  %6359 = phi float [ %6355, %6230 ], [ 1.000000e+00, %6199 ]
  %6360 = fmul fast float %6357, %6226
  %6361 = fmul fast float %6358, %6227
  %6362 = fmul fast float %6359, %6228
  %6363 = fmul fast float %5884, 7.000000e+00
  %6364 = fptoui float %6363 to i32
  %6365 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %16, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %6366 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6365, i32 %6364, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6367 = extractvalue %dx.types.ResRet.f32 %6366, 0
  %6368 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6365, i32 %6364, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6369 = extractvalue %dx.types.ResRet.f32 %6368, 0
  %6370 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6365, i32 %6364, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6371 = extractvalue %dx.types.ResRet.f32 %6370, 0
  %6372 = extractvalue %dx.types.ResRet.f32 %6370, 1
  %6373 = extractvalue %dx.types.ResRet.f32 %6370, 2
  %6374 = call float @dx.op.binary.f32(i32 36, float %5900, float %6210)  ; FMin(a,b)
  %6375 = call float @dx.op.dot3.f32(i32 55, float %5872, float %5875, float %5878, float %4578, float %4579, float %4580)  ; Dot3(ax,ay,az,bx,by,bz)
  %6376 = call float @dx.op.unary.f32(i32 7, float %6375)  ; Saturate(value)
  %6377 = fmul fast float %5901, 0x3FD45F3060000000
  %6378 = fmul fast float %6377, %6211
  %6379 = fmul fast float %5902, 0x3FD45F3060000000
  %6380 = fmul fast float %6379, %6211
  %6381 = fmul fast float %5903, 0x3FD45F3060000000
  %6382 = fmul fast float %6381, %6211
  %6383 = fmul fast float %5905, %5905
  %6384 = fmul fast float %6374, 0x3FD45F3060000000
  %6385 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6386 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6387 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6385, %dx.types.Handle %6386, float %6376, float %5905, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6388 = extractvalue %dx.types.ResRet.f32 %6387, 0
  %6389 = extractvalue %dx.types.ResRet.f32 %6387, 1
  %6390 = fadd fast float %6388, %6389
  %6391 = fdiv fast float 1.000000e+00, %6390
  %6392 = fadd fast float %6391, -1.000000e+00
  %6393 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6394 = extractvalue %dx.types.CBufRet.i32 %6393, 3
  %6395 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %57, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %6396 = extractvalue %dx.types.CBufRet.i32 %6395, 2
  %6397 = and i32 %6394, 255
  %6398 = and i32 %6397, %6396
  %6399 = icmp eq i32 %6398, 0
  br i1 %6399, label %7169, label %6400

; <label>:6400                                    ; preds = %6356
  %6401 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %6402 = extractvalue %dx.types.CBufRet.f32 %6401, 3
  %6403 = call float @dx.op.binary.f32(i32 35, float %6402, float %6383)  ; FMax(a,b)
  %6404 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6405 = extractvalue %dx.types.CBufRet.i32 %6404, 0
  %6406 = icmp eq i32 %6405, 0
  %6407 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6408 = extractvalue %dx.types.CBufRet.f32 %6407, 0
  %6409 = extractvalue %dx.types.CBufRet.f32 %6407, 1
  %6410 = extractvalue %dx.types.CBufRet.f32 %6407, 2
  %6411 = call float @dx.op.dot3.f32(i32 55, float %5872, float %5875, float %5878, float %6408, float %6409, float %6410)  ; Dot3(ax,ay,az,bx,by,bz)
  br i1 %6406, label %6414, label %6412

; <label>:6412                                    ; preds = %6400
  %6413 = fcmp fast ogt float %5913, 0.000000e+00
  br i1 %6413, label %6417, label %6414

; <label>:6414                                    ; preds = %6412, %6400
  %6415 = phi float [ %5913, %6412 ], [ 0.000000e+00, %6400 ]
  %6416 = fcmp fast ogt float %6411, 0.000000e+00
  br i1 %6416, label %6417, label %6524, !dx.controlflow.hints !95

; <label>:6417                                    ; preds = %6414, %6412
  %6418 = phi float [ %6415, %6414 ], [ %5913, %6412 ]
  %6419 = fcmp fast ole float %6411, 0.000000e+00
  %6420 = fcmp fast oeq float %6418, 0.000000e+00
  %6421 = and i1 %6419, %6420
  br i1 %6421, label %6491, label %6422

; <label>:6422                                    ; preds = %6417
  %6423 = call float @dx.op.dot3.f32(i32 55, float %6408, float %6409, float %6410, float %4578, float %4579, float %4580)  ; Dot3(ax,ay,az,bx,by,bz)
  %6424 = fmul fast float %6423, 2.000000e+00
  %6425 = fadd fast float %6424, 2.000000e+00
  %6426 = call float @dx.op.unary.f32(i32 25, float %6425)  ; Rsqrt(value)
  %6427 = call float @dx.op.unary.f32(i32 7, float %6411)  ; Saturate(value)
  %6428 = fadd fast float %6427, %6375
  %6429 = fmul fast float %6428, %6426
  %6430 = fmul fast float %6426, 5.000000e-01
  %6431 = fmul fast float %6430, %6425
  %6432 = call float @dx.op.binary.f32(i32 35, float %6375, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %6433 = call float @dx.op.unary.f32(i32 7, float %6432)  ; Saturate(value)
  %6434 = fsub fast float 1.000000e+00, %6431
  %6435 = call float @dx.op.unary.f32(i32 7, float %6434)  ; Saturate(value)
  %6436 = fmul fast float %6403, %6403
  %6437 = fadd fast float %6433, %6411
  %6438 = fmul fast float %6411, 2.000000e+00
  %6439 = fmul fast float %6438, %6433
  %6440 = fsub fast float %6437, %6439
  %6441 = fmul fast float %6440, %6403
  %6442 = fadd fast float %6441, %6439
  %6443 = fadd fast float %6436, -1.000000e+00
  %6444 = fmul fast float %6429, %6429
  %6445 = fmul fast float %6444, %6443
  %6446 = fadd fast float %6445, 1.000000e+00
  %6447 = fmul fast float %6446, %6446
  %6448 = fmul fast float %6447, 2.000000e+00
  %6449 = fmul fast float %6448, %6442
  %6450 = fdiv fast float 1.000000e+00, %6449
  %6451 = fmul fast float %6411, %6436
  %6452 = fmul fast float %6451, %6450
  %6453 = fcmp fast ogt float %6433, 0.000000e+00
  %6454 = select i1 %6453, float %6452, float 0.000000e+00
  %6455 = fmul float %6435, %6435
  %6456 = fmul float %6455, %6455
  %6457 = fmul fast float %6456, %6435
  %6458 = fmul fast float %6457, %6454
  %6459 = select i1 %6419, float 0.000000e+00, float %6454
  %6460 = select i1 %6419, float 0.000000e+00, float %6458
  %6461 = fmul fast float %6423, 5.000000e-01
  %6462 = fadd fast float %6461, 5.000000e-01
  %6463 = fmul fast float %6423, 0x3FC99999A0000000
  %6464 = fsub fast float 0x3FE6666660000000, %6463
  %6465 = fmul fast float %6462, %6464
  %6466 = fdiv fast float 5.000000e-01, %6429
  %6467 = fadd fast float %6466, 1.000000e+00
  %6468 = fmul fast float %6465, %6467
  %6469 = fsub fast float 1.000000e+00, %6411
  %6470 = call float @dx.op.unary.f32(i32 7, float %6469)  ; Saturate(value)
  %6471 = fmul float %6470, %6470
  %6472 = fmul float %6471, %6471
  %6473 = fmul fast float %6472, %6470
  %6474 = fsub fast float 1.000000e+00, %6473
  %6475 = fmul fast float %6474, 0x3FF0CCCCC0000000
  %6476 = fsub fast float 1.000000e+00, %6433
  %6477 = call float @dx.op.unary.f32(i32 7, float %6476)  ; Saturate(value)
  %6478 = fmul float %6477, %6477
  %6479 = fmul float %6478, %6478
  %6480 = fmul fast float %6479, %6477
  %6481 = fsub fast float 1.000000e+00, %6480
  %6482 = fmul fast float %6475, %6481
  %6483 = fsub fast float %6468, %6482
  %6484 = fmul fast float %6483, %6403
  %6485 = fadd fast float %6484, %6482
  %6486 = fmul fast float %6485, %6411
  %6487 = call float @dx.op.unary.f32(i32 7, float %6486)  ; Saturate(value)
  %6488 = fmul fast float %6403, 0x3FF23D70A0000000
  %6489 = fmul fast float %6488, %6411
  %6490 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %6489)  ; FMax(a,b)
  br label %6491

; <label>:6491                                    ; preds = %6422, %6417
  %6492 = phi float [ %6487, %6422 ], [ 0.000000e+00, %6417 ]
  %6493 = phi float [ %6490, %6422 ], [ 0.000000e+00, %6417 ]
  %6494 = phi float [ %6459, %6422 ], [ 0.000000e+00, %6417 ]
  %6495 = phi float [ %6460, %6422 ], [ 0.000000e+00, %6417 ]
  %6496 = fsub fast float -0.000000e+00, %6408
  %6497 = fsub fast float -0.000000e+00, %6409
  %6498 = fsub fast float -0.000000e+00, %6410
  %6499 = call float @dx.op.dot3.f32(i32 55, float %4578, float %4579, float %4580, float %6496, float %6497, float %6498)  ; Dot3(ax,ay,az,bx,by,bz)
  %6500 = call float @dx.op.unary.f32(i32 7, float %6499)  ; Saturate(value)
  %6501 = call float @dx.op.unary.f32(i32 23, float %6500)  ; Log(value)
  %6502 = fmul fast float %6501, 6.000000e+00
  %6503 = call float @dx.op.unary.f32(i32 21, float %6502)  ; Exp(value)
  %6504 = fmul fast float %6492, %6367
  %6505 = fsub fast float 1.000000e+00, %6504
  %6506 = fmul fast float %6367, %6367
  %6507 = fsub fast float 1.000000e+00, %6506
  %6508 = fmul fast float %6507, 2.500000e-01
  %6509 = fmul fast float %6505, %6505
  %6510 = fdiv fast float %6508, %6509
  %6511 = fmul fast float %6503, %6369
  %6512 = fsub fast float 1.000000e+00, %6511
  %6513 = fmul fast float %6369, %6369
  %6514 = fsub fast float 1.000000e+00, %6513
  %6515 = fmul fast float %6514, 2.500000e-01
  %6516 = fmul fast float %6512, %6512
  %6517 = fdiv fast float %6515, %6516
  %6518 = fsub fast float %6510, %6492
  %6519 = fmul fast float %6518, %6418
  %6520 = fmul fast float %6493, %6418
  %6521 = fadd fast float %6519, %6492
  %6522 = fsub fast float %6493, %6520
  %6523 = fmul fast float %6517, %6418
  br label %6524

; <label>:6524                                    ; preds = %6491, %6414
  %6525 = phi float [ %6521, %6491 ], [ 0.000000e+00, %6414 ]
  %6526 = phi float [ %6522, %6491 ], [ 0.000000e+00, %6414 ]
  %6527 = phi float [ %6523, %6491 ], [ 0.000000e+00, %6414 ]
  %6528 = phi float [ %6494, %6491 ], [ 0.000000e+00, %6414 ]
  %6529 = phi float [ %6495, %6491 ], [ 0.000000e+00, %6414 ]
  %6530 = fcmp fast ogt float %6525, 0.000000e+00
  br i1 %6530, label %6531, label %7169

; <label>:6531                                    ; preds = %6524
  %6532 = and i32 %777, 15
  %6533 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %28, %dx.types.ResourceProperties { i32 7, i32 521 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<2xF32>
  %6534 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6533, i32 0, i32 %778, i32 %6532, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6535 = extractvalue %dx.types.ResRet.f32 %6534, 1
  %6536 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %6537 = extractvalue %dx.types.CBufRet.f32 %6536, 0
  %6538 = extractvalue %dx.types.CBufRet.f32 %6536, 1
  %6539 = extractvalue %dx.types.CBufRet.f32 %6536, 2
  %6540 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %6541 = extractvalue %dx.types.CBufRet.f32 %6540, 0
  %6542 = extractvalue %dx.types.CBufRet.f32 %6540, 1
  %6543 = extractvalue %dx.types.CBufRet.f32 %6540, 2
  %6544 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %6545 = extractvalue %dx.types.CBufRet.f32 %6544, 0
  %6546 = extractvalue %dx.types.CBufRet.f32 %6544, 1
  %6547 = extractvalue %dx.types.CBufRet.f32 %6544, 2
  %6548 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %6549 = extractvalue %dx.types.CBufRet.f32 %6548, 0
  %6550 = extractvalue %dx.types.CBufRet.f32 %6548, 1
  %6551 = extractvalue %dx.types.CBufRet.f32 %6548, 2
  %6552 = fmul fast float %6537, %484
  %6553 = call float @dx.op.tertiary.f32(i32 46, float %485, float %6541, float %6552)  ; FMad(a,b,c)
  %6554 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6545, float %6553)  ; FMad(a,b,c)
  %6555 = fadd fast float %6554, %6549
  %6556 = fmul fast float %6538, %484
  %6557 = call float @dx.op.tertiary.f32(i32 46, float %485, float %6542, float %6556)  ; FMad(a,b,c)
  %6558 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6546, float %6557)  ; FMad(a,b,c)
  %6559 = fadd fast float %6558, %6550
  %6560 = fmul fast float %6539, %484
  %6561 = call float @dx.op.tertiary.f32(i32 46, float %485, float %6543, float %6560)  ; FMad(a,b,c)
  %6562 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6547, float %6561)  ; FMad(a,b,c)
  %6563 = fadd fast float %6562, %6551
  %6564 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6565 = extractvalue %dx.types.CBufRet.f32 %6564, 3
  %6566 = call float @dx.op.unary.f32(i32 12, float %6565)  ; Cos(value)
  %6567 = call float @dx.op.dot3.f32(i32 55, float %6408, float %6409, float %6410, float %5872, float %5875, float %5878)  ; Dot3(ax,ay,az,bx,by,bz)
  %6568 = fcmp fast olt float %6567, %6566
  br i1 %6568, label %6569, label %6603

; <label>:6569                                    ; preds = %6531
  %6570 = fmul fast float %6409, %5878
  %6571 = fmul fast float %6410, %5875
  %6572 = fsub fast float %6570, %6571
  %6573 = fmul fast float %6410, %5872
  %6574 = fmul fast float %6408, %5878
  %6575 = fsub fast float %6573, %6574
  %6576 = fmul fast float %6408, %5875
  %6577 = fmul fast float %6409, %5872
  %6578 = fsub fast float %6576, %6577
  %6579 = call float @dx.op.dot3.f32(i32 55, float %6572, float %6575, float %6578, float %6572, float %6575, float %6578)  ; Dot3(ax,ay,az,bx,by,bz)
  %6580 = call float @dx.op.unary.f32(i32 25, float %6579)  ; Rsqrt(value)
  %6581 = fmul fast float %6572, %6580
  %6582 = fmul fast float %6575, %6580
  %6583 = fmul fast float %6578, %6580
  %6584 = fmul fast float %6582, %6410
  %6585 = fmul fast float %6583, %6409
  %6586 = fsub fast float %6584, %6585
  %6587 = fmul fast float %6583, %6408
  %6588 = fmul fast float %6581, %6410
  %6589 = fsub fast float %6587, %6588
  %6590 = fmul fast float %6581, %6409
  %6591 = fmul fast float %6582, %6408
  %6592 = fsub fast float %6590, %6591
  %6593 = fmul fast float %6408, %6566
  %6594 = fmul fast float %6409, %6566
  %6595 = fmul fast float %6410, %6566
  %6596 = call float @dx.op.unary.f32(i32 13, float %6565)  ; Sin(value)
  %6597 = fmul fast float %6596, %6586
  %6598 = fmul fast float %6596, %6589
  %6599 = fmul fast float %6596, %6592
  %6600 = fadd fast float %6597, %6593
  %6601 = fadd fast float %6598, %6594
  %6602 = fadd fast float %6599, %6595
  br label %6603

; <label>:6603                                    ; preds = %6569, %6531
  %6604 = phi float [ %6600, %6569 ], [ %5872, %6531 ]
  %6605 = phi float [ %6601, %6569 ], [ %5875, %6531 ]
  %6606 = phi float [ %6602, %6569 ], [ %5878, %6531 ]
  %6607 = call float @dx.op.dot3.f32(i32 55, float %6537, float %6541, float %6545, float %6537, float %6541, float %6545)  ; Dot3(ax,ay,az,bx,by,bz)
  %6608 = call float @dx.op.dot3.f32(i32 55, float %6538, float %6542, float %6546, float %6538, float %6542, float %6546)  ; Dot3(ax,ay,az,bx,by,bz)
  %6609 = call float @dx.op.dot3.f32(i32 55, float %6539, float %6543, float %6547, float %6539, float %6543, float %6547)  ; Dot3(ax,ay,az,bx,by,bz)
  %6610 = fmul fast float %6537, %6604
  %6611 = call float @dx.op.tertiary.f32(i32 46, float %6605, float %6541, float %6610)  ; FMad(a,b,c)
  %6612 = call float @dx.op.tertiary.f32(i32 46, float %6606, float %6545, float %6611)  ; FMad(a,b,c)
  %6613 = fmul fast float %6538, %6604
  %6614 = call float @dx.op.tertiary.f32(i32 46, float %6605, float %6542, float %6613)  ; FMad(a,b,c)
  %6615 = call float @dx.op.tertiary.f32(i32 46, float %6606, float %6546, float %6614)  ; FMad(a,b,c)
  %6616 = fmul fast float %6539, %6604
  %6617 = call float @dx.op.tertiary.f32(i32 46, float %6605, float %6543, float %6616)  ; FMad(a,b,c)
  %6618 = call float @dx.op.tertiary.f32(i32 46, float %6606, float %6547, float %6617)  ; FMad(a,b,c)
  %6619 = fdiv fast float %6612, %6607
  %6620 = fdiv fast float %6615, %6608
  %6621 = fdiv fast float %6618, %6609
  %6622 = call float @dx.op.dot3.f32(i32 55, float %6604, float %6605, float %6606, float %6604, float %6605, float %6606)  ; Dot3(ax,ay,az,bx,by,bz)
  %6623 = call float @dx.op.unary.f32(i32 25, float %6622)  ; Rsqrt(value)
  %6624 = fmul fast float %6623, %6604
  %6625 = fmul fast float %6623, %6605
  %6626 = fmul fast float %6623, %6606
  %6627 = call float @dx.op.dot3.f32(i32 55, float %6624, float %6625, float %6626, float %6408, float %6409, float %6410)  ; Dot3(ax,ay,az,bx,by,bz)
  %6628 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6629 = extractvalue %dx.types.CBufRet.i32 %6628, 0
  %6630 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6631 = extractvalue %dx.types.CBufRet.f32 %6630, 3
  %6632 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %6633 = extractvalue %dx.types.CBufRet.f32 %6632, 2
  %6634 = fmul fast float %6633, %6535
  %6635 = fsub fast float 5.000000e-01, %6634
  %6636 = fadd fast float %6559, -5.000000e-01
  %6637 = call float @dx.op.unary.f32(i32 6, float %6636)  ; FAbs(value)
  %6638 = fadd fast float %6555, -5.000000e-01
  %6639 = call float @dx.op.unary.f32(i32 6, float %6638)  ; FAbs(value)
  %6640 = call float @dx.op.binary.f32(i32 35, float %6639, float %6637)  ; FMax(a,b)
  %6641 = fcmp fast olt float %6640, %6635
  %6642 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %6643 = extractvalue %dx.types.CBufRet.f32 %6642, 2
  %6644 = fmul fast float %6643, %6555
  %6645 = fmul fast float %6643, %6559
  %6646 = extractvalue %dx.types.CBufRet.f32 %6642, 0
  %6647 = extractvalue %dx.types.CBufRet.f32 %6642, 1
  %6648 = fadd fast float %6644, %6646
  %6649 = fadd fast float %6645, %6647
  br i1 %6641, label %6650, label %6659

; <label>:6650                                    ; preds = %6603
  %6651 = extractvalue %dx.types.CBufRet.f32 %6564, 2
  %6652 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6653 = extractvalue %dx.types.CBufRet.f32 %6652, 0
  %6654 = fmul fast float %6653, %6651
  %6655 = fadd fast float %6654, %6563
  %6656 = extractvalue %dx.types.CBufRet.f32 %6652, 1
  %6657 = fmul fast float %6656, %6631
  %6658 = fadd fast float %6651, %6563
  br label %6738

; <label>:6659                                    ; preds = %6603
  %6660 = fadd fast float %6649, -5.000000e-01
  %6661 = call float @dx.op.unary.f32(i32 6, float %6660)  ; FAbs(value)
  %6662 = fadd fast float %6648, -5.000000e-01
  %6663 = call float @dx.op.unary.f32(i32 6, float %6662)  ; FAbs(value)
  %6664 = call float @dx.op.binary.f32(i32 35, float %6663, float %6661)  ; FMax(a,b)
  %6665 = fcmp fast olt float %6664, %6635
  %6666 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %6667 = extractvalue %dx.types.CBufRet.f32 %6666, 2
  %6668 = fmul fast float %6667, %6555
  %6669 = fmul fast float %6667, %6559
  %6670 = extractvalue %dx.types.CBufRet.f32 %6666, 0
  %6671 = extractvalue %dx.types.CBufRet.f32 %6666, 1
  %6672 = fadd fast float %6668, %6670
  %6673 = fadd fast float %6669, %6671
  br i1 %6665, label %6674, label %6690

; <label>:6674                                    ; preds = %6659
  %6675 = extractvalue %dx.types.CBufRet.f32 %6564, 2
  %6676 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6677 = extractvalue %dx.types.CBufRet.f32 %6676, 2
  %6678 = fmul fast float %6677, %6675
  %6679 = fadd fast float %6678, %6563
  %6680 = extractvalue %dx.types.CBufRet.f32 %6676, 3
  %6681 = fmul fast float %6680, %6631
  %6682 = extractvalue %dx.types.CBufRet.f32 %6676, 0
  %6683 = fmul fast float %6682, %6675
  %6684 = add nsw i32 %6629, 1
  %6685 = extractvalue %dx.types.CBufRet.f32 %6676, 1
  %6686 = fmul fast float %6685, %6631
  %6687 = fmul fast float %6682, 2.000000e+00
  %6688 = fdiv fast float %6619, %6687
  %6689 = fdiv fast float %6620, %6687
  br label %6738

; <label>:6690                                    ; preds = %6659
  %6691 = fadd fast float %6673, -5.000000e-01
  %6692 = call float @dx.op.unary.f32(i32 6, float %6691)  ; FAbs(value)
  %6693 = fadd fast float %6672, -5.000000e-01
  %6694 = call float @dx.op.unary.f32(i32 6, float %6693)  ; FAbs(value)
  %6695 = call float @dx.op.binary.f32(i32 35, float %6694, float %6692)  ; FMax(a,b)
  %6696 = fcmp fast olt float %6695, %6635
  %6697 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %6698 = extractvalue %dx.types.CBufRet.f32 %6697, 2
  %6699 = fmul fast float %6698, %6555
  %6700 = fmul fast float %6698, %6559
  %6701 = extractvalue %dx.types.CBufRet.f32 %6697, 0
  %6702 = extractvalue %dx.types.CBufRet.f32 %6697, 1
  %6703 = fadd fast float %6699, %6701
  %6704 = fadd fast float %6700, %6702
  br i1 %6696, label %6705, label %6721

; <label>:6705                                    ; preds = %6690
  %6706 = extractvalue %dx.types.CBufRet.f32 %6564, 2
  %6707 = extractvalue %dx.types.CBufRet.f32 %6632, 0
  %6708 = fmul fast float %6707, %6706
  %6709 = fadd fast float %6708, %6563
  %6710 = extractvalue %dx.types.CBufRet.f32 %6632, 1
  %6711 = fmul fast float %6710, %6631
  %6712 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6713 = extractvalue %dx.types.CBufRet.f32 %6712, 2
  %6714 = fmul fast float %6713, %6706
  %6715 = add nsw i32 %6629, 2
  %6716 = extractvalue %dx.types.CBufRet.f32 %6712, 3
  %6717 = fmul fast float %6716, %6631
  %6718 = fmul fast float %6713, 2.000000e+00
  %6719 = fdiv fast float %6619, %6718
  %6720 = fdiv fast float %6620, %6718
  br label %6738

; <label>:6721                                    ; preds = %6690
  %6722 = fadd fast float %6704, -5.000000e-01
  %6723 = call float @dx.op.unary.f32(i32 6, float %6722)  ; FAbs(value)
  %6724 = fadd fast float %6703, -5.000000e-01
  %6725 = call float @dx.op.unary.f32(i32 6, float %6724)  ; FAbs(value)
  %6726 = call float @dx.op.binary.f32(i32 35, float %6725, float %6723)  ; FMax(a,b)
  %6727 = fcmp fast olt float %6726, %6635
  br i1 %6727, label %6728, label %6954

; <label>:6728                                    ; preds = %6721
  %6729 = extractvalue %dx.types.CBufRet.f32 %6564, 2
  %6730 = extractvalue %dx.types.CBufRet.f32 %6632, 0
  %6731 = fmul fast float %6730, %6729
  %6732 = add nsw i32 %6629, 3
  %6733 = extractvalue %dx.types.CBufRet.f32 %6632, 1
  %6734 = fmul fast float %6733, %6631
  %6735 = fmul fast float %6730, 2.000000e+00
  %6736 = fdiv fast float %6619, %6735
  %6737 = fdiv fast float %6620, %6735
  br label %6738

; <label>:6738                                    ; preds = %6728, %6705, %6674, %6650
  %6739 = phi float [ %6555, %6650 ], [ %6648, %6674 ], [ %6672, %6705 ], [ %6703, %6728 ]
  %6740 = phi float [ %6559, %6650 ], [ %6649, %6674 ], [ %6673, %6705 ], [ %6704, %6728 ]
  %6741 = phi float [ %6619, %6650 ], [ %6688, %6674 ], [ %6719, %6705 ], [ %6736, %6728 ]
  %6742 = phi float [ %6620, %6650 ], [ %6689, %6674 ], [ %6720, %6705 ], [ %6737, %6728 ]
  %6743 = phi float [ %6658, %6650 ], [ %6563, %6674 ], [ %6563, %6705 ], [ %6563, %6728 ]
  %6744 = phi i32 [ %6629, %6650 ], [ %6684, %6674 ], [ %6715, %6705 ], [ %6732, %6728 ]
  %6745 = phi float [ %6631, %6650 ], [ %6686, %6674 ], [ %6717, %6705 ], [ %6734, %6728 ]
  %6746 = phi float [ %6651, %6650 ], [ %6683, %6674 ], [ %6714, %6705 ], [ %6731, %6728 ]
  %6747 = phi float [ %6648, %6650 ], [ %6672, %6674 ], [ %6703, %6705 ], [ 0.000000e+00, %6728 ]
  %6748 = phi float [ %6649, %6650 ], [ %6673, %6674 ], [ %6704, %6705 ], [ 0.000000e+00, %6728 ]
  %6749 = phi float [ %6655, %6650 ], [ %6679, %6674 ], [ %6709, %6705 ], [ 0.000000e+00, %6728 ]
  %6750 = phi float [ %6657, %6650 ], [ %6681, %6674 ], [ %6711, %6705 ], [ 0.000000e+00, %6728 ]
  %6751 = call float @dx.op.unary.f32(i32 7, float %6627)  ; Saturate(value)
  %6752 = fmul fast float %6751, %6751
  %6753 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6754 = extractvalue %dx.types.CBufRet.f32 %6753, 1
  %6755 = fmul fast float %6754, %6746
  %6756 = fsub fast float %6746, %6755
  %6757 = fmul fast float %6752, %6756
  %6758 = fadd fast float %6757, %6755
  %6759 = call float @dx.op.dot3.f32(i32 55, float %6741, float %6742, float %6621, float %6741, float %6742, float %6621)  ; Dot3(ax,ay,az,bx,by,bz)
  %6760 = fcmp fast olt float %6759, 0x3EB0C6F7A0000000
  br i1 %6760, label %6766, label %6761

; <label>:6761                                    ; preds = %6738
  %6762 = call float @dx.op.unary.f32(i32 25, float %6759)  ; Rsqrt(value)
  %6763 = fmul fast float %6762, %6741
  %6764 = fmul fast float %6762, %6742
  %6765 = fmul fast float %6762, %6621
  br label %6766

; <label>:6766                                    ; preds = %6761, %6738
  %6767 = phi float [ %6763, %6761 ], [ 0.000000e+00, %6738 ]
  %6768 = phi float [ %6764, %6761 ], [ 0.000000e+00, %6738 ]
  %6769 = phi float [ %6765, %6761 ], [ 1.000000e+00, %6738 ]
  %6770 = call float @dx.op.unary.f32(i32 6, float %6769)  ; FAbs(value)
  %6771 = fdiv fast float %6767, %6770
  %6772 = fdiv fast float %6768, %6770
  %6773 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6774 = extractvalue %dx.types.CBufRet.f32 %6773, 3
  %6775 = fcmp fast ogt float %6774, 0.000000e+00
  br i1 %6775, label %6776, label %6871, !dx.controlflow.hints !96

; <label>:6776                                    ; preds = %6766
  %6777 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6778 = extractvalue %dx.types.CBufRet.f32 %6777, 3
  %6779 = extractvalue %dx.types.CBufRet.f32 %6777, 2
  %6780 = call float @dx.op.binary.f32(i32 35, float %6779, float %6778)  ; FMax(a,b)
  %6781 = fmul fast float %6780, 3.000000e+00
  %6782 = call float @dx.op.binary.f32(i32 35, float %6745, float %6781)  ; FMax(a,b)
  %6783 = call float @dx.op.binary.f32(i32 35, float %6750, float %6781)  ; FMax(a,b)
  br label %6786

; <label>:6784                                    ; preds = %6854
  %6785 = fcmp fast oeq float %6856, 3.000000e+00
  br i1 %6785, label %6954, label %6859

; <label>:6786                                    ; preds = %6854, %6776
  %6787 = phi float [ 0.000000e+00, %6776 ], [ %6855, %6854 ]
  %6788 = phi float [ 0.000000e+00, %6776 ], [ %6856, %6854 ]
  %6789 = phi i32 [ 0, %6776 ], [ %6857, %6854 ]
  %6790 = add nuw nsw i32 %6789, 40
  %6791 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 %6790)  ; CBufferLoadLegacy(handle,regIndex)
  %6792 = extractvalue %dx.types.CBufRet.f32 %6791, 0
  %6793 = extractvalue %dx.types.CBufRet.f32 %6791, 1
  %6794 = call float @dx.op.dot2.f32(i32 54, float %6792, float %6793, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %6795 = fmul fast float %6793, %6206
  %6796 = fmul fast float %6792, %6207
  %6797 = fsub fast float %6795, %6796
  %6798 = fmul fast float %6794, %6782
  %6799 = fmul fast float %6797, %6782
  %6800 = fadd fast float %6798, %6739
  %6801 = fadd fast float %6799, %6740
  %6802 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6803 = extractvalue %dx.types.CBufRet.f32 %6802, 0
  %6804 = extractvalue %dx.types.CBufRet.f32 %6802, 1
  %6805 = fmul fast float %6800, %6803
  %6806 = fmul fast float %6801, %6804
  %6807 = call float @dx.op.unary.f32(i32 27, float %6805)  ; Round_ni(value)
  %6808 = call float @dx.op.unary.f32(i32 27, float %6806)  ; Round_ni(value)
  %6809 = fadd fast float %6807, 5.000000e-01
  %6810 = fadd fast float %6808, 5.000000e-01
  %6811 = extractvalue %dx.types.CBufRet.f32 %6802, 2
  %6812 = extractvalue %dx.types.CBufRet.f32 %6802, 3
  %6813 = fmul fast float %6811, %6809
  %6814 = fmul fast float %6812, %6810
  %6815 = fsub fast float %6813, %6739
  %6816 = fsub fast float %6814, %6740
  %6817 = call float @dx.op.dot2.f32(i32 54, float %6771, float %6772, float %6815, float %6816)  ; Dot2(ax,ay,bx,by)
  %6818 = fsub fast float -0.000000e+00, %6817
  %6819 = call float @dx.op.binary.f32(i32 35, float %6818, float 0.000000e+00)  ; FMax(a,b)
  %6820 = fadd fast float %6819, %6743
  %6821 = fadd fast float %6801, -5.000000e-01
  %6822 = call float @dx.op.unary.f32(i32 6, float %6821)  ; FAbs(value)
  %6823 = fadd fast float %6800, -5.000000e-01
  %6824 = call float @dx.op.unary.f32(i32 6, float %6823)  ; FAbs(value)
  %6825 = call float @dx.op.binary.f32(i32 35, float %6824, float %6822)  ; FMax(a,b)
  %6826 = fcmp fast ogt float %6825, 5.000000e-01
  br i1 %6826, label %6827, label %6835

; <label>:6827                                    ; preds = %6786
  %6828 = icmp eq i32 %6744, 3
  br i1 %6828, label %6854, label %6829

; <label>:6829                                    ; preds = %6827
  %6830 = add nsw i32 %6744, 1
  %6831 = fmul fast float %6794, %6783
  %6832 = fmul fast float %6797, %6783
  %6833 = fadd fast float %6831, %6747
  %6834 = fadd fast float %6832, %6748
  br label %6835

; <label>:6835                                    ; preds = %6829, %6786
  %6836 = phi i32 [ %6830, %6829 ], [ %6744, %6786 ]
  %6837 = phi float [ %6833, %6829 ], [ %6800, %6786 ]
  %6838 = phi float [ %6834, %6829 ], [ %6801, %6786 ]
  %6839 = uitofp i32 %6836 to float
  %6840 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6841 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6842 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6840, %dx.types.Handle %6841, float %6837, float %6838, float %6839, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6843 = extractvalue %dx.types.ResRet.f32 %6842, 0
  %6844 = fsub fast float %6820, %6843
  %6845 = fdiv fast float %6844, %6758
  %6846 = call float @dx.op.unary.f32(i32 21, float %6845)  ; Exp(value)
  %6847 = call float @dx.op.unary.f32(i32 7, float %6846)  ; Saturate(value)
  %6848 = fcmp fast oge float %6847, 1.000000e+00
  %6849 = select i1 %6848, float 0.000000e+00, float %6843
  %6850 = select i1 %6848, float 0.000000e+00, float 1.000000e+00
  %6851 = fsub fast float %6787, %6819
  %6852 = fadd fast float %6851, %6849
  %6853 = fadd fast float %6850, %6788
  br label %6854

; <label>:6854                                    ; preds = %6835, %6827
  %6855 = phi float [ %6852, %6835 ], [ %6787, %6827 ]
  %6856 = phi float [ %6853, %6835 ], [ %6788, %6827 ]
  %6857 = add nuw nsw i32 %6789, 1
  %6858 = icmp eq i32 %6857, 3
  br i1 %6858, label %6784, label %6786

; <label>:6859                                    ; preds = %6784
  %6860 = fcmp fast oeq float %6856, 0.000000e+00
  br i1 %6860, label %6954, label %6861

; <label>:6861                                    ; preds = %6859
  %6862 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6856)  ; FMax(a,b)
  %6863 = fdiv fast float %6855, %6862
  %6864 = fsub fast float %6863, %6743
  %6865 = fmul fast float %6774, %6864
  %6866 = fsub fast float 1.000000e+00, %6863
  %6867 = fdiv fast float %6865, %6866
  %6868 = call float @dx.op.unary.f32(i32 7, float %6867)  ; Saturate(value)
  %6869 = fmul fast float %6868, %6745
  %6870 = fmul fast float %6868, %6750
  br label %6871

; <label>:6871                                    ; preds = %6861, %6766
  %6872 = phi float [ %6869, %6861 ], [ %6745, %6766 ]
  %6873 = phi float [ %6870, %6861 ], [ %6750, %6766 ]
  %6874 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6875 = extractvalue %dx.types.CBufRet.f32 %6874, 3
  %6876 = extractvalue %dx.types.CBufRet.f32 %6874, 2
  %6877 = call float @dx.op.binary.f32(i32 35, float %6876, float %6875)  ; FMax(a,b)
  %6878 = fmul fast float %6877, 1.500000e+00
  %6879 = call float @dx.op.binary.f32(i32 35, float %6872, float %6878)  ; FMax(a,b)
  %6880 = call float @dx.op.binary.f32(i32 35, float %6873, float %6878)  ; FMax(a,b)
  br label %6881

; <label>:6881                                    ; preds = %6946, %6871
  %6882 = phi float [ 0.000000e+00, %6871 ], [ %6947, %6946 ]
  %6883 = phi i32 [ 0, %6871 ], [ %6949, %6946 ]
  %6884 = phi float [ 0.000000e+00, %6871 ], [ %6948, %6946 ]
  %6885 = add nuw nsw i32 %6883, 40
  %6886 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 %6885)  ; CBufferLoadLegacy(handle,regIndex)
  %6887 = extractvalue %dx.types.CBufRet.f32 %6886, 0
  %6888 = extractvalue %dx.types.CBufRet.f32 %6886, 1
  %6889 = call float @dx.op.dot2.f32(i32 54, float %6887, float %6888, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %6890 = fmul fast float %6888, %6206
  %6891 = fmul fast float %6887, %6207
  %6892 = fsub fast float %6890, %6891
  %6893 = fmul fast float %6889, %6879
  %6894 = fmul fast float %6892, %6879
  %6895 = fadd fast float %6893, %6739
  %6896 = fadd fast float %6894, %6740
  %6897 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6898 = extractvalue %dx.types.CBufRet.f32 %6897, 0
  %6899 = extractvalue %dx.types.CBufRet.f32 %6897, 1
  %6900 = fmul fast float %6895, %6898
  %6901 = fmul fast float %6896, %6899
  %6902 = call float @dx.op.unary.f32(i32 27, float %6900)  ; Round_ni(value)
  %6903 = call float @dx.op.unary.f32(i32 27, float %6901)  ; Round_ni(value)
  %6904 = fadd fast float %6902, 5.000000e-01
  %6905 = fadd fast float %6903, 5.000000e-01
  %6906 = extractvalue %dx.types.CBufRet.f32 %6897, 2
  %6907 = extractvalue %dx.types.CBufRet.f32 %6897, 3
  %6908 = fmul fast float %6906, %6904
  %6909 = fmul fast float %6907, %6905
  %6910 = fsub fast float %6908, %6739
  %6911 = fsub fast float %6909, %6740
  %6912 = call float @dx.op.dot2.f32(i32 54, float %6771, float %6772, float %6910, float %6911)  ; Dot2(ax,ay,bx,by)
  %6913 = fsub fast float -0.000000e+00, %6912
  %6914 = call float @dx.op.binary.f32(i32 35, float %6913, float 0.000000e+00)  ; FMax(a,b)
  %6915 = fadd fast float %6914, %6743
  %6916 = fadd fast float %6896, -5.000000e-01
  %6917 = call float @dx.op.unary.f32(i32 6, float %6916)  ; FAbs(value)
  %6918 = fadd fast float %6895, -5.000000e-01
  %6919 = call float @dx.op.unary.f32(i32 6, float %6918)  ; FAbs(value)
  %6920 = call float @dx.op.binary.f32(i32 35, float %6919, float %6917)  ; FMax(a,b)
  %6921 = fcmp fast ogt float %6920, 5.000000e-01
  br i1 %6921, label %6922, label %6930

; <label>:6922                                    ; preds = %6881
  %6923 = icmp eq i32 %6744, 3
  br i1 %6923, label %6946, label %6924

; <label>:6924                                    ; preds = %6922
  %6925 = add nsw i32 %6744, 1
  %6926 = fmul fast float %6889, %6880
  %6927 = fmul fast float %6892, %6880
  %6928 = fadd fast float %6926, %6747
  %6929 = fadd fast float %6927, %6748
  br label %6930

; <label>:6930                                    ; preds = %6924, %6881
  %6931 = phi i32 [ %6925, %6924 ], [ %6744, %6881 ]
  %6932 = phi float [ %6928, %6924 ], [ %6895, %6881 ]
  %6933 = phi float [ %6929, %6924 ], [ %6896, %6881 ]
  %6934 = phi float [ %6749, %6924 ], [ %6915, %6881 ]
  %6935 = fadd fast float %6884, 1.000000e+00
  %6936 = uitofp i32 %6931 to float
  %6937 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6938 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6939 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6937, %dx.types.Handle %6938, float %6932, float %6933, float %6936, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6940 = extractvalue %dx.types.ResRet.f32 %6939, 0
  %6941 = fsub fast float %6934, %6940
  %6942 = fdiv fast float %6941, %6758
  %6943 = call float @dx.op.unary.f32(i32 21, float %6942)  ; Exp(value)
  %6944 = call float @dx.op.unary.f32(i32 7, float %6943)  ; Saturate(value)
  %6945 = fadd fast float %6944, %6882
  br label %6946

; <label>:6946                                    ; preds = %6930, %6922
  %6947 = phi float [ %6945, %6930 ], [ %6882, %6922 ]
  %6948 = phi float [ %6935, %6930 ], [ %6884, %6922 ]
  %6949 = add nuw nsw i32 %6883, 1
  %6950 = icmp eq i32 %6949, 3
  br i1 %6950, label %6951, label %6881, !llvm.loop !97

; <label>:6951                                    ; preds = %6946
  %6952 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6948)  ; FMax(a,b)
  %6953 = fdiv fast float %6947, %6952
  br label %6954

; <label>:6954                                    ; preds = %6951, %6859, %6784, %6721
  %6955 = phi float [ 1.000000e+00, %6721 ], [ %6953, %6951 ], [ 1.000000e+00, %6859 ], [ 0.000000e+00, %6784 ]
  %6956 = extractvalue %dx.types.CBufRet.f32 %6401, 0
  %6957 = extractvalue %dx.types.CBufRet.f32 %6401, 1
  %6958 = extractvalue %dx.types.CBufRet.f32 %6401, 2
  %6959 = fmul fast float %6956, %6955
  %6960 = fmul fast float %6957, %6955
  %6961 = fmul fast float %6958, %6955
  %6962 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6963 = extractvalue %dx.types.CBufRet.i32 %6962, 0
  %6964 = icmp eq i32 %6963, -1
  br i1 %6964, label %7040, label %6965

; <label>:6965                                    ; preds = %6954
  %6966 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %6967 = extractvalue %dx.types.CBufRet.f32 %6966, 3
  %6968 = fcmp fast ogt float %6967, 0.000000e+00
  br i1 %6968, label %6969, label %7014, !dx.controlflow.hints !99

; <label>:6969                                    ; preds = %6965
  %6970 = extractvalue %dx.types.CBufRet.f32 %6966, 2
  %6971 = extractvalue %dx.types.CBufRet.f32 %6966, 1
  %6972 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6973 = extractvalue %dx.types.CBufRet.f32 %6972, 3
  %6974 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6975 = extractvalue %dx.types.CBufRet.f32 %6974, 3
  %6976 = fsub fast float %484, %6973
  %6977 = fsub fast float %486, %6975
  %6978 = call float @dx.op.dot2.f32(i32 54, float %6976, float %6977, float %6976, float %6977)  ; Dot2(ax,ay,bx,by)
  %6979 = fsub fast float %6978, %6971
  %6980 = fdiv fast float %6979, %6970
  %6981 = call float @dx.op.unary.f32(i32 7, float %6980)  ; Saturate(value)
  %6982 = fmul fast float %6967, %6981
  %6983 = fcmp fast olt float %6982, 1.000000e+00
  br i1 %6983, label %6984, label %7040

; <label>:6984                                    ; preds = %6969
  %6985 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6986 = extractvalue %dx.types.CBufRet.f32 %6985, 0
  %6987 = extractvalue %dx.types.CBufRet.f32 %6985, 1
  %6988 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6989 = extractvalue %dx.types.CBufRet.f32 %6988, 0
  %6990 = extractvalue %dx.types.CBufRet.f32 %6988, 1
  %6991 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %6992 = extractvalue %dx.types.CBufRet.f32 %6991, 0
  %6993 = extractvalue %dx.types.CBufRet.f32 %6991, 1
  %6994 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %6995 = extractvalue %dx.types.CBufRet.f32 %6994, 0
  %6996 = extractvalue %dx.types.CBufRet.f32 %6994, 1
  %6997 = fmul fast float %6986, %484
  %6998 = call float @dx.op.tertiary.f32(i32 46, float %485, float %6989, float %6997)  ; FMad(a,b,c)
  %6999 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6992, float %6998)  ; FMad(a,b,c)
  %7000 = fadd fast float %6999, %6995
  %7001 = fmul fast float %6987, %484
  %7002 = call float @dx.op.tertiary.f32(i32 46, float %485, float %6990, float %7001)  ; FMad(a,b,c)
  %7003 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6993, float %7002)  ; FMad(a,b,c)
  %7004 = fadd fast float %7003, %6996
  %7005 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %6963, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %7006 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7005, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %7007 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7008 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7006, %dx.types.Handle %7007, float %7000, float %7004, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7009 = extractvalue %dx.types.ResRet.f32 %7008, 0
  %7010 = fsub fast float 1.000000e+00, %7009
  %7011 = fmul fast float %7010, %6981
  %7012 = fmul fast float %7011, %6967
  %7013 = fadd fast float %7012, %7009
  br label %7040

; <label>:7014                                    ; preds = %6965
  %7015 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %7016 = extractvalue %dx.types.CBufRet.f32 %7015, 0
  %7017 = extractvalue %dx.types.CBufRet.f32 %7015, 1
  %7018 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %7019 = extractvalue %dx.types.CBufRet.f32 %7018, 0
  %7020 = extractvalue %dx.types.CBufRet.f32 %7018, 1
  %7021 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %7022 = extractvalue %dx.types.CBufRet.f32 %7021, 0
  %7023 = extractvalue %dx.types.CBufRet.f32 %7021, 1
  %7024 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %7025 = extractvalue %dx.types.CBufRet.f32 %7024, 0
  %7026 = extractvalue %dx.types.CBufRet.f32 %7024, 1
  %7027 = fmul fast float %7016, %484
  %7028 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7019, float %7027)  ; FMad(a,b,c)
  %7029 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7022, float %7028)  ; FMad(a,b,c)
  %7030 = fadd fast float %7029, %7025
  %7031 = fmul fast float %7017, %484
  %7032 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7020, float %7031)  ; FMad(a,b,c)
  %7033 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7023, float %7032)  ; FMad(a,b,c)
  %7034 = fadd fast float %7033, %7026
  %7035 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %6963, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %7036 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %7035, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %7037 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7038 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7036, %dx.types.Handle %7037, float %7030, float %7034, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7039 = extractvalue %dx.types.ResRet.f32 %7038, 0
  br label %7040

; <label>:7040                                    ; preds = %7014, %6984, %6969, %6954
  %7041 = phi float [ %7039, %7014 ], [ 1.000000e+00, %6954 ], [ %7013, %6984 ], [ 1.000000e+00, %6969 ]
  %7042 = fmul fast float %6959, %7041
  %7043 = fmul fast float %6960, %7041
  %7044 = fmul fast float %6961, %7041
  %7045 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %7046 = extractvalue %dx.types.CBufRet.i32 %7045, 3
  %7047 = icmp eq i32 %7046, 0
  br i1 %7047, label %7115, label %7048

; <label>:7048                                    ; preds = %7040
  %7049 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %7050 = extractvalue %dx.types.CBufRet.f32 %7049, 3
  %7051 = fadd fast float %7050, %485
  %7052 = fmul fast float %484, 0x3F50624DE0000000
  %7053 = fmul fast float %486, 0x3F50624DE0000000
  %7054 = fmul fast float %7051, 0x3F50624DE0000000
  %7055 = fmul fast float %7052, %7052
  %7056 = fmul fast float %7053, %7053
  %7057 = fadd fast float %7056, %7055
  %7058 = fmul fast float %7054, %7054
  %7059 = fadd fast float %7057, %7058
  %7060 = call float @dx.op.unary.f32(i32 24, float %7059)  ; Sqrt(value)
  %7061 = fdiv fast float %7052, %7060
  %7062 = fdiv fast float %7053, %7060
  %7063 = fdiv fast float %7054, %7060
  %7064 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %7065 = extractvalue %dx.types.CBufRet.f32 %7064, 0
  %7066 = extractvalue %dx.types.CBufRet.f32 %7064, 1
  %7067 = extractvalue %dx.types.CBufRet.f32 %7064, 2
  %7068 = call float @dx.op.dot3.f32(i32 55, float %7065, float %7067, float %7066, float %7061, float %7062, float %7063)  ; Dot3(ax,ay,az,bx,by,bz)
  %7069 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %7070 = extractvalue %dx.types.CBufRet.f32 %7069, 3
  %7071 = fmul fast float %7070, 0x3F50624DE0000000
  %7072 = fmul fast float %7050, 0x3F50624DE0000000
  %7073 = fmul fast float %7071, %7071
  %7074 = fmul fast float %7072, %7072
  %7075 = fsub fast float %7073, %7074
  %7076 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7075)  ; FMax(a,b)
  %7077 = call float @dx.op.unary.f32(i32 24, float %7076)  ; Sqrt(value)
  %7078 = fmul fast float %7060, %7060
  %7079 = fsub fast float %7078, %7074
  %7080 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7079)  ; FMax(a,b)
  %7081 = call float @dx.op.unary.f32(i32 24, float %7080)  ; Sqrt(value)
  %7082 = fmul fast float %7068, %7068
  %7083 = fadd fast float %7082, -1.000000e+00
  %7084 = fmul fast float %7078, %7083
  %7085 = fadd fast float %7073, %7084
  %7086 = fmul fast float %7068, %7060
  %7087 = call float @dx.op.unary.f32(i32 24, float %7085)  ; Sqrt(value)
  %7088 = fsub fast float %7087, %7086
  %7089 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7088)  ; FMax(a,b)
  %7090 = fsub fast float %7071, %7060
  %7091 = fsub fast float %7089, %7090
  %7092 = fsub fast float %7077, %7090
  %7093 = fadd fast float %7092, %7081
  %7094 = fdiv fast float %7091, %7093
  %7095 = fcmp fast ogt float %7094, 1.000000e+00
  br i1 %7095, label %7115, label %7096

; <label>:7096                                    ; preds = %7048
  %7097 = fdiv fast float %7081, %7077
  %7098 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %7099 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7100 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7098, %dx.types.Handle %7099, float %7094, float %7097, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7101 = extractvalue %dx.types.ResRet.f32 %7100, 0
  %7102 = extractvalue %dx.types.ResRet.f32 %7100, 1
  %7103 = extractvalue %dx.types.ResRet.f32 %7100, 2
  %7104 = extractvalue %dx.types.CBufRet.f32 %7069, 1
  %7105 = fmul fast float %7104, %7101
  %7106 = fmul fast float %7104, %7102
  %7107 = fmul fast float %7104, %7103
  %7108 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %7109 = extractvalue %dx.types.CBufRet.f32 %7108, 0
  %7110 = extractvalue %dx.types.CBufRet.f32 %7108, 1
  %7111 = extractvalue %dx.types.CBufRet.f32 %7108, 2
  %7112 = fadd fast float %7105, %7109
  %7113 = fadd fast float %7106, %7110
  %7114 = fadd fast float %7107, %7111
  br label %7115

; <label>:7115                                    ; preds = %7096, %7048, %7040
  %7116 = phi float [ 1.000000e+00, %7040 ], [ %7112, %7096 ], [ 0.000000e+00, %7048 ]
  %7117 = phi float [ 1.000000e+00, %7040 ], [ %7113, %7096 ], [ 0.000000e+00, %7048 ]
  %7118 = phi float [ 1.000000e+00, %7040 ], [ %7114, %7096 ], [ 0.000000e+00, %7048 ]
  %7119 = fmul fast float %6526, %6378
  %7120 = fmul fast float %6526, %6380
  %7121 = fmul fast float %6526, %6382
  %7122 = fadd fast float %7119, %6525
  %7123 = fadd fast float %7120, %6525
  %7124 = fadd fast float %7121, %6525
  %7125 = fmul fast float %6527, %6371
  %7126 = fmul fast float %6527, %6372
  %7127 = fmul fast float %6527, %6373
  %7128 = fadd fast float %7122, %7125
  %7129 = fadd fast float %7123, %7126
  %7130 = fadd fast float %7124, %7127
  %7131 = fmul fast float %7042, %7128
  %7132 = fmul fast float %7043, %7129
  %7133 = fmul fast float %7044, %7130
  %7134 = fmul fast float %7131, %7116
  %7135 = fmul fast float %7132, %7117
  %7136 = fmul fast float %7133, %7118
  %7137 = fmul fast float %6528, %6360
  %7138 = fmul fast float %6528, %6361
  %7139 = fmul fast float %6528, %6362
  %7140 = fsub fast float 1.000000e+00, %6360
  %7141 = fsub fast float 1.000000e+00, %6361
  %7142 = fsub fast float 1.000000e+00, %6362
  %7143 = fmul fast float %6529, %7140
  %7144 = fmul fast float %6529, %7141
  %7145 = fmul fast float %6529, %7142
  %7146 = fadd fast float %7143, %7137
  %7147 = fadd fast float %7144, %7138
  %7148 = fadd fast float %7145, %7139
  %7149 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %7150 = extractvalue %dx.types.CBufRet.f32 %7149, 0
  %7151 = fmul fast float %6392, %6360
  %7152 = fmul fast float %6392, %6361
  %7153 = fmul fast float %6392, %6362
  %7154 = fadd fast float %7151, 1.000000e+00
  %7155 = fadd fast float %7152, 1.000000e+00
  %7156 = fadd fast float %7153, 1.000000e+00
  %7157 = fmul fast float %7146, %7154
  %7158 = fmul fast float %7157, %7042
  %7159 = fmul fast float %7158, %7116
  %7160 = fmul fast float %7159, %7150
  %7161 = fmul fast float %7147, %7155
  %7162 = fmul fast float %7161, %7043
  %7163 = fmul fast float %7162, %7117
  %7164 = fmul fast float %7163, %7150
  %7165 = fmul fast float %7148, %7156
  %7166 = fmul fast float %7165, %7044
  %7167 = fmul fast float %7166, %7118
  %7168 = fmul fast float %7167, %7150
  br label %7169

; <label>:7169                                    ; preds = %7115, %6524, %6356
  %7170 = phi float [ 0.000000e+00, %6356 ], [ %7134, %7115 ], [ 0.000000e+00, %6524 ]
  %7171 = phi float [ 0.000000e+00, %6356 ], [ %7135, %7115 ], [ 0.000000e+00, %6524 ]
  %7172 = phi float [ 0.000000e+00, %6356 ], [ %7136, %7115 ], [ 0.000000e+00, %6524 ]
  %7173 = phi float [ 0.000000e+00, %6356 ], [ %7160, %7115 ], [ 0.000000e+00, %6524 ]
  %7174 = phi float [ 0.000000e+00, %6356 ], [ %7164, %7115 ], [ 0.000000e+00, %6524 ]
  %7175 = phi float [ 0.000000e+00, %6356 ], [ %7168, %7115 ], [ 0.000000e+00, %6524 ]
  %7176 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 4, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture3D<U32>
  %7177 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %7176, i32 0, i32 0, i32 0, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %7178 = extractvalue %dx.types.ResRet.i32 %7177, 0
  %7179 = and i32 %7178, 255
  %7180 = lshr i32 %7178, 6
  %7181 = and i32 %7180, 67108860
  %7182 = icmp eq i32 %7179, 0
  br i1 %7182, label %8576, label %7183

; <label>:7183                                    ; preds = %7169
  %7184 = and i32 %7178, 255
  br label %7185

; <label>:7185                                    ; preds = %8566, %7183
  %7186 = phi i32 [ %8573, %8566 ], [ 0, %7183 ]
  %7187 = phi float [ %8567, %8566 ], [ %7170, %7183 ]
  %7188 = phi float [ %8568, %8566 ], [ %7171, %7183 ]
  %7189 = phi float [ %8569, %8566 ], [ %7172, %7183 ]
  %7190 = phi float [ %8570, %8566 ], [ %7173, %7183 ]
  %7191 = phi float [ %8571, %8566 ], [ %7174, %7183 ]
  %7192 = phi float [ %8572, %8566 ], [ %7175, %7183 ]
  %7193 = shl i32 %7186, 2
  %7194 = add nuw nsw i32 %7193, %7181
  %7195 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %7196 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7195, i32 %7194, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7197 = extractvalue %dx.types.ResRet.i32 %7196, 0
  %7198 = call i32 @dx.op.waveActiveBit.i32(i32 120, i32 %7197, i8 1)  ; WaveActiveBit(value,op)
  %7199 = call i32 @dx.op.waveReadLaneFirst.i32(i32 118, i32 %7198)  ; WaveReadLaneFirst(value)
  %7200 = icmp eq i32 %7199, 0
  br i1 %7200, label %8566, label %7201

; <label>:7201                                    ; preds = %7185
  br label %7202

; <label>:7202                                    ; preds = %8557, %7201
  %7203 = phi i32 [ %7216, %8557 ], [ %7199, %7201 ]
  %7204 = phi float [ %8561, %8557 ], [ %7187, %7201 ]
  %7205 = phi float [ %8562, %8557 ], [ %7188, %7201 ]
  %7206 = phi float [ %8563, %8557 ], [ %7189, %7201 ]
  %7207 = phi float [ %8558, %8557 ], [ %7190, %7201 ]
  %7208 = phi float [ %8559, %8557 ], [ %7191, %7201 ]
  %7209 = phi float [ %8560, %8557 ], [ %7192, %7201 ]
  %7210 = call i32 @dx.op.unaryBits.i32(i32 32, i32 %7203)  ; FirstbitLo(value)
  %7211 = shl i32 %7186, 5
  %7212 = add i32 %7210, %7211
  %7213 = and i32 %7210, 31
  %7214 = shl i32 1, %7213
  %7215 = xor i32 %7214, -1
  %7216 = and i32 %7203, %7215
  %7217 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7218 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7219 = extractvalue %dx.types.ResRet.f32 %7218, 0
  %7220 = extractvalue %dx.types.ResRet.f32 %7218, 1
  %7221 = extractvalue %dx.types.ResRet.f32 %7218, 2
  %7222 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 12, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7223 = extractvalue %dx.types.ResRet.f32 %7222, 0
  %7224 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 16, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7225 = extractvalue %dx.types.ResRet.f32 %7224, 0
  %7226 = extractvalue %dx.types.ResRet.f32 %7224, 1
  %7227 = extractvalue %dx.types.ResRet.f32 %7224, 2
  %7228 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7229 = extractvalue %dx.types.ResRet.f32 %7228, 1
  %7230 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 48, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7231 = extractvalue %dx.types.ResRet.f32 %7230, 0
  %7232 = extractvalue %dx.types.ResRet.f32 %7230, 1
  %7233 = extractvalue %dx.types.ResRet.f32 %7230, 2
  %7234 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7235 = extractvalue %dx.types.ResRet.i32 %7234, 0
  %7236 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7237 = extractvalue %dx.types.ResRet.i32 %7236, 0
  %7238 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 72, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7239 = extractvalue %dx.types.ResRet.i32 %7238, 0
  %7240 = extractvalue %dx.types.ResRet.i32 %7238, 1
  %7241 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 80, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7242 = extractvalue %dx.types.ResRet.f32 %7241, 1
  %7243 = fsub fast float %7219, %484
  %7244 = fsub fast float %7220, %485
  %7245 = fsub fast float %7221, %486
  %7246 = call float @dx.op.dot3.f32(i32 55, float %7243, float %7244, float %7245, float %7243, float %7244, float %7245)  ; Dot3(ax,ay,az,bx,by,bz)
  %7247 = fmul fast float %7223, %7223
  %7248 = fcmp fast ogt float %7246, %7247
  br i1 %7248, label %8557, label %7249

; <label>:7249                                    ; preds = %7202
  %7250 = extractvalue %dx.types.ResRet.f32 %7241, 0
  %7251 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7252 = extractvalue %dx.types.ResRet.f32 %7251, 0
  %7253 = extractvalue %dx.types.ResRet.f32 %7228, 3
  %7254 = extractvalue %dx.types.ResRet.f32 %7228, 2
  %7255 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7217, i32 %7212, i32 28, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7256 = extractvalue %dx.types.ResRet.f32 %7255, 0
  %7257 = call float @dx.op.unary.f32(i32 25, float %7246)  ; Rsqrt(value)
  %7258 = fmul fast float %7257, %7246
  %7259 = fmul fast float %7257, %7243
  %7260 = fmul fast float %7257, %7244
  %7261 = fmul fast float %7257, %7245
  %7262 = bitcast float %7252 to i32
  %7263 = and i32 %7262, 65535
  %7264 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7263)  ; LegacyF16ToF32(value)
  %7265 = lshr i32 %7262, 16
  %7266 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7265)  ; LegacyF16ToF32(value)
  %7267 = call float @dx.op.binary.f32(i32 35, float %7258, float %7242)  ; FMax(a,b)
  %7268 = fsub fast float %7267, %7242
  %7269 = fsub fast float %7223, %7242
  %7270 = fdiv fast float 1.000000e+00, %7269
  %7271 = fmul float %7270, %7268
  %7272 = fmul float %7271, %7271
  %7273 = fmul fast float %7272, %7272
  %7274 = fsub fast float 1.000000e+00, %7273
  %7275 = call float @dx.op.unary.f32(i32 7, float %7274)  ; Saturate(value)
  %7276 = fmul fast float %7268, %7266
  %7277 = fadd fast float %7276, %7264
  %7278 = fmul fast float %7277, %7268
  %7279 = fadd fast float %7278, %7250
  %7280 = fdiv fast float 1.000000e+00, %7279
  %7281 = fsub fast float -0.000000e+00, %7225
  %7282 = fsub fast float -0.000000e+00, %7226
  %7283 = fsub fast float -0.000000e+00, %7227
  %7284 = call float @dx.op.dot3.f32(i32 55, float %7281, float %7282, float %7283, float %7259, float %7260, float %7261)  ; Dot3(ax,ay,az,bx,by,bz)
  %7285 = fmul fast float %7284, %7253
  %7286 = fadd fast float %7285, %7254
  %7287 = call float @dx.op.unary.f32(i32 7, float %7286)  ; Saturate(value)
  %7288 = fdiv fast float %7287, %7256
  %7289 = call float @dx.op.unary.f32(i32 7, float %7288)  ; Saturate(value)
  %7290 = fmul fast float %7289, 2.000000e+00
  %7291 = fsub fast float 3.000000e+00, %7290
  %7292 = fmul float %7275, %7289
  %7293 = fmul float %7292, %7292
  %7294 = fmul fast float %7291, %7280
  %7295 = fmul fast float %7294, %7293
  %7296 = and i32 %7239, 255
  %7297 = and i32 %7239, 254
  %7298 = icmp ne i32 %7297, 12
  %7299 = icmp ne i32 %7296, 16
  %7300 = and i1 %7299, %7298
  %7301 = icmp ne i32 %7237, -1
  %7302 = and i1 %7301, %7300
  %7303 = fcmp fast ogt float %7295, 0.000000e+00
  %7304 = and i1 %7302, %7303
  br i1 %7304, label %7305, label %7314

; <label>:7305                                    ; preds = %7249
  %7306 = call float @dx.op.dot3.f32(i32 55, float %7259, float %7260, float %7261, float %7225, float %7226, float %7227)  ; Dot3(ax,ay,az,bx,by,bz)
  %7307 = fmul fast float %7306, 5.000000e-01
  %7308 = fadd fast float %7307, 5.000000e-01
  %7309 = uitofp i32 %7237 to float
  %7310 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 6, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture1DArray<F32>
  %7311 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7312 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7310, %dx.types.Handle %7311, float %7308, float %7309, float undef, float undef, i32 0, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7313 = extractvalue %dx.types.ResRet.f32 %7312, 0
  br label %7314

; <label>:7314                                    ; preds = %7305, %7249
  %7315 = phi float [ %7313, %7305 ], [ 1.000000e+00, %7249 ]
  %7316 = fmul fast float %7315, %7295
  %7317 = call float @dx.op.binary.f32(i32 35, float %7229, float %6383)  ; FMax(a,b)
  %7318 = icmp ugt i32 %7240, 65535
  %7319 = call float @dx.op.dot3.f32(i32 55, float %5872, float %5875, float %5878, float %7259, float %7260, float %7261)  ; Dot3(ax,ay,az,bx,by,bz)
  %7320 = select i1 %7318, float %5913, float 0.000000e+00
  %7321 = fcmp fast ogt float %7316, 0.000000e+00
  br i1 %7321, label %7322, label %7437

; <label>:7322                                    ; preds = %7314
  %7323 = fcmp fast ogt float %7320, 0.000000e+00
  %7324 = fcmp fast ogt float %7319, 0.000000e+00
  %7325 = or i1 %7323, %7324
  br i1 %7325, label %7326, label %7437

; <label>:7326                                    ; preds = %7322
  %7327 = fcmp fast ole float %7319, 0.000000e+00
  %7328 = fcmp fast oeq float %7320, 0.000000e+00
  %7329 = and i1 %7328, %7327
  br i1 %7329, label %7399, label %7330

; <label>:7330                                    ; preds = %7326
  %7331 = call float @dx.op.dot3.f32(i32 55, float %7259, float %7260, float %7261, float %4578, float %4579, float %4580)  ; Dot3(ax,ay,az,bx,by,bz)
  %7332 = fmul fast float %7331, 2.000000e+00
  %7333 = fadd fast float %7332, 2.000000e+00
  %7334 = call float @dx.op.unary.f32(i32 25, float %7333)  ; Rsqrt(value)
  %7335 = call float @dx.op.unary.f32(i32 7, float %7319)  ; Saturate(value)
  %7336 = fadd fast float %7335, %6375
  %7337 = fmul fast float %7336, %7334
  %7338 = fmul fast float %7334, 5.000000e-01
  %7339 = fmul fast float %7338, %7333
  %7340 = call float @dx.op.binary.f32(i32 35, float %6375, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %7341 = call float @dx.op.unary.f32(i32 7, float %7340)  ; Saturate(value)
  %7342 = fsub fast float 1.000000e+00, %7339
  %7343 = call float @dx.op.unary.f32(i32 7, float %7342)  ; Saturate(value)
  %7344 = fmul fast float %7317, %7317
  %7345 = fadd fast float %7341, %7319
  %7346 = fmul fast float %7319, 2.000000e+00
  %7347 = fmul fast float %7346, %7341
  %7348 = fsub fast float %7345, %7347
  %7349 = fmul fast float %7348, %7317
  %7350 = fadd fast float %7349, %7347
  %7351 = fadd fast float %7344, -1.000000e+00
  %7352 = fmul fast float %7337, %7337
  %7353 = fmul fast float %7352, %7351
  %7354 = fadd fast float %7353, 1.000000e+00
  %7355 = fmul fast float %7354, %7354
  %7356 = fmul fast float %7355, 2.000000e+00
  %7357 = fmul fast float %7356, %7350
  %7358 = fdiv fast float 1.000000e+00, %7357
  %7359 = fmul fast float %7319, %7344
  %7360 = fmul fast float %7359, %7358
  %7361 = fcmp fast ogt float %7341, 0.000000e+00
  %7362 = select i1 %7361, float %7360, float 0.000000e+00
  %7363 = fmul float %7343, %7343
  %7364 = fmul float %7363, %7363
  %7365 = fmul fast float %7364, %7343
  %7366 = fmul fast float %7365, %7362
  %7367 = select i1 %7327, float 0.000000e+00, float %7362
  %7368 = select i1 %7327, float 0.000000e+00, float %7366
  %7369 = fmul fast float %7331, 5.000000e-01
  %7370 = fadd fast float %7369, 5.000000e-01
  %7371 = fmul fast float %7331, 0x3FC99999A0000000
  %7372 = fsub fast float 0x3FE6666660000000, %7371
  %7373 = fmul fast float %7370, %7372
  %7374 = fdiv fast float 5.000000e-01, %7337
  %7375 = fadd fast float %7374, 1.000000e+00
  %7376 = fmul fast float %7373, %7375
  %7377 = fsub fast float 1.000000e+00, %7319
  %7378 = call float @dx.op.unary.f32(i32 7, float %7377)  ; Saturate(value)
  %7379 = fmul float %7378, %7378
  %7380 = fmul float %7379, %7379
  %7381 = fmul fast float %7380, %7378
  %7382 = fsub fast float 1.000000e+00, %7381
  %7383 = fmul fast float %7382, 0x3FF0CCCCC0000000
  %7384 = fsub fast float 1.000000e+00, %7341
  %7385 = call float @dx.op.unary.f32(i32 7, float %7384)  ; Saturate(value)
  %7386 = fmul float %7385, %7385
  %7387 = fmul float %7386, %7386
  %7388 = fmul fast float %7387, %7385
  %7389 = fsub fast float 1.000000e+00, %7388
  %7390 = fmul fast float %7383, %7389
  %7391 = fsub fast float %7376, %7390
  %7392 = fmul fast float %7391, %7317
  %7393 = fadd fast float %7392, %7390
  %7394 = fmul fast float %7393, %7319
  %7395 = call float @dx.op.unary.f32(i32 7, float %7394)  ; Saturate(value)
  %7396 = fmul fast float %7317, 0x3FF23D70A0000000
  %7397 = fmul fast float %7396, %7319
  %7398 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7397)  ; FMax(a,b)
  br label %7399

; <label>:7399                                    ; preds = %7330, %7326
  %7400 = phi float [ %7395, %7330 ], [ 0.000000e+00, %7326 ]
  %7401 = phi float [ %7398, %7330 ], [ 0.000000e+00, %7326 ]
  %7402 = phi float [ %7367, %7330 ], [ 0.000000e+00, %7326 ]
  %7403 = phi float [ %7368, %7330 ], [ 0.000000e+00, %7326 ]
  %7404 = fsub fast float -0.000000e+00, %7259
  %7405 = fsub fast float -0.000000e+00, %7260
  %7406 = fsub fast float -0.000000e+00, %7261
  %7407 = call float @dx.op.dot3.f32(i32 55, float %4578, float %4579, float %4580, float %7404, float %7405, float %7406)  ; Dot3(ax,ay,az,bx,by,bz)
  %7408 = call float @dx.op.unary.f32(i32 7, float %7407)  ; Saturate(value)
  %7409 = call float @dx.op.unary.f32(i32 23, float %7408)  ; Log(value)
  %7410 = fmul fast float %7409, 6.000000e+00
  %7411 = call float @dx.op.unary.f32(i32 21, float %7410)  ; Exp(value)
  %7412 = fmul fast float %7400, %6367
  %7413 = fsub fast float 1.000000e+00, %7412
  %7414 = fmul fast float %6367, %6367
  %7415 = fsub fast float 1.000000e+00, %7414
  %7416 = fmul fast float %7415, 2.500000e-01
  %7417 = fmul fast float %7413, %7413
  %7418 = fdiv fast float %7416, %7417
  %7419 = fmul fast float %7411, %6369
  %7420 = fsub fast float 1.000000e+00, %7419
  %7421 = fmul fast float %6369, %6369
  %7422 = fsub fast float 1.000000e+00, %7421
  %7423 = fmul fast float %7422, 2.500000e-01
  %7424 = fmul fast float %7420, %7420
  %7425 = fdiv fast float %7423, %7424
  %7426 = fsub fast float %7418, %7400
  %7427 = fmul fast float %7426, %7320
  %7428 = fmul fast float %7401, %7320
  %7429 = fadd fast float %7427, %7400
  %7430 = fsub fast float %7401, %7428
  %7431 = fmul fast float %7429, %7316
  %7432 = fmul fast float %7430, %7316
  %7433 = fmul fast float %7316, %7320
  %7434 = fmul fast float %7433, %7425
  %7435 = fmul fast float %7402, %7316
  %7436 = fmul fast float %7403, %7316
  br label %7437

; <label>:7437                                    ; preds = %7399, %7322, %7314
  %7438 = phi float [ %7431, %7399 ], [ 0.000000e+00, %7314 ], [ 0.000000e+00, %7322 ]
  %7439 = phi float [ %7432, %7399 ], [ 0.000000e+00, %7314 ], [ 0.000000e+00, %7322 ]
  %7440 = phi float [ %7434, %7399 ], [ 0.000000e+00, %7314 ], [ 0.000000e+00, %7322 ]
  %7441 = phi float [ %7435, %7399 ], [ 0.000000e+00, %7314 ], [ 0.000000e+00, %7322 ]
  %7442 = phi float [ %7436, %7399 ], [ 0.000000e+00, %7314 ], [ 0.000000e+00, %7322 ]
  %7443 = icmp ult i32 %7235, 256
  br i1 %7443, label %7444, label %8494, !dx.controlflow.hints !100

; <label>:7444                                    ; preds = %7437
  %7445 = icmp eq i32 %7296, 0
  br i1 %7445, label %7446, label %7536, !dx.controlflow.hints !101

; <label>:7446                                    ; preds = %7444
  %7447 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7448 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7449 = extractvalue %dx.types.ResRet.f32 %7448, 0
  %7450 = extractvalue %dx.types.ResRet.f32 %7448, 1
  %7451 = extractvalue %dx.types.ResRet.f32 %7448, 2
  %7452 = extractvalue %dx.types.ResRet.f32 %7448, 3
  %7453 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7454 = extractvalue %dx.types.ResRet.f32 %7453, 0
  %7455 = extractvalue %dx.types.ResRet.f32 %7453, 1
  %7456 = extractvalue %dx.types.ResRet.f32 %7453, 2
  %7457 = extractvalue %dx.types.ResRet.f32 %7453, 3
  %7458 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7459 = extractvalue %dx.types.ResRet.f32 %7458, 0
  %7460 = extractvalue %dx.types.ResRet.f32 %7458, 1
  %7461 = extractvalue %dx.types.ResRet.f32 %7458, 2
  %7462 = extractvalue %dx.types.ResRet.f32 %7458, 3
  %7463 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7464 = extractvalue %dx.types.ResRet.f32 %7463, 0
  %7465 = extractvalue %dx.types.ResRet.f32 %7463, 1
  %7466 = extractvalue %dx.types.ResRet.f32 %7463, 2
  %7467 = extractvalue %dx.types.ResRet.f32 %7463, 3
  %7468 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7469 = extractvalue %dx.types.ResRet.f32 %7468, 0
  %7470 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7471 = extractvalue %dx.types.ResRet.i32 %7470, 0
  %7472 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7447, i32 %7235, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7473 = extractvalue %dx.types.ResRet.f32 %7472, 0
  %7474 = fmul fast float %7449, %484
  %7475 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7454, float %7474)  ; FMad(a,b,c)
  %7476 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7459, float %7475)  ; FMad(a,b,c)
  %7477 = fadd fast float %7476, %7464
  %7478 = fmul fast float %7450, %484
  %7479 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7455, float %7478)  ; FMad(a,b,c)
  %7480 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7460, float %7479)  ; FMad(a,b,c)
  %7481 = fadd fast float %7480, %7465
  %7482 = fmul fast float %7451, %484
  %7483 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7456, float %7482)  ; FMad(a,b,c)
  %7484 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7461, float %7483)  ; FMad(a,b,c)
  %7485 = fadd fast float %7484, %7466
  %7486 = fmul fast float %7452, %484
  %7487 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7457, float %7486)  ; FMad(a,b,c)
  %7488 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7462, float %7487)  ; FMad(a,b,c)
  %7489 = fadd fast float %7488, %7467
  %7490 = fdiv fast float %7477, %7489
  %7491 = fdiv fast float %7481, %7489
  %7492 = fdiv fast float %7485, %7489
  %7493 = fmul fast float %7490, 2.000000e+00
  %7494 = fadd fast float %7493, -1.000000e+00
  %7495 = call float @dx.op.unary.f32(i32 6, float %7494)  ; FAbs(value)
  %7496 = fcmp fast ogt float %7495, 1.000000e+00
  br i1 %7496, label %8471, label %7497

; <label>:7497                                    ; preds = %7446
  %7498 = fmul fast float %7491, 2.000000e+00
  %7499 = fadd fast float %7498, -1.000000e+00
  %7500 = call float @dx.op.unary.f32(i32 6, float %7499)  ; FAbs(value)
  %7501 = fcmp fast ogt float %7500, 1.000000e+00
  %7502 = fcmp fast olt float %7489, 0.000000e+00
  %7503 = or i1 %7502, %7501
  %7504 = fcmp fast olt float %7492, 0.000000e+00
  %7505 = or i1 %7504, %7503
  br i1 %7505, label %8471, label %7506

; <label>:7506                                    ; preds = %7497
  br label %7509

; <label>:7507                                    ; preds = %7509
  %7508 = fmul fast float %7533, 0x3FD5555560000000
  br label %8471

; <label>:7509                                    ; preds = %7509, %7506
  %7510 = phi float [ %7533, %7509 ], [ 0.000000e+00, %7506 ]
  %7511 = phi i32 [ %7534, %7509 ], [ 0, %7506 ]
  %7512 = add nuw nsw i32 %7511, 40
  %7513 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 %7512)  ; CBufferLoadLegacy(handle,regIndex)
  %7514 = extractvalue %dx.types.CBufRet.f32 %7513, 0
  %7515 = extractvalue %dx.types.CBufRet.f32 %7513, 1
  %7516 = fmul fast float %7514, %7469
  %7517 = fmul fast float %7515, %7469
  %7518 = call float @dx.op.dot2.f32(i32 54, float %7516, float %7517, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %7519 = fmul fast float %7517, %6206
  %7520 = fmul fast float %7516, %6207
  %7521 = fadd fast float %7518, %7490
  %7522 = fsub fast float %7491, %7520
  %7523 = fadd fast float %7522, %7519
  %7524 = uitofp i32 %7471 to float
  %7525 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7526 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7527 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7525, %dx.types.Handle %7526, float %7521, float %7523, float %7524, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7528 = extractvalue %dx.types.ResRet.f32 %7527, 0
  %7529 = fsub fast float %7492, %7528
  %7530 = fdiv fast float %7529, %7473
  %7531 = call float @dx.op.unary.f32(i32 21, float %7530)  ; Exp(value)
  %7532 = call float @dx.op.unary.f32(i32 7, float %7531)  ; Saturate(value)
  %7533 = fadd fast float %7532, %7510
  %7534 = add nuw nsw i32 %7511, 1
  %7535 = icmp eq i32 %7534, 3
  br i1 %7535, label %7507, label %7509, !llvm.loop !102

; <label>:7536                                    ; preds = %7444
  %7537 = icmp eq i32 %7296, 1
  br i1 %7537, label %7538, label %7642

; <label>:7538                                    ; preds = %7536
  %7539 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7540 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7541 = extractvalue %dx.types.ResRet.f32 %7540, 0
  %7542 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7543 = extractvalue %dx.types.ResRet.f32 %7542, 1
  %7544 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7545 = extractvalue %dx.types.ResRet.f32 %7544, 0
  %7546 = extractvalue %dx.types.ResRet.f32 %7544, 1
  %7547 = extractvalue %dx.types.ResRet.f32 %7544, 2
  %7548 = extractvalue %dx.types.ResRet.f32 %7544, 3
  %7549 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7550 = extractvalue %dx.types.ResRet.f32 %7549, 2
  %7551 = extractvalue %dx.types.ResRet.f32 %7549, 3
  %7552 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7553 = extractvalue %dx.types.ResRet.f32 %7552, 0
  %7554 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7555 = extractvalue %dx.types.ResRet.i32 %7554, 0
  %7556 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7539, i32 %7235, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7557 = extractvalue %dx.types.ResRet.f32 %7556, 0
  %7558 = fsub fast float %484, %7219
  %7559 = fsub fast float %485, %7220
  %7560 = fsub fast float %486, %7221
  %7561 = call float @dx.op.unary.f32(i32 6, float %7560)  ; FAbs(value)
  %7562 = call float @dx.op.unary.f32(i32 6, float %7559)  ; FAbs(value)
  %7563 = call float @dx.op.unary.f32(i32 6, float %7558)  ; FAbs(value)
  %7564 = call float @dx.op.binary.f32(i32 35, float %7563, float %7562)  ; FMax(a,b)
  %7565 = call float @dx.op.binary.f32(i32 35, float %7564, float %7561)  ; FMax(a,b)
  %7566 = fcmp fast ult float %7561, %7563
  %7567 = fcmp fast ult float %7561, %7562
  %7568 = or i1 %7566, %7567
  br i1 %7568, label %7572, label %7569

; <label>:7569                                    ; preds = %7538
  %7570 = fcmp fast olt float %7560, 0.000000e+00
  %7571 = select i1 %7570, float 5.000000e+00, float 4.000000e+00
  br label %7580

; <label>:7572                                    ; preds = %7538
  %7573 = fcmp fast ult float %7562, %7563
  br i1 %7573, label %7577, label %7574

; <label>:7574                                    ; preds = %7572
  %7575 = fcmp fast olt float %7559, 0.000000e+00
  %7576 = select i1 %7575, float 3.000000e+00, float 2.000000e+00
  br label %7580

; <label>:7577                                    ; preds = %7572
  %7578 = fcmp fast olt float %7558, 0.000000e+00
  %7579 = select i1 %7578, float 1.000000e+00, float 0.000000e+00
  br label %7580

; <label>:7580                                    ; preds = %7577, %7574, %7569
  %7581 = phi float [ %7571, %7569 ], [ %7576, %7574 ], [ %7579, %7577 ]
  %7582 = fptosi float %7581 to i32
  %7583 = add nsw i32 %7582, %7555
  %7584 = ashr i32 %7582, 1
  %7585 = icmp eq i32 %7584, 0
  br i1 %7585, label %7590, label %7586

; <label>:7586                                    ; preds = %7580
  %7587 = icmp eq i32 %7584, 1
  %7588 = select i1 %7587, float %7558, float %7559
  %7589 = select i1 %7587, float %7560, float %7558
  br label %7590

; <label>:7590                                    ; preds = %7586, %7580
  %7591 = phi float [ %7588, %7586 ], [ %7560, %7580 ]
  %7592 = phi float [ %7589, %7586 ], [ %7559, %7580 ]
  %7593 = and i32 %7582, 1
  %7594 = icmp ne i32 %7593, 0
  %7595 = select i1 %7594, float %7592, float %7591
  %7596 = select i1 %7594, float %7591, float %7592
  %7597 = fsub fast float -0.000000e+00, %7565
  %7598 = fmul fast float %7595, %7541
  %7599 = fmul fast float %7545, %7597
  %7600 = fadd fast float %7598, %7599
  %7601 = fmul fast float %7596, %7543
  %7602 = fmul fast float %7546, %7597
  %7603 = fadd fast float %7601, %7602
  %7604 = fmul fast float %7547, %7597
  %7605 = fadd fast float %7604, %7550
  %7606 = fmul fast float %7548, %7597
  %7607 = fadd fast float %7606, %7551
  %7608 = fdiv fast float %7600, %7607
  %7609 = fdiv fast float %7603, %7607
  %7610 = fdiv fast float %7605, %7607
  %7611 = fcmp fast ogt float %7610, 1.000000e+00
  br i1 %7611, label %8471, label %7612, !dx.controlflow.hints !103

; <label>:7612                                    ; preds = %7590
  br label %7615

; <label>:7613                                    ; preds = %7615
  %7614 = fmul fast float %7639, 0x3FD5555560000000
  br label %8471

; <label>:7615                                    ; preds = %7615, %7612
  %7616 = phi float [ %7639, %7615 ], [ 0.000000e+00, %7612 ]
  %7617 = phi i32 [ %7640, %7615 ], [ 0, %7612 ]
  %7618 = add nuw nsw i32 %7617, 40
  %7619 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 %7618)  ; CBufferLoadLegacy(handle,regIndex)
  %7620 = extractvalue %dx.types.CBufRet.f32 %7619, 0
  %7621 = extractvalue %dx.types.CBufRet.f32 %7619, 1
  %7622 = fmul fast float %7620, %7553
  %7623 = fmul fast float %7621, %7553
  %7624 = call float @dx.op.dot2.f32(i32 54, float %7622, float %7623, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %7625 = fmul fast float %7623, %6206
  %7626 = fmul fast float %7622, %6207
  %7627 = fadd fast float %7624, %7608
  %7628 = fsub fast float %7609, %7626
  %7629 = fadd fast float %7628, %7625
  %7630 = uitofp i32 %7583 to float
  %7631 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7632 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7633 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7631, %dx.types.Handle %7632, float %7627, float %7629, float %7630, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7634 = extractvalue %dx.types.ResRet.f32 %7633, 0
  %7635 = fsub fast float %7610, %7634
  %7636 = fdiv fast float %7635, %7557
  %7637 = call float @dx.op.unary.f32(i32 21, float %7636)  ; Exp(value)
  %7638 = call float @dx.op.unary.f32(i32 7, float %7637)  ; Saturate(value)
  %7639 = fadd fast float %7638, %7616
  %7640 = add nuw nsw i32 %7617, 1
  %7641 = icmp eq i32 %7640, 3
  br i1 %7641, label %7613, label %7615, !llvm.loop !104

; <label>:7642                                    ; preds = %7536
  %7643 = icmp eq i32 %7296, 3
  br i1 %7643, label %7644, label %7794

; <label>:7644                                    ; preds = %7642
  %7645 = add i32 %7235, 1
  %7646 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7647 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7648 = extractvalue %dx.types.ResRet.f32 %7647, 0
  %7649 = extractvalue %dx.types.ResRet.f32 %7647, 1
  %7650 = extractvalue %dx.types.ResRet.f32 %7647, 2
  %7651 = extractvalue %dx.types.ResRet.f32 %7647, 3
  %7652 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7653 = extractvalue %dx.types.ResRet.f32 %7652, 0
  %7654 = extractvalue %dx.types.ResRet.f32 %7652, 1
  %7655 = extractvalue %dx.types.ResRet.f32 %7652, 2
  %7656 = extractvalue %dx.types.ResRet.f32 %7652, 3
  %7657 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7658 = extractvalue %dx.types.ResRet.f32 %7657, 0
  %7659 = extractvalue %dx.types.ResRet.f32 %7657, 1
  %7660 = extractvalue %dx.types.ResRet.f32 %7657, 2
  %7661 = extractvalue %dx.types.ResRet.f32 %7657, 3
  %7662 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7663 = extractvalue %dx.types.ResRet.f32 %7662, 0
  %7664 = extractvalue %dx.types.ResRet.f32 %7662, 1
  %7665 = extractvalue %dx.types.ResRet.f32 %7662, 2
  %7666 = extractvalue %dx.types.ResRet.f32 %7662, 3
  %7667 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7668 = extractvalue %dx.types.ResRet.f32 %7667, 0
  %7669 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7670 = extractvalue %dx.types.ResRet.i32 %7669, 0
  %7671 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7645, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7672 = extractvalue %dx.types.ResRet.f32 %7671, 0
  %7673 = fmul fast float %7648, %484
  %7674 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7653, float %7673)  ; FMad(a,b,c)
  %7675 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7658, float %7674)  ; FMad(a,b,c)
  %7676 = fadd fast float %7675, %7663
  %7677 = fmul fast float %7649, %484
  %7678 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7654, float %7677)  ; FMad(a,b,c)
  %7679 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7659, float %7678)  ; FMad(a,b,c)
  %7680 = fadd fast float %7679, %7664
  %7681 = fmul fast float %7650, %484
  %7682 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7655, float %7681)  ; FMad(a,b,c)
  %7683 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7660, float %7682)  ; FMad(a,b,c)
  %7684 = fadd fast float %7683, %7665
  %7685 = fmul fast float %7651, %484
  %7686 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7656, float %7685)  ; FMad(a,b,c)
  %7687 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7661, float %7686)  ; FMad(a,b,c)
  %7688 = fadd fast float %7687, %7666
  %7689 = fdiv fast float %7676, %7688
  %7690 = fdiv fast float %7680, %7688
  %7691 = fdiv fast float %7684, %7688
  %7692 = fmul fast float %7690, 2.000000e+00
  %7693 = fadd fast float %7692, -1.000000e+00
  %7694 = call float @dx.op.unary.f32(i32 6, float %7693)  ; FAbs(value)
  %7695 = fmul fast float %7689, 2.000000e+00
  %7696 = fadd fast float %7695, -1.000000e+00
  %7697 = call float @dx.op.unary.f32(i32 6, float %7696)  ; FAbs(value)
  %7698 = call float @dx.op.binary.f32(i32 35, float %7697, float %7694)  ; FMax(a,b)
  %7699 = fmul fast float %6207, %6206
  %7700 = call float @dx.op.unary.f32(i32 6, float %7699)  ; FAbs(value)
  %7701 = fmul fast float %7700, 0x3FC99999A0000000
  %7702 = fsub fast float 1.000000e+00, %7701
  %7703 = fcmp fast ogt float %7698, %7702
  br i1 %7703, label %7704, label %7746

; <label>:7704                                    ; preds = %7644
  %7705 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7706 = extractvalue %dx.types.ResRet.f32 %7705, 0
  %7707 = extractvalue %dx.types.ResRet.f32 %7705, 1
  %7708 = extractvalue %dx.types.ResRet.f32 %7705, 2
  %7709 = extractvalue %dx.types.ResRet.f32 %7705, 3
  %7710 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7711 = extractvalue %dx.types.ResRet.f32 %7710, 0
  %7712 = extractvalue %dx.types.ResRet.f32 %7710, 1
  %7713 = extractvalue %dx.types.ResRet.f32 %7710, 2
  %7714 = extractvalue %dx.types.ResRet.f32 %7710, 3
  %7715 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7716 = extractvalue %dx.types.ResRet.f32 %7715, 0
  %7717 = extractvalue %dx.types.ResRet.f32 %7715, 1
  %7718 = extractvalue %dx.types.ResRet.f32 %7715, 2
  %7719 = extractvalue %dx.types.ResRet.f32 %7715, 3
  %7720 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7646, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7721 = extractvalue %dx.types.ResRet.f32 %7720, 0
  %7722 = extractvalue %dx.types.ResRet.f32 %7720, 1
  %7723 = extractvalue %dx.types.ResRet.f32 %7720, 2
  %7724 = extractvalue %dx.types.ResRet.f32 %7720, 3
  %7725 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7646, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7726 = extractvalue %dx.types.ResRet.i32 %7725, 0
  %7727 = fmul fast float %7706, %484
  %7728 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7711, float %7727)  ; FMad(a,b,c)
  %7729 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7716, float %7728)  ; FMad(a,b,c)
  %7730 = fadd fast float %7729, %7721
  %7731 = fmul fast float %7707, %484
  %7732 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7712, float %7731)  ; FMad(a,b,c)
  %7733 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7717, float %7732)  ; FMad(a,b,c)
  %7734 = fadd fast float %7733, %7722
  %7735 = fmul fast float %7708, %484
  %7736 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7713, float %7735)  ; FMad(a,b,c)
  %7737 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7718, float %7736)  ; FMad(a,b,c)
  %7738 = fadd fast float %7737, %7723
  %7739 = fmul fast float %7709, %484
  %7740 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7714, float %7739)  ; FMad(a,b,c)
  %7741 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7719, float %7740)  ; FMad(a,b,c)
  %7742 = fadd fast float %7741, %7724
  %7743 = fdiv fast float %7730, %7742
  %7744 = fdiv fast float %7734, %7742
  %7745 = fdiv fast float %7738, %7742
  br label %7746

; <label>:7746                                    ; preds = %7704, %7644
  %7747 = phi i32 [ %7726, %7704 ], [ %7670, %7644 ]
  %7748 = phi float [ %7743, %7704 ], [ %7689, %7644 ]
  %7749 = phi float [ %7744, %7704 ], [ %7690, %7644 ]
  %7750 = phi float [ %7745, %7704 ], [ %7691, %7644 ]
  %7751 = phi float [ %7742, %7704 ], [ %7688, %7644 ]
  %7752 = fmul fast float %7749, 2.000000e+00
  %7753 = fadd fast float %7752, -1.000000e+00
  %7754 = call float @dx.op.unary.f32(i32 6, float %7753)  ; FAbs(value)
  %7755 = fmul fast float %7748, 2.000000e+00
  %7756 = fadd fast float %7755, -1.000000e+00
  %7757 = call float @dx.op.unary.f32(i32 6, float %7756)  ; FAbs(value)
  %7758 = call float @dx.op.binary.f32(i32 35, float %7757, float %7754)  ; FMax(a,b)
  %7759 = fcmp fast ogt float %7758, 1.000000e+00
  %7760 = fcmp fast olt float %7751, 0.000000e+00
  %7761 = or i1 %7760, %7759
  %7762 = fcmp fast olt float %7750, 0.000000e+00
  %7763 = or i1 %7762, %7761
  br i1 %7763, label %8471, label %7764

; <label>:7764                                    ; preds = %7746
  br label %7767

; <label>:7765                                    ; preds = %7767
  %7766 = fmul fast float %7791, 0x3FD5555560000000
  br label %8471

; <label>:7767                                    ; preds = %7767, %7764
  %7768 = phi float [ %7791, %7767 ], [ 0.000000e+00, %7764 ]
  %7769 = phi i32 [ %7792, %7767 ], [ 0, %7764 ]
  %7770 = add nuw nsw i32 %7769, 40
  %7771 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 %7770)  ; CBufferLoadLegacy(handle,regIndex)
  %7772 = extractvalue %dx.types.CBufRet.f32 %7771, 0
  %7773 = extractvalue %dx.types.CBufRet.f32 %7771, 1
  %7774 = fmul fast float %7772, %7668
  %7775 = fmul fast float %7773, %7668
  %7776 = call float @dx.op.dot2.f32(i32 54, float %7774, float %7775, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %7777 = fmul fast float %7775, %6206
  %7778 = fmul fast float %7774, %6207
  %7779 = fadd fast float %7776, %7748
  %7780 = fsub fast float %7749, %7778
  %7781 = fadd fast float %7780, %7777
  %7782 = uitofp i32 %7747 to float
  %7783 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7784 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7785 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7783, %dx.types.Handle %7784, float %7779, float %7781, float %7782, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7786 = extractvalue %dx.types.ResRet.f32 %7785, 0
  %7787 = fsub fast float %7750, %7786
  %7788 = fdiv fast float %7787, %7672
  %7789 = call float @dx.op.unary.f32(i32 21, float %7788)  ; Exp(value)
  %7790 = call float @dx.op.unary.f32(i32 7, float %7789)  ; Saturate(value)
  %7791 = fadd fast float %7790, %7768
  %7792 = add nuw nsw i32 %7769, 1
  %7793 = icmp eq i32 %7792, 3
  br i1 %7793, label %7765, label %7767, !llvm.loop !105

; <label>:7794                                    ; preds = %7642
  %7795 = icmp eq i32 %7296, 4
  br i1 %7795, label %7796, label %7877

; <label>:7796                                    ; preds = %7794
  %7797 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7798 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7799 = extractvalue %dx.types.ResRet.f32 %7798, 0
  %7800 = extractvalue %dx.types.ResRet.f32 %7798, 1
  %7801 = extractvalue %dx.types.ResRet.f32 %7798, 2
  %7802 = extractvalue %dx.types.ResRet.f32 %7798, 3
  %7803 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7804 = extractvalue %dx.types.ResRet.f32 %7803, 0
  %7805 = extractvalue %dx.types.ResRet.f32 %7803, 1
  %7806 = extractvalue %dx.types.ResRet.f32 %7803, 2
  %7807 = extractvalue %dx.types.ResRet.f32 %7803, 3
  %7808 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7809 = extractvalue %dx.types.ResRet.f32 %7808, 0
  %7810 = extractvalue %dx.types.ResRet.f32 %7808, 1
  %7811 = extractvalue %dx.types.ResRet.f32 %7808, 2
  %7812 = extractvalue %dx.types.ResRet.f32 %7808, 3
  %7813 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7814 = extractvalue %dx.types.ResRet.f32 %7813, 0
  %7815 = extractvalue %dx.types.ResRet.f32 %7813, 1
  %7816 = extractvalue %dx.types.ResRet.f32 %7813, 2
  %7817 = extractvalue %dx.types.ResRet.f32 %7813, 3
  %7818 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7819 = extractvalue %dx.types.ResRet.f32 %7818, 0
  %7820 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7821 = extractvalue %dx.types.ResRet.i32 %7820, 0
  %7822 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7797, i32 %7235, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7823 = extractvalue %dx.types.ResRet.f32 %7822, 0
  %7824 = fmul fast float %7799, %484
  %7825 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7804, float %7824)  ; FMad(a,b,c)
  %7826 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7809, float %7825)  ; FMad(a,b,c)
  %7827 = fadd fast float %7826, %7814
  %7828 = fmul fast float %7800, %484
  %7829 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7805, float %7828)  ; FMad(a,b,c)
  %7830 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7810, float %7829)  ; FMad(a,b,c)
  %7831 = fadd fast float %7830, %7815
  %7832 = fmul fast float %7801, %484
  %7833 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7806, float %7832)  ; FMad(a,b,c)
  %7834 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7811, float %7833)  ; FMad(a,b,c)
  %7835 = fadd fast float %7834, %7816
  %7836 = fmul fast float %7802, %484
  %7837 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7807, float %7836)  ; FMad(a,b,c)
  %7838 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7812, float %7837)  ; FMad(a,b,c)
  %7839 = fadd fast float %7838, %7817
  %7840 = fdiv fast float %7827, %7839
  %7841 = fdiv fast float %7831, %7839
  %7842 = fdiv fast float %7835, %7839
  %7843 = fmul fast float %7840, 2.000000e+00
  %7844 = fadd fast float %7843, -1.000000e+00
  %7845 = call float @dx.op.unary.f32(i32 6, float %7844)  ; FAbs(value)
  %7846 = fcmp fast ogt float %7845, 1.000000e+00
  br i1 %7846, label %8471, label %7847

; <label>:7847                                    ; preds = %7796
  %7848 = fmul fast float %7841, 2.000000e+00
  %7849 = fadd fast float %7848, -1.000000e+00
  %7850 = call float @dx.op.unary.f32(i32 6, float %7849)  ; FAbs(value)
  %7851 = fcmp fast ogt float %7850, 1.000000e+00
  %7852 = fcmp fast olt float %7839, 0.000000e+00
  %7853 = or i1 %7852, %7851
  %7854 = fcmp fast olt float %7842, 0.000000e+00
  %7855 = or i1 %7854, %7853
  br i1 %7855, label %8471, label %7856

; <label>:7856                                    ; preds = %7847
  %7857 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7858 = extractvalue %dx.types.CBufRet.f32 %7857, 0
  %7859 = extractvalue %dx.types.CBufRet.f32 %7857, 1
  %7860 = fmul fast float %7858, %7819
  %7861 = fmul fast float %7859, %7819
  %7862 = call float @dx.op.dot2.f32(i32 54, float %7860, float %7861, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %7863 = fmul fast float %7861, %6206
  %7864 = fmul fast float %7860, %6207
  %7865 = fadd fast float %7862, %7840
  %7866 = fsub fast float %7841, %7864
  %7867 = fadd fast float %7866, %7863
  %7868 = uitofp i32 %7821 to float
  %7869 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7870 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7871 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7869, %dx.types.Handle %7870, float %7865, float %7867, float %7868, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7872 = extractvalue %dx.types.ResRet.f32 %7871, 0
  %7873 = fsub fast float %7842, %7872
  %7874 = fdiv fast float %7873, %7823
  %7875 = call float @dx.op.unary.f32(i32 21, float %7874)  ; Exp(value)
  %7876 = call float @dx.op.unary.f32(i32 7, float %7875)  ; Saturate(value)
  br label %8471

; <label>:7877                                    ; preds = %7794
  %7878 = icmp eq i32 %7296, 5
  br i1 %7878, label %7879, label %7974

; <label>:7879                                    ; preds = %7877
  %7880 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7881 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7882 = extractvalue %dx.types.ResRet.f32 %7881, 0
  %7883 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7884 = extractvalue %dx.types.ResRet.f32 %7883, 1
  %7885 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7886 = extractvalue %dx.types.ResRet.f32 %7885, 0
  %7887 = extractvalue %dx.types.ResRet.f32 %7885, 1
  %7888 = extractvalue %dx.types.ResRet.f32 %7885, 2
  %7889 = extractvalue %dx.types.ResRet.f32 %7885, 3
  %7890 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7891 = extractvalue %dx.types.ResRet.f32 %7890, 2
  %7892 = extractvalue %dx.types.ResRet.f32 %7890, 3
  %7893 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7894 = extractvalue %dx.types.ResRet.f32 %7893, 0
  %7895 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7896 = extractvalue %dx.types.ResRet.i32 %7895, 0
  %7897 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7880, i32 %7235, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7898 = extractvalue %dx.types.ResRet.f32 %7897, 0
  %7899 = fsub fast float %484, %7219
  %7900 = fsub fast float %485, %7220
  %7901 = fsub fast float %486, %7221
  %7902 = call float @dx.op.unary.f32(i32 6, float %7901)  ; FAbs(value)
  %7903 = call float @dx.op.unary.f32(i32 6, float %7900)  ; FAbs(value)
  %7904 = call float @dx.op.unary.f32(i32 6, float %7899)  ; FAbs(value)
  %7905 = call float @dx.op.binary.f32(i32 35, float %7904, float %7903)  ; FMax(a,b)
  %7906 = call float @dx.op.binary.f32(i32 35, float %7905, float %7902)  ; FMax(a,b)
  %7907 = fcmp fast ult float %7902, %7904
  %7908 = fcmp fast ult float %7902, %7903
  %7909 = or i1 %7907, %7908
  br i1 %7909, label %7913, label %7910

; <label>:7910                                    ; preds = %7879
  %7911 = fcmp fast olt float %7901, 0.000000e+00
  %7912 = select i1 %7911, float 5.000000e+00, float 4.000000e+00
  br label %7921

; <label>:7913                                    ; preds = %7879
  %7914 = fcmp fast ult float %7903, %7904
  br i1 %7914, label %7918, label %7915

; <label>:7915                                    ; preds = %7913
  %7916 = fcmp fast olt float %7900, 0.000000e+00
  %7917 = select i1 %7916, float 3.000000e+00, float 2.000000e+00
  br label %7921

; <label>:7918                                    ; preds = %7913
  %7919 = fcmp fast olt float %7899, 0.000000e+00
  %7920 = select i1 %7919, float 1.000000e+00, float 0.000000e+00
  br label %7921

; <label>:7921                                    ; preds = %7918, %7915, %7910
  %7922 = phi float [ %7912, %7910 ], [ %7917, %7915 ], [ %7920, %7918 ]
  %7923 = fptosi float %7922 to i32
  %7924 = add nsw i32 %7923, %7896
  %7925 = ashr i32 %7923, 1
  %7926 = icmp eq i32 %7925, 0
  br i1 %7926, label %7931, label %7927

; <label>:7927                                    ; preds = %7921
  %7928 = icmp eq i32 %7925, 1
  %7929 = select i1 %7928, float %7899, float %7900
  %7930 = select i1 %7928, float %7901, float %7899
  br label %7931

; <label>:7931                                    ; preds = %7927, %7921
  %7932 = phi float [ %7929, %7927 ], [ %7901, %7921 ]
  %7933 = phi float [ %7930, %7927 ], [ %7900, %7921 ]
  %7934 = and i32 %7923, 1
  %7935 = icmp ne i32 %7934, 0
  %7936 = fsub fast float -0.000000e+00, %7906
  %7937 = fmul fast float %7888, %7936
  %7938 = fadd fast float %7937, %7891
  %7939 = fmul fast float %7889, %7936
  %7940 = fadd fast float %7939, %7892
  %7941 = fdiv fast float %7938, %7940
  %7942 = fcmp fast ogt float %7941, 1.000000e+00
  br i1 %7942, label %8471, label %7943, !dx.controlflow.hints !106

; <label>:7943                                    ; preds = %7931
  %7944 = select i1 %7935, float %7932, float %7933
  %7945 = fmul fast float %7944, %7884
  %7946 = fmul fast float %7887, %7936
  %7947 = fadd fast float %7945, %7946
  %7948 = fdiv fast float %7947, %7940
  %7949 = select i1 %7935, float %7933, float %7932
  %7950 = fmul fast float %7949, %7882
  %7951 = fmul fast float %7886, %7936
  %7952 = fadd fast float %7950, %7951
  %7953 = fdiv fast float %7952, %7940
  %7954 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7955 = extractvalue %dx.types.CBufRet.f32 %7954, 0
  %7956 = extractvalue %dx.types.CBufRet.f32 %7954, 1
  %7957 = fmul fast float %7955, %7894
  %7958 = fmul fast float %7956, %7894
  %7959 = call float @dx.op.dot2.f32(i32 54, float %7957, float %7958, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %7960 = fmul fast float %7958, %6206
  %7961 = fmul fast float %7957, %6207
  %7962 = fadd fast float %7959, %7953
  %7963 = fsub fast float %7948, %7961
  %7964 = fadd fast float %7963, %7960
  %7965 = uitofp i32 %7924 to float
  %7966 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7967 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7968 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7966, %dx.types.Handle %7967, float %7962, float %7964, float %7965, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7969 = extractvalue %dx.types.ResRet.f32 %7968, 0
  %7970 = fsub fast float %7941, %7969
  %7971 = fdiv fast float %7970, %7898
  %7972 = call float @dx.op.unary.f32(i32 21, float %7971)  ; Exp(value)
  %7973 = call float @dx.op.unary.f32(i32 7, float %7972)  ; Saturate(value)
  br label %8471

; <label>:7974                                    ; preds = %7877
  %7975 = icmp eq i32 %7296, 7
  br i1 %7975, label %7976, label %8117

; <label>:7976                                    ; preds = %7974
  %7977 = add i32 %7235, 1
  %7978 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7979 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7980 = extractvalue %dx.types.ResRet.f32 %7979, 0
  %7981 = extractvalue %dx.types.ResRet.f32 %7979, 1
  %7982 = extractvalue %dx.types.ResRet.f32 %7979, 2
  %7983 = extractvalue %dx.types.ResRet.f32 %7979, 3
  %7984 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7985 = extractvalue %dx.types.ResRet.f32 %7984, 0
  %7986 = extractvalue %dx.types.ResRet.f32 %7984, 1
  %7987 = extractvalue %dx.types.ResRet.f32 %7984, 2
  %7988 = extractvalue %dx.types.ResRet.f32 %7984, 3
  %7989 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7990 = extractvalue %dx.types.ResRet.f32 %7989, 0
  %7991 = extractvalue %dx.types.ResRet.f32 %7989, 1
  %7992 = extractvalue %dx.types.ResRet.f32 %7989, 2
  %7993 = extractvalue %dx.types.ResRet.f32 %7989, 3
  %7994 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7995 = extractvalue %dx.types.ResRet.f32 %7994, 0
  %7996 = extractvalue %dx.types.ResRet.f32 %7994, 1
  %7997 = extractvalue %dx.types.ResRet.f32 %7994, 2
  %7998 = extractvalue %dx.types.ResRet.f32 %7994, 3
  %7999 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8000 = extractvalue %dx.types.ResRet.f32 %7999, 0
  %8001 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8002 = extractvalue %dx.types.ResRet.i32 %8001, 0
  %8003 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7977, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8004 = extractvalue %dx.types.ResRet.f32 %8003, 0
  %8005 = fmul fast float %7980, %484
  %8006 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7985, float %8005)  ; FMad(a,b,c)
  %8007 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7990, float %8006)  ; FMad(a,b,c)
  %8008 = fadd fast float %8007, %7995
  %8009 = fmul fast float %7981, %484
  %8010 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7986, float %8009)  ; FMad(a,b,c)
  %8011 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7991, float %8010)  ; FMad(a,b,c)
  %8012 = fadd fast float %8011, %7996
  %8013 = fmul fast float %7982, %484
  %8014 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7987, float %8013)  ; FMad(a,b,c)
  %8015 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7992, float %8014)  ; FMad(a,b,c)
  %8016 = fadd fast float %8015, %7997
  %8017 = fmul fast float %7983, %484
  %8018 = call float @dx.op.tertiary.f32(i32 46, float %485, float %7988, float %8017)  ; FMad(a,b,c)
  %8019 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7993, float %8018)  ; FMad(a,b,c)
  %8020 = fadd fast float %8019, %7998
  %8021 = fdiv fast float %8008, %8020
  %8022 = fdiv fast float %8012, %8020
  %8023 = fdiv fast float %8016, %8020
  %8024 = fmul fast float %8022, 2.000000e+00
  %8025 = fadd fast float %8024, -1.000000e+00
  %8026 = call float @dx.op.unary.f32(i32 6, float %8025)  ; FAbs(value)
  %8027 = fmul fast float %8021, 2.000000e+00
  %8028 = fadd fast float %8027, -1.000000e+00
  %8029 = call float @dx.op.unary.f32(i32 6, float %8028)  ; FAbs(value)
  %8030 = call float @dx.op.binary.f32(i32 35, float %8029, float %8026)  ; FMax(a,b)
  %8031 = fmul fast float %6207, %6206
  %8032 = call float @dx.op.unary.f32(i32 6, float %8031)  ; FAbs(value)
  %8033 = fmul fast float %8032, 0x3FC99999A0000000
  %8034 = fsub fast float 1.000000e+00, %8033
  %8035 = fcmp fast ogt float %8030, %8034
  br i1 %8035, label %8036, label %8078

; <label>:8036                                    ; preds = %7976
  %8037 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8038 = extractvalue %dx.types.ResRet.f32 %8037, 0
  %8039 = extractvalue %dx.types.ResRet.f32 %8037, 1
  %8040 = extractvalue %dx.types.ResRet.f32 %8037, 2
  %8041 = extractvalue %dx.types.ResRet.f32 %8037, 3
  %8042 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8043 = extractvalue %dx.types.ResRet.f32 %8042, 0
  %8044 = extractvalue %dx.types.ResRet.f32 %8042, 1
  %8045 = extractvalue %dx.types.ResRet.f32 %8042, 2
  %8046 = extractvalue %dx.types.ResRet.f32 %8042, 3
  %8047 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8048 = extractvalue %dx.types.ResRet.f32 %8047, 0
  %8049 = extractvalue %dx.types.ResRet.f32 %8047, 1
  %8050 = extractvalue %dx.types.ResRet.f32 %8047, 2
  %8051 = extractvalue %dx.types.ResRet.f32 %8047, 3
  %8052 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7978, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8053 = extractvalue %dx.types.ResRet.f32 %8052, 0
  %8054 = extractvalue %dx.types.ResRet.f32 %8052, 1
  %8055 = extractvalue %dx.types.ResRet.f32 %8052, 2
  %8056 = extractvalue %dx.types.ResRet.f32 %8052, 3
  %8057 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7978, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8058 = extractvalue %dx.types.ResRet.i32 %8057, 0
  %8059 = fmul fast float %8038, %484
  %8060 = call float @dx.op.tertiary.f32(i32 46, float %485, float %8043, float %8059)  ; FMad(a,b,c)
  %8061 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8048, float %8060)  ; FMad(a,b,c)
  %8062 = fadd fast float %8061, %8053
  %8063 = fmul fast float %8039, %484
  %8064 = call float @dx.op.tertiary.f32(i32 46, float %485, float %8044, float %8063)  ; FMad(a,b,c)
  %8065 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8049, float %8064)  ; FMad(a,b,c)
  %8066 = fadd fast float %8065, %8054
  %8067 = fmul fast float %8040, %484
  %8068 = call float @dx.op.tertiary.f32(i32 46, float %485, float %8045, float %8067)  ; FMad(a,b,c)
  %8069 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8050, float %8068)  ; FMad(a,b,c)
  %8070 = fadd fast float %8069, %8055
  %8071 = fmul fast float %8041, %484
  %8072 = call float @dx.op.tertiary.f32(i32 46, float %485, float %8046, float %8071)  ; FMad(a,b,c)
  %8073 = call float @dx.op.tertiary.f32(i32 46, float %486, float %8051, float %8072)  ; FMad(a,b,c)
  %8074 = fadd fast float %8073, %8056
  %8075 = fdiv fast float %8062, %8074
  %8076 = fdiv fast float %8066, %8074
  %8077 = fdiv fast float %8070, %8074
  br label %8078

; <label>:8078                                    ; preds = %8036, %7976
  %8079 = phi float [ %8075, %8036 ], [ %8021, %7976 ]
  %8080 = phi float [ %8076, %8036 ], [ %8022, %7976 ]
  %8081 = phi float [ %8077, %8036 ], [ %8023, %7976 ]
  %8082 = phi float [ %8074, %8036 ], [ %8020, %7976 ]
  %8083 = phi i32 [ %8058, %8036 ], [ %8002, %7976 ]
  %8084 = fmul fast float %8080, 2.000000e+00
  %8085 = fadd fast float %8084, -1.000000e+00
  %8086 = call float @dx.op.unary.f32(i32 6, float %8085)  ; FAbs(value)
  %8087 = fmul fast float %8079, 2.000000e+00
  %8088 = fadd fast float %8087, -1.000000e+00
  %8089 = call float @dx.op.unary.f32(i32 6, float %8088)  ; FAbs(value)
  %8090 = call float @dx.op.binary.f32(i32 35, float %8089, float %8086)  ; FMax(a,b)
  %8091 = fcmp fast ogt float %8090, 1.000000e+00
  %8092 = fcmp fast olt float %8082, 0.000000e+00
  %8093 = or i1 %8092, %8091
  %8094 = fcmp fast olt float %8081, 0.000000e+00
  %8095 = or i1 %8094, %8093
  br i1 %8095, label %8471, label %8096

; <label>:8096                                    ; preds = %8078
  %8097 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8098 = extractvalue %dx.types.CBufRet.f32 %8097, 0
  %8099 = extractvalue %dx.types.CBufRet.f32 %8097, 1
  %8100 = fmul fast float %8098, %8000
  %8101 = fmul fast float %8099, %8000
  %8102 = call float @dx.op.dot2.f32(i32 54, float %8100, float %8101, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %8103 = fmul fast float %8101, %6206
  %8104 = fmul fast float %8100, %6207
  %8105 = fadd fast float %8102, %8079
  %8106 = fsub fast float %8080, %8104
  %8107 = fadd fast float %8106, %8103
  %8108 = uitofp i32 %8083 to float
  %8109 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8110 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8111 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8109, %dx.types.Handle %8110, float %8105, float %8107, float %8108, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8112 = extractvalue %dx.types.ResRet.f32 %8111, 0
  %8113 = fsub fast float %8081, %8112
  %8114 = fdiv fast float %8113, %8004
  %8115 = call float @dx.op.unary.f32(i32 21, float %8114)  ; Exp(value)
  %8116 = call float @dx.op.unary.f32(i32 7, float %8115)  ; Saturate(value)
  br label %8471

; <label>:8117                                    ; preds = %7974
  %8118 = icmp eq i32 %7296, 16
  br i1 %8118, label %8119, label %8263

; <label>:8119                                    ; preds = %8117
  %8120 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8121 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8122 = extractvalue %dx.types.ResRet.f32 %8121, 0
  %8123 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8124 = extractvalue %dx.types.ResRet.f32 %8123, 1
  %8125 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8126 = extractvalue %dx.types.ResRet.f32 %8125, 0
  %8127 = extractvalue %dx.types.ResRet.f32 %8125, 1
  %8128 = extractvalue %dx.types.ResRet.f32 %8125, 2
  %8129 = extractvalue %dx.types.ResRet.f32 %8125, 3
  %8130 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8131 = extractvalue %dx.types.ResRet.f32 %8130, 2
  %8132 = extractvalue %dx.types.ResRet.f32 %8130, 3
  %8133 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8134 = extractvalue %dx.types.ResRet.f32 %8133, 0
  %8135 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8136 = extractvalue %dx.types.ResRet.i32 %8135, 0
  %8137 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8120, i32 %7235, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8138 = extractvalue %dx.types.ResRet.f32 %8137, 0
  %8139 = fsub fast float %484, %7219
  %8140 = fsub fast float %485, %7220
  %8141 = fsub fast float %486, %7221
  %8142 = call float @dx.op.unary.f32(i32 6, float %8141)  ; FAbs(value)
  %8143 = call float @dx.op.unary.f32(i32 6, float %8140)  ; FAbs(value)
  %8144 = call float @dx.op.unary.f32(i32 6, float %8139)  ; FAbs(value)
  %8145 = call float @dx.op.binary.f32(i32 35, float %8144, float %8143)  ; FMax(a,b)
  %8146 = call float @dx.op.binary.f32(i32 35, float %8145, float %8142)  ; FMax(a,b)
  %8147 = fcmp fast ult float %8142, %8144
  %8148 = fcmp fast ult float %8142, %8143
  %8149 = or i1 %8147, %8148
  br i1 %8149, label %8153, label %8150

; <label>:8150                                    ; preds = %8119
  %8151 = fcmp fast olt float %8141, 0.000000e+00
  %8152 = select i1 %8151, float 5.000000e+00, float 4.000000e+00
  br label %8161

; <label>:8153                                    ; preds = %8119
  %8154 = fcmp fast ult float %8143, %8144
  br i1 %8154, label %8158, label %8155

; <label>:8155                                    ; preds = %8153
  %8156 = fcmp fast olt float %8140, 0.000000e+00
  %8157 = select i1 %8156, float 3.000000e+00, float 2.000000e+00
  br label %8161

; <label>:8158                                    ; preds = %8153
  %8159 = fcmp fast olt float %8139, 0.000000e+00
  %8160 = select i1 %8159, float 1.000000e+00, float 0.000000e+00
  br label %8161

; <label>:8161                                    ; preds = %8158, %8155, %8150
  %8162 = phi float [ %8152, %8150 ], [ %8157, %8155 ], [ %8160, %8158 ]
  %8163 = fptosi float %8162 to i32
  %8164 = add nsw i32 %8163, %8136
  %8165 = ashr i32 %8163, 1
  %8166 = icmp eq i32 %8165, 0
  br i1 %8166, label %8171, label %8167

; <label>:8167                                    ; preds = %8161
  %8168 = icmp eq i32 %8165, 1
  %8169 = select i1 %8168, float %8139, float %8140
  %8170 = select i1 %8168, float %8141, float %8139
  br label %8171

; <label>:8171                                    ; preds = %8167, %8161
  %8172 = phi float [ %8169, %8167 ], [ %8141, %8161 ]
  %8173 = phi float [ %8170, %8167 ], [ %8140, %8161 ]
  %8174 = and i32 %8163, 1
  %8175 = icmp ne i32 %8174, 0
  %8176 = fsub fast float -0.000000e+00, %8146
  %8177 = fmul fast float %8128, %8176
  %8178 = fadd fast float %8177, %8131
  %8179 = fmul fast float %8129, %8176
  %8180 = fadd fast float %8179, %8132
  %8181 = fdiv fast float %8178, %8180
  %8182 = fcmp fast ogt float %8181, 1.000000e+00
  br i1 %8182, label %8214, label %8183, !dx.controlflow.hints !106

; <label>:8183                                    ; preds = %8171
  %8184 = select i1 %8175, float %8172, float %8173
  %8185 = fmul fast float %8184, %8124
  %8186 = fmul fast float %8127, %8176
  %8187 = fadd fast float %8185, %8186
  %8188 = fdiv fast float %8187, %8180
  %8189 = select i1 %8175, float %8173, float %8172
  %8190 = fmul fast float %8189, %8122
  %8191 = fmul fast float %8126, %8176
  %8192 = fadd fast float %8190, %8191
  %8193 = fdiv fast float %8192, %8180
  %8194 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8195 = extractvalue %dx.types.CBufRet.f32 %8194, 0
  %8196 = extractvalue %dx.types.CBufRet.f32 %8194, 1
  %8197 = fmul fast float %8195, %8134
  %8198 = fmul fast float %8196, %8134
  %8199 = call float @dx.op.dot2.f32(i32 54, float %8197, float %8198, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %8200 = fmul fast float %8198, %6206
  %8201 = fmul fast float %8197, %6207
  %8202 = fadd fast float %8199, %8193
  %8203 = fsub fast float %8188, %8201
  %8204 = fadd fast float %8203, %8200
  %8205 = uitofp i32 %8164 to float
  %8206 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8207 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8208 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8206, %dx.types.Handle %8207, float %8202, float %8204, float %8205, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8209 = extractvalue %dx.types.ResRet.f32 %8208, 0
  %8210 = fsub fast float %8181, %8209
  %8211 = fdiv fast float %8210, %8138
  %8212 = call float @dx.op.unary.f32(i32 21, float %8211)  ; Exp(value)
  %8213 = call float @dx.op.unary.f32(i32 7, float %8212)  ; Saturate(value)
  br label %8214

; <label>:8214                                    ; preds = %8183, %8171
  %8215 = phi float [ %8213, %8183 ], [ 1.000000e+00, %8171 ]
  %8216 = icmp eq i32 %7237, -1
  br i1 %8216, label %8471, label %8217

; <label>:8217                                    ; preds = %8214
  %8218 = fmul fast float %7225, %7225
  %8219 = fmul fast float %7226, %7226
  %8220 = fmul fast float %7227, %7227
  %8221 = fsub fast float 1.000000e+00, %8219
  %8222 = fsub fast float %8221, %8218
  %8223 = fsub fast float %8222, %8220
  %8224 = call float @dx.op.unary.f32(i32 7, float %8223)  ; Saturate(value)
  %8225 = call float @dx.op.unary.f32(i32 24, float %8224)  ; Sqrt(value)
  %8226 = fmul fast float %7226, %8141
  %8227 = fmul fast float %7227, %8140
  %8228 = fsub fast float %8226, %8227
  %8229 = fmul fast float %7227, %8139
  %8230 = fmul fast float %7225, %8141
  %8231 = fsub fast float %8229, %8230
  %8232 = fmul fast float %7225, %8140
  %8233 = fmul fast float %7226, %8139
  %8234 = fsub fast float %8232, %8233
  %8235 = fmul fast float %8228, 2.000000e+00
  %8236 = fmul fast float %8231, 2.000000e+00
  %8237 = fmul fast float %8234, 2.000000e+00
  %8238 = fmul fast float %8225, %8235
  %8239 = fmul fast float %8225, %8236
  %8240 = fmul fast float %8225, %8237
  %8241 = fmul fast float %8237, %7226
  %8242 = fmul fast float %8236, %7227
  %8243 = fmul fast float %8235, %7227
  %8244 = fmul fast float %8237, %7225
  %8245 = fmul fast float %8236, %7225
  %8246 = fmul fast float %8235, %7226
  %8247 = fsub fast float %8139, %8242
  %8248 = fadd fast float %8247, %8241
  %8249 = fadd fast float %8248, %8238
  %8250 = fsub fast float %8140, %8244
  %8251 = fadd fast float %8250, %8243
  %8252 = fadd fast float %8251, %8239
  %8253 = fsub fast float %8141, %8246
  %8254 = fadd fast float %8253, %8245
  %8255 = fadd fast float %8254, %8240
  %8256 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7237, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8257 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8256, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8258 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8259 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8257, %dx.types.Handle %8258, float %8249, float %8252, float %8255, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8260 = extractvalue %dx.types.ResRet.f32 %8259, 0
  %8261 = extractvalue %dx.types.ResRet.f32 %8259, 1
  %8262 = extractvalue %dx.types.ResRet.f32 %8259, 2
  br label %8471

; <label>:8263                                    ; preds = %8117
  %8264 = icmp eq i32 %7296, 12
  br i1 %8264, label %8265, label %8316

; <label>:8265                                    ; preds = %8263
  %8266 = icmp eq i32 %7237, -1
  br i1 %8266, label %8471, label %8267

; <label>:8267                                    ; preds = %8265
  %8268 = fmul fast float %7225, %7225
  %8269 = fmul fast float %7226, %7226
  %8270 = fmul fast float %7227, %7227
  %8271 = fsub fast float 1.000000e+00, %8269
  %8272 = fsub fast float %8271, %8268
  %8273 = fsub fast float %8272, %8270
  %8274 = call float @dx.op.unary.f32(i32 7, float %8273)  ; Saturate(value)
  %8275 = call float @dx.op.unary.f32(i32 24, float %8274)  ; Sqrt(value)
  %8276 = fsub fast float %484, %7219
  %8277 = fsub fast float %485, %7220
  %8278 = fsub fast float %486, %7221
  %8279 = fmul fast float %7226, %8278
  %8280 = fmul fast float %7227, %8277
  %8281 = fsub fast float %8279, %8280
  %8282 = fmul fast float %7227, %8276
  %8283 = fmul fast float %7225, %8278
  %8284 = fsub fast float %8282, %8283
  %8285 = fmul fast float %7225, %8277
  %8286 = fmul fast float %7226, %8276
  %8287 = fsub fast float %8285, %8286
  %8288 = fmul fast float %8281, 2.000000e+00
  %8289 = fmul fast float %8284, 2.000000e+00
  %8290 = fmul fast float %8287, 2.000000e+00
  %8291 = fmul fast float %8275, %8288
  %8292 = fmul fast float %8275, %8289
  %8293 = fmul fast float %8275, %8290
  %8294 = fmul fast float %8290, %7226
  %8295 = fmul fast float %8289, %7227
  %8296 = fmul fast float %8288, %7227
  %8297 = fmul fast float %8290, %7225
  %8298 = fmul fast float %8289, %7225
  %8299 = fmul fast float %8288, %7226
  %8300 = fsub fast float %8276, %8295
  %8301 = fadd fast float %8300, %8294
  %8302 = fadd fast float %8301, %8291
  %8303 = fsub fast float %8277, %8297
  %8304 = fadd fast float %8303, %8296
  %8305 = fadd fast float %8304, %8292
  %8306 = fsub fast float %8278, %8299
  %8307 = fadd fast float %8306, %8298
  %8308 = fadd fast float %8307, %8293
  %8309 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7237, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8310 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8309, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8311 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8312 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8310, %dx.types.Handle %8311, float %8302, float %8305, float %8308, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8313 = extractvalue %dx.types.ResRet.f32 %8312, 0
  %8314 = extractvalue %dx.types.ResRet.f32 %8312, 1
  %8315 = extractvalue %dx.types.ResRet.f32 %8312, 2
  br label %8471

; <label>:8316                                    ; preds = %8263
  %8317 = icmp eq i32 %7296, 13
  br i1 %8317, label %8318, label %8471

; <label>:8318                                    ; preds = %8316
  %8319 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8320 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8321 = extractvalue %dx.types.ResRet.f32 %8320, 0
  %8322 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8323 = extractvalue %dx.types.ResRet.f32 %8322, 1
  %8324 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8325 = extractvalue %dx.types.ResRet.f32 %8324, 0
  %8326 = extractvalue %dx.types.ResRet.f32 %8324, 1
  %8327 = extractvalue %dx.types.ResRet.f32 %8324, 2
  %8328 = extractvalue %dx.types.ResRet.f32 %8324, 3
  %8329 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8330 = extractvalue %dx.types.ResRet.f32 %8329, 2
  %8331 = extractvalue %dx.types.ResRet.f32 %8329, 3
  %8332 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8333 = extractvalue %dx.types.ResRet.f32 %8332, 0
  %8334 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8335 = extractvalue %dx.types.ResRet.i32 %8334, 0
  %8336 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8319, i32 %7235, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8337 = extractvalue %dx.types.ResRet.f32 %8336, 0
  %8338 = fsub fast float %484, %7219
  %8339 = fsub fast float %485, %7220
  %8340 = fsub fast float %486, %7221
  %8341 = call float @dx.op.unary.f32(i32 6, float %8340)  ; FAbs(value)
  %8342 = call float @dx.op.unary.f32(i32 6, float %8339)  ; FAbs(value)
  %8343 = call float @dx.op.unary.f32(i32 6, float %8338)  ; FAbs(value)
  %8344 = call float @dx.op.binary.f32(i32 35, float %8343, float %8342)  ; FMax(a,b)
  %8345 = call float @dx.op.binary.f32(i32 35, float %8344, float %8341)  ; FMax(a,b)
  %8346 = fcmp fast ult float %8341, %8343
  %8347 = fcmp fast ult float %8341, %8342
  %8348 = or i1 %8346, %8347
  br i1 %8348, label %8352, label %8349

; <label>:8349                                    ; preds = %8318
  %8350 = fcmp fast olt float %8340, 0.000000e+00
  %8351 = select i1 %8350, float 5.000000e+00, float 4.000000e+00
  br label %8360

; <label>:8352                                    ; preds = %8318
  %8353 = fcmp fast ult float %8342, %8343
  br i1 %8353, label %8357, label %8354

; <label>:8354                                    ; preds = %8352
  %8355 = fcmp fast olt float %8339, 0.000000e+00
  %8356 = select i1 %8355, float 3.000000e+00, float 2.000000e+00
  br label %8360

; <label>:8357                                    ; preds = %8352
  %8358 = fcmp fast olt float %8338, 0.000000e+00
  %8359 = select i1 %8358, float 1.000000e+00, float 0.000000e+00
  br label %8360

; <label>:8360                                    ; preds = %8357, %8354, %8349
  %8361 = phi float [ %8351, %8349 ], [ %8356, %8354 ], [ %8359, %8357 ]
  %8362 = fptosi float %8361 to i32
  %8363 = add nsw i32 %8362, %8335
  %8364 = ashr i32 %8362, 1
  %8365 = icmp eq i32 %8364, 0
  br i1 %8365, label %8370, label %8366

; <label>:8366                                    ; preds = %8360
  %8367 = icmp eq i32 %8364, 1
  %8368 = select i1 %8367, float %8338, float %8339
  %8369 = select i1 %8367, float %8340, float %8338
  br label %8370

; <label>:8370                                    ; preds = %8366, %8360
  %8371 = phi float [ %8368, %8366 ], [ %8340, %8360 ]
  %8372 = phi float [ %8369, %8366 ], [ %8339, %8360 ]
  %8373 = and i32 %8362, 1
  %8374 = icmp ne i32 %8373, 0
  %8375 = select i1 %8374, float %8372, float %8371
  %8376 = select i1 %8374, float %8371, float %8372
  %8377 = fsub fast float -0.000000e+00, %8345
  %8378 = fmul fast float %8375, %8321
  %8379 = fmul fast float %8325, %8377
  %8380 = fadd fast float %8378, %8379
  %8381 = fmul fast float %8376, %8323
  %8382 = fmul fast float %8326, %8377
  %8383 = fadd fast float %8381, %8382
  %8384 = fmul fast float %8327, %8377
  %8385 = fadd fast float %8384, %8330
  %8386 = fmul fast float %8328, %8377
  %8387 = fadd fast float %8386, %8331
  %8388 = fdiv fast float %8380, %8387
  %8389 = fdiv fast float %8383, %8387
  %8390 = fdiv fast float %8385, %8387
  %8391 = fcmp fast ogt float %8390, 1.000000e+00
  br i1 %8391, label %8422, label %8392, !dx.controlflow.hints !103

; <label>:8392                                    ; preds = %8370
  br label %8395

; <label>:8393                                    ; preds = %8395
  %8394 = fmul fast float %8419, 0x3FD5555560000000
  br label %8422

; <label>:8395                                    ; preds = %8395, %8392
  %8396 = phi float [ %8419, %8395 ], [ 0.000000e+00, %8392 ]
  %8397 = phi i32 [ %8420, %8395 ], [ 0, %8392 ]
  %8398 = add nuw nsw i32 %8397, 40
  %8399 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 %8398)  ; CBufferLoadLegacy(handle,regIndex)
  %8400 = extractvalue %dx.types.CBufRet.f32 %8399, 0
  %8401 = extractvalue %dx.types.CBufRet.f32 %8399, 1
  %8402 = fmul fast float %8400, %8333
  %8403 = fmul fast float %8401, %8333
  %8404 = call float @dx.op.dot2.f32(i32 54, float %8402, float %8403, float %6206, float %6207)  ; Dot2(ax,ay,bx,by)
  %8405 = fmul fast float %8403, %6206
  %8406 = fmul fast float %8402, %6207
  %8407 = fadd fast float %8404, %8388
  %8408 = fsub fast float %8389, %8406
  %8409 = fadd fast float %8408, %8405
  %8410 = uitofp i32 %8363 to float
  %8411 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8412 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8413 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8411, %dx.types.Handle %8412, float %8407, float %8409, float %8410, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8414 = extractvalue %dx.types.ResRet.f32 %8413, 0
  %8415 = fsub fast float %8390, %8414
  %8416 = fdiv fast float %8415, %8337
  %8417 = call float @dx.op.unary.f32(i32 21, float %8416)  ; Exp(value)
  %8418 = call float @dx.op.unary.f32(i32 7, float %8417)  ; Saturate(value)
  %8419 = fadd fast float %8418, %8396
  %8420 = add nuw nsw i32 %8397, 1
  %8421 = icmp eq i32 %8420, 3
  br i1 %8421, label %8393, label %8395, !llvm.loop !104

; <label>:8422                                    ; preds = %8393, %8370
  %8423 = phi float [ %8394, %8393 ], [ 1.000000e+00, %8370 ]
  %8424 = icmp eq i32 %7237, -1
  br i1 %8424, label %8471, label %8425

; <label>:8425                                    ; preds = %8422
  %8426 = fmul fast float %7225, %7225
  %8427 = fmul fast float %7226, %7226
  %8428 = fmul fast float %7227, %7227
  %8429 = fsub fast float 1.000000e+00, %8427
  %8430 = fsub fast float %8429, %8426
  %8431 = fsub fast float %8430, %8428
  %8432 = call float @dx.op.unary.f32(i32 7, float %8431)  ; Saturate(value)
  %8433 = call float @dx.op.unary.f32(i32 24, float %8432)  ; Sqrt(value)
  %8434 = fmul fast float %7226, %8340
  %8435 = fmul fast float %7227, %8339
  %8436 = fsub fast float %8434, %8435
  %8437 = fmul fast float %7227, %8338
  %8438 = fmul fast float %7225, %8340
  %8439 = fsub fast float %8437, %8438
  %8440 = fmul fast float %7225, %8339
  %8441 = fmul fast float %7226, %8338
  %8442 = fsub fast float %8440, %8441
  %8443 = fmul fast float %8436, 2.000000e+00
  %8444 = fmul fast float %8439, 2.000000e+00
  %8445 = fmul fast float %8442, 2.000000e+00
  %8446 = fmul fast float %8433, %8443
  %8447 = fmul fast float %8433, %8444
  %8448 = fmul fast float %8433, %8445
  %8449 = fmul fast float %8445, %7226
  %8450 = fmul fast float %8444, %7227
  %8451 = fmul fast float %8443, %7227
  %8452 = fmul fast float %8445, %7225
  %8453 = fmul fast float %8444, %7225
  %8454 = fmul fast float %8443, %7226
  %8455 = fsub fast float %8338, %8450
  %8456 = fadd fast float %8455, %8449
  %8457 = fadd fast float %8456, %8446
  %8458 = fsub fast float %8339, %8452
  %8459 = fadd fast float %8458, %8451
  %8460 = fadd fast float %8459, %8447
  %8461 = fsub fast float %8340, %8454
  %8462 = fadd fast float %8461, %8453
  %8463 = fadd fast float %8462, %8448
  %8464 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7237, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8465 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8464, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8466 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8467 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8465, %dx.types.Handle %8466, float %8457, float %8460, float %8463, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8468 = extractvalue %dx.types.ResRet.f32 %8467, 0
  %8469 = extractvalue %dx.types.ResRet.f32 %8467, 1
  %8470 = extractvalue %dx.types.ResRet.f32 %8467, 2
  br label %8471

; <label>:8471                                    ; preds = %8425, %8422, %8316, %8267, %8265, %8217, %8214, %8096, %8078, %7943, %7931, %7856, %7847, %7796, %7765, %7746, %7613, %7590, %7507, %7497, %7446
  %8472 = phi float [ 1.000000e+00, %8316 ], [ 1.000000e+00, %7446 ], [ 1.000000e+00, %7497 ], [ 1.000000e+00, %7507 ], [ 1.000000e+00, %7590 ], [ 1.000000e+00, %7613 ], [ 1.000000e+00, %7746 ], [ 1.000000e+00, %7765 ], [ 1.000000e+00, %7796 ], [ 1.000000e+00, %7847 ], [ 1.000000e+00, %7856 ], [ 1.000000e+00, %7931 ], [ 1.000000e+00, %7943 ], [ 1.000000e+00, %8078 ], [ 1.000000e+00, %8096 ], [ %8260, %8217 ], [ 1.000000e+00, %8214 ], [ %8313, %8267 ], [ 1.000000e+00, %8265 ], [ %8468, %8425 ], [ 1.000000e+00, %8422 ]
  %8473 = phi float [ 1.000000e+00, %8316 ], [ 1.000000e+00, %7446 ], [ 1.000000e+00, %7497 ], [ 1.000000e+00, %7507 ], [ 1.000000e+00, %7590 ], [ 1.000000e+00, %7613 ], [ 1.000000e+00, %7746 ], [ 1.000000e+00, %7765 ], [ 1.000000e+00, %7796 ], [ 1.000000e+00, %7847 ], [ 1.000000e+00, %7856 ], [ 1.000000e+00, %7931 ], [ 1.000000e+00, %7943 ], [ 1.000000e+00, %8078 ], [ 1.000000e+00, %8096 ], [ %8261, %8217 ], [ 1.000000e+00, %8214 ], [ %8314, %8267 ], [ 1.000000e+00, %8265 ], [ %8469, %8425 ], [ 1.000000e+00, %8422 ]
  %8474 = phi float [ 1.000000e+00, %8316 ], [ 1.000000e+00, %7446 ], [ 1.000000e+00, %7497 ], [ 1.000000e+00, %7507 ], [ 1.000000e+00, %7590 ], [ 1.000000e+00, %7613 ], [ 1.000000e+00, %7746 ], [ 1.000000e+00, %7765 ], [ 1.000000e+00, %7796 ], [ 1.000000e+00, %7847 ], [ 1.000000e+00, %7856 ], [ 1.000000e+00, %7931 ], [ 1.000000e+00, %7943 ], [ 1.000000e+00, %8078 ], [ 1.000000e+00, %8096 ], [ %8262, %8217 ], [ 1.000000e+00, %8214 ], [ %8315, %8267 ], [ 1.000000e+00, %8265 ], [ %8470, %8425 ], [ 1.000000e+00, %8422 ]
  %8475 = phi float [ 1.000000e+00, %8316 ], [ 1.000000e+00, %7446 ], [ 1.000000e+00, %7497 ], [ %7508, %7507 ], [ 1.000000e+00, %7590 ], [ %7614, %7613 ], [ 1.000000e+00, %7746 ], [ %7766, %7765 ], [ 1.000000e+00, %7796 ], [ 1.000000e+00, %7847 ], [ %7876, %7856 ], [ 1.000000e+00, %7931 ], [ %7973, %7943 ], [ 1.000000e+00, %8078 ], [ %8116, %8096 ], [ %8215, %8217 ], [ %8215, %8214 ], [ 1.000000e+00, %8267 ], [ 1.000000e+00, %8265 ], [ %8423, %8425 ], [ %8423, %8422 ]
  %8476 = icmp eq i32 %7296, 12
  br i1 %8476, label %8477, label %8484

; <label>:8477                                    ; preds = %8471
  %8478 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7240)  ; LegacyF16ToF32(value)
  %8479 = fadd fast float %8478, %5908
  %8480 = call float @dx.op.unary.f32(i32 7, float %8479)  ; Saturate(value)
  %8481 = fmul fast float %8480, %7231
  %8482 = fmul fast float %8480, %7232
  %8483 = fmul fast float %8480, %7233
  br label %8484

; <label>:8484                                    ; preds = %8477, %8471
  %8485 = phi float [ %7231, %8471 ], [ %8481, %8477 ]
  %8486 = phi float [ %7232, %8471 ], [ %8482, %8477 ]
  %8487 = phi float [ %7233, %8471 ], [ %8483, %8477 ]
  %8488 = fmul fast float %8475, %8472
  %8489 = fmul fast float %8488, %8485
  %8490 = fmul fast float %8475, %8473
  %8491 = fmul fast float %8490, %8486
  %8492 = fmul fast float %8475, %8474
  %8493 = fmul fast float %8492, %8487
  br label %8501

; <label>:8494                                    ; preds = %7437
  %8495 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7240)  ; LegacyF16ToF32(value)
  %8496 = fadd fast float %8495, %5908
  %8497 = call float @dx.op.unary.f32(i32 7, float %8496)  ; Saturate(value)
  %8498 = fmul fast float %8497, %7231
  %8499 = fmul fast float %8497, %7232
  %8500 = fmul fast float %8497, %7233
  br label %8501

; <label>:8501                                    ; preds = %8494, %8484
  %8502 = phi float [ %8489, %8484 ], [ %8498, %8494 ]
  %8503 = phi float [ %8491, %8484 ], [ %8499, %8494 ]
  %8504 = phi float [ %8493, %8484 ], [ %8500, %8494 ]
  %8505 = fcmp fast ugt float %7438, 0.000000e+00
  br i1 %8505, label %8506, label %8557

; <label>:8506                                    ; preds = %8501
  %8507 = fmul fast float %7439, %6378
  %8508 = fmul fast float %7439, %6380
  %8509 = fmul fast float %7439, %6382
  %8510 = fadd fast float %8507, %7438
  %8511 = fadd fast float %8508, %7438
  %8512 = fadd fast float %8509, %7438
  %8513 = fmul fast float %7440, %6371
  %8514 = fmul fast float %7440, %6372
  %8515 = fmul fast float %7440, %6373
  %8516 = fadd fast float %8510, %8513
  %8517 = fadd fast float %8511, %8514
  %8518 = fadd fast float %8512, %8515
  %8519 = fmul fast float %8502, %8516
  %8520 = fmul fast float %8503, %8517
  %8521 = fmul fast float %8504, %8518
  %8522 = fadd fast float %8519, %7204
  %8523 = fadd fast float %8520, %7205
  %8524 = fadd fast float %8521, %7206
  %8525 = fmul fast float %7441, %6360
  %8526 = fmul fast float %7441, %6361
  %8527 = fmul fast float %7441, %6362
  %8528 = fsub fast float 1.000000e+00, %6360
  %8529 = fsub fast float 1.000000e+00, %6361
  %8530 = fsub fast float 1.000000e+00, %6362
  %8531 = fmul fast float %7442, %8528
  %8532 = fmul fast float %7442, %8529
  %8533 = fmul fast float %7442, %8530
  %8534 = fadd fast float %8531, %8525
  %8535 = fadd fast float %8532, %8526
  %8536 = fadd fast float %8533, %8527
  %8537 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %8538 = extractvalue %dx.types.CBufRet.f32 %8537, 0
  %8539 = fmul fast float %6392, %6360
  %8540 = fmul fast float %6392, %6361
  %8541 = fmul fast float %6392, %6362
  %8542 = fadd fast float %8539, 1.000000e+00
  %8543 = fadd fast float %8540, 1.000000e+00
  %8544 = fadd fast float %8541, 1.000000e+00
  %8545 = fmul fast float %8534, %8542
  %8546 = fmul fast float %8545, %8502
  %8547 = fmul fast float %8546, %8538
  %8548 = fmul fast float %8535, %8543
  %8549 = fmul fast float %8548, %8503
  %8550 = fmul fast float %8549, %8538
  %8551 = fmul fast float %8536, %8544
  %8552 = fmul fast float %8551, %8504
  %8553 = fmul fast float %8552, %8538
  %8554 = fadd fast float %8547, %7207
  %8555 = fadd fast float %8550, %7208
  %8556 = fadd fast float %8553, %7209
  br label %8557

; <label>:8557                                    ; preds = %8506, %8501, %7202
  %8558 = phi float [ %8554, %8506 ], [ %7207, %7202 ], [ %7207, %8501 ]
  %8559 = phi float [ %8555, %8506 ], [ %7208, %7202 ], [ %7208, %8501 ]
  %8560 = phi float [ %8556, %8506 ], [ %7209, %7202 ], [ %7209, %8501 ]
  %8561 = phi float [ %8522, %8506 ], [ %7204, %7202 ], [ %7204, %8501 ]
  %8562 = phi float [ %8523, %8506 ], [ %7205, %7202 ], [ %7205, %8501 ]
  %8563 = phi float [ %8524, %8506 ], [ %7206, %7202 ], [ %7206, %8501 ]
  %8564 = icmp eq i32 %7216, 0
  br i1 %8564, label %8565, label %7202

; <label>:8565                                    ; preds = %8557
  br label %8566

; <label>:8566                                    ; preds = %8565, %7185
  %8567 = phi float [ %7187, %7185 ], [ %8561, %8565 ]
  %8568 = phi float [ %7188, %7185 ], [ %8562, %8565 ]
  %8569 = phi float [ %7189, %7185 ], [ %8563, %8565 ]
  %8570 = phi float [ %7190, %7185 ], [ %8558, %8565 ]
  %8571 = phi float [ %7191, %7185 ], [ %8559, %8565 ]
  %8572 = phi float [ %7192, %7185 ], [ %8560, %8565 ]
  %8573 = add nuw nsw i32 %7186, 1
  %8574 = icmp eq i32 %8573, %7184
  br i1 %8574, label %8575, label %7185, !llvm.loop !107

; <label>:8575                                    ; preds = %8566
  br label %8576

; <label>:8576                                    ; preds = %8575, %7169
  %8577 = phi float [ %7170, %7169 ], [ %8567, %8575 ]
  %8578 = phi float [ %7171, %7169 ], [ %8568, %8575 ]
  %8579 = phi float [ %7172, %7169 ], [ %8569, %8575 ]
  %8580 = phi float [ %7173, %7169 ], [ %8570, %8575 ]
  %8581 = phi float [ %7174, %7169 ], [ %8571, %8575 ]
  %8582 = phi float [ %7175, %7169 ], [ %8572, %8575 ]
  %8583 = fmul fast float %8577, %6378
  %8584 = fmul fast float %8578, %6380
  %8585 = fmul fast float %8579, %6382
  %8586 = fadd fast float %8583, %6193
  %8587 = fadd fast float %8584, %6194
  %8588 = fadd fast float %8585, %6195
  %8589 = fmul fast float %8580, %6384
  %8590 = fmul fast float %8581, %6384
  %8591 = fmul fast float %8582, %6384
  %8592 = fadd fast float %8589, %6196
  %8593 = fadd fast float %8590, %6197
  %8594 = fadd fast float %8591, %6198
  br label %8595

; <label>:8595                                    ; preds = %8576, %6192
  %8596 = phi float [ %8586, %8576 ], [ %6193, %6192 ]
  %8597 = phi float [ %8587, %8576 ], [ %6194, %6192 ]
  %8598 = phi float [ %8588, %8576 ], [ %6195, %6192 ]
  %8599 = phi float [ %8592, %8576 ], [ %6196, %6192 ]
  %8600 = phi float [ %8593, %8576 ], [ %6197, %6192 ]
  %8601 = phi float [ %8594, %8576 ], [ %6198, %6192 ]
  %8602 = fsub fast float %8596, %5910
  %8603 = fsub fast float %8597, %5911
  %8604 = fsub fast float %8598, %5912
  %8605 = fmul fast float %8602, %5704
  %8606 = fmul fast float %8603, %5704
  %8607 = fmul fast float %8604, %5704
  %8608 = fadd fast float %8605, %5910
  %8609 = fadd fast float %8606, %5911
  %8610 = fadd fast float %8607, %5912
  %8611 = fadd fast float %8608, %8599
  %8612 = fadd fast float %8609, %8600
  %8613 = fadd fast float %8610, %8601
  %8614 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %55, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %8615 = extractvalue %dx.types.CBufRet.f32 %8614, 0
  %8616 = fmul fast float %8615, %8611
  %8617 = fmul fast float %8615, %8612
  %8618 = fmul fast float %8615, %8613
  %8619 = call float @dx.op.binary.f32(i32 36, float %8616, float 6.451200e+04)  ; FMin(a,b)
  %8620 = call float @dx.op.binary.f32(i32 36, float %8617, float 6.451200e+04)  ; FMin(a,b)
  %8621 = call float @dx.op.binary.f32(i32 36, float %8618, float 6.451200e+04)  ; FMin(a,b)
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %8619, float %8620, float %8621, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %8619
  %toon_g = fmul fast float %toon_ratio, %8620
  %toon_b = fmul fast float %toon_ratio, %8621
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %8622

; <label>:8622                                    ; preds = %8595, %799
  ret void
}

; Function Attrs: nounwind readnone
declare float @dx.op.loadInput.f32(i32, i32, i32, i8, i32) #1

; Function Attrs: nounwind
declare void @dx.op.storeOutput.f32(i32, i32, i32, i8, float) #0

; Function Attrs: nounwind readnone
declare %dx.types.Handle @dx.op.createHandleFromHeap(i32, i32, i1, i1) #1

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
declare i32 @dx.op.waveActiveOp.i32(i32, i32, i8, i8) #0

; Function Attrs: nounwind
declare i32 @dx.op.waveReadLaneFirst.i32(i32, i32) #0

; Function Attrs: nounwind
declare i32 @dx.op.waveActiveBit.i32(i32, i32, i8) #0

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
!dx.viewIdState = !{!61}
!dx.entryPoints = !{!62}

!0 = !{!"dxcoob 1.8.2403.34 (c9660a8c0)"}
!1 = !{i32 1, i32 6}
!2 = !{i32 1, i32 8}
!3 = !{!"ps", i32 6, i32 6}
!4 = !{!5, !39, !41, !52}
!5 = !{!6, !8, !9, !10, !12, !13, !14, !16, !17, !19, !20, !21, !22, !23, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37, !38}
!6 = !{i32 0, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 0, i32 1, i32 7, i32 0, !7}
!7 = !{i32 0, i32 9}
!8 = !{i32 1, %"class.Texture2DArray<vector<float, 2> >"* undef, !"", i32 0, i32 1, i32 1, i32 7, i32 0, !7}
!9 = !{i32 2, %"class.Texture2D<float>"* undef, !"", i32 0, i32 2, i32 1, i32 2, i32 0, !7}
!10 = !{i32 3, %"class.StructuredBuffer<MemoryBlock>"* undef, !"", i32 0, i32 3, i32 1, i32 12, i32 0, !11}
!11 = !{i32 1, i32 16}
!12 = !{i32 4, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 4, i32 1, i32 11, i32 0, null}
!13 = !{i32 5, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 5, i32 1, i32 2, i32 0, !7}
!14 = !{i32 6, %"class.StructuredBuffer<LightParameter>"* undef, !"", i32 0, i32 6, i32 1, i32 12, i32 0, !15}
!15 = !{i32 1, i32 112}
!16 = !{i32 7, %"hostlayout.class.StructuredBuffer<ShadowParameter>"* undef, !"", i32 0, i32 7, i32 1, i32 12, i32 0, !15}
!17 = !{i32 8, %"class.Texture3D<unsigned int>"* undef, !"", i32 0, i32 8, i32 1, i32 4, i32 0, !18}
!18 = !{i32 0, i32 5}
!19 = !{i32 9, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 9, i32 1, i32 11, i32 0, null}
!20 = !{i32 10, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 10, i32 1, i32 2, i32 0, !7}
!21 = !{i32 11, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 11, i32 1, i32 7, i32 0, !7}
!22 = !{i32 12, %"class.Texture2DArray<float>"* undef, !"", i32 0, i32 12, i32 1, i32 7, i32 0, !7}
!23 = !{i32 13, %"class.StructuredBuffer<SSSProfile>"* undef, !"", i32 0, i32 13, i32 1, i32 12, i32 0, !24}
!24 = !{i32 1, i32 80}
!25 = !{i32 14, %"class.Texture1DArray<float>"* undef, !"", i32 0, i32 14, i32 1, i32 6, i32 0, !7}
!26 = !{i32 15, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 15, i32 1, i32 4, i32 0, !7}
!27 = !{i32 16, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 16, i32 1, i32 2, i32 0, !7}
!28 = !{i32 17, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 17, i32 1, i32 2, i32 0, !7}
!29 = !{i32 18, %"class.Texture3D<vector<float, 4> >"* undef, !"", i32 0, i32 18, i32 1, i32 4, i32 0, !7}
!30 = !{i32 19, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 19, i32 1, i32 2, i32 0, !7}
!31 = !{i32 20, %"class.Texture2D<vector<float, 3> >"* undef, !"", i32 0, i32 20, i32 1, i32 2, i32 0, !7}
!32 = !{i32 21, %"class.Texture2D<vector<float, 4> >"* undef, !"", i32 0, i32 21, i32 1, i32 2, i32 0, !7}
!33 = !{i32 22, %struct.ByteAddressBuffer* undef, !"", i32 0, i32 22, i32 1, i32 11, i32 0, null}
!34 = !{i32 23, %"hostlayout.class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 23, i32 1, i32 12, i32 0, !24}
!35 = !{i32 24, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 24, i32 1, i32 12, i32 0, !2}
!36 = !{i32 25, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 25, i32 1, i32 2, i32 0, !18}
!37 = !{i32 26, %"class.Texture2D<float>"* undef, !"", i32 0, i32 26, i32 1, i32 2, i32 0, !7}
!38 = !{i32 27, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 27, i32 1, i32 2, i32 0, !18}
!39 = !{!40}
!40 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!41 = !{!42, !43, !44, !45, !46, !47, !48, !49, !50, !51}
!42 = !{i32 0, %hostlayout.SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!43 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!44 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!45 = !{i32 3, %RootConstant* undef, !"", i32 32, i32 0, i32 1, i32 4, null}
!46 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 3, i32 1, i32 96, null}
!47 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 4, i32 1, i32 16, null}
!48 = !{i32 6, %hostlayout.LightInfo* undef, !"", i32 0, i32 5, i32 1, i32 784, null}
!49 = !{i32 7, %hostlayout.VolumetricParams* undef, !"", i32 0, i32 6, i32 1, i32 720, null}
!50 = !{i32 8, %FogParam* undef, !"", i32 0, i32 7, i32 1, i32 208, null}
!51 = !{i32 9, %DPGIForwardCB* undef, !"", i32 0, i32 8, i32 1, i32 8, null}
!52 = !{!53, !54, !55, !56, !57, !58, !59, !60}
!53 = !{i32 0, %struct.SamplerState* undef, !"", i32 32, i32 0, i32 1, i32 0, null}
!54 = !{i32 1, %struct.SamplerState* undef, !"", i32 32, i32 1, i32 1, i32 0, null}
!55 = !{i32 2, %struct.SamplerState* undef, !"", i32 32, i32 4, i32 1, i32 0, null}
!56 = !{i32 3, %struct.SamplerState* undef, !"", i32 32, i32 5, i32 1, i32 0, null}
!57 = !{i32 4, %struct.SamplerState* undef, !"", i32 32, i32 9, i32 1, i32 0, null}
!58 = !{i32 5, %struct.SamplerState* undef, !"", i32 32, i32 11, i32 1, i32 0, null}
!59 = !{i32 6, %struct.SamplerState* undef, !"", i32 0, i32 0, i32 1, i32 0, null}
!60 = !{i32 7, %struct.SamplerState* undef, !"", i32 0, i32 1, i32 1, i32 0, null}
!61 = !{[6 x i32] [i32 4, i32 4, i32 15, i32 15, i32 0, i32 0]}
!62 = !{void ()* @PS_VisibleForward, !"PS_VisibleForward", !63, !4, !71}
!63 = !{!64, !68, null}
!64 = !{!65}
!65 = !{i32 0, !"SV_Position", i8 9, i8 3, !66, i8 4, i32 1, i8 4, i32 0, i8 0, !67}
!66 = !{i32 0}
!67 = !{i32 3, i32 3}
!68 = !{!69}
!69 = !{i32 0, !"SV_Target", i8 9, i8 16, !66, i8 0, i32 1, i8 4, i32 0, i8 0, !70}
!70 = !{i32 3, i32 15}
!71 = !{i32 0, i64 1075315000, i32 5, !66}
!72 = !{!73, !75, !77, !78}
!73 = distinct !{!73, !74, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z: %O"}
!74 = distinct !{!74, !"\01?MaterialContextFromVisibilityBufferPreTransform@@YAXUMaterialContext@@UBindlessMeshInstance@@UByteAddressBuffer@@III_N@Z"}
!75 = distinct !{!75, !76, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %mc"}
!76 = distinct !{!76, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z"}
!77 = distinct !{!77, !76, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %materialOffsetSizeInBytes"}
!78 = distinct !{!78, !76, !"\01?getVisibilityBuffer@@YAXV?$vector@M$01@@UMaterialContext@@AIAIAIA_N@Z: %decalReceive"}
!79 = !{!80, !80, i64 0}
!80 = !{!"int", !81, i64 0}
!81 = !{!"omnipotent char", !82, i64 0}
!82 = !{!"Simple C/C++ TBAA"}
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
!94 = distinct !{!94, !"dx.controlflow.hints", i32 1}
!95 = distinct !{!95, !"dx.controlflow.hints", i32 1}
!96 = distinct !{!96, !"dx.controlflow.hints", i32 1}
!97 = distinct !{!97, !98}
!98 = !{!"llvm.loop.unroll.disable"}
!99 = distinct !{!99, !"dx.controlflow.hints", i32 1}
!100 = distinct !{!100, !"dx.controlflow.hints", i32 1}
!101 = distinct !{!101, !"dx.controlflow.hints", i32 1}
!102 = distinct !{!102, !98}
!103 = distinct !{!103, !"dx.controlflow.hints", i32 1}
!104 = distinct !{!104, !98}
!105 = distinct !{!105, !98}
!106 = distinct !{!106, !"dx.controlflow.hints", i32 1}
!107 = distinct !{!107, !98}
