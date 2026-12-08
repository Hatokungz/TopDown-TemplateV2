Shader "Shader Graphs/Outline2"
{
    Properties
    {
        [NoScaleOffset]_MainTex("MainTex", 2D) = "white" {}
        _Color("Color", Color) = (0, 0, 0, 1)
        _XOffset("XOffset", Float) = 1
        _YOffset("YOffset", Float) = 1
        [HideInInspector]White("Color", Color) = (1, 1, 1, 1)
        [HideInInspector][NoScaleOffset]unity_Lightmaps("unity_Lightmaps", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset]unity_LightmapsInd("unity_LightmapsInd", 2DArray) = "" {}
        [HideInInspector][NoScaleOffset]unity_ShadowMasks("unity_ShadowMasks", 2DArray) = "" {}
    }
    SubShader
    {
        Tags
        {
            "RenderPipeline"="UniversalPipeline"
            "RenderType"="Transparent"
            "UniversalMaterialType" = "Unlit"
            "Queue"="Transparent"
            // DisableBatching: <None>
            "ShaderGraphShader"="true"
            "ShaderGraphTargetId"="UniversalSpriteUnlitSubTarget"
        }
        Pass
        {
            Name "Sprite Unlit"
            Tags
            {
                "LightMode" = "Universal2D"
            }
        
        // Render State
        Cull Off
        Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        
        // Debug
        // <None>
        
        // --------------------------------------------------
        // Pass
        
        HLSLPROGRAM
        
        // Pragmas
        #pragma target 2.0
        #pragma exclude_renderers d3d11_9x
        #pragma multi_compile_instancing
        #pragma vertex vert
        #pragma fragment frag
        
        // Keywords
        #pragma multi_compile_fragment _ DEBUG_DISPLAY
        #pragma multi_compile_vertex _ SKINNED_SPRITE
        // GraphKeywords: <None>
        
        // Defines
        
        #define ATTRIBUTES_NEED_NORMAL
        #define ATTRIBUTES_NEED_TANGENT
        #define ATTRIBUTES_NEED_TEXCOORD0
        #define ATTRIBUTES_NEED_COLOR
        #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
        #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
        #define VARYINGS_NEED_POSITION_WS
        #define VARYINGS_NEED_NORMAL_WS
        #define VARYINGS_NEED_TEXCOORD0
        #define VARYINGS_NEED_COLOR
        #define FEATURES_GRAPH_VERTEX
        /* WARNING: $splice Could not find named fragment 'PassInstancing' */
        #define SHADERPASS SHADERPASS_SPRITEUNLIT
        
        
        // custom interpolator pre-include
        /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
        
        // Includes
        #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Shaders/2D/Include/Core2D.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
        
        // --------------------------------------------------
        // Structs and Packing
        
        // custom interpolators pre packing
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
        
        struct Attributes
        {
             float3 positionOS : POSITION;
             float3 normalOS : NORMAL;
             float4 tangentOS : TANGENT;
             float4 uv0 : TEXCOORD0;
             float4 color : COLOR;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
             uint instanceID : INSTANCEID_SEMANTIC;
            #endif
        };
        struct Varyings
        {
             float4 positionCS : SV_POSITION;
             float3 positionWS;
             float3 normalWS;
             float4 texCoord0;
             float4 color;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        struct SurfaceDescriptionInputs
        {
             float4 uv0;
        };
        struct VertexDescriptionInputs
        {
             float3 ObjectSpaceNormal;
             float3 ObjectSpaceTangent;
             float3 ObjectSpacePosition;
        };
        struct PackedVaryings
        {
             float4 positionCS : SV_POSITION;
             float4 texCoord0 : INTERP0;
             float4 color : INTERP1;
             float3 positionWS : INTERP2;
             float3 normalWS : INTERP3;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        
        PackedVaryings PackVaryings (Varyings input)
        {
            PackedVaryings output;
            ZERO_INITIALIZE(PackedVaryings, output);
            output.positionCS = input.positionCS;
            output.texCoord0.xyzw = input.texCoord0;
            output.color.xyzw = input.color;
            output.positionWS.xyz = input.positionWS;
            output.normalWS.xyz = input.normalWS;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        Varyings UnpackVaryings (PackedVaryings input)
        {
            Varyings output;
            output.positionCS = input.positionCS;
            output.texCoord0 = input.texCoord0.xyzw;
            output.color = input.color.xyzw;
            output.positionWS = input.positionWS.xyz;
            output.normalWS = input.normalWS.xyz;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        
        // --------------------------------------------------
        // Graph
        
        // Graph Properties
        CBUFFER_START(UnityPerMaterial)
        float4 _Color;
        float _XOffset;
        float _YOffset;
        UNITY_TEXTURE_STREAMING_DEBUG_VARS;
        CBUFFER_END
        float4 _MainTex_TexelSize;
        
        
        // Object and Global properties
        SAMPLER(SamplerState_Linear_Repeat);
        TEXTURE2D(_MainTex);
        SAMPLER(sampler_MainTex);
        
        // Graph Includes
        // GraphIncludes: <None>
        
        // -- Property used by ScenePickingPass
        #ifdef SCENEPICKINGPASS
        float4 _SelectionID;
        #endif
        
        // -- Properties used by SceneSelectionPass
        #ifdef SCENESELECTIONPASS
        int _ObjectId;
        int _PassValue;
        #endif
        
        // Graph Functions
        
        void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
        {
            Out = A * B;
        }
        
        void Unity_Combine_float(float R, float G, float B, float A, out float4 RGBA, out float3 RGB, out float2 RG)
        {
            RGBA = float4(R, G, B, A);
            RGB = float3(R, G, B);
            RG = float2(R, G);
        }
        
        void Unity_Negate_float(float In, out float Out)
        {
            Out = -1 * In;
        }
        
        void Unity_Divide_float(float A, float B, out float Out)
        {
            Out = A / B;
        }
        
        void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
        {
            Out = UV * Tiling + Offset;
        }
        
        void Unity_Add_float(float A, float B, out float Out)
        {
            Out = A + B;
        }
        
        void Unity_Clamp_float(float In, float Min, float Max, out float Out)
        {
            Out = clamp(In, Min, Max);
        }
        
        void Unity_Subtract_float(float A, float B, out float Out)
        {
            Out = A - B;
        }
        
        void Unity_Add_float4(float4 A, float4 B, out float4 Out)
        {
            Out = A + B;
        }
        
        // Custom interpolators pre vertex
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
        
        // Graph Vertex
        struct VertexDescription
        {
            float3 Position;
            float3 Normal;
            float3 Tangent;
        };
        
        VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
        {
            VertexDescription description = (VertexDescription)0;
            description.Position = IN.ObjectSpacePosition;
            description.Normal = IN.ObjectSpaceNormal;
            description.Tangent = IN.ObjectSpaceTangent;
            return description;
        }
        
        // Custom interpolators, pre surface
        #ifdef FEATURES_GRAPH_VERTEX
        Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
        {
        return output;
        }
        #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
        #endif
        
        // Graph Pixel
        struct SurfaceDescription
        {
            float3 BaseColor;
            float Alpha;
        };
        
        SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
        {
            SurfaceDescription surface = (SurfaceDescription)0;
            UnityTexture2D _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float4 _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.tex, _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.samplerstate, _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.GetTransformedUV(IN.uv0.xy) );
            if (_Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4, _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_R_4_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.r;
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_G_5_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.g;
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_B_6_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.b;
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.a;
            float4 _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4;
            Unity_Multiply_float4_float4(_SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4, (_SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float.xxxx), _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4);
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_R_1_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[0];
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_G_2_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[1];
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_B_3_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[2];
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_A_4_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[3];
            float4 _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGBA_4_Vector4;
            float3 _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGB_5_Vector3;
            float2 _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RG_6_Vector2;
            Unity_Combine_float(_Split_efc242e8477f4cd3bbef2e44cbb431b9_R_1_Float, _Split_efc242e8477f4cd3bbef2e44cbb431b9_G_2_Float, _Split_efc242e8477f4cd3bbef2e44cbb431b9_B_3_Float, _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float, _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGBA_4_Vector4, _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGB_5_Vector3, _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RG_6_Vector2);
            UnityTexture2D _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float = _XOffset;
            float _Negate_558001f175c54e028fd138296951fffb_Out_1_Float;
            Unity_Negate_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, _Negate_558001f175c54e028fd138296951fffb_Out_1_Float);
            UnityTexture2D _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.z;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Height_2_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.w;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelWidth_3_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.x;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelHeight_4_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.y;
            float _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float;
            Unity_Divide_float(_Negate_558001f175c54e028fd138296951fffb_Out_1_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float);
            float2 _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2 = float2(_Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float, float(0));
            float2 _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2, _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2);
            float4 _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.tex, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.samplerstate, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2) );
            if (_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_R_4_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.r;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_G_5_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.g;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_B_6_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.b;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.a;
            UnityTexture2D _Property_699a718062164e809913299e4c999933_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float;
            Unity_Divide_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float);
            float2 _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2 = float2(_Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float, float(0));
            float2 _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2, _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2);
            float4 _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.tex, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.samplerstate, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2) );
            if (_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_R_4_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.r;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_G_5_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.g;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_B_6_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.b;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.a;
            float _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float, _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float, _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float);
            UnityTexture2D _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float = _YOffset;
            float _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float;
            Unity_Negate_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float);
            UnityTexture2D _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Width_0_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.z;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.w;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelWidth_3_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.x;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelHeight_4_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.y;
            float _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float;
            Unity_Divide_float(_Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2 = float2(float(0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2, _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2);
            float4 _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.tex, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.samplerstate, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2) );
            if (_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_R_4_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.r;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_G_5_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.g;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_B_6_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.b;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.a;
            UnityTexture2D _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float;
            Unity_Divide_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2 = float2(float(0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2, _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2);
            float4 _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.tex, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.samplerstate, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2) );
            if (_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_R_4_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.r;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_G_5_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.g;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_B_6_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.b;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.a;
            float _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float, _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float);
            float _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float;
            Unity_Add_float(_Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float, _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float);
            float _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            Unity_Clamp_float(_Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float, float(0), float(1), _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float);
            float _Subtract_075adcbae18c4841b2258b39a088a46b_Out_2_Float;
            Unity_Subtract_float(_Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float, _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float, _Subtract_075adcbae18c4841b2258b39a088a46b_Out_2_Float);
            float4 _Property_c3d58e33000c485e8d4d36ae28acdb8b_Out_0_Vector4 = _Color;
            float4 _Multiply_2ea69b71ab984b8ca108688dd32ebfad_Out_2_Vector4;
            Unity_Multiply_float4_float4((_Subtract_075adcbae18c4841b2258b39a088a46b_Out_2_Float.xxxx), _Property_c3d58e33000c485e8d4d36ae28acdb8b_Out_0_Vector4, _Multiply_2ea69b71ab984b8ca108688dd32ebfad_Out_2_Vector4);
            float4 _Add_2234a6811aad4b76975450f5446adc83_Out_2_Vector4;
            Unity_Add_float4(_Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGBA_4_Vector4, _Multiply_2ea69b71ab984b8ca108688dd32ebfad_Out_2_Vector4, _Add_2234a6811aad4b76975450f5446adc83_Out_2_Vector4);
            surface.BaseColor = (_Add_2234a6811aad4b76975450f5446adc83_Out_2_Vector4.xyz);
            surface.Alpha = _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            return surface;
        }
        
        // --------------------------------------------------
        // Build Graph Inputs
        #ifdef HAVE_VFX_MODIFICATION
        #define VFX_SRP_ATTRIBUTES Attributes
        #define VFX_SRP_VARYINGS Varyings
        #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
        #endif
        VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
        {
            VertexDescriptionInputs output;
            ZERO_INITIALIZE(VertexDescriptionInputs, output);
        
            output.ObjectSpaceNormal =                          input.normalOS;
            output.ObjectSpaceTangent =                         input.tangentOS.xyz;
            output.ObjectSpacePosition =                        input.positionOS;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        
            return output;
        }
        SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
        {
            SurfaceDescriptionInputs output;
            ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
        
        #ifdef HAVE_VFX_MODIFICATION
        #if VFX_USE_GRAPH_VALUES
            uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
            /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
        #endif
            /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
        
        #endif
        
            
        
        
        
        
        
        
            #if UNITY_UV_STARTS_AT_TOP
            #else
            #endif
        
        
            output.uv0 = input.texCoord0;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
        #else
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        #endif
        #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        
                return output;
        }
        
        // --------------------------------------------------
        // Main
        
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/2D/ShaderGraph/Includes/SpriteUnlitPass.hlsl"
        
        // --------------------------------------------------
        // Visual Effect Vertex Invocations
        #ifdef HAVE_VFX_MODIFICATION
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
        #endif
        
        ENDHLSL
        }
        Pass
        {
            Name "SceneSelectionPass"
            Tags
            {
                "LightMode" = "SceneSelectionPass"
            }
        
        // Render State
        Cull Off
        
        // Debug
        // <None>
        
        // --------------------------------------------------
        // Pass
        
        HLSLPROGRAM
        
        // Pragmas
        #pragma target 2.0
        #pragma exclude_renderers d3d11_9x
        #pragma multi_compile_instancing
        #pragma vertex vert
        #pragma fragment frag
        
        // Keywords
        // PassKeywords: <None>
        // GraphKeywords: <None>
        
        // Defines
        
        #define ATTRIBUTES_NEED_NORMAL
        #define ATTRIBUTES_NEED_TANGENT
        #define ATTRIBUTES_NEED_TEXCOORD0
        #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
        #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
        #define VARYINGS_NEED_TEXCOORD0
        #define FEATURES_GRAPH_VERTEX
        /* WARNING: $splice Could not find named fragment 'PassInstancing' */
        #define SHADERPASS SHADERPASS_DEPTHONLY
        #define SCENESELECTIONPASS 1
        
        
        
        // custom interpolator pre-include
        /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
        
        // Includes
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
        #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
        
        // --------------------------------------------------
        // Structs and Packing
        
        // custom interpolators pre packing
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
        
        struct Attributes
        {
             float3 positionOS : POSITION;
             float3 normalOS : NORMAL;
             float4 tangentOS : TANGENT;
             float4 uv0 : TEXCOORD0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
             uint instanceID : INSTANCEID_SEMANTIC;
            #endif
        };
        struct Varyings
        {
             float4 positionCS : SV_POSITION;
             float4 texCoord0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        struct SurfaceDescriptionInputs
        {
             float4 uv0;
        };
        struct VertexDescriptionInputs
        {
             float3 ObjectSpaceNormal;
             float3 ObjectSpaceTangent;
             float3 ObjectSpacePosition;
        };
        struct PackedVaryings
        {
             float4 positionCS : SV_POSITION;
             float4 texCoord0 : INTERP0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        
        PackedVaryings PackVaryings (Varyings input)
        {
            PackedVaryings output;
            ZERO_INITIALIZE(PackedVaryings, output);
            output.positionCS = input.positionCS;
            output.texCoord0.xyzw = input.texCoord0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        Varyings UnpackVaryings (PackedVaryings input)
        {
            Varyings output;
            output.positionCS = input.positionCS;
            output.texCoord0 = input.texCoord0.xyzw;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        
        // --------------------------------------------------
        // Graph
        
        // Graph Properties
        CBUFFER_START(UnityPerMaterial)
        float4 _Color;
        float _XOffset;
        float _YOffset;
        UNITY_TEXTURE_STREAMING_DEBUG_VARS;
        CBUFFER_END
        float4 _MainTex_TexelSize;
        
        
        // Object and Global properties
        SAMPLER(SamplerState_Linear_Repeat);
        TEXTURE2D(_MainTex);
        SAMPLER(sampler_MainTex);
        
        // Graph Includes
        // GraphIncludes: <None>
        
        // -- Property used by ScenePickingPass
        #ifdef SCENEPICKINGPASS
        float4 _SelectionID;
        #endif
        
        // -- Properties used by SceneSelectionPass
        #ifdef SCENESELECTIONPASS
        int _ObjectId;
        int _PassValue;
        #endif
        
        // Graph Functions
        
        void Unity_Negate_float(float In, out float Out)
        {
            Out = -1 * In;
        }
        
        void Unity_Divide_float(float A, float B, out float Out)
        {
            Out = A / B;
        }
        
        void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
        {
            Out = UV * Tiling + Offset;
        }
        
        void Unity_Add_float(float A, float B, out float Out)
        {
            Out = A + B;
        }
        
        void Unity_Clamp_float(float In, float Min, float Max, out float Out)
        {
            Out = clamp(In, Min, Max);
        }
        
        // Custom interpolators pre vertex
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
        
        // Graph Vertex
        struct VertexDescription
        {
            float3 Position;
            float3 Normal;
            float3 Tangent;
        };
        
        VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
        {
            VertexDescription description = (VertexDescription)0;
            description.Position = IN.ObjectSpacePosition;
            description.Normal = IN.ObjectSpaceNormal;
            description.Tangent = IN.ObjectSpaceTangent;
            return description;
        }
        
        // Custom interpolators, pre surface
        #ifdef FEATURES_GRAPH_VERTEX
        Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
        {
        return output;
        }
        #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
        #endif
        
        // Graph Pixel
        struct SurfaceDescription
        {
            float Alpha;
        };
        
        SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
        {
            SurfaceDescription surface = (SurfaceDescription)0;
            UnityTexture2D _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float = _XOffset;
            float _Negate_558001f175c54e028fd138296951fffb_Out_1_Float;
            Unity_Negate_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, _Negate_558001f175c54e028fd138296951fffb_Out_1_Float);
            UnityTexture2D _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.z;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Height_2_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.w;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelWidth_3_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.x;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelHeight_4_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.y;
            float _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float;
            Unity_Divide_float(_Negate_558001f175c54e028fd138296951fffb_Out_1_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float);
            float2 _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2 = float2(_Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float, float(0));
            float2 _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2, _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2);
            float4 _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.tex, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.samplerstate, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2) );
            if (_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_R_4_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.r;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_G_5_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.g;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_B_6_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.b;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.a;
            UnityTexture2D _Property_699a718062164e809913299e4c999933_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float;
            Unity_Divide_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float);
            float2 _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2 = float2(_Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float, float(0));
            float2 _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2, _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2);
            float4 _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.tex, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.samplerstate, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2) );
            if (_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_R_4_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.r;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_G_5_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.g;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_B_6_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.b;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.a;
            float _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float, _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float, _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float);
            UnityTexture2D _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float = _YOffset;
            float _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float;
            Unity_Negate_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float);
            UnityTexture2D _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Width_0_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.z;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.w;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelWidth_3_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.x;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelHeight_4_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.y;
            float _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float;
            Unity_Divide_float(_Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2 = float2(float(0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2, _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2);
            float4 _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.tex, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.samplerstate, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2) );
            if (_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_R_4_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.r;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_G_5_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.g;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_B_6_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.b;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.a;
            UnityTexture2D _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float;
            Unity_Divide_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2 = float2(float(0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2, _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2);
            float4 _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.tex, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.samplerstate, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2) );
            if (_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_R_4_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.r;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_G_5_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.g;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_B_6_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.b;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.a;
            float _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float, _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float);
            float _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float;
            Unity_Add_float(_Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float, _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float);
            float _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            Unity_Clamp_float(_Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float, float(0), float(1), _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float);
            surface.Alpha = _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            return surface;
        }
        
        // --------------------------------------------------
        // Build Graph Inputs
        #ifdef HAVE_VFX_MODIFICATION
        #define VFX_SRP_ATTRIBUTES Attributes
        #define VFX_SRP_VARYINGS Varyings
        #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
        #endif
        VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
        {
            VertexDescriptionInputs output;
            ZERO_INITIALIZE(VertexDescriptionInputs, output);
        
            output.ObjectSpaceNormal =                          input.normalOS;
            output.ObjectSpaceTangent =                         input.tangentOS.xyz;
            output.ObjectSpacePosition =                        input.positionOS;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        
            return output;
        }
        SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
        {
            SurfaceDescriptionInputs output;
            ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
        
        #ifdef HAVE_VFX_MODIFICATION
        #if VFX_USE_GRAPH_VALUES
            uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
            /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
        #endif
            /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
        
        #endif
        
            
        
        
        
        
        
        
            #if UNITY_UV_STARTS_AT_TOP
            #else
            #endif
        
        
            output.uv0 = input.texCoord0;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
        #else
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        #endif
        #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        
                return output;
        }
        
        // --------------------------------------------------
        // Main
        
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/SelectionPickingPass.hlsl"
        
        // --------------------------------------------------
        // Visual Effect Vertex Invocations
        #ifdef HAVE_VFX_MODIFICATION
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
        #endif
        
        ENDHLSL
        }
        Pass
        {
            Name "ScenePickingPass"
            Tags
            {
                "LightMode" = "Picking"
            }
        
        // Render State
        Cull Off
        
        // Debug
        // <None>
        
        // --------------------------------------------------
        // Pass
        
        HLSLPROGRAM
        
        // Pragmas
        #pragma target 2.0
        #pragma exclude_renderers d3d11_9x
        #pragma multi_compile_instancing
        #pragma vertex vert
        #pragma fragment frag
        
        // Keywords
        // PassKeywords: <None>
        // GraphKeywords: <None>
        
        // Defines
        
        #define ATTRIBUTES_NEED_NORMAL
        #define ATTRIBUTES_NEED_TANGENT
        #define ATTRIBUTES_NEED_TEXCOORD0
        #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
        #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
        #define VARYINGS_NEED_TEXCOORD0
        #define FEATURES_GRAPH_VERTEX
        /* WARNING: $splice Could not find named fragment 'PassInstancing' */
        #define SHADERPASS SHADERPASS_DEPTHONLY
        #define SCENEPICKINGPASS 1
        
        
        
        // custom interpolator pre-include
        /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
        
        // Includes
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
        #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/DOTS.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
        
        // --------------------------------------------------
        // Structs and Packing
        
        // custom interpolators pre packing
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
        
        struct Attributes
        {
             float3 positionOS : POSITION;
             float3 normalOS : NORMAL;
             float4 tangentOS : TANGENT;
             float4 uv0 : TEXCOORD0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
             uint instanceID : INSTANCEID_SEMANTIC;
            #endif
        };
        struct Varyings
        {
             float4 positionCS : SV_POSITION;
             float4 texCoord0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        struct SurfaceDescriptionInputs
        {
             float4 uv0;
        };
        struct VertexDescriptionInputs
        {
             float3 ObjectSpaceNormal;
             float3 ObjectSpaceTangent;
             float3 ObjectSpacePosition;
        };
        struct PackedVaryings
        {
             float4 positionCS : SV_POSITION;
             float4 texCoord0 : INTERP0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        
        PackedVaryings PackVaryings (Varyings input)
        {
            PackedVaryings output;
            ZERO_INITIALIZE(PackedVaryings, output);
            output.positionCS = input.positionCS;
            output.texCoord0.xyzw = input.texCoord0;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        Varyings UnpackVaryings (PackedVaryings input)
        {
            Varyings output;
            output.positionCS = input.positionCS;
            output.texCoord0 = input.texCoord0.xyzw;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        
        // --------------------------------------------------
        // Graph
        
        // Graph Properties
        CBUFFER_START(UnityPerMaterial)
        float4 _Color;
        float _XOffset;
        float _YOffset;
        UNITY_TEXTURE_STREAMING_DEBUG_VARS;
        CBUFFER_END
        float4 _MainTex_TexelSize;
        
        
        // Object and Global properties
        SAMPLER(SamplerState_Linear_Repeat);
        TEXTURE2D(_MainTex);
        SAMPLER(sampler_MainTex);
        
        // Graph Includes
        // GraphIncludes: <None>
        
        // -- Property used by ScenePickingPass
        #ifdef SCENEPICKINGPASS
        float4 _SelectionID;
        #endif
        
        // -- Properties used by SceneSelectionPass
        #ifdef SCENESELECTIONPASS
        int _ObjectId;
        int _PassValue;
        #endif
        
        // Graph Functions
        
        void Unity_Negate_float(float In, out float Out)
        {
            Out = -1 * In;
        }
        
        void Unity_Divide_float(float A, float B, out float Out)
        {
            Out = A / B;
        }
        
        void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
        {
            Out = UV * Tiling + Offset;
        }
        
        void Unity_Add_float(float A, float B, out float Out)
        {
            Out = A + B;
        }
        
        void Unity_Clamp_float(float In, float Min, float Max, out float Out)
        {
            Out = clamp(In, Min, Max);
        }
        
        // Custom interpolators pre vertex
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
        
        // Graph Vertex
        struct VertexDescription
        {
            float3 Position;
            float3 Normal;
            float3 Tangent;
        };
        
        VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
        {
            VertexDescription description = (VertexDescription)0;
            description.Position = IN.ObjectSpacePosition;
            description.Normal = IN.ObjectSpaceNormal;
            description.Tangent = IN.ObjectSpaceTangent;
            return description;
        }
        
        // Custom interpolators, pre surface
        #ifdef FEATURES_GRAPH_VERTEX
        Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
        {
        return output;
        }
        #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
        #endif
        
        // Graph Pixel
        struct SurfaceDescription
        {
            float Alpha;
        };
        
        SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
        {
            SurfaceDescription surface = (SurfaceDescription)0;
            UnityTexture2D _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float = _XOffset;
            float _Negate_558001f175c54e028fd138296951fffb_Out_1_Float;
            Unity_Negate_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, _Negate_558001f175c54e028fd138296951fffb_Out_1_Float);
            UnityTexture2D _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.z;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Height_2_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.w;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelWidth_3_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.x;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelHeight_4_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.y;
            float _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float;
            Unity_Divide_float(_Negate_558001f175c54e028fd138296951fffb_Out_1_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float);
            float2 _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2 = float2(_Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float, float(0));
            float2 _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2, _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2);
            float4 _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.tex, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.samplerstate, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2) );
            if (_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_R_4_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.r;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_G_5_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.g;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_B_6_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.b;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.a;
            UnityTexture2D _Property_699a718062164e809913299e4c999933_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float;
            Unity_Divide_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float);
            float2 _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2 = float2(_Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float, float(0));
            float2 _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2, _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2);
            float4 _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.tex, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.samplerstate, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2) );
            if (_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_R_4_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.r;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_G_5_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.g;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_B_6_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.b;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.a;
            float _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float, _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float, _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float);
            UnityTexture2D _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float = _YOffset;
            float _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float;
            Unity_Negate_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float);
            UnityTexture2D _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Width_0_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.z;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.w;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelWidth_3_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.x;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelHeight_4_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.y;
            float _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float;
            Unity_Divide_float(_Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2 = float2(float(0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2, _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2);
            float4 _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.tex, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.samplerstate, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2) );
            if (_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_R_4_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.r;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_G_5_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.g;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_B_6_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.b;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.a;
            UnityTexture2D _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float;
            Unity_Divide_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2 = float2(float(0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2, _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2);
            float4 _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.tex, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.samplerstate, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2) );
            if (_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_R_4_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.r;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_G_5_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.g;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_B_6_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.b;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.a;
            float _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float, _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float);
            float _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float;
            Unity_Add_float(_Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float, _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float);
            float _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            Unity_Clamp_float(_Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float, float(0), float(1), _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float);
            surface.Alpha = _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            return surface;
        }
        
        // --------------------------------------------------
        // Build Graph Inputs
        #ifdef HAVE_VFX_MODIFICATION
        #define VFX_SRP_ATTRIBUTES Attributes
        #define VFX_SRP_VARYINGS Varyings
        #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
        #endif
        VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
        {
            VertexDescriptionInputs output;
            ZERO_INITIALIZE(VertexDescriptionInputs, output);
        
            output.ObjectSpaceNormal =                          input.normalOS;
            output.ObjectSpaceTangent =                         input.tangentOS.xyz;
            output.ObjectSpacePosition =                        input.positionOS;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        
            return output;
        }
        SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
        {
            SurfaceDescriptionInputs output;
            ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
        
        #ifdef HAVE_VFX_MODIFICATION
        #if VFX_USE_GRAPH_VALUES
            uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
            /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
        #endif
            /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
        
        #endif
        
            
        
        
        
        
        
        
            #if UNITY_UV_STARTS_AT_TOP
            #else
            #endif
        
        
            output.uv0 = input.texCoord0;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
        #else
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        #endif
        #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        
                return output;
        }
        
        // --------------------------------------------------
        // Main
        
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/SelectionPickingPass.hlsl"
        
        // --------------------------------------------------
        // Visual Effect Vertex Invocations
        #ifdef HAVE_VFX_MODIFICATION
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
        #endif
        
        ENDHLSL
        }
        Pass
        {
            Name "Sprite Unlit"
            Tags
            {
                "LightMode" = "UniversalForward"
            }
        
        // Render State
        Cull Off
        Blend SrcAlpha OneMinusSrcAlpha, One OneMinusSrcAlpha
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZTest LEqual
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        ZWrite Off
        
        // Debug
        // <None>
        
        // --------------------------------------------------
        // Pass
        
        HLSLPROGRAM
        
        // Pragmas
        #pragma target 2.0
        #pragma exclude_renderers d3d11_9x
        #pragma multi_compile_instancing
        #pragma vertex vert
        #pragma fragment frag
        
        // Keywords
        #pragma multi_compile_fragment _ DEBUG_DISPLAY
        #pragma multi_compile_vertex _ SKINNED_SPRITE
        // GraphKeywords: <None>
        
        // Defines
        
        #define ATTRIBUTES_NEED_NORMAL
        #define ATTRIBUTES_NEED_TANGENT
        #define ATTRIBUTES_NEED_TEXCOORD0
        #define ATTRIBUTES_NEED_COLOR
        #define FEATURES_GRAPH_VERTEX_NORMAL_OUTPUT
        #define FEATURES_GRAPH_VERTEX_TANGENT_OUTPUT
        #define VARYINGS_NEED_POSITION_WS
        #define VARYINGS_NEED_NORMAL_WS
        #define VARYINGS_NEED_TEXCOORD0
        #define VARYINGS_NEED_COLOR
        #define FEATURES_GRAPH_VERTEX
        /* WARNING: $splice Could not find named fragment 'PassInstancing' */
        #define SHADERPASS SHADERPASS_SPRITEFORWARD
        
        
        // custom interpolator pre-include
        /* WARNING: $splice Could not find named fragment 'sgci_CustomInterpolatorPreInclude' */
        
        // Includes
        #include_with_pragmas "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Fog.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Color.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/Texture.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"
        #include_with_pragmas "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRenderingKeywords.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/FoveatedRendering.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Input.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/TextureStack.hlsl"
        #include "Packages/com.unity.render-pipelines.core/ShaderLibrary/DebugMipmapStreamingMacros.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/ShaderGraphFunctions.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Shaders/2D/Include/Core2D.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/ShaderPass.hlsl"
        
        // --------------------------------------------------
        // Structs and Packing
        
        // custom interpolators pre packing
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPrePacking' */
        
        struct Attributes
        {
             float3 positionOS : POSITION;
             float3 normalOS : NORMAL;
             float4 tangentOS : TANGENT;
             float4 uv0 : TEXCOORD0;
             float4 color : COLOR;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(ATTRIBUTES_NEED_INSTANCEID)
             uint instanceID : INSTANCEID_SEMANTIC;
            #endif
        };
        struct Varyings
        {
             float4 positionCS : SV_POSITION;
             float3 positionWS;
             float3 normalWS;
             float4 texCoord0;
             float4 color;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        struct SurfaceDescriptionInputs
        {
             float4 uv0;
        };
        struct VertexDescriptionInputs
        {
             float3 ObjectSpaceNormal;
             float3 ObjectSpaceTangent;
             float3 ObjectSpacePosition;
        };
        struct PackedVaryings
        {
             float4 positionCS : SV_POSITION;
             float4 texCoord0 : INTERP0;
             float4 color : INTERP1;
             float3 positionWS : INTERP2;
             float3 normalWS : INTERP3;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
             uint instanceID : CUSTOM_INSTANCE_ID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
             uint stereoTargetEyeIndexAsBlendIdx0 : BLENDINDICES0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
             uint stereoTargetEyeIndexAsRTArrayIdx : SV_RenderTargetArrayIndex;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
             FRONT_FACE_TYPE cullFace : FRONT_FACE_SEMANTIC;
            #endif
        };
        
        PackedVaryings PackVaryings (Varyings input)
        {
            PackedVaryings output;
            ZERO_INITIALIZE(PackedVaryings, output);
            output.positionCS = input.positionCS;
            output.texCoord0.xyzw = input.texCoord0;
            output.color.xyzw = input.color;
            output.positionWS.xyz = input.positionWS;
            output.normalWS.xyz = input.normalWS;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        Varyings UnpackVaryings (PackedVaryings input)
        {
            Varyings output;
            output.positionCS = input.positionCS;
            output.texCoord0 = input.texCoord0.xyzw;
            output.color = input.color.xyzw;
            output.positionWS = input.positionWS.xyz;
            output.normalWS = input.normalWS.xyz;
            #if UNITY_ANY_INSTANCING_ENABLED || defined(VARYINGS_NEED_INSTANCEID)
            output.instanceID = input.instanceID;
            #endif
            #if (defined(UNITY_STEREO_MULTIVIEW_ENABLED)) || (defined(UNITY_STEREO_INSTANCING_ENABLED) && (defined(SHADER_API_GLES3) || defined(SHADER_API_GLCORE)))
            output.stereoTargetEyeIndexAsBlendIdx0 = input.stereoTargetEyeIndexAsBlendIdx0;
            #endif
            #if (defined(UNITY_STEREO_INSTANCING_ENABLED))
            output.stereoTargetEyeIndexAsRTArrayIdx = input.stereoTargetEyeIndexAsRTArrayIdx;
            #endif
            #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
            output.cullFace = input.cullFace;
            #endif
            return output;
        }
        
        
        // --------------------------------------------------
        // Graph
        
        // Graph Properties
        CBUFFER_START(UnityPerMaterial)
        float4 _Color;
        float _XOffset;
        float _YOffset;
        UNITY_TEXTURE_STREAMING_DEBUG_VARS;
        CBUFFER_END
        float4 _MainTex_TexelSize;
        
        
        // Object and Global properties
        SAMPLER(SamplerState_Linear_Repeat);
        TEXTURE2D(_MainTex);
        SAMPLER(sampler_MainTex);
        
        // Graph Includes
        // GraphIncludes: <None>
        
        // -- Property used by ScenePickingPass
        #ifdef SCENEPICKINGPASS
        float4 _SelectionID;
        #endif
        
        // -- Properties used by SceneSelectionPass
        #ifdef SCENESELECTIONPASS
        int _ObjectId;
        int _PassValue;
        #endif
        
        // Graph Functions
        
        void Unity_Multiply_float4_float4(float4 A, float4 B, out float4 Out)
        {
            Out = A * B;
        }
        
        void Unity_Combine_float(float R, float G, float B, float A, out float4 RGBA, out float3 RGB, out float2 RG)
        {
            RGBA = float4(R, G, B, A);
            RGB = float3(R, G, B);
            RG = float2(R, G);
        }
        
        void Unity_Negate_float(float In, out float Out)
        {
            Out = -1 * In;
        }
        
        void Unity_Divide_float(float A, float B, out float Out)
        {
            Out = A / B;
        }
        
        void Unity_TilingAndOffset_float(float2 UV, float2 Tiling, float2 Offset, out float2 Out)
        {
            Out = UV * Tiling + Offset;
        }
        
        void Unity_Add_float(float A, float B, out float Out)
        {
            Out = A + B;
        }
        
        void Unity_Clamp_float(float In, float Min, float Max, out float Out)
        {
            Out = clamp(In, Min, Max);
        }
        
        void Unity_Subtract_float(float A, float B, out float Out)
        {
            Out = A - B;
        }
        
        void Unity_Add_float4(float4 A, float4 B, out float4 Out)
        {
            Out = A + B;
        }
        
        // Custom interpolators pre vertex
        /* WARNING: $splice Could not find named fragment 'CustomInterpolatorPreVertex' */
        
        // Graph Vertex
        struct VertexDescription
        {
            float3 Position;
            float3 Normal;
            float3 Tangent;
        };
        
        VertexDescription VertexDescriptionFunction(VertexDescriptionInputs IN)
        {
            VertexDescription description = (VertexDescription)0;
            description.Position = IN.ObjectSpacePosition;
            description.Normal = IN.ObjectSpaceNormal;
            description.Tangent = IN.ObjectSpaceTangent;
            return description;
        }
        
        // Custom interpolators, pre surface
        #ifdef FEATURES_GRAPH_VERTEX
        Varyings CustomInterpolatorPassThroughFunc(inout Varyings output, VertexDescription input)
        {
        return output;
        }
        #define CUSTOMINTERPOLATOR_VARYPASSTHROUGH_FUNC
        #endif
        
        // Graph Pixel
        struct SurfaceDescription
        {
            float3 BaseColor;
            float Alpha;
        };
        
        SurfaceDescription SurfaceDescriptionFunction(SurfaceDescriptionInputs IN)
        {
            SurfaceDescription surface = (SurfaceDescription)0;
            UnityTexture2D _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float4 _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.tex, _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.samplerstate, _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.GetTransformedUV(IN.uv0.xy) );
            if (_Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4, _Property_9ccd882c608c4789a469b5a75f7d6430_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_R_4_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.r;
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_G_5_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.g;
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_B_6_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.b;
            float _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float = _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4.a;
            float4 _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4;
            Unity_Multiply_float4_float4(_SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_RGBA_0_Vector4, (_SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float.xxxx), _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4);
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_R_1_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[0];
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_G_2_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[1];
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_B_3_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[2];
            float _Split_efc242e8477f4cd3bbef2e44cbb431b9_A_4_Float = _Multiply_30a04363b67c4bceb0b47c4178b6c331_Out_2_Vector4[3];
            float4 _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGBA_4_Vector4;
            float3 _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGB_5_Vector3;
            float2 _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RG_6_Vector2;
            Unity_Combine_float(_Split_efc242e8477f4cd3bbef2e44cbb431b9_R_1_Float, _Split_efc242e8477f4cd3bbef2e44cbb431b9_G_2_Float, _Split_efc242e8477f4cd3bbef2e44cbb431b9_B_3_Float, _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float, _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGBA_4_Vector4, _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGB_5_Vector3, _Combine_30c9ffcd0d544b218ccd7d6d12df4403_RG_6_Vector2);
            UnityTexture2D _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float = _XOffset;
            float _Negate_558001f175c54e028fd138296951fffb_Out_1_Float;
            Unity_Negate_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, _Negate_558001f175c54e028fd138296951fffb_Out_1_Float);
            UnityTexture2D _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.z;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Height_2_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.w;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelWidth_3_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.x;
            float _TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_TexelHeight_4_Float = _Property_0d02f9c4a8fb4b4892e263885f7be219_Out_0_Texture2D.texelSize.y;
            float _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float;
            Unity_Divide_float(_Negate_558001f175c54e028fd138296951fffb_Out_1_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float);
            float2 _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2 = float2(_Divide_80bbef9176f04dfa8e0eac7fbd13fcfc_Out_2_Float, float(0));
            float2 _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_9fb3b9c785b8402e883590d5e55ea653_Out_0_Vector2, _TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2);
            float4 _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.tex, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.samplerstate, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_0db6449ff3134cbfb0aac0f4195525e6_Out_3_Vector2) );
            if (_Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4, _Property_0330b37545c24eb49a5aef9e8642ccda_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_R_4_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.r;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_G_5_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.g;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_B_6_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.b;
            float _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float = _SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_RGBA_0_Vector4.a;
            UnityTexture2D _Property_699a718062164e809913299e4c999933_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float;
            Unity_Divide_float(_Property_c81d98a74cfd485c8a790f6bd8c349ef_Out_0_Float, max(_TextureSize_b8bbada9f9184ddfb55a4af26bf0f318_Width_0_Float, 1.0), _Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float);
            float2 _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2 = float2(_Divide_498f006ca26e472c937cc913f0d33abd_Out_2_Float, float(0));
            float2 _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_978e933c183047aeac43c93cf3e7bf7a_Out_0_Vector2, _TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2);
            float4 _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.tex, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.samplerstate, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_368bca4b0ca4414eb10f7be82a0045e3_Out_3_Vector2) );
            if (_Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4, _Property_699a718062164e809913299e4c999933_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_R_4_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.r;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_G_5_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.g;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_B_6_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.b;
            float _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float = _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_RGBA_0_Vector4.a;
            float _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_37bb3f5eb3034decbb66560dac4044d0_A_7_Float, _SampleTexture2D_086d871c8c474c9aa5460b70bdd4c300_A_7_Float, _Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float);
            UnityTexture2D _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float = _YOffset;
            float _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float;
            Unity_Negate_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, _Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float);
            UnityTexture2D _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Width_0_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.z;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.w;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelWidth_3_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.x;
            float _TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_TexelHeight_4_Float = _Property_209b2e7b536f4fee9c6cded7fbd8504c_Out_0_Texture2D.texelSize.y;
            float _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float;
            Unity_Divide_float(_Negate_bb05d6c90f30486ab08df7d65404b4ca_Out_1_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2 = float2(float(0), _Divide_450172f1820c472d809287ef2913b81f_Out_2_Float);
            float2 _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_68321bc72786439aa7ee7ca9598106e8_Out_0_Vector2, _TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2);
            float4 _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.tex, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.samplerstate, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_785a7a6e28bb45b7a2fc0eb3bbf903d8_Out_3_Vector2) );
            if (_Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4, _Property_c47abcfdd17b49acaba945c806e70a45_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_R_4_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.r;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_G_5_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.g;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_B_6_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.b;
            float _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float = _SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_RGBA_0_Vector4.a;
            UnityTexture2D _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D = UnityBuildTexture2DStructInternal(_MainTex, sampler_MainTex, _MainTex_TexelSize, float4(1, 1, 0, 0), float4(0, 0, 0, 0));
            float _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float;
            Unity_Divide_float(_Property_f6c2e1e044a443b189e2eb801440cb84_Out_0_Float, max(_TextureSize_adc9183842fe49c39a8ceff72c7c7dd6_Height_2_Float, 1.0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2 = float2(float(0), _Divide_8410766228124bc1ab2a70ac293b8654_Out_2_Float);
            float2 _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2;
            Unity_TilingAndOffset_float(IN.uv0.xy, float2 (1, 1), _Vector2_7392f5083f704241831e9189a88e068b_Out_0_Vector2, _TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2);
            float4 _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = SAMPLE_TEXTURE2D(_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.tex, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.samplerstate, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.GetTransformedUV(_TilingAndOffset_ea548ee521134a62ad1bf6d949a577b5_Out_3_Vector2) );
            if (_Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode.x > 0)
                _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4 = DecodeHDRSample(_SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4, _Property_b0340129ab1d4d44b8af987ca0e8628f_Out_0_Texture2D.hdrDecode);
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_R_4_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.r;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_G_5_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.g;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_B_6_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.b;
            float _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float = _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_RGBA_0_Vector4.a;
            float _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float;
            Unity_Add_float(_SampleTexture2D_a2441c0826b14171a6b5f8b3938150e4_A_7_Float, _SampleTexture2D_ac4a2b6e04fd4788a82ef720f19b1977_A_7_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float);
            float _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float;
            Unity_Add_float(_Add_bfc7095807ea45aaafbc04e26ee67733_Out_2_Float, _Add_5516e7194f414b4db868e99d542b65d9_Out_2_Float, _Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float);
            float _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            Unity_Clamp_float(_Add_fe97ce97d833487a985b4457efcfb2fe_Out_2_Float, float(0), float(1), _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float);
            float _Subtract_075adcbae18c4841b2258b39a088a46b_Out_2_Float;
            Unity_Subtract_float(_Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float, _SampleTexture2D_e2b9861dcea74d63846c1a8dc6e5ca86_A_7_Float, _Subtract_075adcbae18c4841b2258b39a088a46b_Out_2_Float);
            float4 _Property_c3d58e33000c485e8d4d36ae28acdb8b_Out_0_Vector4 = _Color;
            float4 _Multiply_2ea69b71ab984b8ca108688dd32ebfad_Out_2_Vector4;
            Unity_Multiply_float4_float4((_Subtract_075adcbae18c4841b2258b39a088a46b_Out_2_Float.xxxx), _Property_c3d58e33000c485e8d4d36ae28acdb8b_Out_0_Vector4, _Multiply_2ea69b71ab984b8ca108688dd32ebfad_Out_2_Vector4);
            float4 _Add_2234a6811aad4b76975450f5446adc83_Out_2_Vector4;
            Unity_Add_float4(_Combine_30c9ffcd0d544b218ccd7d6d12df4403_RGBA_4_Vector4, _Multiply_2ea69b71ab984b8ca108688dd32ebfad_Out_2_Vector4, _Add_2234a6811aad4b76975450f5446adc83_Out_2_Vector4);
            surface.BaseColor = (_Add_2234a6811aad4b76975450f5446adc83_Out_2_Vector4.xyz);
            surface.Alpha = _Clamp_718d0da11f8a42e1bb1ceb308e42ce9f_Out_3_Float;
            return surface;
        }
        
        // --------------------------------------------------
        // Build Graph Inputs
        #ifdef HAVE_VFX_MODIFICATION
        #define VFX_SRP_ATTRIBUTES Attributes
        #define VFX_SRP_VARYINGS Varyings
        #define VFX_SRP_SURFACE_INPUTS SurfaceDescriptionInputs
        #endif
        VertexDescriptionInputs BuildVertexDescriptionInputs(Attributes input)
        {
            VertexDescriptionInputs output;
            ZERO_INITIALIZE(VertexDescriptionInputs, output);
        
            output.ObjectSpaceNormal =                          input.normalOS;
            output.ObjectSpaceTangent =                         input.tangentOS.xyz;
            output.ObjectSpacePosition =                        input.positionOS;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        
            return output;
        }
        SurfaceDescriptionInputs BuildSurfaceDescriptionInputs(Varyings input)
        {
            SurfaceDescriptionInputs output;
            ZERO_INITIALIZE(SurfaceDescriptionInputs, output);
        
        #ifdef HAVE_VFX_MODIFICATION
        #if VFX_USE_GRAPH_VALUES
            uint instanceActiveIndex = asuint(UNITY_ACCESS_INSTANCED_PROP(PerInstance, _InstanceActiveIndex));
            /* WARNING: $splice Could not find named fragment 'VFXLoadGraphValues' */
        #endif
            /* WARNING: $splice Could not find named fragment 'VFXSetFragInputs' */
        
        #endif
        
            
        
        
        
        
        
        
            #if UNITY_UV_STARTS_AT_TOP
            #else
            #endif
        
        
            output.uv0 = input.texCoord0;
        #if UNITY_ANY_INSTANCING_ENABLED
        #else // TODO: XR support for procedural instancing because in this case UNITY_ANY_INSTANCING_ENABLED is not defined and instanceID is incorrect.
        #endif
        #if defined(SHADER_STAGE_FRAGMENT) && defined(VARYINGS_NEED_CULLFACE)
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN output.FaceSign =                    IS_FRONT_VFACE(input.cullFace, true, false);
        #else
        #define BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        #endif
        #undef BUILD_SURFACE_DESCRIPTION_INPUTS_OUTPUT_FACESIGN
        
                return output;
        }
        
        // --------------------------------------------------
        // Main
        
        #include "Packages/com.unity.render-pipelines.universal/Editor/ShaderGraph/Includes/Varyings.hlsl"
        #include "Packages/com.unity.render-pipelines.universal/Editor/2D/ShaderGraph/Includes/SpriteUnlitPass.hlsl"
        
        // --------------------------------------------------
        // Visual Effect Vertex Invocations
        #ifdef HAVE_VFX_MODIFICATION
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/VisualEffectVertex.hlsl"
        #endif
        
        ENDHLSL
        }
    }
    CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
    CustomEditorForRenderPipeline "UnityEditor.ShaderGraphSpriteGUI" "UnityEngine.Rendering.Universal.UniversalRenderPipelineAsset"
    FallBack "Hidden/Shader Graph/FallbackError"
}