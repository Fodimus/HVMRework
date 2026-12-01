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
L4_1.heroes = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.opponent_uid = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_paragon_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.is_started
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "paragon not started"
    L3_2(L4_2)
  end
  L3_2 = "paragon"
  L5_2 = A0_2
  L4_2 = A0_2.divide_units
  L6_2 = A0_2.args
  L6_2 = L6_2.heroes
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = #L4_2
  if L6_2 < 1 then
    L7_2 = A0_2.throw
    L8_2 = "empty heroes"
    L7_2(L8_2)
  end
  if 5 < L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "too many heroes"
    L7_2(L8_2)
  end
  L7_2 = #L5_2
  if 1 < L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "too many pets"
    L7_2(L8_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.paragon_heroes
  L8_2 = A1_2.ds
  L8_2 = L8_2.squad
  L8_2 = L8_2[L3_2]
  L10_2 = L8_2
  L9_2 = L8_2.set
  L11_2 = A0_2.args
  L11_2 = L11_2.heroes
  L12_2 = A0_2.throw
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = ipairs
  L10_2 = A0_2.args
  L10_2 = L10_2.heroes
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = nil
    L15_2 = L13_2.type
    L16_2 = L2_1.unit_type
    L16_2 = L16_2.hero
    if L15_2 ~= L16_2 then
      L15_2 = L13_2.type
      L16_2 = L2_1.unit_type
      L16_2 = L16_2.pet
      if L15_2 ~= L16_2 then
        goto lbl_72
      end
    end
    L15_2 = L13_2.id
    L15_2 = L7_2[L15_2]
    L16_2 = L15_2
    L15_2 = L15_2.dump
    L17_2 = A1_2.exec_time
    L15_2 = L15_2(L16_2, L17_2)
    L14_2 = L15_2
    L15_2 = A0_2.assert
    L16_2 = L14_2.is_dead
    L16_2 = L16_2 == false
    L17_2 = "try use dead hero"
    L15_2(L16_2, L17_2)
    ::lbl_72::
  end
  L10_2 = L2_2
  L9_2 = L2_2.can_attack_opponent
  L11_2 = A1_2
  L12_2 = A0_2.args
  L12_2 = L12_2.opponent_uid
  L13_2 = A1_2.exec_time
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  if not L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "can attack opponent"
    L10_2(L11_2)
  end
  L11_2 = L2_2
  L10_2 = L2_2.get_opponent
  L12_2 = A0_2.args
  L12_2 = L12_2.opponent_uid
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A1_2
  L11_2 = A1_2.rand32
  L11_2 = L11_2(L12_2)
  L10_2.start_id = L11_2
end

L3_1.execute_impl = L4_1
return L3_1
