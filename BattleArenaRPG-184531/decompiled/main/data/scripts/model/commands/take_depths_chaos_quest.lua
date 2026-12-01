local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "model.commands.base"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L3_1 = {}
L3_1.id = "number"
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_depths_chaos_quest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "depths_chaos is not active"
    L2_2(L3_2)
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_quests
  L4_2 = L2_2
  L3_2 = L2_2.need_reset
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "depths_chaos quests need reset"
    L3_2(L4_2)
  end
  L3_2 = L1_1.depths_chaos_quests
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L3_2.disabled
    if not L4_2 then
      goto lbl_35
    end
  end
  L4_2 = A0_2.throw
  L5_2 = "depths_chaos quest is not available"
  L4_2(L5_2)
  ::lbl_35::
  L5_2 = L2_2
  L4_2 = L2_2.get
  L6_2 = A0_2.args
  L6_2 = L6_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.show_id
  if L5_2 ~= 0 then
    L6_2 = L4_2
    L5_2 = L4_2.is_complete
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_49
    end
  end
  L5_2 = A0_2.throw
  L6_2 = "quest must be completed"
  L5_2(L6_2)
  ::lbl_49::
  L5_2 = {}
  A0_2.rewards = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.collect
  L7_2 = A0_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.start
  L7_2 = L4_2.show_id
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
