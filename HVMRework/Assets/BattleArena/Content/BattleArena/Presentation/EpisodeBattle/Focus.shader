Shader "BattleArena/Episode Focus"
{
    Properties
    {
        [PerRendererData] _MainTex ("Texture", 2D) = "white" {}
        _Strength ("Desaturation", Range(0,1)) = 1
        [Enum(UnityEngine.Rendering.BlendMode)] _DstBlend ("Destination blend", Float) = 10
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" }
        Cull Off ZWrite Off ZTest [unity_GUIZTestMode]
        Blend SrcAlpha [_DstBlend]
        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"
            struct App { float4 vertex:POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            struct Varying { float4 vertex:SV_POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            sampler2D _MainTex;
            float _Strength;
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
                float4 c=tex2D(_MainTex,i.uv)*i.color;
                // During dialogue the web field retains a small amount of colour.
                // The transform was measured against the same forest before and after focus.
                float3 display=c.rgb;
                #ifndef UNITY_COLORSPACE_GAMMA
                    display=LinearToGammaSpace(display);
                #endif
                float luminance=dot(display,float3(.4,.55,.05));
                float3 focused=.10*display+.50*luminance;
                #ifndef UNITY_COLORSPACE_GAMMA
                    focused=GammaToLinearSpace(focused);
                #endif
                c.rgb=lerp(c.rgb,focused,_Strength);
                return c;
            }
            ENDHLSL
        }
    }
}
