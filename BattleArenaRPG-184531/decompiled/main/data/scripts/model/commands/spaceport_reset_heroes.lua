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
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "spaceport_reset_heroes"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.spend_gems
  L4_2 = L2_1.spaceport_settings
  L4_2 = L4_2.heroes_reset_cost
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L3_1.currency
  L2_2 = L2_2.gems
  A0_2.currency = L2_2
  L2_2 = L2_1.spaceport_settings
  L2_2 = L2_2.heroes_reset_cost
  A0_2.spent_currency = L2_2
  L2_2 = pairs
  L3_2 = A1_2.ds
  L3_2 = L3_2.spaceport_heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.clear
    L7_2(L8_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
