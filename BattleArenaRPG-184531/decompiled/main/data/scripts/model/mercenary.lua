local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.hero"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.hero"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.id
  L1_2 = 0 < L1_2
  return L1_2
end

L5_1.is_exist = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = L1_1.settings
  L2_2 = L2_2.hire_price_base
  L3_2 = L1_1.settings
  L3_2 = L3_2.hire_price_multiplier
  L4_2 = A0_2.orig_power
  if not L4_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 * L4_2
  L2_2 = L2_2 + L3_2
  L2_2 = L2_2 + 0.5
  return L1_2(L2_2)
end

L5_1.price = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = "try level_up for mercenary"
  L1_2(L2_2)
end

L5_1.level_up = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = assert
  L3_2 = "try add_exp for mercenary"
  L2_2(L3_2)
end

L5_1.add_exp = L6_1
L6_1 = nil

function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L0_1.extend_list
  L1_2 = {}
  L2_2 = "id"
  L3_2 = "orig_power"
  L4_2 = "max_gs"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L2_2 = L3_1.hero_fields
  L0_2 = L0_2(L1_2, L2_2)
  L6_1 = L0_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = L6_1
  if not L2_2 then
    L2_2 = L7_1
    L2_2()
  end
  L2_2 = ipairs
  L3_2 = L6_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2[L6_2]
    L1_2[L6_2] = L7_2
  end
  return L1_2
end

L5_1.get_fields = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L2_2 = L6_1
  if not L2_2 then
    L2_2 = L7_1
    L2_2()
  end
  L2_2 = ipairs
  L3_2 = L6_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2[L6_2]
    A0_2[L6_2] = L7_2
  end
end

L5_1.setup = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.id
  L1_2 = L1_2 ~= 0
  return L1_2
end

L5_1.is_active = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L3_2 = A0_2.used
  L3_2 = L3_2 == 0
  L2_2(L3_2)
  A0_2.used = 1
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_quest_event
    L4_2 = "event_use_mercenary"
    L5_2 = {}
    L5_2.count = 1
    L2_2(L3_2, L4_2, L5_2)
  end
end

L5_1.use = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L6_1
  if not L2_2 then
    L2_2 = L7_1
    L2_2()
  end
  L2_2 = ipairs
  L3_2 = L6_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2[L6_2]
    if not L7_2 then
      L7_2 = 0
    end
    L8_2 = A0_2[L6_2]
    if not L8_2 then
      L8_2 = 0
    end
    if L7_2 ~= L8_2 then
      L9_2 = false
      return L9_2
    end
  end
  L2_2 = true
  return L2_2
end

L5_1.is_equal = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.normalize
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.power
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.power = L3_2
  L3_2 = A1_2.price
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.price = L3_2
  L3_2 = A1_2.owner
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.owner = L3_2
  return L2_2
end

