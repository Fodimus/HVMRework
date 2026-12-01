local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.unit_utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.is_dead
  if not L1_2 then
    L1_2 = 0
  end
  if L1_2 == 0 then
    L2_2 = A0_2.hp_percent
    if L2_2 ~= 0 then
      L2_2 = A0_2.hp_percent
      return L2_2
    else
      L2_2 = 100
      return L2_2
    end
  else
    L2_2 = 0
    return L2_2
  end
end

L3_1.get_hp_percent = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.def
  L4_2 = {}
  L5_2 = L2_1.get_unit_model
  L6_2 = A0_2.root
  L7_2 = A0_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.dump
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = assert
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.expedition_id
  if L7_2 == L8_2 then
    L7_2 = A0_2.root
    L7_2 = L7_2.guild_expedition_heroes
    L8_2 = L7_2
    L7_2 = L7_2.need_reset
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      goto lbl_29
    end
  end
  L6_2.hp_percent = 100
  L6_2.mp_percent = 0
  L6_2.is_dead = false
  goto lbl_48
  ::lbl_29::
  L8_2 = A0_2
  L7_2 = A0_2.get_hp_percent
  L7_2 = L7_2(L8_2)
  L6_2.hp_percent = L7_2
  L7_2 = A0_2.mp_percent
  L6_2.mp_percent = L7_2
  L7_2 = A0_2.is_dead
  L7_2 = L7_2 == 1
  L6_2.is_dead = L7_2
  L7_2 = A0_2.defender_id
  if L7_2 ~= 0 then
    L7_2 = A0_2.defender_id
    if L7_2 then
      goto lbl_47
    end
  end
  L7_2 = nil
  ::lbl_47::
  L6_2.defender_id = L7_2
  ::lbl_48::
  return L6_2
end

L3_1.dump = L4_1
return L3_1
