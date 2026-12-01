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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = 5
L6_1 = 6

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.pets
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2.ds
    L2_2 = L2_2.pets
    L2_2 = L2_2[A1_2]
    L2_2 = L2_2.level
    if L2_2 ~= 0 then
      goto lbl_15
    end
  end
  L2_2 = L1_1.throw
  L3_2 = "should not do anything as there pet is locked"
  L2_2(L3_2)
  ::lbl_15::
end

L4_1.check_pet_exist = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.level
  L1_2 = 0 < L1_2
  return L1_2
end

L4_1.is_unlocked = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.def
  L2_2 = L2_2.unlocked_at
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L4_1.is_available = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  A0_2.level = 1
  L2_2 = L1_2.initial_rank
  A0_2.rank = L2_2
  L2_2 = L1_2.initial_stars
  A0_2.stars = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.reinit_slots
  L2_2(L3_2)
end

L4_1.accept = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.get_pet_level_limit
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = 100
  ::lbl_11::
  return L1_2
end

L4_1.get_level_limit = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.level
  L3_2 = L2_1.pets_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.exp
  L5_2 = L3_2.exp
  L4_2 = L4_2 - L5_2
  A0_2.exp = L4_2
  L4_2 = A0_2.level
  L5_2 = A0_2.level
  L5_2 = L5_2 + 1
  A0_2.level = L5_2
  if A1_2 then
    L6_2 = A1_2
    L5_2 = A1_2.emmit_stat_event
    L7_2 = "pet_upgrade"
    L8_2 = {}
    L9_2 = "pet_level_up"
    L10_2 = A0_2.stars
    L8_2.k3 = L10_2
    L10_2 = A0_2.id
    L8_2.item = L10_2
    L10_2 = A0_2.level
    L8_2.count = L10_2
    L10_2 = tonumber
    L11_2 = A0_2.rank
    L10_2 = L10_2(L11_2)
    L8_2.value = L10_2
    L8_2[1] = L9_2
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A1_2
    L5_2 = A1_2.emmit_quest_event
    L7_2 = "event_pet_level_up"
    L8_2 = {}
    L9_2 = A0_2.level
    L9_2 = L9_2 - L4_2
    L8_2.count = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L4_1.level_up = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = L2_1.pets_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2.exp
  return L3_2
end

L4_1.get_max_exp = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.exp
  L5_2 = A0_2
  L4_2 = A0_2.get_level_limit
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2 + A1_2
  A0_2.exp = L5_2
  L5_2 = A1_2
  while true do
    L6_2 = A0_2.level
    L7_2 = L2_1.pets_levels
    L7_2 = L7_2.by_level
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      break
    end
    L8_2 = A0_2.exp
    L9_2 = L7_2.exp
    if L8_2 > L9_2 then
      if L4_2 <= L6_2 then
        L8_2 = A0_2.exp
        L9_2 = L7_2.exp
        L8_2 = L8_2 - L9_2
        L5_2 = L5_2 - L8_2
        L8_2 = L7_2.exp
        A0_2.exp = L8_2
        break
      end
      L9_2 = A0_2
      L8_2 = A0_2.level_up
      L10_2 = A2_2
      L8_2(L9_2, L10_2)
    else
      break
    end
  end
  return L5_2
end

L4_1.add_exp = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L6_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_level"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = A0_2[L5_2]
    if L6_2 < 1 then
      L6_2 = false
      return L6_2
    end
  end
  L1_2 = true
  return L1_2
end

L4_1.all_slots_upgraded = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_info
  L2_2 = L2_2(L3_2)
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_id"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = L2_2[L3_2]
  return L4_2
end

L4_1.get_equip_id = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_level"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  L3_2 = 0 < L2_2
  return L3_2
end

L4_1.slot_need_upgrade = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_level"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L4_1.get_equip_level = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

L4_1.get_equip_max_level = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_exp"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L4_1.get_equip_exp = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.pets_slots
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.need_value
  return L4_2
end

L4_1.get_equip_max_exp = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_exp"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.update_equip_level
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L4_1.set_equip_exp = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "do not setup slots for pet"
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_exp
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.pets_slots
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = L4_2.need_value
  if L3_2 >= L5_2 then
    L5_2 = "equip"
    L6_2 = A1_2
    L7_2 = "_level"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 1
  end
end

L4_1.update_equip_level = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L6_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_exp"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_level"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
  end
end

L4_1.reinit_slots = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.rank
  L2_2 = L2_2 + 1
  A0_2.rank = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.reinit_slots
  L2_2(L3_2)
end

L4_1.update_rank = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.rank
  L2_2 = L2_1.pet_equipment_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.ranks
  L2_2 = L2_2[L1_2]
  return L2_2
end

