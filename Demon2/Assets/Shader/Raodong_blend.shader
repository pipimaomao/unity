// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "Dong/raodong_blend"
{
	Properties
	{
		[HDR]_Color0("Color 0", Color) = (1,1,1,0)
		_base("base", 2D) = "white" {}
		_raodong("raodong", 2D) = "white" {}
		_raodong_power("raodong_power", Float) = 0.1
		_u_speed("u_speed", Float) = 1
		_v_speed("v_speed", Float) = 0
		_mask("mask", 2D) = "white" {}
		_RJ("RJ", 2D) = "white" {}
		_rj("rj", Range( -1 , 1)) = -1
		_alpha("alpha", Float) = 1
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Transparent+0" "IsEmissive" = "true"  }
		Cull Off
		ZWrite Off
		Blend SrcAlpha OneMinusSrcAlpha
		
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma exclude_renderers xboxseries playstation switch nomrt 
		#pragma surface surf Unlit keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		struct Input
		{
			float2 uv_texcoord;
			float4 vertexColor : COLOR;
		};

		uniform float4 _Color0;
		uniform sampler2D _base;
		uniform float4 _base_ST;
		uniform float _raodong_power;
		uniform sampler2D _raodong;
		uniform float _u_speed;
		uniform float _v_speed;
		uniform float4 _raodong_ST;
		uniform sampler2D _RJ;
		uniform float4 _RJ_ST;
		uniform float _rj;
		uniform sampler2D _mask;
		uniform float4 _mask_ST;
		uniform float _alpha;

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			float2 uv_base = i.uv_texcoord * _base_ST.xy + _base_ST.zw;
			float4 appendResult16 = (float4(_u_speed , _v_speed , 0.0 , 0.0));
			float2 uv_raodong = i.uv_texcoord * _raodong_ST.xy + _raodong_ST.zw;
			float2 panner3 = ( 1.0 * _Time.y * appendResult16.xy + uv_raodong);
			float4 tex2DNode2 = tex2D( _raodong, panner3 );
			float4 appendResult7 = (float4(tex2DNode2.r , tex2DNode2.g , 0.0 , 0.0));
			float4 tex2DNode1 = tex2D( _base, ( float4( uv_base, 0.0 , 0.0 ) + ( _raodong_power * appendResult7 ) ).xy );
			o.Emission = ( _Color0 * tex2DNode1 * i.vertexColor.a * i.vertexColor ).rgb;
			float2 uv_RJ = i.uv_texcoord * _RJ_ST.xy + _RJ_ST.zw;
			float2 uv_mask = i.uv_texcoord * _mask_ST.xy + _mask_ST.zw;
			float clampResult30 = clamp( ( ( step( tex2DNode1.a , ( tex2D( _RJ, uv_RJ ).r - _rj ) ) * i.vertexColor.a * _Color0.a * tex2D( _mask, uv_mask ).r * tex2DNode1.a ) * _alpha ) , 0.0 , 1.0 );
			o.Alpha = clampResult30;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18935
7;12;2560;1367;815.472;334.291;1;True;True
Node;AmplifyShaderEditor.RangedFloatNode;13;-1894.476,374.2991;Float;False;Property;_u_speed;u_speed;5;0;Create;True;0;0;0;False;0;False;1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;14;-1921.601,509.2965;Float;False;Property;_v_speed;v_speed;6;0;Create;True;0;0;0;False;0;False;0;-0.3;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;5;-1831.157,162.1091;Inherit;False;0;2;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;16;-1664.252,409.9258;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.PannerNode;3;-1440.444,310.6393;Inherit;False;3;0;FLOAT2;0,0;False;2;FLOAT2;0,0;False;1;FLOAT;1;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SamplerNode;2;-1162.64,250.018;Inherit;True;Property;_raodong;raodong;3;0;Create;True;0;0;0;False;0;False;-1;None;beea0694d337e23449c7d21e4dfef1cb;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.DynamicAppendNode;7;-810.2016,281.0975;Inherit;False;FLOAT4;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;9;-833.2016,143.0976;Float;False;Property;_raodong_power;raodong_power;4;0;Create;True;0;0;0;False;0;False;0.1;0;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;12;-1212.95,-94.80154;Inherit;False;0;1;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;8;-620.2016,166.0976;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.SimpleAddOpNode;11;-542.2016,50.09756;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT4;0,0,0,0;False;1;FLOAT4;0
Node;AmplifyShaderEditor.RangedFloatNode;26;-455.4716,664.709;Inherit;False;Property;_rj;rj;9;0;Create;True;0;0;0;False;0;False;-1;-1;-1;1;0;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;23;-559.4716,408.709;Inherit;True;Property;_RJ;RJ;8;0;Create;True;0;0;0;False;0;False;-1;None;None;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;1;-369.8381,28.15845;Inherit;True;Property;_base;base;2;0;Create;True;0;0;0;False;0;False;-1;None;4fb250e13ceef4144b71f68f46e43a39;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleSubtractOpNode;24;-162.4716,426.709;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.VertexColorNode;20;66.61809,436.7633;Inherit;False;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;22;11.63488,681.0471;Inherit;True;Property;_mask;mask;7;0;Create;True;0;0;0;False;0;False;-1;None;2c5bec8457ac01042af455a571e9929e;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.ColorNode;19;58.76331,-109.9296;Float;False;Property;_Color0;Color 0;0;1;[HDR];Create;True;0;0;0;False;0;False;1,1,1,0;5.992157,5.992157,5.992157,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.StepOpNode;25;-6.471561,243.709;Inherit;False;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;21;476.3911,297.222;Inherit;False;5;5;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;4;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.RangedFloatNode;29;577.528,577.709;Inherit;False;Property;_alpha;alpha;10;0;Create;True;0;0;0;False;0;False;1;3;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;28;784.528,400.709;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;17;385.5223,64.44667;Inherit;True;4;4;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;2;FLOAT;0;False;3;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ClampOpNode;30;999.528,443.709;Inherit;False;3;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;1202.363,-9.976879;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;Dong/raodong_blend;False;False;False;False;True;True;True;True;True;True;True;True;False;False;False;False;False;False;False;False;False;Off;2;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Transparent;All;14;d3d9;d3d11_9x;d3d11;glcore;gles;gles3;metal;vulkan;xbox360;xboxone;ps4;psp2;n3ds;wiiu;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;-1;10;False;-1;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;True;Relative;0;;1;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;16;0;13;0
WireConnection;16;1;14;0
WireConnection;3;0;5;0
WireConnection;3;2;16;0
WireConnection;2;1;3;0
WireConnection;7;0;2;1
WireConnection;7;1;2;2
WireConnection;8;0;9;0
WireConnection;8;1;7;0
WireConnection;11;0;12;0
WireConnection;11;1;8;0
WireConnection;1;1;11;0
WireConnection;24;0;23;1
WireConnection;24;1;26;0
WireConnection;25;0;1;4
WireConnection;25;1;24;0
WireConnection;21;0;25;0
WireConnection;21;1;20;4
WireConnection;21;2;19;4
WireConnection;21;3;22;1
WireConnection;21;4;1;4
WireConnection;28;0;21;0
WireConnection;28;1;29;0
WireConnection;17;0;19;0
WireConnection;17;1;1;0
WireConnection;17;2;20;4
WireConnection;17;3;20;0
WireConnection;30;0;28;0
WireConnection;0;2;17;0
WireConnection;0;9;30;0
ASEEND*/
//CHKSM=A02802C36E1C16241B37608AFEF7A7594B1A0074