using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Ports;
using BattleArena.Progression;
using UnityEngine;
using Zenject;

namespace BattleArena
{
    internal sealed class HeroCards
    {

        readonly CampaignScene core;
        internal HeroCards(CampaignScene core) => this.core = core;
        internal Texture2D Portrait(int id)
        {
            if (!core.portraits.TryGetValue(id, out var portrait))
            {
                portrait = core.fighters.TryGetFighter(id, out var unit) ? unit.LoadPortrait() : null;
                core.portraits[id] = portrait;
            }
            return portrait;
        }
        internal Texture2D ItemIcon(ItemDefinition item)
        {
            if (item == null || string.IsNullOrEmpty(item.Icon)) return null;
            if (item.Category == 4 && BattleArena.Collection.HeroCollectionRules.Load().TryGetBySoulStone(item.Id, out var owner))
                return Portrait(owner.UnitId);
            string path = (item.Category is 14 or 16 ? "BattleArena/Portraits/" : "BattleArena/ItemIcons/") + item.Icon;
            if (!core.itemIcons.TryGetValue(path, out var icon))
            {
                icon = GameAssets.Load<Texture2D>(path);
                core.itemIcons.Add(path, icon);
            }
            return icon;
        }
        internal FighterCard[] RosterCards(int heroId)
        {
            return core.progress.Profile.heroes.Select(h =>
            {
                core.fighters.TryGetFighter(h.unitId, out var fighter);
                return new FighterCard { Id = h.unitId, Name = fighter.DisplayName, Portrait = core.CampaignCollection.OwnedHeroPortrait(h.unitId),StarterCostume=core.CampaignCollection.UsesStarterAppearance(h.unitId),
                    Detail = $"Ур. {h.level}  ·  Ранг {h.rank}", Selected = h.unitId == heroId };
            }).ToArray();
        }
    }
}
