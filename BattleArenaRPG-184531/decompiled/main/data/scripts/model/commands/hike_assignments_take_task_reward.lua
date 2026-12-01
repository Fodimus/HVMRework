local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hike_assignments_take_task_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.task_id = L5_1
L5_1 = {}
L5_1.type = "boolean"
L5_1.optional = true
L4_1.paid = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.hike_assignments
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "assignments locked"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_task
  L5_2 = A0_2.args
  L5_2 = L5_2.task_id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_state
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.args
  L5_2 = L5_2.paid
  if L5_2 then
    L5_2 = L2_1.assignments_state
    L5_2 = L5_2.accepted
    if L4_2 ~= L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "wrong paid state"
      L5_2(L6_2)
    end
    L6_2 = L2_2
    L5_2 = L2_2.have_pass
    L7_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L6_2 = A0_2.throw
      L7_2 = "need pass"
      L6_2(L7_2)
    end
    L7_2 = L3_2
    L6_2 = L3_2.calc_speed_price
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.ds
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    if L6_2 > L7_2 then
      L8_2 = A0_2.throw
      L9_2 = "need more gems"
      L8_2(L9_2)
    end
    A0_2.spent_gems = L6_2
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L9_2 = L8_2
    L8_2 = L8_2.spend_gems
    L10_2 = L6_2
    L11_2 = A0_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L5_2 = L2_1.assignments_state
    L5_2 = L5_2.completed
    if L4_2 ~= L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "wrong state"
      L5_2(L6_2)
    end
  end
  L5_2 = {}
  A0_2.rewards = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.take_reward
  L7_2 = A1_2.exec_time
  L8_2 = A0_2
  L9_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L2_2
  L5_2 = L2_2.update_last_action
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L14_2 = {}
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
