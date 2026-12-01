local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = nil
  L3_2 = nil
  L5_2 = A1_2
  L4_2 = A1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_active
    L12_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.get_end_time
      L10_2 = L10_2(L11_2)
      L11_2 = L2_2 or L11_2
      if not L2_2 then
        L11_2 = math
        L11_2 = L11_2.huge
      end
      if L10_2 < L11_2 then
        L2_2 = L10_2
      end
      L11_2 = L9_2.last_started_at
      L12_2 = L3_2 or L12_2
      if not L3_2 then
        L12_2 = math
        L12_2 = L12_2.huge
        L12_2 = -L12_2
      end
      if L11_2 > L12_2 then
        L3_2 = L9_2.last_started_at
      end
    end
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L1_1.get_start_info = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = 0
  L3_2 = nil
  L4_2 = A1_2.exec_time
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_active
    L12_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L2_2 = L2_2 + 1
      L11_2 = L9_2
      L10_2 = L9_2.get_end_time
      L10_2 = L10_2(L11_2)
      L11_2 = L3_2 or L11_2
      if not L3_2 then
        L11_2 = math
        L11_2 = L11_2.huge
      end
      if L10_2 < L11_2 then
        L3_2 = L10_2
      end
    end
  end
  L5_2 = L0_1.settings
  L5_2 = L5_2.short_offer_amount
  if L2_2 >= L5_2 then
    L5_2 = false
    L6_2 = L3_2
    return L5_2, L6_2
  end
  L5_2 = false
  L6_2 = ipairs
  L7_2 = L0_1.short_offers
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.get
    L13_2 = L10_2.offer_name
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.can_start
    L14_2 = A1_2
    L15_2 = L4_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L5_2 = true
      break
    end
  end
  L6_2 = L5_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L1_1.can_start = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L1_1.get = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L0_1.settings
  L2_2 = L2_2.short_offer_donate_period
  L3_2 = A1_2.exec_time
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.server_time
    L3_2 = L3_2(L4_2)
  end
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A1_2.ds
  L6_2 = L6_2.donate
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.last_purchased_at
    L11_2 = L3_2 - L2_2
    if L10_2 > L11_2 then
      L10_2 = L0_1.donate
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = {}
      L14_2 = L10_2.price
      L13_2.price = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.price
    L3_3 = A1_3.price
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L4_2[1]
  return L5_2
end

L1_1.find_max_donate = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.soul_stone_id
  L5_2 = {}
  L6_2 = "hero_packs"
  L7_2 = "type_s"
  L8_2 = "artifact"
  L9_2 = "high_hero_packs"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.root
    L11_2 = L11_2.actions
    L12_2 = L11_2
    L11_2 = L11_2.get
    L13_2 = L10_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L11_2.active
    if L12_2 then
      L12_2 = L11_2.sale_def
      if L12_2 then
        L12_2 = L11_2.sale_def
        L12_2 = L12_2.item_id
        if L12_2 == L4_2 then
          L12_2 = true
          return L12_2
        end
      end
    end
    L12_2 = L3_2.model
    L12_2 = L12_2.actions
    L12_2 = L12_2[L10_2]
    if L12_2 then
      L13_2 = L12_2.was_used_recently
      if L13_2 then
        L14_2 = L12_2
        L13_2 = L12_2.was_used_recently
        L15_2 = A1_2
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L13_2 = true
          return L13_2
        end
      end
    end
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "newbie_offer"
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2.active
  if L7_2 then
    L7_2 = L3_2.model
    L7_2 = L7_2.actions
    L7_2 = L7_2.newbie_offer
    L7_2 = L7_2.unit_id
    if L7_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
end

L1_1.was_hero_used_recently = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L0_1.short_offers
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get
    L11_2 = L8_2.offer_name
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.can_start
    L12_2 = A1_2
    L13_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.last_started_at
    L3_3 = A1_3.last_started_at
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L3_2[1]
  return L4_2
end

L1_1.get_random = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_active
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L1_1.have_active = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_active
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.get_info
      L10_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L1_1.get_active = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "short_offers"
  L7_2 = "offer_products"
  L8_2 = A2_2.args
  L8_2 = L8_2.product_id
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 or L4_2 == 0 then
    L5_2 = A2_2.throw
    L6_2 = "not found offer_id for purchase"
    L5_2(L6_2)
  end
  L5_2 = L0_1.short_offers
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "offer def for purchase not exist"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.get
  L8_2 = L5_2.offer_name
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.do_purchase
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  if L7_2 then
    L8_2 = A1_2.data_storage
    L9_2 = L8_2
    L8_2 = L8_2.set
    L10_2 = "short_offers"
    L11_2 = "offer_products"
    L12_2 = A2_2.args
    L12_2 = L12_2.product_id
    L13_2 = 0
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L1_1.do_purchase = L2_1
return L1_1
