local L0_1, L1_1, L2_1
L0_1 = {}
L1_1 = {}
L0_1._iaps = L1_1
L1_1 = {}
L1_1.WEB_FX = 1
L1_1.default = 2

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L1_1[A2_2]
  if not L3_2 then
    L3_2 = L1_1.default
  end
  A1_2.priority = L3_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L0_1._iaps
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L0_1.add_iap = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L0_1._iaps
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.start
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L0_1.start = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = L0_1._iaps
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.check_payments_available
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L0_1.check_payments_available = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = L0_1._iaps
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.load_all_products
    L6_2(L7_2)
  end
end

L0_1.load_all_products = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.reload_products
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L0_1.reload_products = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_product_info
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      return L7_2
    end
  end
end

L0_1.get_product_info = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_product_id
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      return L7_2
    end
  end
end

L0_1.get_product_id = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = ipairs
  L4_2 = L0_1._iaps
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.on_response
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L0_1.on_response = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = L0_1._iaps
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.restore_payments
    L6_2(L7_2)
  end
end

L0_1.restore_payments = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.product_id
  end
  L5_2 = ipairs
  L6_2 = L0_1._iaps
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2 or L10_2
    if L4_2 then
      L11_2 = L9_2
      L10_2 = L9_2.get_product_def
      L12_2 = L4_2
      L10_2 = L10_2(L11_2, L12_2)
    end
    if L10_2 then
      L12_2 = L9_2
      L11_2 = L9_2.confirm_purchase
      L13_2 = A1_2
      L14_2 = A2_2
      L11_2(L12_2, L13_2, L14_2)
      return
    end
  end
end

L0_1.confirm_purchase = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_transaction_data
    L9_2 = A1_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L10_2 = L8_2
      return L9_2, L10_2
    end
  end
end

L0_1.get_transaction_data = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_product_def
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      return L7_2
    end
  end
end

L0_1.get_product_def = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1._iaps
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_localized_price_loaded
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = true
      return L8_2
    end
  end
  L2_2 = false
  return L2_2
end

L0_1.is_localized_price_loaded = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L0_1._iaps
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_localized_price_loaded
    L10_2 = {}
    L11_2 = A1_2
    L10_2[1] = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.get_localized_price
      L10_2 = A1_2
      return L8_2(L9_2, L10_2)
    else
      L8_2 = L7_2.priority
      L9_2 = L1_1.default
      if L8_2 == L9_2 then
        L9_2 = L7_2
        L8_2 = L7_2.default_localized_price
        L10_2 = A1_2
        L8_2 = L8_2(L9_2, L10_2)
        L2_2 = L8_2
      end
    end
  end
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = string
    L3_2 = L3_2.format
    L4_2 = "$%0.2f"
    L5_2 = A1_2.price
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L0_1.get_localized_price = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L0_1._iaps
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.can_purchase_item
    L13_2 = A1_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L5_2 = L13_2
    L4_2 = L12_2
    L3_2 = L11_2
    if L3_2 then
      L12_2 = L10_2
      L11_2 = L10_2.purchase_item
      L13_2 = A1_2
      L14_2 = A2_2
      return L11_2(L12_2, L13_2, L14_2)
    end
  end
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L6_2, L7_2, L8_2
end

L0_1.purchase_item = L2_1
return L0_1
