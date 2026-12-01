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
L5_1 = "model.modifiers"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.spaceport_battle"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.opponent_idx = L8_1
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
  L4_2 = "set_spaceport_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.spaceport_stages
  L3_2 = A0_2.args
  L3_2 = L3_2.opponent_idx
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.start_id
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "seed"
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.seed
  if L4_2 ~= L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid seed"
    L6_2 = {}
    L6_2.expected = L3_2
    L7_2 = A0_2.args
    L7_2 = L7_2.log
    L7_2 = L7_2.seed
    L6_2.actual = L7_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.spaceport_map
  L5_2 = L4_2
  L4_2 = L4_2.check_state
  L6_2 = A0_2.args
  L6_2 = L6_2.opponent_idx
  L7_2 = L3_1.hex_state
  L7_2 = L7_2.not_conquered
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong opponent state"
    L4_2(L5_2)
  end
  L4_2 = A0_2.args
  L4_2 = L4_2.opponent_idx
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.spaceport
  L5_2 = L5_2.level
  L6_2 = L2_1.spaceport_levels
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "no def for a given level"
    L7_2(L8_2)
  end
  L7_2 = L6_2.opponents
  L7_2 = L7_2.by_opponent_id
  L7_2 = L7_2[L4_2]
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "no def for a given opponent number"
    L7_2(L8_2)
  end
  L7_2 = L6_2.opponents
  L7_2 = L7_2.by_opponent_id
  L7_2 = L7_2[L4_2]
  L8_2 = 0
  L10_2 = A0_2
  L9_2 = A0_2.divide_units
  L11_2 = A0_2.args
  L11_2 = L11_2.log
  L11_2 = L11_2.heroes
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L11_2 = #L9_2
  if not (0 < L11_2) then
    L12_2 = A0_2.throw
    L13_2 = "empty heroes"
    L12_2(L13_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.verify_log_heroes
  L14_2 = A1_2
  L12_2(L13_2, L14_2)
  L13_2 = A0_2
  L12_2 = A0_2.verify_log_enemies
  L14_2 = A1_2
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.args
  L12_2 = L12_2.result_code
  L13_2 = L3_1.battle_result_code
  L13_2 = L13_2.lose
  L12_2 = L12_2 == L13_2
  L13_2 = A0_2.args
  L13_2 = L13_2.result_code
  L14_2 = L3_1.battle_result_code
  L14_2 = L14_2.draw
  if L13_2 ~= L14_2 then
    L13_2 = ipairs
    L14_2 = A0_2.args
    L14_2 = L14_2.log
    L14_2 = L14_2.heroes
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L19_2 = A0_2
      L18_2 = A0_2.get_hero_model
      L20_2 = A1_2
      L21_2 = L17_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L19_2 = L17_2.is_dead
      if L19_2 == true or L12_2 then
        L18_2.is_dead = 1
        L18_2.hp_percent = 0
        L8_2 = L8_2 + 1
      else
        L19_2 = L17_2.hp_percent
        L18_2.hp_percent = L19_2
        L19_2 = L17_2.mp_percent
        L18_2.mp_percent = L19_2
      end
    end
  end
  L13_2 = A0_2.args
  L13_2 = L13_2.result_code
  L14_2 = L3_1.battle_result_code
  L14_2 = L14_2.win
  if L13_2 ~= L14_2 then
    L13_2 = A0_2.args
    L13_2 = L13_2.log
    L13_2 = L13_2.enemies
    L13_2 = #L13_2
    if not (0 < L13_2) then
      L13_2 = A0_2.throw
      L14_2 = "empty enemies"
      L13_2(L14_2)
    end
    L13_2 = A0_2.args
    L13_2 = L13_2.result_code
    L14_2 = L3_1.battle_result_code
    L14_2 = L14_2.draw
    if L13_2 ~= L14_2 then
      L13_2 = ipairs
      L14_2 = A0_2.args
      L14_2 = L14_2.log
      L14_2 = L14_2.enemies
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = L17_2.hp_percent
        if L18_2 ~= 0 then
          L18_2 = L17_2.is_dead
          if not L18_2 then
            L18_2 = A1_2.ds
            L18_2 = L18_2.spaceport_opponent
            L19_2 = tostring
            L20_2 = L2_2.opponent_uid
            L19_2 = L19_2(L20_2)
            L18_2 = L18_2[L19_2]
            L19_2 = L17_2.id
            L18_2 = L18_2[L19_2]
            L19_2 = L17_2.hp_percent
            L18_2.hp_percent = L19_2
            L18_2 = A1_2.ds
            L18_2 = L18_2.spaceport_opponent
            L19_2 = tostring
            L20_2 = L2_2.opponent_uid
            L19_2 = L19_2(L20_2)
            L18_2 = L18_2[L19_2]
            L19_2 = L17_2.id
            L18_2 = L18_2[L19_2]
            L19_2 = L17_2.mp_percent
            L18_2.mp_percent = L19_2
        end
        else
          L18_2 = A1_2.ds
          L18_2 = L18_2.spaceport_opponent
          L19_2 = tostring
          L20_2 = L2_2.opponent_uid
          L19_2 = L19_2(L20_2)
          L18_2 = L18_2[L19_2]
          L19_2 = L17_2.id
          L18_2 = L18_2[L19_2]
          L18_2.is_dead = 1
        end
      end
    end
  end
  L13_2 = A0_2.args
  L13_2 = L13_2.result_code
  L14_2 = L3_1.battle_result_code
  L14_2 = L14_2.win
  L13_2 = L13_2 == L14_2
  if L13_2 then
    L14_2 = L6_2.spaceport_complexity
    L15_2 = L3_1.spaceport_complexity
    L15_2 = L15_2._tostring
    L15_2 = L15_2[L14_2]
    L16_2 = L2_1.spaceport_settings
    L17_2 = "spaceport_team_exp_"
    L18_2 = L15_2
    L17_2 = L17_2 .. L18_2
    L16_2 = L16_2[L17_2]
    L17_2 = {}
    L18_2 = L3_1.reward_type
    L18_2 = L18_2.exp
    L17_2.type = L18_2
    L18_2 = L4_1.apply
    L19_2 = A1_2
    L20_2 = "spaceport_exp"
    L21_2 = L16_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L17_2.amount = L18_2
    L19_2 = A0_2
    L18_2 = A0_2.add_reward
    L20_2 = A1_2
    L21_2 = L17_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L17_2 = L18_2
    L18_2 = L17_2.amount
    A0_2.team_exp_reward = L18_2
    if L13_2 then
      L18_2 = math
      L18_2 = L18_2.max
      L19_2 = 1
      L20_2 = 3 - L8_2
      L18_2 = L18_2(L19_2, L20_2)
      if L18_2 then
        goto lbl_234
      end
    end
    L18_2 = 0
    ::lbl_234::
    L2_2.stars = L18_2
    if L13_2 then
      L20_2 = A0_2
      L19_2 = A0_2.emmit_quest_event
      L21_2 = "event_spaceport_stage_complete"
      L22_2 = {}
      L19_2(L20_2, L21_2, L22_2)
    end
    L19_2 = A1_2.ds
    L19_2 = L19_2.spaceport_map
    L20_2 = L19_2
    L19_2 = L19_2.set_state
    L21_2 = L4_2
    L22_2 = L3_1.hex_state
    L22_2 = L22_2.reward_ready
    L19_2(L20_2, L21_2, L22_2)
  end
  L2_2.start_id = 0
end

L6_1.execute_impl = L7_1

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
    L3_2 = L5_1.create_pet
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L5_1.create_left_unit
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
end

L6_1.get_battle_hero = L7_1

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
    L3_2 = L5_1.create_pet
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L5_1.create_right_unit
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
end

L6_1.get_battle_enemy = L7_1

function L7_1(A0_2, A1_2, A2_2)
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
    L6_2 = L6_2.spaceport_heroes
    L7_2 = L3_2.id
    L4_2 = L6_2[L7_2]
  else
    L5_2 = A2_2.type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.mercenary
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.mercenaries
      L4_2 = L5_2.spaceport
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
        L6_2 = L6_2.spaceport_heroes
        L7_2 = L3_2.id
        L4_2 = L6_2[L7_2]
      end
    end
  end
  return L4_2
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
return L6_1
