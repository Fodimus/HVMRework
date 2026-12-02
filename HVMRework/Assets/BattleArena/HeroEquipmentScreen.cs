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
    internal sealed class HeroEquipmentScreen
    {

        readonly CampaignScene core;
        internal HeroEquipmentScreen(CampaignScene core) => this.core = core;
        internal void ShowEquipment(int heroId) => ShowEquipment(heroId,null);
        internal void ShowEquipment(int heroId,string notice)
        {
            var player = core.progress.Profile;
            var hero = player.Hero(heroId);
            if (hero == null) return;
            core.inspectingHero = heroId;
            core.current = CampaignScreen.Equipment;
            var heroes = core.HeroCards.RosterCards(heroId);
            var gear = core.CampaignCollection.ReadEquipment(hero);
            var promotion = core.progress.HeroRankPromotionComponent.GetRankPromotion(heroId);
            string promotionText=promotion.CanPromote ? $"Слияние даст ранг {promotion.NextRank} и израсходует надетый комплект." : promotion.Reason;
            if(promotion.CanPromote && hero.wornEnchantments?.Count>0)
                promotionText=$"Ранг {promotion.NextRank} · Снаряжение сгорит. Возврат пыльцой: {hero.EquipmentEnchantingComponent.PromotionDustPoints()} очк.";
            core.view.EquipmentView.ShowEquipment(heroes, gear,
                hero.rank, notice ?? promotionText, promotion.CanPromote);
        }
        internal void PromoteRank(int expectedRank)
        {
            if(core.current is not (CampaignScreen.Equipment or CampaignScreen.CollectionHero)) return;
            int id=core.current==CampaignScreen.CollectionHero ? core.CampaignCollection.collectionHero : core.inspectingHero;
            try
            {
                int beforePower=(int)Math.Floor(global::BattleArena.Progression.SpaceportNetworkProgress.PortHeroPower(core.progress.Profile,core.progress.Profile.Hero(id)));
                core.progress.HeroRankPromotionComponent.Promote(id,expectedRank);
                core.CampaignWindowNavigation.RememberWindowOrigin(CampaignScreen.RankResult,core.current==CampaignScreen.CollectionHero ? ()=>core.CampaignCollection.ShowCollectionHero(id) : ()=>ShowEquipment(id));
                core.inspectingHero=id;
                core.CampaignRankResult.ShowRankResult(expectedRank,beforePower);
            }
            catch (Exception failure) { core.CampaignFlow.ShowError(failure); }
        }
        internal void Equip(int slot)
        {
            if (core.current != CampaignScreen.Equipment) return;
            try { core.progress.Equip(core.inspectingHero, slot); ShowEquipment(core.inspectingHero); }
            catch (Exception failure) { core.CampaignFlow.ShowError(failure); }
        }
    }
}
