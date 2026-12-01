local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = require
L5_1 = "model.inventory"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L7_1 = 7
L8_1 = 3

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.titans
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2.ds
    L2_2 = L2_2.titans
    L2_2 = L2_2[A1_2]
    L2_2 = L2_2.level
    if L2_2 ~= 0 then
      goto lbl_15
    end
  end
  L2_2 = L1_1.throw
  L3_2 = "should not do anything as there titan is locked"
  L2_2(L3_2)
  ::lbl_15::
end

L6_1.check_exist = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.level
  L1_2 = 0 < L1_2
  return L1_2
end

L6_1.is_unlocked = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.def
  L2_2 = L2_2.unlocked_at
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L6_1.is_available = L9_1

function L9_1(A0_2)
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

L6_1.accept = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.level
  L3_2 = L2_1.titans_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.exp
  L5_2 = L3_2.exp
  L4_2 = L4_2 - L5_2
  A0_2.exp = L4_2
  L4_2 = A0_2.level
  L4_2 = L4_2 + 1
  A0_2.level = L4_2
  if A1_2 then
    L5_2 = A1_2
    L4_2 = A1_2.emmit_stat_event
    L6_2 = "titan_upgrade"
    L7_2 = {}
    L8_2 = "titan_level_up"
    L9_2 = A0_2.stars
    L7_2.k3 = L9_2
    L9_2 = A0_2.id
    L7_2.item = L9_2
    L9_2 = A0_2.level
    L7_2.count = L9_2
    L9_2 = tonumber
    L10_2 = A0_2.rank
    L9_2 = L9_2(L10_2)
    L7_2.value = L9_2
    L7_2[1] = L8_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L6_1.level_up = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = L2_1.titans_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2.exp
  return L3_2
end

L6_1.get_max_exp = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.exp
  L5_2 = A0_2
  L4_2 = A0_2.max_level
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2 + A1_2
  A0_2.exp = L5_2
  L5_2 = A1_2
  while true do
    L6_2 = A0_2.level
    L7_2 = L2_1.titans_levels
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

L6_1.add_exp = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_equip
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L8_1
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L8_2 = A0_2
    L7_2 = A0_2.get_equip_max_star
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.get_equip_max_level
    L10_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = L6_2.level
    if not (L9_2 > L10_2) then
      L10_2 = L6_2.star
      if not (L7_2 > L10_2) then
        goto lbl_22
      end
    end
    L10_2 = false
    do return L10_2 end
    ::lbl_22::
  end
  L2_2 = true
  return L2_2
end

L6_1.all_slots_upgraded = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_id"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = A2_2
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_level"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = 1
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_star"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = 1
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_lv"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = 0
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_ev"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = 0
end

L6_1.equip_item = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_curr_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return L2_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = "equip"
  L5_2 = A1_2
  L6_2 = "_id"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = L3_2[L4_2]
  return L5_2
end

L6_1.get_equip_id = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_id"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if L2_2 ~= 0 then
    return L2_2
  end
end

L6_1.get_curr_equip_id = L9_1

function L9_1(A0_2, A1_2)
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

L6_1.get_equip_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L2_1.titans_items_quality
    L4_2 = L4_2.by_id
    L5_2 = L3_2.quality
    L4_2 = L4_2[L5_2]
    L6_2 = A0_2
    L5_2 = A0_2.get_equip_star
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 < 1 then
      L5_2 = 1
    end
    L6_2 = L4_2.max_level
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L6_2
    L9_2 = A0_2.level
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2
    return L7_2, L8_2
  end
  L4_2 = 1
  L5_2 = 1
  return L4_2, L5_2
end

L6_1.get_equip_max_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_lv"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L6_1.get_equip_level_exp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_max_level
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_1.titans_items_level_up
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L10_2 = {}
    L11_2 = L9_2.spark
    L10_2.sparks = L11_2
    L11_2 = L9_2.price
    L10_2.price = L11_2
    L11_2 = L9_2.gems_price
    L10_2.gems_price = L11_2
    L11_2 = L8_2 <= L3_2
    L10_2.avail = L11_2
    L2_2[L8_2] = L10_2
  end
  return L2_2
end

L6_1.get_equip_level_exp_info = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_level
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_max_level
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_equip_level_exp
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2 + 1
  L8_2 = L5_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L2_1.titans_items_level_up
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L12_2 = L11_2.price
    L13_2 = L11_2.spark
    L13_2 = L13_2 - L6_2
    if 0 < L13_2 then
      L6_2 = 0
      L14_2 = math
      L14_2 = L14_2.min
      L15_2 = L13_2
      L16_2 = A2_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L12_2 * L14_2
      L3_2 = L3_2 + L15_2
      A2_2 = A2_2 - L14_2
      if A2_2 <= 0 then
        break
      end
    else
      L14_2 = L11_2.spark
      L6_2 = L6_2 - L14_2
    end
  end
  return L3_2
end

