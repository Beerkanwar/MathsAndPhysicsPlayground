#include "UnityCG.cginc"
#include "Lighting.cginc"
#include "AutoLight.cginc"

struct appdata
{
    float4 vertex : POSITION;
    float3 normal : NORMAL;
    float2 uv : TEXCOORD0;
};

struct v2f
{
    float4 vertex : SV_POSITION;
    float2 uv : TEXCOORD0;
    float3 normal : TEXCOORD1;
    float3 wPos : TEXCOORD2;
    LIGHTING_COORDS(3, 4)
};

sampler2D _MainTex;
float4 _MainTex_ST;
float _Gloss;
float4 _Color;

v2f vert (appdata v)
{
    v2f o;
    o.vertex = UnityObjectToClipPos(v.vertex);
    o.uv = TRANSFORM_TEX(v.uv, _MainTex);
    o.normal = UnityObjectToWorldNormal(v.normal);
    o.wPos = mul(unity_ObjectToWorld, v.vertex);
    TRANSFER_VERTEX_TO_FRAGMENT(o);
    return o;
}

float4 frag (v2f i) : SV_Target
{
                // Diffused Lighting
    float3 N = normalize(i.normal);
    float3 L = normalize(UnityWorldSpaceLightDir(i.wPos));
    float attenuation = LIGHT_ATTENUATION(i);
    float3 lambert = saturate(dot(N, L)); 

                // return float4(L, 1);
    float3 diffuseLight = (lambert * attenuation) * _LightColor0.xyz;
                // return float4(diffuseLight, 1);

                // Specular Lighting
    float3 V = normalize(_WorldSpaceCameraPos - i.wPos);
                // float3 R = reflect(-L, N);
    float3 H = normalize(L + V);
                // float3 specularLight = saturate(dot(V, R)); // Phong

    float specularExponent = exp2(_Gloss * 6) + 2;
    float3 specularLight = saturate(dot(H, N)) * (lambert > 0); // Blinn-Phong

    specularLight = pow(specularLight, specularExponent) * _Gloss * attenuation;
    specularLight *= _LightColor0.xyz;
                // return float4(specularLight, 1);

    float fresnel = (1 - dot(V, N)) * (cos(_Time.y * 4) * 0.5 + 0.5) * 0;
                // float fresnel = step(0.7, 1 - dot(V, N));
                // return fresnel;

    return float4(diffuseLight * _Color + specularLight + fresnel, 1);
}