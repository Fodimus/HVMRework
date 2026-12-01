local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = "[iap_credits_platform]"
L3_1 = {}
L3_1.active = false

function L4_1()
  local L0_2, L1_2
end

L3_1.init = L4_1
L3_1.sandbox = false
L3_1.type = "CREDIT"
L3_1.platform = "credit"
L3_1.currency = "CREDIT"

function L4_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = log
  L0_2 = L0_2.debug
  L1_2 = L2_1
  L2_2 = L3_1.platform
  L3_2 = "init"
  L0_2(L1_2, L2_2, L3_2)
end

L3_1.init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = require
  L2_2 = "model.defs"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.fb_prices
  L2_2 = L2_2.by_USD
  L3_2 = tostring
  L4_2 = A0_2.price
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = L2_1
    L5_2 = "not found price matrix for:"
    L6_2 = A0_2.price
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = tostring
    L4_2 = L2_2.CREDIT
    L3_2 = L3_2(L4_2)
    if L3_2 and L3_2 ~= "nil" then
      L4_2 = L0_1.format
      L5_2 = {}
      L6_2 = "${currency} #{icon_credits}"
      L7_2 = L1_1.int_to_string
      L8_2 = L3_2
      L7_2 = L7_2(L8_2)
      L5_2.currency = L7_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L6_2 = tonumber
      L7_2 = L3_2
      L6_2 = L6_2(L7_2)
      L7_2 = "CREDIT"
      return L5_2, L6_2, L7_2
    end
  end
  L3_2 = nil
  return L3_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L2_1
  L3_2 = "iap_get_products_info"
  L1_2(L2_2, L3_2)
  L1_2 = require
  L2_2 = "model.defs"
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_2.donate
    L9_2 = L9_2.by_credit_product_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L4_1
      L11_2 = L9_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      if L10_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L3_2
        L15_2 = {}
        L15_2.product_id = L8_2
        L15_2.localized_price = L10_2
        L15_2.price = L11_2
        L15_2.currency_code = L12_2
        L13_2(L14_2, L15_2)
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L2_2
        L15_2 = L8_2
        L13_2(L14_2, L15_2)
      end
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = L3_1.delegate
  if L4_2 then
    L4_2 = L3_1.delegate
    L5_2 = L4_2
    L4_2 = L4_2.on_products_loaded
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = nil
  return L4_2
end

L3_1.load_products = L5_1

function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = log
  L0_2 = L0_2.debug
  L1_2 = L2_1
  L2_2 = "execute_restore_transactions"
  L0_2(L1_2, L2_2)
  L0_2 = require
  L1_2 = "client.context"
  L0_2 = L0_2(L1_2)
  L1_2 = require
  L2_2 = "loader.protocol"
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L0_2.instance
  L3_2 = L3_2.user_id
  L2_2.uid = L3_2
  L4_2 = L0_2
  L3_2 = L0_2.get_platform
  L3_2 = L3_2(L4_2)
  L2_2.platform = L3_2
  L3_2 = L3_1.type
  L2_2.type = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.exec_route
  L5_2 = "restore_transactions"
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end

function L6_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = log
  L0_2 = L0_2.debug
  L1_2 = L2_1
  L2_2 = "restore_payments"
  L0_2(L1_2, L2_2)
  L0_2 = application
  L0_2 = L0_2.thread
  L1_2 = L0_2
  L0_2 = L0_2.AddThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = L5_1
    L0_3, L1_3 = L0_3()
    if L0_3 then
      L2_3 = L0_3.result
      if L2_3 then
        L2_3 = L0_3.result
        if L2_3 ~= "error" then
          L2_3 = log
          L2_3 = L2_3.info
          L3_3 = L2_1
          L4_3 = "restore_payments:"
          L5_3 = L0_3.result
          L2_3(L3_3, L4_3, L5_3)
          L2_3 = ipairs
          L3_3 = L0_3.transactions
          L2_3, L3_3, L4_3 = L2_3(L3_3)
          for L5_3, L6_3 in L2_3, L3_3, L4_3 do
            if L6_3 then
              L7_3 = L6_3.product_id
              if L7_3 then
                L7_3 = L6_3.product_id
                if L7_3 ~= "" then
                  L7_3 = L3_1.delegate
                  if L7_3 then
                    L7_3 = L3_1.delegate
                    L8_3 = L7_3
                    L7_3 = L7_3.on_restored_payment
                    L9_3 = L6_3
                    L7_3(L8_3, L9_3)
                  end
                end
              end
            end
          end
          L2_3 = L0_3.balance
          if L2_3 then
            L2_3 = tonumber
            L3_3 = L0_3.balance
            L2_3 = L2_3(L3_3)
            L3_1.balance = L2_3
          end
      end
    end
    else
      L2_3 = log
      L2_3 = L2_3.error
      L3_3 = L2_1
      L4_3 = "failed restore payments:"
      if L0_3 then
        L5_3 = L0_3.error
        if L5_3 then
          goto lbl_56
        end
      end
      L5_3 = L1_3
      ::lbl_56::
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L0_2(L1_2, L2_2)
end