L6_1.cacl_level_update_price = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_max_level
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_level_exp
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2 + 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_1.titans_items_level_up
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    L11_2 = L10_2.gems_price
    L12_2 = L10_2.spark
    L12_2 = L12_2 - L5_2
    if 0 < L12_2 then
      L5_2 = 0
      L13_2 = L11_2 * L12_2
      L2_2 = L2_2 + L13_2
    else
      L13_2 = L10_2.spark
      L5_2 = L5_2 - L13_2
    end
  end
  return L2_2
end

L6_1.cacl_level_gems_price = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_level_exp_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_max_level
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0
  L6_2 = L3_2 + 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_2[L9_2]
    L11_2 = L10_2.avail
    if L11_2 then
      L11_2 = L10_2.sparks
      L5_2 = L5_2 + L11_2
    end
  end
  return L5_2
end

L6_1.get_equip_level_max_exp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_star"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 1
  end
  return L2_2
end

L6_1.get_equip_star = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L3_2.quality
    L5_2 = L2_1.titans_items_quality
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = L5_2.max_star
    return L6_2
  end
  L4_2 = 1
  return L4_2
end

L6_1.get_equip_max_star = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_ev"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L6_1.get_equip_star_exp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_star_exp_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_star
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_max_star
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0
  L6_2 = L3_2 + 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_2[L9_2]
    L11_2 = L10_2.avail
    if L11_2 then
      L11_2 = L10_2.fragments
      L5_2 = L5_2 + L11_2
    end
  end
  return L5_2
end

L6_1.get_equip_star_max_exp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_id
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.titans_items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_max_star
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_1.titans_items_evolve
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    L11_2 = L10_2.quality
    L11_2 = L11_2.by_id
    L12_2 = L4_2.quality
    L11_2 = L11_2[L12_2]
    L12_2 = {}
    L13_2 = L11_2.need_fragments
    L12_2.fragments = L13_2
    L13_2 = L9_2 <= L5_2
    L12_2.avail = L13_2
    L2_2[L9_2] = L12_2
  end
  return L2_2
end

L6_1.get_equip_star_exp_info = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_star
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.titans_items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = L2_1.titans_items_evolve
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L6_2 = L5_2.quality
  L6_2 = L6_2.by_id
  L7_2 = L4_2.quality
  L6_2 = L6_2[L7_2]
  L7_2 = L4_2.fragment_id
  L8_2 = A0_2.root
  L8_2 = L8_2.inventory
  L9_2 = L8_2
  L8_2 = L8_2.get_titans_items_count
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_2.need_fragments
  L11_2 = A0_2
  L10_2 = A0_2.get_equip_max_star
  L12_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2)
  if L3_2 < L10_2 then
    if L8_2 > L9_2 then
      L11_2 = true
      return L11_2
    else
      L11_2 = false
      L12_2 = "need_more_fragments"
      return L11_2, L12_2
    end
  else
    L11_2 = false
    L12_2 = "max_star"
    return L11_2, L12_2
  end
end

L6_1.can_evolve_equip = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_star
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_max_star
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_equip_star_exp
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_equip_id
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_1.titans_items
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  L9_2 = L4_2 + 1
  L10_2 = L5_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L2_1.titans_items_evolve
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L12_2]
    L14_2 = L13_2.quality
    L14_2 = L14_2.by_id
    L15_2 = L8_2.quality
    L14_2 = L14_2[L15_2]
    L15_2 = L14_2.price
    L16_2 = L14_2.need_fragments
    L16_2 = L16_2 - L6_2
    if 0 < L16_2 then
      L6_2 = 0
      L17_2 = math
      L17_2 = L17_2.min
      L18_2 = L16_2
      L19_2 = A2_2
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L15_2 * L17_2
      L3_2 = L3_2 + L18_2
      A2_2 = A2_2 - L17_2
      if A2_2 <= 0 then
        break
      end
    else
      L17_2 = L14_2.need_fragments
      L6_2 = L6_2 - L17_2
    end
  end
  return L3_2
end

L6_1.cacl_star_update_price = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_star
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_max_star
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_star_exp
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_equip_id
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.titans_items
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L8_2 = L3_2 + 1
  L9_2 = L4_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L2_1.titans_items_evolve
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.quality
    L13_2 = L13_2.by_id
    L14_2 = L7_2.quality
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2.gems_price
    L15_2 = L13_2.need_fragments
    L15_2 = L15_2 - L5_2
    if 0 < L15_2 then
      L5_2 = 0
      L16_2 = L14_2 * L15_2
      L2_2 = L2_2 + L16_2
    else
      L16_2 = L13_2.need_fragments
      L5_2 = L5_2 - L16_2
    end
  end
  return L2_2
end

