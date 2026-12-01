namespace BattleArena.Combat
{
    // Fourth-slot allied auras with one published faction tag. The actual tag,
    // growth and pet-attribute coefficient come from the assigned skill and its slot.
    public static class TaggedCompanionAuras
    {
        public static string AttributeFor(int petId)
        {
            switch (petId)
            {
                case 5109: case 5111: case 5121: case 5124: case 5126: case 5132:
                case 5135: case 5143: case 5157: case 5161: case 5163:
                    return "PHYSICAL_DAMAGE";
                case 5112: case 5119: case 5134: case 5136: case 5138:
                case 5142: case 5146: case 5148: case 5156:
                    return "MAGIC_STRENGTH";
                case 5115: case 5123:
                    return "PHYSICAL_ARMOR";
                case 5113: case 5116: case 5125: case 5128: case 5133:
                case 5145: case 5158: case 5166:
                    return "MAGIC_RESISTANCE";
                case 5117: case 5120: case 5130: case 5149:
                    return "PHYSICAL_CRIT";
                case 5103: case 5114: case 5131: case 5144: case 5151: case 5153:
                case 5155: case 5167:
                    return "MAGICAL_CRIT";
                case 5102: case 5122: case 5154:
                    return "HIT";
                case 5106:
                    return "DODGE";
                case 5147: case 5152:
                    return "VAMPIREV";
                case 5159: case 5164:
                    return "PHYSICAL_ARMOR_PENETRATION";
                case 5160:
                    return "IGNORE_MAGIC_RESISTANCE";
                default:
                    return string.Empty;
            }
        }

        // Zero denotes a pet outside this family, including the original three active pets.
        public static int MinimumVersion(int petId)
        {
            switch (AttributeFor(petId))
            {
                case "PHYSICAL_DAMAGE": case "MAGIC_STRENGTH": return 19;
                case "PHYSICAL_ARMOR": case "MAGIC_RESISTANCE": return 20;
                case "PHYSICAL_CRIT": case "MAGICAL_CRIT": return 22;
                case "HIT": case "DODGE": case "VAMPIREV":
                case "PHYSICAL_ARMOR_PENETRATION": case "IGNORE_MAGIC_RESISTANCE": return 23;
                default: return 0;
            }
        }

        public static bool Supports(int petId, int rulesVersion)
        {
            int minimum = MinimumVersion(petId);
            return minimum != 0 && rulesVersion >= minimum;
        }
    }
}
