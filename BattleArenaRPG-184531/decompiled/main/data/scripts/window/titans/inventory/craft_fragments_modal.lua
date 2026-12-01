local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.titan_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.select_count_tap_helper"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.parent_visible = true
L10_1.name = "titan_craft_fragments"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/inventory/craft_fragments_window.layout"
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L4_2 = L2_2
  L3_2 = L2_2.get_titan_craft_item_for_fragment
  L5_2 = A1_2.id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.craft = L3_2
  L4_2 = A1_2.id
  A0_2.item_id = L4_2
  A0_2.item_def = A1_2
  L5_2 = L2_2
  L4_2 = L2_2.get_titans_items_count
  L6_2 = A0_2.item_id
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.item_amount = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.item_amount
  L6_2 = A0_2.craft
  L6_2 = L6_2.info
  L6_2 = L6_2.need_fragments
  L5_2 = L5_2 / L6_2
  L4_2 = L4_2(L5_2)
  A0_2.max_craft_count = L4_2
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = 1
  L6_2 = A0_2.max_craft_count
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.craft_count = L4_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.item_amount
  L2_2 = A0_2.craft
  L2_2 = L2_2.info
  L2_2 = L2_2.need_fragments
  L1_2 = L1_2 >= L2_2
  if L1_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_20
    end
  end
  L2_2 = L3_1.colors
  L2_2 = L2_2.insufficient_dark
  ::lbl_20::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "available"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = A0_2.item_amount
  L6_2 = " / "
  L7_2 = A0_2.craft
  L7_2 = L7_2.info
  L7_2 = L7_2.need_fragments
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.get_titan_item_name
  L5_2 = A0_2.item_id
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_price
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "increment"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = L1_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "decrement"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = L1_2
  L3_2 = L6_1.fill_item_layout
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_from"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.item_id
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.fill_item_layout
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_to"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.craft
  L5_2 = L5_2.item_id
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_window
  L3_2(L4_2)
  L3_2 = L8_1
  L4_2 = {}
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "increment"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.increase_btn = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "decrement"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.decrease_btn = L5_2
  L5_2 = A0_2.craft_count
  L4_2.min_value = L5_2
  L5_2 = A0_2.max_craft_count
  L4_2.max_value = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.select_count_helper = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "slider_count"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L3_2.scrollPosition = 0
  L4_2 = A0_2.max_craft_count
  if 0 < L4_2 then
    L3_2.enabled = true
    L4_2 = A0_2.max_craft_count
    L4_2 = L4_2 + 1
    L3_2.scrollRange = L4_2
    L4_2 = A0_2.craft_count
    L3_2.scrollPosition = L4_2
    L5_2 = L3_2
    L4_2 = L3_2.eventScrollChangePosition
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      if A1_3 == 0 then
        A1_3 = 1
      end
      L2_3 = A0_2.select_count_helper
      L3_3 = L2_3
      L2_3 = L2_3.set_external_value
      L4_3 = A1_3
      L2_3(L3_3, L4_3)
    end
    
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2
  L5_2 = A0_2.select_count_helper
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    A0_3.value = A1_3
    L4_2.craft_count = A1_3
    L3_2.scrollPosition = A1_3
    L2_3 = L4_2
    L3_3 = L2_3
    L2_3 = L2_3.update_window
    L2_3(L3_3)
  end
  
  L5_2.set_external_value = L6_2
end

