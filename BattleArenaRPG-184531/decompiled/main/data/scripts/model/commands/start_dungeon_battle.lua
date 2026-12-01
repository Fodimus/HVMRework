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
L6_1.type = "table"
L5_1.heroes = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_dungeon_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_level_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "not found dungeon level_def"
    L4_2(L5_2)
  end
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
  L7_2 = ipairs
  L8_2 = A0_2.args
  L8_2 = L8_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = nil
    L13_2 = L11_2.type
    L14_2 = L2_1.unit_type
    L14_2 = L14_2.hero
    if L13_2 ~= L14_2 then
      L13_2 = L11_2.type
      L14_2 = L2_1.unit_type
      L14_2 = L14_2.pet
      if L13_2 ~= L14_2 then
        goto lbl_54
      end
    end
    L13_2 = A1_2.ds
    L13_2 = L13_2.dungeon_heroes
    L14_2 = L11_2.id
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2
    L13_2 = L13_2.dump
    L13_2 = L13_2(L14_2)
    L12_2 = L13_2
    ::lbl_54::
    L13_2 = A0_2.assert
    L14_2 = L12_2.is_dead
    L14_2 = L14_2 == false
    L15_2 = "try use dead hero"
    L13_2(L14_2, L15_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.squad
  L7_2 = L7_2.dungeon
  L9_2 = L7_2
  L8_2 = L7_2.set
  L10_2 = A0_2.args
  L10_2 = L10_2.heroes
  L11_2 = A0_2.throw
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L2_2
  L8_2 = L2_2.is_boss_battle
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L3_1.dungeon_boss_settings
    L9_2 = L9_2.boss_cost
    if L9_2 then
      goto lbl_81
    end
  end
  L9_2 = 1
  ::lbl_81::
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L11_2 = L10_2
  L10_2 = L10_2.get_energy
  L12_2 = A1_2.exec_time
  L10_2, L11_2 = L10_2(L11_2, L12_2)
  L12_2 = L3_2.energy_cost
  L12_2 = L12_2 * L9_2
  if L10_2 < L12_2 then
    L13_2 = A0_2.throw
    L14_2 = "not enougth energy"
    L13_2(L14_2)
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.user
  L14_2 = L13_2
  L13_2 = L13_2.spend_energy
  L15_2 = L12_2
  L16_2 = A1_2.exec_time
  L17_2 = A0_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  A0_2.spent_energy = L12_2
  L14_2 = L2_2
  L13_2 = L2_2.get_opponent_def
  L13_2 = L13_2(L14_2)
  L15_2 = L2_2
  L14_2 = L2_2.set_oppponent
  L16_2 = L13_2.number
  L14_2(L15_2, L16_2)
end

L4_1.execute_impl = L5_1
return L4_1
