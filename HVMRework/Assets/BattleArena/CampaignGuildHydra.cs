using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using BattleArena.Combat;
using BattleArena.GuildBosses;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        const int GuildTeamLevel=BattleArena.Progression.CampaignProgress.GuildTeamLevel;
        HydraState hydra;
        HydraAttempt fightingHydra;
        readonly List<int> hydraTeam = new List<int>();
        int hydraGeneration;
        bool hydraBusy;
        string hydraNotice;
        float hydraReadAt;
        int hydraGuildLookup;

        void BindHydra()
        {
            BindGuildEvents();
            view.GuildHydraView.HydraRequested += OpenHydra;
            view.GuildHydraView.HydraStartEvent += () => RequestHydra(() => OnlineClient.StartHydra(hydra.eventId));
            view.GuildHydraView.HydraOpenChest += () => RequestHydra(() => OnlineClient.OpenHydraArenaChest(hydra.eventId, hydra.arenaChestMatchIds.First()));
            view.GuildHydraView.HydraClaim += () => RequestHydra(() => OnlineClient.ClaimHydraChest(hydra.unclaimedEventIds.First()), _ => OpenHydra());
            view.GuildHydraView.HydraSelect += SelectHydraTeam;
            view.GuildHydraView.HydraToggleAuto += () =>
            {
                if (current != Screen.HydraSquad) return;
                progress.SetHydraAutoUltimates(!progress.Profile.hydraAutoUltimates);
                DrawHydraTeam();
            };
            view.GuildHydraView.HydraResume += () => { if (hydra?.active?.status == "active") LaunchHydra(hydra.active); };
            view.GuildHydraView.HydraLast += () => ShowHydraResult(hydra.last);
            view.GuildHydraView.HydraRanking += ShowHydraRanking;
            view.GuildHydraRankings.HydraRankingGuild += InspectHydraGuild;
            view.GuildHydraRankings.HydraRankingClaim += () =>
            {
                if (current == Screen.HydraRanking && hydra?.canClaim == true)
                    RequestHydra(() => OnlineClient.ClaimHydraChest(hydra.eventId), _ => ShowHydraRanking());
            };
            view.GuildHydraRankings.HydraRankingRefresh += () =>
            {
                if (current == Screen.HydraRanking)
                    RequestHydra(() => OnlineClient.Hydra(hydra.eventId), _ => ShowHydraRanking());
            };
            view.GuildHydraView.HydraArena += () => { hydraGeneration++; tournamentOpen = false; OpenArena(); };
        }

        void ShowHydraRanking()
        {
            if ((current != Screen.HydraHub && current != Screen.HydraRanking) || hydra?.rankings == null) return;
            hydraGuildLookup++;
            current = Screen.HydraRanking;
            view.GuildHydraRankings.ShowHydraRankings(hydra, hydraReadAt);
        }

        async void InspectHydraGuild(HydraStanding standing)
        {
            if (current != Screen.HydraRanking || !hydra.rankings.Contains(standing)) return;
            int token = ++hydraGuildLookup;
            view.GuildHydraRankings.ShowHydraGuild(standing, null, null);
            try
            {
                var info = await OnlineClient.Details(standing.guildId);
                if (current == Screen.HydraRanking && token == hydraGuildLookup) view.GuildHydraRankings.ShowHydraGuild(standing, info, null);
            }
            catch (Exception failure)
            {
                if (current == Screen.HydraRanking && token == hydraGuildLookup) view.GuildHydraRankings.ShowHydraGuild(standing, null, failure.Message);
            }
        }

        void ShowGuilds()
        {
            if (current!=Screen.HydraHub && current!=Screen.Guilds) RememberWindowOrigin(Screen.Guilds);
            hydraGeneration++;
            current = Screen.Guilds;
            if(progress.Profile.teamLevel<GuildTeamLevel)
            {
                guilds?.Close();
                view.GuildView.ShowGuildGate(GuildTeamLevel);
                return;
            }
            view.GuildMercenaryView.GuildCampPortrait=EpisodeUnit;
            view.GuildExpeditionShopView.GuildShopItemArt=ItemIcon;
            view.GuildMercenaryView.GuildCampHasTag=(id,tag)=>fighters.TryGetFighter(id,out var fighter) && fighter.HasTag(tag);
            guilds ??= new GuildScreenFlow(view, OnlineClient, progress,
                h=>NetworkArenaHero.FromProfile(h,PetBondFor(h.unitId)));
            guilds.Open();
        }

        void OpenHydra()
        {
            if(current==Screen.HydraRanking && guildEventChild) { ReturnToGuildEvents(); return; }
            guildEventChild=false;
            if (progress.Profile.teamLevel<GuildTeamLevel) { ShowGuilds(); return; }
            guilds?.Close();
            hydraGeneration++;
            hydra = null;
            hydraBusy = false;
            current = Screen.HydraHub;
            RequestHydra(ReadHydra, ReconcileHydra);
        }

        async Task<HydraState> ReadHydra()
        {
            var pending = progress.Profile.PendingHydra;
            var identity = await OnlineClient.Me();
            if (pending != null && pending.guildId != identity.guildId)
            {
                progress.CloseHydraAttempt(pending.attemptId);
                pending = null;
            }
            var state = await OnlineClient.Hydra(pending?.eventId);
            if (pending == null && progress.Profile.teamLevel >= state.requiredTeamLevel)
                return await OnlineClient.PublishHydraRoster(progress.Profile.teamLevel,
                    progress.Profile.heroes.Select(h => NetworkArenaHero.FromProfile(h, PetBondFor(h.unitId))).ToArray());
            return state;
        }

        async void RequestHydra(Func<Task<HydraState>> request, Action<HydraState> ready = null)
        {
            if (hydraBusy) return;
            int generation = hydraGeneration;
            hydraBusy = true;
            hydraNotice = "Связь с гильдией…";
            current = Screen.HydraHub;
            DrawHydra();
            try
            {
                var state = await request();
                if (generation != hydraGeneration || current != Screen.HydraHub) return;
                progress.AcceptHydraPrizes(state.prizes);
                hydra = state;
                hydraReadAt = UnityEngine.Time.realtimeSinceStartup;
                hydraBusy = false;
                hydraNotice = "";
                if (ready == null) DrawHydra();
                else ready(state);
            }
            catch (Exception failure)
            {
                if (generation != hydraGeneration || current != Screen.HydraHub) return;
                hydraBusy = false;
                hydra = null;
                hydraNotice = failure.Message;
                DrawHydra();
            }
        }

        void ReconcileHydra(HydraState state)
        {
            var pending = progress.Profile.PendingHydra;
            if (pending == null) { DrawHydra(); return; }
            if (state.last?.id == pending.attemptId)
            {
                progress.CloseHydraAttempt(pending.attemptId);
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
                });
            }
            else if (state.status == "finished" || state.active?.id != pending.attemptId)
            {
                progress.CloseHydraAttempt(pending.attemptId);
                hydraNotice = "Событие для сохранённой атаки завершилось.";
                DrawHydra();
            }
            else DrawHydra();
        }

        async Task<HydraState> SendRecordedHydraDamage(HydraState state, HydraPending pending)
        {
            try { return await OnlineClient.FinishHydra(pending.eventId, pending.attemptId, pending.damage); }
            catch (GuildServiceFailure error) when (error.Code == "event_closed")
            {
                progress.CloseHydraAttempt(pending.attemptId);
                return state;
            }
        }

        void DrawHydra() => view.GuildHydraView.ShowHydra(hydra, progress.Profile.teamLevel, Portrait(GuildBossCatalog.Load().UnitId),
            hydraNotice, hydraBusy, progress.Profile.hydraChests?.Count ?? 0);

        IEnumerable<FighterCard> AvailableHydraFighters()
        {
            var used = new HashSet<int>(hydra.usedHeroIds ?? Array.Empty<int>());
            foreach (var hero in hydra.roster ?? Array.Empty<NetworkArenaHero>())
            {
                if (used.Contains(hero.unitId)) continue;
                var card = ArenaCard(hero.unitId, hero.level);
                card.Detail = $"Ур. {hero.level}  ·  Ранг {hero.rank}";
                yield return card;
            }
        }

        void SelectHydraTeam()
        {
            hydraTeam.Clear();
            var ids = AvailableHydraFighters().Select(card => card.Id).ToArray();
            hydraTeam.AddRange(progress.Profile.team.Where(ids.Contains).Take(hydra.maxHeroes));
            if (hydraTeam.Count == 0) hydraTeam.AddRange(ids.Take(hydra.minHeroes));
            DrawHydraTeam();
        }

        void DrawHydraTeam()
        {
            current = Screen.HydraSquad;
            var choices = AvailableHydraFighters().ToArray();
            foreach (var card in choices) card.Selected = hydraTeam.Contains(card.Id);
            view.CampaignMenuView.ShowSquad(new SquadPage { StageName = "Гильдейская Гидра", Profile = ProfileText(), Capacity = hydra.maxHeroes,
                Fighters = choices, CanFight = hydraTeam.Count >= hydra.minHeroes && hydraTeam.Count <= hydra.maxHeroes,
                AutoUltimates = progress.Profile.hydraAutoUltimates, ConfirmText = "Атаковать Гидру" });
        }

        void ToggleHydraHero(int id)
        {
            if (!hydraTeam.Remove(id) && hydraTeam.Count < hydra.maxHeroes && AvailableHydraFighters().Any(c => c.Id == id))
                hydraTeam.Add(id);
            DrawHydraTeam();
        }

        void BeginHydraFight()
        {
            if (hydraTeam.Count < hydra.minHeroes || hydraTeam.Count > hydra.maxHeroes) return;
            string eventId = hydra.eventId;
            var ids = hydraTeam.ToArray();
            RequestHydra(() => OnlineClient.BeginHydra(eventId, Guid.NewGuid().ToString("N"), ids),
                state => LaunchHydra(state.active));
        }

        void LaunchHydra(HydraAttempt attempt)
        {
            if (attempt?.status != "active") { OpenHydra(); return; }
            try
            {
                progress.RememberHydraAttempt(hydra.guildId, attempt);
                var roster = attempt.heroes.ToDictionary(hero => hero.unitId);
                stage = GuildBossCatalog.Load().BuildEncounter(attempt.battleSeconds);
                battle = new BattleSession(fighters, campaign, stage, attempt.heroIds,
                    id => roster[id].level, id => roster[id].equipment, id => roster[id].rank,
                    (id, skill) => roster[id].skills?.FirstOrDefault(s => s.skillId == skill)?.level ?? -1,
                    id => roster[id].stars, (uint)attempt.seed, id => roster[id].ToPetBond(),
                    enchantmentLevels:id=>roster[id].enchantments)
                    { AutoPartyUltimates = progress.Profile.hydraAutoUltimates };
                battle.EventRaised += OnBattleEvent;
                fightingHydra = attempt;
                settling = false;
                current = Screen.Battle;
                message = "";
                DrawBattle();
            }
            catch (Exception failure)
            {
                fightingHydra = null;
                current = Screen.HydraHub;
                hydraNotice = failure.Message;
                DrawHydra();
            }
        }

        void ConcludeHydraFight()
        {
            var attempt = fightingHydra;
            fightingHydra = null;
            try
            {
                var levels = GuildBossCatalog.Load().Levels;
                int wave = battle.WaveNumber - 1;
                long cleared = levels.Take(wave).Sum(row => (long)row.Health);
                var boss = battle.Enemies.First(f => f.UnitId == attempt.bossId);
                long damage = cleared + (long)Math.Floor(Math.Max(0, levels[wave].Health - boss.Health));
                progress.RecordHydraDamage(attempt.id, (int)Math.Min(attempt.damageCap, damage));
            }
            catch (Exception failure)
            {
                current = Screen.HydraHub;
                hydraNotice = failure.Message;
                DrawHydra();
                return;
            }
            OpenHydra();
        }

        void ShowHydraResult(HydraAttempt receipt)
        {
            if (receipt?.status != "finished") { DrawHydra(); return; }
            current = Screen.HydraResult;
            view.GuildHydraView.ShowHydraResult(receipt, hydra.souls);
        }
    }
}
