local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L5_1 = "model.hero_equip_class"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.player_limits_class"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.inventory"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.rune_utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2.ds
    L2_2 = L2_2.heroes
    L2_2 = L2_2[A1_2]
    L2_2 = L2_2.level
    if L2_2 ~= 0 then
      goto lbl_15
    end
  end
  L2_2 = L1_1.throw
  L3_2 = "should not do anything as there hero is locked"
  L2_2(L3_2)
  ::lbl_15::
end

L8_1.check_hero_exist = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.level
  L1_2 = 0 < L1_2
  return L1_2
end

L8_1.is_unlocked = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.get_hero_level_limit
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = 100
  ::lbl_11::
  return L1_2
end

L8_1.get_level_limit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.level
  L3_2 = L2_1.hero_levels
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
    L6_2 = "hero_upgrade"
    L7_2 = {}
    L8_2 = "hero_level_up"
    L9_2 = A0_2.id
    L7_2.item = L9_2
    L9_2 = A0_2.level
    L7_2.count = L9_2
    L9_2 = A0_2.rank
    L7_2.value = L9_2
    L7_2[1] = L8_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L8_1.level_up = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.level
  L2_2 = L2_1.hero_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2.exp
  return L3_2
end

L8_1.get_max_exp = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.exp
  L5_2 = A0_2
  L4_2 = A0_2.get_level_limit
  L4_2 = L4_2(L5_2)
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "hero_model:add_exp start_exp:"
  L7_2 = L3_2
  L8_2 = "level_limit:"
  L9_2 = L4_2
  L10_2 = "exp:"
  L11_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L3_2 + A1_2
  A0_2.exp = L5_2
  L5_2 = A1_2
  while true do
    L6_2 = A0_2.level
    L7_2 = L2_1.hero_levels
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

L8_1.add_exp = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_id"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L6_2 = A0_2[L5_2]
    if L6_2 == 0 then
      L6_2 = false
      return L6_2
    end
  end
  L1_2 = true
  return L1_2
end

