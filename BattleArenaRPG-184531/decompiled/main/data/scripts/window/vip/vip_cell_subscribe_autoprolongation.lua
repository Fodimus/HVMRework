local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "window.vip.vip_cell_subscribe"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L3_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.layout = "ui/vip_shop/autoprolongate_subscribe_item_cell.layout"
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "subscribe_descr_tb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.get_vip_shop_subscribe_descr
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L4_2 = true
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "price_tb"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.state
  L2_2 = L1_1.donate_state
  L2_2 = L2_2.active
  if L1_2 ~= L2_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "info_btn"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "info_btn"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.eventMouseButtonClick
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_info_click
      L0_3(L1_3)
    end
    
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "info_btn"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "subscribe_days_left"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L0_1.format
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["subscriptions.autoprolongation_in"]
    L5_2 = A0_2.days_left
    L3_2.days = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L3_1.fill_layout = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.id
  return L1_2
end

L3_1.get_sort_order = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = L1_1.donate_type
  L1_2 = L1_2.pack
  return L1_2
end

L3_1.get_grouping_type = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  L3_2 = L1_1.donate_state
  L3_2 = L3_2.available
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_info_click
    L2_2(L3_2)
  end
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.on_mouse_clicked
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.on_mouse_clicked = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.vip.ios_monthly_subscription_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = A0_2.def
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L3_1.on_info_click = L4_1
return L3_1
