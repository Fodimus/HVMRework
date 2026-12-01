local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L3_1.id = "number"
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_festive_quest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.festive_event
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event action not active"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.festive_quests
  L6_2 = L4_2
  L5_2 = L4_2.need_reset
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "festive quests need restart"
    L5_2(L6_2)
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.get
  L7_2 = A0_2.args
  L7_2 = L7_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_complete
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "quest must be completed"
    L6_2(L7_2)
  end
  L6_2 = {}
  A0_2.rewards = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.collect
  L8_2 = A0_2
  L9_2 = A1_2.exec_time
  L10_2 = A1_2.rand
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = L4_2
  L6_2 = L4_2.try_restart
  L8_2 = A0_2.args
  L8_2 = L8_2.id
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
