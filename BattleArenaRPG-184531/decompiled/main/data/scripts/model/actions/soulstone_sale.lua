local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.actions.base"
L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
L3_1.name = "soulstone_sale"
L4_1 = {}
L5_1 = 699
L6_1 = 693
L7_1 = 674
L8_1 = 669
L9_1 = 666
L10_1 = 665
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1
L4_1[4] = L8_1
L4_1[5] = L9_1
L4_1[6] = L10_1
L3_1.eterna_heroes = L4_1
L4_1 = 86400
L5_1 = 180 * L4_1
L6_1 = 9
L7_1 = 10

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2[1]
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.price_from
    if A0_2 >= L8_2 then
      L8_2 = L7_2.price_to
      if A0_2 < L8_2 then
        return L7_2
      end
    end
    L8_2 = L7_2.price_from
    if A0_2 >= L8_2 then
      L2_2 = L7_2
    end
  end
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L10_2 = A0_2.id
    if L9_2 == L10_2 then
      L3_2 = L7_2
      break
    end
  end
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 1
  L6_2 = L3_2 - A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = A2_2[L4_2]
  return L4_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.last_purchased_at
    if 0 < L9_2 and A1_2 >= L9_2 then
      L10_2 = math
      L10_2 = L10_2.max
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L3_2 = L10_2
      L10_2 = L5_1
      L10_2 = A1_2 - L10_2
      if L9_2 >= L10_2 then
        L10_2 = #L2_2
        L10_2 = L10_2 + 1
        L11_2 = L8_2.def
        L11_2 = L11_2.price
        L2_2[L10_2] = L11_2
      end
    end
  end
  L4_2 = {}
  L5_2 = 1
  L6_2 = L6_1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = #L4_2
    L9_2 = L9_2 + 1
    L10_2 = L1_1.soulstone_sale_tiers
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
    L4_2[L9_2] = L10_2
  end
  L5_2 = #L2_2
  if L5_2 == 0 then
    L5_2 = L4_2[1]
    L5_2 = L5_2.id
    return L5_2
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L2_2
  
  function L7_2(A0_3, A1_3)
    local L2_3
    L2_3 = A1_3 < A0_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L5_2[L11_2]
    if not L12_2 then
      L12_2 = #L6_2
      L12_2 = L12_2 + 1
      L6_2[L12_2] = L11_2
    end
    L12_2 = L5_2[L11_2]
    if not L12_2 then
      L12_2 = 0
    end
    L12_2 = L12_2 + 1
    L5_2[L11_2] = L12_2
  end
  L7_2 = nil
  L8_2 = 1
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = 4
  L11_2 = #L6_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L6_2[L11_2]
    L12_2 = L5_2[L12_2]
    if 2 <= L12_2 then
      L7_2 = L6_2[L11_2]
      break
    end
  end
  L8_2 = L8_1
  L9_2 = L7_2 or L9_2
  if not L7_2 then
    L9_2 = L6_2[2]
    if not L9_2 then
      L9_2 = L6_2[1]
    end
  end
  L10_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A1_2 - L3_2
  L10_2 = L4_1
  L10_2 = 60 * L10_2
  if L9_2 > L10_2 then
    L10_2 = L9_1
    L11_2 = L8_2
    L12_2 = 2
    L13_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L8_2 = L10_2
  else
    L10_2 = L4_1
    L10_2 = 21 * L10_2
    if L9_2 > L10_2 then
      L10_2 = L9_1
      L11_2 = L8_2
      L12_2 = 1
      L13_2 = L4_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L8_2 = L10_2
    end
  end
  L10_2 = L8_2.id
  return L10_2
end

L3_1.calculate_access_tier_id = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L2_2.level
  if L3_2 < L4_2 then
    L3_2 = {}
    L4_2 = A0_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.active = false
    return L3_2
  end
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = A1_2
  L6_2 = A0_2.name
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = A0_2.name
    L5_2.name = L6_2
    L5_2.def = L2_2
    L6_2 = A0_2.started_at
    L7_2 = L4_2.from
    L6_2 = L6_2 == L7_2
    L5_2.active = L6_2
    L6_2 = A0_2.started_at
    L7_2 = L4_2.from
    L6_2 = L6_2 ~= L7_2
    L5_2.need_start = L6_2
    L5_2.current_season = L4_2
    L6_2 = L4_2.from
    L5_2.start_at = L6_2
    L6_2 = L4_2.to
    L5_2.end_at = L6_2
    return L5_2
  end
  L5_2 = {}
  L6_2 = A0_2.name
  L5_2.name = L6_2
  L5_2.def = L2_2
  L5_2.active = false
  L7_2 = A0_2
  L6_2 = A0_2.get_next_start
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.start_at = L6_2
  return L5_2
