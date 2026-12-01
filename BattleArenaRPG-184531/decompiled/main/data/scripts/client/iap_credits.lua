local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L2_1._restored_payments = L3_1
L3_1 = {}
L2_1._products_info = L3_1
L3_1 = {}
L2_1._wait_purchase = L3_1
L3_1 = {}
L2_1._localized_price = L3_1
L3_1 = {}
L2_1._credit_price = L3_1
L3_1 = application
L3_1 = L3_1.app
L4_1 = L3_1
L3_1 = L3_1.IsProdBuild
L3_1 = L3_1(L4_1)
if L3_1 then
  L2_1.env = "prod"
else
  L3_1 = application
  L3_1 = L3_1.app
  L4_1 = L3_1
  L3_1 = L3_1.IsAlphaBuild
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L2_1.env = "alpha"
  end
end
L3_1 = {}
L3_1.ios = true
L3_1.android = true
L3_1.other = true
L2_1.credit_platforms = L3_1
L3_1 = "[iap_credits]"

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if not A0_2 then
    L1_2 = "nil"
    return L1_2
  end
  L1_2 = json
  L1_2 = L1_2.decode
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  if not L1_2 then
    L3_2 = "unknown"
    return L3_2
  end
  L3_2 = L1_2.id
  if L3_2 then
    L3_2 = L1_2.id
    return L3_2
  end
  L3_2 = L1_2.request_id
  if L3_2 then
    L3_2 = L1_2.request_id
    return L3_2
  end
  L3_2 = L1_2.ticket
  if L3_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L1_2.ticket
    L3_2, L4_2 = L3_2(L4_2)
    if L3_2 then
      L5_2 = L3_2.orderId
      if not L5_2 then
        L5_2 = "unknown"
      end
      return L5_2
    end
  end
  L3_2 = "unknown"
  return L3_2
end

function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = require
  L1_2 = "platform.iap"
  L0_2 = L0_2(L1_2)
  L1_2 = L2_1.credit_platforms
  L2_2 = L0_2.platform
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L3_1
    L3_2 = "disable by platforms"
    L1_2(L2_2, L3_2)
    L1_2 = application
    L1_2 = L1_2.profile
    L1_2.use_credits = false
    L1_2 = application
    L1_2 = L1_2.profile
    L1_2 = L1_2.use_credits
    return L1_2
  end
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = application
  L3_2 = L3_2.app
  L3_2 = L3_2.TimeUSec
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 / 1000
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 / 1000
  L1_2 = L1_2(L2_2)
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.credits_check
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = L3_1
  L5_2 = "last check time and state"
  L6_2 = L2_2
  L7_2 = L1_2
  L8_2 = application
  L8_2 = L8_2.profile
  L8_2 = L8_2.use_credits
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = type
  L4_2 = application
  L4_2 = L4_2.profile
  L4_2 = L4_2.use_credits
  L3_2 = L3_2(L4_2)
  if L3_2 == "nil" or L1_2 == 0 or L1_2 > L2_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = L3_1
    L5_2 = "check enable credits"
    L3_2(L4_2, L5_2)
    L3_2 = application
    L3_2 = L3_2.profile
    L4_2 = L1_2 + 3600
    L3_2.credits_check = L4_2
    L3_2 = require
    L4_2 = "client.geo_ip"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.request_geo_ip
    
    function L5_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_3 or nil
      if A0_3 then
        L1_3 = A0_3.country
      end
      if L1_3 and (L1_3 == "RU" or L1_3 == "BY") then
        L2_3 = log
        L2_3 = L2_3.info
        L3_3 = L3_1
        L4_3 = "force enable credits"
        L2_3(L3_3, L4_3)
        L2_3 = application
        L2_3 = L2_3.profile
        L2_3.use_credits = true
      end
    end
    
    L4_2(L5_2)
  end
  L3_2 = application
  L3_2 = L3_2.profile
  L3_2 = L3_2.use_credits
  return L3_2
end

