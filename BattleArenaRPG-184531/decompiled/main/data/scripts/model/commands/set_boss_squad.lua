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
L5_1.type = "number"
L4_1.boss_id = L5_1
L5_1 = {}
L5_1.type = "table"
L4_1.heroes = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_boss_squad"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.divide_units
  L4_2 = A0_2.args
  L4_2 = L4_2.heroes
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = #L2_2
  if L4_2 < 1 then
    L5_2 = A0_2.throw
    L6_2 = "empty heroes"
    L5_2(L6_2)
  elseif 5 < L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "too many heroes"
    L5_2(L6_2)
  end
  L5_2 = #L3_2
  if 1 < L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "too many pets"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.pve_boss_squad
  L6_2 = A0_2.args
  L6_2 = L6_2.boss_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.set
  L8_2 = A0_2.args
  L8_2 = L8_2.heroes
  L9_2 = A0_2.throw
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = nil
    L12_2 = L10_2.type
    L13_2 = L2_1.unit_type
    L13_2 = L13_2.hero
    if L12_2 ~= L13_2 then
      L12_2 = L10_2.type
      L13_2 = L2_1.unit_type
      L13_2 = L13_2.pet
      if L12_2 ~= L13_2 then
        goto lbl_54
      end
    end
    L12_2 = A1_2.ds
    L12_2 = L12_2.boss_heroes
    L13_2 = L10_2.id
    L11_2 = L12_2[L13_2]
    goto lbl_62
    ::lbl_54::
    L12_2 = L10_2.type
    L13_2 = L2_1.unit_type
    L13_2 = L13_2.mercenary
    if L12_2 == L13_2 then
      L12_2 = A1_2.ds
      L12_2 = L12_2.mercenaries
      L11_2 = L12_2.pve_boss
    end
    ::lbl_62::
    L12_2 = A0_2.assert
    L13_2 = L11_2.is_dead
    L13_2 = L13_2 == 0
    L14_2 = "try use dead hero"
    L12_2(L13_2, L14_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
