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
L5_1 = {}
L6_1 = {}
L6_1.type = "table"
L5_1.items = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_relic_craft"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.relic_cube
  L3_2 = L2_2
  L2_2 = L2_2.get_active
  L4_2 = A1_2.exec_time
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L3_1.relic_cube_state
  L4_2 = L4_2.none
  if L3_2 ~= L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid state"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.spent_items = L4_2
  L4_2 = 0
  L5_2 = A1_2.ds
  L5_2 = L5_2.inventory
  L6_2 = ipairs
  L7_2 = A0_2.args
  L7_2 = L7_2.items
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L5_2
    L11_2 = L5_2.subtract_item
    L13_2 = assert
    L14_2 = L10_2.id
    L13_2 = L13_2(L14_2)
    L14_2 = assert
    L15_2 = L10_2.c
    L14_2, L15_2 = L14_2(L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = assert
    L12_2 = L2_1.items
    L12_2 = L12_2.by_id
    L13_2 = L10_2.id
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2(L12_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.spent_items
    L14_2 = {}
    L15_2 = L10_2.id
    L14_2.id = L15_2
    L15_2 = L10_2.c
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = L11_2.enhance_value
    L13_2 = L10_2.c
    L12_2 = L12_2 * L13_2
    L4_2 = L4_2 + L12_2
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.relic_cube
  L7_2 = L6_2
  L6_2 = L6_2.start
  L8_2 = L2_2
  L9_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2.exp
  if L4_2 < L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "not enough exp"
    L9_2 = {}
    L10_2 = L6_2.exp
    L9_2.need = L10_2
    L9_2.got = L4_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L3_1.currency
  L7_2 = L7_2.relic_coins
  A0_2.currency = L7_2
  L7_2 = L6_2.cost
  A0_2.spent_currency = L7_2
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.spend_relic_coins
  L9_2 = L6_2.cost
  L10_2 = A0_2
  L7_2(L8_2, L9_2, L10_2)
end

L4_1.execute_impl = L5_1
return L4_1
