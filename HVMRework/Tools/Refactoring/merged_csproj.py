"""Writes PartialSplit.AllGame.csproj in the Unity project root: every script of Assets/BattleArena in one compilation
(all assemblies, editor and tests included), so PartialSplit can rewrite references across assemblies.
References and defines come from Unity's Assembly-CSharp-Editor.csproj, plus DEVELOPMENT_BUILD and UNITY_INCLUDE_TESTS."""
import re
from pathlib import Path

root = Path(__file__).resolve().parents[2]
source = (root / "Assembly-CSharp-Editor.csproj").read_text(encoding="utf-8")
defines = re.search(r"<DefineConstants>([^<]*)</DefineConstants>", source).group(1) + ";DEVELOPMENT_BUILD;UNITY_INCLUDE_TESTS"
hints = re.findall(r"<HintPath>([^<]*)</HintPath>", source)
nunit = next(p for p in (root / "Library/PackageCache").rglob("nunit.framework.dll") if "net40" in str(p))
files = sorted(str(p.relative_to(root)) for p in (root / "Assets/BattleArena").rglob("*.cs") if "~" not in str(p))
lines = ["<Project>", "  <PropertyGroup>", f"    <DefineConstants>{defines}</DefineConstants>", "  </PropertyGroup>", "  <ItemGroup>"]
lines += [f'    <Compile Include="{f}" />' for f in files]
lines += ["  </ItemGroup>", "  <ItemGroup>"]
lines += [f'    <Reference Include="r{i}"><HintPath>{h}</HintPath></Reference>' for i, h in enumerate(hints + [str(nunit)])]
lines += ["  </ItemGroup>", "</Project>"]
(root / "PartialSplit.AllGame.csproj").write_text("\n".join(lines), encoding="utf-8")
print(len(files), "files")
