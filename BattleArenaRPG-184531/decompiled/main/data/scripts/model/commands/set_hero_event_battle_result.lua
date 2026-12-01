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
L7_1.battle_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.opponent_id = L8_1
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
  L4_2 = "set_hero_event_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L3_2 = A1_2.ds
  L3_2 = L3_2.hero_event_enemy_map
  L4_2 = L3_2.state
  L4_2 = L4_2.battle_id
  L5_2 = A0_2.args
  L5_2 = L5_2.battle_id
  if L4_2 ~= L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong battle"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.verify_log_heroes
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.verify_log_enemies
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.check_battle
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = L3_2.state
    L5_2.battle_id = 0
    return
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_point_info
  L7_2 = A0_2.args
  L7_2 = L7_2.opponent_id
  L8_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.exp
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.add_team_exp
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.hero_event_squad
  L9_2 = A0_2
  L8_2 = A0_2.save_enemy_state
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = A0_2.args
    L9_2 = L9_2.result_code
    L10_2 = L3_1.battle_result_code
    L10_2 = L10_2.win
    if L9_2 ~= L10_2 then
      L9_2 = A0_2.args
      L9_2 = L9_2.result_code
      L10_2 = L3_1.battle_result_code
      L10_2 = L10_2.draw
      if L9_2 ~= L10_2 then
        goto lbl_84
      end
    end
  end
  L10_2 = L7_2
  L9_2 = L7_2.save_units_state
  L11_2 = A1_2
  L12_2 = A0_2.args
  L12_2 = L12_2.log
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2
  L9_2 = A0_2.add_rewards
  L11_2 = A1_2
  L12_2 = L5_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L3_2
  L9_2 = L3_2.on_win_battle
  L11_2 = A1_2
  L12_2 = A0_2.args
  L12_2 = L12_2.opponent_id
  L13_2 = L5_2.top_points
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = {}
  L10_2 = L2_2.season_id
  L9_2.season_id = L10_2
  L10_2 = L2_2.group_id
  L9_2.league = L10_2
  L10_2 = L5_2.top_points
  L9_2.scores = L10_2
  A0_2.battle_result = L9_2
  goto lbl_97
  ::lbl_84::
  L10_2 = L3_2
  L9_2 = L3_2.get_protect
  L9_2 = L9_2(L10_2)
  if 0 < L9_2 then
    L11_2 = L3_2
    L10_2 = L3_2.spend_protect
    L10_2(L11_2)
    A0_2.use_protect = true
  else
    L11_2 = L7_2
    L10_2 = L7_2.save_units_state
    L12_2 = A1_2
    L13_2 = A0_2.args
    L13_2 = L13_2.log
    L10_2(L11_2, L12_2, L13_2)
  end
  ::lbl_97::
  L9_2 = L3_2.state
  L9_2.battle_id = 0
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  return L3_2(L4_2, L5_2)
end

L6_1.check_battle = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  A0_2.rewards = L3_2
  L3_2 = A2_2.coins
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.rewards
  L6_2 = {}
  L7_2 = L3_1.reward_type
  L7_2 = L7_2.he_coins
  L6_2.type = L7_2
  L6_2.amount = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A2_2.boss_coins
  if L4_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.rewards
    L6_2 = {}
    L7_2 = L3_1.reward_type
    L7_2 = L7_2.he_coins
    L6_2.type = L7_2
    L7_2 = A2_2.boss_coins
    L6_2.amount = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A2_2.boss_coins
    A0_2.final_boss_coins = L4_2
    L4_2 = A1_2.ds
    L4_2 = L4_2.hero_event_enemy_map
    L4_2 = L4_2.state
    L5_2 = A2_2.boss_coins
    L4_2.boss_coins = L5_2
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

L6_1.add_rewards = L7_1

function L7_1(A0_2, A1_2)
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
  end
  L3_2 = require
  L4_2 = "model.battle.hero"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

L6_1.get_battle_hero = L7_1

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
    L4_2 = L4_2.hero_event_mercenary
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
    L4_2 = L4_2.hero_event_squad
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "model.battle.hero_event_battle"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.battle_tags
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L5_2 = L2_2.create_pet
    L6_2 = {}
    L6_2.battle_tags = L3_2
    L7_2 = A1_2
    return L5_2(L6_2, L7_2)
  end
  L5_2 = L2_2.create_left_unit
  L6_2 = {}
  L6_2.battle_tags = L3_2
  L7_2 = A1_2
  return L5_2(L6_2, L7_2)
end

L6_1.get_battle_hero = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = A0_2.args
  L3_2 = L3_2.opponent_id
  L4_2 = false
  L5_2 = A1_2.ds
  L5_2 = L5_2.hero_event_enemies
  L6_2 = ipairs
  L7_2 = L2_2.waves
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_2.battle_wave_skip
    if not L11_2 then
      L11_2 = 0
    end
    L11_2 = L11_2 + L9_2
    L12_2 = L3_2
    L13_2 = "_wave_"
    L14_2 = L11_2
    L12_2 = L12_2 .. L13_2 .. L14_2
    L12_2 = L5_2[L12_2]
    L13_2 = nil
    L14_2 = 0
    L15_2 = ipairs
    L16_2 = L10_2.enemies
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L2_1.units
      L20_2 = L20_2.by_id
      L21_2 = L19_2.id
      L20_2 = L20_2[L21_2]
      L21_2 = L20_2.unit_type
      L22_2 = L3_1.unit_type
      L22_2 = L22_2.pet
      L21_2 = L21_2 == L22_2
      if L21_2 then
        L13_2 = L19_2
      end
      L22_2 = L19_2.id
      L22_2 = L12_2[L22_2]
      L23_2 = L22_2
      L22_2 = L22_2.save_state
      L24_2 = L19_2
      L22_2(L23_2, L24_2)
      L22_2 = L19_2.is_dead
      if not L22_2 and not L21_2 then
        L14_2 = L14_2 + 1
        L4_2 = true
      end
    end
    if L13_2 then
      L15_2 = L13_2.is_dead
      if not L15_2 and L14_2 == 0 then
        L13_2.is_dead = true
        L15_2 = L13_2.id
        L15_2 = L12_2[L15_2]
        L16_2 = L15_2
        L15_2 = L15_2.save_state
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  return L4_2
end

L6_1.save_enemy_state = L7_1
return L6_1
