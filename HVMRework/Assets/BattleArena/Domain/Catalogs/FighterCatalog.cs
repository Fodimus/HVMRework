using System;
using System.Collections.Generic;
using BattleArena.Tables;

namespace BattleArena
{
    [Serializable]
    public struct TableNumber
    {
        public string key;
        public double value;
    }

    [Serializable]
    public struct TableText
    {
        public string key;
        public string value;
    }

    [Serializable]
    public struct TableFlag
    {
        public string key;
        public bool value;
    }

    // Field names match the published tables. List elements use Lua's one-based index.
    [Serializable]
    public sealed class TableFields
    {
        public TableNumber[] numbers = Array.Empty<TableNumber>();
        public TableText[] texts = Array.Empty<TableText>();
        public TableFlag[] flags = Array.Empty<TableFlag>();

        public IReadOnlyList<TableNumber> Numbers => numbers;
        public IReadOnlyList<TableText> Texts => texts;
        public IReadOnlyList<TableFlag> Flags => flags;

        public bool TryGetNumber(string key, out double value)
        {
            foreach (var field in numbers)
            {
                if (field.key != key) continue;
                value = field.value;
                return true;
            }
            value = default;
            return false;
        }

        public bool TryGetText(string key, out string value)
        {
            foreach (var field in texts)
            {
                if (field.key != key) continue;
                value = field.value;
                return true;
            }
            value = null;
            return false;
        }
    }

    [Serializable]
    public sealed class FighterSkill
    {
        public int id;
        public string sourceKey;
        public string russianName;
        public string russianDescription;
        public TableFields fields;

        public int Id => id;
        public string SourceKey => sourceKey;
        public string RussianName => russianName;
        public string RussianDescription => russianDescription;
        public string DisplayName => string.IsNullOrEmpty(russianName) ? sourceKey : russianName;
        public TableFields Fields => fields;
    }

    [Serializable]
    public sealed class SkillAssignment
    {
        public int skillId;
        public string iconPath;
        public TableFields fields;

        public int SkillId => skillId;
        public string IconPath => iconPath;
        public TableFields Fields => fields;
    }

    [Serializable]
    public sealed class FighterDefinition
    {
        public int unitId;
        public string sourceKey;
        public string russianName;
        public int unitType;
        public int basicSkillId;
        public string scriptPath;
        public string portraitPath;
        public string[] skillsReferencedInScript = Array.Empty<string>();
        public TableFields unitFields;
        public SkillAssignment[] assignedSkills = Array.Empty<SkillAssignment>();
        public TableFields[] observedCharacterCards = Array.Empty<TableFields>();

        public int UnitId => unitId;
        public string SourceKey => sourceKey;
        public string RussianName => russianName;
        public string DisplayName => string.IsNullOrEmpty(russianName) ? sourceKey : russianName;
        public int UnitType => unitType;
        public int BasicSkillId => basicSkillId;
        public string ScriptPath => scriptPath;
        public string PortraitPath => portraitPath;
        public IReadOnlyList<string> SkillsReferencedInScript => skillsReferencedInScript;
        public TableFields UnitFields => unitFields;
        public bool HasTag(string tag)
        {
            for (int i = 1; unitFields.TryGetText($"tags[{i}]", out var value); i++)
                if (value == tag) return true;
            return false;
        }
        public IReadOnlyList<SkillAssignment> AssignedSkills => assignedSkills;
        // Captured UI stats retain their displayed level, star count, rank, gear and evidence filename.
        public IReadOnlyList<TableFields> ObservedCharacterCards => observedCharacterCards;

    }

    [Serializable]
    public sealed class FighterCatalog
    {
        public FighterDefinition[] fighters = Array.Empty<FighterDefinition>();
        public FighterSkill[] skills = Array.Empty<FighterSkill>();
        private Dictionary<int, FighterDefinition> unitsById;
        private Dictionary<string, FighterDefinition> unitsByName;
        private Dictionary<int, FighterSkill> skillsById;

        public IReadOnlyList<FighterDefinition> Fighters => fighters;
        public IReadOnlyList<FighterSkill> Skills => skills;

        public static FighterCatalog Load() => GameData.Read<FighterCatalog>("BattleArena/Fighters");

        private void BuildIndex()
        {
            if (unitsById != null) return;
            unitsById = new Dictionary<int, FighterDefinition>(fighters.Length);
            unitsByName = new Dictionary<string, FighterDefinition>(fighters.Length, StringComparer.Ordinal);
            skillsById = new Dictionary<int, FighterSkill>(skills.Length);
            foreach (var entry in fighters)
            {
                unitsById.Add(entry.UnitId, entry);
                // A reused source name cannot identify a single unit. Its numeric ID can.
                if (!string.IsNullOrEmpty(entry.SourceKey))
                    unitsByName[entry.SourceKey] = unitsByName.ContainsKey(entry.SourceKey) ? null : entry;
            }
            foreach (var skill in skills) skillsById.Add(skill.Id, skill);
        }

        public bool TryGetFighter(int unitId, out FighterDefinition fighter)
        {
            BuildIndex();
            return unitsById.TryGetValue(unitId, out fighter);
        }

        public bool TryGetFighter(string sourceKey, out FighterDefinition fighter)
        {
            BuildIndex();
            fighter = null;
            return !string.IsNullOrEmpty(sourceKey) && unitsByName.TryGetValue(sourceKey, out fighter) && fighter != null;
        }

        public bool TryGetSkill(int skillId, out FighterSkill skill)
        {
            BuildIndex();
            return skillsById.TryGetValue(skillId, out skill);
        }
    }
}
