local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = {}
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L0_1.sandbox = true
L2_1 = application
L2_1 = L2_1.app
L3_1 = L2_1
L2_1 = L2_1.IsProdBuild
L2_1 = L2_1(L3_1)
if L2_1 then
  L0_1.sandbox = false
else
  L2_1 = application
  L2_1 = L2_1.app
  L3_1 = L2_1
  L2_1 = L2_1.IsAlphaBuild
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L0_1.sandbox = false
  end
end
L0_1.type = "WEB_YANDEX"
L0_1.platform = "yandex"
L0_1._wait_purchase = nil
L2_1 = {}
L0_1._load_products = L2_1
L0_1._load_products_timeout = 1
L2_1 = 32
L3_1 = "[iap]"

function L4_1()
  local L0_2, L1_2
end

L0_1.init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L3_1
  L3_2 = "iap_get_products_info"
  L4_2 = L1_1.tostring
  L5_2 = A0_2
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L0_1._yandex_products
  if not L1_2 then
    L1_2 = table
    L1_2 = L1_2.insert
    L2_2 = L0_1._load_products
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.CallExtension
    L3_2 = "iap_get_products"
    L4_2 = "all"
    L1_2(L2_2, L3_2, L4_2)
  else
    L1_2 = L0_1.report_products
    L2_2 = A0_2
    L1_2(L2_2)
  end
  L1_2 = nil
  return L1_2
end

L0_1.load_products = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
    L9_2 = L9_2.by_yandex_product_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = string
      L10_2 = L10_2.match
      L11_2 = L8_2
      L12_2 = ".+#(.+)"
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L10_2 = L8_2
      end
      L11_2 = L0_1._yandex_products
      L11_2 = L11_2[L10_2]
      if not L11_2 then
        L12_2 = log
        L12_2 = L12_2.warning
        L13_2 = L3_1
        L14_2 = "not found yandex product:"
        L15_2 = L10_2
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L2_2
        L14_2 = L8_2
        L12_2(L13_2, L14_2)
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L3_2
        L14_2 = {}
        L14_2.product_id = L8_2
        L15_2 = L11_2.price
        L14_2.localized_price = L15_2
        L15_2 = tonumber
        L16_2 = L11_2.value
        L15_2 = L15_2(L16_2)
        L14_2.price = L15_2
        L14_2.currency_code = "YAN"
        L12_2(L13_2, L14_2)
      end
    else
      L10_2 = log
      L10_2 = L10_2.error
      L11_2 = L3_1
      L12_2 = "not found product def for:"
      L13_2 = L8_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = L0_1.delegate
  if L4_2 then
    L4_2 = L0_1.delegate
    L5_2 = L4_2
    L4_2 = L4_2.on_products_loaded
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L0_1.report_products = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = json
  L1_2 = L1_2.decode
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_2.status
  if L2_2 then
    L2_2 = L1_2.status
    if L2_2 == "success" then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = L3_1
      L4_2 = "yandex catalog:"
      L5_2 = A0_2
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = {}
      L0_1._yandex_products = L2_2
      L2_2 = ipairs
      L3_2 = L1_2.products
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L0_1._yandex_products
        L8_2 = L6_2.id
        L7_2[L8_2] = L6_2
      end
      L2_2 = L0_1._load_products
      L3_2 = {}
      L0_1._load_products = L3_2
      L3_2 = ipairs
      L4_2 = L2_2
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L0_1.report_products
        L9_2 = L7_2
        L8_2(L9_2)
      end
  end
  else
    L2_2 = L1_2.status
    if L2_2 then
      L2_2 = L1_2.status
      if L2_2 == "failed" then
        L2_2 = L0_1._load_products_timeout
        L3_2 = L2_1
        if L2_2 >= L3_2 then
          L2_2 = log
          L2_2 = L2_2.error
          L3_2 = L3_1
          L4_2 = "load yandex products failed, report all invalid"
          L5_2 = L1_1.tostring
          L6_2 = L1_2.error
          L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
          L2_2 = application
          L2_2 = L2_2.stat
          L3_2 = L2_2
          L2_2 = L2_2.report_error
          L4_2 = "failed load yandex products"
          L5_2 = "IAP"
          L6_2 = {}
          L7_2 = {}
          L8_2 = "iap"
          L9_2 = 0
          L10_2 = "on_iap_get_products_response"
          L7_2[1] = L8_2
          L7_2[2] = L9_2
          L7_2[3] = L10_2
          L6_2[1] = L7_2
          L2_2(L3_2, L4_2, L5_2, L6_2)
          L2_2 = {}
          L0_1._yandex_products = L2_2
          L2_2 = L0_1._load_products
          L3_2 = {}
          L0_1._load_products = L3_2
          L3_2 = ipairs
          L4_2 = L2_2
          L3_2, L4_2, L5_2 = L3_2(L4_2)
          for L6_2, L7_2 in L3_2, L4_2, L5_2 do
            L8_2 = L0_1.report_products
            L9_2 = L7_2
            L8_2(L9_2)
          end
          L0_1._load_products_timeout = 1
          L0_1._yandex_products = nil
        else
          L2_2 = L0_1._load_products_timeout
          L2_2 = L2_2 * 2
          L0_1._load_products_timeout = L2_2
          L2_2 = log
          L2_2 = L2_2.warning
          L3_2 = L3_1
          L4_2 = "load yandex products failed, try again after"
          L5_2 = L0_1._load_products_timeout
          L2_2(L3_2, L4_2, L5_2)
          L2_2 = application
          L2_2 = L2_2.thread
          L3_2 = L2_2
          L2_2 = L2_2.AddThread
          
          function L4_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = coroutine
            L0_3 = L0_3.yield
            L1_3 = L0_1._load_products_timeout
            L0_3(L1_3)
            L0_3 = application
            L0_3 = L0_3.app
            L1_3 = L0_3
            L0_3 = L0_3.CallExtension
            L2_3 = "iap_get_products"
            L3_3 = "all"
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
end