L8_1.all_equip_collected = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "equip"
  L3_2 = A1_2
  L4_2 = "_id"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L2_2 = A0_2[L2_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L8_1.get_equip_id = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = 1
  L3_2 = 6
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = "equip"
    L7_2 = L5_2
    L8_2 = "_id"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L7_2 = A0_2[L6_2]
    if L7_2 ~= 0 then
      L1_2 = L1_2 + 1
    end
  end
  return L1_2
end

L8_1.get_equip_count = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L2_2 = 0
    return L2_2
  end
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

L8_1.get_equip_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = L4_1.getEquipMaxLevel
  L4_2 = L2_2
  return L3_2(L4_2)
end

L8_1.get_equip_max_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L2_2 = 0
    return L2_2
  end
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

L8_1.get_equip_exp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = L4_1.getTotalExp
  L4_2 = L2_2
  return L3_2(L4_2)
end

L8_1.get_equip_max_exp = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.set_equip_exp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_equip_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_exp
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.getEquipLevelExp
  L5_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = 0
  L7_2 = 0
  L8_2 = 1
  L9_2 = #L4_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L4_2[L11_2]
    L7_2 = L7_2 + L12_2
    if L3_2 >= L7_2 then
      L6_2 = L11_2
    end
  end
  L8_2 = "equip"
  L9_2 = A1_2
  L10_2 = "_level"
  L8_2 = L8_2 .. L9_2 .. L10_2
  A0_2[L8_2] = L6_2
end

L8_1.update_equip_level = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "equip"
    L6_2 = L4_2
    L7_2 = "_id"
    L5_2 = L5_2 .. L6_2 .. L7_2
    A0_2[L5_2] = 0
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

L8_1.clear_all_equip = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.hero_equipment_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.ranks
  L2_2 = A0_2.rank
  L1_2 = L1_2[L2_2]
  return L1_2
end

L8_1.get_equip_info = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.craft
  L2_2 = L2_2.by_item_id
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = ipairs
  L4_2 = L2_2.components
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    if L8_2 == A1_2 then
      L8_2 = true
      return L8_2
    end
    L8_2 = L9_1
    L9_2 = L7_2.id
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = assert
  L4_2 = A0_2
  L3_2 = A0_2.get_equip_info
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L3_2 = {}
  L4_2 = A0_2.root
  L4_2 = L4_2.inventory
  L5_2 = 1
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = "equip"
    L10_2 = L8_2
    L11_2 = "_id"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = L2_2[L9_2]
    L11_2 = A0_2[L9_2]
    if not L11_2 or L11_2 == 0 then
      L13_2 = L4_2
      L12_2 = L4_2.check_require_recursive
      L14_2 = L10_2
      L15_2 = A1_2
      L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
      L14_2 = L2_1.items
      L14_2 = L14_2.by_id
      L14_2 = L14_2[L10_2]
      L15_2 = L14_2.level
      L16_2 = A0_2.level
      L15_2 = L15_2 <= L16_2
      L16_2 = nil
      if L15_2 then
        if L13_2 then
          L17_2 = "use"
          if L17_2 then
            goto lbl_44
            L16_2 = L17_2 or L16_2
          end
        end
        L16_2 = "get"
        ::lbl_44::
      else
        if L13_2 then
          L17_2 = "lvl"
          if L17_2 then
            goto lbl_51
            L16_2 = L17_2 or L16_2
          end
        end
        L16_2 = nil
      end
      ::lbl_51::
      if 0 < L12_2 and L16_2 then
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L3_2
        L19_2 = {}
        L19_2.name = L16_2
        L19_2.need = L12_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  return L3_2
end

L8_1.check_equip_requiremets = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = A1_2.rank
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "equip"
    L9_2 = L7_2
    L10_2 = "_id"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = A1_2[L8_2]
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = "equip"
    L11_2 = L7_2
    L12_2 = "_level"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L10_2 = A1_2[L10_2]
    if L9_2 == 0 then
      L9_2 = 0
      L10_2 = 0
    end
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

L8_1.normalize_equip = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.normalize_equip
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L8_1.get_equip = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.relic
  return L1_2
end

L8_1.get_relic = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = tostring
  L2_2 = A0_2.relic_tag
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 == "0" or not L1_2 then
    L2_2 = "any"
  end
  return L2_2
end

L8_1.get_relic_tag = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_relic
  L3_2 = L3_2(L4_2)
  if L3_2 and L3_2 ~= 0 and L3_2 ~= "0" then
    L4_2 = L2_1.relics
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
  L4_2 = 1
  while true do
    L5_2 = L0_1.is_element_in_table
    L6_2 = L3_1.hero_fields
    L7_2 = "relic_slot_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      break
    end
    L5_2 = {}
    L5_2.id = L4_2
    L2_2[L4_2] = L5_2
    L5_2 = "relic_slot_"
    L6_2 = L4_2
    L5_2 = L5_2 .. L6_2
    L5_2 = A0_2[L5_2]
    if L5_2 ~= "0" and L5_2 ~= 0 then
      L6_2 = type
      L7_2 = L5_2
      L6_2 = L6_2(L7_2)
      if L6_2 == "string" then
        L6_2 = string
        L6_2 = L6_2.find
        L7_2 = L5_2
        L8_2 = "_"
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          goto lbl_64
        end
      end
      L6_2 = L2_2[L4_2]
      L7_2 = tonumber
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L6_2.quality = L7_2
      goto lbl_95
      ::lbl_64::
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L5_2
      L8_2 = "^(%d+)_(.+)$"
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L8_2 = tonumber
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L6_2 = L8_2
      if 0 < L6_2 then
        L8_2 = L2_2[L4_2]
        L8_2.quality = L6_2
        L8_2 = L6_1.parse_relic
        L9_2 = L7_2
        L8_2, L9_2 = L8_2(L9_2)
        if L8_2 then
          L10_2 = L2_1.relics
          L10_2 = L10_2.by_id
          L10_2 = L10_2[L8_2]
          if L10_2 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = L1_2
            L12_2 = {}
            L12_2.slot = L4_2
            L12_2.id = L8_2
            L12_2.tag = L9_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    end
    ::lbl_95::
    L4_2 = L4_2 + 1
  end
  L5_2 = L1_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L8_1.get_relics_chain = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.relic
  if L3_2 and L3_2 ~= 0 then
    L4_2 = L2_1.relics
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
  L4_2 = 1
  while true do
    L5_2 = L0_1.is_element_in_table
    L6_2 = L3_1.hero_fields
    L7_2 = "relic_slot_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      break
    end
    L5_2 = {}
    L5_2.id = L4_2
    L2_2[L4_2] = L5_2
    L5_2 = "relic_slot_"
    L6_2 = L4_2
    L5_2 = L5_2 .. L6_2
    L5_2 = A0_2[L5_2]
    if L5_2 and L5_2 ~= 0 then
      L6_2 = type
      L7_2 = L5_2
      L6_2 = L6_2(L7_2)
      if L6_2 == "string" then
        L6_2 = string
        L6_2 = L6_2.find
        L7_2 = L5_2
        L8_2 = "_"
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          goto lbl_63
        end
      end
      L6_2 = L2_2[L4_2]
      L7_2 = tonumber
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      L6_2.quality = L7_2
      goto lbl_94
      ::lbl_63::
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L5_2
      L8_2 = "^(%d+)_(.+)$"
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L8_2 = tonumber
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L6_2 = L8_2
      if 0 < L6_2 then
        L8_2 = L2_2[L4_2]
        L8_2.quality = L6_2
        L8_2 = L6_1.parse_relic
        L9_2 = L7_2
        L8_2, L9_2 = L8_2(L9_2)
        if L8_2 then
          L10_2 = L2_1.relics
          L10_2 = L10_2.by_id
          L10_2 = L10_2[L8_2]
          if L10_2 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = L1_2
            L12_2 = {}
            L12_2.slot = L4_2
            L12_2.id = L8_2
            L12_2.tag = L9_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    end
    ::lbl_94::
    L4_2 = L4_2 + 1
  end
  L5_2 = L1_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L8_1.normalize_relics = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
    L4_2 = "relic_slot_"
    L5_2 = A3_2
    L4_2 = L4_2 .. L5_2
    L4_2 = A0_2[L4_2]
    L5_2 = nil
    L6_2 = type
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if L6_2 == "string" then
      L6_2 = string
      L6_2 = L6_2.find
      L7_2 = L4_2
      L8_2 = "_"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        goto lbl_35
      end
    end
    L6_2 = tonumber
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
    goto lbl_41
    ::lbl_35::
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L4_2
    L8_2 = "^(%d+)_(.+)$"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    ::lbl_41::
    if L5_2 then
      L6_2 = L5_2
      L7_2 = "_"
      L8_2 = A2_2
      L9_2 = "_"
      L10_2 = A1_2
      L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
      L7_2 = "relic_slot_"
      L8_2 = A3_2
      L7_2 = L7_2 .. L8_2
      A0_2[L7_2] = L6_2
    end
  else
    A0_2.relic = A1_2
    if A2_2 ~= "any" then
      A0_2.relic_tag = A2_2
    else
      A0_2.relic_tag = 0
    end
  end
end

L8_1.set_relic = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 and A1_2 ~= 0 then
    L2_2 = "relic_slot_"
    L3_2 = A1_2
    L2_2 = L2_2 .. L3_2
    A0_2[L2_2] = 0
  else
    A0_2.relic = 0
    A0_2.relic_tag = 0
  end
end

L8_1.reset_relic = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_relics_chain
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_2[A1_2]
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2[A1_2]
  L4_2 = L4_2.quality
  L4_2 = not L4_2
  L4_2 = not L4_2
  return L4_2
end

L8_1.relic_slot_is_unlocked = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.relic_slot_is_unlocked
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    L3_2 = "already_open"
    return L2_2, L3_2
  end
  L2_2 = true
  return L2_2
end

L8_1.can_open_relic_slot = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = "relic_slot_"
  L4_2 = A1_2
  L3_2 = L3_2 .. L4_2
  L4_2 = tonumber
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A0_2[L3_2] = L4_2
end

L8_1.unlock_relic_slot = L10_1

function L10_1(A0_2)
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

L8_1.get_required_soul_stones = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.evolve_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.stars
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = 9999
    return L2_2
  end
  L2_2 = L1_2.upgrade_price
  return L2_2
end

L8_1.get_evolve_cost = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.soul_stone
  return L1_2
end

L8_1.get_stone_item_def = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.evolve_levels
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

L8_1.get_stones_for_evolve = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.initial_stars
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = L2_1.evolve_levels
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = 9999
    return L3_2
  end
  L3_2 = L2_2.summon_fragments
  return L3_2
end

L8_1.get_stones_for_open = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = "skill"
  L3_2 = A1_2
  L4_2 = "_level"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = L3_1.max_storage_unit_skills
  if A1_2 <= L3_2 then
    L3_2 = A0_2[L2_2]
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = 0
  ::lbl_12::
  if 0 < L3_2 then
    return L3_2
  end
  L4_2 = assert
  L5_2 = L2_1.skill_slots
  L5_2 = L5_2.by_id
  L6_2 = A0_2.id
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.groups
  L5_2 = assert
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2[A1_2]
  L6_2 = L5_2.unlock
  L7_2 = A0_2.rank
  if L6_2 > L7_2 then
    L6_2 = 0
    return L6_2
  end
  L6_2 = L5_2.init_level
  return L6_2
end

L8_1.get_skill_level = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = assert
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.groups
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.skill_id
    if L8_2 == A1_2 then
      L8_2 = "skill"
      L9_2 = L6_2
      L10_2 = "_level"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L9_2 = A0_2[L8_2]
      if not L9_2 then
        L9_2 = 0
      end
      if 0 < L9_2 then
        return L9_2
      end
      L10_2 = L7_2.unlock
      L11_2 = A0_2.rank
      if L10_2 > L11_2 then
        L10_2 = 0
        return L10_2
      end
      L10_2 = L7_2.init_level
      return L10_2
    end
  end
  L3_2 = 0
  return L3_2
end

L8_1.get_skill_level_by_id = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_level_limit
  L2_2 = L2_2(L3_2)
  L3_2 = L8_1.get_max_rank
  L4_2 = A0_2.id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L1_2.groups
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.unlock
    if L3_2 >= L10_2 then
      L10_2 = L9_2.skill_id
      L11_2 = A0_2.def
      L11_2 = L11_2.basic_skill_id
      if L10_2 ~= L11_2 then
        L10_2 = "skill"
        L11_2 = L8_2
        L12_2 = "_level"
        L10_2 = L10_2 .. L11_2 .. L12_2
        L11_2 = A0_2[L10_2]
        if not L11_2 then
          L11_2 = 0
        end
        if L11_2 == 0 then
          L11_2 = L9_2.init_level
        end
        if L2_2 > L11_2 then
          L12_2 = L4_2 + L2_2
          L4_2 = L12_2 - L11_2
        end
      end
    end
  end
  return L4_2
end

L8_1.count_skills_can_be_improved = L10_1

function L10_1(A0_2)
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
      L12_2 = L11_2.skill_id
      L13_2 = A0_2.def
      L13_2 = L13_2.basic_skill_id
      if L12_2 ~= L13_2 then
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
          L14_2 = L2_1.skills_levelups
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

L8_1.has_skill_for_upgrade = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L2_1.hero_equipment_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_level_limit
  L2_2 = L2_2(L3_2)
  L3_2 = L8_1.get_max_rank
  L4_2 = A0_2.id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0
  L5_2 = L1_2.ranks
  L6_2 = A0_2.rank
  L5_2 = L5_2[L6_2]
  L6_2 = 1
  L7_2 = 6
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "equip"
    L11_2 = L9_2
    L12_2 = "_id"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = L5_2[L10_2]
    L12_2 = A0_2[L10_2]
    if L12_2 ~= 0 then
      L11_2 = L12_2
    end
    L13_2 = L2_1.items
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L11_2]
    L14_2 = L13_2.level
    if L2_2 >= L14_2 then
      L14_2 = L13_2.min_rank
      if L3_2 >= L14_2 then
        L14_2 = "equip"
        L15_2 = L9_2
        L16_2 = "_level"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L15_2 = A0_2[L14_2]
        L16_2 = L2_1.enchant_levels
        L16_2 = L16_2.by_id
        L17_2 = L13_2.quality
        L16_2 = L16_2[L17_2]
        L17_2 = math
        L17_2 = L17_2.max
        L18_2 = 0
        L19_2 = L16_2.max_level
        L19_2 = L19_2 - L15_2
        L17_2 = L17_2(L18_2, L19_2)
        L4_2 = L4_2 + L17_2
      end
    end
  end
  L6_2 = A0_2.rank
  L6_2 = L6_2 + 1
  L7_2 = L3_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L1_2.ranks
    L5_2 = L10_2[L9_2]
    L10_2 = 1
    L11_2 = 6
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = "equip"
      L15_2 = L13_2
      L16_2 = "_id"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L15_2 = L5_2[L14_2]
      L16_2 = L2_1.items
      L16_2 = L16_2.by_id
      L16_2 = L16_2[L15_2]
      L17_2 = L16_2.level
      if L2_2 >= L17_2 then
        L17_2 = L16_2.min_rank
        if L3_2 >= L17_2 then
          L17_2 = L2_1.enchant_levels
          L17_2 = L17_2.by_id
          L18_2 = L16_2.quality
          L17_2 = L17_2[L18_2]
          L18_2 = L17_2.max_level
          L4_2 = L4_2 + L18_2
        end
      end
    end
  end
  return L4_2
