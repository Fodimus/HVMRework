local L0_1, L1_1, L2_1, L3_1, L4_1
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
L4_1 = {}
L4_1.type = "table"
L3_1.data = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "isometric_quest_map_collect"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.isometric_quests
  L3_2 = L2_2
  L2_2 = L2_2.save_map_state
  L4_2 = A1_2
  L5_2 = A0_2.args
  L5_2 = L5_2.data
  L6_2 = A0_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.args
  L2_2 = L2_2.data
  L2_2 = L2_2.do_start_quest
  if L2_2 then
    L2_2 = A1_2.ds
    L2_2 = L2_2.isometric_quests
    L3_2 = L2_2
    L2_2 = L2_2.do_start_quest
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A0_2.args
    L6_2 = L6_2.data
    L6_2 = L6_2.do_start_quest
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = A0_2.args
    L2_2 = L2_2.data
    L2_2 = L2_2.do_quest_step
    if L2_2 then
      L2_2 = A1_2.ds
      L2_2 = L2_2.isometric_quests
      L3_2 = L2_2
      L2_2 = L2_2.do_quest_step
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A0_2.args
      L6_2 = L6_2.data
      L6_2 = L6_2.do_quest_step
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2.rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.add_item
    L9_2 = A1_2
    L10_2 = L6_2
    L11_2 = {}
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