L4_1.get_equip_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = A1_2.rank
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L2_1.pet_equipment_slots
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.ranks
  L4_2 = L4_2[L3_2]
  L5_2 = 1
  L6_2 = L6_1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = "equip"
    L10_2 = L8_2
    L11_2 = "_id"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L9_2 = L4_2[L9_2]
    L10_2 = "equip"
    L11_2 = L8_2
    L12_2 = "_level"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L10_2 = A1_2[L10_2]
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2
    L13_2 = {}
    L13_2.id = L9_2
    L14_2 = L10_2 or L14_2
    if not L10_2 then
      L14_2 = 0
    end
    L13_2.level = L14_2
    L11_2(L12_2, L13_2)
  end
  return L2_2
end

L4_1.normalize_equip = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.normalize_equip
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L4_1.get_equip = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_stones_for_evolve
    return L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.get_stones_for_open
    return L1_2(L2_2)
  end
end

L4_1.get_required_soul_stones = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.pets_evolve_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.stars
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = 99999
    return L2_2
  end
  L2_2 = L1_2.upgrade_price
  return L2_2
end

L4_1.get_evolve_cost = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.soul_stone
  return L1_2
end

L4_1.get_stone_item_def = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.soul_stone_id
  return L1_2
end

L4_1.get_stone_item_id = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.pets_evolve_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.stars
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    return
  end
  L2_2 = L1_2.upgrade_fragments
  return L2_2
end

L4_1.get_stones_for_evolve = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.initial_stars
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = L2_1.pets_evolve_levels
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = 99999
    return L3_2
  end
  L3_2 = L2_2.summon_fragments
  return L3_2
end

L4_1.get_stones_for_open = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.normalize_skill_levels
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L4_1.get_skill_levels = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = assert
  L4_2 = L2_1.skill_slots
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L5_2 = "not found skill_slots for "
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.groups
  L4_2 = 1
  L5_2 = L3_2.by_skill_id_sorted
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "skill"
    L9_2 = L7_2
    L10_2 = "_level"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L5_1
    if L7_2 <= L9_2 then
      L9_2 = A1_2[L8_2]
      if L9_2 then
        goto lbl_27
      end
    end
    L9_2 = 0
    ::lbl_27::
    if L9_2 <= 0 then
      L10_2 = L3_2[L7_2]
      L9_2 = L10_2.init_level
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  return L2_2
end

L4_1.normalize_skill_levels = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L2_2.id = A0_2
  L3_2 = A1_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = A1_2.exp
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.exp = L3_2
  L3_2 = A1_2.rank
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.rank = L3_2
  L3_2 = A1_2.stars
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.stars = L3_2
  L3_2 = L4_1.normalize_skill_levels
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.skills = L3_2
  L3_2 = L4_1.normalize_equip
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.equip = L3_2
  return L2_2
end

L4_1.normalize = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.pets_levels
  L1_2 = L1_2.by_level
  L1_2 = L1_2[A0_2]
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = L1_2.rank
  L4_2 = L3_1.max_pet_rank
  return L2_2(L3_2, L4_2)
end

L4_1.get_max_rank = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = ipairs
  L3_2 = L2_1.pets_evolve_levels
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.supposed_level
    if A0_2 < L7_2 then
      break
    end
    L1_2 = L6_2.id
  end
  return L1_2
end

L4_1.get_ideal_stars = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = assert
  L4_2 = L2_1.skill_slots
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L5_2 = "not found skill_slots for "
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.groups
  L4_2 = {}
  L5_2 = A2_2.rank
  L4_2.rank = L5_2
  L5_2 = 1
  L6_2 = #L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = "skill"
    L10_2 = L8_2
    L11_2 = "_level"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = L3_2[L8_2]
    L10_2 = L10_2.unlock
    L11_2 = A2_2.rank
    if L10_2 <= L11_2 then
      L10_2 = A2_2.level
      L4_2[L9_2] = L10_2
    else
      L4_2[L9_2] = 0
    end
  end
  L5_2 = L2_1.pet_equipment_slots
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A0_2]
  L5_2 = L5_2.ranks
  L6_2 = A2_2.rank
  L5_2 = L5_2[L6_2]
  L6_2 = 1
  L7_2 = L6_1
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "equip"
    L11_2 = L9_2
    L12_2 = "_id"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = L5_2[L10_2]
    L12_2 = L2_1.pets_slots
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.level
    L14_2 = A2_2.level
    if L13_2 <= L14_2 then
      L13_2 = "equip"
      L14_2 = L9_2
      L15_2 = "_id"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L4_2[L13_2] = L11_2
      L13_2 = "equip"
      L14_2 = L9_2
      L15_2 = "_level"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L4_2[L13_2] = 1
    else
      L13_2 = "equip"
      L14_2 = L9_2
      L15_2 = "_id"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L4_2[L13_2] = 0
    end
  end
  return L4_2
