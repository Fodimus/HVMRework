using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Progression;
using BattleArena.Presentation;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        HeroRelicStack choosingRelic;

        void ShowBagRelics(HeroRelicStack selected, string notice = null)
        {
            current = Screen.Bag;
            selectedBagItem = 0;
            choosingRelic = null;
            var p = progress.Profile;
            var rows = p.heroRelics?.Where(r => r != null && r.count > 0)
                .OrderBy(r => r.heroId == 0 ? 0 : r.slot == 0 ? 1 : 2)
                .ThenBy(r => r.Name).ThenBy(r => r.heroId).ThenBy(r => r.slot).ToArray() ?? Array.Empty<HeroRelicStack>();
            var chosen = rows.FirstOrDefault(r => r.SameStack(selected)) ?? rows.FirstOrDefault();
            string HeroName(int id) => fighters.TryGetFighter(id, out var def) ? def.DisplayName : $"Герой {id}";
            var revision = p.heroRelicRevision;
            void Move(int hero)
            {
                try
                {
                    progress.MoveHeroRelic(chosen, hero, revision);
                    ShowBagRelics(chosen.At(hero, 0));
                }
                catch (InvalidOperationException error) { ShowBagRelics(chosen, error.Message); }
            }
            void Choose()
            {
                current=Screen.Bag;
                choosingRelic = chosen;
                var heroes = p.heroes.Where(h => chosen.tag=="any" || fighters.TryGetFighter(h.unitId,out var f) && f.HasTag(chosen.tag))
                    .OrderByDescending(h => h.level).ThenBy(h => h.unitId).ToArray();
                view.HeroRelicBagView.ShowRelicRecipients(chosen, heroes, HeroName, Portrait,
                    p.EquippedRelic,(id,slot)=>p.RelicEquipIssue(chosen,id,slot),(id,slot)=>
                    {
                        if(slot==0){Move(id);return;}
                        ConfirmSocket(chosen,true,Choose,()=>
                        {
                            progress.InstallSocketRelic(chosen,id,slot,revision);
                            ShowBagRelics(chosen.At(id,slot));
                        },error=>ShowBagRelics(chosen,error));
                    },()=>ShowBagRelics(chosen));
            }
            view.HeroRelicBagView.ShowRelicInventory(rows, chosen, row => ShowBagRelics(row), HeroName, Portrait,
                Choose, () =>
                {
                    if(chosen.slot==0) Move(0);
                    else
                    {
                        void Owner() => ShowCollectionHero(chosen.heroId,()=>ShowBagRelics(chosen));
                        Owner();
                        ShowRelicSlot(chosen.heroId,chosen.slot,Owner);
                    }
                }, notice);
        }
        void ConfigureHeroRelics(CollectionDetail detail,HeroProgress hero,Action redraw)
        {
            int id=hero.unitId;
            detail.HeroRelics=Enumerable.Range(0,3).Select(slot=>progress.Profile.EquippedRelic(id,slot)).ToArray();
            detail.SocketQualities=new[]{hero.RelicSocketQuality(1),hero.RelicSocketQuality(2)};
            detail.OpenRelic=slot=>ShowRelicSlot(id,slot,redraw);
        }

        void OpenRelicWindow(Action back)
        {
            RememberWindowOrigin(Screen.RelicWindow,back);
            current=Screen.RelicWindow;
        }

        void ConfirmSocket(HeroRelicStack item,bool installing,Action cancel,Action commit,Action<string> reportError)
        {
            OpenRelicWindow(cancel);
            view.HeroRelicSocketView.ShowSocketConfirm(item,installing,()=>
            {
                windowOrigins.Forget(Screen.RelicWindow);
                try {commit();}
                catch(InvalidOperationException error){reportError(error.Message);}
            },Back);
        }

        void ShowRelicSlot(int heroId,int slot,Action origin,string notice=null)
        {
            var p=progress.Profile;
            var hero=p.Hero(heroId);
            if(hero==null){origin();return;}
            var relic=p.EquippedRelic(heroId,slot);
            long revision=p.heroRelicRevision;
            void Redraw()=>ShowRelicSlot(heroId,slot,origin);
            void Failure(string msg)=>ShowRelicSlot(heroId,slot,origin,msg);
            void Select()
            {
                var stock=(p.heroRelics??new System.Collections.Generic.List<HeroRelicStack>())
                    .Where(r=>r!=null && r.heroId==0 && r.count>0).OrderBy(r=>p.RelicEquipIssue(r,heroId,slot)!=null)
                    .ThenBy(r=>r.Name).ThenBy(r=>r.variantId).ToArray();
                OpenRelicWindow(slot==0 && relic==null ? origin : Redraw);
                view.HeroRelicSocketView.ShowSocketCandidates(fighters.TryGetFighter(heroId,out var fighter)?fighter.DisplayName:"Герой",stock,
                    item=>p.RelicEquipIssue(item,heroId,slot),item=>
                    {
                        if(slot==0)
                        {
                            try {progress.MoveHeroRelic(item,heroId,revision);Redraw();}
                            catch(InvalidOperationException e){Failure(e.Message);}
                        }
                        else ConfirmSocket(item,true,Select,()=>{progress.InstallSocketRelic(item,heroId,slot,revision);Redraw();},Failure);
                    },Back);
            }
            OpenRelicWindow(origin);
            if(slot==0)
            {
                if(relic==null) Select();
                else view.HeroRelicSocketView.ShowPrimaryRelic(relic,()=>
                {
                    try {progress.MoveHeroRelic(relic,0,revision);Back();}
                    catch(InvalidOperationException e){ShowError(e);}
                },Back);
                return;
            }
            var catalog=ItemCatalog.Load();
            var cores=Enumerable.Range(7105,3).Select(id=>
                (catalog.TryGetItem(id,out var core)?core.Name:"Ядро реликвии",p.GetItemCount(id))).ToArray();
            view.HeroRelicSocketView.ShowSocketSetup(slot,hero.RelicSocketQuality(slot),relic,p.relicSocketCoins,cores,Select,
                ()=>ConfirmSocket(relic,false,Redraw,()=>{progress.RemoveSocketRelic(relic,revision);Redraw();},Failure),
                Back,notice);
        }

    }
}