end

L8_1.count_equipment_can_be_enchant = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.normalize_skill_levels
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L8_1.get_skill_levels = L10_1

function L10_1(A0_2, A1_2)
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
    L10_2 = L3_1.max_storage_unit_skills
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

L8_1.normalize_skill_levels = L10_1

function L10_1(A0_2, A1_2)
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
  L3_2 = L8_1.normalize_skill_levels
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.skills = L3_2
  L3_2 = L8_1.normalize_equip
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.equip = L3_2
  L3_2 = L8_1.normalize_skin_levels
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.skins = L3_2
  L3_2 = A1_2.active_skin
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.active_skin = L3_2
  L3_2 = A1_2.pet_id
  L2_2.pet_id = L3_2
  L3_2 = A1_2.pet_connection_lv
  L2_2.pet_connection_lv = L3_2
  L3_2 = L8_1.normalize_rune
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.runes = L3_2
  L3_2 = A1_2.paragon
  L2_2.paragon = L3_2
  L3_2 = A1_2.potential
  L2_2.potential = L3_2
  L3_2 = A1_2.titan_id
  L2_2.titan_id = L3_2
  L3_2 = A1_2.titan_connection_lv
  L2_2.titan_connection_lv = L3_2
  L3_2 = A1_2.resonance_level
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.resonance_level = L3_2
  L3_2 = L8_1.normalize_relics
  L4_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2.relics_slots = L4_2
  L2_2.relics_chain = L3_2
  return L2_2
