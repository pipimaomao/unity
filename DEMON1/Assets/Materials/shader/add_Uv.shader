Shader "Custom/UVFlowAdditive"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _FlowSpeed ("Flow Speed", Vector) = (0.5, 0.5, 0, 0) // 流动速度(X:U方向, Y:V方向)
        _TintColor ("Tint Color", Color) = (1,1,1,1) // 颜色 tint
        _ScrollScale ("Scroll Scale", Float) = 1.0 // 流动缩放
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "IgnoreProjector"="True" }
        LOD 100
        Blend SrcAlpha One // Additive混合模式

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            // make fog work
            #pragma multi_compile_fog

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
            float4 _MainTex_ST;
            float2 _FlowSpeed;
            float4 _TintColor;
            float _ScrollScale;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                // 计算流动的UV，使用时间作为动画因子
                o.uv = TRANSFORM_TEX(v.uv, _MainTex) + (_Time.y * _FlowSpeed * _ScrollScale);
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // 采样纹理并应用颜色tint
                fixed4 col = tex2D(_MainTex, i.uv) * _TintColor;
                // 应用雾效
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
