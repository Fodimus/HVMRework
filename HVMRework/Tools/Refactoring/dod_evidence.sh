#!/bin/sh
# Prints the static evidence for the refactoring goal (Docs/Цели/Рефакторинг архитектуры.md, «Текст goal»):
# forbidden patterns, packages, GreenT module use through ports, Resources size, assemblies, UnityData.cs.
cd "$(dirname "$0")/../.." || exit 1

echo "== 4. Forbidden patterns outside DevTools, Editor, Composition and the documented exceptions"
EXCLUDES=$(python - <<'EOF'
import re
lines = open("Docs/Цели/Исключения архитектуры.md", encoding="utf-8").read().split("\n")
start = lines.index("## Постоянные")
paths = []
for line in lines[start + 1:]:
    if line.startswith("## "): break
    m = re.match(r"^\|\s*`([^`]+)`", line)
    if m: paths.append(m.group(1).replace("/**", ""))
print(" ".join(":(glob,exclude)HVMRework/" + p + ("/**" if not p.endswith(".cs") else "") for p in paths))
EOF
)
for pattern in "partial class CampaignGame" "partial class CampaignView" "Resources.Load" "DateTime.Now" "DateTime.UtcNow" \
               "async void" "StartCoroutine" "new HttpClient" "JsonUtility" "FindObjectOfType"; do
  # shellcheck disable=SC2086
  count=$(git -C .. grep -n "$pattern" -- HVMRework/Assets/BattleArena \
      ':(glob,exclude)HVMRework/Assets/BattleArena/DevTools/**' ':(glob,exclude)HVMRework/Assets/BattleArena/**/Editor/**' \
      ':(glob,exclude)HVMRework/Assets/BattleArena/Composition/**' $EXCLUDES | wc -l)
  echo "$pattern: $count"
done

echo "== 5. Packages in the manifest"
grep -E '"com\.(modesttree\.zenject|greent\.modules|cysharp\.unitask|unity\.addressables)"' Packages/manifest.json

echo "== 5. GreenT modules behind ports (Infrastructure adapters)"
for module in Saves ConfigTools Net Currency Localization Analytics Addressables Dates Steam; do
  files=$(grep -rl "GreenT.Modules.$module\|GreenT.Modules.Configs" Assets/BattleArena/Infrastructure Assets/BattleArena/Composition 2>/dev/null | \
      grep -l "" | xargs -r grep -l "GreenT.Modules.$module" 2>/dev/null | sed 's|Assets/BattleArena/||' | tr '\n' ' ')
  echo "$module: $files"
done

echo "== 6. Resources size"
du -sh Assets/Resources Assets/BattleArena/Composition/Resources 2>/dev/null
find Assets -type d -name Resources -not -path "*/Library/*" | while read -r d; do du -sk "$d"; done

echo "== 6. Assembly definitions"
find Assets LocalPackages -name "*.asmdef" | sort
echo "asmref:"; find Assets -name "*.asmref" | wc -l
echo "Assembly-CSharp outputs:"; ls Library/ScriptAssemblies | grep -i "^Assembly-CSharp" || echo "(none)"

echo "== 3. UnityData.cs"
test -e Tools/ArenaReplay/UnityData.cs && echo "exists" || echo "absent"
