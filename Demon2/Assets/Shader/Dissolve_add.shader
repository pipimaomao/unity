// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Dong/Dissolve_add"
{
	Properties
	{
		[HDR]_Color("Color", Color) = (0,0,0,0)
		_base_U("base_U", Float) = 1
		_base_V("base_V", Float) = 0
		_base("base", 2D) = "white" {}
		_Rongjie("Rongjie", 2D) = "white" {}
		_u_speed("u_speed", Float) = 1
		_v_speed("v_speed", Float) = 0
		_RJ("RJ", Range( -1 , 1)) = 1.04
		[HDR]_line_color("line_color", Color) = (0,0,0,0)
		_RJ_line("RJ_line", Range( 0 , 1)) = 0
		[Toggle(_LIZI_RJSWITCH_ON)] _lizi_RJswitch("lizi_RJswitch", Float) = 0
		[Toggle(_LIZI_UV_SWITCH_ON)] _lizi_uv_switch("lizi_uv_switch", Float) = 0
		_mask("mask", 2D) = "white" {}
		[HideInInspector] _texcoord2( "", 2D ) = "white" {}
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IsEmissive" = "true"  }
		Cull Off
		ZWrite Off
		Blend One One
		
		CGPROGRAM
		#include "UnityPBSLighting.cginc"
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma shader_feature_local _LIZI_UV_SWITCH_ON
		#pragma shader_feature_local _LIZI_RJSWITCH_ON
		#pragma exclude_renderers switch nomrt 
		#pragma surface surf StandardCustomLighting keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		#undef TRANSFORM_TEX
		#define TRANSFORM_TEX(tex,name) float4(tex.xy * name##_ST.xy + name##_ST.zw, tex.z, tex.w)
		struct Input
		{
			float2 uv_texcoord;
			float3 uv2_texcoord2;
			float4 vertexColor : COLOR;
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
		uniform sampler2D _mask;
		uniform float4 _mask_ST;
		uniform sampler2D _base;
		uniform float _base_U;
		uniform float _base_V;
		uniform float4 _base_ST;
		uniform sampler2D _Rongjie;
		uniform float _u_speed;
		uniform float _v_speed;
		uniform float4 _Rongjie_ST;
		uniform float _RJ;
		uniform float _RJ_line;
		uniform float4 _line_color;

		inline half4 LightingStandardCustomLighting( inout SurfaceOutputCustomLightingCustom s, half3 viewDir, UnityGI gi )
		{
			UnityGIInput data = s.GIData;
			Input i = s.SurfInput;
			half4 c = 0;
			c.rgb = 0;
			c.a = 1;
			return c;
		}

		inline void LightingStandardCustomLighting_GI( inout SurfaceOutputCustomLightingCustom s, UnityGIInput data, inout UnityGI gi )
		{
			s.GIData = data;
		}

		void surf( Input i , inout SurfaceOutputCustomLightingCustom o )
		{
			o.SurfInput = i;
			float2 uv_mask = i.uv_texcoord * _mask_ST.xy + _mask_ST.zw;
			float2 appendResult48 = (float2(_base_U , _base_V));
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float2 panner50 = ( 1.0 * _Time.y * appendResult48 + uv_base);
			float4 tex2DNode1 = tex2D( _base, panner50 );
			float2 appendResult7 = (float2(_u_speed , _v_speed));
			float3 uv2s_Rongjie = i.uv2_texcoord2;
			uv2s_Rongjie.xy = i.uv2_texcoord2.xy * _Rongjie_ST.xy + _Rongjie_ST.zw;
			float2 appendResult41 = (float2(uv2s_Rongjie.y , uv2s_Rongjie.z));
			#ifdef _LIZI_UV_SWITCH_ON
				float2 staticSwitch42 = appendResult41;
			#else
				float2 staticSwitch42 = appendResult7;
			#endif
			float2 uv_Rongjie = i.uv_texcoord * _Rongjie_ST.xy + _Rongjie_ST.zw;
			float2 panner4 = ( 1.0 * _Time.y * staticSwitch42 + uv_Rongjie);
			#ifdef _LIZI_RJSWITCH_ON
				float staticSwitch40 = uv2s_Rongjie.x;
			#else
				float staticSwitch40 = _RJ;
			#endif
			float temp_output_57_0 = ( tex2D( _Rongjie, panner4 ).r - staticSwitch40 );
			float temp_output_52_0 = step( tex2DNode1.r , ( temp_output_57_0 + ( _RJ_line * 0.1 ) ) );
			o.Emission = ( _Color * ( tex2D( _mask, uv_mask ).r * ( temp_output_52_0 + ( ( temp_output_52_0 - step( tex2DNode1.r , temp_output_57_0 ) ) * _line_color ) ) * i.vertexColor * i.vertexColor.a * tex2DNode1.a * tex2DNode1 ) * _Color.a ).rgb;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18935
61;426;1920;953;564.3081;193.1214;1;True;False
Node;AmplifyShaderEditor.TextureCoordinatesNode;37;-2539.323,543.1082;Inherit;False;1;2;3;3;2;SAMPLER2D;;False;0;FLOAT2;1,0;False;1;FLOAT2;0,0;False;5;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;6;-2352,432;Float;False;Property;_v_speed;v_speed;7;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;5;-2352,352;Float;False;Property;_u_speed;u_speed;6;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;41;-2172.11,500.514;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;7;-2128,352;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;3;-2240,160;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;42;-1973.11,424.514;Float;False;Property;_lizi_uv_switch;lizi_uv_switch;12;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT2;0,0;False;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT2;0,0;False;6;FLOAT2;0,0;False;7;FLOAT2;0,0;False;8;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;47;-1246.168,-30.79266;Float;False;Property;_base_V;base_V;3;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;46;-1246.168,-110.7927;Float;False;Property;_base_U;base_U;2;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;12;-1714.256,419.2479;Float;False;Property;_RJ;RJ;8;0;Create;True;0;0;0;False;0;False;1.04;-1;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.PannerNode;4;-1936,224;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;24;-1363.955,671.6807;Float;False;Property;_RJ_line;RJ_line;10;0;Create;True;0;0;0;False;0;False;0;0.581;0;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;48;-1022.168,-110.7927;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;59;-1240.829,814.2563;Inherit;False;Constant;_Float0;Float 0;14;0;Create;True;0;0;0;False;0;False;0.1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-1630.356,162.2478;Inherit;True;Property;_Rongjie;Rongjie;5;0;Create;True;0;0;0;False;0;False;-1;None;cf2d4bcbf35a52547b96794d872a040e;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StaticSwitch;40;-1356.937,491.0241;Float;False;Property;_lizi_RJswitch;lizi_RJswitch;11;0;Create;True;0;0;0;False;0;False;0;0;0;True;;Toggle;2;Key0;Key1;Create;True;True;All;9;1;FLOAT;0;False;0;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;FLOAT;0;False;6;FLOAT;0;False;7;FLOAT;0;False;8;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;49;-1134.168,-302.7927;Inherit;False;0;1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleSubtractOpNode;57;-1035.449,197.3985;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;58;-1050.829,709.2563;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.PannerNode;50;-830.1682,-238.7927;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;56;-896.3499,452.1983;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-757.0998,-132.3078;Inherit;True;Property;_base;base;4;0;Create;True;0;0;0;False;0;False;-1;None;e2f8c5ec74cda0b4fbe0487abca3612d;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StepOpNode;51;-401.7946,160.7663;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.StepOpNode;52;-403.3946,377.1661;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleSubtractOpNode;28;-112.3653,365.8206;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;31;-93.66284,737.5364;Float;False;Property;_line_color;line_color;9;1;[HDR];Create;True;0;0;0;False;0;False;0,0,0,0;23.96863,7.027451,0,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;29;131.3821,513.9497;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;32;245.1345,248.0461;Inherit;True;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.VertexColorNode;36;478.7859,-160.9461;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;43;126.8518,-96.60797;Inherit;True;Property;_mask;mask;13;0;Create;True;0;0;0;False;0;False;-1;None;66f1cd6a29c212a4aad78853e4229a24;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;23;768.638,90.22942;Inherit;True;6;6;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;2;COLOR;0,0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;45;799.8521,-117.608;Inherit;False;Property;_Color;Color;1;1;[HDR];Create;True;0;0;0;False;0;False;0,0,0,0;1.513726,0.282353,0,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;44;1070.852,94.392;Inherit;False;3;3;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;1281.404,120.9218;Float;False;True;-1;2;ASEMaterialInspector;0;0;CustomLighting;Dong/Dissolve_add;False;False;False;False;True;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;d3d9;d3d11_9x;d3d11;glcore;gles;gles3;metal;vulkan;xbox360;xboxone;ps4;psp2;n3ds;wiiu;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;4;1;False;-1;1;False;-1;0;1;False;-1;1;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT3;0,0,0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;41;0;37;2
WireConnection;41;1;37;3
WireConnection;7;0;5;0
WireConnection;7;1;6;0
WireConnection;42;1;7;0
WireConnection;42;0;41;0
WireConnection;4;0;3;0
WireConnection;4;2;42;0
WireConnection;48;0;46;0
WireConnection;48;1;47;0
WireConnection;2;1;4;0
WireConnection;40;1;12;0
WireConnection;40;0;37;1
WireConnection;57;0;2;1
WireConnection;57;1;40;0
WireConnection;58;0;24;0
WireConnection;58;1;59;0
WireConnection;50;0;49;0
WireConnection;50;2;48;0
WireConnection;56;0;57;0
WireConnection;56;1;58;0
WireConnection;1;1;50;0
WireConnection;51;0;1;1
WireConnection;51;1;57;0
WireConnection;52;0;1;1
WireConnection;52;1;56;0
WireConnection;28;0;52;0
WireConnection;28;1;51;0
WireConnection;29;0;28;0
WireConnection;29;1;31;0
WireConnection;32;0;52;0
WireConnection;32;1;29;0
WireConnection;23;0;43;1
WireConnection;23;1;32;0
WireConnection;23;2;36;0
WireConnection;23;3;36;4
WireConnection;23;4;1;4
WireConnection;23;5;1;0
WireConnection;44;0;45;0
WireConnection;44;1;23;0
WireConnection;44;2;45;4
WireConnection;0;2;44;0
ASEEND*/
//CHKSM=72E34BD0F4B45362673C96C915A675DDA1073BD0