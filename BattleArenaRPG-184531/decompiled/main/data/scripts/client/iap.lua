local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L3_1 = L3_1()
L4_1 = application
L4_1 = L4_1.app
L5_1 = L4_1
L4_1 = L4_1.IsProdBuild
L4_1 = L4_1(L5_1)
if L4_1 then
  L3_1.env = "prod"
else
  L4_1 = application
  L4_1 = L4_1.app
  L5_1 = L4_1
  L4_1 = L4_1.IsAlphaBuild
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L3_1.env = "alpha"
  end
end
L4_1 = "[iap]"
L5_1 = {}
L6_1 = 7
L7_1 = 14
L5_1[1] = L6_1
L5_1[2] = L7_1
L6_1 = "BattleArena_PurchaseFirst%days%d"

function L7_1(A0_2)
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

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L4_1
  L4_2 = "create"
  L5_2 = A1_2.platform
  L6_2 = L3_1.env
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._platform_iap = A1_2
  L2_2 = A0_2._platform_iap
  L2_2 = L2_2.product_platform
  if not L2_2 then
    L2_2 = A0_2._platform_iap
    L2_2 = L2_2.platform
  end
  A0_2.product_platform = L2_2
  L2_2 = A0_2._platform_iap
  L2_2.delegate = A0_2
  L2_2 = {}
  A0_2._restored_payments = L2_2
  L2_2 = {}
  A0_2._products_info = L2_2
  L2_2 = {}
  A0_2._wait_purchase = L2_2
  L2_2 = {}
  A0_2._localized_price = L2_2
  L2_2 = {}
  A0_2._processed_payments = L2_2
end

L3_1._init = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2._platform_iap
  if L1_2 then
    L1_2 = A0_2._platform_iap
    L1_2 = L1_2.check_payments_available
    if L1_2 then
      L1_2 = A0_2._platform_iap
      L1_2 = L1_2.check_payments_available
      return L1_2()
    end
  end
  L1_2 = true
  return L1_2
end

L3_1.check_payments_available = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L4_1
  L4_2 = "start"
  L5_2 = A0_2._platform_iap
  L5_2 = L5_2.platform
  L6_2 = L3_1.env
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._ctx = A1_2
  L2_2 = A0_2._platform_iap
  L2_2 = L2_2.init
  L2_2()
  L2_2 = A0_2._platform_iap
  L2_2 = L2_2.restore_payments
  L2_2()
  L3_2 = A0_2
  L2_2 = A0_2.load_all_products
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_restored_payments
  L2_2(L3_2)
end

L3_1.start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L3_1.get_transaction_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if not A1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = json
  L2_2 = L2_2.decode
  L3_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L2_2.at
  L5_2 = type
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 ~= "number" then
    L5_2 = nil
    return L5_2
  end
  return L4_2
end

L3_1.get_transaction_purchased_at = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.env
  if L2_2 then
    L2_2 = "by_"
    L3_2 = A0_2.product_platform
    L4_2 = "_product_id_"
    L5_2 = L3_1.env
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
  L4_2 = A0_2.product_platform
  L5_2 = "_product_id"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2[A1_2]
  return L2_2
end

L3_1.get_product_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.env
  if L2_2 then
    L2_2 = A0_2.product_platform
    L3_2 = "_product_id_"
    L4_2 = L3_1.env
    L2_2 = L2_2 .. L3_2 .. L4_2
    L3_2 = A1_2[L2_2]
    if L3_2 then
      L3_2 = A1_2[L2_2]
      if L3_2 ~= "" then
        L3_2 = A1_2[L2_2]
        return L3_2
      end
    end
  end
  L2_2 = A0_2.product_platform
  L3_2 = "_product_id"
  L2_2 = L2_2 .. L3_2
  L2_2 = A1_2[L2_2]
  return L2_2
end

L3_1.get_product_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_product_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._products_info
  L3_2 = L3_2[L2_2]
  return L3_2
end

L3_1.get_product_info = L8_1

function L8_1(A0_2, A1_2)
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
    L6_2 = L4_1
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

