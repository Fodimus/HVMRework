local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.timetable_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.endless_bank_model"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.action_trophy_road_base"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.titan_utils"
L8_1 = L8_1(L9_1)
L9_1 = L2_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L10_1 = pairs
L11_1 = L7_1
L10_1, L11_1, L12_1 = L10_1(L11_1)
for L13_1, L14_1 in L10_1, L11_1, L12_1 do
  L9_1[L13_1] = L14_1
end
L9_1.name = "bingo_titans"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L9_1.get_local_time = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  return L4_2
end

L9_1.is_active = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "trophy_rewards"
  return L1_2
end

L9_1.get_trophy_road_field = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "bingo_titans_road"
  return L1_2
end

L9_1.get_trophy_road_mechanic = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.bingo_titans_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2
  L4_2 = L1_2 or L4_2
  if not L2_2 or not L1_2 then
    L4_2 = nil
  end
  return L3_2, L4_2
end

L9_1.get_season_def = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.name
  return L1_2
end

L9_1.get_event_name = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "season not active"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = false
  L5_2 = "no road"
  do return L4_2, L5_2 end
  ::lbl_19::
  L4_2 = true
  return L4_2
end

L9_1.is_trophy_available_after_end = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L0_1.bingo_titans_seasons
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_active_def_at
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = L3_2.level
  if L5_2 < L6_2 then
    L5_2 = {}
    L6_2 = L9_1.name
    L5_2.name = L6_2
    L6_2 = L4_2 or L6_2
    if not L4_2 then
      L6_2 = L3_2
    end
    L5_2.def = L6_2
    L5_2.active = false
    return L5_2
  end
  L5_2 = A0_2.season_id
  if 0 < L5_2 then
    if L4_2 then
      L5_2 = A0_2.season_id
      L6_2 = L4_2.id
      if L5_2 == L6_2 then
        goto lbl_58
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.get_last_active_def
    L5_2 = L5_2(L6_2)
    L6_2 = false
    if L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.has_avail_trophy_reward
      L9_2 = L5_2.start_at
      L9_2 = L9_2 + 1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    end
    L7_2 = {}
    L8_2 = L9_1.name
    L7_2.name = L8_2
    L8_2 = L4_2 or L8_2
    if not L4_2 then
      L8_2 = L3_2
    end
    L7_2.def = L8_2
    L7_2.active = false
    L7_2.need_complete = true
    L7_2.need_collect_rewards = L6_2
    L9_2 = A0_2
    L8_2 = A0_2.get_next_start
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.start_at = L8_2
    return L7_2
  end
  ::lbl_58::
  if L4_2 then
    L5_2 = {}
    L6_2 = L9_1.name
    L5_2.name = L6_2
    L5_2.def = L4_2
    L6_2 = L4_2.start_at
    L5_2.start_at = L6_2
    L6_2 = L4_2.start_at
    L7_2 = L4_2.length
    L6_2 = L6_2 + L7_2
    L5_2.end_at = L6_2
    L6_2 = A0_2.season_id
    L7_2 = L4_2.id
    L6_2 = L6_2 == L7_2
    L5_2.active = L6_2
    L6_2 = A0_2.season_id
    L7_2 = L4_2.id
    L6_2 = L6_2 ~= L7_2
    L5_2.need_start = L6_2
    L6_2 = L4_2.reskin
    L5_2.reskin = L6_2
    return L5_2
  end
  if L3_2 then
    L5_2 = {}
    L6_2 = L9_1.name
    L5_2.name = L6_2
    L5_2.def = L3_2
    L6_2 = L3_2.start_at
    L5_2.start_at = L6_2
    L5_2.active = false
    return L5_2
  end
end

L9_1.get_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.bingo_titans_seasons
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 >= L8_2 then
      L8_2 = L7_2.start_at
      L9_2 = L7_2.length
      L8_2 = L8_2 + L9_2
      if A1_2 <= L8_2 then
        return L7_2
      end
    end
  end
end

L9_1.get_active_def_at = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.bingo_titans_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.bingo_titans_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 <= L8_2 then
      L2_2 = L7_2.start_at
    else
      break
    end
  end
  return L2_2
end

