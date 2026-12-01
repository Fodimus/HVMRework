local L0_1, L1_1, L2_1, L3_1, L4_1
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
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_boss"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A1_2.ds
  L5_2 = L5_2.bosses
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.last_activate_at
    if L3_2 < L9_2 then
      L9_2 = tonumber
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L2_2 = L9_2
      L3_2 = L8_2.last_activate_at
    end
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L2_1.bosses
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    if L2_2 ~= L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = next
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L4_2
    L7_2 = L2_1.bosses
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[1]
    L5_2(L6_2, L7_2)
  end
  L5_2 = A1_2.rand
  L6_2 = L5_2
  L5_2 = L5_2.random_element
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.bosses
  L7_2 = L6_2
  L6_2 = L6_2.start
  L8_2 = L5_2
  L9_2 = A1_2.exec_time
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.boss_stages
  L7_2 = L6_2
  L6_2 = L6_2.clear
  L6_2(L7_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.boss_heroes
  L7_2 = L6_2
  L6_2 = L6_2.clear
  L6_2(L7_2)
  L6_2 = A1_2.data_storage
  L7_2 = L6_2
  L6_2 = L6_2.remove_key
  L8_2 = "mercenaries"
  L9_2 = "pve_boss"
  L6_2(L7_2, L8_2, L9_2)
end

L3_1.execute_impl = L4_1
return L3_1
