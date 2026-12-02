using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.GuildBosses;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Progression;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignGuildHydra
    {

        readonly CampaignGame core;
        internal CampaignGuildHydra(CampaignGame core) => this.core = core;
        internal         const int GuildTeamLevel=BattleArena.Progression.CampaignProgress.GuildTeamLevel;
        internal HydraState hydra;
        internal HydraAttempt fightingHydra;
        internal         readonly List<int> hydraTeam = new List<int>();
        internal int hydraGeneration;
        internal bool hydraBusy;
        internal string hydraNotice;
        internal float hydraReadAt;
        internal int hydraGuildLookup;

        internal void BindHydra()
        {
            core.CampaignGuildEvents.BindGuildEvents();
            core.view.GuildHydraView.HydraRequested += OpenHydra;
            core.view.GuildHydraView.HydraStartEvent += () => RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.StartHydra(hydra.eventId)).Forget();
            core.view.GuildHydraView.HydraOpenChest += () => RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.OpenHydraArenaChest(hydra.eventId, hydra.arenaChestMatchIds.First())).Forget();
            core.view.GuildHydraView.HydraClaim += () => RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.ClaimHydraChest(hydra.unclaimedEventIds.First()), _ => OpenHydra()).Forget();
            core.view.GuildHydraView.HydraSelect += SelectHydraTeam;
            core.view.GuildHydraView.HydraToggleAuto += () =>
            {
                if (core.current != CampaignGameScreen.HydraSquad) return;
                core.progress.HydraProgress.SetHydraAutoUltimates(!core.progress.Profile.hydraAutoUltimates);
                DrawHydraTeam();
            };
            core.view.GuildHydraView.HydraResume += () => { if (hydra?.active?.status == "active") LaunchHydra(hydra.active); };
            core.view.GuildHydraView.HydraLast += () => ShowHydraResult(hydra.last);
            core.view.GuildHydraView.HydraRanking += ShowHydraRanking;
            core.view.GuildHydraRankings.HydraRankingGuild += standing => InspectHydraGuild(standing).Forget();
            core.view.GuildHydraRankings.HydraRankingClaim += () =>
            {
                if (core.current == CampaignGameScreen.HydraRanking && hydra?.canClaim == true)
                    RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.ClaimHydraChest(hydra.eventId), _ => ShowHydraRanking()).Forget();
            };
            core.view.GuildHydraRankings.HydraRankingRefresh += () =>
            {
                if (core.current == CampaignGameScreen.HydraRanking)
                    RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.Hydra(hydra.eventId), _ => ShowHydraRanking()).Forget();
            };
            core.view.GuildHydraView.HydraArena += () => { hydraGeneration++; core.CampaignTournament.tournamentOpen = false; core.CampaignArena.OpenArena(); };
        }

        internal void ShowHydraRanking()
        {
            if ((core.current != CampaignGameScreen.HydraHub && core.current != CampaignGameScreen.HydraRanking) || hydra?.rankings == null) return;
            hydraGuildLookup++;
            core.current = CampaignGameScreen.HydraRanking;
            core.view.GuildHydraRankings.ShowHydraRankings(hydra, hydraReadAt);
        }

        internal 
        async UniTaskVoid InspectHydraGuild(HydraStanding standing)
        {
            if (core.current != CampaignGameScreen.HydraRanking || !hydra.rankings.Contains(standing)) return;
            int token = ++hydraGuildLookup;
            core.view.GuildHydraRankings.ShowHydraGuild(standing, null, null);
            try
            {
                var info = await core.CampaignArena.OnlineClient.Details(standing.guildId);
                if (core.current == CampaignGameScreen.HydraRanking && token == hydraGuildLookup) core.view.GuildHydraRankings.ShowHydraGuild(standing, info, null);
            }
            catch (Exception failure)
            {
                if (core.current == CampaignGameScreen.HydraRanking && token == hydraGuildLookup) core.view.GuildHydraRankings.ShowHydraGuild(standing, null, failure.Message);
            }
        }

        internal void ShowGuilds()
        {
            if (core.current!=CampaignGameScreen.HydraHub && core.current!=CampaignGameScreen.Guilds) core.CampaignWindowNavigation.RememberWindowOrigin(CampaignGameScreen.Guilds);
            hydraGeneration++;
            core.current = CampaignGameScreen.Guilds;
            if(core.progress.Profile.teamLevel<GuildTeamLevel)
            {
                core.guilds?.Close();
                core.view.GuildView.ShowGuildGate(GuildTeamLevel);
                return;
            }
            core.view.GuildMercenaryView.GuildCampPortrait=core.CampaignFirstEpisode.EpisodeUnit;
            core.view.GuildExpeditionShopView.GuildShopItemArt=core.ItemIcon;
            core.view.GuildMercenaryView.GuildCampHasTag=(id,tag)=>core.fighters.TryGetFighter(id,out var fighter) && fighter.HasTag(tag);
            core.guilds ??= new GuildScreenFlow(core.view, core.CampaignArena.OnlineClient, core.progress,
                h=>NetworkArenaHero.FromProfile(h,core.CampaignArena.PetBondFor(h.unitId)));
            core.guilds.Open();
        }

        internal void OpenHydra()
        {
            if(core.current==CampaignGameScreen.HydraRanking && core.CampaignGuildEvents.guildEventChild) { core.CampaignGuildEvents.ReturnToGuildEvents(); return; }
            core.CampaignGuildEvents.guildEventChild=false;
            if (core.progress.Profile.teamLevel<GuildTeamLevel) { ShowGuilds(); return; }
            core.guilds?.Close();
            hydraGeneration++;
            hydra = null;
            hydraBusy = false;
            core.current = CampaignGameScreen.HydraHub;
            RequestHydra(ReadHydra, ReconcileHydra).Forget();
        }

        internal 
        async Task<HydraState> ReadHydra()
        {
            var pending = core.progress.Profile.HydraProgressComponent.PendingHydra;
            var identity = await core.CampaignArena.OnlineClient.Me();
            if (pending != null && pending.guildId != identity.guildId)
            {
                core.progress.HydraProgress.CloseHydraAttempt(pending.attemptId);
                pending = null;
            }
            var state = await core.CampaignArena.OnlineClient.HydraClient.Hydra(pending?.eventId);
            if (pending == null && core.progress.Profile.teamLevel >= state.requiredTeamLevel)
                return await core.CampaignArena.OnlineClient.HydraClient.PublishHydraRoster(core.progress.Profile.teamLevel,
                    core.progress.Profile.heroes.Select(h => NetworkArenaHero.FromProfile(h, core.CampaignArena.PetBondFor(h.unitId))).ToArray());
            return state;
        }

        internal 
        async UniTaskVoid RequestHydra(Func<Task<HydraState>> request, Action<HydraState> ready = null)
        {
            if (hydraBusy) return;
            int generation = hydraGeneration;
            hydraBusy = true;
            hydraNotice = "Связь с гильдией…";
            core.current = CampaignGameScreen.HydraHub;
            DrawHydra();
            try
            {
                var state = await request();
                if (generation != hydraGeneration || core.current != CampaignGameScreen.HydraHub) return;
                core.progress.HydraProgress.AcceptHydraPrizes(state.prizes);
                hydra = state;
                hydraReadAt = UnityEngine.Time.realtimeSinceStartup;
                hydraBusy = false;
                hydraNotice = "";
                if (ready == null) DrawHydra();
                else ready(state);
            }
            catch (Exception failure)
            {
                if (generation != hydraGeneration || core.current != CampaignGameScreen.HydraHub) return;
                hydraBusy = false;
                hydra = null;
                hydraNotice = failure.Message;
                DrawHydra();
            }
        }

        internal void ReconcileHydra(HydraState state)
        {
            var pending = core.progress.Profile.HydraProgressComponent.PendingHydra;
            if (pending == null) { DrawHydra(); return; }
            if (state.last?.id == pending.attemptId)
            {
                core.progress.HydraProgress.CloseHydraAttempt(pending.attemptId);
                ShowHydraResult(state.last);
            }
            else if (pending.finished)
            {
                RequestHydra(() => SendRecordedHydraDamage(state, pending), updated =>
                {
                    if (updated.last?.id == pending.attemptId) ReconcileHydra(updated);
                    else
                    {
                        hydraNotice = "Событие завершилось до получения результата.";
                        DrawHydra();
                    }
                }).Forget();
            }
            else if (state.status == "finished" || state.active?.id != pending.attemptId)
            {
                core.progress.HydraProgress.CloseHydraAttempt(pending.attemptId);
                hydraNotice = "Событие для сохранённой атаки завершилось.";
                DrawHydra();
            }
            else DrawHydra();
        }

        internal 
        async Task<HydraState> SendRecordedHydraDamage(HydraState state, HydraPending pending)
        {
            try { return await core.CampaignArena.OnlineClient.HydraClient.FinishHydra(pending.eventId, pending.attemptId, pending.damage); }
            catch (GuildServiceFailure error) when (error.Code == "event_closed")
            {
                core.progress.HydraProgress.CloseHydraAttempt(pending.attemptId);
                return state;
            }
        }

        internal void DrawHydra() => core.view.GuildHydraView.ShowHydra(hydra, core.progress.Profile.teamLevel, core.Portrait(GuildBossCatalog.Load().UnitId),
            hydraNotice, hydraBusy, core.progress.Profile.hydraChests?.Count ?? 0);

        internal IEnumerable<FighterCard> AvailableHydraFighters()
        {
            var used = new HashSet<int>(hydra.usedHeroIds ?? Array.Empty<int>());
            foreach (var hero in hydra.roster ?? Array.Empty<NetworkArenaHero>())
            {
                if (used.Contains(hero.unitId)) continue;
                var card = core.CampaignArena.ArenaCard(hero.unitId, hero.level);
                card.Detail = $"Ур. {hero.level}  ·  Ранг {hero.rank}";
                yield return card;
            }
        }

        internal void SelectHydraTeam()
        {
            hydraTeam.Clear();
            var ids = AvailableHydraFighters().Select(card => card.Id).ToArray();
            hydraTeam.AddRange(core.progress.Profile.team.Where(ids.Contains).Take(hydra.maxHeroes));
            if (hydraTeam.Count == 0) hydraTeam.AddRange(ids.Take(hydra.minHeroes));
            DrawHydraTeam();
        }

        internal void DrawHydraTeam()
        {
            core.current = CampaignGameScreen.HydraSquad;
            var choices = AvailableHydraFighters().ToArray();
            foreach (var card in choices) card.Selected = hydraTeam.Contains(card.Id);
            core.view.CampaignMenuView.ShowSquad(new SquadPage { StageName = "Гильдейская Гидра", Profile = core.ProfileText(), Capacity = hydra.maxHeroes,
                Fighters = choices, CanFight = hydraTeam.Count >= hydra.minHeroes && hydraTeam.Count <= hydra.maxHeroes,
                AutoUltimates = core.progress.Profile.hydraAutoUltimates, ConfirmText = "Атаковать Гидру" });
        }

        internal void ToggleHydraHero(int id)
        {
            if (!hydraTeam.Remove(id) && hydraTeam.Count < hydra.maxHeroes && AvailableHydraFighters().Any(c => c.Id == id))
                hydraTeam.Add(id);
            DrawHydraTeam();
        }

        internal void BeginHydraFight()
        {
            if (hydraTeam.Count < hydra.minHeroes || hydraTeam.Count > hydra.maxHeroes) return;
            string eventId = hydra.eventId;
            var ids = hydraTeam.ToArray();
            RequestHydra(() => core.CampaignArena.OnlineClient.HydraClient.BeginHydra(eventId, Guid.NewGuid().ToString("N"), ids),
                state => LaunchHydra(state.active)).Forget();
        }

        internal void LaunchHydra(HydraAttempt attempt)
        {
            if (attempt?.status != "active") { OpenHydra(); return; }
            try
            {
                core.progress.HydraProgress.RememberHydraAttempt(hydra.guildId, attempt);
                var roster = attempt.heroes.ToDictionary(hero => hero.unitId);
                core.stage = GuildBossCatalog.Load().BuildEncounter(attempt.battleSeconds);
                core.battle = new BattleSession(core.fighters, core.campaign, core.stage, attempt.heroIds,
                    id => roster[id].level, id => roster[id].equipment, id => roster[id].rank,
                    (id, skill) => roster[id].skills?.FirstOrDefault(s => s.skillId == skill)?.level ?? -1,
                    id => roster[id].stars, (uint)attempt.seed, id => roster[id].ToPetBond(),
                    enchantmentLevels:id=>roster[id].enchantments)
                    { AutoPartyUltimates = core.progress.Profile.hydraAutoUltimates };
                core.battle.EventRaised += core.OnBattleEvent;
                fightingHydra = attempt;
                core.settling = false;
                core.current = CampaignGameScreen.Battle;
                core.message = "";
                core.DrawBattle();
            }
            catch (Exception failure)
            {
                fightingHydra = null;
                core.current = CampaignGameScreen.HydraHub;
                hydraNotice = failure.Message;
                DrawHydra();
            }
        }

        internal void ConcludeHydraFight()
        {
            var attempt = fightingHydra;
            fightingHydra = null;
            try
            {
                var levels = GuildBossCatalog.Load().Levels;
                int wave = core.battle.WaveNumber - 1;
                long cleared = levels.Take(wave).Sum(row => (long)row.Health);
                var boss = core.battle.Enemies.First(f => f.UnitId == attempt.bossId);
                long damage = cleared + (long)Math.Floor(Math.Max(0, levels[wave].Health - boss.Health));
                core.progress.HydraProgress.RecordHydraDamage(attempt.id, (int)Math.Min(attempt.damageCap, damage));
            }
            catch (Exception failure)
            {
                core.current = CampaignGameScreen.HydraHub;
                hydraNotice = failure.Message;
                DrawHydra();
                return;
            }
            OpenHydra();
        }

        internal void ShowHydraResult(HydraAttempt receipt)
        {
            if (receipt?.status != "finished") { DrawHydra(); return; }
            core.current = CampaignGameScreen.HydraResult;
            core.view.GuildHydraView.ShowHydraResult(receipt, hydra.souls);
        }
    }
}
