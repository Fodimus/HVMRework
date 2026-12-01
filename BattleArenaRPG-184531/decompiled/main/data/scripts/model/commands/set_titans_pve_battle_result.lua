local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L6_1 = "model.battle.titan"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.unit"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.titan_unit"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.drop_with_arena"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.random"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L11_1 = {}
L12_1 = {}
L12_1.type = "number"
L11_1.battle_id = L12_1
L12_1 = {}
L12_1.type = "number"
L11_1.opponent_id = L12_1
L12_1 = {}
L12_1.type = "number"
L12_1.is_enum = "titans_pve_complexity"
L11_1.complexity = L12_1
L12_1 = {}
L12_1.type = "number"
L12_1.is_enum = "battle_result_code"
L11_1.result_code = L12_1
L12_1 = {}
L12_1.type = "table"
L11_1.log = L12_1
L10_1.arguments_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_titans_pve_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2.battle
  L3_2 = L3_2.battle_id
  L4_2 = L2_2.battle
  L4_2 = L4_2.opponent_id
  L5_2 = L2_2.state
  L5_2 = L5_2.complexity
  L6_2 = A0_2.args
  L6_2 = L6_2.battle_id
  if L3_2 == L6_2 then
    L6_2 = A0_2.args
    L6_2 = L6_2.opponent_id
    if L4_2 == L6_2 then
      L6_2 = A0_2.args
      L6_2 = L6_2.complexity
      if L5_2 == L6_2 then
        goto lbl_24
      end
    end
  end
  L6_2 = A0_2.throw
  L7_2 = "wrong battle"
  L6_2(L7_2)
  ::lbl_24::
  L6_2 = A0_2.assert
  L7_2 = A0_2.args
  L7_2 = L7_2.log
  L7_2 = L7_2.battle_time
  L8_2 = "unknown battle_time"
  L9_2 = {}
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.assert
  L7_2 = A0_2.args
  L7_2 = L7_2.log
  L7_2 = L7_2.all_battle_time
  L8_2 = "unknown all_battle_time"
  L9_2 = {}
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.verify_log_heroes
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.verify_log_enemies
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.check_battle
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = L2_2
    L6_2 = L2_2.clear_battle
    L6_2(L7_2)
    return
  end
  L7_2 = L2_2
  L6_2 = L2_2.need_reset
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L2_2
    L6_2 = L2_2.update_units_reset
    L8_2 = A1_2
    L9_2 = A1_2.exec_time
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.titans_pve_map
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = A0_2.args
  L8_2 = L8_2.opponent_id
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.result_code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.draw
  if L7_2 ~= L8_2 then
    L8_2 = L6_2
    L7_2 = L6_2.save_units_state
    L9_2 = A1_2
    L10_2 = A0_2.args
    L10_2 = L10_2.log
    L7_2(L8_2, L9_2, L10_2)
  end
  L8_2 = L6_2
  L7_2 = L6_2.get_exp_reward
  L9_2 = A0_2.args
  L9_2 = L9_2.complexity
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.add_team_exp
  L10_2 = L7_2
  L11_2 = A0_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.args
  L8_2 = L8_2.result_code
  L9_2 = L3_1.battle_result_code
  L9_2 = L9_2.win
  if L8_2 == L9_2 then
    L9_2 = A0_2
    L8_2 = A0_2.add_rewards
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
    L9_2 = L2_2
    L8_2 = L2_2.on_win_battle
    L10_2 = A0_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = A0_2
    L8_2 = A0_2.emmit_quest_event
    L10_2 = "event_titans_win_battle"
    L11_2 = {}
    L11_2.count = 1
    L8_2(L9_2, L10_2, L11_2)
  else
    L8_2 = A0_2.args
    L8_2 = L8_2.result_code
    L9_2 = L3_1.battle_result_code
    L9_2 = L9_2.draw
    if L8_2 ~= L9_2 then
      L9_2 = L6_2
      L8_2 = L6_2.save_opponent_state
      L10_2 = A1_2
      L11_2 = A0_2.args
      L11_2 = L11_2.log
      L12_2 = A0_2.args
      L12_2 = L12_2.complexity
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
  L9_2 = L2_2
  L8_2 = L2_2.clear_battle
  L8_2(L9_2)
end

L10_1.execute_impl = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2.battle
  L3_2 = L3_2.start_at
  L5_2 = L2_2
  L4_2 = L2_2.get_active_season
  L4_2, L5_2 = L4_2(L5_2)
  if L5_2 then
    L6_2 = L5_2.from
    if not (L3_2 < L6_2) then
      L6_2 = L5_2.to
      if not (L3_2 > L6_2) then
        goto lbl_17
      end
    end
  end
  L6_2 = false
  do return L6_2 end
  ::lbl_17::
  L6_2 = true
  return L6_2
end

