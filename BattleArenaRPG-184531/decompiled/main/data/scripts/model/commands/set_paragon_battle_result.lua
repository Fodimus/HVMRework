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
L5_1 = "model.battle.paragon_battle"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "battle_result_code"
L6_1.result_code = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.log = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.opponent_uid = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_paragon_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_opponent
  L5_2 = A0_2.args
  L5_2 = L5_2.opponent_uid
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.start_id
  L5_2 = A0_2.args
  L5_2 = L5_2.log
  L5_2 = L5_2.seed
  if L5_2 ~= L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "invalid seed"
    L7_2 = {}
    L7_2.expected = L4_2
    L8_2 = A0_2.args
    L8_2 = L8_2.log
    L8_2 = L8_2.seed
    L7_2.actual = L8_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = L3_2.completed
  if L5_2 == 1 then
    L5_2 = A0_2.throw
    L6_2 = "wrong opponent state"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.divide_units
  L7_2 = A0_2.args
  L7_2 = L7_2.log
  L7_2 = L7_2.heroes
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = #L5_2
  if not (0 < L7_2) then
    L8_2 = A0_2.throw
    L9_2 = "empty heroes"
    L8_2(L9_2)
  end
  L8_2 = A0_2.args
  L8_2 = L8_2.log
  L8_2 = L8_2.enemies
  L8_2 = #L8_2
  if not (0 < L8_2) then
    L8_2 = A0_2.throw
    L9_2 = "empty enemies"
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.verify_log_heroes
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.verify_log_enemies
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.ds
  L8_2 = L8_2.paragon_heroes
  L9_2 = A0_2.args
  L9_2 = L9_2.result_code
  L10_2 = L3_1.battle_result_code
  L10_2 = L10_2.cancel
  if L9_2 ~= L10_2 then
    L9_2 = ipairs
    L10_2 = A0_2.args
    L10_2 = L10_2.log
    L10_2 = L10_2.heroes
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.id
      L14_2 = L8_2[L14_2]
      L15_2 = L13_2.is_dead
      if not L15_2 then
        L15_2 = L13_2.hp_percent
        L15_2 = L15_2 == 0
      end
      if L15_2 then
        L16_2 = 1
        if L16_2 then
          goto lbl_86
        end
      end
      L16_2 = 0
      ::lbl_86::
      L14_2.is_dead = L16_2
      L14_2.is_defend = 0
      if L15_2 then
        L16_2 = 0
        if L16_2 then
          goto lbl_94
        end
      end
      L16_2 = 100
      ::lbl_94::
      L14_2.hp_percent = L16_2
      L14_2.mp_percent = 0
    end
  end
  L9_2 = A0_2.args
  L9_2 = L9_2.result_code
  L10_2 = L3_1.battle_result_code
  L10_2 = L10_2.draw
  L9_2 = L9_2 == L10_2
  L10_2 = A0_2.args
  L10_2 = L10_2.result_code
  L11_2 = L3_1.battle_result_code
  L11_2 = L11_2.lose
  if L10_2 == L11_2 or L9_2 then
    L10_2 = ipairs
    L11_2 = A0_2.args
    L11_2 = L11_2.log
    L11_2 = L11_2.enemies
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = A1_2.ds
      L15_2 = L15_2.paragon_opponent
      L16_2 = tostring
      L17_2 = L3_2.opponent_uid
      L16_2 = L16_2(L17_2)
      L15_2 = L15_2[L16_2]
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L14_2.is_dead
      if not L16_2 then
        L16_2 = L14_2.hp_percent
        if L16_2 ~= 0 then
          goto lbl_141
        end
      end
      L15_2.is_dead = 1
      ::lbl_141::
      L16_2 = L15_2.is_dead
      if L16_2 == 1 then
        L16_2 = 0
        if L16_2 then
          goto lbl_148
        end
      end
      L16_2 = 100
      ::lbl_148::
      L15_2.hp_percent = L16_2
      L15_2.mp_percent = 0
    end
    if L9_2 then
      L3_2.start_id = 0
    end
  else
    L10_2 = A0_2.args
    L10_2 = L10_2.result_code
    L11_2 = L3_1.battle_result_code
    L11_2 = L11_2.win
    if L10_2 == L11_2 then
      L3_2.completed = 1
      L10_2 = ipairs
      L11_2 = A0_2.args
      L11_2 = L11_2.log
      L11_2 = L11_2.enemies
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = A1_2.ds
        L15_2 = L15_2.paragon_opponent
        L16_2 = tostring
        L17_2 = L3_2.opponent_uid
        L16_2 = L16_2(L17_2)
        L15_2 = L15_2[L16_2]
        L16_2 = L14_2.id
        L15_2 = L15_2[L16_2]
        L15_2.is_dead = 1
      end
      L11_2 = L2_2
      L10_2 = L2_2.get_opponent_rewards
      L12_2 = A0_2.args
      L12_2 = L12_2.opponent_uid
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A0_2.rewards
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
      L12_2 = L2_2
      L11_2 = L2_2.add_win
      L11_2(L12_2)
      L12_2 = A0_2
      L11_2 = A0_2.emmit_quest_event
      L13_2 = "event_paragon_win"
      L14_2 = {}
      L14_2.count = 1
      L11_2(L12_2, L13_2, L14_2)
    else
      L3_2.start_id = 0
    end
  end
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L4_2 = {}
  L5_2 = L3_2.opponent_config
  L4_2.opponent_config = L5_2
  L5_2 = L2_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L5_2 = L4_1.create_pet
    L6_2 = L4_2
    L7_2 = A1_2
    return L5_2(L6_2, L7_2)
  else
    L5_2 = L4_1.create_left_unit
    L6_2 = L4_2
    L7_2 = A1_2
    return L5_2(L6_2, L7_2)
  end
