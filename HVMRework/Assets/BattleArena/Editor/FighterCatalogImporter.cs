using System.Collections.Generic;
using System.IO;
using UnityEditor.AssetImporters;
using BattleArena.Infrastructure;
using UnityEngine;

namespace BattleArena.Editor
{
    [ScriptedImporter(3, "battlefighters")]
    public sealed class FighterCatalogImporter : ScriptedImporter
    {
        public override void OnImportAsset(AssetImportContext context)
        {
            var asset = ScriptableObject.CreateInstance<FighterCatalogAsset>();
            try
            {
                var catalog = JsonUtility.FromJson<FighterCatalog>(File.ReadAllText(context.assetPath));
                asset.Assign(catalog);
                var unitIds = new HashSet<int>();
                var skillIds = new HashSet<int>();
                foreach (var skill in catalog.Skills)
                {
                    if (skill == null || !skillIds.Add(skill.Id))
                        throw new InvalidDataException("Every skill requires a distinct ID.");
                }
                foreach (var fighter in catalog.Fighters)
                {
                    if (fighter == null || !unitIds.Add(fighter.UnitId))
                        throw new InvalidDataException("Every fighter requires a distinct unit ID.");
                    if (!skillIds.Contains(fighter.BasicSkillId))
                        throw new InvalidDataException($"Unit {fighter.UnitId} references missing basic skill {fighter.BasicSkillId}.");
                    foreach (var slot in fighter.AssignedSkills)
                        if (!skillIds.Contains(slot.SkillId))
                            throw new InvalidDataException($"Unit {fighter.UnitId} references missing skill {slot.SkillId}.");
                }
                if (unitIds.Count == 0 || skillIds.Count == 0)
                    throw new InvalidDataException("The fighter catalog is empty.");
                context.AddObjectToAsset("catalog", asset);
                context.SetMainObject(asset);
            }
            catch
            {
                DestroyImmediate(asset);
                throw;
            }
        }
    }
}
