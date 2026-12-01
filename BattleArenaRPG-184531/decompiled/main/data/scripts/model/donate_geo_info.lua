local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = 86400
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2
  A0_2.context = A1_2
  A0_2.enabled = nil
  L2_2 = {}
  A0_2.disabled = L2_2
  L2_2 = {}
  A0_2.all = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.context
  L2_2 = L2_2.model
  L2_2 = L2_2.donate
  L2_2 = L2_2[A1_2]
  return L2_2
end

L4_1.get_donate = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.all
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_donate
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2 = L6_2.last_purchased_at
    if 0 < L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L4_1.any_purchased = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = A0_2.all
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_donate
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.last_purchased_at
    if 0 < L8_2 then
      L8_2 = L7_2.last_purchased_at
      if A1_2 >= L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.get_period
        L8_2 = L8_2(L9_2)
        L9_2 = L7_2.last_purchased_at
        L9_2 = A1_2 - L9_2
        if L8_2 > L9_2 then
          L10_2 = L6_2
          L11_2 = math
          L11_2 = L11_2.ceil
          L12_2 = L8_2 - L9_2
          L13_2 = L3_1
          L12_2 = L12_2 / L13_2
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          return L10_2, L11_2, L12_2, L13_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_active_subscription = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = nil
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A0_2.all
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_donate
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2.last_purchased_at
    if L3_2 < L10_2 then
      L10_2 = L9_2.last_purchased_at
      if A1_2 >= L10_2 then
        L3_2 = L9_2.last_purchased_at
        L2_2 = L8_2
      end
    end
  end
  return L2_2
end

L4_1.get_last_purchased_donate = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.all
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_donate
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.last_purchased_at
    if L1_2 < L8_2 then
      L1_2 = L7_2.last_purchased_at
    end
  end
  return L1_2
end

L4_1.get_last_purchased_at = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2.context
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_init_time
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.start_date
  L6_2 = A1_2.end_date
  if not L6_2 then
    L6_2 = 0
  end
  if L4_2 < L5_2 then
    L7_2 = false
    return L7_2
  end
  if 0 < L6_2 and L4_2 > L6_2 then
    L7_2 = false
    return L7_2
  end
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = ipairs
    L3_3 = A0_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      if L6_3 == A1_3 then
        L7_3 = true
        return L7_3
      end
    end
    L2_3 = false
    return L2_3
  end
  
  L8_2 = A1_2.platforms
  L9_2 = A1_2.regions
  if L8_2 then
    L10_2 = L8_2[1]
    if L10_2 ~= "any" then
      L10_2 = L7_2
      L11_2 = L8_2
      L12_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2)
    end
    if L10_2 and L9_2 then
      L10_2 = L9_2[1]
      if L10_2 ~= "any" then
        L10_2 = L7_2
        L11_2 = L9_2
        L12_2 = A3_2
        L10_2 = L10_2(L11_2, L12_2)
        if not L10_2 then
          goto lbl_48
        end
      end
      L10_2 = true
      return L10_2
    end
  end
  ::lbl_48::
  L10_2 = false
  return L10_2
end

L4_1.check_constraints = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2
  L5_2 = L1_1.donate_geo
  L5_2 = L5_2.by_new_product_id
  L5_2 = L5_2[A1_2]
  if L5_2 then
    L6_2 = L5_2[1]
    L4_2 = L6_2.product_id
  end
  L6_2 = L1_1.donate_geo
  L6_2 = L6_2.by_product_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = A0_2.enabled
      if not L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.check_constraints
        L14_2 = L11_2
        L15_2 = A2_2
        L16_2 = A3_2
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        if L12_2 then
          L12_2 = L11_2.new_product_id
          A0_2.enabled = L12_2
      end
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2.disabled
        L14_2 = L11_2.new_product_id
        L12_2(L13_2, L14_2)
      end
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.all
      L14_2 = L11_2.new_product_id
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = A0_2.enabled
  if L7_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.disabled
    L9_2 = L4_2
    L7_2(L8_2, L9_2)
  else
    A0_2.enabled = L4_2
  end
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = A0_2.all
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
end

L4_1.update = L5_1
return L4_1
