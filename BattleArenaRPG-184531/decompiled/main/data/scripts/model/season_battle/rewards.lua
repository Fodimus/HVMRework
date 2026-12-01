local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.rewards
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = nil
  ::lbl_11::
  return L2_2
end

L4_1.get_defs_list = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.rewards_by_progress
  end
  return L2_2
end

L4_1.get_sort_defs_list = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L4_2 = A0_2
  L3_2 = A0_2.get_sort_defs_list
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.can_be_showed
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = #L1_2
      if L7_2 ~= 0 then
        L7_2 = #L1_2
        L7_2 = L1_2[L7_2]
        L7_2 = L7_2.progress_target
        L8_2 = L6_2.progress_target
        if L7_2 == L8_2 then
          goto lbl_31
        end
      end
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = {}
      L10_2 = L6_2.progress_target
      L9_2.progress_target = L10_2
      L7_2(L8_2, L9_2)
      ::lbl_31::
      L7_2 = {}
      L8_2 = L6_2.id
      L7_2.id = L8_2
      L7_2.def = L6_2
      L8_2 = L6_2.id
      L8_2 = A0_2[L8_2]
      L7_2.model = L8_2
      L8_2 = L6_2.is_big
      if L8_2 then
        L9_2 = #L1_2
        L9_2 = L1_2[L9_2]
        L9_2.is_big = L8_2
      end
      L9_2 = #L1_2
      L9_2 = L1_2[L9_2]
      L10_2 = L6_2.level_name
      L9_2[L10_2] = L7_2
    end
  end
  return L1_2
end

L4_1.get_list = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.level
  L2_2 = L2_2.show_without_pass
  if not L2_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.season_battle
    L3_2 = L2_2
    L2_2 = L2_2.has_battle_pass
    L4_2 = A1_2.level_name
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.can_buy_pass
      L4_2 = A1_2.level_name
      L2_2 = L2_2(L3_2, L4_2)
    end
  end
  return L2_2
end

L4_1.can_be_showed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L4_1.get = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_defs_list
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.by_id
    L3_2 = L3_2[A1_2]
  end
  return L3_2
end

L4_1.get_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_defs_list
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.id
  L3_2 = L3_2 + 1
  L4_2 = L2_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.progress_target
    L9_2 = A1_2.def
    L9_2 = L9_2.progress_target
    if L8_2 > L9_2 then
      L8_2 = A0_2[L6_2]
      return L8_2
    end
  end
  L3_2 = nil
  return L3_2
end

L4_1.get_next = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_sort_defs_list
  L2_2 = L2_2(L3_2)
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L8_2 = L7_2.progress_target
    L9_2 = A1_2.progress_target
    if L8_2 < L9_2 then
      L8_2 = A1_2.can_buy_progress
      if L8_2 then
        L8_2 = L7_2.can_buy_progress
        if L8_2 then
          return L7_2
        end
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L4_1.get_previous_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.level
  L2_2 = L2_2.donate_id
  if not L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.ds
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.has_battle_pass
  L5_2 = A1_2.level_name
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L4_1.can_take = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.ds
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.state
  L2_2 = L2_2.progress
  L4_2 = A0_2
  L3_2 = A0_2.get_defs_list
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = ipairs
  L5_2 = L3_2.by_id_sorted
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.progress_target
    if L2_2 >= L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.can_take
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L8_2.id
        L9_2 = A0_2[L9_2]
        L9_2 = L9_2.taken_at
        if L9_2 == 0 then
          L9_2 = true
          return L9_2
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L4_1.has_available = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_sort_defs_list
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  L2_2 = L2_2.progress_target
  return L2_2
end

L4_1.get_max_progress = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_list
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  L2_2 = L2_2.progress_target
  return L2_2
end

L4_1.get_max_show_progress = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
end

L4_1.reset = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A1_2 == "golden" then
    L2_2 = true
    return L2_2
  end
  L2_2 = nil
  L3_2 = pairs
  L5_2 = A0_2
  L4_2 = A0_2.get_defs_list
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L1_1.extra_reward_type
    L9_2 = L9_2.battle_pass_unlock
    if L8_2 == L9_2 then
      L8_2 = L7_2.reward_tag
      if L8_2 == A1_2 then
        L2_2 = L7_2.id
        break
      end
    end
  end
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = A0_2[L2_2]
    L3_2 = L3_2.taken_at
    L3_2 = 0 < L3_2
  end
  return L3_2
end

L4_1.can_buy_pass = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.season_battle_safe
  L4_2 = L2_2
  L3_2 = L2_2.is_visible
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_progress_target
    L3_2 = L3_2(L4_2)
    L4_2 = A1_2.progress_target
    if L3_2 > L4_2 then
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = true
  return L3_2
end

L4_1.is_last = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2[A1_2]
  L3_2 = L2_2.taken_at
  L3_2 = 0 < L3_2
  L4_2 = not L3_2
  return L4_2
end

L4_1.is_available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_defs_list
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L1_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L7_2.reward_id
      if L8_2 == A1_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.have_item = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_battle
  L3_2 = L3_2.state
  L3_2 = L3_2.progress
  L5_2 = A0_2
  L4_2 = A0_2.get_defs_list
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = ipairs
  L6_2 = L4_2.by_id_sorted
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.progress_target
    if L3_2 >= L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.can_take
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L10_2 = L9_2.id
        L10_2 = A0_2[L10_2]
        L10_2 = L10_2.taken_at
        if L10_2 == 0 then
          L11_2 = A0_2
          L10_2 = A0_2.collect_reward
          L12_2 = A1_2
          L13_2 = L9_2
          L14_2 = A2_2
          L10_2(L11_2, L12_2, L13_2, L14_2)
        end
      end
    end
  end
