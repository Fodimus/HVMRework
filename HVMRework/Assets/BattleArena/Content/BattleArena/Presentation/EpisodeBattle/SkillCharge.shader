Shader "BattleArena/Episode Skill Charge"
{
    Properties
    {
        [PerRendererData] _MainTex ("Ability icon", 2D) = "white" {}
        _Charge ("Energy fraction", Range(0,1)) = 0
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" }
        Cull Off ZWrite Off ZTest [unity_GUIZTestMode]
        Blend SrcAlpha OneMinusSrcAlpha
        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            struct App { float4 vertex:POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            struct Varying { float4 vertex:SV_POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            sampler2D _MainTex;
            float _Charge;
            Varying vert(App v)
            {
                Varying o;
                o.vertex=UnityObjectToClipPos(v.vertex);
                o.color=v.color;
                o.uv=v.uv;
                return o;
            }
            float RayDistance(float2 p,float2 direction)
            {
                return length(p-direction*max(0,dot(p,direction)));
            }
            float4 frag(Varying i):SV_Target
            {
                float4 icon=tex2D(_MainTex,i.uv);
                float2 p=i.uv-float2(.5,.52);
                float turn=frac(atan2(p.x,p.y)/6.28318531+1);
                float lit=(_Charge>=1 || (_Charge>0 && turn<_Charge)) ? 1 : 0;
                // MyGUI draws the untouched portion using the #555555 tint of battle_hero.layout.
                float3 shade=float3(.333,.333,.333);
                #ifndef UNITY_COLORSPACE_GAMMA
                shade=GammaToLinearSpace(shade);
                #endif
                float3 color=icon.rgb*lerp(shade,float3(1,1,1),lit);
                if(lit>0)
                {
                    float2 margin=float2(.033,0);
                    float inner=min(min(tex2D(_MainTex,i.uv+margin.xy).a,tex2D(_MainTex,i.uv-margin.xy).a),
                                    min(tex2D(_MainTex,i.uv+margin.yx).a,tex2D(_MainTex,i.uv-margin.yx).a));
                    float edge=1-inner;
                    if(_Charge<1)
                    {
                        float angle=_Charge*6.28318531;
                        float distance=min(RayDistance(p,float2(0,1)),RayDistance(p,float2(sin(angle),cos(angle))));
                        edge=max(edge,1-smoothstep(.009,.03,distance));
                    }
                    color=lerp(color,float3(1,.85,.015),edge);
                }
                return float4(color*i.color.rgb,icon.a*i.color.a);
            }
            ENDHLSL
        }
    }
}
