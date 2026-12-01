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
L6_1.type = "id"
L6_1.table = "bosses"
L6_1.key = "id"
L5_1.boss_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "reset_boss"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.bosses
  L3_2 = A0_2.args
  L3_2 = L3_2.boss_id
  L2_2 = L2_2[L3_2]
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.spend_gems
  L5_2 = L2_1.boss_settings
  L5_2 = L5_2.heroes_reset_cost
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L3_1.currency
  L3_2 = L3_2.gems
  A0_2.currency = L3_2
  L3_2 = L2_1.boss_settings
  L3_2 = L3_2.heroes_reset_cost
  A0_2.spent_currency = L3_2
  L3_2 = pairs
  L4_2 = A1_2.ds
  L4_2 = L4_2.boss_heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.clear
    L8_2(L9_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
