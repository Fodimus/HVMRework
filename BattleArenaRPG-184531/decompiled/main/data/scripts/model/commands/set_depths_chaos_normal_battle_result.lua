local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.pet"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.unit"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.point_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.room_id = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.is_enum = "battle_result_code"
L7_1.result_code = L8_1
L8_1 = {}
L8_1.type = "table"
L7_1.log = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_depths_chaos_normal_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L4_2 = A0_2.args
  L4_2 = L4_2.room_id
  L5_2 = L2_2[L3_2]
  L7_2 = L5_2
  L6_2 = L5_2.dump
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.is_available
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "wrong point"
    L7_2(L8_2)
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_complete_rooms
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = L8_2[L4_2]
  if L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "wrong room"
    L9_2(L10_2)
  end
  L10_2 = L5_2
  L9_2 = L5_2.dump_current_room
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.check_battle
  L12_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    return
  end
  L10_2 = A1_2.ds
  L10_2 = L10_2.depths_chaos_squad
  L12_2 = L10_2
  L11_2 = L10_2.save_units_state
  L13_2 = A1_2
  L14_2 = A0_2.args
  L14_2 = L14_2.log
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = L5_2
  L11_2 = L5_2.set_battle_result
  L13_2 = A0_2.args
  L13_2 = L13_2.result_code
  L14_2 = L4_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = false
  L12_2 = L6_2.boss_generate_info
  if L12_2 then
    L12_2 = A0_2.args
    L12_2 = L12_2.result_code
    L13_2 = L3_1.battle_result_code
    L13_2 = L13_2.win
    L11_2 = L12_2 == L13_2
  else
    L11_2 = true
  end
  if L11_2 then
    L13_2 = L5_2
    L12_2 = L5_2.complete_room
    L14_2 = A1_2
    L15_2 = L4_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.emmit_quest_event
    L14_2 = "depths_chaos_complete_room"
    L12_2(L13_2, L14_2)
  end
  L12_2 = A0_2.args
  L12_2 = L12_2.result_code
  L13_2 = L3_1.battle_result_code
  L13_2 = L13_2.win
  if L12_2 == L13_2 then
    L12_2 = L9_2.battle_generate
    if L12_2 then
      L12_2 = {}
      A0_2.rewards = L12_2
      L12_2 = A1_2.ds
      L12_2 = L12_2.depths_chaos
      L14_2 = L2_2
      L13_2 = L2_2.get_battle_mult
      L13_2 = L13_2(L14_2)
      L15_2 = L12_2
      L14_2 = L12_2.get_coins_modifier
      L16_2 = A1_2.exec_time
      L14_2 = L14_2(L15_2, L16_2)
      L14_2 = L14_2 * L13_2
      L15_2 = L9_2.battle_generate
      L15_2 = L15_2.coins
      if L15_2 then
        L15_2 = L9_2.battle_generate
        L15_2 = L15_2.coins
        if 0 < L15_2 then
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = A0_2.rewards
          L17_2 = {}
          L18_2 = L3_1.reward_type
          L18_2 = L18_2.depths_chaos_coins
          L17_2.type = L18_2
          L18_2 = L9_2.battle_generate
          L18_2 = L18_2.coins
          L18_2 = L18_2 * L14_2
          L17_2.amount = L18_2
          L15_2(L16_2, L17_2)
        end
      end
      L15_2 = L9_2.battle_generate
      L15_2 = L15_2.coins2
      if L15_2 then
        L15_2 = L9_2.battle_generate
        L15_2 = L15_2.coins2
        if 0 < L15_2 then
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = A0_2.rewards
          L17_2 = {}
          L18_2 = L3_1.reward_type
          L18_2 = L18_2.depths_chaos_coins2
          L17_2.type = L18_2
          L18_2 = L9_2.battle_generate
          L18_2 = L18_2.coins2
          L17_2.amount = L18_2
          L15_2(L16_2, L17_2)
        end
      end
      L15_2 = L9_2.battle_generate
      L15_2 = L15_2.top
      if L15_2 then
        L15_2 = L9_2.battle_generate
        L15_2 = L15_2.top
        if 0 < L15_2 then
          L16_2 = L12_2
          L15_2 = L12_2.get_scores_modifier
          L17_2 = A1_2.exec_time
          L15_2 = L15_2(L16_2, L17_2)
          L15_2 = L15_2 * L13_2
          L16_2 = L9_2.battle_generate
          L16_2 = L16_2.top
          L16_2 = L16_2 * L15_2
          A0_2.depths_chaos_top_points = L16_2
          L17_2 = L12_2.state
          L17_2 = L17_2.season_id
          A0_2.season_id = L17_2
          L17_2 = L12_2.state
          L17_2 = L17_2.group_id
          A0_2.league = L17_2
          L18_2 = L2_2
          L17_2 = L2_2.on_add_top_scores
          L19_2 = L16_2
          L20_2 = A1_2
          L17_2(L18_2, L19_2, L20_2)
        end
      end
      L16_2 = L5_2
      L15_2 = L5_2.add_first_complete_rewards
      L17_2 = A0_2
      L15_2(L16_2, L17_2)
      L15_2 = L9_2.boss_battle
      if L15_2 then
        L16_2 = A0_2
        L15_2 = A0_2.emmit_quest_event
        L17_2 = "depths_chaos_complete_boss"
        L15_2(L16_2, L17_2)
      else
        L16_2 = A0_2
        L15_2 = A0_2.emmit_quest_event
        L17_2 = "depths_chaos_complete_battle"
        L15_2(L16_2, L17_2)
      end
      L16_2 = L5_2
      L15_2 = L5_2.is_completed
      L15_2 = L15_2(L16_2)
      if L15_2 then
        L16_2 = A0_2
        L15_2 = A0_2.emmit_quest_event
        L17_2 = "depths_chaos_complete_stage"
        L15_2(L16_2, L17_2)
        L15_2 = L5_2.quality
        if L15_2 == 2 then
          L16_2 = A0_2
          L15_2 = A0_2.emmit_quest_event
          L17_2 = "depths_chaos_complete_hard_stage"
          L15_2(L16_2, L17_2)
        else
          L15_2 = L5_2.quality
          if L15_2 == 3 then
            L16_2 = A0_2
            L15_2 = A0_2.emmit_quest_event
            L17_2 = "depths_chaos_complete_expert_stage"
            L15_2(L16_2, L17_2)
          end
        end
      end
      L15_2 = ipairs
      L16_2 = A0_2.rewards
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L21_2 = A0_2
        L20_2 = A0_2.add_item
        L22_2 = A1_2
        L23_2 = L19_2
        L24_2 = nil
        L20_2(L21_2, L22_2, L23_2, L24_2)
      end
    end
  end
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  return L3_2(L4_2, L5_2)
end