end

L4_1.get_ideal_data = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L3_2.id = A0_2
  L4_2 = L2_1.team_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.max_pet_level
  L3_2.level = L4_2
  if A2_2 then
    L4_2 = L3_2.level
    if A2_2 < L4_2 then
      L3_2.level = A2_2
    end
  end
  L4_2 = L2_1.pets_levels
  L4_2 = L4_2.by_level
  L5_2 = L3_2.level
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.exp
  L3_2.exp = L4_2
  L4_2 = L4_1.get_max_rank
  L5_2 = L3_2.level
  L4_2 = L4_2(L5_2)
  L3_2.rank = L4_2
  L4_2 = L4_1.get_ideal_stars
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L3_2.stars = L4_2
  L4_2 = L4_1.get_ideal_data
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_1.normalize_skill_levels
  L6_2 = A0_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.skills = L5_2
  L5_2 = L4_1.normalize_equip
  L6_2 = A0_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.equip = L5_2
  return L3_2
end

L4_1.get_ideal = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.id
  L1_2.id = L2_2
  L2_2 = A0_2.level
  L1_2.level = L2_2
  L2_2 = A0_2.exp
  L1_2.exp = L2_2
  L2_2 = A0_2.rank
  L1_2.rank = L2_2
  L2_2 = A0_2.stars
  L1_2.stars = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_skill_levels
  L2_2 = L2_2(L3_2)
  L1_2.skills = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip
  L2_2 = L2_2(L3_2)
  L1_2.equip = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_owner
  L2_2 = L2_2(L3_2)
  L1_2.owner = L2_2
  L2_2 = A0_2.paragon
  L1_2.paragon = L2_2
  return L1_2
end

L4_1.dump = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_equip
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[A1_2]
  L5_2 = L2_1.pets_slots
  L5_2 = L5_2.by_id
  L6_2 = L4_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.need_value
  L8_2 = A0_2
  L7_2 = A0_2.get_equip_exp
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = A2_2 + L7_2
  if L6_2 < L7_2 then
    L8_2 = L7_2 - L6_2
    A2_2 = A2_2 - L8_2
    L7_2 = L6_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.set_equip_exp
  L10_2 = A1_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  return A2_2
end

L4_1.update_slot = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.id
  A1_2.id = L2_2
  L2_2 = A0_2.level
  A1_2.level = L2_2
  L2_2 = A0_2.exp
  A1_2.exp = L2_2
  L2_2 = A0_2.rank
  A1_2.rank = L2_2
  L2_2 = A0_2.stars
  A1_2.stars = L2_2
  L2_2 = assert
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.groups
  L3_2 = A0_2.rank
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = 1
  L5_2 = #L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "skill"
    L9_2 = L7_2
    L10_2 = "_level"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = A0_2[L8_2]
    if not L9_2 then
      L9_2 = 0
    end
    if L9_2 <= 0 then
      L10_2 = L2_2[L7_2]
      L11_2 = L10_2.unlock
      if L3_2 < L11_2 then
        L9_2 = 0
      else
        L9_2 = L10_2.init_level
      end
    end
    A1_2[L8_2] = L9_2
  end
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "equip"
    L9_2 = L7_2
    L10_2 = "_id"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = A0_2[L8_2]
    if not L9_2 then
      L9_2 = 0
    end
    A1_2[L8_2] = L9_2
    L10_2 = "equip"
    L11_2 = L7_2
    L12_2 = "_level"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = "equip"
    L12_2 = L7_2
    L13_2 = "_level"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L11_2 = A0_2[L11_2]
    A1_2[L10_2] = L11_2
  end
end

L4_1.clone_to = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.equip
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = "equip"
    L8_2 = L5_2
    L9_2 = "_id"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = L6_2.id
    A0_2[L7_2] = L8_2
    L7_2 = "equip"
    L8_2 = L5_2
    L9_2 = "_level"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = L6_2.level
    A0_2[L7_2] = L8_2
  end
  L2_2 = pairs
  L3_2 = A1_2.skills
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = "skill"
    L8_2 = L5_2
    L9_2 = "_level"
    L7_2 = L7_2 .. L8_2 .. L9_2
    A0_2[L7_2] = L6_2
  end
end

