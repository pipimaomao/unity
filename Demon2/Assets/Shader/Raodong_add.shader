// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Dong/raodong"
{
	Properties
	{
		[HDR]_Color("Color", Color) = (0,0,0,0)
		_base("base", 2D) = "white" {}
		_u_speed("u_speed", Float) = 1
		_v_speed("v_speed", Float) = 0
		_raodong("raodong", 2D) = "white" {}
		_raodong_power("raodong_power", Float) = 0.1
		_R_u_speed("R_u_speed", Float) = 1
		_R_v_speed("R_v_speed", Float) = 0
		_mask("mask", 2D) = "white" {}
		_RJ("RJ", 2D) = "white" {}
		_Float0("Float 0", Range( -1 , 1)) = 0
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
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma exclude_renderers switch nomrt 
		#pragma surface surf Unlit keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		struct Input
		{
			float4 vertexColor : COLOR;
			float2 uv_texcoord;
		};

		uniform float4 _Color;
		uniform sampler2D _base;
		uniform float _u_speed;
		uniform float _v_speed;
		uniform float4 _base_ST;
		uniform float _raodong_power;
		uniform sampler2D _raodong;
		uniform float _R_u_speed;
		uniform float _R_v_speed;
		uniform float4 _raodong_ST;
		uniform sampler2D _RJ;
		uniform float4 _RJ_ST;
		uniform float _Float0;
		uniform sampler2D _mask;
		uniform float4 _mask_ST;

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			float4 appendResult24 = (float4(_u_speed , _v_speed , 0.0 , 0.0));
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float2 panner25 = ( 1.0 * _Time.y * appendResult24.xy + uv_base);
			float4 appendResult16 = (float4(_R_u_speed , _R_v_speed , 0.0 , 0.0));
			float2 uv_raodong = i.uv_texcoord * _raodong_ST.xy + _raodong_ST.zw;
			float2 panner3 = ( 1.0 * _Time.y * appendResult16.xy + uv_raodong);
			float4 tex2DNode2 = tex2D( _raodong, panner3 );
			float4 appendResult7 = (float4(tex2DNode2.r , tex2DNode2.g , 0.0 , 0.0));
			float4 tex2DNode1 = tex2D( _base, ( float4( panner25, 0.0 , 0.0 ) + ( _raodong_power * appendResult7 ) ).xy );
			float2 uv_RJ = i.uv_texcoord * _RJ_ST.xy + _RJ_ST.zw;
			float2 uv_mask = i.uv_texcoord * _mask_ST.xy + _mask_ST.zw;
			o.Emission = ( _Color * i.vertexColor * step( tex2DNode1.r , ( tex2D( _RJ, uv_RJ ).r - _Float0 ) ) * i.vertexColor.a * tex2DNode1.a * tex2D( _mask, uv_mask ) * tex2DNode1 * _Color.a ).rgb;
			o.Alpha = 1;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18935
61;426;1920;953;1240.984;145.0367;1;True;False
Node;AmplifyShaderEditor.RangedFloatNode;14;-2722.239,512.0104;Float;False;Property;_R_v_speed;R_v_speed;8;0;Create;True;0;0;0;False;0;False;0;-0.1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;13;-2740.672,298.4654;Float;False;Property;_R_u_speed;R_u_speed;7;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.DynamicAppendNode;16;-2464.89,412.6399;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;5;-2628.653,25.00796;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.PannerNode;3;-2241.082,313.3534;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;23;-2194.76,34.03093;Float;False;Property;_v_speed;v_speed;4;0;Create;True;0;0;0;False;0;False;0;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;2;-1963.277,252.7321;Inherit;True;Property;_raodong;raodong;5;0;Create;True;0;0;0;False;0;False;-1;None;e199ee8112362864f831425463b09fda;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;22;-2189.628,-199.9369;Float;False;Property;_u_speed;u_speed;3;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;9;-1633.839,145.8116;Float;False;Property;_raodong_power;raodong_power;6;0;Create;True;0;0;0;False;0;False;0.1;-0.85;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;12;-1872.2,-498.9652;Inherit;False;0;1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;24;-1937.41,-65.33983;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.DynamicAppendNode;7;-1610.839,283.8116;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;8;-1420.839,168.8116;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.PannerNode;25;-1713.602,-164.6264;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleAddOpNode;11;-1342.839,52.81158;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;30;-1243.053,811.0903;Inherit;False;Property;_Float0;Float 0;11;0;Create;True;0;0;0;False;0;False;0;0;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;26;-1279.8,538.8246;Inherit;True;Property;_RJ;RJ;10;0;Create;True;0;0;0;False;0;False;-1;4e9370dda5800ca468b5c7cdc241cfd5;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleSubtractOpNode;31;-878.0533,621.0903;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;1;-1107.637,82.71402;Inherit;True;Property;_base;base;2;0;Create;True;0;0;0;False;0;False;-1;ab38baf105a48c44d9bc1a696bf2d122;dfcfa2e6b464e6148ba1ea931a6972ff;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StepOpNode;27;-627.0533,452.0903;Inherit;True;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.VertexColorNode;20;-65.34229,424.1957;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;21;-140.7472,656.6974;Inherit;True;Property;_mask;mask;9;0;Create;True;0;0;0;False;0;False;-1;None;99809edbb5cf3904c8e9cba786e51438;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;19;-124.2367,-65.9296;Float;False;Property;_Color;Color;1;1;[HDR];Create;True;0;0;0;False;0;False;0,0,0,0;63.99999,13.06806,0,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;17;225.2848,103.7206;Inherit;False;8;8;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;5;COLOR;0,0,0,0;False;6;COLOR;0,0,0,0;False;7;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;643.287,-20.84157;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;Dong/raodong;False;False;False;False;True;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;d3d9;d3d11_9x;d3d11;glcore;gles;gles3;metal;vulkan;xbox360;xboxone;ps4;psp2;n3ds;wiiu;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;4;1;False;-1;1;False;-1;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;0;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;16;0;13;0
WireConnection;16;1;14;0
WireConnection;3;0;5;0
WireConnection;3;2;16;0
WireConnection;2;1;3;0
WireConnection;24;0;22;0
WireConnection;24;1;23;0
WireConnection;7;0;2;1
WireConnection;7;1;2;2
WireConnection;8;0;9;0
WireConnection;8;1;7;0
WireConnection;25;0;12;0
WireConnection;25;2;24;0
WireConnection;11;0;25;0
WireConnection;11;1;8;0
WireConnection;31;0;26;1
WireConnection;31;1;30;0
WireConnection;1;1;11;0
WireConnection;27;0;1;1
WireConnection;27;1;31;0
WireConnection;17;0;19;0
WireConnection;17;1;20;0
WireConnection;17;2;27;0
WireConnection;17;3;20;4
WireConnection;17;4;1;4
WireConnection;17;5;21;0
WireConnection;17;6;1;0
WireConnection;17;7;19;4
WireConnection;0;2;17;0
ASEEND*/
//CHKSM=DB0E15851987AC882CBCEC6344CDF1F281ACD054