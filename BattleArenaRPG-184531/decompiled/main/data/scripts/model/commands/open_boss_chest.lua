local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_boss_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L5_1 = {}
L5_1.type = "id"
L5_1.table = "bosses"
L5_1.key = "id"
L4_1.boss_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.bosses
  L3_2 = A0_2.args
  L3_2 = L3_2.boss_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.has_chest
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "chest not ready"
    L3_2(L4_2)
  end
  L3_2 = {}
  A0_2.rewards = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_open_chest
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.chest = L3_2
  L3_2 = L2_1.generate
  L4_2 = A1_2
  L5_2 = A0_2.chest
  L6_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = {}
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L2_2.chest = 0
end

L3_1.execute_impl = L4_1
return L3_1