L10_1.on_show = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.max_craft_count
  if L1_2 == 0 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "message_edit"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.InputManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.setKeyFocusWidget
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L10_1.on_count_label_panel_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = tonumber
  L3_2 = string
  L3_2 = L3_2.match
  L4_2 = A1_2.caption
  L5_2 = "%d+"
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = MyGUI
  L3_2 = L3_2.InputManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.resetKeyFocusWidget
  L3_2(L4_2)
  A1_2.caption = ""
  if not L2_2 then
    return
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = 1
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = A0_2.max_craft_count
  L7_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2 = L3_2
  L3_2 = A0_2.select_count_helper
  L4_2 = L3_2
  L3_2 = L3_2.set_external_value
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L10_1.on_message_edit_EditAccept = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.gold
  L2_2 = A0_2.craft
  L2_2 = L2_2.info
  L3_2 = L2_2.price
  L4_2 = L2_2.need_fragments
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.craft_count
  L4_2 = L3_2 * L4_2
  L5_2 = nil
  L6_2 = A0_2.max_craft_count
  if L6_2 < 100 then
    L5_2 = " / "
  else
    L5_2 = "/"
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "count"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.craft_count
  L8_2 = L5_2
  L9_2 = A0_2.max_craft_count
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.caption = L7_2
  L6_2 = A0_2.craft_count
  if 1 <= L6_2 then
    if L1_2 >= L4_2 then
      L6_2 = "#FFFFFF"
      if L6_2 then
        goto lbl_39
      end
    end
    L6_2 = L3_1.colors
    L6_2 = L6_2.insufficient
    ::lbl_39::
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.craft"]
    L8_2 = " "
    L9_2 = L6_2
    L10_2 = L7_1.int_to_string
    L11_2 = L4_2
    L10_2 = L10_2(L11_2)
    L11_2 = " #ffffff"
    L12_2 = TRSTR
    L12_2 = L12_2.icon_gold
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "craft"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.caption = L7_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "craft"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.craft_count
    L9_2 = 1 <= L9_2
    L8_2.enabled = L9_2
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "craft"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.craft"]
    L6_2.caption = L7_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "craft"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = false
  end
end

L10_1.update_window = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.perform_craft
  L2_2(L3_2)
end

L10_1.on_craft_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = A0_2.craft
  L2_2 = L2_2.info
  L3_2 = L2_2.price
  L4_2 = L2_2.need_fragments
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.craft_count
  L4_2 = L3_2 * L4_2
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.gold
  if L4_2 > L5_2 then
    L6_2 = L9_1.need_more_gold
    L7_2 = {}
    L7_2.cost = L4_2
    L6_2(L7_2)
    return
  end
  L6_2 = L5_1.titan_craft_item
  L7_2 = {}
  L8_2 = A0_2.craft
  L8_2 = L8_2.item_id
  L7_2.item_id = L8_2
  L8_2 = A0_2.craft_count
  L7_2.count = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    return
  end
  L7_2 = L6_2.craft_data
  L8_2 = L3_1.spent_titan_items_stat
  L9_2 = {}
  L10_2 = {}
  L11_2 = L7_2.fragment_id
  L10_2.id = L11_2
  L11_2 = L7_2.fragment_amount
  L10_2.amount = L11_2
  L9_2[1] = L10_2
  L10_2 = {}
  L11_2 = "craft"
  L12_2 = L7_2.id
  L10_2.k1 = L12_2
  L10_2[1] = L11_2
  L8_2(L9_2, L10_2)
  L8_2 = L3_1.stat_rewards
  L9_2 = {}
  L10_2 = {}
  L11_2 = L4_1.reward_type
  L11_2 = L11_2.titan_item
  L10_2.type = L11_2
  L11_2 = L7_2.amount
  L10_2.amount = L11_2
  L11_2 = L7_2.id
  L10_2.id = L11_2
  L9_2[1] = L10_2
  L10_2 = "craft"
  L8_2(L9_2, L10_2)
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.spent
  L10_2 = {}
  L10_2.currency = "gold"
  L11_2 = L7_2.price
  L10_2.amount = L11_2
  L11_2 = {}
  L12_2 = "craft"
  L13_2 = L7_2.id
  L11_2.k1 = L13_2
  L11_2[1] = L12_2
  L10_2.mechanics = L11_2
  L11_2 = L2_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.user
  L11_2 = L11_2.resources
  L11_2 = L11_2.gold
  L10_2.value = L11_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.close
  L8_2(L9_2)
end

L10_1.perform_craft = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_count_helper
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.craft
  L1_2 = L1_2.info
  L2_2 = L1_2.price
  L3_2 = L1_2.need_fragments
  L2_2 = L2_2 * L3_2
  if 0 < L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "item_price_one"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "price_one_lb"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "item_price_one"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L7_1.int_to_string
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "item_price_one"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "price_one_lb"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
  end
end

L10_1.fill_price = L11_1
return L10_1
