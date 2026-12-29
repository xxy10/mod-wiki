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
; shader hash: 84ea426e78f59698a27fcecbb9c04905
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
%"class.StructuredBuffer<unsigned int>" = type { i32 }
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
  %786 = lshr i32 %139, 4
  %787 = add nuw nsw i32 %786, 89
  %788 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %27, %dx.types.ResourceProperties { i32 524, i32 16 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=16>
  %789 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %788, i32 %787, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %790 = extractvalue %dx.types.ResRet.i32 %789, 0
  %791 = icmp eq i32 %790, 1073415
  br i1 %791, label %794, label %792

; <label>:792                                     ; preds = %716
  %793 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 -1, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  br label %797

; <label>:794                                     ; preds = %716
  %795 = call i32 @dx.op.waveActiveOp.i32(i32 119, i32 %139, i8 2, i8 1)  ; WaveActiveOp(value,op,sop)
  %796 = icmp eq i32 %139, -1
  br i1 %796, label %797, label %801

; <label>:797                                     ; preds = %794, %792
  %798 = phi i32 [ %793, %792 ], [ %795, %794 ]
  %799 = icmp eq i32 %798, -1
  br i1 %799, label %800, label %801

; <label>:800                                     ; preds = %797
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 0.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %8555

; <label>:801                                     ; preds = %797, %794
  %802 = phi i32 [ %798, %797 ], [ %139, %794 ]
  %803 = lshr i32 %802, 8
  %804 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %26, %dx.types.ResourceProperties { i32 12, i32 4 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=4>
  %805 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %804, i32 %803, i32 0, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %806 = extractvalue %dx.types.ResRet.i32 %805, 0
  %807 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %806, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %808 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %807, %dx.types.ResourceProperties { i32 13, i32 32768 })  ; AnnotateHandle(res,props)  resource: CBuffer
  %809 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %810 = extractvalue %dx.types.CBufRet.i32 %809, 0
  %811 = extractvalue %dx.types.CBufRet.i32 %809, 1
  %812 = extractvalue %dx.types.CBufRet.i32 %809, 2
  %813 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %814 = extractvalue %dx.types.CBufRet.i32 %813, 0
  %815 = extractvalue %dx.types.CBufRet.i32 %813, 1
  %816 = extractvalue %dx.types.CBufRet.i32 %813, 2
  %817 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %818 = extractvalue %dx.types.CBufRet.i32 %817, 0
  %819 = extractvalue %dx.types.CBufRet.i32 %817, 1
  %820 = extractvalue %dx.types.CBufRet.i32 %817, 2
  %821 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %822 = extractvalue %dx.types.CBufRet.i32 %821, 0
  %823 = extractvalue %dx.types.CBufRet.i32 %821, 1
  %824 = extractvalue %dx.types.CBufRet.i32 %821, 2
  %825 = extractvalue %dx.types.CBufRet.i32 %821, 3
  %826 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %827 = extractvalue %dx.types.CBufRet.i32 %826, 0
  %828 = extractvalue %dx.types.CBufRet.i32 %826, 1
  %829 = extractvalue %dx.types.CBufRet.i32 %826, 2
  %830 = extractvalue %dx.types.CBufRet.i32 %826, 3
  %831 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %832 = extractvalue %dx.types.CBufRet.i32 %831, 0
  %833 = extractvalue %dx.types.CBufRet.i32 %831, 1
  %834 = extractvalue %dx.types.CBufRet.i32 %831, 2
  %835 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %836 = extractvalue %dx.types.CBufRet.i32 %835, 0
  %837 = extractvalue %dx.types.CBufRet.i32 %835, 1
  %838 = extractvalue %dx.types.CBufRet.i32 %835, 2
  %839 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %840 = extractvalue %dx.types.CBufRet.i32 %839, 0
  %841 = extractvalue %dx.types.CBufRet.i32 %839, 1
  %842 = extractvalue %dx.types.CBufRet.i32 %839, 2
  %843 = extractvalue %dx.types.CBufRet.i32 %839, 3
  %844 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %845 = extractvalue %dx.types.CBufRet.i32 %844, 0
  %846 = extractvalue %dx.types.CBufRet.i32 %844, 1
  %847 = extractvalue %dx.types.CBufRet.i32 %844, 2
  %848 = extractvalue %dx.types.CBufRet.i32 %844, 3
  %849 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %850 = extractvalue %dx.types.CBufRet.i32 %849, 0
  %851 = extractvalue %dx.types.CBufRet.i32 %849, 1
  %852 = extractvalue %dx.types.CBufRet.i32 %849, 2
  %853 = extractvalue %dx.types.CBufRet.i32 %849, 3
  %854 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %855 = extractvalue %dx.types.CBufRet.i32 %854, 0
  %856 = extractvalue %dx.types.CBufRet.i32 %854, 1
  %857 = extractvalue %dx.types.CBufRet.i32 %854, 2
  %858 = extractvalue %dx.types.CBufRet.i32 %854, 3
  %859 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %860 = extractvalue %dx.types.CBufRet.i32 %859, 0
  %861 = extractvalue %dx.types.CBufRet.i32 %859, 1
  %862 = extractvalue %dx.types.CBufRet.i32 %859, 2
  %863 = extractvalue %dx.types.CBufRet.i32 %859, 3
  %864 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %865 = extractvalue %dx.types.CBufRet.i32 %864, 0
  %866 = extractvalue %dx.types.CBufRet.i32 %864, 1
  %867 = extractvalue %dx.types.CBufRet.i32 %864, 2
  %868 = extractvalue %dx.types.CBufRet.i32 %864, 3
  %869 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %870 = extractvalue %dx.types.CBufRet.i32 %869, 0
  %871 = extractvalue %dx.types.CBufRet.i32 %869, 1
  %872 = extractvalue %dx.types.CBufRet.i32 %869, 2
  %873 = extractvalue %dx.types.CBufRet.i32 %869, 3
  %874 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %875 = extractvalue %dx.types.CBufRet.i32 %874, 0
  %876 = extractvalue %dx.types.CBufRet.i32 %874, 1
  %877 = extractvalue %dx.types.CBufRet.i32 %874, 2
  %878 = extractvalue %dx.types.CBufRet.i32 %874, 3
  %879 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %880 = extractvalue %dx.types.CBufRet.i32 %879, 0
  %881 = extractvalue %dx.types.CBufRet.i32 %879, 1
  %882 = extractvalue %dx.types.CBufRet.i32 %879, 2
  %883 = extractvalue %dx.types.CBufRet.i32 %879, 3
  %884 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %885 = extractvalue %dx.types.CBufRet.i32 %884, 0
  %886 = extractvalue %dx.types.CBufRet.i32 %884, 1
  %887 = extractvalue %dx.types.CBufRet.i32 %884, 2
  %888 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %889 = extractvalue %dx.types.CBufRet.i32 %888, 0
  %890 = extractvalue %dx.types.CBufRet.i32 %888, 1
  %891 = extractvalue %dx.types.CBufRet.i32 %888, 2
  %892 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %893 = extractvalue %dx.types.CBufRet.i32 %892, 0
  %894 = extractvalue %dx.types.CBufRet.i32 %892, 1
  %895 = extractvalue %dx.types.CBufRet.i32 %892, 2
  %896 = extractvalue %dx.types.CBufRet.i32 %892, 3
  %897 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %898 = extractvalue %dx.types.CBufRet.i32 %897, 0
  %899 = extractvalue %dx.types.CBufRet.i32 %897, 1
  %900 = extractvalue %dx.types.CBufRet.i32 %897, 2
  %901 = extractvalue %dx.types.CBufRet.i32 %897, 3
  %902 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %903 = extractvalue %dx.types.CBufRet.i32 %902, 0
  %904 = extractvalue %dx.types.CBufRet.i32 %902, 3
  %905 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %906 = extractvalue %dx.types.CBufRet.i32 %905, 2
  %907 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %908 = extractvalue %dx.types.CBufRet.i32 %907, 1
  %909 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 25)  ; CBufferLoadLegacy(handle,regIndex)
  %910 = extractvalue %dx.types.CBufRet.i32 %909, 0
  %911 = extractvalue %dx.types.CBufRet.i32 %909, 1
  %912 = extractvalue %dx.types.CBufRet.i32 %909, 2
  %913 = extractvalue %dx.types.CBufRet.i32 %909, 3
  %914 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %915 = extractvalue %dx.types.CBufRet.i32 %914, 0
  %916 = extractvalue %dx.types.CBufRet.i32 %914, 1
  %917 = extractvalue %dx.types.CBufRet.i32 %914, 2
  %918 = extractvalue %dx.types.CBufRet.i32 %914, 3
  %919 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %920 = extractvalue %dx.types.CBufRet.i32 %919, 0
  %921 = extractvalue %dx.types.CBufRet.i32 %919, 1
  %922 = extractvalue %dx.types.CBufRet.i32 %919, 2
  %923 = extractvalue %dx.types.CBufRet.i32 %919, 3
  %924 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %925 = extractvalue %dx.types.CBufRet.i32 %924, 0
  %926 = extractvalue %dx.types.CBufRet.i32 %924, 1
  %927 = extractvalue %dx.types.CBufRet.i32 %924, 2
  %928 = extractvalue %dx.types.CBufRet.i32 %924, 3
  %929 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %930 = extractvalue %dx.types.CBufRet.i32 %929, 0
  %931 = extractvalue %dx.types.CBufRet.i32 %929, 1
  %932 = extractvalue %dx.types.CBufRet.i32 %929, 2
  %933 = extractvalue %dx.types.CBufRet.i32 %929, 3
  %934 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %935 = extractvalue %dx.types.CBufRet.i32 %934, 0
  %936 = extractvalue %dx.types.CBufRet.i32 %934, 1
  %937 = extractvalue %dx.types.CBufRet.i32 %934, 2
  %938 = extractvalue %dx.types.CBufRet.i32 %934, 3
  %939 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %940 = extractvalue %dx.types.CBufRet.i32 %939, 0
  %941 = extractvalue %dx.types.CBufRet.i32 %939, 1
  %942 = extractvalue %dx.types.CBufRet.i32 %939, 2
  %943 = extractvalue %dx.types.CBufRet.i32 %939, 3
  %944 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %945 = extractvalue %dx.types.CBufRet.i32 %944, 0
  %946 = extractvalue %dx.types.CBufRet.i32 %944, 1
  %947 = extractvalue %dx.types.CBufRet.i32 %944, 2
  %948 = extractvalue %dx.types.CBufRet.i32 %944, 3
  %949 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %950 = extractvalue %dx.types.CBufRet.i32 %949, 0
  %951 = extractvalue %dx.types.CBufRet.i32 %949, 1
  %952 = extractvalue %dx.types.CBufRet.i32 %949, 2
  %953 = extractvalue %dx.types.CBufRet.i32 %949, 3
  %954 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %955 = extractvalue %dx.types.CBufRet.i32 %954, 2
  %956 = extractvalue %dx.types.CBufRet.i32 %954, 3
  %957 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %958 = extractvalue %dx.types.CBufRet.i32 %957, 0
  %959 = extractvalue %dx.types.CBufRet.i32 %957, 2
  %960 = extractvalue %dx.types.CBufRet.i32 %957, 3
  %961 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %962 = extractvalue %dx.types.CBufRet.i32 %961, 0
  %963 = extractvalue %dx.types.CBufRet.i32 %961, 1
  %964 = extractvalue %dx.types.CBufRet.i32 %961, 2
  %965 = extractvalue %dx.types.CBufRet.i32 %961, 3
  %966 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %967 = extractvalue %dx.types.CBufRet.i32 %966, 0
  %968 = extractvalue %dx.types.CBufRet.i32 %966, 1
  %969 = extractvalue %dx.types.CBufRet.i32 %966, 2
  %970 = extractvalue %dx.types.CBufRet.i32 %966, 3
  %971 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %972 = extractvalue %dx.types.CBufRet.i32 %971, 0
  %973 = extractvalue %dx.types.CBufRet.i32 %971, 1
  %974 = extractvalue %dx.types.CBufRet.i32 %971, 3
  %975 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %976 = extractvalue %dx.types.CBufRet.i32 %975, 0
  %977 = extractvalue %dx.types.CBufRet.i32 %975, 1
  %978 = extractvalue %dx.types.CBufRet.i32 %975, 2
  %979 = extractvalue %dx.types.CBufRet.i32 %975, 3
  %980 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %981 = extractvalue %dx.types.CBufRet.i32 %980, 0
  %982 = extractvalue %dx.types.CBufRet.i32 %980, 1
  %983 = extractvalue %dx.types.CBufRet.i32 %980, 2
  %984 = extractvalue %dx.types.CBufRet.i32 %980, 3
  %985 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %986 = extractvalue %dx.types.CBufRet.i32 %985, 0
  %987 = extractvalue %dx.types.CBufRet.i32 %985, 1
  %988 = extractvalue %dx.types.CBufRet.i32 %985, 2
  %989 = extractvalue %dx.types.CBufRet.i32 %985, 3
  %990 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %991 = extractvalue %dx.types.CBufRet.i32 %990, 0
  %992 = extractvalue %dx.types.CBufRet.i32 %990, 1
  %993 = extractvalue %dx.types.CBufRet.i32 %990, 2
  %994 = extractvalue %dx.types.CBufRet.i32 %990, 3
  %995 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %996 = extractvalue %dx.types.CBufRet.i32 %995, 0
  %997 = extractvalue %dx.types.CBufRet.i32 %995, 1
  %998 = extractvalue %dx.types.CBufRet.i32 %995, 2
  %999 = extractvalue %dx.types.CBufRet.i32 %995, 3
  %1000 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %1001 = extractvalue %dx.types.CBufRet.i32 %1000, 0
  %1002 = extractvalue %dx.types.CBufRet.i32 %1000, 1
  %1003 = extractvalue %dx.types.CBufRet.i32 %1000, 2
  %1004 = extractvalue %dx.types.CBufRet.i32 %1000, 3
  %1005 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 45)  ; CBufferLoadLegacy(handle,regIndex)
  %1006 = extractvalue %dx.types.CBufRet.i32 %1005, 0
  %1007 = extractvalue %dx.types.CBufRet.i32 %1005, 1
  %1008 = extractvalue %dx.types.CBufRet.i32 %1005, 2
  %1009 = extractvalue %dx.types.CBufRet.i32 %1005, 3
  %1010 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 46)  ; CBufferLoadLegacy(handle,regIndex)
  %1011 = extractvalue %dx.types.CBufRet.i32 %1010, 0
  %1012 = extractvalue %dx.types.CBufRet.i32 %1010, 1
  %1013 = extractvalue %dx.types.CBufRet.i32 %1010, 2
  %1014 = extractvalue %dx.types.CBufRet.i32 %1010, 3
  %1015 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 47)  ; CBufferLoadLegacy(handle,regIndex)
  %1016 = extractvalue %dx.types.CBufRet.i32 %1015, 0
  %1017 = extractvalue %dx.types.CBufRet.i32 %1015, 1
  %1018 = extractvalue %dx.types.CBufRet.i32 %1015, 2
  %1019 = extractvalue %dx.types.CBufRet.i32 %1015, 3
  %1020 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 48)  ; CBufferLoadLegacy(handle,regIndex)
  %1021 = extractvalue %dx.types.CBufRet.i32 %1020, 0
  %1022 = extractvalue %dx.types.CBufRet.i32 %1020, 1
  %1023 = extractvalue %dx.types.CBufRet.i32 %1020, 2
  %1024 = extractvalue %dx.types.CBufRet.i32 %1020, 3
  %1025 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 49)  ; CBufferLoadLegacy(handle,regIndex)
  %1026 = extractvalue %dx.types.CBufRet.i32 %1025, 0
  %1027 = extractvalue %dx.types.CBufRet.i32 %1025, 1
  %1028 = extractvalue %dx.types.CBufRet.i32 %1025, 2
  %1029 = extractvalue %dx.types.CBufRet.i32 %1025, 3
  %1030 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 50)  ; CBufferLoadLegacy(handle,regIndex)
  %1031 = extractvalue %dx.types.CBufRet.i32 %1030, 0
  %1032 = extractvalue %dx.types.CBufRet.i32 %1030, 1
  %1033 = extractvalue %dx.types.CBufRet.i32 %1030, 2
  %1034 = extractvalue %dx.types.CBufRet.i32 %1030, 3
  %1035 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 51)  ; CBufferLoadLegacy(handle,regIndex)
  %1036 = extractvalue %dx.types.CBufRet.i32 %1035, 0
  %1037 = extractvalue %dx.types.CBufRet.i32 %1035, 1
  %1038 = extractvalue %dx.types.CBufRet.i32 %1035, 2
  %1039 = extractvalue %dx.types.CBufRet.i32 %1035, 3
  %1040 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 52)  ; CBufferLoadLegacy(handle,regIndex)
  %1041 = extractvalue %dx.types.CBufRet.i32 %1040, 0
  %1042 = extractvalue %dx.types.CBufRet.i32 %1040, 1
  %1043 = extractvalue %dx.types.CBufRet.i32 %1040, 2
  %1044 = extractvalue %dx.types.CBufRet.i32 %1040, 3
  %1045 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 53)  ; CBufferLoadLegacy(handle,regIndex)
  %1046 = extractvalue %dx.types.CBufRet.i32 %1045, 0
  %1047 = extractvalue %dx.types.CBufRet.i32 %1045, 1
  %1048 = extractvalue %dx.types.CBufRet.i32 %1045, 2
  %1049 = extractvalue %dx.types.CBufRet.i32 %1045, 3
  %1050 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 54)  ; CBufferLoadLegacy(handle,regIndex)
  %1051 = extractvalue %dx.types.CBufRet.i32 %1050, 0
  %1052 = extractvalue %dx.types.CBufRet.i32 %1050, 1
  %1053 = extractvalue %dx.types.CBufRet.i32 %1050, 2
  %1054 = extractvalue %dx.types.CBufRet.i32 %1050, 3
  %1055 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 55)  ; CBufferLoadLegacy(handle,regIndex)
  %1056 = extractvalue %dx.types.CBufRet.i32 %1055, 0
  %1057 = extractvalue %dx.types.CBufRet.i32 %1055, 1
  %1058 = extractvalue %dx.types.CBufRet.i32 %1055, 2
  %1059 = extractvalue %dx.types.CBufRet.i32 %1055, 3
  %1060 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 56)  ; CBufferLoadLegacy(handle,regIndex)
  %1061 = extractvalue %dx.types.CBufRet.i32 %1060, 0
  %1062 = extractvalue %dx.types.CBufRet.i32 %1060, 1
  %1063 = extractvalue %dx.types.CBufRet.i32 %1060, 2
  %1064 = extractvalue %dx.types.CBufRet.i32 %1060, 3
  %1065 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 57)  ; CBufferLoadLegacy(handle,regIndex)
  %1066 = extractvalue %dx.types.CBufRet.i32 %1065, 0
  %1067 = extractvalue %dx.types.CBufRet.i32 %1065, 1
  %1068 = extractvalue %dx.types.CBufRet.i32 %1065, 2
  %1069 = extractvalue %dx.types.CBufRet.i32 %1065, 3
  %1070 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 58)  ; CBufferLoadLegacy(handle,regIndex)
  %1071 = extractvalue %dx.types.CBufRet.i32 %1070, 0
  %1072 = bitcast i32 %810 to float
  %1073 = bitcast i32 %811 to float
  %1074 = bitcast i32 %812 to float
  %1075 = bitcast i32 %814 to float
  %1076 = bitcast i32 %815 to float
  %1077 = bitcast i32 %816 to float
  %1078 = bitcast i32 %818 to float
  %1079 = bitcast i32 %819 to float
  %1080 = bitcast i32 %820 to float
  %1081 = bitcast i32 %822 to float
  %1082 = bitcast i32 %823 to float
  %1083 = bitcast i32 %824 to float
  %1084 = bitcast i32 %825 to float
  %1085 = bitcast i32 %827 to float
  %1086 = bitcast i32 %828 to float
  %1087 = bitcast i32 %829 to float
  %1088 = bitcast i32 %830 to float
  %1089 = bitcast i32 %832 to float
  %1090 = bitcast i32 %833 to float
  %1091 = bitcast i32 %834 to float
  %1092 = bitcast i32 %836 to float
  %1093 = bitcast i32 %837 to float
  %1094 = bitcast i32 %838 to float
  %1095 = bitcast i32 %840 to float
  %1096 = bitcast i32 %841 to float
  %1097 = bitcast i32 %842 to float
  %1098 = bitcast i32 %843 to float
  %1099 = bitcast i32 %845 to float
  %1100 = bitcast i32 %846 to float
  %1101 = bitcast i32 %847 to float
  %1102 = bitcast i32 %848 to float
  %1103 = bitcast i32 %850 to float
  %1104 = bitcast i32 %851 to float
  %1105 = bitcast i32 %852 to float
  %1106 = bitcast i32 %853 to float
  %1107 = bitcast i32 %855 to float
  %1108 = bitcast i32 %856 to float
  %1109 = bitcast i32 %857 to float
  %1110 = bitcast i32 %858 to float
  %1111 = bitcast i32 %860 to float
  %1112 = bitcast i32 %861 to float
  %1113 = bitcast i32 %862 to float
  %1114 = bitcast i32 %863 to float
  %1115 = bitcast i32 %865 to float
  %1116 = bitcast i32 %866 to float
  %1117 = bitcast i32 %867 to float
  %1118 = bitcast i32 %868 to float
  %1119 = bitcast i32 %870 to float
  %1120 = bitcast i32 %871 to float
  %1121 = bitcast i32 %872 to float
  %1122 = bitcast i32 %873 to float
  %1123 = bitcast i32 %875 to float
  %1124 = bitcast i32 %876 to float
  %1125 = bitcast i32 %877 to float
  %1126 = bitcast i32 %878 to float
  %1127 = bitcast i32 %880 to float
  %1128 = bitcast i32 %881 to float
  %1129 = bitcast i32 %882 to float
  %1130 = bitcast i32 %883 to float
  %1131 = bitcast i32 %885 to float
  %1132 = bitcast i32 %886 to float
  %1133 = bitcast i32 %887 to float
  %1134 = bitcast i32 %889 to float
  %1135 = bitcast i32 %890 to float
  %1136 = bitcast i32 %891 to float
  %1137 = bitcast i32 %893 to float
  %1138 = bitcast i32 %894 to float
  %1139 = bitcast i32 %895 to float
  %1140 = bitcast i32 %896 to float
  %1141 = bitcast i32 %898 to float
  %1142 = bitcast i32 %899 to float
  %1143 = bitcast i32 %900 to float
  %1144 = bitcast i32 %901 to float
  %1145 = bitcast i32 %903 to float
  %1146 = bitcast i32 %904 to float
  %1147 = bitcast i32 %906 to float
  %1148 = bitcast i32 %908 to float
  %1149 = bitcast i32 %910 to float
  %1150 = bitcast i32 %911 to float
  %1151 = bitcast i32 %912 to float
  %1152 = bitcast i32 %913 to float
  %1153 = bitcast i32 %915 to float
  %1154 = bitcast i32 %916 to float
  %1155 = bitcast i32 %917 to float
  %1156 = bitcast i32 %918 to float
  %1157 = bitcast i32 %920 to float
  %1158 = bitcast i32 %921 to float
  %1159 = bitcast i32 %922 to float
  %1160 = bitcast i32 %923 to float
  %1161 = bitcast i32 %925 to float
  %1162 = bitcast i32 %926 to float
  %1163 = bitcast i32 %927 to float
  %1164 = bitcast i32 %928 to float
  %1165 = bitcast i32 %930 to float
  %1166 = bitcast i32 %931 to float
  %1167 = bitcast i32 %932 to float
  %1168 = bitcast i32 %933 to float
  %1169 = bitcast i32 %935 to float
  %1170 = bitcast i32 %936 to float
  %1171 = bitcast i32 %937 to float
  %1172 = bitcast i32 %938 to float
  %1173 = bitcast i32 %940 to float
  %1174 = bitcast i32 %941 to float
  %1175 = bitcast i32 %942 to float
  %1176 = bitcast i32 %943 to float
  %1177 = bitcast i32 %945 to float
  %1178 = bitcast i32 %946 to float
  %1179 = bitcast i32 %947 to float
  %1180 = bitcast i32 %948 to float
  %1181 = bitcast i32 %950 to float
  %1182 = bitcast i32 %951 to float
  %1183 = bitcast i32 %952 to float
  %1184 = bitcast i32 %953 to float
  %1185 = bitcast i32 %955 to float
  %1186 = bitcast i32 %956 to float
  %1187 = bitcast i32 %958 to float
  %1188 = bitcast i32 %959 to float
  %1189 = bitcast i32 %960 to float
  %1190 = bitcast i32 %962 to float
  %1191 = bitcast i32 %963 to float
  %1192 = bitcast i32 %964 to float
  %1193 = bitcast i32 %965 to float
  %1194 = bitcast i32 %967 to float
  %1195 = bitcast i32 %968 to float
  %1196 = bitcast i32 %969 to float
  %1197 = bitcast i32 %970 to float
  %1198 = bitcast i32 %972 to float
  %1199 = bitcast i32 %973 to float
  %1200 = bitcast i32 %974 to float
  %1201 = bitcast i32 %976 to float
  %1202 = bitcast i32 %977 to float
  %1203 = bitcast i32 %978 to float
  %1204 = bitcast i32 %979 to float
  %1205 = bitcast i32 %981 to float
  %1206 = bitcast i32 %982 to float
  %1207 = bitcast i32 %983 to float
  %1208 = bitcast i32 %984 to float
  %1209 = bitcast i32 %986 to float
  %1210 = bitcast i32 %987 to float
  %1211 = bitcast i32 %988 to float
  %1212 = bitcast i32 %989 to float
  %1213 = bitcast i32 %991 to float
  %1214 = bitcast i32 %992 to float
  %1215 = bitcast i32 %993 to float
  %1216 = bitcast i32 %994 to float
  %1217 = bitcast i32 %996 to float
  %1218 = bitcast i32 %997 to float
  %1219 = bitcast i32 %998 to float
  %1220 = bitcast i32 %999 to float
  %1221 = bitcast i32 %1001 to float
  %1222 = bitcast i32 %1002 to float
  %1223 = bitcast i32 %1003 to float
  %1224 = bitcast i32 %1004 to float
  %1225 = bitcast i32 %1006 to float
  %1226 = bitcast i32 %1007 to float
  %1227 = bitcast i32 %1008 to float
  %1228 = bitcast i32 %1009 to float
  %1229 = bitcast i32 %1011 to float
  %1230 = bitcast i32 %1012 to float
  %1231 = bitcast i32 %1013 to float
  %1232 = bitcast i32 %1014 to float
  %1233 = bitcast i32 %1016 to float
  %1234 = bitcast i32 %1017 to float
  %1235 = bitcast i32 %1018 to float
  %1236 = bitcast i32 %1019 to float
  %1237 = bitcast i32 %1021 to float
  %1238 = bitcast i32 %1022 to float
  %1239 = bitcast i32 %1023 to float
  %1240 = bitcast i32 %1024 to float
  %1241 = bitcast i32 %1026 to float
  %1242 = bitcast i32 %1027 to float
  %1243 = bitcast i32 %1028 to float
  %1244 = bitcast i32 %1029 to float
  %1245 = bitcast i32 %1031 to float
  %1246 = bitcast i32 %1032 to float
  %1247 = bitcast i32 %1033 to float
  %1248 = bitcast i32 %1034 to float
  %1249 = bitcast i32 %1036 to float
  %1250 = bitcast i32 %1037 to float
  %1251 = bitcast i32 %1038 to float
  %1252 = bitcast i32 %1039 to float
  %1253 = bitcast i32 %1041 to float
  %1254 = bitcast i32 %1042 to float
  %1255 = bitcast i32 %1043 to float
  %1256 = bitcast i32 %1044 to float
  %1257 = bitcast i32 %1046 to float
  %1258 = bitcast i32 %1047 to float
  %1259 = bitcast i32 %1048 to float
  %1260 = bitcast i32 %1049 to float
  %1261 = bitcast i32 %1051 to float
  %1262 = bitcast i32 %1052 to float
  %1263 = bitcast i32 %1053 to float
  %1264 = bitcast i32 %1054 to float
  %1265 = bitcast i32 %1056 to float
  %1266 = bitcast i32 %1057 to float
  %1267 = bitcast i32 %1058 to float
  %1268 = bitcast i32 %1059 to float
  %1269 = bitcast i32 %1061 to float
  %1270 = bitcast i32 %1062 to float
  %1271 = bitcast i32 %1063 to float
  %1272 = bitcast i32 %1064 to float
  %1273 = bitcast i32 %1066 to float
  %1274 = bitcast i32 %1067 to float
  %1275 = bitcast i32 %1068 to float
  %1276 = bitcast i32 %1069 to float
  %1277 = bitcast i32 %1071 to float
  %1278 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 59)  ; CBufferLoadLegacy(handle,regIndex)
  %1279 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 82)  ; CBufferLoadLegacy(handle,regIndex)
  %1280 = extractvalue %dx.types.CBufRet.i32 %1279, 0
  %1281 = extractvalue %dx.types.CBufRet.i32 %1279, 1
  %1282 = extractvalue %dx.types.CBufRet.i32 %1279, 2
  %1283 = extractvalue %dx.types.CBufRet.i32 %1279, 3
  %1284 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 60)  ; CBufferLoadLegacy(handle,regIndex)
  %1285 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 83)  ; CBufferLoadLegacy(handle,regIndex)
  %1286 = extractvalue %dx.types.CBufRet.i32 %1285, 0
  %1287 = extractvalue %dx.types.CBufRet.i32 %1285, 1
  %1288 = extractvalue %dx.types.CBufRet.i32 %1285, 2
  %1289 = extractvalue %dx.types.CBufRet.i32 %1285, 3
  %1290 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 61)  ; CBufferLoadLegacy(handle,regIndex)
  %1291 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 84)  ; CBufferLoadLegacy(handle,regIndex)
  %1292 = extractvalue %dx.types.CBufRet.i32 %1291, 0
  %1293 = extractvalue %dx.types.CBufRet.i32 %1291, 1
  %1294 = extractvalue %dx.types.CBufRet.i32 %1291, 2
  %1295 = extractvalue %dx.types.CBufRet.i32 %1291, 3
  %1296 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 62)  ; CBufferLoadLegacy(handle,regIndex)
  %1297 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 85)  ; CBufferLoadLegacy(handle,regIndex)
  %1298 = extractvalue %dx.types.CBufRet.i32 %1297, 0
  %1299 = extractvalue %dx.types.CBufRet.i32 %1297, 1
  %1300 = extractvalue %dx.types.CBufRet.i32 %1297, 2
  %1301 = extractvalue %dx.types.CBufRet.i32 %1297, 3
  %1302 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 63)  ; CBufferLoadLegacy(handle,regIndex)
  %1303 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 86)  ; CBufferLoadLegacy(handle,regIndex)
  %1304 = extractvalue %dx.types.CBufRet.i32 %1303, 0
  %1305 = extractvalue %dx.types.CBufRet.i32 %1303, 1
  %1306 = extractvalue %dx.types.CBufRet.i32 %1303, 2
  %1307 = extractvalue %dx.types.CBufRet.i32 %1303, 3
  %1308 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 64)  ; CBufferLoadLegacy(handle,regIndex)
  %1309 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 87)  ; CBufferLoadLegacy(handle,regIndex)
  %1310 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1311 = extractvalue %dx.types.CBufRet.i32 %1309, 0
  %1312 = extractvalue %dx.types.CBufRet.i32 %1310, 0
  %1313 = extractvalue %dx.types.CBufRet.i32 %1310, 1
  %1314 = extractvalue %dx.types.CBufRet.i32 %1310, 2
  %1315 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 65)  ; CBufferLoadLegacy(handle,regIndex)
  %1316 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %808, i32 88)  ; CBufferLoadLegacy(handle,regIndex)
  %1317 = extractvalue %dx.types.CBufRet.i32 %1316, 3
  %1318 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1280, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1319 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1318, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1320 = and i32 %784, 255
  %1321 = icmp eq i32 %1320, 0
  %1322 = and i32 %1280, 65535
  %1323 = select i1 %1321, i32 %1322, i32 0
  %1324 = or i32 %785, %1323
  %1325 = or i32 %1324, 16711680
  %1326 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1281, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1327 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1326, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1328 = icmp eq i32 %1320, 1
  br i1 %1328, label %1329, label %1333

; <label>:1329                                    ; preds = %801
  %1330 = and i32 %1281, 65535
  %1331 = and i32 %1325, -65536
  %1332 = or i32 %1331, %1330
  br label %1333

; <label>:1333                                    ; preds = %1329, %801
  %1334 = phi i32 [ %1332, %1329 ], [ %1325, %801 ]
  %1335 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1282, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1336 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1335, %dx.types.ResourceProperties { i32 7, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<4xF32>
  %1337 = and i32 %1334, -16777216
  %1338 = icmp eq i32 %1337, 33554432
  br i1 %1338, label %1339, label %1343

; <label>:1339                                    ; preds = %1333
  %1340 = and i32 %1282, 65535
  %1341 = and i32 %1334, -65536
  %1342 = or i32 %1341, %1340
  br label %1343

; <label>:1343                                    ; preds = %1339, %1333
  %1344 = phi i32 [ %1342, %1339 ], [ %1334, %1333 ]
  %1345 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1283, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1346 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1345, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1347 = and i32 %1344, -16777216
  %1348 = icmp eq i32 %1347, 50331648
  br i1 %1348, label %1349, label %1353

; <label>:1349                                    ; preds = %1343
  %1350 = and i32 %1283, 65535
  %1351 = and i32 %1344, -65536
  %1352 = or i32 %1351, %1350
  br label %1353

; <label>:1353                                    ; preds = %1349, %1343
  %1354 = phi i32 [ %1352, %1349 ], [ %1344, %1343 ]
  %1355 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1286, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1356 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1355, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1357 = and i32 %1354, -16777216
  %1358 = icmp eq i32 %1357, 67108864
  br i1 %1358, label %1359, label %1363

; <label>:1359                                    ; preds = %1353
  %1360 = and i32 %1286, 65535
  %1361 = and i32 %1354, -65536
  %1362 = or i32 %1361, %1360
  br label %1363

; <label>:1363                                    ; preds = %1359, %1353
  %1364 = phi i32 [ %1362, %1359 ], [ %1354, %1353 ]
  %1365 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1287, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1366 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1365, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1367 = and i32 %1364, -16777216
  %1368 = icmp eq i32 %1367, 83886080
  br i1 %1368, label %1369, label %1373

; <label>:1369                                    ; preds = %1363
  %1370 = and i32 %1287, 65535
  %1371 = and i32 %1364, -65536
  %1372 = or i32 %1371, %1370
  br label %1373

; <label>:1373                                    ; preds = %1369, %1363
  %1374 = phi i32 [ %1372, %1369 ], [ %1364, %1363 ]
  %1375 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1288, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1376 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1375, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1377 = and i32 %1374, -16777216
  %1378 = icmp eq i32 %1377, 100663296
  br i1 %1378, label %1379, label %1383

; <label>:1379                                    ; preds = %1373
  %1380 = and i32 %1288, 65535
  %1381 = and i32 %1374, -65536
  %1382 = or i32 %1381, %1380
  br label %1383

; <label>:1383                                    ; preds = %1379, %1373
  %1384 = phi i32 [ %1382, %1379 ], [ %1374, %1373 ]
  %1385 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1289, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1386 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1385, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1387 = and i32 %1384, -16777216
  %1388 = icmp eq i32 %1387, 117440512
  br i1 %1388, label %1389, label %1393

; <label>:1389                                    ; preds = %1383
  %1390 = and i32 %1289, 65535
  %1391 = and i32 %1384, -65536
  %1392 = or i32 %1391, %1390
  br label %1393

; <label>:1393                                    ; preds = %1389, %1383
  %1394 = phi i32 [ %1392, %1389 ], [ %1384, %1383 ]
  %1395 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1292, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1396 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1395, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1397 = and i32 %1394, -16777216
  %1398 = icmp eq i32 %1397, 134217728
  br i1 %1398, label %1399, label %1403

; <label>:1399                                    ; preds = %1393
  %1400 = and i32 %1292, 65535
  %1401 = and i32 %1394, -65536
  %1402 = or i32 %1401, %1400
  br label %1403

; <label>:1403                                    ; preds = %1399, %1393
  %1404 = phi i32 [ %1402, %1399 ], [ %1394, %1393 ]
  %1405 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1293, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1406 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1405, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1407 = and i32 %1404, -16777216
  %1408 = icmp eq i32 %1407, 150994944
  br i1 %1408, label %1409, label %1413

; <label>:1409                                    ; preds = %1403
  %1410 = and i32 %1293, 65535
  %1411 = and i32 %1404, -65536
  %1412 = or i32 %1411, %1410
  br label %1413

; <label>:1413                                    ; preds = %1409, %1403
  %1414 = phi i32 [ %1412, %1409 ], [ %1404, %1403 ]
  %1415 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1294, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1416 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1415, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1417 = and i32 %1414, -16777216
  %1418 = icmp eq i32 %1417, 167772160
  br i1 %1418, label %1419, label %1423

; <label>:1419                                    ; preds = %1413
  %1420 = and i32 %1294, 65535
  %1421 = and i32 %1414, -65536
  %1422 = or i32 %1421, %1420
  br label %1423

; <label>:1423                                    ; preds = %1419, %1413
  %1424 = phi i32 [ %1422, %1419 ], [ %1414, %1413 ]
  %1425 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1295, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1426 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1425, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1427 = and i32 %1424, -16777216
  %1428 = icmp eq i32 %1427, 184549376
  br i1 %1428, label %1429, label %1433

; <label>:1429                                    ; preds = %1423
  %1430 = and i32 %1295, 65535
  %1431 = and i32 %1424, -65536
  %1432 = or i32 %1431, %1430
  br label %1433

; <label>:1433                                    ; preds = %1429, %1423
  %1434 = phi i32 [ %1432, %1429 ], [ %1424, %1423 ]
  %1435 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1298, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1436 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1435, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1437 = and i32 %1434, -16777216
  %1438 = icmp eq i32 %1437, 201326592
  br i1 %1438, label %1439, label %1443

; <label>:1439                                    ; preds = %1433
  %1440 = and i32 %1298, 65535
  %1441 = and i32 %1434, -65536
  %1442 = or i32 %1441, %1440
  br label %1443

; <label>:1443                                    ; preds = %1439, %1433
  %1444 = phi i32 [ %1442, %1439 ], [ %1434, %1433 ]
  %1445 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1299, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1446 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1445, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1447 = and i32 %1444, -16777216
  %1448 = icmp eq i32 %1447, 218103808
  br i1 %1448, label %1449, label %1453

; <label>:1449                                    ; preds = %1443
  %1450 = and i32 %1299, 65535
  %1451 = and i32 %1444, -65536
  %1452 = or i32 %1451, %1450
  br label %1453

; <label>:1453                                    ; preds = %1449, %1443
  %1454 = phi i32 [ %1452, %1449 ], [ %1444, %1443 ]
  %1455 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1300, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1456 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1455, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1457 = and i32 %1454, -16777216
  %1458 = icmp eq i32 %1457, 234881024
  br i1 %1458, label %1459, label %1463

; <label>:1459                                    ; preds = %1453
  %1460 = and i32 %1300, 65535
  %1461 = and i32 %1454, -65536
  %1462 = or i32 %1461, %1460
  br label %1463

; <label>:1463                                    ; preds = %1459, %1453
  %1464 = phi i32 [ %1462, %1459 ], [ %1454, %1453 ]
  %1465 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1301, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1466 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1465, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1467 = and i32 %1464, -16777216
  %1468 = icmp eq i32 %1467, 251658240
  br i1 %1468, label %1469, label %1473

; <label>:1469                                    ; preds = %1463
  %1470 = and i32 %1301, 65535
  %1471 = and i32 %1464, -65536
  %1472 = or i32 %1471, %1470
  br label %1473

; <label>:1473                                    ; preds = %1469, %1463
  %1474 = phi i32 [ %1472, %1469 ], [ %1464, %1463 ]
  %1475 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1304, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1476 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1475, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1477 = and i32 %1474, -16777216
  %1478 = icmp eq i32 %1477, 268435456
  br i1 %1478, label %1479, label %1483

; <label>:1479                                    ; preds = %1473
  %1480 = and i32 %1304, 65535
  %1481 = and i32 %1474, -65536
  %1482 = or i32 %1481, %1480
  br label %1483

; <label>:1483                                    ; preds = %1479, %1473
  %1484 = phi i32 [ %1482, %1479 ], [ %1474, %1473 ]
  %1485 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1305, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1486 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1485, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1487 = and i32 %1484, -16777216
  %1488 = icmp eq i32 %1487, 285212672
  br i1 %1488, label %1489, label %1493

; <label>:1489                                    ; preds = %1483
  %1490 = and i32 %1305, 65535
  %1491 = and i32 %1484, -65536
  %1492 = or i32 %1491, %1490
  br label %1493

; <label>:1493                                    ; preds = %1489, %1483
  %1494 = phi i32 [ %1492, %1489 ], [ %1484, %1483 ]
  %1495 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1306, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1496 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1495, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %1497 = and i32 %1494, -16777216
  %1498 = icmp eq i32 %1497, 301989888
  br i1 %1498, label %1499, label %1503

; <label>:1499                                    ; preds = %1493
  %1500 = and i32 %1306, 65535
  %1501 = and i32 %1494, -65536
  %1502 = or i32 %1501, %1500
  br label %1503

; <label>:1503                                    ; preds = %1499, %1493
  %1504 = phi i32 [ %1502, %1499 ], [ %1494, %1493 ]
  %1505 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1307, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1506 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1505, %dx.types.ResourceProperties { i32 1, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture1D<4xF32>
  %1507 = and i32 %1504, -16777216
  %1508 = icmp eq i32 %1507, 318767104
  br i1 %1508, label %1509, label %1513

; <label>:1509                                    ; preds = %1503
  %1510 = and i32 %1307, 65535
  %1511 = and i32 %1504, -65536
  %1512 = or i32 %1511, %1510
  br label %1513

; <label>:1513                                    ; preds = %1509, %1503
  %1514 = phi i32 [ %1512, %1509 ], [ %1504, %1503 ]
  %1515 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1311, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1516 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1515, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %1517 = and i32 %1514, -16777216
  %1518 = icmp eq i32 %1517, 335544320
  br i1 %1518, label %1519, label %1523

; <label>:1519                                    ; preds = %1513
  %1520 = and i32 %1311, 65535
  %1521 = and i32 %1514, -65536
  %1522 = or i32 %1521, %1520
  br label %1523

; <label>:1523                                    ; preds = %1519, %1513
  %1524 = phi i32 [ %1522, %1519 ], [ %1514, %1513 ]
  %1525 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1312, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1526 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1525, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1527 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1313, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1528 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1527, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1529 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1314, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1530 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1529, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1531 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %1317, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %1532 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1531, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %1533 = fcmp fast ogt float %1188, 0.000000e+00
  %1534 = select i1 %1533, float %717, float %667
  %1535 = select i1 %1533, float %718, float %668
  %1536 = fmul fast float %1534, %1095
  %1537 = fmul fast float %1536, %1205
  %1538 = fmul fast float %1535, %1096
  %1539 = fmul fast float %1538, %1205
  %1540 = fadd fast float %1537, %1097
  %1541 = fadd fast float %1539, %1098
  %1542 = call float @dx.op.unary.f32(i32 84, float %1540)  ; DerivCoarseY(value)
  %1543 = call float @dx.op.unary.f32(i32 84, float %1541)  ; DerivCoarseY(value)
  %1544 = call float @dx.op.unary.f32(i32 83, float %1540)  ; DerivCoarseX(value)
  %1545 = call float @dx.op.unary.f32(i32 83, float %1541)  ; DerivCoarseX(value)
  %1546 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %53, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %1547 = extractvalue %dx.types.CBufRet.f32 %1546, 0
  %1548 = fmul fast float %1547, %1544
  %1549 = fmul fast float %1547, %1545
  %1550 = extractvalue %dx.types.CBufRet.f32 %1546, 1
  %1551 = fmul fast float %1550, %1542
  %1552 = fmul fast float %1550, %1543
  %1553 = icmp ne i32 %1289, -1
  %1554 = and i32 %1524, 65535
  %1555 = icmp eq i32 %1289, %1554
  %1556 = and i1 %1553, %1555
  br i1 %1556, label %1557, label %1575

; <label>:1557                                    ; preds = %1523
  %1558 = call float @dx.op.dot2.f32(i32 54, float %1548, float %1549, float %1548, float %1549)  ; Dot2(ax,ay,bx,by)
  %1559 = call float @dx.op.dot2.f32(i32 54, float %1551, float %1552, float %1551, float %1552)  ; Dot2(ax,ay,bx,by)
  %1560 = call float @dx.op.unary.f32(i32 24, float %1558)  ; Sqrt(value)
  %1561 = call float @dx.op.unary.f32(i32 24, float %1559)  ; Sqrt(value)
  %1562 = call float @dx.op.binary.f32(i32 35, float %1560, float %1561)  ; FMax(a,b)
  %1563 = call float @dx.op.binary.f32(i32 36, float %1560, float %1561)  ; FMin(a,b)
  %1564 = fdiv fast float %1562, %1563
  %1565 = call float @dx.op.unary.f32(i32 28, float %1564)  ; Round_pi(value)
  %1566 = call float @dx.op.binary.f32(i32 36, float %1565, float 4.000000e+00)  ; FMin(a,b)
  %1567 = fmul fast float %1562, 8.192000e+03
  %1568 = fdiv fast float %1567, %1566
  %1569 = call float @dx.op.unary.f32(i32 23, float %1568)  ; Log(value)
  %1570 = fptoui float %1569 to i32
  %1571 = shl i32 %1570, 20
  %1572 = and i32 %1571, 15728640
  %1573 = and i32 %1524, -15728641
  %1574 = or i32 %1572, %1573
  br label %1575

; <label>:1575                                    ; preds = %1557, %1523
  %1576 = phi i32 [ %1574, %1557 ], [ %1524, %1523 ]
  %1577 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %32, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %1578 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1386, %dx.types.Handle %1577, float %1540, float %1541, float undef, float undef, i32 0, i32 0, i32 undef, float %1548, float %1549, float undef, float %1551, float %1552, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1579 = extractvalue %dx.types.ResRet.f32 %1578, 0
  %1580 = extractvalue %dx.types.ResRet.f32 %1578, 1
  %1581 = extractvalue %dx.types.ResRet.f32 %1578, 2
  %1582 = extractvalue %dx.types.ResRet.f32 %1578, 3
  %1583 = icmp ne i32 %1286, -1
  %1584 = and i32 %1576, 65535
  %1585 = icmp eq i32 %1286, %1584
  %1586 = and i1 %1583, %1585
  br i1 %1586, label %1587, label %1605

; <label>:1587                                    ; preds = %1575
  %1588 = call float @dx.op.dot2.f32(i32 54, float %1548, float %1549, float %1548, float %1549)  ; Dot2(ax,ay,bx,by)
  %1589 = call float @dx.op.dot2.f32(i32 54, float %1551, float %1552, float %1551, float %1552)  ; Dot2(ax,ay,bx,by)
  %1590 = call float @dx.op.unary.f32(i32 24, float %1588)  ; Sqrt(value)
  %1591 = call float @dx.op.unary.f32(i32 24, float %1589)  ; Sqrt(value)
  %1592 = call float @dx.op.binary.f32(i32 35, float %1590, float %1591)  ; FMax(a,b)
  %1593 = call float @dx.op.binary.f32(i32 36, float %1590, float %1591)  ; FMin(a,b)
  %1594 = fdiv fast float %1592, %1593
  %1595 = call float @dx.op.unary.f32(i32 28, float %1594)  ; Round_pi(value)
  %1596 = call float @dx.op.binary.f32(i32 36, float %1595, float 4.000000e+00)  ; FMin(a,b)
  %1597 = fmul fast float %1592, 8.192000e+03
  %1598 = fdiv fast float %1597, %1596
  %1599 = call float @dx.op.unary.f32(i32 23, float %1598)  ; Log(value)
  %1600 = fptoui float %1599 to i32
  %1601 = shl i32 %1600, 20
  %1602 = and i32 %1601, 15728640
  %1603 = and i32 %1576, -15728641
  %1604 = or i32 %1602, %1603
  br label %1605

; <label>:1605                                    ; preds = %1587, %1575
  %1606 = phi i32 [ %1604, %1587 ], [ %1576, %1575 ]
  %1607 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1356, %dx.types.Handle %1577, float %1540, float %1541, float undef, float undef, i32 0, i32 0, i32 undef, float %1548, float %1549, float undef, float %1551, float %1552, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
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
  %1637 = fmul fast float %1579, %1081
  %1638 = fmul fast float %1580, %1082
  %1639 = fmul fast float %1581, %1083
  %1640 = call float @dx.op.unary.f32(i32 84, float %717)  ; DerivCoarseY(value)
  %1641 = call float @dx.op.unary.f32(i32 84, float %718)  ; DerivCoarseY(value)
  %1642 = call float @dx.op.unary.f32(i32 83, float %717)  ; DerivCoarseX(value)
  %1643 = call float @dx.op.unary.f32(i32 83, float %718)  ; DerivCoarseX(value)
  %1644 = fmul fast float %1547, %1642
  %1645 = fmul fast float %1547, %1643
  %1646 = fmul fast float %1550, %1640
  %1647 = fmul fast float %1550, %1641
  %1648 = and i32 %1606, 65535
  %1649 = icmp eq i32 %1286, %1648
  %1650 = and i1 %1583, %1649
  br i1 %1650, label %1651, label %1669

; <label>:1651                                    ; preds = %1605
  %1652 = call float @dx.op.dot2.f32(i32 54, float %1644, float %1645, float %1644, float %1645)  ; Dot2(ax,ay,bx,by)
  %1653 = call float @dx.op.dot2.f32(i32 54, float %1646, float %1647, float %1646, float %1647)  ; Dot2(ax,ay,bx,by)
  %1654 = call float @dx.op.unary.f32(i32 24, float %1652)  ; Sqrt(value)
  %1655 = call float @dx.op.unary.f32(i32 24, float %1653)  ; Sqrt(value)
  %1656 = call float @dx.op.binary.f32(i32 35, float %1654, float %1655)  ; FMax(a,b)
  %1657 = call float @dx.op.binary.f32(i32 36, float %1654, float %1655)  ; FMin(a,b)
  %1658 = fdiv fast float %1656, %1657
  %1659 = call float @dx.op.unary.f32(i32 28, float %1658)  ; Round_pi(value)
  %1660 = call float @dx.op.binary.f32(i32 36, float %1659, float 4.000000e+00)  ; FMin(a,b)
  %1661 = fmul fast float %1656, 8.192000e+03
  %1662 = fdiv fast float %1661, %1660
  %1663 = call float @dx.op.unary.f32(i32 23, float %1662)  ; Log(value)
  %1664 = fptoui float %1663 to i32
  %1665 = shl i32 %1664, 20
  %1666 = and i32 %1665, 15728640
  %1667 = and i32 %1606, -15728641
  %1668 = or i32 %1666, %1667
  br label %1669

; <label>:1669                                    ; preds = %1651, %1605
  %1670 = phi i32 [ %1668, %1651 ], [ %1606, %1605 ]
  %1671 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1356, %dx.types.Handle %1577, float %717, float %718, float undef, float undef, i32 0, i32 0, i32 undef, float %1644, float %1645, float undef, float %1646, float %1647, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1672 = extractvalue %dx.types.ResRet.f32 %1671, 2
  %1673 = fmul fast float %1608, %1166
  %1674 = fcmp fast ogt float %1207, 0.000000e+00
  %1675 = select i1 %1674, float %717, float %1540
  %1676 = select i1 %1674, float %718, float %1541
  %1677 = call float @dx.op.unary.f32(i32 84, float %1675)  ; DerivCoarseY(value)
  %1678 = call float @dx.op.unary.f32(i32 84, float %1676)  ; DerivCoarseY(value)
  %1679 = call float @dx.op.unary.f32(i32 83, float %1675)  ; DerivCoarseX(value)
  %1680 = call float @dx.op.unary.f32(i32 83, float %1676)  ; DerivCoarseX(value)
  %1681 = fmul fast float %1547, %1679
  %1682 = fmul fast float %1547, %1680
  %1683 = fmul fast float %1550, %1677
  %1684 = fmul fast float %1550, %1678
  %1685 = icmp ne i32 %1293, -1
  %1686 = and i32 %1670, 65535
  %1687 = icmp eq i32 %1293, %1686
  %1688 = and i1 %1685, %1687
  br i1 %1688, label %1689, label %1707

; <label>:1689                                    ; preds = %1669
  %1690 = call float @dx.op.dot2.f32(i32 54, float %1681, float %1682, float %1681, float %1682)  ; Dot2(ax,ay,bx,by)
  %1691 = call float @dx.op.dot2.f32(i32 54, float %1683, float %1684, float %1683, float %1684)  ; Dot2(ax,ay,bx,by)
  %1692 = call float @dx.op.unary.f32(i32 24, float %1690)  ; Sqrt(value)
  %1693 = call float @dx.op.unary.f32(i32 24, float %1691)  ; Sqrt(value)
  %1694 = call float @dx.op.binary.f32(i32 35, float %1692, float %1693)  ; FMax(a,b)
  %1695 = call float @dx.op.binary.f32(i32 36, float %1692, float %1693)  ; FMin(a,b)
  %1696 = fdiv fast float %1694, %1695
  %1697 = call float @dx.op.unary.f32(i32 28, float %1696)  ; Round_pi(value)
  %1698 = call float @dx.op.binary.f32(i32 36, float %1697, float 4.000000e+00)  ; FMin(a,b)
  %1699 = fmul fast float %1694, 8.192000e+03
  %1700 = fdiv fast float %1699, %1698
  %1701 = call float @dx.op.unary.f32(i32 23, float %1700)  ; Log(value)
  %1702 = fptoui float %1701 to i32
  %1703 = shl i32 %1702, 20
  %1704 = and i32 %1703, 15728640
  %1705 = and i32 %1670, -15728641
  %1706 = or i32 %1704, %1705
  br label %1707

; <label>:1707                                    ; preds = %1689, %1669
  %1708 = phi i32 [ %1706, %1689 ], [ %1670, %1669 ]
  %1709 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1406, %dx.types.Handle %1577, float %1675, float %1676, float undef, float undef, i32 0, i32 0, i32 undef, float %1681, float %1682, float undef, float %1683, float %1684, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1710 = extractvalue %dx.types.ResRet.f32 %1709, 0
  %1711 = extractvalue %dx.types.ResRet.f32 %1709, 1
  %1712 = extractvalue %dx.types.ResRet.f32 %1709, 2
  %1713 = extractvalue %dx.types.ResRet.f32 %1709, 3
  %1714 = fcmp fast ogt float %1186, 0.000000e+00
  %1715 = select i1 %1714, float %1672, float %1610
  %1716 = fcmp fast ogt float %1215, 0.000000e+00
  br i1 %1716, label %1718, label %1717, !dx.controlflow.hints !85

; <label>:1717                                    ; preds = %1707
  br label %1718

; <label>:1718                                    ; preds = %1717, %1707
  %1719 = phi float [ %1540, %1717 ], [ %1541, %1707 ]
  %1720 = phi float [ %1541, %1717 ], [ %1540, %1707 ]
  %1721 = fmul fast float %1719, %1214
  %1722 = fmul fast float %1720, %1214
  %1723 = fcmp fast ogt float %1216, 0.000000e+00
  br i1 %1723, label %1724, label %1729, !dx.controlflow.hints !86

; <label>:1724                                    ; preds = %1718
  %1725 = fmul fast float %1721, %1099
  %1726 = fmul fast float %1722, %1100
  %1727 = fadd fast float %1725, %1101
  %1728 = fadd fast float %1726, %1102
  br label %1729

; <label>:1729                                    ; preds = %1724, %1718
  %1730 = phi float [ %1727, %1724 ], [ %1721, %1718 ]
  %1731 = phi float [ %1728, %1724 ], [ %1722, %1718 ]
  %1732 = call float @dx.op.unary.f32(i32 84, float %1730)  ; DerivCoarseY(value)
  %1733 = call float @dx.op.unary.f32(i32 84, float %1731)  ; DerivCoarseY(value)
  %1734 = call float @dx.op.unary.f32(i32 83, float %1730)  ; DerivCoarseX(value)
  %1735 = call float @dx.op.unary.f32(i32 83, float %1731)  ; DerivCoarseX(value)
  %1736 = fmul fast float %1547, %1734
  %1737 = fmul fast float %1547, %1735
  %1738 = fmul fast float %1550, %1732
  %1739 = fmul fast float %1550, %1733
  %1740 = icmp ne i32 %1295, -1
  %1741 = and i32 %1708, 65535
  %1742 = icmp eq i32 %1295, %1741
  %1743 = and i1 %1740, %1742
  br i1 %1743, label %1744, label %1762

; <label>:1744                                    ; preds = %1729
  %1745 = call float @dx.op.dot2.f32(i32 54, float %1736, float %1737, float %1736, float %1737)  ; Dot2(ax,ay,bx,by)
  %1746 = call float @dx.op.dot2.f32(i32 54, float %1738, float %1739, float %1738, float %1739)  ; Dot2(ax,ay,bx,by)
  %1747 = call float @dx.op.unary.f32(i32 24, float %1745)  ; Sqrt(value)
  %1748 = call float @dx.op.unary.f32(i32 24, float %1746)  ; Sqrt(value)
  %1749 = call float @dx.op.binary.f32(i32 35, float %1747, float %1748)  ; FMax(a,b)
  %1750 = call float @dx.op.binary.f32(i32 36, float %1747, float %1748)  ; FMin(a,b)
  %1751 = fdiv fast float %1749, %1750
  %1752 = call float @dx.op.unary.f32(i32 28, float %1751)  ; Round_pi(value)
  %1753 = call float @dx.op.binary.f32(i32 36, float %1752, float 4.000000e+00)  ; FMin(a,b)
  %1754 = fmul fast float %1749, 8.192000e+03
  %1755 = fdiv fast float %1754, %1753
  %1756 = call float @dx.op.unary.f32(i32 23, float %1755)  ; Log(value)
  %1757 = fptoui float %1756 to i32
  %1758 = shl i32 %1757, 20
  %1759 = and i32 %1758, 15728640
  %1760 = and i32 %1708, -15728641
  %1761 = or i32 %1759, %1760
  br label %1762

; <label>:1762                                    ; preds = %1744, %1729
  %1763 = phi i32 [ %1761, %1744 ], [ %1708, %1729 ]
  %1764 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1426, %dx.types.Handle %1577, float %1730, float %1731, float undef, float undef, i32 0, i32 0, i32 undef, float %1736, float %1737, float undef, float %1738, float %1739, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1765 = extractvalue %dx.types.ResRet.f32 %1764, 0
  %1766 = extractvalue %dx.types.ResRet.f32 %1764, 1
  %1767 = extractvalue %dx.types.ResRet.f32 %1764, 2
  %1768 = extractvalue %dx.types.ResRet.f32 %1764, 3
  %1769 = fmul fast float %1766, 2.000000e+00
  %1770 = fmul fast float %1768, 2.000000e+00
  %1771 = fadd fast float %1769, -1.000000e+00
  %1772 = fadd fast float %1770, -1.000000e+00
  %1773 = fmul fast float %1771, %1771
  %1774 = fcmp fast ogt float %1771, 0.000000e+00
  %1775 = fsub fast float -0.000000e+00, %1773
  %1776 = select i1 %1774, float %1773, float %1775
  %1777 = fmul fast float %1772, %1772
  %1778 = fcmp fast ogt float %1772, 0.000000e+00
  %1779 = fsub fast float -0.000000e+00, %1777
  %1780 = select i1 %1778, float %1777, float %1779
  %1781 = fadd fast float %1776, %1780
  %1782 = fmul fast float %1781, 5.000000e-01
  %1783 = fsub fast float %1776, %1780
  %1784 = fmul fast float %1783, 5.000000e-01
  %1785 = call float @dx.op.unary.f32(i32 6, float %1782)  ; FAbs(value)
  %1786 = fsub fast float 1.000000e+00, %1785
  %1787 = call float @dx.op.unary.f32(i32 6, float %1784)  ; FAbs(value)
  %1788 = fsub fast float %1786, %1787
  %1789 = call float @dx.op.dot3.f32(i32 55, float %1782, float %1784, float %1788, float %1782, float %1784, float %1788)  ; Dot3(ax,ay,az,bx,by,bz)
  %1790 = call float @dx.op.unary.f32(i32 25, float %1789)  ; Rsqrt(value)
  %1791 = fmul fast float %1782, %1790
  %1792 = fmul fast float %1784, %1790
  %1793 = icmp ne i32 %1294, -1
  %1794 = and i32 %1763, 65535
  %1795 = icmp eq i32 %1294, %1794
  %1796 = and i1 %1793, %1795
  br i1 %1796, label %1797, label %1815

; <label>:1797                                    ; preds = %1762
  %1798 = call float @dx.op.dot2.f32(i32 54, float %1736, float %1737, float %1736, float %1737)  ; Dot2(ax,ay,bx,by)
  %1799 = call float @dx.op.dot2.f32(i32 54, float %1738, float %1739, float %1738, float %1739)  ; Dot2(ax,ay,bx,by)
  %1800 = call float @dx.op.unary.f32(i32 24, float %1798)  ; Sqrt(value)
  %1801 = call float @dx.op.unary.f32(i32 24, float %1799)  ; Sqrt(value)
  %1802 = call float @dx.op.binary.f32(i32 35, float %1800, float %1801)  ; FMax(a,b)
  %1803 = call float @dx.op.binary.f32(i32 36, float %1800, float %1801)  ; FMin(a,b)
  %1804 = fdiv fast float %1802, %1803
  %1805 = call float @dx.op.unary.f32(i32 28, float %1804)  ; Round_pi(value)
  %1806 = call float @dx.op.binary.f32(i32 36, float %1805, float 4.000000e+00)  ; FMin(a,b)
  %1807 = fmul fast float %1802, 8.192000e+03
  %1808 = fdiv fast float %1807, %1806
  %1809 = call float @dx.op.unary.f32(i32 23, float %1808)  ; Log(value)
  %1810 = fptoui float %1809 to i32
  %1811 = shl i32 %1810, 20
  %1812 = and i32 %1811, 15728640
  %1813 = and i32 %1763, -15728641
  %1814 = or i32 %1812, %1813
  br label %1815

; <label>:1815                                    ; preds = %1797, %1762
  %1816 = phi i32 [ %1814, %1797 ], [ %1763, %1762 ]
  %1817 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1416, %dx.types.Handle %1577, float %1730, float %1731, float undef, float undef, i32 0, i32 0, i32 undef, float %1736, float %1737, float undef, float %1738, float %1739, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1818 = extractvalue %dx.types.ResRet.f32 %1817, 0
  %1819 = extractvalue %dx.types.ResRet.f32 %1817, 1
  %1820 = extractvalue %dx.types.ResRet.f32 %1817, 2
  %1821 = extractvalue %dx.types.ResRet.f32 %1817, 3
  %1822 = fsub fast float 1.000000e+00, %1821
  br i1 %1716, label %1823, label %1826, !dx.controlflow.hints !87

; <label>:1823                                    ; preds = %1815
  %1824 = fsub fast float -0.000000e+00, %1792
  %1825 = fsub fast float -0.000000e+00, %1791
  br label %1826

; <label>:1826                                    ; preds = %1823, %1815
  %1827 = phi float [ %1824, %1823 ], [ %1791, %1815 ]
  %1828 = phi float [ %1825, %1823 ], [ %1792, %1815 ]
  %1829 = fcmp fast ogt float %1225, 0.000000e+00
  br i1 %1829, label %1831, label %1830, !dx.controlflow.hints !85

; <label>:1830                                    ; preds = %1826
  br label %1831

; <label>:1831                                    ; preds = %1830, %1826
  %1832 = phi float [ %1540, %1830 ], [ %1541, %1826 ]
  %1833 = phi float [ %1541, %1830 ], [ %1540, %1826 ]
  %1834 = fmul fast float %1832, %1224
  %1835 = fmul fast float %1833, %1224
  %1836 = fcmp fast ogt float %1226, 0.000000e+00
  br i1 %1836, label %1837, label %1842, !dx.controlflow.hints !86

; <label>:1837                                    ; preds = %1831
  %1838 = fmul fast float %1834, %1107
  %1839 = fmul fast float %1835, %1108
  %1840 = fadd fast float %1838, %1109
  %1841 = fadd fast float %1839, %1110
  br label %1842

; <label>:1842                                    ; preds = %1837, %1831
  %1843 = phi float [ %1840, %1837 ], [ %1834, %1831 ]
  %1844 = phi float [ %1841, %1837 ], [ %1835, %1831 ]
  %1845 = call float @dx.op.unary.f32(i32 84, float %1843)  ; DerivCoarseY(value)
  %1846 = call float @dx.op.unary.f32(i32 84, float %1844)  ; DerivCoarseY(value)
  %1847 = call float @dx.op.unary.f32(i32 83, float %1843)  ; DerivCoarseX(value)
  %1848 = call float @dx.op.unary.f32(i32 83, float %1844)  ; DerivCoarseX(value)
  %1849 = fmul fast float %1547, %1847
  %1850 = fmul fast float %1547, %1848
  %1851 = fmul fast float %1550, %1845
  %1852 = fmul fast float %1550, %1846
  %1853 = icmp ne i32 %1299, -1
  %1854 = and i32 %1816, 65535
  %1855 = icmp eq i32 %1299, %1854
  %1856 = and i1 %1853, %1855
  br i1 %1856, label %1857, label %1875

; <label>:1857                                    ; preds = %1842
  %1858 = call float @dx.op.dot2.f32(i32 54, float %1849, float %1850, float %1849, float %1850)  ; Dot2(ax,ay,bx,by)
  %1859 = call float @dx.op.dot2.f32(i32 54, float %1851, float %1852, float %1851, float %1852)  ; Dot2(ax,ay,bx,by)
  %1860 = call float @dx.op.unary.f32(i32 24, float %1858)  ; Sqrt(value)
  %1861 = call float @dx.op.unary.f32(i32 24, float %1859)  ; Sqrt(value)
  %1862 = call float @dx.op.binary.f32(i32 35, float %1860, float %1861)  ; FMax(a,b)
  %1863 = call float @dx.op.binary.f32(i32 36, float %1860, float %1861)  ; FMin(a,b)
  %1864 = fdiv fast float %1862, %1863
  %1865 = call float @dx.op.unary.f32(i32 28, float %1864)  ; Round_pi(value)
  %1866 = call float @dx.op.binary.f32(i32 36, float %1865, float 4.000000e+00)  ; FMin(a,b)
  %1867 = fmul fast float %1862, 8.192000e+03
  %1868 = fdiv fast float %1867, %1866
  %1869 = call float @dx.op.unary.f32(i32 23, float %1868)  ; Log(value)
  %1870 = fptoui float %1869 to i32
  %1871 = shl i32 %1870, 20
  %1872 = and i32 %1871, 15728640
  %1873 = and i32 %1816, -15728641
  %1874 = or i32 %1872, %1873
  br label %1875

; <label>:1875                                    ; preds = %1857, %1842
  %1876 = phi i32 [ %1874, %1857 ], [ %1816, %1842 ]
  %1877 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1446, %dx.types.Handle %1577, float %1843, float %1844, float undef, float undef, i32 0, i32 0, i32 undef, float %1849, float %1850, float undef, float %1851, float %1852, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1878 = extractvalue %dx.types.ResRet.f32 %1877, 0
  %1879 = extractvalue %dx.types.ResRet.f32 %1877, 1
  %1880 = extractvalue %dx.types.ResRet.f32 %1877, 2
  %1881 = extractvalue %dx.types.ResRet.f32 %1877, 3
  %1882 = fmul fast float %1879, 2.000000e+00
  %1883 = fmul fast float %1881, 2.000000e+00
  %1884 = fadd fast float %1882, -1.000000e+00
  %1885 = fadd fast float %1883, -1.000000e+00
  %1886 = fmul fast float %1884, %1884
  %1887 = fcmp fast ogt float %1884, 0.000000e+00
  %1888 = fsub fast float -0.000000e+00, %1886
  %1889 = select i1 %1887, float %1886, float %1888
  %1890 = fmul fast float %1885, %1885
  %1891 = fcmp fast ogt float %1885, 0.000000e+00
  %1892 = fsub fast float -0.000000e+00, %1890
  %1893 = select i1 %1891, float %1890, float %1892
  %1894 = fadd fast float %1889, %1893
  %1895 = fmul fast float %1894, 5.000000e-01
  %1896 = fsub fast float %1889, %1893
  %1897 = fmul fast float %1896, 5.000000e-01
  %1898 = call float @dx.op.unary.f32(i32 6, float %1895)  ; FAbs(value)
  %1899 = fsub fast float 1.000000e+00, %1898
  %1900 = call float @dx.op.unary.f32(i32 6, float %1897)  ; FAbs(value)
  %1901 = fsub fast float %1899, %1900
  %1902 = call float @dx.op.dot3.f32(i32 55, float %1895, float %1897, float %1901, float %1895, float %1897, float %1901)  ; Dot3(ax,ay,az,bx,by,bz)
  %1903 = call float @dx.op.unary.f32(i32 25, float %1902)  ; Rsqrt(value)
  %1904 = fmul fast float %1895, %1903
  %1905 = fmul fast float %1897, %1903
  %1906 = icmp ne i32 %1298, -1
  %1907 = and i32 %1876, 65535
  %1908 = icmp eq i32 %1298, %1907
  %1909 = and i1 %1906, %1908
  br i1 %1909, label %1910, label %1928

; <label>:1910                                    ; preds = %1875
  %1911 = call float @dx.op.dot2.f32(i32 54, float %1849, float %1850, float %1849, float %1850)  ; Dot2(ax,ay,bx,by)
  %1912 = call float @dx.op.dot2.f32(i32 54, float %1851, float %1852, float %1851, float %1852)  ; Dot2(ax,ay,bx,by)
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
  %1926 = and i32 %1876, -15728641
  %1927 = or i32 %1925, %1926
  br label %1928

; <label>:1928                                    ; preds = %1910, %1875
  %1929 = phi i32 [ %1927, %1910 ], [ %1876, %1875 ]
  %1930 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1436, %dx.types.Handle %1577, float %1843, float %1844, float undef, float undef, i32 0, i32 0, i32 undef, float %1849, float %1850, float undef, float %1851, float %1852, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1931 = extractvalue %dx.types.ResRet.f32 %1930, 0
  %1932 = extractvalue %dx.types.ResRet.f32 %1930, 1
  %1933 = extractvalue %dx.types.ResRet.f32 %1930, 2
  %1934 = extractvalue %dx.types.ResRet.f32 %1930, 3
  %1935 = fsub fast float 1.000000e+00, %1934
  br i1 %1829, label %1936, label %1939, !dx.controlflow.hints !87

; <label>:1936                                    ; preds = %1928
  %1937 = fsub fast float -0.000000e+00, %1905
  %1938 = fsub fast float -0.000000e+00, %1904
  br label %1939

; <label>:1939                                    ; preds = %1936, %1928
  %1940 = phi float [ %1937, %1936 ], [ %1904, %1928 ]
  %1941 = phi float [ %1938, %1936 ], [ %1905, %1928 ]
  %1942 = fcmp fast ogt float %1237, 0.000000e+00
  br i1 %1942, label %1944, label %1943, !dx.controlflow.hints !85

; <label>:1943                                    ; preds = %1939
  br label %1944

; <label>:1944                                    ; preds = %1943, %1939
  %1945 = phi float [ %1540, %1943 ], [ %1541, %1939 ]
  %1946 = phi float [ %1541, %1943 ], [ %1540, %1939 ]
  %1947 = fmul fast float %1945, %1236
  %1948 = fmul fast float %1946, %1236
  %1949 = fcmp fast ogt float %1238, 0.000000e+00
  br i1 %1949, label %1950, label %1955, !dx.controlflow.hints !86

; <label>:1950                                    ; preds = %1944
  %1951 = fmul fast float %1947, %1115
  %1952 = fmul fast float %1948, %1116
  %1953 = fadd fast float %1951, %1117
  %1954 = fadd fast float %1952, %1118
  br label %1955

; <label>:1955                                    ; preds = %1950, %1944
  %1956 = phi float [ %1953, %1950 ], [ %1947, %1944 ]
  %1957 = phi float [ %1954, %1950 ], [ %1948, %1944 ]
  %1958 = call float @dx.op.unary.f32(i32 84, float %1956)  ; DerivCoarseY(value)
  %1959 = call float @dx.op.unary.f32(i32 84, float %1957)  ; DerivCoarseY(value)
  %1960 = call float @dx.op.unary.f32(i32 83, float %1956)  ; DerivCoarseX(value)
  %1961 = call float @dx.op.unary.f32(i32 83, float %1957)  ; DerivCoarseX(value)
  %1962 = fmul fast float %1547, %1960
  %1963 = fmul fast float %1547, %1961
  %1964 = fmul fast float %1550, %1958
  %1965 = fmul fast float %1550, %1959
  %1966 = icmp ne i32 %1301, -1
  %1967 = and i32 %1929, 65535
  %1968 = icmp eq i32 %1301, %1967
  %1969 = and i1 %1966, %1968
  br i1 %1969, label %1970, label %1988

; <label>:1970                                    ; preds = %1955
  %1971 = call float @dx.op.dot2.f32(i32 54, float %1962, float %1963, float %1962, float %1963)  ; Dot2(ax,ay,bx,by)
  %1972 = call float @dx.op.dot2.f32(i32 54, float %1964, float %1965, float %1964, float %1965)  ; Dot2(ax,ay,bx,by)
  %1973 = call float @dx.op.unary.f32(i32 24, float %1971)  ; Sqrt(value)
  %1974 = call float @dx.op.unary.f32(i32 24, float %1972)  ; Sqrt(value)
  %1975 = call float @dx.op.binary.f32(i32 35, float %1973, float %1974)  ; FMax(a,b)
  %1976 = call float @dx.op.binary.f32(i32 36, float %1973, float %1974)  ; FMin(a,b)
  %1977 = fdiv fast float %1975, %1976
  %1978 = call float @dx.op.unary.f32(i32 28, float %1977)  ; Round_pi(value)
  %1979 = call float @dx.op.binary.f32(i32 36, float %1978, float 4.000000e+00)  ; FMin(a,b)
  %1980 = fmul fast float %1975, 8.192000e+03
  %1981 = fdiv fast float %1980, %1979
  %1982 = call float @dx.op.unary.f32(i32 23, float %1981)  ; Log(value)
  %1983 = fptoui float %1982 to i32
  %1984 = shl i32 %1983, 20
  %1985 = and i32 %1984, 15728640
  %1986 = and i32 %1929, -15728641
  %1987 = or i32 %1985, %1986
  br label %1988

; <label>:1988                                    ; preds = %1970, %1955
  %1989 = phi i32 [ %1987, %1970 ], [ %1929, %1955 ]
  %1990 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1466, %dx.types.Handle %1577, float %1956, float %1957, float undef, float undef, i32 0, i32 0, i32 undef, float %1962, float %1963, float undef, float %1964, float %1965, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %1991 = extractvalue %dx.types.ResRet.f32 %1990, 0
  %1992 = extractvalue %dx.types.ResRet.f32 %1990, 1
  %1993 = extractvalue %dx.types.ResRet.f32 %1990, 2
  %1994 = extractvalue %dx.types.ResRet.f32 %1990, 3
  %1995 = fmul fast float %1992, 2.000000e+00
  %1996 = fmul fast float %1994, 2.000000e+00
  %1997 = fadd fast float %1995, -1.000000e+00
  %1998 = fadd fast float %1996, -1.000000e+00
  %1999 = fmul fast float %1997, %1997
  %2000 = fcmp fast ogt float %1997, 0.000000e+00
  %2001 = fsub fast float -0.000000e+00, %1999
  %2002 = select i1 %2000, float %1999, float %2001
  %2003 = fmul fast float %1998, %1998
  %2004 = fcmp fast ogt float %1998, 0.000000e+00
  %2005 = fsub fast float -0.000000e+00, %2003
  %2006 = select i1 %2004, float %2003, float %2005
  %2007 = fadd fast float %2002, %2006
  %2008 = fmul fast float %2007, 5.000000e-01
  %2009 = fsub fast float %2002, %2006
  %2010 = fmul fast float %2009, 5.000000e-01
  %2011 = call float @dx.op.unary.f32(i32 6, float %2008)  ; FAbs(value)
  %2012 = fsub fast float 1.000000e+00, %2011
  %2013 = call float @dx.op.unary.f32(i32 6, float %2010)  ; FAbs(value)
  %2014 = fsub fast float %2012, %2013
  %2015 = call float @dx.op.dot3.f32(i32 55, float %2008, float %2010, float %2014, float %2008, float %2010, float %2014)  ; Dot3(ax,ay,az,bx,by,bz)
  %2016 = call float @dx.op.unary.f32(i32 25, float %2015)  ; Rsqrt(value)
  %2017 = fmul fast float %2008, %2016
  %2018 = fmul fast float %2010, %2016
  %2019 = icmp ne i32 %1300, -1
  %2020 = and i32 %1989, 65535
  %2021 = icmp eq i32 %1300, %2020
  %2022 = and i1 %2019, %2021
  br i1 %2022, label %2023, label %2041

; <label>:2023                                    ; preds = %1988
  %2024 = call float @dx.op.dot2.f32(i32 54, float %1962, float %1963, float %1962, float %1963)  ; Dot2(ax,ay,bx,by)
  %2025 = call float @dx.op.dot2.f32(i32 54, float %1964, float %1965, float %1964, float %1965)  ; Dot2(ax,ay,bx,by)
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
  %2039 = and i32 %1989, -15728641
  %2040 = or i32 %2038, %2039
  br label %2041

; <label>:2041                                    ; preds = %2023, %1988
  %2042 = phi i32 [ %2040, %2023 ], [ %1989, %1988 ]
  %2043 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1456, %dx.types.Handle %1577, float %1956, float %1957, float undef, float undef, i32 0, i32 0, i32 undef, float %1962, float %1963, float undef, float %1964, float %1965, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2044 = extractvalue %dx.types.ResRet.f32 %2043, 0
  %2045 = extractvalue %dx.types.ResRet.f32 %2043, 1
  %2046 = extractvalue %dx.types.ResRet.f32 %2043, 2
  %2047 = extractvalue %dx.types.ResRet.f32 %2043, 3
  %2048 = fsub fast float 1.000000e+00, %2047
  br i1 %1942, label %2049, label %2052, !dx.controlflow.hints !87

; <label>:2049                                    ; preds = %2041
  %2050 = fsub fast float -0.000000e+00, %2018
  %2051 = fsub fast float -0.000000e+00, %2017
  br label %2052

; <label>:2052                                    ; preds = %2049, %2041
  %2053 = phi float [ %2050, %2049 ], [ %2017, %2041 ]
  %2054 = phi float [ %2051, %2049 ], [ %2018, %2041 ]
  %2055 = fcmp fast ogt float %1208, 0.000000e+00
  br i1 %2055, label %2057, label %2056, !dx.controlflow.hints !88

; <label>:2056                                    ; preds = %2052
  br label %2057

; <label>:2057                                    ; preds = %2056, %2052
  %2058 = phi float [ %1637, %2056 ], [ 5.000000e-01, %2052 ]
  %2059 = phi float [ %1638, %2056 ], [ 5.000000e-01, %2052 ]
  %2060 = phi float [ %1639, %2056 ], [ 5.000000e-01, %2052 ]
  %2061 = call float @dx.op.binary.f32(i32 36, float 1.000000e+00, float %1715)  ; FMin(a,b)
  br i1 %2055, label %2063, label %2062, !dx.controlflow.hints !89

; <label>:2062                                    ; preds = %2057
  br label %2063

; <label>:2063                                    ; preds = %2062, %2057
  %2064 = phi float [ %1673, %2062 ], [ 5.000000e-01, %2057 ]
  %2065 = fcmp fast ogt float %1210, 0.000000e+00
  br i1 %2065, label %2066, label %2067, !dx.controlflow.hints !90

; <label>:2066                                    ; preds = %2063
  br label %2067

; <label>:2067                                    ; preds = %2066, %2063
  %2068 = phi float [ %1710, %2066 ], [ 0.000000e+00, %2063 ]
  %2069 = fcmp fast ogt float %1222, 0.000000e+00
  br i1 %2069, label %2071, label %2070, !dx.controlflow.hints !91

; <label>:2070                                    ; preds = %2067
  br label %2071

; <label>:2071                                    ; preds = %2070, %2067
  %2072 = phi float [ 1.000000e+00, %2070 ], [ %1767, %2067 ]
  %2073 = call float @dx.op.unary.f32(i32 24, float %1818)  ; Sqrt(value)
  %2074 = call float @dx.op.unary.f32(i32 24, float %1819)  ; Sqrt(value)
  %2075 = call float @dx.op.unary.f32(i32 24, float %1820)  ; Sqrt(value)
  %2076 = fmul fast float %1217, 2.000000e+00
  %2077 = fcmp fast ogt float %1209, 0.000000e+00
  %2078 = fsub fast float 1.000000e+00, %1220
  %2079 = fadd fast float %1221, 1.000000e+00
  %2080 = fmul fast float %2079, %2078
  %2081 = fsub fast float %1221, %2080
  %2082 = fcmp fast oeq float %1221, 0.000000e+00
  %2083 = select i1 %2082, float 0x3F1A36E2E0000000, float %1221
  br i1 %2077, label %2084, label %2094, !dx.controlflow.hints !92

; <label>:2084                                    ; preds = %2071
  %2085 = fmul fast float %2072, %2068
  %2086 = fadd fast float %2081, %2085
  %2087 = call float @dx.op.unary.f32(i32 7, float %2086)  ; Saturate(value)
  %2088 = fdiv fast float %2087, %2083
  %2089 = call float @dx.op.unary.f32(i32 7, float %2088)  ; Saturate(value)
  %2090 = fmul fast float %2089, 2.000000e+00
  %2091 = fsub fast float 3.000000e+00, %2090
  %2092 = fmul fast float %2089, %2089
  %2093 = fmul fast float %2092, %2091
  br label %2104

; <label>:2094                                    ; preds = %2071
  %2095 = fadd fast float %2081, %2072
  %2096 = call float @dx.op.unary.f32(i32 7, float %2095)  ; Saturate(value)
  %2097 = fdiv fast float %2096, %2083
  %2098 = call float @dx.op.unary.f32(i32 7, float %2097)  ; Saturate(value)
  %2099 = fmul fast float %2098, 2.000000e+00
  %2100 = fsub fast float 3.000000e+00, %2099
  %2101 = fmul fast float %2098, %2098
  %2102 = fmul fast float %2101, %2068
  %2103 = fmul fast float %2102, %2100
  br label %2104

; <label>:2104                                    ; preds = %2094, %2084
  %2105 = phi float [ %2093, %2084 ], [ %2103, %2094 ]
  %2106 = fmul fast float %2076, %1765
  %2107 = fmul fast float %1218, 2.000000e+00
  %2108 = fmul fast float %1219, 2.000000e+00
  %2109 = fmul fast float %1103, 2.000000e+00
  %2110 = fmul fast float %2109, %2073
  %2111 = fmul fast float %1104, 2.000000e+00
  %2112 = fmul fast float %2111, %2074
  %2113 = fmul fast float %1105, 2.000000e+00
  %2114 = fmul fast float %2113, %2075
  %2115 = fmul fast float %2107, %1822
  %2116 = fmul fast float %2110, %2110
  %2117 = fmul fast float %2112, %2112
  %2118 = fmul fast float %2114, %2114
  %2119 = fmul fast float %1827, %2108
  %2120 = fmul fast float %1828, %2108
  %2121 = call float @dx.op.dot3.f32(i32 55, float %2119, float %2120, float 1.000000e+00, float %2119, float %2120, float 1.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %2122 = call float @dx.op.unary.f32(i32 25, float %2121)  ; Rsqrt(value)
  %2123 = fsub fast float %2106, %2064
  %2124 = fmul fast float %2123, %1145
  %2125 = fmul fast float %2124, %2105
  %2126 = fadd fast float %2125, %2064
  %2127 = fsub fast float %2116, %2058
  %2128 = fsub fast float %2117, %2059
  %2129 = fsub fast float %2118, %2060
  %2130 = fmul fast float %2127, %1106
  %2131 = fmul fast float %2130, %2105
  %2132 = fmul fast float %2128, %1106
  %2133 = fmul fast float %2132, %2105
  %2134 = fmul fast float %2129, %1106
  %2135 = fmul fast float %2134, %2105
  %2136 = fadd fast float %2131, %2058
  %2137 = fadd fast float %2133, %2059
  %2138 = fadd fast float %2135, %2060
  %2139 = fadd fast float %2122, -1.000000e+00
  %2140 = fmul fast float %2105, %2119
  %2141 = fmul fast float %2140, %2122
  %2142 = fmul fast float %2105, %2120
  %2143 = fmul fast float %2142, %2122
  %2144 = fmul fast float %2139, %2105
  %2145 = fadd fast float %2144, 1.000000e+00
  %2146 = fsub fast float %2115, %1167
  %2147 = fmul fast float %2105, %2146
  %2148 = fadd fast float %2147, %1167
  %2149 = fmul fast float %1233, 2.000000e+00
  %2150 = fmul fast float %2105, %1767
  %2151 = fadd fast float %2149, -1.000000e+00
  %2152 = fadd fast float %2151, %2150
  %2153 = call float @dx.op.unary.f32(i32 7, float %2152)  ; Saturate(value)
  %2154 = fsub fast float %1880, %2153
  %2155 = call float @dx.op.unary.f32(i32 7, float %2154)  ; Saturate(value)
  %2156 = fcmp fast ogt float %1233, 0.000000e+00
  br i1 %2156, label %2158, label %2157, !dx.controlflow.hints !93

; <label>:2157                                    ; preds = %2104
  br label %2158

; <label>:2158                                    ; preds = %2157, %2104
  %2159 = phi float [ %1880, %2157 ], [ %2155, %2104 ]
  %2160 = fcmp fast ogt float %1211, 0.000000e+00
  br i1 %2160, label %2161, label %2162, !dx.controlflow.hints !90

; <label>:2161                                    ; preds = %2158
  br label %2162

; <label>:2162                                    ; preds = %2161, %2158
  %2163 = phi float [ %1711, %2161 ], [ 0.000000e+00, %2158 ]
  %2164 = fcmp fast ogt float %1232, 0.000000e+00
  br i1 %2164, label %2166, label %2165, !dx.controlflow.hints !91

; <label>:2165                                    ; preds = %2162
  br label %2166

; <label>:2166                                    ; preds = %2165, %2162
  %2167 = phi float [ 1.000000e+00, %2165 ], [ %2159, %2162 ]
  %2168 = call float @dx.op.unary.f32(i32 24, float %1931)  ; Sqrt(value)
  %2169 = call float @dx.op.unary.f32(i32 24, float %1932)  ; Sqrt(value)
  %2170 = call float @dx.op.unary.f32(i32 24, float %1933)  ; Sqrt(value)
  %2171 = fmul fast float %1227, 2.000000e+00
  %2172 = fsub fast float 1.000000e+00, %1230
  %2173 = fadd fast float %1231, 1.000000e+00
  %2174 = fmul fast float %2173, %2172
  %2175 = fsub fast float %1231, %2174
  %2176 = fcmp fast oeq float %1231, 0.000000e+00
  %2177 = select i1 %2176, float 0x3F1A36E2E0000000, float %1231
  br i1 %2077, label %2178, label %2206, !dx.controlflow.hints !92

; <label>:2178                                    ; preds = %2166
  %2179 = fmul fast float %2167, %2163
  %2180 = fmul fast float %2167, %2163
  %2181 = fmul fast float %2167, %2163
  %2182 = fadd fast float %2175, %2179
  %2183 = fadd fast float %2175, %2180
  %2184 = fadd fast float %2175, %2181
  %2185 = call float @dx.op.unary.f32(i32 7, float %2182)  ; Saturate(value)
  %2186 = call float @dx.op.unary.f32(i32 7, float %2183)  ; Saturate(value)
  %2187 = call float @dx.op.unary.f32(i32 7, float %2184)  ; Saturate(value)
  %2188 = fdiv fast float %2185, %2177
  %2189 = call float @dx.op.unary.f32(i32 7, float %2188)  ; Saturate(value)
  %2190 = fmul fast float %2189, 2.000000e+00
  %2191 = fsub fast float 3.000000e+00, %2190
  %2192 = fmul fast float %2189, %2189
  %2193 = fmul fast float %2192, %2191
  %2194 = fdiv fast float %2186, %2177
  %2195 = call float @dx.op.unary.f32(i32 7, float %2194)  ; Saturate(value)
  %2196 = fmul fast float %2195, 2.000000e+00
  %2197 = fsub fast float 3.000000e+00, %2196
  %2198 = fmul fast float %2195, %2195
  %2199 = fmul fast float %2198, %2197
  %2200 = fdiv fast float %2187, %2177
  %2201 = call float @dx.op.unary.f32(i32 7, float %2200)  ; Saturate(value)
  %2202 = fmul fast float %2201, 2.000000e+00
  %2203 = fsub fast float 3.000000e+00, %2202
  %2204 = fmul fast float %2201, %2201
  %2205 = fmul fast float %2204, %2203
  br label %2234

; <label>:2206                                    ; preds = %2166
  %2207 = fadd fast float %2175, %2167
  %2208 = fadd fast float %2175, %2167
  %2209 = fadd fast float %2175, %2167
  %2210 = call float @dx.op.unary.f32(i32 7, float %2207)  ; Saturate(value)
  %2211 = call float @dx.op.unary.f32(i32 7, float %2208)  ; Saturate(value)
  %2212 = call float @dx.op.unary.f32(i32 7, float %2209)  ; Saturate(value)
  %2213 = fdiv fast float %2210, %2177
  %2214 = call float @dx.op.unary.f32(i32 7, float %2213)  ; Saturate(value)
  %2215 = fmul fast float %2214, 2.000000e+00
  %2216 = fsub fast float 3.000000e+00, %2215
  %2217 = fdiv fast float %2211, %2177
  %2218 = call float @dx.op.unary.f32(i32 7, float %2217)  ; Saturate(value)
  %2219 = fmul fast float %2218, 2.000000e+00
  %2220 = fsub fast float 3.000000e+00, %2219
  %2221 = fdiv fast float %2212, %2177
  %2222 = call float @dx.op.unary.f32(i32 7, float %2221)  ; Saturate(value)
  %2223 = fmul fast float %2222, 2.000000e+00
  %2224 = fsub fast float 3.000000e+00, %2223
  %2225 = fmul fast float %2214, %2214
  %2226 = fmul fast float %2225, %2163
  %2227 = fmul fast float %2226, %2216
  %2228 = fmul fast float %2218, %2218
  %2229 = fmul fast float %2228, %2163
  %2230 = fmul fast float %2229, %2220
  %2231 = fmul fast float %2222, %2222
  %2232 = fmul fast float %2231, %2163
  %2233 = fmul fast float %2232, %2224
  br label %2234

; <label>:2234                                    ; preds = %2206, %2178
  %2235 = phi float [ %2193, %2178 ], [ %2227, %2206 ]
  %2236 = phi float [ %2199, %2178 ], [ %2230, %2206 ]
  %2237 = phi float [ %2205, %2178 ], [ %2233, %2206 ]
  %2238 = fmul fast float %2171, %1878
  %2239 = fmul fast float %1228, 2.000000e+00
  %2240 = fmul fast float %1229, 2.000000e+00
  %2241 = fmul fast float %1111, 2.000000e+00
  %2242 = fmul fast float %2241, %2168
  %2243 = fmul fast float %1112, 2.000000e+00
  %2244 = fmul fast float %2243, %2169
  %2245 = fmul fast float %1113, 2.000000e+00
  %2246 = fmul fast float %2245, %2170
  %2247 = fcmp fast ogt float %1235, 0.000000e+00
  br i1 %2247, label %2249, label %2248, !dx.controlflow.hints !94

; <label>:2248                                    ; preds = %2234
  br label %2249

; <label>:2249                                    ; preds = %2248, %2234
  %2250 = phi float [ 0.000000e+00, %2248 ], [ %2141, %2234 ]
  %2251 = phi float [ 0.000000e+00, %2248 ], [ %2143, %2234 ]
  %2252 = phi float [ 1.000000e+00, %2248 ], [ %2145, %2234 ]
  %2253 = fmul fast float %2239, %1935
  %2254 = fmul fast float %2242, %2242
  %2255 = fmul fast float %2244, %2244
  %2256 = fmul fast float %2246, %2246
  %2257 = fmul fast float %1940, %2240
  %2258 = fmul fast float %1941, %2240
  %2259 = fadd fast float %2250, %2257
  %2260 = fadd fast float %2251, %2258
  %2261 = call float @dx.op.dot3.f32(i32 55, float %2259, float %2260, float %2252, float %2259, float %2260, float %2252)  ; Dot3(ax,ay,az,bx,by,bz)
  %2262 = call float @dx.op.unary.f32(i32 25, float %2261)  ; Rsqrt(value)
  %2263 = fmul fast float %2262, %2259
  %2264 = fmul fast float %2262, %2260
  %2265 = fmul fast float %2262, %2252
  %2266 = fsub fast float %2238, %2126
  %2267 = fmul fast float %2266, %1146
  %2268 = fmul fast float %2267, %2235
  %2269 = fadd fast float %2268, %2126
  %2270 = fsub fast float %2254, %2136
  %2271 = fsub fast float %2255, %2137
  %2272 = fsub fast float %2256, %2138
  %2273 = fmul fast float %2270, %1114
  %2274 = fmul fast float %2273, %2235
  %2275 = fmul fast float %2271, %1114
  %2276 = fmul fast float %2275, %2236
  %2277 = fmul fast float %2272, %1114
  %2278 = fmul fast float %2277, %2237
  %2279 = fadd fast float %2274, %2136
  %2280 = fadd fast float %2276, %2137
  %2281 = fadd fast float %2278, %2138
  %2282 = fsub fast float %2263, %2141
  %2283 = fsub fast float %2264, %2143
  %2284 = fsub fast float %2265, %2145
  %2285 = fmul fast float %2282, %2235
  %2286 = fmul fast float %2283, %2236
  %2287 = fmul fast float %2284, %2237
  %2288 = fadd fast float %2285, %2141
  %2289 = fadd fast float %2286, %2143
  %2290 = fadd fast float %2287, %2145
  %2291 = fsub fast float %2253, %2148
  %2292 = fmul fast float %2235, %2291
  %2293 = fadd fast float %2292, %2148
  %2294 = fcmp fast ogt float %1249, 0.000000e+00
  br i1 %2294, label %2296, label %2295, !dx.controlflow.hints !85

; <label>:2295                                    ; preds = %2249
  br label %2296

; <label>:2296                                    ; preds = %2295, %2249
  %2297 = phi float [ %1540, %2295 ], [ %1541, %2249 ]
  %2298 = phi float [ %1541, %2295 ], [ %1540, %2249 ]
  %2299 = fmul fast float %2297, %1248
  %2300 = fmul fast float %2298, %1248
  %2301 = fcmp fast ogt float %1250, 0.000000e+00
  br i1 %2301, label %2302, label %2307, !dx.controlflow.hints !86

; <label>:2302                                    ; preds = %2296
  %2303 = fmul fast float %2299, %1123
  %2304 = fmul fast float %2300, %1124
  %2305 = fadd fast float %2303, %1125
  %2306 = fadd fast float %2304, %1126
  br label %2307

; <label>:2307                                    ; preds = %2302, %2296
  %2308 = phi float [ %2305, %2302 ], [ %2299, %2296 ]
  %2309 = phi float [ %2306, %2302 ], [ %2300, %2296 ]
  %2310 = call float @dx.op.unary.f32(i32 84, float %2308)  ; DerivCoarseY(value)
  %2311 = call float @dx.op.unary.f32(i32 84, float %2309)  ; DerivCoarseY(value)
  %2312 = call float @dx.op.unary.f32(i32 83, float %2308)  ; DerivCoarseX(value)
  %2313 = call float @dx.op.unary.f32(i32 83, float %2309)  ; DerivCoarseX(value)
  %2314 = fmul fast float %1547, %2312
  %2315 = fmul fast float %1547, %2313
  %2316 = fmul fast float %1550, %2310
  %2317 = fmul fast float %1550, %2311
  %2318 = icmp ne i32 %1305, -1
  %2319 = and i32 %2042, 65535
  %2320 = icmp eq i32 %1305, %2319
  %2321 = and i1 %2318, %2320
  br i1 %2321, label %2322, label %2340

; <label>:2322                                    ; preds = %2307
  %2323 = call float @dx.op.dot2.f32(i32 54, float %2314, float %2315, float %2314, float %2315)  ; Dot2(ax,ay,bx,by)
  %2324 = call float @dx.op.dot2.f32(i32 54, float %2316, float %2317, float %2316, float %2317)  ; Dot2(ax,ay,bx,by)
  %2325 = call float @dx.op.unary.f32(i32 24, float %2323)  ; Sqrt(value)
  %2326 = call float @dx.op.unary.f32(i32 24, float %2324)  ; Sqrt(value)
  %2327 = call float @dx.op.binary.f32(i32 35, float %2325, float %2326)  ; FMax(a,b)
  %2328 = call float @dx.op.binary.f32(i32 36, float %2325, float %2326)  ; FMin(a,b)
  %2329 = fdiv fast float %2327, %2328
  %2330 = call float @dx.op.unary.f32(i32 28, float %2329)  ; Round_pi(value)
  %2331 = call float @dx.op.binary.f32(i32 36, float %2330, float 4.000000e+00)  ; FMin(a,b)
  %2332 = fmul fast float %2327, 8.192000e+03
  %2333 = fdiv fast float %2332, %2331
  %2334 = call float @dx.op.unary.f32(i32 23, float %2333)  ; Log(value)
  %2335 = fptoui float %2334 to i32
  %2336 = shl i32 %2335, 20
  %2337 = and i32 %2336, 15728640
  %2338 = and i32 %2042, -15728641
  %2339 = or i32 %2337, %2338
  br label %2340

; <label>:2340                                    ; preds = %2322, %2307
  %2341 = phi i32 [ %2339, %2322 ], [ %2042, %2307 ]
  %2342 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1486, %dx.types.Handle %1577, float %2308, float %2309, float undef, float undef, i32 0, i32 0, i32 undef, float %2314, float %2315, float undef, float %2316, float %2317, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2343 = extractvalue %dx.types.ResRet.f32 %2342, 0
  %2344 = extractvalue %dx.types.ResRet.f32 %2342, 1
  %2345 = extractvalue %dx.types.ResRet.f32 %2342, 2
  %2346 = extractvalue %dx.types.ResRet.f32 %2342, 3
  %2347 = fmul fast float %2344, 2.000000e+00
  %2348 = fmul fast float %2346, 2.000000e+00
  %2349 = fadd fast float %2347, -1.000000e+00
  %2350 = fadd fast float %2348, -1.000000e+00
  %2351 = fmul fast float %2349, %2349
  %2352 = fcmp fast ogt float %2349, 0.000000e+00
  %2353 = fsub fast float -0.000000e+00, %2351
  %2354 = select i1 %2352, float %2351, float %2353
  %2355 = fmul fast float %2350, %2350
  %2356 = fcmp fast ogt float %2350, 0.000000e+00
  %2357 = fsub fast float -0.000000e+00, %2355
  %2358 = select i1 %2356, float %2355, float %2357
  %2359 = fadd fast float %2354, %2358
  %2360 = fmul fast float %2359, 5.000000e-01
  %2361 = fsub fast float %2354, %2358
  %2362 = fmul fast float %2361, 5.000000e-01
  %2363 = call float @dx.op.unary.f32(i32 6, float %2360)  ; FAbs(value)
  %2364 = fsub fast float 1.000000e+00, %2363
  %2365 = call float @dx.op.unary.f32(i32 6, float %2362)  ; FAbs(value)
  %2366 = fsub fast float %2364, %2365
  %2367 = call float @dx.op.dot3.f32(i32 55, float %2360, float %2362, float %2366, float %2360, float %2362, float %2366)  ; Dot3(ax,ay,az,bx,by,bz)
  %2368 = call float @dx.op.unary.f32(i32 25, float %2367)  ; Rsqrt(value)
  %2369 = fmul fast float %2360, %2368
  %2370 = fmul fast float %2362, %2368
  %2371 = icmp ne i32 %1304, -1
  %2372 = and i32 %2341, 65535
  %2373 = icmp eq i32 %1304, %2372
  %2374 = and i1 %2371, %2373
  br i1 %2374, label %2375, label %2393

; <label>:2375                                    ; preds = %2340
  %2376 = call float @dx.op.dot2.f32(i32 54, float %2314, float %2315, float %2314, float %2315)  ; Dot2(ax,ay,bx,by)
  %2377 = call float @dx.op.dot2.f32(i32 54, float %2316, float %2317, float %2316, float %2317)  ; Dot2(ax,ay,bx,by)
  %2378 = call float @dx.op.unary.f32(i32 24, float %2376)  ; Sqrt(value)
  %2379 = call float @dx.op.unary.f32(i32 24, float %2377)  ; Sqrt(value)
  %2380 = call float @dx.op.binary.f32(i32 35, float %2378, float %2379)  ; FMax(a,b)
  %2381 = call float @dx.op.binary.f32(i32 36, float %2378, float %2379)  ; FMin(a,b)
  %2382 = fdiv fast float %2380, %2381
  %2383 = call float @dx.op.unary.f32(i32 28, float %2382)  ; Round_pi(value)
  %2384 = call float @dx.op.binary.f32(i32 36, float %2383, float 4.000000e+00)  ; FMin(a,b)
  %2385 = fmul fast float %2380, 8.192000e+03
  %2386 = fdiv fast float %2385, %2384
  %2387 = call float @dx.op.unary.f32(i32 23, float %2386)  ; Log(value)
  %2388 = fptoui float %2387 to i32
  %2389 = shl i32 %2388, 20
  %2390 = and i32 %2389, 15728640
  %2391 = and i32 %2341, -15728641
  %2392 = or i32 %2390, %2391
  br label %2393

; <label>:2393                                    ; preds = %2375, %2340
  %2394 = phi i32 [ %2392, %2375 ], [ %2341, %2340 ]
  %2395 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1476, %dx.types.Handle %1577, float %2308, float %2309, float undef, float undef, i32 0, i32 0, i32 undef, float %2314, float %2315, float undef, float %2316, float %2317, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2396 = extractvalue %dx.types.ResRet.f32 %2395, 0
  %2397 = extractvalue %dx.types.ResRet.f32 %2395, 1
  %2398 = extractvalue %dx.types.ResRet.f32 %2395, 2
  %2399 = extractvalue %dx.types.ResRet.f32 %2395, 3
  %2400 = fsub fast float 1.000000e+00, %2399
  br i1 %2294, label %2401, label %2404, !dx.controlflow.hints !87

; <label>:2401                                    ; preds = %2393
  %2402 = fsub fast float -0.000000e+00, %2370
  %2403 = fsub fast float -0.000000e+00, %2369
  br label %2404

; <label>:2404                                    ; preds = %2401, %2393
  %2405 = phi float [ %2402, %2401 ], [ %2369, %2393 ]
  %2406 = phi float [ %2403, %2401 ], [ %2370, %2393 ]
  %2407 = icmp ne i32 %1287, -1
  %2408 = and i32 %2394, 65535
  %2409 = icmp eq i32 %1287, %2408
  %2410 = and i1 %2407, %2409
  br i1 %2410, label %2411, label %2429

; <label>:2411                                    ; preds = %2404
  %2412 = call float @dx.op.dot2.f32(i32 54, float %1548, float %1549, float %1548, float %1549)  ; Dot2(ax,ay,bx,by)
  %2413 = call float @dx.op.dot2.f32(i32 54, float %1551, float %1552, float %1551, float %1552)  ; Dot2(ax,ay,bx,by)
  %2414 = call float @dx.op.unary.f32(i32 24, float %2412)  ; Sqrt(value)
  %2415 = call float @dx.op.unary.f32(i32 24, float %2413)  ; Sqrt(value)
  %2416 = call float @dx.op.binary.f32(i32 35, float %2414, float %2415)  ; FMax(a,b)
  %2417 = call float @dx.op.binary.f32(i32 36, float %2414, float %2415)  ; FMin(a,b)
  %2418 = fdiv fast float %2416, %2417
  %2419 = call float @dx.op.unary.f32(i32 28, float %2418)  ; Round_pi(value)
  %2420 = call float @dx.op.binary.f32(i32 36, float %2419, float 4.000000e+00)  ; FMin(a,b)
  %2421 = fmul fast float %2416, 8.192000e+03
  %2422 = fdiv fast float %2421, %2420
  %2423 = call float @dx.op.unary.f32(i32 23, float %2422)  ; Log(value)
  %2424 = fptoui float %2423 to i32
  %2425 = shl i32 %2424, 20
  %2426 = and i32 %2425, 15728640
  %2427 = and i32 %2394, -15728641
  %2428 = or i32 %2426, %2427
  br label %2429

; <label>:2429                                    ; preds = %2411, %2404
  %2430 = phi i32 [ %2428, %2411 ], [ %2394, %2404 ]
  %2431 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1366, %dx.types.Handle %1577, float %1540, float %1541, float undef, float undef, i32 0, i32 0, i32 undef, float %1548, float %1549, float undef, float %1551, float %1552, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2432 = extractvalue %dx.types.ResRet.f32 %2431, 0
  %2433 = extractvalue %dx.types.ResRet.f32 %2431, 1
  %2434 = extractvalue %dx.types.ResRet.f32 %2431, 2
  %2435 = fmul fast float %1245, 2.000000e+00
  %2436 = fsub fast float %1880, %2150
  %2437 = fmul fast float %2235, %2436
  %2438 = fadd fast float %2437, %2150
  %2439 = fadd fast float %2435, -1.000000e+00
  %2440 = fadd fast float %2439, %2438
  %2441 = fadd fast float %2439, %2150
  %2442 = fadd fast float %2441, %2437
  %2443 = call float @dx.op.unary.f32(i32 7, float %2440)  ; Saturate(value)
  %2444 = call float @dx.op.unary.f32(i32 7, float %2442)  ; Saturate(value)
  %2445 = fsub fast float %1993, %2443
  %2446 = fsub fast float %1993, %2444
  %2447 = call float @dx.op.unary.f32(i32 7, float %2445)  ; Saturate(value)
  %2448 = call float @dx.op.unary.f32(i32 7, float %2446)  ; Saturate(value)
  %2449 = fcmp fast ogt float %1245, 0.000000e+00
  br i1 %2449, label %2451, label %2450, !dx.controlflow.hints !93

; <label>:2450                                    ; preds = %2429
  br label %2451

; <label>:2451                                    ; preds = %2450, %2429
  %2452 = phi float [ %1993, %2450 ], [ %2447, %2429 ]
  %2453 = phi float [ %1993, %2450 ], [ %2448, %2429 ]
  %2454 = fcmp fast ogt float %1212, 0.000000e+00
  br i1 %2454, label %2455, label %2456, !dx.controlflow.hints !90

; <label>:2455                                    ; preds = %2451
  br label %2456

; <label>:2456                                    ; preds = %2455, %2451
  %2457 = phi float [ %1712, %2455 ], [ 0.000000e+00, %2451 ]
  %2458 = fcmp fast ogt float %1244, 0.000000e+00
  br i1 %2458, label %2460, label %2459, !dx.controlflow.hints !91

; <label>:2459                                    ; preds = %2456
  br label %2460

; <label>:2460                                    ; preds = %2459, %2456
  %2461 = phi float [ 1.000000e+00, %2459 ], [ %2452, %2456 ]
  %2462 = phi float [ 1.000000e+00, %2459 ], [ %2453, %2456 ]
  %2463 = call float @dx.op.unary.f32(i32 24, float %2044)  ; Sqrt(value)
  %2464 = call float @dx.op.unary.f32(i32 24, float %2045)  ; Sqrt(value)
  %2465 = call float @dx.op.unary.f32(i32 24, float %2046)  ; Sqrt(value)
  %2466 = fmul fast float %1239, 2.000000e+00
  %2467 = fsub fast float 1.000000e+00, %1242
  %2468 = fadd fast float %1243, 1.000000e+00
  %2469 = fmul fast float %2468, %2467
  %2470 = fsub fast float %1243, %2469
  %2471 = fcmp fast oeq float %1243, 0.000000e+00
  %2472 = select i1 %2471, float 0x3F1A36E2E0000000, float %1243
  br i1 %2077, label %2473, label %2501, !dx.controlflow.hints !92

; <label>:2473                                    ; preds = %2460
  %2474 = fmul fast float %2461, %2457
  %2475 = fmul fast float %2462, %2457
  %2476 = fmul fast float %2462, %2457
  %2477 = fadd fast float %2470, %2474
  %2478 = fadd fast float %2470, %2475
  %2479 = fadd fast float %2470, %2476
  %2480 = call float @dx.op.unary.f32(i32 7, float %2477)  ; Saturate(value)
  %2481 = call float @dx.op.unary.f32(i32 7, float %2478)  ; Saturate(value)
  %2482 = call float @dx.op.unary.f32(i32 7, float %2479)  ; Saturate(value)
  %2483 = fdiv fast float %2480, %2472
  %2484 = call float @dx.op.unary.f32(i32 7, float %2483)  ; Saturate(value)
  %2485 = fmul fast float %2484, 2.000000e+00
  %2486 = fsub fast float 3.000000e+00, %2485
  %2487 = fmul fast float %2484, %2484
  %2488 = fmul fast float %2487, %2486
  %2489 = fdiv fast float %2481, %2472
  %2490 = call float @dx.op.unary.f32(i32 7, float %2489)  ; Saturate(value)
  %2491 = fmul fast float %2490, 2.000000e+00
  %2492 = fsub fast float 3.000000e+00, %2491
  %2493 = fmul fast float %2490, %2490
  %2494 = fmul fast float %2493, %2492
  %2495 = fdiv fast float %2482, %2472
  %2496 = call float @dx.op.unary.f32(i32 7, float %2495)  ; Saturate(value)
  %2497 = fmul fast float %2496, 2.000000e+00
  %2498 = fsub fast float 3.000000e+00, %2497
  %2499 = fmul fast float %2496, %2496
  %2500 = fmul fast float %2499, %2498
  br label %2529

; <label>:2501                                    ; preds = %2460
  %2502 = fadd fast float %2470, %2461
  %2503 = fadd fast float %2470, %2462
  %2504 = fadd fast float %2470, %2462
  %2505 = call float @dx.op.unary.f32(i32 7, float %2502)  ; Saturate(value)
  %2506 = call float @dx.op.unary.f32(i32 7, float %2503)  ; Saturate(value)
  %2507 = call float @dx.op.unary.f32(i32 7, float %2504)  ; Saturate(value)
  %2508 = fdiv fast float %2505, %2472
  %2509 = call float @dx.op.unary.f32(i32 7, float %2508)  ; Saturate(value)
  %2510 = fmul fast float %2509, 2.000000e+00
  %2511 = fsub fast float 3.000000e+00, %2510
  %2512 = fdiv fast float %2506, %2472
  %2513 = call float @dx.op.unary.f32(i32 7, float %2512)  ; Saturate(value)
  %2514 = fmul fast float %2513, 2.000000e+00
  %2515 = fsub fast float 3.000000e+00, %2514
  %2516 = fdiv fast float %2507, %2472
  %2517 = call float @dx.op.unary.f32(i32 7, float %2516)  ; Saturate(value)
  %2518 = fmul fast float %2517, 2.000000e+00
  %2519 = fsub fast float 3.000000e+00, %2518
  %2520 = fmul fast float %2509, %2509
  %2521 = fmul fast float %2520, %2457
  %2522 = fmul fast float %2521, %2511
  %2523 = fmul fast float %2513, %2513
  %2524 = fmul fast float %2523, %2457
  %2525 = fmul fast float %2524, %2515
  %2526 = fmul fast float %2517, %2517
  %2527 = fmul fast float %2526, %2457
  %2528 = fmul fast float %2527, %2519
  br label %2529

; <label>:2529                                    ; preds = %2501, %2473
  %2530 = phi float [ %2488, %2473 ], [ %2522, %2501 ]
  %2531 = phi float [ %2494, %2473 ], [ %2525, %2501 ]
  %2532 = phi float [ %2500, %2473 ], [ %2528, %2501 ]
  %2533 = fmul fast float %2466, %1991
  %2534 = fmul fast float %1240, 2.000000e+00
  %2535 = fmul fast float %1241, 2.000000e+00
  %2536 = fmul fast float %1119, 2.000000e+00
  %2537 = fmul fast float %2536, %2463
  %2538 = fmul fast float %1120, 2.000000e+00
  %2539 = fmul fast float %2538, %2464
  %2540 = fmul fast float %1121, 2.000000e+00
  %2541 = fmul fast float %2540, %2465
  %2542 = fcmp fast ogt float %1247, 0.000000e+00
  br i1 %2542, label %2544, label %2543, !dx.controlflow.hints !94

; <label>:2543                                    ; preds = %2529
  br label %2544

; <label>:2544                                    ; preds = %2543, %2529
  %2545 = phi float [ 0.000000e+00, %2543 ], [ %2288, %2529 ]
  %2546 = phi float [ 0.000000e+00, %2543 ], [ %2289, %2529 ]
  %2547 = phi float [ 1.000000e+00, %2543 ], [ %2290, %2529 ]
  %2548 = fmul fast float %2534, %2048
  %2549 = fmul fast float %2537, %2537
  %2550 = fmul fast float %2539, %2539
  %2551 = fmul fast float %2541, %2541
  %2552 = fmul fast float %2053, %2535
  %2553 = fmul fast float %2054, %2535
  %2554 = fadd fast float %2545, %2552
  %2555 = fadd fast float %2546, %2553
  %2556 = call float @dx.op.dot3.f32(i32 55, float %2554, float %2555, float %2547, float %2554, float %2555, float %2547)  ; Dot3(ax,ay,az,bx,by,bz)
  %2557 = call float @dx.op.unary.f32(i32 25, float %2556)  ; Rsqrt(value)
  %2558 = fmul fast float %2557, %2554
  %2559 = fmul fast float %2557, %2555
  %2560 = fmul fast float %2557, %2547
  %2561 = fsub fast float %2533, %2269
  %2562 = fmul fast float %2561, %1147
  %2563 = fmul fast float %2562, %2530
  %2564 = fadd fast float %2563, %2269
  %2565 = fsub fast float %2549, %2279
  %2566 = fsub fast float %2550, %2280
  %2567 = fsub fast float %2551, %2281
  %2568 = fmul fast float %2565, %1122
  %2569 = fmul fast float %2568, %2530
  %2570 = fmul fast float %2566, %1122
  %2571 = fmul fast float %2570, %2531
  %2572 = fmul fast float %2567, %1122
  %2573 = fmul fast float %2572, %2532
  %2574 = fadd fast float %2569, %2279
  %2575 = fadd fast float %2571, %2280
  %2576 = fadd fast float %2573, %2281
  %2577 = fsub fast float %2558, %2288
  %2578 = fsub fast float %2559, %2289
  %2579 = fsub fast float %2560, %2290
  %2580 = fmul fast float %2577, %2530
  %2581 = fmul fast float %2578, %2531
  %2582 = fmul fast float %2579, %2532
  %2583 = fadd fast float %2580, %2288
  %2584 = fadd fast float %2581, %2289
  %2585 = fadd fast float %2582, %2290
  %2586 = fsub fast float %2548, %2293
  %2587 = fmul fast float %2530, %2586
  %2588 = fadd fast float %2587, %2293
  %2589 = fsub fast float 1.000000e+00, %2061
  %2590 = uitofp i32 %115 to float
  %2591 = fptoui float %2590 to i32
  %2592 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %2593 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2592, i32 %2591, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2594 = extractvalue %dx.types.ResRet.i32 %2593, 0
  %2595 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %2596 = extractvalue %dx.types.CBufRet.f32 %2595, 2
  %2597 = fptoui float %2596 to i32
  %2598 = icmp eq i32 %2594, 0
  %2599 = icmp uge i32 %2594, %2597
  %2600 = or i1 %2598, %2599
  br i1 %2600, label %2607, label %2601

; <label>:2601                                    ; preds = %2544
  %2602 = extractvalue %dx.types.CBufRet.f32 %2595, 1
  %2603 = fptosi float %2602 to i32
  %2604 = shl i32 %2594, 2
  %2605 = mul i32 %2604, %2603
  %2606 = uitofp i32 %2605 to float
  br label %2607

; <label>:2607                                    ; preds = %2601, %2544
  %2608 = phi float [ %2606, %2601 ], [ 0.000000e+00, %2544 ]
  %2609 = call float @dx.op.binary.f32(i32 35, float %2105, float %2235)  ; FMax(a,b)
  %2610 = call float @dx.op.binary.f32(i32 35, float %2105, float %2236)  ; FMax(a,b)
  %2611 = call float @dx.op.binary.f32(i32 35, float %2105, float %2237)  ; FMax(a,b)
  %2612 = call float @dx.op.binary.f32(i32 35, float %2530, float 0.000000e+00)  ; FMax(a,b)
  %2613 = call float @dx.op.binary.f32(i32 35, float %2531, float 0.000000e+00)  ; FMax(a,b)
  %2614 = call float @dx.op.binary.f32(i32 35, float %2532, float 0.000000e+00)  ; FMax(a,b)
  %2615 = call float @dx.op.binary.f32(i32 35, float %2612, float %2609)  ; FMax(a,b)
  %2616 = call float @dx.op.binary.f32(i32 35, float %2613, float %2610)  ; FMax(a,b)
  %2617 = call float @dx.op.binary.f32(i32 35, float %2614, float %2611)  ; FMax(a,b)
  %2618 = fmul fast float %2589, %1172
  %2619 = fmul fast float %1673, 2.000000e+00
  %2620 = fmul fast float %2619, %2564
  %2621 = select i1 %2055, float %2620, float %2564
  %2622 = fsub fast float %2621, %1673
  %2623 = fmul fast float %2615, %2622
  %2624 = fadd fast float %2623, %1673
  %2625 = fmul fast float %1167, 2.000000e+00
  %2626 = fmul fast float %2625, %2588
  %2627 = select i1 %2055, float %2626, float %2588
  %2628 = fsub fast float %2627, %1167
  %2629 = fmul fast float %2615, %2628
  %2630 = fadd fast float %2629, %1167
  %2631 = fmul fast float %1637, 2.000000e+00
  %2632 = fmul fast float %2631, %2574
  %2633 = fmul fast float %1638, 2.000000e+00
  %2634 = fmul fast float %2633, %2575
  %2635 = fmul fast float %1639, 2.000000e+00
  %2636 = fmul fast float %2635, %2576
  %2637 = select i1 %2055, float %2632, float %2574
  %2638 = select i1 %2055, float %2634, float %2575
  %2639 = select i1 %2055, float %2636, float %2576
  %2640 = fsub fast float %2637, %1637
  %2641 = fsub fast float %2638, %1638
  %2642 = fsub fast float %2639, %1639
  %2643 = fmul fast float %2615, %2640
  %2644 = fmul fast float %2616, %2641
  %2645 = fmul fast float %2617, %2642
  %2646 = fadd fast float %2643, %1637
  %2647 = fadd fast float %2644, %1638
  %2648 = fadd fast float %2645, %1639
  %2649 = fmul fast float %1257, 2.000000e+00
  %2650 = fsub fast float %1993, %2438
  %2651 = fmul fast float %2530, %2650
  %2652 = fadd fast float %2649, -1.000000e+00
  %2653 = fadd fast float %2652, %2438
  %2654 = fadd fast float %2653, %2651
  %2655 = call float @dx.op.unary.f32(i32 7, float %2654)  ; Saturate(value)
  %2656 = fsub fast float %2345, %2655
  %2657 = call float @dx.op.unary.f32(i32 7, float %2656)  ; Saturate(value)
  %2658 = fcmp fast ogt float %1257, 0.000000e+00
  br i1 %2658, label %2660, label %2659, !dx.controlflow.hints !93

; <label>:2659                                    ; preds = %2607
  br label %2660

; <label>:2660                                    ; preds = %2659, %2607
  %2661 = phi float [ %2345, %2659 ], [ %2657, %2607 ]
  %2662 = fcmp fast ogt float %1213, 0.000000e+00
  br i1 %2662, label %2663, label %2664, !dx.controlflow.hints !90

; <label>:2663                                    ; preds = %2660
  br label %2664

; <label>:2664                                    ; preds = %2663, %2660
  %2665 = phi float [ %1713, %2663 ], [ 0.000000e+00, %2660 ]
  %2666 = fcmp fast ogt float %1256, 0.000000e+00
  br i1 %2666, label %2668, label %2667, !dx.controlflow.hints !91

; <label>:2667                                    ; preds = %2664
  br label %2668

; <label>:2668                                    ; preds = %2667, %2664
  %2669 = phi float [ 1.000000e+00, %2667 ], [ %2661, %2664 ]
  %2670 = call float @dx.op.unary.f32(i32 24, float %2396)  ; Sqrt(value)
  %2671 = call float @dx.op.unary.f32(i32 24, float %2397)  ; Sqrt(value)
  %2672 = call float @dx.op.unary.f32(i32 24, float %2398)  ; Sqrt(value)
  %2673 = fmul fast float %1251, 2.000000e+00
  %2674 = fsub fast float 1.000000e+00, %1254
  %2675 = fadd fast float %1255, 1.000000e+00
  %2676 = fmul fast float %2675, %2674
  %2677 = fsub fast float %1255, %2676
  %2678 = fcmp fast oeq float %1255, 0.000000e+00
  %2679 = select i1 %2678, float 0x3F1A36E2E0000000, float %1255
  br i1 %2077, label %2680, label %2717, !dx.controlflow.hints !92

; <label>:2680                                    ; preds = %2668
  %2681 = fmul fast float %2669, %2665
  %2682 = fmul fast float %2669, %2665
  %2683 = fmul fast float %2669, %2665
  %2684 = fmul fast float %2669, %2665
  %2685 = fadd fast float %2677, %2681
  %2686 = fadd fast float %2677, %2682
  %2687 = fadd fast float %2677, %2683
  %2688 = fadd fast float %2677, %2684
  %2689 = call float @dx.op.unary.f32(i32 7, float %2685)  ; Saturate(value)
  %2690 = call float @dx.op.unary.f32(i32 7, float %2686)  ; Saturate(value)
  %2691 = call float @dx.op.unary.f32(i32 7, float %2687)  ; Saturate(value)
  %2692 = call float @dx.op.unary.f32(i32 7, float %2688)  ; Saturate(value)
  %2693 = fdiv fast float %2689, %2679
  %2694 = call float @dx.op.unary.f32(i32 7, float %2693)  ; Saturate(value)
  %2695 = fmul fast float %2694, 2.000000e+00
  %2696 = fsub fast float 3.000000e+00, %2695
  %2697 = fmul fast float %2694, %2694
  %2698 = fmul fast float %2697, %2696
  %2699 = fdiv fast float %2690, %2679
  %2700 = call float @dx.op.unary.f32(i32 7, float %2699)  ; Saturate(value)
  %2701 = fmul fast float %2700, 2.000000e+00
  %2702 = fsub fast float 3.000000e+00, %2701
  %2703 = fmul fast float %2700, %2700
  %2704 = fmul fast float %2703, %2702
  %2705 = fdiv fast float %2691, %2679
  %2706 = call float @dx.op.unary.f32(i32 7, float %2705)  ; Saturate(value)
  %2707 = fmul fast float %2706, 2.000000e+00
  %2708 = fsub fast float 3.000000e+00, %2707
  %2709 = fmul fast float %2706, %2706
  %2710 = fmul fast float %2709, %2708
  %2711 = fdiv fast float %2692, %2679
  %2712 = call float @dx.op.unary.f32(i32 7, float %2711)  ; Saturate(value)
  %2713 = fmul fast float %2712, 2.000000e+00
  %2714 = fsub fast float 3.000000e+00, %2713
  %2715 = fmul fast float %2712, %2712
  %2716 = fmul fast float %2715, %2714
  br label %2754

; <label>:2717                                    ; preds = %2668
  %2718 = fadd fast float %2677, %2669
  %2719 = fadd fast float %2677, %2669
  %2720 = fadd fast float %2677, %2669
  %2721 = fadd fast float %2677, %2669
  %2722 = call float @dx.op.unary.f32(i32 7, float %2718)  ; Saturate(value)
  %2723 = call float @dx.op.unary.f32(i32 7, float %2719)  ; Saturate(value)
  %2724 = call float @dx.op.unary.f32(i32 7, float %2720)  ; Saturate(value)
  %2725 = call float @dx.op.unary.f32(i32 7, float %2721)  ; Saturate(value)
  %2726 = fdiv fast float %2722, %2679
  %2727 = call float @dx.op.unary.f32(i32 7, float %2726)  ; Saturate(value)
  %2728 = fmul fast float %2727, 2.000000e+00
  %2729 = fsub fast float 3.000000e+00, %2728
  %2730 = fdiv fast float %2723, %2679
  %2731 = call float @dx.op.unary.f32(i32 7, float %2730)  ; Saturate(value)
  %2732 = fmul fast float %2731, 2.000000e+00
  %2733 = fsub fast float 3.000000e+00, %2732
  %2734 = fdiv fast float %2724, %2679
  %2735 = call float @dx.op.unary.f32(i32 7, float %2734)  ; Saturate(value)
  %2736 = fmul fast float %2735, 2.000000e+00
  %2737 = fsub fast float 3.000000e+00, %2736
  %2738 = fdiv fast float %2725, %2679
  %2739 = call float @dx.op.unary.f32(i32 7, float %2738)  ; Saturate(value)
  %2740 = fmul fast float %2739, 2.000000e+00
  %2741 = fsub fast float 3.000000e+00, %2740
  %2742 = fmul fast float %2727, %2727
  %2743 = fmul fast float %2742, %2665
  %2744 = fmul fast float %2743, %2729
  %2745 = fmul fast float %2731, %2731
  %2746 = fmul fast float %2745, %2665
  %2747 = fmul fast float %2746, %2733
  %2748 = fmul fast float %2735, %2735
  %2749 = fmul fast float %2748, %2665
  %2750 = fmul fast float %2749, %2737
  %2751 = fmul fast float %2739, %2739
  %2752 = fmul fast float %2751, %2665
  %2753 = fmul fast float %2752, %2741
  br label %2754

; <label>:2754                                    ; preds = %2717, %2680
  %2755 = phi float [ %2698, %2680 ], [ %2744, %2717 ]
  %2756 = phi float [ %2704, %2680 ], [ %2747, %2717 ]
  %2757 = phi float [ %2710, %2680 ], [ %2750, %2717 ]
  %2758 = phi float [ %2716, %2680 ], [ %2753, %2717 ]
  %2759 = fmul fast float %2673, %2343
  %2760 = fmul fast float %1252, 2.000000e+00
  %2761 = fmul fast float %1253, 2.000000e+00
  %2762 = fmul fast float %1127, 2.000000e+00
  %2763 = fmul fast float %2762, %2670
  %2764 = fmul fast float %1128, 2.000000e+00
  %2765 = fmul fast float %2764, %2671
  %2766 = fmul fast float %1129, 2.000000e+00
  %2767 = fmul fast float %2766, %2672
  %2768 = fcmp fast ogt float %1259, 0.000000e+00
  br i1 %2768, label %2770, label %2769, !dx.controlflow.hints !94

; <label>:2769                                    ; preds = %2754
  br label %2770

; <label>:2770                                    ; preds = %2769, %2754
  %2771 = phi float [ 0.000000e+00, %2769 ], [ %2583, %2754 ]
  %2772 = phi float [ 0.000000e+00, %2769 ], [ %2584, %2754 ]
  %2773 = phi float [ 1.000000e+00, %2769 ], [ %2585, %2754 ]
  %2774 = fmul fast float %2760, %2400
  %2775 = fmul fast float %2763, %2763
  %2776 = fmul fast float %2765, %2765
  %2777 = fmul fast float %2767, %2767
  %2778 = fmul fast float %2405, %2761
  %2779 = fmul fast float %2406, %2761
  %2780 = fadd fast float %2771, %2778
  %2781 = fadd fast float %2772, %2779
  %2782 = call float @dx.op.dot3.f32(i32 55, float %2780, float %2781, float %2773, float %2780, float %2781, float %2773)  ; Dot3(ax,ay,az,bx,by,bz)
  %2783 = call float @dx.op.unary.f32(i32 25, float %2782)  ; Rsqrt(value)
  %2784 = fmul fast float %2783, %2780
  %2785 = fmul fast float %2783, %2781
  %2786 = fsub fast float %2759, %2624
  %2787 = fmul fast float %2786, %1148
  %2788 = fmul fast float %2787, %2755
  %2789 = fadd fast float %2788, %2624
  %2790 = fsub fast float %2775, %2646
  %2791 = fsub fast float %2776, %2647
  %2792 = fsub fast float %2777, %2648
  %2793 = fmul fast float %2790, %1130
  %2794 = fmul fast float %2793, %2755
  %2795 = fmul fast float %2791, %1130
  %2796 = fmul fast float %2795, %2756
  %2797 = fmul fast float %2792, %1130
  %2798 = fmul fast float %2797, %2757
  %2799 = fadd fast float %2794, %2646
  %2800 = fadd fast float %2796, %2647
  %2801 = fadd fast float %2798, %2648
  %2802 = fsub fast float %2784, %2583
  %2803 = fsub fast float %2785, %2584
  %2804 = fmul fast float %2802, %2755
  %2805 = fmul fast float %2803, %2756
  %2806 = fadd fast float %2804, %2583
  %2807 = fadd fast float %2805, %2584
  %2808 = fsub fast float %2774, %2630
  %2809 = fmul fast float %2755, %2808
  %2810 = fadd fast float %2809, %2630
  %2811 = fsub fast float 1.000000e+00, %1210
  %2812 = fsub fast float 1.000000e+00, %1211
  %2813 = fsub fast float 1.000000e+00, %1212
  %2814 = fsub fast float 1.000000e+00, %1213
  %2815 = fcmp fast oeq float %2608, 0.000000e+00
  br i1 %2815, label %2831, label %2816

; <label>:2816                                    ; preds = %2770
  %2817 = fadd fast float %2608, 8.000000e+00
  %2818 = fptoui float %2817 to i32
  %2819 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1532, i32 %2818, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2820 = extractvalue %dx.types.ResRet.i32 %2819, 0
  %2821 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %2822 = extractvalue %dx.types.CBufRet.f32 %2821, 2
  %2823 = fptoui float %2822 to i32
  %2824 = icmp ult i32 %2820, %2823
  br i1 %2824, label %2825, label %2831

; <label>:2825                                    ; preds = %2816
  %2826 = extractvalue %dx.types.CBufRet.f32 %2821, 1
  %2827 = fptoui float %2826 to i32
  %2828 = shl i32 %2820, 2
  %2829 = mul i32 %2828, %2827
  %2830 = uitofp i32 %2829 to float
  br label %2831

; <label>:2831                                    ; preds = %2825, %2816, %2770
  %2832 = phi float [ 0.000000e+00, %2770 ], [ %2830, %2825 ], [ 0.000000e+00, %2816 ]
  %2833 = call float @dx.op.binary.f32(i32 35, float %1223, float %2811)  ; FMax(a,b)
  %2834 = call float @dx.op.binary.f32(i32 35, float %1234, float %2812)  ; FMax(a,b)
  %2835 = call float @dx.op.binary.f32(i32 35, float %1246, float %2813)  ; FMax(a,b)
  %2836 = call float @dx.op.binary.f32(i32 35, float %1258, float %2814)  ; FMax(a,b)
  %2837 = fadd fast float %2833, -1.000000e+00
  %2838 = fmul fast float %2837, %2105
  %2839 = fadd fast float %2838, 1.000000e+00
  %2840 = fsub fast float %2834, %2839
  %2841 = fmul fast float %2840, %2236
  %2842 = fadd fast float %2841, %2839
  %2843 = fsub fast float %2835, %2842
  %2844 = fmul fast float %2843, %2532
  %2845 = fadd fast float %2844, %2842
  %2846 = fsub fast float %2836, %2845
  %2847 = fmul fast float %2846, %2758
  %2848 = fadd fast float %2847, %2845
  %2849 = fadd fast float %1636, -1.000000e+00
  %2850 = fmul fast float %2848, %1634
  %2851 = fmul fast float %2848, %1635
  %2852 = fmul fast float %2848, %2849
  %2853 = fadd fast float %2852, 1.000000e+00
  %2854 = call float @dx.op.dot3.f32(i32 55, float %2850, float %2851, float %2853, float %2850, float %2851, float %2853)  ; Dot3(ax,ay,az,bx,by,bz)
  %2855 = call float @dx.op.unary.f32(i32 25, float %2854)  ; Rsqrt(value)
  %2856 = fmul fast float %2850, %2855
  %2857 = fmul fast float %2851, %2855
  %2858 = fmul fast float %2853, %2855
  %2859 = fmul fast float %2848, %2618
  %2860 = fadd fast float %2806, %2856
  %2861 = fadd fast float %2807, %2857
  %2862 = call float @dx.op.dot4.f32(i32 56, float %2860, float %2861, float %2858, float 0.000000e+00, float %2860, float %2861, float %2858, float 0.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %2863 = call float @dx.op.unary.f32(i32 25, float %2862)  ; Rsqrt(value)
  %2864 = fmul fast float %2860, %2863
  %2865 = fmul fast float %2861, %2863
  %2866 = fmul fast float %2858, %2863
  %2867 = fcmp fast oeq float %2832, 0.000000e+00
  br i1 %2867, label %2877, label %2868

; <label>:2868                                    ; preds = %2831
  %2869 = fadd fast float %2832, 2.400000e+01
  %2870 = fptoui float %2869 to i32
  %2871 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1530, i32 %2870, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2872 = extractvalue %dx.types.ResRet.i32 %2871, 0
  %2873 = lshr i32 %2872, 16
  %2874 = and i32 %2873, 255
  %2875 = uitofp i32 %2874 to float
  %2876 = fmul fast float %2875, 0x3F70101020000000
  br label %2877

; <label>:2877                                    ; preds = %2868, %2831
  %2878 = phi float [ 1.000000e+00, %2831 ], [ %2876, %2868 ]
  %2879 = icmp ne i32 %1288, -1
  %2880 = and i32 %2430, 65535
  %2881 = icmp eq i32 %1288, %2880
  %2882 = and i1 %2879, %2881
  br i1 %2882, label %2883, label %2901

; <label>:2883                                    ; preds = %2877
  %2884 = call float @dx.op.dot2.f32(i32 54, float %1548, float %1549, float %1548, float %1549)  ; Dot2(ax,ay,bx,by)
  %2885 = call float @dx.op.dot2.f32(i32 54, float %1551, float %1552, float %1551, float %1552)  ; Dot2(ax,ay,bx,by)
  %2886 = call float @dx.op.unary.f32(i32 24, float %2884)  ; Sqrt(value)
  %2887 = call float @dx.op.unary.f32(i32 24, float %2885)  ; Sqrt(value)
  %2888 = call float @dx.op.binary.f32(i32 35, float %2886, float %2887)  ; FMax(a,b)
  %2889 = call float @dx.op.binary.f32(i32 36, float %2886, float %2887)  ; FMin(a,b)
  %2890 = fdiv fast float %2888, %2889
  %2891 = call float @dx.op.unary.f32(i32 28, float %2890)  ; Round_pi(value)
  %2892 = call float @dx.op.binary.f32(i32 36, float %2891, float 4.000000e+00)  ; FMin(a,b)
  %2893 = fmul fast float %2888, 8.192000e+03
  %2894 = fdiv fast float %2893, %2892
  %2895 = call float @dx.op.unary.f32(i32 23, float %2894)  ; Log(value)
  %2896 = fptoui float %2895 to i32
  %2897 = shl i32 %2896, 20
  %2898 = and i32 %2897, 15728640
  %2899 = and i32 %2430, -15728641
  %2900 = or i32 %2898, %2899
  br label %2901

; <label>:2901                                    ; preds = %2883, %2877
  %2902 = phi i32 [ %2900, %2883 ], [ %2430, %2877 ]
  %2903 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1376, %dx.types.Handle %1577, float %1540, float %1541, float undef, float undef, i32 0, i32 0, i32 undef, float %1548, float %1549, float undef, float %1551, float %1552, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %2904 = extractvalue %dx.types.ResRet.f32 %2903, 0
  %2905 = extractvalue %dx.types.ResRet.f32 %2903, 1
  %2906 = extractvalue %dx.types.ResRet.f32 %2903, 2
  %2907 = extractvalue %dx.types.ResRet.f32 %2903, 3
  %2908 = fcmp fast ogt float %1206, 0.000000e+00
  %2909 = select i1 %2908, float %2799, float %1637
  %2910 = select i1 %2908, float %2800, float %1638
  %2911 = select i1 %2908, float %2801, float %1639
  %2912 = select i1 %2908, float %2864, float %1634
  %2913 = select i1 %2908, float %2865, float %1635
  %2914 = select i1 %2908, float %2866, float %1636
  %2915 = fmul fast float %2878, %1181
  %2916 = call float @dx.op.unary.f32(i32 21, float %1180)  ; Exp(value)
  %2917 = fmul fast float %2432, %1085
  %2918 = fmul fast float %2917, %2915
  %2919 = fmul fast float %2918, %2916
  %2920 = fmul fast float %2433, %1086
  %2921 = fmul fast float %2920, %2915
  %2922 = fmul fast float %2921, %2916
  %2923 = fmul fast float %2434, %1087
  %2924 = fmul fast float %2923, %2915
  %2925 = fmul fast float %2924, %2916
  %2926 = fcmp fast ogt float %1182, 0.000000e+00
  br i1 %2926, label %2927, label %2966

; <label>:2927                                    ; preds = %2901
  %2928 = call float @dx.op.binary.f32(i32 35, float %1183, float 0x3EB0C6F7A0000000)  ; FMax(a,b)
  %2929 = call float @dx.op.unary.f32(i32 23, float %2928)  ; Log(value)
  %2930 = fmul fast float %2929, 3.000000e+00
  %2931 = call float @dx.op.unary.f32(i32 21, float %2930)  ; Exp(value)
  %2932 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2933 = extractvalue %dx.types.CBufRet.f32 %2932, 0
  %2934 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %2935 = extractvalue %dx.types.CBufRet.f32 %2934, 1
  %2936 = fmul fast float %2935, %2933
  %2937 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %2938 = extractvalue %dx.types.CBufRet.i32 %2937, 1
  %2939 = icmp eq i32 %2938, 0
  br i1 %2939, label %2945, label %2940

; <label>:2940                                    ; preds = %2927
  %2941 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %2942 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %2941, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %2943 = extractvalue %dx.types.ResRet.i32 %2942, 0
  %2944 = bitcast i32 %2943 to float
  br label %2945

; <label>:2945                                    ; preds = %2940, %2927
  %2946 = phi float [ %2944, %2940 ], [ 1.000000e+00, %2927 ]
  %2947 = fmul fast float %2936, %2946
  %2948 = extractvalue %dx.types.CBufRet.f32 %2934, 0
  %2949 = fmul fast float %2947, %2948
  %2950 = fdiv fast float %2919, %2949
  %2951 = fdiv fast float %2922, %2949
  %2952 = fdiv fast float %2925, %2949
  %2953 = call float @dx.op.binary.f32(i32 35, float %2950, float 0.000000e+00)  ; FMax(a,b)
  %2954 = call float @dx.op.binary.f32(i32 35, float %2951, float 0.000000e+00)  ; FMax(a,b)
  %2955 = call float @dx.op.binary.f32(i32 35, float %2952, float 0.000000e+00)  ; FMax(a,b)
  %2956 = fmul fast float %2931, %2931
  %2957 = fsub fast float %2953, %2919
  %2958 = fsub fast float %2954, %2922
  %2959 = fsub fast float %2955, %2925
  %2960 = fmul fast float %2957, %2956
  %2961 = fmul fast float %2958, %2956
  %2962 = fmul fast float %2959, %2956
  %2963 = fadd fast float %2960, %2919
  %2964 = fadd fast float %2961, %2922
  %2965 = fadd fast float %2962, %2925
  br label %2966

; <label>:2966                                    ; preds = %2945, %2901
  %2967 = phi float [ %2963, %2945 ], [ %2919, %2901 ]
  %2968 = phi float [ %2964, %2945 ], [ %2922, %2901 ]
  %2969 = phi float [ %2965, %2945 ], [ %2925, %2901 ]
  %2970 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %2971 = extractvalue %dx.types.CBufRet.f32 %2970, 0
  %2972 = fcmp fast ogt float %1200, 0.000000e+00
  %2973 = select i1 %2972, float %2590, float 0.000000e+00
  %2974 = fmul fast float %2971, 0x3F50624DE0000000
  %2975 = fadd fast float %2974, %2973
  %2976 = fmul fast float %2975, %1196
  %2977 = fcmp fast une float %1194, 1.000000e+00
  br i1 %2977, label %2978, label %2993

; <label>:2978                                    ; preds = %2966
  %2979 = fcmp fast une float %1197, 0.000000e+00
  %2980 = fadd fast float %2976, %2906
  %2981 = fmul fast float %2980, %1199
  %2982 = select i1 %2979, float %2981, float %2976
  %2983 = call float @dx.op.unary.f32(i32 13, float %2982)  ; Sin(value)
  %2984 = fmul fast float %2983, 5.000000e-01
  %2985 = fadd fast float %2984, 5.000000e-01
  %2986 = fadd fast float %1194, -1.000000e+00
  %2987 = fmul fast float %2985, %2986
  %2988 = fadd fast float %2987, 1.000000e+00
  %2989 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %2988)  ; FMax(a,b)
  %2990 = fmul fast float %2989, %2967
  %2991 = fmul fast float %2989, %2968
  %2992 = fmul fast float %2989, %2969
  br label %2993

; <label>:2993                                    ; preds = %2978, %2966
  %2994 = phi float [ %2990, %2978 ], [ %2967, %2966 ]
  %2995 = phi float [ %2991, %2978 ], [ %2968, %2966 ]
  %2996 = phi float [ %2992, %2978 ], [ %2969, %2966 ]
  %2997 = fcmp fast une float %1142, 0.000000e+00
  br i1 %2997, label %2998, label %3007

; <label>:2998                                    ; preds = %2993
  %2999 = fadd fast float %2906, %1202
  %3000 = call float @dx.op.binary.f32(i32 35, float %1203, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %3001 = fdiv fast float %2999, %3000
  %3002 = call float @dx.op.unary.f32(i32 12, float %3001)  ; Cos(value)
  %3003 = fmul fast float %3002, 5.000000e-01
  %3004 = fadd fast float %3003, 5.000000e-01
  %3005 = fmul fast float %3004, %3004
  %3006 = fmul fast float %3005, %3004
  br label %3023

; <label>:3007                                    ; preds = %2993
  %3008 = fadd fast float %1203, 1.000000e+00
  %3009 = fsub fast float 1.000000e+00, %1202
  %3010 = fmul fast float %3008, %3009
  %3011 = fsub fast float %1203, %3010
  %3012 = fadd fast float %3011, %2906
  %3013 = call float @dx.op.unary.f32(i32 7, float %3012)  ; Saturate(value)
  %3014 = fdiv fast float %3013, %1203
  %3015 = call float @dx.op.unary.f32(i32 7, float %3014)  ; Saturate(value)
  %3016 = fmul fast float %3015, 2.000000e+00
  %3017 = fsub fast float 3.000000e+00, %3016
  %3018 = fmul fast float %3015, %3015
  %3019 = fmul fast float %3018, %3017
  %3020 = fsub fast float 1.000000e+00, %3019
  %3021 = fmul fast float %3019, 4.000000e+00
  %3022 = fmul fast float %3021, %3020
  br label %3023

; <label>:3023                                    ; preds = %3007, %2998
  %3024 = phi float [ %3006, %2998 ], [ %3022, %3007 ]
  %3025 = fmul fast float %3024, %2967
  %3026 = fmul fast float %3024, %2968
  %3027 = fmul fast float %3024, %2969
  %3028 = fcmp fast ogt float %1201, 0.000000e+00
  %3029 = select i1 %3028, float %3025, float %2994
  %3030 = select i1 %3028, float %3026, float %2995
  %3031 = select i1 %3028, float %3027, float %2996
  %3032 = fcmp fast ogt float %1141, 0.000000e+00
  br i1 %3032, label %3033, label %3053

; <label>:3033                                    ; preds = %3023
  %3034 = fcmp fast oeq float %1141, 0.000000e+00
  %3035 = select i1 %3034, float 0x3F1A36E2E0000000, float %1141
  %3036 = fdiv fast float %2906, %3035
  %3037 = call float @dx.op.unary.f32(i32 7, float %3036)  ; Saturate(value)
  %3038 = fmul fast float %3037, 2.000000e+00
  %3039 = fsub fast float 3.000000e+00, %3038
  %3040 = fsub fast float %2967, %3029
  %3041 = fsub fast float %2968, %3030
  %3042 = fsub fast float %2969, %3031
  %3043 = fmul fast float %3037, %3037
  %3044 = fmul fast float %3043, %3040
  %3045 = fmul fast float %3044, %3039
  %3046 = fmul fast float %3043, %3041
  %3047 = fmul fast float %3046, %3039
  %3048 = fmul fast float %3043, %3042
  %3049 = fmul fast float %3048, %3039
  %3050 = fadd fast float %3045, %3029
  %3051 = fadd fast float %3047, %3030
  %3052 = fadd fast float %3049, %3031
  br label %3053

; <label>:3053                                    ; preds = %3033, %3023
  %3054 = phi float [ %3050, %3033 ], [ %3029, %3023 ]
  %3055 = phi float [ %3051, %3033 ], [ %3030, %3023 ]
  %3056 = phi float [ %3052, %3033 ], [ %3031, %3023 ]
  %3057 = call float @dx.op.dot3.f32(i32 55, float %726, float %727, float %728, float %726, float %727, float %728)  ; Dot3(ax,ay,az,bx,by,bz)
  %3058 = call float @dx.op.unary.f32(i32 25, float %3057)  ; Rsqrt(value)
  %3059 = call float @dx.op.dot3.f32(i32 55, float %742, float %743, float %744, float %742, float %743, float %744)  ; Dot3(ax,ay,az,bx,by,bz)
  %3060 = call float @dx.op.unary.f32(i32 25, float %3059)  ; Rsqrt(value)
  %3061 = fmul fast float %3060, %742
  %3062 = fmul fast float %3060, %743
  %3063 = fmul fast float %3060, %744
  %3064 = call float @dx.op.dot3.f32(i32 55, float %762, float %763, float %764, float %762, float %763, float %764)  ; Dot3(ax,ay,az,bx,by,bz)
  %3065 = call float @dx.op.unary.f32(i32 25, float %3064)  ; Rsqrt(value)
  %3066 = fmul fast float %3065, %762
  %3067 = fmul fast float %3065, %763
  %3068 = fmul fast float %3065, %764
  %3069 = fmul fast float %2912, %726
  %3070 = fmul fast float %3069, %3058
  %3071 = call float @dx.op.tertiary.f32(i32 46, float %2913, float %3061, float %3070)  ; FMad(a,b,c)
  %3072 = call float @dx.op.tertiary.f32(i32 46, float %2914, float %3066, float %3071)  ; FMad(a,b,c)
  %3073 = fmul fast float %2912, %727
  %3074 = fmul fast float %3073, %3058
  %3075 = call float @dx.op.tertiary.f32(i32 46, float %2913, float %3062, float %3074)  ; FMad(a,b,c)
  %3076 = call float @dx.op.tertiary.f32(i32 46, float %2914, float %3067, float %3075)  ; FMad(a,b,c)
  %3077 = fmul fast float %2912, %728
  %3078 = fmul fast float %3077, %3058
  %3079 = call float @dx.op.tertiary.f32(i32 46, float %2913, float %3063, float %3078)  ; FMad(a,b,c)
  %3080 = call float @dx.op.tertiary.f32(i32 46, float %2914, float %3068, float %3079)  ; FMad(a,b,c)
  %3081 = call float @dx.op.dot3.f32(i32 55, float %3072, float %3076, float %3080, float %3072, float %3076, float %3080)  ; Dot3(ax,ay,az,bx,by,bz)
  %3082 = call float @dx.op.unary.f32(i32 25, float %3081)  ; Rsqrt(value)
  %3083 = fmul fast float %3082, %3072
  %3084 = fmul fast float %3082, %3076
  %3085 = fmul fast float %3082, %3080
  %3086 = select i1 %2908, float %2789, float %1673
  %3087 = fcmp fast ogt float %1262, 0.000000e+00
  br i1 %3087, label %3088, label %3203

; <label>:3088                                    ; preds = %3053
  %3089 = fsub fast float -0.000000e+00, %201
  %3090 = fsub fast float -0.000000e+00, %202
  %3091 = fsub fast float -0.000000e+00, %203
  %3092 = call float @dx.op.dot3.f32(i32 55, float %3089, float %3090, float %3091, float %3083, float %3084, float %3085)  ; Dot3(ax,ay,az,bx,by,bz)
  %3093 = fmul fast float %2904, %1260
  %3094 = call float @dx.op.unary.f32(i32 7, float %3093)  ; Saturate(value)
  %3095 = call float @dx.op.unary.f32(i32 6, float %3092)  ; FAbs(value)
  %3096 = call float @dx.op.binary.f32(i32 35, float %2910, float %2911)  ; FMax(a,b)
  %3097 = call float @dx.op.binary.f32(i32 35, float %2909, float %3096)  ; FMax(a,b)
  %3098 = call float @dx.op.binary.f32(i32 36, float %2910, float %2911)  ; FMin(a,b)
  %3099 = call float @dx.op.binary.f32(i32 36, float %2909, float %3098)  ; FMin(a,b)
  %3100 = fsub fast float %3097, %3099
  %3101 = fadd fast float %3100, 0x3EB0C6F7A0000000
  %3102 = fcmp fast une float %3097, 0.000000e+00
  %3103 = fdiv fast float %3101, %3097
  %3104 = select i1 %3102, float %3103, float 0.000000e+00
  %3105 = fcmp fast oeq float %2909, %3097
  br i1 %3105, label %3106, label %3109

; <label>:3106                                    ; preds = %3088
  %3107 = fsub fast float %2910, %2911
  %3108 = fdiv fast float %3107, %3101
  br label %3119

; <label>:3109                                    ; preds = %3088
  %3110 = fcmp fast oeq float %2910, %3097
  br i1 %3110, label %3111, label %3115

; <label>:3111                                    ; preds = %3109
  %3112 = fsub fast float %2911, %2909
  %3113 = fdiv fast float %3112, %3101
  %3114 = fadd fast float %3113, 2.000000e+00
  br label %3119

; <label>:3115                                    ; preds = %3109
  %3116 = fsub fast float %2909, %2910
  %3117 = fdiv fast float %3116, %3101
  %3118 = fadd fast float %3117, 4.000000e+00
  br label %3119

; <label>:3119                                    ; preds = %3115, %3111, %3106
  %3120 = phi float [ %3108, %3106 ], [ %3114, %3111 ], [ %3118, %3115 ]
  %3121 = fmul fast float %3120, 0x3FC5555560000000
  %3122 = call float @dx.op.unary.f32(i32 22, float %3121)  ; Frc(value)
  %3123 = fmul fast float %3122, 3.000000e+00
  %3124 = fsub fast float 1.000000e+00, %3123
  %3125 = call float @dx.op.unary.f32(i32 6, float %3124)  ; FAbs(value)
  %3126 = call float @dx.op.unary.f32(i32 7, float %3125)  ; Saturate(value)
  %3127 = fmul fast float %3126, 0x3FBF7CED80000000
  %3128 = fadd fast float %3123, -2.000000e+00
  %3129 = call float @dx.op.unary.f32(i32 6, float %3128)  ; FAbs(value)
  %3130 = call float @dx.op.unary.f32(i32 7, float %3129)  ; Saturate(value)
  %3131 = fsub fast float 0x3FA70A3E00000000, %3127
  %3132 = fmul fast float %3130, %3131
  %3133 = fadd fast float %3132, 0x3FB3F7CE80000000
  %3134 = fmul fast float %3133, %3104
  %3135 = fadd fast float %1261, 0xBF80624C00000000
  %3136 = fadd fast float %3135, %3134
  %3137 = fmul fast float %3095, %3094
  %3138 = fcmp fast ogt float %1149, 0.000000e+00
  %3139 = select i1 %3138, float %3136, float %1261
  %3140 = fadd fast float %3137, -5.000000e-01
  %3141 = fadd fast float %3140, %3139
  %3142 = fmul fast float %3141, 3.500000e+01
  %3143 = fmul fast float %3141, 0x4038D99980000000
  %3144 = fmul fast float %3141, 0x403E733340000000
  %3145 = call float @dx.op.unary.f32(i32 12, float %3143)  ; Cos(value)
  %3146 = call float @dx.op.unary.f32(i32 12, float %3144)  ; Cos(value)
  %3147 = call float @dx.op.unary.f32(i32 12, float %3142)  ; Cos(value)
  %3148 = fmul fast float %3145, -5.000000e-01
  %3149 = fmul fast float %3146, -5.000000e-01
  %3150 = fmul fast float %3147, -5.000000e-01
  %3151 = fadd fast float %3148, 5.000000e-01
  %3152 = fadd fast float %3149, 5.000000e-01
  %3153 = fadd fast float %3150, 5.000000e-01
  %3154 = fmul fast float %3148, %3137
  %3155 = fmul fast float %3149, %3137
  %3156 = fmul fast float %3150, %3137
  %3157 = fsub fast float %3151, %3154
  %3158 = fsub fast float %3152, %3155
  %3159 = fsub fast float %3153, %3156
  %3160 = fmul fast float %2909, 4.000000e+00
  %3161 = fmul fast float %3157, %3157
  %3162 = fmul fast float %3161, %3160
  %3163 = fmul fast float %2910, 4.000000e+00
  %3164 = fmul fast float %3158, %3158
  %3165 = fmul fast float %3164, %3163
  %3166 = fmul fast float %2911, 4.000000e+00
  %3167 = fmul fast float %3159, %3159
  %3168 = fmul fast float %3167, %3166
  %3169 = fcmp fast ogt float %1150, 0.000000e+00
  br i1 %3169, label %3203, label %3170, !dx.controlflow.hints !95

; <label>:3170                                    ; preds = %3119
  br i1 %3138, label %3171, label %3190

; <label>:3171                                    ; preds = %3170
  %3172 = fmul fast float %3159, %3097
  %3173 = fsub fast float %3172, %2911
  %3174 = fmul fast float %3158, %3097
  %3175 = fsub fast float %3174, %2910
  %3176 = fmul fast float %3157, %3097
  %3177 = fsub fast float %3176, %2909
  %3178 = call float @dx.op.unary.f32(i32 6, float %1262)  ; FAbs(value)
  %3179 = fmul fast float %3095, %3095
  %3180 = fmul fast float %3179, %3095
  %3181 = fsub fast float 1.000000e+00, %3180
  %3182 = fmul fast float %3181, %2904
  %3183 = fmul fast float %3182, %3178
  %3184 = fmul fast float %3183, %3177
  %3185 = fmul fast float %3183, %3175
  %3186 = fmul fast float %3183, %3173
  %3187 = fadd fast float %3184, %2909
  %3188 = fadd fast float %3185, %2910
  %3189 = fadd fast float %3186, %2911
  br label %3203

; <label>:3190                                    ; preds = %3170
  %3191 = fsub fast float %3162, %2909
  %3192 = fsub fast float %3165, %2910
  %3193 = fsub fast float %3168, %2911
  %3194 = fmul fast float %3191, %2904
  %3195 = fmul fast float %3194, %1262
  %3196 = fmul fast float %3192, %2904
  %3197 = fmul fast float %3196, %1262
  %3198 = fmul fast float %3193, %2904
  %3199 = fmul fast float %3198, %1262
  %3200 = fadd fast float %3195, %2909
  %3201 = fadd fast float %3197, %2910
  %3202 = fadd fast float %3199, %2911
  br label %3203

; <label>:3203                                    ; preds = %3190, %3171, %3119, %3053
  %3204 = phi float [ %3162, %3119 ], [ %3187, %3171 ], [ %3200, %3190 ], [ %2909, %3053 ]
  %3205 = phi float [ %3165, %3119 ], [ %3188, %3171 ], [ %3201, %3190 ], [ %2910, %3053 ]
  %3206 = phi float [ %3168, %3119 ], [ %3189, %3171 ], [ %3202, %3190 ], [ %2911, %3053 ]
  %3207 = fmul fast float %2905, %1263
  %3208 = fcmp fast ogt float %3207, 0.000000e+00
  br i1 %3208, label %3209, label %3294

; <label>:3209                                    ; preds = %3203
  %3210 = fmul fast float %3083, %1264
  %3211 = fmul fast float %3084, %1264
  %3212 = fmul fast float %3085, %1264
  %3213 = fsub fast float %201, %3210
  %3214 = fsub fast float %202, %3211
  %3215 = fsub fast float %203, %3212
  %3216 = call float @dx.op.dot3.f32(i32 55, float %3213, float %3214, float %3215, float %3213, float %3214, float %3215)  ; Dot3(ax,ay,az,bx,by,bz)
  %3217 = call float @dx.op.unary.f32(i32 25, float %3216)  ; Rsqrt(value)
  %3218 = fmul fast float %3217, %3213
  %3219 = fmul fast float %3217, %3214
  %3220 = fmul fast float %3217, %3215
  %3221 = fdiv fast float %3220, %3218
  %3222 = call float @dx.op.unary.f32(i32 17, float %3221)  ; Atan(value)
  %3223 = fadd fast float %3222, 0x400921FB60000000
  %3224 = fadd fast float %3222, 0xC00921FB60000000
  %3225 = fcmp fast olt float %3218, 0.000000e+00
  %3226 = fcmp fast oeq float %3218, 0.000000e+00
  %3227 = fcmp fast oge float %3220, 0.000000e+00
  %3228 = fcmp fast olt float %3220, 0.000000e+00
  %3229 = and i1 %3225, %3227
  %3230 = select i1 %3229, float %3223, float %3222
  %3231 = and i1 %3225, %3228
  %3232 = select i1 %3231, float %3224, float %3230
  %3233 = and i1 %3226, %3228
  %3234 = and i1 %3226, %3227
  %3235 = fmul fast float %3232, 0x3FC45F3060000000
  %3236 = fadd fast float %3235, 5.000000e-01
  %3237 = select i1 %3233, float 2.500000e-01, float %3236
  %3238 = select i1 %3234, float 7.500000e-01, float %3237
  %3239 = call float @dx.op.unary.f32(i32 22, float %3238)  ; Frc(value)
  %3240 = call float @dx.op.unary.f32(i32 15, float %3219)  ; Acos(value)
  %3241 = fmul fast float %3240, 0x3FD45F3060000000
  %3242 = call float @dx.op.unary.f32(i32 84, float %3239)  ; DerivCoarseY(value)
  %3243 = call float @dx.op.unary.f32(i32 84, float %3241)  ; DerivCoarseY(value)
  %3244 = call float @dx.op.unary.f32(i32 83, float %3239)  ; DerivCoarseX(value)
  %3245 = call float @dx.op.unary.f32(i32 83, float %3241)  ; DerivCoarseX(value)
  %3246 = fmul fast float %1547, %3244
  %3247 = fmul fast float %1547, %3245
  %3248 = fmul fast float %1550, %3242
  %3249 = fmul fast float %1550, %3243
  %3250 = icmp ne i32 %1306, -1
  %3251 = and i32 %2902, 65535
  %3252 = icmp eq i32 %1306, %3251
  %3253 = and i1 %3250, %3252
  br i1 %3253, label %3254, label %3272

; <label>:3254                                    ; preds = %3209
  %3255 = call float @dx.op.dot2.f32(i32 54, float %3246, float %3247, float %3246, float %3247)  ; Dot2(ax,ay,bx,by)
  %3256 = call float @dx.op.dot2.f32(i32 54, float %3248, float %3249, float %3248, float %3249)  ; Dot2(ax,ay,bx,by)
  %3257 = call float @dx.op.unary.f32(i32 24, float %3255)  ; Sqrt(value)
  %3258 = call float @dx.op.unary.f32(i32 24, float %3256)  ; Sqrt(value)
  %3259 = call float @dx.op.binary.f32(i32 35, float %3257, float %3258)  ; FMax(a,b)
  %3260 = call float @dx.op.binary.f32(i32 36, float %3257, float %3258)  ; FMin(a,b)
  %3261 = fdiv fast float %3259, %3260
  %3262 = call float @dx.op.unary.f32(i32 28, float %3261)  ; Round_pi(value)
  %3263 = call float @dx.op.binary.f32(i32 36, float %3262, float 4.000000e+00)  ; FMin(a,b)
  %3264 = fmul fast float %3259, 8.192000e+03
  %3265 = fdiv fast float %3264, %3263
  %3266 = call float @dx.op.unary.f32(i32 23, float %3265)  ; Log(value)
  %3267 = fptoui float %3266 to i32
  %3268 = shl i32 %3267, 20
  %3269 = and i32 %3268, 15728640
  %3270 = and i32 %2902, -15728641
  %3271 = or i32 %3269, %3270
  br label %3272

; <label>:3272                                    ; preds = %3254, %3209
  %3273 = phi i32 [ %3271, %3254 ], [ %2902, %3209 ]
  %3274 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3275 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1496, %dx.types.Handle %3274, float %3239, float %3241, float undef, float undef, i32 0, i32 0, i32 undef, float %3246, float %3247, float undef, float %3248, float %3249, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3276 = extractvalue %dx.types.ResRet.f32 %3275, 0
  %3277 = extractvalue %dx.types.ResRet.f32 %3275, 1
  %3278 = extractvalue %dx.types.ResRet.f32 %3275, 2
  %3279 = fmul fast float %3204, 2.000000e+00
  %3280 = fmul fast float %3279, %3276
  %3281 = fmul fast float %3205, 2.000000e+00
  %3282 = fmul fast float %3281, %3277
  %3283 = fmul fast float %3206, 2.000000e+00
  %3284 = fmul fast float %3283, %3278
  %3285 = fsub fast float %3280, %3204
  %3286 = fsub fast float %3282, %3205
  %3287 = fsub fast float %3284, %3206
  %3288 = fmul fast float %3285, %3207
  %3289 = fmul fast float %3207, %3286
  %3290 = fmul fast float %3207, %3287
  %3291 = fadd fast float %3288, %3204
  %3292 = fadd fast float %3289, %3205
  %3293 = fadd fast float %3290, %3206
  br label %3294

; <label>:3294                                    ; preds = %3272, %3203
  %3295 = phi i32 [ %3273, %3272 ], [ %2902, %3203 ]
  %3296 = phi float [ %3291, %3272 ], [ %3204, %3203 ]
  %3297 = phi float [ %3292, %3272 ], [ %3205, %3203 ]
  %3298 = phi float [ %3293, %3272 ], [ %3206, %3203 ]
  %3299 = call float @dx.op.dot3.f32(i32 55, float %3083, float %3084, float %3085, float %201, float %202, float %203)  ; Dot3(ax,ay,az,bx,by,bz)
  %3300 = call float @dx.op.unary.f32(i32 6, float %3299)  ; FAbs(value)
  %3301 = fsub fast float 1.000000e+00, %3300
  %3302 = fmul fast float %3301, %3301
  %3303 = fmul fast float %3302, %2907
  %3304 = fmul fast float %3303, %1265
  %3305 = fmul fast float %3296, 7.000000e+00
  %3306 = fmul fast float %3297, 7.000000e+00
  %3307 = fmul fast float %3298, 7.000000e+00
  %3308 = fmul fast float %3305, %3304
  %3309 = fmul fast float %3306, %3304
  %3310 = fmul fast float %3307, %3304
  %3311 = fadd fast float %3308, %3296
  %3312 = fadd fast float %3309, %3297
  %3313 = fadd fast float %3310, %3298
  %3314 = call float @dx.op.unary.f32(i32 7, float %3311)  ; Saturate(value)
  %3315 = call float @dx.op.unary.f32(i32 7, float %3312)  ; Saturate(value)
  %3316 = call float @dx.op.unary.f32(i32 7, float %3313)  ; Saturate(value)
  %3317 = fsub fast float 1.000000e+00, %3303
  %3318 = fmul fast float %3303, %1266
  %3319 = fadd fast float %3317, %3318
  %3320 = fmul fast float %3319, %3086
  %3321 = select i1 %2908, float %2810, float %1167
  %3322 = fmul fast float %1582, 2.000000e+00
  %3323 = fadd fast float %3322, -1.000000e+00
  %3324 = call float @dx.op.unary.f32(i32 7, float %3323)  ; Saturate(value)
  %3325 = fsub fast float 1.000000e+00, %1184
  %3326 = call float @dx.op.unary.f32(i32 7, float %3322)  ; Saturate(value)
  %3327 = fmul fast float %3324, %3325
  %3328 = fmul fast float %3326, %1184
  %3329 = fadd fast float %3328, %3327
  %3330 = fcmp fast une float %1175, 0.000000e+00
  br i1 %3330, label %3331, label %3424

; <label>:3331                                    ; preds = %3294
  %3332 = call float @dx.op.binary.f32(i32 35, float %3054, float %3055)  ; FMax(a,b)
  %3333 = call float @dx.op.binary.f32(i32 35, float %3332, float %3056)  ; FMax(a,b)
  %3334 = call float @dx.op.binary.f32(i32 35, float %2915, float 0x3EE4F8B580000000)  ; FMax(a,b)
  %3335 = fmul fast float %2916, %3334
  %3336 = fdiv fast float %3333, %3335
  %3337 = fcmp fast olt float %1088, 1.000000e+00
  br i1 %3337, label %3338, label %3343

; <label>:3338                                    ; preds = %3331
  %3339 = call float @dx.op.binary.f32(i32 35, float %2432, float %2433)  ; FMax(a,b)
  %3340 = call float @dx.op.binary.f32(i32 35, float %3339, float %2434)  ; FMax(a,b)
  %3341 = fcmp fast olt float %3340, %1088
  %3342 = select i1 %3341, float 0.000000e+00, float 1.000000e+00
  br label %3343

; <label>:3343                                    ; preds = %3338, %3331
  %3344 = phi float [ %3342, %3338 ], [ %3336, %3331 ]
  %3345 = call float @dx.op.unary.f32(i32 7, float %3344)  ; Saturate(value)
  %3346 = fcmp fast une float %1177, 0.000000e+00
  br i1 %3346, label %3347, label %3360

; <label>:3347                                    ; preds = %3343
  %3348 = call float @dx.op.binary.f32(i32 35, float %3314, float %3315)  ; FMax(a,b)
  %3349 = call float @dx.op.binary.f32(i32 35, float %3348, float %3316)  ; FMax(a,b)
  %3350 = fsub fast float %1179, %1178
  %3351 = fsub fast float %3349, %1178
  %3352 = fdiv fast float %3351, %3350
  %3353 = call float @dx.op.unary.f32(i32 7, float %3352)  ; Saturate(value)
  %3354 = fmul fast float %3353, 2.000000e+00
  %3355 = fsub fast float 3.000000e+00, %3354
  %3356 = fmul fast float %3353, %3353
  %3357 = fmul fast float %3356, %3344
  %3358 = fmul fast float %3357, %3355
  %3359 = fmul fast float %3358, %3345
  br label %3360

; <label>:3360                                    ; preds = %3347, %3343
  %3361 = phi float [ %3358, %3347 ], [ %3344, %3343 ]
  %3362 = phi float [ %3359, %3347 ], [ %3345, %3343 ]
  %3363 = fcmp fast une float %1176, 0.000000e+00
  br i1 %3363, label %3371, label %3364

; <label>:3364                                    ; preds = %3360
  %3365 = fmul fast float %3362, %3314
  %3366 = fmul fast float %3362, %3315
  %3367 = fmul fast float %3362, %3316
  %3368 = fsub fast float %3314, %3365
  %3369 = fsub fast float %3315, %3366
  %3370 = fsub fast float %3316, %3367
  br label %3371

; <label>:3371                                    ; preds = %3364, %3360
  %3372 = phi float [ %3314, %3360 ], [ %3368, %3364 ]
  %3373 = phi float [ %3315, %3360 ], [ %3369, %3364 ]
  %3374 = phi float [ %3316, %3360 ], [ %3370, %3364 ]
  %3375 = fmul fast float %3314, %2915
  %3376 = fmul fast float %3375, %3361
  %3377 = fmul fast float %3376, %2916
  %3378 = fmul fast float %3315, %2915
  %3379 = fmul fast float %3378, %3361
  %3380 = fmul fast float %3379, %2916
  %3381 = fmul fast float %3316, %2915
  %3382 = fmul fast float %3381, %3361
  %3383 = fmul fast float %3382, %2916
  %3384 = fcmp fast une float %1182, 0.000000e+00
  %3385 = and i1 %3337, %3384
  br i1 %3385, label %3386, label %3424

; <label>:3386                                    ; preds = %3371
  %3387 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3388 = extractvalue %dx.types.CBufRet.f32 %3387, 0
  %3389 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %3390 = extractvalue %dx.types.CBufRet.f32 %3389, 1
  %3391 = fmul fast float %3390, %3388
  %3392 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %3393 = extractvalue %dx.types.CBufRet.i32 %3392, 1
  %3394 = icmp eq i32 %3393, 0
  br i1 %3394, label %3400, label %3395

; <label>:3395                                    ; preds = %3386
  %3396 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %3397 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %3396, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3398 = extractvalue %dx.types.ResRet.i32 %3397, 0
  %3399 = bitcast i32 %3398 to float
  br label %3400

; <label>:3400                                    ; preds = %3395, %3386
  %3401 = phi float [ %3399, %3395 ], [ 1.000000e+00, %3386 ]
  %3402 = fmul fast float %3391, %3401
  %3403 = extractvalue %dx.types.CBufRet.f32 %3389, 0
  %3404 = fmul fast float %3402, %3403
  %3405 = fdiv fast float %3377, %3404
  %3406 = fdiv fast float %3380, %3404
  %3407 = fdiv fast float %3383, %3404
  %3408 = call float @dx.op.binary.f32(i32 35, float %3405, float 0.000000e+00)  ; FMax(a,b)
  %3409 = call float @dx.op.binary.f32(i32 35, float %3406, float 0.000000e+00)  ; FMax(a,b)
  %3410 = call float @dx.op.binary.f32(i32 35, float %3407, float 0.000000e+00)  ; FMax(a,b)
  %3411 = call float @dx.op.unary.f32(i32 23, float %1183)  ; Log(value)
  %3412 = fmul fast float %3411, 3.000000e+00
  %3413 = call float @dx.op.unary.f32(i32 21, float %3412)  ; Exp(value)
  %3414 = fmul fast float %3413, %3413
  %3415 = fsub fast float %3408, %3377
  %3416 = fsub fast float %3409, %3380
  %3417 = fsub fast float %3410, %3383
  %3418 = fmul fast float %3414, %3415
  %3419 = fmul fast float %3414, %3416
  %3420 = fmul fast float %3414, %3417
  %3421 = fadd fast float %3418, %3377
  %3422 = fadd fast float %3419, %3380
  %3423 = fadd fast float %3420, %3383
  br label %3424

; <label>:3424                                    ; preds = %3400, %3371, %3294
  %3425 = phi float [ %3054, %3294 ], [ %3421, %3400 ], [ %3377, %3371 ]
  %3426 = phi float [ %3055, %3294 ], [ %3422, %3400 ], [ %3380, %3371 ]
  %3427 = phi float [ %3056, %3294 ], [ %3423, %3400 ], [ %3383, %3371 ]
  %3428 = phi float [ %3314, %3294 ], [ %3372, %3400 ], [ %3372, %3371 ]
  %3429 = phi float [ %3315, %3294 ], [ %3373, %3400 ], [ %3373, %3371 ]
  %3430 = phi float [ %3316, %3294 ], [ %3374, %3400 ], [ %3374, %3371 ]
  %3431 = fmul fast float %3329, %1084
  %3432 = fcmp fast une float %1157, 0.000000e+00
  br i1 %3432, label %3433, label %3630

; <label>:3433                                    ; preds = %3424
  %3434 = call float @dx.op.binary.f32(i32 35, float %1076, float %1077)  ; FMax(a,b)
  %3435 = call float @dx.op.binary.f32(i32 35, float %1075, float %3434)  ; FMax(a,b)
  %3436 = call float @dx.op.binary.f32(i32 36, float %1076, float %1077)  ; FMin(a,b)
  %3437 = call float @dx.op.binary.f32(i32 36, float %1075, float %3436)  ; FMin(a,b)
  %3438 = fsub fast float %3435, %3437
  %3439 = fdiv fast float 1.000000e+00, %3438
  %3440 = fcmp fast oeq float %3438, 0.000000e+00
  %3441 = select i1 %3440, float 0.000000e+00, float %3439
  %3442 = fcmp fast oeq float %1075, %3435
  br i1 %3442, label %3443, label %3446

; <label>:3443                                    ; preds = %3433
  %3444 = fsub fast float %1076, %1077
  %3445 = fmul fast float %3441, %3444
  br label %3456

; <label>:3446                                    ; preds = %3433
  %3447 = fcmp fast oeq float %1076, %3435
  br i1 %3447, label %3448, label %3452

; <label>:3448                                    ; preds = %3446
  %3449 = fsub fast float %1077, %1075
  %3450 = fmul fast float %3441, %3449
  %3451 = fadd fast float %3450, 2.000000e+00
  br label %3456

; <label>:3452                                    ; preds = %3446
  %3453 = fsub fast float %1075, %1076
  %3454 = fmul fast float %3441, %3453
  %3455 = fadd fast float %3454, 4.000000e+00
  br label %3456

; <label>:3456                                    ; preds = %3452, %3448, %3443
  %3457 = phi float [ %3445, %3443 ], [ %3451, %3448 ], [ %3455, %3452 ]
  %3458 = fmul fast float %3457, 0x3FC5555560000000
  %3459 = call float @dx.op.unary.f32(i32 22, float %3458)  ; Frc(value)
  %3460 = call float @dx.op.binary.f32(i32 35, float %3429, float %3430)  ; FMax(a,b)
  %3461 = call float @dx.op.binary.f32(i32 35, float %3428, float %3460)  ; FMax(a,b)
  %3462 = call float @dx.op.binary.f32(i32 36, float %3429, float %3430)  ; FMin(a,b)
  %3463 = call float @dx.op.binary.f32(i32 36, float %3428, float %3462)  ; FMin(a,b)
  %3464 = fsub fast float %3461, %3463
  %3465 = fdiv fast float 1.000000e+00, %3464
  %3466 = fcmp fast oeq float %3464, 0.000000e+00
  %3467 = select i1 %3466, float 0.000000e+00, float %3465
  %3468 = fcmp fast oeq float %3428, %3461
  br i1 %3468, label %3469, label %3472

; <label>:3469                                    ; preds = %3456
  %3470 = fsub fast float %3429, %3430
  %3471 = fmul fast float %3467, %3470
  br label %3482

; <label>:3472                                    ; preds = %3456
  %3473 = fcmp fast oeq float %3429, %3461
  br i1 %3473, label %3474, label %3478

; <label>:3474                                    ; preds = %3472
  %3475 = fsub fast float %3430, %3428
  %3476 = fmul fast float %3467, %3475
  %3477 = fadd fast float %3476, 2.000000e+00
  br label %3482

; <label>:3478                                    ; preds = %3472
  %3479 = fsub fast float %3428, %3429
  %3480 = fmul fast float %3467, %3479
  %3481 = fadd fast float %3480, 4.000000e+00
  br label %3482

; <label>:3482                                    ; preds = %3478, %3474, %3469
  %3483 = phi float [ %3471, %3469 ], [ %3477, %3474 ], [ %3481, %3478 ]
  %3484 = fmul fast float %3483, 0x3FC5555560000000
  %3485 = call float @dx.op.unary.f32(i32 22, float %3484)  ; Frc(value)
  %3486 = fcmp fast ogt float %3459, 5.000000e-01
  %3487 = fsub fast float 1.000000e+00, %3459
  %3488 = select i1 %3486, float %3487, float %3459
  %3489 = fcmp fast ogt float %3485, 5.000000e-01
  %3490 = fsub fast float 1.000000e+00, %3485
  %3491 = select i1 %3489, float %3490, float %3485
  %3492 = fsub fast float %3488, %3491
  %3493 = call float @dx.op.unary.f32(i32 6, float %3492)  ; FAbs(value)
  %3494 = call float @dx.op.binary.f32(i32 35, float %3493, float %1173)  ; FMax(a,b)
  %3495 = fsub fast float %3494, %3493
  %3496 = fmul fast float %3495, %1164
  %3497 = fadd fast float %1159, 1.000000e+00
  %3498 = fsub fast float 1.000000e+00, %1158
  %3499 = fmul fast float %3497, %3498
  %3500 = fsub fast float %3497, %3499
  %3501 = fsub fast float %3500, %3493
  %3502 = fsub fast float %3501, %3496
  %3503 = call float @dx.op.unary.f32(i32 7, float %3502)  ; Saturate(value)
  %3504 = fdiv fast float %3503, %1159
  %3505 = call float @dx.op.unary.f32(i32 7, float %3504)  ; Saturate(value)
  %3506 = fmul fast float %3505, 2.000000e+00
  %3507 = fsub fast float 3.000000e+00, %3506
  %3508 = fmul fast float %3505, %3505
  %3509 = fmul fast float %3508, %3507
  %3510 = fcmp fast une float %3461, 0.000000e+00
  %3511 = fdiv fast float %3464, %3461
  %3512 = select i1 %3510, float %3511, float 0.000000e+00
  br i1 %3468, label %3513, label %3516

; <label>:3513                                    ; preds = %3482
  %3514 = fsub fast float %3429, %3430
  %3515 = fmul fast float %3467, %3514
  br label %3526

; <label>:3516                                    ; preds = %3482
  %3517 = fcmp fast oeq float %3429, %3461
  br i1 %3517, label %3518, label %3522

; <label>:3518                                    ; preds = %3516
  %3519 = fsub fast float %3430, %3428
  %3520 = fmul fast float %3467, %3519
  %3521 = fadd fast float %3520, 2.000000e+00
  br label %3526

; <label>:3522                                    ; preds = %3516
  %3523 = fsub fast float %3428, %3429
  %3524 = fmul fast float %3467, %3523
  %3525 = fadd fast float %3524, 4.000000e+00
  br label %3526

; <label>:3526                                    ; preds = %3522, %3518, %3513
  %3527 = phi float [ %3515, %3513 ], [ %3521, %3518 ], [ %3525, %3522 ]
  %3528 = fmul fast float %3527, 0x3FC5555560000000
  %3529 = call float @dx.op.unary.f32(i32 22, float %3528)  ; Frc(value)
  %3530 = fadd fast float %3529, %1078
  %3531 = fadd fast float %3512, %1079
  %3532 = fadd fast float %3461, %1080
  %3533 = call float @dx.op.unary.f32(i32 22, float %3530)  ; Frc(value)
  %3534 = call float @dx.op.unary.f32(i32 7, float %3533)  ; Saturate(value)
  %3535 = call float @dx.op.unary.f32(i32 7, float %3531)  ; Saturate(value)
  %3536 = call float @dx.op.unary.f32(i32 7, float %3532)  ; Saturate(value)
  %3537 = fadd fast float %3534, 0x3FE5555560000000
  %3538 = fadd fast float %3534, 0x3FD5555560000000
  %3539 = call float @dx.op.unary.f32(i32 22, float %3534)  ; Frc(value)
  %3540 = call float @dx.op.unary.f32(i32 22, float %3537)  ; Frc(value)
  %3541 = call float @dx.op.unary.f32(i32 22, float %3538)  ; Frc(value)
  %3542 = fmul fast float %3539, 2.000000e+00
  %3543 = fmul fast float %3540, 2.000000e+00
  %3544 = fmul fast float %3541, 2.000000e+00
  %3545 = fadd fast float %3542, -1.000000e+00
  %3546 = fadd fast float %3543, -1.000000e+00
  %3547 = fadd fast float %3544, -1.000000e+00
  %3548 = call float @dx.op.unary.f32(i32 6, float %3545)  ; FAbs(value)
  %3549 = call float @dx.op.unary.f32(i32 6, float %3546)  ; FAbs(value)
  %3550 = call float @dx.op.unary.f32(i32 6, float %3547)  ; FAbs(value)
  %3551 = fmul fast float %3548, 3.000000e+00
  %3552 = fmul fast float %3549, 3.000000e+00
  %3553 = fmul fast float %3550, 3.000000e+00
  %3554 = fadd fast float %3551, -1.000000e+00
  %3555 = fadd fast float %3552, -1.000000e+00
  %3556 = fadd fast float %3553, -1.000000e+00
  %3557 = call float @dx.op.unary.f32(i32 7, float %3554)  ; Saturate(value)
  %3558 = call float @dx.op.unary.f32(i32 7, float %3555)  ; Saturate(value)
  %3559 = call float @dx.op.unary.f32(i32 7, float %3556)  ; Saturate(value)
  %3560 = fadd fast float %3557, -1.000000e+00
  %3561 = fadd fast float %3558, -1.000000e+00
  %3562 = fadd fast float %3559, -1.000000e+00
  %3563 = fmul fast float %3560, %3535
  %3564 = fmul fast float %3561, %3535
  %3565 = fmul fast float %3562, %3535
  %3566 = fadd fast float %3563, 1.000000e+00
  %3567 = fadd fast float %3564, 1.000000e+00
  %3568 = fadd fast float %3565, 1.000000e+00
  %3569 = fmul fast float %3566, %3536
  %3570 = fmul fast float %3567, %3536
  %3571 = fmul fast float %3568, %3536
  %3572 = fsub fast float %3569, %3428
  %3573 = fsub fast float %3570, %3429
  %3574 = fsub fast float %3571, %3430
  %3575 = fmul fast float %3572, %3509
  %3576 = fmul fast float %3573, %3509
  %3577 = fmul fast float %3574, %3509
  %3578 = fadd fast float %3575, %3428
  %3579 = fadd fast float %3576, %3429
  %3580 = fadd fast float %3577, %3430
  %3581 = call float @dx.op.dot3.f32(i32 55, float %201, float %202, float %203, float %3083, float %3084, float %3085)  ; Dot3(ax,ay,az,bx,by,bz)
  %3582 = call float @dx.op.unary.f32(i32 6, float %3581)  ; FAbs(value)
  %3583 = fmul fast float %3321, %1161
  %3584 = fmul fast float %3583, %3582
  %3585 = fadd fast float %1162, -5.000000e-01
  %3586 = fadd fast float %3585, %3584
  %3587 = fmul fast float %3586, 3.500000e+01
  %3588 = fmul fast float %3586, 0x4038D99980000000
  %3589 = fmul fast float %3586, 0x403E733340000000
  %3590 = call float @dx.op.unary.f32(i32 12, float %3588)  ; Cos(value)
  %3591 = call float @dx.op.unary.f32(i32 12, float %3589)  ; Cos(value)
  %3592 = call float @dx.op.unary.f32(i32 12, float %3587)  ; Cos(value)
  %3593 = fmul fast float %3590, -5.000000e-01
  %3594 = fmul fast float %3591, -5.000000e-01
  %3595 = fmul fast float %3592, -5.000000e-01
  %3596 = fadd fast float %3593, 5.000000e-01
  %3597 = fadd fast float %3594, 5.000000e-01
  %3598 = fadd fast float %3595, 5.000000e-01
  %3599 = fmul fast float %3593, %3584
  %3600 = fmul fast float %3594, %3584
  %3601 = fmul fast float %3595, %3584
  %3602 = fsub fast float %3596, %3599
  %3603 = fsub fast float %3597, %3600
  %3604 = fsub fast float %3598, %3601
  %3605 = fmul fast float %3321, %1163
  %3606 = fmul fast float %3578, 2.000000e+00
  %3607 = fmul fast float %3602, %3602
  %3608 = fmul fast float %3607, %3606
  %3609 = fmul fast float %3579, 2.000000e+00
  %3610 = fmul fast float %3603, %3603
  %3611 = fmul fast float %3610, %3609
  %3612 = fmul fast float %3580, 2.000000e+00
  %3613 = fmul fast float %3604, %3604
  %3614 = fmul fast float %3613, %3612
  %3615 = fsub fast float %3608, %3578
  %3616 = fsub fast float %3611, %3579
  %3617 = fsub fast float %3614, %3580
  %3618 = fmul fast float %3615, %3605
  %3619 = fmul fast float %3616, %3605
  %3620 = fmul fast float %3617, %3605
  %3621 = fadd fast float %3618, %3578
  %3622 = fadd fast float %3619, %3579
  %3623 = fadd fast float %3620, %3580
  %3624 = fmul fast float %3509, %1165
  %3625 = call float @dx.op.binary.f32(i32 35, float %3321, float %3624)  ; FMax(a,b)
  %3626 = fmul fast float %3320, %1160
  %3627 = fsub fast float %3626, %3320
  %3628 = fmul fast float %3509, %3627
  %3629 = fadd fast float %3628, %3320
  br label %3630

; <label>:3630                                    ; preds = %3526, %3424
  %3631 = phi float [ %3629, %3526 ], [ %3320, %3424 ]
  %3632 = phi float [ %3625, %3526 ], [ %3321, %3424 ]
  %3633 = phi float [ %3621, %3526 ], [ %3428, %3424 ]
  %3634 = phi float [ %3622, %3526 ], [ %3429, %3424 ]
  %3635 = phi float [ %3623, %3526 ], [ %3430, %3424 ]
  %3636 = select i1 %2908, float %2859, float %2618
  %3637 = fsub float 1.000000e+00, %3636
  %3638 = icmp ne i32 %1280, -1
  %3639 = and i32 %3295, 65535
  %3640 = icmp eq i32 %1280, %3639
  %3641 = and i1 %3638, %3640
  br i1 %3641, label %3642, label %3660

; <label>:3642                                    ; preds = %3630
  %3643 = call float @dx.op.dot2.f32(i32 54, float %1644, float %1645, float %1644, float %1645)  ; Dot2(ax,ay,bx,by)
  %3644 = call float @dx.op.dot2.f32(i32 54, float %1646, float %1647, float %1646, float %1647)  ; Dot2(ax,ay,bx,by)
  %3645 = call float @dx.op.unary.f32(i32 24, float %3643)  ; Sqrt(value)
  %3646 = call float @dx.op.unary.f32(i32 24, float %3644)  ; Sqrt(value)
  %3647 = call float @dx.op.binary.f32(i32 35, float %3645, float %3646)  ; FMax(a,b)
  %3648 = call float @dx.op.binary.f32(i32 36, float %3645, float %3646)  ; FMin(a,b)
  %3649 = fdiv fast float %3647, %3648
  %3650 = call float @dx.op.unary.f32(i32 28, float %3649)  ; Round_pi(value)
  %3651 = call float @dx.op.binary.f32(i32 36, float %3650, float 4.000000e+00)  ; FMin(a,b)
  %3652 = fmul fast float %3647, 8.192000e+03
  %3653 = fdiv fast float %3652, %3651
  %3654 = call float @dx.op.unary.f32(i32 23, float %3653)  ; Log(value)
  %3655 = fptoui float %3654 to i32
  %3656 = shl i32 %3655, 20
  %3657 = and i32 %3656, 15728640
  %3658 = and i32 %3295, -15728641
  %3659 = or i32 %3657, %3658
  br label %3660

; <label>:3660                                    ; preds = %3642, %3630
  %3661 = phi i32 [ %3659, %3642 ], [ %3295, %3630 ]
  %3662 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3663 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1319, %dx.types.Handle %3662, float %717, float %718, float undef, float undef, i32 0, i32 0, i32 undef, float %1644, float %1645, float undef, float %1646, float %1647, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3664 = extractvalue %dx.types.ResRet.f32 %3663, 0
  %3665 = extractvalue %dx.types.ResRet.f32 %3663, 1
  %3666 = extractvalue %dx.types.ResRet.f32 %3663, 2
  %3667 = icmp ne i32 %1281, -1
  %3668 = and i32 %3661, 65535
  %3669 = icmp eq i32 %1281, %3668
  %3670 = and i1 %3667, %3669
  br i1 %3670, label %3671, label %3689

; <label>:3671                                    ; preds = %3660
  %3672 = call float @dx.op.dot2.f32(i32 54, float %1644, float %1645, float %1644, float %1645)  ; Dot2(ax,ay,bx,by)
  %3673 = call float @dx.op.dot2.f32(i32 54, float %1646, float %1647, float %1646, float %1647)  ; Dot2(ax,ay,bx,by)
  %3674 = call float @dx.op.unary.f32(i32 24, float %3672)  ; Sqrt(value)
  %3675 = call float @dx.op.unary.f32(i32 24, float %3673)  ; Sqrt(value)
  %3676 = call float @dx.op.binary.f32(i32 35, float %3674, float %3675)  ; FMax(a,b)
  %3677 = call float @dx.op.binary.f32(i32 36, float %3674, float %3675)  ; FMin(a,b)
  %3678 = fdiv fast float %3676, %3677
  %3679 = call float @dx.op.unary.f32(i32 28, float %3678)  ; Round_pi(value)
  %3680 = call float @dx.op.binary.f32(i32 36, float %3679, float 4.000000e+00)  ; FMin(a,b)
  %3681 = fmul fast float %3676, 8.192000e+03
  %3682 = fdiv fast float %3681, %3680
  %3683 = call float @dx.op.unary.f32(i32 23, float %3682)  ; Log(value)
  %3684 = fptoui float %3683 to i32
  %3685 = shl i32 %3684, 20
  %3686 = and i32 %3685, 15728640
  %3687 = and i32 %3661, -15728641
  %3688 = or i32 %3686, %3687
  br label %3689

; <label>:3689                                    ; preds = %3671, %3660
  %3690 = phi i32 [ %3688, %3671 ], [ %3661, %3660 ]
  %3691 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1327, %dx.types.Handle %3662, float %717, float %718, float undef, float undef, i32 0, i32 0, i32 undef, float %1644, float %1645, float undef, float %1646, float %1647, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3692 = extractvalue %dx.types.ResRet.f32 %3691, 3
  %3693 = fcmp fast ult float %1156, 1.000000e+00
  br i1 %3693, label %3886, label %3694

; <label>:3694                                    ; preds = %3689
  %3695 = extractvalue %dx.types.ResRet.f32 %3691, 2
  %3696 = extractvalue %dx.types.ResRet.f32 %3691, 1
  %3697 = extractvalue %dx.types.ResRet.f32 %3691, 0
  %3698 = fmul fast float %3697, 2.000000e+00
  %3699 = fmul fast float %3696, 2.000000e+00
  %3700 = fmul fast float %3695, 2.000000e+00
  %3701 = fadd fast float %3698, -1.000000e+00
  %3702 = fadd fast float %3699, -1.000000e+00
  %3703 = fadd fast float %3700, -1.000000e+00
  %3704 = fmul fast float %1156, 1.600000e+01
  %3705 = fptoui float %3704 to i32
  %3706 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1528, i32 %3705, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3707 = extractvalue %dx.types.ResRet.i32 %3706, 0
  %3708 = extractvalue %dx.types.ResRet.i32 %3706, 1
  %3709 = zext i32 %3707 to i64
  %3710 = zext i32 %3708 to i64
  %3711 = shl nuw i64 %3710, 32
  %3712 = or i64 %3711, %3709
  br label %3713

; <label>:3713                                    ; preds = %3716, %3694
  %3714 = phi i64 [ %3712, %3694 ], [ %3722, %3716 ]
  %3715 = icmp eq i64 %3714, 0
  br i1 %3715, label %3876, label %3716

; <label>:3716                                    ; preds = %3713
  %3717 = call i32 @dx.op.unaryBits.i64(i32 32, i64 %3714)  ; FirstbitLo(value)
  %3718 = zext i32 %3717 to i64
  %3719 = and i64 %3718, 63
  %3720 = shl i64 1, %3719
  %3721 = xor i64 %3720, -1
  %3722 = and i64 %3714, %3721
  %3723 = mul i32 %3717, 5
  %3724 = uitofp i32 %3723 to float
  %3725 = fadd fast float %3724, %1156
  %3726 = fadd fast float %3725, 1.000000e+00
  %3727 = fadd fast float %3725, 2.000000e+00
  %3728 = fmul fast float %3727, 1.600000e+01
  %3729 = fptoui float %3728 to i32
  %3730 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1528, i32 %3729, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3731 = extractvalue %dx.types.ResRet.i32 %3730, 0
  %3732 = extractvalue %dx.types.ResRet.i32 %3730, 1
  %3733 = extractvalue %dx.types.ResRet.i32 %3730, 2
  %3734 = extractvalue %dx.types.ResRet.i32 %3730, 3
  %3735 = bitcast i32 %3731 to float
  %3736 = bitcast i32 %3732 to float
  %3737 = bitcast i32 %3733 to float
  %3738 = bitcast i32 %3734 to float
  %3739 = fadd fast float %3725, 3.000000e+00
  %3740 = fmul fast float %3739, 1.600000e+01
  %3741 = fptoui float %3740 to i32
  %3742 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1528, i32 %3741, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3743 = extractvalue %dx.types.ResRet.i32 %3742, 0
  %3744 = extractvalue %dx.types.ResRet.i32 %3742, 1
  %3745 = extractvalue %dx.types.ResRet.i32 %3742, 2
  %3746 = extractvalue %dx.types.ResRet.i32 %3742, 3
  %3747 = bitcast i32 %3743 to float
  %3748 = bitcast i32 %3744 to float
  %3749 = bitcast i32 %3745 to float
  %3750 = bitcast i32 %3746 to float
  %3751 = fadd fast float %3725, 4.000000e+00
  %3752 = fmul fast float %3751, 1.600000e+01
  %3753 = fptoui float %3752 to i32
  %3754 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1528, i32 %3753, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3755 = extractvalue %dx.types.ResRet.i32 %3754, 0
  %3756 = extractvalue %dx.types.ResRet.i32 %3754, 1
  %3757 = extractvalue %dx.types.ResRet.i32 %3754, 2
  %3758 = extractvalue %dx.types.ResRet.i32 %3754, 3
  %3759 = bitcast i32 %3755 to float
  %3760 = bitcast i32 %3756 to float
  %3761 = bitcast i32 %3757 to float
  %3762 = bitcast i32 %3758 to float
  %3763 = fmul fast float %3726, 1.600000e+01
  %3764 = fptoui float %3763 to i32
  %3765 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1528, i32 %3764, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3766 = extractvalue %dx.types.ResRet.i32 %3765, 1
  %3767 = extractvalue %dx.types.ResRet.i32 %3765, 2
  %3768 = bitcast i32 %3766 to float
  %3769 = bitcast i32 %3767 to float
  %3770 = fmul fast float %3735, %3664
  %3771 = call float @dx.op.tertiary.f32(i32 46, float %3665, float %3747, float %3770)  ; FMad(a,b,c)
  %3772 = call float @dx.op.tertiary.f32(i32 46, float %3666, float %3759, float %3771)  ; FMad(a,b,c)
  %3773 = fmul fast float %3736, %3664
  %3774 = call float @dx.op.tertiary.f32(i32 46, float %3665, float %3748, float %3773)  ; FMad(a,b,c)
  %3775 = call float @dx.op.tertiary.f32(i32 46, float %3666, float %3760, float %3774)  ; FMad(a,b,c)
  %3776 = fmul fast float %3737, %3664
  %3777 = call float @dx.op.tertiary.f32(i32 46, float %3665, float %3749, float %3776)  ; FMad(a,b,c)
  %3778 = call float @dx.op.tertiary.f32(i32 46, float %3666, float %3761, float %3777)  ; FMad(a,b,c)
  %3779 = fadd fast float %3738, 1.000000e+00
  %3780 = fadd fast float %3750, 1.000000e+00
  %3781 = fadd fast float %3762, 1.000000e+00
  %3782 = fadd fast float %3779, %3772
  %3783 = fadd fast float %3780, %3775
  %3784 = fadd fast float %3781, %3778
  %3785 = fmul fast float %3782, 5.000000e-01
  %3786 = fmul fast float %3783, 5.000000e-01
  %3787 = fmul fast float %3784, 5.000000e-01
  %3788 = call float @dx.op.unary.f32(i32 27, float %3785)  ; Round_ni(value)
  %3789 = call float @dx.op.unary.f32(i32 27, float %3786)  ; Round_ni(value)
  %3790 = call float @dx.op.unary.f32(i32 27, float %3787)  ; Round_ni(value)
  %3791 = fmul fast float %3788, %3788
  %3792 = fmul fast float %3789, %3789
  %3793 = fadd fast float %3792, %3791
  %3794 = fmul fast float %3790, %3790
  %3795 = fadd fast float %3793, %3794
  %3796 = call float @dx.op.unary.f32(i32 24, float %3795)  ; Sqrt(value)
  %3797 = fcmp fast oeq float %3796, 0.000000e+00
  br i1 %3797, label %3798, label %3713

; <label>:3798                                    ; preds = %3716
  %3799 = call float @dx.op.unary.f32(i32 84, float %3785)  ; DerivCoarseY(value)
  %3800 = call float @dx.op.unary.f32(i32 84, float %3787)  ; DerivCoarseY(value)
  %3801 = call float @dx.op.unary.f32(i32 83, float %3785)  ; DerivCoarseX(value)
  %3802 = call float @dx.op.unary.f32(i32 83, float %3787)  ; DerivCoarseX(value)
  %3803 = fmul fast float %1547, %3801
  %3804 = fmul fast float %1547, %3802
  %3805 = fmul fast float %1550, %3799
  %3806 = fmul fast float %1550, %3800
  %3807 = icmp ne i32 %1282, -1
  %3808 = and i32 %3690, 65535
  %3809 = icmp eq i32 %1282, %3808
  %3810 = and i1 %3807, %3809
  br i1 %3810, label %3811, label %3829

; <label>:3811                                    ; preds = %3798
  %3812 = call float @dx.op.dot2.f32(i32 54, float %3803, float %3804, float %3803, float %3804)  ; Dot2(ax,ay,bx,by)
  %3813 = call float @dx.op.dot2.f32(i32 54, float %3805, float %3806, float %3805, float %3806)  ; Dot2(ax,ay,bx,by)
  %3814 = call float @dx.op.unary.f32(i32 24, float %3812)  ; Sqrt(value)
  %3815 = call float @dx.op.unary.f32(i32 24, float %3813)  ; Sqrt(value)
  %3816 = call float @dx.op.binary.f32(i32 35, float %3814, float %3815)  ; FMax(a,b)
  %3817 = call float @dx.op.binary.f32(i32 36, float %3814, float %3815)  ; FMin(a,b)
  %3818 = fdiv fast float %3816, %3817
  %3819 = call float @dx.op.unary.f32(i32 28, float %3818)  ; Round_pi(value)
  %3820 = call float @dx.op.binary.f32(i32 36, float %3819, float 4.000000e+00)  ; FMin(a,b)
  %3821 = fmul fast float %3816, 8.192000e+03
  %3822 = fdiv fast float %3821, %3820
  %3823 = call float @dx.op.unary.f32(i32 23, float %3822)  ; Log(value)
  %3824 = fptoui float %3823 to i32
  %3825 = shl i32 %3824, 20
  %3826 = and i32 %3825, 15728640
  %3827 = and i32 %3690, -15728641
  %3828 = or i32 %3826, %3827
  br label %3829

; <label>:3829                                    ; preds = %3811, %3798
  %3830 = phi i32 [ %3828, %3811 ], [ %3690, %3798 ]
  %3831 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %31, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %3832 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1336, %dx.types.Handle %3831, float %3785, float %3787, float %3768, float undef, i32 0, i32 0, i32 undef, float %3803, float %3804, float undef, float %3805, float %3806, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %3833 = fadd fast float %3725, 5.000000e+00
  %3834 = fmul fast float %3833, 1.600000e+01
  %3835 = fptoui float %3834 to i32
  %3836 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1528, i32 %3835, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3837 = extractvalue %dx.types.ResRet.i32 %3836, 0
  %3838 = extractvalue %dx.types.ResRet.i32 %3836, 1
  %3839 = extractvalue %dx.types.ResRet.i32 %3836, 2
  %3840 = bitcast i32 %3837 to float
  %3841 = bitcast i32 %3838 to float
  %3842 = bitcast i32 %3839 to float
  %3843 = call float @dx.op.dot3.f32(i32 55, float %3840, float %3841, float %3842, float %3840, float %3841, float %3842)  ; Dot3(ax,ay,az,bx,by,bz)
  %3844 = call float @dx.op.unary.f32(i32 25, float %3843)  ; Rsqrt(value)
  %3845 = fmul fast float %3840, %3844
  %3846 = fmul fast float %3841, %3844
  %3847 = fmul fast float %3842, %3844
  %3848 = call float @dx.op.dot3.f32(i32 55, float %3845, float %3846, float %3847, float %3701, float %3702, float %3703)  ; Dot3(ax,ay,az,bx,by,bz)
  %3849 = fcmp fast olt float %3848, 0.000000e+00
  br i1 %3849, label %3850, label %3877

; <label>:3850                                    ; preds = %3829
  %3851 = extractvalue %dx.types.ResRet.f32 %3832, 3
  %3852 = extractvalue %dx.types.ResRet.f32 %3832, 2
  %3853 = extractvalue %dx.types.ResRet.f32 %3832, 1
  %3854 = extractvalue %dx.types.ResRet.f32 %3832, 0
  %3855 = fadd fast float %3848, 5.000000e-01
  %3856 = fmul fast float %3855, 0x4014000020000000
  %3857 = call float @dx.op.unary.f32(i32 7, float %3856)  ; Saturate(value)
  %3858 = fmul fast float %3857, 2.000000e+00
  %3859 = fsub fast float 3.000000e+00, %3858
  %3860 = fmul fast float %3857, %3857
  %3861 = fmul fast float %3860, %3859
  %3862 = fsub fast float 1.000000e+00, %3861
  %3863 = fmul fast float %3769, %3692
  %3864 = fmul fast float %3863, %3851
  %3865 = fmul fast float %3864, %3862
  %3866 = fsub fast float %3854, %3633
  %3867 = fsub fast float %3853, %3634
  %3868 = fsub fast float %3852, %3635
  %3869 = fmul fast float %3865, %3866
  %3870 = fmul fast float %3865, %3867
  %3871 = fmul fast float %3865, %3868
  %3872 = fadd fast float %3869, %3633
  %3873 = fadd fast float %3870, %3634
  %3874 = fadd fast float %3871, %3635
  %3875 = fsub fast float 1.000000e+00, %3865
  br label %3877

; <label>:3876                                    ; preds = %3713
  br label %3877

; <label>:3877                                    ; preds = %3876, %3850, %3829
  %3878 = phi i32 [ %3830, %3850 ], [ %3830, %3829 ], [ %3690, %3876 ]
  %3879 = phi float [ %3875, %3850 ], [ 1.000000e+00, %3829 ], [ 1.000000e+00, %3876 ]
  %3880 = phi float [ %3872, %3850 ], [ %3633, %3829 ], [ %3633, %3876 ]
  %3881 = phi float [ %3873, %3850 ], [ %3634, %3829 ], [ %3634, %3876 ]
  %3882 = phi float [ %3874, %3850 ], [ %3635, %3829 ], [ %3635, %3876 ]
  %3883 = fmul fast float %3879, %3425
  %3884 = fmul fast float %3879, %3426
  %3885 = fmul fast float %3879, %3427
  br label %3886

; <label>:3886                                    ; preds = %3877, %3689
  %3887 = phi i32 [ %3878, %3877 ], [ %3690, %3689 ]
  %3888 = phi float [ %3879, %3877 ], [ 1.000000e+00, %3689 ]
  %3889 = phi float [ %3883, %3877 ], [ %3425, %3689 ]
  %3890 = phi float [ %3884, %3877 ], [ %3426, %3689 ]
  %3891 = phi float [ %3885, %3877 ], [ %3427, %3689 ]
  %3892 = phi float [ %3880, %3877 ], [ %3633, %3689 ]
  %3893 = phi float [ %3881, %3877 ], [ %3634, %3689 ]
  %3894 = phi float [ %3882, %3877 ], [ %3635, %3689 ]
  %3895 = fmul fast float %1154, 4.800000e+01
  %3896 = fptosi float %3895 to i32
  %3897 = shl nsw i32 %3896, 2
  %3898 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3897, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3899 = extractvalue %dx.types.ResRet.i32 %3898, 0
  %3900 = extractvalue %dx.types.ResRet.i32 %3898, 1
  %3901 = extractvalue %dx.types.ResRet.i32 %3898, 3
  %3902 = bitcast i32 %3899 to float
  %3903 = bitcast i32 %3900 to float
  %3904 = bitcast i32 %3901 to float
  %3905 = fadd fast float %3895, 4.000000e+00
  %3906 = fptosi float %3905 to i32
  %3907 = shl nsw i32 %3906, 2
  %3908 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3907, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3909 = extractvalue %dx.types.ResRet.i32 %3908, 0
  %3910 = extractvalue %dx.types.ResRet.i32 %3908, 1
  %3911 = bitcast i32 %3909 to float
  %3912 = bitcast i32 %3910 to float
  %3913 = fadd fast float %3895, 8.000000e+00
  %3914 = fptosi float %3913 to i32
  %3915 = shl nsw i32 %3914, 2
  %3916 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3915, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3917 = extractvalue %dx.types.ResRet.i32 %3916, 0
  %3918 = extractvalue %dx.types.ResRet.i32 %3916, 1
  %3919 = extractvalue %dx.types.ResRet.i32 %3916, 2
  %3920 = extractvalue %dx.types.ResRet.i32 %3916, 3
  %3921 = bitcast i32 %3917 to float
  %3922 = bitcast i32 %3918 to float
  %3923 = bitcast i32 %3919 to float
  %3924 = bitcast i32 %3920 to float
  %3925 = fadd fast float %3895, 1.200000e+01
  %3926 = fptosi float %3925 to i32
  %3927 = shl nsw i32 %3926, 2
  %3928 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3927, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3929 = extractvalue %dx.types.ResRet.i32 %3928, 0
  %3930 = extractvalue %dx.types.ResRet.i32 %3928, 1
  %3931 = extractvalue %dx.types.ResRet.i32 %3928, 2
  %3932 = extractvalue %dx.types.ResRet.i32 %3928, 3
  %3933 = bitcast i32 %3929 to float
  %3934 = bitcast i32 %3930 to float
  %3935 = bitcast i32 %3931 to float
  %3936 = bitcast i32 %3932 to float
  %3937 = fadd fast float %3895, 1.600000e+01
  %3938 = fptosi float %3937 to i32
  %3939 = shl nsw i32 %3938, 2
  %3940 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3939, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3941 = extractvalue %dx.types.ResRet.i32 %3940, 0
  %3942 = extractvalue %dx.types.ResRet.i32 %3940, 1
  %3943 = bitcast i32 %3941 to float
  %3944 = bitcast i32 %3942 to float
  %3945 = fadd fast float %3895, 2.000000e+01
  %3946 = fptosi float %3945 to i32
  %3947 = shl nsw i32 %3946, 2
  %3948 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3947, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3949 = extractvalue %dx.types.ResRet.i32 %3948, 0
  %3950 = extractvalue %dx.types.ResRet.i32 %3948, 1
  %3951 = extractvalue %dx.types.ResRet.i32 %3948, 2
  %3952 = extractvalue %dx.types.ResRet.i32 %3948, 3
  %3953 = bitcast i32 %3949 to float
  %3954 = bitcast i32 %3950 to float
  %3955 = bitcast i32 %3951 to float
  %3956 = bitcast i32 %3952 to float
  %3957 = fadd fast float %3895, 2.400000e+01
  %3958 = fptosi float %3957 to i32
  %3959 = shl nsw i32 %3958, 2
  %3960 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3959, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3961 = extractvalue %dx.types.ResRet.i32 %3960, 0
  %3962 = extractvalue %dx.types.ResRet.i32 %3960, 1
  %3963 = extractvalue %dx.types.ResRet.i32 %3960, 2
  %3964 = bitcast i32 %3961 to float
  %3965 = bitcast i32 %3962 to float
  %3966 = bitcast i32 %3963 to float
  %3967 = fadd fast float %3895, 2.800000e+01
  %3968 = fptosi float %3967 to i32
  %3969 = shl nsw i32 %3968, 2
  %3970 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3969, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3971 = extractvalue %dx.types.ResRet.i32 %3970, 0
  %3972 = extractvalue %dx.types.ResRet.i32 %3970, 1
  %3973 = extractvalue %dx.types.ResRet.i32 %3970, 2
  %3974 = extractvalue %dx.types.ResRet.i32 %3970, 3
  %3975 = bitcast i32 %3971 to float
  %3976 = bitcast i32 %3972 to float
  %3977 = bitcast i32 %3973 to float
  %3978 = bitcast i32 %3974 to float
  %3979 = fadd fast float %3895, 3.200000e+01
  %3980 = fptosi float %3979 to i32
  %3981 = shl nsw i32 %3980, 2
  %3982 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3981, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3983 = extractvalue %dx.types.ResRet.i32 %3982, 0
  %3984 = bitcast i32 %3983 to float
  %3985 = fadd fast float %3895, 3.600000e+01
  %3986 = fptosi float %3985 to i32
  %3987 = shl nsw i32 %3986, 2
  %3988 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3987, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %3989 = extractvalue %dx.types.ResRet.i32 %3988, 0
  %3990 = extractvalue %dx.types.ResRet.i32 %3988, 1
  %3991 = extractvalue %dx.types.ResRet.i32 %3988, 2
  %3992 = extractvalue %dx.types.ResRet.i32 %3988, 3
  %3993 = bitcast i32 %3989 to float
  %3994 = bitcast i32 %3990 to float
  %3995 = bitcast i32 %3991 to float
  %3996 = bitcast i32 %3992 to float
  %3997 = fadd fast float %3895, 4.000000e+01
  %3998 = fptosi float %3997 to i32
  %3999 = shl nsw i32 %3998, 2
  %4000 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %3999, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4001 = extractvalue %dx.types.ResRet.i32 %4000, 0
  %4002 = bitcast i32 %4001 to float
  %4003 = fadd fast float %3895, 4.400000e+01
  %4004 = fptosi float %4003 to i32
  %4005 = shl nsw i32 %4004, 2
  %4006 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1526, i32 %4005, i32 undef, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4007 = extractvalue %dx.types.ResRet.i32 %4006, 0
  %4008 = extractvalue %dx.types.ResRet.i32 %4006, 1
  %4009 = extractvalue %dx.types.ResRet.i32 %4006, 2
  %4010 = extractvalue %dx.types.ResRet.i32 %4006, 3
  %4011 = bitcast i32 %4007 to float
  %4012 = bitcast i32 %4008 to float
  %4013 = bitcast i32 %4009 to float
  %4014 = bitcast i32 %4010 to float
  br i1 %2815, label %4037, label %4015

; <label>:4015                                    ; preds = %3886
  %4016 = fptoui float %2608 to i32
  %4017 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %1532, i32 %4016, i32 undef, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4018 = extractvalue %dx.types.ResRet.i32 %4017, 0
  %4019 = and i32 %4018, 255
  %4020 = uitofp i32 %4019 to float
  %4021 = fmul fast float %1195, 0x3F70101020000000
  %4022 = fmul fast float %4021, %4020
  %4023 = lshr i32 %4018, 8
  %4024 = and i32 %4023, 255
  %4025 = uitofp i32 %4024 to float
  %4026 = fmul fast float %4025, 0x3F70101020000000
  %4027 = call float @dx.op.binary.f32(i32 35, float %1193, float %4026)  ; FMax(a,b)
  %4028 = lshr i32 %4018, 16
  %4029 = and i32 %4028, 255
  %4030 = uitofp i32 %4029 to float
  %4031 = fmul fast float %4030, 0x3F70101020000000
  %4032 = call float @dx.op.binary.f32(i32 35, float %1190, float %4031)  ; FMax(a,b)
  %4033 = lshr i32 %4018, 24
  %4034 = uitofp i32 %4033 to float
  %4035 = fmul fast float %4034, 0x3F70101020000000
  %4036 = call float @dx.op.binary.f32(i32 35, float %1192, float %4035)  ; FMax(a,b)
  br label %4037

; <label>:4037                                    ; preds = %4015, %3886
  %4038 = phi float [ %1192, %3886 ], [ %4036, %4015 ]
  %4039 = phi float [ %1190, %3886 ], [ %4032, %4015 ]
  %4040 = phi float [ %1193, %3886 ], [ %4027, %4015 ]
  %4041 = phi float [ %1195, %3886 ], [ %4022, %4015 ]
  %4042 = fcmp fast ogt float %1276, 0.000000e+00
  br i1 %4042, label %4043, label %4147

; <label>:4043                                    ; preds = %4037
  %4044 = call float @dx.op.binary.f32(i32 35, float %3893, float %3894)  ; FMax(a,b)
  %4045 = call float @dx.op.binary.f32(i32 35, float %3892, float %4044)  ; FMax(a,b)
  %4046 = call float @dx.op.binary.f32(i32 36, float %3893, float %3894)  ; FMin(a,b)
  %4047 = call float @dx.op.binary.f32(i32 36, float %3892, float %4046)  ; FMin(a,b)
  %4048 = fsub fast float %4045, %4047
  %4049 = fcmp fast une float %4045, 0.000000e+00
  %4050 = fdiv fast float %4048, %4045
  %4051 = select i1 %4049, float %4050, float 0.000000e+00
  %4052 = fdiv fast float 1.000000e+00, %4048
  %4053 = fcmp fast oeq float %4048, 0.000000e+00
  %4054 = select i1 %4053, float 0.000000e+00, float %4052
  %4055 = fcmp fast oeq float %3892, %4045
  br i1 %4055, label %4056, label %4059

; <label>:4056                                    ; preds = %4043
  %4057 = fsub fast float %3893, %3894
  %4058 = fmul fast float %4054, %4057
  br label %4069

; <label>:4059                                    ; preds = %4043
  %4060 = fcmp fast oeq float %3893, %4045
  br i1 %4060, label %4061, label %4065

; <label>:4061                                    ; preds = %4059
  %4062 = fsub fast float %3894, %3892
  %4063 = fmul fast float %4054, %4062
  %4064 = fadd fast float %4063, 2.000000e+00
  br label %4069

; <label>:4065                                    ; preds = %4059
  %4066 = fsub fast float %3892, %3893
  %4067 = fmul fast float %4054, %4066
  %4068 = fadd fast float %4067, 4.000000e+00
  br label %4069

; <label>:4069                                    ; preds = %4065, %4061, %4056
  %4070 = phi float [ %4058, %4056 ], [ %4064, %4061 ], [ %4068, %4065 ]
  %4071 = fmul fast float %4070, 0x3FC5555560000000
  %4072 = call float @dx.op.unary.f32(i32 22, float %4071)  ; Frc(value)
  %4073 = fmul fast float %4072, %1134
  %4074 = fmul fast float %4051, %1135
  %4075 = fmul fast float %4045, %1136
  %4076 = fadd fast float %4073, 0x3FE5555560000000
  %4077 = fadd fast float %4073, 0x3FD5555560000000
  %4078 = call float @dx.op.unary.f32(i32 22, float %4073)  ; Frc(value)
  %4079 = call float @dx.op.unary.f32(i32 22, float %4076)  ; Frc(value)
  %4080 = call float @dx.op.unary.f32(i32 22, float %4077)  ; Frc(value)
  %4081 = fmul fast float %4078, 2.000000e+00
  %4082 = fmul fast float %4079, 2.000000e+00
  %4083 = fmul fast float %4080, 2.000000e+00
  %4084 = fadd fast float %4081, -1.000000e+00
  %4085 = fadd fast float %4082, -1.000000e+00
  %4086 = fadd fast float %4083, -1.000000e+00
  %4087 = call float @dx.op.unary.f32(i32 6, float %4084)  ; FAbs(value)
  %4088 = call float @dx.op.unary.f32(i32 6, float %4085)  ; FAbs(value)
  %4089 = call float @dx.op.unary.f32(i32 6, float %4086)  ; FAbs(value)
  %4090 = fmul fast float %4087, 3.000000e+00
  %4091 = fmul fast float %4088, 3.000000e+00
  %4092 = fmul fast float %4089, 3.000000e+00
  %4093 = fadd fast float %4090, -1.000000e+00
  %4094 = fadd fast float %4091, -1.000000e+00
  %4095 = fadd fast float %4092, -1.000000e+00
  %4096 = call float @dx.op.unary.f32(i32 7, float %4093)  ; Saturate(value)
  %4097 = call float @dx.op.unary.f32(i32 7, float %4094)  ; Saturate(value)
  %4098 = call float @dx.op.unary.f32(i32 7, float %4095)  ; Saturate(value)
  %4099 = fadd fast float %4096, -1.000000e+00
  %4100 = fadd fast float %4097, -1.000000e+00
  %4101 = fadd fast float %4098, -1.000000e+00
  %4102 = fmul fast float %4099, %4074
  %4103 = fmul fast float %4100, %4074
  %4104 = fmul fast float %4101, %4074
  %4105 = fadd fast float %4102, 1.000000e+00
  %4106 = fadd fast float %4103, 1.000000e+00
  %4107 = fadd fast float %4104, 1.000000e+00
  %4108 = fmul fast float %4105, %4075
  %4109 = fmul fast float %4106, %4075
  %4110 = fmul fast float %4107, %4075
  %4111 = fmul fast float %3631, %1274
  %4112 = fsub fast float %4108, %3892
  %4113 = fsub fast float %4109, %3893
  %4114 = fsub fast float %4110, %3894
  %4115 = fmul fast float %4112, %1276
  %4116 = fmul fast float %4113, %1276
  %4117 = fmul fast float %4114, %1276
  %4118 = fadd fast float %4115, %3892
  %4119 = fadd fast float %4116, %3893
  %4120 = fadd fast float %4117, %3894
  %4121 = fsub fast float %4111, %3631
  %4122 = fmul fast float %4121, %1276
  %4123 = fadd fast float %4122, %3631
  %4124 = fsub fast float %3083, %762
  %4125 = fsub fast float %3084, %763
  %4126 = fsub fast float %3085, %764
  %4127 = fmul fast float %4124, %1275
  %4128 = fmul fast float %4125, %1275
  %4129 = fmul fast float %4126, %1275
  %4130 = fsub fast float %762, %3083
  %4131 = fadd fast float %4130, %4127
  %4132 = fsub fast float %763, %3084
  %4133 = fadd fast float %4132, %4128
  %4134 = fsub fast float %764, %3085
  %4135 = fadd fast float %4134, %4129
  %4136 = fmul fast float %4131, %1276
  %4137 = fmul fast float %4133, %1276
  %4138 = fmul fast float %4135, %1276
  %4139 = fadd fast float %4136, %3083
  %4140 = fadd fast float %4137, %3084
  %4141 = fadd fast float %4138, %3085
  %4142 = call float @dx.op.dot3.f32(i32 55, float %4139, float %4140, float %4141, float %4139, float %4140, float %4141)  ; Dot3(ax,ay,az,bx,by,bz)
  %4143 = call float @dx.op.unary.f32(i32 25, float %4142)  ; Rsqrt(value)
  %4144 = fmul fast float %4143, %4139
  %4145 = fmul fast float %4143, %4140
  %4146 = fmul fast float %4143, %4141
  br label %4147

; <label>:4147                                    ; preds = %4069, %4037
  %4148 = phi float [ %4144, %4069 ], [ %3083, %4037 ]
  %4149 = phi float [ %4145, %4069 ], [ %3084, %4037 ]
  %4150 = phi float [ %4146, %4069 ], [ %3085, %4037 ]
  %4151 = phi float [ %4118, %4069 ], [ %3892, %4037 ]
  %4152 = phi float [ %4119, %4069 ], [ %3893, %4037 ]
  %4153 = phi float [ %4120, %4069 ], [ %3894, %4037 ]
  %4154 = phi float [ %4123, %4069 ], [ %3631, %4037 ]
  %4155 = fmul fast float %3888, %3632
  %4156 = fsub fast float %3664, %1092
  %4157 = fsub fast float %3665, %1093
  %4158 = fsub fast float %3666, %1094
  %4159 = fmul fast float %4038, %1267
  %4160 = fmul fast float %3904, %4156
  %4161 = fmul fast float %3904, %4157
  %4162 = fmul fast float %3904, %4158
  %4163 = call float @dx.op.unary.f32(i32 7, float %4159)  ; Saturate(value)
  %4164 = fcmp fast ogt float %4163, 0.000000e+00
  br i1 %4164, label %4165, label %4188

; <label>:4165                                    ; preds = %4147
  %4166 = call float @dx.op.dot3.f32(i32 55, float %3083, float %3084, float %3085, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4167 = fmul fast float %4166, 0x3FC99999A0000000
  %4168 = fmul fast float %4166, 0x3FD3333340000000
  %4169 = fadd fast float %4167, 5.000000e-01
  %4170 = fadd fast float %4169, %4168
  %4171 = call float @dx.op.unary.f32(i32 7, float %4170)  ; Saturate(value)
  %4172 = fmul fast float %4171, %4171
  %4173 = fmul fast float %4172, %4163
  %4174 = fsub fast float 0x3FD9D9D9E0000000, %4151
  %4175 = fsub fast float 0x3FD4141420000000, %4152
  %4176 = fsub fast float 0x3FCD9D9DA0000000, %4153
  %4177 = fmul fast float %4173, %4174
  %4178 = fmul fast float %4173, %4175
  %4179 = fmul fast float %4173, %4176
  %4180 = fadd fast float %4177, %4151
  %4181 = fadd fast float %4178, %4152
  %4182 = fadd fast float %4179, %4153
  %4183 = fsub fast float 1.000000e+00, %4154
  %4184 = fmul fast float %4173, %4183
  %4185 = fadd fast float %4184, %4154
  %4186 = fmul fast float %4173, %4155
  %4187 = fsub fast float %4155, %4186
  br label %4188

; <label>:4188                                    ; preds = %4165, %4147
  %4189 = phi float [ %4187, %4165 ], [ %4155, %4147 ]
  %4190 = phi float [ %4185, %4165 ], [ %4154, %4147 ]
  %4191 = phi float [ %4180, %4165 ], [ %4151, %4147 ]
  %4192 = phi float [ %4181, %4165 ], [ %4152, %4147 ]
  %4193 = phi float [ %4182, %4165 ], [ %4153, %4147 ]
  %4194 = phi float [ %4173, %4165 ], [ 0.000000e+00, %4147 ]
  %4195 = fsub fast float 1.000000e+00, %4194
  %4196 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2592, i32 %2591, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4197 = extractvalue %dx.types.ResRet.f32 %4196, 3
  %4198 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2592, i32 %2591, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4199 = extractvalue %dx.types.ResRet.f32 %4198, 3
  %4200 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %2592, i32 %2591, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4201 = extractvalue %dx.types.ResRet.f32 %4200, 3
  %4202 = fcmp fast ogt float %3984, 0.000000e+00
  %4203 = fcmp fast ogt float %4002, 0.000000e+00
  %4204 = or i1 %4202, %4203
  %4205 = fcmp fast ogt float %4012, 0.000000e+00
  %4206 = or i1 %4204, %4205
  br i1 %4206, label %4207, label %4351

; <label>:4207                                    ; preds = %4188
  %4208 = fadd fast float %4162, %1091
  %4209 = fadd fast float %4161, %1090
  %4210 = fadd fast float %4160, %1089
  %4211 = call float @dx.op.dot3.f32(i32 55, float %3975, float %3976, float %3977, float %4210, float %4209, float %4208)  ; Dot3(ax,ay,az,bx,by,bz)
  %4212 = fsub fast float %4211, %3978
  %4213 = fdiv fast float %4212, %4011
  %4214 = call float @dx.op.unary.f32(i32 7, float %4213)  ; Saturate(value)
  %4215 = fmul fast float %4214, 2.000000e+00
  %4216 = fsub fast float 3.000000e+00, %4215
  %4217 = fmul fast float %4214, %4214
  %4218 = fmul fast float %4217, %4216
  %4219 = fsub fast float 1.000000e+00, %4218
  %4220 = fmul fast float %4219, %3984
  %4221 = fcmp fast olt float %3902, 1.000000e+00
  %4222 = fcmp fast ogt float %3966, 0.000000e+00
  %4223 = or i1 %4221, %4222
  br i1 %4223, label %4224, label %4295

; <label>:4224                                    ; preds = %4207
  %4225 = fmul fast float %1155, %667
  %4226 = fmul fast float %1155, %668
  %4227 = call float @dx.op.unary.f32(i32 84, float %4225)  ; DerivCoarseY(value)
  %4228 = call float @dx.op.unary.f32(i32 84, float %4226)  ; DerivCoarseY(value)
  %4229 = call float @dx.op.unary.f32(i32 83, float %4225)  ; DerivCoarseX(value)
  %4230 = call float @dx.op.unary.f32(i32 83, float %4226)  ; DerivCoarseX(value)
  %4231 = fmul fast float %1547, %4229
  %4232 = fmul fast float %1547, %4230
  %4233 = fmul fast float %1550, %4227
  %4234 = fmul fast float %1550, %4228
  %4235 = icmp ne i32 %1283, -1
  %4236 = and i32 %3887, 65535
  %4237 = icmp eq i32 %1283, %4236
  %4238 = and i1 %4235, %4237
  br i1 %4238, label %4239, label %4257

; <label>:4239                                    ; preds = %4224
  %4240 = call float @dx.op.dot2.f32(i32 54, float %4231, float %4232, float %4231, float %4232)  ; Dot2(ax,ay,bx,by)
  %4241 = call float @dx.op.dot2.f32(i32 54, float %4233, float %4234, float %4233, float %4234)  ; Dot2(ax,ay,bx,by)
  %4242 = call float @dx.op.unary.f32(i32 24, float %4240)  ; Sqrt(value)
  %4243 = call float @dx.op.unary.f32(i32 24, float %4241)  ; Sqrt(value)
  %4244 = call float @dx.op.binary.f32(i32 35, float %4242, float %4243)  ; FMax(a,b)
  %4245 = call float @dx.op.binary.f32(i32 36, float %4242, float %4243)  ; FMin(a,b)
  %4246 = fdiv fast float %4244, %4245
  %4247 = call float @dx.op.unary.f32(i32 28, float %4246)  ; Round_pi(value)
  %4248 = call float @dx.op.binary.f32(i32 36, float %4247, float 4.000000e+00)  ; FMin(a,b)
  %4249 = fmul fast float %4244, 8.192000e+03
  %4250 = fdiv fast float %4249, %4248
  %4251 = call float @dx.op.unary.f32(i32 23, float %4250)  ; Log(value)
  %4252 = fptoui float %4251 to i32
  %4253 = shl i32 %4252, 20
  %4254 = and i32 %4253, 15728640
  %4255 = and i32 %3887, -15728641
  %4256 = or i32 %4254, %4255
  br label %4257

; <label>:4257                                    ; preds = %4239, %4224
  %4258 = phi i32 [ %4256, %4239 ], [ %3887, %4224 ]
  %4259 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1346, %dx.types.Handle %1577, float %4225, float %4226, float undef, float undef, i32 0, i32 0, i32 undef, float %4231, float %4232, float undef, float %4233, float %4234, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %4260 = extractvalue %dx.types.ResRet.f32 %4259, 2
  %4261 = extractvalue %dx.types.ResRet.f32 %4259, 3
  br i1 %4222, label %4262, label %4276

; <label>:4262                                    ; preds = %4257
  %4263 = fmul fast float %4260, %4260
  %4264 = fmul fast float %4263, %3953
  %4265 = fmul fast float %4263, %3954
  %4266 = fmul fast float %4263, %3955
  %4267 = fsub fast float %4264, %3953
  %4268 = fsub fast float %4265, %3954
  %4269 = fsub fast float %4266, %3955
  %4270 = fmul fast float %4267, %3966
  %4271 = fmul fast float %4268, %3966
  %4272 = fmul fast float %4269, %3966
  %4273 = fadd fast float %4270, %3953
  %4274 = fadd fast float %4271, %3954
  %4275 = fadd fast float %4272, %3955
  br label %4276

; <label>:4276                                    ; preds = %4262, %4257
  %4277 = phi float [ %4273, %4262 ], [ %3953, %4257 ]
  %4278 = phi float [ %4274, %4262 ], [ %3954, %4257 ]
  %4279 = phi float [ %4275, %4262 ], [ %3955, %4257 ]
  br i1 %4221, label %4280, label %4295

; <label>:4280                                    ; preds = %4276
  %4281 = fmul fast float %3902, %1153
  %4282 = fsub fast float 1.000000e+00, %3903
  %4283 = fsub fast float 2.000000e+00, %3903
  %4284 = fsub fast float 1.000000e+00, %4281
  %4285 = fmul fast float %4284, %4283
  %4286 = fsub fast float %4282, %4285
  %4287 = fadd fast float %4286, %4261
  %4288 = call float @dx.op.unary.f32(i32 7, float %4287)  ; Saturate(value)
  %4289 = fdiv fast float %4288, %4282
  %4290 = call float @dx.op.unary.f32(i32 7, float %4289)  ; Saturate(value)
  %4291 = fmul fast float %4290, 2.000000e+00
  %4292 = fsub fast float 3.000000e+00, %4291
  %4293 = fmul fast float %4290, %4290
  %4294 = fmul fast float %4293, %4292
  br label %4295

; <label>:4295                                    ; preds = %4280, %4276, %4207
  %4296 = phi i32 [ %4258, %4280 ], [ %4258, %4276 ], [ %3887, %4207 ]
  %4297 = phi float [ %4277, %4280 ], [ %4277, %4276 ], [ %3953, %4207 ]
  %4298 = phi float [ %4278, %4280 ], [ %4278, %4276 ], [ %3954, %4207 ]
  %4299 = phi float [ %4279, %4280 ], [ %4279, %4276 ], [ %3955, %4207 ]
  %4300 = phi float [ %4294, %4280 ], [ 1.000000e+00, %4276 ], [ 1.000000e+00, %4207 ]
  %4301 = fadd fast float %1089, %485
  %4302 = fsub fast float %4301, %4197
  %4303 = fadd fast float %1090, %486
  %4304 = fsub fast float %4303, %4199
  %4305 = fadd fast float %1091, %487
  %4306 = fsub fast float %4305, %4201
  %4307 = call float @dx.op.dot3.f32(i32 55, float %4302, float %4304, float %4306, float %3993, float %3994, float %3995)  ; Dot3(ax,ay,az,bx,by,bz)
  %4308 = fsub fast float %4307, %3996
  %4309 = fdiv fast float %4308, %4011
  %4310 = call float @dx.op.unary.f32(i32 7, float %4309)  ; Saturate(value)
  %4311 = fmul fast float %4310, 2.000000e+00
  %4312 = fsub fast float 3.000000e+00, %4311
  %4313 = fmul fast float %4310, %4310
  %4314 = fmul fast float %4313, %4312
  %4315 = fsub fast float 1.000000e+00, %4314
  %4316 = fmul fast float %4315, %4002
  %4317 = call float @dx.op.binary.f32(i32 35, float %4220, float %4316)  ; FMax(a,b)
  %4318 = call float @dx.op.binary.f32(i32 35, float %4317, float %4012)  ; FMax(a,b)
  %4319 = call float @dx.op.dot3.f32(i32 55, float %3083, float %3084, float %3085, float 0.000000e+00, float 1.000000e+00, float 0.000000e+00)  ; Dot3(ax,ay,az,bx,by,bz)
  %4320 = fmul fast float %4319, 5.000000e-01
  %4321 = fadd fast float %4320, 5.000000e-01
  %4322 = call float @dx.op.unary.f32(i32 7, float %4321)  ; Saturate(value)
  %4323 = fmul fast float %4013, %3636
  %4324 = fsub fast float 1.000000e+00, %4323
  %4325 = fmul fast float %4322, %4324
  %4326 = fadd fast float %4325, -1.000000e+00
  %4327 = fmul fast float %4326, %4014
  %4328 = fadd fast float %4327, 1.000000e+00
  %4329 = fmul fast float %4318, %3956
  %4330 = fmul fast float %4329, %4328
  %4331 = fcmp fast oeq float %3902, 1.000000e+00
  %4332 = fmul fast float %4330, %1153
  %4333 = select i1 %4331, float %4332, float %4330
  %4334 = fmul fast float %4333, %4300
  %4335 = fsub fast float %4297, %4191
  %4336 = fsub fast float %4298, %4192
  %4337 = fsub fast float %4299, %4193
  %4338 = fmul fast float %4334, %4335
  %4339 = fmul fast float %4334, %4336
  %4340 = fmul fast float %4334, %4337
  %4341 = fadd fast float %4338, %4191
  %4342 = fadd fast float %4339, %4192
  %4343 = fadd fast float %4340, %4193
  %4344 = fsub fast float %3964, %4190
  %4345 = fmul fast float %4334, %4344
  %4346 = fadd fast float %4345, %4190
  %4347 = fsub fast float %3965, %4189
  %4348 = fmul fast float %4334, %4347
  %4349 = fadd fast float %4348, %4189
  %4350 = fsub fast float 1.000000e+00, %4334
  br label %4351

; <label>:4351                                    ; preds = %4295, %4188
  %4352 = phi i32 [ %4296, %4295 ], [ %3887, %4188 ]
  %4353 = phi float [ %4349, %4295 ], [ %4189, %4188 ]
  %4354 = phi float [ %4346, %4295 ], [ %4190, %4188 ]
  %4355 = phi float [ %4341, %4295 ], [ %4191, %4188 ]
  %4356 = phi float [ %4342, %4295 ], [ %4192, %4188 ]
  %4357 = phi float [ %4343, %4295 ], [ %4193, %4188 ]
  %4358 = phi float [ %4334, %4295 ], [ 0.000000e+00, %4188 ]
  %4359 = phi float [ %4350, %4295 ], [ 1.000000e+00, %4188 ]
  %4360 = call float @dx.op.binary.f32(i32 35, float %4195, float %4358)  ; FMax(a,b)
  %4361 = fmul fast float %4359, %3889
  %4362 = fmul fast float %4359, %3890
  %4363 = fmul fast float %4359, %3891
  %4364 = fcmp fast ogt float %1154, 0.000000e+00
  %4365 = select i1 %4364, float %3944, float %1198
  %4366 = fcmp fast ogt float %1277, 0.000000e+00
  br i1 %4366, label %4367, label %4458

; <label>:4367                                    ; preds = %4351
  %4368 = fmul fast float %485, 0x3FB99999A0000000
  %4369 = fmul fast float %486, 0x3FB99999A0000000
  %4370 = fmul fast float %487, 0x3FB99999A0000000
  %4371 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %1516, %dx.types.Handle %3662, float %4368, float %4369, float %4370, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4372 = extractvalue %dx.types.ResRet.f32 %4371, 0
  %4373 = extractvalue %dx.types.ResRet.f32 %4371, 1
  %4374 = extractvalue %dx.types.ResRet.f32 %4371, 2
  %4375 = extractvalue %dx.types.ResRet.f32 %4371, 3
  %4376 = fadd fast float %4372, -5.000000e-01
  %4377 = fadd fast float %4373, -5.000000e-01
  %4378 = fadd fast float %4374, -5.000000e-01
  %4379 = fadd fast float %4375, -5.000000e-01
  %4380 = fmul fast float %4376, 2.000000e+00
  %4381 = fmul fast float %4377, 2.000000e+00
  %4382 = fmul fast float %4378, 2.000000e+00
  %4383 = fmul fast float %4379, 2.000000e+00
  %4384 = fmul fast float %4148, 5.000000e-01
  %4385 = fmul fast float %4149, 5.000000e-01
  %4386 = fmul fast float %4150, 5.000000e-01
  %4387 = fsub fast float %485, %1137
  %4388 = fadd fast float %4387, %4384
  %4389 = fadd fast float %4388, %4380
  %4390 = fsub fast float %486, %1138
  %4391 = fadd fast float %4390, %4385
  %4392 = fadd fast float %4391, %4381
  %4393 = fsub fast float %487, %1139
  %4394 = fadd fast float %4393, %4386
  %4395 = fadd fast float %4394, %4382
  %4396 = fsub fast float %4383, %1140
  %4397 = fmul fast float %4389, %4389
  %4398 = fmul fast float %4392, %4392
  %4399 = fmul fast float %4395, %4395
  %4400 = fmul fast float %4396, %4396
  %4401 = fadd fast float %4398, %4400
  %4402 = fadd fast float %4401, %4397
  %4403 = fadd fast float %4402, %4399
  %4404 = call float @dx.op.unary.f32(i32 24, float %4403)  ; Sqrt(value)
  %4405 = fmul fast float %4404, 5.000000e-01
  %4406 = fmul fast float %2971, 0x3F2A36E2E0000000
  %4407 = fsub fast float %4405, %4406
  %4408 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %1506, %dx.types.Handle %3662, float %4407, float undef, float undef, float undef, i32 0, i32 undef, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4409 = extractvalue %dx.types.ResRet.f32 %4408, 0
  %4410 = extractvalue %dx.types.ResRet.f32 %4408, 1
  %4411 = extractvalue %dx.types.ResRet.f32 %4408, 2
  %4412 = fsub fast float 1.000000e+00, %2914
  %4413 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4414 = extractvalue %dx.types.CBufRet.f32 %4413, 3
  %4415 = fmul fast float %1072, 2.000000e+00
  %4416 = fmul fast float %4415, %1277
  %4417 = fmul fast float %4416, %4412
  %4418 = fmul fast float %4417, %4409
  %4419 = fmul fast float %1073, 2.000000e+00
  %4420 = fmul fast float %4419, %1277
  %4421 = fmul fast float %4420, %4412
  %4422 = fmul fast float %4421, %4410
  %4423 = fmul fast float %1074, 2.000000e+00
  %4424 = fmul fast float %4423, %1277
  %4425 = fmul fast float %4424, %4412
  %4426 = fmul fast float %4425, %4411
  %4427 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %54, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4428 = extractvalue %dx.types.CBufRet.f32 %4427, 0
  %4429 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4430 = extractvalue %dx.types.CBufRet.f32 %4429, 1
  %4431 = fmul fast float %4430, %4428
  %4432 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %54, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4433 = extractvalue %dx.types.CBufRet.i32 %4432, 1
  %4434 = icmp eq i32 %4433, 0
  br i1 %4434, label %4440, label %4435

; <label>:4435                                    ; preds = %4367
  %4436 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %25, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %4437 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %4436, i32 16, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %4438 = extractvalue %dx.types.ResRet.i32 %4437, 0
  %4439 = bitcast i32 %4438 to float
  br label %4440

; <label>:4440                                    ; preds = %4435, %4367
  %4441 = phi float [ %4439, %4435 ], [ 1.000000e+00, %4367 ]
  %4442 = fmul fast float %4431, %4441
  %4443 = extractvalue %dx.types.CBufRet.f32 %4429, 0
  %4444 = fmul fast float %4442, %4443
  %4445 = fdiv fast float %4418, %4444
  %4446 = fdiv fast float %4422, %4444
  %4447 = fdiv fast float %4426, %4444
  %4448 = call float @dx.op.binary.f32(i32 35, float %4445, float 0.000000e+00)  ; FMax(a,b)
  %4449 = call float @dx.op.binary.f32(i32 35, float %4446, float 0.000000e+00)  ; FMax(a,b)
  %4450 = call float @dx.op.binary.f32(i32 35, float %4447, float 0.000000e+00)  ; FMax(a,b)
  %4451 = fadd fast float %4414, 1.000000e+00
  %4452 = fmul fast float %4448, %4451
  %4453 = fmul fast float %4449, %4451
  %4454 = fmul fast float %4450, %4451
  %4455 = fadd fast float %4452, %4361
  %4456 = fadd fast float %4453, %4362
  %4457 = fadd fast float %4454, %4363
  br label %4458

; <label>:4458                                    ; preds = %4440, %4351
  %4459 = phi float [ %4455, %4440 ], [ %4361, %4351 ]
  %4460 = phi float [ %4456, %4440 ], [ %4362, %4351 ]
  %4461 = phi float [ %4457, %4440 ], [ %4363, %4351 ]
  %4462 = call float @dx.op.dot3.f32(i32 55, float %3921, float %3922, float %3923, float %4160, float %4161, float %4162)  ; Dot3(ax,ay,az,bx,by,bz)
  %4463 = fadd fast float %4365, %3912
  %4464 = fcmp fast oeq float %3912, %4463
  %4465 = fadd fast float %3912, 0x3F1A36E2E0000000
  %4466 = select i1 %4464, float %4465, float %4463
  %4467 = fsub fast float %4466, %3912
  %4468 = fsub fast float %4462, %3912
  %4469 = fdiv fast float %4468, %4467
  %4470 = call float @dx.op.unary.f32(i32 7, float %4469)  ; Saturate(value)
  %4471 = fmul fast float %4470, 2.000000e+00
  %4472 = fsub fast float 3.000000e+00, %4471
  %4473 = fmul fast float %4470, %4470
  %4474 = fmul fast float %4473, %4472
  %4475 = fsub fast float 1.000000e+00, %4474
  %4476 = fmul fast float %4475, %3924
  %4477 = fadd fast float %1089, %485
  %4478 = fsub fast float %4477, %4197
  %4479 = fadd fast float %1090, %486
  %4480 = fsub fast float %4479, %4199
  %4481 = fadd fast float %1091, %487
  %4482 = fsub fast float %4481, %4201
  %4483 = call float @dx.op.dot3.f32(i32 55, float %3933, float %3934, float %3935, float %4478, float %4480, float %4482)  ; Dot3(ax,ay,az,bx,by,bz)
  %4484 = fadd fast float %3944, %3936
  %4485 = fcmp fast oeq float %3936, %4484
  %4486 = fadd fast float %3936, 0x3F1A36E2E0000000
  %4487 = select i1 %4485, float %4486, float %4484
  %4488 = fsub fast float %4487, %3936
  %4489 = fsub fast float %4483, %3936
  %4490 = fdiv fast float %4489, %4488
  %4491 = call float @dx.op.unary.f32(i32 7, float %4490)  ; Saturate(value)
  %4492 = fmul fast float %4491, 2.000000e+00
  %4493 = fsub fast float 3.000000e+00, %4492
  %4494 = fmul fast float %4491, %4491
  %4495 = fmul fast float %4494, %4493
  %4496 = fsub fast float 1.000000e+00, %4495
  %4497 = fmul fast float %4496, %3943
  %4498 = call float @dx.op.binary.f32(i32 35, float %4476, float %4497)  ; FMax(a,b)
  %4499 = fmul fast float %4459, 0x3F30624DE0000000
  %4500 = fmul fast float %4460, 0x3F30624DE0000000
  %4501 = fmul fast float %4461, 0x3F30624DE0000000
  %4502 = fsub fast float 1.000000e+00, %4360
  %4503 = fcmp fast ogt float %3943, 0.000000e+00
  %4504 = select i1 %4503, float %4498, float %4476
  %4505 = fadd fast float %4499, %1131
  %4506 = fadd fast float %4500, %1132
  %4507 = fadd fast float %4501, %1133
  %4508 = fcmp fast ogt float %3911, 0.000000e+00
  %4509 = select i1 %4508, float %4504, float 0.000000e+00
  %4510 = call float @dx.op.binary.f32(i32 35, float %3431, float %4502)  ; FMax(a,b)
  %4511 = fsub fast float -0.000000e+00, %201
  %4512 = fsub fast float -0.000000e+00, %202
  %4513 = fsub fast float -0.000000e+00, %203
  %4514 = call float @dx.op.dot3.f32(i32 55, float %4511, float %4512, float %4513, float %762, float %763, float %764)  ; Dot3(ax,ay,az,bx,by,bz)
  %4515 = call float @dx.op.unary.f32(i32 6, float %4514)  ; FAbs(value)
  %4516 = call float @dx.op.binary.f32(i32 35, float %4515, float 0x3FB99999A0000000)  ; FMax(a,b)
  %4517 = fdiv fast float 1.000000e+00, %4516
  %4518 = fmul fast float %4517, %1204
  %4519 = fdiv fast float %4518, %1271
  %4520 = fptosi float %59 to i32
  %4521 = fptosi float %60 to i32
  %4522 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %28, %dx.types.ResourceProperties { i32 2, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2D<F32>
  %4523 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4522, i32 0, i32 %4520, i32 %4521, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4524 = extractvalue %dx.types.ResRet.f32 %4523, 0
  %4525 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %4526 = extractvalue %dx.types.CBufRet.f32 %4525, 2
  %4527 = extractvalue %dx.types.CBufRet.f32 %4525, 0
  %4528 = extractvalue %dx.types.CBufRet.f32 %4525, 1
  %4529 = fmul fast float %4528, %4524
  %4530 = fsub fast float %4527, %4529
  %4531 = fdiv fast float %4526, %4530
  %4532 = fmul fast float %4528, %140
  %4533 = fsub fast float %4527, %4532
  %4534 = fdiv fast float %4526, %4533
  %4535 = fsub fast float %4531, %4534
  %4536 = fdiv fast float 1.000000e+00, %4519
  %4537 = fmul fast float %4535, %4536
  %4538 = call float @dx.op.unary.f32(i32 7, float %4537)  ; Saturate(value)
  %4539 = fsub fast float %3083, %762
  %4540 = fsub fast float %3084, %763
  %4541 = fsub fast float %3085, %764
  %4542 = fmul fast float %1268, 1.080000e+03
  %4543 = call float @dx.op.dot3.f32(i32 55, float %201, float %202, float %203, float %3083, float %3084, float %3085)  ; Dot3(ax,ay,az,bx,by,bz)
  %4544 = fmul fast float %4543, %4543
  %4545 = fcmp fast oge float %4544, 0.000000e+00
  %4546 = call float @dx.op.unary.f32(i32 24, float %4544)  ; Sqrt(value)
  %4547 = fsub fast float %4546, %4543
  %4548 = fmul fast float %4547, %3083
  %4549 = fmul fast float %4547, %3084
  %4550 = fmul fast float %4547, %3085
  %4551 = fsub fast float %4511, %4548
  %4552 = fsub fast float %4512, %4549
  %4553 = fsub fast float %4513, %4550
  %4554 = select i1 %4545, float %4551, float 0.000000e+00
  %4555 = select i1 %4545, float %4552, float 0.000000e+00
  %4556 = select i1 %4545, float %4553, float 0.000000e+00
  %4557 = fmul fast float %4539, 1.000000e+01
  %4558 = fmul fast float %4540, 1.000000e+01
  %4559 = fmul fast float %4541, 1.000000e+01
  %4560 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %4561 = extractvalue %dx.types.CBufRet.f32 %4560, 3
  %4562 = fmul fast float %4561, 1.080000e+03
  %4563 = fmul fast float %4542, %4538
  %4564 = fcmp fast ogt float %1272, 0.000000e+00
  %4565 = select i1 %4564, float %4557, float %4554
  %4566 = select i1 %4564, float %4558, float %4555
  %4567 = select i1 %4564, float %4559, float %4556
  %4568 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %4569 = extractvalue %dx.types.CBufRet.f32 %4568, 0
  %4570 = fmul fast float %4533, %4569
  %4571 = fdiv fast float %4526, %4570
  %4572 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %4573 = extractvalue %dx.types.CBufRet.f32 %4572, 0
  %4574 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %4575 = extractvalue %dx.types.CBufRet.f32 %4574, 0
  %4576 = extractvalue %dx.types.CBufRet.f32 %4572, 1
  %4577 = extractvalue %dx.types.CBufRet.f32 %4574, 1
  %4578 = extractvalue %dx.types.CBufRet.f32 %4572, 2
  %4579 = extractvalue %dx.types.CBufRet.f32 %4574, 2
  %4580 = fmul fast float %4573, %4565
  %4581 = call float @dx.op.tertiary.f32(i32 46, float %4566, float %4576, float %4580)  ; FMad(a,b,c)
  %4582 = call float @dx.op.tertiary.f32(i32 46, float %4567, float %4578, float %4581)  ; FMad(a,b,c)
  %4583 = fmul fast float %4575, %4565
  %4584 = call float @dx.op.tertiary.f32(i32 46, float %4566, float %4577, float %4583)  ; FMad(a,b,c)
  %4585 = call float @dx.op.tertiary.f32(i32 46, float %4567, float %4579, float %4584)  ; FMad(a,b,c)
  %4586 = fmul fast float %4571, %4562
  %4587 = fdiv fast float %4563, %4586
  %4588 = fmul fast float %4587, %4582
  %4589 = fmul fast float %4587, %4585
  %4590 = fadd fast float %4588, %59
  %4591 = fsub fast float %60, %4589
  %4592 = fptosi float %4590 to i32
  %4593 = fptosi float %4591 to i32
  %4594 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4522, i32 0, i32 %4592, i32 %4593, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4595 = extractvalue %dx.types.ResRet.f32 %4594, 0
  %4596 = fmul fast float %4528, %4595
  %4597 = fsub fast float %4527, %4596
  %4598 = fdiv fast float %4526, %4597
  %4599 = fsub fast float %4534, %4598
  %4600 = extractvalue %dx.types.CBufRet.f32 %4560, 2
  %4601 = fmul fast float %4600, %4590
  %4602 = fmul fast float %4561, %4591
  %4603 = call float @dx.op.unary.f32(i32 27, float %4601)  ; Round_ni(value)
  %4604 = call float @dx.op.unary.f32(i32 27, float %4602)  ; Round_ni(value)
  %4605 = call float @dx.op.unary.f32(i32 6, float %4603)  ; FAbs(value)
  %4606 = call float @dx.op.unary.f32(i32 6, float %4604)  ; FAbs(value)
  %4607 = call float @dx.op.binary.f32(i32 35, float %4605, float %4606)  ; FMax(a,b)
  %4608 = call float @dx.op.binary.f32(i32 35, float %4599, float %4607)  ; FMax(a,b)
  %4609 = fcmp fast ogt float %4608, 0.000000e+00
  %4610 = select i1 %4609, float %59, float %4590
  %4611 = select i1 %4609, float %60, float %4591
  %4612 = fptosi float %4610 to i32
  %4613 = fptosi float %4611 to i32
  %4614 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4522, i32 0, i32 %4612, i32 %4613, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4615 = extractvalue %dx.types.ResRet.f32 %4614, 0
  %4616 = fmul fast float %4528, %4615
  %4617 = fsub fast float %4527, %4616
  %4618 = fdiv fast float %4526, %4617
  %4619 = fsub fast float %4618, %4534
  %4620 = fmul fast float %4619, %4536
  %4621 = call float @dx.op.unary.f32(i32 7, float %4620)  ; Saturate(value)
  %4622 = fmul fast float %4621, %4621
  %4623 = fmul fast float %4621, %4510
  %4624 = fcmp fast ogt float %1273, 0.000000e+00
  %4625 = fmul fast float %4600, %4610
  %4626 = fmul fast float %4561, %4611
  %4627 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4628 = extractvalue %dx.types.CBufRet.f32 %4627, 1
  br i1 %4624, label %4629, label %4639, !dx.controlflow.hints !96

; <label>:4629                                    ; preds = %4458
  %4630 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %4631 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4632 = call %dx.types.ResRet.f32 @dx.op.sample.f32(i32 60, %dx.types.Handle %4630, %dx.types.Handle %4631, float %4625, float %4626, float undef, float undef, i32 0, i32 0, i32 undef, float undef)  ; Sample(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,clamp)
  %4633 = extractvalue %dx.types.ResRet.f32 %4632, 0
  %4634 = extractvalue %dx.types.ResRet.f32 %4632, 1
  %4635 = extractvalue %dx.types.ResRet.f32 %4632, 2
  %4636 = fmul fast float %4628, %4633
  %4637 = fmul fast float %4628, %4634
  %4638 = fmul fast float %4628, %4635
  br label %5441

; <label>:4639                                    ; preds = %4458
  %4640 = fdiv fast float %1269, %4586
  %4641 = fmul fast float %4640, %4621
  %4642 = fptoui float %4610 to i32
  %4643 = fptoui float %4611 to i32
  %4644 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %4522, i32 0, i32 %4642, i32 %4643, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %4645 = extractvalue %dx.types.ResRet.f32 %4644, 0
  %4646 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %4647 = extractvalue %dx.types.CBufRet.f32 %4646, 0
  %4648 = extractvalue %dx.types.CBufRet.f32 %4646, 1
  %4649 = extractvalue %dx.types.CBufRet.f32 %4646, 2
  %4650 = extractvalue %dx.types.CBufRet.f32 %4646, 3
  %4651 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 15)  ; CBufferLoadLegacy(handle,regIndex)
  %4652 = extractvalue %dx.types.CBufRet.f32 %4651, 0
  %4653 = extractvalue %dx.types.CBufRet.f32 %4651, 1
  %4654 = extractvalue %dx.types.CBufRet.f32 %4651, 2
  %4655 = extractvalue %dx.types.CBufRet.f32 %4651, 3
  %4656 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 16)  ; CBufferLoadLegacy(handle,regIndex)
  %4657 = extractvalue %dx.types.CBufRet.f32 %4656, 0
  %4658 = extractvalue %dx.types.CBufRet.f32 %4656, 1
  %4659 = extractvalue %dx.types.CBufRet.f32 %4656, 2
  %4660 = extractvalue %dx.types.CBufRet.f32 %4656, 3
  %4661 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %4662 = extractvalue %dx.types.CBufRet.f32 %4661, 0
  %4663 = extractvalue %dx.types.CBufRet.f32 %4661, 1
  %4664 = extractvalue %dx.types.CBufRet.f32 %4661, 2
  %4665 = extractvalue %dx.types.CBufRet.f32 %4661, 3
  %4666 = uitofp i32 %4642 to float
  %4667 = uitofp i32 %4643 to float
  %4668 = fmul fast float %4666, 2.000000e+00
  %4669 = fmul fast float %4668, %4600
  %4670 = fmul fast float %4667, 2.000000e+00
  %4671 = fmul fast float %4670, %4561
  %4672 = fadd fast float %4669, -1.000000e+00
  %4673 = fsub fast float 1.000000e+00, %4671
  %4674 = fmul fast float %4672, %4647
  %4675 = call float @dx.op.tertiary.f32(i32 46, float %4673, float %4652, float %4674)  ; FMad(a,b,c)
  %4676 = call float @dx.op.tertiary.f32(i32 46, float %4645, float %4657, float %4675)  ; FMad(a,b,c)
  %4677 = fadd fast float %4676, %4662
  %4678 = fmul fast float %4672, %4648
  %4679 = call float @dx.op.tertiary.f32(i32 46, float %4673, float %4653, float %4678)  ; FMad(a,b,c)
  %4680 = call float @dx.op.tertiary.f32(i32 46, float %4645, float %4658, float %4679)  ; FMad(a,b,c)
  %4681 = fadd fast float %4680, %4663
  %4682 = fmul fast float %4672, %4649
  %4683 = call float @dx.op.tertiary.f32(i32 46, float %4673, float %4654, float %4682)  ; FMad(a,b,c)
  %4684 = call float @dx.op.tertiary.f32(i32 46, float %4645, float %4659, float %4683)  ; FMad(a,b,c)
  %4685 = fadd fast float %4684, %4664
  %4686 = fmul fast float %4672, %4650
  %4687 = call float @dx.op.tertiary.f32(i32 46, float %4673, float %4655, float %4686)  ; FMad(a,b,c)
  %4688 = call float @dx.op.tertiary.f32(i32 46, float %4645, float %4660, float %4687)  ; FMad(a,b,c)
  %4689 = fadd fast float %4688, %4665
  %4690 = fdiv fast float %4677, %4689
  %4691 = fdiv fast float %4681, %4689
  %4692 = fdiv fast float %4685, %4689
  %4693 = fsub fast float %485, %4690
  %4694 = fsub fast float %486, %4691
  %4695 = fsub fast float %487, %4692
  %4696 = fmul fast float %4693, %4693
  %4697 = fmul fast float %4694, %4694
  %4698 = fadd fast float %4697, %4696
  %4699 = fmul fast float %4695, %4695
  %4700 = fadd fast float %4698, %4699
  %4701 = call float @dx.op.unary.f32(i32 24, float %4700)  ; Sqrt(value)
  %4702 = fsub fast float 1.000000e+00, %1270
  %4703 = fmul fast float %4641, %4702
  %4704 = fmul fast float %4641, %1271
  %4705 = fmul fast float %4704, %4701
  %4706 = call float @dx.op.binary.f32(i32 35, float %4705, float 0.000000e+00)  ; FMax(a,b)
  %4707 = call float @dx.op.binary.f32(i32 36, float %4706, float %4641)  ; FMin(a,b)
  %4708 = fsub fast float %4641, %4707
  %4709 = fmul fast float %4703, %4708
  %4710 = fadd fast float %4709, %4707
  %4711 = fmul fast float %4710, 4.000000e+00
  %4712 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %12, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %4713 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %34, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4714 = call %dx.types.ResRet.f32 @dx.op.sampleBias.f32(i32 61, %dx.types.Handle %4712, %dx.types.Handle %4713, float %4625, float %4626, float undef, float undef, i32 0, i32 0, i32 undef, float %4711, float undef)  ; SampleBias(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,bias,clamp)
  %4715 = extractvalue %dx.types.ResRet.f32 %4714, 0
  %4716 = extractvalue %dx.types.ResRet.f32 %4714, 1
  %4717 = extractvalue %dx.types.ResRet.f32 %4714, 2
  %4718 = fmul fast float %4628, %4715
  %4719 = fmul fast float %4628, %4716
  %4720 = fmul fast float %4628, %4717
  %4721 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %4722 = extractvalue %dx.types.CBufRet.i32 %4721, 3
  %4723 = and i32 %4722, 1
  %4724 = icmp eq i32 %4723, 0
  br i1 %4724, label %5206, label %4725

; <label>:4725                                    ; preds = %4639
  %4726 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %4727 = extractvalue %dx.types.CBufRet.f32 %4726, 0
  %4728 = extractvalue %dx.types.CBufRet.f32 %4726, 1
  %4729 = extractvalue %dx.types.CBufRet.f32 %4726, 3
  %4730 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %4731 = extractvalue %dx.types.CBufRet.f32 %4730, 0
  %4732 = extractvalue %dx.types.CBufRet.f32 %4730, 1
  %4733 = extractvalue %dx.types.CBufRet.f32 %4730, 3
  %4734 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %4735 = extractvalue %dx.types.CBufRet.f32 %4734, 0
  %4736 = extractvalue %dx.types.CBufRet.f32 %4734, 1
  %4737 = extractvalue %dx.types.CBufRet.f32 %4734, 3
  %4738 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %4739 = extractvalue %dx.types.CBufRet.f32 %4738, 0
  %4740 = extractvalue %dx.types.CBufRet.f32 %4738, 1
  %4741 = extractvalue %dx.types.CBufRet.f32 %4738, 3
  %4742 = fmul fast float %4727, %485
  %4743 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4731, float %4742)  ; FMad(a,b,c)
  %4744 = call float @dx.op.tertiary.f32(i32 46, float %487, float %4735, float %4743)  ; FMad(a,b,c)
  %4745 = fadd fast float %4744, %4739
  %4746 = fmul fast float %4728, %485
  %4747 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4732, float %4746)  ; FMad(a,b,c)
  %4748 = call float @dx.op.tertiary.f32(i32 46, float %487, float %4736, float %4747)  ; FMad(a,b,c)
  %4749 = fadd fast float %4748, %4740
  %4750 = fmul fast float %4729, %485
  %4751 = call float @dx.op.tertiary.f32(i32 46, float %486, float %4733, float %4750)  ; FMad(a,b,c)
  %4752 = call float @dx.op.tertiary.f32(i32 46, float %487, float %4737, float %4751)  ; FMad(a,b,c)
  %4753 = fadd fast float %4752, %4741
  %4754 = fdiv fast float %4745, %4753
  %4755 = fdiv fast float %4749, %4753
  %4756 = fmul fast float %4754, 5.000000e-01
  %4757 = fmul fast float %4755, 5.000000e-01
  %4758 = fadd fast float %4756, 5.000000e-01
  %4759 = fsub fast float 5.000000e-01, %4757
  %4760 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %4761 = extractvalue %dx.types.CBufRet.f32 %4760, 3
  %4762 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %4763 = extractvalue %dx.types.CBufRet.f32 %4762, 3
  %4764 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %4765 = extractvalue %dx.types.CBufRet.f32 %4764, 3
  %4766 = fsub fast float %485, %4761
  %4767 = fsub fast float %486, %4763
  %4768 = fsub fast float %487, %4765
  %4769 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %4770 = extractvalue %dx.types.CBufRet.f32 %4769, 0
  %4771 = extractvalue %dx.types.CBufRet.f32 %4769, 1
  %4772 = extractvalue %dx.types.CBufRet.f32 %4769, 2
  %4773 = fmul fast float %4766, %4766
  %4774 = fmul fast float %4767, %4767
  %4775 = fadd fast float %4774, %4773
  %4776 = fmul fast float %4768, %4768
  %4777 = fadd fast float %4775, %4776
  %4778 = call float @dx.op.unary.f32(i32 24, float %4777)  ; Sqrt(value)
  %4779 = fsub fast float %4778, %4771
  %4780 = call float @dx.op.binary.f32(i32 35, float %4779, float 0.000000e+00)  ; FMax(a,b)
  %4781 = call float @dx.op.unary.f32(i32 23, float %4780)  ; Log(value)
  %4782 = fmul fast float %4781, %4772
  %4783 = fadd fast float %4782, %4770
  %4784 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %4785 = extractvalue %dx.types.CBufRet.f32 %4784, 0
  %4786 = extractvalue %dx.types.CBufRet.f32 %4784, 1
  %4787 = fadd fast float %4758, %4785
  %4788 = fadd fast float %4759, %4786
  %4789 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %11, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %4790 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %4791 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4789, %dx.types.Handle %4790, float %4787, float %4788, float %4783, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4792 = extractvalue %dx.types.ResRet.f32 %4791, 0
  %4793 = extractvalue %dx.types.ResRet.f32 %4791, 1
  %4794 = extractvalue %dx.types.ResRet.f32 %4791, 2
  %4795 = extractvalue %dx.types.ResRet.f32 %4791, 3
  %4796 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4797 = extractvalue %dx.types.CBufRet.i32 %4796, 0
  %4798 = and i32 %4797, 1
  %4799 = icmp eq i32 %4798, 0
  br i1 %4799, label %5206, label %4800

; <label>:4800                                    ; preds = %4725
  %4801 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 31)  ; CBufferLoadLegacy(handle,regIndex)
  %4802 = extractvalue %dx.types.CBufRet.f32 %4801, 3
  %4803 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 35)  ; CBufferLoadLegacy(handle,regIndex)
  %4804 = extractvalue %dx.types.CBufRet.f32 %4803, 3
  %4805 = fsub fast float 1.000000e+00, %4804
  %4806 = fmul fast float %4805, %4802
  %4807 = fdiv fast float %4766, %4778
  %4808 = fdiv fast float %4767, %4778
  %4809 = fdiv fast float %4768, %4778
  %4810 = call float @dx.op.binary.f32(i32 36, float %4778, float %4806)  ; FMin(a,b)
  %4811 = call float @dx.op.binary.f32(i32 35, float 0x3F50624DE0000000, float %4810)  ; FMax(a,b)
  %4812 = fmul fast float %4811, %4807
  %4813 = fmul fast float %4811, %4808
  %4814 = fmul fast float %4811, %4809
  %4815 = fadd fast float %4812, %4761
  %4816 = fadd fast float %4813, %4763
  %4817 = fadd fast float %4814, %4765
  %4818 = fmul fast float %4815, %4727
  %4819 = call float @dx.op.tertiary.f32(i32 46, float %4816, float %4731, float %4818)  ; FMad(a,b,c)
  %4820 = call float @dx.op.tertiary.f32(i32 46, float %4817, float %4735, float %4819)  ; FMad(a,b,c)
  %4821 = fadd fast float %4820, %4739
  %4822 = fmul fast float %4815, %4728
  %4823 = call float @dx.op.tertiary.f32(i32 46, float %4816, float %4732, float %4822)  ; FMad(a,b,c)
  %4824 = call float @dx.op.tertiary.f32(i32 46, float %4817, float %4736, float %4823)  ; FMad(a,b,c)
  %4825 = fadd fast float %4824, %4740
  %4826 = fmul fast float %4815, %4729
  %4827 = call float @dx.op.tertiary.f32(i32 46, float %4816, float %4733, float %4826)  ; FMad(a,b,c)
  %4828 = call float @dx.op.tertiary.f32(i32 46, float %4817, float %4737, float %4827)  ; FMad(a,b,c)
  %4829 = fadd fast float %4828, %4741
  %4830 = fdiv fast float %4821, %4829
  %4831 = fdiv fast float %4825, %4829
  %4832 = fmul fast float %4830, 5.000000e-01
  %4833 = fmul fast float %4831, 5.000000e-01
  %4834 = fadd fast float %4832, 5.000000e-01
  %4835 = fsub fast float 5.000000e-01, %4833
  %4836 = fmul fast float %4812, %4812
  %4837 = fmul fast float %4813, %4813
  %4838 = fadd fast float %4837, %4836
  %4839 = fmul fast float %4814, %4814
  %4840 = fadd fast float %4838, %4839
  %4841 = call float @dx.op.unary.f32(i32 24, float %4840)  ; Sqrt(value)
  %4842 = fsub fast float %4841, %4771
  %4843 = call float @dx.op.binary.f32(i32 35, float %4842, float 0.000000e+00)  ; FMax(a,b)
  %4844 = call float @dx.op.unary.f32(i32 23, float %4843)  ; Log(value)
  %4845 = fmul fast float %4844, %4772
  %4846 = fadd fast float %4845, %4770
  %4847 = fadd fast float %4834, %4785
  %4848 = fadd fast float %4835, %4786
  %4849 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %4789, %dx.types.Handle %4790, float %4847, float %4848, float %4846, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %4850 = extractvalue %dx.types.ResRet.f32 %4849, 0
  %4851 = extractvalue %dx.types.ResRet.f32 %4849, 1
  %4852 = extractvalue %dx.types.ResRet.f32 %4849, 2
  %4853 = extractvalue %dx.types.ResRet.f32 %4849, 3
  %4854 = extractvalue %dx.types.CBufRet.f32 %4803, 2
  %4855 = call float @dx.op.binary.f32(i32 36, float %4778, float %4854)  ; FMin(a,b)
  %4856 = fsub fast float %4855, %4806
  %4857 = fcmp fast ogt float %4856, 0.000000e+00
  br i1 %4857, label %4858, label %5206

; <label>:4858                                    ; preds = %4800
  %4859 = extractvalue %dx.types.CBufRet.i32 %4796, 1
  %4860 = lshr i32 %4859, 16
  %4861 = and i32 %4860, 255
  %4862 = uitofp i32 %4861 to float
  %4863 = lshr i32 %4859, 8
  %4864 = and i32 %4863, 255
  %4865 = uitofp i32 %4864 to float
  %4866 = and i32 %4859, 255
  %4867 = uitofp i32 %4866 to float
  %4868 = fmul fast float %4867, 0x3F70101020000000
  %4869 = fmul fast float %4865, 0x3F70101020000000
  %4870 = fmul fast float %4862, 0x3F70101020000000
  %4871 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %4872 = extractvalue %dx.types.CBufRet.f32 %4871, 3
  %4873 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4874 = extractvalue %dx.types.CBufRet.i32 %4873, 0
  %4875 = lshr i32 %4874, 16
  %4876 = and i32 %4875, 255
  %4877 = uitofp i32 %4876 to float
  %4878 = lshr i32 %4874, 8
  %4879 = and i32 %4878, 255
  %4880 = uitofp i32 %4879 to float
  %4881 = and i32 %4874, 255
  %4882 = uitofp i32 %4881 to float
  %4883 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %4884 = extractvalue %dx.types.CBufRet.f32 %4883, 1
  %4885 = fmul fast float %4884, 0x3F70101020000000
  %4886 = fmul fast float %4885, %4882
  %4887 = fmul fast float %4885, %4880
  %4888 = fmul fast float %4885, %4877
  %4889 = extractvalue %dx.types.CBufRet.f32 %4883, 2
  %4890 = extractvalue %dx.types.CBufRet.f32 %4883, 3
  %4891 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 39)  ; CBufferLoadLegacy(handle,regIndex)
  %4892 = extractvalue %dx.types.CBufRet.f32 %4891, 2
  %4893 = call float @dx.op.binary.f32(i32 36, float %4856, float %4892)  ; FMin(a,b)
  %4894 = extractvalue %dx.types.CBufRet.f32 %4891, 3
  %4895 = call float @dx.op.binary.f32(i32 36, float %4856, float %4894)  ; FMin(a,b)
  %4896 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %4897 = extractvalue %dx.types.CBufRet.f32 %4896, 0
  %4898 = fmul fast float %4897, %4893
  %4899 = fmul fast float %4897, %4895
  %4900 = extractvalue %dx.types.CBufRet.f32 %4896, 1
  %4901 = fadd fast float %4898, %4900
  %4902 = fadd fast float %4899, %4900
  %4903 = fmul fast float %4901, %4901
  %4904 = fmul fast float %4903, %4901
  %4905 = fmul fast float %4902, %4902
  %4906 = fmul fast float %4905, %4902
  %4907 = fcmp fast une float %4889, 0.000000e+00
  %4908 = extractvalue %dx.types.CBufRet.f32 %4896, 2
  br i1 %4907, label %4909, label %5037

; <label>:4909                                    ; preds = %4858
  %4910 = fmul fast float %4889, %4808
  %4911 = fdiv fast float 1.000000e+00, %4910
  %4912 = fcmp fast ogt float %4908, 0.000000e+00
  br i1 %4912, label %4913, label %4925

; <label>:4913                                    ; preds = %4909
  %4914 = fmul fast float %4893, %4808
  %4915 = fsub fast float %4816, %4890
  %4916 = fadd fast float %4915, %4914
  %4917 = fmul fast float %4889, 0xBFF7154760000000
  %4918 = fmul fast float %4917, %4916
  %4919 = call float @dx.op.unary.f32(i32 21, float %4918)  ; Exp(value)
  %4920 = fmul fast float %4917, %4915
  %4921 = call float @dx.op.unary.f32(i32 21, float %4920)  ; Exp(value)
  %4922 = fsub fast float %4919, %4921
  %4923 = fmul fast float %4908, %4911
  %4924 = fmul fast float %4923, %4922
  br label %4925

; <label>:4925                                    ; preds = %4913, %4909
  %4926 = phi float [ %4924, %4913 ], [ 0.000000e+00, %4909 ]
  %4927 = call float @dx.op.unary.f32(i32 6, float %4910)  ; FAbs(value)
  %4928 = fcmp fast olt float %4927, 0x3F489374C0000000
  %4929 = fsub fast float %4816, %4890
  %4930 = fmul fast float %4889, 0xBFF7154760000000
  %4931 = fmul fast float %4893, %4808
  %4932 = fadd fast float %4929, %4931
  %4933 = fmul fast float %4930, %4932
  %4934 = call float @dx.op.unary.f32(i32 21, float %4933)  ; Exp(value)
  br i1 %4928, label %4935, label %4985

; <label>:4935                                    ; preds = %4925
  %4936 = fsub fast float %4895, %4893
  %4937 = fmul fast float %4936, %4910
  %4938 = fmul fast float %4937, %4937
  %4939 = fmul fast float %4938, 5.000000e-01
  %4940 = fsub fast float 1.000000e+00, %4937
  %4941 = fadd fast float %4939, %4940
  %4942 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 44)  ; CBufferLoadLegacy(handle,regIndex)
  %4943 = extractvalue %dx.types.CBufRet.f32 %4942, 0
  %4944 = extractvalue %dx.types.CBufRet.f32 %4942, 1
  %4945 = extractvalue %dx.types.CBufRet.f32 %4942, 2
  %4946 = fmul fast float %4910, %4910
  %4947 = fmul fast float %4944, %4910
  %4948 = fmul fast float %4946, %4945
  %4949 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 41)  ; CBufferLoadLegacy(handle,regIndex)
  %4950 = extractvalue %dx.types.CBufRet.f32 %4949, 0
  %4951 = extractvalue %dx.types.CBufRet.f32 %4949, 1
  %4952 = extractvalue %dx.types.CBufRet.f32 %4949, 2
  %4953 = extractvalue %dx.types.CBufRet.f32 %4949, 3
  %4954 = fmul fast float %4906, %4902
  %4955 = call float @dx.op.dot4.f32(i32 56, float %4954, float %4906, float %4905, float %4902, float %4950, float %4951, float %4952, float %4953)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4956 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 42)  ; CBufferLoadLegacy(handle,regIndex)
  %4957 = extractvalue %dx.types.CBufRet.f32 %4956, 0
  %4958 = extractvalue %dx.types.CBufRet.f32 %4956, 1
  %4959 = extractvalue %dx.types.CBufRet.f32 %4956, 2
  %4960 = extractvalue %dx.types.CBufRet.f32 %4956, 3
  %4961 = fmul fast float %4906, %4905
  %4962 = fmul fast float %4905, %4905
  %4963 = call float @dx.op.dot4.f32(i32 56, float %4961, float %4962, float %4906, float %4905, float %4957, float %4958, float %4959, float %4960)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4964 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 43)  ; CBufferLoadLegacy(handle,regIndex)
  %4965 = extractvalue %dx.types.CBufRet.f32 %4964, 0
  %4966 = extractvalue %dx.types.CBufRet.f32 %4964, 1
  %4967 = extractvalue %dx.types.CBufRet.f32 %4964, 2
  %4968 = extractvalue %dx.types.CBufRet.f32 %4964, 3
  %4969 = fmul fast float %4906, %4906
  %4970 = call float @dx.op.dot4.f32(i32 56, float %4969, float %4961, float %4954, float %4906, float %4965, float %4966, float %4967, float %4968)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4971 = fmul fast float %4943, %4941
  %4972 = fmul fast float %4947, %4940
  %4973 = call float @dx.op.dot3.f32(i32 55, float %4971, float %4972, float %4948, float %4955, float %4963, float %4970)  ; Dot3(ax,ay,az,bx,by,bz)
  %4974 = fmul fast float %4904, %4901
  %4975 = call float @dx.op.dot4.f32(i32 56, float %4974, float %4904, float %4903, float %4901, float %4950, float %4951, float %4952, float %4953)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4976 = fmul fast float %4904, %4903
  %4977 = fmul fast float %4903, %4903
  %4978 = call float @dx.op.dot4.f32(i32 56, float %4976, float %4977, float %4904, float %4903, float %4957, float %4958, float %4959, float %4960)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4979 = fmul fast float %4904, %4904
  %4980 = call float @dx.op.dot4.f32(i32 56, float %4979, float %4976, float %4974, float %4904, float %4965, float %4966, float %4967, float %4968)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4981 = call float @dx.op.dot3.f32(i32 55, float %4943, float %4947, float %4948, float %4975, float %4978, float %4980)  ; Dot3(ax,ay,az,bx,by,bz)
  %4982 = fsub fast float %4973, %4981
  %4983 = fmul fast float %4934, %4982
  %4984 = fsub fast float -0.000000e+00, %4983
  br label %5016

; <label>:4985                                    ; preds = %4925
  %4986 = fmul fast float %4911, %4911
  %4987 = fmul fast float %4986, %4911
  %4988 = fmul fast float %4987, %4911
  %4989 = fmul fast float %4895, %4808
  %4990 = fadd fast float %4929, %4989
  %4991 = fmul fast float %4930, %4990
  %4992 = call float @dx.op.unary.f32(i32 21, float %4991)  ; Exp(value)
  %4993 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 37)  ; CBufferLoadLegacy(handle,regIndex)
  %4994 = extractvalue %dx.types.CBufRet.f32 %4993, 0
  %4995 = extractvalue %dx.types.CBufRet.f32 %4993, 1
  %4996 = extractvalue %dx.types.CBufRet.f32 %4993, 2
  %4997 = extractvalue %dx.types.CBufRet.f32 %4993, 3
  %4998 = call float @dx.op.dot4.f32(i32 56, float %4906, float %4905, float %4902, float 1.000000e+00, float %4994, float %4995, float %4996, float %4997)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %4999 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 38)  ; CBufferLoadLegacy(handle,regIndex)
  %5000 = extractvalue %dx.types.CBufRet.f32 %4999, 0
  %5001 = extractvalue %dx.types.CBufRet.f32 %4999, 1
  %5002 = extractvalue %dx.types.CBufRet.f32 %4999, 2
  %5003 = call float @dx.op.dot3.f32(i32 55, float %4905, float %4902, float 1.000000e+00, float %5000, float %5001, float %5002)  ; Dot3(ax,ay,az,bx,by,bz)
  %5004 = extractvalue %dx.types.CBufRet.f32 %4891, 0
  %5005 = extractvalue %dx.types.CBufRet.f32 %4891, 1
  %5006 = call float @dx.op.dot2.f32(i32 54, float %4902, float 1.000000e+00, float %5004, float %5005)  ; Dot2(ax,ay,bx,by)
  %5007 = extractvalue %dx.types.CBufRet.f32 %4999, 3
  %5008 = call float @dx.op.dot4.f32(i32 56, float %4911, float %4986, float %4987, float %4988, float %4998, float %5003, float %5006, float %5007)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5009 = fmul fast float %5008, %4992
  %5010 = call float @dx.op.dot4.f32(i32 56, float %4904, float %4903, float %4901, float 1.000000e+00, float %4994, float %4995, float %4996, float %4997)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5011 = call float @dx.op.dot3.f32(i32 55, float %4903, float %4901, float 1.000000e+00, float %5000, float %5001, float %5002)  ; Dot3(ax,ay,az,bx,by,bz)
  %5012 = call float @dx.op.dot2.f32(i32 54, float %4901, float 1.000000e+00, float %5004, float %5005)  ; Dot2(ax,ay,bx,by)
  %5013 = call float @dx.op.dot4.f32(i32 56, float %4911, float %4986, float %4987, float %4988, float %5010, float %5011, float %5012, float %5007)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5014 = fmul fast float %5013, %4934
  %5015 = fsub fast float %5009, %5014
  br label %5016

; <label>:5016                                    ; preds = %4985, %4935
  %5017 = phi float [ %4984, %4935 ], [ %5015, %4985 ]
  %5018 = fadd fast float %5017, %4926
  %5019 = extractvalue %dx.types.CBufRet.f32 %4896, 3
  %5020 = fcmp fast ogt float %5019, 0.000000e+00
  br i1 %5020, label %5021, label %5054

; <label>:5021                                    ; preds = %5016
  %5022 = fmul fast float %4856, %4808
  %5023 = fadd fast float %5022, %4816
  %5024 = fsub fast float %5023, %4890
  %5025 = fmul fast float %4889, 0xBFF7154760000000
  %5026 = fmul fast float %5025, %5024
  %5027 = call float @dx.op.unary.f32(i32 21, float %5026)  ; Exp(value)
  %5028 = fmul fast float %4895, %4808
  %5029 = fsub fast float %4816, %4890
  %5030 = fadd fast float %5029, %5028
  %5031 = fmul fast float %5025, %5030
  %5032 = call float @dx.op.unary.f32(i32 21, float %5031)  ; Exp(value)
  %5033 = fsub fast float %5027, %5032
  %5034 = fmul fast float %5019, %4911
  %5035 = fmul fast float %5034, %5033
  %5036 = fadd fast float %5035, %5018
  br label %5054

; <label>:5037                                    ; preds = %4858
  %5038 = fmul fast float %4908, %4893
  %5039 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 36)  ; CBufferLoadLegacy(handle,regIndex)
  %5040 = extractvalue %dx.types.CBufRet.f32 %5039, 0
  %5041 = extractvalue %dx.types.CBufRet.f32 %5039, 1
  %5042 = extractvalue %dx.types.CBufRet.f32 %5039, 2
  %5043 = extractvalue %dx.types.CBufRet.f32 %5039, 3
  %5044 = call float @dx.op.dot4.f32(i32 56, float %5040, float %5041, float %5042, float %5043, float %4906, float %4905, float %4902, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5045 = fmul fast float %5044, %4902
  %5046 = call float @dx.op.dot4.f32(i32 56, float %5040, float %5041, float %5042, float %5043, float %4904, float %4903, float %4901, float 1.000000e+00)  ; Dot4(ax,ay,az,aw,bx,by,bz,bw)
  %5047 = fmul fast float %5046, %4901
  %5048 = fadd fast float %5038, %5045
  %5049 = fsub fast float %5047, %5048
  %5050 = extractvalue %dx.types.CBufRet.f32 %4896, 3
  %5051 = fsub fast float %4856, %4895
  %5052 = fmul fast float %5050, %5051
  %5053 = fsub fast float %5049, %5052
  br label %5054

; <label>:5054                                    ; preds = %5037, %5021, %5016
  %5055 = phi float [ %5053, %5037 ], [ %5036, %5021 ], [ %5018, %5016 ]
  %5056 = call i1 @dx.op.isSpecialFloat.f32(i32 10, float %5055)  ; IsFinite(value)
  br i1 %5056, label %5057, label %5060

; <label>:5057                                    ; preds = %5054
  %5058 = fmul fast float %5055, 0x3FF7154760000000
  %5059 = call float @dx.op.unary.f32(i32 21, float %5058)  ; Exp(value)
  br label %5060

; <label>:5060                                    ; preds = %5057, %5054
  %5061 = phi float [ %5059, %5057 ], [ 0.000000e+00, %5054 ]
  %5062 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5063 = extractvalue %dx.types.CBufRet.i32 %5062, 3
  %5064 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %58, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %5065 = extractvalue %dx.types.CBufRet.i32 %5064, 2
  %5066 = and i32 %5063, 255
  %5067 = and i32 %5066, %5065
  %5068 = icmp eq i32 %5067, 0
  br i1 %5068, label %5175, label %5069

; <label>:5069                                    ; preds = %5060
  %5070 = fsub fast float -0.000000e+00, %4807
  %5071 = fsub fast float -0.000000e+00, %4808
  %5072 = fsub fast float -0.000000e+00, %4809
  %5073 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5074 = extractvalue %dx.types.CBufRet.f32 %5073, 0
  %5075 = extractvalue %dx.types.CBufRet.f32 %5073, 1
  %5076 = extractvalue %dx.types.CBufRet.f32 %5073, 2
  %5077 = call float @dx.op.dot3.f32(i32 55, float %5074, float %5075, float %5076, float %5070, float %5071, float %5072)  ; Dot3(ax,ay,az,bx,by,bz)
  %5078 = fmul fast float %4872, %4872
  %5079 = fadd fast float %5078, 1.000000e+00
  %5080 = fmul fast float %4872, 2.000000e+00
  %5081 = fmul fast float %5080, %5077
  %5082 = fadd fast float %5079, %5081
  %5083 = fsub fast float 1.000000e+00, %5078
  %5084 = fmul fast float %5083, 0x3FB45F3060000000
  %5085 = call float @dx.op.unary.f32(i32 24, float %5082)  ; Sqrt(value)
  %5086 = fmul fast float %5082, %5085
  %5087 = call float @dx.op.binary.f32(i32 35, float %5086, float 0x3F1A36E2E0000000)  ; FMax(a,b)
  %5088 = fdiv fast float %5084, %5087
  %5089 = fmul fast float %4868, %5088
  %5090 = fmul fast float %4869, %5088
  %5091 = fmul fast float %4870, %5088
  %5092 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5093 = extractvalue %dx.types.CBufRet.f32 %5092, 0
  %5094 = extractvalue %dx.types.CBufRet.f32 %5092, 1
  %5095 = extractvalue %dx.types.CBufRet.f32 %5092, 2
  %5096 = fmul fast float %5089, %5093
  %5097 = fmul fast float %5090, %5094
  %5098 = fmul fast float %5091, %5095
  %5099 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %5100 = extractvalue %dx.types.CBufRet.i32 %5099, 3
  %5101 = icmp eq i32 %5100, 0
  br i1 %5101, label %5168, label %5102

; <label>:5102                                    ; preds = %5069
  %5103 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5104 = extractvalue %dx.types.CBufRet.f32 %5103, 3
  %5105 = fadd fast float %5104, %4816
  %5106 = fmul fast float %4815, 0x3F50624DE0000000
  %5107 = fmul fast float %4817, 0x3F50624DE0000000
  %5108 = fmul fast float %5105, 0x3F50624DE0000000
  %5109 = fmul fast float %5106, %5106
  %5110 = fmul fast float %5107, %5107
  %5111 = fadd fast float %5109, %5110
  %5112 = fmul fast float %5108, %5108
  %5113 = fadd fast float %5111, %5112
  %5114 = call float @dx.op.unary.f32(i32 24, float %5113)  ; Sqrt(value)
  %5115 = fdiv fast float %5106, %5114
  %5116 = fdiv fast float %5107, %5114
  %5117 = fdiv fast float %5108, %5114
  %5118 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %5119 = extractvalue %dx.types.CBufRet.f32 %5118, 0
  %5120 = extractvalue %dx.types.CBufRet.f32 %5118, 1
  %5121 = extractvalue %dx.types.CBufRet.f32 %5118, 2
  %5122 = call float @dx.op.dot3.f32(i32 55, float %5119, float %5121, float %5120, float %5115, float %5116, float %5117)  ; Dot3(ax,ay,az,bx,by,bz)
  %5123 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5124 = extractvalue %dx.types.CBufRet.f32 %5123, 3
  %5125 = fmul fast float %5124, 0x3F50624DE0000000
  %5126 = fmul fast float %5104, 0x3F50624DE0000000
  %5127 = fmul fast float %5125, %5125
  %5128 = fmul fast float %5126, %5126
  %5129 = fsub fast float %5127, %5128
  %5130 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5129)  ; FMax(a,b)
  %5131 = call float @dx.op.unary.f32(i32 24, float %5130)  ; Sqrt(value)
  %5132 = fmul fast float %5114, %5114
  %5133 = fsub fast float %5132, %5128
  %5134 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5133)  ; FMax(a,b)
  %5135 = call float @dx.op.unary.f32(i32 24, float %5134)  ; Sqrt(value)
  %5136 = fmul fast float %5122, %5122
  %5137 = fadd fast float %5136, -1.000000e+00
  %5138 = fmul fast float %5132, %5137
  %5139 = fadd fast float %5127, %5138
  %5140 = fmul fast float %5122, %5114
  %5141 = call float @dx.op.unary.f32(i32 24, float %5139)  ; Sqrt(value)
  %5142 = fsub fast float %5141, %5140
  %5143 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5142)  ; FMax(a,b)
  %5144 = fsub fast float %5125, %5114
  %5145 = fsub fast float %5143, %5144
  %5146 = fsub fast float %5131, %5144
  %5147 = fadd fast float %5146, %5135
  %5148 = fdiv fast float %5145, %5147
  %5149 = fcmp fast ogt float %5148, 1.000000e+00
  br i1 %5149, label %5168, label %5150

; <label>:5150                                    ; preds = %5102
  %5151 = fdiv fast float %5135, %5131
  %5152 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %5153 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5152, %dx.types.Handle %4790, float %5148, float %5151, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5154 = extractvalue %dx.types.ResRet.f32 %5153, 0
  %5155 = extractvalue %dx.types.ResRet.f32 %5153, 1
  %5156 = extractvalue %dx.types.ResRet.f32 %5153, 2
  %5157 = extractvalue %dx.types.CBufRet.f32 %5123, 1
  %5158 = fmul fast float %5157, %5154
  %5159 = fmul fast float %5157, %5155
  %5160 = fmul fast float %5157, %5156
  %5161 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %5162 = extractvalue %dx.types.CBufRet.f32 %5161, 0
  %5163 = extractvalue %dx.types.CBufRet.f32 %5161, 1
  %5164 = extractvalue %dx.types.CBufRet.f32 %5161, 2
  %5165 = fadd fast float %5158, %5162
  %5166 = fadd fast float %5159, %5163
  %5167 = fadd fast float %5160, %5164
  br label %5168

; <label>:5168                                    ; preds = %5150, %5102, %5069
  %5169 = phi float [ 1.000000e+00, %5069 ], [ %5165, %5150 ], [ 0.000000e+00, %5102 ]
  %5170 = phi float [ 1.000000e+00, %5069 ], [ %5166, %5150 ], [ 0.000000e+00, %5102 ]
  %5171 = phi float [ 1.000000e+00, %5069 ], [ %5167, %5150 ], [ 0.000000e+00, %5102 ]
  %5172 = fmul fast float %5096, %5169
  %5173 = fmul fast float %5097, %5170
  %5174 = fmul fast float %5098, %5171
  br label %5175

; <label>:5175                                    ; preds = %5168, %5060
  %5176 = phi float [ %5172, %5168 ], [ 0.000000e+00, %5060 ]
  %5177 = phi float [ %5173, %5168 ], [ 0.000000e+00, %5060 ]
  %5178 = phi float [ %5174, %5168 ], [ 0.000000e+00, %5060 ]
  %5179 = fadd fast float %5176, %4886
  %5180 = fadd fast float %5177, %4887
  %5181 = fadd fast float %5178, %4888
  %5182 = fsub fast float 1.000000e+00, %5061
  %5183 = fmul fast float %5182, %4853
  %5184 = fmul fast float %5183, %5179
  %5185 = fmul fast float %5183, %5180
  %5186 = fmul fast float %5183, %5181
  %5187 = fmul fast float %5061, %4853
  %5188 = fmul fast float %4804, %4802
  %5189 = fdiv fast float %4856, %5188
  %5190 = call float @dx.op.unary.f32(i32 7, float %5189)  ; Saturate(value)
  %5191 = fsub fast float %4850, %4792
  %5192 = fadd fast float %5191, %5184
  %5193 = fsub fast float %4851, %4793
  %5194 = fadd fast float %5193, %5185
  %5195 = fsub fast float %4852, %4794
  %5196 = fadd fast float %5195, %5186
  %5197 = fsub fast float %5187, %4795
  %5198 = fmul fast float %5190, %5192
  %5199 = fmul fast float %5190, %5194
  %5200 = fmul fast float %5190, %5196
  %5201 = fmul fast float %5190, %5197
  %5202 = fadd fast float %5198, %4792
  %5203 = fadd fast float %5199, %4793
  %5204 = fadd fast float %5200, %4794
  %5205 = fadd fast float %5201, %4795
  br label %5206

; <label>:5206                                    ; preds = %5175, %4800, %4725, %4639
  %5207 = phi float [ 1.000000e+00, %4639 ], [ %4795, %4725 ], [ %5205, %5175 ], [ %4853, %4800 ]
  %5208 = phi float [ 0.000000e+00, %4639 ], [ %4792, %4725 ], [ %5202, %5175 ], [ %4850, %4800 ]
  %5209 = phi float [ 0.000000e+00, %4639 ], [ %4793, %4725 ], [ %5203, %5175 ], [ %4851, %4800 ]
  %5210 = phi float [ 0.000000e+00, %4639 ], [ %4794, %4725 ], [ %5204, %5175 ], [ %4852, %4800 ]
  %5211 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5212 = extractvalue %dx.types.CBufRet.f32 %5211, 1
  %5213 = extractvalue %dx.types.CBufRet.f32 %5211, 0
  %5214 = fcmp fast ogt float %5212, 0.000000e+00
  br i1 %5214, label %5215, label %5266

; <label>:5215                                    ; preds = %5206
  %5216 = extractvalue %dx.types.CBufRet.f32 %5211, 3
  %5217 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5218 = extractvalue %dx.types.CBufRet.f32 %5217, 3
  %5219 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5220 = extractvalue %dx.types.CBufRet.f32 %5219, 3
  %5221 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5222 = extractvalue %dx.types.CBufRet.f32 %5221, 3
  %5223 = fsub fast float %485, %5218
  %5224 = fsub fast float %486, %5220
  %5225 = fsub fast float %487, %5222
  %5226 = call float @dx.op.dot3.f32(i32 55, float %5223, float %5224, float %5225, float %5223, float %5224, float %5225)  ; Dot3(ax,ay,az,bx,by,bz)
  %5227 = call float @dx.op.unary.f32(i32 25, float %5226)  ; Rsqrt(value)
  %5228 = fmul fast float %5227, %5224
  %5229 = call float @dx.op.unary.f32(i32 6, float %5228)  ; FAbs(value)
  %5230 = fcmp fast olt float %5229, 0x3F1A36E2E0000000
  %5231 = select i1 %5230, float 0x3F1A36E2E0000000, float %5228
  %5232 = fmul fast float %5227, %5226
  %5233 = extractvalue %dx.types.CBufRet.f32 %5211, 2
  %5234 = fsub fast float %5232, %5233
  %5235 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5234)  ; FMax(a,b)
  %5236 = fsub fast float %486, %5216
  %5237 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5236)  ; FMax(a,b)
  %5238 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %50, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5239 = extractvalue %dx.types.CBufRet.f32 %5238, 3
  %5240 = fmul fast float %5235, %5231
  %5241 = fmul fast float %5240, %5239
  %5242 = fsub fast float -0.000000e+00, %5241
  %5243 = call float @dx.op.unary.f32(i32 6, float %5242)  ; FAbs(value)
  %5244 = fcmp fast ogt float %5243, 0x3EE4F8B580000000
  br i1 %5244, label %5245, label %5250

; <label>:5245                                    ; preds = %5215
  %5246 = fmul fast float %5241, 0xBFF7154760000000
  %5247 = call float @dx.op.unary.f32(i32 21, float %5246)  ; Exp(value)
  %5248 = fsub fast float 1.000000e+00, %5247
  %5249 = fdiv fast float %5248, %5231
  br label %5252

; <label>:5250                                    ; preds = %5215
  %5251 = fmul fast float %5239, %5235
  br label %5252

; <label>:5252                                    ; preds = %5250, %5245
  %5253 = phi float [ %5249, %5245 ], [ %5251, %5250 ]
  %5254 = fmul fast float %5213, 0xBFF7154760000000
  %5255 = fmul fast float %5254, %5237
  %5256 = call float @dx.op.unary.f32(i32 21, float %5255)  ; Exp(value)
  %5257 = fmul fast float %5256, %5253
  %5258 = call float @dx.op.binary.f32(i32 36, float %5212, float %5257)  ; FMin(a,b)
  %5259 = extractvalue %dx.types.CBufRet.f32 %5238, 0
  %5260 = extractvalue %dx.types.CBufRet.f32 %5238, 1
  %5261 = extractvalue %dx.types.CBufRet.f32 %5238, 2
  %5262 = fmul fast float %5259, %5258
  %5263 = fmul fast float %5260, %5258
  %5264 = fmul fast float %5261, %5258
  %5265 = fsub fast float 1.000000e+00, %5258
  br label %5266

; <label>:5266                                    ; preds = %5252, %5206
  %5267 = phi float [ %5262, %5252 ], [ 0.000000e+00, %5206 ]
  %5268 = phi float [ %5263, %5252 ], [ 0.000000e+00, %5206 ]
  %5269 = phi float [ %5264, %5252 ], [ 0.000000e+00, %5206 ]
  %5270 = phi float [ %5265, %5252 ], [ 1.000000e+00, %5206 ]
  %5271 = fadd fast float %5267, %5208
  %5272 = fadd fast float %5268, %5209
  %5273 = fadd fast float %5269, %5210
  %5274 = fmul fast float %5270, %5207
  %5275 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %51, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5276 = extractvalue %dx.types.CBufRet.i32 %5275, 3
  %5277 = and i32 %5276, 2
  %5278 = icmp eq i32 %5277, 0
  br i1 %5278, label %5415, label %5279

; <label>:5279                                    ; preds = %5266
  %5280 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 18)  ; CBufferLoadLegacy(handle,regIndex)
  %5281 = extractvalue %dx.types.CBufRet.f32 %5280, 3
  %5282 = fmul fast float %485, 0x3F50624DE0000000
  %5283 = fmul fast float %487, 0x3F50624DE0000000
  %5284 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5285 = extractvalue %dx.types.CBufRet.f32 %5284, 3
  %5286 = fadd fast float %5285, %486
  %5287 = fmul fast float %5286, 0x3F50624DE0000000
  %5288 = fmul fast float %5282, %5282
  %5289 = fmul fast float %5287, %5287
  %5290 = fmul fast float %5283, %5283
  %5291 = fadd fast float %5290, %5288
  %5292 = fadd fast float %5291, %5289
  %5293 = call float @dx.op.unary.f32(i32 24, float %5292)  ; Sqrt(value)
  %5294 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %5295 = extractvalue %dx.types.CBufRet.f32 %5294, 3
  %5296 = fmul fast float %5295, 0x3F50624DE0000000
  %5297 = fcmp ult float %5293, %5296
  %5298 = fcmp fast une float %140, 0.000000e+00
  %5299 = and i1 %5298, %5297
  br i1 %5299, label %5300, label %5403

; <label>:5300                                    ; preds = %5279
  %5301 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 17)  ; CBufferLoadLegacy(handle,regIndex)
  %5302 = extractvalue %dx.types.CBufRet.f32 %5301, 0
  %5303 = extractvalue %dx.types.CBufRet.f32 %5301, 1
  %5304 = extractvalue %dx.types.CBufRet.f32 %5301, 2
  %5305 = fsub fast float %485, %5302
  %5306 = fsub fast float %486, %5303
  %5307 = fsub fast float %487, %5304
  %5308 = fmul fast float %5305, %5305
  %5309 = fmul fast float %5306, %5306
  %5310 = fadd fast float %5308, %5309
  %5311 = fmul fast float %5307, %5307
  %5312 = fadd fast float %5310, %5311
  %5313 = call float @dx.op.unary.f32(i32 24, float %5312)  ; Sqrt(value)
  %5314 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5315 = extractvalue %dx.types.CBufRet.f32 %5314, 0
  %5316 = extractvalue %dx.types.CBufRet.f32 %5314, 1
  %5317 = extractvalue %dx.types.CBufRet.f32 %5314, 3
  %5318 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %5319 = extractvalue %dx.types.CBufRet.f32 %5318, 0
  %5320 = extractvalue %dx.types.CBufRet.f32 %5318, 1
  %5321 = extractvalue %dx.types.CBufRet.f32 %5318, 3
  %5322 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 2)  ; CBufferLoadLegacy(handle,regIndex)
  %5323 = extractvalue %dx.types.CBufRet.f32 %5322, 0
  %5324 = extractvalue %dx.types.CBufRet.f32 %5322, 1
  %5325 = extractvalue %dx.types.CBufRet.f32 %5322, 3
  %5326 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %5327 = extractvalue %dx.types.CBufRet.f32 %5326, 0
  %5328 = extractvalue %dx.types.CBufRet.f32 %5326, 1
  %5329 = extractvalue %dx.types.CBufRet.f32 %5326, 3
  %5330 = fmul fast float %5315, %485
  %5331 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5319, float %5330)  ; FMad(a,b,c)
  %5332 = call float @dx.op.tertiary.f32(i32 46, float %487, float %5323, float %5331)  ; FMad(a,b,c)
  %5333 = fadd fast float %5332, %5327
  %5334 = fmul fast float %5316, %485
  %5335 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5320, float %5334)  ; FMad(a,b,c)
  %5336 = call float @dx.op.tertiary.f32(i32 46, float %487, float %5324, float %5335)  ; FMad(a,b,c)
  %5337 = fadd fast float %5336, %5328
  %5338 = fmul fast float %5317, %485
  %5339 = call float @dx.op.tertiary.f32(i32 46, float %486, float %5321, float %5338)  ; FMad(a,b,c)
  %5340 = call float @dx.op.tertiary.f32(i32 46, float %487, float %5325, float %5339)  ; FMad(a,b,c)
  %5341 = fadd fast float %5340, %5329
  %5342 = fdiv fast float %5333, %5341
  %5343 = fdiv fast float %5337, %5341
  %5344 = fmul fast float %5342, 5.000000e-01
  %5345 = fmul fast float %5343, 5.000000e-01
  %5346 = fadd fast float %5344, 5.000000e-01
  %5347 = fsub fast float 5.000000e-01, %5345
  %5348 = fmul fast float %5313, 0x3F50624DE0000000
  %5349 = extractvalue %dx.types.CBufRet.f32 %5294, 0
  %5350 = fsub fast float %5348, %5349
  %5351 = fcmp fast ugt float %5350, 0.000000e+00
  br i1 %5351, label %5352, label %5403

; <label>:5352                                    ; preds = %5300
  %5353 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %5354 = extractvalue %dx.types.CBufRet.f32 %5353, 3
  %5355 = fmul fast float %5354, %5350
  %5356 = call float @dx.op.unary.f32(i32 7, float %5355)  ; Saturate(value)
  %5357 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 24)  ; CBufferLoadLegacy(handle,regIndex)
  %5358 = extractvalue %dx.types.CBufRet.f32 %5357, 3
  %5359 = fcmp fast olt float %5313, %5358
  br i1 %5359, label %5360, label %5363

; <label>:5360                                    ; preds = %5352
  %5361 = fdiv fast float %5313, %5358
  %5362 = fmul fast float %5361, 2.400000e+01
  br label %5370

; <label>:5363                                    ; preds = %5352
  %5364 = fsub fast float %5313, %5358
  %5365 = fsub fast float %5295, %5285
  %5366 = fsub fast float %5365, %5358
  %5367 = fdiv fast float %5364, %5366
  %5368 = fmul fast float %5367, 8.000000e+00
  %5369 = fadd fast float %5368, 2.400000e+01
  br label %5370

; <label>:5370                                    ; preds = %5363, %5360
  %5371 = phi float [ %5362, %5360 ], [ %5369, %5363 ]
  %5372 = fcmp fast olt float %5371, 5.000000e-01
  br i1 %5372, label %5373, label %5376

; <label>:5373                                    ; preds = %5370
  %5374 = fmul fast float %5371, 2.000000e+00
  %5375 = call float @dx.op.unary.f32(i32 7, float %5374)  ; Saturate(value)
  br label %5376

; <label>:5376                                    ; preds = %5373, %5370
  %5377 = phi float [ 5.000000e-01, %5373 ], [ %5371, %5370 ]
  %5378 = phi float [ %5375, %5373 ], [ 1.000000e+00, %5370 ]
  %5379 = fmul fast float %5377, 3.125000e-02
  %5380 = call float @dx.op.unary.f32(i32 24, float %5379)  ; Sqrt(value)
  %5381 = fmul fast float %5378, %5356
  %5382 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %14, %dx.types.ResourceProperties { i32 4, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture3D<4xF32>
  %5383 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5384 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %5382, %dx.types.Handle %5383, float %5346, float %5347, float %5380, float undef, i32 0, i32 0, i32 0, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %5385 = extractvalue %dx.types.ResRet.f32 %5384, 0
  %5386 = extractvalue %dx.types.ResRet.f32 %5384, 1
  %5387 = extractvalue %dx.types.ResRet.f32 %5384, 2
  %5388 = extractvalue %dx.types.ResRet.f32 %5384, 3
  %5389 = fmul fast float %5388, %5381
  %5390 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5391 = extractvalue %dx.types.CBufRet.f32 %5390, 0
  %5392 = extractvalue %dx.types.CBufRet.f32 %5390, 1
  %5393 = extractvalue %dx.types.CBufRet.f32 %5390, 2
  %5394 = fmul fast float %5381, %5281
  %5395 = fmul fast float %5394, %5385
  %5396 = fmul fast float %5395, %5391
  %5397 = fmul fast float %5394, %5386
  %5398 = fmul fast float %5397, %5392
  %5399 = fmul fast float %5394, %5387
  %5400 = fmul fast float %5399, %5393
  %5401 = fsub fast float 1.000000e+00, %5389
  %5402 = call float @dx.op.unary.f32(i32 7, float %5401)  ; Saturate(value)
  br label %5403

; <label>:5403                                    ; preds = %5376, %5300, %5279
  %5404 = phi float [ 0.000000e+00, %5279 ], [ %5396, %5376 ], [ 0.000000e+00, %5300 ]
  %5405 = phi float [ 0.000000e+00, %5279 ], [ %5398, %5376 ], [ 0.000000e+00, %5300 ]
  %5406 = phi float [ 0.000000e+00, %5279 ], [ %5400, %5376 ], [ 0.000000e+00, %5300 ]
  %5407 = phi float [ 1.000000e+00, %5279 ], [ %5402, %5376 ], [ 1.000000e+00, %5300 ]
  %5408 = fmul fast float %5404, %5274
  %5409 = fmul fast float %5405, %5274
  %5410 = fmul fast float %5406, %5274
  %5411 = fadd fast float %5408, %5271
  %5412 = fadd fast float %5409, %5272
  %5413 = fadd fast float %5410, %5273
  %5414 = fmul fast float %5407, %5274
  br label %5415

; <label>:5415                                    ; preds = %5403, %5266
  %5416 = phi float [ %5414, %5403 ], [ %5274, %5266 ]
  %5417 = phi float [ %5411, %5403 ], [ %5271, %5266 ]
  %5418 = phi float [ %5412, %5403 ], [ %5272, %5266 ]
  %5419 = phi float [ %5413, %5403 ], [ %5273, %5266 ]
  %5420 = fcmp fast ogt float %5416, 0x3EE4F8B580000000
  %5421 = fsub fast float %4718, %5417
  %5422 = fdiv fast float %5421, %5416
  %5423 = select i1 %5420, float %5422, float %5417
  %5424 = fcmp fast ogt float %5416, 0x3EE4F8B580000000
  %5425 = fsub fast float %4719, %5418
  %5426 = fdiv fast float %5425, %5416
  %5427 = select i1 %5424, float %5426, float %5418
  %5428 = fcmp fast ogt float %5416, 0x3EE4F8B580000000
  %5429 = fsub fast float %4720, %5419
  %5430 = fdiv fast float %5429, %5416
  %5431 = select i1 %5428, float %5430, float %5419
  %5432 = fmul fast float %5416, %4505
  %5433 = fmul fast float %5432, %5423
  %5434 = fmul fast float %5416, %4506
  %5435 = fmul fast float %5434, %5427
  %5436 = fmul fast float %5416, %4507
  %5437 = fmul fast float %5436, %5431
  %5438 = fadd fast float %5433, %5417
  %5439 = fadd fast float %5435, %5418
  %5440 = fadd fast float %5437, %5419
  br label %5441

; <label>:5441                                    ; preds = %5415, %4629
  %5442 = phi float [ %4636, %4629 ], [ %5438, %5415 ]
  %5443 = phi float [ %4637, %4629 ], [ %5439, %5415 ]
  %5444 = phi float [ %4638, %4629 ], [ %5440, %5415 ]
  %5445 = call float @dx.op.binary.f32(i32 35, float %4039, float %4509)  ; FMax(a,b)
  %5446 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5447 = extractvalue %dx.types.CBufRet.f32 %5446, 3
  %5448 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5449 = extractvalue %dx.types.CBufRet.f32 %5448, 3
  %5450 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5451 = extractvalue %dx.types.CBufRet.f32 %5450, 3
  %5452 = call float @dx.op.unary.f32(i32 7, float %4353)  ; Saturate(value)
  %5453 = fsub fast float %485, %5447
  %5454 = fsub fast float %486, %5449
  %5455 = fsub fast float %487, %5451
  %5456 = fmul fast float %5453, %5453
  %5457 = fmul fast float %5454, %5454
  %5458 = fadd fast float %5457, %5456
  %5459 = fmul fast float %5455, %5455
  %5460 = fadd fast float %5458, %5459
  %5461 = call float @dx.op.unary.f32(i32 24, float %5460)  ; Sqrt(value)
  %5462 = fadd fast float %5461, -1.000000e+01
  %5463 = fmul fast float %5462, 0x3FA99999A0000000
  %5464 = call float @dx.op.unary.f32(i32 7, float %5463)  ; Saturate(value)
  %5465 = fmul fast float %5464, 2.000000e+00
  %5466 = fsub fast float 3.000000e+00, %5465
  %5467 = fsub fast float %4354, %1143
  %5468 = fmul fast float %5464, %5464
  %5469 = fmul fast float %5468, %5467
  %5470 = fmul fast float %5469, %5466
  %5471 = fsub fast float 1.000000e+00, %4354
  %5472 = call float @dx.op.binary.f32(i32 35, float %5452, float %5471)  ; FMax(a,b)
  %5473 = fmul fast float %4355, %4355
  %5474 = fmul fast float %4356, %4356
  %5475 = fmul fast float %4357, %4357
  %5476 = fsub fast float %4355, %5473
  %5477 = fsub fast float %4356, %5474
  %5478 = fsub fast float %4357, %5475
  %5479 = fmul fast float %5472, %5476
  %5480 = fmul fast float %5472, %5477
  %5481 = fmul fast float %5472, %5478
  %5482 = fsub fast float 1.000000e+00, %1144
  %5483 = fmul fast float %5445, %5482
  %5484 = fsub fast float %5473, %4355
  %5485 = fadd fast float %5484, %5479
  %5486 = fsub fast float %5474, %4356
  %5487 = fadd fast float %5486, %5480
  %5488 = fsub fast float %5475, %4357
  %5489 = fadd fast float %5488, %5481
  %5490 = fmul fast float %5485, %5483
  %5491 = fmul fast float %5487, %5483
  %5492 = fmul fast float %5489, %5483
  %5493 = fadd fast float %5490, %4355
  %5494 = fadd fast float %5491, %4356
  %5495 = fadd fast float %5492, %4357
  %5496 = fsub fast float %1143, %4354
  %5497 = fadd fast float %5496, %5470
  %5498 = fmul fast float %5497, %5445
  %5499 = fadd fast float %5498, %4354
  %5500 = fmul fast float %5498, %5452
  %5501 = fsub fast float %5499, %5500
  %5502 = fmul fast float %4539, %1171
  %5503 = fmul fast float %4540, %1171
  %5504 = fmul fast float %4541, %1171
  %5505 = fadd fast float %5502, %762
  %5506 = fadd fast float %5503, %763
  %5507 = fadd fast float %5504, %764
  %5508 = call float @dx.op.dot3.f32(i32 55, float %5505, float %5506, float %5507, float %5505, float %5506, float %5507)  ; Dot3(ax,ay,az,bx,by,bz)
  %5509 = call float @dx.op.unary.f32(i32 25, float %5508)  ; Rsqrt(value)
  %5510 = fmul fast float %5509, %5505
  %5511 = fmul fast float %5509, %5506
  %5512 = fmul fast float %5509, %5507
  %5513 = call float @dx.op.dot3.f32(i32 55, float %5510, float %5511, float %5512, float %201, float %202, float %203)  ; Dot3(ax,ay,az,bx,by,bz)
  %5514 = call float @dx.op.unary.f32(i32 6, float %5513)  ; FAbs(value)
  %5515 = fsub fast float 1.000000e+00, %5514
  %5516 = call float @dx.op.unary.f32(i32 23, float %5515)  ; Log(value)
  %5517 = fmul fast float %5516, %1170
  %5518 = call float @dx.op.unary.f32(i32 21, float %5517)  ; Exp(value)
  %5519 = fmul fast float %5518, %1168
  %5520 = fsub fast float %5519, %1168
  %5521 = fmul fast float %5520, %1169
  %5522 = fadd fast float %5521, %1168
  %5523 = fcmp fast ogt float %1187, 0.000000e+00
  br i1 %5523, label %5524, label %5532

; <label>:5524                                    ; preds = %5441
  %5525 = fmul fast float %1187, 1.250000e-01
  %5526 = fdiv fast float %2061, %5525
  %5527 = call float @dx.op.unary.f32(i32 7, float %5526)  ; Saturate(value)
  %5528 = fmul fast float %5527, 2.000000e+00
  %5529 = fsub fast float 3.000000e+00, %5528
  %5530 = fmul fast float %5527, %5527
  %5531 = fmul fast float %5530, %5529
  br label %5532

; <label>:5532                                    ; preds = %5524, %5441
  %5533 = phi float [ %5531, %5524 ], [ 1.000000e+00, %5441 ]
  %5534 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %57, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %5535 = extractvalue %dx.types.CBufRet.i32 %5534, 1
  %5536 = add i32 %5535, 6
  %5537 = and i32 %5536, 31
  %5538 = uitofp i32 %5537 to float
  %5539 = fadd fast float %5538, %59
  %5540 = fadd fast float %5538, %60
  %5541 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %5542 = extractvalue %dx.types.CBufRet.f32 %5541, 0
  %5543 = udiv i32 %5535, 5
  %5544 = uitofp i32 %5543 to float
  %5545 = call float @dx.op.unary.f32(i32 27, float %5544)  ; Round_ni(value)
  %5546 = fadd fast float %5545, %59
  %5547 = udiv i32 %5535, 25
  %5548 = uitofp i32 %5547 to float
  %5549 = call float @dx.op.unary.f32(i32 27, float %5548)  ; Round_ni(value)
  %5550 = fadd fast float %5549, %60
  %5551 = fmul fast float %5540, 2.000000e+00
  %5552 = fmul fast float %5546, 3.125000e-02
  %5553 = fmul fast float %5550, 3.125000e-02
  %5554 = fadd fast float %1185, 4.000000e+00
  %5555 = fadd fast float %5539, %5551
  %5556 = call float @dx.op.unary.f32(i32 84, float %5552)  ; DerivCoarseY(value)
  %5557 = call float @dx.op.unary.f32(i32 84, float %5553)  ; DerivCoarseY(value)
  %5558 = call float @dx.op.unary.f32(i32 83, float %5552)  ; DerivCoarseX(value)
  %5559 = call float @dx.op.unary.f32(i32 83, float %5553)  ; DerivCoarseX(value)
  %5560 = fmul fast float %1547, %5558
  %5561 = fmul fast float %1547, %5559
  %5562 = fmul fast float %1550, %5556
  %5563 = fmul fast float %1550, %5557
  %5564 = icmp ne i32 %1292, -1
  %5565 = and i32 %4352, 65535
  %5566 = icmp eq i32 %1292, %5565
  %5567 = and i1 %5564, %5566
  br i1 %5567, label %5568, label %5586

; <label>:5568                                    ; preds = %5532
  %5569 = call float @dx.op.dot2.f32(i32 54, float %5560, float %5561, float %5560, float %5561)  ; Dot2(ax,ay,bx,by)
  %5570 = call float @dx.op.dot2.f32(i32 54, float %5562, float %5563, float %5562, float %5563)  ; Dot2(ax,ay,bx,by)
  %5571 = call float @dx.op.unary.f32(i32 24, float %5569)  ; Sqrt(value)
  %5572 = call float @dx.op.unary.f32(i32 24, float %5570)  ; Sqrt(value)
  %5573 = call float @dx.op.binary.f32(i32 35, float %5571, float %5572)  ; FMax(a,b)
  %5574 = call float @dx.op.binary.f32(i32 36, float %5571, float %5572)  ; FMin(a,b)
  %5575 = fdiv fast float %5573, %5574
  %5576 = call float @dx.op.unary.f32(i32 28, float %5575)  ; Round_pi(value)
  %5577 = call float @dx.op.binary.f32(i32 36, float %5576, float 4.000000e+00)  ; FMin(a,b)
  %5578 = fmul fast float %5573, 8.192000e+03
  %5579 = fdiv fast float %5578, %5577
  %5580 = call float @dx.op.unary.f32(i32 23, float %5579)  ; Log(value)
  %5581 = fptoui float %5580 to i32
  %5582 = shl i32 %5581, 20
  %5583 = and i32 %5582, 15728640
  %5584 = and i32 %4352, -15728641
  %5585 = or i32 %5583, %5584
  br label %5586

; <label>:5586                                    ; preds = %5568, %5532
  %5587 = phi i32 [ %5585, %5568 ], [ %4352, %5532 ]
  %5588 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %38, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %5589 = call %dx.types.ResRet.f32 @dx.op.sampleGrad.f32(i32 63, %dx.types.Handle %1396, %dx.types.Handle %5588, float %5552, float %5553, float undef, float undef, i32 0, i32 0, i32 undef, float %5560, float %5561, float undef, float %5562, float %5563, float undef, float undef)  ; SampleGrad(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,ddx0,ddx1,ddx2,ddy0,ddy1,ddy2,clamp)
  %5590 = extractvalue %dx.types.ResRet.f32 %5589, 0
  %5591 = fadd fast float %5554, %5542
  %5592 = fdiv fast float %5555, %5591
  %5593 = fsub fast float -0.000000e+00, %5592
  %5594 = fcmp fast oge float %5592, %5593
  %5595 = call float @dx.op.unary.f32(i32 6, float %5592)  ; FAbs(value)
  %5596 = call float @dx.op.unary.f32(i32 22, float %5595)  ; Frc(value)
  %5597 = fsub fast float -0.000000e+00, %5596
  %5598 = select i1 %5594, float %5596, float %5597
  %5599 = fmul fast float %5598, %5591
  %5600 = fadd fast float %5599, %5590
  %5601 = fadd fast float %5591, 1.000000e+00
  %5602 = fdiv fast float %5600, %5601
  %5603 = fcmp fast oeq float %4040, 1.000000e+00
  br i1 %5603, label %5604, label %5628

; <label>:5604                                    ; preds = %5586
  %5605 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5606 = extractvalue %dx.types.CBufRet.f32 %5605, 0
  %5607 = extractvalue %dx.types.CBufRet.f32 %5605, 1
  %5608 = extractvalue %dx.types.CBufRet.f32 %5605, 2
  %5609 = extractvalue %dx.types.CBufRet.f32 %5605, 3
  %5610 = extractvalue %dx.types.CBufRet.f32 %2595, 0
  %5611 = fmul fast float %4600, %59
  %5612 = fadd fast float %5611, -5.000000e-01
  %5613 = fmul fast float %5612, %5612
  %5614 = fmul fast float %5613, %5610
  %5615 = fsub fast float %5606, %5614
  %5616 = fsub fast float %5607, %5614
  %5617 = fcmp fast ugt float %776, %5615
  br i1 %5617, label %5618, label %5628

; <label>:5618                                    ; preds = %5604
  %5619 = fcmp fast olt float %776, %5616
  br i1 %5619, label %5620, label %5628

; <label>:5620                                    ; preds = %5618
  %5621 = fsub fast float %776, %5616
  %5622 = fsub fast float %5606, %5607
  %5623 = fdiv fast float %5621, %5622
  %5624 = fsub fast float %5608, %5609
  %5625 = fmul fast float %5623, %5624
  %5626 = fadd fast float %5625, %5609
  %5627 = fmul fast float %5626, %4041
  br label %5628

; <label>:5628                                    ; preds = %5620, %5618, %5604, %5586
  %5629 = phi float [ %4041, %5586 ], [ %5627, %5620 ], [ %4041, %5618 ], [ 0.000000e+00, %5604 ]
  %5630 = fmul fast float %5522, 2.000000e+00
  %5631 = fmul fast float %5630, %5602
  %5632 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %5633 = extractvalue %dx.types.CBufRet.f32 %5632, 0
  %5634 = extractvalue %dx.types.CBufRet.f32 %5632, 1
  %5635 = extractvalue %dx.types.CBufRet.f32 %5632, 2
  %5636 = extractvalue %dx.types.CBufRet.f32 %5632, 3
  %5637 = fmul fast float %4623, %5629
  %5638 = fcmp oeq float %5633, 0.000000e+00
  br i1 %5638, label %5649, label %5639

; <label>:5639                                    ; preds = %5628
  %5640 = fsub fast float 0x3FCBE76C80000000, %5493
  %5641 = fsub fast float 0x3FCBE76C80000000, %5494
  %5642 = fsub fast float 0x3FCBE76C80000000, %5495
  %5643 = fmul fast float %5633, %5640
  %5644 = fmul fast float %5633, %5641
  %5645 = fmul fast float %5633, %5642
  %5646 = fadd fast float %5643, %5493
  %5647 = fadd fast float %5644, %5494
  %5648 = fadd fast float %5645, %5495
  br label %5649

; <label>:5649                                    ; preds = %5639, %5628
  %5650 = phi float [ %5646, %5639 ], [ %5493, %5628 ]
  %5651 = phi float [ %5647, %5639 ], [ %5494, %5628 ]
  %5652 = phi float [ %5648, %5639 ], [ %5495, %5628 ]
  %5653 = fcmp oeq float %5634, 0.000000e+00
  br i1 %5653, label %5659, label %5654

; <label>:5654                                    ; preds = %5649
  %5655 = fadd fast float %5634, 1.000000e+00
  %5656 = fmul fast float %5650, %5655
  %5657 = fmul fast float %5651, %5655
  %5658 = fmul fast float %5652, %5655
  br label %5659

; <label>:5659                                    ; preds = %5654, %5649
  %5660 = phi float [ %5656, %5654 ], [ %5650, %5649 ]
  %5661 = phi float [ %5657, %5654 ], [ %5651, %5649 ]
  %5662 = phi float [ %5658, %5654 ], [ %5652, %5649 ]
  %5663 = fcmp oeq float %5635, 0.000000e+00
  br i1 %5663, label %5675, label %5664

; <label>:5664                                    ; preds = %5659
  %5665 = fadd fast float %5635, 1.000000e+00
  %5666 = call float @dx.op.unary.f32(i32 23, float %5660)  ; Log(value)
  %5667 = call float @dx.op.unary.f32(i32 23, float %5661)  ; Log(value)
  %5668 = call float @dx.op.unary.f32(i32 23, float %5662)  ; Log(value)
  %5669 = fmul fast float %5666, %5665
  %5670 = fmul fast float %5667, %5665
  %5671 = fmul fast float %5668, %5665
  %5672 = call float @dx.op.unary.f32(i32 21, float %5669)  ; Exp(value)
  %5673 = call float @dx.op.unary.f32(i32 21, float %5670)  ; Exp(value)
  %5674 = call float @dx.op.unary.f32(i32 21, float %5671)  ; Exp(value)
  br label %5675

; <label>:5675                                    ; preds = %5664, %5659
  %5676 = phi float [ %5672, %5664 ], [ %5660, %5659 ]
  %5677 = phi float [ %5673, %5664 ], [ %5661, %5659 ]
  %5678 = phi float [ %5674, %5664 ], [ %5662, %5659 ]
  %5679 = fcmp oeq float %5636, 0.000000e+00
  br i1 %5679, label %5745, label %5680

; <label>:5680                                    ; preds = %5675
  %5681 = call float @dx.op.binary.f32(i32 35, float %5677, float %5678)  ; FMax(a,b)
  %5682 = call float @dx.op.binary.f32(i32 35, float %5676, float %5681)  ; FMax(a,b)
  %5683 = call float @dx.op.binary.f32(i32 36, float %5677, float %5678)  ; FMin(a,b)
  %5684 = call float @dx.op.binary.f32(i32 36, float %5676, float %5683)  ; FMin(a,b)
  %5685 = fsub fast float %5682, %5684
  %5686 = fadd fast float %5685, 0x3EB0C6F7A0000000
  %5687 = fcmp fast une float %5682, 0.000000e+00
  %5688 = fdiv fast float %5686, %5682
  %5689 = select i1 %5687, float %5688, float 0.000000e+00
  %5690 = fcmp fast oeq float %5676, %5682
  br i1 %5690, label %5691, label %5694

; <label>:5691                                    ; preds = %5680
  %5692 = fsub fast float %5677, %5678
  %5693 = fdiv fast float %5692, %5686
  br label %5704

; <label>:5694                                    ; preds = %5680
  %5695 = fcmp fast oeq float %5677, %5682
  br i1 %5695, label %5696, label %5700

; <label>:5696                                    ; preds = %5694
  %5697 = fsub fast float %5678, %5676
  %5698 = fdiv fast float %5697, %5686
  %5699 = fadd fast float %5698, 2.000000e+00
  br label %5704

; <label>:5700                                    ; preds = %5694
  %5701 = fsub fast float %5676, %5677
  %5702 = fdiv fast float %5701, %5686
  %5703 = fadd fast float %5702, 4.000000e+00
  br label %5704

; <label>:5704                                    ; preds = %5700, %5696, %5691
  %5705 = phi float [ %5693, %5691 ], [ %5699, %5696 ], [ %5703, %5700 ]
  %5706 = fmul fast float %5705, 0x3FC5555560000000
  %5707 = call float @dx.op.unary.f32(i32 22, float %5706)  ; Frc(value)
  %5708 = fadd fast float %5636, 1.000000e+00
  %5709 = fmul fast float %5689, %5708
  %5710 = fadd fast float %5707, 0x3FE5555560000000
  %5711 = fadd fast float %5707, 0x3FD5555560000000
  %5712 = call float @dx.op.unary.f32(i32 22, float %5707)  ; Frc(value)
  %5713 = call float @dx.op.unary.f32(i32 22, float %5710)  ; Frc(value)
  %5714 = call float @dx.op.unary.f32(i32 22, float %5711)  ; Frc(value)
  %5715 = fmul fast float %5712, 2.000000e+00
  %5716 = fmul fast float %5713, 2.000000e+00
  %5717 = fmul fast float %5714, 2.000000e+00
  %5718 = fadd fast float %5715, -1.000000e+00
  %5719 = fadd fast float %5716, -1.000000e+00
  %5720 = fadd fast float %5717, -1.000000e+00
  %5721 = call float @dx.op.unary.f32(i32 6, float %5718)  ; FAbs(value)
  %5722 = call float @dx.op.unary.f32(i32 6, float %5719)  ; FAbs(value)
  %5723 = call float @dx.op.unary.f32(i32 6, float %5720)  ; FAbs(value)
  %5724 = fmul fast float %5721, 3.000000e+00
  %5725 = fmul fast float %5722, 3.000000e+00
  %5726 = fmul fast float %5723, 3.000000e+00
  %5727 = fadd fast float %5724, -1.000000e+00
  %5728 = fadd fast float %5725, -1.000000e+00
  %5729 = fadd fast float %5726, -1.000000e+00
  %5730 = call float @dx.op.unary.f32(i32 7, float %5727)  ; Saturate(value)
  %5731 = call float @dx.op.unary.f32(i32 7, float %5728)  ; Saturate(value)
  %5732 = call float @dx.op.unary.f32(i32 7, float %5729)  ; Saturate(value)
  %5733 = fadd fast float %5730, -1.000000e+00
  %5734 = fadd fast float %5731, -1.000000e+00
  %5735 = fadd fast float %5732, -1.000000e+00
  %5736 = fmul fast float %5733, %5709
  %5737 = fmul fast float %5734, %5709
  %5738 = fmul fast float %5735, %5709
  %5739 = fadd fast float %5736, 1.000000e+00
  %5740 = fadd fast float %5737, 1.000000e+00
  %5741 = fadd fast float %5738, 1.000000e+00
  %5742 = fmul fast float %5739, %5682
  %5743 = fmul fast float %5740, %5682
  %5744 = fmul fast float %5741, %5682
  br label %5745

; <label>:5745                                    ; preds = %5704, %5675
  %5746 = phi float [ %5742, %5704 ], [ %5676, %5675 ]
  %5747 = phi float [ %5743, %5704 ], [ %5677, %5675 ]
  %5748 = phi float [ %5744, %5704 ], [ %5678, %5675 ]
  %5749 = fmul fast float %2904, %1151
  %5750 = fcmp fast une float %1191, 0.000000e+00
  br i1 %5750, label %5751, label %5766

; <label>:5751                                    ; preds = %5745
  %5752 = fmul fast float %5501, 0x3FCD70A380000000
  %5753 = fsub fast float 0x3FE8F5C280000000, %5752
  %5754 = fdiv fast float %5746, %5753
  %5755 = fdiv fast float %5747, %5753
  %5756 = fdiv fast float %5748, %5753
  %5757 = fsub fast float %5754, %5746
  %5758 = fsub fast float %5755, %5747
  %5759 = fsub fast float %5756, %5748
  %5760 = fmul fast float %5757, %5631
  %5761 = fmul fast float %5758, %5631
  %5762 = fmul fast float %5759, %5631
  %5763 = fadd fast float %5760, %5746
  %5764 = fadd fast float %5761, %5747
  %5765 = fadd fast float %5762, %5748
  br label %5766

; <label>:5766                                    ; preds = %5751, %5745
  %5767 = phi float [ %5763, %5751 ], [ %5746, %5745 ]
  %5768 = phi float [ %5764, %5751 ], [ %5747, %5745 ]
  %5769 = phi float [ %5765, %5751 ], [ %5748, %5745 ]
  %5770 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %24, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %5771 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %5770, i32 0, i32 %4520, i32 %4521, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %5772 = extractvalue %dx.types.ResRet.f32 %5771, 0
  %5773 = extractvalue %dx.types.ResRet.f32 %5771, 1
  %5774 = fmul fast float %5772, 2.000000e+00
  %5775 = fmul fast float %5773, 2.000000e+00
  %5776 = fadd fast float %5774, -1.000000e+00
  %5777 = fadd fast float %5775, -1.000000e+00
  %5778 = call float @dx.op.unary.f32(i32 6, float %5776)  ; FAbs(value)
  %5779 = fsub fast float 1.000000e+00, %5778
  %5780 = call float @dx.op.unary.f32(i32 6, float %5777)  ; FAbs(value)
  %5781 = fsub fast float %5779, %5780
  %5782 = fcmp fast olt float %5781, 0.000000e+00
  br i1 %5782, label %5783, label %5791

; <label>:5783                                    ; preds = %5766
  %5784 = fsub fast float 1.000000e+00, %5780
  %5785 = fcmp fast oge float %5776, 0.000000e+00
  %5786 = fsub fast float -0.000000e+00, %5784
  %5787 = select i1 %5785, float %5784, float %5786
  %5788 = fcmp fast oge float %5777, 0.000000e+00
  %5789 = fsub fast float -0.000000e+00, %5779
  %5790 = select i1 %5788, float %5779, float %5789
  br label %5791

; <label>:5791                                    ; preds = %5783, %5766
  %5792 = phi float [ %5787, %5783 ], [ %5776, %5766 ]
  %5793 = phi float [ %5790, %5783 ], [ %5777, %5766 ]
  %5794 = call float @dx.op.dot3.f32(i32 55, float %5792, float %5793, float %5781, float %5792, float %5793, float %5781)  ; Dot3(ax,ay,az,bx,by,bz)
  %5795 = call float @dx.op.unary.f32(i32 25, float %5794)  ; Rsqrt(value)
  %5796 = fmul fast float %5795, %5792
  %5797 = fmul fast float %5795, %5793
  %5798 = fmul fast float %5795, %5781
  %5799 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %5800 = extractvalue %dx.types.CBufRet.f32 %5799, 0
  %5801 = extractvalue %dx.types.CBufRet.f32 %5799, 1
  %5802 = extractvalue %dx.types.CBufRet.f32 %5799, 2
  %5803 = fmul fast float %4573, %5796
  %5804 = call float @dx.op.tertiary.f32(i32 46, float %5797, float %4575, float %5803)  ; FMad(a,b,c)
  %5805 = call float @dx.op.tertiary.f32(i32 46, float %5798, float %5800, float %5804)  ; FMad(a,b,c)
  %5806 = fmul fast float %4576, %5796
  %5807 = call float @dx.op.tertiary.f32(i32 46, float %5797, float %4577, float %5806)  ; FMad(a,b,c)
  %5808 = call float @dx.op.tertiary.f32(i32 46, float %5798, float %5801, float %5807)  ; FMad(a,b,c)
  %5809 = fmul fast float %4578, %5796
  %5810 = call float @dx.op.tertiary.f32(i32 46, float %5797, float %4579, float %5809)  ; FMad(a,b,c)
  %5811 = call float @dx.op.tertiary.f32(i32 46, float %5798, float %5802, float %5810)  ; FMad(a,b,c)
  %5812 = fadd fast float %1174, -1.000000e+00
  %5813 = call float @dx.op.unary.f32(i32 7, float %1174)  ; Saturate(value)
  %5814 = fmul fast float %5812, 0x3FC24924A0000000
  %5815 = fadd fast float %5814, -1.000000e+00
  %5816 = fmul fast float %5813, %5815
  %5817 = fadd fast float %5816, 1.000000e+00
  %5818 = fmul fast float %4622, %4622
  %5819 = fmul fast float %5818, 0x3FA47AE140000000
  %5820 = call float @dx.op.dot3.f32(i32 55, float %201, float %202, float %203, float %5805, float %5808, float %5811)  ; Dot3(ax,ay,az,bx,by,bz)
  %5821 = fmul fast float %5820, 2.000000e+00
  %5822 = fmul fast float %5821, %5805
  %5823 = fmul fast float %5821, %5808
  %5824 = fmul fast float %5821, %5811
  %5825 = fsub fast float %201, %5822
  %5826 = fsub fast float %202, %5823
  %5827 = fsub fast float %203, %5824
  %5828 = call float @dx.op.dot3.f32(i32 55, float %5825, float %5826, float %5827, float %762, float %763, float %764)  ; Dot3(ax,ay,az,bx,by,bz)
  %5829 = fmul fast float %5828, %1189
  %5830 = fadd fast float %5829, 1.000000e+00
  %5831 = call float @dx.op.unary.f32(i32 7, float %5830)  ; Saturate(value)
  %5832 = fmul fast float %5831, %5831
  %5833 = fmul fast float %5832, %5533
  %5834 = call float @dx.op.unary.f32(i32 7, float %5767)  ; Saturate(value)
  %5835 = call float @dx.op.unary.f32(i32 7, float %5768)  ; Saturate(value)
  %5836 = call float @dx.op.unary.f32(i32 7, float %5769)  ; Saturate(value)
  %5837 = call float @dx.op.binary.f32(i32 35, float 0x3F847AE140000000, float %5501)  ; FMax(a,b)
  %5838 = call float @dx.op.unary.f32(i32 7, float %5837)  ; Saturate(value)
  %5839 = call float @dx.op.binary.f32(i32 35, float %5819, float %4353)  ; FMax(a,b)
  %5840 = call float @dx.op.unary.f32(i32 7, float %5839)  ; Saturate(value)
  %5841 = call float @dx.op.unary.f32(i32 7, float %3637)  ; Saturate(value)
  %5842 = call float @dx.op.binary.f32(i32 36, float 0x3FB47AE140000000, float %5840)  ; FMin(a,b)
  %5843 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5442)  ; FMax(a,b)
  %5844 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5443)  ; FMax(a,b)
  %5845 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %5444)  ; FMax(a,b)
  %5846 = call float @dx.op.unary.f32(i32 7, float %5631)  ; Saturate(value)
  %5847 = and i32 %5587, 15728640
  %5848 = icmp eq i32 %5847, 15728640
  br i1 %5848, label %5866, label %5849

; <label>:5849                                    ; preds = %5791
  %5850 = call float @dx.op.unary.f32(i32 6, float %776)  ; FAbs(value)
  %5851 = fmul fast float %5850, 0x3F7B4E81C0000000
  %5852 = fadd fast float %5851, 1.000000e+00
  %5853 = call float @dx.op.unary.f32(i32 23, float %5852)  ; Log(value)
  %5854 = call float @dx.op.unary.f32(i32 7, float %5853)  ; Saturate(value)
  %5855 = fmul fast float %5854, 1.500000e+01
  %5856 = fptoui float %5855 to i32
  %5857 = shl i32 %5856, 16
  %5858 = and i32 %5857, 983040
  %5859 = or i32 %5858, %5847
  %5860 = lshr exact i32 %5859, 16
  %5861 = and i32 %5860, 255
  %5862 = shl i32 %5587, 2
  %5863 = and i32 %5862, 262140
  %5864 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %1, %dx.types.ResourceProperties { i32 4107, i32 0 })  ; AnnotateHandle(res,props)  resource: RWByteAddressBuffer
  %5865 = call i32 @dx.op.atomicBinOp.i32(i32 78, %dx.types.Handle %5864, i32 6, i32 %5863, i32 undef, i32 undef, i32 %5861)  ; AtomicBinOp(handle,atomicOp,offset0,offset1,offset2,newValue)
  br label %5866

; <label>:5866                                    ; preds = %5849, %5791
  %5867 = fcmp fast ogt float %5841, 0.000000e+00
  %5868 = fcmp fast ogt float %5637, 0.000000e+00
  %5869 = and i1 %5868, %5867
  br i1 %5869, label %5870, label %6125

; <label>:5870                                    ; preds = %5866
  %5871 = fmul fast float %5842, 1.250000e+02
  %5872 = fadd fast float %5871, -2.500000e-01
  %5873 = call float @dx.op.unary.f32(i32 7, float %5872)  ; Saturate(value)
  %5874 = fsub fast float 1.000000e+00, %5840
  %5875 = fptrunc float %5840 to half
  %5876 = fptrunc float %5842 to half
  %5877 = fptrunc float %5834 to half
  %5878 = fptrunc float %5835 to half
  %5879 = fptrunc float %5836 to half
  %5880 = fsub fast half %5877, %5876
  %5881 = fsub fast half %5878, %5876
  %5882 = fsub fast half %5879, %5876
  %5883 = fmul fast half %5880, %5875
  %5884 = fmul fast half %5881, %5875
  %5885 = fmul fast half %5882, %5875
  %5886 = fadd fast half %5883, %5876
  %5887 = fadd fast half %5884, %5876
  %5888 = fadd fast half %5885, %5876
  %5889 = fpext half %5886 to float
  %5890 = fpext half %5887 to float
  %5891 = fpext half %5888 to float
  %5892 = fcmp fast oeq float %5749, 0.000000e+00
  br i1 %5892, label %6019, label %5893

; <label>:5893                                    ; preds = %5870
  %5894 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %5895 = extractvalue %dx.types.CBufRet.f32 %5894, 3
  %5896 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %5897 = extractvalue %dx.types.CBufRet.f32 %5896, 3
  %5898 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %5899 = extractvalue %dx.types.CBufRet.f32 %5898, 3
  %5900 = fsub fast float %5895, %485
  %5901 = fsub fast float %5897, %486
  %5902 = fsub fast float %5899, %487
  %5903 = call float @dx.op.dot3.f32(i32 55, float %5900, float %5901, float %5902, float %5900, float %5901, float %5902)  ; Dot3(ax,ay,az,bx,by,bz)
  %5904 = call float @dx.op.unary.f32(i32 25, float %5903)  ; Rsqrt(value)
  %5905 = fmul fast float %5904, %5900
  %5906 = fmul fast float %5904, %5901
  %5907 = fmul fast float %5902, %5904
  %5908 = call float @dx.op.dot3.f32(i32 55, float %5905, float %5906, float %5907, float %5805, float %5808, float %5811)  ; Dot3(ax,ay,az,bx,by,bz)
  %5909 = call float @dx.op.binary.f32(i32 35, float %5908, float 0.000000e+00)  ; FMax(a,b)
  %5910 = call float @dx.op.binary.f32(i32 36, float %5909, float 1.000000e+00)  ; FMin(a,b)
  %5911 = call float @dx.op.binary.f32(i32 35, float %5840, float %5842)  ; FMax(a,b)
  %5912 = fmul fast float %5911, 1.000000e+01
  %5913 = fadd fast float %5912, 1.000000e+00
  %5914 = fdiv fast float 1.000000e+00, %1152
  %5915 = fmul fast float %5914, %5914
  %5916 = fmul fast float %5910, %5910
  %5917 = fsub fast float 1.000000e+00, %5916
  %5918 = fmul fast float %5915, %5917
  %5919 = fsub fast float 1.000000e+00, %5918
  %5920 = call float @dx.op.unary.f32(i32 6, float %5919)  ; FAbs(value)
  %5921 = call float @dx.op.unary.f32(i32 24, float %5920)  ; Sqrt(value)
  %5922 = fmul fast float %1152, 2.000000e+00
  %5923 = fmul fast float %5922, %5749
  %5924 = fmul fast float %5923, %5921
  %5925 = fcmp fast ogt float %5913, %1152
  %5926 = select i1 %5925, float 0x400921FB60000000, float 0.000000e+00
  %5927 = fmul fast float %5924, 0x401921FB60000000
  %5928 = fmul fast float %5924, 0x3F85A18C40000000
  %5929 = fmul fast float %5924, 0x3F871A1340000000
  %5930 = fmul fast float %5924, 0x3F8C6AE8A0000000
  %5931 = fadd fast float %5928, %5926
  %5932 = fadd fast float %5929, %5926
  %5933 = fadd fast float %5930, %5926
  %5934 = call float @dx.op.unary.f32(i32 12, float %5931)  ; Cos(value)
  %5935 = call float @dx.op.unary.f32(i32 12, float %5932)  ; Cos(value)
  %5936 = call float @dx.op.unary.f32(i32 12, float %5933)  ; Cos(value)
  %5937 = fmul fast float %5934, 0x3FEB1741E0000000
  %5938 = fmul fast float %5924, 0xBE650FC560000000
  %5939 = fmul fast float %5938, %5927
  %5940 = fmul fast float %5924, 0xBE76A40C40000000
  %5941 = fmul fast float %5940, %5927
  %5942 = fmul fast float %5924, 0xBE7016D420000000
  %5943 = fmul fast float %5942, %5927
  %5944 = call float @dx.op.unary.f32(i32 21, float %5939)  ; Exp(value)
  %5945 = call float @dx.op.unary.f32(i32 21, float %5941)  ; Exp(value)
  %5946 = call float @dx.op.unary.f32(i32 21, float %5943)  ; Exp(value)
  %5947 = fmul fast float %5937, %5944
  %5948 = fmul fast float %5924, 0x3F8CD2AD00000000
  %5949 = fadd fast float %5948, %5926
  %5950 = call float @dx.op.unary.f32(i32 12, float %5949)  ; Cos(value)
  %5951 = fmul fast float %5950, 0x3FC3B1AF40000000
  %5952 = fmul fast float %5924, 0xBE66097040000000
  %5953 = fmul fast float %5952, %5927
  %5954 = call float @dx.op.unary.f32(i32 21, float %5953)  ; Exp(value)
  %5955 = fmul fast float %5951, %5954
  %5956 = fadd fast float %5955, %5947
  %5957 = fmul fast float %5956, 0x3FC5555820000000
  %5958 = fmul fast float %5935, 0x3FC55661C0000000
  %5959 = fmul fast float %5958, %5945
  %5960 = fmul fast float %5936, 0x3FC55B7600000000
  %5961 = fmul fast float %5960, %5946
  %5962 = fsub fast float 0x3FE5555600000000, %5957
  %5963 = fsub fast float 0x3FE5555600000000, %5959
  %5964 = fsub fast float 0x3FE5555600000000, %5961
  %5965 = fsub fast float %5962, %5957
  %5966 = fsub fast float %5963, %5959
  %5967 = fsub fast float %5964, %5961
  %5968 = fmul fast float %5926, 2.000000e+00
  %5969 = fmul fast float %5924, 0x402921FB60000000
  %5970 = fmul fast float %5924, 0x3F95A18C40000000
  %5971 = fmul fast float %5924, 0x3F971A1340000000
  %5972 = fmul fast float %5924, 0x3F9C6AE8A0000000
  %5973 = fadd fast float %5970, %5968
  %5974 = fadd fast float %5971, %5968
  %5975 = fadd fast float %5972, %5968
  %5976 = call float @dx.op.unary.f32(i32 12, float %5973)  ; Cos(value)
  %5977 = call float @dx.op.unary.f32(i32 12, float %5974)  ; Cos(value)
  %5978 = call float @dx.op.unary.f32(i32 12, float %5975)  ; Cos(value)
  %5979 = fmul fast float %5976, 0x3FEB1741E0000000
  %5980 = fmul fast float %5924, 0xBE750FC560000000
  %5981 = fmul fast float %5980, %5969
  %5982 = fmul fast float %5924, 0xBE86A40C40000000
  %5983 = fmul fast float %5982, %5969
  %5984 = fmul fast float %5924, 0xBE8016D420000000
  %5985 = fmul fast float %5984, %5969
  %5986 = call float @dx.op.unary.f32(i32 21, float %5981)  ; Exp(value)
  %5987 = call float @dx.op.unary.f32(i32 21, float %5983)  ; Exp(value)
  %5988 = call float @dx.op.unary.f32(i32 21, float %5985)  ; Exp(value)
  %5989 = fmul fast float %5979, %5986
  %5990 = fmul fast float %5924, 0x3F9CD2AD00000000
  %5991 = fadd fast float %5990, %5968
  %5992 = call float @dx.op.unary.f32(i32 12, float %5991)  ; Cos(value)
  %5993 = fmul fast float %5992, 0x3FC3B1AF40000000
  %5994 = fmul fast float %5924, 0xBE76097040000000
  %5995 = fmul fast float %5994, %5969
  %5996 = call float @dx.op.unary.f32(i32 21, float %5995)  ; Exp(value)
  %5997 = fmul fast float %5993, %5996
  %5998 = fadd fast float %5997, %5989
  %5999 = fmul fast float %5998, 0x3FB55554C0000000
  %6000 = fmul fast float %5977, 0x3FB5565E60000000
  %6001 = fmul fast float %6000, %5987
  %6002 = fmul fast float %5978, 0x3FB55B72A0000000
  %6003 = fmul fast float %6002, %5988
  %6004 = fsub fast float %5965, %5999
  %6005 = fsub fast float %5966, %6001
  %6006 = fsub fast float %5967, %6003
  %6007 = fsub fast float %6004, %5999
  %6008 = fsub fast float %6005, %6001
  %6009 = fsub fast float %6006, %6003
  %6010 = fmul fast float %6007, 0x4002F72420000000
  %6011 = call float @dx.op.tertiary.f32(i32 46, float %6008, float 0xBFECCD21C0000000, float %6010)  ; FMad(a,b,c)
  %6012 = call float @dx.op.tertiary.f32(i32 46, float %6009, float 0xBFDE1EDD40000000, float %6011)  ; FMad(a,b,c)
  %6013 = fmul fast float %6007, 0xBFE071BF00000000
  %6014 = call float @dx.op.tertiary.f32(i32 46, float %6008, float 0x3FF6CE0B20000000, float %6013)  ; FMad(a,b,c)
  %6015 = call float @dx.op.tertiary.f32(i32 46, float %6009, float 0x3FB6AD4540000000, float %6014)  ; FMad(a,b,c)
  %6016 = fmul fast float %6007, 0x3F75B390C0000000
  %6017 = call float @dx.op.tertiary.f32(i32 46, float %6008, float 0xBF8E185C20000000, float %6016)  ; FMad(a,b,c)
  %6018 = call float @dx.op.tertiary.f32(i32 46, float %6009, float 0x3FF0267D40000000, float %6017)  ; FMad(a,b,c)
  br label %6019

; <label>:6019                                    ; preds = %5893, %5870
  %6020 = phi float [ %6012, %5893 ], [ 1.000000e+00, %5870 ]
  %6021 = phi float [ %6015, %5893 ], [ 1.000000e+00, %5870 ]
  %6022 = phi float [ %6018, %5893 ], [ 1.000000e+00, %5870 ]
  %6023 = fmul fast float %6020, %5889
  %6024 = fmul fast float %6021, %5890
  %6025 = fmul fast float %6022, %5891
  %6026 = call float @dx.op.binary.f32(i32 36, float %5833, float %5873)  ; FMin(a,b)
  %6027 = call float @dx.op.dot3.f32(i32 55, float %5805, float %5808, float %5811, float %4511, float %4512, float %4513)  ; Dot3(ax,ay,az,bx,by,bz)
  %6028 = call float @dx.op.unary.f32(i32 7, float %6027)  ; Saturate(value)
  %6029 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %49, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6030 = extractvalue %dx.types.CBufRet.i32 %6029, 0
  %6031 = icmp eq i32 %6030, 0
  br i1 %6031, label %6063, label %6032

; <label>:6032                                    ; preds = %6019
  %6033 = extractvalue %dx.types.CBufRet.i32 %6029, 1
  %6034 = icmp eq i32 %6033, 0
  br i1 %6034, label %6042, label %6035

; <label>:6035                                    ; preds = %6032
  %6036 = uitofp i32 %777 to float
  %6037 = uitofp i32 %778 to float
  %6038 = fmul fast float %6036, 5.000000e-01
  %6039 = fmul fast float %6037, 5.000000e-01
  %6040 = fptoui float %6038 to i32
  %6041 = fptoui float %6039 to i32
  br label %6042

; <label>:6042                                    ; preds = %6035, %6032
  %6043 = phi i32 [ %6040, %6035 ], [ %777, %6032 ]
  %6044 = phi i32 [ %6041, %6035 ], [ %778, %6032 ]
  %6045 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %10, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6046 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6045, i32 0, i32 %6043, i32 %6044, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6047 = extractvalue %dx.types.ResRet.f32 %6046, 0
  %6048 = extractvalue %dx.types.ResRet.f32 %6046, 1
  %6049 = extractvalue %dx.types.ResRet.f32 %6046, 2
  %6050 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %9, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6051 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6050, i32 0, i32 %6043, i32 %6044, i32 undef, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6052 = extractvalue %dx.types.ResRet.f32 %6051, 0
  %6053 = extractvalue %dx.types.ResRet.f32 %6051, 1
  %6054 = extractvalue %dx.types.ResRet.f32 %6051, 2
  %6055 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %6056 = extractvalue %dx.types.CBufRet.f32 %6055, 1
  %6057 = fmul fast float %6056, %6047
  %6058 = fmul fast float %6056, %6048
  %6059 = fmul fast float %6056, %6049
  %6060 = fmul fast float %6056, %6052
  %6061 = fmul fast float %6056, %6053
  %6062 = fmul fast float %6056, %6054
  br label %6063

; <label>:6063                                    ; preds = %6042, %6019
  %6064 = phi float [ %6060, %6042 ], [ 0.000000e+00, %6019 ]
  %6065 = phi float [ %6061, %6042 ], [ 0.000000e+00, %6019 ]
  %6066 = phi float [ %6062, %6042 ], [ 0.000000e+00, %6019 ]
  %6067 = phi float [ %6057, %6042 ], [ 0.000000e+00, %6019 ]
  %6068 = phi float [ %6058, %6042 ], [ 0.000000e+00, %6019 ]
  %6069 = phi float [ %6059, %6042 ], [ 0.000000e+00, %6019 ]
  %6070 = fmul fast float %5834, %5874
  %6071 = fmul fast float %6070, %5841
  %6072 = fmul fast float %6071, %6067
  %6073 = fmul fast float %5835, %5874
  %6074 = fmul fast float %6073, %5841
  %6075 = fmul fast float %6074, %6068
  %6076 = fmul fast float %5836, %5874
  %6077 = fmul fast float %6076, %5841
  %6078 = fmul fast float %6077, %6069
  %6079 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6080 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6081 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6079, %dx.types.Handle %6080, float %6028, float %5838, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6082 = extractvalue %dx.types.ResRet.f32 %6081, 0
  %6083 = extractvalue %dx.types.ResRet.f32 %6081, 1
  %6084 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %6085 = extractvalue %dx.types.CBufRet.f32 %6084, 1
  %6086 = extractvalue %dx.types.CBufRet.f32 %6084, 2
  %6087 = fmul fast float %6082, %6023
  %6088 = fmul fast float %6082, %6024
  %6089 = fmul fast float %6082, %6025
  %6090 = call float @dx.op.dot3.f32(i32 55, float %6023, float %6024, float %6025, float 0x3FD51EB860000000, float 0x3FD51EB860000000, float 0x3FD51EB860000000)  ; Dot3(ax,ay,az,bx,by,bz)
  %6091 = fmul fast float %6090, 5.000000e+01
  %6092 = call float @dx.op.unary.f32(i32 7, float %6091)  ; Saturate(value)
  %6093 = fmul fast float %6092, %6083
  %6094 = fadd fast float %6085, %6087
  %6095 = fadd fast float %6094, %6093
  %6096 = fadd fast float %6085, %6088
  %6097 = fadd fast float %6096, %6093
  %6098 = fadd fast float %6085, %6089
  %6099 = fadd fast float %6098, %6093
  %6100 = call float @dx.op.unary.f32(i32 7, float %6095)  ; Saturate(value)
  %6101 = call float @dx.op.unary.f32(i32 7, float %6097)  ; Saturate(value)
  %6102 = call float @dx.op.unary.f32(i32 7, float %6099)  ; Saturate(value)
  %6103 = fadd fast float %6082, %6083
  %6104 = fdiv fast float 1.000000e+00, %6103
  %6105 = fadd fast float %6104, -1.000000e+00
  %6106 = fmul fast float %6105, %6023
  %6107 = fmul fast float %6105, %6024
  %6108 = fmul fast float %6105, %6025
  %6109 = fadd fast float %6106, 1.000000e+00
  %6110 = fadd fast float %6107, 1.000000e+00
  %6111 = fadd fast float %6108, 1.000000e+00
  %6112 = fmul fast float %5841, %6026
  %6113 = fmul fast float %6112, %6064
  %6114 = fmul fast float %6113, %6086
  %6115 = fmul fast float %6114, %6100
  %6116 = fmul fast float %6115, %6109
  %6117 = fmul fast float %6112, %6065
  %6118 = fmul fast float %6117, %6086
  %6119 = fmul fast float %6118, %6101
  %6120 = fmul fast float %6119, %6110
  %6121 = fmul fast float %6112, %6066
  %6122 = fmul fast float %6121, %6086
  %6123 = fmul fast float %6122, %6102
  %6124 = fmul fast float %6123, %6111
  br label %6125

; <label>:6125                                    ; preds = %6063, %5866
  %6126 = phi float [ %6072, %6063 ], [ 0.000000e+00, %5866 ]
  %6127 = phi float [ %6075, %6063 ], [ 0.000000e+00, %5866 ]
  %6128 = phi float [ %6078, %6063 ], [ 0.000000e+00, %5866 ]
  %6129 = phi float [ %6116, %6063 ], [ 0.000000e+00, %5866 ]
  %6130 = phi float [ %6120, %6063 ], [ 0.000000e+00, %5866 ]
  %6131 = phi float [ %6124, %6063 ], [ 0.000000e+00, %5866 ]
  br i1 %5868, label %6132, label %8528

; <label>:6132                                    ; preds = %6125
  %6133 = and i32 %777, 31
  %6134 = and i32 %778, 31
  %6135 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %30, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6136 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6135, i32 0, i32 %6133, i32 %6134, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6137 = extractvalue %dx.types.ResRet.f32 %6136, 0
  %6138 = fmul fast float %6137, 0x401921FB60000000
  %6139 = call float @dx.op.unary.f32(i32 13, float %6138)  ; Sin(value)
  %6140 = call float @dx.op.unary.f32(i32 12, float %6138)  ; Cos(value)
  %6141 = fmul fast float %5842, 1.250000e+02
  %6142 = fadd fast float %6141, -2.500000e-01
  %6143 = call float @dx.op.unary.f32(i32 7, float %6142)  ; Saturate(value)
  %6144 = fsub fast float 1.000000e+00, %5840
  %6145 = fptrunc float %5840 to half
  %6146 = fptrunc float %5842 to half
  %6147 = fptrunc float %5834 to half
  %6148 = fptrunc float %5835 to half
  %6149 = fptrunc float %5836 to half
  %6150 = fsub fast half %6147, %6146
  %6151 = fsub fast half %6148, %6146
  %6152 = fsub fast half %6149, %6146
  %6153 = fmul fast half %6150, %6145
  %6154 = fmul fast half %6151, %6145
  %6155 = fmul fast half %6152, %6145
  %6156 = fadd fast half %6153, %6146
  %6157 = fadd fast half %6154, %6146
  %6158 = fadd fast half %6155, %6146
  %6159 = fpext half %6156 to float
  %6160 = fpext half %6157 to float
  %6161 = fpext half %6158 to float
  %6162 = fcmp fast oeq float %5749, 0.000000e+00
  br i1 %6162, label %6289, label %6163

; <label>:6163                                    ; preds = %6132
  %6164 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6165 = extractvalue %dx.types.CBufRet.f32 %6164, 3
  %6166 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6167 = extractvalue %dx.types.CBufRet.f32 %6166, 3
  %6168 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6169 = extractvalue %dx.types.CBufRet.f32 %6168, 3
  %6170 = fsub fast float %6165, %485
  %6171 = fsub fast float %6167, %486
  %6172 = fsub fast float %6169, %487
  %6173 = call float @dx.op.dot3.f32(i32 55, float %6170, float %6171, float %6172, float %6170, float %6171, float %6172)  ; Dot3(ax,ay,az,bx,by,bz)
  %6174 = call float @dx.op.unary.f32(i32 25, float %6173)  ; Rsqrt(value)
  %6175 = fmul fast float %6174, %6170
  %6176 = fmul fast float %6174, %6171
  %6177 = fmul fast float %6172, %6174
  %6178 = call float @dx.op.dot3.f32(i32 55, float %6175, float %6176, float %6177, float %5805, float %5808, float %5811)  ; Dot3(ax,ay,az,bx,by,bz)
  %6179 = call float @dx.op.binary.f32(i32 35, float %6178, float 0.000000e+00)  ; FMax(a,b)
  %6180 = call float @dx.op.binary.f32(i32 36, float %6179, float 1.000000e+00)  ; FMin(a,b)
  %6181 = call float @dx.op.binary.f32(i32 35, float %5840, float %5842)  ; FMax(a,b)
  %6182 = fmul fast float %6181, 1.000000e+01
  %6183 = fadd fast float %6182, 1.000000e+00
  %6184 = fdiv fast float 1.000000e+00, %1152
  %6185 = fmul fast float %6184, %6184
  %6186 = fmul fast float %6180, %6180
  %6187 = fsub fast float 1.000000e+00, %6186
  %6188 = fmul fast float %6185, %6187
  %6189 = fsub fast float 1.000000e+00, %6188
  %6190 = call float @dx.op.unary.f32(i32 6, float %6189)  ; FAbs(value)
  %6191 = call float @dx.op.unary.f32(i32 24, float %6190)  ; Sqrt(value)
  %6192 = fmul fast float %1152, 2.000000e+00
  %6193 = fmul fast float %6192, %5749
  %6194 = fmul fast float %6193, %6191
  %6195 = fcmp fast ogt float %6183, %1152
  %6196 = select i1 %6195, float 0x400921FB60000000, float 0.000000e+00
  %6197 = fmul fast float %6194, 0x401921FB60000000
  %6198 = fmul fast float %6194, 0x3F85A18C40000000
  %6199 = fmul fast float %6194, 0x3F871A1340000000
  %6200 = fmul fast float %6194, 0x3F8C6AE8A0000000
  %6201 = fadd fast float %6198, %6196
  %6202 = fadd fast float %6199, %6196
  %6203 = fadd fast float %6200, %6196
  %6204 = call float @dx.op.unary.f32(i32 12, float %6201)  ; Cos(value)
  %6205 = call float @dx.op.unary.f32(i32 12, float %6202)  ; Cos(value)
  %6206 = call float @dx.op.unary.f32(i32 12, float %6203)  ; Cos(value)
  %6207 = fmul fast float %6204, 0x3FEB1741E0000000
  %6208 = fmul fast float %6194, 0xBE650FC560000000
  %6209 = fmul fast float %6208, %6197
  %6210 = fmul fast float %6194, 0xBE76A40C40000000
  %6211 = fmul fast float %6210, %6197
  %6212 = fmul fast float %6194, 0xBE7016D420000000
  %6213 = fmul fast float %6212, %6197
  %6214 = call float @dx.op.unary.f32(i32 21, float %6209)  ; Exp(value)
  %6215 = call float @dx.op.unary.f32(i32 21, float %6211)  ; Exp(value)
  %6216 = call float @dx.op.unary.f32(i32 21, float %6213)  ; Exp(value)
  %6217 = fmul fast float %6207, %6214
  %6218 = fmul fast float %6194, 0x3F8CD2AD00000000
  %6219 = fadd fast float %6218, %6196
  %6220 = call float @dx.op.unary.f32(i32 12, float %6219)  ; Cos(value)
  %6221 = fmul fast float %6220, 0x3FC3B1AF40000000
  %6222 = fmul fast float %6194, 0xBE66097040000000
  %6223 = fmul fast float %6222, %6197
  %6224 = call float @dx.op.unary.f32(i32 21, float %6223)  ; Exp(value)
  %6225 = fmul fast float %6221, %6224
  %6226 = fadd fast float %6225, %6217
  %6227 = fmul fast float %6226, 0x3FC5555820000000
  %6228 = fmul fast float %6205, 0x3FC55661C0000000
  %6229 = fmul fast float %6228, %6215
  %6230 = fmul fast float %6206, 0x3FC55B7600000000
  %6231 = fmul fast float %6230, %6216
  %6232 = fsub fast float 0x3FE5555600000000, %6227
  %6233 = fsub fast float 0x3FE5555600000000, %6229
  %6234 = fsub fast float 0x3FE5555600000000, %6231
  %6235 = fsub fast float %6232, %6227
  %6236 = fsub fast float %6233, %6229
  %6237 = fsub fast float %6234, %6231
  %6238 = fmul fast float %6196, 2.000000e+00
  %6239 = fmul fast float %6194, 0x402921FB60000000
  %6240 = fmul fast float %6194, 0x3F95A18C40000000
  %6241 = fmul fast float %6194, 0x3F971A1340000000
  %6242 = fmul fast float %6194, 0x3F9C6AE8A0000000
  %6243 = fadd fast float %6240, %6238
  %6244 = fadd fast float %6241, %6238
  %6245 = fadd fast float %6242, %6238
  %6246 = call float @dx.op.unary.f32(i32 12, float %6243)  ; Cos(value)
  %6247 = call float @dx.op.unary.f32(i32 12, float %6244)  ; Cos(value)
  %6248 = call float @dx.op.unary.f32(i32 12, float %6245)  ; Cos(value)
  %6249 = fmul fast float %6246, 0x3FEB1741E0000000
  %6250 = fmul fast float %6194, 0xBE750FC560000000
  %6251 = fmul fast float %6250, %6239
  %6252 = fmul fast float %6194, 0xBE86A40C40000000
  %6253 = fmul fast float %6252, %6239
  %6254 = fmul fast float %6194, 0xBE8016D420000000
  %6255 = fmul fast float %6254, %6239
  %6256 = call float @dx.op.unary.f32(i32 21, float %6251)  ; Exp(value)
  %6257 = call float @dx.op.unary.f32(i32 21, float %6253)  ; Exp(value)
  %6258 = call float @dx.op.unary.f32(i32 21, float %6255)  ; Exp(value)
  %6259 = fmul fast float %6249, %6256
  %6260 = fmul fast float %6194, 0x3F9CD2AD00000000
  %6261 = fadd fast float %6260, %6238
  %6262 = call float @dx.op.unary.f32(i32 12, float %6261)  ; Cos(value)
  %6263 = fmul fast float %6262, 0x3FC3B1AF40000000
  %6264 = fmul fast float %6194, 0xBE76097040000000
  %6265 = fmul fast float %6264, %6239
  %6266 = call float @dx.op.unary.f32(i32 21, float %6265)  ; Exp(value)
  %6267 = fmul fast float %6263, %6266
  %6268 = fadd fast float %6267, %6259
  %6269 = fmul fast float %6268, 0x3FB55554C0000000
  %6270 = fmul fast float %6247, 0x3FB5565E60000000
  %6271 = fmul fast float %6270, %6257
  %6272 = fmul fast float %6248, 0x3FB55B72A0000000
  %6273 = fmul fast float %6272, %6258
  %6274 = fsub fast float %6235, %6269
  %6275 = fsub fast float %6236, %6271
  %6276 = fsub fast float %6237, %6273
  %6277 = fsub fast float %6274, %6269
  %6278 = fsub fast float %6275, %6271
  %6279 = fsub fast float %6276, %6273
  %6280 = fmul fast float %6277, 0x4002F72420000000
  %6281 = call float @dx.op.tertiary.f32(i32 46, float %6278, float 0xBFECCD21C0000000, float %6280)  ; FMad(a,b,c)
  %6282 = call float @dx.op.tertiary.f32(i32 46, float %6279, float 0xBFDE1EDD40000000, float %6281)  ; FMad(a,b,c)
  %6283 = fmul fast float %6277, 0xBFE071BF00000000
  %6284 = call float @dx.op.tertiary.f32(i32 46, float %6278, float 0x3FF6CE0B20000000, float %6283)  ; FMad(a,b,c)
  %6285 = call float @dx.op.tertiary.f32(i32 46, float %6279, float 0x3FB6AD4540000000, float %6284)  ; FMad(a,b,c)
  %6286 = fmul fast float %6277, 0x3F75B390C0000000
  %6287 = call float @dx.op.tertiary.f32(i32 46, float %6278, float 0xBF8E185C20000000, float %6286)  ; FMad(a,b,c)
  %6288 = call float @dx.op.tertiary.f32(i32 46, float %6279, float 0x3FF0267D40000000, float %6287)  ; FMad(a,b,c)
  br label %6289

; <label>:6289                                    ; preds = %6163, %6132
  %6290 = phi float [ %6282, %6163 ], [ 1.000000e+00, %6132 ]
  %6291 = phi float [ %6285, %6163 ], [ 1.000000e+00, %6132 ]
  %6292 = phi float [ %6288, %6163 ], [ 1.000000e+00, %6132 ]
  %6293 = fmul fast float %6290, %6159
  %6294 = fmul fast float %6291, %6160
  %6295 = fmul fast float %6292, %6161
  %6296 = fmul fast float %5817, 7.000000e+00
  %6297 = fptoui float %6296 to i32
  %6298 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %16, %dx.types.ResourceProperties { i32 524, i32 80 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=80>
  %6299 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6298, i32 %6297, i32 56, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6300 = extractvalue %dx.types.ResRet.f32 %6299, 0
  %6301 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6298, i32 %6297, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6302 = extractvalue %dx.types.ResRet.f32 %6301, 0
  %6303 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %6298, i32 %6297, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %6304 = extractvalue %dx.types.ResRet.f32 %6303, 0
  %6305 = extractvalue %dx.types.ResRet.f32 %6303, 1
  %6306 = extractvalue %dx.types.ResRet.f32 %6303, 2
  %6307 = call float @dx.op.binary.f32(i32 36, float %5833, float %6143)  ; FMin(a,b)
  %6308 = call float @dx.op.dot3.f32(i32 55, float %5805, float %5808, float %5811, float %4511, float %4512, float %4513)  ; Dot3(ax,ay,az,bx,by,bz)
  %6309 = call float @dx.op.unary.f32(i32 7, float %6308)  ; Saturate(value)
  %6310 = fmul fast float %5834, 0x3FD45F3060000000
  %6311 = fmul fast float %6310, %6144
  %6312 = fmul fast float %5835, 0x3FD45F3060000000
  %6313 = fmul fast float %6312, %6144
  %6314 = fmul fast float %5836, 0x3FD45F3060000000
  %6315 = fmul fast float %6314, %6144
  %6316 = fmul fast float %5838, %5838
  %6317 = fmul fast float %6307, 0x3FD45F3060000000
  %6318 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %19, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %6319 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6320 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6318, %dx.types.Handle %6319, float %6309, float %5838, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6321 = extractvalue %dx.types.ResRet.f32 %6320, 0
  %6322 = extractvalue %dx.types.ResRet.f32 %6320, 1
  %6323 = fadd fast float %6321, %6322
  %6324 = fdiv fast float 1.000000e+00, %6323
  %6325 = fadd fast float %6324, -1.000000e+00
  %6326 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6327 = extractvalue %dx.types.CBufRet.i32 %6326, 3
  %6328 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %58, i32 34)  ; CBufferLoadLegacy(handle,regIndex)
  %6329 = extractvalue %dx.types.CBufRet.i32 %6328, 2
  %6330 = and i32 %6327, 255
  %6331 = and i32 %6330, %6329
  %6332 = icmp eq i32 %6331, 0
  br i1 %6332, label %7102, label %6333

; <label>:6333                                    ; preds = %6289
  %6334 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 6)  ; CBufferLoadLegacy(handle,regIndex)
  %6335 = extractvalue %dx.types.CBufRet.f32 %6334, 3
  %6336 = call float @dx.op.binary.f32(i32 35, float %6335, float %6316)  ; FMax(a,b)
  %6337 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6338 = extractvalue %dx.types.CBufRet.i32 %6337, 0
  %6339 = icmp eq i32 %6338, 0
  %6340 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6341 = extractvalue %dx.types.CBufRet.f32 %6340, 0
  %6342 = extractvalue %dx.types.CBufRet.f32 %6340, 1
  %6343 = extractvalue %dx.types.CBufRet.f32 %6340, 2
  %6344 = call float @dx.op.dot3.f32(i32 55, float %5805, float %5808, float %5811, float %6341, float %6342, float %6343)  ; Dot3(ax,ay,az,bx,by,bz)
  br i1 %6339, label %6347, label %6345

; <label>:6345                                    ; preds = %6333
  %6346 = fcmp fast ogt float %5846, 0.000000e+00
  br i1 %6346, label %6350, label %6347

; <label>:6347                                    ; preds = %6345, %6333
  %6348 = phi float [ %5846, %6345 ], [ 0.000000e+00, %6333 ]
  %6349 = fcmp fast ogt float %6344, 0.000000e+00
  br i1 %6349, label %6350, label %6457, !dx.controlflow.hints !97

; <label>:6350                                    ; preds = %6347, %6345
  %6351 = phi float [ %6348, %6347 ], [ %5846, %6345 ]
  %6352 = fcmp fast ole float %6344, 0.000000e+00
  %6353 = fcmp fast oeq float %6351, 0.000000e+00
  %6354 = and i1 %6352, %6353
  br i1 %6354, label %6424, label %6355

; <label>:6355                                    ; preds = %6350
  %6356 = call float @dx.op.dot3.f32(i32 55, float %6341, float %6342, float %6343, float %4511, float %4512, float %4513)  ; Dot3(ax,ay,az,bx,by,bz)
  %6357 = fmul fast float %6356, 2.000000e+00
  %6358 = fadd fast float %6357, 2.000000e+00
  %6359 = call float @dx.op.unary.f32(i32 25, float %6358)  ; Rsqrt(value)
  %6360 = call float @dx.op.unary.f32(i32 7, float %6344)  ; Saturate(value)
  %6361 = fadd fast float %6360, %6308
  %6362 = fmul fast float %6361, %6359
  %6363 = fmul fast float %6359, 5.000000e-01
  %6364 = fmul fast float %6363, %6358
  %6365 = call float @dx.op.binary.f32(i32 35, float %6308, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %6366 = call float @dx.op.unary.f32(i32 7, float %6365)  ; Saturate(value)
  %6367 = fsub fast float 1.000000e+00, %6364
  %6368 = call float @dx.op.unary.f32(i32 7, float %6367)  ; Saturate(value)
  %6369 = fmul fast float %6336, %6336
  %6370 = fadd fast float %6366, %6344
  %6371 = fmul fast float %6344, 2.000000e+00
  %6372 = fmul fast float %6371, %6366
  %6373 = fsub fast float %6370, %6372
  %6374 = fmul fast float %6373, %6336
  %6375 = fadd fast float %6374, %6372
  %6376 = fadd fast float %6369, -1.000000e+00
  %6377 = fmul fast float %6362, %6362
  %6378 = fmul fast float %6377, %6376
  %6379 = fadd fast float %6378, 1.000000e+00
  %6380 = fmul fast float %6379, %6379
  %6381 = fmul fast float %6380, 2.000000e+00
  %6382 = fmul fast float %6381, %6375
  %6383 = fdiv fast float 1.000000e+00, %6382
  %6384 = fmul fast float %6344, %6369
  %6385 = fmul fast float %6384, %6383
  %6386 = fcmp fast ogt float %6366, 0.000000e+00
  %6387 = select i1 %6386, float %6385, float 0.000000e+00
  %6388 = fmul float %6368, %6368
  %6389 = fmul float %6388, %6388
  %6390 = fmul fast float %6389, %6368
  %6391 = fmul fast float %6390, %6387
  %6392 = select i1 %6352, float 0.000000e+00, float %6387
  %6393 = select i1 %6352, float 0.000000e+00, float %6391
  %6394 = fmul fast float %6356, 5.000000e-01
  %6395 = fadd fast float %6394, 5.000000e-01
  %6396 = fmul fast float %6356, 0x3FC99999A0000000
  %6397 = fsub fast float 0x3FE6666660000000, %6396
  %6398 = fmul fast float %6395, %6397
  %6399 = fdiv fast float 5.000000e-01, %6362
  %6400 = fadd fast float %6399, 1.000000e+00
  %6401 = fmul fast float %6398, %6400
  %6402 = fsub fast float 1.000000e+00, %6344
  %6403 = call float @dx.op.unary.f32(i32 7, float %6402)  ; Saturate(value)
  %6404 = fmul float %6403, %6403
  %6405 = fmul float %6404, %6404
  %6406 = fmul fast float %6405, %6403
  %6407 = fsub fast float 1.000000e+00, %6406
  %6408 = fmul fast float %6407, 0x3FF0CCCCC0000000
  %6409 = fsub fast float 1.000000e+00, %6366
  %6410 = call float @dx.op.unary.f32(i32 7, float %6409)  ; Saturate(value)
  %6411 = fmul float %6410, %6410
  %6412 = fmul float %6411, %6411
  %6413 = fmul fast float %6412, %6410
  %6414 = fsub fast float 1.000000e+00, %6413
  %6415 = fmul fast float %6408, %6414
  %6416 = fsub fast float %6401, %6415
  %6417 = fmul fast float %6416, %6336
  %6418 = fadd fast float %6417, %6415
  %6419 = fmul fast float %6418, %6344
  %6420 = call float @dx.op.unary.f32(i32 7, float %6419)  ; Saturate(value)
  %6421 = fmul fast float %6336, 0x3FF23D70A0000000
  %6422 = fmul fast float %6421, %6344
  %6423 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %6422)  ; FMax(a,b)
  br label %6424

; <label>:6424                                    ; preds = %6355, %6350
  %6425 = phi float [ %6420, %6355 ], [ 0.000000e+00, %6350 ]
  %6426 = phi float [ %6423, %6355 ], [ 0.000000e+00, %6350 ]
  %6427 = phi float [ %6392, %6355 ], [ 0.000000e+00, %6350 ]
  %6428 = phi float [ %6393, %6355 ], [ 0.000000e+00, %6350 ]
  %6429 = fsub fast float -0.000000e+00, %6341
  %6430 = fsub fast float -0.000000e+00, %6342
  %6431 = fsub fast float -0.000000e+00, %6343
  %6432 = call float @dx.op.dot3.f32(i32 55, float %4511, float %4512, float %4513, float %6429, float %6430, float %6431)  ; Dot3(ax,ay,az,bx,by,bz)
  %6433 = call float @dx.op.unary.f32(i32 7, float %6432)  ; Saturate(value)
  %6434 = call float @dx.op.unary.f32(i32 23, float %6433)  ; Log(value)
  %6435 = fmul fast float %6434, 6.000000e+00
  %6436 = call float @dx.op.unary.f32(i32 21, float %6435)  ; Exp(value)
  %6437 = fmul fast float %6425, %6300
  %6438 = fsub fast float 1.000000e+00, %6437
  %6439 = fmul fast float %6300, %6300
  %6440 = fsub fast float 1.000000e+00, %6439
  %6441 = fmul fast float %6440, 2.500000e-01
  %6442 = fmul fast float %6438, %6438
  %6443 = fdiv fast float %6441, %6442
  %6444 = fmul fast float %6436, %6302
  %6445 = fsub fast float 1.000000e+00, %6444
  %6446 = fmul fast float %6302, %6302
  %6447 = fsub fast float 1.000000e+00, %6446
  %6448 = fmul fast float %6447, 2.500000e-01
  %6449 = fmul fast float %6445, %6445
  %6450 = fdiv fast float %6448, %6449
  %6451 = fsub fast float %6443, %6425
  %6452 = fmul fast float %6451, %6351
  %6453 = fmul fast float %6426, %6351
  %6454 = fadd fast float %6452, %6425
  %6455 = fsub fast float %6426, %6453
  %6456 = fmul fast float %6450, %6351
  br label %6457

; <label>:6457                                    ; preds = %6424, %6347
  %6458 = phi float [ %6454, %6424 ], [ 0.000000e+00, %6347 ]
  %6459 = phi float [ %6455, %6424 ], [ 0.000000e+00, %6347 ]
  %6460 = phi float [ %6456, %6424 ], [ 0.000000e+00, %6347 ]
  %6461 = phi float [ %6427, %6424 ], [ 0.000000e+00, %6347 ]
  %6462 = phi float [ %6428, %6424 ], [ 0.000000e+00, %6347 ]
  %6463 = fcmp fast ogt float %6458, 0.000000e+00
  br i1 %6463, label %6464, label %7102

; <label>:6464                                    ; preds = %6457
  %6465 = and i32 %778, 15
  %6466 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %29, %dx.types.ResourceProperties { i32 7, i32 521 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<2xF32>
  %6467 = call %dx.types.ResRet.f32 @dx.op.textureLoad.f32(i32 66, %dx.types.Handle %6466, i32 0, i32 %779, i32 %6465, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %6468 = extractvalue %dx.types.ResRet.f32 %6467, 1
  %6469 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 19)  ; CBufferLoadLegacy(handle,regIndex)
  %6470 = extractvalue %dx.types.CBufRet.f32 %6469, 0
  %6471 = extractvalue %dx.types.CBufRet.f32 %6469, 1
  %6472 = extractvalue %dx.types.CBufRet.f32 %6469, 2
  %6473 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 20)  ; CBufferLoadLegacy(handle,regIndex)
  %6474 = extractvalue %dx.types.CBufRet.f32 %6473, 0
  %6475 = extractvalue %dx.types.CBufRet.f32 %6473, 1
  %6476 = extractvalue %dx.types.CBufRet.f32 %6473, 2
  %6477 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 21)  ; CBufferLoadLegacy(handle,regIndex)
  %6478 = extractvalue %dx.types.CBufRet.f32 %6477, 0
  %6479 = extractvalue %dx.types.CBufRet.f32 %6477, 1
  %6480 = extractvalue %dx.types.CBufRet.f32 %6477, 2
  %6481 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 22)  ; CBufferLoadLegacy(handle,regIndex)
  %6482 = extractvalue %dx.types.CBufRet.f32 %6481, 0
  %6483 = extractvalue %dx.types.CBufRet.f32 %6481, 1
  %6484 = extractvalue %dx.types.CBufRet.f32 %6481, 2
  %6485 = fmul fast float %6470, %485
  %6486 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6474, float %6485)  ; FMad(a,b,c)
  %6487 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6478, float %6486)  ; FMad(a,b,c)
  %6488 = fadd fast float %6487, %6482
  %6489 = fmul fast float %6471, %485
  %6490 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6475, float %6489)  ; FMad(a,b,c)
  %6491 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6479, float %6490)  ; FMad(a,b,c)
  %6492 = fadd fast float %6491, %6483
  %6493 = fmul fast float %6472, %485
  %6494 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6476, float %6493)  ; FMad(a,b,c)
  %6495 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6480, float %6494)  ; FMad(a,b,c)
  %6496 = fadd fast float %6495, %6484
  %6497 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6498 = extractvalue %dx.types.CBufRet.f32 %6497, 3
  %6499 = call float @dx.op.unary.f32(i32 12, float %6498)  ; Cos(value)
  %6500 = call float @dx.op.dot3.f32(i32 55, float %6341, float %6342, float %6343, float %5805, float %5808, float %5811)  ; Dot3(ax,ay,az,bx,by,bz)
  %6501 = fcmp fast olt float %6500, %6499
  br i1 %6501, label %6502, label %6536

; <label>:6502                                    ; preds = %6464
  %6503 = fmul fast float %6342, %5811
  %6504 = fmul fast float %6343, %5808
  %6505 = fsub fast float %6503, %6504
  %6506 = fmul fast float %6343, %5805
  %6507 = fmul fast float %6341, %5811
  %6508 = fsub fast float %6506, %6507
  %6509 = fmul fast float %6341, %5808
  %6510 = fmul fast float %6342, %5805
  %6511 = fsub fast float %6509, %6510
  %6512 = call float @dx.op.dot3.f32(i32 55, float %6505, float %6508, float %6511, float %6505, float %6508, float %6511)  ; Dot3(ax,ay,az,bx,by,bz)
  %6513 = call float @dx.op.unary.f32(i32 25, float %6512)  ; Rsqrt(value)
  %6514 = fmul fast float %6505, %6513
  %6515 = fmul fast float %6508, %6513
  %6516 = fmul fast float %6511, %6513
  %6517 = fmul fast float %6515, %6343
  %6518 = fmul fast float %6516, %6342
  %6519 = fsub fast float %6517, %6518
  %6520 = fmul fast float %6516, %6341
  %6521 = fmul fast float %6514, %6343
  %6522 = fsub fast float %6520, %6521
  %6523 = fmul fast float %6514, %6342
  %6524 = fmul fast float %6515, %6341
  %6525 = fsub fast float %6523, %6524
  %6526 = fmul fast float %6341, %6499
  %6527 = fmul fast float %6342, %6499
  %6528 = fmul fast float %6343, %6499
  %6529 = call float @dx.op.unary.f32(i32 13, float %6498)  ; Sin(value)
  %6530 = fmul fast float %6529, %6519
  %6531 = fmul fast float %6529, %6522
  %6532 = fmul fast float %6529, %6525
  %6533 = fadd fast float %6530, %6526
  %6534 = fadd fast float %6531, %6527
  %6535 = fadd fast float %6532, %6528
  br label %6536

; <label>:6536                                    ; preds = %6502, %6464
  %6537 = phi float [ %6533, %6502 ], [ %5805, %6464 ]
  %6538 = phi float [ %6534, %6502 ], [ %5808, %6464 ]
  %6539 = phi float [ %6535, %6502 ], [ %5811, %6464 ]
  %6540 = call float @dx.op.dot3.f32(i32 55, float %6470, float %6474, float %6478, float %6470, float %6474, float %6478)  ; Dot3(ax,ay,az,bx,by,bz)
  %6541 = call float @dx.op.dot3.f32(i32 55, float %6471, float %6475, float %6479, float %6471, float %6475, float %6479)  ; Dot3(ax,ay,az,bx,by,bz)
  %6542 = call float @dx.op.dot3.f32(i32 55, float %6472, float %6476, float %6480, float %6472, float %6476, float %6480)  ; Dot3(ax,ay,az,bx,by,bz)
  %6543 = fmul fast float %6470, %6537
  %6544 = call float @dx.op.tertiary.f32(i32 46, float %6538, float %6474, float %6543)  ; FMad(a,b,c)
  %6545 = call float @dx.op.tertiary.f32(i32 46, float %6539, float %6478, float %6544)  ; FMad(a,b,c)
  %6546 = fmul fast float %6471, %6537
  %6547 = call float @dx.op.tertiary.f32(i32 46, float %6538, float %6475, float %6546)  ; FMad(a,b,c)
  %6548 = call float @dx.op.tertiary.f32(i32 46, float %6539, float %6479, float %6547)  ; FMad(a,b,c)
  %6549 = fmul fast float %6472, %6537
  %6550 = call float @dx.op.tertiary.f32(i32 46, float %6538, float %6476, float %6549)  ; FMad(a,b,c)
  %6551 = call float @dx.op.tertiary.f32(i32 46, float %6539, float %6480, float %6550)  ; FMad(a,b,c)
  %6552 = fdiv fast float %6545, %6540
  %6553 = fdiv fast float %6548, %6541
  %6554 = fdiv fast float %6551, %6542
  %6555 = call float @dx.op.dot3.f32(i32 55, float %6537, float %6538, float %6539, float %6537, float %6538, float %6539)  ; Dot3(ax,ay,az,bx,by,bz)
  %6556 = call float @dx.op.unary.f32(i32 25, float %6555)  ; Rsqrt(value)
  %6557 = fmul fast float %6556, %6537
  %6558 = fmul fast float %6556, %6538
  %6559 = fmul fast float %6556, %6539
  %6560 = call float @dx.op.dot3.f32(i32 55, float %6557, float %6558, float %6559, float %6341, float %6342, float %6343)  ; Dot3(ax,ay,az,bx,by,bz)
  %6561 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 23)  ; CBufferLoadLegacy(handle,regIndex)
  %6562 = extractvalue %dx.types.CBufRet.i32 %6561, 0
  %6563 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 13)  ; CBufferLoadLegacy(handle,regIndex)
  %6564 = extractvalue %dx.types.CBufRet.f32 %6563, 3
  %6565 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 30)  ; CBufferLoadLegacy(handle,regIndex)
  %6566 = extractvalue %dx.types.CBufRet.f32 %6565, 2
  %6567 = fmul fast float %6566, %6468
  %6568 = fsub fast float 5.000000e-01, %6567
  %6569 = fadd fast float %6492, -5.000000e-01
  %6570 = call float @dx.op.unary.f32(i32 6, float %6569)  ; FAbs(value)
  %6571 = fadd fast float %6488, -5.000000e-01
  %6572 = call float @dx.op.unary.f32(i32 6, float %6571)  ; FAbs(value)
  %6573 = call float @dx.op.binary.f32(i32 35, float %6572, float %6570)  ; FMax(a,b)
  %6574 = fcmp fast olt float %6573, %6568
  %6575 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 26)  ; CBufferLoadLegacy(handle,regIndex)
  %6576 = extractvalue %dx.types.CBufRet.f32 %6575, 2
  %6577 = fmul fast float %6576, %6488
  %6578 = fmul fast float %6576, %6492
  %6579 = extractvalue %dx.types.CBufRet.f32 %6575, 0
  %6580 = extractvalue %dx.types.CBufRet.f32 %6575, 1
  %6581 = fadd fast float %6577, %6579
  %6582 = fadd fast float %6578, %6580
  br i1 %6574, label %6583, label %6592

; <label>:6583                                    ; preds = %6536
  %6584 = extractvalue %dx.types.CBufRet.f32 %6497, 2
  %6585 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6586 = extractvalue %dx.types.CBufRet.f32 %6585, 0
  %6587 = fmul fast float %6586, %6584
  %6588 = fadd fast float %6587, %6496
  %6589 = extractvalue %dx.types.CBufRet.f32 %6585, 1
  %6590 = fmul fast float %6589, %6564
  %6591 = fadd fast float %6584, %6496
  br label %6671

; <label>:6592                                    ; preds = %6536
  %6593 = fadd fast float %6582, -5.000000e-01
  %6594 = call float @dx.op.unary.f32(i32 6, float %6593)  ; FAbs(value)
  %6595 = fadd fast float %6581, -5.000000e-01
  %6596 = call float @dx.op.unary.f32(i32 6, float %6595)  ; FAbs(value)
  %6597 = call float @dx.op.binary.f32(i32 35, float %6596, float %6594)  ; FMax(a,b)
  %6598 = fcmp fast olt float %6597, %6568
  %6599 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 27)  ; CBufferLoadLegacy(handle,regIndex)
  %6600 = extractvalue %dx.types.CBufRet.f32 %6599, 2
  %6601 = fmul fast float %6600, %6488
  %6602 = fmul fast float %6600, %6492
  %6603 = extractvalue %dx.types.CBufRet.f32 %6599, 0
  %6604 = extractvalue %dx.types.CBufRet.f32 %6599, 1
  %6605 = fadd fast float %6601, %6603
  %6606 = fadd fast float %6602, %6604
  br i1 %6598, label %6607, label %6623

; <label>:6607                                    ; preds = %6592
  %6608 = extractvalue %dx.types.CBufRet.f32 %6497, 2
  %6609 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6610 = extractvalue %dx.types.CBufRet.f32 %6609, 2
  %6611 = fmul fast float %6610, %6608
  %6612 = fadd fast float %6611, %6496
  %6613 = extractvalue %dx.types.CBufRet.f32 %6609, 3
  %6614 = fmul fast float %6613, %6564
  %6615 = extractvalue %dx.types.CBufRet.f32 %6609, 0
  %6616 = fmul fast float %6615, %6608
  %6617 = add nsw i32 %6562, 1
  %6618 = extractvalue %dx.types.CBufRet.f32 %6609, 1
  %6619 = fmul fast float %6618, %6564
  %6620 = fmul fast float %6615, 2.000000e+00
  %6621 = fdiv fast float %6552, %6620
  %6622 = fdiv fast float %6553, %6620
  br label %6671

; <label>:6623                                    ; preds = %6592
  %6624 = fadd fast float %6606, -5.000000e-01
  %6625 = call float @dx.op.unary.f32(i32 6, float %6624)  ; FAbs(value)
  %6626 = fadd fast float %6605, -5.000000e-01
  %6627 = call float @dx.op.unary.f32(i32 6, float %6626)  ; FAbs(value)
  %6628 = call float @dx.op.binary.f32(i32 35, float %6627, float %6625)  ; FMax(a,b)
  %6629 = fcmp fast olt float %6628, %6568
  %6630 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 28)  ; CBufferLoadLegacy(handle,regIndex)
  %6631 = extractvalue %dx.types.CBufRet.f32 %6630, 2
  %6632 = fmul fast float %6631, %6488
  %6633 = fmul fast float %6631, %6492
  %6634 = extractvalue %dx.types.CBufRet.f32 %6630, 0
  %6635 = extractvalue %dx.types.CBufRet.f32 %6630, 1
  %6636 = fadd fast float %6632, %6634
  %6637 = fadd fast float %6633, %6635
  br i1 %6629, label %6638, label %6654

; <label>:6638                                    ; preds = %6623
  %6639 = extractvalue %dx.types.CBufRet.f32 %6497, 2
  %6640 = extractvalue %dx.types.CBufRet.f32 %6565, 0
  %6641 = fmul fast float %6640, %6639
  %6642 = fadd fast float %6641, %6496
  %6643 = extractvalue %dx.types.CBufRet.f32 %6565, 1
  %6644 = fmul fast float %6643, %6564
  %6645 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 29)  ; CBufferLoadLegacy(handle,regIndex)
  %6646 = extractvalue %dx.types.CBufRet.f32 %6645, 2
  %6647 = fmul fast float %6646, %6639
  %6648 = add nsw i32 %6562, 2
  %6649 = extractvalue %dx.types.CBufRet.f32 %6645, 3
  %6650 = fmul fast float %6649, %6564
  %6651 = fmul fast float %6646, 2.000000e+00
  %6652 = fdiv fast float %6552, %6651
  %6653 = fdiv fast float %6553, %6651
  br label %6671

; <label>:6654                                    ; preds = %6623
  %6655 = fadd fast float %6637, -5.000000e-01
  %6656 = call float @dx.op.unary.f32(i32 6, float %6655)  ; FAbs(value)
  %6657 = fadd fast float %6636, -5.000000e-01
  %6658 = call float @dx.op.unary.f32(i32 6, float %6657)  ; FAbs(value)
  %6659 = call float @dx.op.binary.f32(i32 35, float %6658, float %6656)  ; FMax(a,b)
  %6660 = fcmp fast olt float %6659, %6568
  br i1 %6660, label %6661, label %6887

; <label>:6661                                    ; preds = %6654
  %6662 = extractvalue %dx.types.CBufRet.f32 %6497, 2
  %6663 = extractvalue %dx.types.CBufRet.f32 %6565, 0
  %6664 = fmul fast float %6663, %6662
  %6665 = add nsw i32 %6562, 3
  %6666 = extractvalue %dx.types.CBufRet.f32 %6565, 1
  %6667 = fmul fast float %6666, %6564
  %6668 = fmul fast float %6663, 2.000000e+00
  %6669 = fdiv fast float %6552, %6668
  %6670 = fdiv fast float %6553, %6668
  br label %6671

; <label>:6671                                    ; preds = %6661, %6638, %6607, %6583
  %6672 = phi float [ %6488, %6583 ], [ %6581, %6607 ], [ %6605, %6638 ], [ %6636, %6661 ]
  %6673 = phi float [ %6492, %6583 ], [ %6582, %6607 ], [ %6606, %6638 ], [ %6637, %6661 ]
  %6674 = phi float [ %6552, %6583 ], [ %6621, %6607 ], [ %6652, %6638 ], [ %6669, %6661 ]
  %6675 = phi float [ %6553, %6583 ], [ %6622, %6607 ], [ %6653, %6638 ], [ %6670, %6661 ]
  %6676 = phi float [ %6591, %6583 ], [ %6496, %6607 ], [ %6496, %6638 ], [ %6496, %6661 ]
  %6677 = phi i32 [ %6562, %6583 ], [ %6617, %6607 ], [ %6648, %6638 ], [ %6665, %6661 ]
  %6678 = phi float [ %6564, %6583 ], [ %6619, %6607 ], [ %6650, %6638 ], [ %6667, %6661 ]
  %6679 = phi float [ %6584, %6583 ], [ %6616, %6607 ], [ %6647, %6638 ], [ %6664, %6661 ]
  %6680 = phi float [ %6581, %6583 ], [ %6605, %6607 ], [ %6636, %6638 ], [ 0.000000e+00, %6661 ]
  %6681 = phi float [ %6582, %6583 ], [ %6606, %6607 ], [ %6637, %6638 ], [ 0.000000e+00, %6661 ]
  %6682 = phi float [ %6588, %6583 ], [ %6612, %6607 ], [ %6642, %6638 ], [ 0.000000e+00, %6661 ]
  %6683 = phi float [ %6590, %6583 ], [ %6614, %6607 ], [ %6644, %6638 ], [ 0.000000e+00, %6661 ]
  %6684 = call float @dx.op.unary.f32(i32 7, float %6560)  ; Saturate(value)
  %6685 = fmul fast float %6684, %6684
  %6686 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6687 = extractvalue %dx.types.CBufRet.f32 %6686, 1
  %6688 = fmul fast float %6687, %6679
  %6689 = fsub fast float %6679, %6688
  %6690 = fmul fast float %6685, %6689
  %6691 = fadd fast float %6690, %6688
  %6692 = call float @dx.op.dot3.f32(i32 55, float %6674, float %6675, float %6554, float %6674, float %6675, float %6554)  ; Dot3(ax,ay,az,bx,by,bz)
  %6693 = fcmp fast olt float %6692, 0x3EB0C6F7A0000000
  br i1 %6693, label %6699, label %6694

; <label>:6694                                    ; preds = %6671
  %6695 = call float @dx.op.unary.f32(i32 25, float %6692)  ; Rsqrt(value)
  %6696 = fmul fast float %6695, %6674
  %6697 = fmul fast float %6695, %6675
  %6698 = fmul fast float %6695, %6554
  br label %6699

; <label>:6699                                    ; preds = %6694, %6671
  %6700 = phi float [ %6696, %6694 ], [ 0.000000e+00, %6671 ]
  %6701 = phi float [ %6697, %6694 ], [ 0.000000e+00, %6671 ]
  %6702 = phi float [ %6698, %6694 ], [ 1.000000e+00, %6671 ]
  %6703 = call float @dx.op.unary.f32(i32 6, float %6702)  ; FAbs(value)
  %6704 = fdiv fast float %6700, %6703
  %6705 = fdiv fast float %6701, %6703
  %6706 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6707 = extractvalue %dx.types.CBufRet.f32 %6706, 3
  %6708 = fcmp fast ogt float %6707, 0.000000e+00
  br i1 %6708, label %6709, label %6804, !dx.controlflow.hints !98

; <label>:6709                                    ; preds = %6699
  %6710 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6711 = extractvalue %dx.types.CBufRet.f32 %6710, 3
  %6712 = extractvalue %dx.types.CBufRet.f32 %6710, 2
  %6713 = call float @dx.op.binary.f32(i32 35, float %6712, float %6711)  ; FMax(a,b)
  %6714 = fmul fast float %6713, 3.000000e+00
  %6715 = call float @dx.op.binary.f32(i32 35, float %6678, float %6714)  ; FMax(a,b)
  %6716 = call float @dx.op.binary.f32(i32 35, float %6683, float %6714)  ; FMax(a,b)
  br label %6719

; <label>:6717                                    ; preds = %6787
  %6718 = fcmp fast oeq float %6789, 3.000000e+00
  br i1 %6718, label %6887, label %6792

; <label>:6719                                    ; preds = %6787, %6709
  %6720 = phi float [ 0.000000e+00, %6709 ], [ %6788, %6787 ]
  %6721 = phi float [ 0.000000e+00, %6709 ], [ %6789, %6787 ]
  %6722 = phi i32 [ 0, %6709 ], [ %6790, %6787 ]
  %6723 = add nuw nsw i32 %6722, 40
  %6724 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %6723)  ; CBufferLoadLegacy(handle,regIndex)
  %6725 = extractvalue %dx.types.CBufRet.f32 %6724, 0
  %6726 = extractvalue %dx.types.CBufRet.f32 %6724, 1
  %6727 = call float @dx.op.dot2.f32(i32 54, float %6725, float %6726, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %6728 = fmul fast float %6726, %6139
  %6729 = fmul fast float %6725, %6140
  %6730 = fsub fast float %6728, %6729
  %6731 = fmul fast float %6727, %6715
  %6732 = fmul fast float %6730, %6715
  %6733 = fadd fast float %6731, %6672
  %6734 = fadd fast float %6732, %6673
  %6735 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6736 = extractvalue %dx.types.CBufRet.f32 %6735, 0
  %6737 = extractvalue %dx.types.CBufRet.f32 %6735, 1
  %6738 = fmul fast float %6733, %6736
  %6739 = fmul fast float %6734, %6737
  %6740 = call float @dx.op.unary.f32(i32 27, float %6738)  ; Round_ni(value)
  %6741 = call float @dx.op.unary.f32(i32 27, float %6739)  ; Round_ni(value)
  %6742 = fadd fast float %6740, 5.000000e-01
  %6743 = fadd fast float %6741, 5.000000e-01
  %6744 = extractvalue %dx.types.CBufRet.f32 %6735, 2
  %6745 = extractvalue %dx.types.CBufRet.f32 %6735, 3
  %6746 = fmul fast float %6744, %6742
  %6747 = fmul fast float %6745, %6743
  %6748 = fsub fast float %6746, %6672
  %6749 = fsub fast float %6747, %6673
  %6750 = call float @dx.op.dot2.f32(i32 54, float %6704, float %6705, float %6748, float %6749)  ; Dot2(ax,ay,bx,by)
  %6751 = fsub fast float -0.000000e+00, %6750
  %6752 = call float @dx.op.binary.f32(i32 35, float %6751, float 0.000000e+00)  ; FMax(a,b)
  %6753 = fadd fast float %6752, %6676
  %6754 = fadd fast float %6734, -5.000000e-01
  %6755 = call float @dx.op.unary.f32(i32 6, float %6754)  ; FAbs(value)
  %6756 = fadd fast float %6733, -5.000000e-01
  %6757 = call float @dx.op.unary.f32(i32 6, float %6756)  ; FAbs(value)
  %6758 = call float @dx.op.binary.f32(i32 35, float %6757, float %6755)  ; FMax(a,b)
  %6759 = fcmp fast ogt float %6758, 5.000000e-01
  br i1 %6759, label %6760, label %6768

; <label>:6760                                    ; preds = %6719
  %6761 = icmp eq i32 %6677, 3
  br i1 %6761, label %6787, label %6762

; <label>:6762                                    ; preds = %6760
  %6763 = add nsw i32 %6677, 1
  %6764 = fmul fast float %6727, %6716
  %6765 = fmul fast float %6730, %6716
  %6766 = fadd fast float %6764, %6680
  %6767 = fadd fast float %6765, %6681
  br label %6768

; <label>:6768                                    ; preds = %6762, %6719
  %6769 = phi i32 [ %6763, %6762 ], [ %6677, %6719 ]
  %6770 = phi float [ %6766, %6762 ], [ %6733, %6719 ]
  %6771 = phi float [ %6767, %6762 ], [ %6734, %6719 ]
  %6772 = uitofp i32 %6769 to float
  %6773 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6774 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6775 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6773, %dx.types.Handle %6774, float %6770, float %6771, float %6772, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6776 = extractvalue %dx.types.ResRet.f32 %6775, 0
  %6777 = fsub fast float %6753, %6776
  %6778 = fdiv fast float %6777, %6691
  %6779 = call float @dx.op.unary.f32(i32 21, float %6778)  ; Exp(value)
  %6780 = call float @dx.op.unary.f32(i32 7, float %6779)  ; Saturate(value)
  %6781 = fcmp fast oge float %6780, 1.000000e+00
  %6782 = select i1 %6781, float 0.000000e+00, float %6776
  %6783 = select i1 %6781, float 0.000000e+00, float 1.000000e+00
  %6784 = fsub fast float %6720, %6752
  %6785 = fadd fast float %6784, %6782
  %6786 = fadd fast float %6783, %6721
  br label %6787

; <label>:6787                                    ; preds = %6768, %6760
  %6788 = phi float [ %6785, %6768 ], [ %6720, %6760 ]
  %6789 = phi float [ %6786, %6768 ], [ %6721, %6760 ]
  %6790 = add nuw nsw i32 %6722, 1
  %6791 = icmp eq i32 %6790, 3
  br i1 %6791, label %6717, label %6719

; <label>:6792                                    ; preds = %6717
  %6793 = fcmp fast oeq float %6789, 0.000000e+00
  br i1 %6793, label %6887, label %6794

; <label>:6794                                    ; preds = %6792
  %6795 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6789)  ; FMax(a,b)
  %6796 = fdiv fast float %6788, %6795
  %6797 = fsub fast float %6796, %6676
  %6798 = fmul fast float %6707, %6797
  %6799 = fsub fast float 1.000000e+00, %6796
  %6800 = fdiv fast float %6798, %6799
  %6801 = call float @dx.op.unary.f32(i32 7, float %6800)  ; Saturate(value)
  %6802 = fmul fast float %6801, %6678
  %6803 = fmul fast float %6801, %6683
  br label %6804

; <label>:6804                                    ; preds = %6794, %6699
  %6805 = phi float [ %6802, %6794 ], [ %6678, %6699 ]
  %6806 = phi float [ %6803, %6794 ], [ %6683, %6699 ]
  %6807 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6808 = extractvalue %dx.types.CBufRet.f32 %6807, 3
  %6809 = extractvalue %dx.types.CBufRet.f32 %6807, 2
  %6810 = call float @dx.op.binary.f32(i32 35, float %6809, float %6808)  ; FMax(a,b)
  %6811 = fmul fast float %6810, 1.500000e+00
  %6812 = call float @dx.op.binary.f32(i32 35, float %6805, float %6811)  ; FMax(a,b)
  %6813 = call float @dx.op.binary.f32(i32 35, float %6806, float %6811)  ; FMax(a,b)
  br label %6814

; <label>:6814                                    ; preds = %6879, %6804
  %6815 = phi float [ 0.000000e+00, %6804 ], [ %6880, %6879 ]
  %6816 = phi i32 [ 0, %6804 ], [ %6882, %6879 ]
  %6817 = phi float [ 0.000000e+00, %6804 ], [ %6881, %6879 ]
  %6818 = add nuw nsw i32 %6816, 40
  %6819 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %6818)  ; CBufferLoadLegacy(handle,regIndex)
  %6820 = extractvalue %dx.types.CBufRet.f32 %6819, 0
  %6821 = extractvalue %dx.types.CBufRet.f32 %6819, 1
  %6822 = call float @dx.op.dot2.f32(i32 54, float %6820, float %6821, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %6823 = fmul fast float %6821, %6139
  %6824 = fmul fast float %6820, %6140
  %6825 = fsub fast float %6823, %6824
  %6826 = fmul fast float %6822, %6812
  %6827 = fmul fast float %6825, %6812
  %6828 = fadd fast float %6826, %6672
  %6829 = fadd fast float %6827, %6673
  %6830 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %6831 = extractvalue %dx.types.CBufRet.f32 %6830, 0
  %6832 = extractvalue %dx.types.CBufRet.f32 %6830, 1
  %6833 = fmul fast float %6828, %6831
  %6834 = fmul fast float %6829, %6832
  %6835 = call float @dx.op.unary.f32(i32 27, float %6833)  ; Round_ni(value)
  %6836 = call float @dx.op.unary.f32(i32 27, float %6834)  ; Round_ni(value)
  %6837 = fadd fast float %6835, 5.000000e-01
  %6838 = fadd fast float %6836, 5.000000e-01
  %6839 = extractvalue %dx.types.CBufRet.f32 %6830, 2
  %6840 = extractvalue %dx.types.CBufRet.f32 %6830, 3
  %6841 = fmul fast float %6839, %6837
  %6842 = fmul fast float %6840, %6838
  %6843 = fsub fast float %6841, %6672
  %6844 = fsub fast float %6842, %6673
  %6845 = call float @dx.op.dot2.f32(i32 54, float %6704, float %6705, float %6843, float %6844)  ; Dot2(ax,ay,bx,by)
  %6846 = fsub fast float -0.000000e+00, %6845
  %6847 = call float @dx.op.binary.f32(i32 35, float %6846, float 0.000000e+00)  ; FMax(a,b)
  %6848 = fadd fast float %6847, %6676
  %6849 = fadd fast float %6829, -5.000000e-01
  %6850 = call float @dx.op.unary.f32(i32 6, float %6849)  ; FAbs(value)
  %6851 = fadd fast float %6828, -5.000000e-01
  %6852 = call float @dx.op.unary.f32(i32 6, float %6851)  ; FAbs(value)
  %6853 = call float @dx.op.binary.f32(i32 35, float %6852, float %6850)  ; FMax(a,b)
  %6854 = fcmp fast ogt float %6853, 5.000000e-01
  br i1 %6854, label %6855, label %6863

; <label>:6855                                    ; preds = %6814
  %6856 = icmp eq i32 %6677, 3
  br i1 %6856, label %6879, label %6857

; <label>:6857                                    ; preds = %6855
  %6858 = add nsw i32 %6677, 1
  %6859 = fmul fast float %6822, %6813
  %6860 = fmul fast float %6825, %6813
  %6861 = fadd fast float %6859, %6680
  %6862 = fadd fast float %6860, %6681
  br label %6863

; <label>:6863                                    ; preds = %6857, %6814
  %6864 = phi i32 [ %6858, %6857 ], [ %6677, %6814 ]
  %6865 = phi float [ %6861, %6857 ], [ %6828, %6814 ]
  %6866 = phi float [ %6862, %6857 ], [ %6829, %6814 ]
  %6867 = phi float [ %6682, %6857 ], [ %6848, %6814 ]
  %6868 = fadd fast float %6817, 1.000000e+00
  %6869 = uitofp i32 %6864 to float
  %6870 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %6871 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6872 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6870, %dx.types.Handle %6871, float %6865, float %6866, float %6869, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6873 = extractvalue %dx.types.ResRet.f32 %6872, 0
  %6874 = fsub fast float %6867, %6873
  %6875 = fdiv fast float %6874, %6691
  %6876 = call float @dx.op.unary.f32(i32 21, float %6875)  ; Exp(value)
  %6877 = call float @dx.op.unary.f32(i32 7, float %6876)  ; Saturate(value)
  %6878 = fadd fast float %6877, %6815
  br label %6879

; <label>:6879                                    ; preds = %6863, %6855
  %6880 = phi float [ %6878, %6863 ], [ %6815, %6855 ]
  %6881 = phi float [ %6868, %6863 ], [ %6817, %6855 ]
  %6882 = add nuw nsw i32 %6816, 1
  %6883 = icmp eq i32 %6882, 3
  br i1 %6883, label %6884, label %6814, !llvm.loop !99

; <label>:6884                                    ; preds = %6879
  %6885 = call float @dx.op.binary.f32(i32 35, float 1.000000e+00, float %6881)  ; FMax(a,b)
  %6886 = fdiv fast float %6880, %6885
  br label %6887

; <label>:6887                                    ; preds = %6884, %6792, %6717, %6654
  %6888 = phi float [ 1.000000e+00, %6654 ], [ %6886, %6884 ], [ 1.000000e+00, %6792 ], [ 0.000000e+00, %6717 ]
  %6889 = extractvalue %dx.types.CBufRet.f32 %6334, 0
  %6890 = extractvalue %dx.types.CBufRet.f32 %6334, 1
  %6891 = extractvalue %dx.types.CBufRet.f32 %6334, 2
  %6892 = fmul fast float %6889, %6888
  %6893 = fmul fast float %6890, %6888
  %6894 = fmul fast float %6891, %6888
  %6895 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 12)  ; CBufferLoadLegacy(handle,regIndex)
  %6896 = extractvalue %dx.types.CBufRet.i32 %6895, 0
  %6897 = icmp eq i32 %6896, -1
  br i1 %6897, label %6973, label %6898

; <label>:6898                                    ; preds = %6887
  %6899 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 32)  ; CBufferLoadLegacy(handle,regIndex)
  %6900 = extractvalue %dx.types.CBufRet.f32 %6899, 3
  %6901 = fcmp fast ogt float %6900, 0.000000e+00
  br i1 %6901, label %6902, label %6947, !dx.controlflow.hints !101

; <label>:6902                                    ; preds = %6898
  %6903 = extractvalue %dx.types.CBufRet.f32 %6899, 2
  %6904 = extractvalue %dx.types.CBufRet.f32 %6899, 1
  %6905 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 7)  ; CBufferLoadLegacy(handle,regIndex)
  %6906 = extractvalue %dx.types.CBufRet.f32 %6905, 3
  %6907 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %58, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6908 = extractvalue %dx.types.CBufRet.f32 %6907, 3
  %6909 = fsub fast float %485, %6906
  %6910 = fsub fast float %487, %6908
  %6911 = call float @dx.op.dot2.f32(i32 54, float %6909, float %6910, float %6909, float %6910)  ; Dot2(ax,ay,bx,by)
  %6912 = fsub fast float %6911, %6904
  %6913 = fdiv fast float %6912, %6903
  %6914 = call float @dx.op.unary.f32(i32 7, float %6913)  ; Saturate(value)
  %6915 = fmul fast float %6900, %6914
  %6916 = fcmp fast olt float %6915, 1.000000e+00
  br i1 %6916, label %6917, label %6973

; <label>:6917                                    ; preds = %6902
  %6918 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6919 = extractvalue %dx.types.CBufRet.f32 %6918, 0
  %6920 = extractvalue %dx.types.CBufRet.f32 %6918, 1
  %6921 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6922 = extractvalue %dx.types.CBufRet.f32 %6921, 0
  %6923 = extractvalue %dx.types.CBufRet.f32 %6921, 1
  %6924 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %6925 = extractvalue %dx.types.CBufRet.f32 %6924, 0
  %6926 = extractvalue %dx.types.CBufRet.f32 %6924, 1
  %6927 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %6928 = extractvalue %dx.types.CBufRet.f32 %6927, 0
  %6929 = extractvalue %dx.types.CBufRet.f32 %6927, 1
  %6930 = fmul fast float %6919, %485
  %6931 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6922, float %6930)  ; FMad(a,b,c)
  %6932 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6925, float %6931)  ; FMad(a,b,c)
  %6933 = fadd fast float %6932, %6928
  %6934 = fmul fast float %6920, %485
  %6935 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6923, float %6934)  ; FMad(a,b,c)
  %6936 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6926, float %6935)  ; FMad(a,b,c)
  %6937 = fadd fast float %6936, %6929
  %6938 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %6896, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %6939 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6938, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %6940 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6941 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6939, %dx.types.Handle %6940, float %6933, float %6937, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6942 = extractvalue %dx.types.ResRet.f32 %6941, 0
  %6943 = fsub fast float 1.000000e+00, %6942
  %6944 = fmul fast float %6943, %6914
  %6945 = fmul fast float %6944, %6900
  %6946 = fadd fast float %6945, %6942
  br label %6973

; <label>:6947                                    ; preds = %6898
  %6948 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 8)  ; CBufferLoadLegacy(handle,regIndex)
  %6949 = extractvalue %dx.types.CBufRet.f32 %6948, 0
  %6950 = extractvalue %dx.types.CBufRet.f32 %6948, 1
  %6951 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 9)  ; CBufferLoadLegacy(handle,regIndex)
  %6952 = extractvalue %dx.types.CBufRet.f32 %6951, 0
  %6953 = extractvalue %dx.types.CBufRet.f32 %6951, 1
  %6954 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 10)  ; CBufferLoadLegacy(handle,regIndex)
  %6955 = extractvalue %dx.types.CBufRet.f32 %6954, 0
  %6956 = extractvalue %dx.types.CBufRet.f32 %6954, 1
  %6957 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 11)  ; CBufferLoadLegacy(handle,regIndex)
  %6958 = extractvalue %dx.types.CBufRet.f32 %6957, 0
  %6959 = extractvalue %dx.types.CBufRet.f32 %6957, 1
  %6960 = fmul fast float %6949, %485
  %6961 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6952, float %6960)  ; FMad(a,b,c)
  %6962 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6955, float %6961)  ; FMad(a,b,c)
  %6963 = fadd fast float %6962, %6958
  %6964 = fmul fast float %6950, %485
  %6965 = call float @dx.op.tertiary.f32(i32 46, float %486, float %6953, float %6964)  ; FMad(a,b,c)
  %6966 = call float @dx.op.tertiary.f32(i32 46, float %487, float %6956, float %6965)  ; FMad(a,b,c)
  %6967 = fadd fast float %6966, %6959
  %6968 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %6896, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %6969 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %6968, %dx.types.ResourceProperties { i32 2, i32 1033 })  ; AnnotateHandle(res,props)  resource: Texture2D<4xF32>
  %6970 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %36, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %6971 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %6969, %dx.types.Handle %6970, float %6963, float %6967, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %6972 = extractvalue %dx.types.ResRet.f32 %6971, 0
  br label %6973

; <label>:6973                                    ; preds = %6947, %6917, %6902, %6887
  %6974 = phi float [ %6972, %6947 ], [ 1.000000e+00, %6887 ], [ %6946, %6917 ], [ 1.000000e+00, %6902 ]
  %6975 = fmul fast float %6892, %6974
  %6976 = fmul fast float %6893, %6974
  %6977 = fmul fast float %6894, %6974
  %6978 = call %dx.types.CBufRet.i32 @dx.op.cbufferLoadLegacy.i32(i32 59, %dx.types.Handle %52, i32 33)  ; CBufferLoadLegacy(handle,regIndex)
  %6979 = extractvalue %dx.types.CBufRet.i32 %6978, 3
  %6980 = icmp eq i32 %6979, 0
  br i1 %6980, label %7048, label %6981

; <label>:6981                                    ; preds = %6973
  %6982 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 3)  ; CBufferLoadLegacy(handle,regIndex)
  %6983 = extractvalue %dx.types.CBufRet.f32 %6982, 3
  %6984 = fadd fast float %6983, %486
  %6985 = fmul fast float %485, 0x3F50624DE0000000
  %6986 = fmul fast float %487, 0x3F50624DE0000000
  %6987 = fmul fast float %6984, 0x3F50624DE0000000
  %6988 = fmul fast float %6985, %6985
  %6989 = fmul fast float %6986, %6986
  %6990 = fadd fast float %6989, %6988
  %6991 = fmul fast float %6987, %6987
  %6992 = fadd fast float %6990, %6991
  %6993 = call float @dx.op.unary.f32(i32 24, float %6992)  ; Sqrt(value)
  %6994 = fdiv fast float %6985, %6993
  %6995 = fdiv fast float %6986, %6993
  %6996 = fdiv fast float %6987, %6993
  %6997 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 5)  ; CBufferLoadLegacy(handle,regIndex)
  %6998 = extractvalue %dx.types.CBufRet.f32 %6997, 0
  %6999 = extractvalue %dx.types.CBufRet.f32 %6997, 1
  %7000 = extractvalue %dx.types.CBufRet.f32 %6997, 2
  %7001 = call float @dx.op.dot3.f32(i32 55, float %6998, float %7000, float %6999, float %6994, float %6995, float %6996)  ; Dot3(ax,ay,az,bx,by,bz)
  %7002 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 4)  ; CBufferLoadLegacy(handle,regIndex)
  %7003 = extractvalue %dx.types.CBufRet.f32 %7002, 3
  %7004 = fmul fast float %7003, 0x3F50624DE0000000
  %7005 = fmul fast float %6983, 0x3F50624DE0000000
  %7006 = fmul fast float %7004, %7004
  %7007 = fmul fast float %7005, %7005
  %7008 = fsub fast float %7006, %7007
  %7009 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7008)  ; FMax(a,b)
  %7010 = call float @dx.op.unary.f32(i32 24, float %7009)  ; Sqrt(value)
  %7011 = fmul fast float %6993, %6993
  %7012 = fsub fast float %7011, %7007
  %7013 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7012)  ; FMax(a,b)
  %7014 = call float @dx.op.unary.f32(i32 24, float %7013)  ; Sqrt(value)
  %7015 = fmul fast float %7001, %7001
  %7016 = fadd fast float %7015, -1.000000e+00
  %7017 = fmul fast float %7011, %7016
  %7018 = fadd fast float %7006, %7017
  %7019 = fmul fast float %7001, %6993
  %7020 = call float @dx.op.unary.f32(i32 24, float %7018)  ; Sqrt(value)
  %7021 = fsub fast float %7020, %7019
  %7022 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7021)  ; FMax(a,b)
  %7023 = fsub fast float %7004, %6993
  %7024 = fsub fast float %7022, %7023
  %7025 = fsub fast float %7010, %7023
  %7026 = fadd fast float %7025, %7014
  %7027 = fdiv fast float %7024, %7026
  %7028 = fcmp fast ogt float %7027, 1.000000e+00
  br i1 %7028, label %7048, label %7029

; <label>:7029                                    ; preds = %6981
  %7030 = fdiv fast float %7014, %7010
  %7031 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %13, %dx.types.ResourceProperties { i32 2, i32 777 })  ; AnnotateHandle(res,props)  resource: Texture2D<3xF32>
  %7032 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7033 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7031, %dx.types.Handle %7032, float %7027, float %7030, float undef, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7034 = extractvalue %dx.types.ResRet.f32 %7033, 0
  %7035 = extractvalue %dx.types.ResRet.f32 %7033, 1
  %7036 = extractvalue %dx.types.ResRet.f32 %7033, 2
  %7037 = extractvalue %dx.types.CBufRet.f32 %7002, 1
  %7038 = fmul fast float %7037, %7034
  %7039 = fmul fast float %7037, %7035
  %7040 = fmul fast float %7037, %7036
  %7041 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %51, i32 14)  ; CBufferLoadLegacy(handle,regIndex)
  %7042 = extractvalue %dx.types.CBufRet.f32 %7041, 0
  %7043 = extractvalue %dx.types.CBufRet.f32 %7041, 1
  %7044 = extractvalue %dx.types.CBufRet.f32 %7041, 2
  %7045 = fadd fast float %7038, %7042
  %7046 = fadd fast float %7039, %7043
  %7047 = fadd fast float %7040, %7044
  br label %7048

; <label>:7048                                    ; preds = %7029, %6981, %6973
  %7049 = phi float [ 1.000000e+00, %6973 ], [ %7045, %7029 ], [ 0.000000e+00, %6981 ]
  %7050 = phi float [ 1.000000e+00, %6973 ], [ %7046, %7029 ], [ 0.000000e+00, %6981 ]
  %7051 = phi float [ 1.000000e+00, %6973 ], [ %7047, %7029 ], [ 0.000000e+00, %6981 ]
  %7052 = fmul fast float %6459, %6311
  %7053 = fmul fast float %6459, %6313
  %7054 = fmul fast float %6459, %6315
  %7055 = fadd fast float %7052, %6458
  %7056 = fadd fast float %7053, %6458
  %7057 = fadd fast float %7054, %6458
  %7058 = fmul fast float %6460, %6304
  %7059 = fmul fast float %6460, %6305
  %7060 = fmul fast float %6460, %6306
  %7061 = fadd fast float %7055, %7058
  %7062 = fadd fast float %7056, %7059
  %7063 = fadd fast float %7057, %7060
  %7064 = fmul fast float %6975, %7061
  %7065 = fmul fast float %6976, %7062
  %7066 = fmul fast float %6977, %7063
  %7067 = fmul fast float %7064, %7049
  %7068 = fmul fast float %7065, %7050
  %7069 = fmul fast float %7066, %7051
  %7070 = fmul fast float %6461, %6293
  %7071 = fmul fast float %6461, %6294
  %7072 = fmul fast float %6461, %6295
  %7073 = fsub fast float 1.000000e+00, %6293
  %7074 = fsub fast float 1.000000e+00, %6294
  %7075 = fsub fast float 1.000000e+00, %6295
  %7076 = fmul fast float %6462, %7073
  %7077 = fmul fast float %6462, %7074
  %7078 = fmul fast float %6462, %7075
  %7079 = fadd fast float %7076, %7070
  %7080 = fadd fast float %7077, %7071
  %7081 = fadd fast float %7078, %7072
  %7082 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %7083 = extractvalue %dx.types.CBufRet.f32 %7082, 0
  %7084 = fmul fast float %6325, %6293
  %7085 = fmul fast float %6325, %6294
  %7086 = fmul fast float %6325, %6295
  %7087 = fadd fast float %7084, 1.000000e+00
  %7088 = fadd fast float %7085, 1.000000e+00
  %7089 = fadd fast float %7086, 1.000000e+00
  %7090 = fmul fast float %7079, %7087
  %7091 = fmul fast float %7090, %6975
  %7092 = fmul fast float %7091, %7049
  %7093 = fmul fast float %7092, %7083
  %7094 = fmul fast float %7080, %7088
  %7095 = fmul fast float %7094, %6976
  %7096 = fmul fast float %7095, %7050
  %7097 = fmul fast float %7096, %7083
  %7098 = fmul fast float %7081, %7089
  %7099 = fmul fast float %7098, %6977
  %7100 = fmul fast float %7099, %7051
  %7101 = fmul fast float %7100, %7083
  br label %7102

; <label>:7102                                    ; preds = %7048, %6457, %6289
  %7103 = phi float [ 0.000000e+00, %6289 ], [ %7067, %7048 ], [ 0.000000e+00, %6457 ]
  %7104 = phi float [ 0.000000e+00, %6289 ], [ %7068, %7048 ], [ 0.000000e+00, %6457 ]
  %7105 = phi float [ 0.000000e+00, %6289 ], [ %7069, %7048 ], [ 0.000000e+00, %6457 ]
  %7106 = phi float [ 0.000000e+00, %6289 ], [ %7093, %7048 ], [ 0.000000e+00, %6457 ]
  %7107 = phi float [ 0.000000e+00, %6289 ], [ %7097, %7048 ], [ 0.000000e+00, %6457 ]
  %7108 = phi float [ 0.000000e+00, %6289 ], [ %7101, %7048 ], [ 0.000000e+00, %6457 ]
  %7109 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %21, %dx.types.ResourceProperties { i32 4, i32 261 })  ; AnnotateHandle(res,props)  resource: Texture3D<U32>
  %7110 = call %dx.types.ResRet.i32 @dx.op.textureLoad.i32(i32 66, %dx.types.Handle %7109, i32 0, i32 0, i32 0, i32 0, i32 undef, i32 undef, i32 undef)  ; TextureLoad(srv,mipLevelOrSampleCount,coord0,coord1,coord2,offset0,offset1,offset2)
  %7111 = extractvalue %dx.types.ResRet.i32 %7110, 0
  %7112 = and i32 %7111, 255
  %7113 = lshr i32 %7111, 6
  %7114 = and i32 %7113, 67108860
  %7115 = icmp eq i32 %7112, 0
  br i1 %7115, label %8509, label %7116

; <label>:7116                                    ; preds = %7102
  %7117 = and i32 %7111, 255
  br label %7118

; <label>:7118                                    ; preds = %8499, %7116
  %7119 = phi i32 [ %8506, %8499 ], [ 0, %7116 ]
  %7120 = phi float [ %8500, %8499 ], [ %7103, %7116 ]
  %7121 = phi float [ %8501, %8499 ], [ %7104, %7116 ]
  %7122 = phi float [ %8502, %8499 ], [ %7105, %7116 ]
  %7123 = phi float [ %8503, %8499 ], [ %7106, %7116 ]
  %7124 = phi float [ %8504, %8499 ], [ %7107, %7116 ]
  %7125 = phi float [ %8505, %8499 ], [ %7108, %7116 ]
  %7126 = shl i32 %7119, 2
  %7127 = add nuw nsw i32 %7126, %7114
  %7128 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %20, %dx.types.ResourceProperties { i32 11, i32 0 })  ; AnnotateHandle(res,props)  resource: ByteAddressBuffer
  %7129 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7128, i32 %7127, i32 undef, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7130 = extractvalue %dx.types.ResRet.i32 %7129, 0
  %7131 = call i32 @dx.op.waveActiveBit.i32(i32 120, i32 %7130, i8 1)  ; WaveActiveBit(value,op)
  %7132 = call i32 @dx.op.waveReadLaneFirst.i32(i32 118, i32 %7131)  ; WaveReadLaneFirst(value)
  %7133 = icmp eq i32 %7132, 0
  br i1 %7133, label %8499, label %7134

; <label>:7134                                    ; preds = %7118
  br label %7135

; <label>:7135                                    ; preds = %8490, %7134
  %7136 = phi i32 [ %7149, %8490 ], [ %7132, %7134 ]
  %7137 = phi float [ %8494, %8490 ], [ %7120, %7134 ]
  %7138 = phi float [ %8495, %8490 ], [ %7121, %7134 ]
  %7139 = phi float [ %8496, %8490 ], [ %7122, %7134 ]
  %7140 = phi float [ %8491, %8490 ], [ %7123, %7134 ]
  %7141 = phi float [ %8492, %8490 ], [ %7124, %7134 ]
  %7142 = phi float [ %8493, %8490 ], [ %7125, %7134 ]
  %7143 = call i32 @dx.op.unaryBits.i32(i32 32, i32 %7136)  ; FirstbitLo(value)
  %7144 = shl i32 %7119, 5
  %7145 = add i32 %7143, %7144
  %7146 = and i32 %7143, 31
  %7147 = shl i32 1, %7146
  %7148 = xor i32 %7147, -1
  %7149 = and i32 %7136, %7148
  %7150 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %23, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7151 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 0, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7152 = extractvalue %dx.types.ResRet.f32 %7151, 0
  %7153 = extractvalue %dx.types.ResRet.f32 %7151, 1
  %7154 = extractvalue %dx.types.ResRet.f32 %7151, 2
  %7155 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 12, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7156 = extractvalue %dx.types.ResRet.f32 %7155, 0
  %7157 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 16, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7158 = extractvalue %dx.types.ResRet.f32 %7157, 0
  %7159 = extractvalue %dx.types.ResRet.f32 %7157, 1
  %7160 = extractvalue %dx.types.ResRet.f32 %7157, 2
  %7161 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7162 = extractvalue %dx.types.ResRet.f32 %7161, 1
  %7163 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 48, i8 7, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7164 = extractvalue %dx.types.ResRet.f32 %7163, 0
  %7165 = extractvalue %dx.types.ResRet.f32 %7163, 1
  %7166 = extractvalue %dx.types.ResRet.f32 %7163, 2
  %7167 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7168 = extractvalue %dx.types.ResRet.i32 %7167, 0
  %7169 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7170 = extractvalue %dx.types.ResRet.i32 %7169, 0
  %7171 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 72, i8 3, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7172 = extractvalue %dx.types.ResRet.i32 %7171, 0
  %7173 = extractvalue %dx.types.ResRet.i32 %7171, 1
  %7174 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 80, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7175 = extractvalue %dx.types.ResRet.f32 %7174, 1
  %7176 = fsub fast float %7152, %485
  %7177 = fsub fast float %7153, %486
  %7178 = fsub fast float %7154, %487
  %7179 = call float @dx.op.dot3.f32(i32 55, float %7176, float %7177, float %7178, float %7176, float %7177, float %7178)  ; Dot3(ax,ay,az,bx,by,bz)
  %7180 = fmul fast float %7156, %7156
  %7181 = fcmp fast ogt float %7179, %7180
  br i1 %7181, label %8490, label %7182

; <label>:7182                                    ; preds = %7135
  %7183 = extractvalue %dx.types.ResRet.f32 %7174, 0
  %7184 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 60, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7185 = extractvalue %dx.types.ResRet.f32 %7184, 0
  %7186 = extractvalue %dx.types.ResRet.f32 %7161, 3
  %7187 = extractvalue %dx.types.ResRet.f32 %7161, 2
  %7188 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7150, i32 %7145, i32 28, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7189 = extractvalue %dx.types.ResRet.f32 %7188, 0
  %7190 = call float @dx.op.unary.f32(i32 25, float %7179)  ; Rsqrt(value)
  %7191 = fmul fast float %7190, %7179
  %7192 = fmul fast float %7190, %7176
  %7193 = fmul fast float %7190, %7177
  %7194 = fmul fast float %7190, %7178
  %7195 = bitcast float %7185 to i32
  %7196 = and i32 %7195, 65535
  %7197 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7196)  ; LegacyF16ToF32(value)
  %7198 = lshr i32 %7195, 16
  %7199 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7198)  ; LegacyF16ToF32(value)
  %7200 = call float @dx.op.binary.f32(i32 35, float %7191, float %7175)  ; FMax(a,b)
  %7201 = fsub fast float %7200, %7175
  %7202 = fsub fast float %7156, %7175
  %7203 = fdiv fast float 1.000000e+00, %7202
  %7204 = fmul float %7203, %7201
  %7205 = fmul float %7204, %7204
  %7206 = fmul fast float %7205, %7205
  %7207 = fsub fast float 1.000000e+00, %7206
  %7208 = call float @dx.op.unary.f32(i32 7, float %7207)  ; Saturate(value)
  %7209 = fmul fast float %7201, %7199
  %7210 = fadd fast float %7209, %7197
  %7211 = fmul fast float %7210, %7201
  %7212 = fadd fast float %7211, %7183
  %7213 = fdiv fast float 1.000000e+00, %7212
  %7214 = fsub fast float -0.000000e+00, %7158
  %7215 = fsub fast float -0.000000e+00, %7159
  %7216 = fsub fast float -0.000000e+00, %7160
  %7217 = call float @dx.op.dot3.f32(i32 55, float %7214, float %7215, float %7216, float %7192, float %7193, float %7194)  ; Dot3(ax,ay,az,bx,by,bz)
  %7218 = fmul fast float %7217, %7186
  %7219 = fadd fast float %7218, %7187
  %7220 = call float @dx.op.unary.f32(i32 7, float %7219)  ; Saturate(value)
  %7221 = fdiv fast float %7220, %7189
  %7222 = call float @dx.op.unary.f32(i32 7, float %7221)  ; Saturate(value)
  %7223 = fmul fast float %7222, 2.000000e+00
  %7224 = fsub fast float 3.000000e+00, %7223
  %7225 = fmul float %7208, %7222
  %7226 = fmul float %7225, %7225
  %7227 = fmul fast float %7224, %7213
  %7228 = fmul fast float %7227, %7226
  %7229 = and i32 %7172, 255
  %7230 = and i32 %7172, 254
  %7231 = icmp ne i32 %7230, 12
  %7232 = icmp ne i32 %7229, 16
  %7233 = and i1 %7232, %7231
  %7234 = icmp ne i32 %7170, -1
  %7235 = and i1 %7234, %7233
  %7236 = fcmp fast ogt float %7228, 0.000000e+00
  %7237 = and i1 %7235, %7236
  br i1 %7237, label %7238, label %7247

; <label>:7238                                    ; preds = %7182
  %7239 = call float @dx.op.dot3.f32(i32 55, float %7192, float %7193, float %7194, float %7158, float %7159, float %7160)  ; Dot3(ax,ay,az,bx,by,bz)
  %7240 = fmul fast float %7239, 5.000000e-01
  %7241 = fadd fast float %7240, 5.000000e-01
  %7242 = uitofp i32 %7170 to float
  %7243 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %15, %dx.types.ResourceProperties { i32 6, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture1DArray<F32>
  %7244 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %35, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7245 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7243, %dx.types.Handle %7244, float %7241, float %7242, float undef, float undef, i32 0, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7246 = extractvalue %dx.types.ResRet.f32 %7245, 0
  br label %7247

; <label>:7247                                    ; preds = %7238, %7182
  %7248 = phi float [ %7246, %7238 ], [ 1.000000e+00, %7182 ]
  %7249 = fmul fast float %7248, %7228
  %7250 = call float @dx.op.binary.f32(i32 35, float %7162, float %6316)  ; FMax(a,b)
  %7251 = icmp ugt i32 %7173, 65535
  %7252 = call float @dx.op.dot3.f32(i32 55, float %5805, float %5808, float %5811, float %7192, float %7193, float %7194)  ; Dot3(ax,ay,az,bx,by,bz)
  %7253 = select i1 %7251, float %5846, float 0.000000e+00
  %7254 = fcmp fast ogt float %7249, 0.000000e+00
  br i1 %7254, label %7255, label %7370

; <label>:7255                                    ; preds = %7247
  %7256 = fcmp fast ogt float %7253, 0.000000e+00
  %7257 = fcmp fast ogt float %7252, 0.000000e+00
  %7258 = or i1 %7256, %7257
  br i1 %7258, label %7259, label %7370

; <label>:7259                                    ; preds = %7255
  %7260 = fcmp fast ole float %7252, 0.000000e+00
  %7261 = fcmp fast oeq float %7253, 0.000000e+00
  %7262 = and i1 %7261, %7260
  br i1 %7262, label %7332, label %7263

; <label>:7263                                    ; preds = %7259
  %7264 = call float @dx.op.dot3.f32(i32 55, float %7192, float %7193, float %7194, float %4511, float %4512, float %4513)  ; Dot3(ax,ay,az,bx,by,bz)
  %7265 = fmul fast float %7264, 2.000000e+00
  %7266 = fadd fast float %7265, 2.000000e+00
  %7267 = call float @dx.op.unary.f32(i32 25, float %7266)  ; Rsqrt(value)
  %7268 = call float @dx.op.unary.f32(i32 7, float %7252)  ; Saturate(value)
  %7269 = fadd fast float %7268, %6308
  %7270 = fmul fast float %7269, %7267
  %7271 = fmul fast float %7267, 5.000000e-01
  %7272 = fmul fast float %7271, %7266
  %7273 = call float @dx.op.binary.f32(i32 35, float %6308, float 0x3FAAC710C0000000)  ; FMax(a,b)
  %7274 = call float @dx.op.unary.f32(i32 7, float %7273)  ; Saturate(value)
  %7275 = fsub fast float 1.000000e+00, %7272
  %7276 = call float @dx.op.unary.f32(i32 7, float %7275)  ; Saturate(value)
  %7277 = fmul fast float %7250, %7250
  %7278 = fadd fast float %7274, %7252
  %7279 = fmul fast float %7252, 2.000000e+00
  %7280 = fmul fast float %7279, %7274
  %7281 = fsub fast float %7278, %7280
  %7282 = fmul fast float %7281, %7250
  %7283 = fadd fast float %7282, %7280
  %7284 = fadd fast float %7277, -1.000000e+00
  %7285 = fmul fast float %7270, %7270
  %7286 = fmul fast float %7285, %7284
  %7287 = fadd fast float %7286, 1.000000e+00
  %7288 = fmul fast float %7287, %7287
  %7289 = fmul fast float %7288, 2.000000e+00
  %7290 = fmul fast float %7289, %7283
  %7291 = fdiv fast float 1.000000e+00, %7290
  %7292 = fmul fast float %7252, %7277
  %7293 = fmul fast float %7292, %7291
  %7294 = fcmp fast ogt float %7274, 0.000000e+00
  %7295 = select i1 %7294, float %7293, float 0.000000e+00
  %7296 = fmul float %7276, %7276
  %7297 = fmul float %7296, %7296
  %7298 = fmul fast float %7297, %7276
  %7299 = fmul fast float %7298, %7295
  %7300 = select i1 %7260, float 0.000000e+00, float %7295
  %7301 = select i1 %7260, float 0.000000e+00, float %7299
  %7302 = fmul fast float %7264, 5.000000e-01
  %7303 = fadd fast float %7302, 5.000000e-01
  %7304 = fmul fast float %7264, 0x3FC99999A0000000
  %7305 = fsub fast float 0x3FE6666660000000, %7304
  %7306 = fmul fast float %7303, %7305
  %7307 = fdiv fast float 5.000000e-01, %7270
  %7308 = fadd fast float %7307, 1.000000e+00
  %7309 = fmul fast float %7306, %7308
  %7310 = fsub fast float 1.000000e+00, %7252
  %7311 = call float @dx.op.unary.f32(i32 7, float %7310)  ; Saturate(value)
  %7312 = fmul float %7311, %7311
  %7313 = fmul float %7312, %7312
  %7314 = fmul fast float %7313, %7311
  %7315 = fsub fast float 1.000000e+00, %7314
  %7316 = fmul fast float %7315, 0x3FF0CCCCC0000000
  %7317 = fsub fast float 1.000000e+00, %7274
  %7318 = call float @dx.op.unary.f32(i32 7, float %7317)  ; Saturate(value)
  %7319 = fmul float %7318, %7318
  %7320 = fmul float %7319, %7319
  %7321 = fmul fast float %7320, %7318
  %7322 = fsub fast float 1.000000e+00, %7321
  %7323 = fmul fast float %7316, %7322
  %7324 = fsub fast float %7309, %7323
  %7325 = fmul fast float %7324, %7250
  %7326 = fadd fast float %7325, %7323
  %7327 = fmul fast float %7326, %7252
  %7328 = call float @dx.op.unary.f32(i32 7, float %7327)  ; Saturate(value)
  %7329 = fmul fast float %7250, 0x3FF23D70A0000000
  %7330 = fmul fast float %7329, %7252
  %7331 = call float @dx.op.binary.f32(i32 35, float 0.000000e+00, float %7330)  ; FMax(a,b)
  br label %7332

; <label>:7332                                    ; preds = %7263, %7259
  %7333 = phi float [ %7328, %7263 ], [ 0.000000e+00, %7259 ]
  %7334 = phi float [ %7331, %7263 ], [ 0.000000e+00, %7259 ]
  %7335 = phi float [ %7300, %7263 ], [ 0.000000e+00, %7259 ]
  %7336 = phi float [ %7301, %7263 ], [ 0.000000e+00, %7259 ]
  %7337 = fsub fast float -0.000000e+00, %7192
  %7338 = fsub fast float -0.000000e+00, %7193
  %7339 = fsub fast float -0.000000e+00, %7194
  %7340 = call float @dx.op.dot3.f32(i32 55, float %4511, float %4512, float %4513, float %7337, float %7338, float %7339)  ; Dot3(ax,ay,az,bx,by,bz)
  %7341 = call float @dx.op.unary.f32(i32 7, float %7340)  ; Saturate(value)
  %7342 = call float @dx.op.unary.f32(i32 23, float %7341)  ; Log(value)
  %7343 = fmul fast float %7342, 6.000000e+00
  %7344 = call float @dx.op.unary.f32(i32 21, float %7343)  ; Exp(value)
  %7345 = fmul fast float %7333, %6300
  %7346 = fsub fast float 1.000000e+00, %7345
  %7347 = fmul fast float %6300, %6300
  %7348 = fsub fast float 1.000000e+00, %7347
  %7349 = fmul fast float %7348, 2.500000e-01
  %7350 = fmul fast float %7346, %7346
  %7351 = fdiv fast float %7349, %7350
  %7352 = fmul fast float %7344, %6302
  %7353 = fsub fast float 1.000000e+00, %7352
  %7354 = fmul fast float %6302, %6302
  %7355 = fsub fast float 1.000000e+00, %7354
  %7356 = fmul fast float %7355, 2.500000e-01
  %7357 = fmul fast float %7353, %7353
  %7358 = fdiv fast float %7356, %7357
  %7359 = fsub fast float %7351, %7333
  %7360 = fmul fast float %7359, %7253
  %7361 = fmul fast float %7334, %7253
  %7362 = fadd fast float %7360, %7333
  %7363 = fsub fast float %7334, %7361
  %7364 = fmul fast float %7362, %7249
  %7365 = fmul fast float %7363, %7249
  %7366 = fmul fast float %7249, %7253
  %7367 = fmul fast float %7366, %7358
  %7368 = fmul fast float %7335, %7249
  %7369 = fmul fast float %7336, %7249
  br label %7370

; <label>:7370                                    ; preds = %7332, %7255, %7247
  %7371 = phi float [ %7364, %7332 ], [ 0.000000e+00, %7247 ], [ 0.000000e+00, %7255 ]
  %7372 = phi float [ %7365, %7332 ], [ 0.000000e+00, %7247 ], [ 0.000000e+00, %7255 ]
  %7373 = phi float [ %7367, %7332 ], [ 0.000000e+00, %7247 ], [ 0.000000e+00, %7255 ]
  %7374 = phi float [ %7368, %7332 ], [ 0.000000e+00, %7247 ], [ 0.000000e+00, %7255 ]
  %7375 = phi float [ %7369, %7332 ], [ 0.000000e+00, %7247 ], [ 0.000000e+00, %7255 ]
  %7376 = icmp ult i32 %7168, 256
  br i1 %7376, label %7377, label %8427, !dx.controlflow.hints !102

; <label>:7377                                    ; preds = %7370
  %7378 = icmp eq i32 %7229, 0
  br i1 %7378, label %7379, label %7469, !dx.controlflow.hints !103

; <label>:7379                                    ; preds = %7377
  %7380 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7381 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7382 = extractvalue %dx.types.ResRet.f32 %7381, 0
  %7383 = extractvalue %dx.types.ResRet.f32 %7381, 1
  %7384 = extractvalue %dx.types.ResRet.f32 %7381, 2
  %7385 = extractvalue %dx.types.ResRet.f32 %7381, 3
  %7386 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7387 = extractvalue %dx.types.ResRet.f32 %7386, 0
  %7388 = extractvalue %dx.types.ResRet.f32 %7386, 1
  %7389 = extractvalue %dx.types.ResRet.f32 %7386, 2
  %7390 = extractvalue %dx.types.ResRet.f32 %7386, 3
  %7391 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7392 = extractvalue %dx.types.ResRet.f32 %7391, 0
  %7393 = extractvalue %dx.types.ResRet.f32 %7391, 1
  %7394 = extractvalue %dx.types.ResRet.f32 %7391, 2
  %7395 = extractvalue %dx.types.ResRet.f32 %7391, 3
  %7396 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7397 = extractvalue %dx.types.ResRet.f32 %7396, 0
  %7398 = extractvalue %dx.types.ResRet.f32 %7396, 1
  %7399 = extractvalue %dx.types.ResRet.f32 %7396, 2
  %7400 = extractvalue %dx.types.ResRet.f32 %7396, 3
  %7401 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7402 = extractvalue %dx.types.ResRet.f32 %7401, 0
  %7403 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7404 = extractvalue %dx.types.ResRet.i32 %7403, 0
  %7405 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7380, i32 %7168, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7406 = extractvalue %dx.types.ResRet.f32 %7405, 0
  %7407 = fmul fast float %7382, %485
  %7408 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7387, float %7407)  ; FMad(a,b,c)
  %7409 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7392, float %7408)  ; FMad(a,b,c)
  %7410 = fadd fast float %7409, %7397
  %7411 = fmul fast float %7383, %485
  %7412 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7388, float %7411)  ; FMad(a,b,c)
  %7413 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7393, float %7412)  ; FMad(a,b,c)
  %7414 = fadd fast float %7413, %7398
  %7415 = fmul fast float %7384, %485
  %7416 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7389, float %7415)  ; FMad(a,b,c)
  %7417 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7394, float %7416)  ; FMad(a,b,c)
  %7418 = fadd fast float %7417, %7399
  %7419 = fmul fast float %7385, %485
  %7420 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7390, float %7419)  ; FMad(a,b,c)
  %7421 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7395, float %7420)  ; FMad(a,b,c)
  %7422 = fadd fast float %7421, %7400
  %7423 = fdiv fast float %7410, %7422
  %7424 = fdiv fast float %7414, %7422
  %7425 = fdiv fast float %7418, %7422
  %7426 = fmul fast float %7423, 2.000000e+00
  %7427 = fadd fast float %7426, -1.000000e+00
  %7428 = call float @dx.op.unary.f32(i32 6, float %7427)  ; FAbs(value)
  %7429 = fcmp fast ogt float %7428, 1.000000e+00
  br i1 %7429, label %8404, label %7430

; <label>:7430                                    ; preds = %7379
  %7431 = fmul fast float %7424, 2.000000e+00
  %7432 = fadd fast float %7431, -1.000000e+00
  %7433 = call float @dx.op.unary.f32(i32 6, float %7432)  ; FAbs(value)
  %7434 = fcmp fast ogt float %7433, 1.000000e+00
  %7435 = fcmp fast olt float %7422, 0.000000e+00
  %7436 = or i1 %7435, %7434
  %7437 = fcmp fast olt float %7425, 0.000000e+00
  %7438 = or i1 %7437, %7436
  br i1 %7438, label %8404, label %7439

; <label>:7439                                    ; preds = %7430
  br label %7442

; <label>:7440                                    ; preds = %7442
  %7441 = fmul fast float %7466, 0x3FD5555560000000
  br label %8404

; <label>:7442                                    ; preds = %7442, %7439
  %7443 = phi float [ %7466, %7442 ], [ 0.000000e+00, %7439 ]
  %7444 = phi i32 [ %7467, %7442 ], [ 0, %7439 ]
  %7445 = add nuw nsw i32 %7444, 40
  %7446 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %7445)  ; CBufferLoadLegacy(handle,regIndex)
  %7447 = extractvalue %dx.types.CBufRet.f32 %7446, 0
  %7448 = extractvalue %dx.types.CBufRet.f32 %7446, 1
  %7449 = fmul fast float %7447, %7402
  %7450 = fmul fast float %7448, %7402
  %7451 = call float @dx.op.dot2.f32(i32 54, float %7449, float %7450, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %7452 = fmul fast float %7450, %6139
  %7453 = fmul fast float %7449, %6140
  %7454 = fadd fast float %7451, %7423
  %7455 = fsub fast float %7424, %7453
  %7456 = fadd fast float %7455, %7452
  %7457 = uitofp i32 %7404 to float
  %7458 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7459 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7460 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7458, %dx.types.Handle %7459, float %7454, float %7456, float %7457, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7461 = extractvalue %dx.types.ResRet.f32 %7460, 0
  %7462 = fsub fast float %7425, %7461
  %7463 = fdiv fast float %7462, %7406
  %7464 = call float @dx.op.unary.f32(i32 21, float %7463)  ; Exp(value)
  %7465 = call float @dx.op.unary.f32(i32 7, float %7464)  ; Saturate(value)
  %7466 = fadd fast float %7465, %7443
  %7467 = add nuw nsw i32 %7444, 1
  %7468 = icmp eq i32 %7467, 3
  br i1 %7468, label %7440, label %7442, !llvm.loop !104

; <label>:7469                                    ; preds = %7377
  %7470 = icmp eq i32 %7229, 1
  br i1 %7470, label %7471, label %7575

; <label>:7471                                    ; preds = %7469
  %7472 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7473 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7474 = extractvalue %dx.types.ResRet.f32 %7473, 0
  %7475 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7476 = extractvalue %dx.types.ResRet.f32 %7475, 1
  %7477 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7478 = extractvalue %dx.types.ResRet.f32 %7477, 0
  %7479 = extractvalue %dx.types.ResRet.f32 %7477, 1
  %7480 = extractvalue %dx.types.ResRet.f32 %7477, 2
  %7481 = extractvalue %dx.types.ResRet.f32 %7477, 3
  %7482 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7483 = extractvalue %dx.types.ResRet.f32 %7482, 2
  %7484 = extractvalue %dx.types.ResRet.f32 %7482, 3
  %7485 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7486 = extractvalue %dx.types.ResRet.f32 %7485, 0
  %7487 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7488 = extractvalue %dx.types.ResRet.i32 %7487, 0
  %7489 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7472, i32 %7168, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7490 = extractvalue %dx.types.ResRet.f32 %7489, 0
  %7491 = fsub fast float %485, %7152
  %7492 = fsub fast float %486, %7153
  %7493 = fsub fast float %487, %7154
  %7494 = call float @dx.op.unary.f32(i32 6, float %7493)  ; FAbs(value)
  %7495 = call float @dx.op.unary.f32(i32 6, float %7492)  ; FAbs(value)
  %7496 = call float @dx.op.unary.f32(i32 6, float %7491)  ; FAbs(value)
  %7497 = call float @dx.op.binary.f32(i32 35, float %7496, float %7495)  ; FMax(a,b)
  %7498 = call float @dx.op.binary.f32(i32 35, float %7497, float %7494)  ; FMax(a,b)
  %7499 = fcmp fast ult float %7494, %7496
  %7500 = fcmp fast ult float %7494, %7495
  %7501 = or i1 %7499, %7500
  br i1 %7501, label %7505, label %7502

; <label>:7502                                    ; preds = %7471
  %7503 = fcmp fast olt float %7493, 0.000000e+00
  %7504 = select i1 %7503, float 5.000000e+00, float 4.000000e+00
  br label %7513

; <label>:7505                                    ; preds = %7471
  %7506 = fcmp fast ult float %7495, %7496
  br i1 %7506, label %7510, label %7507

; <label>:7507                                    ; preds = %7505
  %7508 = fcmp fast olt float %7492, 0.000000e+00
  %7509 = select i1 %7508, float 3.000000e+00, float 2.000000e+00
  br label %7513

; <label>:7510                                    ; preds = %7505
  %7511 = fcmp fast olt float %7491, 0.000000e+00
  %7512 = select i1 %7511, float 1.000000e+00, float 0.000000e+00
  br label %7513

; <label>:7513                                    ; preds = %7510, %7507, %7502
  %7514 = phi float [ %7504, %7502 ], [ %7509, %7507 ], [ %7512, %7510 ]
  %7515 = fptosi float %7514 to i32
  %7516 = add nsw i32 %7515, %7488
  %7517 = ashr i32 %7515, 1
  %7518 = icmp eq i32 %7517, 0
  br i1 %7518, label %7523, label %7519

; <label>:7519                                    ; preds = %7513
  %7520 = icmp eq i32 %7517, 1
  %7521 = select i1 %7520, float %7491, float %7492
  %7522 = select i1 %7520, float %7493, float %7491
  br label %7523

; <label>:7523                                    ; preds = %7519, %7513
  %7524 = phi float [ %7521, %7519 ], [ %7493, %7513 ]
  %7525 = phi float [ %7522, %7519 ], [ %7492, %7513 ]
  %7526 = and i32 %7515, 1
  %7527 = icmp ne i32 %7526, 0
  %7528 = select i1 %7527, float %7525, float %7524
  %7529 = select i1 %7527, float %7524, float %7525
  %7530 = fsub fast float -0.000000e+00, %7498
  %7531 = fmul fast float %7528, %7474
  %7532 = fmul fast float %7478, %7530
  %7533 = fadd fast float %7531, %7532
  %7534 = fmul fast float %7529, %7476
  %7535 = fmul fast float %7479, %7530
  %7536 = fadd fast float %7534, %7535
  %7537 = fmul fast float %7480, %7530
  %7538 = fadd fast float %7537, %7483
  %7539 = fmul fast float %7481, %7530
  %7540 = fadd fast float %7539, %7484
  %7541 = fdiv fast float %7533, %7540
  %7542 = fdiv fast float %7536, %7540
  %7543 = fdiv fast float %7538, %7540
  %7544 = fcmp fast ogt float %7543, 1.000000e+00
  br i1 %7544, label %8404, label %7545, !dx.controlflow.hints !105

; <label>:7545                                    ; preds = %7523
  br label %7548

; <label>:7546                                    ; preds = %7548
  %7547 = fmul fast float %7572, 0x3FD5555560000000
  br label %8404

; <label>:7548                                    ; preds = %7548, %7545
  %7549 = phi float [ %7572, %7548 ], [ 0.000000e+00, %7545 ]
  %7550 = phi i32 [ %7573, %7548 ], [ 0, %7545 ]
  %7551 = add nuw nsw i32 %7550, 40
  %7552 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %7551)  ; CBufferLoadLegacy(handle,regIndex)
  %7553 = extractvalue %dx.types.CBufRet.f32 %7552, 0
  %7554 = extractvalue %dx.types.CBufRet.f32 %7552, 1
  %7555 = fmul fast float %7553, %7486
  %7556 = fmul fast float %7554, %7486
  %7557 = call float @dx.op.dot2.f32(i32 54, float %7555, float %7556, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %7558 = fmul fast float %7556, %6139
  %7559 = fmul fast float %7555, %6140
  %7560 = fadd fast float %7557, %7541
  %7561 = fsub fast float %7542, %7559
  %7562 = fadd fast float %7561, %7558
  %7563 = uitofp i32 %7516 to float
  %7564 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7565 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7566 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7564, %dx.types.Handle %7565, float %7560, float %7562, float %7563, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7567 = extractvalue %dx.types.ResRet.f32 %7566, 0
  %7568 = fsub fast float %7543, %7567
  %7569 = fdiv fast float %7568, %7490
  %7570 = call float @dx.op.unary.f32(i32 21, float %7569)  ; Exp(value)
  %7571 = call float @dx.op.unary.f32(i32 7, float %7570)  ; Saturate(value)
  %7572 = fadd fast float %7571, %7549
  %7573 = add nuw nsw i32 %7550, 1
  %7574 = icmp eq i32 %7573, 3
  br i1 %7574, label %7546, label %7548, !llvm.loop !106

; <label>:7575                                    ; preds = %7469
  %7576 = icmp eq i32 %7229, 3
  br i1 %7576, label %7577, label %7727

; <label>:7577                                    ; preds = %7575
  %7578 = add i32 %7168, 1
  %7579 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7580 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7581 = extractvalue %dx.types.ResRet.f32 %7580, 0
  %7582 = extractvalue %dx.types.ResRet.f32 %7580, 1
  %7583 = extractvalue %dx.types.ResRet.f32 %7580, 2
  %7584 = extractvalue %dx.types.ResRet.f32 %7580, 3
  %7585 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7586 = extractvalue %dx.types.ResRet.f32 %7585, 0
  %7587 = extractvalue %dx.types.ResRet.f32 %7585, 1
  %7588 = extractvalue %dx.types.ResRet.f32 %7585, 2
  %7589 = extractvalue %dx.types.ResRet.f32 %7585, 3
  %7590 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7591 = extractvalue %dx.types.ResRet.f32 %7590, 0
  %7592 = extractvalue %dx.types.ResRet.f32 %7590, 1
  %7593 = extractvalue %dx.types.ResRet.f32 %7590, 2
  %7594 = extractvalue %dx.types.ResRet.f32 %7590, 3
  %7595 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7596 = extractvalue %dx.types.ResRet.f32 %7595, 0
  %7597 = extractvalue %dx.types.ResRet.f32 %7595, 1
  %7598 = extractvalue %dx.types.ResRet.f32 %7595, 2
  %7599 = extractvalue %dx.types.ResRet.f32 %7595, 3
  %7600 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7601 = extractvalue %dx.types.ResRet.f32 %7600, 0
  %7602 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7603 = extractvalue %dx.types.ResRet.i32 %7602, 0
  %7604 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7578, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7605 = extractvalue %dx.types.ResRet.f32 %7604, 0
  %7606 = fmul fast float %7581, %485
  %7607 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7586, float %7606)  ; FMad(a,b,c)
  %7608 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7591, float %7607)  ; FMad(a,b,c)
  %7609 = fadd fast float %7608, %7596
  %7610 = fmul fast float %7582, %485
  %7611 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7587, float %7610)  ; FMad(a,b,c)
  %7612 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7592, float %7611)  ; FMad(a,b,c)
  %7613 = fadd fast float %7612, %7597
  %7614 = fmul fast float %7583, %485
  %7615 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7588, float %7614)  ; FMad(a,b,c)
  %7616 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7593, float %7615)  ; FMad(a,b,c)
  %7617 = fadd fast float %7616, %7598
  %7618 = fmul fast float %7584, %485
  %7619 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7589, float %7618)  ; FMad(a,b,c)
  %7620 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7594, float %7619)  ; FMad(a,b,c)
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
  %7632 = fmul fast float %6140, %6139
  %7633 = call float @dx.op.unary.f32(i32 6, float %7632)  ; FAbs(value)
  %7634 = fmul fast float %7633, 0x3FC99999A0000000
  %7635 = fsub fast float 1.000000e+00, %7634
  %7636 = fcmp fast ogt float %7631, %7635
  br i1 %7636, label %7637, label %7679

; <label>:7637                                    ; preds = %7577
  %7638 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7639 = extractvalue %dx.types.ResRet.f32 %7638, 0
  %7640 = extractvalue %dx.types.ResRet.f32 %7638, 1
  %7641 = extractvalue %dx.types.ResRet.f32 %7638, 2
  %7642 = extractvalue %dx.types.ResRet.f32 %7638, 3
  %7643 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7644 = extractvalue %dx.types.ResRet.f32 %7643, 0
  %7645 = extractvalue %dx.types.ResRet.f32 %7643, 1
  %7646 = extractvalue %dx.types.ResRet.f32 %7643, 2
  %7647 = extractvalue %dx.types.ResRet.f32 %7643, 3
  %7648 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7649 = extractvalue %dx.types.ResRet.f32 %7648, 0
  %7650 = extractvalue %dx.types.ResRet.f32 %7648, 1
  %7651 = extractvalue %dx.types.ResRet.f32 %7648, 2
  %7652 = extractvalue %dx.types.ResRet.f32 %7648, 3
  %7653 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7579, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7654 = extractvalue %dx.types.ResRet.f32 %7653, 0
  %7655 = extractvalue %dx.types.ResRet.f32 %7653, 1
  %7656 = extractvalue %dx.types.ResRet.f32 %7653, 2
  %7657 = extractvalue %dx.types.ResRet.f32 %7653, 3
  %7658 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7579, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7659 = extractvalue %dx.types.ResRet.i32 %7658, 0
  %7660 = fmul fast float %7639, %485
  %7661 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7644, float %7660)  ; FMad(a,b,c)
  %7662 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7649, float %7661)  ; FMad(a,b,c)
  %7663 = fadd fast float %7662, %7654
  %7664 = fmul fast float %7640, %485
  %7665 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7645, float %7664)  ; FMad(a,b,c)
  %7666 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7650, float %7665)  ; FMad(a,b,c)
  %7667 = fadd fast float %7666, %7655
  %7668 = fmul fast float %7641, %485
  %7669 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7646, float %7668)  ; FMad(a,b,c)
  %7670 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7651, float %7669)  ; FMad(a,b,c)
  %7671 = fadd fast float %7670, %7656
  %7672 = fmul fast float %7642, %485
  %7673 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7647, float %7672)  ; FMad(a,b,c)
  %7674 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7652, float %7673)  ; FMad(a,b,c)
  %7675 = fadd fast float %7674, %7657
  %7676 = fdiv fast float %7663, %7675
  %7677 = fdiv fast float %7667, %7675
  %7678 = fdiv fast float %7671, %7675
  br label %7679

; <label>:7679                                    ; preds = %7637, %7577
  %7680 = phi i32 [ %7659, %7637 ], [ %7603, %7577 ]
  %7681 = phi float [ %7676, %7637 ], [ %7622, %7577 ]
  %7682 = phi float [ %7677, %7637 ], [ %7623, %7577 ]
  %7683 = phi float [ %7678, %7637 ], [ %7624, %7577 ]
  %7684 = phi float [ %7675, %7637 ], [ %7621, %7577 ]
  %7685 = fmul fast float %7682, 2.000000e+00
  %7686 = fadd fast float %7685, -1.000000e+00
  %7687 = call float @dx.op.unary.f32(i32 6, float %7686)  ; FAbs(value)
  %7688 = fmul fast float %7681, 2.000000e+00
  %7689 = fadd fast float %7688, -1.000000e+00
  %7690 = call float @dx.op.unary.f32(i32 6, float %7689)  ; FAbs(value)
  %7691 = call float @dx.op.binary.f32(i32 35, float %7690, float %7687)  ; FMax(a,b)
  %7692 = fcmp fast ogt float %7691, 1.000000e+00
  %7693 = fcmp fast olt float %7684, 0.000000e+00
  %7694 = or i1 %7693, %7692
  %7695 = fcmp fast olt float %7683, 0.000000e+00
  %7696 = or i1 %7695, %7694
  br i1 %7696, label %8404, label %7697

; <label>:7697                                    ; preds = %7679
  br label %7700

; <label>:7698                                    ; preds = %7700
  %7699 = fmul fast float %7724, 0x3FD5555560000000
  br label %8404

; <label>:7700                                    ; preds = %7700, %7697
  %7701 = phi float [ %7724, %7700 ], [ 0.000000e+00, %7697 ]
  %7702 = phi i32 [ %7725, %7700 ], [ 0, %7697 ]
  %7703 = add nuw nsw i32 %7702, 40
  %7704 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %7703)  ; CBufferLoadLegacy(handle,regIndex)
  %7705 = extractvalue %dx.types.CBufRet.f32 %7704, 0
  %7706 = extractvalue %dx.types.CBufRet.f32 %7704, 1
  %7707 = fmul fast float %7705, %7601
  %7708 = fmul fast float %7706, %7601
  %7709 = call float @dx.op.dot2.f32(i32 54, float %7707, float %7708, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %7710 = fmul fast float %7708, %6139
  %7711 = fmul fast float %7707, %6140
  %7712 = fadd fast float %7709, %7681
  %7713 = fsub fast float %7682, %7711
  %7714 = fadd fast float %7713, %7710
  %7715 = uitofp i32 %7680 to float
  %7716 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7717 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7718 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7716, %dx.types.Handle %7717, float %7712, float %7714, float %7715, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7719 = extractvalue %dx.types.ResRet.f32 %7718, 0
  %7720 = fsub fast float %7683, %7719
  %7721 = fdiv fast float %7720, %7605
  %7722 = call float @dx.op.unary.f32(i32 21, float %7721)  ; Exp(value)
  %7723 = call float @dx.op.unary.f32(i32 7, float %7722)  ; Saturate(value)
  %7724 = fadd fast float %7723, %7701
  %7725 = add nuw nsw i32 %7702, 1
  %7726 = icmp eq i32 %7725, 3
  br i1 %7726, label %7698, label %7700, !llvm.loop !107

; <label>:7727                                    ; preds = %7575
  %7728 = icmp eq i32 %7229, 4
  br i1 %7728, label %7729, label %7810

; <label>:7729                                    ; preds = %7727
  %7730 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7731 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7732 = extractvalue %dx.types.ResRet.f32 %7731, 0
  %7733 = extractvalue %dx.types.ResRet.f32 %7731, 1
  %7734 = extractvalue %dx.types.ResRet.f32 %7731, 2
  %7735 = extractvalue %dx.types.ResRet.f32 %7731, 3
  %7736 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7737 = extractvalue %dx.types.ResRet.f32 %7736, 0
  %7738 = extractvalue %dx.types.ResRet.f32 %7736, 1
  %7739 = extractvalue %dx.types.ResRet.f32 %7736, 2
  %7740 = extractvalue %dx.types.ResRet.f32 %7736, 3
  %7741 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7742 = extractvalue %dx.types.ResRet.f32 %7741, 0
  %7743 = extractvalue %dx.types.ResRet.f32 %7741, 1
  %7744 = extractvalue %dx.types.ResRet.f32 %7741, 2
  %7745 = extractvalue %dx.types.ResRet.f32 %7741, 3
  %7746 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7747 = extractvalue %dx.types.ResRet.f32 %7746, 0
  %7748 = extractvalue %dx.types.ResRet.f32 %7746, 1
  %7749 = extractvalue %dx.types.ResRet.f32 %7746, 2
  %7750 = extractvalue %dx.types.ResRet.f32 %7746, 3
  %7751 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7752 = extractvalue %dx.types.ResRet.f32 %7751, 0
  %7753 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7754 = extractvalue %dx.types.ResRet.i32 %7753, 0
  %7755 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7730, i32 %7168, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7756 = extractvalue %dx.types.ResRet.f32 %7755, 0
  %7757 = fmul fast float %7732, %485
  %7758 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7737, float %7757)  ; FMad(a,b,c)
  %7759 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7742, float %7758)  ; FMad(a,b,c)
  %7760 = fadd fast float %7759, %7747
  %7761 = fmul fast float %7733, %485
  %7762 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7738, float %7761)  ; FMad(a,b,c)
  %7763 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7743, float %7762)  ; FMad(a,b,c)
  %7764 = fadd fast float %7763, %7748
  %7765 = fmul fast float %7734, %485
  %7766 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7739, float %7765)  ; FMad(a,b,c)
  %7767 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7744, float %7766)  ; FMad(a,b,c)
  %7768 = fadd fast float %7767, %7749
  %7769 = fmul fast float %7735, %485
  %7770 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7740, float %7769)  ; FMad(a,b,c)
  %7771 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7745, float %7770)  ; FMad(a,b,c)
  %7772 = fadd fast float %7771, %7750
  %7773 = fdiv fast float %7760, %7772
  %7774 = fdiv fast float %7764, %7772
  %7775 = fdiv fast float %7768, %7772
  %7776 = fmul fast float %7773, 2.000000e+00
  %7777 = fadd fast float %7776, -1.000000e+00
  %7778 = call float @dx.op.unary.f32(i32 6, float %7777)  ; FAbs(value)
  %7779 = fcmp fast ogt float %7778, 1.000000e+00
  br i1 %7779, label %8404, label %7780

; <label>:7780                                    ; preds = %7729
  %7781 = fmul fast float %7774, 2.000000e+00
  %7782 = fadd fast float %7781, -1.000000e+00
  %7783 = call float @dx.op.unary.f32(i32 6, float %7782)  ; FAbs(value)
  %7784 = fcmp fast ogt float %7783, 1.000000e+00
  %7785 = fcmp fast olt float %7772, 0.000000e+00
  %7786 = or i1 %7785, %7784
  %7787 = fcmp fast olt float %7775, 0.000000e+00
  %7788 = or i1 %7787, %7786
  br i1 %7788, label %8404, label %7789

; <label>:7789                                    ; preds = %7780
  %7790 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7791 = extractvalue %dx.types.CBufRet.f32 %7790, 0
  %7792 = extractvalue %dx.types.CBufRet.f32 %7790, 1
  %7793 = fmul fast float %7791, %7752
  %7794 = fmul fast float %7792, %7752
  %7795 = call float @dx.op.dot2.f32(i32 54, float %7793, float %7794, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %7796 = fmul fast float %7794, %6139
  %7797 = fmul fast float %7793, %6140
  %7798 = fadd fast float %7795, %7773
  %7799 = fsub fast float %7774, %7797
  %7800 = fadd fast float %7799, %7796
  %7801 = uitofp i32 %7754 to float
  %7802 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7803 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7804 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7802, %dx.types.Handle %7803, float %7798, float %7800, float %7801, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7805 = extractvalue %dx.types.ResRet.f32 %7804, 0
  %7806 = fsub fast float %7775, %7805
  %7807 = fdiv fast float %7806, %7756
  %7808 = call float @dx.op.unary.f32(i32 21, float %7807)  ; Exp(value)
  %7809 = call float @dx.op.unary.f32(i32 7, float %7808)  ; Saturate(value)
  br label %8404

; <label>:7810                                    ; preds = %7727
  %7811 = icmp eq i32 %7229, 5
  br i1 %7811, label %7812, label %7907

; <label>:7812                                    ; preds = %7810
  %7813 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7814 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7815 = extractvalue %dx.types.ResRet.f32 %7814, 0
  %7816 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7817 = extractvalue %dx.types.ResRet.f32 %7816, 1
  %7818 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7819 = extractvalue %dx.types.ResRet.f32 %7818, 0
  %7820 = extractvalue %dx.types.ResRet.f32 %7818, 1
  %7821 = extractvalue %dx.types.ResRet.f32 %7818, 2
  %7822 = extractvalue %dx.types.ResRet.f32 %7818, 3
  %7823 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7824 = extractvalue %dx.types.ResRet.f32 %7823, 2
  %7825 = extractvalue %dx.types.ResRet.f32 %7823, 3
  %7826 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7827 = extractvalue %dx.types.ResRet.f32 %7826, 0
  %7828 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7829 = extractvalue %dx.types.ResRet.i32 %7828, 0
  %7830 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7813, i32 %7168, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7831 = extractvalue %dx.types.ResRet.f32 %7830, 0
  %7832 = fsub fast float %485, %7152
  %7833 = fsub fast float %486, %7153
  %7834 = fsub fast float %487, %7154
  %7835 = call float @dx.op.unary.f32(i32 6, float %7834)  ; FAbs(value)
  %7836 = call float @dx.op.unary.f32(i32 6, float %7833)  ; FAbs(value)
  %7837 = call float @dx.op.unary.f32(i32 6, float %7832)  ; FAbs(value)
  %7838 = call float @dx.op.binary.f32(i32 35, float %7837, float %7836)  ; FMax(a,b)
  %7839 = call float @dx.op.binary.f32(i32 35, float %7838, float %7835)  ; FMax(a,b)
  %7840 = fcmp fast ult float %7835, %7837
  %7841 = fcmp fast ult float %7835, %7836
  %7842 = or i1 %7840, %7841
  br i1 %7842, label %7846, label %7843

; <label>:7843                                    ; preds = %7812
  %7844 = fcmp fast olt float %7834, 0.000000e+00
  %7845 = select i1 %7844, float 5.000000e+00, float 4.000000e+00
  br label %7854

; <label>:7846                                    ; preds = %7812
  %7847 = fcmp fast ult float %7836, %7837
  br i1 %7847, label %7851, label %7848

; <label>:7848                                    ; preds = %7846
  %7849 = fcmp fast olt float %7833, 0.000000e+00
  %7850 = select i1 %7849, float 3.000000e+00, float 2.000000e+00
  br label %7854

; <label>:7851                                    ; preds = %7846
  %7852 = fcmp fast olt float %7832, 0.000000e+00
  %7853 = select i1 %7852, float 1.000000e+00, float 0.000000e+00
  br label %7854

; <label>:7854                                    ; preds = %7851, %7848, %7843
  %7855 = phi float [ %7845, %7843 ], [ %7850, %7848 ], [ %7853, %7851 ]
  %7856 = fptosi float %7855 to i32
  %7857 = add nsw i32 %7856, %7829
  %7858 = ashr i32 %7856, 1
  %7859 = icmp eq i32 %7858, 0
  br i1 %7859, label %7864, label %7860

; <label>:7860                                    ; preds = %7854
  %7861 = icmp eq i32 %7858, 1
  %7862 = select i1 %7861, float %7832, float %7833
  %7863 = select i1 %7861, float %7834, float %7832
  br label %7864

; <label>:7864                                    ; preds = %7860, %7854
  %7865 = phi float [ %7862, %7860 ], [ %7834, %7854 ]
  %7866 = phi float [ %7863, %7860 ], [ %7833, %7854 ]
  %7867 = and i32 %7856, 1
  %7868 = icmp ne i32 %7867, 0
  %7869 = fsub fast float -0.000000e+00, %7839
  %7870 = fmul fast float %7821, %7869
  %7871 = fadd fast float %7870, %7824
  %7872 = fmul fast float %7822, %7869
  %7873 = fadd fast float %7872, %7825
  %7874 = fdiv fast float %7871, %7873
  %7875 = fcmp fast ogt float %7874, 1.000000e+00
  br i1 %7875, label %8404, label %7876, !dx.controlflow.hints !108

; <label>:7876                                    ; preds = %7864
  %7877 = select i1 %7868, float %7865, float %7866
  %7878 = fmul fast float %7877, %7817
  %7879 = fmul fast float %7820, %7869
  %7880 = fadd fast float %7878, %7879
  %7881 = fdiv fast float %7880, %7873
  %7882 = select i1 %7868, float %7866, float %7865
  %7883 = fmul fast float %7882, %7815
  %7884 = fmul fast float %7819, %7869
  %7885 = fadd fast float %7883, %7884
  %7886 = fdiv fast float %7885, %7873
  %7887 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %7888 = extractvalue %dx.types.CBufRet.f32 %7887, 0
  %7889 = extractvalue %dx.types.CBufRet.f32 %7887, 1
  %7890 = fmul fast float %7888, %7827
  %7891 = fmul fast float %7889, %7827
  %7892 = call float @dx.op.dot2.f32(i32 54, float %7890, float %7891, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %7893 = fmul fast float %7891, %6139
  %7894 = fmul fast float %7890, %6140
  %7895 = fadd fast float %7892, %7886
  %7896 = fsub fast float %7881, %7894
  %7897 = fadd fast float %7896, %7893
  %7898 = uitofp i32 %7857 to float
  %7899 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %7900 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %7901 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %7899, %dx.types.Handle %7900, float %7895, float %7897, float %7898, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %7902 = extractvalue %dx.types.ResRet.f32 %7901, 0
  %7903 = fsub fast float %7874, %7902
  %7904 = fdiv fast float %7903, %7831
  %7905 = call float @dx.op.unary.f32(i32 21, float %7904)  ; Exp(value)
  %7906 = call float @dx.op.unary.f32(i32 7, float %7905)  ; Saturate(value)
  br label %8404

; <label>:7907                                    ; preds = %7810
  %7908 = icmp eq i32 %7229, 7
  br i1 %7908, label %7909, label %8050

; <label>:7909                                    ; preds = %7907
  %7910 = add i32 %7168, 1
  %7911 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %7912 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7913 = extractvalue %dx.types.ResRet.f32 %7912, 0
  %7914 = extractvalue %dx.types.ResRet.f32 %7912, 1
  %7915 = extractvalue %dx.types.ResRet.f32 %7912, 2
  %7916 = extractvalue %dx.types.ResRet.f32 %7912, 3
  %7917 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7918 = extractvalue %dx.types.ResRet.f32 %7917, 0
  %7919 = extractvalue %dx.types.ResRet.f32 %7917, 1
  %7920 = extractvalue %dx.types.ResRet.f32 %7917, 2
  %7921 = extractvalue %dx.types.ResRet.f32 %7917, 3
  %7922 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7923 = extractvalue %dx.types.ResRet.f32 %7922, 0
  %7924 = extractvalue %dx.types.ResRet.f32 %7922, 1
  %7925 = extractvalue %dx.types.ResRet.f32 %7922, 2
  %7926 = extractvalue %dx.types.ResRet.f32 %7922, 3
  %7927 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7928 = extractvalue %dx.types.ResRet.f32 %7927, 0
  %7929 = extractvalue %dx.types.ResRet.f32 %7927, 1
  %7930 = extractvalue %dx.types.ResRet.f32 %7927, 2
  %7931 = extractvalue %dx.types.ResRet.f32 %7927, 3
  %7932 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7933 = extractvalue %dx.types.ResRet.f32 %7932, 0
  %7934 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7935 = extractvalue %dx.types.ResRet.i32 %7934, 0
  %7936 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7910, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7937 = extractvalue %dx.types.ResRet.f32 %7936, 0
  %7938 = fmul fast float %7913, %485
  %7939 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7918, float %7938)  ; FMad(a,b,c)
  %7940 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7923, float %7939)  ; FMad(a,b,c)
  %7941 = fadd fast float %7940, %7928
  %7942 = fmul fast float %7914, %485
  %7943 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7919, float %7942)  ; FMad(a,b,c)
  %7944 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7924, float %7943)  ; FMad(a,b,c)
  %7945 = fadd fast float %7944, %7929
  %7946 = fmul fast float %7915, %485
  %7947 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7920, float %7946)  ; FMad(a,b,c)
  %7948 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7925, float %7947)  ; FMad(a,b,c)
  %7949 = fadd fast float %7948, %7930
  %7950 = fmul fast float %7916, %485
  %7951 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7921, float %7950)  ; FMad(a,b,c)
  %7952 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7926, float %7951)  ; FMad(a,b,c)
  %7953 = fadd fast float %7952, %7931
  %7954 = fdiv fast float %7941, %7953
  %7955 = fdiv fast float %7945, %7953
  %7956 = fdiv fast float %7949, %7953
  %7957 = fmul fast float %7955, 2.000000e+00
  %7958 = fadd fast float %7957, -1.000000e+00
  %7959 = call float @dx.op.unary.f32(i32 6, float %7958)  ; FAbs(value)
  %7960 = fmul fast float %7954, 2.000000e+00
  %7961 = fadd fast float %7960, -1.000000e+00
  %7962 = call float @dx.op.unary.f32(i32 6, float %7961)  ; FAbs(value)
  %7963 = call float @dx.op.binary.f32(i32 35, float %7962, float %7959)  ; FMax(a,b)
  %7964 = fmul fast float %6140, %6139
  %7965 = call float @dx.op.unary.f32(i32 6, float %7964)  ; FAbs(value)
  %7966 = fmul fast float %7965, 0x3FC99999A0000000
  %7967 = fsub fast float 1.000000e+00, %7966
  %7968 = fcmp fast ogt float %7963, %7967
  br i1 %7968, label %7969, label %8011

; <label>:7969                                    ; preds = %7909
  %7970 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7971 = extractvalue %dx.types.ResRet.f32 %7970, 0
  %7972 = extractvalue %dx.types.ResRet.f32 %7970, 1
  %7973 = extractvalue %dx.types.ResRet.f32 %7970, 2
  %7974 = extractvalue %dx.types.ResRet.f32 %7970, 3
  %7975 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7976 = extractvalue %dx.types.ResRet.f32 %7975, 0
  %7977 = extractvalue %dx.types.ResRet.f32 %7975, 1
  %7978 = extractvalue %dx.types.ResRet.f32 %7975, 2
  %7979 = extractvalue %dx.types.ResRet.f32 %7975, 3
  %7980 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7981 = extractvalue %dx.types.ResRet.f32 %7980, 0
  %7982 = extractvalue %dx.types.ResRet.f32 %7980, 1
  %7983 = extractvalue %dx.types.ResRet.f32 %7980, 2
  %7984 = extractvalue %dx.types.ResRet.f32 %7980, 3
  %7985 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %7911, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7986 = extractvalue %dx.types.ResRet.f32 %7985, 0
  %7987 = extractvalue %dx.types.ResRet.f32 %7985, 1
  %7988 = extractvalue %dx.types.ResRet.f32 %7985, 2
  %7989 = extractvalue %dx.types.ResRet.f32 %7985, 3
  %7990 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %7911, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %7991 = extractvalue %dx.types.ResRet.i32 %7990, 0
  %7992 = fmul fast float %7971, %485
  %7993 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7976, float %7992)  ; FMad(a,b,c)
  %7994 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7981, float %7993)  ; FMad(a,b,c)
  %7995 = fadd fast float %7994, %7986
  %7996 = fmul fast float %7972, %485
  %7997 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7977, float %7996)  ; FMad(a,b,c)
  %7998 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7982, float %7997)  ; FMad(a,b,c)
  %7999 = fadd fast float %7998, %7987
  %8000 = fmul fast float %7973, %485
  %8001 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7978, float %8000)  ; FMad(a,b,c)
  %8002 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7983, float %8001)  ; FMad(a,b,c)
  %8003 = fadd fast float %8002, %7988
  %8004 = fmul fast float %7974, %485
  %8005 = call float @dx.op.tertiary.f32(i32 46, float %486, float %7979, float %8004)  ; FMad(a,b,c)
  %8006 = call float @dx.op.tertiary.f32(i32 46, float %487, float %7984, float %8005)  ; FMad(a,b,c)
  %8007 = fadd fast float %8006, %7989
  %8008 = fdiv fast float %7995, %8007
  %8009 = fdiv fast float %7999, %8007
  %8010 = fdiv fast float %8003, %8007
  br label %8011

; <label>:8011                                    ; preds = %7969, %7909
  %8012 = phi float [ %8008, %7969 ], [ %7954, %7909 ]
  %8013 = phi float [ %8009, %7969 ], [ %7955, %7909 ]
  %8014 = phi float [ %8010, %7969 ], [ %7956, %7909 ]
  %8015 = phi float [ %8007, %7969 ], [ %7953, %7909 ]
  %8016 = phi i32 [ %7991, %7969 ], [ %7935, %7909 ]
  %8017 = fmul fast float %8013, 2.000000e+00
  %8018 = fadd fast float %8017, -1.000000e+00
  %8019 = call float @dx.op.unary.f32(i32 6, float %8018)  ; FAbs(value)
  %8020 = fmul fast float %8012, 2.000000e+00
  %8021 = fadd fast float %8020, -1.000000e+00
  %8022 = call float @dx.op.unary.f32(i32 6, float %8021)  ; FAbs(value)
  %8023 = call float @dx.op.binary.f32(i32 35, float %8022, float %8019)  ; FMax(a,b)
  %8024 = fcmp fast ogt float %8023, 1.000000e+00
  %8025 = fcmp fast olt float %8015, 0.000000e+00
  %8026 = or i1 %8025, %8024
  %8027 = fcmp fast olt float %8014, 0.000000e+00
  %8028 = or i1 %8027, %8026
  br i1 %8028, label %8404, label %8029

; <label>:8029                                    ; preds = %8011
  %8030 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8031 = extractvalue %dx.types.CBufRet.f32 %8030, 0
  %8032 = extractvalue %dx.types.CBufRet.f32 %8030, 1
  %8033 = fmul fast float %8031, %7933
  %8034 = fmul fast float %8032, %7933
  %8035 = call float @dx.op.dot2.f32(i32 54, float %8033, float %8034, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %8036 = fmul fast float %8034, %6139
  %8037 = fmul fast float %8033, %6140
  %8038 = fadd fast float %8035, %8012
  %8039 = fsub fast float %8013, %8037
  %8040 = fadd fast float %8039, %8036
  %8041 = uitofp i32 %8016 to float
  %8042 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8043 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8044 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8042, %dx.types.Handle %8043, float %8038, float %8040, float %8041, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8045 = extractvalue %dx.types.ResRet.f32 %8044, 0
  %8046 = fsub fast float %8014, %8045
  %8047 = fdiv fast float %8046, %7937
  %8048 = call float @dx.op.unary.f32(i32 21, float %8047)  ; Exp(value)
  %8049 = call float @dx.op.unary.f32(i32 7, float %8048)  ; Saturate(value)
  br label %8404

; <label>:8050                                    ; preds = %7907
  %8051 = icmp eq i32 %7229, 16
  br i1 %8051, label %8052, label %8196

; <label>:8052                                    ; preds = %8050
  %8053 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8054 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8055 = extractvalue %dx.types.ResRet.f32 %8054, 0
  %8056 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8057 = extractvalue %dx.types.ResRet.f32 %8056, 1
  %8058 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8059 = extractvalue %dx.types.ResRet.f32 %8058, 0
  %8060 = extractvalue %dx.types.ResRet.f32 %8058, 1
  %8061 = extractvalue %dx.types.ResRet.f32 %8058, 2
  %8062 = extractvalue %dx.types.ResRet.f32 %8058, 3
  %8063 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8064 = extractvalue %dx.types.ResRet.f32 %8063, 2
  %8065 = extractvalue %dx.types.ResRet.f32 %8063, 3
  %8066 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8067 = extractvalue %dx.types.ResRet.f32 %8066, 0
  %8068 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8069 = extractvalue %dx.types.ResRet.i32 %8068, 0
  %8070 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8053, i32 %7168, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8071 = extractvalue %dx.types.ResRet.f32 %8070, 0
  %8072 = fsub fast float %485, %7152
  %8073 = fsub fast float %486, %7153
  %8074 = fsub fast float %487, %7154
  %8075 = call float @dx.op.unary.f32(i32 6, float %8074)  ; FAbs(value)
  %8076 = call float @dx.op.unary.f32(i32 6, float %8073)  ; FAbs(value)
  %8077 = call float @dx.op.unary.f32(i32 6, float %8072)  ; FAbs(value)
  %8078 = call float @dx.op.binary.f32(i32 35, float %8077, float %8076)  ; FMax(a,b)
  %8079 = call float @dx.op.binary.f32(i32 35, float %8078, float %8075)  ; FMax(a,b)
  %8080 = fcmp fast ult float %8075, %8077
  %8081 = fcmp fast ult float %8075, %8076
  %8082 = or i1 %8080, %8081
  br i1 %8082, label %8086, label %8083

; <label>:8083                                    ; preds = %8052
  %8084 = fcmp fast olt float %8074, 0.000000e+00
  %8085 = select i1 %8084, float 5.000000e+00, float 4.000000e+00
  br label %8094

; <label>:8086                                    ; preds = %8052
  %8087 = fcmp fast ult float %8076, %8077
  br i1 %8087, label %8091, label %8088

; <label>:8088                                    ; preds = %8086
  %8089 = fcmp fast olt float %8073, 0.000000e+00
  %8090 = select i1 %8089, float 3.000000e+00, float 2.000000e+00
  br label %8094

; <label>:8091                                    ; preds = %8086
  %8092 = fcmp fast olt float %8072, 0.000000e+00
  %8093 = select i1 %8092, float 1.000000e+00, float 0.000000e+00
  br label %8094

; <label>:8094                                    ; preds = %8091, %8088, %8083
  %8095 = phi float [ %8085, %8083 ], [ %8090, %8088 ], [ %8093, %8091 ]
  %8096 = fptosi float %8095 to i32
  %8097 = add nsw i32 %8096, %8069
  %8098 = ashr i32 %8096, 1
  %8099 = icmp eq i32 %8098, 0
  br i1 %8099, label %8104, label %8100

; <label>:8100                                    ; preds = %8094
  %8101 = icmp eq i32 %8098, 1
  %8102 = select i1 %8101, float %8072, float %8073
  %8103 = select i1 %8101, float %8074, float %8072
  br label %8104

; <label>:8104                                    ; preds = %8100, %8094
  %8105 = phi float [ %8102, %8100 ], [ %8074, %8094 ]
  %8106 = phi float [ %8103, %8100 ], [ %8073, %8094 ]
  %8107 = and i32 %8096, 1
  %8108 = icmp ne i32 %8107, 0
  %8109 = fsub fast float -0.000000e+00, %8079
  %8110 = fmul fast float %8061, %8109
  %8111 = fadd fast float %8110, %8064
  %8112 = fmul fast float %8062, %8109
  %8113 = fadd fast float %8112, %8065
  %8114 = fdiv fast float %8111, %8113
  %8115 = fcmp fast ogt float %8114, 1.000000e+00
  br i1 %8115, label %8147, label %8116, !dx.controlflow.hints !108

; <label>:8116                                    ; preds = %8104
  %8117 = select i1 %8108, float %8105, float %8106
  %8118 = fmul fast float %8117, %8057
  %8119 = fmul fast float %8060, %8109
  %8120 = fadd fast float %8118, %8119
  %8121 = fdiv fast float %8120, %8113
  %8122 = select i1 %8108, float %8106, float %8105
  %8123 = fmul fast float %8122, %8055
  %8124 = fmul fast float %8059, %8109
  %8125 = fadd fast float %8123, %8124
  %8126 = fdiv fast float %8125, %8113
  %8127 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 40)  ; CBufferLoadLegacy(handle,regIndex)
  %8128 = extractvalue %dx.types.CBufRet.f32 %8127, 0
  %8129 = extractvalue %dx.types.CBufRet.f32 %8127, 1
  %8130 = fmul fast float %8128, %8067
  %8131 = fmul fast float %8129, %8067
  %8132 = call float @dx.op.dot2.f32(i32 54, float %8130, float %8131, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %8133 = fmul fast float %8131, %6139
  %8134 = fmul fast float %8130, %6140
  %8135 = fadd fast float %8132, %8126
  %8136 = fsub fast float %8121, %8134
  %8137 = fadd fast float %8136, %8133
  %8138 = uitofp i32 %8097 to float
  %8139 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %18, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8140 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8141 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8139, %dx.types.Handle %8140, float %8135, float %8137, float %8138, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8142 = extractvalue %dx.types.ResRet.f32 %8141, 0
  %8143 = fsub fast float %8114, %8142
  %8144 = fdiv fast float %8143, %8071
  %8145 = call float @dx.op.unary.f32(i32 21, float %8144)  ; Exp(value)
  %8146 = call float @dx.op.unary.f32(i32 7, float %8145)  ; Saturate(value)
  br label %8147

; <label>:8147                                    ; preds = %8116, %8104
  %8148 = phi float [ %8146, %8116 ], [ 1.000000e+00, %8104 ]
  %8149 = icmp eq i32 %7170, -1
  br i1 %8149, label %8404, label %8150

; <label>:8150                                    ; preds = %8147
  %8151 = fmul fast float %7158, %7158
  %8152 = fmul fast float %7159, %7159
  %8153 = fmul fast float %7160, %7160
  %8154 = fsub fast float 1.000000e+00, %8152
  %8155 = fsub fast float %8154, %8151
  %8156 = fsub fast float %8155, %8153
  %8157 = call float @dx.op.unary.f32(i32 7, float %8156)  ; Saturate(value)
  %8158 = call float @dx.op.unary.f32(i32 24, float %8157)  ; Sqrt(value)
  %8159 = fmul fast float %7159, %8074
  %8160 = fmul fast float %7160, %8073
  %8161 = fsub fast float %8159, %8160
  %8162 = fmul fast float %7160, %8072
  %8163 = fmul fast float %7158, %8074
  %8164 = fsub fast float %8162, %8163
  %8165 = fmul fast float %7158, %8073
  %8166 = fmul fast float %7159, %8072
  %8167 = fsub fast float %8165, %8166
  %8168 = fmul fast float %8161, 2.000000e+00
  %8169 = fmul fast float %8164, 2.000000e+00
  %8170 = fmul fast float %8167, 2.000000e+00
  %8171 = fmul fast float %8158, %8168
  %8172 = fmul fast float %8158, %8169
  %8173 = fmul fast float %8158, %8170
  %8174 = fmul fast float %8170, %7159
  %8175 = fmul fast float %8169, %7160
  %8176 = fmul fast float %8168, %7160
  %8177 = fmul fast float %8170, %7158
  %8178 = fmul fast float %8169, %7158
  %8179 = fmul fast float %8168, %7159
  %8180 = fsub fast float %8072, %8175
  %8181 = fadd fast float %8180, %8174
  %8182 = fadd fast float %8181, %8171
  %8183 = fsub fast float %8073, %8177
  %8184 = fadd fast float %8183, %8176
  %8185 = fadd fast float %8184, %8172
  %8186 = fsub fast float %8074, %8179
  %8187 = fadd fast float %8186, %8178
  %8188 = fadd fast float %8187, %8173
  %8189 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7170, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8190 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8189, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8191 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8192 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8190, %dx.types.Handle %8191, float %8182, float %8185, float %8188, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8193 = extractvalue %dx.types.ResRet.f32 %8192, 0
  %8194 = extractvalue %dx.types.ResRet.f32 %8192, 1
  %8195 = extractvalue %dx.types.ResRet.f32 %8192, 2
  br label %8404

; <label>:8196                                    ; preds = %8050
  %8197 = icmp eq i32 %7229, 12
  br i1 %8197, label %8198, label %8249

; <label>:8198                                    ; preds = %8196
  %8199 = icmp eq i32 %7170, -1
  br i1 %8199, label %8404, label %8200

; <label>:8200                                    ; preds = %8198
  %8201 = fmul fast float %7158, %7158
  %8202 = fmul fast float %7159, %7159
  %8203 = fmul fast float %7160, %7160
  %8204 = fsub fast float 1.000000e+00, %8202
  %8205 = fsub fast float %8204, %8201
  %8206 = fsub fast float %8205, %8203
  %8207 = call float @dx.op.unary.f32(i32 7, float %8206)  ; Saturate(value)
  %8208 = call float @dx.op.unary.f32(i32 24, float %8207)  ; Sqrt(value)
  %8209 = fsub fast float %485, %7152
  %8210 = fsub fast float %486, %7153
  %8211 = fsub fast float %487, %7154
  %8212 = fmul fast float %7159, %8211
  %8213 = fmul fast float %7160, %8210
  %8214 = fsub fast float %8212, %8213
  %8215 = fmul fast float %7160, %8209
  %8216 = fmul fast float %7158, %8211
  %8217 = fsub fast float %8215, %8216
  %8218 = fmul fast float %7158, %8210
  %8219 = fmul fast float %7159, %8209
  %8220 = fsub fast float %8218, %8219
  %8221 = fmul fast float %8214, 2.000000e+00
  %8222 = fmul fast float %8217, 2.000000e+00
  %8223 = fmul fast float %8220, 2.000000e+00
  %8224 = fmul fast float %8208, %8221
  %8225 = fmul fast float %8208, %8222
  %8226 = fmul fast float %8208, %8223
  %8227 = fmul fast float %8223, %7159
  %8228 = fmul fast float %8222, %7160
  %8229 = fmul fast float %8221, %7160
  %8230 = fmul fast float %8223, %7158
  %8231 = fmul fast float %8222, %7158
  %8232 = fmul fast float %8221, %7159
  %8233 = fsub fast float %8209, %8228
  %8234 = fadd fast float %8233, %8227
  %8235 = fadd fast float %8234, %8224
  %8236 = fsub fast float %8210, %8230
  %8237 = fadd fast float %8236, %8229
  %8238 = fadd fast float %8237, %8225
  %8239 = fsub fast float %8211, %8232
  %8240 = fadd fast float %8239, %8231
  %8241 = fadd fast float %8240, %8226
  %8242 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7170, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8243 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8242, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8244 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8245 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8243, %dx.types.Handle %8244, float %8235, float %8238, float %8241, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8246 = extractvalue %dx.types.ResRet.f32 %8245, 0
  %8247 = extractvalue %dx.types.ResRet.f32 %8245, 1
  %8248 = extractvalue %dx.types.ResRet.f32 %8245, 2
  br label %8404

; <label>:8249                                    ; preds = %8196
  %8250 = icmp eq i32 %7229, 13
  br i1 %8250, label %8251, label %8404

; <label>:8251                                    ; preds = %8249
  %8252 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %22, %dx.types.ResourceProperties { i32 524, i32 112 })  ; AnnotateHandle(res,props)  resource: StructuredBuffer<stride=112>
  %8253 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 0, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8254 = extractvalue %dx.types.ResRet.f32 %8253, 0
  %8255 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 16, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8256 = extractvalue %dx.types.ResRet.f32 %8255, 1
  %8257 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 32, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8258 = extractvalue %dx.types.ResRet.f32 %8257, 0
  %8259 = extractvalue %dx.types.ResRet.f32 %8257, 1
  %8260 = extractvalue %dx.types.ResRet.f32 %8257, 2
  %8261 = extractvalue %dx.types.ResRet.f32 %8257, 3
  %8262 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 48, i8 15, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8263 = extractvalue %dx.types.ResRet.f32 %8262, 2
  %8264 = extractvalue %dx.types.ResRet.f32 %8262, 3
  %8265 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 64, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8266 = extractvalue %dx.types.ResRet.f32 %8265, 0
  %8267 = call %dx.types.ResRet.i32 @dx.op.rawBufferLoad.i32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 68, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8268 = extractvalue %dx.types.ResRet.i32 %8267, 0
  %8269 = call %dx.types.ResRet.f32 @dx.op.rawBufferLoad.f32(i32 139, %dx.types.Handle %8252, i32 %7168, i32 76, i8 1, i32 4)  ; RawBufferLoad(srv,index,elementOffset,mask,alignment)
  %8270 = extractvalue %dx.types.ResRet.f32 %8269, 0
  %8271 = fsub fast float %485, %7152
  %8272 = fsub fast float %486, %7153
  %8273 = fsub fast float %487, %7154
  %8274 = call float @dx.op.unary.f32(i32 6, float %8273)  ; FAbs(value)
  %8275 = call float @dx.op.unary.f32(i32 6, float %8272)  ; FAbs(value)
  %8276 = call float @dx.op.unary.f32(i32 6, float %8271)  ; FAbs(value)
  %8277 = call float @dx.op.binary.f32(i32 35, float %8276, float %8275)  ; FMax(a,b)
  %8278 = call float @dx.op.binary.f32(i32 35, float %8277, float %8274)  ; FMax(a,b)
  %8279 = fcmp fast ult float %8274, %8276
  %8280 = fcmp fast ult float %8274, %8275
  %8281 = or i1 %8279, %8280
  br i1 %8281, label %8285, label %8282

; <label>:8282                                    ; preds = %8251
  %8283 = fcmp fast olt float %8273, 0.000000e+00
  %8284 = select i1 %8283, float 5.000000e+00, float 4.000000e+00
  br label %8293

; <label>:8285                                    ; preds = %8251
  %8286 = fcmp fast ult float %8275, %8276
  br i1 %8286, label %8290, label %8287

; <label>:8287                                    ; preds = %8285
  %8288 = fcmp fast olt float %8272, 0.000000e+00
  %8289 = select i1 %8288, float 3.000000e+00, float 2.000000e+00
  br label %8293

; <label>:8290                                    ; preds = %8285
  %8291 = fcmp fast olt float %8271, 0.000000e+00
  %8292 = select i1 %8291, float 1.000000e+00, float 0.000000e+00
  br label %8293

; <label>:8293                                    ; preds = %8290, %8287, %8282
  %8294 = phi float [ %8284, %8282 ], [ %8289, %8287 ], [ %8292, %8290 ]
  %8295 = fptosi float %8294 to i32
  %8296 = add nsw i32 %8295, %8268
  %8297 = ashr i32 %8295, 1
  %8298 = icmp eq i32 %8297, 0
  br i1 %8298, label %8303, label %8299

; <label>:8299                                    ; preds = %8293
  %8300 = icmp eq i32 %8297, 1
  %8301 = select i1 %8300, float %8271, float %8272
  %8302 = select i1 %8300, float %8273, float %8271
  br label %8303

; <label>:8303                                    ; preds = %8299, %8293
  %8304 = phi float [ %8301, %8299 ], [ %8273, %8293 ]
  %8305 = phi float [ %8302, %8299 ], [ %8272, %8293 ]
  %8306 = and i32 %8295, 1
  %8307 = icmp ne i32 %8306, 0
  %8308 = select i1 %8307, float %8305, float %8304
  %8309 = select i1 %8307, float %8304, float %8305
  %8310 = fsub fast float -0.000000e+00, %8278
  %8311 = fmul fast float %8308, %8254
  %8312 = fmul fast float %8258, %8310
  %8313 = fadd fast float %8311, %8312
  %8314 = fmul fast float %8309, %8256
  %8315 = fmul fast float %8259, %8310
  %8316 = fadd fast float %8314, %8315
  %8317 = fmul fast float %8260, %8310
  %8318 = fadd fast float %8317, %8263
  %8319 = fmul fast float %8261, %8310
  %8320 = fadd fast float %8319, %8264
  %8321 = fdiv fast float %8313, %8320
  %8322 = fdiv fast float %8316, %8320
  %8323 = fdiv fast float %8318, %8320
  %8324 = fcmp fast ogt float %8323, 1.000000e+00
  br i1 %8324, label %8355, label %8325, !dx.controlflow.hints !105

; <label>:8325                                    ; preds = %8303
  br label %8328

; <label>:8326                                    ; preds = %8328
  %8327 = fmul fast float %8352, 0x3FD5555560000000
  br label %8355

; <label>:8328                                    ; preds = %8328, %8325
  %8329 = phi float [ %8352, %8328 ], [ 0.000000e+00, %8325 ]
  %8330 = phi i32 [ %8353, %8328 ], [ 0, %8325 ]
  %8331 = add nuw nsw i32 %8330, 40
  %8332 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %52, i32 %8331)  ; CBufferLoadLegacy(handle,regIndex)
  %8333 = extractvalue %dx.types.CBufRet.f32 %8332, 0
  %8334 = extractvalue %dx.types.CBufRet.f32 %8332, 1
  %8335 = fmul fast float %8333, %8266
  %8336 = fmul fast float %8334, %8266
  %8337 = call float @dx.op.dot2.f32(i32 54, float %8335, float %8336, float %6139, float %6140)  ; Dot2(ax,ay,bx,by)
  %8338 = fmul fast float %8336, %6139
  %8339 = fmul fast float %8335, %6140
  %8340 = fadd fast float %8337, %8321
  %8341 = fsub fast float %8322, %8339
  %8342 = fadd fast float %8341, %8338
  %8343 = uitofp i32 %8296 to float
  %8344 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %17, %dx.types.ResourceProperties { i32 7, i32 265 })  ; AnnotateHandle(res,props)  resource: Texture2DArray<F32>
  %8345 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %37, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8346 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8344, %dx.types.Handle %8345, float %8340, float %8342, float %8343, float undef, i32 0, i32 0, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8347 = extractvalue %dx.types.ResRet.f32 %8346, 0
  %8348 = fsub fast float %8323, %8347
  %8349 = fdiv fast float %8348, %8270
  %8350 = call float @dx.op.unary.f32(i32 21, float %8349)  ; Exp(value)
  %8351 = call float @dx.op.unary.f32(i32 7, float %8350)  ; Saturate(value)
  %8352 = fadd fast float %8351, %8329
  %8353 = add nuw nsw i32 %8330, 1
  %8354 = icmp eq i32 %8353, 3
  br i1 %8354, label %8326, label %8328, !llvm.loop !106

; <label>:8355                                    ; preds = %8326, %8303
  %8356 = phi float [ %8327, %8326 ], [ 1.000000e+00, %8303 ]
  %8357 = icmp eq i32 %7170, -1
  br i1 %8357, label %8404, label %8358

; <label>:8358                                    ; preds = %8355
  %8359 = fmul fast float %7158, %7158
  %8360 = fmul fast float %7159, %7159
  %8361 = fmul fast float %7160, %7160
  %8362 = fsub fast float 1.000000e+00, %8360
  %8363 = fsub fast float %8362, %8359
  %8364 = fsub fast float %8363, %8361
  %8365 = call float @dx.op.unary.f32(i32 7, float %8364)  ; Saturate(value)
  %8366 = call float @dx.op.unary.f32(i32 24, float %8365)  ; Sqrt(value)
  %8367 = fmul fast float %7159, %8273
  %8368 = fmul fast float %7160, %8272
  %8369 = fsub fast float %8367, %8368
  %8370 = fmul fast float %7160, %8271
  %8371 = fmul fast float %7158, %8273
  %8372 = fsub fast float %8370, %8371
  %8373 = fmul fast float %7158, %8272
  %8374 = fmul fast float %7159, %8271
  %8375 = fsub fast float %8373, %8374
  %8376 = fmul fast float %8369, 2.000000e+00
  %8377 = fmul fast float %8372, 2.000000e+00
  %8378 = fmul fast float %8375, 2.000000e+00
  %8379 = fmul fast float %8366, %8376
  %8380 = fmul fast float %8366, %8377
  %8381 = fmul fast float %8366, %8378
  %8382 = fmul fast float %8378, %7159
  %8383 = fmul fast float %8377, %7160
  %8384 = fmul fast float %8376, %7160
  %8385 = fmul fast float %8378, %7158
  %8386 = fmul fast float %8377, %7158
  %8387 = fmul fast float %8376, %7159
  %8388 = fsub fast float %8271, %8383
  %8389 = fadd fast float %8388, %8382
  %8390 = fadd fast float %8389, %8379
  %8391 = fsub fast float %8272, %8385
  %8392 = fadd fast float %8391, %8384
  %8393 = fadd fast float %8392, %8380
  %8394 = fsub fast float %8273, %8387
  %8395 = fadd fast float %8394, %8386
  %8396 = fadd fast float %8395, %8381
  %8397 = call %dx.types.Handle @dx.op.createHandleFromHeap(i32 218, i32 %7170, i1 false, i1 true)  ; CreateHandleFromHeap(index,samplerHeap,nonUniformIndex)
  %8398 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %8397, %dx.types.ResourceProperties { i32 5, i32 1033 })  ; AnnotateHandle(res,props)  resource: TextureCube<4xF32>
  %8399 = call %dx.types.Handle @dx.op.annotateHandle(i32 216, %dx.types.Handle %33, %dx.types.ResourceProperties { i32 14, i32 0 })  ; AnnotateHandle(res,props)  resource: SamplerState
  %8400 = call %dx.types.ResRet.f32 @dx.op.sampleLevel.f32(i32 62, %dx.types.Handle %8398, %dx.types.Handle %8399, float %8390, float %8393, float %8396, float undef, i32 undef, i32 undef, i32 undef, float 0.000000e+00)  ; SampleLevel(srv,sampler,coord0,coord1,coord2,coord3,offset0,offset1,offset2,LOD)
  %8401 = extractvalue %dx.types.ResRet.f32 %8400, 0
  %8402 = extractvalue %dx.types.ResRet.f32 %8400, 1
  %8403 = extractvalue %dx.types.ResRet.f32 %8400, 2
  br label %8404

; <label>:8404                                    ; preds = %8358, %8355, %8249, %8200, %8198, %8150, %8147, %8029, %8011, %7876, %7864, %7789, %7780, %7729, %7698, %7679, %7546, %7523, %7440, %7430, %7379
  %8405 = phi float [ 1.000000e+00, %8249 ], [ 1.000000e+00, %7379 ], [ 1.000000e+00, %7430 ], [ 1.000000e+00, %7440 ], [ 1.000000e+00, %7523 ], [ 1.000000e+00, %7546 ], [ 1.000000e+00, %7679 ], [ 1.000000e+00, %7698 ], [ 1.000000e+00, %7729 ], [ 1.000000e+00, %7780 ], [ 1.000000e+00, %7789 ], [ 1.000000e+00, %7864 ], [ 1.000000e+00, %7876 ], [ 1.000000e+00, %8011 ], [ 1.000000e+00, %8029 ], [ %8193, %8150 ], [ 1.000000e+00, %8147 ], [ %8246, %8200 ], [ 1.000000e+00, %8198 ], [ %8401, %8358 ], [ 1.000000e+00, %8355 ]
  %8406 = phi float [ 1.000000e+00, %8249 ], [ 1.000000e+00, %7379 ], [ 1.000000e+00, %7430 ], [ 1.000000e+00, %7440 ], [ 1.000000e+00, %7523 ], [ 1.000000e+00, %7546 ], [ 1.000000e+00, %7679 ], [ 1.000000e+00, %7698 ], [ 1.000000e+00, %7729 ], [ 1.000000e+00, %7780 ], [ 1.000000e+00, %7789 ], [ 1.000000e+00, %7864 ], [ 1.000000e+00, %7876 ], [ 1.000000e+00, %8011 ], [ 1.000000e+00, %8029 ], [ %8194, %8150 ], [ 1.000000e+00, %8147 ], [ %8247, %8200 ], [ 1.000000e+00, %8198 ], [ %8402, %8358 ], [ 1.000000e+00, %8355 ]
  %8407 = phi float [ 1.000000e+00, %8249 ], [ 1.000000e+00, %7379 ], [ 1.000000e+00, %7430 ], [ 1.000000e+00, %7440 ], [ 1.000000e+00, %7523 ], [ 1.000000e+00, %7546 ], [ 1.000000e+00, %7679 ], [ 1.000000e+00, %7698 ], [ 1.000000e+00, %7729 ], [ 1.000000e+00, %7780 ], [ 1.000000e+00, %7789 ], [ 1.000000e+00, %7864 ], [ 1.000000e+00, %7876 ], [ 1.000000e+00, %8011 ], [ 1.000000e+00, %8029 ], [ %8195, %8150 ], [ 1.000000e+00, %8147 ], [ %8248, %8200 ], [ 1.000000e+00, %8198 ], [ %8403, %8358 ], [ 1.000000e+00, %8355 ]
  %8408 = phi float [ 1.000000e+00, %8249 ], [ 1.000000e+00, %7379 ], [ 1.000000e+00, %7430 ], [ %7441, %7440 ], [ 1.000000e+00, %7523 ], [ %7547, %7546 ], [ 1.000000e+00, %7679 ], [ %7699, %7698 ], [ 1.000000e+00, %7729 ], [ 1.000000e+00, %7780 ], [ %7809, %7789 ], [ 1.000000e+00, %7864 ], [ %7906, %7876 ], [ 1.000000e+00, %8011 ], [ %8049, %8029 ], [ %8148, %8150 ], [ %8148, %8147 ], [ 1.000000e+00, %8200 ], [ 1.000000e+00, %8198 ], [ %8356, %8358 ], [ %8356, %8355 ]
  %8409 = icmp eq i32 %7229, 12
  br i1 %8409, label %8410, label %8417

; <label>:8410                                    ; preds = %8404
  %8411 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7173)  ; LegacyF16ToF32(value)
  %8412 = fadd fast float %8411, %5841
  %8413 = call float @dx.op.unary.f32(i32 7, float %8412)  ; Saturate(value)
  %8414 = fmul fast float %8413, %7164
  %8415 = fmul fast float %8413, %7165
  %8416 = fmul fast float %8413, %7166
  br label %8417

; <label>:8417                                    ; preds = %8410, %8404
  %8418 = phi float [ %7164, %8404 ], [ %8414, %8410 ]
  %8419 = phi float [ %7165, %8404 ], [ %8415, %8410 ]
  %8420 = phi float [ %7166, %8404 ], [ %8416, %8410 ]
  %8421 = fmul fast float %8408, %8405
  %8422 = fmul fast float %8421, %8418
  %8423 = fmul fast float %8408, %8406
  %8424 = fmul fast float %8423, %8419
  %8425 = fmul fast float %8408, %8407
  %8426 = fmul fast float %8425, %8420
  br label %8434

; <label>:8427                                    ; preds = %7370
  %8428 = call float @dx.op.legacyF16ToF32(i32 131, i32 %7173)  ; LegacyF16ToF32(value)
  %8429 = fadd fast float %8428, %5841
  %8430 = call float @dx.op.unary.f32(i32 7, float %8429)  ; Saturate(value)
  %8431 = fmul fast float %8430, %7164
  %8432 = fmul fast float %8430, %7165
  %8433 = fmul fast float %8430, %7166
  br label %8434

; <label>:8434                                    ; preds = %8427, %8417
  %8435 = phi float [ %8422, %8417 ], [ %8431, %8427 ]
  %8436 = phi float [ %8424, %8417 ], [ %8432, %8427 ]
  %8437 = phi float [ %8426, %8417 ], [ %8433, %8427 ]
  %8438 = fcmp fast ugt float %7371, 0.000000e+00
  br i1 %8438, label %8439, label %8490

; <label>:8439                                    ; preds = %8434
  %8440 = fmul fast float %7372, %6311
  %8441 = fmul fast float %7372, %6313
  %8442 = fmul fast float %7372, %6315
  %8443 = fadd fast float %8440, %7371
  %8444 = fadd fast float %8441, %7371
  %8445 = fadd fast float %8442, %7371
  %8446 = fmul fast float %7373, %6304
  %8447 = fmul fast float %7373, %6305
  %8448 = fmul fast float %7373, %6306
  %8449 = fadd fast float %8443, %8446
  %8450 = fadd fast float %8444, %8447
  %8451 = fadd fast float %8445, %8448
  %8452 = fmul fast float %8435, %8449
  %8453 = fmul fast float %8436, %8450
  %8454 = fmul fast float %8437, %8451
  %8455 = fadd fast float %8452, %7137
  %8456 = fadd fast float %8453, %7138
  %8457 = fadd fast float %8454, %7139
  %8458 = fmul fast float %7374, %6293
  %8459 = fmul fast float %7374, %6294
  %8460 = fmul fast float %7374, %6295
  %8461 = fsub fast float 1.000000e+00, %6293
  %8462 = fsub fast float 1.000000e+00, %6294
  %8463 = fsub fast float 1.000000e+00, %6295
  %8464 = fmul fast float %7375, %8461
  %8465 = fmul fast float %7375, %8462
  %8466 = fmul fast float %7375, %8463
  %8467 = fadd fast float %8464, %8458
  %8468 = fadd fast float %8465, %8459
  %8469 = fadd fast float %8466, %8460
  %8470 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %57, i32 1)  ; CBufferLoadLegacy(handle,regIndex)
  %8471 = extractvalue %dx.types.CBufRet.f32 %8470, 0
  %8472 = fmul fast float %6325, %6293
  %8473 = fmul fast float %6325, %6294
  %8474 = fmul fast float %6325, %6295
  %8475 = fadd fast float %8472, 1.000000e+00
  %8476 = fadd fast float %8473, 1.000000e+00
  %8477 = fadd fast float %8474, 1.000000e+00
  %8478 = fmul fast float %8467, %8475
  %8479 = fmul fast float %8478, %8435
  %8480 = fmul fast float %8479, %8471
  %8481 = fmul fast float %8468, %8476
  %8482 = fmul fast float %8481, %8436
  %8483 = fmul fast float %8482, %8471
  %8484 = fmul fast float %8469, %8477
  %8485 = fmul fast float %8484, %8437
  %8486 = fmul fast float %8485, %8471
  %8487 = fadd fast float %8480, %7140
  %8488 = fadd fast float %8483, %7141
  %8489 = fadd fast float %8486, %7142
  br label %8490

; <label>:8490                                    ; preds = %8439, %8434, %7135
  %8491 = phi float [ %8487, %8439 ], [ %7140, %7135 ], [ %7140, %8434 ]
  %8492 = phi float [ %8488, %8439 ], [ %7141, %7135 ], [ %7141, %8434 ]
  %8493 = phi float [ %8489, %8439 ], [ %7142, %7135 ], [ %7142, %8434 ]
  %8494 = phi float [ %8455, %8439 ], [ %7137, %7135 ], [ %7137, %8434 ]
  %8495 = phi float [ %8456, %8439 ], [ %7138, %7135 ], [ %7138, %8434 ]
  %8496 = phi float [ %8457, %8439 ], [ %7139, %7135 ], [ %7139, %8434 ]
  %8497 = icmp eq i32 %7149, 0
  br i1 %8497, label %8498, label %7135

; <label>:8498                                    ; preds = %8490
  br label %8499

; <label>:8499                                    ; preds = %8498, %7118
  %8500 = phi float [ %7120, %7118 ], [ %8494, %8498 ]
  %8501 = phi float [ %7121, %7118 ], [ %8495, %8498 ]
  %8502 = phi float [ %7122, %7118 ], [ %8496, %8498 ]
  %8503 = phi float [ %7123, %7118 ], [ %8491, %8498 ]
  %8504 = phi float [ %7124, %7118 ], [ %8492, %8498 ]
  %8505 = phi float [ %7125, %7118 ], [ %8493, %8498 ]
  %8506 = add nuw nsw i32 %7119, 1
  %8507 = icmp eq i32 %8506, %7117
  br i1 %8507, label %8508, label %7118, !llvm.loop !109

; <label>:8508                                    ; preds = %8499
  br label %8509

; <label>:8509                                    ; preds = %8508, %7102
  %8510 = phi float [ %7103, %7102 ], [ %8500, %8508 ]
  %8511 = phi float [ %7104, %7102 ], [ %8501, %8508 ]
  %8512 = phi float [ %7105, %7102 ], [ %8502, %8508 ]
  %8513 = phi float [ %7106, %7102 ], [ %8503, %8508 ]
  %8514 = phi float [ %7107, %7102 ], [ %8504, %8508 ]
  %8515 = phi float [ %7108, %7102 ], [ %8505, %8508 ]
  %8516 = fmul fast float %8510, %6311
  %8517 = fmul fast float %8511, %6313
  %8518 = fmul fast float %8512, %6315
  %8519 = fadd fast float %8516, %6126
  %8520 = fadd fast float %8517, %6127
  %8521 = fadd fast float %8518, %6128
  %8522 = fmul fast float %8513, %6317
  %8523 = fmul fast float %8514, %6317
  %8524 = fmul fast float %8515, %6317
  %8525 = fadd fast float %8522, %6129
  %8526 = fadd fast float %8523, %6130
  %8527 = fadd fast float %8524, %6131
  br label %8528

; <label>:8528                                    ; preds = %8509, %6125
  %8529 = phi float [ %8519, %8509 ], [ %6126, %6125 ]
  %8530 = phi float [ %8520, %8509 ], [ %6127, %6125 ]
  %8531 = phi float [ %8521, %8509 ], [ %6128, %6125 ]
  %8532 = phi float [ %8525, %8509 ], [ %6129, %6125 ]
  %8533 = phi float [ %8526, %8509 ], [ %6130, %6125 ]
  %8534 = phi float [ %8527, %8509 ], [ %6131, %6125 ]
  %8535 = fsub fast float %8529, %5843
  %8536 = fsub fast float %8530, %5844
  %8537 = fsub fast float %8531, %5845
  %8538 = fmul fast float %8535, %5637
  %8539 = fmul fast float %8536, %5637
  %8540 = fmul fast float %8537, %5637
  %8541 = fadd fast float %8538, %5843
  %8542 = fadd fast float %8539, %5844
  %8543 = fadd fast float %8540, %5845
  %8544 = fadd fast float %8541, %8532
  %8545 = fadd fast float %8542, %8533
  %8546 = fadd fast float %8543, %8534
  %8547 = call %dx.types.CBufRet.f32 @dx.op.cbufferLoadLegacy.f32(i32 59, %dx.types.Handle %56, i32 0)  ; CBufferLoadLegacy(handle,regIndex)
  %8548 = extractvalue %dx.types.CBufRet.f32 %8547, 0
  %8549 = fmul fast float %8548, %8544
  %8550 = fmul fast float %8548, %8545
  %8551 = fmul fast float %8548, %8546
  %8552 = call float @dx.op.binary.f32(i32 36, float %8549, float 6.451200e+04)  ; FMin(a,b)
  %8553 = call float @dx.op.binary.f32(i32 36, float %8550, float 6.451200e+04)  ; FMin(a,b)
  %8554 = call float @dx.op.binary.f32(i32 36, float %8551, float 6.451200e+04)  ; FMin(a,b)
  %toon_L = call float @dx.op.dot3.f32(i32 55, float %8552, float %8553, float %8554, float 0x3FCB367A00000000, float 0x3FE6E2EB20000000, float 0x3FB27BB300000000)  ; toon luminance
  %toon_Lc = call float @dx.op.binary.f32(i32 35, float %toon_L, float 0x3F1A36E2E0000000)  ; max(L, eps)
  %toon_Lg = call float @dx.op.unary.f32(i32 24, float %toon_L)  ; sqrt(L) gamma approx
  %toon_Lv = fmul fast float %toon_Lg, 0x4014000000000000
  %toon_frc = call float @dx.op.unary.f32(i32 22, float %toon_Lv)  ; Frc
  %toon_fm = fmul fast float %toon_frc, 0x3FC99999A0000000
  %toon_bandg = fsub fast float %toon_Lg, %toon_fm
  %toon_band = fmul fast float %toon_bandg, %toon_bandg
  %toon_ratio = fdiv fast float %toon_band, %toon_Lc
  %toon_r = fmul fast float %toon_ratio, %8552
  %toon_g = fmul fast float %toon_ratio, %8553
  %toon_b = fmul fast float %toon_ratio, %8554
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 0, float %toon_r)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 1, float %toon_g)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 2, float %toon_b)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  call void @dx.op.storeOutput.f32(i32 5, i32 0, i32 0, i8 3, float 1.000000e+00)  ; StoreOutput(outputSigId,rowIndex,colIndex,value)
  br label %8555

; <label>:8555                                    ; preds = %8528, %800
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
!18 = !{i32 8, %"hostlayout.class.StructuredBuffer<ShadowParameter>"* undef, !"", i32 0, i32 8, i32 1, i32 12, i32 0, !17}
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
!36 = !{i32 24, %"hostlayout.class.StructuredBuffer<BindlessMeshInstance>"* undef, !"", i32 0, i32 24, i32 1, i32 12, i32 0, !26}
!37 = !{i32 25, %"class.StructuredBuffer<CulledMeshletInfo>"* undef, !"", i32 0, i32 25, i32 1, i32 12, i32 0, !2}
!38 = !{i32 26, %"class.Texture2D<vector<unsigned int, 2> >"* undef, !"", i32 0, i32 26, i32 1, i32 2, i32 0, !20}
!39 = !{i32 27, %"class.Texture2D<float>"* undef, !"", i32 0, i32 27, i32 1, i32 2, i32 0, !7}
!40 = !{i32 28, %"class.Texture2D<unsigned int>"* undef, !"", i32 0, i32 28, i32 1, i32 2, i32 0, !20}
!41 = !{!42}
!42 = !{i32 0, %struct.RWByteAddressBuffer* undef, !"", i32 0, i32 0, i32 1, i32 11, i1 false, i1 false, i1 false, null}
!43 = !{!44, !45, !46, !47, !48, !49, !50, !51, !52, !53}
!44 = !{i32 0, %hostlayout.SceneInfo* undef, !"", i32 0, i32 0, i32 1, i32 632, null}
!45 = !{i32 1, %EnvironmentInfo* undef, !"", i32 0, i32 1, i32 1, i32 5216, null}
!46 = !{i32 2, %RangeCompressInfo* undef, !"", i32 0, i32 2, i32 1, i32 32, null}
!47 = !{i32 3, %RootConstant* undef, !"", i32 32, i32 0, i32 1, i32 4, null}
!48 = !{i32 4, %Tonemap* undef, !"", i32 0, i32 3, i32 1, i32 96, null}
!49 = !{i32 5, %CheckerBoardInfo* undef, !"", i32 0, i32 4, i32 1, i32 16, null}
!50 = !{i32 6, %hostlayout.LightInfo* undef, !"", i32 0, i32 5, i32 1, i32 784, null}
!51 = !{i32 7, %hostlayout.VolumetricParams* undef, !"", i32 0, i32 6, i32 1, i32 720, null}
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
!63 = !{[6 x i32] [i32 4, i32 4, i32 15, i32 15, i32 0, i32 0]}
!64 = !{void ()* @PS_VisibleForward, !"PS_VisibleForward", !65, !4, !73}
!65 = !{!66, !70, null}
!66 = !{!67}
!67 = !{i32 0, !"SV_Position", i8 9, i8 3, !68, i8 4, i32 1, i8 4, i32 0, i8 0, !69}
!68 = !{i32 0}
!69 = !{i32 3, i32 3}
!70 = !{!71}
!71 = !{i32 0, !"SV_Target", i8 9, i8 16, !68, i8 0, i32 1, i8 4, i32 0, i8 0, !72}
!72 = !{i32 3, i32 15}
!73 = !{i32 0, i64 1075315000, i32 5, !68}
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
