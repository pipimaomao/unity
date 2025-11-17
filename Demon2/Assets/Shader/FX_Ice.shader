// Made with Amplify Shader Editor
// Available at the Unity Asset Store - http://u3d.as/y3X 
Shader "FX_Ice"
{
	Properties
	{
		_Fresnel_power("Fresnel_power", Float) = 1
		[HDR]_Fresnel_color("Fresnel_color", Color) = (1,1,1,0)
		_Tex_Gradent("Tex_Gradent", 2D) = "white" {}
		[HDR]_Gradent_color("Gradent_color", Color) = (1,1,1,1)
		_Opacoty("Opacoty", Float) = 1
		_Tex_Base("Tex_Base", 2D) = "white" {}
		_Base_scale("Base_scale", Float) = 1
		_Base_control("Base_control", Vector) = (1,1,0,0)
		[HideInInspector] _texcoord( "", 2D ) = "white" {}
		[HideInInspector] __dirty( "", Int ) = 1
	}

	SubShader
	{
		Tags{ "RenderType" = "Custom"  "Queue" = "Geometry+0" "IgnoreProjector" = "True" "IsEmissive" = "true"  }
		Cull Back
		Blend SrcAlpha OneMinusSrcAlpha
		
		CGPROGRAM
		#include "UnityShaderVariables.cginc"
		#pragma target 3.0
		#pragma surface surf Unlit keepalpha noshadow noambient novertexlights nolightmap  nodynlightmap nodirlightmap nofog nometa noforwardadd 
		struct Input
		{
			float3 worldNormal;
			float3 viewDir;
			float4 screenPos;
			float2 uv_texcoord;
		};

		uniform float4 _Fresnel_color;
		uniform float _Fresnel_power;
		uniform float _Base_scale;
		uniform sampler2D _Tex_Base;
		uniform float4 _Base_control;
		uniform sampler2D _Tex_Gradent;
		uniform float4 _Tex_Gradent_ST;
		uniform float4 _Gradent_color;
		uniform float _Opacoty;

		inline half4 LightingUnlit( SurfaceOutput s, half3 lightDir, half atten )
		{
			return half4 ( 0, 0, 0, s.Alpha );
		}

		void surf( Input i , inout SurfaceOutput o )
		{
			float3 ase_worldNormal = i.worldNormal;
			float dotResult4 = dot( ase_worldNormal , i.viewDir );
			float4 ase_screenPos = float4( i.screenPos.xyz , i.screenPos.w + 0.00000000001 );
			float4 ase_screenPosNorm = ase_screenPos / ase_screenPos.w;
			ase_screenPosNorm.z = ( UNITY_NEAR_CLIP_VALUE >= 0 ) ? ase_screenPosNorm.z : ase_screenPosNorm.z * 0.5 + 0.5;
			float2 appendResult23 = (float2(( _Base_control.x * ase_screenPosNorm.x ) , ( ase_screenPosNorm.y * _Base_control.y )));
			float2 appendResult31 = (float2(_Base_control.z , _Base_control.w));
			float2 uv_Tex_Gradent = i.uv_texcoord * _Tex_Gradent_ST.xy + _Tex_Gradent_ST.zw;
			o.Emission = ( ( _Fresnel_color * saturate( pow( ( 1.0 - dotResult4 ) , _Fresnel_power ) ) ) + ( ( _Base_scale * tex2D( _Tex_Base, ( appendResult23 + ( appendResult31 * _Time.y ) ) ) ) + ( tex2D( _Tex_Gradent, uv_Tex_Gradent ) * _Gradent_color ) ) ).rgb;
			o.Alpha = _Opacoty;
		}

		ENDCG
	}
	CustomEditor "ASEMaterialInspector"
}
/*ASEBEGIN
Version=18900
542;596;1677;637;2994.411;-197.0022;1;True;True
Node;AmplifyShaderEditor.ScreenPosInputsNode;22;-2490.655,322.963;Float;False;0;False;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.Vector4Node;29;-2485.591,497.1934;Inherit;False;Property;_Base_control;Base_control;8;0;Create;True;0;0;0;False;0;False;1,1,0,0;2,1,0,-0.1;0;5;FLOAT4;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.WorldNormalVector;2;-1267.853,-155.2632;Inherit;False;False;1;0;FLOAT3;0,0,1;False;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.ViewDirInputsCoordNode;3;-1255.853,7.736823;Inherit;False;World;False;0;4;FLOAT3;0;FLOAT;1;FLOAT;2;FLOAT;3
Node;AmplifyShaderEditor.DynamicAppendNode;31;-2180.591,681.1934;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;26;-2026.591,585.1934;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;25;-2026.591,460.1934;Inherit;False;2;2;0;FLOAT;0;False;1;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleTimeNode;33;-2228.591,791.1934;Inherit;False;1;0;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.DotProductOpNode;4;-961.8537,-88.26316;Inherit;True;2;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;32;-2013.591,693.1934;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.DynamicAppendNode;23;-1867.591,514.1934;Inherit;False;FLOAT2;4;0;FLOAT;0;False;1;FLOAT;0;False;2;FLOAT;0;False;3;FLOAT;0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.OneMinusNode;5;-759.8207,-87.537;Inherit;True;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleAddOpNode;30;-1704.591,516.1934;Inherit;False;2;2;0;FLOAT2;0,0;False;1;FLOAT2;0,0;False;1;FLOAT2;0
Node;AmplifyShaderEditor.RangedFloatNode;7;-760.3215,139.3204;Inherit;False;Property;_Fresnel_power;Fresnel_power;0;0;Create;True;0;0;0;False;0;False;1;3.5;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.PowerNode;6;-557.3215,-85.67963;Inherit;False;False;2;0;FLOAT;0;False;1;FLOAT;1;False;1;FLOAT;0
Node;AmplifyShaderEditor.SamplerNode;14;-1054.324,707.8049;Inherit;True;Property;_Tex_Gradent;Tex_Gradent;3;0;Create;True;0;0;0;False;0;False;-1;None;9e73d6583975d3f48b8b14e5f6927aae;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SamplerNode;12;-1216.772,514.243;Inherit;True;Property;_Tex_Base;Tex_Base;6;0;Create;True;0;0;0;False;0;False;-1;None;8c6ea64a4f979d5459d80799a747084f;True;0;False;white;Auto;False;Object;-1;Auto;Texture2D;8;0;SAMPLER2D;;False;1;FLOAT2;0,0;False;2;FLOAT;0;False;3;FLOAT2;0,0;False;4;FLOAT2;0,0;False;5;FLOAT;1;False;6;FLOAT;0;False;7;SAMPLERSTATE;;False;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.RangedFloatNode;20;-1081.386,429.9235;Inherit;False;Property;_Base_scale;Base_scale;7;0;Create;True;0;0;0;False;0;False;1;0.2;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.ColorNode;36;-978.9167,898.0184;Inherit;False;Property;_Gradent_color;Gradent_color;4;1;[HDR];Create;True;0;0;0;False;0;False;1,1,1,1;0.6397157,0.9648968,1.035265,1;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SaturateNode;8;-396.9685,-86.92026;Inherit;False;1;0;FLOAT;0;False;1;FLOAT;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;17;-856.8651,496.4762;Inherit;False;2;2;0;FLOAT;0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.ColorNode;11;-617.9685,-257.9203;Inherit;False;Property;_Fresnel_color;Fresnel_color;2;1;[HDR];Create;True;0;0;0;False;0;False;1,1,1,0;1.109818,3.799572,7.129739,0;True;0;5;COLOR;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;15;-728.5557,716.7115;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleMultiplyOpNode;9;-233.9685,-111.9203;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;FLOAT;0;False;1;COLOR;0
Node;AmplifyShaderEditor.SimpleAddOpNode;34;-605.6386,458.3462;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.RangedFloatNode;13;-63.97239,366.6433;Inherit;False;Property;_Opacoty;Opacoty;5;0;Create;True;0;0;0;False;0;False;1;1;0;0;0;1;FLOAT;0
Node;AmplifyShaderEditor.TextureCoordinatesNode;35;-2527.174,141.0329;Inherit;False;0;12;2;3;2;SAMPLER2D;;False;0;FLOAT2;1,1;False;1;FLOAT2;0,0;False;5;FLOAT2;0;FLOAT;1;FLOAT;2;FLOAT;3;FLOAT;4
Node;AmplifyShaderEditor.SimpleAddOpNode;21;106.2856,-92.6534;Inherit;False;2;2;0;COLOR;0,0,0,0;False;1;COLOR;0,0,0,0;False;1;COLOR;0
Node;AmplifyShaderEditor.StandardSurfaceOutputNode;0;282.8142,-53.724;Float;False;True;-1;2;ASEMaterialInspector;0;0;Unlit;FX_Ice;False;False;False;False;True;True;True;True;True;True;True;True;False;False;True;False;False;False;False;False;False;Back;0;False;-1;0;False;-1;False;0;False;-1;0;False;-1;False;0;Custom;0.5;True;False;0;True;Custom;;Geometry;All;14;all;True;True;True;True;0;False;-1;False;0;False;-1;255;False;-1;255;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;-1;False;2;15;10;25;False;0.5;False;2;5;False;-1;10;False;-1;0;0;False;-1;0;False;-1;0;False;-1;0;False;-1;0;False;0;0,0,0,0;VertexOffset;True;False;Cylindrical;False;Relative;0;;1;-1;-1;-1;0;False;0;0;False;-1;-1;0;False;-1;0;0;0;False;0.1;False;-1;0;False;-1;False;15;0;FLOAT3;0,0,0;False;1;FLOAT3;0,0,0;False;2;FLOAT3;0,0,0;False;3;FLOAT;0;False;4;FLOAT;0;False;6;FLOAT3;0,0,0;False;7;FLOAT3;0,0,0;False;8;FLOAT;0;False;9;FLOAT;0;False;10;FLOAT;0;False;13;FLOAT3;0,0,0;False;11;FLOAT3;0,0,0;False;12;FLOAT3;0,0,0;False;14;FLOAT4;0,0,0,0;False;15;FLOAT3;0,0,0;False;0
WireConnection;31;0;29;3
WireConnection;31;1;29;4
WireConnection;26;0;22;2
WireConnection;26;1;29;2
WireConnection;25;0;29;1
WireConnection;25;1;22;1
WireConnection;4;0;2;0
WireConnection;4;1;3;0
WireConnection;32;0;31;0
WireConnection;32;1;33;0
WireConnection;23;0;25;0
WireConnection;23;1;26;0
WireConnection;5;0;4;0
WireConnection;30;0;23;0
WireConnection;30;1;32;0
WireConnection;6;0;5;0
WireConnection;6;1;7;0
WireConnection;12;1;30;0
WireConnection;8;0;6;0
WireConnection;17;0;20;0
WireConnection;17;1;12;0
WireConnection;15;0;14;0
WireConnection;15;1;36;0
WireConnection;9;0;11;0
WireConnection;9;1;8;0
WireConnection;34;0;17;0
WireConnection;34;1;15;0
WireConnection;21;0;9;0
WireConnection;21;1;34;0
WireConnection;0;2;21;0
WireConnection;0;9;13;0
ASEEND*/
//CHKSM=CBDA8D7ED02EDDC92DD07613D1AF6D9F553979C3