L6_1.cacl_star_gems_price = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_star_exp
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_star_max_exp
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "equip"
  L5_2 = A1_2
  L6_2 = "_ev"
  L4_2 = L4_2 .. L5_2 .. L6_2
  A0_2[L4_2] = 0
  if L2_2 > L3_2 then
    L2_2 = L3_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_equip_star
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L6_1.try_update_equip_star = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_star
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_max_star
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L7_2 = A0_2
  L6_2 = A0_2.get_equip_id
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.titans_items
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L8_2 = L3_2 + 1
  L9_2 = L4_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L2_1.titans_items_evolve
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.quality
    L13_2 = L13_2.by_id
    L14_2 = L7_2.quality
    L13_2 = L13_2[L14_2]
    L14_2 = L13_2.need_fragments
    L15_2 = A2_2 - L14_2
    if 0 <= L15_2 then
      A2_2 = L15_2
      L5_2 = L11_2
    else
      break
    end
  end
  L8_2 = "equip"
  L9_2 = A1_2
  L10_2 = "_ev"
  L8_2 = L8_2 .. L9_2 .. L10_2
  A0_2[L8_2] = A2_2
  L8_2 = "equip"
  L9_2 = A1_2
  L10_2 = "_star"
  L8_2 = L8_2 .. L9_2 .. L10_2
  A0_2[L8_2] = L5_2
end

L6_1.update_equip_star = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_ev"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = 0
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_star"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = A2_2
end

L6_1.set_max_equip_star = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_level_exp
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_level_max_exp
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "equip"
  L5_2 = A1_2
  L6_2 = "_lv"
  L4_2 = L4_2 .. L5_2 .. L6_2
  A0_2[L4_2] = 0
  if L2_2 > L3_2 then
    L2_2 = L3_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_equip_level
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L6_1.try_update_equip_level = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_max_level
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = L3_2 + 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_1.titans_items_level_up
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    L11_2 = L10_2.spark
    L12_2 = A2_2 - L11_2
    if 0 <= L12_2 then
      A2_2 = L12_2
      L5_2 = L9_2
    else
      break
    end
  end
  L6_2 = "equip"
  L7_2 = A1_2
  L8_2 = "_lv"
  L6_2 = L6_2 .. L7_2 .. L8_2
  A0_2[L6_2] = A2_2
  L6_2 = "equip"
  L7_2 = A1_2
  L8_2 = "_level"
  L6_2 = L6_2 .. L7_2 .. L8_2
  A0_2[L6_2] = L5_2
end

L6_1.update_equip_level = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_lv"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = 0
  L3_2 = "equip"
  L4_2 = A1_2
  L5_2 = "_level"
  L3_2 = L3_2 .. L4_2 .. L5_2
  A0_2[L3_2] = A2_2
end

L6_1.set_max_equip_level = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L8_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_id"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_level"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_star"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_lv"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_ev"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
  end
end

L6_1.reinit_slots = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.rank
  L2_2 = L2_2 + 1
  A0_2.rank = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.reinit_slots
  L2_2(L3_2)
end

L6_1.update_rank = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.rank
  L2_2 = L2_1.titan_evolution
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.equipment_slots
  L3_2 = L3_2.ranks
  L3_2 = L3_2[L1_2]
  return L3_2
end

L6_1.get_equip_info = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  L3_2 = A1_2.rank
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L2_1.titan_evolution
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L5_2 = L4_2.equipment_slots
  L5_2 = L5_2.ranks
  L5_2 = L5_2[L3_2]
  L6_2 = 1
  L7_2 = L8_1
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "equip"
    L11_2 = L9_2
    L12_2 = "_id"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L10_2 = A1_2[L10_2]
    L11_2 = "equip"
    L12_2 = L9_2
    L13_2 = "_level"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L11_2 = A1_2[L11_2]
    L12_2 = "equip"
    L13_2 = L9_2
    L14_2 = "_star"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L12_2 = A1_2[L12_2]
    if L10_2 == 0 then
      L13_2 = "equip"
      L14_2 = L9_2
      L15_2 = "_id"
      L13_2 = L13_2 .. L14_2 .. L15_2
      L10_2 = L5_2[L13_2]
      L11_2 = 0
      L12_2 = 0
    end
    L13_2 = "equip"
    L14_2 = L9_2
    L15_2 = "_lv"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L13_2 = A1_2[L13_2]
    L14_2 = "equip"
    L15_2 = L9_2
    L16_2 = "_ev"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L14_2 = A1_2[L14_2]
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L2_2
    L17_2 = {}
    L17_2.id = L10_2
    L17_2.level = L11_2
    L17_2.star = L12_2
    L17_2.lv_exp = L13_2
    L17_2.star_exp = L14_2
    L15_2(L16_2, L17_2)
  end
  return L2_2
end

L6_1.normalize_equip = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.normalize_equip
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L6_1.get_equip = L9_1

function L9_1(A0_2)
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

L6_1.get_required_soul_stones = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.titans_evolve_levels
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

L6_1.get_evolve_cost = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.soul_stone
  return L1_2
end

L6_1.get_stone_item_def = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.soul_stone_id
  return L1_2
end

