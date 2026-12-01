local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.attribs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.icon"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.enchantment.modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.hero_item.content_craft"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.hero_item.content_direct"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L6_1
L15_1 = L15_1(L16_1)
L15_1.parent_visible = true
L15_1.name = "hero_get_item"

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L15_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_get_item/window.layout"
  A0_2.root_data = A1_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L4_2.required = 1
  L5_2 = A1_2.level
  L4_2.level = L5_2
  L3_2[1] = L4_2
  A0_2.top_list = L3_2
  A0_2.hero_data = A2_2
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2.position
  A0_2.base_window_position = L2_2
  L2_2 = L1_2.size
  A0_2.base_window_size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "recipe_window"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.detail_panel = L2_2
  L2_2 = A0_2.detail_panel
  L2_2.visible = false
  L2_2 = L10_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.err_msg_popup = L2_2
  L2_2 = L4_1.craft
  L2_2 = L2_2.by_item_id
  L3_2 = A0_2.root_data
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "recipe"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2.RECIPE
    L3_2.caption = L4_2
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "recipe"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["inventory.get"]
    L3_2.caption = L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_window
  L3_2(L4_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.check_equiped
  L1_2(L2_2)
  L1_2 = A0_2.top_list
  L2_2 = A0_2.top_list
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L3_2 = A0_2
  L2_2 = A0_2.fill_item_info
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.detail_panel
  L2_2 = L2_2.visible
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_item_detail
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L15_1.update_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.top_list
  L1_2 = #L1_2
  if 1 < L1_2 then
    L2_2 = A0_2.top_list
    L2_2 = L2_2[L1_2]
    L3_2 = L2_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.inventory
    L4_2 = L3_2
    L3_2 = L3_2.get_items_count
    L5_2 = L2_2.id
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2.has
    L5_2 = L2_2.required
    if L4_2 < L5_2 then
      L4_2 = L2_2.required
      if L3_2 >= L4_2 then
        L4_2 = table
        L4_2 = L4_2.remove
        L5_2 = A0_2.top_list
        L6_2 = L1_2
        L4_2(L5_2, L6_2)
    end
    else
      L2_2.has = L3_2
    end
    L5_2 = A0_2
    L4_2 = A0_2.update_window
    L4_2(L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.update_window
    L2_2(L3_2)
  end
end

L15_1.on_item_get = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L15_1.on_window_back_pressed = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_back_pressed
  L1_2(L2_2)
end

L15_1.on_window_close_pressed = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.check_equip
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L3_1.use_item
  L2_2 = {}
  L3_2 = A0_2.root_data
  L3_2 = L3_2.hero_id
  L2_2.hero_id = L3_2
  L3_2 = A0_2.root_data
  L3_2 = L3_2.idx
  L2_2.equipment_position_id = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L1_1.spent_items_stat
    L3_2 = {}
    L4_2 = {}
    L5_2 = L1_2.item_id
    L4_2.id = L5_2
    L4_2.amount = 1
    L3_2[1] = L4_2
    L4_2 = {}
    L5_2 = "equip_hero"
    L6_2 = A0_2.root_data
    L6_2 = L6_2.hero_id
    L4_2.k1 = L6_2
    L4_2[1] = L5_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L15_1.equip_item = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_equip_available
  L3_2 = A0_2.root_data
  L3_2 = L3_2.id
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L4_2 = true
    return L4_2
  end
  if not L1_2 and L2_2 then
    L4_2 = L2_1.instance
    L4_2 = L4_2.tutorial
    L5_2 = L4_2
    L4_2 = L4_2.is_active
    L4_2 = L4_2(L5_2)
    L4_2 = not L4_2
    L5_2 = L2_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.inventory
    L6_2 = L5_2
    L5_2 = L5_2.get_craft_order_recursive_sorted
    L7_2 = A0_2.root_data
    L7_2 = L7_2.id
    L8_2 = 1
    L9_2 = {}
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if L4_2 and L5_2 then
      L10_2 = A0_2
      L9_2 = A0_2.prepare_equip
      L11_2 = L6_2
      L12_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if not L9_2 then
        return
      end
    else
      return
    end
  end
  L4_2 = true
  return L4_2
end

L15_1.check_equip = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gold
  if A1_2 <= L3_2 then
    L4_2 = ipairs
    L5_2 = A2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L3_1.craft_item
      L10_2 = {}
      L11_2 = L8_2.item_id
      L10_2.item_id = L11_2
      L11_2 = L8_2.count
      L10_2.count = L11_2
      L9_2 = L9_2(L10_2)
      L10_2 = L2_1.instance
      L11_2 = L10_2
      L10_2 = L10_2.execute
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  else
    L4_2 = L9_1.need_more_gold
    L5_2 = {}
    L5_2.cost = A1_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = L2_1.instance
      L0_3 = L0_3.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gold
      L1_3 = A1_2
      if L0_3 >= L1_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.equip_item
        L0_3(L1_3)
      end
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L15_1.prepare_equip = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root_data
  L2_2 = L2_2.id
  L3_2 = L4_1.items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.level
  L5_2 = A0_2.root_data
  L5_2 = L5_2.hero_level
  if not L5_2 or L4_2 > L5_2 then
    L6_2 = A0_2.err_msg_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["get_item.equip_block"]
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = A1_2.stateSelected
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.equip_item
    L6_2(L7_2)
  else
    L6_2 = A0_2.root_data
    L6_2 = L6_2.equiped
    if L6_2 then
      L6_2 = TRSTR
      L6_2 = L6_2["get_item.equip_yet"]
      if L6_2 then
        goto lbl_36
      end
    end
    L6_2 = TRSTR
    L6_2 = L6_2["get_item.equip_block"]
    ::lbl_36::
    L7_2 = A0_2.err_msg_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A1_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L15_1.on_equip_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root_data
  L1_2 = L1_2.id
  if L1_2 then
    L1_2 = A0_2.hero_data
    if L1_2 then
      L1_2 = L12_1.can_item_enchantment
      L2_2 = A0_2.root_data
      L2_2 = L2_2.id
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = L12_1
        L3_2 = A0_2.hero_data
        L4_2 = A0_2.root_data
        L4_2 = L4_2.idx
        L2_2 = L2_2(L3_2, L4_2)
        L4_2 = L2_2
        L3_2 = L2_2.show
        L3_2(L4_2)
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      else
        L3_2 = A0_2
        L2_2 = A0_2.update_window
        L2_2(L3_2)
      end
    end
  end
end

L15_1.enchant_item = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.enchant_item
    L2_2(L3_2)
  else
    L2_2 = A0_2.err_msg_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["get_item.charm_yet"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L15_1.on_enchant_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.content
  if L2_2 then
    L2_2 = A0_2.content
    L3_2 = L2_2
    L2_2 = L2_2.is_same
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.content
      L3_2 = L2_2
      L2_2 = L2_2.update_info
      L2_2(L3_2)
      return
    end
    L2_2 = A0_2.content
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = L4_1.craft
  L2_2 = L2_2.by_item_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L13_1
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2.content = L3_2
  else
    L3_2 = L14_1
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.content = L3_2
  end
  L3_2 = A0_2.content
  L4_2 = L3_2
  L3_2 = L3_2.build
  L5_2 = A0_2.detail_panel
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.content
  L4_2 = L3_2
  L3_2 = L3_2.update_info
  L3_2(L4_2)
end

L15_1.fill_item_detail = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.resize
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = 464
  L5_2 = 304
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.detail_panel
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "recipe"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.fill_item_detail
  L3_2 = A0_2.top_list
  L4_2 = A0_2.top_list
  L4_2 = #L4_2
  L3_2 = L3_2[L4_2]
  L1_2(L2_2, L3_2)
end

L15_1.on_recipe_MouseButtonClick = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.resize
  L3_2 = A0_2.base_window_size
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.content
  if L1_2 then
    L1_2 = A0_2.content
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2.content = nil
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "recipe"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.detail_panel
  L1_2.visible = false
end

L15_1.close_info = L16_1

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L2_2 = L2_2.items
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L15_1.get_equip_count = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.animate_widget
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_count_animate"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L15_1.animate_items_count = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = A1_2.id
  L3_2 = L4_1.items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L7_1.fill_layout
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_count
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.get_item_name
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_count_animate"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_label"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L5_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_count"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "x"
  L9_2 = L8_1.int_to_string
  L10_2 = L4_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_count_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.textSize
  L9_2 = L6_2.position
  L10_2 = L7_2.position
  L10_2 = L10_2.left
  L11_2 = L8_2.width
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 + 5
  L9_2.left = L10_2
  L6_2.position = L9_2
  L10_2 = {}
  L11_2 = A1_2.level
  if not L11_2 then
    L11_2 = 0
  end
  L12_2 = ipairs
  L13_2 = L5_1.attrib_names
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L3_2[L16_2]
    if not L17_2 then
      L17_2 = 0
    end
    L18_2 = "INC_"
    L19_2 = L16_2
    L18_2 = L18_2 .. L19_2
    L18_2 = L3_2[L18_2]
    if not L18_2 then
      L18_2 = 0
    end
    L18_2 = L18_2 * L11_2
    if L17_2 ~= 0 or L18_2 ~= 0 then
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L10_2
      L21_2 = {}
      L21_2.base = L17_2
      L21_2.add = L18_2
      L22_2 = TRSTR
      L23_2 = "ATTR_"
      L24_2 = L16_2
      L23_2 = L23_2 .. L24_2
      L22_2 = L22_2[L23_2]
      L21_2.name = L22_2
      L19_2(L20_2, L21_2)
    end
  end
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "improve_list"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L12_2
  L13_2 = L12_2.destroyAllChilds
  L13_2(L14_2)
  L13_2 = ipairs
  L14_2 = L10_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.base
    L19_2 = L17_2.add
    L18_2 = L18_2 + L19_2
    L20_2 = L12_2
    L19_2 = L12_2.createWidget
    L21_2 = "TextBox"
    L22_2 = "nx_label_h4"
    L23_2 = MyGUI
    L23_2 = L23_2.IntCoord
    L24_2 = 10
    L25_2 = L16_2 - 1
    L25_2 = L25_2 * 14
    L25_2 = 1 + L25_2
    L26_2 = 190
    L27_2 = 14
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L24_2 = MyGUI
    L24_2 = L24_2.Align
    L24_2 = L24_2()
    L25_2 = "improvement_label_"
    L26_2 = L16_2
    L25_2 = L25_2 .. L26_2
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    L20_2 = L17_2.name
    L21_2 = ": "
    L22_2 = L1_1.colors
    L22_2 = L22_2.attrib
    L23_2 = L8_1.int_to_string_plus
    L24_2 = L18_2
    L23_2 = L23_2(L24_2)
    L20_2 = L20_2 .. L21_2 .. L22_2 .. L23_2
    L19_2.caption = L20_2
    L21_2 = L19_2
    L20_2 = L19_2.setProperty
    L22_2 = "TextAlign"
    L23_2 = "VCenter Left"
    L20_2(L21_2, L22_2, L23_2)
  end
  L13_2 = #L10_2
  L13_2 = L13_2 * 14
  L14_2 = L12_2.canvasSize
  L15_2 = math
  L15_2 = L15_2.max
  L16_2 = L14_2.height
  L17_2 = L13_2
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.height = L15_2
  L12_2.canvasSize = L14_2
  L15_2 = L3_2.level
  L16_2 = A0_2.root_data
  L16_2 = L16_2.hero_level
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "needs_level"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = TRSTR
  L18_2 = L18_2.NEEDS_HERO_LEVEL
  L19_2 = " "
  L20_2 = tostring
  L21_2 = L15_2
  L20_2 = L20_2(L21_2)
  L18_2 = L18_2 .. L19_2 .. L20_2
  L17_2.caption = L18_2
  if L16_2 then
    if L15_2 > L16_2 then
      L18_2 = L1_1.colors
      L18_2 = L18_2.insufficient_dark
      L17_2.textColour = L18_2
    else
      L17_2.textColour = "#29ff4f"
    end
  else
    L17_2.textColour = "#ffffff"
  end
  L19_2 = A0_2
  L18_2 = A0_2.setup_equip_button
  L20_2 = L2_2
  L18_2(L19_2, L20_2)
end

L15_1.fill_item_info = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L15_1.get_equip_available = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = L4_1.items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.level
  L4_2 = A0_2.root_data
  L4_2 = L4_2.hero_level
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_available
  L7_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.tutorial
  L9_2 = L8_2
  L8_2 = L8_2.is_active
  L8_2 = L8_2(L9_2)
  L8_2 = not L8_2
  L9_2 = L5_2 or L9_2
  L9_2 = L8_2 or L9_2
  if not L5_2 and L8_2 then
    L9_2 = L6_2
  end
  L10_2 = A0_2.root_data
  L10_2 = L10_2.equiped
  L10_2 = A0_2.root_data
  L10_2 = L10_2.id
  L10_2 = L4_2 or L10_2
  L10_2 = not L10_2 and L10_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "equip"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "enchant"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.stateSelected = L10_2
  L13_2 = L12_1.can_item_enchantment
  L14_2 = A0_2.root_data
  L14_2 = L14_2.id
  L13_2 = L13_2(L14_2)
  L14_2 = L13_2 or L14_2
  if L13_2 then
    L14_2 = A0_2.root_data
    L14_2 = L14_2.level
    if not L14_2 then
      L14_2 = 0
    end
    L15_2 = A0_2.root_data
    L15_2 = L15_2.max_level
    if not L15_2 then
      L15_2 = 0
    end
    L14_2 = L14_2 < L15_2
  end
  L12_2.stateSelected = L14_2
  L14_2 = A0_2.root_data
  L14_2 = L14_2.equiped
  if L14_2 then
    L14_2 = not L13_2
    L11_2.visible = L14_2
  end
  if L10_2 and not L5_2 then
    L14_2 = L2_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.resources
    L14_2 = L14_2.gold
    L15_2 = L2_1.instance
    L15_2 = L15_2.model
    L15_2 = L15_2.inventory
    L16_2 = L15_2
    L15_2 = L15_2.get_craft_order_recursive
    L17_2 = A0_2.root_data
    L17_2 = L17_2.id
    L18_2 = 1
    L19_2 = {}
    L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L19_2 = nil
    if L14_2 >= L16_2 then
      L19_2 = " #ffffff"
    else
      L20_2 = " "
      L21_2 = L1_1.colors
      L21_2 = L21_2.insufficient
      L19_2 = L20_2 .. L21_2
    end
    L20_2 = L0_1.format
    L21_2 = {}
    L22_2 = TRSTR
    L22_2 = L22_2["hero_get_item.craft_and_equip"]
    L23_2 = L19_2
    L24_2 = L8_1.int_to_string
    L25_2 = L16_2
    L24_2 = L24_2(L25_2)
    L25_2 = " #ffffff"
    L26_2 = TRSTR
    L26_2 = L26_2.icon_gold
    L23_2 = L23_2 .. L24_2 .. L25_2 .. L26_2
    L21_2.price = L23_2
    L21_2[1] = L22_2
    L20_2 = L20_2(L21_2)
    L11_2.caption = L20_2
  else
    L14_2 = TRSTR
    L14_2 = L14_2.EQUIP
    L11_2.caption = L14_2
  end
  L14_2 = L11_2.visible
  L14_2 = not L14_2
  L12_2.visible = L14_2
end

L15_1.setup_equip_button = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root_data
  L1_2 = L1_2.hero_id
  if L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.heroes
    L2_2 = A0_2.root_data
    L2_2 = L2_2.hero_id
    L1_2 = L1_2[L2_2]
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_equip_id
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2 ~= 0
    L2_2.equiped = L3_2
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_equip_level
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.level = L3_2
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_equip_max_level
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.max_level = L3_2
  end
end

L15_1.check_equiped = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_item_get
  L1_2(L2_2)
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.err_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.top_list
  return L1_2
end

L15_1.get_item_path = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  while true do
    L2_2 = table
    L2_2 = L2_2.remove
    L3_2 = A0_2.top_list
    L4_2 = A1_2 + 1
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      break
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L15_1.pop_path_to = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.top_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L15_1.push_path = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.top_list
  L2_2 = A0_2.top_list
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.id
  L3_2 = L4_1.items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.level
  L5_2 = A0_2.root_data
  L5_2 = L5_2.hero_level
  L7_2 = A0_2
  L6_2 = A0_2.get_equip_available
  L8_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L9_2 = L2_1.instance
  L9_2 = L9_2.tutorial
  L10_2 = L9_2
  L9_2 = L9_2.is_active
  L9_2 = L9_2(L10_2)
  L9_2 = not L9_2
  L10_2 = L6_2 or L10_2
  L10_2 = L9_2 or L10_2
  if not L6_2 and L9_2 then
    L10_2 = L7_2
  end
  L11_2 = A0_2.root_data
  L11_2 = L11_2.equiped
  L11_2 = A0_2.root_data
  L11_2 = L11_2.id
  L11_2 = L5_2 or L11_2
  L11_2 = not L11_2 and L11_2
  return L11_2
end

L15_1.can_equip_item = L16_1
return L15_1
