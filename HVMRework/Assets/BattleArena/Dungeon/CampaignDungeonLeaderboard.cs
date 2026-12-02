using System;
using System.Net.Http;
using System.Threading.Tasks;
using BattleArena.Online;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        int dungeonLeaderboardGeneration;
        bool dungeonLeaderboardBusy;
        DungeonStandings dungeonStandings;

        void OpenDungeonLeaders()
        {
            current=Screen.DungeonLeaders;
            dungeonLeaderboardGeneration++;
            dungeonLeaderboardBusy=false;
            dungeonStandings=null;
            LoadDungeonLeaders();
        }

        Task PublishDungeonRecordIfEarned()
        {
            var p=progress.Profile;
            return p.DungeonClearedThrough>0
                ? OnlineClient.PublishDungeonRecord(p.DungeonClearedThrough+1,p.teamLevel)
                : Task.CompletedTask;
        }

        // Finishing a floor offline is sufficient. Opening the board later publishes the local best.
        async void PublishDungeonVictory()
        {
            try { await PublishDungeonRecordIfEarned(); }
            catch (Exception error) { Debug.Log("Запись Подземелья будет отправлена при открытии рейтинга. "+error.GetType().Name); }
        }

        async void LoadDungeonLeaders(string registrationName=null)
        {
            if (current!=Screen.DungeonLeaders || dungeonLeaderboardBusy) return;
            int generation=++dungeonLeaderboardGeneration;
            string notice="";
            dungeonLeaderboardBusy=true;
            try
            {
                if (OnlineClient.HasIdentity || registrationName!=null)
                {
                    view.DungeonLeaderboardView.ShowDungeonLeaders(DungeonWalletText(),dungeonStandings,OnlineClient.HasIdentity,true,"Загрузка…");
                    if (!OnlineClient.HasIdentity)
                    {
                        if (string.IsNullOrWhiteSpace(registrationName)) throw new InvalidOperationException("Введите имя игрока.");
                        await OnlineClient.Register(registrationName.Trim());
                    }
                    await PublishDungeonRecordIfEarned();
                    var standings=await OnlineClient.DungeonLeaders();
                    if (generation!=dungeonLeaderboardGeneration || current!=Screen.DungeonLeaders) return;
                    dungeonStandings=standings;
                }
            }
            catch (HttpRequestException) { notice="Сервис недоступен. Запустите GuildService и нажмите «Обновить»."; }
            catch (TaskCanceledException) { notice="Сервис не ответил вовремя. Нажмите «Обновить»."; }
            catch (Exception failure) { notice=failure.Message; }
            if (generation!=dungeonLeaderboardGeneration || current!=Screen.DungeonLeaders) return;
            dungeonLeaderboardBusy=false;
            view.DungeonLeaderboardView.ShowDungeonLeaders(DungeonWalletText(),dungeonStandings,OnlineClient.HasIdentity,false,notice);
        }
    }
}
