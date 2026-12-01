local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_stage_battle_result"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.stage_id = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "battle_result_code"
L6_1.result_code = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.log = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_exercise_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = {}
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L7_2.name = "portal_drop"
  L8_2 = L3_1.exercises_group
  L8_2 = L8_2.island_items
  L7_2.group = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L7_2.name = "trialland_drop"
  L8_2 = L3_1.exercises_group
  L8_2 = L8_2.island_resources
  L7_2.group = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L7_2.name = "guards_island_drop"
  L8_2 = L3_1.exercises_group
  L8_2 = L8_2.island_guardian
  L7_2.group = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A2_2.model
    L10_2 = L10_2.actions
    L11_2 = L10_2
    L10_2 = L10_2.get
    L12_2 = L9_2.name
    L13_2 = A3_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = log
    L11_2 = L11_2.debug
    L12_2 = "action "
    L13_2 = L9_2.name
    L12_2 = L12_2 .. L13_2
    L13_2 = L0_1.tostringf
    L14_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L13_2(L14_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L11_2 = L2_1.exercises
    L11_2 = L11_2.by_id
    L12_2 = A1_2.exercise_id
    L11_2 = L11_2[L12_2]
    L12_2 = L10_2.active
    if L12_2 then
      L12_2 = L11_2.group
      L13_2 = L9_2.group
      if L12_2 == L13_2 then
        L12_2 = ipairs
        L13_2 = A0_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L17_2 = L16_2.type
          L18_2 = L3_1.reward_type
          L18_2 = L18_2.item
          if L17_2 == L18_2 then
            L17_2 = log
            L17_2 = L17_2.debug
            L18_2 = L10_2.name
            L19_2 = ":"
            L18_2 = L18_2 .. L19_2
            L19_2 = L16_2.amount
            if not L19_2 then
              L19_2 = 1
            end
            L20_2 = "->"
            L21_2 = L16_2.amount
            if not L21_2 then
              L21_2 = 1
            end
            L22_2 = L10_2.mul
            L21_2 = L21_2 * L22_2
            L17_2(L18_2, L19_2, L20_2, L21_2)
            L17_2 = L16_2.amount
            if not L17_2 then
              L17_2 = 1
            end
            L18_2 = L10_2.mul
            L17_2 = L17_2 * L18_2
            L16_2.amount = L17_2
          end
        end
      end
    end
  end
end

L5_1.apply_actions = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = assert
  L5_2 = L2_1.special_battles
  L5_2 = L5_2.by_id
  L6_2 = A1_2.id
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2.waves
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = {}
    L12_2 = ipairs
    L13_2 = L9_2.monsters
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = {}
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L10_2
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L11_2
      L20_2 = {}
      L21_2 = L0_1.iif
      L22_2 = L9_2.boss_position
      L22_2 = L22_2 == L15_2
      L23_2 = 70
      L24_2 = 30
      L21_2 = L21_2(L22_2, L23_2, L24_2)
      L20_2.p = L21_2
      L20_2.v = L17_2
      L18_2(L19_2, L20_2)
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L2_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = {}
    L15_2 = L0_1.iif
    L16_2 = L4_2.waves
    L16_2 = #L16_2
    L16_2 = L16_2 == L8_2
    L17_2 = 70
    L18_2 = 30
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L14_2.p = L15_2
    L14_2.v = L11_2
    L12_2(L13_2, L14_2)
  end
  L5_2 = assert
  L6_2 = L2_1.special_stage_rewards
  L6_2 = L6_2.by_id
  L7_2 = A1_2.id
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.probe
    while 100 < L11_2 do
      L13_2 = A0_2
      L12_2 = A0_2.probe
      L14_2 = L3_2
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = A0_2
      L13_2 = A0_2.probe
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L15_2 = A0_2
      L14_2 = A0_2.random
      L16_2 = L10_2.amount
      L17_2 = L10_2.max_amount
      if not L17_2 then
        L17_2 = L10_2.amount
      end
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L13_2
      L17_2 = {}
      L18_2 = L10_2.id
      L17_2.id = L18_2
      L18_2 = L10_2.type
      L17_2.type = L18_2
      L17_2.amount = L14_2
      L15_2(L16_2, L17_2)
      L11_2 = L11_2 - 100
    end
    L13_2 = A0_2
    L12_2 = A0_2.random
    L14_2 = 0
    L15_2 = 100
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L11_2 >= L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.probe
      L14_2 = L3_2
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = A0_2
      L13_2 = A0_2.probe
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L15_2 = A0_2
      L14_2 = A0_2.random
      L16_2 = L10_2.amount
      L17_2 = L10_2.max_amount
      if not L17_2 then
        L17_2 = L10_2.amount
      end
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L13_2
      L17_2 = {}
      L18_2 = L10_2.id
      L17_2.id = L18_2
      L18_2 = L10_2.type
      L17_2.type = L18_2
      L17_2.amount = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  return L2_2
end

L5_1.generate_loot = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.apply_actions
  L3_2 = A0_2.collected_loot
  L5_2 = A0_2
  L4_2 = A0_2.get_stage_def
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L5_1.process_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.assert
  L2_2 = L2_1.special_battles
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = "unknown stage_id"
  return L1_2(L2_2, L3_2)
end

L5_1.get_battle_def = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.assert
  L2_2 = L2_1.special_stages
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = "unknown stage_id"
  return L1_2(L2_2, L3_2)
end

L5_1.get_stage_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.special_stages
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  return L2_2
end

L5_1.get_stage_info = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.on_stage_complete = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stage_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L4_2 = L2_2.start_id
  L5_2 = _G
  L5_2 = L5_2.log
  L5_2 = L5_2.info
  L6_2 = "seed"
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = L3_2.seed
  if L5_2 then
    L5_2 = L3_2.seed
    if L5_2 == L4_2 then
      goto lbl_26
    end
  end
  L5_2 = A0_2.throw
  L6_2 = "invalid seed"
  L7_2 = {}
  L7_2.expected = L4_2
  L8_2 = L3_2.seed
  L7_2.actual = L8_2
  L5_2(L6_2, L7_2)
  ::lbl_26::
  L5_2 = L5_1.generate_loot
  L6_2 = L4_1
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_stage_info
  L9_2 = A1_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = _G
  L6_2 = L6_2.log
  L6_2 = L6_2.info
  L7_2 = "loot:"
  L8_2 = L0_1.tostring
  L9_2 = L5_2
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = A0_2
  L6_2 = A0_2.verify_log_heroes
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.process_battle_log
  L8_2 = A1_2
  L9_2 = L3_2
  L10_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_stage_def
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.result_code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.win
  if L7_2 == L8_2 then
    L8_2 = A0_2
    L7_2 = A0_2.emmit_quest_event
    L9_2 = "event_exercise_complete"
    L10_2 = {}
    L11_2 = L6_2.exercise_id
    L10_2.id = L11_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.process_battle_log
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.process_battle_log = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.mercenary
  if L3_2 == L4_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.mercenaries
    L3_2 = L3_2.islands
    return L3_2
  else
    L3_2 = L5_1.baseclass
    L3_2 = L3_2.get_hero_model
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2)
  end
end

L5_1.get_hero_model = L6_1
return L5_1