end

L8_1.normalize = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.hero_equipment_slots
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.ranks
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L2_2[L7_2]
    L8_2 = L8_2.lvl_required
    if A1_2 < L8_2 then
      return L7_2
    end
  end
  return L3_2
end

L8_1.get_max_rank = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = ipairs
  L3_2 = L2_1.evolve_levels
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

L8_1.get_ideal_stars = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L5_2 = L2_1.hero_equipment_slots
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A0_2]
  L5_2 = L5_2.ranks
  L6_2 = A2_2.rank
  L5_2 = L5_2[L6_2]
  L6_2 = 1
  L7_2 = 6
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "equip"
    L11_2 = L9_2
    L12_2 = "_id"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = L5_2[L10_2]
    L12_2 = L2_1.items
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
      L13_2 = L12_2.quality
      if 1 < L13_2 then
        L13_2 = L5_1.get_area_unlock_level
        L14_2 = "enhance"
        L13_2 = L13_2(L14_2)
        if A1_2 >= L13_2 then
          L14_2 = assert
          L15_2 = L2_1.enchant_levels
          L15_2 = L15_2.by_id
          L16_2 = L12_2.quality
          L15_2 = L15_2[L16_2]
          L14_2 = L14_2(L15_2)
          L15_2 = "equip"
          L16_2 = L9_2
          L17_2 = "_level"
          L15_2 = L15_2 .. L16_2 .. L17_2
          L16_2 = L14_2.max_level
          L4_2[L15_2] = L16_2
        end
      end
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

