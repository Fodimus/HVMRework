local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "choose_pass_sale_modal"

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_new.layout"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.sale_popup = L1_2
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_subheader"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.reward_header_text
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = ""
  end
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_sale_available
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.buyed_pass_id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass_shadow"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advance_pass_shadow"
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.pass_donate_id
    L5_2 = L5_2(L6_2)
    L5_2 = L2_2 ~= L5_2
    L3_2.visible = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.advance_pass_donate_id
    L5_2 = L5_2(L6_2)
    L5_2 = L2_2 ~= L5_2
    L4_2.visible = L5_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_ribbon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  elseif L1_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_text"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.sale_benefit
    L6_2 = L6_2(L7_2)
    L7_2 = "%"
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_ribbon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L3_2.visible = true
    L4_2.visible = false
    L6_2 = L3_2
    L5_2 = L3_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.sale_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget_vert
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["event_pass.descr_sale"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "sale_ribbon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L3_2.visible = false
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_pass_rewards
  L5_2(L6_2)
end

L9_1.fill_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L3_2 = A0_2.is_sale_available
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.buyed_pass_id
  L4_2, L5_2 = L4_2(L5_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "activate"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "activate_text"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = not L4_2 or L4_2 ~= A2_2
  L6_2.visible = L8_2
  L8_2 = L4_2 or L8_2
  L8_2 = L4_2 and L4_2 == A2_2
  L7_2.visible = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.pass_donate_id
  L8_2 = L8_2(L9_2)
  if A2_2 == L8_2 then
    L9_2 = L6_2
    L8_2 = L6_2.changeWidgetSkin
    if L3_2 or L4_2 then
      L10_2 = "nx_common_gray_button"
      if L10_2 then
        goto lbl_38
      end
    end
    L10_2 = "nx_common_gold_button"
    ::lbl_38::
    L8_2(L9_2, L10_2)
    L8_2 = L9_1.baseclass
    L8_2 = L8_2.setup_buy_button
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
  elseif L4_2 then
    if L4_2 ~= A2_2 then
      L9_2 = L6_2
      L8_2 = L6_2.changeWidgetSkin
      L10_2 = "nx_common_gray_button"
      L8_2(L9_2, L10_2)
      L9_2 = L6_2
      L8_2 = L6_2.findWidget
      L10_2 = "red_line"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = L9_1.baseclass
      L8_2 = L8_2.setup_buy_button
      L9_2 = A0_2
      L10_2 = A1_2
      L11_2 = A2_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L8_2 = L4_1.donate
      L8_2 = L8_2.by_id
      if L5_2 then
        L10_2 = A0_2
        L9_2 = A0_2.pass_donate_id
        L9_2 = L9_2(L10_2)
        if L9_2 then
          goto lbl_74
        end
      end
      L10_2 = A0_2
      L9_2 = A0_2.advance_pass_donate_id
      L9_2 = L9_2(L10_2)
      ::lbl_74::
      L8_2 = L8_2[L9_2]
      L10_2 = A1_2
      L9_2 = A1_2.findWidget
      L11_2 = "vip_text"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["vip_shop.base_gems_format"]
      L13_2 = L6_1.int_to_string
      L14_2 = L8_2.vip_points
      L13_2 = L13_2(L14_2)
      L11_2.points = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L9_2.caption = L10_2
    end
  elseif L3_2 then
    L9_2 = L6_2
    L8_2 = L6_2.changeWidgetSkin
    L10_2 = "nx_sale_gold_button"
    L8_2(L9_2, L10_2)
    L8_2 = L4_1.donate
    L8_2 = L8_2.by_id
    L10_2 = A0_2
    L9_2 = A0_2.pass_donate_id
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2[L9_2]
    L9_2 = L4_1.donate
    L9_2 = L9_2.by_id
    L11_2 = A0_2
    L10_2 = A0_2.advance_pass_donate_id
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2[L10_2]
    L11_2 = A1_2
    L10_2 = A1_2.findWidget
    L12_2 = "vip_text"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["vip_shop.base_gems_format"]
    L14_2 = L6_1.int_to_string
    L15_2 = L8_2.vip_points
    L14_2 = L14_2(L15_2)
    L12_2.points = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
    L11_2 = L6_2
    L10_2 = L6_2.findSkinWidget
    L12_2 = "price"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L5_1
    L12_2 = L11_2
    L11_2 = L11_2.get_localized_price
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.caption = L11_2
    L11_2 = L6_2
    L10_2 = L6_2.findWidget
    L12_2 = "red_line"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L6_2
    L11_2 = L6_2.findSkinWidget
    L13_2 = "old_price"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L5_1
    L13_2 = L12_2
    L12_2 = L12_2.get_localized_price
    L14_2 = L9_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.caption = L12_2
    L12_2 = L11_2.textSize
    L12_2 = L12_2.width
    L12_2 = L12_2 + 10
    L10_2.visible = true
    L13_2 = {}
    L14_2 = L12_2
    L15_2 = L10_2.size
    L15_2 = L15_2.height
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L10_2.size = L13_2
    L13_2 = {}
    L14_2 = L6_2.size
    L14_2 = L14_2.width
    L15_2 = L10_2.size
    L15_2 = L15_2.width
    L14_2 = L14_2 - L15_2
    L14_2 = L14_2 / 2
    L15_2 = L10_2.position
    L15_2 = L15_2.top
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L10_2.position = L13_2
    L13_2 = L7_1.setup_button_click
    L14_2 = L6_2
    
    function L15_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.buy_pass
      L2_3 = A1_2
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.pass_donate_id
      L3_3, L4_3 = L3_3(L4_3)
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    
    L13_2(L14_2, L15_2)
  else
    L9_2 = L6_2
    L8_2 = L6_2.changeWidgetSkin
    L10_2 = "nx_common_gold_button"
    L8_2(L9_2, L10_2)
    L8_2 = L9_1.baseclass
    L8_2 = L8_2.setup_buy_button
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "red_line"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
end

L9_1.setup_buy_button = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.fill_pass_rewards = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L9_1.is_sale_available = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = ""
  return L1_2
end

L9_1.sale_benefit = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.buyed_pass_id = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = ""
  return L1_2
end

L9_1.reward_header_text = L10_1
return L9_1
