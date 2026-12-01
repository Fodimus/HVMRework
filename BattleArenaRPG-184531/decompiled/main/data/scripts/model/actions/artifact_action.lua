local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.actions.bulks_action"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = L2_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)
L5_1.name = "artifact"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.get_active_def_at
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.active_started_at
  if L4_2 ~= 0 then
    L4_2 = A0_2.active_started_at
    L4_2 = A1_2 - L4_2
    L5_2 = L0_1.settings
    L5_2 = L5_2.action_artifact_active_len
    if L4_2 < L5_2 then
      if A2_2 then
        L4_2 = A2_2 - A1_2
        L5_2 = A0_2.active_started_at
        A2_2 = L4_2 + L5_2
      end
      A1_2 = A0_2.active_started_at
      L4_2 = L5_1.baseclass
      L4_2 = L4_2.get_active_def_at
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if not L4_2 then
        L4_2 = L3_2
      end
      return L4_2
    end
  end
  return L3_2
end

L5_1.get_active_def_at = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.active_started_at
  if L4_2 ~= 0 then
    L4_2 = A0_2.active_started_at
    L4_2 = A1_2 - L4_2
    L5_2 = L0_1.settings
    L5_2 = L5_2.action_artifact_active_len
    if L4_2 < L5_2 then
      L4_2 = L1_1.artifact_action_state
      L4_2 = L4_2.active
      return L4_2
    end
  end
  L4_2 = A0_2.silent_started_at
  if L4_2 ~= 0 then
    L4_2 = A2_2 or L4_2
    if not A2_2 then
      L4_2 = L5_1.baseclass
      L4_2 = L4_2.get_info
      L5_2 = A0_2
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
    end
    L5_2 = A0_2.silent_started_at
    L5_2 = A1_2 - L5_2
    L6_2 = L4_2.def
    L6_2 = L6_2.length
    if L5_2 < L6_2 then
      L5_2 = L1_1.artifact_action_state
      L5_2 = L5_2.silent
      return L5_2
    end
  end
  L4_2 = L1_1.artifact_action_state
  L4_2 = L4_2.disabled
  return L4_2
end

L5_1.get_action_state = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.artifact_level_start
  if L2_2 < L3_2 then
    L2_2 = {}
    L2_2.active = false
    L3_2 = {}
    L2_2.def = L3_2
    L3_2 = A0_2.name
    L2_2.name = L3_2
    return L2_2
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  L5_2 = A0_2
  L4_2 = A0_2.get_action_state
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = L0_1.settings
  L6_2 = L6_2.action_artifact_change_sale_level
  if L5_2 >= L6_2 then
    L5_2 = L2_1.wraptable
    L6_2 = L3_2
    L7_2 = {}
    L8_2 = L3_2.hight_sale_id
    L7_2.sale_id = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  L5_2 = L0_1.sales
  L5_2 = L5_2.by_id
  L6_2 = L3_2.sale_id
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.artifact_action_state
  L6_2 = L6_2.active
  if L4_2 == L6_2 then
    L6_2 = L2_1.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L0_1.units
    L9_2 = L9_2.by_id
    L10_2 = A0_2.unit_id
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2.soul_stone_id
    L8_2.item_id = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    L6_2 = {}
    L7_2 = L3_2.name
    L6_2.name = L7_2
    L6_2.def = L3_2
    L6_2.sale_def = L5_2
    L6_2.mul = 1
    L6_2.active = true
    L7_2 = A0_2.active_started_at
    L6_2.start_at = L7_2
    L7_2 = A0_2.active_started_at
    L8_2 = L0_1.settings
    L8_2 = L8_2.action_artifact_active_len
    L7_2 = L7_2 + L8_2
    L6_2.end_at = L7_2
    return L6_2
  else
    L6_2 = {}
    L7_2 = L3_2.name
    L6_2.name = L7_2
    L6_2.def = L3_2
    L6_2.mul = 1
    L6_2.sale_def = L5_2
    L6_2.active = false
    return L6_2
  end
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.silent_started_at
  L4_2 = L2_2.start_at
  if L3_2 >= L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.silent_started_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_2.def
  L4_2 = L4_2.length
  if L3_2 < L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.action_settings
  L4_2 = L4_2.artifact_level_start
  if L3_2 < L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 100 then
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L5_1.need_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.bulk_can_be_given_from
  if L2_2 == 0 then
    L2_2 = A0_2.active_started_at
    return L2_2
  end
  L2_2 = A0_2.bulk_can_be_given_from
  return L2_2
