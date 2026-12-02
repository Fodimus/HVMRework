#!/bin/sh
# Re-runnable: splits the large partial classes of the game into cores and components.
set -e
cd "$(dirname "$0")"
P="D:/Ripoff/HVMRework/HVMRework/PartialSplit.AllGame.csproj"
G="D:/Ripoff/HVMRework/HVMRework/Assets/BattleArena"
run() { dotnet run --no-build -- "$P" "$@" 2>&1 | grep -v "^  " | tail -6; }

# The conditional test-time field moves into the core first (a moved field cannot carry #if/#endif).
python - "$G" <<'EOF'
import sys
from pathlib import Path
g = Path(sys.argv[1])
p = g / "Application/Gameplay/CityEvents/CityEventProgress.cs"
t = p.read_text(encoding="utf-8-sig")
block = "#if DEVELOPMENT_BUILD || UNITY_EDITOR\n        internal static DateTimeOffset? CityEventTestTime;\n#endif\n"
if block in t:
    p.write_text(t.replace(block, "", 1), encoding="utf-8")
    c = g / "Application/Gameplay/Progression/CampaignProgress.cs"
    s = c.read_text(encoding="utf-8-sig")
    anchor = "        readonly BattleArena.Ports.IClock clock;\n"
    s = s.replace(anchor, anchor + "#if DEVELOPMENT_BUILD || UNITY_EDITOR\n        // Fixed city event time for development checks.\n        internal static DateTimeOffset? CityEventTestTime;\n#endif\n", 1)
    c.write_text(s, encoding="utf-8")
EOF

run BattleArena.Online.LocalGuildClient Assets/BattleArena/Online/LocalGuildClient.cs --keep-fields --apply
run BattleArena.Progression.CampaignProgress Assets/BattleArena/Application/Gameplay/Progression/CampaignProgress.cs --keep-fields --apply
run BattleArena.Progression.PlayerJourney Assets/BattleArena/Application/Gameplay/Progression/PlayerJourney.cs --keep-fields --fresh --apply
run BattleArena.Combat.BattleSession Assets/BattleArena/Domain/Combat/BattleSession.cs --keep-fields --apply
run BattleArena.Verification.CampaignPlayerCheck Assets/BattleArena/DevTools/Verification/CampaignPlayerCheck.cs --keep-fields --apply
run BattleArena.Progression.HeroProgress Assets/BattleArena/Application/Gameplay/Progression/PlayerJourney.cs --keep-fields --fresh --apply
run BattleArena.Combat.BattleFighter Assets/BattleArena/Domain/Combat/BattleFighter.cs --keep-fields --apply
run BattleArena.Combat.CompanionState Assets/BattleArena/Domain/Combat/BattleSession.Companion.cs --keep-fields --apply
run BattleArena.Combat.BattleProjectile Assets/BattleArena/Domain/Combat/BattleSession.Projectiles.cs --keep-fields --apply
run BattleArena.Online.GuildScreenFlow Assets/BattleArena/Online/GuildScreenFlow.cs --keep-fields --apply
run BattleArena.Presentation.FigureAnimation Assets/BattleArena/Presentation/BattleFigureAnimation.cs --keep-fields --apply
