Shader "Unlit/Textured"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Rock ("Rock", 2D) = "white" {}
        _Pattern ("Pattern", 2D) = "white" {}
        _MIPSampleLevel ("MIP", Float) = 0
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            
            #define TAU 6.28318530718

            #include "UnityCG.cginc"

            struct MeshData
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Interpolators
            {
                float4 vertex : SV_POSITION;
                float2 uv : TEXCOORD0;
                float3 worldPos: TEXCOORD1;
            };

            sampler2D _MainTex;
            sampler2D _Rock;
            sampler2D _Pattern;
            float _MIPSampleLevel;

            Interpolators vert (MeshData v)
            {
                Interpolators o;
                o.worldPos = mul(UNITY_MATRIX_M, v.vertex.xyz);
                o.vertex = UnityObjectToClipPos(v.vertex);
                // o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                o.uv = v.uv;
                // o.uv.x += _Time.y * 0.1;
                return o;
            }

            float GetWave ( float coord ){
                float wave = cos((coord - _Time.y * 0.1f) * TAU * 5) * 0.5 + 0.5;

                wave *= coord;

                return wave;
            }

            float4 frag (Interpolators i) : SV_Target
            {
                float2 topDownProjection = i.worldPos.xz;

                // return float4(topDownProjection, 0, 1);

                // float4 moss = tex2D(_MainTex, topDownProjection);
                float4 moss = tex2Dlod(_MainTex, float4(topDownProjection, _MIPSampleLevel.xx));

                float4 rock = tex2D(_Rock, topDownProjection);

                float pattern = tex2D(_Pattern, i.uv).x;

                // return GetWave(pattern);

                float4 finalColor = lerp(rock, moss, pattern);

                return finalColor;
            }
            ENDCG
        }
    }
}
