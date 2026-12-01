local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "table"
L4_1.units = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_use_units"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "event not active"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.divide_units
  L5_2 = A0_2.args
  L5_2 = L5_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L6_2 = #L3_2
  if L6_2 < 1 then
    L7_2 = A0_2.throw
    L8_2 = "need more heroes"
    L7_2(L8_2)
  end
  if 5 < L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "too many heroes"
    L7_2(L8_2)
  end
  L7_2 = #L4_2
  if 1 < L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "too many pets"
    L7_2(L8_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.depths_chaos_squad
  L8_2 = A1_2.ds
  L8_2 = L8_2.depths_chaos_mercenary
  L10_2 = L8_2
  L9_2 = L8_2.get_all
  L9_2 = L9_2(L10_2)
  L11_2 = L7_2
  L10_2 = L7_2.get_squad
  L10_2, L11_2 = L10_2(L11_2)
  L12_2 = pairs
  L13_2 = L10_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L7_2[L16_2]
    L18_2 = L17_2
    L17_2 = L17_2.set_unused
    L17_2(L18_2)
  end
  L12_2 = ipairs
  L13_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L8_2[L16_2]
    L18_2 = L17_2
    L17_2 = L17_2.set_unused
    L17_2(L18_2)
  end
  L12_2 = ipairs
  L13_2 = A0_2.args
  L13_2 = L13_2.units
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.type
    L18_2 = L2_1.unit_type
    L18_2 = L18_2.mercenary
    if L17_2 == L18_2 then
      L17_2 = L0_1.is_element_in_table
      L18_2 = L9_2
      L19_2 = L16_2.id
      L17_2 = L17_2(L18_2, L19_2)
      if not L17_2 then
        L17_2 = A0_2.throw
        L18_2 = "wrong unit in dh"
        L17_2(L18_2)
      end
      L17_2 = L16_2.id
      L17_2 = L8_2[L17_2]
      L19_2 = L17_2
      L18_2 = L17_2.dump
      L18_2 = L18_2(L19_2)
      L19_2 = L18_2.is_dead
      if L19_2 then
        L19_2 = A0_2.throw
        L20_2 = "cant use dead unit in dh"
        L19_2(L20_2)
      end
      L20_2 = L17_2
      L19_2 = L17_2.set_used
      L19_2(L20_2)
    else
      L17_2 = L0_1.is_element_in_table
      L18_2 = L10_2
      L19_2 = L16_2.id
      L17_2 = L17_2(L18_2, L19_2)
      if not L17_2 then
        L17_2 = A0_2.throw
        L18_2 = "wrong unit in dh"
        L17_2(L18_2)
      end
      L17_2 = L16_2.id
      L17_2 = L7_2[L17_2]
      L19_2 = L17_2
      L18_2 = L17_2.dump
      L18_2 = L18_2(L19_2)
      L19_2 = L18_2.is_dead
      if L19_2 then
        L19_2 = A0_2.throw
        L20_2 = "cant use dead unit in dh"
        L19_2(L20_2)
      end
      L20_2 = L17_2
      L19_2 = L17_2.set_used
      L19_2(L20_2)
    end
  end
end

L3_1.execute_impl = L4_1
return L3_1