end

L3_1.get_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L1_1.soulstone_sale_seasons
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.from
    if A1_2 < L8_2 then
      if L2_2 then
        L8_2 = L7_2.from
        if not (L2_2 > L8_2) then
          goto lbl_16
        end
      end
      L2_2 = L7_2.from
    end
    ::lbl_16::
  end
  return L2_2
end

L3_1.get_next_start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.need_start
  L4_2 = L2_2.start_at
  return L3_2, L4_2
end

L3_1.need_start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.active
  return L2_2
end

L3_1.is_active = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.need_start
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "soulstone_sale action not need start"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.calculate_access_tier_id
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.purchases = 0
  L5_2 = L3_2.start_at
  A0_2.started_at = L5_2
  A0_2.tier_id = L4_2
end

L3_1.start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.class_type
  L3_2 = L2_1.unit_class_type
  L3_2 = L3_2.legend
  if L2_2 == L3_2 then
    L3_2 = "legend"
    L4_2 = L2_2
    return L3_2, L4_2
  else
    L3_2 = L2_1.unit_class_type
    L3_2 = L3_2.unic
    if L2_2 == L3_2 then
      L3_2 = "unic"
      L4_2 = L2_2
      return L3_2, L4_2
    end
  end
  L3_2 = "normal"
  L4_2 = L2_1.unit_class_type
  L4_2 = L4_2.common
  return L3_2, L4_2
end

L3_1.get_hero_class = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L5_2 = L4_2.unit_type
    L6_2 = L2_1.unit_type
    L6_2 = L6_2.hero
    if L5_2 == L6_2 then
      goto lbl_21
    end
  end
  L5_2 = false
  do return L5_2 end
  ::lbl_21::
  L5_2 = A0_2.root
  L5_2 = L5_2.heroes
  L5_2 = L5_2[A1_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_unlocked
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = false
    return L6_2
  end
  L7_2 = L5_2
  L6_2 = L5_2.get_stones_for_evolve
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2.root
    L7_2 = L7_2.inventory
    L8_2 = L7_2
    L7_2 = L7_2.get_hero_stones
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if not (L6_2 <= L7_2) then
      goto lbl_43
    end
  end
  L7_2 = false
  do return L7_2 end
  ::lbl_43::
  L7_2 = L3_2.current_season
  L9_2 = A0_2
  L8_2 = A0_2.get_hero_class
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2[L8_2]
  if L9_2 then
    L9_2 = L0_1.is_element_in_table
    L10_2 = L7_2.excluded_heroes
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      goto lbl_58
    end
  end
  L9_2 = false
  do return L9_2 end
  ::lbl_58::
  L10_2 = A0_2
  L9_2 = A0_2.get_purchases
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2[A1_2]
  if not L9_2 then
    L9_2 = 0
  end
  L10_2 = L7_2.purchase_limit
  L9_2 = L9_2 < L10_2
  return L9_2
end

L3_1.can_buy_hero = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.tier_id
  L4_2 = A0_2
  L3_2 = A0_2.is_eterna_hero
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L6_1
    L2_2 = L2_2 + L3_2
  end
  L3_2 = L1_1.soulstone_sale_tiers
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.donate
  return L3_2
end

L3_1.get_donate_def = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = A0_2.started_at
  end
  L7_2 = A0_2.name
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if not A3_2 then
    A3_2 = A0_2.tier_id
  end
  L6_2 = L1_1.units
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A1_2]
  L8_2 = A0_2
  L7_2 = A0_2.get_hero_class
  L9_2 = A1_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L0_1.ifind
  L10_2 = L5_2.rewards
  L10_2 = L10_2.list
  
  function L11_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.hero_type
    L2_3 = L8_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = L10_2.rewards
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.type
    L18_2 = L2_1.reward_type
    L18_2 = L18_2.item
    if L17_2 == L18_2 then
      L17_2 = L16_2.id
      if L17_2 then
        L17_2 = L16_2.id
        if L17_2 ~= 0 then
          goto lbl_44
        end
      end
      L17_2 = L0_1.copy_table
      L18_2 = L16_2
      L17_2 = L17_2(L18_2)
      L16_2 = L17_2
      L17_2 = L6_2.soul_stone_id
      L16_2.id = L17_2
    end
    ::lbl_44::
    L17_2 = #L11_2
    L17_2 = L17_2 + 1
    L11_2[L17_2] = L16_2
  end
  return L11_2
