Shader "Unlit/HealthBar"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _HealthAmount("Health Amount", Range(0, 1)) = 0.5
        _StartColor("Start Color", Color) = (1, 1, 1, 1)
        _EndColor("End Color", Color) = (0, 0, 0, 1)
    }
    SubShader
    {
        Tags { 
            "RenderType"="Transparent"
            "Queue" = "Transparent"
            }

        Pass
        {
            Blend One One // 1 (c)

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
                float4 vertex : SV_POSITION;
                float2 uv : TEXCOORD0;
            };
            
            sampler2D _MainTex;
            float _HealthAmount;
            float4 _StartColor;
            float4 _EndColor;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            float4 frag (v2f i) : SV_Target
            {
                float4 finalColor;
                // 1 (a)
                if (_HealthAmount == 1) {
                    finalColor = float4(0, 1, 0, 1);
                } else if (_HealthAmount == 0) {
                    finalColor = float4(1, 0, 0, 1);
                } else if (i.uv.x < _HealthAmount) {
                    finalColor = _StartColor;
                } else {
                    finalColor = _EndColor;
                }

                // 1(b)
                float minHealthThreshold = 0.2f, maxHealthThreshold = 0.8f;
                if (_HealthAmount < minHealthThreshold) {
                    finalColor = float4(1, 0, 0, 1);
                } else if (_HealthAmount > maxHealthThreshold) {
                    finalColor = float4(0, 1, 0, 1);
                } else if (i.uv.x < _HealthAmount) {
                    finalColor = _StartColor;
                } else {
                    finalColor = _EndColor;
                }

                return finalColor;

                /* Correct way of solving the assignment
                // 1 (a)

                float tHealthColor = saturate( InverseLerp( 0.2, 0.8, Health) ); // Added in 1 (b)

                float3 healthbarColor = lerp( float3(1,0,0), float3(0,1,0), _Health);
                float3 bgColor = float3(0,0,0);
                float healthbarMask = Health > i.uv.x;

                clip(healthbarMask - 0.5); // Added for 1 (c) - Method 1

                float3 outColor = lerp( bgColor, healthbarColor, healthbarMask );

                return float4( outColor, 0 );

                // 1 (b)
                float InverseLerp( float a, float b, float v ) {
                    return (v-a)/(b-a);
                }

                // 1 (c) - Method 2
                    Tags    { 
                    "RenderType"="Transparent" // Tag to inform the render pipeline of type
                    "Queue" = "Transparent" // Changes the render order
                    }
                    Pass {
                        ZWrite Off
                        Blend SrcAlpha OneMinusSrcAlpha // Alpha Blending

                    frag:
                        float healthbarMask = Health > i.uv.x;
                        float tHealthColor = saturate( InverseLerp( 0.2, 0.8, Health) );
                        float3 healthbarColor = lerp( float3(1,0,0), float3(0,1,0), tHealthColor );
                        return float4( healthbarColor, healthbarMask * 0.5 );
                */
            }
            ENDCG
        }
    }
}
