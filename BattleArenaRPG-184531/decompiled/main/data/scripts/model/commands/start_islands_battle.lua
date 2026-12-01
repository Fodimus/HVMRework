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
L6_1.type = "table"
L5_1.heroes = L6_1
L6_1 = {}
L6_1.type = "table"
L6_1.optional = true
L5_1.attacked_mine = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_islands_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = "islands"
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
  L6_2 = ipairs
  L7_2 = A0_2.args
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = nil
    L12_2 = L10_2.type
    L13_2 = L3_1.unit_type
    L13_2 = L13_2.hero
    if L12_2 ~= L13_2 then
      L12_2 = L10_2.type
      L13_2 = L3_1.unit_type
      L13_2 = L13_2.pet
      if L12_2 ~= L13_2 then
        goto lbl_44
      end
    end
    L12_2 = A1_2.ds
    L12_2 = L12_2.islands_heroes
    L13_2 = L10_2.id
    L11_2 = L12_2[L13_2]
    goto lbl_52
    ::lbl_44::
    L12_2 = L10_2.type
    L13_2 = L3_1.unit_type
    L13_2 = L13_2.mercenary
    if L12_2 == L13_2 then
      L12_2 = A1_2.ds
      L12_2 = L12_2.mercenaries
      L11_2 = L12_2.islands_attack
    end
    ::lbl_52::
    L12_2 = A0_2.assert
    L13_2 = L11_2.is_dead
    L13_2 = L13_2 == 0
    L14_2 = "try use dead hero"
    L12_2(L13_2, L14_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.squad
  L6_2 = L6_2.islands_attack
  L8_2 = L6_2
  L7_2 = L6_2.set
  L9_2 = A0_2.args
  L9_2 = L9_2.heroes
  L10_2 = A0_2.throw
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.add_attackpoints
  L9_2 = -1
  L10_2 = A1_2.exec_time
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "not enougth attackpoints"
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.emmit_quest_event
  L9_2 = "event_islands_battle"
  L7_2(L8_2, L9_2)
  L7_2 = A1_2.rand
  L8_2 = L7_2
  L7_2 = L7_2.rand32
  L7_2 = L7_2(L8_2)
  A0_2.start_id = L7_2
  L7_2 = A1_2.ds
  L7_2 = L7_2.islands
  L8_2 = L7_2.attack
  L9_2 = A0_2.start_id
  L8_2.start_id = L9_2
  L8_2 = A0_2.args
  L8_2 = L8_2.attacked_mine
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.on_attacked
    L10_2 = A1_2
    L11_2 = A0_2.args
    L11_2 = L11_2.attacked_mine
    L8_2(L9_2, L10_2, L11_2)
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.islands
  L4_2 = L3_2.attack
  L4_2 = L4_2.uid
  L5_2 = A2_2.uid
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "different user"
    L4_2(L5_2)
  end
  L4_2 = L3_2.attack
  L4_2 = L4_2.place_id
  L5_2 = A2_2.place_id
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "deifferent place"
    L4_2(L5_2)
  end
end

L4_1.on_attacked = L5_1
return L4_1