end

L3_1.get_rewards = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.can_buy_hero
  L6_2 = A1_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_eterna_hero
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_pending_heroes
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L5_2
  L8_2 = 1
  L9_2 = A1_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = #L5_2
  L7_2 = L7_1
  if L6_2 > L7_2 then
    L6_2 = table
    L6_2 = L6_2.remove
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_pending_heroes
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = true
  return L6_2
end

L3_1.set_pack = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = L1_1.soulstone_sale_tiers
  L4_2 = L4_2.by_donate_id
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.id
  L5_2 = L6_1
  L5_2 = L4_2 > L5_2
  L7_2 = A0_2
  L6_2 = A0_2.get_pending_heroes
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = table
  L7_2 = L7_2.remove
  L8_2 = L6_2
  L9_2 = 1
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = A2_2.throw
    L9_2 = "soulstone_sale hero not available"
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.set_pending_heroes
  L10_2 = L5_2
  L11_2 = L6_2
  L8_2(L9_2, L10_2, L11_2)
  if L5_2 then
    L8_2 = L6_1
    L4_2 = L4_2 - L8_2
  end
  L8_2 = L1_1
  L9_2 = L8_2
  L8_2 = L8_2.get_event_season
  L10_2 = A3_2
  L11_2 = A0_2.name
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
  if L9_2 then
    L10_2 = L9_2.from
    if L10_2 then
      goto lbl_44
    end
  end
  L10_2 = A0_2.started_at
  ::lbl_44::
  L11_2 = ipairs
  L13_2 = A0_2
  L12_2 = A0_2.get_rewards
  L14_2 = L7_2
  L15_2 = L10_2
  L16_2 = L4_2
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A2_2.rewards
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
  L12_2 = A0_2
  L11_2 = A0_2.get_purchases
  L11_2 = L11_2(L12_2)
  L12_2 = L11_2[L7_2]
  if not L12_2 then
    L12_2 = 0
  end
  L12_2 = L12_2 + 1
  L11_2[L7_2] = L12_2
  L13_2 = {}
  L14_2 = L0_1.sorted_pairs
  L15_2 = L11_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = #L13_2
    L19_2 = L19_2 + 1
    L20_2 = L17_2
    L21_2 = ":"
    L22_2 = L18_2
    L20_2 = L20_2 .. L21_2 .. L22_2
    L13_2[L19_2] = L20_2
  end
  L14_2 = table
  L14_2 = L14_2.concat
  L15_2 = L13_2
  L16_2 = ";"
  L14_2 = L14_2(L15_2, L16_2)
  A0_2.purchases = L14_2
  L15_2 = A2_2
  L14_2 = A2_2.emmit_stat_event
  L16_2 = "soulstone_sale_purchase"
  L17_2 = {}
  L17_2.mechanics = "soulstone_sale"
  L17_2.k1 = L4_2
  L19_2 = A0_2
  L18_2 = A0_2.get_hero_class
  L20_2 = L7_2
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.k2 = L18_2
  L17_2.k3 = L7_2
  L17_2.count = L12_2
  L14_2(L15_2, L16_2, L17_2)
end

L3_1.do_purchase = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.purchases
  L3_2 = L3_2(L4_2)
  L4_2 = "(%d+):(%d+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L1_2[L7_2] = L8_2
  end
  return L1_2
end

L3_1.get_purchases = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.is_element_in_table
  L3_2 = A0_2.eterna_heroes
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.is_eterna_hero = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  if A1_2 then
    L3_2 = A0_2.pending_eterna_heroes
    if L3_2 then
      goto lbl_8
    end
  end
  L3_2 = A0_2.pending_heroes
  ::lbl_8::
  if L3_2 ~= 0 then
    L4_2 = tostring
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.gmatch
    L6_2 = "%d+"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = #L2_2
      L8_2 = L8_2 + 1
      L9_2 = tonumber
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L2_2[L8_2] = L9_2
    end
  end
  return L2_2
end

L3_1.get_pending_heroes = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = #A2_2
  if 0 < L3_2 then
    L3_2 = table
    L3_2 = L3_2.concat
    L4_2 = A2_2
    L5_2 = ";"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = 0
  ::lbl_12::
  if A1_2 then
    A0_2.pending_eterna_heroes = L3_2
  else
    A0_2.pending_heroes = L3_2
  end
end

L3_1.set_pending_heroes = L10_1
return L3_1