L6_1.get_stone_item_id = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.titans_evolve_levels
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

L6_1.get_stones_for_evolve = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L1_2 = L1_2.initial_stars
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = L2_1.titans_evolve_levels
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = 99999
    L4_2 = true
    return L3_2, L4_2
  end
  L3_2 = L2_2.summon_fragments
  L4_2 = nil
  return L3_2, L4_2
end

L6_1.get_stones_for_open = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.normalize_skill_levels
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L6_1.get_skill_levels = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
  L4_2 = A1_2.rank
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = 1
  L6_2 = #L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = "skill"
    L10_2 = L8_2
    L11_2 = "_level"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = L7_1
    if L8_2 <= L10_2 then
      L10_2 = A1_2[L9_2]
      if L10_2 then
        goto lbl_30
      end
    end
    L10_2 = 0
    ::lbl_30::
    if L10_2 <= 0 then
      L11_2 = L3_2[L8_2]
      L12_2 = L11_2.unlock
      if L4_2 < L12_2 then
        L10_2 = 0
      else
        L10_2 = L11_2.init_level
      end
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L2_2
end

L6_1.normalize_skill_levels = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = L2_1.titans_skins
  L4_2 = L4_2.by_hero_id
  L4_2 = L4_2[A0_2]
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.slot_id
      L10_2 = L3_2[L10_2]
      if L10_2 then
        L10_2 = log
        L10_2 = L10_2.error
        L11_2 = "[hero]"
        L12_2 = "Duplicated skin slots "
        L13_2 = L9_2.slot_id
        L14_2 = ", for titan "
        L15_2 = A0_2
        L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = "skin"
        L11_2 = L9_2.slot_id
        L12_2 = "_level"
        L10_2 = L10_2 .. L11_2 .. L12_2
        L10_2 = A1_2[L10_2]
        if not L10_2 then
          L10_2 = 0
        end
        if L10_2 == 0 then
          L11_2 = L9_2.is_default
          if not L11_2 then
            goto lbl_47
          end
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = {}
        L14_2 = L9_2.id
        L13_2.id = L14_2
        L13_2.level = L10_2
        L11_2(L12_2, L13_2)
      end
      ::lbl_47::
      L10_2 = L9_2.slot_id
      L3_2[L10_2] = 1
    end
  end
  return L2_2
end

L6_1.normalize_skin_levels = L9_1

function L9_1(A0_2, A1_2)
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
  L3_2 = L6_1.normalize_skill_levels
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.skills = L3_2
  L3_2 = L6_1.normalize_equip
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.equip = L3_2
  L3_2 = L6_1.normalize_rune
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.runes = L3_2
  L3_2 = L6_1.normalize_skin_levels
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.skins = L3_2
  L3_2 = A1_2.active_skin
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.active_skin = L3_2
  L3_2 = L6_1.normalize_relics
  L4_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2.relics_slots = L4_2
  L2_2.relics_chain = L3_2
  return L2_2
end

L6_1.normalize = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.titan_evolution
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L3_2 = L2_2.equipment_slots
  L3_2 = L3_2.ranks
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = #L3_2
  L6_2 = L3_1.max_titan_rank
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    L9_2 = L9_2.lvl_required
    if A1_2 >= L9_2 then
      return L8_2
    end
  end
  L5_2 = 1
  return L5_2
end

L6_1.get_max_rank = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = ipairs
  L3_2 = L2_1.titans_evolve_levels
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