end

L5_1.get_bulk_from_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.get_info
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "artiact action start"
  L6_2 = A1_2
  L7_2 = L3_2.start_at
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.start_at
  A0_2.silent_started_at = L4_2
  L4_2 = L2_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random
  L6_2 = 1
  L7_2 = L0_1.settings
  L7_2 = L7_2.action_artifact_max_chest_num
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.chosen_chest = L4_2
  A0_2.opened_chests = 0
  L5_2 = A0_2
  L4_2 = A0_2.set_items_to_give
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L5_1.start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_random_hero
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.unit_id = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_used_recently
  L4_2 = A0_2.unit_id
  L2_2(L3_2, L4_2)
  A0_2.active_started_at = A1_2
  A0_2.last_bulk_reward_taken = 0
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "artiact CHOSEN"
  L4_2 = A0_2.unit_id
  L2_2(L3_2, L4_2)
end

L5_1.start_active = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.active
  if L6_2 then
    L6_2 = L4_2.def
    L6_2 = L6_2.id
    L7_2 = L5_2.def
    L7_2 = L7_2.id
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L6_2 = false
  return L6_2
end

L5_1.action_with_bulk_still_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league_level
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L4_2[L2_2] = L6_2
  L6_2 = L2_2 + 1
  L7_2 = {}
  L4_2[L6_2] = L7_2
  L6_2 = {}
  L5_2[L2_2] = L6_2
  L6_2 = L2_2 + 1
  L7_2 = {}
  L5_2[L6_2] = L7_2
  L6_2 = ipairs
  L7_2 = L0_1.units
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L4_1.can_be_dropped
    L12_2 = L10_2
    L13_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L10_2.no_drop
      if not L11_2 then
        L11_2 = L10_2.get_level
        if L2_2 <= L11_2 then
          L11_2 = L10_2.get_level
          L12_2 = L2_2 + 1
          if L11_2 <= L12_2 then
            L11_2 = L4_1.is_hero_under_generate_conditions
            L12_2 = A0_2
            L13_2 = L10_2.id
            L14_2 = A1_2
            L11_2 = L11_2(L12_2, L13_2, L14_2)
            if not L11_2 then
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = L10_2.get_level
              L12_2 = L4_2[L12_2]
              L13_2 = L10_2.id
              L11_2(L12_2, L13_2)
            else
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = L10_2.get_level
              L12_2 = L5_2[L12_2]
              L13_2 = L10_2.id
              L11_2(L12_2, L13_2)
            end
          end
        end
      end
    end
  end
  L6_2 = {}
  L7_2 = L2_2 + 1
  L7_2 = L4_2[L7_2]
  L7_2 = L7_2[1]
  if L7_2 then
    L7_2 = L2_2 + 1
    L6_2 = L4_2[L7_2]
  else
    L7_2 = L4_2[L2_2]
    L7_2 = L7_2[1]
    if L7_2 then
      L6_2 = L4_2[L2_2]
    else
      L7_2 = L2_2 + 1
      L7_2 = L5_2[L7_2]
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = L2_2 + 1
        L6_2 = L5_2[L7_2]
      else
        L6_2 = L5_2[L2_2]
      end
    end
  end
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[artifact] generated low random unit"
  L9_2 = #L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L5_1.choose_low_random_units = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.artifact
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.def
  L4_2 = A0_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league_level
  L6_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L3_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.league
    if L4_2 < L12_2 then
      L12_2 = ipairs
      L13_2 = L11_2.units
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = A0_2.model
        L17_2 = L17_2.heroes
        L17_2 = L17_2[L16_2]
        L18_2 = L17_2.level
        if L18_2 == 0 then
          L18_2 = A0_2.model
          L18_2 = L18_2.actions
          L19_2 = L18_2
          L18_2 = L18_2.was_hero_used_recently
          L20_2 = L16_2
          L21_2 = A1_2
          L18_2 = L18_2(L19_2, L20_2, L21_2)
          if not L18_2 then
            L18_2 = table
            L18_2 = L18_2.insert
            L19_2 = L6_2
            L20_2 = L16_2
            L18_2(L19_2, L20_2)
          end
        end
      end
    end
  end
  L7_2 = L6_2[1]
  if not L7_2 then
    L7_2 = L5_1.choose_low_random_units
    L8_2 = A0_2
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  end
  return L6_2