end

L5_1.get_battle_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L4_2 = {}
  L5_2 = L3_2.opponent_config
  L4_2.opponent_config = L5_2
  L5_2 = L2_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.pet
  if L5_2 == L6_2 then
    L5_2 = L4_1.create_pet
    L6_2 = L4_2
    L7_2 = A1_2
    return L5_2(L6_2, L7_2)
  else
    L5_2 = L4_1.create_right_unit
    L6_2 = L4_2
    L7_2 = A1_2
    return L5_2(L6_2, L7_2)
  end
end

L5_1.get_battle_enemy = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = nil
  L5_2 = A2_2.type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.hero
  if L5_2 == L6_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.heroes
    L6_2 = L3_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = A0_2.assert
    L8_2 = L5_2
    L7_2 = L5_2.is_unlocked
    L7_2 = L7_2(L8_2)
    L8_2 = "locked hero"
    L9_2 = {}
    L10_2 = A2_2.id
    L9_2.hero_id = L10_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.paragon_heroes
    L7_2 = L3_2.id
    L4_2 = L6_2[L7_2]
  else
    L5_2 = A2_2.type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.pets
      L6_2 = L3_2.id
      L5_2 = L5_2[L6_2]
      L6_2 = A0_2.assert
      L8_2 = L5_2
      L7_2 = L5_2.is_unlocked
      L7_2 = L7_2(L8_2)
      L8_2 = "locked pet"
      L9_2 = {}
      L10_2 = A2_2.id
      L9_2.pet_id = L10_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A1_2.ds
      L6_2 = L6_2.paragon_heroes
      L7_2 = L3_2.id
      L4_2 = L6_2[L7_2]
    end
  end
  return L4_2
end

L5_1.get_hero_model = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L5_1.verify_sp_fields = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.dump
  L5_2 = A1_2.exec_time
  return L3_2(L4_2, L5_2)
end

L5_1.hero_dump = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.verify_log_enemies
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_opponent
  L5_2 = A0_2.args
  L5_2 = L5_2.opponent_uid
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L5_2 = L4_2.opponent_config
  L6_2 = L5_2.positive_tag
  L7_2 = L5_2.negative_tag
  if L7_2 then
    L8_2 = A0_2.assert
    L9_2 = L3_2.negative_mod
    L9_2 = L7_2 == L9_2
    L10_2 = "config negative_tag invalid"
    L11_2 = {}
    L12_2 = L3_2.negative_mod
    L11_2.expected = L12_2
    L12_2 = L5_2.negative_tag
    L11_2.log = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  if L6_2 then
    L8_2 = A0_2.assert
    L9_2 = L3_2.positive_mod
    L9_2 = L6_2 == L9_2
    L10_2 = "config positive_tag invalid"
    L11_2 = {}
    L12_2 = L3_2.positive_mod
    L11_2.expected = L12_2
    L12_2 = L5_2.positive_tag
    L11_2.log = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L5_1.verify_log_enemies = L6_1
return L5_1
