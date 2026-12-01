local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "assignments_accepte_task"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.task_id = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.heroes = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.assignments
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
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
  L5_2 = L3_1.assignments_state
  L5_2 = L5_2.generated
  if L4_2 ~= L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong state"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_used_defenders_map
  L7_2 = A0_2.args
  L7_2 = L7_2.task_id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A0_2.args
  L8_2 = L8_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A1_2.ds
    L12_2 = L12_2.heroes
    L12_2 = L12_2[L11_2]
    L14_2 = L12_2
    L13_2 = L12_2.is_unlocked
    L13_2 = L13_2(L14_2)
    if not L13_2 then
      L13_2 = A0_2.throw
      L14_2 = "hero locked"
      L13_2(L14_2)
    end
    L13_2 = L5_2[L11_2]
    if L13_2 then
      L13_2 = A0_2.throw
      L14_2 = "hero already used"
      L13_2(L14_2)
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L6_2
    L16_2 = L12_2
    L15_2 = L12_2.dump
    L15_2, L16_2 = L15_2(L16_2)
    L13_2(L14_2, L15_2, L16_2)
  end
  L8_2 = L3_2
  L7_2 = L3_2.check_requests
  L9_2 = L6_2
  L10_2 = A1_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L9_2 = A0_2.throw
    L10_2 = "task not ready"
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = L2_1.pets_settings
  L9_2 = L9_2.assignments_start_cost
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L11_2 = L10_2
  L10_2 = L10_2.spend_assignments_keys
  L12_2 = L9_2
  L13_2 = A1_2.exec_time
  L14_2 = A0_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = L3_2
  L10_2 = L3_2.accepte
  L12_2 = A1_2
  L13_2 = A0_2.args
  L13_2 = L13_2.heroes
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L2_2
  L10_2 = L2_2.update_last_action
  L12_2 = A1_2.exec_time
  L10_2(L11_2, L12_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.waterfall_offer
  L11_2 = L10_2
  L10_2 = L10_2.try_start
  L12_2 = "pet"
  L13_2 = A1_2
  L14_2 = A0_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
end

L4_1.execute_impl = L5_1
return L4_1