L5_1.normalize = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = assert
  L3_2 = A0_2
  L2_2 = A0_2.is_exist
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L5_1.get_fields
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.normalize
  L3_2 = A0_2.id
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L5_1.dump = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2 + 5
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = A2_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.normalize
  L6_2 = A0_2.id
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.power
  L5_2.orig_power = L6_2
  L6_2 = L2_1.get_ideal
  L7_2 = A0_2.id
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = L4_1
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2.gs
  L7_2 = L7_2(L8_2)
  L5_2.max_gs = L7_2
  L7_2 = L5_2.level
  if L3_2 >= L7_2 then
    L5_2.downgraded = false
    L7_2 = L2_1.set_full_fields
    L8_2 = L5_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    L5_2.skills = nil
    L5_2.equip = nil
    L5_2.runes = nil
    return L5_2
  end
  L5_2.downgraded = true
  L5_2.level = L3_2
  L7_2 = L5_2.rank
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L2_1.get_max_rank
  L10_2 = A0_2.id
  L11_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.rank = L8_2
  L8_2 = L1_1.hero_levels
  L8_2 = L8_2.by_level
  L8_2 = L8_2[L3_2]
  L8_2 = L8_2.exp
  L5_2.exp = L8_2
  L8_2 = L5_2.rank
  if L7_2 > L8_2 then
    L8_2 = L1_1.hero_equipment_slots
    L8_2 = L8_2.by_id
    L9_2 = A0_2.id
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.ranks
    L9_2 = L5_2.rank
    L8_2 = L8_2[L9_2]
    L9_2 = 1
    L10_2 = 6
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = "equip"
      L14_2 = L12_2
      L15_2 = "_id"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L14_2 = L8_2[L13_2]
      L15_2 = L1_1.items
      L15_2 = L15_2.by_id
      L15_2 = L15_2[L14_2]
      L16_2 = L15_2.level
      if L3_2 >= L16_2 then
        L16_2 = "equip"
        L17_2 = L12_2
        L18_2 = "_id"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L5_2[L16_2] = L14_2
      else
        L16_2 = "equip"
        L17_2 = L12_2
        L18_2 = "_id"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L5_2[L16_2] = 0
      end
      L16_2 = "equip"
      L17_2 = L12_2
      L18_2 = "_level"
      L16_2 = L16_2 .. L17_2 .. L18_2
      L5_2[L16_2] = 0
      L16_2 = "equip"
      L17_2 = L12_2
      L18_2 = "_exp"
      L16_2 = L16_2 .. L17_2 .. L18_2
      L5_2[L16_2] = 0
    end
  else
    L8_2 = pairs
    L9_2 = L5_2.equip
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = "equip"
      L14_2 = L11_2
      L15_2 = "_id"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L14_2 = L12_2.id
      L5_2[L13_2] = L14_2
      L13_2 = "equip"
      L14_2 = L11_2
      L15_2 = "_level"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L14_2 = L12_2.level
      L5_2[L13_2] = L14_2
    end
  end
  L8_2 = ipairs
  L9_2 = L1_1.skill_slots
  L9_2 = L9_2.by_id
  L10_2 = A0_2.id
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.groups
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.unlock
    L14_2 = L5_2.rank
    if L13_2 > L14_2 then
      L14_2 = "skill"
      L15_2 = L11_2
      L16_2 = "_level"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L5_2[L14_2] = 0
    else
      L14_2 = L12_2.skill_id
      L15_2 = L1_1.units
      L15_2 = L15_2.by_id
      L16_2 = A0_2.id
      L15_2 = L15_2[L16_2]
      L15_2 = L15_2.basic_skill
      L15_2 = L15_2.id
      if L14_2 == L15_2 then
        L14_2 = "skill"
        L15_2 = L11_2
        L16_2 = "_level"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L5_2[L14_2] = 1
      else
        L14_2 = "skill"
        L15_2 = L11_2
        L16_2 = "_level"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L15_2 = math
        L15_2 = L15_2.min
        L16_2 = L3_2
        L17_2 = L5_2.skills
        L17_2 = L17_2[L11_2]
        if not L17_2 then
          L17_2 = 0
        end
        L15_2 = L15_2(L16_2, L17_2)
        L5_2[L14_2] = L15_2
      end
    end
  end
  L5_2.equip = nil
  L5_2.skills = nil
  L8_2 = L5_2.relics_chain
  if L8_2 then
    L8_2 = L5_2.relics_chain
    L8_2 = L8_2[1]
    if L8_2 then
      L8_2 = {}
      L9_2 = L2_1.set_full_fields
      L10_2 = L8_2
      L11_2 = {}
      L12_2 = L5_2.relics_chain
      L11_2.relics_chain = L12_2
      L9_2(L10_2, L11_2)
      L9_2 = L0_1.merge
      L10_2 = L5_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L8_2 = L5_1.normalize
  L9_2 = A0_2.id
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_1
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = math
  L10_2 = L10_2.floor
  L11_2 = L9_2.gs
  L10_2 = L10_2(L11_2)
  L5_2.power = L10_2
  return L5_2
end

L5_1.downgrade = L8_1
return L5_1
