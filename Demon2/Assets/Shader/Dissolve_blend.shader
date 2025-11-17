// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Dong/dissolve_blend"
{
	Properties
	{
		[HDR]_Color("Color", Color) = (0,0,0,0)
		_base_uspeed("base_uspeed", Float) = 1
		_base_vspeed("base_vspeed", Float) = 0
		_base("base", 2D) = "white" {}
		_Rongjie("Rongjie", 2D) = "white" {}
		_u_speed("u_speed", Float) = 1
		_v_speed("v_speed", Float) = 0
		_RJ("RJ", Float) = 1.04
		[HDR]_line_color("line_color", Color) = (0,0,0,0)
		_RJ_line("RJ_line", Range( 0 , 1)) = 0
		[Toggle(_LIZI_RJSWITCH_ON)] _lizi_RJswitch("lizi_RJswitch", Float) = 0
		[Toggle(_LIZI_UV_SWITCH_ON)] _lizi_uv_switch("lizi_uv_switch", Float) = 0
		_alpha("alpha", Float) = 0
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] _texcoord2( "", 2D ) = "white" {}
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
		#pragma shader_feature_local _LIZI_UV_SWITCH_ON
		#pragma shader_feature_local _LIZI_RJSWITCH_ON
		#pragma exclude_renderers xboxseries playstation switch nomrt 
		#pragma surface surf StandardCustomLighting keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float4 vertexColor : COLOR;
			float3 uv2_texcoord2;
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

		uniform float4 _Color;
		uniform sampler2D _base;
		uniform float _base_uspeed;
		uniform float _base_vspeed;
		uniform float4 _base_ST;
		uniform sampler2D _Rongjie;
		uniform float _u_speed;
		uniform float _v_speed;
		uniform float4 _Rongjie_ST;
		uniform float _RJ;
		uniform float _RJ_line;
		uniform float4 _line_color;
		uniform float _alpha;

		inline half4 LightingStandardCustomLighting( inout SurfaceOutputCustomLightingCustom s, half3 viewDir, UnityGI gi )
		{
			UnityGIInput data = s.GIData;
			Input i = s.SurfInput;
			half4 c = 0;
			float2 appendResult7 = (float2(_u_speed , _v_speed));
			float3 uv2s_TexCoord37 = i.uv2_texcoord2;
			uv2s_TexCoord37.xy = i.uv2_texcoord2.xy * float2( 1,0 );
			float2 appendResult41 = (float2(uv2s_TexCoord37.y , uv2s_TexCoord37.z));
			#ifdef _LIZI_UV_SWITCH_ON
				float2 staticSwitch42 = appendResult41;
			#else
				float2 staticSwitch42 = appendResult7;
			#endif
			float2 uv_Rongjie = i.uv_texcoord * _Rongjie_ST.xy + _Rongjie_ST.zw;
			float2 panner4 = ( 1.0 * _Time.y * staticSwitch42 + uv_Rongjie);
			#ifdef _LIZI_RJSWITCH_ON
				float staticSwitch56 = uv2s_TexCoord37.x;
			#else
				float staticSwitch56 = _RJ;
			#endif
			float temp_output_58_0 = ( tex2D( _Rongjie, panner4 ).r - staticSwitch56 );
			float2 appendResult46 = (float2(_base_uspeed , _base_vspeed));
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float2 panner48 = ( 1.0 * _Time.y * appendResult46 + uv_base);
			float4 tex2DNode1 = tex2D( _base, panner48 );
			float temp_output_61_0 = step( temp_output_58_0 , tex2DNode1.r );
			c.rgb = 0;
			c.a = saturate( ( ( temp_output_61_0 * i.vertexColor.a * tex2DNode1.a * _Color.a ) * _alpha ) );
			return c;
		}

		inline void LightingStandardCustomLighting_GI( inout SurfaceOutputCustomLightingCustom s, UnityGIInput data, inout UnityGI gi )
		{
			s.GIData = data;
		}

		void surf( Input i , inout SurfaceOutputCustomLightingCustom o )
		{
			o.SurfInput = i;
			float2 appendResult46 = (float2(_base_uspeed , _base_vspeed));
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float2 panner48 = ( 1.0 * _Time.y * appendResult46 + uv_base);
			float4 tex2DNode1 = tex2D( _base, panner48 );
			float2 appendResult7 = (float2(_u_speed , _v_speed));
			float3 uv2s_TexCoord37 = i.uv2_texcoord2;
			uv2s_TexCoord37.xy = i.uv2_texcoord2.xy * float2( 1,0 );
			float2 appendResult41 = (float2(uv2s_TexCoord37.y , uv2s_TexCoord37.z));
			#ifdef _LIZI_UV_SWITCH_ON
				float2 staticSwitch42 = appendResult41;
			#else
				float2 staticSwitch42 = appendResult7;
			#endif
			float2 uv_Rongjie = i.uv_texcoord * _Rongjie_ST.xy + _Rongjie_ST.zw;
			float2 panner4 = ( 1.0 * _Time.y * staticSwitch42 + uv_Rongjie);
			#ifdef _LIZI_RJSWITCH_ON
				float staticSwitch56 = uv2s_TexCoord37.x;
			#else
				float staticSwitch56 = _RJ;
			#endif
			float temp_output_58_0 = ( tex2D( _Rongjie, panner4 ).r - staticSwitch56 );
			float temp_output_61_0 = step( temp_output_58_0 , tex2DNode1.r );
			o.Emission = ( ( _Color * tex2DNode1 * i.vertexColor ) + ( ( temp_output_61_0 - step( ( temp_output_58_0 + _RJ_line ) , tex2DNode1.r ) ) * _line_color ) ).rgb;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18935
7;42;2560;1337;48.18945;168.6614;1;True;True
Node;AmplifyShaderEditor.RangedFloatNode;6;-2352.356,428.2478;Float;False;Property;_v_speed;v_speed;7;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;5;-2348.356,349.2478;Float;False;Property;_u_speed;u_speed;6;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;37;-2565.263,643.1825;Inherit;False;1;-1;3;3;2;SAMPLER2D;;False;0;FLOAT2;1,0;False;1;FLOAT2;0,0;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;41;-2172.11,500.514;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;7;-2127.356,358.2478;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;3;-2240.356,155.2478;Inherit;False;0;57;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;42;-1932.11,483.514;Float;False;Property;_lizi_uv_switch;lizi_uv_switch;12;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT2;0,0;False;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT2;0,0;False;6;FLOAT2;0,0;False;7;FLOAT2;0,0;False;8;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.PannerNode;4;-1758.253,308.9409;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;55;-1801.222,882.8723;Float;False;Property;_RJ;RJ;8;0;Create;True;0;0;0;False;0;False;1.04;-1.22;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;45;-1211.465,26.00128;Float;False;Property;_base_vspeed;base_vspeed;3;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;44;-1207.465,-52.99872;Float;False;Property;_base_uspeed;base_uspeed;2;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;57;-1645.322,623.8722;Inherit;True;Property;_Rongjie;Rongjie;5;0;Create;True;0;0;0;False;0;False;-1;None;60d224affeaecf84ead5a8b24c6c9995;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.TextureCoordinatesNode;47;-1099.465,-246.9987;Inherit;False;0;1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;46;-986.4646,-43.99872;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.StaticSwitch;56;-1371.903,952.6485;Float;False;Property;_lizi_RJswitch;lizi_RJswitch;11;0;Create;True;0;0;0;False;0;False;0;0;1;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PannerNode;48;-793.4646,-170.9987;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;58;-1050.415,659.0228;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;59;-1325.921,1121.305;Float;False;Property;_RJ_line;RJ_line;10;0;Create;True;0;0;0;False;0;False;0;0;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;60;-911.3159,913.8227;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-756.1001,-4.907762;Inherit;True;Property;_base;base;4;0;Create;True;0;0;0;False;0;False;-1;None;fe3eee5947867e54ab499fe25c92a19d;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.VertexColorNode;36;127.6724,284.5709;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;49;47.43499,-88.79871;Float;False;Property;_Color;Color;1;1;[HDR];Create;True;0;0;0;False;0;False;0,0,0,0;1.498039,1.498039,1.498039,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StepOpNode;62;-418.3607,838.7904;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;61;-362.1606,396.1905;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;63;-37.63171,672.7449;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;52;-108.6292,1199.161;Float;False;Property;_line_color;line_color;9;1;[HDR];Create;True;0;0;0;False;0;False;0,0,0,0;0,0,0,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;43;887.0131,470.6973;Inherit;True;4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;66;1087.811,396.3386;Inherit;False;Property;_alpha;alpha;13;0;Create;True;0;0;0;False;0;False;0;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;65;1302.811,374.3386;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;23;508.6383,90.22942;Inherit;True;3;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;53;440.7159,686.0739;Inherit;True;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;64;787.6585,177.278;Inherit;True;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SaturateNode;51;1522.668,425.1872;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;1874.428,89.8203;Float;False;True;-1;2;ASEMaterialInspector;0;0;CustomLighting;Dong/dissolve_blend;False;False;False;False;True;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;d3d9;d3d11_9x;d3d11;glcore;gles;gles3;metal;vulkan;xbox360;xboxone;ps4;psp2;n3ds;wiiu;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;-1;10;False;-1;2;5;False;-1;10;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;41;0;37;2
WireConnection;41;1;37;3
WireConnection;7;0;5;0
WireConnection;7;1;6;0
WireConnection;42;1;7;0
WireConnection;42;0;41;0
WireConnection;4;0;3;0
WireConnection;4;2;42;0
WireConnection;57;1;4;0
WireConnection;46;0;44;0
WireConnection;46;1;45;0
WireConnection;56;1;55;0
WireConnection;56;0;37;1
WireConnection;48;0;47;0
WireConnection;48;2;46;0
WireConnection;58;0;57;1
WireConnection;58;1;56;0
WireConnection;60;0;58;0
WireConnection;60;1;59;0
WireConnection;1;1;48;0
WireConnection;62;0;60;0
WireConnection;62;1;1;1
WireConnection;61;0;58;0
WireConnection;61;1;1;1
WireConnection;63;0;61;0
WireConnection;63;1;62;0
WireConnection;43;0;61;0
WireConnection;43;1;36;4
WireConnection;43;2;1;4
WireConnection;43;3;49;4
WireConnection;65;0;43;0
WireConnection;65;1;66;0
WireConnection;23;0;49;0
WireConnection;23;1;1;0
WireConnection;23;2;36;0
WireConnection;53;0;63;0
WireConnection;53;1;52;0
WireConnection;64;0;23;0
WireConnection;64;1;53;0
WireConnection;51;0;65;0
WireConnection;0;2;64;0
WireConnection;0;9;51;0
ASEEND*/
//CHKSM=8CC4E54BD366705A5BD09064BD5BD38921F1ADCC