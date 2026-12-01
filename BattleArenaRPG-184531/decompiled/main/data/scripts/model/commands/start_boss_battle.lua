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
L6_1.type = "number"
L5_1.stage_id = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.heroes = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_boss_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = "pve_boss"
  L4_2 = A0_2
  L3_2 = A0_2.divide_units
  L5_2 = A0_2.args
  L5_2 = L5_2.heroes
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = #L3_2
  if L5_2 < 1 then
    L6_2 = A0_2.throw
    L7_2 = "empty heroes"
    L6_2(L7_2)
  end
  if 5 < L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "too many heroes"
    L6_2(L7_2)
  end
  L6_2 = #L4_2
  if 1 < L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "too many pets"
    L6_2(L7_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.boss_stages
  L7_2 = A0_2.args
  L7_2 = L7_2.stage_id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.def
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.get_energy
  L10_2 = A1_2.exec_time
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2.energy_cost
  if L8_2 < L10_2 then
    L11_2 = A0_2.throw
    L12_2 = "not enougth energy"
    L11_2(L12_2)
  end
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.spend_energy
  L13_2 = L10_2
  L14_2 = A1_2.exec_time
  L15_2 = A0_2
  L11_2(L12_2, L13_2, L14_2, L15_2)
  A0_2.spent_energy = L10_2
  L11_2 = A1_2.ds
  L11_2 = L11_2.pve_boss_squad
  L12_2 = L7_2.boss_id
  L11_2 = L11_2[L12_2]
  L13_2 = L11_2
  L12_2 = L11_2.set
  L14_2 = A0_2.args
  L14_2 = L14_2.heroes
  L15_2 = A0_2.throw
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = ipairs
  L13_2 = A0_2.args
  L13_2 = L13_2.heroes
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = nil
    L18_2 = L16_2.type
    L19_2 = L3_1.unit_type
    L19_2 = L19_2.hero
    if L18_2 ~= L19_2 then
      L18_2 = L16_2.type
      L19_2 = L3_1.unit_type
      L19_2 = L19_2.pet
      if L18_2 ~= L19_2 then
        goto lbl_78
      end
    end
    L18_2 = A1_2.ds
    L18_2 = L18_2.boss_heroes
    L19_2 = L16_2.id
    L17_2 = L18_2[L19_2]
    goto lbl_91
    ::lbl_78::
    L18_2 = L16_2.type
    L19_2 = L3_1.unit_type
    L19_2 = L19_2.mercenary
    if L18_2 == L19_2 then
      L18_2 = A1_2.ds
      L18_2 = L18_2.mercenaries
      L17_2 = L18_2.pve_boss
      L19_2 = A0_2
      L18_2 = A0_2.emmit_quest_event
      L20_2 = "event_use_mercenary"
      L21_2 = {}
      L21_2.count = 1
      L18_2(L19_2, L20_2, L21_2)
    end
    ::lbl_91::
    L18_2 = A0_2.assert
    L19_2 = L17_2.is_dead
    L19_2 = L19_2 == 0
    L20_2 = "try use dead hero"
    L18_2(L19_2, L20_2)
  end
  L12_2 = L6_2.starts
  L12_2 = L12_2 + 1
  L6_2.starts = L12_2
  L13_2 = A1_2
  L12_2 = A1_2.rand32
  L12_2 = L12_2(L13_2)
  L6_2.start_id = L12_2
end

L4_1.execute_impl = L5_1
return L4_1
