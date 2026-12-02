using System;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class DefeatPart
    {

        readonly CampaignCanvas core;
        internal DefeatPart(CampaignCanvas core) => this.core = core;
        public void ShowEpisodeDefeat(string heading,DefeatSuggestion[] suggestions,Action<DefeatSuggestion> open,Action next)
        {
            var p=core.FirstEpisodePart.EpisodeDialog("Result","DefeatWindow",480,320,false);
            core.FirstEpisodePart.EpisodeArt(p,"DefeatBanner",42,-54,395,160);
            var title=core.FirstEpisodePart.EpisodeModalText(p,"Heading",heading,42,-4,395,60,24,TextAnchor.MiddleCenter,new Color32(218,238,253,255));
            title.GetComponent<UnityEngine.UI.Outline>().effectColor=new Color32(4,48,90,255);
            core.FirstEpisodePart.EpisodeModalText(p,"DefeatAdvice","Битва проиграна, но не война. Вам не хватило совсем чуть-чуть. Для победы вам требуется:",
                80,60,320,40,11);
            for(int i=0;i<suggestions.Length;i++)
            {
                var suggestion=suggestions[i];
                bool active=suggestion.UnitId!=0;
                string caption=suggestion.Action switch
                {
                    DefeatAction.Experience=>"Повышайте уровень героев",
                    DefeatAction.Evolution=>"Собирайте кванты героя и улучшайте его",
                    DefeatAction.Skills=>"Улучшайте способности героев",
                    DefeatAction.Equipment=>"Экипируйте героев снаряжением для увеличения силы",
                    _=>"Зачаруйте снаряжение для улучшения параметров предметов"
                };
                float top=110+i*30;
                var face=core.FirstEpisodePart.EpisodeArt(p,active?"DefeatArrow_normal":"DefeatArrow_disabled",27,top+2,25,26);
                core.FirstEpisodePart.EpisodeModalText(p,"AdviceLabel"+i,caption,77,top,378,30,11,TextAnchor.MiddleLeft,
                    active?Color.white:new Color32(148,163,171,255));
                core.FirstEpisodePart.EpisodeClick(p,"Defeat"+suggestion.Action,27,top,428,30,()=>open(suggestion),active,face);
            }
            var button=core.FirstEpisodePart.EpisodeArt(p,"GoldButton",347,279,118,28);
            core.FirstEpisodePart.EpisodeModalText(p,"NextLabel","Далее",347,279,118,28,11);
            core.FirstEpisodePart.EpisodeClick(p,"Next",347,279,118,28,next,face:button);
        }
    }
}
