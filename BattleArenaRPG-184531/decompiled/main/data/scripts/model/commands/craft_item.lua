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
L4_1.item_id = L5_1
L5_1 = {}
L5_1.type = "number"
L5_1.optional = true
L4_1.count = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "craft_item"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L1_1.assert
  L5_2 = L2_1.craft
  L5_2 = L5_2.by_item_id
  L5_2 = L5_2[A1_2]
  L6_2 = "should not do anything as there is no such craft item in config"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2.components
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.ds
    L10_2 = L10_2.inventory
    L11_2 = L10_2
    L10_2 = L10_2.subtract_item
    L12_2 = L9_2.id
    L13_2 = L9_2.count
    L13_2 = L13_2 * A2_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = L4_2.price
  L5_2 = L5_2 * A2_2
  L6_2 = A0_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.spend_gold
  L8_2 = L5_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.ds
  L6_2 = L6_2.inventory
  L7_2 = L6_2
  L6_2 = L6_2.add_item
  L8_2 = L4_2.item_id
  L9_2 = A2_2
  L10_2 = A3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L3_1.craft = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.args
  L2_2 = L2_2.item_id
  L3_2 = A0_2.args
  L3_2 = L3_2.count
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L3_1.craft
  L5_2 = A1_2
  L6_2 = L2_2
  L7_2 = L3_2
  L8_2 = A0_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L3_1.execute_impl = L4_1
return L3_1