L9_1.get_next_start = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.bingo_chest_level = 0
  A0_2.last_chest_level = 0
  A0_2.bingo_chest_progress = 0
  A0_2.chosen_road_titan = 0
  A0_2.rnd_bingo_titans_seed = 0
  A0_2.lvl_over_max = 0
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.set_bingo_skip
  L6_2 = L0_1.bingo_titans_settings
  L6_2 = L6_2.skip_points_free_max
  L7_2 = A1_2.exec_time
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_start
    if L4_2 then
      goto lbl_26
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need start bingo_titans"
  L4_2(L5_2)
  ::lbl_26::
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.season_id = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_random_seed
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.bingo_titans_quests
  L6_2 = L5_2
  L5_2 = L5_2.on_season_start
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.bingo_combinations
  L6_2 = L5_2
  L5_2 = L5_2.on_season_start
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.reset_road
  L5_2(L6_2)
end

L9_1.start = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_complete
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need complete bingo_titans"
  L4_2(L5_2)
  ::lbl_13::
  L5_2 = A0_2
  L4_2 = A0_2.collect_road_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.season_id = 0
  A0_2.endless_chest_taken = 0
end

L9_1.complete = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.scores = 0
  A0_2.trophy_rewards = 0
end

L9_1.reset_road = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.scores
  return L1_2
end

L9_1.get_current_progress = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_active_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.start_at
  L3_2 = L1_2.length
  L2_2 = L2_2 + L3_2
  return L2_2
end

L9_1.get_next_end = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scores
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 + L3_2
  A0_2.scores = L2_2
end

L9_1.add_scores = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.check_if_bingo_chest_available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_chest_rewards
    L7_2 = A2_2
    L8_2 = A0_2.bingo_chest_level
    L9_2 = true
    L10_2 = A3_2
    L11_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    A1_2.rewards = L5_2
    L5_2 = A0_2.bingo_chest_level
    L6_2 = A0_2.last_chest_level
    if L5_2 > L6_2 then
      L5_2 = A0_2.bingo_chest_level
      A0_2.last_chest_level = L5_2
    else
      A0_2.lvl_over_max = 0
    end
    L5_2 = true
    return L5_2
  end
end

L9_1.get_bingo_chest = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_board_complete
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.bingo_chest_level
    L2_2 = A0_2.last_chest_level
    if L1_2 > L2_2 then
      goto lbl_12
    end
  end
  L1_2 = A0_2.lvl_over_max
  ::lbl_12::
  if L1_2 == 1 then
    L1_2 = true
    return L1_2
  end
  L1_2 = nil
  return L1_2
end

