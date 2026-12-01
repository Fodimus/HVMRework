local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.iap_credits"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "credits_payment_modal"
L8_1.parent_visible = true

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/vip_shop/credits_payment.layout"
  A0_2._product_def = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.method = nil
  L1_2 = L7_1
  L2_2 = L1_2
  L1_2 = L1_2.get_balance
  L1_2 = L1_2(L2_2)
  L2_2 = L7_1
  L3_2 = L2_2
  L2_2 = L2_2.get_credit_price
  L4_2 = A0_2._product_def
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "not_enough"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "balance"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "descr"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "btn_credits"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "btn_donate"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["iap.credits.balance"]
  L12_2 = L5_1.int_to_string
  L13_2 = L1_2
  L12_2 = L12_2(L13_2)
  L10_2.count = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L5_2.caption = L9_2
  L9_2 = L7_1
  L10_2 = L9_2
  L9_2 = L9_2.get_localized_price
  L11_2 = A0_2._product_def
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.caption = L9_2
  L9_2 = L6_1
  L10_2 = L9_2
  L9_2 = L9_2.get_localized_price
  L11_2 = A0_2._product_def
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.caption = L9_2
  if L1_2 < L2_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["iap.credits.not_enough"]
    L3_2.caption = L9_2
    L3_2.textColour = "#ff2400"
    L7_2.visible = false
    L9_2 = {}
    L10_2 = 80
    L11_2 = L8_2.position
    L11_2 = L11_2.top
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.position = L9_2
    L9_2 = TRSTR
    L9_2 = L9_2["iap.credits.standard_text"]
    L6_2.caption = L9_2
  else
    L9_2 = TRSTR
    L9_2 = L9_2["iap.credits.payment_methods"]
    L3_2.caption = L9_2
    L3_2.textColour = "#ffffff"
    L7_2.visible = true
    L9_2 = TRSTR
    L9_2 = L9_2["iap.credits.select_method"]
    L6_2.caption = L9_2
  end
  L9_2 = L3_1.setup_button_click
  L10_2 = L7_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.credits_click
    L0_3(L1_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L3_1.setup_button_click
  L10_2 = L8_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.donate_click
    L0_3(L1_3)
  end
  
  L9_2(L10_2, L11_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  A0_2.method = "credits"
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.credits_click = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  A0_2.method = "donate"
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.donate_click = L9_1
return L8_1
