local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.hero"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L5_1 = L5_1()
L5_1.name = "upgrade_new_hero"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.can_start
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L3_1.is_premium
    L4_2 = A2_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = L3_1.is_drop_unlocked
      L4_2 = A2_2
      L5_2 = A1_2.exec_time
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = A0_2.info
        L3_2.hero_id = A2_2
      end
    end
  end
end

L5_1.on_hero_accepted = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.info
  L1_2 = L1_2.hero_id
  L2_2 = tonumber
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "["
    L4_2 = A0_2.name
    L5_2 = "]"
    L6_2 = "not found hero_id"
    L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
    L2_2(L3_2)
    L2_2 = nil
    return L2_2
  end
  return L1_2
end

L5_1.get_hero_id = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_hero_id
    L2_2 = L2_2(L3_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = L0_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.soul_stone_id
  L4_2 = A0_2.root
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_items_count
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L0_1.upgrade_new_hero
  L6_2 = L6_2.by_name_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.soul_stone_limit
    if L4_2 < L10_2 then
      return L9_2
    end
  end
end

L5_1.get_def = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = {}
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = ipairs
  L4_2 = L1_2.params
  L4_2 = L4_2.by_level_from_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.level_from
    if L2_2 >= L8_2 then
      L8_2 = L1_2.params
      L8_2 = L8_2.by_level_from_sorted
      L9_2 = L6_2 + 1
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L9_2 = L8_2.level_from
        if not (L2_2 < L9_2) then
          goto lbl_29
        end
      end
      return L7_2
    end
    ::lbl_29::
  end
end

L5_1.get_params = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_params
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = L1_2.stars
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_1.max_unit_stars
  return L2_2(L3_2, L4_2)
end

L5_1.get_reward_stars = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_params
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.donate_def
  return L2_2
end

L5_1.get_donate_def = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.upgrade_new_hero_start_level
  L2_2 = L1_2 >= L2_2
  return L2_2
end

L5_1.can_start = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.get_hero_id
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "not found hero_id"
    L5_2(L6_2)
    return
  end
  L5_2 = L4_1.check_hero_exist
  L6_2 = A1_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_reward_stars
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.heroes
  L6_2 = L6_2[L4_2]
  L7_2 = A1_2.data_storage
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "heroes"
  L10_2 = L4_2
  L11_2 = "stars"
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = L2_1.max_unit_stars
  if L7_2 >= L8_2 then
    L8_2 = log
    L8_2 = L8_2.error
    L9_2 = "hero have max evolution"
    L8_2(L9_2)
  end
  L9_2 = L6_2
  L8_2 = L6_2.set_stars
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L9_2 = L6_2
  L8_2 = L6_2.upgrade_for_max
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.reset
  L8_2(L9_2)
end

L5_1.do_purchase = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.hero_id = 0
end

L5_1.reset = L6_1
return L5_1
