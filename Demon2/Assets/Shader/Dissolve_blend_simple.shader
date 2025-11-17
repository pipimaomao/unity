// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Dong/Dissolve_blendsimple"
{
	Properties
	{
		_base("base", 2D) = "white" {}
		_Rongjie("Rongjie", 2D) = "white" {}
		_u_speed("u_speed", Float) = 1
		_v_speed("v_speed", Float) = 0
		_RJ("RJ", Range( -1 , 1.1)) = -1
		[Toggle(_LIZI_RJSWITCH_ON)] _lizi_RJswitch("lizi_RJswitch", Float) = 0
		[Toggle(_LIZI_UV_SWITCH_ON)] _lizi_uv_switch("lizi_uv_switch", Float) = 0
		[HDR]_Color0("Color 0", Color) = (0,0,0,0)
		[HideInInspector] _tex3coord2( "", 2D ) = "white" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IsEmissive" = "true"  }
		Cull Off
		ZWrite Off
		Blend SrcAlpha OneMinusSrcAlpha , SrcAlpha OneMinusSrcAlpha
		
		CGPROGRAM
		#include "UnityPBSLighting.cginc"
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma shader_feature _LIZI_UV_SWITCH_ON
		#pragma shader_feature _LIZI_RJSWITCH_ON
		#pragma surface surf StandardCustomLighting keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 vertexColor : COLOR;
			float3 uv2_tex3coord2;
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

		uniform sampler2D _base;
		uniform float4 _base_ST;
		uniform float4 _Color0;
		uniform sampler2D _Rongjie;
		uniform float _u_speed;
		uniform float _v_speed;
		uniform float4 _Rongjie_ST;
		uniform float _RJ;

		inline half4 LightingStandardCustomLighting( inout SurfaceOutputCustomLightingCustom s, half3 viewDir, UnityGI gi )
		{
			UnityGIInput data = s.GIData;
			Input i = s.SurfInput;
			half4 c = 0;
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float4 tex2DNode1 = tex2D( _base, uv_base );
			float2 appendResult7 = (float2(_u_speed , _v_speed));
			float3 uv1_Rongjie = i.uv2_tex3coord2;
			uv1_Rongjie.xy = i.uv2_tex3coord2.xy * _Rongjie_ST.xy + _Rongjie_ST.zw;
			float2 appendResult41 = (float2(uv1_Rongjie.y , uv1_Rongjie.z));
			#ifdef _LIZI_UV_SWITCH_ON
				float2 staticSwitch42 = appendResult41;
			#else
				float2 staticSwitch42 = appendResult7;
			#endif
			float2 uv0_Rongjie = i.uv_texcoord * _Rongjie_ST.xy + _Rongjie_ST.zw;
			float2 panner4 = ( 1.0 * _Time.y * staticSwitch42 + uv0_Rongjie);
			#ifdef _LIZI_RJSWITCH_ON
				float staticSwitch40 = uv1_Rongjie.x;
			#else
				float staticSwitch40 = _RJ;
			#endif
			float4 temp_output_45_0 = ( tex2DNode1 * i.vertexColor * _Color0 );
			c.rgb = temp_output_45_0.rgb;
			c.a = ( _Color0.a * tex2DNode1.a * saturate( ( tex2D( _Rongjie, panner4 ).r - staticSwitch40 ) ) * i.vertexColor.a );
			return c;
		}

		inline void LightingStandardCustomLighting_GI( inout SurfaceOutputCustomLightingCustom s, UnityGIInput data, inout UnityGI gi )
		{
			s.GIData = data;
		}

		void surf( Input i , inout SurfaceOutputCustomLightingCustom o )
		{
			o.SurfInput = i;
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float4 tex2DNode1 = tex2D( _base, uv_base );
			float4 temp_output_45_0 = ( tex2DNode1 * i.vertexColor * _Color0 );
			o.Emission = temp_output_45_0.rgb;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=16600
246;338;1545;1041;-85.09402;295.0265;1.409299;True;True
Node;AmplifyShaderEditor.RangedFloatNode;6;-836.8374,530.8282;Float;False;Property;_v_speed;v_speed;4;0;Create;True;0;0;False;0;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;5;-838.4498,446.2158;Float;False;Property;_u_speed;u_speed;3;0;Create;True;0;0;False;0;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;37;-898.4623,713.0367;Float;False;1;2;3;3;2;SAMPLER2D;;False;0;FLOAT2;1,0;False;1;FLOAT2;0,0;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;41;-551.8282,586.2574;Float;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;7;-578.1634,436.5081;Float;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.StaticSwitch;42;-341.6033,459.7464;Float;False;Property;_lizi_uv_switch;lizi_uv_switch;7;0;Create;True;0;0;False;0;0;0;0;True;;Toggle;2;Key0;Key1;Create;9;1;FLOAT2;0,0;False;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT2;0,0;False;6;FLOAT2;0,0;False;7;FLOAT2;0,0;False;8;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;3;-719.2253,224.1542;Float;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.PannerNode;4;-407.6127,258.9971;Float;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;12;25.72334,465.3232;Float;False;Property;_RJ;RJ;5;0;Create;True;0;0;False;0;-1;-1;-1;1.1;0;1;FLOAT;0
Node;AmplifyShaderEditor.StaticSwitch;40;296.7364,462.1767;Float;False;Property;_lizi_RJswitch;lizi_RJswitch;6;0;Create;True;0;0;False;0;0;0;1;True;;Toggle;2;Key0;Key1;Create;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-129.8038,225.5419;Float;True;Property;_Rongjie;Rongjie;2;0;Create;True;0;0;False;0;None;21e32c83ed6df254abfd57bc76e8ece2;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleSubtractOpNode;44;654.8826,337.8319;Float;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;407.9984,42.06602;Float;True;Property;_base;base;1;0;Create;True;0;0;False;0;None;59a0d7501b04ce24ca5f3eb3570c1730;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;6;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SaturateNode;49;862.4227,429.7935;Float;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;51;1000.43,-195.0528;Float;False;Property;_Color0;Color 0;8;1;[HDR];Create;True;0;0;False;0;0,0,0,0;0.7490196,0.7490196,0.7490196,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexColorNode;36;706.7859,-93.94611;Float;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;48;1215.732,322.8977;Float;True;4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;45;1402.542,-29.56209;Float;True;3;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;1744.993,101.1539;Float;False;True;2;Float;ASEMaterialInspector;0;0;CustomLighting;Dong/Dissolve_blendsimple;False;False;False;False;True;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;True;True;True;True;True;True;True;True;True;True;True;True;True;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;-1;10;False;-1;2;5;False;-1;10;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;41;0;37;2
WireConnection;41;1;37;3
WireConnection;7;0;5;0
WireConnection;7;1;6;0
WireConnection;42;1;7;0
WireConnection;42;0;41;0
WireConnection;4;0;3;0
WireConnection;4;2;42;0
WireConnection;40;1;12;0
WireConnection;40;0;37;1
WireConnection;2;1;4;0
WireConnection;44;0;2;1
WireConnection;44;1;40;0
WireConnection;49;0;44;0
WireConnection;48;0;51;4
WireConnection;48;1;1;4
WireConnection;48;2;49;0
WireConnection;48;3;36;4
WireConnection;45;0;1;0
WireConnection;45;1;36;0
WireConnection;45;2;51;0
WireConnection;0;2;45;0
WireConnection;0;9;48;0
WireConnection;0;13;45;0
ASEEND*/
//CHKSM=C7D4C78C24BE329E186E74CE46C23AA1FD849D28