L8_1.get_ideal_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L3_2.id = A0_2
  L4_2 = L2_1.team_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.max_hero_level
  L3_2.level = L4_2
  if A2_2 then
    L4_2 = L3_2.level
    if A2_2 < L4_2 then
      L3_2.level = A2_2
    end
  end
  L4_2 = L2_1.hero_levels
  L4_2 = L4_2.by_level
  L5_2 = L3_2.level
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.exp
  L3_2.exp = L4_2
  L4_2 = L8_1.get_max_rank
  L5_2 = A0_2
  L6_2 = L3_2.level
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.rank = L4_2
  L4_2 = L8_1.get_ideal_stars
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L3_2.stars = L4_2
  L4_2 = L8_1.get_ideal_data
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L8_1.normalize_skill_levels
  L6_2 = A0_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.skills = L5_2
  L5_2 = L8_1.normalize_equip
  L6_2 = A0_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.equip = L5_2
  return L3_2
end

L8_1.get_ideal = L10_1

function L10_1(A0_2)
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
  L2_2 = A0_2.get_skins
  L2_2 = L2_2(L3_2)
  L1_2.skins = L2_2
  L2_2 = A0_2.active_skin
  if not L2_2 then
    L2_2 = 0
  end
  L1_2.active_skin = L2_2
  L2_2 = A0_2.pet_id
  L1_2.pet_id = L2_2
  L2_2 = A0_2.pet_connection_lv
  L1_2.pet_connection_lv = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.dump_runes
  L2_2 = L2_2(L3_2)
  L1_2.runes = L2_2
  L2_2 = A0_2.paragon
  L1_2.paragon = L2_2
  L2_2 = A0_2.potential
  L1_2.potential = L2_2
  L2_2 = A0_2.titan_id
  L1_2.titan_id = L2_2
  L2_2 = A0_2.titan_connection_lv
  L1_2.titan_connection_lv = L2_2
  L2_2 = A0_2.resonance_level
  if not L2_2 then
    L2_2 = 0
  end
  L1_2.resonance_level = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_relics_chain
  L2_2, L3_2 = L2_2(L3_2)
  L1_2.relics_slots = L3_2
  L1_2.relics_chain = L2_2
  return L1_2