L9_1.check_if_bingo_chest_available = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L6_2 = {}
  L7_2 = L0_1.bingo_chest
  L7_2 = L7_2.by_id_sorted
  L7_2 = L7_2[A2_2]
  L9_2 = A0_2
  L8_2 = A0_2.has_advance_donate_pass
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2.rewards
  L10_2 = ipairs
  L11_2 = L9_2 or L11_2
  if not L9_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    if A3_2 then
      L15_2 = L14_2.type
      L16_2 = L3_1.extra_reward_type
      L16_2 = L16_2.titan_soul_stone_rnd
      if L15_2 == L16_2 then
        L15_2 = {}
        if L8_2 then
          L16_2 = L14_2.amount
          L17_2 = L0_1.bingo_titans_settings
          L17_2 = L17_2.advanced_chest_coef
          L16_2 = L16_2 * L17_2
          if L16_2 then
            goto lbl_32
          end
        end
        L16_2 = L14_2.amount
        ::lbl_32::
        L15_2.amount = L16_2
        L16_2 = L14_2.variants
        L15_2.variants = L16_2
        L16_2 = L4_1.drop_titan_soul_stone_rnd
        L17_2 = A4_2
        L18_2 = L15_2
        L19_2 = L6_2
        L16_2(L17_2, L18_2, L19_2)
    end
    else
      if A3_2 then
        L15_2 = L14_2.type
        L16_2 = L3_1.reward_type
        L16_2 = L16_2.elemental_stone
        if L15_2 == L16_2 then
          L15_2 = L3_1.elemental_stones
          L15_2 = #L15_2
          L16_2 = math
          L16_2 = L16_2.floor
          L17_2 = L14_2.amount
          if not L17_2 then
            L17_2 = 1
          end
          L17_2 = L17_2 / L15_2
          L16_2 = L16_2(L17_2)
          L17_2 = 1
          L18_2 = L15_2
          L19_2 = 1
          for L20_2 = L17_2, L18_2, L19_2 do
            L21_2 = "elemental_stone_"
            L22_2 = L20_2
            L21_2 = L21_2 .. L22_2
            L22_2 = table
            L22_2 = L22_2.insert
            L23_2 = L6_2
            L24_2 = {}
            L24_2.notification = false
            L25_2 = L14_2.id
            L24_2.id = L25_2
            L25_2 = L3_1.reward_type
            L25_2 = L25_2[L21_2]
            L24_2.type = L25_2
            L25_2 = L14_2.tag
            L24_2.tag = L25_2
            L24_2.string_type = L21_2
            if L8_2 then
              L25_2 = L0_1.bingo_titans_settings
              L25_2 = L25_2.advanced_chest_coef
              L25_2 = L16_2 * L25_2
              if L25_2 then
                goto lbl_86
              end
            end
            L25_2 = L16_2
            ::lbl_86::
            L24_2.amount = L25_2
            L22_2(L23_2, L24_2)
          end
      end
      else
        if A3_2 then
          L15_2 = L14_2.type
          L16_2 = L3_1.extra_reward_type
          L16_2 = L16_2.titan_fragment_rnd
          if L15_2 == L16_2 then
            L15_2 = tonumber
            L16_2 = L14_2.tag
            L15_2 = L15_2(L16_2)
            if L8_2 then
              L16_2 = L14_2.amount
              L17_2 = L0_1.bingo_titans_settings
              L17_2 = L17_2.advanced_chest_coef
              L16_2 = L16_2 * L17_2
              if L16_2 then
                goto lbl_109
              end
            end
            L16_2 = L14_2.amount
            ::lbl_109::
            L17_2 = L8_1.get_rnd_fragments
            L18_2 = A4_2
            L19_2 = L15_2
            L20_2 = L16_2
            L21_2 = L14_2.variants
            L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
            L18_2 = ipairs
            L19_2 = L17_2
            L18_2, L19_2, L20_2 = L18_2(L19_2)
            for L21_2, L22_2 in L18_2, L19_2, L20_2 do
              L23_2 = table
              L23_2 = L23_2.insert
              L24_2 = L6_2
              L25_2 = {}
              L26_2 = L3_1.reward_type
              L26_2 = L26_2.titan_item
              L25_2.type = L26_2
              L26_2 = L22_2.id
              L25_2.id = L26_2
              L26_2 = L22_2.amount
              L25_2.amount = L26_2
              L23_2(L24_2, L25_2)
            end
            L18_2 = L8_1.register_rnd_fragments
            L19_2 = A5_2
            L20_2 = L17_2
            L18_2(L19_2, L20_2)
        end
        else
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L6_2
          L17_2 = {}
          L17_2.notification = false
          L18_2 = L14_2.id
          L17_2.id = L18_2
          L18_2 = L14_2.type
          L17_2.type = L18_2
          L18_2 = L14_2.tag
          L17_2.tag = L18_2
          L18_2 = L3_1.reward_type
          L18_2 = L18_2._tostring
          L19_2 = L14_2.type
          L18_2 = L18_2[L19_2]
          if not L18_2 then
            L18_2 = L3_1.extra_reward_type
            L18_2 = L18_2._tostring
            L19_2 = L14_2.type
            L18_2 = L18_2[L19_2]
          end
          L17_2.string_type = L18_2
          if L8_2 then
            L18_2 = L14_2.amount
            L19_2 = L0_1.bingo_titans_settings
            L19_2 = L19_2.advanced_chest_coef
            L18_2 = L18_2 * L19_2
            if L18_2 then
              goto lbl_169
            end
          end
          L18_2 = L14_2.amount
          ::lbl_169::
          L17_2.amount = L18_2
          L15_2(L16_2, L17_2)
        end
      end
    end
  end
  return L6_2
end

L9_1.get_chest_rewards = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.bingo_chest_progress
  L2_2 = L0_1.bingo_titans_settings
  L2_2 = L2_2.grid_size
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L9_1.is_board_complete = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.bingo_chest_progress = 0
  L3_2 = A0_2
  L2_2 = A0_2.get_random_seed
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.bingo_titans_quests
  L4_2 = L3_2
  L3_2 = L3_2.on_season_start
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.bingo_combinations
  L4_2 = L3_2
  L3_2 = L3_2.on_season_start
  L3_2(L4_2)