L3_1.restore_payments = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = L2_1
  L3_2 = "purchase_product"
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = require
  L2_2 = "client.context"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "model.defs"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "loader.protocol"
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.donate
  L4_2 = L4_2.by_credit_product_id
  L4_2 = L4_2[A0_2]
  if not L4_2 then
    L5_2 = false
    L6_2 = "invalid_product"
    return L5_2, L6_2
  end
  L5_2 = L4_1
  L6_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2)
  if not L6_2 then
    L7_2 = false
    L8_2 = "invalid_product"
    return L7_2, L8_2
  end
  L7_2 = {}
  L8_2 = L1_2.instance
  L8_2 = L8_2.user_id
  L7_2.uid = L8_2
  L9_2 = L1_2
  L8_2 = L1_2.get_platform
  L8_2 = L8_2(L9_2)
  L7_2.platform = L8_2
  L8_2 = L3_1.type
  L7_2.type = L8_2
  L7_2.product_id = A0_2
  L8_2 = L3_1.balance
  if L8_2 then
    L8_2 = L3_1.balance
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    if not (L8_2 < L9_2) then
      goto lbl_54
    end
  end
  L8_2 = false
  L9_2 = "iap.credits.not_enough"
  do return L8_2, L9_2 end
  ::lbl_54::
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = application
    L0_3 = L0_3.thread
    L1_3 = L0_3
    L0_3 = L0_3.AddThread
    
    function L2_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4
      L0_4 = L3_2
      L1_4 = L0_4
      L0_4 = L0_4.exec_route
      L2_4 = "purchase"
      L3_4 = L7_2
      L0_4, L1_4 = L0_4(L1_4, L2_4, L3_4)
      if L0_4 then
        L2_4 = L0_4.balance
        if L2_4 then
          L2_4 = tonumber
          L3_4 = L0_4.balance
          L2_4 = L2_4(L3_4)
          L3_1.balance = L2_4
        end
      end
      if L0_4 then
        L2_4 = L0_4.result
        if L2_4 then
          L2_4 = L0_4.result
          if L2_4 == "ok" then
            L2_4 = L3_1.delegate
            L3_4 = L2_4
            L2_4 = L2_4.on_product_purchased
            L4_4 = A0_2
            L5_4 = "purchased"
            L6_4 = L0_4.transaction
            L2_4(L3_4, L4_4, L5_4, L6_4)
        end
      end
      else
        if L0_4 then
          L2_4 = L0_4.result
          if L2_4 then
            L2_4 = L3_1.delegate
            L3_4 = L2_4
            L2_4 = L2_4.on_product_purchased
            L4_4 = A0_2
            L5_4 = L0_4.result
            L6_4 = nil
            L2_4(L3_4, L4_4, L5_4, L6_4)
        end
        else
          L2_4 = L3_1.delegate
          L3_4 = L2_4
          L2_4 = L2_4.on_product_purchased
          L4_4 = A0_2
          L5_4 = "failed"
          L6_4 = nil
          L2_4(L3_4, L4_4, L5_4, L6_4)
        end
      end
    end
    
    L0_3(L1_3, L2_3)
  end
  
  L9_2 = L8_2
  L9_2()
  L9_2 = true
  L10_2 = "pending"
  return L9_2, L10_2
end

L3_1.purchase_product = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L3_1.confirm_purchase = L6_1
return L3_1