end

L8_1.dump = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.titan_id
  if L3_2 ~= 0 then
    L3_2 = A0_2.titan_connection_lv
    if L3_2 ~= 0 then
      goto lbl_10
    end
  end
  do return L1_2 end
  ::lbl_10::
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = A0_2.titan_id
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  L3_2 = 1
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = A0_2.titan_connection_lv
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L2_2[L3_2]
    if not L8_2 then
      break
    end
    L3_2 = L3_2 + 1
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_2
    L11_2 = {}
    L11_2.titan_id = L8_2
    L12_2 = tonumber
    L13_2 = L7_2
    L12_2 = L12_2(L13_2)
    L11_2.titan_connection_lv = L12_2
    L9_2(L10_2, L11_2)
  end
  return L1_2
end

L8_1.parse_titan_connection = L10_1

function L10_1(A0_2, A1_2)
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
  L2_2 = A0_2.relic
  A1_2.relic = L2_2
  L2_2 = A0_2.relic_slot_1
  A1_2.relic_slot_1 = L2_2
  L2_2 = A0_2.relic_slot_2
  A1_2.relic_slot_2 = L2_2
  L2_2 = A0_2.resonance_level
  if not L2_2 then
    L2_2 = 0
  end
  A1_2.resonance_level = L2_2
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

