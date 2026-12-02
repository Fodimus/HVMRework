using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Dungeon;
using BattleArena.Items;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Ports;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int dungeonMilestonePage;
        bool dungeonResetOpen;
        DungeonBattleResult dungeonResult;

        void BindDungeon()
        {
            view.DungeonLeaderboardView.DungeonLeadersRequested+=OpenDungeonLeaders;
            view.DungeonLeaderboardView.DungeonLeadersRefresh+=()=>LoadDungeonLeaders();
            view.DungeonLeaderboardView.DungeonGuestRequested+=name=>LoadDungeonLeaders(name);
            view.DungeonView.DungeonGateRequested+=ShowDungeonGate;
            view.DungeonView.DungeonSquadRequested+=ShowDungeonSquad;
            view.DungeonView.DungeonMarketRequested+=OpenDungeonMarket;
            view.DungeonView.DungeonChestsRequested+=()=>ShowDungeonChests("");
            view.DungeonView.DungeonResultAccepted+=ReturnFromDungeonResult;
            view.DungeonView.DungeonChestRequested+=OpenDungeonChest;
            view.DungeonView.DungeonAdvanceRequested+=AdvanceDungeonFloor;
            view.DungeonView.DungeonMilestoneRequested+=ClaimDungeonFloorMilestone;
            view.DungeonView.DungeonMilestonePageRequested+=page=>{ dungeonMilestonePage=page; DrawDungeonHub(""); };
            view.DungeonView.DungeonResetRequested+=ShowDungeonReset;
            view.DungeonView.DungeonResetCancelled+=ShowDungeonSquad;
            view.DungeonView.DungeonResetAccepted+=ResetDungeonTeam;
        }

        string DungeonWalletText() => $"Энергия {progress.Profile.energy:N0}    Кристаллы {progress.Profile.gems:N0}";

        void ShowDungeon()
        {
            dungeonMilestonePage=Math.Max(0,(progress.Profile.DungeonFloorNumber-1)/3);
            DrawDungeonHub("");
        }

        void DrawDungeonHub(string notice)
        {
            current=Screen.Dungeon;
            dungeonResetOpen=false;
            var p=progress.Profile;
            var catalog=DungeonCatalog.Load();
            var milestones=new List<DungeonMilestoneCard>();
            foreach (int n in catalog.MilestoneFloors)
            {
                if (!catalog.TryGetMilestone(n,out var rewards) || rewards.Length==0) continue;
                milestones.Add(new DungeonMilestoneCard {Floor=n,
                    Rewards=string.Join(", ",rewards.Select(DungeonRewardLabel)),
                    Icon=DungeonRewardIcon(rewards[0]),Ready=n<=p.DungeonClearedThrough,Claimed=p.DungeonMilestoneClaimed(n)});
            }
            int pages=(milestones.Count+2)/3;
            dungeonMilestonePage=Mathf.Clamp(dungeonMilestonePage,0,Math.Max(0,pages-1));
            view.DungeonView.ShowDungeonHub(DungeonWalletText(),p.dungeonCoins,p.DungeonFloorNumber,
                catalog.TryGetFloor(p.DungeonFloorNumber,out _),p.dungeon?.floorCleared==true,p.teamLevel>=catalog.RequiredTeamLevel,
                catalog.RequiredTeamLevel,milestones.Skip(dungeonMilestonePage*3).Take(3).ToArray(),dungeonMilestonePage,pages,notice,
                p.DungeonSelectedTeam.Select(Portrait).ToArray());
        }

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

        Texture2D DungeonRewardIcon(DungeonReward reward)
        {
            if (reward.Type==1 && ItemCatalog.Load().TryGetItem(reward.ItemId,out var item)) return ItemIcon(item);
            if (reward.Type==9) return GameAssets.Load<Texture2D>("BattleArena/Presentation/Interface/LoginEnergy");
            if (reward.Type==21) return GameAssets.Load<Texture2D>("BattleArena/Presentation/Dungeon/Coin");
            return null;
        }

        Texture2D DungeonGatePortrait(string key,FighterDefinition fighter)
        {
            if (!string.IsNullOrEmpty(key) && key!=fighter.SourceKey)
            {
                var texture=GameAssets.Load<Texture2D>("BattleArena/Presentation/Dungeon/"+key);
                if (texture) return texture;
            }
            return Portrait(fighter.UnitId);
        }

        void ShowDungeonGate()
        {
            var p=progress.Profile;
            var catalog=DungeonCatalog.Load();
            if (p.teamLevel<catalog.RequiredTeamLevel || !catalog.TryGetFloor(p.DungeonFloorNumber,out var floor) ||
                p.dungeon?.floorCleared==true) { ShowDungeon(); return; }
            var entries=floor.Stage.Waves[0].Enemies;
            var used=new bool[entries.Length];
            var cards=new List<DungeonEnemyCard>();
            for(int position=0;position<floor.GateUnits.Length;position++)
            {
                int id=floor.GateUnits[position];
                int index=0;
                while (index<entries.Length && (used[index] || entries[index].UnitId!=id)) index++;
                if (index==entries.Length || !fighters.TryGetFighter(id,out var fighter))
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
            current=Screen.DungeonGate;
            view.DungeonView.ShowDungeonGate(DungeonWalletText(),p.dungeonCoins,floor.Number,floor.EnergyCost,floor.VictoryCoins,
                cards.ToArray(),p.energy>=floor.EnergyCost);
        }

        void ShowDungeonSquad()
        {
            var p=progress.Profile;
            var catalog=DungeonCatalog.Load();
            if (p.teamLevel<catalog.RequiredTeamLevel || p.dungeon?.floorCleared==true ||
                !catalog.TryGetFloor(p.DungeonFloorNumber,out var floor)) { ShowDungeon(); return; }
            current=Screen.DungeonSquad;
            dungeonResetOpen=false;
            stage=floor.Stage;
            var team=p.DungeonSelectedTeam;
            var cards=SquadCards(p);
            foreach(var hero in cards) hero.Selected=Array.IndexOf(team,hero.Id)>=0;
            var hp=cards.Select(h=>p.DungeonHeroHealthFraction(h.Id)).ToArray();
            var mp=cards.Select(h=>p.DungeonHeroEnergy(h.Id)).ToArray();
            bool hasLosses=p.dungeon?.enemyHealth?.Length>0 || hp.Any(h=>h<1) || mp.Any(e=>e>0);
            view.DungeonView.ShowDungeonRoster(DungeonWalletText(),floor.Number,cards,hp,mp,floor.EnergyCost,
                team.Length>0 && p.energy>=floor.EnergyCost,hasLosses);
        }

        void ToggleDungeonHero(int id)
        {
            var p=progress.Profile;
            if (current!=Screen.DungeonSquad || dungeonResetOpen || p.DungeonHeroHealthFraction(id)<=0) return;
            var team=p.DungeonSelectedTeam.ToList();
            if (!team.Remove(id))
            {
                if (team.Count>=5) return;
                team.Add(id);
            }
            try { progress.SelectDungeonTeam(team); ShowDungeonSquad(); }
            catch (InvalidOperationException error) { DrawDungeonHub(error.Message); }
        }

        void ShowDungeonReset()
        {
            if (current!=Screen.DungeonSquad || dungeonResetOpen) return;
            var p=progress.Profile;
            dungeonResetOpen=true;
            int price=progress.DungeonResetCost;
            view.DungeonView.ShowDungeonResetPrompt(DungeonWalletText(),p.DungeonFloorNumber,p.DungeonRevision,
                price,p.gems>=price,progress.DungeonNextFreeResetUnix);
        }

        void ResetDungeonTeam(int floor,int revision,int price)
        {
            if (current!=Screen.DungeonSquad || !dungeonResetOpen) return;
            try { progress.ResetDungeonFloor(floor,revision,price); ShowDungeonSquad(); }
            catch (InvalidOperationException error) { DrawDungeonHub(error.Message); }
        }

        void ResumeDungeon()
        {
            int floor=progress.Profile.attempt.stageId;
            if (!DungeonCatalog.Load().TryGetBattle(floor,out stage))
                throw new InvalidOperationException("Не найден сохранённый этаж Подземелья.");
            current=Screen.DungeonSquad;
            StartBattle();
        }

        void ConcludeDungeon(bool won)
        {
            var ticket=progress.Profile.attempt;
            var defenders=stage.Waves.SelectMany(w=>w.Enemies)
                .Select(e=>battle.Enemies.First(f=>!f.IsSummon && f.Slot==e.Slot && f.UnitId==e.UnitId)).ToArray();
            var allies=ticket.team.Select(id=>battle.Heroes.First(f=>!f.IsSummon && f.UnitId==id)).ToArray();
            dungeonResult=progress.FinishDungeon(ticket.stageId,attemptToken,won,
                defenders.Select(f=>f.Health).ToArray(),defenders.Select(f=>f.MaxHealth).ToArray(),
                allies.Select(f=>f.Health).ToArray(),allies.Select(f=>f.MaxHealth).ToArray(),allies.Select(f=>f.Energy).ToArray());
            if (won && OnlineClient.HasIdentity) PublishDungeonVictory();
            current=Screen.DungeonResult;
            if (won && rewardSound) sound.PlayOneShot(rewardSound,.5f);
            view.DungeonView.ShowDungeonBattleResult(DungeonWalletText(),dungeonResult.floor,dungeonResult.victory,dungeonResult.damage,
                dungeonResult.progress,dungeonResult.coins,dungeonResult.teamExperience,dungeonResult.returnedEnergy);
        }

        void ReturnFromDungeonResult()
        {
            if (current!=Screen.DungeonResult) return;
            if (progress.Profile.dungeon?.floorCleared==true) ShowDungeonChests("");
            else ShowDungeonGate();
        }

        void ShowDungeonChests(string notice)
        {
            var p=progress.Profile;
            var ledger=p.dungeon;
            var catalog=DungeonCatalog.Load();
            if (ledger?.floorCleared!=true || !catalog.TryGetFloor(p.DungeonFloorNumber,out var floor)) { ShowDungeon(); return; }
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
            current=Screen.DungeonChests;
            string pool=string.Join("   ·   ",floor.ChestPool.Select(DungeonRewardLabel).Distinct());
            view.DungeonView.ShowDungeonChestRoom(DungeonWalletText(),p.dungeonCoins,floor.Number,cards,opened,
                catalog.TryGetFloor(floor.Number+1,out _),pool,notice);
        }

        void OpenDungeonChest(int floor,int index,int opened)
        {
            if (current!=Screen.DungeonChests) return;
            try { var reward=progress.OpenDungeonChest(floor,index,opened); ShowDungeonChests("Получено · "+DungeonRewardLabel(reward)); }
            catch (InvalidOperationException error) { ShowDungeonChests(error.Message); }
        }

        void AdvanceDungeonFloor(int floor)
        {
            if (current!=Screen.DungeonChests) return;
            try { progress.AdvanceDungeon(floor); dungeonMilestonePage=Math.Max(0,(floor-1)/3); DrawDungeonHub(""); }
            catch (InvalidOperationException error) { ShowDungeonChests(error.Message); }
        }

        void ClaimDungeonFloorMilestone(int floor)
        {
            if (current!=Screen.Dungeon) return;
            try { var prizes=progress.ClaimDungeonMilestone(floor); DrawDungeonHub("Получено · "+string.Join(", ",prizes.Select(DungeonRewardLabel))); }
            catch (InvalidOperationException error) { DrawDungeonHub(error.Message); }
        }

        bool BackFromDungeon()
        {
            switch(current)
            {
                case Screen.DungeonLeaders: dungeonLeaderboardGeneration++; ShowDungeon(); return true;
                case Screen.Dungeon: ReturnFromDungeonHub(); return true;
                case Screen.DungeonGate: case Screen.DungeonChests: ShowDungeon(); return true;
                case Screen.DungeonSquad:
                    if (dungeonResetOpen) ShowDungeonSquad(); else ShowDungeonGate();
                    return true;
                case Screen.DungeonResult: ReturnFromDungeonResult(); return true;
                default: return false;
            }
        }
    }
}