L10_1.check_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_pve_map
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.args
  L4_2 = L4_2.opponent_id
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_rewards_def
  L5_2 = A0_2.args
  L5_2 = L5_2.complexity
  L6_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_completed
  L6_2 = A0_2.args
  L6_2 = L6_2.complexity
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L3_2.replay_rewards_list
    if L4_2 then
      L4_2 = L3_2.replay_rewards_list
      if L4_2 then
        L5_2 = L4_2[1]
        if L5_2 then
          L5_2 = ipairs
          L6_2 = L4_2
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A0_2.rewards
            L12_2 = L9_2
            L10_2(L11_2, L12_2)
          end
        end
      end
  end
  else
    L4_2 = A1_2.ds
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L6_2 = L4_2
    L5_2 = L4_2.get_current_league
    L7_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L2_1.pvp_arena_leagues
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L7_2 = L6_2.chest_level
      if L7_2 then
        goto lbl_56
      end
    end
    L7_2 = 1
    ::lbl_56::
    if L7_2 < 1 then
      L7_2 = 1
    end
    L8_2 = L3_2.rewards_list
    if L8_2 then
      L8_2 = L3_2.rewards_list
      L8_2 = L8_2.rewards
      if L8_2 then
        L9_2 = L8_2[1]
        if L9_2 then
          L9_2 = ipairs
          L10_2 = L8_2.by_n_sorted
          L9_2, L10_2, L11_2 = L9_2(L10_2)
          for L12_2, L13_2 in L9_2, L10_2, L11_2 do
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A0_2.rewards
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
        end
      end
    end
    L8_2 = L3_2.drop_rewards_list
    if L8_2 then
      L8_2 = L3_2.drop_rewards_list
      L8_2 = L8_2.rewards
      if L8_2 then
        L9_2 = L8_2[1]
        if L9_2 then
          L10_2 = L2_2
          L9_2 = L2_2.get_rewards_seed
          L11_2 = A0_2.args
          L11_2 = L11_2.complexity
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = L9_1
          L11_2 = L9_2
          L10_2 = L10_2(L11_2)
          L11_2 = ipairs
          L12_2 = L8_2.by_drop_id_sorted
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          for L14_2, L15_2 in L11_2, L12_2, L13_2 do
            L16_2 = L15_2.probe
            L18_2 = L10_2
            L17_2 = L10_2.random
            L19_2 = 1
            L20_2 = 100
            L17_2 = L17_2(L18_2, L19_2, L20_2)
            if L16_2 >= L17_2 then
              L18_2 = {}
              L18_2.rand = L10_2
              L19_2 = A1_2.exec_time
              L18_2.at = L19_2
              L18_2.level = L7_2
              L19_2 = L8_1
              L20_2 = L18_2
              L19_2 = L19_2(L20_2)
              L20_2 = A1_2.ds
              L19_2._ds = L20_2
              L21_2 = L19_2
              L20_2 = L19_2.generate
              L22_2 = A0_2.rewards
              L23_2 = L15_2
              L20_2(L21_2, L22_2, L23_2)
            end
          end
        end
      end
    end
  end
  L4_2 = ipairs
  L5_2 = A0_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = nil
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
end

L10_1.add_rewards = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L4_1
    L4_2 = A1_2
    return L3_2(L4_2)
  else
    L3_2 = L2_2.unit_type
    L4_2 = L3_1.unit_type
    L4_2 = L4_2.titan
    if L3_2 == L4_2 then
      L3_2 = L5_1
      L4_2 = A1_2
      return L3_2(L4_2)
    end
  end
  L3_2 = require
  L4_2 = "model.battle.hero"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

L10_1.get_battle_hero = L11_1

function L11_1(A0_2, A1_2)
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

L10_1.verify_log_enemies = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = L6_1.modify
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = 1
  L7_2 = L2_2.hp_bonus
  if not L7_2 then
    L7_2 = 100
  end
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.hp_mod = L5_2
  L5_2 = L3_2
  L6_2 = 1
  L7_2 = L2_2.dmg_bonus
  if not L7_2 then
    L7_2 = 100
  end
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.pd_mod = L5_2
  L5_2 = A1_2.is_boss
  if L5_2 then
    L5_2 = L0_1.merge
    L6_2 = L2_2.unit_create_config
    if not L6_2 then
      L6_2 = {}
    end
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = L2_1.units
  L5_2 = L5_2.by_id
  L6_2 = A1_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.unit_type
  L7_2 = L3_1.unit_type
  L7_2 = L7_2.pet
  if L6_2 == L7_2 then
    L6_2 = L4_1
    L7_2 = A1_2
    return L6_2(L7_2)
  else
    L6_2 = L5_2.unit_type
    L7_2 = L3_1.unit_type
    L7_2 = L7_2.titan
    if L6_2 == L7_2 then
      L6_2 = L7_1
      L7_2 = A1_2
      L8_2 = L4_2
      return L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L6_1
  L7_2 = A1_2
  L8_2 = L4_2
  return L6_2(L7_2, L8_2)
end

L10_1.get_battle_enemy = L11_1
return L10_1
