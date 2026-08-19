Shader "Unlit/TestingUnlitShaders"
{
    Properties
    { // Input Data
        _ColorA("Color A", Color) = (1, 1, 1, 1)
        _ColorB("Color B", Color) = (1, 1, 1, 1)
        // _Scale("UV Scale", Float) = 1
        // _Offset("UV Offset", Float) = 0
        _ColorStart("Color Start", Range(0, 1)) = 0
        _ColorEnd("Color End", Range(0, 1)) = 1
    }
    SubShader
    {
        // SubShader Tags
        Tags { 
            "RenderType"="Transparent" // Tag to inform the render pipeline of type
            "Queue" = "Transparent" // Changes the render order
            }

        Pass
        {
            // Pass Tags

            // Cull Back // Default
            Cull Off
            ZWrite Off
            Blend One One // Additive blend
            // Blend DstColor Zero // Multiplicative blend

            // High-level shader language (HLSL) - Inside CGPROGRAM to ENDCG
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #define TAU 6.28318530718

            #include "UnityCG.cginc"

            // Properties defined as variables, needed to be able to access the Properties' values
            float4 _ColorA;
            float4 _ColorB;
            // float _Scale;
            // float _Offset;
            float _ColorStart;
            float _ColorEnd;

            // Automatically filed by Unity
            struct MeshData
            { // Per-vertex mesh data
                float4 vertex : POSITION; // local space vertex position
                float3 normals : NORMAL; // local space normal at vertex
                // float4 tangent : TANGENT; // tangent direction (xyz) and sign (w)
                // float4 color : COLOR; // vertex colors
                float4 uv0 : TEXCOORD0;
                // float4 uv1 : TEXCOORD1;
            };

            // Data passed from the vertex shader to the fragment shader
            struct Interpolators
            {
                float4 vertex : SV_POSITION; // clip space position - is necessary
                float3 normal : TEXCOORD0;
                float2 uv : TEXCOORD1;
            };

            Interpolators vert (MeshData v)
            {
                Interpolators o;
                o.vertex = UnityObjectToClipPos(v.vertex); // local space to clip space
                o.normal = v.normals; // Local Space
                // o.normal = UnityObjectToWorldNormal(v.normals); // World Space
                o.uv = v.uv0; // Passthrough
                // o.uv = (v.uv0 + _Offset) * _Scale;
                return o;
            }

            float InverseLerp (float a, float b, float v) {
                return (v-a)/(b-a);
            }

            fixed4 frag (Interpolators i) : SV_Target
            {
                // return _Color;
                // return float4(i.normal, 1);
                // return float4(i.uv, 0, 1);

                // lerp - To blend two colors based on the x UV coordinate
                // float4 outColor = lerp(_ColorA, _ColorB, i.uv.x);
                // return outColor;

                // Saturate - To clamp the values between 0 and 1
                // float t = saturate( InverseLerp(_ColorStart, _ColorEnd, i.uv.x) );

                // t = frac(t); // Gives the fractional value, i.e. t - (int)t

                // return t;

                // float4 outColor = lerp(_ColorA, _ColorB, i.uv.x);

                // return outColor;

                // float t = abs(frac(i.uv.x * 5) * 2 - 1);

                // float t = cos(i.uv.x * 25);

                // float xOffset = i.uv.y;
                // float xOffset = cos(i.uv.y * TAU * 8) * 0.1;

                // _Time - Unity provided time - y component is seconds, w component is seconds/20

                // float xOffset = cos(i.uv.x * TAU * 8) * 0.01;

                // float t = cos((i.uv.y + xOffset - _Time.y * 0.1f) * TAU * 5) * 0.5 + 0.5;
                // return t;
                

                // return i.uv.y;
                
                float xOffset = cos(i.uv.x * TAU * 8) * 0.01;

                float t = cos((i.uv.y + xOffset - _Time.y * 0.1f) * TAU * 5) * 0.5 + 0.5;

                t *= 1 - i.uv.y;
                // return t;

                float topBottomRemover = (abs(i.normal.y) < 0.999);
                float waves = t * topBottomRemover;

                float4 gradient = lerp(_ColorA, _ColorB, i.uv.y);
                return gradient * waves; // Removes top and bottom (as absolute of normal for those is 1)
            }
            ENDCG
        }
    }
}
