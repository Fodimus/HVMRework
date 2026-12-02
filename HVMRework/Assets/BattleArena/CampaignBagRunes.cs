using System;
using System.Linq;
using BattleArena.Progression;

namespace BattleArena
{
    internal sealed class CampaignBagRunes
    {

        readonly CampaignGame core;
        internal CampaignBagRunes(CampaignGame core) => this.core = core;
        internal HeroRuneStack selectedRune;
        internal bool runeSaleFromTools;

        internal void ShowBagRunes(string notice=null)
        {
            var rows=core.progress.HeroRunes.LooseRunes();
            selectedRune=rows.FirstOrDefault(r=>selectedRune!=null && r.Matches(selectedRune.group,selectedRune.quality,selectedRune.level))
                ?? rows.FirstOrDefault();
            core.CampaignBag.selectedBagItem=0;
            core.current=CampaignGameScreen.Bag;
            runeSaleFromTools=false;
            core.view.BagRunesView.ShowBagRunes(rows,selectedRune,notice,r=>{selectedRune=r;ShowBagRunes();},()=>ShowRuneTools(0),()=>OpenRuneDissolve(false));
        }

        internal void ShowRuneTools(int page)
        {
            var rows=core.progress.HeroRunes.LooseRunes();
            if(rows.Length==0) {ShowBagRunes();return;}
            selectedRune=rows.FirstOrDefault(r=>selectedRune!=null && r.Matches(selectedRune.group,selectedRune.quality,selectedRune.level))??rows[0];
            core.current=CampaignGameScreen.ItemSale;
            runeSaleFromTools=false;
            core.view.BagRunesView.ShowRuneManagement(rows,selectedRune,page,core.progress.Profile.GetItemCount,
                r=>{selectedRune=r;ShowRuneTools(page);},ShowRuneTools,()=>OpenRuneDissolve(true),()=>ShowBagRunes());
        }

        internal void OpenRuneDissolve(bool fromTools)
        {
            if(selectedRune==null || selectedRune.level!=1) return;
            var shown=selectedRune;
            long revision=core.progress.Profile.runeBagRevision;
            core.current=CampaignGameScreen.ItemSale;
            runeSaleFromTools=fromTools;
            core.view.BagRunesView.ShowRuneDissolve(shown,quantity=>
            {
                if(core.current!=CampaignGameScreen.ItemSale) return;
                string message;
                try
                {
                    core.progress.HeroRunes.DissolveLooseRunes(shown,quantity,revision);
                    message="Получено искр: "+quantity;
                }
                catch(InvalidOperationException error){message=error.Message;}
                catch(OverflowException){message="Переполнен запас искр.";}
                ShowBagRunes(message);
            },()=>{if(fromTools) ShowRuneTools(2); else ShowBagRunes();});
        }
    }
}
