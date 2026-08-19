Shader "Unlit/VertexOffset"
{
    Properties
    { // Input Data
        _ColorA("Color A", Color) = (1, 1, 1, 1)
        _ColorB("Color B", Color) = (1, 1, 1, 1)
        _ColorStart("Color Start", Range(0, 1)) = 0
        _ColorEnd("Color End", Range(0, 1)) = 1
        _WaveAmp("Wave Amplitude", Range(0, 0.2)) = 0.1
    }
    SubShader
    {
        // SubShader Tags
        Tags { 
            "RenderType"="Opaque"
            }

        Pass
        {

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #define TAU 6.28318530718

            #include "UnityCG.cginc"

            float4 _ColorA;
            float4 _ColorB;
            float _ColorStart;
            float _ColorEnd;
            float _WaveAmp;

            struct MeshData
            {
                float4 vertex : POSITION;
                float3 normals : NORMAL;
                float4 uv0 : TEXCOORD0;
            };

            struct Interpolators
            {
                float4 vertex : SV_POSITION;
                float3 normal : TEXCOORD0;
                float2 uv : TEXCOORD1;
            };

            float GetWave ( float2 uv ){
                float2 uvsCentered = uv * 2 - 1;
                float radialDistance = length(uvsCentered);

                // return float4(radialDistance.xxx, 1);

                float wave = cos((radialDistance - _Time.y * 0.1f) * TAU * 5) * 0.5 + 0.5;

                wave *= 1.2 - radialDistance;

                return wave;
            }

            Interpolators vert (MeshData v)
            {
                Interpolators o;
                
                // float wave = cos((v.uv0.y - _Time.y * 0.1f) * TAU * 5);
                // float wave2 = cos((v.uv0.x - _Time.y * 0.1f) * TAU * 5);

                // v.vertex.y = wave * wave2 * _WaveAmp;

                v.vertex.y = GetWave(v.uv0) * _WaveAmp;

                o.vertex = UnityObjectToClipPos(v.vertex);
                o.normal = v.normals;
                o.uv = v.uv0;
                return o;
            }

            float InverseLerp (float a, float b, float v) {
                return (v-a)/(b-a);
            }

            fixed4 frag (Interpolators i) : SV_Target
            {
                return GetWave(i.uv);
            }
            ENDCG
        }
    }
}