L3_1.get_stat_info = L8_1

function L8_1(A0_2, A1_2)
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
  L7_2 = A0_2._platform_iap
  L7_2 = L7_2.sandbox
  L6_2.sandbox = L7_2
  L7_2 = A0_2._platform_iap
  L7_2 = L7_2.type
  L6_2.type = L7_2
  L6_2.currency = L3_2
  L6_2.currency_amount = L4_2
  return L5_2, L6_2
end

L3_1.get_transaction_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_product_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 or L2_2 == "" then
    L3_2 = false
    L4_2 = "unknown_product"
    L5_2 = A1_2.id
    return L3_2, L4_2, L5_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.platform_iap_ready
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "platform_iap_not_init"
    L5_2 = L2_2
    return L3_2, L4_2, L5_2
  end
  L3_2 = A0_2._platform_iap
  L3_2 = L3_2.wait_ready_iap
  if L3_2 then
    L3_2 = A0_2._platform_iap
    L3_2 = L3_2.wait_ready_iap
    L3_2 = L3_2()
    if not L3_2 then
      L3_2 = false
      L4_2 = "purchase failed"
      L5_2 = L2_2
      return L3_2, L4_2, L5_2
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.wait_product_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.invalid
    if not L4_2 then
      goto lbl_45
    end
  end
  L4_2 = false
  L5_2 = "invalid_product"
  L6_2 = L2_2
  do return L4_2, L5_2, L6_2 end
  ::lbl_45::
  L4_2 = true
  return L4_2
end