L4_1.set_full_fields = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.rank
  L3_2 = A0_2.level
  L4_2 = false
  L5_2 = nil
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = L1_2.groups
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.unlock
    if L2_2 >= L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.can_improve
      L14_2 = L11_2.skill_id
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = "skill"
        L13_2 = L10_2
        L14_2 = "_level"
        L12_2 = L12_2 .. L13_2 .. L14_2
        L13_2 = A0_2[L12_2]
        if not L13_2 then
          L13_2 = 0
        end
        if L13_2 == 0 then
          L13_2 = L11_2.init_level
        end
        if L3_2 > L13_2 then
          L14_2 = L2_1.pet_skills_levelups
          L14_2 = L14_2.by_level
          L14_2 = L14_2[L13_2]
          if L14_2 then
            L14_2 = L14_2.price
            L4_2 = true
            if not L5_2 then
              L5_2 = L14_2
              L6_2 = L11_2.skill_id
            elseif L14_2 < L5_2 then
              L5_2 = L14_2
              L6_2 = L11_2.skill_id
            end
          end
        end
      end
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  L9_2 = L6_2
  return L7_2, L8_2, L9_2
end

L4_1.has_skill_for_upgrade = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = nil
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_max_level
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = L6_1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_equip_level
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L3_2 > L8_2 then
      L10_2 = A0_2
      L9_2 = A0_2.get_equip_max_exp
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = A0_2
      L10_2 = A0_2.get_equip_exp
      L12_2 = L7_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = math
      L11_2 = L11_2.max
      L12_2 = L9_2 - L10_2
      L13_2 = 0
      L11_2 = L11_2(L12_2, L13_2)
      if not L1_2 or L1_2 > L11_2 then
        L1_2 = L11_2
        L2_2 = L7_2
      end
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L4_1.find_wear_equip = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.def
  L2_2 = L2_2.tags
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.tags
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.is_element_in_table
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.can_linked_with_hero = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.root
  L2_2 = L2_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.level
    if 0 < L6_2 then
      L6_2 = L5_2.pet_id
      L7_2 = A0_2.def
      L7_2 = L7_2.id
      if L6_2 == L7_2 then
        L6_2 = tonumber
        L7_2 = L5_2.id
        return L6_2(L7_2)
      end
    end
  end
end

L4_1.get_owner = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_owner
  L1_2 = L1_2(L2_2)
  L2_2 = not L1_2
  L2_2 = not L2_2
  return L2_2
end

L4_1.have_owner = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2.pet_id = L3_2
  L2_2.pet_connection_lv = 1
end

L4_1.set_owner = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.groups
  L2_2 = ipairs
  L3_2 = L1_2.by_skill_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.skill
    L8_2 = L7_2.active_type
    L9_2 = L3_1.skill_active_type
    L9_2 = L9_2.connection
    if L8_2 == L9_2 then
      L8_2 = "skill"
      L9_2 = L5_2
      L10_2 = "_level"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L9_2 = tonumber
      L10_2 = A0_2[L8_2]
      L9_2 = L9_2(L10_2)
      if 0 < L9_2 then
        L9_2 = true
        return L9_2
      end
      L9_2 = L6_2.unlock
      L10_2 = A0_2.rank
      L9_2 = L9_2 <= L10_2
      return L9_2
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.have_connection_skill = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_owner
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.heroes
  L2_2 = L2_2[L1_2]
  L2_2.pet_id = 0
  L2_2.pet_connection_lv = 0
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L4_2 = ipairs
  L5_2 = L3_2.by_skill_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.skill
    L10_2 = L9_2.active_type
    L11_2 = L3_1.skill_active_type
    L11_2 = L11_2.connection
    if L10_2 == L11_2 then
      L10_2 = "skill"
      L11_2 = L7_2
      L12_2 = "_level"
      L10_2 = L10_2 .. L11_2 .. L12_2
      A0_2[L10_2] = 0
    end
  end
end

L4_1.remove_owner = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.skill
    L9_2 = L8_2.id
    if L9_2 == A1_2 then
      L9_2 = L8_2.active_type
      L10_2 = L3_1.skill_active_type
      L10_2 = L10_2.connection
      if L9_2 == L10_2 then
        L10_2 = A0_2
        L9_2 = A0_2.have_owner
        return L9_2(L10_2)
      end
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.can_improve = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L2_2.id = A0_2
  L3_2 = L2_1.team_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.max_pet_level
  L2_2.level = L3_2
  L3_2 = L2_1.pets_levels
  L3_2 = L3_2.by_level
  L4_2 = L2_2.level
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.exp
  L2_2.exp = L3_2
  L3_2 = L4_1.get_max_rank
  L4_2 = L2_2.level
  L3_2 = L3_2(L4_2)
  L2_2.rank = L3_2
  L3_2 = L4_1.get_ideal_stars
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.stars = L3_2
  L3_2 = L4_1.get_ideal_data
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L4_1.normalize_skill_levels
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.skills = L4_2
  L4_2 = L4_1.normalize_equip
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.equip = L4_2
  return L2_2
end

L4_1.get_ideal_bot = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.paragon
  L1_2 = L1_2 + 1
  A0_2.paragon = L1_2
end

L4_1.up_paragon = L7_1
return L4_1
