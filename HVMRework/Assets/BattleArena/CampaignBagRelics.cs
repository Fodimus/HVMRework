using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Progression;
using BattleArena.Presentation;

namespace BattleArena
{
    internal sealed class CampaignBagRelics
    {

        readonly CampaignScene core;
        internal CampaignBagRelics(CampaignScene core) => this.core = core;
        internal HeroRelicStack choosingRelic;

        internal void ShowBagRelics(HeroRelicStack selected, string notice = null)
        {
            core.current = CampaignScreen.Bag;
            core.CampaignBag.selectedBagItem = 0;
            choosingRelic = null;
            var p = core.progress.Profile;
            var rows = p.heroRelics?.Where(r => r != null && r.count > 0)
                .OrderBy(r => r.heroId == 0 ? 0 : r.slot == 0 ? 1 : 2)
                .ThenBy(r => r.Name).ThenBy(r => r.heroId).ThenBy(r => r.slot).ToArray() ?? Array.Empty<HeroRelicStack>();
            var chosen = rows.FirstOrDefault(r => r.SameStack(selected)) ?? rows.FirstOrDefault();
            string HeroName(int id) => core.fighters.TryGetFighter(id, out var def) ? def.DisplayName : $"Герой {id}";
            var revision = p.heroRelicRevision;
            void Move(int hero)
            {
                try
                {
                    core.progress.HeroRelicProgress.MoveHeroRelic(chosen, hero, revision);
                    ShowBagRelics(chosen.At(hero, 0));
                }
                catch (InvalidOperationException error) { ShowBagRelics(chosen, error.Message); }
            }
            void Choose()
            {
                core.current=CampaignScreen.Bag;
                choosingRelic = chosen;
                var heroes = p.heroes.Where(h => chosen.tag=="any" || core.fighters.TryGetFighter(h.unitId,out var f) && f.HasTag(chosen.tag))
                    .OrderByDescending(h => h.level).ThenBy(h => h.unitId).ToArray();
                core.view.HeroRelicBagView.ShowRelicRecipients(chosen, heroes, HeroName, core.HeroCards.Portrait,
                    p.HeroRelicProgressComponent.EquippedRelic,(id,slot)=>p.HeroRelicProgressComponent.RelicEquipIssue(chosen,id,slot),(id,slot)=>
                    {
                        if(slot==0){Move(id);return;}
                        ConfirmSocket(chosen,true,Choose,()=>
                        {
                            core.progress.HeroRelicProgress.InstallSocketRelic(chosen,id,slot,revision);
                            ShowBagRelics(chosen.At(id,slot));
                        },error=>ShowBagRelics(chosen,error));
                    },()=>ShowBagRelics(chosen));
            }
            core.view.HeroRelicBagView.ShowRelicInventory(rows, chosen, row => ShowBagRelics(row), HeroName, core.HeroCards.Portrait,
                Choose, () =>
                {
                    if(chosen.slot==0) Move(0);
                    else
                    {
                        void Owner() => core.CampaignCollection.ShowCollectionHero(chosen.heroId,()=>ShowBagRelics(chosen));
                        Owner();
                        ShowRelicSlot(chosen.heroId,chosen.slot,Owner);
                    }
                }, notice);
        }
        internal void ConfigureHeroRelics(CollectionDetail detail,HeroProgress hero,Action redraw)
        {
            int id=hero.unitId;
            detail.HeroRelics=Enumerable.Range(0,3).Select(slot=>core.progress.Profile.HeroRelicProgressComponent.EquippedRelic(id,slot)).ToArray();
            detail.SocketQualities=new[]{hero.HeroProgressHeroRelicProgress.RelicSocketQuality(1),hero.HeroProgressHeroRelicProgress.RelicSocketQuality(2)};
            detail.OpenRelic=slot=>ShowRelicSlot(id,slot,redraw);
        }

        internal void OpenRelicWindow(Action back)
        {
            core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.RelicWindow,back);
            core.current=CampaignScreen.RelicWindow;
        }

        internal void ConfirmSocket(HeroRelicStack item,bool installing,Action cancel,Action commit,Action<string> reportError)
        {
            OpenRelicWindow(cancel);
            core.view.HeroRelicSocketView.ShowSocketConfirm(item,installing,()=>
            {
                core.CampaignWindowNavigation.windowOrigins.Forget(CampaignScreen.RelicWindow);
                try {commit();}
                catch(InvalidOperationException error){reportError(error.Message);}
            },core.CampaignFlow.Back);
        }

        internal void ShowRelicSlot(int heroId,int slot,Action origin,string notice=null)
        {
            var p=core.progress.Profile;
            var hero=p.Hero(heroId);
            if(hero==null){origin();return;}
            var relic=p.HeroRelicProgressComponent.EquippedRelic(heroId,slot);
            long revision=p.heroRelicRevision;
            void Redraw()=>ShowRelicSlot(heroId,slot,origin);
            void Failure(string msg)=>ShowRelicSlot(heroId,slot,origin,msg);
            void Select()
            {
                var stock=(p.heroRelics??new System.Collections.Generic.List<HeroRelicStack>())
                    .Where(r=>r!=null && r.heroId==0 && r.count>0).OrderBy(r=>p.HeroRelicProgressComponent.RelicEquipIssue(r,heroId,slot)!=null)
                    .ThenBy(r=>r.Name).ThenBy(r=>r.variantId).ToArray();
                OpenRelicWindow(slot==0 && relic==null ? origin : Redraw);
                core.view.HeroRelicSocketView.ShowSocketCandidates(core.fighters.TryGetFighter(heroId,out var fighter)?fighter.DisplayName:"Герой",stock,
                    item=>p.HeroRelicProgressComponent.RelicEquipIssue(item,heroId,slot),item=>
                    {
                        if(slot==0)
                        {
                            try {core.progress.HeroRelicProgress.MoveHeroRelic(item,heroId,revision);Redraw();}
                            catch(InvalidOperationException e){Failure(e.Message);}
                        }
                        else ConfirmSocket(item,true,Select,()=>{core.progress.HeroRelicProgress.InstallSocketRelic(item,heroId,slot,revision);Redraw();},Failure);
                    },core.CampaignFlow.Back);
            }
            OpenRelicWindow(origin);
            if(slot==0)
            {
                if(relic==null) Select();
                else core.view.HeroRelicSocketView.ShowPrimaryRelic(relic,()=>
                {
                    try {core.progress.HeroRelicProgress.MoveHeroRelic(relic,0,revision);core.CampaignFlow.Back();}
                    catch(InvalidOperationException e){core.CampaignFlow.ShowError(e);}
                },core.CampaignFlow.Back);
                return;
            }
            var catalog=ItemCatalog.Load();
            var cores=Enumerable.Range(7105,3).Select(id=>
                (catalog.TryGetItem(id,out var core)?core.Name:"Ядро реликвии",p.GetItemCount(id))).ToArray();
            core.view.HeroRelicSocketView.ShowSocketSetup(slot,hero.HeroProgressHeroRelicProgress.RelicSocketQuality(slot),relic,p.relicSocketCoins,cores,Select,
                ()=>ConfirmSocket(relic,false,Redraw,()=>{core.progress.HeroRelicProgress.RemoveSocketRelic(relic,revision);Redraw();},Failure),
                core.CampaignFlow.Back,notice);
        }

    }
}