L3_1.can_purchase_item = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L5_2 = L4_1
  L6_2 = "purchase_item"
  L7_2 = A1_2.id
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_product_id
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 or L4_2 == "" then
    L5_2 = false
    L6_2 = "unknown_product"
    return L5_2, L6_2
  end
  A0_2._active_purchase_product_id = L4_2
  L5_2 = A0_2._wait_purchase
  L5_2[L4_2] = nil
  L5_2 = A0_2._platform_iap
  L5_2 = L5_2.purchase_product
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = L4_1
  L9_2 = "iap_purchase"
  L10_2 = tostring
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L11_2 = tostring
  L12_2 = L6_2
  L11_2, L12_2 = L11_2(L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  if L5_2 then
    L7_2 = type
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    if L7_2 == "string" and L5_2 == "failed" then
      A0_2._active_purchase_product_id = nil
      L7_2 = false
      L8_2 = "purchase failed"
      L9_2 = L4_2
      return L7_2, L8_2, L9_2
    end
    L7_2 = type
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    if L7_2 == "string" then
      L7_2 = re
      if L7_2 == "delayed" then
        A0_2._active_purchase_product_id = nil
        L7_2 = false
        L8_2 = "delayed"
        L9_2 = L4_2
        return L7_2, L8_2, L9_2
      end
    end
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = L4_1
    L9_2 = "wait purchase"
    L10_2 = L5_2
    L11_2 = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    while true do
      L8_2 = A0_2
      L7_2 = A0_2.wait_purchase
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_2.state
      if L8_2 then
        L8_2 = L7_2.state
        if L8_2 == "failed" then
          A0_2._active_purchase_product_id = nil
          L8_2 = false
          L9_2 = "purchase failed"
          L10_2 = L4_2
          return L8_2, L9_2, L10_2
        else
          L8_2 = L7_2.state
          if L8_2 == "canceled" then
            A0_2._active_purchase_product_id = nil
            L8_2 = false
            L9_2 = "canceled"
            L10_2 = L4_2
            return L8_2, L9_2, L10_2
          else
            L8_2 = L7_2.state
            if L8_2 == "purchased" then
              A0_2._active_purchase_product_id = nil
              L9_2 = A0_2
              L8_2 = A0_2.get_stat_info
              L10_2 = A1_2
              L8_2, L9_2 = L8_2(L9_2, L10_2)
              L10_2 = {}
              L11_2 = A1_2.id
              L10_2.product_id = L11_2
              L11_2 = L7_2.transaction
              L10_2.transaction = L11_2
              L11_2 = A0_2._platform_iap
              L11_2 = L11_2.sandbox
              L10_2.sandbox = L11_2
              L11_2 = A0_2._platform_iap
              L11_2 = L11_2.type
              L10_2.type = L11_2
              L10_2.currency = L8_2
              L10_2.currency_amount = L9_2
              L11_2 = "purchased"
              L12_2 = L4_2
              return L10_2, L11_2, L12_2
            else
              L8_2 = L7_2.state
              if L8_2 == "purchasing" then
                L8_2 = A0_2._wait_purchase
                L8_2[L4_2] = nil
              else
                L8_2 = L7_2.state
                if L8_2 == "delayed" then
                  A0_2._active_purchase_product_id = nil
                  L8_2 = false
                  L9_2 = "delayed"
                  L10_2 = L4_2
                  return L8_2, L9_2, L10_2
                else
                  L8_2 = log
                  L8_2 = L8_2.error
                  L9_2 = "unknown status : "
                  L10_2 = L7_2.state
                  L8_2(L9_2, L10_2)
                  A0_2._active_purchase_product_id = nil
                  L8_2 = false
                  L9_2 = L7_2.state
                  L10_2 = L4_2
                  return L8_2, L9_2, L10_2
                end
              end
            end
          end
        end
      end
      L8_2 = coroutine
      L8_2 = L8_2.yield
      L8_2()
    end
  else
    A0_2._active_purchase_product_id = nil
    if L6_2 and L6_2 == "already_purchased" then
      L8_2 = A0_2
      L7_2 = A0_2.restore_payments
      L9_2 = A2_2
      L7_2(L8_2, L9_2)
    end
  end
  L7_2 = false
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = "unknown"
  end
  L9_2 = L4_2
  return L7_2, L8_2, L9_2
end

L3_1.purchase_item = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = L4_1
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
  L6_2 = L4_1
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
  L6_2 = A0_2._platform_iap
  L6_2 = L6_2.confirm_purchase
  L7_2 = L3_2
  L8_2 = L5_2.subscription
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = L7_1
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L9_2 = log
  L9_2 = L9_2.info
  L10_2 = L4_1
  L11_2 = "confirm_purchase:"
  L12_2 = L4_2
  L13_2 = "result:"
  L14_2 = L6_2
  L15_2 = L7_2
  L16_2 = "valid:"
  L17_2 = A2_2
  L18_2 = L8_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  if L6_2 and A2_2 then
    L9_2 = A0_2._products_info
    L9_2 = L9_2[L4_2]
    if L9_2 then
      L10_2 = L9_2.valid
      if L10_2 then
        goto lbl_134
      end
    end
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.report_error
    L12_2 = "not found product_info "
    L13_2 = L4_2
    L12_2 = L12_2 .. L13_2
    L13_2 = "IAP"
    L14_2 = {}
    L15_2 = {}
    L16_2 = "iap"
    L17_2 = 0
    L18_2 = "confirm_purchase"
    L15_2[1] = L16_2
    L15_2[2] = L17_2
    L15_2[3] = L18_2
    L14_2[1] = L15_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
    do return end
    ::lbl_134::
    L11_2 = A0_2
    L10_2 = A0_2.get_stat_info
    L12_2 = L5_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.donate
    L14_2 = {}
    L14_2.product_id = L4_2
    L15_2 = L2_1.donate_type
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
    L14_2.currency_code = L10_2
    L14_2.stat_cost = L11_2
    L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.get_user_creation_time
    L12_2 = L12_2(L13_2)
    L14_2 = A0_2
    L13_2 = A0_2.send_portal_gtm_events
    L15_2 = L12_2
    L16_2 = "USD"
    L17_2 = math
    L17_2 = L17_2.floor
    L18_2 = L5_2.price
    L18_2 = L18_2 * 100
    L17_2 = L17_2(L18_2)
    L17_2 = L17_2 / 100
    L18_2 = L4_2
    L19_2 = L8_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L13_2 = A0_2._platform_iap
    L13_2 = L13_2.platform
    if L13_2 == "fb" then
      L14_2 = A0_2
      L13_2 = A0_2.send_gtm_track_event
      L15_2 = L12_2
      L16_2 = L10_2
      L17_2 = math
      L17_2 = L17_2.floor
      L18_2 = L11_2 / 100
      L17_2 = L17_2(L18_2)
      L18_2 = L4_2
      L19_2 = L8_2
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    end
    L13_2 = A0_2._platform_iap
    L13_2 = L13_2.appsflyer_log_event
    if not L13_2 then
      L13_2 = application
      L13_2 = L13_2.use_appsflyer
      if not L13_2 then
        goto lbl_222
      end
    end
    L13_2 = log
    L13_2 = L13_2.info
    L14_2 = "appsflyer_log_event"
    L13_2(L14_2)
    L13_2 = application
    L13_2 = L13_2.app
    L14_2 = L13_2
    L13_2 = L13_2.CallExtension
    L15_2 = "appsflyer_log_event"
    L16_2 = json
    L16_2 = L16_2.encode
    L17_2 = {}
    L17_2.event = "af_purchase"
    L18_2 = {}
    L18_2.af_currency = L10_2
    L19_2 = L11_2 * 0.01
    L18_2.af_revenue = L19_2
    L18_2.af_content_id = L4_2
    L18_2.af_quantity = 1
    L18_2.af_order_id = L8_2
    L18_2.af_receipt_id = L8_2
    L17_2.params = L18_2
    L16_2, L17_2, L18_2, L19_2 = L16_2(L17_2)
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  end
  ::lbl_222::
end

L3_1.confirm_purchase = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.localized_price
  if L2_2 then
    L2_2 = A1_2.localized_price
    if L2_2 ~= "" then
      L2_2 = L1_1.donate
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.get_product_def
        L4_2 = A1_2.product_id
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L3_2 = "format_"
          L4_2 = A0_2.product_platform
          L5_2 = "_price"
          L3_2 = L3_2 .. L4_2 .. L5_2
          L4_2 = A0_2._localized_price
          L5_2 = L2_2.id
          L6_2 = L1_1[L3_2]
          if L6_2 then
            L6_2 = L1_1[L3_2]
            L7_2 = L1_1
            L8_2 = {}
            L9_2 = A1_2.localized_price
            L8_2.localized_price = L9_2
            L9_2 = A1_2.price
            L8_2.price = L9_2
            L9_2 = A1_2.currency_code
            L8_2.currency = L9_2
            L6_2 = L6_2(L7_2, L8_2)
            if L6_2 then
              goto lbl_37
            end
          end
          L6_2 = A1_2.localized_price
          ::lbl_37::
          L4_2[L5_2] = L6_2
        else
          L3_2 = log
          L3_2 = L3_2.error
          L4_2 = L4_1
          L5_2 = "unknown_product"
          L6_2 = A1_2.product_id
          L3_2(L4_2, L5_2, L6_2)
        end
      end
    end
  end
end

L3_1.set_localized_price = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._platform_iap
  L2_2 = L2_2.default_localized_price
  if L2_2 then
    L2_2 = A0_2._platform_iap
    L2_2 = L2_2.default_localized_price
    L3_2 = A1_2.price
    return L2_2(L3_2)
  end
  L2_2 = string
  L2_2 = L2_2.format
  L3_2 = "$%0.2f"
  L4_2 = A1_2.price
  return L2_2(L3_2, L4_2)
end

L3_1.default_localized_price = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._localized_price
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.default_localized_price
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L3_1.get_localized_price = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_product_id
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 and L7_2 ~= "" then
      L8_2 = A0_2._localized_price
      L9_2 = L6_2.id
      L8_2 = L8_2[L9_2]
      if not L8_2 then
        L8_2 = false
        return L8_2
      end
    end
  end
  L2_2 = true
  return L2_2
end

L3_1.is_localized_price_loaded = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L7_2.valid = true
    L8_2 = A0_2._products_info
    L9_2 = L7_2.product_id
    L8_2[L9_2] = L7_2
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = L4_1
    L10_2 = "info for ["
    L11_2 = L7_2.product_id
    L12_2 = "]"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = L0_1.tostring
    L12_2 = L7_2
    L11_2, L12_2 = L11_2(L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = A0_2
    L8_2 = A0_2.set_localized_price
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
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
    L9_2 = L4_1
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
    L5_2 = "Invalid products"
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

L3_1.on_products_loaded = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.add_restored_payment
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_restored_payments
  L2_2(L3_2)
end

L3_1.on_restored_payment = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.check_transaction
  L4_2 = A1_2.transaction
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = L4_1
    L4_2 = "invalid transaction, skip add"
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
        L8_2 = L4_1
        L9_2 = "add_restored_payment skip, already added"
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
        L8_2 = L4_1
        L9_2 = "add_restored_payment skip, already processed"
        L10_2 = A1_2.product_id
        L7_2(L8_2, L9_2, L10_2)
        return
      end
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L4_1
  L4_2 = "add_restored_payment"
  L5_2 = A1_2.product_id
  L6_2 = A1_2.id
  L7_2 = L7_1
  L8_2 = A1_2.transaction
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2._restored_payments
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.add_restored_payment = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = L4_1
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
      L5_2 = L4_1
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
    L5_2 = L4_1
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
    L5_2 = L4_1
    L6_2 = "inactive, try restore"
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.restore_payments
    L4_2(L5_2)
  end
  ::lbl_57::
end

L3_1.on_product_purchased = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._products_info
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L10_2 = A0_2._products_info
      L11_2 = {}
      L11_2.pending = true
      L10_2[L8_2] = L11_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = L9_2.invalid
      if L10_2 then
      else
        L10_2 = L9_2.pending
        if L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L3_2
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
        else
          L10_2 = L9_2.valid
          if L10_2 then
          end
        end
      end
    end
  end
  if A2_2 then
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A0_2._platform_iap
      L4_2 = L4_2.load_subscriptions
      if L4_2 then
        L4_2 = A0_2._platform_iap
        L4_2 = L4_2.load_subscriptions
        L5_2 = L3_2
        L4_2(L5_2)
      end
    end
  else
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A0_2._platform_iap
      L4_2 = L4_2.load_products
      L5_2 = L3_2
      L4_2(L5_2)
    end
  end
end

L3_1.load_products = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_on_sale
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L4_1
  L4_2 = "reload info for"
  L5_2 = L0_1.tostring
  L6_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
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
        if L9_2 then
          L9_2 = L8_1
          L10_2 = L8_2
          L9_2 = L9_2(L10_2)
          if not L9_2 then
            goto lbl_46
          end
        end
        L8_2.pending = true
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      end
    end
    ::lbl_46::
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2._platform_iap
    L3_2 = L3_2.load_products
    L4_2 = L2_2
    L3_2(L4_2)
  end
end

L3_1.reload_products = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.donate
  if L1_2 then
    L1_2 = {}
    L2_2 = {}
    L3_2 = pairs
    L4_2 = L1_1.donate
    L4_2 = L4_2.by_id
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.get_product_id
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L7_2.disabled
      if not L9_2 then
        if L8_2 and L8_2 ~= "" then
          L9_2 = L7_2.subscription
          if L9_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L2_2
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          else
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L1_2
            L11_2 = L8_2
            L9_2(L10_2, L11_2)
          end
        end
      else
        L9_2 = log
        L9_2 = L9_2.debug
        L10_2 = L4_1
        L11_2 = "skip loading disabled product"
        L12_2 = L8_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.load_products
    L5_2 = L1_2
    L6_2 = false
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.load_products
    L5_2 = L2_2
    L6_2 = true
    L3_2(L4_2, L5_2, L6_2)
  end
end

L3_1.load_all_products = L9_1

function L9_1(A0_2, A1_2)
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

L3_1.wait_product_info = L9_1

function L9_1(A0_2, A1_2)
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

L3_1.wait_purchase = L9_1

function L9_1(A0_2)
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

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2._ctx
  if not L1_2 then
    return
  end
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A0_2._restored_payments
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.product_id
    L10_2 = A0_2._products_info
    L10_2 = L10_2[L9_2]
    L11_2 = L7_1
    L12_2 = L8_2.transaction
    L11_2 = L11_2(L12_2)
    if not L10_2 then
      L13_2 = A0_2
      L12_2 = A0_2.get_product_def
      L14_2 = L9_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L13_2 = L12_2.subscription
        if L13_2 then
          L2_2[L9_2] = true
          L13_2 = log
          L13_2 = L13_2.info
          L14_2 = L4_1
          L15_2 = "load subscription info for"
          L16_2 = L9_2
          L17_2 = L11_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
        else
          L1_2[L9_2] = true
          L13_2 = log
          L13_2 = L13_2.info
          L14_2 = L4_1
          L15_2 = "load product info for"
          L16_2 = L9_2
          L17_2 = L11_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
        end
      else
        L13_2 = log
        L13_2 = L13_2.info
        L14_2 = L4_1
        L15_2 = "not found product_def for transaction"
        L16_2 = L9_2
        L17_2 = L11_2
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    else
      L12_2 = L10_2.valid
      if L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L3_2
        L14_2 = L8_2
        L12_2(L13_2, L14_2)
      else
        L12_2 = log
        L12_2 = L12_2.info
        L13_2 = L4_1
        L14_2 = "invalid product info for"
        L15_2 = L9_2
        L16_2 = L11_2
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
  L4_2 = next
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.load_products
    L6_2 = L9_1
    L7_2 = L1_2
    L6_2 = L6_2(L7_2)
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = next
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.load_products
    L6_2 = L9_1
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L0_1.remove
      L10_2 = A0_2._restored_payments
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._processed_payments
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.process_iap_restored
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L3_1.check_restored_payments = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._platform_iap
  if L2_2 then
    if not A1_2 then
      L2_2 = A0_2._ctx
      if L2_2 then
        L2_2 = A0_2._ctx
        A1_2 = L2_2.user_id
      end
    end
    L2_2 = A0_2._platform_iap
    L2_2 = L2_2.restore_payments
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

L3_1.restore_payments = L10_1

function L10_1(A0_2, A1_2)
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
    L3_2 = L4_1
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
    L3_2 = L4_1
    L4_2 = "invalid transaction:"
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L3_1.check_transaction = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._platform_iap
  L1_2 = L1_2.is_ready
  if L1_2 then
    L1_2 = A0_2._platform_iap
    L1_2 = L1_2.is_ready
    return L1_2()
  end
  L1_2 = true
  return L1_2
end

L3_1.platform_iap_ready = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  if L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.model
    if L1_2 then
      L1_2 = A0_2._ctx
      L1_2 = L1_2.model
      L1_2 = L1_2.user
      if L1_2 then
        L1_2 = A0_2._ctx
        L1_2 = L1_2.model
        L1_2 = L1_2.user
        L1_2 = L1_2.stats
        L1_2 = L1_2.created_at
        if not L1_2 then
          L1_2 = 0
        end
        return L1_2
      end
    end
  end
  L1_2 = 0
  return L1_2
end

L3_1.get_user_creation_time = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_gtm_event
  L8_2 = {}
  L8_2.event = "Purchase"
  L8_2.value = A3_2
  L8_2.currency = A2_2
  L8_2.transaction_id = A5_2
  L9_2 = {}
  L10_2 = {}
  L10_2.item_name = A4_2
  L9_2[1] = L10_2
  L8_2.items = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_gtm_payment_event_name
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = log
    L12_2 = L12_2.info
    L13_2 = "[iap]"
    L14_2 = "send_gtm_track_event"
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.send_gtm_event
    L14_2 = {}
    L14_2.event = L11_2
    L14_2.amount = A3_2
    L14_2.currency = A2_2
    L12_2(L13_2, L14_2)
  end
end

L3_1.send_gtm_track_event = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2 - A1_2
  L4_2 = L4_2 / 60
  L4_2 = L4_2 / 60
  L4_2 = L4_2 / 24
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L5_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 > L3_2 then
      L10_2 = L6_1
      L11_2 = L10_2
      L10_2 = L10_2.gsub
      L12_2 = "%%days%%"
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L4_2
end

L3_1.get_gtm_payment_event_name = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = "[iap]"
  L8_2 = "send_portal_gtm_event"
  L9_2 = "Purchase"
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = application
  L6_2 = L6_2.app
  L7_2 = L6_2
  L6_2 = L6_2.CallExtension
  L8_2 = "send_fx_gtm_event"
  L9_2 = json
  L9_2 = L9_2.encode
  L10_2 = {}
  L10_2.event = "Purchase"
  L10_2.value = A3_2
  L10_2.currency = A2_2
  L10_2.transaction_id = A5_2
  L11_2 = {}
  L12_2 = {}
  L12_2.item_id = A4_2
  L11_2[1] = L12_2
  L10_2.items = L11_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_gtm_payment_event_name
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = log
    L12_2 = L12_2.info
    L13_2 = "[iap]"
    L14_2 = "send_portal_gtm_event"
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = application
    L12_2 = L12_2.app
    L13_2 = L12_2
    L12_2 = L12_2.CallExtension
    L14_2 = "send_fx_gtm_event"
    L15_2 = json
    L15_2 = L15_2.encode
    L16_2 = {}
    L16_2.event = L11_2
    L16_2.amount = A3_2
    L16_2.currency = A2_2
    L15_2, L16_2 = L15_2(L16_2)
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
end

L3_1.send_portal_gtm_events = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2._platform_iap
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L3_2 = A0_2._platform_iap
    L3_2 = L3_2[A1_2]
    L4_2 = A2_2
    L3_2(L4_2)
  end
end

L3_1.on_response = L10_1

function L10_1()
  local L0_2, L1_2
  L0_2 = platform
  L0_2 = L0_2.os
  if L0_2 == "android" then
    L1_2 = application
    L1_2 = L1_2.is_amazon_build
    if L1_2 then
      L0_2 = "amazon"
    else
      L1_2 = application
      L1_2 = L1_2.is_huawei_build
      if L1_2 then
        L0_2 = "huawei"
      else
        L1_2 = application
        L1_2 = L1_2.is_rustore_build
        if L1_2 then
          L0_2 = "rustore"
        else
          L1_2 = application
          L1_2 = L1_2.is_samsung_build
          if L1_2 then
            L0_2 = "samsung"
          end
        end
      end
    end
  end
  return L0_2
end

L11_1 = {}
L12_1 = application
L12_1 = L12_1.app
L13_1 = L12_1
L12_1 = L12_1.GetBuild
L12_1 = L12_1(L13_1)
L12_1 = 8669 < L12_1
L11_1.android = L12_1
L12_1 = L3_1.instance
if not L12_1 then
  L12_1 = require
  L13_1 = "client.iap_manager"
  L12_1 = L12_1(L13_1)
  L13_1 = L10_1
  L13_1 = L13_1()
  L14_1 = L11_1[L13_1]
  if L14_1 then
    L14_1 = require
    L15_1 = "client.fx_native_iap"
    L14_1 = L14_1(L15_1)
    L16_1 = L12_1
    L15_1 = L12_1.add_iap
    L17_1 = L3_1
    L18_1 = L14_1
    L17_1 = L17_1(L18_1)
    L18_1 = L14_1.type
    L15_1(L16_1, L17_1, L18_1)
  end
  L14_1 = require
  L15_1 = "platform.iap"
  L14_1 = L14_1(L15_1)
  L16_1 = L12_1
  L15_1 = L12_1.add_iap
  L17_1 = L3_1
  L18_1 = L14_1
  L17_1 = L17_1(L18_1)
  L18_1 = L14_1.type
  L15_1(L16_1, L17_1, L18_1)
  L15_1 = L3_1.get_transaction_id
  L12_1.get_transaction_id = L15_1
  L15_1 = L3_1.get_transaction_purchased_at
  L12_1.get_transaction_purchased_at = L15_1
  L3_1.instance = L12_1
end
L12_1 = L3_1.instance
return L12_1
