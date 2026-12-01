local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.drop_with_arena"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = {}
L4_1.tag = "battle_pass_safe"
L5_1 = L3_1.add_artifact_item
L4_1.add_artifact_item = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.model
  L2_2 = L2_2.guild_battle_pass_rewards
  L3_2 = L2_2
  L2_2 = L2_2.get_safe_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.personal_progress_target
  end
  return L3_2
end

L4_1.get_progress_target = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_progress_target
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A1_2.model
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.get_progress
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = L3_2 - L2_2
  L6_2 = 0
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.guild_bp_settings
  L5_2 = L5_2.safe_personal_coef
  L5_2 = L4_2 * L5_2
  return L5_2
end

L4_1.get_loot = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_loot
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 <= 0 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league_level
  L5_2 = A1_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = {}
  L6_2 = A0_2.tag
  L5_2.type = L6_2
  L5_2.level = L4_2
  L5_2.mechanics = "guild_bp"
  L7_2 = A0_2
  L6_2 = A0_2.generate
  L8_2 = A1_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  return L6_2
end

L4_1.collect_rewards = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_loot
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.guild_bp_safe_params
  L3_2 = L3_2.by_variant_sorted
  L3_2 = #L3_2
  L4_2 = L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L0_1.guild_bp_safe_params
    L8_2 = L8_2.by_variant_sorted
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.soul
    if L2_2 >= L9_2 then
      L9_2 = L8_2.variant
      return L9_2
    end
  end
  L4_2 = 0
  return L4_2
end

L4_1.get_variants = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = {}
  L4_2 = assert
  L5_2 = L0_1.chest_types
  L5_2 = L5_2.by_type
  L6_2 = A2_2.type
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2.level
  L7_2 = A0_2
  L6_2 = A0_2.get_variants
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 == 0 then
    return L3_2
  end
  L7_2 = A2_2.mechanics
  L8_2 = L4_2.drop_line
  L9_2 = {}
  L9_2.probe = 100
  L10_2 = L1_1.drop_type
  L10_2 = L10_2.soul_stone
  L9_2.drop_type = L10_2
  L9_2.count = 1
  L10_2 = L2_1
  L11_2 = {}
  L12_2 = A1_2.rand
  L11_2.rand = L12_2
  L12_2 = A1_2.exec_time
  L11_2.at = L12_2
  L11_2.level = L5_2
  L10_2 = L10_2(L11_2)
  L12_2 = A0_2
  L11_2 = A0_2.get_loot
  L13_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = 1
  L13_2 = L6_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L10_2
    L16_2 = L10_2.generate
    L18_2 = L3_2
    L19_2 = L9_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    if not L16_2 then
      break
    end
    L17_2 = #L3_2
    if L11_2 <= L17_2 then
      break
    end
  end
  L12_2 = #L3_2
  if 0 < L12_2 then
    L12_2 = #L3_2
    L11_2 = L11_2 - L12_2
    L12_2 = 0
    while 0 < L11_2 do
      L13_2 = math
      L13_2 = L13_2.fmod
      L14_2 = L12_2
      L15_2 = #L3_2
      L13_2 = L13_2(L14_2, L15_2)
      L13_2 = L13_2 + 1
      L14_2 = L3_2[L13_2]
      L15_2 = L3_2[L13_2]
      L15_2 = L15_2.amount
      L15_2 = L15_2 + 1
      L14_2.amount = L15_2
      L11_2 = L11_2 - 1
      L12_2 = L12_2 + 1
    end
  end
  L12_2 = L4_1.add_artifact_item
  L13_2 = A1_2
  L14_2 = L3_2
  L12_2(L13_2, L14_2)
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.stats
  L13_2 = L12_2
  L12_2 = L12_2.on_chest_opened
  L14_2 = L7_2
  L15_2 = L8_2
  L16_2 = nil
  L12_2(L13_2, L14_2, L15_2, L16_2)
  return L3_2
end

L4_1.generate = L5_1
return L4_1
