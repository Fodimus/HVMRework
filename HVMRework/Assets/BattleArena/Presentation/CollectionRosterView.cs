using System;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed class CollectionCard
    {
        public int Id, Level, Stars, Threshold;
        public long Stones;
        public string Name;
        public bool Owned, Ready;
        public Texture2D Portrait;
        public EquipmentCell[] Equipment = Array.Empty<EquipmentCell>();
        public RosterGearHint[] Hints = Array.Empty<RosterGearHint>();
        public int GetLevel, ClassType, Rank;
        public bool SkillUpgrade, Notify;
        public bool DropLocked;
        public int Group => !Owned && Ready ? 0 : Owned ? 1 : ClassType==3 ? 2 :
            DropLocked ? int.MaxValue : ClassType==2 ? 3 : 4+Math.Max(0,GetLevel);
    }

    internal sealed class CollectionRosterView
    {

        readonly CampaignView core;
        internal CollectionRosterView(CampaignView core) => this.core = core;
        internal ScrollRect heroRosterScroll;
        internal float rosterPosition = 1;

        public void ResetRosterPosition() => rosterPosition = 1;

        public void ShowCollection(CollectionCard[] cards, int teamLevel, bool hasNotifications,
            string filter, Action<string> chooseFilter)
        {
            core.CollectionHeroTabs.ResetOwnedHeroTabs();
            var panel=core.GameWindowsPart.OpenGameWindow("Collection","Heroes",460,320,()=>core.BackRequested?.Invoke());
            if(teamLevel<CollectionFilterLevel)
                core.FirstEpisodePart.EpisodeModalText(panel,"RosterTitle","Герои",38,4,366,23,16);
            else
                DrawRosterFilters(panel,filter,hasNotifications,chooseFilter);
            bool named=filter.Length>0 && filter!="ready";
            if(named) core.FirstEpisodePart.EpisodeModalText(panel,"FilterName",HeroSkillDetails.TagName(filter),13,31,434,20,12);
            float top=named?51:31;
            var groups=cards.GroupBy(c=>c.Group).ToArray();
            float height=groups.Sum(g=>(g.Key>=2?25:0)+74*((g.Count()+1)/2));
            heroRosterScroll=core.Scroll(panel,"Roster",13,top,441,314-top,height);
            float y=0;
            foreach(var group in groups)
            {
                if(group.Key>=2)
                {
                    string heading=group.Key switch {
                        2=>"Можно встретить в акциях",3=>"Можно найти в Легендарных сундуках",
                        int.MaxValue=>"Доступно в специальном предложении!",
                        _=>$"Можно найти в сундуках арены {group.Key-4} уровня"
                    };
                    core.FirstEpisodePart.EpisodeModalText(heroRosterScroll.content,"Separator"+group.Key,heading,33,y+2,366,22,16,
                        color:group.Key is 2 or 3 ? new Color32(255,217,10,255) : Color.white);
                    y+=25;
                }
                int index=0;
                foreach(var card in group)
                {
                    var tile=CampaignView.Area(heroRosterScroll.content,"Plate"+card.Id,(card.Owned?1:0)+217*(index%2),y-2+74*(index/2),214,76);
                    DrawRosterCard(tile,card);
                    index++;
                }
                y+=74*((index+1)/2);
            }
            if(height>heroRosterScroll.viewport.rect.height)
            {
                float trackHeight=314-top-10;
                var track=CampaignView.Box(panel,"RosterScrollbar",452,top+5,8,trackHeight,Color.clear);
                track.raycastTarget=true;
                var thumb=core.GameWindowsPart.WindowArt(track.rectTransform,"HeroListThumb",1,0,5,25);
                thumb.raycastTarget=true;
                var handle=thumb.rectTransform;
                handle.anchorMin=Vector2.zero;
                handle.anchorMax=Vector2.one;
                handle.pivot=new Vector2(.5f,.5f);
                handle.offsetMin=new Vector2(1,0);
                handle.offsetMax=new Vector2(-2,0);
                var bar=track.gameObject.AddComponent<Scrollbar>();
                bar.handleRect=handle;
                bar.targetGraphic=thumb;
                bar.direction=Scrollbar.Direction.BottomToTop;
                bar.size=Mathf.Clamp((314-top)/height,25/trackHeight,1);
                bar.SetValueWithoutNotify(rosterPosition);
                var scroll=heroRosterScroll;
                scroll.onValueChanged.AddListener(pos=>bar.SetValueWithoutNotify(pos.y));
                bar.onValueChanged.AddListener(value=>scroll.verticalNormalizedPosition=value);
            }
            Canvas.ForceUpdateCanvases();
            heroRosterScroll.verticalNormalizedPosition=rosterPosition;
        }

        // client.config.gui_mechanics_lv_show.view_heroes_tag_filters
        public const int CollectionFilterLevel=15;

        internal void DrawRosterFilters(RectTransform panel,string filter,bool hasNotifications,Action<string> choose)
        {
            for(int i=0;i<CollectionView.CollectionTags.Length;i++)
            {
                if(i==1 && !hasNotifications) continue;
                string tag=CollectionView.CollectionTags[i];
                float x=i==0?8:i==1?54:94+(i-2)*32-(hasNotifications?0:10);
                core.GameWindowsPart.WindowButton(panel,"RosterFilter"+i,i==0?"Все":"",filter==tag?"TabActive":"Tab",
                    x,5,i==0?50:34,27,()=>
                    {
                        if(tag==filter)
                        {
                            string caption=tag==""?"Все":tag=="ready"?"Доступные улучшения":HeroSkillDetails.TagName(tag);
                            core.CollectionOverviewView.HeroOverviewTip(panel,caption,(int)Mathf.Clamp(x-36,7,328),33,115);
                            return;
                        }
                        rosterPosition=1;
                        choose(tag);
                    });
                if(i==1) core.FirstEpisodePart.EpisodeArt(panel,"ProgressDot",x+15,6,11,11);
                if(i>1) core.GameWindowsPart.WindowArt(panel,"Tag_"+tag,x+5,6,24,24);
            }
        }

        internal void DrawRosterCard(RectTransform tile,CollectionCard card)
        {
            core.GameWindowsPart.WindowArt(tile,"RosterPlate",8,9,206,64);
            if(card.Owned)
            {
                core.FirstEpisodePart.EpisodePortraitCell(tile,new EpisodePortrait{Id=card.Id,Level=card.Level,Stars=card.Stars,Image=card.Portrait},8,10,62);
                tile.Find("HeroFrame").GetComponent<RawImage>().color=HeroRankStyle.At(card.Rank).Colour;
                foreach(var slot in card.Equipment)
                {
                    int i=slot.Slot;
                    float x=73+(i%6)*21, y=19+(i%2)*12;
                    var mask=core.FirstEpisodePart.EpisodeArt(tile,"ItemMask",x,y,29,27);
                    mask.gameObject.AddComponent<Mask>().showMaskGraphic=false;
                    var gear=CampaignView.Picture(mask.rectTransform,"Gear"+i,0,0,29,27,slot.Icon,true);
                    if(!slot.Worn) gear.color=new Color(.22f,.22f,.22f);
                    var frame=core.FirstEpisodePart.EpisodeArt(tile,"ItemFrame",x,y,29,27);
                    if(!slot.Worn) frame.color=new Color32(150,150,150,255);
                    var hint=card.Hints[i];
                    if(hint is RosterGearHint.Equip or RosterGearHint.EquipLater)
                        core.GameWindowsPart.WindowArt(tile,"RosterGearPlus",x+8,y+7,12,12).color=hint==RosterGearHint.Equip?
                            new Color32(145,255,28,255):new Color32(255,188,28,255);
                    else if(hint!=RosterGearHint.Worn) core.GameWindowsPart.WindowArt(tile,hint==RosterGearHint.Farm?"RosterSearch2":"RosterSearch0",x+8,y+7,12,12);
                }
            }
            else
            {
                CampaignView.Picture(tile,"Portrait"+card.Id,8,10,62,62,card.Portrait,true).color=new Color32(128,128,128,255);
                core.FirstEpisodePart.EpisodeArt(tile,"HeroFrame",7,9,64,64).color=new Color32(150,150,150,255);
            }
            if(card.Threshold>0) DrawRosterQuanta(tile,card);
            if(card.Notify) core.FirstEpisodePart.EpisodeArt(tile,"ProgressDot",198,14,10,10).name="RosterNotice";
            else if(card.SkillUpgrade) core.GameWindowsPart.WindowArt(tile,"RosterSkillUp",197,13,12,12);
            var nameColour=card.ClassType is 2 or 3 ? new Color32(255,217,10,255) : new Color32(255,255,255,255);
            core.FirstEpisodePart.EpisodeModalText(tile,"HeroName",card.Name,70,1,138,17,11,color:nameColour);
            core.FirstEpisodePart.EpisodeClick(tile,"CollectionHero"+card.Id,0,0,214,74,()=>
            {
                rosterPosition=heroRosterScroll.verticalNormalizedPosition;
                core.CollectionView.CollectionSelected?.Invoke(card.Id);
            });
        }

        internal void DrawRosterQuanta(RectTransform tile,CollectionCard card)
        {
            bool small=card.Owned;
            float x=small?98:87,y=small?58:37,w=small?75:117,h=small?12:16;
            string size=small?"Small":"Large";
            core.GameWindowsPart.WindowArt(tile,"RosterBar"+size,x,y,w,h).color=new Color32(254,113,0,255);
            float fraction=Mathf.Clamp01((float)card.Stones/card.Threshold);
            if(fraction>0)
            {
                var clip=CampaignView.Area(tile,"QuantumProgress",x,y,w*fraction,h);
                clip.gameObject.AddComponent<RectMask2D>();
                core.GameWindowsPart.WindowArt(clip,"RosterFill"+size,0,0,w,h);
            }
            core.FirstEpisodePart.EpisodeModalText(tile,"Quanta",card.Stones+"/"+card.Threshold,x+2,y,w-3,h,small?7:10);
            string sphere=card.ClassType switch {2=>"legend_sphere",3=>"unic_sphere",_=>"sphere"};
            core.GameWindowsPart.WindowArt(tile,"Roster_"+sphere,small?94:77,small?57:35,small?13:20,small?13:20);
        }
    }
}
