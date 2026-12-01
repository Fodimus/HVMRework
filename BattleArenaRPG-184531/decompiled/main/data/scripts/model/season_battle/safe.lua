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

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress_target
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_progress
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2 <= L2_2
  return L3_2
end

L4_1.is_active = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_progress_target
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_progress
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L2_2 - L1_2
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.season_battle_settings
  L4_2 = L4_2.battle_pass_safe_coef
  L4_2 = L3_2 * L4_2
  return L4_2
end

L4_1.get_loot = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = nil
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2.by_id
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.additional_features
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = A0_2.tag
      if L12_2 == L13_2 then
        L1_2 = L7_2.level
      end
    end
  end
  return L1_2
end

L4_1.get_pass_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = {}
    return L2_2
  end
  L2_2 = {}
  L2_2.level_name = L1_2
  L3_2 = A0_2.tag
  L2_2.name = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_progress_target
  L3_2 = L3_2(L4_2)
  L2_2.progress_target = L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_battle_pass_donate_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.by_level
  L4_2 = L4_2[L1_2]
  L2_2.level = L4_2
  L4_2 = A0_2.root
  L4_2 = L4_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.current_season_def
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.safe_can_buy_progress
    L2_2.can_buy_progress = L5_2
  end
  return L2_2
end

L4_1.get_pass_def = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.has_battle_pass
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L4_1.is_unlocked = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.season_rewards
  L3_2 = L2_2
  L2_2 = L2_2.can_buy_pass
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L4_1.is_visible = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_visible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_progress_target
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = nil
  ::lbl_10::
  return L1_2
end

L4_1.get_show_progress = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.current_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.safe_progress_target
  end
  return L2_2
end

L4_1.get_progress_target = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_active
    L2_2 = L2_2(L3_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_loot
  L3_2 = L3_2(L4_2)
  if not L2_2 or L3_2 <= 0 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league_level
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = {}
  L7_2 = A0_2.tag
  L6_2.type = L7_2
  L6_2.level = L5_2
  L6_2.mechanics = "season_battle"
  L8_2 = A0_2
  L7_2 = A0_2.generate
  L9_2 = A1_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  return L7_2
end

L4_1.collect_rewards = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_loot
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.safe_params
  L2_2 = L2_2.by_variant_sorted
  L2_2 = #L2_2
  L3_2 = L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.safe_params
    L7_2 = L7_2.by_variant_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.soul
    if L1_2 >= L8_2 then
      L8_2 = L7_2.variant
      return L8_2
    end
  end
  L3_2 = 0
  return L3_2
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
  L6_2 = L6_2(L7_2)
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
  L11_2 = L11_2(L12_2)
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