L6_1.get_ideal_stars = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = assert
  L2_2 = L2_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = "not found skill_slots for "
  L4_2 = A0_2.id
  L3_2 = L3_2 .. L4_2
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.groups
  L2_2 = L2_1.titans_levels
  L2_2 = L2_2.by_level
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  L3_2 = {}
  L4_2 = A0_2.rank
  L3_2.rank = L4_2
  L4_2 = 1
  L5_2 = #L1_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "skill"
    L9_2 = L7_2
    L10_2 = "_level"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L1_2[L7_2]
    L9_2 = L9_2.unlock
    L10_2 = A0_2.rank
    if L9_2 <= L10_2 then
      L9_2 = L2_2.skill_max_lv
      L3_2[L8_2] = L9_2
    else
      L3_2[L8_2] = 0
    end
  end
  L4_2 = L2_1.titan_evolution
  L4_2 = L4_2.by_id
  L5_2 = A0_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.equipment_slots
  L5_2 = L5_2.ranks
  L6_2 = A0_2.rank
  L5_2 = L5_2[L6_2]
  L6_2 = 1
  L7_2 = L8_1
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "equip"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    L11_2 = L5_2[L10_2]
    L12_2 = L11_2.level
    L13_2 = A0_2.level
    if L12_2 <= L13_2 then
      L12_2 = L2_1.titans_items_quality
      L12_2 = L12_2.by_id
      L13_2 = L11_2.quality
      L12_2 = L12_2[L13_2]
      L13_2 = L12_2.max_star
      L14_2 = L12_2.max_level
      L15_2 = "equip"
      L16_2 = L9_2
      L17_2 = "_id"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L16_2 = L11_2.id
      L3_2[L15_2] = L16_2
      L15_2 = "equip"
      L16_2 = L9_2
      L17_2 = "_level"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L16_2 = math
      L16_2 = L16_2.min
      L17_2 = L14_2
      L18_2 = A0_2.level
      L16_2 = L16_2(L17_2, L18_2)
      L3_2[L15_2] = L16_2
      L15_2 = "equip"
      L16_2 = L9_2
      L17_2 = "_star"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L16_2 = math
      L16_2 = L16_2.min
      L17_2 = L13_2
      L18_2 = A0_2.stars
      L16_2 = L16_2(L17_2, L18_2)
      L3_2[L15_2] = L16_2
    else
      L12_2 = "equip"
      L13_2 = L9_2
      L14_2 = "_id"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L3_2[L12_2] = 0
      L12_2 = "equip"
      L13_2 = L9_2
      L14_2 = "_level"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L3_2[L12_2] = 0
      L12_2 = "equip"
      L13_2 = L9_2
      L14_2 = "_star"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L3_2[L12_2] = 0
    end
  end
  L6_2 = L2_1.units
  L6_2 = L6_2.by_id
  L7_2 = A0_2.id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.rune_tree_def
  L7_2 = L2_1.titans_runes_ideal_data
  L7_2 = L7_2.by_id
  L8_2 = A0_2.level
  L7_2 = L7_2[L8_2]
  if L6_2 and L7_2 then
    L8_2 = L7_2.quality
    L9_2 = L7_2.level
    L10_2 = ipairs
    L11_2 = L6_2.tree
    L11_2 = L11_2.by_slot_id_sorted
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.unit_rank
      L16_2 = A0_2.rank
      if L15_2 <= L16_2 then
        L15_2 = L2_1._titans_runes_by_type_quality
        L16_2 = L14_2.rune_type
        L15_2 = L15_2[L16_2]
        L15_2 = L15_2[L8_2]
        L16_2 = L15_2[1]
        L16_2 = L16_2.id
        L17_2 = "_"
        L18_2 = L9_2
        L16_2 = L16_2 .. L17_2 .. L18_2
        L17_2 = "rune_"
        L18_2 = L13_2
        L17_2 = L17_2 .. L18_2
        L3_2[L17_2] = L16_2
      end
    end
  end
  return L3_2
end

L6_1.get_ideal_data = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = assert
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_info
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L3_2 = {}
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "equip"
    L9_2 = L7_2
    L10_2 = "_id"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L2_2[L8_2]
    L10_2 = A0_2[L8_2]
    if not L10_2 or L10_2 == 0 then
      L12_2 = A0_2
      L11_2 = A0_2.check_require_titan
      L13_2 = L9_2
      L14_2 = A1_2
      L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L2_1.titans_items
      L13_2 = L13_2.by_id
      L13_2 = L13_2[L9_2]
      L14_2 = L13_2.level
      L15_2 = A0_2.level
      L14_2 = L14_2 <= L15_2
      L15_2 = nil
      if L14_2 then
        if L12_2 then
          L16_2 = "use"
          if L16_2 then
            goto lbl_42
            L15_2 = L16_2 or L15_2
          end
        end
        L15_2 = "get"
        ::lbl_42::
      else
        if L12_2 then
          L16_2 = "lvl"
          if L16_2 then
            goto lbl_49
            L15_2 = L16_2 or L15_2
          end
        end
        L15_2 = nil
      end
      ::lbl_49::
      if 0 < L11_2 and L15_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L3_2
        L18_2 = {}
        L18_2.name = L15_2
        L18_2.need = L11_2
        L16_2(L17_2, L18_2)
      end
    end
  end
  return L3_2
end

L6_1.check_equip_requiremets = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L2_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.fragment_id
  L5_2 = nil
  if L4_2 and L4_2 == A2_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_max_craft_titans
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  if not L5_2 then
    L6_2 = 0
    L7_2 = false
    return L6_2, L7_2
  else
    L6_2 = L5_2
    L7_2 = true
    return L6_2, L7_2
  end
end

L6_1.check_require_titan = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.titans_items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_1.titans_items_evolve
  L3_2 = L3_2.by_id
  L4_2 = L2_2.min_star
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.quality
  L4_2 = L4_2.by_id
  L5_2 = L2_2.quality
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.need_fragments
  return L5_2
end

L6_1.get_max_craft_titans = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L3_2 = L1_2
  L2_2 = L1_2.get_team_level
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.get_max_level
  L4_2 = A0_2.stars
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L6_1.max_level = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.team_levels
  L1_2 = L1_2.by_level
  L1_2 = L1_2[A0_2]
  if L1_2 then
    L2_2 = L1_2.max_titan_level
    if L2_2 or A0_2 then
      goto lbl_12
      L2_2 = A0_2 or L2_2
    end
  end
  L2_2 = A0_2
  ::lbl_12::
  return L2_2
