local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.vip.vip_cell_donate"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L3_1
L7_1 = L7_1(L8_1)
L8_1 = {}
L8_1.black_fr = "ng_shop_sale_gold"

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A2_2.donate
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.window = A1_2
  L4_2 = A2_2.rewards
  L4_2 = L4_2[1]
  A0_2.reward = L4_2
  L4_2 = A2_2.purchase_count
  A0_2.purchase_count = L4_2
  L4_2 = A2_2.silver_tickets
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.silver_tickets = L4_2
  L4_2 = A2_2.converter_stones
  A0_2.converter_stones = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.check_quantum_converter
  L4_2 = L4_2(L5_2)
  A0_2.has_quantum_converter = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_layout
  L4_2 = L4_2(L5_2)
  A0_2.layout = L4_2
  L4_2 = A0_2.has_quantum_converter
  if L4_2 then
    L4_2 = 160
    if L4_2 then
      goto lbl_33
    end
  end
  L4_2 = 146
  ::lbl_33::
  A0_2.height = L4_2
  A0_2.config = A2_2
end

L7_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.model
  L3_2 = L3_2.donate
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.state
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.donate_state
  L5_2 = L5_2.available
  if L4_2 == L5_2 then
    L5_2 = A0_2.window
    L5_2 = L5_2.action
    L6_2 = L5_2.start_at
    if not L6_2 then
      L6_2 = 0
    end
    L7_2 = A0_2.purchase_count
    if not L7_2 then
      L7_2 = 1
    end
    L9_2 = L3_2
    L8_2 = L3_2.get_purchases_from
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    if L7_2 <= L8_2 then
      L9_2 = L1_1.donate_state
      L4_2 = L9_2.disabled
    end
  end
  A0_2.state = L4_2
  L6_2 = L3_2
  L5_2 = L3_2.gems_all
  L5_2 = L5_2(L6_2)
  A0_2.gems_all = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_localized_price
  L5_2(L6_2)
end

L7_1.update_data = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.has_quantum_converter
  if L1_2 then
    L1_2 = "ui/actions/event_sale/event_sale_cell_big.layout"
    if L1_2 then
      goto lbl_8
    end
  end
  L1_2 = "ui/actions/event_sale/event_sale_cell.layout"
  ::lbl_8::
  return L1_2
end

L7_1.get_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "quantum_converter"
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = A0_2.converter_stones
    if L3_2 then
      L3_2 = A0_2.converter_stones
      L3_2 = 0 < L3_2
    end
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L7_1.check_quantum_converter = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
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
    L5_2 = L4_1.fill_season_reward
    L6_2 = L3_2
    L7_2 = {}
    L7_2.reward_type = L4_2
    L8_2 = A0_2.reward
    L8_2 = L8_2.tag
    L7_2.reward_tag = L8_2
    L8_2 = A0_2.state
    L9_2 = L1_1.donate_state
    L9_2 = L9_2.available
    L8_2 = L8_2 ~= L9_2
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
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "old_price_tb"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
end

L7_1.fill_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.fill_common_info
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_quantum_converter
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_tickets
  L1_2(L2_2)
end

L7_1.fill_common_info = L9_1

function L9_1(A0_2)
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
      L3_2 = L6_1.int_to_string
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

L7_1.fill_tickets = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.has_quantum_converter
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gems_all_tb"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "converter_stones"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.converter_stones
    if L3_2 then
      L3_2 = "#ffffff+"
      L4_2 = tostring
      L5_2 = A0_2.converter_stones
      L4_2 = L4_2(L5_2)
      L5_2 = TRSTR
      L5_2 = L5_2.icon_converter_stone
      L3_2 = L3_2 .. L4_2 .. L5_2
      L2_2.caption = L3_2
      L3_2 = L2_2.position
      L4_2 = MyGUI
      L4_2 = L4_2.IntPoint
      L5_2 = L1_2.left
      L5_2 = L5_2 - 2
      L6_2 = L1_2.bottom
      L4_2 = L4_2(L5_2, L6_2)
      L2_2.position = L4_2
    end
  end
end

L7_1.setup_quantum_converter = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L1_1.donate_state
  L2_2 = L2_2.available
  L1_2 = L1_2 == L2_2
  return L1_2
end

L7_1.is_available = L9_1

function L9_1(A0_2)
  local L1_2
end

L7_1.get_popup_text = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.on_purchase_item
    L4_2 = A0_2
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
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

L7_1.on_icon_click = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "price_tb"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.on_purchase_item
    L4_2 = A0_2
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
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

L7_1.on_click = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["action.event_sale.bought.popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.show_price_popup = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hot"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  if A1_2 then
    L2_2 = A0_2.config
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "pink_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2.sale_skin
    if L4_2 and L3_2 then
      L4_2 = L2_2.sale_skin
      L4_2 = L8_1[L4_2]
      if L4_2 then
        L6_2 = L3_2
        L5_2 = L3_2.changeWidgetSkin
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
        L6_2 = L3_2
        L5_2 = L3_2.findWidget
        L7_2 = "hot_count"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = L5_2
        L5_2 = L5_2.setProperty
        L7_2 = "TextOutlineColour"
        L8_2 = "#000000"
        L5_2(L6_2, L7_2, L8_2)
        L6_2 = L3_2
        L5_2 = L3_2.findWidget
        L7_2 = "hot_count"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = L5_2
        L5_2 = L5_2.setProperty
        L7_2 = "TextColour"
        L8_2 = "#fbe300"
        L5_2(L6_2, L7_2, L8_2)
      end
    end
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "hot_count"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = "x"
    L6_2 = A1_2
    L5_2 = L5_2 .. L6_2
    L4_2.caption = L5_2
  end
end

L7_1.update_hot = L9_1
return L7_1
