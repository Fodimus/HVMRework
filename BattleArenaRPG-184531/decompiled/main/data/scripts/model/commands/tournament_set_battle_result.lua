local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.battle_num = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "battle_result_code"
L6_1.result_code = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.log = L7_1
L7_1 = {}
L7_1.type = "boolean"
L6_1.is_hi = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.tournament_league = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "tournament_set_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  end
  L3_2 = require
  L4_2 = "model.battle.pvp_hero"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.league
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L2_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.pvp_arena_hp_mod
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = {}
  L8_2.hp_mod = L5_2
  return L6_2(L7_2, L8_2)
end

L5_1.get_battle_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  end
  L3_2 = require
  L4_2 = "model.battle.local_bot_hero"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.league
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L2_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.pvp_arena_hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = {}
  L8_2.hp_mod = L5_2
  return L6_2(L7_2, L8_2)
end

L5_1.get_battle_enemy = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  if A2_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.tournament
    L5_2 = L4_2
    L4_2 = L4_2.has_champion_pass
    L6_2 = A1_2.exec_time
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L2_1.tournament_settings
      L4_2 = L4_2.champion_pass_exp_bonus
    end
    L5_2 = ipairs
    L6_2 = A2_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.amount
      L11_2 = L9_2.type
      L12_2 = L3_1.reward_type
      L12_2 = L12_2.exp
      if L11_2 == L12_2 and L4_2 then
        L11_2 = math
        L11_2 = L11_2.ceil
        L12_2 = L10_2 * L4_2
        L12_2 = L12_2 / 100
        L11_2 = L11_2(L12_2)
        L10_2 = L10_2 + L11_2
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = {}
      L14_2 = L9_2.type
      L13_2.type = L14_2
      L14_2 = L9_2.id
      L13_2.id = L14_2
      L13_2.amount = L10_2
      L14_2 = L9_2.tag
      L13_2.tag = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

L5_1.add_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.tournament
  L3_2 = A1_2.ds
  L3_2 = L3_2.tournament_road
  L5_2 = L2_2
  L4_2 = L2_2.get_type_def
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "tournament not active"
    L5_2(L6_2)
  end
  L5_2 = A0_2.args
  L5_2 = L5_2.battle_num
  L5_2 = L2_2[L5_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_active
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "battle not started"
    L6_2(L7_2)
  end
  L6_2 = L5_2.seed
  L7_2 = A0_2.args
  L7_2 = L7_2.log
  L7_2 = L7_2.seed
  if L6_2 ~= L7_2 then
    L6_2 = A0_2.throw
    L7_2 = "invalid seed"
    L6_2(L7_2)
  end
  L6_2 = A0_2.args
  L6_2 = L6_2.log
  L6_2 = L6_2.battle_time
  if not L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "missing battle time"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.verify_log_heroes
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.verify_log_enemies
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.set_result
  L8_2 = A0_2.args
  L8_2 = L8_2.result_code
  L9_2 = A0_2.args
  L9_2 = L9_2.log
  L9_2 = L9_2.battle_time
  L10_2 = A0_2.args
  L10_2 = L10_2.is_hi
  L11_2 = A0_2.args
  L11_2 = L11_2.tournament_league
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  A0_2.battle_scores = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.add_rewards
  L8_2 = A1_2
  L9_2 = L4_2.battle_rewards
  L9_2 = L9_2.by_num
  L10_2 = A0_2.args
  L10_2 = L10_2.battle_num
  L9_2 = L9_2[L10_2]
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.set_souls
  L9_2 = A0_2.args
  L9_2 = L9_2.log
  L9_2 = L9_2.player_souls
  L10_2 = A1_2.exec_time
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.add_reward
    L14_2 = A1_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
  L7_2 = {}
  L8_2 = L2_2.last
  L8_2 = L8_2.id
  L7_2.tournament_id = L8_2
  L9_2 = L5_2
  L8_2 = L5_2.get_scores
  L8_2 = L8_2(L9_2)
  L7_2.scores = L8_2
  L8_2 = A0_2.args
  L8_2 = L8_2.log
  L8_2 = L8_2.battle_time
  L7_2.time = L8_2
  L8_2 = A0_2.args
  L8_2 = L8_2.log
  L8_2 = L8_2.player_souls
  L7_2.souls = L8_2
  L8_2 = L5_2.phase
  L7_2.phase_num = L8_2
  L8_2 = L5_2.uid
  L7_2.opponent_uid = L8_2
  A0_2.battle_result = L7_2
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.verify_log_enemies
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = A1_2.ds
  L3_2 = L3_2.tournament
  L4_2 = L3_2.get_tags_info
  L5_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.tags_config
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2.positive_tag
  L7_2 = L5_2.negative_tag
  if L7_2 then
    L8_2 = A0_2.assert
    L9_2 = L4_2.negative_tag
    L9_2 = L7_2 == L9_2
    L10_2 = "config negative_tag invalid"
    L11_2 = {}
    L12_2 = L4_2.negative_tag
    L11_2.expected = L12_2
    L11_2.log = L7_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A0_2.assert
    L9_2 = L5_2.negative_mod
    L10_2 = L4_2.negative_mod
    L9_2 = L9_2 == L10_2
    L10_2 = "config negative_mod invalid"
    L11_2 = {}
    L12_2 = L4_2.negative_mod
    L11_2.expected = L12_2
    L12_2 = L5_2.negative_mod
    L11_2.log = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  if L6_2 then
    L8_2 = A0_2.assert
    L9_2 = L4_2.positive_tag
    L9_2 = L6_2 == L9_2
    L10_2 = "config positive_tag invalid"
    L11_2 = {}
    L12_2 = L4_2.positive_tag
    L11_2.expected = L12_2
    L11_2.log = L6_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A0_2.assert
    L9_2 = L5_2.positive_mod
    L10_2 = L4_2.positive_mod
    L9_2 = L9_2 == L10_2
    L10_2 = "config positive_mod invalid"
    L11_2 = {}
    L12_2 = L4_2.positive_mod
    L11_2.expected = L12_2
    L12_2 = L5_2.positive_mod
    L11_2.log = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L5_1.verify_log_enemies = L6_1
return L5_1
