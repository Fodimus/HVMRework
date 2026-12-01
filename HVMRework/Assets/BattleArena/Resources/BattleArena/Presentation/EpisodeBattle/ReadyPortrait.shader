Shader "BattleArena/Episode Ready Portrait"
{
    Properties
    {
        [PerRendererData] _MainTex ("Published highlight gradient", 2D) = "white" {}
        _FrameMask ("Published portrait highlight mask", 2D) = "white" {}
        _ReadySince ("Readiness start time", Float) = 0
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" }
        Cull Off ZWrite Off ZTest [unity_GUIZTestMode]
        Blend SrcAlpha One
        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            struct App { float4 vertex:POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            struct Varying { float4 vertex:SV_POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            sampler2D _MainTex, _FrameMask;
            float _ReadySince;
            Varying vert(App v)
            {
                Varying o;
                o.vertex=UnityObjectToClipPos(v.vertex);
                o.color=v.color;
                o.uv=v.uv;
                return o;
            }
            float4 frag(Varying i):SV_Target
            {
                float age=max(0,_Time.y-_ReadySince);
                float2 uv=i.uv;
                float sweep=tex2D(_MainTex,float2(.5,frac(uv.y+.16*uv.x-age/.91))).a;
                float frame=tex2D(_FrameMask,uv).a;
                // On first readiness the light briefly crosses the face, then travels around its edge.
                float flash=smoothstep(0,.22,age)*(1-smoothstep(.25,.82,age));
                float light=frame*(.54+.74*sweep)+flash*(.35+.65*sweep);
                float3 golden=lerp(float3(1,.86,.21),float3(1,.98,.72),sweep*frame);
                return float4(golden*i.color.rgb,saturate(light)*i.color.a);
            }
            ENDHLSL
        }
    }
}
