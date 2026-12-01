Shader "BattleArena/Campaign Atlas Clouds"
{
    Properties
    {
        [PerRendererData] _MainTex ("Cloud sheet", 2D) = "white" {}
        _Reveal ("Revealed islands", 2D) = "black" {}
        _PreviousReveal ("Previously revealed islands", 2D) = "black" {}
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "IgnoreProjector"="True" "RenderType"="Transparent" }
        Cull Off ZWrite Off ZTest [unity_GUIZTestMode]
        Blend SrcAlpha OneMinusSrcAlpha
        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_local _ UNITY_UI_CLIP_RECT
            #pragma multi_compile_local _ CHAPTER_REVEAL
            #include "UnityCG.cginc"
            #include "UnityUI.cginc"
            struct Input { float4 vertex:POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; };
            struct Output { float4 pos:SV_POSITION; float4 color:COLOR; float2 uv:TEXCOORD0; float2 local:TEXCOORD1; };
            sampler2D _MainTex, _Reveal, _PreviousReveal;
            float4 _ChapterLight;
            float4 _ClipRect;
            Output vert(Input v)
            {
                Output o;
                o.pos=UnityObjectToClipPos(v.vertex);
                o.color=v.color; o.uv=v.uv; o.local=v.vertex.xy;
                return o;
            }
            fixed4 frag(Output i):SV_Target
            {
                float2 map=i.uv*float2(10396,720)/1024;
                float2 drift=float2(.0018,.00065)*_Time.y;
                fixed4 nearCloud=tex2D(_MainTex,map+drift);
                fixed4 farCloud=tex2D(_MainTex,map*.74-float2(.37,.64)-drift*.54);
                farCloud.a*=.66;
                fixed alpha=nearCloud.a+farCloud.a*(1-nearCloud.a);
                fixed3 rgb=(nearCloud.rgb*nearCloud.a+farCloud.rgb*farCloud.a*(1-nearCloud.a))/max(alpha,.001);
                float revealed=tex2D(_Reveal,i.uv).r;
                #ifdef CHAPTER_REVEAL
                float previous=tex2D(_PreviousReveal,i.uv).r;
                float zone=saturate(revealed-previous);
                revealed=lerp(previous,revealed,_ChapterLight.x);
                #endif
                alpha*=1-revealed;
                #ifdef CHAPTER_REVEAL
                // The published effect lights the newly exposed mask with moving white noise.
                float2 pixel=i.pos.xy*.01+_ChapterLight.z*float2(.6,-.4);
                float noise=.4+.2*sin(pixel.x+sin(pixel.y*1.4))+.2*cos(pixel.y+cos(pixel.x*1.7));
                float light=saturate(zone*_ChapterLight.y*noise);
                float coverage=light+alpha*(1-light);
                rgb=(light+rgb*alpha*(1-light))/max(coverage,.001);
                alpha=coverage;
                #endif
                #ifdef UNITY_UI_CLIP_RECT
                alpha*=UnityGet2DClipping(i.local,_ClipRect);
                #endif
                return fixed4(rgb,alpha)*i.color;
            }
            ENDCG
        }
    }
}