L6_1.check_battle = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = ipairs
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.waves
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.enemies
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = A0_2.assert
      L13_2 = L11_2.unit_id
      L14_2 = "unit id not defined"
      L12_2(L13_2, L14_2)
      L12_2 = A0_2.assert
      L13_2 = L2_1.units
      L13_2 = L13_2.by_id
      L14_2 = L11_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = "unknown enemy"
      L15_2 = {}
      L16_2 = L11_2.id
      L15_2.hero_id = L16_2
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = L11_2.gs
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.get_battle_enemy
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = math
        L13_2 = L13_2.ceil
        L14_2 = L12_2.gs
        L13_2 = L13_2(L14_2)
        L14_2 = math
        L14_2 = L14_2.abs
        L15_2 = L11_2.gs
        L15_2 = L13_2 - L15_2
        L14_2 = L14_2(L15_2)
        L15_2 = A0_2.assert
        L16_2 = L13_2 * 0.05
        L16_2 = L14_2 <= L16_2
        L17_2 = "enemy power invalid"
        L18_2 = {}
        L18_2.expected = L13_2
        L19_2 = L11_2.gs
        L18_2.log = L19_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

L6_1.verify_log_enemies = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = {}
  L4_2 = A1_2.is_boss
  if L4_2 then
    L4_2 = L0_1.merge
    L5_2 = L2_2.boss_create_config
    if not L5_2 then
      L5_2 = {}
    end
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  else
    L4_2 = L0_1.merge
    L5_2 = L2_2.unit_create_config
    if not L5_2 then
      L5_2 = {}
    end
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L5_2 = L4_1
    L6_2 = A1_2
    return L5_2(L6_2)
  end
  L5_2 = L5_1
  L6_2 = A1_2
  L7_2 = L3_2
  return L5_2(L6_2, L7_2)
end

L6_1.get_battle_enemy = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A2_2.type
  L5_2 = L3_1.unit_type
  L5_2 = L5_2.mercenary
  if L4_2 == L5_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.depths_chaos_mercenary
    L5_2 = A2_2.id
    L3_2 = L4_2[L5_2]
    L5_2 = A0_2.assert
    L6_2 = L3_2.level
    L6_2 = 0 < L6_2
    L7_2 = "locked mercenary"
    L8_2 = {}
    L9_2 = A2_2.id
    L8_2.unit_id = L9_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.assert
    L6_2 = L3_2.used
    L6_2 = L6_2 == 1
    L7_2 = "unused mercenary"
    L8_2 = {}
    L9_2 = A2_2.id
    L8_2.unit_id = L9_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L4_2 = A1_2.ds
    L4_2 = L4_2.depths_chaos_squad
    L5_2 = A2_2.id
    L3_2 = L4_2[L5_2]
    L5_2 = A0_2.assert
    L6_2 = L3_2.used
    L6_2 = L6_2 == 1
    L7_2 = "unused unit"
    L8_2 = {}
    L9_2 = A2_2.id
    L8_2.unit_id = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
  return L3_2
end

L6_1.get_hero_model = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L6_1.verify_sp_fields = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = require
  L3_2 = "model.battle.depths_chaos_normal_battle"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L3_1.unit_type
  L5_2 = L5_2.pet
  if L4_2 == L5_2 then
    L4_2 = L2_2.create_pet
    L5_2 = {}
    L6_2 = A1_2
    return L4_2(L5_2, L6_2)
  end
  L4_2 = L2_2.create_left_unit
  L5_2 = {}
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L6_1.get_battle_hero = L7_1
return L6_1