end

L5_1.choose_hero_low_level = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.get_hero_variants
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = L5_1.choose_hero_low_level
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.team
  L7_2 = L7_2.level
  L8_2 = L0_1.settings
  L8_2 = L8_2.action_artifact_change_sale_level
  L7_2 = L7_2 < L8_2
  L8_2 = true
  L9_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = L2_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random_element
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L5_1.get_random_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.used_units
  if L2_2 == 0 then
    A0_2.used_units = A1_2
  else
    L2_2 = 1
    L3_2 = tostring
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L4_2 = string
    L4_2 = L4_2.gmatch
    L5_2 = tostring
    L6_2 = A0_2.used_units
    L5_2 = L5_2(L6_2)
    L6_2 = "([^;]+)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = L0_1.settings
      L8_2 = L8_2.action_hero_rotation_count
      if L2_2 >= L8_2 then
        break
      end
      L8_2 = L3_2
      L9_2 = ";"
      L10_2 = L7_2
      L3_2 = L8_2 .. L9_2 .. L10_2
      L2_2 = L2_2 + 1
    end
    A0_2.used_units = L3_2
  end
end

L5_1.set_used_recently = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.settings
  L2_2 = L2_2.enable_weekly_hero_offer
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.get_context
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.weekly_hero
    L3_2 = L3_2.hero_id
    if L3_2 == A1_2 then
      L3_2 = true
      return L3_2
    end
  end
  L2_2 = A0_2.used_units
  if L2_2 ~= 0 then
    L2_2 = L0_1.settings
    L2_2 = L2_2.action_hero_rotation_count
    if L2_2 ~= 0 then
      goto lbl_25
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_25::
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.used_units
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.was_used_recently = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.action_artifact_items_in_pack
  if L2_2 == 0 then
    L2_2 = {}
    return L2_2
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = L0_1.hero_equipment_slots
  L4_2 = L4_2.by_id
  L5_2 = A0_2.unit_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.ranks
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    if 1 < A1_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_bonus_items_by_rank
      L7_2 = A1_2 - 1
      return L5_2(L6_2, L7_2)
    else
      return
    end
  end
  L5_2 = 1
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = "equip"
    L10_2 = L8_2
    L11_2 = "_id"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = L4_2[L9_2]
    L11_2 = L3_2[L10_2]
    if not L11_2 then
      L3_2[L10_2] = true
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L0_1.items
      L13_2 = L13_2.by_id
      L13_2 = L13_2[L10_2]
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L2_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.enhance_value
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.enhance_value
    if not L3_3 then
      L3_3 = 0
    end
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = #L2_2
  L7_2 = 1
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L0_1.action_settings
  L9_2 = L9_2.action_artifact_items_in_pack
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = {}
    L14_2 = L2_2[L10_2]
    L14_2 = L14_2.id
    L13_2.id = L14_2
    L14_2 = L0_1.action_settings
    L14_2 = L14_2.action_artifact_item_count
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L7_2 = 1
  while true do
    L8_2 = #L5_2
    L9_2 = L0_1.action_settings
    L9_2 = L9_2.action_artifact_items_in_pack
    if not (L8_2 < L9_2) then
      break
    end
    L7_2 = L7_2 + 1
    if L6_2 < L7_2 then
      L7_2 = 1
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L5_2
    L10_2 = {}
    L11_2 = L2_2[L7_2]
    L11_2 = L11_2.id
    L10_2.id = L11_2
    L11_2 = L0_1.action_settings
    L11_2 = L11_2.action_artifact_item_count
    L10_2.amount = L11_2
    L8_2(L9_2, L10_2)
  end
  return L5_2
end

L5_1.get_bonus_items_by_rank = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.unit_id
  return L2_2
end

L5_1.get_hero_id = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.artifact_action_state
  L3_2 = L3_2.silent
  L3_2 = L2_2 == L3_2
  return L3_2
end

L5_1.is_silent = L6_1
return L5_1