L2_1.need_credit_iap = L6_1
L6_1 = nil
L7_1 = L2_1.need_credit_iap
L7_1 = L7_1()
if L7_1 then
  L7_1 = log
  L7_1 = L7_1.info
  L8_1 = L3_1
  L9_1 = "use credits"
  L7_1(L8_1, L9_1)
  L7_1 = require
  L8_1 = "client.iap_credits_platform"
  L7_1 = L7_1(L8_1)
  L6_1 = L7_1
  L6_1.active = true
  L7_1 = L6_1.platform
  L2_1.platform = L7_1
  L7_1 = L6_1.sandbox
  L2_1.sandbox = L7_1
  L7_1 = L6_1.product_platform
  if not L7_1 then
    L7_1 = L6_1.platform
  end
  L2_1.product_platform = L7_1
  L7_1 = L6_1.type
  L2_1.type = L7_1
  L6_1.delegate = L2_1
end
L7_1 = {}
L2_1._processed_payments = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  if not L2_2 then
    A0_2._active = false
  else
    L2_2 = L6_1.active
    A0_2._active = L2_2
  end
  L2_2 = A0_2._active
  if not L2_2 then
    return
  end
  A0_2._ctx = A1_2
  L2_2 = L6_1.init
  L2_2()
  L3_2 = A0_2
  L2_2 = A0_2.restore_payments
  L2_2(L3_2)
  L2_2 = L6_1.sandbox
  L2_1.sandbox = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_all_products
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_restored_payments
  L2_2(L3_2)
end

L2_1.init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L2_1.get_transaction_id = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2._active
  if L1_2 then
    L1_2 = L6_1
    if L1_2 then
      L1_2 = L6_1.balance
      if L1_2 then
        L1_2 = L6_1.balance
        L1_2 = 0 < L1_2
      end
    end
  end
  return L1_2
end

L2_1.is_active = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L6_1
  if L1_2 then
    L1_2 = L6_1.balance
    if L1_2 then
      goto lbl_8
    end
  end
  L1_2 = 0
  ::lbl_8::
  return L1_2
end

L2_1.get_balance = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.env
  if L2_2 then
    L2_2 = "by_"
    L3_2 = L2_1.product_platform
    L4_2 = "_product_id_"
    L5_2 = L2_1.env
    L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2
    L3_2 = L1_1.donate
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L3_2 = L1_1.donate
      L3_2 = L3_2[L2_2]
      L3_2 = L3_2[A1_2]
      if L3_2 then
        L3_2 = L1_1.donate
        L3_2 = L3_2[L2_2]
        L3_2 = L3_2[A1_2]
        return L3_2
      end
    end
  end
  L2_2 = L1_1.donate
  L3_2 = "by_"
  L4_2 = L2_1.product_platform
  L5_2 = "_product_id"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2[A1_2]
  return L2_2
end

