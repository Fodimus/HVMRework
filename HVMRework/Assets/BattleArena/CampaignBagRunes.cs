using System;
using System.Linq;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        HeroRuneStack selectedRune;
        bool runeSaleFromTools;

        void ShowBagRunes(string notice=null)
        {
            var rows=progress.LooseRunes();
            selectedRune=rows.FirstOrDefault(r=>selectedRune!=null && r.Matches(selectedRune.group,selectedRune.quality,selectedRune.level))
                ?? rows.FirstOrDefault();
            selectedBagItem=0;
            current=Screen.Bag;
            runeSaleFromTools=false;
            view.BagRunesView.ShowBagRunes(rows,selectedRune,notice,r=>{selectedRune=r;ShowBagRunes();},()=>ShowRuneTools(0),()=>OpenRuneDissolve(false));
        }

        void ShowRuneTools(int page)
        {
            var rows=progress.LooseRunes();
            if(rows.Length==0) {ShowBagRunes();return;}
            selectedRune=rows.FirstOrDefault(r=>selectedRune!=null && r.Matches(selectedRune.group,selectedRune.quality,selectedRune.level))??rows[0];
            current=Screen.ItemSale;
            runeSaleFromTools=false;
            view.BagRunesView.ShowRuneManagement(rows,selectedRune,page,progress.Profile.GetItemCount,
                r=>{selectedRune=r;ShowRuneTools(page);},ShowRuneTools,()=>OpenRuneDissolve(true),()=>ShowBagRunes());
        }

        void OpenRuneDissolve(bool fromTools)
        {
            if(selectedRune==null || selectedRune.level!=1) return;
            var shown=selectedRune;
            long revision=progress.Profile.runeBagRevision;
            current=Screen.ItemSale;
            runeSaleFromTools=fromTools;
            view.BagRunesView.ShowRuneDissolve(shown,quantity=>
            {
                if(current!=Screen.ItemSale) return;
                string message;
                try
                {
                    progress.DissolveLooseRunes(shown,quantity,revision);
                    message="Получено искр: "+quantity;
                }
                catch(InvalidOperationException error){message=error.Message;}
                catch(OverflowException){message="Переполнен запас искр.";}
                ShowBagRunes(message);
            },()=>{if(fromTools) ShowRuneTools(2); else ShowBagRunes();});
        }
    }
}