end

L9_1.board_refresh = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.get_rnd_runes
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
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L5_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L9_1.collect_random_runes = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A2_2.args
    L4_2 = L4_2.product_id
    L5_2 = L0_1.bingo_titans_pass
    L5_2 = L5_2.by_donate_id
    L5_2 = L5_2[L4_2]
    if not L5_2 then
      L5_2 = {}
    end
    L6_2 = ipairs
    L7_2 = L5_2.rewards
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      L12_2 = L3_1.extra_reward_type
      L12_2 = L12_2.gems
      if L11_2 == L12_2 then
        L11_2 = L10_2.amount
        if 0 < L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A2_2.rewards
          L13_2 = {}
          L14_2 = L3_1.extra_reward_type
          L14_2 = L14_2.gems
          L13_2.type = L14_2
          L14_2 = A1_2.ds
          L14_2 = L14_2.user
          L15_2 = L14_2
          L14_2 = L14_2.get_vip_bonus_gems
          L16_2 = L10_2.amount
          L14_2 = L14_2(L15_2, L16_2)
          L13_2.amount = L14_2
          L11_2(L12_2, L13_2)
      end
      else
        L11_2 = L10_2.type
        L12_2 = L3_1.reward_type
        L12_2 = L12_2.bingo_skip
        if L11_2 == L12_2 then
          L12_2 = A2_2
          L11_2 = A2_2.add_item
          L13_2 = A1_2
          L14_2 = L10_2
          L15_2 = {}
          L11_2(L12_2, L13_2, L14_2, L15_2)
          L11_2 = A1_2.ds
          L11_2 = L11_2.user
          L12_2 = L11_2
          L11_2 = L11_2.get_bingo_skip_info
          L13_2 = A1_2.exec_time
          L11_2 = L11_2(L12_2, L13_2)
          L13_2 = A2_2
          L12_2 = A2_2.emmit_stat_event
          L14_2 = "gain"
          L15_2 = {}
          L16_2 = "bingo_titans"
          L15_2.k1 = "donate"
          L17_2 = L11_2.current
          L15_2.value = L17_2
          L17_2 = L10_2.amount
          L15_2.count = L17_2
          L15_2.type = "bingo_skip"
          L15_2[1] = L16_2
          L12_2(L13_2, L14_2, L15_2)
        else
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A2_2.rewards
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  else
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[bingo_titans] not active at: "
    L6_2 = A3_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
end

L9_1.do_purchase = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.bingo_titans_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L9_1.get_pass_donate_id = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L0_1.bingo_titans_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L9_1.get_advanced_pass_donate_id = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass_donate_id
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_advanced_pass_donate_id
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_pass
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = L2_2
    L5_2 = L3_2
    return L4_2, L5_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.has_pass
    L6_2 = A1_2
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = L2_2
      L5_2 = nil
      return L4_2, L5_2
    end
  end
  L4_2 = nil
  L5_2 = nil
  return L4_2, L5_2
end