end

L4_1.collect_rewards = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A2_2.reward_type
  L5_2 = L1_1.extra_reward_type
  L5_2 = L5_2.pair_chest
  if L4_2 == L5_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.pair_chests
    L5_2 = A2_2.reward_id
    L4_2 = L4_2[L5_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_available_to_get_now
    L7_2 = A1_2.exec_time
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L7_2 = A3_2.throw
      L8_2 = "chest is not available: "
      L9_2 = L6_2
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
    L8_2 = L4_2
    L7_2 = L4_2.on_chest_got
    L9_2 = A1_2.exec_time
    L11_2 = L4_2
    L10_2 = L4_2.is_play_along
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    A3_2.force_checker = "chest_select"
  else
    L4_2 = A2_2.reward_type
    L5_2 = L1_1.extra_reward_type
    L5_2 = L5_2.perk
    if L4_2 == L5_2 then
      L4_2 = A1_2.ds
      L4_2 = L4_2.perks
      L5_2 = L4_2
      L4_2 = L4_2.add
      L6_2 = L0_1.perks
      L6_2 = L6_2.by_id
      L7_2 = A2_2.reward_id
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.name
      L4_2(L5_2, L6_2)
    else
      L4_2 = A2_2.reward_type
      L5_2 = L1_1.extra_reward_type
      L5_2 = L5_2.battle_pass_unlock
      if L4_2 == L5_2 then
      else
        L4_2 = A2_2.reward_type
        L5_2 = L1_1.reward_type
        L5_2 = L5_2.skin
        if L4_2 == L5_2 then
          L4_2 = table
          L4_2 = L4_2.insert
          L5_2 = A3_2.rewards
          L6_2 = {}
          L7_2 = A2_2.reward_id
          L6_2.id = L7_2
          L7_2 = A2_2.reward_type
          L6_2.type = L7_2
          L6_2.amount = 1
          L4_2(L5_2, L6_2)
        else
          L4_2 = A2_2.reward_type
          L5_2 = L1_1.extra_reward_type
          L5_2 = L5_2.skin_chest
          if L4_2 == L5_2 then
            L4_2 = A2_2.reward_tag
            if L4_2 ~= "" then
              L4_2 = A1_2.ds
              L4_2 = L4_2.user
              L4_2 = L4_2.pvp_arena
              L5_2 = L4_2
              L4_2 = L4_2.get_current_league
              L6_2 = A1_2.exec_time
              L4_2 = L4_2(L5_2, L6_2)
              L5_2 = 1
              L6_2 = L0_1.pvp_arena_leagues
              L6_2 = L6_2.by_id
              L6_2 = L6_2[L4_2]
              if L6_2 then
                L7_2 = L6_2.chest_level
                L5_2 = L7_2 or L5_2
                if not L7_2 then
                end
              end
              L7_2 = L2_1.generate
              L8_2 = A1_2
              L9_2 = {}
              L10_2 = A2_2.reward_tag
              L9_2.type = L10_2
              L9_2.level = L5_2
              L9_2.mechanics = "battle_pass"
              L10_2 = A3_2
              L7_2 = L7_2(L8_2, L9_2, L10_2)
              L8_2 = {}
              L9_2 = A2_2.reward_tag
              L8_2.type = L9_2
              L8_2.level = L5_2
              L8_2.rewards = L7_2
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = A3_2.chests
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
              L9_2 = ipairs
              L10_2 = L7_2 or L10_2
              if not L7_2 then
                L10_2 = {}
              end
              L9_2, L10_2, L11_2 = L9_2(L10_2)
              for L12_2, L13_2 in L9_2, L10_2, L11_2 do
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = A3_2.chests_rewards
                L16_2 = L13_2
                L14_2(L15_2, L16_2)
              end
          end
          else
            L4_2 = A2_2.reward_type
            L5_2 = L1_1.extra_reward_type
            L5_2 = L5_2.rune_rnd
            if L4_2 == L5_2 then
              L4_2 = tonumber
              L5_2 = A2_2.reward_tag
              L4_2 = L4_2(L5_2)
              L5_2 = L3_1.get_rnd_runes
              L6_2 = A1_2
              L7_2 = L4_2
              L8_2 = A2_2.reward_amount
              L5_2 = L5_2(L6_2, L7_2, L8_2)
              L6_2 = ipairs
              L7_2 = L5_2
              L6_2, L7_2, L8_2 = L6_2(L7_2)
              for L9_2, L10_2 in L6_2, L7_2, L8_2 do
                L11_2 = table
                L11_2 = L11_2.insert
                L12_2 = A3_2.rewards
                L13_2 = {}
                L14_2 = L1_1.reward_type
                L14_2 = L14_2.rune
                L13_2.type = L14_2
                L14_2 = L10_2.id
                L13_2.id = L14_2
                L13_2.level = 1
                L14_2 = L10_2.amount
                L13_2.amount = L14_2
                L11_2(L12_2, L13_2)
              end
              L6_2 = L3_1.register_rnd_runes
              L7_2 = A3_2
              L8_2 = L5_2
              L6_2(L7_2, L8_2)
            else
              L4_2 = table
              L4_2 = L4_2.insert
              L5_2 = A3_2.rewards
              L6_2 = {}
              L7_2 = A2_2.reward_id
              L6_2.id = L7_2
              L7_2 = A2_2.reward_type
              L6_2.type = L7_2
              L7_2 = A2_2.reward_amount
              L6_2.amount = L7_2
              L7_2 = A2_2.reward_tag
              L6_2.tag = L7_2
              L4_2(L5_2, L6_2)
            end
          end
        end
      end
    end
  end
end

L4_1.collect_reward = L5_1
return L4_1