L2_1.get_product_def = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.sync_commit_if_not_empty
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    L5_2 = "failed_force_commit"
    return L4_2, L5_2
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L3_1
  L6_2 = "purchase_item"
  L7_2 = A1_2.id
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_product_id
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 or L4_2 == "" then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = L3_1
    L7_2 = "iap_purchase: unknown_product"
    L5_2(L6_2, L7_2)
    L5_2 = false
    L6_2 = "unknown_product"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.wait_product_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L5_2.invalid
    if not L6_2 then
      goto lbl_42
    end
  end
  L6_2 = false
  L7_2 = "invalid_product"
  L8_2 = L4_2
  do return L6_2, L7_2, L8_2 end
  ::lbl_42::
  L2_1._active_purchase_product_id = L4_2
  L6_2 = L2_1._wait_purchase
  L6_2[L4_2] = nil
  L6_2 = L6_1.purchase_product
  L7_2 = L4_2
  L8_2 = A2_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = L3_1
  L10_2 = "iap_purchase"
  L11_2 = tostring
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L12_2 = tostring
  L13_2 = L7_2
  L12_2, L13_2 = L12_2(L13_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  if L6_2 then
    L8_2 = type
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    if L8_2 == "string" and L6_2 == "failed" then
      L2_1._active_purchase_product_id = nil
      L8_2 = false
      L9_2 = "purchase failed"
      L10_2 = L4_2
      return L8_2, L9_2, L10_2
    end
    L8_2 = type
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    if L8_2 == "string" and L6_2 == "delayed" then
      L2_1._active_purchase_product_id = nil
      L8_2 = false
      L9_2 = "delayed"
      L10_2 = L4_2
      return L8_2, L9_2, L10_2
    end
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = L3_1
    L10_2 = "wait purchase"
    L11_2 = L6_2
    L12_2 = L7_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    while true do
      L9_2 = A0_2
      L8_2 = A0_2.wait_purchase
      L10_2 = L4_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2.state
      if L9_2 then
        L9_2 = L8_2.state
        if L9_2 == "failed" then
          L2_1._active_purchase_product_id = nil
          L9_2 = false
          L10_2 = "purchase failed"
          L11_2 = L4_2
          return L9_2, L10_2, L11_2
        else
          L9_2 = L8_2.state
          if L9_2 == "canceled" then
            L2_1._active_purchase_product_id = nil
            L9_2 = false
            L10_2 = "canceled"
            L11_2 = L4_2
            return L9_2, L10_2, L11_2
          else
            L9_2 = L8_2.state
            if L9_2 == "purchased" then
              L2_1._active_purchase_product_id = nil
              L10_2 = A0_2
              L9_2 = A0_2.get_stat_info
              L11_2 = A1_2
              L9_2, L10_2 = L9_2(L10_2, L11_2)
              L11_2 = {}
              L12_2 = A1_2.id
              L11_2.product_id = L12_2
              L12_2 = L8_2.transaction
              L11_2.transaction = L12_2
              L12_2 = L2_1.sandbox
              L11_2.sandbox = L12_2
              L12_2 = L2_1.type
              L11_2.type = L12_2
              L11_2.currency = L9_2
              L11_2.currency_amount = L10_2
              L12_2 = "purchased"
              L13_2 = L4_2
              return L11_2, L12_2, L13_2
            else
              L9_2 = L8_2.state
              if L9_2 == "purchasing" then
                L9_2 = L2_1._wait_purchase
                L9_2[L4_2] = nil
              else
                L9_2 = L8_2.state
                if L9_2 == "delayed" then
                  L2_1._active_purchase_product_id = nil
                  L9_2 = false
                  L10_2 = "delayed"
                  L11_2 = L4_2
                  return L9_2, L10_2, L11_2
                else
                  L9_2 = L8_2.state
                  if L9_2 == "already_purchased" then
                    L2_1.active_purchase_product_id = nil
                    L10_2 = A0_2
                    L9_2 = A0_2.restore_payments
                    L9_2(L10_2)
                    L9_2 = false
                    L10_2 = "already_purchased"
                    L11_2 = L4_2
                    return L9_2, L10_2, L11_2
                  else
                    L9_2 = L8_2.state
                    if L9_2 == "not_enough" then
                      L2_1.active_purchase_product_id = nil
                      L9_2 = false
                      L10_2 = {}
                      L11_2 = "iap.credits.not_enough"
                      L12_2 = L6_1.balance
                      L10_2.have = L12_2
                      L12_2 = L5_2.price
                      L10_2.need = L12_2
                      L10_2[1] = L11_2
                      L11_2 = L4_2
                      return L9_2, L10_2, L11_2
                    else
                      L9_2 = log
                      L9_2 = L9_2.error
                      L10_2 = "unknown status : "
                      L11_2 = L8_2.state
                      L9_2(L10_2, L11_2)
                      L2_1._active_purchase_product_id = nil
                      L9_2 = false
                      L10_2 = L8_2.state
                      L11_2 = L4_2
                      return L9_2, L10_2, L11_2
                    end
                  end
                end
              end
            end
          end
        end
      end
      L9_2 = coroutine
      L9_2 = L9_2.yield
      L9_2()
    end
  else
    L2_1._active_purchase_product_id = nil
    if L7_2 then
      L8_2 = type
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      if L8_2 == "string" and L7_2 == "already_purchased" then
        L9_2 = A0_2
        L8_2 = A0_2.restore_payments
        L10_2 = A2_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L8_2 = false
  L9_2 = L7_2 or L9_2
  if not L7_2 then
    L9_2 = "unknown"
  end
  L10_2 = L4_2
  return L8_2, L9_2, L10_2
end

L2_1.purchase_item = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_product_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.currency_code
  L4_2 = L2_2.price
  if not L3_2 or not L4_2 then
    L3_2 = "USD"
    L4_2 = A1_2.price
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = L3_1
    L7_2 = "use config price for stat:"
    L8_2 = stat_price
    L9_2 = stat_currency
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  L5_2 = L3_2
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L4_2 * 100
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  return L5_2, L6_2, L7_2, L8_2, L9_2
end

L2_1.get_stat_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_product_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_stat_info
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L6_2 = {}
  L7_2 = L2_1.sandbox
  L6_2.sandbox = L7_2
  L7_2 = L2_1.type
  L6_2.type = L7_2
  L6_2.currency = L3_2
  L6_2.currency_amount = L4_2
  return L5_2, L6_2
end

L2_1.get_transaction_data = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = L3_1
    L6_2 = "invalid transaction data"
    L7_2 = A1_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.report_error
    L6_2 = "failed decode transaction"
    L7_2 = "IAP"
    L8_2 = {}
    L9_2 = {}
    L10_2 = "iap"
    L11_2 = 0
    L12_2 = "confirm_purchase"
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L10_2 = {}
    L11_2 = "iap"
    L12_2 = 0
    L13_2 = A1_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
    return
  end
  L4_2 = A0_2.env
  if L4_2 ~= "prod" then
    A2_2 = false
  end
  L3_2.valid = A2_2
  L4_2 = L3_2.product_id
  if not L4_2 then
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.report_error
    L7_2 = "not found product_id"
    L8_2 = "IAP"
    L9_2 = {}
    L10_2 = {}
    L11_2 = "iap"
    L12_2 = 0
    L13_2 = "confirm_purchase"
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L11_2 = {}
    L12_2 = "iap"
    L13_2 = 0
    L14_2 = A1_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = L3_1
  L7_2 = "confirm_purchase"
  L8_2 = L4_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_product_def
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.report_error
    L8_2 = "not found product_def "
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L9_2 = "IAP"
    L10_2 = {}
    L11_2 = {}
    L12_2 = "iap"
    L13_2 = 0
    L14_2 = "confirm_purchase"
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L10_2[1] = L11_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    return
  end
  L6_2 = L6_1.confirm_purchase
  L7_2 = L3_2
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = L3_1
  L10_2 = "confirm_purchase:"
  L11_2 = L4_2
  L12_2 = "result:"
  L13_2 = L6_2
  L14_2 = L7_2
  L15_2 = "valid:"
  L16_2 = A2_2
  L17_2 = L5_1
  L18_2 = A1_2
  L17_2, L18_2 = L17_2(L18_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if L6_2 and A2_2 then
    L8_2 = A0_2._products_info
    L8_2 = L8_2[L4_2]
    if L8_2 then
      L9_2 = L8_2.valid
      if L9_2 then
        goto lbl_130
      end
    end
    L9_2 = application
    L9_2 = L9_2.stat
    L10_2 = L9_2
    L9_2 = L9_2.report_error
    L11_2 = "not found product_info "
    L12_2 = L4_2
    L11_2 = L11_2 .. L12_2
    L12_2 = "IAP"
    L13_2 = {}
    L14_2 = {}
    L15_2 = "iap"
    L16_2 = 0
    L17_2 = "confirm_purchase"
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L14_2[3] = L17_2
    L13_2[1] = L14_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    ::lbl_130::
    L10_2 = A0_2
    L9_2 = A0_2.get_stat_info
    L11_2 = L5_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    L11_2 = require
    L12_2 = "model.constants"
    L11_2 = L11_2(L12_2)
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.donate
    L14_2 = {}
    L14_2.product_id = L4_2
    L15_2 = L11_2.donate_type
    L15_2 = L15_2._tostring
    L16_2 = L5_2.type
    L15_2 = L15_2[L16_2]
    L14_2.product_type = L15_2
    L15_2 = L5_2.price
    L15_2 = L15_2 * 100
    L14_2.def_cost = L15_2
    L15_2 = L5_2.gems
    if not L15_2 then
      L15_2 = 0
    end
    L16_2 = L5_2.bonus
    if not L16_2 then
      L16_2 = 0
    end
    L15_2 = L15_2 + L16_2
    L14_2.gems = L15_2
    L14_2.currency_code = L9_2
    L14_2.stat_cost = L10_2
    L12_2(L13_2, L14_2)
  end
end

L2_1.confirm_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L7_2.valid = true
    L8_2 = A0_2._products_info
    L9_2 = L7_2.product_id
    L8_2[L9_2] = L7_2
    L8_2 = require
    L9_2 = "model.defs"
    L8_2 = L8_2(L9_2)
    L9_2 = L7_2.localized_price
    if L9_2 then
      L9_2 = L7_2.localized_price
      if L9_2 ~= "" then
        L9_2 = L8_2.donate
        if L9_2 then
          L10_2 = A0_2
          L9_2 = A0_2.get_product_def
          L11_2 = L7_2.product_id
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L10_2 = A0_2._localized_price
            L11_2 = L9_2.id
            L12_2 = L7_2.localized_price
            L10_2[L11_2] = L12_2
            L10_2 = A0_2._credit_price
            L11_2 = L9_2.id
            L12_2 = L7_2.price
            L10_2[L11_2] = L12_2
          else
            L10_2 = log
            L10_2 = L10_2.error
            L11_2 = "[iap]"
            L12_2 = "unknown_product"
            L13_2 = L7_2.product_id
            L10_2(L11_2, L12_2, L13_2)
          end
        end
      end
    end
  end
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._products_info
    L9_2 = {}
    L9_2.invalid = true
    L8_2[L7_2] = L9_2
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = L3_1
    L10_2 = "invalid for ["
    L11_2 = L7_2
    L12_2 = "]"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = next
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.report_error
    L5_2 = "invalid products: "
    L6_2 = table
    L6_2 = L6_2.concat
    L7_2 = A2_2
    L8_2 = ";"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2 .. L6_2
    L6_2 = "IAP"
    L7_2 = {}
    L8_2 = {}
    L9_2 = "iap"
    L10_2 = 0
    L11_2 = "on_products_loaded"
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L7_2[1] = L8_2
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_restored_payments
  L3_2(L4_2)
end

L2_1.on_products_loaded = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._localized_price
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = string
    L2_2 = L2_2.format
    L3_2 = "$%0.2f"
    L4_2 = A1_2.price
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L2_1.get_localized_price = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._credit_price
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L2_1.get_credit_price = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.add_restored_payment
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_restored_payments
  L2_2(L3_2)
end

L2_1.on_restored_payment = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.check_transaction
  L4_2 = A1_2.transaction
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = L3_1
    L4_2 = "invalid transaction,skip add"
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2._restored_payments
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.product_id
    L8_2 = A1_2.product_id
    if L7_2 == L8_2 then
      L7_2 = L6_2.transaction
      L8_2 = A1_2.transaction
      if L7_2 == L8_2 then
        L7_2 = log
        L7_2 = L7_2.info
        L8_2 = L3_1
        L9_2 = "add_restored_payment skip,already added"
        L10_2 = A1_2.product_id
        L7_2(L8_2, L9_2, L10_2)
        return
      end
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2._processed_payments
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.product_id
    L8_2 = A1_2.product_id
    if L7_2 == L8_2 then
      L7_2 = L6_2.transaction
      L8_2 = A1_2.transaction
      if L7_2 == L8_2 then
        L7_2 = log
        L7_2 = L7_2.info
        L8_2 = L3_1
        L9_2 = "add_restored_payment skip,already processed"
        L10_2 = A1_2.product_id
        L7_2(L8_2, L9_2, L10_2)
        return
      end
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L3_1
  L4_2 = "add_restored_payment"
  L5_2 = A1_2.product_id
  L6_2 = A1_2.id
  L7_2 = L5_1
  L8_2 = A1_2.transaction
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2._restored_payments
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.add_restored_payment = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L3_1
  L6_2 = "purchased"
  L7_2 = A1_2
  L8_2 = "with status"
  L9_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if A3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.check_transaction
    L6_2 = A3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      A2_2 = "failed"
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = L3_1
      L6_2 = "invalid transaction"
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2._wait_purchase
  L5_2 = {}
  L5_2.state = A2_2
  L5_2.transaction = A3_2
  L4_2[A1_2] = L5_2
  L4_2 = A0_2._active_purchase_product_id
  if L4_2 then
    L4_2 = A0_2._active_purchase_product_id
    if L4_2 == A1_2 then
      goto lbl_57
    end
  end
  if A2_2 and A2_2 == "purchased" then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = L3_1
    L6_2 = "inactive purcahsed, add to restored"
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.add_restored_payment
    L6_2 = {}
    L6_2.product_id = A1_2
    L6_2.transaction = A3_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.check_restored_payments
    L4_2(L5_2)
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = L3_1
    L6_2 = "inactive, try restore"
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.restore_payments
    L4_2(L5_2)
  end
  ::lbl_57::
end

L2_1.on_product_purchased = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._products_info
    L8_2 = L8_2[L7_2]
    if not L8_2 then
      L9_2 = A0_2._products_info
      L10_2 = {}
      L10_2.pending = true
      L9_2[L7_2] = L10_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L8_2.invalid
      if L9_2 then
      else
        L9_2 = L8_2.pending
        if L9_2 then
          L8_2.pending = false
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L2_2
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        else
          L9_2 = L8_2.valid
          if L9_2 then
          end
        end
      end
    end
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L6_1.load_products
    L4_2 = L2_2
    L3_2(L4_2)
  end
end

L2_1.load_products = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[iap] reload info for "
  L4_2 = L0_1.tostring
  L5_2 = A1_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._products_info
    L8_2 = L8_2[L7_2]
    if not L8_2 then
      L9_2 = A0_2._products_info
      L10_2 = {}
      L10_2.pending = true
      L9_2[L7_2] = L10_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L8_2.invalid
      if L9_2 then
      else
        L9_2 = L8_2.valid
        if not L9_2 then
        end
      end
    end
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L6_1.load_products
    L4_2 = L2_2
    L3_2(L4_2)
  end
end

L2_1.reload_products = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = require
  L2_2 = "model.defs"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.donate
  if L2_2 then
    L2_2 = {}
    L3_2 = pairs
    L4_2 = L1_2.donate
    L4_2 = L4_2.by_id
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.disabled
      if not L8_2 then
        L9_2 = A0_2
        L8_2 = A0_2.get_product_id
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 and L8_2 ~= "" then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L2_2
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
      else
        L8_2 = log
        L8_2 = L8_2.debug
        L9_2 = L3_1
        L10_2 = "skip loading disabled product"
        L12_2 = A0_2
        L11_2 = A0_2.get_product_id
        L13_2 = L7_2
        L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.load_products
    L5_2 = L2_2
    L6_2 = false
    L3_2(L4_2, L5_2, L6_2)
  end
end

L2_1.load_all_products = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.env
  if L2_2 then
    L2_2 = L2_1.product_platform
    L3_2 = "_product_id_"
    L4_2 = L2_1.env
    L2_2 = L2_2 .. L3_2 .. L4_2
    L3_2 = A1_2[L2_2]
    if L3_2 then
      L3_2 = A1_2[L2_2]
      if L3_2 ~= "" then
        L3_2 = log
        L3_2 = L3_2.debug
        L4_2 = L3_1
        L5_2 = L2_1.env
        L6_2 = "product"
        L7_2 = A1_2[L2_2]
        L8_2 = A1_2.id
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        L3_2 = A1_2[L2_2]
        return L3_2
      end
    end
  end
  L2_2 = L2_1.product_platform
  L3_2 = "_product_id"
  L2_2 = L2_2 .. L3_2
  L2_2 = A1_2[L2_2]
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = L3_1
  L5_2 = "default product"
  L6_2 = L2_2
  L7_2 = A1_2.id
  L3_2(L4_2, L5_2, L6_2, L7_2)
  return L2_2
end

L2_1.get_product_id = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._products_info
  L2_2 = L2_2[A1_2]
  L3_2 = 0
  while L2_2 do
    L4_2 = L2_2.pending
    if not L4_2 then
      break
    end
    if 10 < L3_2 then
      L4_2 = nil
      return L4_2
    end
    L4_2 = coroutine
    L4_2 = L4_2.yield
    L4_2 = L4_2()
    L3_2 = L3_2 + L4_2
    L4_2 = A0_2._products_info
    L2_2 = L4_2[A1_2]
  end
  return L2_2
end

L2_1.wait_product_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  while true do
    L2_2 = A0_2._wait_purchase
    L2_2 = L2_2[A1_2]
    if L2_2 then
      break
    end
    L2_2 = coroutine
    L2_2 = L2_2.yield
    L2_2()
  end
  L2_2 = A0_2._wait_purchase
  L2_2 = L2_2[A1_2]
  return L2_2
end

L2_1.wait_purchase = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._ctx
  if not L1_2 then
    return
  end
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2._restored_payments
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.product_id
    L9_2 = A0_2._products_info
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L11_2 = A0_2
      L10_2 = A0_2.get_product_def
      L12_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L1_2[L8_2] = true
        L11_2 = log
        L11_2 = L11_2.info
        L12_2 = L3_1
        L13_2 = "load product info for"
        L14_2 = L8_2
        L15_2 = L5_1
        L16_2 = L7_2.transaction
        L15_2, L16_2 = L15_2(L16_2)
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      else
        L11_2 = log
        L11_2 = L11_2.info
        L12_2 = L3_1
        L13_2 = "not found product_def for transaction"
        L14_2 = L8_2
        L15_2 = L5_1
        L16_2 = L7_2.transaction
        L15_2, L16_2 = L15_2(L16_2)
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    else
      L10_2 = L9_2.valid
      if L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L7_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = log
        L10_2 = L10_2.info
        L11_2 = L3_1
        L12_2 = "invalid product info for"
        L13_2 = L8_2
        L14_2 = L5_1
        L15_2 = L7_2.transaction
        L14_2, L15_2, L16_2 = L14_2(L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
  L3_2 = next
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.load_products
    L5_2 = L4_1
    L6_2 = L1_2
    L5_2 = L5_2(L6_2)
    L6_2 = false
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = ipairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L0_1.remove
      L9_2 = A0_2._restored_payments
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2._processed_payments
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    L3_2 = A0_2._ctx
    L4_2 = L3_2
    L3_2 = L3_2.process_iap_restored
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L2_1.check_restored_payments = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_product_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._products_info
  L3_2 = L3_2[L2_2]
  return L3_2
end

L2_1.get_product_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  if L2_2 then
    if not A1_2 then
      L2_2 = A0_2._ctx
      if L2_2 then
        L2_2 = A0_2._ctx
        A1_2 = L2_2.user_id
      end
    end
    L2_2 = L6_1.restore_payments
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

L2_1.restore_payments = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 ~= "string" then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = L3_1
    L4_2 = "invalid data type"
    L2_2(L3_2, L4_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.sub
  L3_2 = A1_2
  L4_2 = 1
  L5_2 = 6
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 == "error:" then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = L3_1
    L4_2 = "invalid transaction:"
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L2_1.check_transaction = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = L3_1
    L4_2 = "on_load_products_failed"
    L5_2 = "retry after 10s"
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = application
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L0_1.pause
      L1_3 = 10
      L0_3(L1_3)
      L0_3 = {}
      L1_3 = pairs
      L2_3 = A0_2._products_info
      L1_3, L2_3, L3_3 = L1_3(L2_3)
      for L4_3, L5_3 in L1_3, L2_3, L3_3 do
        L6_3 = L5_3.pending
        if L6_3 then
          L6_3 = L5_3.valid
          if not L6_3 then
            L6_3 = table
            L6_3 = L6_3.insert
            L7_3 = L0_3
            L8_3 = L4_3
            L6_3(L7_3, L8_3)
          end
        end
      end
      L1_3 = next
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.reload_products
        L3_3 = L0_3
        L1_3(L2_3, L3_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  end
end

L2_1.on_load_products_failed = L7_1
return L2_1
