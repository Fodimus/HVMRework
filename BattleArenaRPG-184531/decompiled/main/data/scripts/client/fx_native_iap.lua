local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = {}
L2_1.type = "WEB_FX"
L2_1.platform = "fx_native"
L2_1.product_platform = "fx"
L2_1.appsflyer_log_event = true
L2_1._wait_purchase = nil
L3_1 = {}
L2_1._load_products = L3_1
L3_1 = "[fx_native_iap]"
L4_1 = "RU"
L5_1 = 2
L6_1 = 5
L7_1 = 60
L8_1 = {}
L9_1 = "/Store/Return"
L10_1 = "nxbattle://"
L8_1[1] = L9_1
L8_1[2] = L10_1
L2_1.sandbox = true
L9_1 = application
L9_1 = L9_1.app
L10_1 = L9_1
L9_1 = L9_1.IsProdBuild
L9_1 = L9_1(L10_1)
if L9_1 then
  L2_1.sandbox = false
else
  L9_1 = application
  L9_1 = L9_1.app
  L10_1 = L9_1
  L9_1 = L9_1.IsAlphaBuild
  L9_1 = L9_1(L10_1)
  if L9_1 then
    L2_1.sandbox = false
  end
end

function L9_1()
  local L0_2, L1_2, L2_2
  L0_2 = require
  L1_2 = "client.geo_ip"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.request_geo_ip
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = A0_3 or nil
    if A0_3 then
      L1_3 = A0_3.country
    end
    L2_3 = L4_1
    if L1_3 == L2_3 then
      L2_1.enabled_country = true
    end
    L2_3 = log
    L2_3 = L2_3.info
    L3_3 = L3_1
    L4_3 = "got country value, "
    L5_3 = L1_3 or L5_3
    if not L1_3 then
      L5_3 = ""
    end
    L6_3 = ", enabled: "
    L7_3 = tostring
    L8_3 = L2_1.enabled_country
    L7_3 = L7_3(L8_3)
    L4_3 = L4_3 .. L5_3 .. L6_3 .. L7_3
    L2_3(L3_3, L4_3)
    L2_3 = L2_1.enabled_country
    if L2_3 then
      L2_3 = next
      L3_3 = L2_1._load_products
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L2_3 = L2_1.load_products
        L3_3 = {}
        L2_3(L3_3)
      end
    end
  end
  
  L1_2(L2_2)
end

L2_1.init = L9_1

function L9_1()
  local L0_2, L1_2
  L0_2 = L2_1.enabled_country
  if L0_2 then
    L0_2 = L2_1.fx_native_url
    L0_2 = not L0_2
    L0_2 = not L0_2
  end
  return L0_2
end