L9_1.get_active_donate_id = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_pass_donate_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = L2_2.end_at
    if A1_2 < L4_2 then
      L4_2 = 0 < L3_2
      return L4_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L9_1.has_donate_pass = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_advanced_pass_donate_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = L2_2.end_at
    if A1_2 < L4_2 then
      L4_2 = 0 < L3_2
      return L4_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L9_1.has_advance_donate_pass = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L0_1.bingo_titans_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L0_1.bingo_titans_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L9_1.get_donate_list = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_donate_list
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L9_2 = L9_2.donate
      L9_2 = L9_2[L8_2]
      L9_2 = L9_2.last_purchased_at
      L10_2 = 0 < L9_2
      if L10_2 then
        return L8_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L9_1.get_pass = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L7_2 = A0_2
  L6_2 = A0_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = 0 < L4_2
  L7_2 = 0 < L5_2
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = L7_2
  end
  L9_2 = nil
  if A2_2 then
    L11_2 = A0_2
    L10_2 = A0_2.get_advanced_pass_donate_id
    L10_2 = L10_2(L11_2)
    if A2_2 == L10_2 then
      L9_2 = L7_2
    else
      L11_2 = A0_2
      L10_2 = A0_2.get_pass_donate_id
      L10_2 = L10_2(L11_2)
      if A2_2 == L10_2 then
        L9_2 = L8_2
      end
    end
  end
  L10_2 = L9_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L9_1.has_pass = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.bingo_titans_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L9_1.get_last_active_def = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_last_active_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.start_at
  L4_2 = L4_2 + 1
  L6_2 = A0_2
  L5_2 = A0_2.get_trophy_rewards
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = ipairs
    L7_2 = L5_2.by_id_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.reward_type
      L12_2 = L3_1.reward_type
      L12_2 = L12_2.none
      if L11_2 ~= L12_2 then
        L12_2 = A0_2
        L11_2 = A0_2.is_trophy_reward_available
        L13_2 = L10_2.id
        L14_2 = L4_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L12_2 = A0_2
          L11_2 = A0_2.take_one_trophy_reward
          L13_2 = A1_2
          L14_2 = A2_2
          L15_2 = L10_2
          L11_2(L12_2, L13_2, L14_2, L15_2)
        end
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A2_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.in_chest = true
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A2_2
    L11_2 = A2_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L9_1.collect_road_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.progress_target
    L5_2 = L4_2
    L7_2 = A0_2
    L6_2 = A0_2.get_current_progress
    L6_2, L7_2 = L6_2(L7_2)
    return L5_2, L6_2, L7_2
  end
end

