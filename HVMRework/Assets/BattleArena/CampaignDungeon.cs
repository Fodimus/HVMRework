using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Dungeon;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Ports;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignDungeon
    {

        readonly CampaignGame core;
        internal CampaignDungeon(CampaignGame core) => this.core = core;
        internal int dungeonMilestonePage;
        internal bool dungeonResetOpen;
        internal DungeonBattleResult dungeonResult;

        internal void BindDungeon()
        {
            core.view.DungeonLeaderboardView.DungeonLeadersRequested+=core.CampaignDungeonLeaderboard.OpenDungeonLeaders;
            core.view.DungeonLeaderboardView.DungeonLeadersRefresh+=()=>core.CampaignDungeonLeaderboard.LoadDungeonLeaders().Forget();
            core.view.DungeonLeaderboardView.DungeonGuestRequested+=name=>core.CampaignDungeonLeaderboard.LoadDungeonLeaders(name).Forget();
            core.view.DungeonView.DungeonGateRequested+=ShowDungeonGate;
            core.view.DungeonView.DungeonSquadRequested+=ShowDungeonSquad;
            core.view.DungeonView.DungeonMarketRequested+=core.DungeonMarketScreen.OpenDungeonMarket;
            core.view.DungeonView.DungeonChestsRequested+=()=>ShowDungeonChests("");
            core.view.DungeonView.DungeonResultAccepted+=ReturnFromDungeonResult;
            core.view.DungeonView.DungeonChestRequested+=OpenDungeonChest;
            core.view.DungeonView.DungeonAdvanceRequested+=AdvanceDungeonFloor;
            core.view.DungeonView.DungeonMilestoneRequested+=ClaimDungeonFloorMilestone;
            core.view.DungeonView.DungeonMilestonePageRequested+=page=>{ dungeonMilestonePage=page; DrawDungeonHub(""); };
            core.view.DungeonView.DungeonResetRequested+=ShowDungeonReset;
            core.view.DungeonView.DungeonResetCancelled+=ShowDungeonSquad;
            core.view.DungeonView.DungeonResetAccepted+=ResetDungeonTeam;
        }

        internal string DungeonWalletText() => $"Энергия {core.progress.Profile.energy:N0}    Кристаллы {core.progress.Profile.gems:N0}";

        internal void ShowDungeon()
        {
            dungeonMilestonePage=Math.Max(0,(core.progress.Profile.DungeonProgressComponent.DungeonFloorNumber-1)/3);
            DrawDungeonHub("");
        }

        internal void DrawDungeonHub(string notice)
        {
            core.current=CampaignGameScreen.Dungeon;
            dungeonResetOpen=false;
            var p=core.progress.Profile;
            var catalog=DungeonCatalog.Load();
            var milestones=new List<DungeonMilestoneCard>();
            foreach (int n in catalog.MilestoneFloors)
            {
                if (!catalog.TryGetMilestone(n,out var rewards) || rewards.Length==0) continue;
                milestones.Add(new DungeonMilestoneCard {Floor=n,
                    Rewards=string.Join(", ",rewards.Select(DungeonRewardLabel)),
                    Icon=DungeonRewardIcon(rewards[0]),Ready=n<=p.DungeonProgressComponent.DungeonClearedThrough,Claimed=p.DungeonProgressComponent.DungeonMilestoneClaimed(n)});
            }
            int pages=(milestones.Count+2)/3;
            dungeonMilestonePage=Mathf.Clamp(dungeonMilestonePage,0,Math.Max(0,pages-1));
            core.view.DungeonView.ShowDungeonHub(DungeonWalletText(),p.dungeonCoins,p.DungeonProgressComponent.DungeonFloorNumber,
                catalog.TryGetFloor(p.DungeonProgressComponent.DungeonFloorNumber,out _),p.dungeon?.floorCleared==true,p.teamLevel>=catalog.RequiredTeamLevel,
                catalog.RequiredTeamLevel,milestones.Skip(dungeonMilestonePage*3).Take(3).ToArray(),dungeonMilestonePage,pages,notice,
                p.DungeonProgressComponent.DungeonSelectedTeam.Select(core.Portrait).ToArray());
        }

        internal 
        static string DungeonRewardLabel(DungeonReward reward)
        {
            if (!string.IsNullOrEmpty(reward.ObservedName))
                return reward.Amount>1 ? $"{reward.ObservedName} ×{reward.Amount:N0}" : reward.ObservedName;
            if (reward.RandomHeroQuantum) return $"Случайный квант героя ×{reward.Amount:N0}";
            switch(reward.Type)
            {
                case 1: return (ItemCatalog.Load().TryGetItem(reward.ItemId,out var item)?item.Name:$"Предмет №{reward.ItemId}")+
                    $" ×{reward.Amount:N0}";
                case 9: return $"Энергия ×{reward.Amount:N0}";
                case 21: return $"Монеты Подземелья ×{reward.Amount:N0}";
                default: throw new InvalidOperationException($"Неизвестная награда Подземелья №{reward.Type}.");
            }
        }

        internal Texture2D DungeonRewardIcon(DungeonReward reward)
        {
            if (reward.Type==1 && ItemCatalog.Load().TryGetItem(reward.ItemId,out var item)) return core.ItemIcon(item);
            if (reward.Type==9) return GameAssets.Load<Texture2D>("BattleArena/Presentation/Interface/LoginEnergy");
            if (reward.Type==21) return GameAssets.Load<Texture2D>("BattleArena/Presentation/Dungeon/Coin");
            return null;
        }

        internal Texture2D DungeonGatePortrait(string key,FighterDefinition fighter)
        {
            if (!string.IsNullOrEmpty(key) && key!=fighter.SourceKey)
            {
                var texture=GameAssets.Load<Texture2D>("BattleArena/Presentation/Dungeon/"+key);
                if (texture) return texture;
            }
            return core.Portrait(fighter.UnitId);
        }

        internal void ShowDungeonGate()
        {
            var p=core.progress.Profile;
            var catalog=DungeonCatalog.Load();
            if (p.teamLevel<catalog.RequiredTeamLevel || !catalog.TryGetFloor(p.DungeonProgressComponent.DungeonFloorNumber,out var floor) ||
                p.dungeon?.floorCleared==true) { ShowDungeon(); return; }
            var entries=floor.Stage.Waves[0].Enemies;
            var used=new bool[entries.Length];
            var cards=new List<DungeonEnemyCard>();
            for(int position=0;position<floor.GateUnits.Length;position++)
            {
                int id=floor.GateUnits[position];
                int index=0;
                while (index<entries.Length && (used[index] || entries[index].UnitId!=id)) index++;
                if (index==entries.Length || !core.fighters.TryGetFighter(id,out var fighter))
                    throw new InvalidOperationException($"Участник №{id} отсутствует в составе этажа {floor.Number}.");
                used[index]=true;
                var enemy=entries[index];
                float fraction=1;
                var ledger=p.dungeon;
                if (ledger?.enemyHealth?.Length>index && ledger.enemyMaxHealth?.Length>index && ledger.enemyMaxHealth[index]>0)
                    fraction=ledger.enemyHealth[index]/ledger.enemyMaxHealth[index];
                cards.Add(new DungeonEnemyCard {Name=fighter.DisplayName,Level=enemy.Level,Stars=enemy.Stars,
                    HealthFraction=fraction,Portrait=DungeonGatePortrait(floor.GatePortraits[position],fighter)});
            }
            core.current=CampaignGameScreen.DungeonGate;
            core.view.DungeonView.ShowDungeonGate(DungeonWalletText(),p.dungeonCoins,floor.Number,floor.EnergyCost,floor.VictoryCoins,
                cards.ToArray(),p.energy>=floor.EnergyCost);
        }

        internal void ShowDungeonSquad()
        {
            var p=core.progress.Profile;
            var catalog=DungeonCatalog.Load();
            if (p.teamLevel<catalog.RequiredTeamLevel || p.dungeon?.floorCleared==true ||
                !catalog.TryGetFloor(p.DungeonProgressComponent.DungeonFloorNumber,out var floor)) { ShowDungeon(); return; }
            core.current=CampaignGameScreen.DungeonSquad;
            dungeonResetOpen=false;
            core.stage=floor.Stage;
            var team=p.DungeonProgressComponent.DungeonSelectedTeam;
            var cards=core.SquadCards(p);
            foreach(var hero in cards) hero.Selected=Array.IndexOf(team,hero.Id)>=0;
            var hp=cards.Select(h=>p.DungeonProgressComponent.DungeonHeroHealthFraction(h.Id)).ToArray();
            var mp=cards.Select(h=>p.DungeonProgressComponent.DungeonHeroEnergy(h.Id)).ToArray();
            bool hasLosses=p.dungeon?.enemyHealth?.Length>0 || hp.Any(h=>h<1) || mp.Any(e=>e>0);
            core.view.DungeonView.ShowDungeonRoster(DungeonWalletText(),floor.Number,cards,hp,mp,floor.EnergyCost,
                team.Length>0 && p.energy>=floor.EnergyCost,hasLosses);
        }

        internal void ToggleDungeonHero(int id)
        {
            var p=core.progress.Profile;
            if (core.current!=CampaignGameScreen.DungeonSquad || dungeonResetOpen || p.DungeonProgressComponent.DungeonHeroHealthFraction(id)<=0) return;
            var team=p.DungeonProgressComponent.DungeonSelectedTeam.ToList();
            if (!team.Remove(id))
            {
                if (team.Count>=5) return;
                team.Add(id);
            }
            try { core.progress.DungeonProgress.SelectDungeonTeam(team); ShowDungeonSquad(); }
            catch (InvalidOperationException error) { DrawDungeonHub(error.Message); }
        }

        internal void ShowDungeonReset()
        {
            if (core.current!=CampaignGameScreen.DungeonSquad || dungeonResetOpen) return;
            var p=core.progress.Profile;
            dungeonResetOpen=true;
            int price=core.progress.DungeonProgress.DungeonResetCost;
            core.view.DungeonView.ShowDungeonResetPrompt(DungeonWalletText(),p.DungeonProgressComponent.DungeonFloorNumber,p.DungeonProgressComponent.DungeonRevision,
                price,p.gems>=price,core.progress.DungeonProgress.DungeonNextFreeResetUnix);
        }

        internal void ResetDungeonTeam(int floor,int revision,int price)
        {
            if (core.current!=CampaignGameScreen.DungeonSquad || !dungeonResetOpen) return;
            try { core.progress.DungeonProgress.ResetDungeonFloor(floor,revision,price); ShowDungeonSquad(); }
            catch (InvalidOperationException error) { DrawDungeonHub(error.Message); }
        }

        internal void ResumeDungeon()
        {
            int floor=core.progress.Profile.attempt.stageId;
            if (!DungeonCatalog.Load().TryGetBattle(floor,out core.stage))
                throw new InvalidOperationException("Не найден сохранённый этаж Подземелья.");
            core.current=CampaignGameScreen.DungeonSquad;
            core.StartBattle();
        }

        internal void ConcludeDungeon(bool won)
        {
            var ticket=core.progress.Profile.attempt;
            var defenders=core.stage.Waves.SelectMany(w=>w.Enemies)
                .Select(e=>core.battle.Enemies.First(f=>!f.IsSummon && f.Slot==e.Slot && f.UnitId==e.UnitId)).ToArray();
            var allies=ticket.team.Select(id=>core.battle.Heroes.First(f=>!f.IsSummon && f.UnitId==id)).ToArray();
            dungeonResult=core.progress.DungeonProgress.FinishDungeon(ticket.stageId,core.attemptToken,won,
                defenders.Select(f=>f.Health).ToArray(),defenders.Select(f=>f.MaxHealth).ToArray(),
                allies.Select(f=>f.Health).ToArray(),allies.Select(f=>f.MaxHealth).ToArray(),allies.Select(f=>f.Energy).ToArray());
            if (won && core.CampaignArena.OnlineClient.HasIdentity) core.CampaignDungeonLeaderboard.PublishDungeonVictory().Forget();
            core.current=CampaignGameScreen.DungeonResult;
            if (won && core.rewardSound) core.sound.PlayOneShot(core.rewardSound,.5f);
            core.view.DungeonView.ShowDungeonBattleResult(DungeonWalletText(),dungeonResult.floor,dungeonResult.victory,dungeonResult.damage,
                dungeonResult.progress,dungeonResult.coins,dungeonResult.teamExperience,dungeonResult.returnedEnergy);
        }

        internal void ReturnFromDungeonResult()
        {
            if (core.current!=CampaignGameScreen.DungeonResult) return;
            if (core.progress.Profile.dungeon?.floorCleared==true) ShowDungeonChests("");
            else ShowDungeonGate();
        }

        internal void ShowDungeonChests(string notice)
        {
            var p=core.progress.Profile;
            var ledger=p.dungeon;
            var catalog=DungeonCatalog.Load();
            if (ledger?.floorCleared!=true || !catalog.TryGetFloor(p.DungeonProgressComponent.DungeonFloorNumber,out var floor)) { ShowDungeon(); return; }
            int opened=ledger.OpenedChestCount;
            int nextPrice=opened<floor.ChestPrices.Length?floor.ChestPrices[opened]:-1;
            var cards=new DungeonChestCard[3];
            for(int i=0;i<cards.Length;i++)
            {
                bool known=(ledger.openedChests & (1<<i))!=0;
                cards[i]=new DungeonChestCard {Opened=known,Price=nextPrice,Affordable=nextPrice>=0 && p.gems>=nextPrice};
                if (!known) continue;
                var reward=ledger.chestRewards[i];
                cards[i].Reward=DungeonRewardLabel(reward);
                cards[i].Icon=DungeonRewardIcon(reward);
            }
            core.current=CampaignGameScreen.DungeonChests;
            string pool=string.Join("   ·   ",floor.ChestPool.Select(DungeonRewardLabel).Distinct());
            core.view.DungeonView.ShowDungeonChestRoom(DungeonWalletText(),p.dungeonCoins,floor.Number,cards,opened,
                catalog.TryGetFloor(floor.Number+1,out _),pool,notice);
        }

        internal void OpenDungeonChest(int floor,int index,int opened)
        {
            if (core.current!=CampaignGameScreen.DungeonChests) return;
            try { var reward=core.progress.DungeonProgress.OpenDungeonChest(floor,index,opened); ShowDungeonChests("Получено · "+DungeonRewardLabel(reward)); }
            catch (InvalidOperationException error) { ShowDungeonChests(error.Message); }
        }

        internal void AdvanceDungeonFloor(int floor)
        {
            if (core.current!=CampaignGameScreen.DungeonChests) return;
            try { core.progress.DungeonProgress.AdvanceDungeon(floor); dungeonMilestonePage=Math.Max(0,(floor-1)/3); DrawDungeonHub(""); }
            catch (InvalidOperationException error) { ShowDungeonChests(error.Message); }
        }

        internal void ClaimDungeonFloorMilestone(int floor)
        {
            if (core.current!=CampaignGameScreen.Dungeon) return;
            try { var prizes=core.progress.DungeonProgress.ClaimDungeonMilestone(floor); DrawDungeonHub("Получено · "+string.Join(", ",prizes.Select(DungeonRewardLabel))); }
            catch (InvalidOperationException error) { DrawDungeonHub(error.Message); }
        }

        internal bool BackFromDungeon()
        {
            switch(core.current)
            {
                case CampaignGameScreen.DungeonLeaders: core.CampaignDungeonLeaderboard.dungeonLeaderboardGeneration++; ShowDungeon(); return true;
                case CampaignGameScreen.Dungeon: core.CampaignQuestsScreen.ReturnFromDungeonHub(); return true;
                case CampaignGameScreen.DungeonGate: case CampaignGameScreen.DungeonChests: ShowDungeon(); return true;
                case CampaignGameScreen.DungeonSquad:
                    if (dungeonResetOpen) ShowDungeonSquad(); else ShowDungeonGate();
                    return true;
                case CampaignGameScreen.DungeonResult: ReturnFromDungeonResult(); return true;
                default: return false;
            }
        }
    }
}