end

L6_1.get_level_limit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 1
  L3_2 = L2_1.titans_evolve_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A0_2]
  if L3_2 then
    L2_2 = L3_2.max_level
    L4_2 = L6_1.get_level_limit
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    if L2_2 > L4_2 then
      L2_2 = L4_2
    end
  end
  return L2_2
end

L6_1.get_max_level = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L3_2.id = A0_2
  L4_2 = L6_1.get_ideal_stars
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.units
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A0_2]
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = L5_2.initial_stars
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.stars = L6_2
  L6_2 = L6_1.get_max_level
  L7_2 = L3_2.stars
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.level = L6_2
  if A2_2 then
    L6_2 = L3_2.level
    if A2_2 < L6_2 then
      L3_2.level = A2_2
    end
  end
  L6_2 = L2_1.titans_levels
  L6_2 = L6_2.by_level
  L7_2 = L3_2.level
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.exp
  L3_2.exp = L6_2
  L6_2 = L6_1.get_max_rank
  L7_2 = A0_2
  L8_2 = L3_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.rank = L6_2
  L6_2 = L6_1.get_ideal_data
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L7_2 = L6_1.normalize_skill_levels
  L8_2 = A0_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.skills = L7_2
  L7_2 = L6_1.normalize_equip
  L8_2 = A0_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.equip = L7_2
  L7_2 = L6_1.normalize_rune
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L3_2.runes = L7_2
  return L3_2
end

L6_1.get_ideal = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.id
  L1_2.id = L2_2
  L2_2 = A0_2.level
  L1_2.level = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.max_level
  L2_2 = L2_2(L3_2)
  L1_2.max_level = L2_2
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
  L2_2 = A0_2.paragon
  L1_2.paragon = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_patronage_units
  L2_2 = L2_2(L3_2)
  L1_2.patronage = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.dump_runes
  L2_2 = L2_2(L3_2)
  L1_2.runes = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_skins
  L2_2 = L2_2(L3_2)
  L1_2.skins = L2_2
  L2_2 = A0_2.active_skin
  if not L2_2 then
    L2_2 = 0
  end
  L1_2.active_skin = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.check_patronage
  L2_2, L3_2 = L2_2(L3_2)
  L1_2.open_patronage = L3_2
  L1_2.can_patronage = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_relics_chain
  L2_2, L3_2 = L2_2(L3_2)
  L1_2.relics_slots = L3_2
  L1_2.relics_chain = L2_2
  return L1_2
end

L6_1.dump = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.normalize_skin_levels
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L6_1.get_skins = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "skin"
  L3_2 = A1_2
  L4_2 = "_level"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L6_1.get_slot_skin_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_skins
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    if L8_2 == A1_2 then
      L8_2 = L7_2.level
      return L8_2
    end
  end
  L3_2 = 0
  return L3_2
end

L6_1.get_skin_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.titans_skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.skin_price_template_def
    L3_2 = L3_2.levels
    L3_2 = #L3_2
    return L3_2
  end
  L3_2 = 0
  return L3_2
end

L6_1.get_skin_max_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.titans_skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.skelet
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_skin_skelet = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
    L7_2 = "equip"
    L8_2 = L5_2
    L9_2 = "_star"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = L6_2.star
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
  L2_2 = A1_2.active_skin
  if L2_2 then
    L2_2 = A1_2.active_skin
    if 0 < L2_2 then
      L2_2 = A1_2.active_skin
      A0_2.active_skin = L2_2
    end
  end
  L2_2 = pairs
  L3_2 = A1_2.skins
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.titans_skins
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    L8_2 = "skin"
    L9_2 = L7_2.slot_id
    L10_2 = "_level"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L6_2.level
    A0_2[L8_2] = L9_2
  end
  L2_2 = pairs
  L3_2 = A1_2.relics_chain
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.slot
    if L7_2 then
      L7_2 = L6_2.tag
      if not L7_2 or L7_2 == 0 then
        L7_2 = "any"
      end
      L8_2 = L6_2.slot
      if L8_2 == 0 then
        L8_2 = L6_2.id
        A0_2.relic = L8_2
        A0_2.relic_tag = L7_2
      else
      end
    end
  end
  L2_2 = L5_1.parse_titans_rune
  L3_2 = A1_2.runes
  if not L3_2 then
    L3_2 = {}
  end
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = "rune_"
    L9_2 = L6_2
    L8_2 = L8_2 .. L9_2
    L9_2 = L7_2.id
    L10_2 = "_"
    L11_2 = L7_2.level
    L9_2 = L9_2 .. L10_2 .. L11_2
    A0_2[L8_2] = L9_2
  end
  L3_2 = A1_2.patronage
  A0_2.patronage = L3_2
end

L6_1.set_full_fields = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = L2_1.titans_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2.skill_max_lv
  return L3_2
end

