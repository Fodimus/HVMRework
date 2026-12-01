local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.hp_percent
  if L2_2 == 0 then
    L3_2 = 100
    return L3_2
  end
  return L2_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.get_ideal_bot
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L3_2 = A0_2.level
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2.id = L3_2
  L3_2 = A0_2.level
  L2_2.level = L3_2
  L3_2 = A0_2.active_skin
  if L3_2 ~= 0 then
    L3_2 = A0_2.active_skin
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = nil
  ::lbl_19::
  L2_2.active_skin = L3_2
  L2_2.exp = 0
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.initial_stars
  L5_2 = L1_2.stars
  L6_2 = A0_2.stars_to_down
  L5_2 = L5_2 - L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.stars = L3_2
  L3_2 = L1_2.skills
  L2_2.skills = L3_2
  L3_2 = L1_2.equip
  L2_2.equip = L3_2
  L3_2 = {}
  L2_2.skins = L3_2
  L3_2 = {}
  L2_2.runes = L3_2
  L3_2 = A0_2.paragon
  L2_2.paragon = L3_2
  L3_2 = L0_1.normalize_relics
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2.relics_slots = L4_2
  L2_2.relics_chain = L3_2
  L3_2 = L2_2.active_skin
  if L3_2 then
    L3_2 = L2_2.active_skin
    if L3_2 ~= 0 then
      L3_2 = L2_1.skins
      L3_2 = L3_2.by_id
      L4_2 = L2_2.active_skin
      L3_2 = L3_2[L4_2]
      if L3_2 then
        L4_2 = L0_1.get_skin_max_level
        L5_2 = A0_2
        L6_2 = L2_2.active_skin
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = L2_2.skins
        L6_2 = {}
        L7_2 = L2_2.active_skin
        L6_2.id = L7_2
        L6_2.level = L4_2
        L5_2[1] = L6_2
      end
    end
  end
  L3_2 = A0_2.is_dead
  if L3_2 then
    L3_2 = A0_2.is_dead
    L3_2 = L3_2 == 1
  end
  L4_2 = L4_1
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.hp_percent = L4_2
  L4_2 = A0_2.mp_percent
  L2_2.mp_percent = L4_2
  L2_2.is_dead = L3_2
  return L2_2
end

L3_1.dump = L5_1
return L3_1
