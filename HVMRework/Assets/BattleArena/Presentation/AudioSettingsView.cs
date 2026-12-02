using System;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class AudioSettingsView
    {

        readonly CampaignView core;
        internal AudioSettingsView(CampaignView core) => this.core = core;
        public  Action SettingsRequested;
        public event Action<int,int> AudioChanged;

        public void ShowAudioSettings(int music,int effects)
        {
            core.Open("AudioSettings");
            core.TopBar("Настройки", "", true);
            var panel=CampaignView.Box(core.screen,"AudioPanel",282,205,876,380,CampaignView.Panel).rectTransform;
            core.Label(panel,"Title","Звук",56,26,700,62,39,CampaignView.Paper,TextAnchor.MiddleLeft,true);
            void Row(string id,string caption,int y,int initial,Action<int> change)
            {
                core.Label(panel,id+"Caption",caption,56,y,200,58,25,CampaignView.Paper);
                var value=core.Label(panel,id+"Value",initial+"%",719,y,100,58,25,CampaignView.Gold,TextAnchor.MiddleRight);
                var track=CampaignView.Box(panel,id,265,y+8,437,42,CampaignView.PanelLight);
                track.raycastTarget=true;
                var control=track.gameObject.AddComponent<Slider>();
                var lane=CampaignView.Area(track.rectTransform,"Lane",14,4,409,34);
                var marker=CampaignView.Box(lane,"Handle",0,0,25,34,CampaignView.Gold);
                marker.raycastTarget=true;
                marker.rectTransform.pivot=new Vector2(.5f,.5f);
                marker.rectTransform.sizeDelta=new Vector2(25,0);
                control.handleRect=marker.rectTransform;
                control.targetGraphic=marker;
                control.minValue=0;
                control.maxValue=100;
                control.wholeNumbers=true;
                control.SetValueWithoutNotify(initial);
                control.onValueChanged.AddListener(v=>
                {
                    int level=Mathf.RoundToInt(v);
                    value.text=level+"%";
                    change(level);
                    AudioChanged?.Invoke(music,effects);
                });
            }
            Row("MusicVolume","Музыка",123,music,v=>music=v);
            Row("EffectsVolume","Эффекты",230,effects,v=>effects=v);
        }
    }
}