L6_1.get_max_skill_level = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L1_2 = L1_2.element
  L1_2 = L1_2[1]
  L2_2 = L3_1.elemental_stones
  L2_2 = L2_2[L1_2]
  L3_2 = "elemental_stone_"
  L4_2 = L2_2
  L3_2 = L3_2 .. L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L6_1.get_elemental_stone = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L2_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.rank
  L4_2 = A0_2
  L3_2 = A0_2.get_max_skill_level
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_elemental_stone
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L1_2.groups
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.unlock
    if L2_2 >= L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.can_improve
      L13_2 = L10_2.skill_id
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L11_2 = L10_2.skill_id
        L12_2 = A0_2.def
        L12_2 = L12_2.basic_skill_id
        if L11_2 ~= L12_2 then
          L11_2 = "skill"
          L12_2 = L9_2
          L13_2 = "_level"
          L11_2 = L11_2 .. L12_2 .. L13_2
          L12_2 = A0_2[L11_2]
          if not L12_2 then
            L12_2 = 0
          end
          if L12_2 == 0 then
            L12_2 = L10_2.init_level
          end
          if L3_2 > L12_2 then
            L13_2 = L2_1.titans_skills_levelups
            L13_2 = L13_2.by_level
            L13_2 = L13_2[L12_2]
            if L13_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = L4_2
              L16_2 = {}
              L17_2 = L10_2.skill_id
              L16_2.skill_id = L17_2
              L16_2.elemental_stone = L5_2
              L17_2 = L13_2.price
              L16_2.price = L17_2
              L14_2(L15_2, L16_2)
            end
          end
        end
      end
    end
  end
  L6_2 = L4_2[1]
  if L6_2 then
    L6_2 = true
    L7_2 = L4_2
    return L6_2, L7_2
  end
end

L6_1.has_skill_for_upgrade = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.def
  L2_2 = L2_2.class_type
  L3_2 = L3_1.unit_class_type
  L3_2 = L3_2.legend
  L2_2 = L2_2 == L3_2
  return L2_2
end

L6_1.can_linked_with_hero = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.rank
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.titans_connection_skill
  L2_2 = L2_2.by_rank
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = L2_1.titans_connection_skill
    L3_2 = L3_2.by_rank_sorted
    L4_2 = L2_1.titans_connection_skill
    L4_2 = L4_2.by_rank_sorted
    L4_2 = #L4_2
    L2_2 = L3_2[L4_2]
  end
  if L2_2 then
    L3_2 = L2_2.count
    if L3_2 then
      goto lbl_21
    end
  end
  L3_2 = 0
  ::lbl_21::
  return L3_2
end

L6_1.get_max_linked_heroes = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.root
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level
    if 0 < L7_2 then
      L7_2 = L6_2.titan_id
      if L7_2 ~= 0 then
        L7_2 = L6_2.parse_titan_connection
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        L8_2 = L0_1.ifind
        L9_2 = L7_2
        
        function L10_2(A0_3)
          local L1_3, L2_3
          L1_3 = A0_3.titan_id
          L2_3 = A0_2.id
          L1_3 = L1_3 == L2_3
          return L1_3
        end
        
        L8_2, L9_2 = L8_2(L9_2, L10_2)
        if L9_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = tonumber
          L13_2 = L6_2.id
          L12_2, L13_2 = L12_2(L13_2)
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
  end
  return L1_2
end

L6_1.get_patronage_units = L9_1

function L9_1(A0_2)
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
      L8_2 = true
      L9_2 = L6_2.unlock
      L10_2 = A0_2.rank
      L9_2 = L9_2 <= L10_2
      return L8_2, L9_2
    end
  end
  L2_2 = nil
  return L2_2
end

L6_1.check_patronage = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_patronage_units
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2[1]
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L6_1.have_patronage = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.groups
  L2_2 = 1
  L3_2 = L1_2.by_skill_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L7_2 = L6_2.skill
    L8_2 = L7_2.active_type
    L9_2 = L3_1.skill_active_type
    L9_2 = L9_2.connection
    if L8_2 == L9_2 then
      L8_2 = "skill"
      L9_2 = L5_2
      L10_2 = "_level"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L8_2 = A0_2[L8_2]
      if not L8_2 then
        L8_2 = 0
      end
      if L8_2 <= 0 then
        L8_2 = L6_2.init_level
      end
      return L8_2
    end
  end
  L2_2 = 0
  return L2_2
end

L6_1.find_patronage_skill_level = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.find_patronage_skill_level
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.root
    L9_2 = L9_2.heroes
    L9_2 = L9_2[L8_2]
    L11_2 = L9_2
    L10_2 = L9_2.set_patronage
    L12_2 = A0_2.def
    L12_2 = L12_2.id
    L13_2 = L3_2
    L14_2 = A2_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L6_1.set_patronage = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L7_2 = L7_2.heroes
    L7_2 = L7_2[L6_2]
    L9_2 = L7_2
    L8_2 = L7_2.clear_patronage
    L10_2 = A0_2.def
    L10_2 = L10_2.id
    L8_2(L9_2, L10_2)
  end