L0_1.on_iap_get_products_response = L4_1

function L4_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = application
  L0_2 = L0_2.app
  L1_2 = L0_2
  L0_2 = L0_2.CallExtension
  L2_2 = "iap_restore_payments"
  L3_2 = ""
  L0_2(L1_2, L2_2, L3_2)
end

L0_1.restore_payments = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[iap]"
  L3_2 = "on_iap_restore_payments_response"
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = json
  L1_2 = L1_2.decode
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.product_id
    if L2_2 then
      L2_2 = L1_2.product_id
      if L2_2 ~= "" then
        L2_2 = L0_1.delegate
        if L2_2 then
          L2_2 = L0_1.delegate
          L3_2 = L2_2
          L2_2 = L2_2.on_restored_payment
          L4_2 = L1_2
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
end

L0_1.on_iap_restore_payments_response = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = require
  L2_2 = "platform.social"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.is_auth
  L2_2 = L2_2()
  if not L2_2 then
    L3_2 = application
    L3_2 = L3_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L1_2.login
      L1_3 = true
      L0_3(L1_3)
      L0_3 = L1_1.pause
      L1_3 = 0.1
      L0_3(L1_3)
      L0_3 = L0_1.delegate
      L1_3 = L0_3
      L0_3 = L0_3.on_product_purchased
      L2_3 = A0_2
      L3_3 = "canceled"
      L4_3 = nil
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    
    L3_2(L4_2, L5_2)
    L3_2 = "pending"
    return L3_2
  end
  L3_2 = require
  L4_2 = "model.defs"
  L3_2 = L3_2(L4_2)
  L4_2 = assert
  L5_2 = L3_2.donate
  L5_2 = L5_2.by_yandex_product_id
  L5_2 = L5_2[A0_2]
  L6_2 = "unknown yandex product "
  L7_2 = A0_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = string
  L5_2 = L5_2.match
  L6_2 = A0_2
  L7_2 = ".+#(.+)"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = {}
  L7_2.product_id = A0_2
  L8_2 = user_id
  L7_2.user_id = L8_2
  L7_2.yandex_product_id = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = application
  L7_2 = L7_2.app
  L8_2 = L7_2
  L7_2 = L7_2.CallExtension
  L9_2 = "game_stopped"
  L7_2(L8_2, L9_2)
  L7_2 = application
  L7_2 = L7_2.app
  L8_2 = L7_2
  L7_2 = L7_2.CallExtension
  L9_2 = "iap_purchase"
  L10_2 = L6_2
  return L7_2(L8_2, L9_2, L10_2)
end

L0_1.purchase_product = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[iap]"
  L3_2 = "on_iap_purchase_response"
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = json
  L1_2 = L1_2.decode
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.product_id
    if L2_2 then
      L2_2 = L1_2.product_id
      if L2_2 ~= "" then
        L2_2 = L0_1.delegate
        if L2_2 then
          L2_2 = L1_2.state
          if L2_2 == "purchased" then
            L2_2 = L0_1.delegate
            L3_2 = L2_2
            L2_2 = L2_2.on_product_purchased
            L4_2 = L1_2.product_id
            L5_2 = L1_2.state
            L6_2 = L1_2.transaction
            L2_2(L3_2, L4_2, L5_2, L6_2)
          else
            L2_2 = log
            L2_2 = L2_2.error
            L3_2 = L3_1
            L4_2 = "payment failure state:"
            L5_2 = L1_2.state
            L2_2(L3_2, L4_2, L5_2)
            L2_2 = L0_1.delegate
            L3_2 = L2_2
            L2_2 = L2_2.on_product_purchased
            L4_2 = L1_2.product_id
            L5_2 = "canceled"
            L6_2 = nil
            L2_2(L3_2, L4_2, L5_2, L6_2)
          end
        end
      end
    end
  end
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.CallExtension
  L4_2 = "game_started"
  L2_2(L3_2, L4_2)
end

L0_1.on_iap_purchase_response = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[iap]"
  L3_2 = "confirm_purchase"
  L4_2 = A0_2.product_id
  L5_2 = A0_2.id
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.CallExtension
  L3_2 = "iap_confirm_transaction"
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = A0_2
  L4_2, L5_2 = L4_2(L5_2)
  return L1_2(L2_2, L3_2, L4_2, L5_2)
end

L0_1.confirm_purchase = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[iap]"
  L3_2 = "on_iap_confirm_transaction_response"
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = json
  L1_2 = L1_2.decode
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_2.result
  if L2_2 then
    L2_2 = L1_2.result
    L2_2 = L2_2.success
    if not L2_2 then
      L2_2 = application
      L2_2 = L2_2.stat
      L3_2 = L2_2
      L2_2 = L2_2.report_error
      L4_2 = L1_2.result
      L4_2 = L4_2.message
      if not L4_2 then
        L4_2 = "unknown"
      end
      L5_2 = "IAP confirm transaction failed"
      L6_2 = {}
      L7_2 = {}
      L8_2 = "iap"
      L9_2 = 0
      L10_2 = "on_iap_confirm_transaction_response"
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L7_2[3] = L10_2
      L6_2[1] = L7_2
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
end

L0_1.on_iap_confirm_transaction_response = L4_1
return L0_1
