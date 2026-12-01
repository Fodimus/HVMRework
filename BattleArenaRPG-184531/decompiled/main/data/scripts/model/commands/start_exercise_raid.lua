local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.start_stage_raid"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands.set_exercise_battle_result"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.stage_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.amount = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_exercise_raid"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = assert
  L4_2 = L2_1.special_stage_rewards
  L4_2 = L4_2.by_id
  L5_2 = A0_2.args
  L5_2 = L5_2.stage_id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A1_2
    L9_2 = A1_2.random
    L11_2 = 0
    L12_2 = 100
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L8_2.probe
    if L9_2 <= L10_2 then
      L10_2 = A1_2
      L9_2 = A1_2.random
      L11_2 = L8_2.amount
      L12_2 = L8_2.max_amount
      if not L12_2 then
        L12_2 = L8_2.amount
      end
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = {}
      L13_2 = L8_2.id
      L12_2.id = L13_2
      L13_2 = L8_2.type
      L12_2.type = L13_2
      L12_2.amount = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L2_2
end

L6_1.generate_loot = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.apply_actions
  L5_2 = A1_2
  L6_2 = A2_2.def
  L7_2 = A3_2
  L8_2 = A3_2.exec_time
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.apply_actions = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.assert
  L3_2 = L2_1.special_stages
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.stage_id
  L3_2 = L3_2[L4_2]
  L4_2 = "unknown stage_id"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.amount
  if L3_2 < 1 then
    L3_2 = A0_2.throw
    L4_2 = "amount must be greater zero"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.special_stages
  L4_2 = L2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.assert
  L6_2 = L3_2
  L5_2 = L3_2.is_available
  L5_2 = L5_2(L6_2)
  L6_2 = "stage unavailable"
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.assert
  L5_2 = L3_2.stars
  L5_2 = L5_2 == 3
  L6_2 = "try to raid without 3 stars"
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.special_stages
  L5_2 = assert
  L6_2 = L2_1.exercises
  L6_2 = L6_2.by_id
  L7_2 = L2_2.exercise_id
  L6_2 = L6_2[L7_2]
  L7_2 = "unknown exercise:"
  L8_2 = tostring
  L9_2 = L2_2.exercise_id
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.assert
  L8_2 = L3_2
  L7_2 = L3_2.is_active_today
  L9_2 = A1_2.exec_time
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "today closed"
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_vip_level_settings
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.amount
  if 1 < L7_2 then
    L7_2 = L6_2.raid_multiple
    if not L7_2 then
      L7_2 = A0_2.throw
      L8_2 = "multiple raid locked by vip level"
      L7_2(L8_2)
    end
  end
  L8_2 = L3_2
  L7_2 = L3_2.get_day_starts
  L9_2 = A1_2.exec_time
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.args
  L8_2 = L8_2.amount
  L7_2 = L7_2 + L8_2
  L8_2 = nil
  L10_2 = L3_2
  L9_2 = L3_2.get_chances_limit
  L9_2 = L9_2(L10_2)
  if L7_2 > L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "day starts limit reached"
    L10_2(L11_2)
  end
  L11_2 = L3_2
  L10_2 = L3_2.get_energy_cost
  L10_2 = L10_2(L11_2)
  if L10_2 and 0 < L10_2 then
    L11_2 = A0_2.args
    L11_2 = L11_2.amount
    L10_2 = L10_2 * L11_2
    L11_2 = A1_2.ds
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.get_energy
    L13_2 = A1_2.exec_time
    L11_2, L12_2 = L11_2(L12_2, L13_2)
    if L10_2 > L11_2 then
      L13_2 = A0_2.throw
      L14_2 = "not enougth energy"
      L13_2(L14_2)
    end
    L13_2 = A1_2.ds
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.spend_energy
    L15_2 = L10_2
    L16_2 = A1_2.exec_time
    L17_2 = A0_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L12_2 = L3_2
  L11_2 = L3_2.set_day_starts
  L13_2 = L7_2
  L14_2 = A1_2.exec_time
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A0_2
  L11_2 = A0_2.generate_rewards
  L13_2 = A1_2
  L14_2 = L3_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = 1
  L12_2 = A0_2.args
  L12_2 = L12_2.amount
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L3_1.check_special_shop_available
    L16_2 = A1_2
    L17_2 = L2_2
    L15_2(L16_2, L17_2)
  end
  L11_2 = 1
  L12_2 = A0_2.args
  L12_2 = L12_2.amount
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L16_2 = A0_2
    L15_2 = A0_2.emmit_quest_event
    L17_2 = "event_exercise_complete"
    L18_2 = {}
    L19_2 = L2_2.exercise_id
    L18_2.id = L19_2
    L15_2(L16_2, L17_2, L18_2)
  end
end

L6_1.execute_impl = L7_1
return L6_1