end

L6_1.clear_patronage = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.check_patronage
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L1_2 or L3_2
  if L1_2 then
    L3_2 = L2_2
  end
  return L3_2
end

L6_1.have_connection_skill = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.can_improve = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.paragon
  L1_2 = L1_2 + 1
  A0_2.paragon = L1_2
end

L6_1.up_paragon = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.normalize_rune
  L2_2 = A0_2
  return L1_2(L2_2)
end

L6_1.dump_runes = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L3_1.titan_runes_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = "rune_"
    L7_2 = L5_2
    L6_2 = L6_2 .. L7_2
    L6_2 = A0_2[L6_2]
    if L6_2 and L6_2 ~= 0 then
      L7_2 = L4_1.parse_rune
      L8_2 = L6_2
      L7_2, L8_2 = L7_2(L8_2)
      if L7_2 then
        L9_2 = L2_1.titans_runes
        L9_2 = L9_2.by_id
        L9_2 = L9_2[L7_2]
        if L9_2 then
          L10_2 = {}
          L10_2.id = L7_2
          L10_2.def = L9_2
          L10_2.count = 1
          L10_2.level = L8_2
          L1_2[L5_2] = L10_2
        end
      end
    end
  end
  return L1_2
end

L6_1.get_runes = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = "rune_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  A0_2[L2_2] = 0
end

L6_1.drop_rune = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = "rune_"
  L4_2 = A1_2
  L3_2 = L3_2 .. L4_2
  A0_2[L3_2] = A2_2
end

L6_1.apply_rune = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.rune_tree_def
  if L1_2 then
    L1_2 = A0_2.def
    L1_2 = L1_2.rune_tree_def
    L1_2 = L1_2.tree
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = nil
  ::lbl_11::
  return L1_2
end

L6_1.get_rune_tree_def = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L3_1.titan_runes_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L5_2
    L7_2 = "_rune_"
    L6_2 = L6_2 .. L7_2
    L7_2 = "rune_"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L7_2 = A0_2[L7_2]
    if L7_2 and L7_2 ~= 0 then
      L8_2 = L4_1.parse_rune
      L9_2 = L7_2
      L8_2, L9_2 = L8_2(L9_2)
      if L8_2 then
        L10_2 = L2_1.titans_runes
        L10_2 = L10_2.by_id
        L10_2 = L10_2[L8_2]
        if L10_2 then
          L11_2 = L6_2
          L12_2 = L8_2
          L6_2 = L11_2 .. L12_2
          L1_2[L6_2] = L9_2
        end
      end
    end
  end
  return L1_2
end

L6_1.normalize_rune = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_relic
  L3_2 = L3_2(L4_2)
  if L3_2 and L3_2 ~= 0 and L3_2 ~= "0" then
    L4_2 = L2_1.titans_relics
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_relic_tag
      L4_2 = L4_2(L5_2)
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L1_2
      L7_2 = {}
      L7_2.slot = 0
      L7_2.id = L3_2
      L7_2.tag = L4_2
      L5_2(L6_2, L7_2)
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L6_1.get_relics_chain = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.relic
  if L3_2 and L3_2 ~= 0 then
    L4_2 = L2_1.titans_relics
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L4_2 = A0_2.relic_tag
      if not L4_2 then
        L4_2 = "any"
      end
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L1_2
      L7_2 = {}
      L7_2.slot = 0
      L7_2.id = L3_2
      L7_2.tag = L4_2
      L5_2(L6_2, L7_2)
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L6_1.normalize_relics = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.relic
  return L1_2
end

L6_1.get_relic = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.relic_tag
  if L1_2 then
    L1_2 = tostring
    L2_2 = A0_2.relic_tag
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = 0
  ::lbl_10::
  L2_2 = L1_2 or L2_2
  if L1_2 == "0" or not L1_2 then
    L2_2 = "any"
  end
  return L2_2
end

L6_1.get_relic_tag = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  if A2_2 ~= "0" then
    L4_2 = type
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "string" then
      goto lbl_9
    end
  end
  A2_2 = "any"
  ::lbl_9::
  if A3_2 and A3_2 ~= 0 then
  else
    A0_2.relic = A1_2
    if A2_2 ~= "any" then
      A0_2.relic_tag = A2_2
    else
      A0_2.relic_tag = 0
    end
  end
end

L6_1.set_relic = L9_1

function L9_1(A0_2, A1_2)
  if A1_2 and A1_2 ~= 0 then
  else
    A0_2.relic = 0
    A0_2.relic_tag = 0
  end
end

L6_1.reset_relic = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L6_1.relic_slot_is_unlocked = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L6_1.can_open_relic_slot = L9_1

function L9_1(A0_2, A1_2, A2_2)
end

L6_1.unlock_relic_slot = L9_1
return L6_1
