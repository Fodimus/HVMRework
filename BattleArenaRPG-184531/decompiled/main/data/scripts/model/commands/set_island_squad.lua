local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.pet"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.stage_id = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.heroes = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_island_squad"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L5_2 = A0_2.assert
  L6_2 = L2_1.special_stages
  L6_2 = L6_2.by_id
  L7_2 = A0_2.args
  L7_2 = L7_2.stage_id
  L6_2 = L6_2[L7_2]
  L7_2 = "unknown stage_id"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.special_stages
  L7_2 = L5_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = A0_2.assert
  L9_2 = L6_2
  L8_2 = L6_2.is_unlocked
  L8_2 = L8_2(L9_2)
  L9_2 = "stage locked"
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.assert
  L9_2 = L6_2
  L8_2 = L6_2.is_available
  L8_2 = L8_2(L9_2)
  L9_2 = "stage unavailable"
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.assert
  L9_2 = L6_2
  L8_2 = L6_2.is_active_today
  L10_2 = A1_2.exec_time
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = "today closed"
  L7_2(L8_2, L9_2)
  L7_2 = L5_2.exercise_id
  if not L7_2 then
    L8_2 = A0_2.throw
    L9_2 = "wrong stage def"
    L8_2(L9_2)
  end
  L8_2 = A1_2.model
  L8_2 = L8_2.special_stages
  L9_2 = L8_2
  L8_2 = L8_2.filter_heroes
  L10_2 = A1_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = pairs
  L10_2 = L2_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L3_1.check_hero_exist
    L15_2 = A1_2
    L16_2 = L13_2.id
    L14_2(L15_2, L16_2)
    L14_2 = L8_2[L12_2]
    if not L14_2 then
      L14_2 = A0_2.throw
      L15_2 = "hero id = "
      L16_2 = L12_2
      L17_2 = " is not allowed"
      L14_2(L15_2, L16_2, L17_2)
    end
  end
  L9_2 = pairs
  L10_2 = L3_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L4_1.check_pet_exist
    L15_2 = A1_2
    L16_2 = L13_2.id
    L14_2(L15_2, L16_2)
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.islands_squad
  L10_2 = L5_2.exercise_id
  L9_2 = L9_2[L10_2]
  L10_2 = L9_2
  L9_2 = L9_2.set
  L11_2 = A0_2.args
  L11_2 = L11_2.heroes
  L12_2 = A0_2.throw
  L9_2(L10_2, L11_2, L12_2)
end

L5_1.execute_impl = L6_1
return L5_1
