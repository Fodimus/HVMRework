local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.tower_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "minigame_tower_award"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.minigame_towers
  L3_2 = A0_2.args
  L3_2 = L3_2.tower_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_1.minigame_towers
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.tower_id
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "No tower: "
    L6_2 = tostring
    L7_2 = A0_2.args
    L7_2 = L7_2.tower_id
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.minigame_towers
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2
  L4_2 = L4_2.get_common_data
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.stage
  L6_2 = L4_2.total_stages
  if L5_2 >= L6_2 then
    L5_2 = A0_2.throw
    L6_2 = "Tower is completed"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.give_stage_reward
  L7_2 = A1_2
  L8_2 = A0_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "Minigame tower award err: "
    L9_2 = tostring
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
  end
  A0_2.rewards = L5_2
  L7_2 = ipairs
  L8_2 = A0_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
