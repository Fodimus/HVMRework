local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.is_avalible = A3_2
  L4_2 = A2_2.free_id
  A0_2.id = L4_2
  A0_2.def = A2_2
  A0_2.window = A1_2
  L4_2 = A2_2.rewards
  L4_2 = L4_2[1]
  A0_2.reward = L4_2
  L4_2 = A2_2.converter_stones
  A0_2.converter_stones = L4_2
  L4_2 = A2_2.silver_tickets
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.silver_tickets = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_layout
  L4_2 = L4_2(L5_2)
  A0_2.layout = L4_2
  A0_2.height = 126
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  if not L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = assert
    L6_2 = A0_2.layout
    L7_2 = "need layout"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ""
    L7_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    A0_2.root = L3_2
    L3_2 = A0_2.root
    L3_2 = L3_2.width
    A0_2.width = L3_2
    L3_2 = A0_2.root
    L4_2 = {}
    L5_2 = A0_2.width
    L6_2 = A0_2.height
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.size = L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_layout
  L3_2(L4_2)
  L3_2 = A0_2.root
  L3_2.position = A1_2
  L3_2 = A0_2.root
  L3_2 = L3_2.width
  A0_2.width = L3_2
end

L6_1.update_layout = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.event_sale
  L4_2 = L3_2
  L3_2 = L3_2.avalible_free
  L5_2 = A0_2.id
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.is_avalible = L3_2
end

L6_1.update_data = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = "ui/actions/event_sale/event_sale_free.layout"
  return L1_2
end

L6_1.get_layout = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L4_2 = L1_2
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_common_info
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heap_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.reward
  if L4_2 then
    L4_2 = A0_2.reward
    L4_2 = L4_2.type
  end
  if L4_2 then
    L3_2.visible = true
    L2_2.visible = false
    L5_2 = L2_1.fill_season_reward
    L6_2 = L3_2
    L7_2 = {}
    L7_2.reward_type = L4_2
    L8_2 = A0_2.reward
    L8_2 = L8_2.tag
    L7_2.reward_tag = L8_2
    L8_2 = A0_2.is_avalible
    L8_2 = not L8_2
    L7_2.completed = L8_2
    L8_2 = A0_2.reward
    L8_2 = L8_2.id
    L7_2.reward_id = L8_2
    L8_2 = A0_2.reward
    L8_2 = L8_2.amount
    L7_2.reward_amount = L8_2
    L8_2 = {}
    L9_2 = A0_2.multistate
    L8_2.multistate = L9_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L3_2.visible = false
    L2_2.visible = true
    L5_2 = application
    L5_2 = L5_2.resources
    L6_2 = L5_2
    L5_2 = L5_2.GetDelayedImage
    L7_2 = "gamedata/art/purchase_icons/"
    L8_2 = A0_2.def
    L8_2 = L8_2.icon
    L9_2 = ".nxi"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.image = L5_2
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "price_tb"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_available
  L6_2 = L6_2(L7_2)
  L5_2.stateSelected = L6_2
end

L6_1.fill_layout = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "price_tb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "element_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "element_name_tb"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "action.event_sale.free_price_"
  L6_2 = A0_2.id
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "gems_all_tb"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_points_tb"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L2_2.selected = false
  L1_2.visible = true
  L4_2 = A0_2
  L3_2 = A0_2.get_price_caption
  L3_2 = L3_2(L4_2)
  L1_2.caption = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_tickets
  L3_2(L4_2)
end

L6_1.fill_common_info = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "onetime_text"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.silver_tickets
    if 0 < L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.changeWidgetSkin
      L4_2 = "nx_label_h3"
      L2_2(L3_2, L4_2)
      L2_2 = "+"
      L3_2 = L3_1.int_to_string
      L4_2 = A0_2.silver_tickets
      L3_2 = L3_2(L4_2)
      L4_2 = TRSTR
      L4_2 = L4_2.icon_silver_tickets
      L2_2 = L2_2 .. L3_2 .. L4_2
      L1_2.caption = L2_2
      L1_2.visible = true
  end
  else
    L1_2.visible = false
  end
end

L6_1.fill_tickets = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.def
  L1_2 = L1_2.free_price
  if 0 < L1_2 then
    L1_2 = A0_2.is_avalible
    if L1_2 then
      L1_2 = L1_1.instance
      L2_2 = L1_2.model
      L2_2 = L2_2.user
      L2_2 = L2_2.resources
      L2_2 = L2_2.gems
      L3_2 = A0_2.def
      L3_2 = L3_2.free_price
      if L2_2 < L3_2 then
        L3_2 = L5_1.colors
        L3_2 = L3_2.insufficient
        if L3_2 then
          goto lbl_22
        end
      end
      L3_2 = "#ffffff"
      ::lbl_22::
      L4_2 = L3_2
      L5_2 = L3_1.int_to_string
      L6_2 = A0_2.def
      L6_2 = L6_2.free_price
      L5_2 = L5_2(L6_2)
      L6_2 = "#ffffff"
      L7_2 = TRSTR
      L7_2 = L7_2.icon_gems
      L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
      return L4_2
  end
  else
    L1_2 = A0_2.is_avalible
    if L1_2 then
      L1_2 = TRSTR
      L1_2 = L1_2.take
      if L1_2 then
        goto lbl_42
      end
    end
    L1_2 = TRSTR
    L1_2 = L1_2["islands.chest.got"]
    ::lbl_42::
    return L1_2
  end
end

L6_1.get_price_caption = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_avalible
  return L1_2
end

L6_1.is_available = L7_1

function L7_1(A0_2)
  local L1_2
end

L6_1.get_popup_text = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.try_buy
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_price_popup
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "price_tb"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L6_1.on_click = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.try_buy
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.show_popup
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "price_tb"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["action.event_sale.bought.popup"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L6_1.on_icon_click = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = A0_2.def
  L4_2 = L4_2.free_price
  if L3_2 < L4_2 then
    L4_2 = L4_1.need_more_gems
    L5_2 = {}
    L6_2 = A0_2.def
    L6_2 = L6_2.free_price
    L5_2.cost = L6_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_common_info
      L0_3(L1_3)
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
  else
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.on_buy_item
    L6_2 = A0_2
    L7_2 = A1_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L6_1.try_buy = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["action.event_sale.bought.popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L6_1.show_price_popup = L7_1
return L6_1
