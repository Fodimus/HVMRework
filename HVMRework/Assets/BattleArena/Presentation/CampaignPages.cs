using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class CampaignPage
    {
        public string Title, Profile, ChapterName;
        public StageCard[] Stages = Array.Empty<StageCard>();
        public string Energy;
        public long Gold;
        public bool Muted;
        public Func<bool> ToggleSound;
        public Func<int,EpisodeTrophy[]> Drops;
        public Action OpenSecretMission;
        public Func<long> SecretMissionTimeLeft;
    }

    public sealed class StageCard
    {
        public int Id, Number, Stars, RegionLevelNeeded, PrerequisiteDifficulty;
        public EpisodePortrait StoryBoss;
        public int Chapter = 1, Difficulty = 1;
        public string Name, ChapterName;
        public bool Unlocked, Completed;
    }

    public sealed class SquadPage
    {
        public string StageName, Profile, ConfirmText;
        public int Capacity;
        public string AutoBattleText;
        public bool? AutoUltimates;
        public bool CanAutoBattle;
        public long AutoBattleSequence;
        public int AutoBattleStage;
        public FighterCard Boss;
        public FighterCard[] Fighters = Array.Empty<FighterCard>();
        public bool CanFight;
    }

    public sealed class FighterCard
    {
        public bool StarterCostume;
        public int Id;
        public string Name, Detail;
        public Texture2D Portrait;
        public bool Selected;
    }

    public sealed class BattlePage
    {
        public bool Replay;
        public bool CampaignHud, FirstEpisode, Introductory;
        public int EarnedGold, EarnedLoot;
        public string StageName, BackgroundKey, Message, ArenaOpponent, WaveCaption, Score, BossHealth;
        public string ArenaAlly;
        public ArenaPlayerCard ArenaAllyCard,ArenaOpponentCard;
        public int ArenaAllyLevel, ArenaEnemyLevel;
        public Texture2D ArenaEnemyAvatar;
        public bool ArenaAutomatic;
        public int Wave, WaveCount;
        public CombatPetCard AllyPet,EnemyPet;
        // Negative time hides the timer for modes without a time limit.
        public float TimeRemaining = -1f;
        public CombatCard[] Allies = Array.Empty<CombatCard>(), Enemies = Array.Empty<CombatCard>();
    }

    public sealed class CombatPetCard
    {
        public int Id;
        public long Tick, LastCastTick;
        public string Name,Clock;
        public Texture2D Portrait;
        public int TargetIndex=-1;
        public bool TargetAllied;
    }

    public sealed class CombatCard
    {
        public bool StarterCostume;
        public int Id;
        public int Level, Stars, FormationOrder;
        public string Name, UltimateName, MovementStatus;
        public Texture2D Portrait, SkillIcon;
        public float Health, MaxHealth, Energy, MaxEnergy;
        public float VisualScale = 1f;
        public bool CanUltimate, Stunned, Hired;
        public int SummonInstance, SummonerIndex, FigureForm;
    }

    public sealed class ResultPage
    {
        public bool Victory, CanContinue;
        public string StageName, Summary, Reward, BackText;
    }
}
