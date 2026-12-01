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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "place_mine_defenders"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "id"
L6_1.table = "islands_map"
L5_1.place_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.slot = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.heroes = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L5_2 = L3_2
  L4_2 = L3_2.check_area_unlock
  L6_2 = "islands"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "islands locked"
    L4_2(L5_2)
  end
  L4_2 = A0_2.args
  L4_2 = L4_2.place_id
  L4_2 = L2_2[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_state
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.islands_mining_state
  L6_2 = L6_2.none
  if L5_2 == L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "mine not placed"
    L6_2(L7_2)
  end
  L6_2 = A0_2.args
  L6_2 = L6_2.slot
  if not (L6_2 < 1) then
    L7_2 = L3_1.islands_mine_slots
    if not (L6_2 > L7_2) then
      goto lbl_36
    end
  end
  L7_2 = A0_2.throw
  L8_2 = "invalid slot"
  L7_2(L8_2)
  ::lbl_36::
  L7_2 = {}
  L8_2 = pairs
  L9_2 = A0_2.args
  L9_2 = L9_2.heroes
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L2_1.units
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L12_2]
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L7_2
    L16_2 = {}
    L16_2.id = L12_2
    L17_2 = L13_2.unit_type
    L16_2.type = L17_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.divide_units
  L10_2 = L7_2
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  L10_2 = #L8_2
  if 5 < L10_2 then
    L11_2 = A0_2.throw
    L12_2 = "too many heroes"
    L11_2(L12_2)
  end
  L11_2 = #L9_2
  if 1 < L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "too many pets"
    L11_2(L12_2)
  end
  L11_2 = #L9_2
  if L11_2 == 1 and L10_2 < 1 then
    L11_2 = A0_2.throw
    L12_2 = "need hero"
    L11_2(L12_2)
  end
  L12_2 = L2_2
  L11_2 = L2_2.get_used_defenders_map
  L13_2 = A0_2.args
  L13_2 = L13_2.place_id
  L14_2 = A0_2.args
  L14_2 = L14_2.slot
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = next
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L12_2 = not L12_2
  L12_2 = not L12_2
  L13_2 = ipairs
  L14_2 = L8_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = A1_2.ds
    L18_2 = L18_2.heroes
    L19_2 = L17_2.id
    L18_2 = L18_2[L19_2]
    L20_2 = L18_2
    L19_2 = L18_2.is_unlocked
    L19_2 = L19_2(L20_2)
    if not L19_2 then
      L19_2 = A0_2.throw
      L20_2 = "hero locked"
      L19_2(L20_2)
    end
    L19_2 = L18_2.level
    L20_2 = L2_1.islands_settings
    L20_2 = L20_2.min_hero_level
    if L19_2 < L20_2 then
      L19_2 = A0_2.throw
      L20_2 = "low hero level"
      L19_2(L20_2)
    end
    L19_2 = L17_2.id
    L19_2 = L11_2[L19_2]
    if L19_2 then
      L19_2 = A0_2.throw
      L20_2 = "hero already used"
      L19_2(L20_2)
    end
  end
  L13_2 = ipairs
  L14_2 = L9_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = A1_2.ds
    L18_2 = L18_2.pets
    L19_2 = L17_2.id
    L18_2 = L18_2[L19_2]
    L20_2 = L18_2
    L19_2 = L18_2.is_unlocked
    L19_2 = L19_2(L20_2)
    if not L19_2 then
      L19_2 = A0_2.throw
      L20_2 = "hero locked"
      L19_2(L20_2)
    end
    L19_2 = L18_2.level
    L20_2 = L2_1.islands_settings
    L20_2 = L20_2.min_hero_level
    if L19_2 < L20_2 then
      L19_2 = A0_2.throw
      L20_2 = "low hero level"
      L19_2(L20_2)
    end
    L19_2 = L17_2.id
    L19_2 = L11_2[L19_2]
    if L19_2 then
      L19_2 = A0_2.throw
      L20_2 = "hero already used"
      L19_2(L20_2)
    end
  end
  L13_2 = L3_1.islands_mining_state
  L13_2 = L13_2.active
  if L5_2 == L13_2 and not L12_2 and L10_2 < 1 then
    L13_2 = A0_2.throw
    L14_2 = "empty heroes"
    L13_2(L14_2)
  else
    L13_2 = L3_1.islands_mining_state
    L13_2 = L13_2.empty
    if L5_2 == L13_2 then
      L14_2 = L4_2
      L13_2 = L4_2.clear_slots
      L13_2(L14_2)
    end
  end
  L14_2 = L4_2
  L13_2 = L4_2.set_slot
  L15_2 = L6_2
  L16_2 = A0_2.args
  L16_2 = L16_2.heroes
  L17_2 = A1_2.exec_time
  L13_2(L14_2, L15_2, L16_2, L17_2)
  L13_2 = L3_1.islands_mining_state
  L13_2 = L13_2.empty
  if L5_2 == L13_2 then
    L13_2 = {}
    L15_2 = L4_2
    L14_2 = L4_2.start
    L16_2 = A1_2.exec_time
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2, L16_2)
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L13_2[3] = L16_2
    L13_2[4] = L17_2
    L13_2[5] = L18_2
    L13_2[6] = L19_2
    L13_2[7] = L20_2
    A0_2.mines_active = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.emmit_quest_event
    L15_2 = "event_start_mine"
    L13_2(L14_2, L15_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
