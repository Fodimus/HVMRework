local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.amount = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "convert_gems_to_gold"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = A0_2.args
  L3_2 = L3_2.amount
  L4_2 = L3_1.settings
  L4_2 = L4_2.step_gems_to_convert
  if L3_2 < L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid gems amount"
    L4_2(L5_2)
  end
  L4_2 = L2_2.resources
  L4_2 = L4_2.gems
  if L3_2 > L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "need more resources"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = A0_2.args
  L7_2 = L7_2.amount
  L8_2 = A0_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.args
  L5_2 = L5_2.amount
  L6_2 = L3_1.settings
  L6_2 = L6_2.gems_to_coins_convert
  L5_2 = L5_2 * L6_2
  L7_2 = L2_2
  L6_2 = L2_2.add_gold
  L8_2 = L5_2
  L9_2 = A0_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.emmit_stat_event
  L8_2 = "spent"
  L9_2 = {}
  L10_2 = "convert_gems"
  L9_2.k1 = "convert"
  L9_2.type = "gems"
  L9_2.count = L3_2
  L11_2 = L2_2.resources
  L11_2 = L11_2.gems
  L9_2.value = L11_2
  L9_2[1] = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.emmit_stat_event
  L8_2 = "gain"
  L9_2 = {}
  L10_2 = "convert_gems"
  L9_2.k1 = "convert"
  L9_2.type = "gold"
  L9_2.count = L5_2
  L11_2 = L2_2.resources
  L11_2 = L11_2.gold
  L9_2.value = L11_2
  L9_2[1] = L10_2
  L6_2(L7_2, L8_2, L9_2)
end

L4_1.execute_impl = L5_1
return L4_1