L8_1.clone_to = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
    L7_2 = L2_1.skins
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
        L8_2 = 7
        L9_2 = A1_2.relics_slots
        if L9_2 then
          L9_2 = A1_2.relics_slots
          L10_2 = L6_2.slot
          L9_2 = L9_2[L10_2]
          if L9_2 then
            L9_2 = A1_2.relics_slots
            L10_2 = L6_2.slot
            L9_2 = L9_2[L10_2]
            L9_2 = L9_2.quality
            L8_2 = L9_2 or L8_2
            if not L9_2 then
            end
          end
        end
        L9_2 = "relic_slot_"
        L10_2 = L6_2.slot
        L9_2 = L9_2 .. L10_2
        L10_2 = L8_2
        L11_2 = "_"
        L12_2 = L7_2
        L13_2 = "_"
        L14_2 = L6_2.id
        L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
        A0_2[L9_2] = L10_2
      end
    end
  end
  L2_2 = A1_2.pet_id
  if L2_2 then
    L2_2 = A1_2.pet_connection_lv
    if L2_2 then
      L2_2 = A1_2.pet_connection_lv
      if 0 < L2_2 then
        L2_2 = A1_2.pet_id
        A0_2.pet_id = L2_2
        L2_2 = A1_2.pet_connection_lv
        A0_2.pet_connection_lv = L2_2
      end
    end
  end
  L2_2 = L7_1.parse_hero_rune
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
  L3_2 = A1_2.paragon
  A0_2.paragon = L3_2
  L3_2 = A1_2.potential
  A0_2.potential = L3_2
  L3_2 = A1_2.resonance_level
  if not L3_2 then
    L3_2 = 0
  end
  A0_2.resonance_level = L3_2
  L3_2 = A1_2.titan_id
  if L3_2 then
    L3_2 = A1_2.titan_connection_lv
    if L3_2 then
      L3_2 = A1_2.titan_id
      if L3_2 ~= 0 then
        L3_2 = A1_2.titan_connection_lv
        if L3_2 ~= 0 then
          L3_2 = A1_2.titan_id
          A0_2.titan_id = L3_2
          L3_2 = A1_2.titan_connection_lv
          A0_2.titan_connection_lv = L3_2
        end
      end
    end
  end
end

L8_1.set_full_fields = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.resonance_effect
  return L1_2
end

L8_1.get_resonance_def = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.resonance_level
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L8_1.get_resonance_level = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_resonance_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if not L3_2 or not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_resonance_level
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 + 1
  L4_2 = L2_1.resonance_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = A0_2.stars
    L6_2 = L4_2.level
    if not (L5_2 < L6_2) then
      goto lbl_26
    end
  end
  L5_2 = false
  L6_2 = L4_2
  do return L5_2, L6_2 end
  ::lbl_26::
  if A1_2 then
    L5_2 = A0_2.root
    if L5_2 then
      L5_2 = A0_2.root
      L5_2 = L5_2.user
      L5_2 = L5_2.resources
      L5_2 = L5_2.relic_socket_coins
      L6_2 = L4_2.catalyst_cost
      if L5_2 < L6_2 then
        L5_2 = false
        L6_2 = L4_2
        return L5_2, L6_2
      end
    end
  end
  L5_2 = true
  L6_2 = L4_2
  return L5_2, L6_2
end

L8_1.can_upgrade_resonance = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.normalize_skin_levels
  L2_2 = A0_2.id
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end

L8_1.get_skins = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L8_1.get_ideal
  L3_2 = A0_2.id
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.level
  A0_2.level = L3_2
  L3_2 = L2_2.rank
  A0_2.rank = L3_2
  L3_2 = ipairs
  L4_2 = L2_2.skills
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = "skill"
    L9_2 = L6_2
    L10_2 = "_level"
    L8_2 = L8_2 .. L9_2 .. L10_2
    A0_2[L8_2] = L7_2
  end
  L3_2 = ipairs
  L4_2 = L2_2.equip
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = "equip"
    L9_2 = L6_2
    L10_2 = "_id"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L7_2.id
    A0_2[L8_2] = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.set_equip_exp
    L10_2 = L6_2
    L12_2 = A0_2
    L11_2 = A0_2.get_equip_max_exp
    L13_2 = L6_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L8_1.upgrade_for_max = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1.max_unit_stars
  if A1_2 > L2_2 then
    A1_2 = L3_1.max_unit_stars
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "try setup much stars"
    L2_2(L3_2)
  end
  A0_2.stars = A1_2
end

L8_1.set_stars = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = L2_1.skins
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
        L14_2 = ", for hero "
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

L8_1.normalize_skin_levels = L10_1

function L10_1(A0_2, A1_2)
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

L8_1.get_slot_skin_level = L10_1

function L10_1(A0_2, A1_2)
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

L8_1.get_skin_level = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.skins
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