L9_1.get_endless_bank_progress = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_endless_bank_progress
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 <= L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "not enough scores"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.has_donate_pass
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.has_advance_donate_pass
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = A2_2.throw
      L7_2 = "does not have pass"
      L6_2(L7_2)
    end
  end
  L6_2 = L6_1
  L7_2 = L6_2
  L6_2 = L6_2.get_chest_price
  L8_2 = A3_2
  L9_2 = A0_2.endless_chest_taken
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_1
  L8_2 = L7_2
  L7_2 = L7_2.get_progress_endless_bank
  L9_2 = A3_2
  L10_2 = A0_2.endless_chest_taken
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L5_2 - L4_2
  L8_2 = L8_2 - L7_2
  if L6_2 <= L8_2 then
    L9_2 = A2_2.chests
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.chests = L9_2
    L9_2 = A2_2.rewards
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.rewards = L9_2
    L9_2 = A2_2.chests_rewards
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.chests_rewards = L9_2
    L9_2 = A0_2.endless_chest_taken
    L9_2 = L9_2 + 1
    A0_2.endless_chest_taken = L9_2
    L9_2 = 1
    L11_2 = A0_2
    L10_2 = A0_2.has_advance_donate_pass
    L12_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = L0_1.bingo_titans_settings
      L9_2 = L10_2.advanced_pass_endless_bank_multiplier
    end
    L10_2 = A3_2.type
    L11_2 = L3_1.extra_reward_type
    L11_2 = L11_2.legend_titan_soul_stone_rnd
    if L10_2 == L11_2 then
      L10_2 = A3_2.variants
      if not L10_2 then
        L10_2 = 1
      end
      L11_2 = {}
      L11_2.variants = L10_2
      L12_2 = A3_2.amount
      L12_2 = L12_2 * L9_2
      L12_2 = L12_2 / L10_2
      L11_2.amount = L12_2
      L12_2 = L4_1.drop_legend_titan_soul_stone_rnd
      L13_2 = A1_2
      L14_2 = L11_2
      L15_2 = A2_2.chests_rewards
      L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A2_2.chests
      L16_2 = {}
      L16_2.type = "legend"
      L16_2.level = L13_2
      L16_2.mechanics = "endless_bank"
      L16_2.rewards = L12_2
      L14_2(L15_2, L16_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = A3_2
      L10_2(L11_2, L12_2)
    end
    L10_2 = ipairs
    L11_2 = A2_2.chests_rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = A2_2
      L15_2 = A2_2.add_item
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = {}
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
    L10_2 = ipairs
    L11_2 = A2_2.rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = A2_2
      L15_2 = A2_2.add_item
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = {}
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
  else
    L9_2 = A2_2.throw
    L10_2 = "action max chest opened"
    L9_2(L10_2)
  end
end

L9_1.take_endless_bank_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.has_donate_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.bingo_titans
    L6_2 = L6_1
    L7_2 = L6_2
    L6_2 = L6_2.get_chest_price
    L8_2 = L5_2
    L9_2 = A0_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L6_1
    L8_2 = L7_2
    L7_2 = L7_2.get_progress_endless_bank
    L9_2 = L5_2
    L10_2 = A0_2.endless_chest_taken
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L7_2
    if L6_2 <= L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.endless_bank_ready = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rnd_bingo_titans_seed
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_rnd_bingo_titans_seed
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L9_1.get_random_seed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.rnd_bingo_titans_seed
  if L2_2 == 0 then
    L2_2 = A1_2.rand
    L3_2 = L2_2
    L2_2 = L2_2.rand32
    L2_2 = L2_2(L3_2)
    A0_2.rnd_bingo_titans_seed = L2_2
  end
  L2_2 = A0_2.rnd_bingo_titans_seed
  return L2_2
end

L9_1.get_rnd_bingo_titans_seed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.rand32
  L2_2 = L2_2(L3_2)
  A0_2.rnd_bingo_titans_seed = L2_2
end

L9_1.update_rnd_bingo_titans_seed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.bingo_titans_quests
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L0_1.bingo_titans_quests
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L2_2
    L9_2 = L2_2.get
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2.position
    if 0 < L10_2 then
      L10_2 = L9_2.position
      L3_2[L10_2] = L9_2
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.bingo_combinations
  L5_2 = L4_2
  L4_2 = L4_2.get_completed_lines
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L0_1.bingo_grid_combinations
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = true
    L12_2 = ipairs
    L13_2 = L10_2.grid_id_array
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L3_2[L16_2]
      if L17_2 then
        L18_2 = L17_2.state
        L19_2 = L3_1.quest_state
        L19_2 = L19_2.taken
        if L18_2 == L19_2 then
          goto lbl_44
        end
      end
      L11_2 = false
      do break end
      ::lbl_44::
    end
    if L11_2 then
      L12_2 = false
      L13_2 = ipairs
      L14_2 = L4_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = L10_2.id
        L19_2 = L17_2.id
        if L18_2 == L19_2 then
          L12_2 = true
          break
        end
      end
      if not L12_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L5_2
        L15_2 = L10_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L9_1.check_for_bingo = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.bingo_chest_progress
  L1_2 = L1_2 + 1
  A0_2.bingo_chest_progress = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.is_board_complete
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.bingo_chest_level
    L2_2 = L0_1.bingo_titans_settings
    L2_2 = L2_2.chest_level_max
    if L1_2 < L2_2 then
      L1_2 = A0_2.bingo_chest_level
      L1_2 = L1_2 + 1
      A0_2.bingo_chest_level = L1_2
    else
      A0_2.lvl_over_max = 1
    end
  end
end

L9_1.increase_chest_progress = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.bingo_chest_level
  return L1_2
end

L9_1.get_bingo_chest_level = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2
  L3_2 = A1_2.get_begin_of_local_day
  L5_2 = L0_1.settings
  L5_2 = L5_2.day_reset
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = A0_2.last_reset_at
  if L3_2 > L5_2 then
    L4_2 = 0
  else
    L4_2 = A0_2.reset_times
  end
  L5_2 = nil
  L6_2 = 0
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L0_1.bingo_quest_refresh
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    if L5_2 then
      break
    end
    L13_2 = 1
    L14_2 = L12_2.allowed_amount
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      if L6_2 == L4_2 then
        L5_2 = L12_2.price
        break
      end
      L7_2 = L12_2.price
      L6_2 = L6_2 + 1
    end
  end
  if not L5_2 then
    L5_2 = L7_2
  end
  return L5_2
end

L9_1.get_paid_reset_price = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.get_begin_of_local_day
  L5_2 = L0_1.settings
  L5_2 = L5_2.day_reset
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.last_reset_at
  if L3_2 > L4_2 then
    A0_2.reset_times = 0
  end
  L4_2 = A0_2.reset_times
  L4_2 = L4_2 + 1
  A0_2.reset_times = L4_2
  A0_2.last_reset_at = A2_2
end

L9_1.do_reset_quest = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L8_2 = L2_2[L8_2]
    if not L8_2 then
      L8_2 = L2_1.copy
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = L7_2.id
      if L9_2 then
        L9_2 = L7_2.type
        L10_2 = {}
        L2_2[L9_2] = L10_2
        L9_2 = L7_2.type
        L9_2 = L2_2[L9_2]
        L10_2 = L7_2.id
        L9_2[L10_2] = L8_2
      else
        L9_2 = L7_2.type
        L2_2[L9_2] = L8_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L8_2 = L7_2.type
      L8_2 = L2_2[L8_2]
      L9_2 = L7_2.id
      if L9_2 then
        L9_2 = L7_2.id
        L9_2 = L8_2[L9_2]
        if L9_2 then
          L9_2 = L7_2.id
          L9_2 = L8_2[L9_2]
          L10_2 = L7_2.id
          L10_2 = L8_2[L10_2]
          L10_2 = L10_2.amount
          L11_2 = L7_2.amount
          L10_2 = L10_2 + L11_2
          L9_2.amount = L10_2
      end
      else
        L9_2 = L7_2.id
        if L9_2 then
          L9_2 = L2_1.copy
          L10_2 = L7_2
          L9_2 = L9_2(L10_2)
          L10_2 = L7_2.id
          L8_2[L10_2] = L9_2
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        else
          L9_2 = L8_2.amount
          L10_2 = L7_2.amount
          L9_2 = L9_2 + L10_2
          L8_2.amount = L9_2
        end
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.type
    L3_3 = A1_3.type
    if L2_3 == L3_3 then
      L2_3 = A0_3.id
      if L2_3 then
        L2_3 = A1_3.id
        if L2_3 then
          L2_3 = A0_3.id
          L3_3 = A1_3.id
          L2_3 = L2_3 > L3_3
          return L2_3
      end
      else
        L2_3 = A0_3.id
        L2_3 = not L2_3
        L2_3 = not L2_3
        return L2_3
      end
    else
      L2_3 = A0_3.type
      L3_3 = A1_3.type
      L2_3 = L2_3 < L3_3
      return L2_3
    end
  end
  
  L3_2(L4_2, L5_2)
  return L1_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = L0_1.titans_settings
  L5_2 = L5_2.start_titans_level
  L6_2 = L0_1
  L7_2 = L6_2
  L6_2 = L6_2.get_titan_with_stone
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.titans
  L8_2 = L6_2.id
  L7_2 = L7_2[L8_2]
  L9_2 = L7_2
  L8_2 = L7_2.get_stones_for_open
  L8_2 = L8_2(L9_2)
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L3_2
  L11_2 = {}
  L12_2 = L3_1.reward_type
  L12_2 = L12_2.item
  L11_2.type = L12_2
  L12_2 = L6_2.soul_stone_id
  L11_2.id = L12_2
  L11_2.amount = L8_2
  L9_2(L10_2, L11_2)
  L9_2 = L6_2.initial_stars
  L10_2 = L7_2.get_max_level
  L11_2 = L9_2
  L12_2 = L5_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2.get_max_rank
  L12_2 = L6_2.id
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.titans_levels
  L12_2 = L12_2.by_level
  L12_2 = L12_2[L10_2]
  L13_2 = L12_2.skill_max_lv
  L14_2 = A1_2.ds
  L14_2 = L14_2.titans
  L14_2 = L14_2.calc_exp_items
  L15_2 = 1
  L16_2 = L10_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = ipairs
  L16_2 = L14_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = table
    L20_2 = L20_2.insert
    L21_2 = L4_2
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
  end
  L15_2 = 1
  L16_2 = L11_2 - 1
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = A1_2.ds
    L19_2 = L19_2.titans
    L19_2 = L19_2.calc_eq_items
    L20_2 = L6_2.id
    L21_2 = L10_2
    L22_2 = L18_2
    L19_2 = L19_2(L20_2, L21_2, L22_2)
    L20_2 = ipairs
    L21_2 = L19_2
    L20_2, L21_2, L22_2 = L20_2(L21_2)
    for L23_2, L24_2 in L20_2, L21_2, L22_2 do
      L25_2 = table
      L25_2 = L25_2.insert
      L26_2 = L4_2
      L27_2 = L24_2
      L25_2(L26_2, L27_2)
    end
  end
  L15_2 = L0_1.skill_slots
  L15_2 = L15_2.by_id
  L16_2 = L6_2.id
  L15_2 = L15_2[L16_2]
  L17_2 = L7_2
  L16_2 = L7_2.get_elemental_stone
  L16_2 = L16_2(L17_2)
  L17_2 = ipairs
  L18_2 = L15_2.groups
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L21_2.unlock
    if L11_2 >= L22_2 then
      L22_2 = L21_2.skill_id
      L23_2 = L6_2.basic_skill_id
      if L22_2 ~= L23_2 then
        L22_2 = 1
        L23_2 = L13_2 - 1
        L24_2 = 1
        for L25_2 = L22_2, L23_2, L24_2 do
          L26_2 = L0_1.titans_skills_levelups
          L26_2 = L26_2.by_level
          L26_2 = L26_2[L25_2]
          L27_2 = table
          L27_2 = L27_2.insert
          L28_2 = L4_2
          L29_2 = {}
          L30_2 = L3_1.reward_type
          L30_2 = L30_2[L16_2]
          L29_2.type = L30_2
          L30_2 = L26_2.price
          L29_2.amount = L30_2
          L27_2(L28_2, L29_2)
        end
      end
    end
  end
  L17_2 = L3_2
  L18_2 = L10_1
  L19_2 = L4_2
  L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L18_2(L19_2)
  return L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
end

L9_1.calculate_titan_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L6_2 = L0_1
  L7_2 = L6_2
  L6_2 = L6_2.get_titan_with_stone
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.is_premium
  L8_2 = L6_2.id
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A3_2.throw
    L8_2 = "cannot choose legend"
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.calculate_titan_rewards
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  A3_2.titans_rewards = L8_2
  L9_2 = ipairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A3_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A3_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.set_trophy_reward
  L11_2 = A4_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.get_trophy_reward
  L11_2 = A4_2
  L12_2 = A5_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L6_2.id
  A0_2.chosen_road_titan = L10_2
  L10_2 = A3_2.rewards
  L10_2 = L10_2[1]
  L12_2 = A3_2
  L11_2 = A3_2.emmit_stat_event
  L13_2 = "gain"
  L14_2 = {}
  L15_2 = "bingo_titans_pick"
  L14_2.k1 = A4_2
  L16_2 = L9_2.donate_id
  L14_2.k2 = L16_2
  L16_2 = A1_2.ds
  L16_2 = L16_2.inventory
  L17_2 = L16_2
  L16_2 = L16_2.get_items_count
  L18_2 = L10_2.id
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L10_2.amount
  L16_2 = L16_2 + L17_2
  L14_2.value = L16_2
  L16_2 = L10_2.amount
  L14_2.count = L16_2
  L14_2.type = "items"
  L14_2.sub_type = "titan_soul_stone"
  L16_2 = L10_2.id
  L14_2.item = L16_2
  L14_2[1] = L15_2
  L11_2(L12_2, L13_2, L14_2)
end

L9_1.get_chosen_titan = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = nil
  if A1_2 == 1 then
    L3_2 = L0_1.bingo_titans_settings
    L2_2 = L3_2.skip_price_easy
  elseif A1_2 == 2 then
    L3_2 = L0_1.bingo_titans_settings
    L2_2 = L3_2.skip_price_normal
  elseif A1_2 == 3 then
    L3_2 = L0_1.bingo_titans_settings
    L2_2 = L3_2.skip_price_hard
  end
  return L2_2
end

L9_1.get_difficulty_price = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = L5_2.start_at
    if L6_2 then
      L6_2 = L5_2.start_at
      if A2_2 < L6_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A1_2
        L8_2 = {}
        L8_2.name = "bingo_titans_start"
        L9_2 = L5_2.start_at
        L8_2.time = L9_2
        L8_2.config = A3_2
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L9_1.schedule_notifications = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 1
  L4_2 = A0_2
  L3_2 = A0_2.has_advance_donate_pass
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L0_1.bingo_titans_settings
    L2_2 = L3_2.advanced_pass_reward_coef
  else
    L4_2 = A0_2
    L3_2 = A0_2.has_donate_pass
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L0_1.bingo_titans_settings
      L2_2 = L3_2.normal_pass_reward_coef
    end
  end
  return L2_2
end

L9_1.get_reward_coeficent = L11_1
return L9_1
