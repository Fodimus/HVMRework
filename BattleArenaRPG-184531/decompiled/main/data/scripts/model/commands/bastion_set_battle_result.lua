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
L6_1.phase_num = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "battle_result_code"
L6_1.result_code = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.log = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.bastion_league = L7_1
L7_1 = {}
L7_1.type = "boolean"
L7_1.optional = true
L6_1.force_battle = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "bastion_set_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.bastion
  L4_2 = L2_2
  L3_2 = L2_2.get_type_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "bastion not active"
    L4_2(L5_2)
  end
  L4_2 = A0_2.args
  L4_2 = L4_2.phase_num
  L4_2 = L2_2[L4_2]
  L5_2 = A0_2.args
  L5_2 = L5_2.force_battle
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.force_battle
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "battle not started"
    L5_2(L6_2)
  end
  L5_2 = A0_2.args
  L5_2 = L5_2.result_code
  L6_2 = L3_1.battle_result_code
  L6_2 = L6_2.win
  if L5_2 == L6_2 then
    L5_2 = nil
    L6_2 = ipairs
    L7_2 = A0_2.args
    L7_2 = L7_2.log
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L5_2 = L10_2.seed
      L11_2 = L4_2.seed
      if L11_2 ~= L5_2 then
        L11_2 = A0_2.throw
        L12_2 = "invalid seed"
        L11_2(L12_2)
      end
      L11_2 = L10_2.battle_time
      if not L11_2 then
        L11_2 = A0_2.throw
        L12_2 = "missing battle time"
        L11_2(L12_2)
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.verify_log_heroes
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.verify_log_enemies
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L8_2 = L3_2.multiplicator
  if not L8_2 then
    L8_2 = 1
  end
  L9_2 = 1
  L10_2 = L3_1.bastion_battles_count
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = A0_2.args
    L13_2 = L13_2.log
    L13_2 = L13_2[L12_2]
    if L13_2 then
      L14_2 = L13_2.result
      L15_2 = L3_1.battle_result_code
      L15_2 = L15_2.win
      if L14_2 == L15_2 then
        L7_2 = L7_2 + 1
        L14_2 = L4_2.calc_scores
        L15_2 = L13_2.is_hi
        L16_2 = L13_2.battle_time
        L17_2 = A0_2.args
        L17_2 = L17_2.bastion_league
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L5_2 = L5_2 + L14_2
    end
    else
      L6_2 = L6_2 + 1
    end
  end
  L9_2 = A0_2.args
  L9_2 = L9_2.result_code
  L10_2 = L3_1.battle_result_code
  L10_2 = L10_2.win
  if L9_2 == L10_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.rewards
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.bastion_soul
    L11_2.type = L12_2
    L12_2 = 1 * L8_2
    L11_2.amount = L12_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = L3_2.battle_rewards
  L9_2 = L9_2.by_num
  L10_2 = A0_2.args
  L10_2 = L10_2.phase_num
  L9_2 = L9_2[L10_2]
  L10_2 = ipairs
  L11_2 = L9_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.amount
    L16_2 = L14_2.type
    L17_2 = L3_1.reward_type
    L17_2 = L17_2.exp
    if L16_2 == L17_2 then
      L17_2 = L2_2
      L16_2 = L2_2.has_champion_pass
      L18_2 = A1_2.exec_time
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L16_2 = math
        L16_2 = L16_2.ceil
        L17_2 = L2_1.bastion_settings
        L17_2 = L17_2.champion_pass_exp_bonus
        L17_2 = L15_2 * L17_2
        L17_2 = L17_2 / 100
        L16_2 = L16_2(L17_2)
        L15_2 = L15_2 + L16_2
      end
    end
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.rewards
    L18_2 = {}
    L19_2 = L14_2.id
    L18_2.id = L19_2
    L19_2 = L14_2.type
    L18_2.type = L19_2
    L19_2 = L15_2 * L8_2
    L18_2.amount = L19_2
    L16_2(L17_2, L18_2)
  end
  L11_2 = L4_2
  L10_2 = L4_2.set_result
  L12_2 = A0_2.args
  L12_2 = L12_2.result_code
  L13_2 = L5_2
  L10_2(L11_2, L12_2, L13_2)
  A0_2.battle_scores = L5_2
  L10_2 = {}
  L11_2 = L2_2.last
  L11_2 = L11_2.id
  L10_2.bastion_id = L11_2
  L10_2.scores = L5_2
  L11_2 = L4_2.phase
  L10_2.phase_num = L11_2
  L11_2 = L4_2.uid
  L10_2.opponent_uid = L11_2
  L11_2 = A0_2.args
  L11_2 = L11_2.result_code
  L10_2.result_code = L11_2
  L10_2.win_count = L7_2
  L10_2.loose_count = L6_2
  L10_2.multiplicator = L8_2
  A0_2.battle_result = L10_2
  L10_2 = ipairs
  L11_2 = A0_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A0_2
    L15_2 = A0_2.add_item
    L17_2 = A1_2
    L18_2 = L14_2
    L15_2(L16_2, L17_2, L18_2)
  end
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = ipairs
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.heroes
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
      L14_2 = "unknown hero"
      L15_2 = {}
      L16_2 = L11_2.id
      L15_2.hero_id = L16_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = A0_2
      L13_2 = A0_2.get_hero_model
      L15_2 = A1_2
      L16_2 = L11_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L15_2 = A0_2
      L14_2 = A0_2.hero_dump
      L16_2 = A1_2
      L17_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L11_2.level
      if L15_2 then
        L15_2 = A0_2.assert
        L16_2 = L14_2.level
        if L16_2 then
          L16_2 = L14_2.level
          L16_2 = 0 < L16_2
        end
        L17_2 = "hero level invalid"
        L15_2(L16_2, L17_2)
      end
      L15_2 = L11_2.rank
      if L15_2 then
        L15_2 = A0_2.assert
        L16_2 = L14_2.rank
        if L16_2 then
          L16_2 = L14_2.rank
          L16_2 = 0 < L16_2
        end
        L17_2 = "hero rank invalid"
        L15_2(L16_2, L17_2)
      end
      L15_2 = L11_2.stars
      if L15_2 then
        L15_2 = A0_2.assert
        L16_2 = L14_2.stars
        if L16_2 then
          L16_2 = L14_2.stars
          L16_2 = 0 < L16_2
        end
        L17_2 = "hero stars invalid"
        L15_2(L16_2, L17_2)
      end
      L15_2 = L11_2.skills
      if L15_2 then
        L15_2 = ipairs
        L16_2 = L11_2.skills
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = A0_2.assert
          L21_2 = L14_2.skills
          L21_2 = L21_2[L18_2]
          L21_2 = L21_2 == L19_2
          L22_2 = "skill level invalid"
          L20_2(L21_2, L22_2)
        end
      end
      L15_2 = L11_2.equip
      if L15_2 then
        L15_2 = ipairs
        L16_2 = L11_2.equip
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = A0_2.assert
          L21_2 = L14_2.equip
          L21_2 = L21_2[L18_2]
          L21_2 = L21_2.id
          L22_2 = L19_2.id
          L21_2 = L21_2 == L22_2
          L22_2 = "equip id invalid"
          L20_2(L21_2, L22_2)
          L20_2 = A0_2.assert
          L21_2 = L14_2.equip
          L21_2 = L21_2[L18_2]
          L21_2 = L21_2.level
          L22_2 = L19_2.level
          L21_2 = L21_2 == L22_2
          L22_2 = "equip level invalid"
          L20_2(L21_2, L22_2)
        end
      end
      L16_2 = A0_2
      L15_2 = A0_2.verify_sp_fields
      L17_2 = L13_2
      L18_2 = L11_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = L11_2.gs
      if L15_2 then
        L16_2 = A0_2
        L15_2 = A0_2.get_battle_hero
        L17_2 = L14_2
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = math
        L16_2 = L16_2.ceil
        L17_2 = L15_2.gs
        L16_2 = L16_2(L17_2)
        L17_2 = math
        L17_2 = L17_2.abs
        L18_2 = L11_2.gs
        L18_2 = L16_2 - L18_2
        L17_2 = L17_2(L18_2)
        L18_2 = A0_2.assert
        L19_2 = L16_2 * 0.05
        L19_2 = L17_2 <= L19_2
        L20_2 = "player power invalid"
        L21_2 = {}
        L21_2.expected = L16_2
        L22_2 = L11_2.gs
        L21_2.log = L22_2
        L18_2(L19_2, L20_2, L21_2)
      end
    end
  end
end

L5_1.verify_log_heroes = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = ipairs
  L3_2 = A0_2.args
  L3_2 = L3_2.log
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

L5_1.verify_log_enemies = L6_1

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
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.bastion
  L4_2 = A2_2.state
  L5_2 = L3_1.tournament_battle_state
  L5_2 = L5_2.finished
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong force battle"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_type_def
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.multiplicator
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = A2_2.scores
  A0_2.battle_scores = L6_2
  L6_2 = {}
  L7_2 = L3_2.last
  L7_2 = L7_2.id
  L6_2.bastion_id = L7_2
  L7_2 = A2_2.scores
  L6_2.scores = L7_2
  L7_2 = A2_2.phase
  L6_2.phase_num = L7_2
  L7_2 = A2_2.uid
  L6_2.opponent_uid = L7_2
  L7_2 = A0_2.args
  L7_2 = L7_2.result_code
  L6_2.result_code = L7_2
  L6_2.win_count = 0
  L6_2.loose_count = 0
  L6_2.multiplicator = L5_2
  A0_2.battle_result = L6_2
end

L5_1.force_battle = L6_1
return L5_1
