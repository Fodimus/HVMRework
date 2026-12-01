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
L6_1.type = "number"
L5_1.opponent_idx = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_spaceport_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L2_2 = L2_2.level
  if L2_2 == 0 then
    L2_2 = A0_2.throw
    L3_2 = "spaceport not started"
    L2_2(L3_2)
  end
  L2_2 = "spaceport"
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
  L6_2 = L6_2.squad
  L6_2 = L6_2[L2_2]
  L8_2 = L6_2
  L7_2 = L6_2.set
  L9_2 = A0_2.args
  L9_2 = L9_2.heroes
  L10_2 = A0_2.throw
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.spaceport_map
  L8_2 = L7_2
  L7_2 = L7_2.opponent_available
  L9_2 = A0_2.args
  L9_2 = L9_2.opponent_idx
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "opponent is not available"
    L7_2(L8_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.spaceport_map
  L8_2 = L7_2
  L7_2 = L7_2.check_state
  L9_2 = A0_2.args
  L9_2 = L9_2.opponent_idx
  L10_2 = L3_1.hex_state
  L10_2 = L10_2.not_conquered
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "opponent is already conquered"
    L7_2(L8_2)
  end
  L7_2 = ipairs
  L8_2 = A0_2.args
  L8_2 = L8_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = nil
    L13_2 = L11_2.type
    L14_2 = L3_1.unit_type
    L14_2 = L14_2.hero
    if L13_2 ~= L14_2 then
      L13_2 = L11_2.type
      L14_2 = L3_1.unit_type
      L14_2 = L14_2.pet
      if L13_2 ~= L14_2 then
        goto lbl_85
      end
    end
    L13_2 = A1_2.ds
    L13_2 = L13_2.spaceport_heroes
    L14_2 = L11_2.id
    L12_2 = L13_2[L14_2]
    goto lbl_98
    ::lbl_85::
    L13_2 = L11_2.type
    L14_2 = L3_1.unit_type
    L14_2 = L14_2.mercenary
    if L13_2 == L14_2 then
      L13_2 = A1_2.ds
      L13_2 = L13_2.mercenaries
      L12_2 = L13_2.spaceport
      L14_2 = A0_2
      L13_2 = A0_2.emmit_quest_event
      L15_2 = "event_use_mercenary"
      L16_2 = {}
      L16_2.count = 1
      L13_2(L14_2, L15_2, L16_2)
    end
    ::lbl_98::
    L13_2 = A0_2.assert
    L14_2 = L12_2.is_dead
    L14_2 = L14_2 == 0
    L15_2 = "try use dead hero"
    L13_2(L14_2, L15_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.spaceport_stages
  L8_2 = A0_2.args
  L8_2 = L8_2.opponent_idx
  L7_2 = L7_2[L8_2]
  L9_2 = A1_2
  L8_2 = A1_2.rand32
  L8_2 = L8_2(L9_2)
  L7_2.start_id = L8_2
end

L4_1.execute_impl = L5_1
return L4_1
