local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.donated_hero"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.gold = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.hero_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "give_gold_for_donation"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.is_exist
  L3_2 = A1_2
  L4_2 = A0_2.args
  L4_2 = L4_2.hero_id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A1_2.data_storage
    L3_2 = L2_2
    L2_2 = L2_2.add
    L4_2 = "donated_heroes"
    L5_2 = A0_2.args
    L5_2 = L5_2.hero_id
    L6_2 = "gold_received"
    L7_2 = A0_2.args
    L7_2 = L7_2.gold
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  else
    L2_2 = A1_2.ds
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.add_gold
    L4_2 = A0_2.args
    L4_2 = L4_2.gold
    L5_2 = A0_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
