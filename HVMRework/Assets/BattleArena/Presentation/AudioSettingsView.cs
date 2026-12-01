using System;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action SettingsRequested;
        public event Action<int,int> AudioChanged;

        public void ShowAudioSettings(int music,int effects)
        {
            Open("AudioSettings");
            TopBar("Настройки", "", true);
            var panel=Box(screen,"AudioPanel",282,205,876,380,Panel).rectTransform;
            Label(panel,"Title","Звук",56,26,700,62,39,Paper,TextAnchor.MiddleLeft,true);
            void Row(string id,string caption,int y,int initial,Action<int> change)
            {
                Label(panel,id+"Caption",caption,56,y,200,58,25,Paper);
                var value=Label(panel,id+"Value",initial+"%",719,y,100,58,25,Gold,TextAnchor.MiddleRight);
                var track=Box(panel,id,265,y+8,437,42,PanelLight);
                track.raycastTarget=true;
                var control=track.gameObject.AddComponent<Slider>();
                var lane=Area(track.rectTransform,"Lane",14,4,409,34);
                var marker=Box(lane,"Handle",0,0,25,34,Gold);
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
