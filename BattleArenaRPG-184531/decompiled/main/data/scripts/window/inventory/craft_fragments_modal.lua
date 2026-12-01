local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.select_count_tap_helper"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = L1_1.class
L13_1 = L2_1
L12_1 = L12_1(L13_1)
L12_1.parent_visible = true
L12_1.name = "craft_fragments"

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/inventory/craft_fragments_window.layout"
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L4_2 = L2_2
  L3_2 = L2_2.get_crafts_for_item
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2[1]
  L4_2 = L3_2.info
  A0_2.craft = L4_2
  L4_2 = A1_2.id
  A0_2.item_id = L4_2
  A0_2.item_def = A1_2
  L5_2 = L2_2
  L4_2 = L2_2.get_items_count
  L6_2 = A0_2.item_id
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.item_amount = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.item_amount
  L6_2 = A0_2.craft
  L6_2 = L6_2.components
  L6_2 = L6_2[1]
  L6_2 = L6_2.count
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

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.item_amount
  L2_2 = A0_2.craft
  L2_2 = L2_2.components
  L2_2 = L2_2[1]
  L2_2 = L2_2.count
  L1_2 = L1_2 >= L2_2
  if L1_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_21
    end
  end
  L2_2 = L4_1.colors
  L2_2 = L2_2.insufficient_dark
  ::lbl_21::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "available"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = A0_2.item_amount
  L6_2 = " / "
  L7_2 = A0_2.craft
  L7_2 = L7_2.components
  L7_2 = L7_2[1]
  L7_2 = L7_2.count
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.get_item_name
  L5_2 = A0_2.item_id
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_price_one"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.craft
  L4_2 = L4_2.price
  L3_2.caption = L4_2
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
  L3_2 = L8_1.fill_layout
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_from"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.item_id
  L3_2(L4_2, L5_2)
  L3_2 = L8_1.fill_layout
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
  L3_2 = L10_1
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

L12_1.on_show = L13_1

function L13_1(A0_2, ...)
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

L12_1.on_count_label_panel_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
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

L12_1.on_message_edit_EditAccept = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L12_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.craft
  L1_2 = L1_2.price
  L2_2 = A0_2.craft_count
  L2_2 = L1_2 * L2_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gold
  L4_2 = nil
  L5_2 = A0_2.max_craft_count
  if L5_2 < 100 then
    L4_2 = " / "
  else
    L4_2 = "/"
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "count"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.craft_count
  L7_2 = L4_2
  L8_2 = A0_2.max_craft_count
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.caption = L6_2
  L5_2 = A0_2.craft_count
  if 1 <= L5_2 then
    if L2_2 <= L3_2 then
      L5_2 = "#FFFFFF"
      if L5_2 then
        goto lbl_36
      end
    end
    L5_2 = L4_1.colors
    L5_2 = L5_2.insufficient
    ::lbl_36::
    L6_2 = TRSTR
    L6_2 = L6_2["inventory.craft"]
    L7_2 = " "
    L8_2 = L5_2
    L9_2 = L9_1.int_to_string
    L10_2 = L2_2
    L9_2 = L9_2(L10_2)
    L10_2 = " #ffffff"
    L11_2 = TRSTR
    L11_2 = L11_2.icon_gold
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "craft"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = L6_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "craft"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.craft_count
    L8_2 = 1 <= L8_2
    L7_2.enabled = L8_2
  else
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "craft"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["inventory.craft"]
    L5_2.caption = L6_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "craft"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.enabled = false
  end
end

L12_1.update_window = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.perform_craft
  L2_2(L3_2)
end

L12_1.on_craft_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = A0_2.craft
  L2_2 = L2_2.price
  L3_2 = A0_2.craft_count
  L3_2 = L2_2 * L3_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gold
  if L3_2 > L4_2 then
    L5_2 = A1_2.check_gold
    if L5_2 then
      return
    end
    A1_2.check_gold = true
    L5_2 = L11_1.need_more_gold
    L6_2 = {}
    L6_2.cost = L3_2
    L5_2(L6_2)
    return
  end
  L5_2 = L7_1.craft_item
  L6_2 = {}
  L7_2 = A0_2.craft
  L7_2 = L7_2.item_id
  L6_2.item_id = L7_2
  L7_2 = A0_2.craft_count
  L6_2.count = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.execute
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L6_2 = L4_1.spent_items_stat
  L7_2 = {}
  L8_2 = {}
  L9_2 = A0_2.craft
  L9_2 = L9_2.components
  L9_2 = L9_2[1]
  L9_2 = L9_2.id
  L8_2.id = L9_2
  L9_2 = A0_2.craft
  L9_2 = L9_2.components
  L9_2 = L9_2[1]
  L9_2 = L9_2.count
  L10_2 = A0_2.craft_count
  L9_2 = L9_2 * L10_2
  L8_2.amount = L9_2
  L7_2[1] = L8_2
  L8_2 = {}
  L9_2 = "craft"
  L10_2 = A0_2.craft
  L10_2 = L10_2.item_id
  L8_2.k1 = L10_2
  L8_2[1] = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.stat_rewards
  L7_2 = {}
  L8_2 = {}
  L9_2 = L5_1.reward_type
  L9_2 = L9_2.item
  L8_2.type = L9_2
  L9_2 = A0_2.craft_count
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.amount = L9_2
  L9_2 = A0_2.craft
  L9_2 = L9_2.item_id
  L8_2.id = L9_2
  L7_2[1] = L8_2
  L8_2 = "craft"
  L6_2(L7_2, L8_2)
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.spent
  L8_2 = {}
  L8_2.currency = "gold"
  L8_2.amount = L3_2
  L9_2 = {}
  L10_2 = "craft"
  L11_2 = A0_2.craft
  L11_2 = L11_2.item_id
  L9_2.k1 = L11_2
  L9_2[1] = L10_2
  L8_2.mechanics = L9_2
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gold
  L8_2.value = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.close
  L6_2(L7_2)
end

L12_1.perform_craft = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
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

L12_1.update = L13_1
return L12_1
