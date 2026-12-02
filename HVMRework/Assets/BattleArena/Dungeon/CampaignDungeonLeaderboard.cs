using System;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Online;
using UnityEngine;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignDungeonLeaderboard
    {

        readonly CampaignGame core;
        internal CampaignDungeonLeaderboard(CampaignGame core) => this.core = core;
        internal int dungeonLeaderboardGeneration;
        internal bool dungeonLeaderboardBusy;
        internal DungeonStandings dungeonStandings;

        internal void OpenDungeonLeaders()
        {
            core.current=CampaignGameScreen.DungeonLeaders;
            dungeonLeaderboardGeneration++;
            dungeonLeaderboardBusy=false;
            dungeonStandings=null;
            LoadDungeonLeaders().Forget();
        }

        internal Task PublishDungeonRecordIfEarned()
        {
            var p=core.progress.Profile;
            return p.DungeonProgressComponent.DungeonClearedThrough>0
                ? core.CampaignArena.OnlineClient.DungeonLeaderboardClient.PublishDungeonRecord(p.DungeonProgressComponent.DungeonClearedThrough+1,p.teamLevel)
                : Task.CompletedTask;
        }

        // Finishing a floor offline is sufficient. Opening the board later publishes the local best.
        internal 
        // Finishing a floor offline is sufficient. Opening the board later publishes the local best.
        async UniTaskVoid PublishDungeonVictory()
        {
            try { await PublishDungeonRecordIfEarned(); }
            catch (Exception error) { Debug.Log("Запись Подземелья будет отправлена при открытии рейтинга. "+error.GetType().Name); }
        }

        internal 
        async UniTaskVoid LoadDungeonLeaders(string registrationName=null)
        {
            if (core.current!=CampaignGameScreen.DungeonLeaders || dungeonLeaderboardBusy) return;
            int generation=++dungeonLeaderboardGeneration;
            string notice="";
            dungeonLeaderboardBusy=true;
            try
            {
                if (core.CampaignArena.OnlineClient.HasIdentity || registrationName!=null)
                {
                    core.view.DungeonLeaderboardView.ShowDungeonLeaders(core.CampaignDungeon.DungeonWalletText(),dungeonStandings,core.CampaignArena.OnlineClient.HasIdentity,true,"Загрузка…");
                    if (!core.CampaignArena.OnlineClient.HasIdentity)
                    {
                        if (string.IsNullOrWhiteSpace(registrationName)) throw new InvalidOperationException("Введите имя игрока.");
                        await core.CampaignArena.OnlineClient.Register(registrationName.Trim());
                    }
                    await PublishDungeonRecordIfEarned();
                    var standings=await core.CampaignArena.OnlineClient.DungeonLeaderboardClient.DungeonLeaders();
                    if (generation!=dungeonLeaderboardGeneration || core.current!=CampaignGameScreen.DungeonLeaders) return;
                    dungeonStandings=standings;
                }
            }
            catch (HttpRequestException) { notice="Сервис недоступен. Запустите GuildService и нажмите «Обновить»."; }
            catch (TaskCanceledException) { notice="Сервис не ответил вовремя. Нажмите «Обновить»."; }
            catch (Exception failure) { notice=failure.Message; }
            if (generation!=dungeonLeaderboardGeneration || core.current!=CampaignGameScreen.DungeonLeaders) return;
            dungeonLeaderboardBusy=false;
            core.view.DungeonLeaderboardView.ShowDungeonLeaders(core.CampaignDungeon.DungeonWalletText(),dungeonStandings,core.CampaignArena.OnlineClient.HasIdentity,false,notice);
        }
    }
}
