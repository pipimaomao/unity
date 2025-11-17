// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "VFXCore"
{
	Properties
	{
		[Toggle][Enum(OFF,2,ON,0)]_TOP("TOP", Float) = 2
		[Enum(AlphaBlend,10,Additive,1)]_Dst("Add/Blend", Float) = 10
		[Enum(UnityEngine.Rendering.CullMode)]_CullMode("CullMode", Float) = 0
		_Emission("Emission", Float) = 1
		_Opacity("Opacity", Float) = 1
		_IntensityPower("EmissionPower", Float) = 1
		_OpacityPower("OpacityPower", Float) = 1
		[Toggle][Enum(OFF,0,ON,1)]_DepthFade("DepthFade", Float) = 0
		[KeywordEnum(OFF,ON)] _AntiDepthFade("AntiDepthFade", Float) = 0
		_FadeBokeh("FadeBokeh", Float) = 1
		[Enum(OFF,0,ON,1)]_Custom_UV("Custom_UV", Float) = 0
		[Header(Main Mode)]_MainTex("MainTex", 2D) = "white" {}
		[Enum(OFF,0,ON,1)]_Use_base_color("Use_base_color", Float) = 0
		[HDR]_Color("Color", Color) = (1,1,1,1)
		_Desatruate("Desatruate", Range( 0 , 1)) = 0
		[KeywordEnum(R,G,B,A)] _MainTex_TONGDAO("MainTex_TONGDAO", Float) = 0
		[Toggle]_MainPolar("MainPolar", Float) = 0
		[Enum(Repeat,0,Clmap,1)]_MainTexClamp("MainTexClamp", Float) = 0
		_MainTexRotating2("MainTexRotating", Range( 0 , 360)) = 0
		_MainTex_U("MainTex_U", Float) = 0
		_MainTex_V("MainTex_V", Float) = 0
		[Header(Mask01 Mode)]_MaskTex1("MaskTex01Data", 2D) = "white" {}
		[Enum(R,0,A,1)]_MaskTex01AR("MaskTex01A/R", Float) = 0
		[Toggle]_Mask01Polar("Mask01Polar", Float) = 0
		[Enum(Repeat,0,Clmap,1)]_MaskTex01Clamp("MaskTex01Clamp", Float) = 0
		_Mask01TexRotating1("Mask01TexRotating", Range( 0 , 360)) = 0
		_MaskTex_U2("MaskTex_U1", Float) = 0
		_MaskTex_V2("MaskTex_V1", Float) = 0
		[Enum(OFF,0,ON,1)][Header(Noise Mode)]_OpenNoise("OpenNoise", Float) = 0
		_NoiseTex("NoiseTex", 2D) = "white" {}
		[Enum(R,0,A,1)]_NoiseAR("NoiseA/R", Float) = 0
		[Toggle]_NoisePolar("NoisePolar", Float) = 0
		_NoiseTexRotating("NoiseTexRotating", Range( 0 , 360)) = 0
		_NoiseIntensity("NoiseIntensity", Float) = 0
		_NoiseTex_U1("NoiseTex_U", Float) = 0
		_NoiseTex_V1("NoiseTex_V", Float) = 0
		[Enum(OFF,0,ON,1)]_NoiseMask01("NoiseMask01", Float) = 0
		[Enum(OFF,0,ON,1)]_NoiseDissolve("NoiseDissolve", Float) = 0
		[Enum(OFF,0,ON,1)]_NoiseFixedTex("NoiseFixedTex", Float) = 0
		[Enum(OFF,0,ON,1)]_NoiseGradient("NoiseGradient", Float) = 0
		[Header(Dissslve Mode)]_DissolveTex("DissolveTex", 2D) = "white" {}
		[KeywordEnum(R,G,B,A)] _Dissolve_tongdao("Dissolve_tongdao", Float) = 0
		[Toggle]_DissolvePolar("DissolvePolar", Float) = 0
		[Enum(Repeat,0,Clmap,1)]_DissolveTexClamp1("DissolveTexClamp", Float) = 0
		_DissolveTexRotating1("DissolveTexRotating", Range( 0 , 360)) = 0
		_Dissolve_U("Dissolve_U", Float) = 0
		_Dissolve_V("Dissolve_V", Float) = 0
		_DissolveIntensity("DissolveIntensity", Range( 0 , 1)) = 0
		_SoftaDissolve1("SoftaDissolve", Range( 0 , 1)) = 0
		[HDR]_DissolveLineColor1("LineColor", Color) = (0,0,0,0)
		[Header(DissloveTexPlus)][Enum(OFF,0,ON,1)]_OpenFixed("OpenFixed", Float) = 0
		[Enum(OFF,0,ON,1)]_SystemFixed("SystemFixed", Float) = 0
		_FixedPower("FixedPower", Range( 0 , 1)) = 0
		[NoScaleOffset][Header(FixedTex Mode)]_FixedTex("FixedTex", 2D) = "white" {}
		[Enum(R,0,A,1)]_FixedTexAR("FixedTexA/R", Float) = 1
		[Toggle]_FixedTexPola("FixedTexPola", Float) = 0
		_FixedTexRotating2("FixedTexRotating", Range( 0 , 360)) = 0
		[Header(Gradient Mode)]_GradientTex("GradientTex", 2D) = "white" {}
		[Toggle]_GradientPolar1("GradientPolar", Float) = 0
		_GradientRotating("GradientRotating", Range( 0 , 360)) = 0
		_Gradient_U1("Gradient_U", Float) = 0
		_Gradient_V1("Gradient_V", Float) = 0
		[Enum(OFF,0,ON,1)]_Fresnel("Fresnel", Float) = 0
		[Enum(OFF,0,ON,1)]_Fresnel_fanxiang("Fresnel_fanxiang", Float) = 0
		_soft_mode_edge("soft_mode_edge", Float) = 1
		_Dissolve_edge("Dissolve_edge", Float) = 0
		[HideInInspector] _tex4coord2( "", 2D ) = "white" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] _tex4coord4( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IsEmissive" = "true"  }
		Cull [_CullMode]
		ZWrite Off
		ZTest [_TOP]
		Blend SrcAlpha [_Dst]
		
		CGPROGRAM
		#include "UnityPBSLighting.cginc"
		#include "UnityShaderVariables.cginc"
		#include "UnityCG.cginc"
		#pragma target 3.0
		#pragma shader_feature_local _DISSOLVE_TONGDAO_R _DISSOLVE_TONGDAO_G _DISSOLVE_TONGDAO_B _DISSOLVE_TONGDAO_A
		#pragma shader_feature_local _MAINTEX_TONGDAO_R _MAINTEX_TONGDAO_G _MAINTEX_TONGDAO_B _MAINTEX_TONGDAO_A
		#pragma shader_feature_local _ANTIDEPTHFADE_OFF _ANTIDEPTHFADE_ON
		#pragma surface surf StandardCustomLighting keepalpha noshadow novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 uv2_tex4coord2;
			float4 vertexColor : COLOR;
			float4 uv4_tex4coord4;
			float4 screenPos;
			half3 worldNormal;
			float3 viewDir;
		};

		struct SurfaceOutputCustomLightingCustom
		{
			half3 Albedo;
			half3 Normal;
			half3 Emission;
			half Metallic;
			half Smoothness;
			half Occlusion;
			half Alpha;
			Input SurfInput;
			UnityGIInput GIData;
		};

		uniform half _TOP;
		uniform half _CullMode;
		uniform half _Dst;
		uniform sampler2D _DissolveTex;
		uniform half _Dissolve_U;
		uniform half _Dissolve_V;
		uniform float4 _DissolveTex_ST;
		uniform half _DissolvePolar;
		uniform half _MainTexRotating2;
		uniform half _Mask01TexRotating1;
		uniform half _NoiseTexRotating;
		uniform half _DissolveTexRotating1;
		uniform half _DissolveTexClamp1;
		uniform sampler2D _NoiseTex;
		uniform half _NoiseTex_U1;
		uniform half _NoiseTex_V1;
		uniform float4 _NoiseTex_ST;
		uniform half _NoisePolar;
		uniform half _NoiseAR;
		uniform half _NoiseIntensity;
		uniform half _Custom_UV;
		uniform half _OpenNoise;
		uniform half _NoiseDissolve;
		uniform sampler2D _FixedTex;
		uniform half _FixedTexPola;
		uniform half _FixedTexRotating2;
		uniform half _NoiseFixedTex;
		uniform half _FixedTexAR;
		uniform half _SystemFixed;
		uniform half _FixedPower;
		uniform half _OpenFixed;
		uniform half _DissolveIntensity;
		uniform half _SoftaDissolve1;
		uniform half _Dissolve_edge;
		uniform half4 _DissolveLineColor1;
		uniform sampler2D _MainTex;
		uniform half _MainTex_U;
		uniform half _MainTex_V;
		uniform float4 _MainTex_ST;
		uniform half _MainPolar;
		uniform half _MainTexClamp;
		uniform half _Use_base_color;
		uniform half4 _Color;
		uniform sampler2D _GradientTex;
		uniform half _Gradient_U1;
		uniform half _Gradient_V1;
		uniform float4 _GradientTex_ST;
		uniform half _GradientPolar1;
		uniform half _GradientRotating;
		uniform half _NoiseGradient;
		uniform half _Desatruate;
		uniform half _Emission;
		uniform half _IntensityPower;
		uniform sampler2D _MaskTex1;
		uniform half _MaskTex_U2;
		uniform half _MaskTex_V2;
		uniform float4 _MaskTex1_ST;
		uniform half _Mask01Polar;
		uniform half _MaskTex01Clamp;
		uniform half _NoiseMask01;
		uniform half _MaskTex01AR;
		UNITY_DECLARE_DEPTH_TEXTURE( _CameraDepthTexture );
		uniform float4 _CameraDepthTexture_TexelSize;
		uniform half _FadeBokeh;
		uniform half _DepthFade;
		uniform half _Opacity;
		uniform half _OpacityPower;
		uniform half _soft_mode_edge;
		uniform half _Fresnel_fanxiang;
		uniform half _Fresnel;

		inline half4 LightingStandardCustomLighting( inout SurfaceOutputCustomLightingCustom s, half3 viewDir, UnityGI gi )
		{
			UnityGIInput data = s.GIData;
			Input i = s.SurfInput;
			half4 c = 0;
			half2 appendResult586 = (half2(_MainTex_U , _MainTex_V));
			half2 appendResult604 = (half2(i.uv2_tex4coord2.x , i.uv2_tex4coord2.y));
			half2 Costom1XY605 = appendResult604;
			half Custom_UV671 = _Custom_UV;
			half2 lerpResult808 = lerp( float2( 0,0 ) , Costom1XY605 , Custom_UV671);
			float2 uv_MainTex = i.uv_texcoord * _MainTex_ST.xy + _MainTex_ST.zw;
			half2 CenteredUV15_g64 = ( uv_MainTex - float2( 0.51,0.5 ) );
			half2 break17_g64 = CenteredUV15_g64;
			half2 appendResult23_g64 = (half2(saturate( ( length( CenteredUV15_g64 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g64.y , break17_g64.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult797 = lerp( uv_MainTex , appendResult23_g64 , _MainPolar);
			half4 appendResult749 = (half4(_MainTexRotating2 , _Mask01TexRotating1 , _NoiseTexRotating , _DissolveTexRotating1));
			half4 break750 = appendResult749;
			half MainTexWhirl759 = ( ( break750.x * UNITY_PI ) / 180.0 );
			float cos615 = cos( MainTexWhirl759 );
			float sin615 = sin( MainTexWhirl759 );
			half2 rotator615 = mul( lerpResult797 - float2( 0.5,0.5 ) , float2x2( cos615 , -sin615 , sin615 , cos615 )) + float2( 0.5,0.5 );
			half2 panner814 = ( 1.0 * _Time.y * appendResult586 + ( lerpResult808 + rotator615 ));
			half2 lerpResult618 = lerp( panner814 , saturate( panner814 ) , _MainTexClamp);
			half2 appendResult887 = (half2(_NoiseTex_U1 , _NoiseTex_V1));
			float2 uv_NoiseTex = i.uv_texcoord * _NoiseTex_ST.xy + _NoiseTex_ST.zw;
			half2 CenteredUV15_g57 = ( uv_NoiseTex - float2( 0.51,0.5 ) );
			half2 break17_g57 = CenteredUV15_g57;
			half2 appendResult23_g57 = (half2(saturate( ( length( CenteredUV15_g57 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g57.y , break17_g57.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult1394 = lerp( uv_NoiseTex , appendResult23_g57 , _NoisePolar);
			half NoiseTexWhirl761 = ( ( break750.z * UNITY_PI ) / 180.0 );
			float cos922 = cos( NoiseTexWhirl761 );
			float sin922 = sin( NoiseTexWhirl761 );
			half2 rotator922 = mul( lerpResult1394 - float2( 0.5,0.5 ) , float2x2( cos922 , -sin922 , sin922 , cos922 )) + float2( 0.5,0.5 );
			half2 panner901 = ( 1.0 * _Time.y * appendResult887 + rotator922);
			half2 NoiseTezUV889 = panner901;
			half4 tex2DNode854 = tex2D( _NoiseTex, NoiseTezUV889 );
			half lerpResult1408 = lerp( tex2DNode854.r , tex2DNode854.a , _NoiseAR);
			half lerpResult883 = lerp( 0.0 , (0) , Custom_UV671);
			half lerpResult909 = lerp( 0.0 , ( (-0.5 + (lerpResult1408 - 0.0) * (0.5 - -0.5) / (1.0 - 0.0)) * ( _NoiseIntensity + lerpResult883 ) ) , _OpenNoise);
			half Noise895 = lerpResult909;
			half2 MianUV620 = ( lerpResult618 + Noise895 );
			half4 tex2DNode1 = tex2D( _MainTex, MianUV620 );
			#if defined(_MAINTEX_TONGDAO_R)
				half staticSwitch1536 = tex2DNode1.r;
			#elif defined(_MAINTEX_TONGDAO_G)
				half staticSwitch1536 = tex2DNode1.g;
			#elif defined(_MAINTEX_TONGDAO_B)
				half staticSwitch1536 = tex2DNode1.b;
			#elif defined(_MAINTEX_TONGDAO_A)
				half staticSwitch1536 = tex2DNode1.a;
			#else
				half staticSwitch1536 = tex2DNode1.r;
			#endif
			half2 appendResult631 = (half2(_MaskTex_U2 , _MaskTex_V2));
			half2 appendResult652 = (half2(i.uv4_tex4coord4.x , i.uv4_tex4coord4.y));
			half2 Costom2XY653 = appendResult652;
			half2 lerpResult852 = lerp( float2( 0,0 ) , Costom2XY653 , Custom_UV671);
			float2 uv_MaskTex1 = i.uv_texcoord * _MaskTex1_ST.xy + _MaskTex1_ST.zw;
			half2 CenteredUV15_g68 = ( uv_MaskTex1 - float2( 0.51,0.5 ) );
			half2 break17_g68 = CenteredUV15_g68;
			half2 appendResult23_g68 = (half2(saturate( ( length( CenteredUV15_g68 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g68.y , break17_g68.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult824 = lerp( uv_MaskTex1 , appendResult23_g68 , _Mask01Polar);
			half Mask01Whirl760 = ( ( break750.y * UNITY_PI ) / 180.0 );
			float cos825 = cos( Mask01Whirl760 );
			float sin825 = sin( Mask01Whirl760 );
			half2 rotator825 = mul( lerpResult824 - float2( 0.5,0.5 ) , float2x2( cos825 , -sin825 , sin825 , cos825 )) + float2( 0.5,0.5 );
			half2 panner831 = ( 1.0 * _Time.y * appendResult631 + ( lerpResult852 + rotator825 ));
			half2 lerpResult660 = lerp( panner831 , saturate( panner831 ) , _MaskTex01Clamp);
			half2 Mask01UV661 = ( lerpResult660 + ( Noise895 * _NoiseMask01 ) );
			half4 tex2DNode641 = tex2D( _MaskTex1, Mask01UV661 );
			half lerpResult1524 = lerp( tex2DNode641.r , tex2DNode641.a , _MaskTex01AR);
			half MaskAlpha790 = lerpResult1524;
			float4 ase_screenPos = float4( i.screenPos.xyz , i.screenPos.w + 0.00000000001 );
			half4 ase_screenPosNorm = ase_screenPos / ase_screenPos.w;
			ase_screenPosNorm.z = ( UNITY_NEAR_CLIP_VALUE >= 0 ) ? ase_screenPosNorm.z : ase_screenPosNorm.z * 0.5 + 0.5;
			float screenDepth840 = LinearEyeDepth(SAMPLE_DEPTH_TEXTURE( _CameraDepthTexture, ase_screenPosNorm.xy ));
			half distanceDepth840 = abs( ( screenDepth840 - LinearEyeDepth( ase_screenPosNorm.z ) ) / ( _FadeBokeh ) );
			half temp_output_841_0 = saturate( distanceDepth840 );
			#if defined(_ANTIDEPTHFADE_OFF)
				half staticSwitch843 = temp_output_841_0;
			#elif defined(_ANTIDEPTHFADE_ON)
				half staticSwitch843 = ( 1.0 - temp_output_841_0 );
			#else
				half staticSwitch843 = temp_output_841_0;
			#endif
			half lerpResult836 = lerp( 1.0 , staticSwitch843 , _DepthFade);
			half DepthFade844 = lerpResult836;
			half2 appendResult986 = (half2(_Dissolve_U , _Dissolve_V));
			float2 uv_DissolveTex = i.uv_texcoord * _DissolveTex_ST.xy + _DissolveTex_ST.zw;
			half2 CenteredUV15_g59 = ( uv_DissolveTex - float2( 0.51,0.5 ) );
			half2 break17_g59 = CenteredUV15_g59;
			half2 appendResult23_g59 = (half2(saturate( ( length( CenteredUV15_g59 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g59.y , break17_g59.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult973 = lerp( uv_DissolveTex , appendResult23_g59 , _DissolvePolar);
			half DissolveWhirl768 = ( ( break750.w * UNITY_PI ) / 180.0 );
			float cos971 = cos( DissolveWhirl768 );
			float sin971 = sin( DissolveWhirl768 );
			half2 rotator971 = mul( lerpResult973 - float2( 0.5,0.5 ) , float2x2( cos971 , -sin971 , sin971 , cos971 )) + float2( 0.5,0.5 );
			half2 panner987 = ( 1.0 * _Time.y * appendResult986 + rotator971);
			half2 lerpResult989 = lerp( panner987 , saturate( panner987 ) , _DissolveTexClamp1);
			half2 DissolveUV997 = ( lerpResult989 + ( Noise895 * _NoiseDissolve ) );
			half4 tex2DNode968 = tex2D( _DissolveTex, DissolveUV997 );
			#if defined(_DISSOLVE_TONGDAO_R)
				half staticSwitch1577 = tex2DNode968.r;
			#elif defined(_DISSOLVE_TONGDAO_G)
				half staticSwitch1577 = tex2DNode968.g;
			#elif defined(_DISSOLVE_TONGDAO_B)
				half staticSwitch1577 = tex2DNode968.b;
			#elif defined(_DISSOLVE_TONGDAO_A)
				half staticSwitch1577 = tex2DNode968.a;
			#else
				half staticSwitch1577 = tex2DNode968.r;
			#endif
			half2 CenteredUV15_g58 = ( uv_NoiseTex - float2( 0.51,0.5 ) );
			half2 break17_g58 = CenteredUV15_g58;
			half2 appendResult23_g58 = (half2(saturate( ( length( CenteredUV15_g58 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g58.y , break17_g58.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult1215 = lerp( uv_NoiseTex , appendResult23_g58 , _FixedTexPola);
			float cos1220 = cos( ( ( _FixedTexRotating2 * UNITY_PI ) / 180.0 ) );
			float sin1220 = sin( ( ( _FixedTexRotating2 * UNITY_PI ) / 180.0 ) );
			half2 rotator1220 = mul( lerpResult1215 - float2( 0.5,0.5 ) , float2x2( cos1220 , -sin1220 , sin1220 , cos1220 )) + float2( 0.5,0.5 );
			half2 DisslovePlusUV1053 = ( rotator1220 + ( Noise895 * _NoiseFixedTex ) );
			half4 tex2DNode1385 = tex2D( _FixedTex, DisslovePlusUV1053 );
			half lerpResult1404 = lerp( tex2DNode1385.r , tex2DNode1385.a , _FixedTexAR);
			half lerpResult1389 = lerp( lerpResult1404 , ( 1.0 - (DisslovePlusUV1053).y ) , _SystemFixed);
			half FixedTex1319 = ( lerpResult1389 / saturate( ( 1.0 - _FixedPower ) ) );
			half lerpResult1370 = lerp( staticSwitch1577 , ( staticSwitch1577 - ( 1.0 - FixedTex1319 ) ) , _OpenFixed);
			half temp_output_1_0_g69 = lerpResult1370;
			half lerpResult9_g69 = lerp( temp_output_1_0_g69 , ( 1.0 - temp_output_1_0_g69 ) , 0.0);
			half Costom1Z870 = i.uv2_tex4coord2.z;
			half lerpResult1518 = lerp( _DissolveIntensity , ( _DissolveIntensity + Costom1Z870 ) , Custom_UV671);
			half temp_output_3_0_g69 = _SoftaDissolve1;
			half Dissolve1383 = saturate( ( ( ( ( lerpResult9_g69 + 1.0 ) - ( lerpResult1518 * ( 1.0 + ( 1.0 - temp_output_3_0_g69 ) ) ) ) - temp_output_3_0_g69 ) / ( 1.0 - temp_output_3_0_g69 ) ) );
			half3 ase_worldNormal = i.worldNormal;
			half dotResult1593 = dot( ase_worldNormal , i.viewDir );
			half temp_output_1596_0 = saturate( pow( dotResult1593 , _soft_mode_edge ) );
			half lerpResult1602 = lerp( temp_output_1596_0 , ( 1.0 - temp_output_1596_0 ) , _Fresnel_fanxiang);
			half lerpResult1599 = lerp( 1.0 , lerpResult1602 , _Fresnel);
			c.rgb = 0;
			c.a = ( pow( ( saturate( ( staticSwitch1536 * _Color.a * i.vertexColor.a * MaskAlpha790 * DepthFade844 * Dissolve1383 ) ) * _Opacity ) , _OpacityPower ) * lerpResult1599 );
			return c;
		}

		inline void LightingStandardCustomLighting_GI( inout SurfaceOutputCustomLightingCustom s, UnityGIInput data, inout UnityGI gi )
		{
			s.GIData = data;
		}

		void surf( Input i , inout SurfaceOutputCustomLightingCustom o )
		{
			o.SurfInput = i;
			half2 appendResult986 = (half2(_Dissolve_U , _Dissolve_V));
			float2 uv_DissolveTex = i.uv_texcoord * _DissolveTex_ST.xy + _DissolveTex_ST.zw;
			half2 CenteredUV15_g59 = ( uv_DissolveTex - float2( 0.51,0.5 ) );
			half2 break17_g59 = CenteredUV15_g59;
			half2 appendResult23_g59 = (half2(saturate( ( length( CenteredUV15_g59 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g59.y , break17_g59.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult973 = lerp( uv_DissolveTex , appendResult23_g59 , _DissolvePolar);
			half4 appendResult749 = (half4(_MainTexRotating2 , _Mask01TexRotating1 , _NoiseTexRotating , _DissolveTexRotating1));
			half4 break750 = appendResult749;
			half DissolveWhirl768 = ( ( break750.w * UNITY_PI ) / 180.0 );
			float cos971 = cos( DissolveWhirl768 );
			float sin971 = sin( DissolveWhirl768 );
			half2 rotator971 = mul( lerpResult973 - float2( 0.5,0.5 ) , float2x2( cos971 , -sin971 , sin971 , cos971 )) + float2( 0.5,0.5 );
			half2 panner987 = ( 1.0 * _Time.y * appendResult986 + rotator971);
			half2 lerpResult989 = lerp( panner987 , saturate( panner987 ) , _DissolveTexClamp1);
			half2 appendResult887 = (half2(_NoiseTex_U1 , _NoiseTex_V1));
			float2 uv_NoiseTex = i.uv_texcoord * _NoiseTex_ST.xy + _NoiseTex_ST.zw;
			half2 CenteredUV15_g57 = ( uv_NoiseTex - float2( 0.51,0.5 ) );
			half2 break17_g57 = CenteredUV15_g57;
			half2 appendResult23_g57 = (half2(saturate( ( length( CenteredUV15_g57 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g57.y , break17_g57.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult1394 = lerp( uv_NoiseTex , appendResult23_g57 , _NoisePolar);
			half NoiseTexWhirl761 = ( ( break750.z * UNITY_PI ) / 180.0 );
			float cos922 = cos( NoiseTexWhirl761 );
			float sin922 = sin( NoiseTexWhirl761 );
			half2 rotator922 = mul( lerpResult1394 - float2( 0.5,0.5 ) , float2x2( cos922 , -sin922 , sin922 , cos922 )) + float2( 0.5,0.5 );
			half2 panner901 = ( 1.0 * _Time.y * appendResult887 + rotator922);
			half2 NoiseTezUV889 = panner901;
			half4 tex2DNode854 = tex2D( _NoiseTex, NoiseTezUV889 );
			half lerpResult1408 = lerp( tex2DNode854.r , tex2DNode854.a , _NoiseAR);
			half Custom_UV671 = _Custom_UV;
			half lerpResult883 = lerp( 0.0 , (0) , Custom_UV671);
			half lerpResult909 = lerp( 0.0 , ( (-0.5 + (lerpResult1408 - 0.0) * (0.5 - -0.5) / (1.0 - 0.0)) * ( _NoiseIntensity + lerpResult883 ) ) , _OpenNoise);
			half Noise895 = lerpResult909;
			half2 DissolveUV997 = ( lerpResult989 + ( Noise895 * _NoiseDissolve ) );
			half4 tex2DNode968 = tex2D( _DissolveTex, DissolveUV997 );
			#if defined(_DISSOLVE_TONGDAO_R)
				half staticSwitch1577 = tex2DNode968.r;
			#elif defined(_DISSOLVE_TONGDAO_G)
				half staticSwitch1577 = tex2DNode968.g;
			#elif defined(_DISSOLVE_TONGDAO_B)
				half staticSwitch1577 = tex2DNode968.b;
			#elif defined(_DISSOLVE_TONGDAO_A)
				half staticSwitch1577 = tex2DNode968.a;
			#else
				half staticSwitch1577 = tex2DNode968.r;
			#endif
			half2 CenteredUV15_g58 = ( uv_NoiseTex - float2( 0.51,0.5 ) );
			half2 break17_g58 = CenteredUV15_g58;
			half2 appendResult23_g58 = (half2(saturate( ( length( CenteredUV15_g58 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g58.y , break17_g58.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult1215 = lerp( uv_NoiseTex , appendResult23_g58 , _FixedTexPola);
			float cos1220 = cos( ( ( _FixedTexRotating2 * UNITY_PI ) / 180.0 ) );
			float sin1220 = sin( ( ( _FixedTexRotating2 * UNITY_PI ) / 180.0 ) );
			half2 rotator1220 = mul( lerpResult1215 - float2( 0.5,0.5 ) , float2x2( cos1220 , -sin1220 , sin1220 , cos1220 )) + float2( 0.5,0.5 );
			half2 DisslovePlusUV1053 = ( rotator1220 + ( Noise895 * _NoiseFixedTex ) );
			half4 tex2DNode1385 = tex2D( _FixedTex, DisslovePlusUV1053 );
			half lerpResult1404 = lerp( tex2DNode1385.r , tex2DNode1385.a , _FixedTexAR);
			half lerpResult1389 = lerp( lerpResult1404 , ( 1.0 - (DisslovePlusUV1053).y ) , _SystemFixed);
			half FixedTex1319 = ( lerpResult1389 / saturate( ( 1.0 - _FixedPower ) ) );
			half lerpResult1370 = lerp( staticSwitch1577 , ( staticSwitch1577 - ( 1.0 - FixedTex1319 ) ) , _OpenFixed);
			half temp_output_1_0_g69 = lerpResult1370;
			half lerpResult9_g69 = lerp( temp_output_1_0_g69 , ( 1.0 - temp_output_1_0_g69 ) , 0.0);
			half Costom1Z870 = i.uv2_tex4coord2.z;
			half lerpResult1518 = lerp( _DissolveIntensity , ( _DissolveIntensity + Costom1Z870 ) , Custom_UV671);
			half temp_output_3_0_g69 = _SoftaDissolve1;
			half Dissolve1383 = saturate( ( ( ( ( lerpResult9_g69 + 1.0 ) - ( lerpResult1518 * ( 1.0 + ( 1.0 - temp_output_3_0_g69 ) ) ) ) - temp_output_3_0_g69 ) / ( 1.0 - temp_output_3_0_g69 ) ) );
			half temp_output_1_0_g70 = lerpResult1370;
			half lerpResult9_g70 = lerp( temp_output_1_0_g70 , ( 1.0 - temp_output_1_0_g70 ) , 0.0);
			half temp_output_3_0_g70 = _SoftaDissolve1;
			half4 DissolveLine1425 = ( ( Dissolve1383 - saturate( ( ( ( ( lerpResult9_g70 + 1.0 ) - ( ( lerpResult1518 + _Dissolve_edge ) * ( 1.0 + ( 1.0 - temp_output_3_0_g70 ) ) ) ) - temp_output_3_0_g70 ) / ( 1.0 - temp_output_3_0_g70 ) ) ) ) * _DissolveLineColor1 );
			half2 appendResult586 = (half2(_MainTex_U , _MainTex_V));
			half2 appendResult604 = (half2(i.uv2_tex4coord2.x , i.uv2_tex4coord2.y));
			half2 Costom1XY605 = appendResult604;
			half2 lerpResult808 = lerp( float2( 0,0 ) , Costom1XY605 , Custom_UV671);
			float2 uv_MainTex = i.uv_texcoord * _MainTex_ST.xy + _MainTex_ST.zw;
			half2 CenteredUV15_g64 = ( uv_MainTex - float2( 0.51,0.5 ) );
			half2 break17_g64 = CenteredUV15_g64;
			half2 appendResult23_g64 = (half2(saturate( ( length( CenteredUV15_g64 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g64.y , break17_g64.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult797 = lerp( uv_MainTex , appendResult23_g64 , _MainPolar);
			half MainTexWhirl759 = ( ( break750.x * UNITY_PI ) / 180.0 );
			float cos615 = cos( MainTexWhirl759 );
			float sin615 = sin( MainTexWhirl759 );
			half2 rotator615 = mul( lerpResult797 - float2( 0.5,0.5 ) , float2x2( cos615 , -sin615 , sin615 , cos615 )) + float2( 0.5,0.5 );
			half2 panner814 = ( 1.0 * _Time.y * appendResult586 + ( lerpResult808 + rotator615 ));
			half2 lerpResult618 = lerp( panner814 , saturate( panner814 ) , _MainTexClamp);
			half2 MianUV620 = ( lerpResult618 + Noise895 );
			half4 tex2DNode1 = tex2D( _MainTex, MianUV620 );
			#if defined(_MAINTEX_TONGDAO_R)
				half staticSwitch1536 = tex2DNode1.r;
			#elif defined(_MAINTEX_TONGDAO_G)
				half staticSwitch1536 = tex2DNode1.g;
			#elif defined(_MAINTEX_TONGDAO_B)
				half staticSwitch1536 = tex2DNode1.b;
			#elif defined(_MAINTEX_TONGDAO_A)
				half staticSwitch1536 = tex2DNode1.a;
			#else
				half staticSwitch1536 = tex2DNode1.r;
			#endif
			half4 temp_cast_0 = (staticSwitch1536).xxxx;
			half4 lerpResult1538 = lerp( temp_cast_0 , tex2DNode1 , _Use_base_color);
			half2 appendResult1470 = (half2(_Gradient_U1 , _Gradient_V1));
			float2 uv_GradientTex = i.uv_texcoord * _GradientTex_ST.xy + _GradientTex_ST.zw;
			half2 CenteredUV15_g67 = ( uv_GradientTex - float2( 0.51,0.5 ) );
			half2 break17_g67 = CenteredUV15_g67;
			half2 appendResult23_g67 = (half2(saturate( ( length( CenteredUV15_g67 ) * 1.0 * 1.0 ) ) , saturate( ( ( atan2( break17_g67.y , break17_g67.x ) / ( 2.0 * UNITY_PI ) ) + 0.5 ) )));
			half2 lerpResult1450 = lerp( uv_GradientTex , appendResult23_g67 , _GradientPolar1);
			float cos1455 = cos( ( ( _GradientRotating * UNITY_PI ) / 180.0 ) );
			float sin1455 = sin( ( ( _GradientRotating * UNITY_PI ) / 180.0 ) );
			half2 rotator1455 = mul( lerpResult1450 - float2( 0.5,0.5 ) , float2x2( cos1455 , -sin1455 , sin1455 , cos1455 )) + float2( 0.5,0.5 );
			half2 panner1473 = ( 1.0 * _Time.y * appendResult1470 + rotator1455);
			half2 GradientUV1479 = ( panner1473 + ( Noise895 * _NoiseGradient ) );
			half3 Gradient1484 = (tex2D( _GradientTex, GradientUV1479 )).rgb;
			half3 desaturateInitialColor1540 = ( (lerpResult1538).rgb * (( _Color * half4( Gradient1484 , 0.0 ) )).rgb );
			half desaturateDot1540 = dot( desaturateInitialColor1540, float3( 0.299, 0.587, 0.114 ));
			half3 desaturateVar1540 = lerp( desaturateInitialColor1540, desaturateDot1540.xxx, _Desatruate );
			half4 temp_cast_3 = (_IntensityPower).xxxx;
			o.Emission = pow( ( ( DissolveLine1425 + half4( ( desaturateVar1540 * (i.vertexColor).rgb ) , 0.0 ) ) * _Emission ) , temp_cast_3 ).rgb;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18900
197;383;2100;874;3977.599;-1739.267;1;True;True
Node;AmplifyShaderEditor.CommentaryNode;770;-5101.607,-1061.759;Inherit;False;1258;439.4764;旋转组件;18;761;759;766;764;768;765;767;753;752;760;756;755;750;749;751;754;763;762;;0.4433962,0.3498518,0,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;754;-5050.589,-882.6512;Inherit;False;Property;_Mask01TexRotating1;Mask01TexRotating;26;0;Create;False;0;0;0;False;0;False;0;0;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;762;-5051.607,-805.7586;Inherit;False;Property;_NoiseTexRotating;NoiseTexRotating;33;0;Create;False;0;0;0;False;0;False;0;0;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;763;-5051.607,-733.7585;Inherit;False;Property;_DissolveTexRotating1;DissolveTexRotating;45;0;Create;False;0;0;0;False;0;False;0;0;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;751;-5050.586,-958.4561;Inherit;False;Property;_MainTexRotating2;MainTexRotating;19;0;Create;False;0;0;0;False;0;False;0;0.01;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;749;-4723.8,-901.0425;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.BreakToComponentsNode;750;-4552.666,-902.2297;Inherit;False;FLOAT4;1;0;FLOAT4;0,0,0,0;False;16;FLOAT;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4;FLOAT;5;FLOAT;6;FLOAT;7;FLOAT;8;FLOAT;9;FLOAT;10;FLOAT;11;FLOAT;12;FLOAT;13;FLOAT;14;FLOAT;15
Node;AmplifyShaderEditor.PiNode;767;-4401.379,-810.7315;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;765;-4205.38,-809.7315;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;180;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1586;-7709.975,1467.663;Inherit;False;0;854;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.CommentaryNode;890;-7440.091,1411.007;Inherit;False;2314.375;379.2571;NoiseUV;10;887;885;886;901;889;922;923;1394;1396;1571;;0.6367924,1,0.6768068,0.4627451;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;761;-4081.606,-811.7586;Inherit;False;NoiseTexWhirl;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1396;-7025.182,1715.697;Inherit;False;Property;_NoisePolar;NoisePolar;32;1;[Toggle];Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1571;-7170.182,1514.697;Inherit;True;Polar Coordinates;-1;;57;7dab8e02884cf104ebefaa2e788e4162;0;3;1;FLOAT2;0,0;False;2;FLOAT2;0.51,0.5;False;3;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;923;-6764.485,1582.672;Inherit;False;761;NoiseTexWhirl;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1394;-6820.182,1458.697;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;886;-6509.769,1619.818;Inherit;False;Property;_NoiseTex_U1;NoiseTex_U;35;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;885;-6510.769,1701.818;Inherit;False;Property;_NoiseTex_V1;NoiseTex_V;36;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;922;-6457.239,1460.754;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;887;-6329.629,1627.656;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PannerNode;901;-6147.495,1461.465;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;879;-3828.185,-1062.711;Inherit;False;1321.187;170.9862;自定义开关;2;671;609;;0.5039712,0.1745283,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;913;-5102.773,1308.045;Inherit;False;1879.965;506.9672;NoiseTEX;14;895;909;911;904;903;912;894;854;883;881;882;891;1407;1408;;1,0.3823665,0,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;889;-5966.221,1457.776;Inherit;False;NoiseTezUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;609;-3747.719,-1002.425;Inherit;False;Property;_Custom_UV;Custom_UV;10;1;[Enum];Create;False;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;671;-2805.88,-1000.844;Inherit;False;Custom_UV;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;891;-5087.773,1380.888;Inherit;False;889;NoiseTezUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;882;-4506.111,1738.081;Inherit;False;671;Custom_UV;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;854;-4901.394,1357.045;Inherit;True;Property;_NoiseTex;NoiseTex;30;0;Create;False;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GetLocalVarNode;881;-4519.241,1666.604;Inherit;False;-1;;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1407;-4752,1568;Inherit;False;Property;_NoiseAR;NoiseA/R;31;1;[Enum];Create;False;0;2;R;0;A;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;883;-4313.542,1642.512;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;894;-4392.662,1544.101;Half;False;Property;_NoiseIntensity;NoiseIntensity;34;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1408;-4560,1392;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;912;-4149.952,1547.622;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TFHCRemapNode;903;-4196.934,1383.32;Inherit;False;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;-0.5;False;4;FLOAT;0.5;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1413;-7441.497,2515.746;Inherit;False;2307.244;533.3877;FixedUV;9;1053;1238;1220;1223;1215;1217;1222;1221;1234;;0.6367924,1,0.6768068,0.4627451;0;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;904;-4002.622,1384.512;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;911;-3988.454,1482.002;Inherit;False;Property;_OpenNoise;OpenNoise;29;1;[Enum];Create;False;0;2;OFF;0;ON;1;0;False;1;Header(Noise Mode);False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1221;-6578.386,2713.201;Inherit;False;Property;_FixedTexRotating2;FixedTexRotating;57;0;Create;False;0;0;0;False;0;False;0;0;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;909;-3829.991,1361.021;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1589;-7711.94,2644.714;Inherit;False;0;854;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;895;-3680.69,1355.8;Half;False;Noise;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1217;-6791.873,2847.014;Inherit;False;Property;_FixedTexPola;FixedTexPola;56;1;[Toggle];Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.PiNode;1222;-6314.842,2716.677;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.PiNode;764;-4401.063,-710.2822;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1234;-5814.445,2704.303;Inherit;False;311.4722;175.8679;扰动影响溶解;3;1235;1236;1237;;1,0,0,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;624;-3833.866,-881.5737;Inherit;False;663.8696;254.562;自定义数据;5;871;870;605;604;875;;0.5039712,0.1745283,1,1;0;0
Node;AmplifyShaderEditor.FunctionNode;1572;-6909.533,2637.149;Inherit;True;Polar Coordinates;-1;;58;7dab8e02884cf104ebefaa2e788e4162;0;3;1;FLOAT2;0,0;False;2;FLOAT2;0.51,0.5;False;3;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;1215;-6558.938,2576.492;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1235;-5811.116,2813.209;Inherit;False;Property;_NoiseFixedTex;NoiseFixedTex;39;1;[Enum];Create;False;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;1223;-6145.844,2717.677;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;180;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;875;-3787.866,-835.5737;Inherit;False;211;194;Costom1;1;601;;1,0.04995039,0,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;1236;-5808.577,2741.342;Inherit;False;895;Noise;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1590;-7639.258,2041.47;Inherit;False;0;968;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.CommentaryNode;876;-3158.546,-884.0647;Inherit;False;658.0156;256.7176;Comment;5;878;877;653;652;880;;0.5039712,0.1745283,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;998;-7441.755,1805.581;Inherit;False;2308.328;686.8293;DissolveUV;15;995;973;974;970;971;984;985;986;987;988;989;990;994;997;1573;;0.6367924,1,0.6768068,0.4627451;0;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;766;-4206.065,-712.2822;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;180;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;601;-3777.866,-804.5737;Inherit;False;1;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RotatorNode;1220;-6008.781,2573.508;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;768;-4077.72,-719.0068;Inherit;False;DissolveWhirl;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PiNode;752;-4401.585,-1006.456;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;880;-3132.841,-841.1361;Inherit;False;206;195;Costom2;1;664;;1,0.04995039,0,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;974;-7171.331,2361.451;Inherit;False;Property;_DissolvePolar;DissolvePolar;43;1;[Toggle];Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1237;-5622.644,2756.36;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1573;-7263.924,2131.164;Inherit;True;Polar Coordinates;-1;;59;7dab8e02884cf104ebefaa2e788e4162;0;3;1;FLOAT2;0,0;False;2;FLOAT2;0.51,0.5;False;3;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;1497;-7434.184,3428.998;Inherit;False;2300.239;1070.726;Comment;16;1478;1479;1473;1477;1475;1476;1451;1450;1455;1454;1453;1452;1470;1471;1472;1574;;0.6367924,1,0.6768068,0.4627451;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;970;-6892.333,2172.944;Inherit;False;768;DissolveWhirl;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1587;-7844.181,-281.4903;Inherit;False;0;1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.PiNode;755;-4401.27,-906.0066;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;973;-6898.233,2048.883;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;664;-3125.841,-809.1361;Inherit;False;3;-1;4;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleDivideOpNode;753;-4205.586,-1005.456;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;180;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;604;-3497.406,-842.0117;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;771;-7459.666,-601.0398;Inherit;False;2335.557;848.218;主帖图UV;19;618;616;617;814;809;586;808;581;580;615;797;796;775;773;772;774;906;907;1576;;0.6367924,1,0.6768068,0.4627451;0;0
Node;AmplifyShaderEditor.RangedFloatNode;985;-6339.755,2330.265;Half;False;Property;_Dissolve_V;Dissolve_V;47;0;Create;False;0;0;0;False;0;False;0;0.001;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1238;-5468.5,2572.399;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;984;-6314.755,2264.267;Half;False;Property;_Dissolve_U;Dissolve_U;46;0;Create;False;0;0;0;False;0;False;0;0.001;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;756;-4207.27,-909.0067;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;180;False;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;971;-6682.721,2046.858;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.FunctionNode;1576;-7187.676,-256.6403;Inherit;True;Polar Coordinates;-1;;64;7dab8e02884cf104ebefaa2e788e4162;0;3;1;FLOAT2;0,0;False;2;FLOAT2;0.51,0.5;False;3;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;605;-3364.998,-850.8281;Inherit;False;Costom1XY;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;773;-6590.552,-445.2495;Inherit;False;179;112;自定义开关;1;672;;1,0,0.7853518,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;778;-7455.104,254.4653;Inherit;False;2321.462;728.3927;Mask01UV;18;829;661;660;658;659;831;631;830;628;630;825;824;769;826;850;852;917;921;;0.6367924,1,0.6768068,0.4627451;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1053;-5347.295,2565.746;Inherit;False;DisslovePlusUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;774;-6824.223,-182.2671;Inherit;False;179;112;旋转明示;1;758;;1,0,0.7853518,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;772;-6592.358,-556.7241;Inherit;False;179;112;自定义数据明示;1;607;;1,0,0.7853518,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;759;-4073.606,-1011.759;Inherit;False;MainTexWhirl;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;796;-7047.951,-47.48552;Inherit;False;Property;_MainPolar;MainPolar;17;1;[Toggle];Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1452;-7117.787,3897.806;Inherit;False;Property;_GradientRotating;GradientRotating;60;0;Create;False;0;0;0;False;0;False;0;0;0;360;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;986;-6145.757,2276.266;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;1414;-5129.083,2444.866;Inherit;False;2376.104;468.8721;FixedTex;14;1319;1324;1302;1389;1303;1393;1404;1367;1101;1385;1403;1368;1388;1054;;1,0.3823665,0,1;0;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;1588;-7754.493,622.4321;Inherit;False;0;641;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;1591;-7742.116,3489.773;Inherit;False;0;1443;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;652;-2868.806,-844.6594;Inherit;False;FLOAT2;4;0;FLOAT;1;False;1;FLOAT;0;False;2;FLOAT;1;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;672;-6580.263,-410.6677;Inherit;False;671;Custom_UV;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1575;-7175.472,604.0632;Inherit;True;Polar Coordinates;-1;;68;7dab8e02884cf104ebefaa2e788e4162;0;3;1;FLOAT2;0,0;False;2;FLOAT2;0.51,0.5;False;3;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;760;-4076.606,-910.7587;Inherit;False;Mask01Whirl;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;797;-6805.476,-309.8231;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.FunctionNode;1574;-7203.166,3604.504;Inherit;True;Polar Coordinates;-1;;67;7dab8e02884cf104ebefaa2e788e4162;0;3;1;FLOAT2;0,0;False;2;FLOAT2;0.51,0.5;False;3;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;995;-5805.38,2249.344;Inherit;False;311.4722;175.8679;扰动影响溶解;3;993;992;991;;1,0,0,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;1451;-6964.734,3824.572;Inherit;False;Property;_GradientPolar1;GradientPolar;59;1;[Toggle];Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;607;-6579.456,-517.2091;Inherit;False;605;Costom1XY;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;826;-7030.889,819.6069;Inherit;False;Property;_Mask01Polar;Mask01Polar;24;1;[Toggle];Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;653;-2705.53,-848.0647;Inherit;False;Costom2XY;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;758;-6820.572,-150.429;Inherit;False;759;MainTexWhirl;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1054;-5073.883,2693.152;Inherit;False;1053;DisslovePlusUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PannerNode;987;-5960.457,2036.136;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PiNode;1453;-6854.243,3901.282;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1388;-5071.822,2520.354;Inherit;False;1053;DisslovePlusUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;992;-5802.38,2355.212;Inherit;False;Property;_NoiseDissolve;NoiseDissolve;38;1;[Enum];Create;False;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;769;-6835.624,670.7079;Inherit;False;760;Mask01Whirl;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;824;-6826.57,527.9184;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SaturateNode;988;-5759.908,2094.137;Inherit;False;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;990;-5804.097,2171.482;Inherit;False;Property;_DissolveTexClamp1;DissolveTexClamp;44;1;[Enum];Create;False;0;2;Repeat;0;Clmap;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1403;-4532.516,2640.02;Inherit;False;Property;_FixedTexAR;FixedTexA/R;55;1;[Enum];Create;False;0;2;R;0;A;1;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;850;-6518.93,324.4423;Inherit;False;653;Costom2XY;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;1450;-6730.56,3557.08;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;829;-6516.579,394.5707;Inherit;False;671;Custom_UV;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;615;-6578.979,-309.86;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;991;-5799.841,2283.344;Inherit;False;895;Noise;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1101;-4060.792,2808.951;Inherit;False;Property;_FixedPower;FixedPower;53;0;Create;False;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;1454;-6685.245,3902.282;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;180;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;581;-6329.282,-90.93555;Inherit;False;Property;_MainTex_V;MainTex_V;21;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1472;-6062.06,3889.426;Half;False;Property;_Gradient_V1;Gradient_V;62;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ComponentMaskNode;1368;-4764.01,2693.517;Inherit;True;False;True;False;False;1;0;FLOAT2;0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;808;-6299.985,-486.9941;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1471;-6062.06,3821.428;Half;False;Property;_Gradient_U1;Gradient_U;61;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1385;-4821.096,2494.866;Inherit;True;Property;_FixedTex;FixedTex;54;1;[NoScaleOffset];Create;False;0;0;0;False;1;Header(FixedTex Mode);False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;580;-6328.282,-172.9358;Inherit;False;Property;_MainTex_U;MainTex_U;20;0;Create;False;0;0;0;False;0;False;0;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;989;-5591.644,2039.801;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RotatorNode;1455;-6569.182,3559.114;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1476;-5761.638,4002.137;Inherit;False;Property;_NoiseGradient;NoiseGradient;40;1;[Enum];Create;False;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;852;-6314.52,304.9111;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;630;-6342.667,742.842;Half;False;Property;_MaskTex_V2;MaskTex_V1;28;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;628;-6343.667,673.8434;Half;False;Property;_MaskTex_U2;MaskTex_U1;27;0;Create;False;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RotatorNode;825;-6622.479,528.4872;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0.5,0.5;False;2;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1393;-4402.529,2784.468;Inherit;False;Property;_SystemFixed;SystemFixed;52;1;[Enum];Create;False;1;DissloveTexPlus;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1475;-5761.638,3922.137;Inherit;False;895;Noise;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;993;-5613.908,2298.362;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;1303;-3782.629,2812.746;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;586;-6129.144,-130.0978;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;1404;-4344.313,2517.958;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;1367;-4394.199,2701.404;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;1470;-5875.062,3835.427;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;809;-6116.444,-367.7925;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SaturateNode;1302;-3629.562,2810.156;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;830;-6129.579,501.5705;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;631;-6152.669,681.8423;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PannerNode;814;-5982.83,-270.3607;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1477;-5569.638,3938.137;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1389;-4072.205,2563.016;Inherit;True;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PannerNode;1473;-5632.345,3662.301;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;994;-5432.959,2041.55;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1478;-5452.951,3663.348;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleDivideOpNode;1324;-3327.161,2645.591;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;616;-5818.681,-134.7853;Inherit;False;Property;_MainTexClamp;MainTexClamp;18;1;[Enum];Create;True;0;2;Repeat;0;Clmap;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;997;-5307.002,2036.029;Inherit;False;DissolveUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PannerNode;831;-5974.028,502.2352;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;1035;-5104.368,1833.721;Inherit;False;2373.4;553.3916;DissolveTex;19;1383;1359;1338;1370;1381;1371;1377;968;1369;999;1326;1518;1548;1549;1553;1577;1604;1605;1607;;1,0.3823665,0,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;921;-5829.743,717.1287;Inherit;False;330.9321;192.8679;扰动影响开关/待弃用;3;916;919;914;;1,0,0,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;835;-6507.945,-1075.957;Inherit;False;1362.689;421.1926;DepthFade;8;844;836;838;842;841;840;845;849;软粒子;0,0.5660378,0.5608156,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;907;-5677.519,-52.44165;Inherit;False;187;119;扰动输出;1;898;;1,1,1,1;0;0
Node;AmplifyShaderEditor.SaturateNode;617;-5782.487,-207.942;Inherit;False;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;1499;-5105.099,3448.386;Inherit;False;979.3828;393.521;GradientTex;3;1443;1483;1480;;1,0.3823665,0,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1479;-5325.638,3659.608;Inherit;False;GradientUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SaturateNode;659;-5783.026,575.438;Inherit;False;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;914;-5813.743,765.1287;Inherit;False;895;Noise;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;845;-6489.159,-964.4427;Inherit;False;144;114;虚化默认宽度;1;839;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;916;-5813.743,845.1287;Inherit;False;Property;_NoiseMask01;NoiseMask01;37;1;[Enum];Create;False;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;618;-5611.065,-271.0504;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;658;-5829.616,644.2762;Inherit;False;Property;_MaskTex01Clamp;MaskTex01Clamp;25;1;[Enum];Create;False;0;2;Repeat;0;Clmap;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1319;-2942.595,2555.4;Inherit;False;FixedTex;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;999;-5096.368,1889.943;Inherit;False;997;DissolveUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;898;-5671.519,-12.44165;Inherit;False;895;Noise;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;870;-3364.466,-779.4514;Inherit;False;Costom1Z;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;968;-4920.011,1866.721;Inherit;True;Property;_DissolveTex;DissolveTex;41;0;Create;False;0;0;0;False;1;Header(Dissslve Mode);False;-1;None;04ab0c23588b27f46b23cd9f66ab2cba;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;839;-6482.159,-927.4427;Inherit;False;Property;_FadeBokeh;FadeBokeh;9;0;Create;False;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;660;-5609.762,502.9309;Inherit;False;3;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;919;-5621.743,781.1287;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1369;-4975.934,2110.34;Inherit;False;1319;FixedTex;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;775;-5303.603,-311.8135;Inherit;False;179;112;UV输出明示;1;620;;1,0,0.7853518,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;255;-5103.401,-602.9387;Inherit;False;2606.385;1195.67;核心;25;2;158;283;282;285;284;250;251;29;25;26;30;32;33;776;846;848;1005;1006;1426;1538;1540;1541;1542;1539;核心;1,0,0.4306126,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;1480;-5055.099,3523.043;Inherit;False;1479;GradientUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;906;-5431.005,-270.8567;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;1326;-5094.09,2195.174;Inherit;False;Property;_DissolveIntensity;DissolveIntensity;48;0;Create;False;0;0;0;False;0;False;0;0.6;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.DepthFade;840;-6309.159,-947.4427;Inherit;False;True;False;True;2;1;FLOAT3;0,0,0;False;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;1377;-4771.296,2127.706;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;1577;-4596.401,1843.348;Inherit;False;Property;_Dissolve_tongdao;Dissolve_tongdao;42;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;4;R;G;B;A;Create;True;True;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1443;-4852.45,3505.443;Inherit;True;Property;_GradientTex;GradientTex;58;0;Create;False;0;0;0;False;1;Header(Gradient Mode);False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleAddOpNode;917;-5445.743,509.1288;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.CommentaryNode;776;-5065.021,-512.8703;Inherit;False;1153.377;409.9084;主帖图数据;3;543;31;1537;;1,1,1,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;620;-5300.648,-274.8855;Inherit;False;MianUV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;1338;-5064.978,2277.277;Inherit;False;870;Costom1Z;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1549;-4771.25,2294.728;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1371;-4436.159,2084.673;Inherit;False;Property;_OpenFixed;OpenFixed;51;2;[Header];[Enum];Create;True;1;DissloveTexPlus;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ComponentMaskNode;1483;-4340.716,3508.386;Inherit;False;True;True;True;False;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;1519;-5068.082,2361.413;Inherit;False;671;Custom_UV;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;31;-4845.594,-463.3597;Inherit;False;337;264;主贴图;1;1;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;789;-5097.593,618.4441;Inherit;False;1247.192;640.2635;MaskTEX;5;790;641;662;1524;1525;;1,0.3823665,0,1;0;0
Node;AmplifyShaderEditor.SaturateNode;841;-6066.727,-947.9572;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;661;-5317.743,493.1287;Inherit;False;Mask01UV;-1;True;1;0;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.GetLocalVarNode;626;-5233.809,-396.7715;Inherit;False;620;MianUV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;1381;-4419.511,1985.195;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.OneMinusNode;842;-5927.727,-894.9573;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1484;-3863.321,3494.532;Inherit;False;Gradient;-1;True;1;0;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CommentaryNode;543;-4467.7,-372.7531;Inherit;False;374.2026;238.0622;A/R通道;1;1536;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;849;-5772.726,-1005.957;Inherit;False;203;151;DepthFade;1;843;;1,1,1,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;662;-5078.134,689.4977;Inherit;False;661;Mask01UV;1;0;OBJECT;;False;1;FLOAT2;0
Node;AmplifyShaderEditor.LerpOp;1370;-4175.358,1935.235;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;33;-5058.523,-85.99995;Inherit;False;707;341;颜色;4;22;1486;1485;21;;1,1,1,1;0;0
Node;AmplifyShaderEditor.LerpOp;1518;-4456.311,2315.849;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1605;-4175.344,2370.317;Inherit;False;Property;_Dissolve_edge;Dissolve_edge;66;0;Create;True;0;0;0;False;0;False;0;0.01;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1359;-4309.767,2154.269;Half;False;Property;_SoftaDissolve1;SoftaDissolve;49;0;Create;False;0;0;0;False;0;False;0;0.8864706;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-4813.595,-416.3599;Inherit;True;Property;_MainTex;MainTex;11;0;Create;False;0;0;0;False;1;Header(Main Mode);False;-1;None;99c7e525227ceef4a8ecb328e4df6208;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.GetLocalVarNode;1485;-4960.129,144.1756;Inherit;False;1484;Gradient;1;0;OBJECT;;False;1;FLOAT3;0
Node;AmplifyShaderEditor.RangedFloatNode;838;-5705.125,-840.9569;Inherit;False;Property;_DepthFade;DepthFade;7;2;[Toggle];[Enum];Create;False;2;DepthFade......e(OvO)e;;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1548;-3774.191,1934.273;Inherit;False;Dissolve;-1;;69;65b517fa77828494c921c6a01fca4295;0;4;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;843;-5768.726,-955.9572;Inherit;False;Property;_AntiDepthFade;AntiDepthFade;8;0;Create;False;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;2;OFF;ON;Create;True;True;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1606;-3932.337,2304.452;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1525;-4744.768,844.3422;Inherit;False;Property;_MaskTex01AR;MaskTex01A/R;23;1;[Enum];Create;False;0;2;R;0;A;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1537;-4328.222,-548.9388;Inherit;False;Property;_Use_base_color;Use_base_color;12;1;[Enum];Create;True;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;21;-4988.523,-35.99995;Half;False;Property;_Color;Color;13;1;[HDR];Create;False;0;0;0;False;0;False;1,1,1,1;1,1,1,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;641;-4896.084,663.4441;Inherit;True;Property;_MaskTex1;MaskTex01Data;22;0;Create;False;0;0;0;False;1;Header(Mask01 Mode);False;-1;None;e0214a0eed65c574e993eadf4b502b7b;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;1536;-4358.736,-340.9721;Inherit;True;Property;_MainTex_TONGDAO;MainTex_TONGDAO;15;0;Create;True;0;0;0;False;0;False;0;0;0;True;;KeywordEnum;4;R;G;B;A;Create;True;True;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.WorldNormalVector;1592;-3730.124,673.7734;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.LerpOp;1524;-4560.768,681.3423;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;836;-5492.125,-973.9572;Inherit;False;3;0;FLOAT;1;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1486;-4733.304,14.95801;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT3;0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.CommentaryNode;1424;-2694.623,1843.922;Inherit;False;1186.601;539.5392;描边;4;1425;1422;1421;1415;;0,1,0.04693031,1;0;0
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;1594;-3706.124,836.7734;Inherit;False;World;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.RegisterLocalVarNode;1383;-3499.723,1916.07;Inherit;True;Dissolve;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.FunctionNode;1604;-3702.508,2144.717;Inherit;True;Dissolve;-1;;70;65b517fa77828494c921c6a01fca4295;0;4;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1538;-4057.79,-463.7432;Inherit;True;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;844;-5335.344,-980.5192;Inherit;False;DepthFade;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ComponentMaskNode;22;-4571.523,10.00005;Inherit;False;True;True;True;False;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.CommentaryNode;29;-3701.718,-358.6506;Inherit;False;121;144;自发光;1;23;;1,0.5563879,0,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;848;-3991.611,337.2641;Inherit;False;172;106;DepthFade;1;847;;1,1,1,1;0;0
Node;AmplifyShaderEditor.CommentaryNode;32;-5059.523,263.9999;Inherit;False;563;271;顶点颜色;2;27;28;;1,1,1,1;0;0
Node;AmplifyShaderEditor.ColorNode;1421;-2612.724,2182.375;Half;False;Property;_DissolveLineColor1;LineColor;50;1;[HDR];Create;False;0;0;0;False;0;False;0,0,0,0;0.1274475,0.1502932,0.1509434,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RegisterLocalVarNode;790;-4050.306,746.6924;Inherit;False;MaskAlpha;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;846;-3990.406,213.2042;Inherit;False;173;112;MaskTex;1;791;;1,1,1,1;0;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;1607;-3326.599,2155.267;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;1593;-3436.124,764.7734;Inherit;True;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1597;-3371.784,996.5001;Inherit;False;Property;_soft_mode_edge;soft_mode_edge;65;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ComponentMaskNode;2;-3877.471,-487.0141;Inherit;False;True;True;True;False;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1422;-2404.176,2103.322;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.PowerNode;1595;-3125.285,768.6002;Inherit;True;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1541;-3869.946,-170.5514;Inherit;False;Property;_Desatruate;Desatruate;14;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;23;-3697.718,-326.6507;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.GetLocalVarNode;791;-3982.82,254.4448;Inherit;False;790;MaskAlpha;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;847;-3983.611,370.2641;Inherit;False;844;DepthFade;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;30;-3750.345,27.2041;Inherit;False;125;272;透明度;1;24;;1,0.5668886,0,1;0;0
Node;AmplifyShaderEditor.GetLocalVarNode;1006;-3962.389,468.0891;Inherit;False;1383;Dissolve;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.VertexColorNode;27;-5011.523,328;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ComponentMaskNode;28;-4739.523,319.9999;Inherit;False;True;True;True;False;1;0;COLOR;0,0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;24;-3746.346,64.20399;Inherit;False;6;6;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.DesaturateOpNode;1540;-3537.069,-270.1951;Inherit;False;2;0;FLOAT3;0,0,0;False;1;FLOAT;0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;1596;-2848.384,768.6003;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;26;-3410.439,76.7605;Inherit;False;255;195;透明度;2;5;6;;1,0,0.3814187,1;0;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;1425;-2237.492,2095.783;Inherit;False;DissolveLine;-1;True;1;0;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1542;-3319.639,-226.5848;Inherit;False;2;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT3;0
Node;AmplifyShaderEditor.SaturateNode;158;-3552.171,119.6813;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;6;-3399.645,191.6655;Half;False;Property;_Opacity;Opacity;4;0;Create;False;0;0;0;False;0;False;1;2;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;25;-3339.242,-522.7417;Inherit;False;259;182;强度;2;4;3;;1,0,0.4670238,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;1603;-2724.559,1120.415;Inherit;False;Property;_Fresnel_fanxiang;Fresnel_fanxiang;64;1;[Enum];Create;True;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1426;-3683.604,-512.0741;Inherit;False;1425;DissolveLine;1;0;OBJECT;;False;1;COLOR;0
Node;AmplifyShaderEditor.OneMinusNode;1601;-2656.142,834.4219;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;5;-3274.645,119.6654;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1600;-2377.275,880.4365;Inherit;False;Property;_Fresnel;Fresnel;63;1;[Enum];Create;True;0;2;OFF;0;ON;1;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1602;-2449.017,736.6304;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;1005;-3469.842,-488.6629;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT3;0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;4;-3335.242,-424.7419;Half;False;Property;_Emission;Emission;3;0;Create;False;0;0;0;False;0;False;1;2;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;282;-3302.801,299.6808;Inherit;False;Property;_OpacityPower;OpacityPower;6;0;Create;False;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;3;-3199.242,-484.7417;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.PowerNode;283;-3106.108,117.8717;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;1599;-2206.873,524.9363;Inherit;False;3;0;FLOAT;1;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.CommentaryNode;1515;-5103.447,4239.109;Inherit;False;432.0596;250.1279;待使用;3;980;1469;982;;0,1,0.3896697,1;0;0
Node;AmplifyShaderEditor.RangedFloatNode;285;-3181.041,-218.2458;Inherit;False;Property;_IntensityPower;EmissionPower;5;0;Create;False;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.FractNode;1553;-3055.688,1946.182;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;877;-2705.37,-778.7362;Inherit;False;Costom2Z;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;980;-5053.447,4373.237;Inherit;False;671;Custom_UV;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;1598;-2191.778,189.544;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1415;-2672.717,1953.722;Inherit;False;1383;Dissolve;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;284;-2931.8,-375.0999;Inherit;True;False;2;0;COLOR;0,0,0,0;False;1;FLOAT;1;False;1;COLOR;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;871;-3366.466,-710.4514;Inherit;False;Costom1W;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RegisterLocalVarNode;878;-2704.37,-707.7362;Inherit;False;Costom2W;-1;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.GetLocalVarNode;1469;-5051.788,4289.109;Inherit;False;878;Costom2W;1;0;OBJECT;;False;1;FLOAT;0
Node;AmplifyShaderEditor.LerpOp;982;-4853.388,4291.577;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;1539;-2789.913,115.5039;Inherit;False;Property;_TOP;TOP;0;2;[Toggle];[Enum];Create;True;0;2;OFF;2;ON;0;0;True;0;False;2;2;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;250;-2813.102,202.8968;Inherit;False;Property;_CullMode;CullMode;2;1;[Enum];Create;False;0;1;Option1;0;1;UnityEngine.Rendering.CullMode;True;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;251;-2812.479,275.8912;Inherit;False;Property;_Dst;Add/Blend;1;1;[Enum];Create;False;0;2;AlphaBlend;10;Additive;1;0;True;0;False;10;10;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;-2031.449,-336.5069;Half;False;True;-1;2;ASEMaterialInspector;0;0;CustomLighting;VFXCore;False;False;False;False;False;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;True;1539;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;all;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;-1;10;True;251;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;16;-1;-1;-1;0;False;0;0;True;250;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;749;0;751;0
WireConnection;749;1;754;0
WireConnection;749;2;762;0
WireConnection;749;3;763;0
WireConnection;750;0;749;0
WireConnection;767;0;750;2
WireConnection;765;0;767;0
WireConnection;761;0;765;0
WireConnection;1571;1;1586;0
WireConnection;1394;0;1586;0
WireConnection;1394;1;1571;0
WireConnection;1394;2;1396;0
WireConnection;922;0;1394;0
WireConnection;922;2;923;0
WireConnection;887;0;886;0
WireConnection;887;1;885;0
WireConnection;901;0;922;0
WireConnection;901;2;887;0
WireConnection;889;0;901;0
WireConnection;671;0;609;0
WireConnection;854;1;891;0
WireConnection;883;1;881;0
WireConnection;883;2;882;0
WireConnection;1408;0;854;1
WireConnection;1408;1;854;4
WireConnection;1408;2;1407;0
WireConnection;912;0;894;0
WireConnection;912;1;883;0
WireConnection;903;0;1408;0
WireConnection;904;0;903;0
WireConnection;904;1;912;0
WireConnection;909;1;904;0
WireConnection;909;2;911;0
WireConnection;895;0;909;0
WireConnection;1222;0;1221;0
WireConnection;764;0;750;3
WireConnection;1572;1;1589;0
WireConnection;1215;0;1589;0
WireConnection;1215;1;1572;0
WireConnection;1215;2;1217;0
WireConnection;1223;0;1222;0
WireConnection;766;0;764;0
WireConnection;1220;0;1215;0
WireConnection;1220;2;1223;0
WireConnection;768;0;766;0
WireConnection;752;0;750;0
WireConnection;1237;0;1236;0
WireConnection;1237;1;1235;0
WireConnection;1573;1;1590;0
WireConnection;755;0;750;1
WireConnection;973;0;1590;0
WireConnection;973;1;1573;0
WireConnection;973;2;974;0
WireConnection;753;0;752;0
WireConnection;604;0;601;1
WireConnection;604;1;601;2
WireConnection;1238;0;1220;0
WireConnection;1238;1;1237;0
WireConnection;756;0;755;0
WireConnection;971;0;973;0
WireConnection;971;2;970;0
WireConnection;1576;1;1587;0
WireConnection;605;0;604;0
WireConnection;1053;0;1238;0
WireConnection;759;0;753;0
WireConnection;986;0;984;0
WireConnection;986;1;985;0
WireConnection;652;0;664;1
WireConnection;652;1;664;2
WireConnection;1575;1;1588;0
WireConnection;760;0;756;0
WireConnection;797;0;1587;0
WireConnection;797;1;1576;0
WireConnection;797;2;796;0
WireConnection;1574;1;1591;0
WireConnection;653;0;652;0
WireConnection;987;0;971;0
WireConnection;987;2;986;0
WireConnection;1453;0;1452;0
WireConnection;824;0;1588;0
WireConnection;824;1;1575;0
WireConnection;824;2;826;0
WireConnection;988;0;987;0
WireConnection;1450;0;1591;0
WireConnection;1450;1;1574;0
WireConnection;1450;2;1451;0
WireConnection;615;0;797;0
WireConnection;615;2;758;0
WireConnection;1454;0;1453;0
WireConnection;1368;0;1054;0
WireConnection;808;1;607;0
WireConnection;808;2;672;0
WireConnection;1385;1;1388;0
WireConnection;989;0;987;0
WireConnection;989;1;988;0
WireConnection;989;2;990;0
WireConnection;1455;0;1450;0
WireConnection;1455;2;1454;0
WireConnection;852;1;850;0
WireConnection;852;2;829;0
WireConnection;825;0;824;0
WireConnection;825;2;769;0
WireConnection;993;0;991;0
WireConnection;993;1;992;0
WireConnection;1303;0;1101;0
WireConnection;586;0;580;0
WireConnection;586;1;581;0
WireConnection;1404;0;1385;1
WireConnection;1404;1;1385;4
WireConnection;1404;2;1403;0
WireConnection;1367;0;1368;0
WireConnection;1470;0;1471;0
WireConnection;1470;1;1472;0
WireConnection;809;0;808;0
WireConnection;809;1;615;0
WireConnection;1302;0;1303;0
WireConnection;830;0;852;0
WireConnection;830;1;825;0
WireConnection;631;0;628;0
WireConnection;631;1;630;0
WireConnection;814;0;809;0
WireConnection;814;2;586;0
WireConnection;1477;0;1475;0
WireConnection;1477;1;1476;0
WireConnection;1389;0;1404;0
WireConnection;1389;1;1367;0
WireConnection;1389;2;1393;0
WireConnection;1473;0;1455;0
WireConnection;1473;2;1470;0
WireConnection;994;0;989;0
WireConnection;994;1;993;0
WireConnection;1478;0;1473;0
WireConnection;1478;1;1477;0
WireConnection;1324;0;1389;0
WireConnection;1324;1;1302;0
WireConnection;997;0;994;0
WireConnection;831;0;830;0
WireConnection;831;2;631;0
WireConnection;617;0;814;0
WireConnection;1479;0;1478;0
WireConnection;659;0;831;0
WireConnection;618;0;814;0
WireConnection;618;1;617;0
WireConnection;618;2;616;0
WireConnection;1319;0;1324;0
WireConnection;870;0;601;3
WireConnection;968;1;999;0
WireConnection;660;0;831;0
WireConnection;660;1;659;0
WireConnection;660;2;658;0
WireConnection;919;0;914;0
WireConnection;919;1;916;0
WireConnection;906;0;618;0
WireConnection;906;1;898;0
WireConnection;840;0;839;0
WireConnection;1377;0;1369;0
WireConnection;1577;1;968;1
WireConnection;1577;0;968;2
WireConnection;1577;2;968;3
WireConnection;1577;3;968;4
WireConnection;1443;1;1480;0
WireConnection;917;0;660;0
WireConnection;917;1;919;0
WireConnection;620;0;906;0
WireConnection;1549;0;1326;0
WireConnection;1549;1;1338;0
WireConnection;1483;0;1443;0
WireConnection;841;0;840;0
WireConnection;661;0;917;0
WireConnection;1381;0;1577;0
WireConnection;1381;1;1377;0
WireConnection;842;0;841;0
WireConnection;1484;0;1483;0
WireConnection;1370;0;1577;0
WireConnection;1370;1;1381;0
WireConnection;1370;2;1371;0
WireConnection;1518;0;1326;0
WireConnection;1518;1;1549;0
WireConnection;1518;2;1519;0
WireConnection;1;1;626;0
WireConnection;1548;1;1370;0
WireConnection;1548;2;1518;0
WireConnection;1548;3;1359;0
WireConnection;843;1;841;0
WireConnection;843;0;842;0
WireConnection;1606;0;1518;0
WireConnection;1606;1;1605;0
WireConnection;641;1;662;0
WireConnection;1536;1;1;1
WireConnection;1536;0;1;2
WireConnection;1536;2;1;3
WireConnection;1536;3;1;4
WireConnection;1524;0;641;1
WireConnection;1524;1;641;4
WireConnection;1524;2;1525;0
WireConnection;836;1;843;0
WireConnection;836;2;838;0
WireConnection;1486;0;21;0
WireConnection;1486;1;1485;0
WireConnection;1383;0;1548;0
WireConnection;1604;1;1370;0
WireConnection;1604;2;1606;0
WireConnection;1604;3;1359;0
WireConnection;1538;0;1536;0
WireConnection;1538;1;1;0
WireConnection;1538;2;1537;0
WireConnection;844;0;836;0
WireConnection;22;0;1486;0
WireConnection;790;0;1524;0
WireConnection;1607;0;1383;0
WireConnection;1607;1;1604;0
WireConnection;1593;0;1592;0
WireConnection;1593;1;1594;0
WireConnection;2;0;1538;0
WireConnection;1422;0;1607;0
WireConnection;1422;1;1421;0
WireConnection;1595;0;1593;0
WireConnection;1595;1;1597;0
WireConnection;23;0;2;0
WireConnection;23;1;22;0
WireConnection;28;0;27;0
WireConnection;24;0;1536;0
WireConnection;24;1;21;4
WireConnection;24;2;27;4
WireConnection;24;3;791;0
WireConnection;24;4;847;0
WireConnection;24;5;1006;0
WireConnection;1540;0;23;0
WireConnection;1540;1;1541;0
WireConnection;1596;0;1595;0
WireConnection;1425;0;1422;0
WireConnection;1542;0;1540;0
WireConnection;1542;1;28;0
WireConnection;158;0;24;0
WireConnection;1601;0;1596;0
WireConnection;5;0;158;0
WireConnection;5;1;6;0
WireConnection;1602;0;1596;0
WireConnection;1602;1;1601;0
WireConnection;1602;2;1603;0
WireConnection;1005;0;1426;0
WireConnection;1005;1;1542;0
WireConnection;3;0;1005;0
WireConnection;3;1;4;0
WireConnection;283;0;5;0
WireConnection;283;1;282;0
WireConnection;1599;1;1602;0
WireConnection;1599;2;1600;0
WireConnection;1553;0;1383;0
WireConnection;877;0;664;3
WireConnection;1598;0;283;0
WireConnection;1598;1;1599;0
WireConnection;284;0;3;0
WireConnection;284;1;285;0
WireConnection;871;0;601;4
WireConnection;878;0;664;4
WireConnection;982;1;1469;0
WireConnection;982;2;980;0
WireConnection;0;2;284;0
WireConnection;0;9;1598;0
ASEEND*/
//CHKSM=C0E7D2EE5D6168F5FCC7AF2ECC9DF8ECA2503CB4