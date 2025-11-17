Shader "Custom/UVFlowAdditive"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _FlowSpeed ("Flow Speed", Vector) = (0.5, 0.5, 0, 0)
        _TintColor ("Tint Color", Color) = (1,1,1,1)
        _ScrollScale ("Scroll Scale", Float) = 1.0
        //  新增：暴露 Tiling 和 Offset 到面板
        _MainTex_ST ("Texture Tiling/Offset", Vector) = (1,1,0,0)
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "IgnoreProjector"="True" }
        LOD 100
        Blend SrcAlpha One // Additive 混合模式

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
                float4 vertex : SV_POSITION;
            };

            sampler2D _MainTex;
            //  新增：接收 Tiling/Offset 参数
            float4 _MainTex_ST;
            float2 _FlowSpeed;
            float4 _TintColor;
            float _ScrollScale;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                //  关键：先应用 Tiling/Offset，再叠加流动
                o.uv = TRANSFORM_TEX(v.uv, _MainTex); 
                o.uv += _Time.y * _FlowSpeed * _ScrollScale;
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                fixed4 col = tex2D(_MainTex, i.uv) * _TintColor;
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}