L8_1.get_skin_max_level = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.skelet
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L8_1.get_skin_skelet = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L2_2.id = A0_2
  L3_2 = L2_1.team_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L4_2 = L3_2.max_hero_level
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = A1_2
  ::lbl_12::
  L2_2.level = L4_2
  L4_2 = L2_1.hero_levels
  L4_2 = L4_2.by_level
  L5_2 = L2_2.level
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = L4_2.exp
    if L5_2 then
      goto lbl_23
    end
  end
  L5_2 = 0
  ::lbl_23::
  L2_2.exp = L5_2
  L5_2 = L8_1.get_max_rank
  L6_2 = A0_2
  L7_2 = L2_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.rank = L5_2
  L5_2 = L8_1.get_ideal_stars
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L2_2.stars = L5_2
  L5_2 = L8_1.get_ideal_data
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L8_1.normalize_skill_levels
  L7_2 = A0_2
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.skills = L6_2
  L6_2 = L8_1.normalize_equip
  L7_2 = A0_2
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.equip = L6_2
  return L2_2
end

L8_1.get_ideal_bot = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.normalize_rune
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.dump_runes = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L3_1.hero_runes_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = "rune_"
    L7_2 = L5_2
    L6_2 = L6_2 .. L7_2
    L6_2 = A0_2[L6_2]
    if L6_2 and L6_2 ~= 0 then
      L7_2 = L6_1.parse_rune
      L8_2 = L6_2
      L7_2, L8_2 = L7_2(L8_2)
      if L7_2 then
        L9_2 = L2_1.runes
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

L8_1.get_runes = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = "rune_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  A0_2[L2_2] = 0
end

L8_1.drop_rune = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = "rune_"
  L4_2 = A1_2
  L3_2 = L3_2 .. L4_2
  A0_2[L3_2] = A2_2
end

L8_1.apply_rune = L10_1

function L10_1(A0_2)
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

L8_1.get_rune_tree_def = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L3_1.hero_runes_count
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
      L8_2 = L6_1.parse_rune
      L9_2 = L7_2
      L8_2, L9_2 = L8_2(L9_2)
      if L8_2 then
        L10_2 = L2_1.runes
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

L8_1.normalize_rune = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.paragon
  L1_2 = L1_2 + 1
  A0_2.paragon = L1_2
end

L8_1.up_paragon = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.potential
  L1_2 = L1_2 + 1
  A0_2.potential = L1_2
end

L8_1.up_potential = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L8_1.parse_titan_connection
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.titan_id
    if L11_2 == A1_2 then
      L5_2 = true
      L10_2.titan_connection_lv = A2_2
      break
    end
  end
  if not L5_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L4_2
    L8_2 = {}
    L8_2.titan_id = A1_2
    L8_2.titan_connection_lv = A2_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = #L4_2
  L7_2 = L2_1.titans_settings
  L7_2 = L7_2.max_titans_for_unit
  if L6_2 > L7_2 then
    L6_2 = A3_2.throw
    L7_2 = "max titans in patronage"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.save_patronage_data
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
end

L8_1.set_patronage = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L8_1.parse_titan_connection
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.titan_id
    if L9_2 == A1_2 then
      L3_2 = true
      L9_2 = table
      L9_2 = L9_2.remove
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
      break
    end
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.save_patronage_data
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
  end
end

L8_1.clear_patronage = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2
    L12_2 = L9_2.titan_id
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L9_2.titan_connection_lv
    L10_2(L11_2, L12_2)
    L4_2 = L4_2 + 1
  end
  L5_2 = L2_2[1]
  if L5_2 then
    if L4_2 < 2 then
      L5_2 = L2_2[1]
      A0_2.titan_id = L5_2
    else
      L5_2 = table
      L5_2 = L5_2.concat
      L6_2 = L2_2
      L7_2 = ";"
      L5_2 = L5_2(L6_2, L7_2)
      A0_2.titan_id = L5_2
    end
  else
    A0_2.titan_id = 0
  end
  L5_2 = L3_2[1]
  if L5_2 then
    if L4_2 < 2 then
      L5_2 = L3_2[1]
      A0_2.titan_connection_lv = L5_2
    else
      L5_2 = table
      L5_2 = L5_2.concat
      L6_2 = L3_2
      L7_2 = ";"
      L5_2 = L5_2(L6_2, L7_2)
      A0_2.titan_connection_lv = L5_2
    end
  else
    A0_2.titan_connection_lv = 0
  end
end

L8_1.save_patronage_data = L10_1
return L8_1