L2_1.is_ready = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.fx_native_url
  if not L1_2 then
    return
  end
  L1_2 = L2_1._fx_products
  if L1_2 then
    L1_2 = L2_1.report_products
    L2_2 = A0_2
    L1_2(L2_2)
    return
  end
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = L2_1._load_products
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.enabled_country
  if not L1_2 then
    return
  end
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = require
    L1_3 = "loader.protocol"
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.exec_get
    L3_3 = L2_1.fx_native_url
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = log
    L2_3 = L2_3.info
    L3_3 = L3_1
    L4_3 = "iap_get_products_info"
    L5_3 = L0_1.tostring
    L6_3 = A0_2
    L5_3 = L5_3(L6_3)
    L6_3 = tostring
    L7_3 = L1_3
    L6_3, L7_3, L8_3, L9_3, L10_3 = L6_3(L7_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    L2_3 = L1_3 or L2_3
    if L1_3 then
      L2_3 = json
      L2_3 = L2_3.decode
      L3_3 = L1_3
      L2_3 = L2_3(L3_3)
    end
    L3_3 = L2_3 or L3_3
    if L2_3 then
      L3_3 = L2_3.features
      if L3_3 then
        L3_3 = L2_3.features
        L3_3 = L3_3.store
        if L3_3 then
          L3_3 = L2_3.features
          L3_3 = L3_3.store
          L3_3 = L3_3.store_front
        end
      end
    end
    L2_1.store = L3_3
    L3_3 = L2_1.store
    if L3_3 then
      L3_3 = next
      L4_3 = L2_1.store
      L4_3 = L4_3.Products
      L3_3 = L3_3(L4_3)
      if L3_3 then
        goto lbl_55
      end
    end
    L3_3 = application
    L3_3 = L3_3.stat
    L4_3 = L3_3
    L3_3 = L3_3.send_event
    L5_3 = "empty_store"
    L6_3 = {}
    L6_3.mechanics = "iap"
    L7_3 = L2_1.platform
    L6_3.k1 = L7_3
    L3_3(L4_3, L5_3, L6_3)
    ::lbl_55::
    L3_3 = L2_1.store
    if not L3_3 then
      L3_3 = log
      L3_3 = L3_3.info
      L4_3 = L3_1
      L5_3 = "no valid store"
      L3_3(L4_3, L5_3)
      L3_3 = L2_1.report_products
      L4_3 = A0_2
      L3_3(L4_3)
      return
    end
    L3_3 = {}
    L2_1._fx_products = L3_3
    L3_3 = ipairs
    L4_3 = L2_1.store
    L4_3 = L4_3.Products
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L8_3 = L2_1._fx_products
      L9_3 = L7_3.product_name
      L8_3[L9_3] = L7_3
    end
    L3_3 = L2_1._load_products
    L4_3 = {}
    L2_1._load_products = L4_3
    L4_3 = ipairs
    L5_3 = L3_3
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = L2_1.report_products
      L10_3 = L8_3
      L9_3(L10_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L2_1.load_products = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L1_2.currency = "RUB"
  L1_2.sign = " \226\130\189"
  L1_2.format = "%0.0f"
  L2_2 = A0_2.price
  L2_2 = L2_2.price
  L3_2 = A0_2.price
  L3_2 = L3_2.currency_iso4217
  if L2_2 then
    L4_2 = L1_2.currency
    if L3_2 == L4_2 then
      L4_2 = string
      L4_2 = L4_2.format
      L5_2 = L1_2.format
      L6_2 = L2_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L1_1.int_to_string
      L6_2 = tonumber
      L7_2 = L4_2
      L6_2, L7_2 = L6_2(L7_2)
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
      L5_2 = L4_2
      L6_2 = L1_2.sign
      L5_2 = L5_2 .. L6_2
      L6_2 = L2_2
      L7_2 = L3_2
      return L5_2, L6_2, L7_2
    end
  end
  L4_2 = A0_2.price
  L4_2 = L4_2.localized_price
  L5_2 = L2_2
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

function L10_1(A0_2)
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
    L9_2 = L9_2.by_fx_product_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L2_1._fx_products
      if L10_2 then
        L10_2 = L2_1._fx_products
        L10_2 = L10_2[L8_2]
      end
      if not L10_2 then
        L11_2 = log
        L11_2 = L11_2.warning
        L12_2 = L3_1
        L13_2 = "not found fx product:"
        L14_2 = L8_2
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = L8_2
        L11_2(L12_2, L13_2)
      else
        L11_2 = L9_1
        L12_2 = L10_2
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L3_2
        L16_2 = {}
        L16_2.product_id = L8_2
        L16_2.localized_price = L11_2
        L16_2.price = L12_2
        L16_2.currency_code = L13_2
        L14_2(L15_2, L16_2)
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
  L4_2 = L2_1.delegate
  if L4_2 then
    L4_2 = L2_1.delegate
    L5_2 = L4_2
    L4_2 = L4_2.on_products_loaded
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L2_1.report_products = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L2_1._fx_products
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L2_1._fx_products
  L1_2 = L1_2[A0_2]
  return L1_2
end

L2_1.product_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = require
  L3_2 = "model.defs"
  L2_2 = L2_2(L3_2)
  L3_2 = assert
  L4_2 = L2_2.donate
  L4_2 = L4_2.by_fx_product_id
  L4_2 = L4_2[A0_2]
  L5_2 = "unknown fx product "
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.product_data
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = {}
  L6_2 = L3_2.url
  L5_2.url = L6_2
  L6_2 = L8_1
  L5_2.redirect_urls_to_exit = L6_2
  L4_2 = L4_2(L5_2)
  L2_1._wait_purchase = A0_2
  L5_2 = application
  L5_2 = L5_2.app
  L6_2 = L5_2
  L5_2 = L5_2.CallExtension
  L7_2 = "fx_native_iap_purchase"
  L8_2 = L4_2
  return L5_2(L6_2, L7_2, L8_2)
end

L2_1.purchase_product = L10_1

function L10_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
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
  L3_2 = L2_1.platform
  L2_2.platform = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.exec_route
  L5_2 = "restore_transactions"
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end

function L11_1()
  local L0_2, L1_2, L2_2
  L0_2 = application
  L0_2 = L0_2.thread
  L1_2 = L0_2
  L0_2 = L0_2.AddThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = L10_1
    L0_3, L1_3 = L0_3()
    if L0_3 then
      L2_3 = L0_3.result
      if L2_3 then
        L2_3 = L0_3.result
        if L2_3 ~= "error" then
          L2_3 = ipairs
          L3_3 = L0_3.transactions
          L2_3, L3_3, L4_3 = L2_3(L3_3)
          for L5_3, L6_3 in L2_3, L3_3, L4_3 do
            if L6_3 then
              L7_3 = L6_3.product_id
              if L7_3 then
                L7_3 = L6_3.product_id
                if L7_3 ~= "" then
                  L7_3 = L2_1.delegate
                  if L7_3 then
                    L7_3 = L2_1.delegate
                    L8_3 = L7_3
                    L7_3 = L7_3.on_restored_payment
                    L9_3 = L6_3
                    L7_3(L8_3, L9_3)
                  end
                end
              end
            end
          end
      end
    end
    else
      L2_3 = log
      L2_3 = L2_3.error
      L3_3 = L3_1
      L4_3 = "failed restore payments:"
      if L0_3 then
        L5_3 = L0_3.error
        if L5_3 then
          goto lbl_43
        end
      end
      L5_3 = L1_3
      ::lbl_43::
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  
  L0_2(L1_2, L2_2)
end

L2_1.restore_payments = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L10_1
  L1_2, L2_2 = L1_2()
  if L1_2 then
    L3_2 = L1_2.result
    if L3_2 then
      L3_2 = L1_2.result
      if L3_2 ~= "error" then
        L3_2 = ipairs
        L4_2 = L1_2.transactions
        if not L4_2 then
          L4_2 = {}
        end
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          if L7_2 then
            L8_2 = L7_2.product_id
            if L8_2 then
              L8_2 = L7_2.product_id
              if L8_2 ~= "" then
                if not A0_2 then
                  L8_2 = L2_1.delegate
                  L9_2 = L8_2
                  L8_2 = L8_2.on_restored_payment
                  L10_2 = L7_2
                  L8_2(L9_2, L10_2)
                  L8_2 = true
                  return L8_2
                else
                  L8_2 = L7_2.product_id
                  if A0_2 == L8_2 then
                    L8_2 = L2_1.delegate
                    L9_2 = L8_2
                    L8_2 = L8_2.on_product_purchased
                    L10_2 = L7_2.product_id
                    L11_2 = "purchased"
                    L12_2 = L7_2.transaction
                    L8_2(L9_2, L10_2, L11_2, L12_2)
                    L8_2 = true
                    return L8_2
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L3_1
  L3_2 = "on_fx_native_iap_purchase_response"
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L2_1._wait_purchase
  if L1_2 then
    L1_2 = L2_1.delegate
    if L1_2 then
      goto lbl_18
    end
  end
  L1_2 = log
  L1_2 = L1_2.error
  L2_2 = "unexpected response"
  L1_2(L2_2)
  do return end
  ::lbl_18::
  L1_2 = L2_1._wait_purchase
  L2_1._wait_purchase = nil
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L3_1
  L4_2 = "poll transactions for product"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L5_1
    while true do
      L1_3 = L11_1
      L2_3 = L1_2
      L1_3 = L1_3(L2_3)
      if L1_3 then
        return
      end
      L0_3 = L0_3 - 1
      if L0_3 <= 0 then
        break
      end
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L2_3 = L6_1
      L1_3(L2_3)
    end
    L1_3 = log
    L1_3 = L1_3.info
    L2_3 = L3_1
    L3_3 = "payment canceled"
    L1_3(L2_3, L3_3)
    L1_3 = L2_1.delegate
    L2_3 = L1_3
    L1_3 = L1_3.on_product_purchased
    L3_3 = L1_2
    L4_3 = "canceled"
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = coroutine
    L1_3 = L1_3.yield
    L2_3 = L7_1
    L1_3(L2_3)
    L1_3 = L2_1.restore_payments
    L1_3()
  end
  
  L2_2(L3_2, L4_2)
end

L2_1.on_fx_native_iap_purchase_response = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L2_1.confirm_purchase = L12_1
return L2_1
