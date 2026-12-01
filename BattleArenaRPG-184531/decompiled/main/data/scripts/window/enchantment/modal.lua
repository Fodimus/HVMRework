local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.hero_equip_class"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.item_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.hero_cell"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.enchantment.list_helper"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.selection_helper"
L16_1 = L16_1(L17_1)
L17_1 = L15_1.countable_item
L18_1 = require
L19_1 = "window.enchantment.upgrade_animation"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.enchantment.enchant_animation"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.enchantment.item_fly_animation"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "model.attribs"
L21_1 = L21_1(L22_1)
L22_1 = L0_1.class
L23_1 = L1_1
L22_1 = L22_1(L23_1)
L22_1.name = "enchantment_modal"
L23_1 = L15_1.animation_period

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L22_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/enchantment/window.layout"
  A0_2.hero = A1_2
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = {}
  A0_2.equipment = L3_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = -1
  end
  A0_2.selected_position = L3_2
  A0_2.upgrade_data = nil
  A0_2.enchant_data = nil
  L3_2 = L20_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2.item_fly_data = L3_2
end

L22_1._init = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L22_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.error_msg_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_selection_helper
  L1_2 = L1_2(L2_2)
  A0_2.selection_helper = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonReleased
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A0_3.absoluteRect
    L5_3 = L4_3.left
    if A1_3 >= L5_3 then
      L5_3 = L4_3.right
      if A1_3 <= L5_3 then
        L5_3 = L4_3.top
        if A2_3 >= L5_3 then
          L5_3 = L4_3.bottom
          if A2_3 <= L5_3 then
            L5_3 = A0_2._tap_helper
            L6_3 = L5_3
            L5_3 = L5_3.remove_last_item
            L7_3 = {}
            L7_3.x = A1_3
            L7_3.y = A2_3
            L5_3(L6_3, L7_3)
          end
        end
      end
    end
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.selected_position
  if L1_2 ~= -1 then
    L1_2 = A0_2.equipment
    L2_2 = A0_2.selected_position
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.item_icon_clicked
      L3_2 = A0_2.selected_position
      L1_2(L2_2, L3_2)
  end
  else
    L1_2 = 1
    L2_2 = 6
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2.equipment
      L5_2 = L5_2[L4_2]
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.item_icon_clicked
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
        L5_2 = A0_2.selected_position
        if L5_2 ~= -1 then
          L5_2 = A0_2.equipment
          L5_2 = L5_2[L4_2]
          L5_2 = L5_2.item_level
          L6_2 = A0_2.equipment
          L6_2 = L6_2[L4_2]
          L6_2 = L6_2.item_max_level
          if L5_2 < L6_2 then
            break
          end
        end
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_full_enchantment
  L1_2(L2_2)
end

L22_1.on_show = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L22_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.equipment
  L2_2 = A0_2.selected_position
  L1_2 = L1_2[L2_2]
  L2_2 = L22_1.can_item_enchantment
  L3_2 = L1_2.id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_item_info
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_progress
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_full_enchantment
  L2_2(L3_2)
end

L22_1.on_show_modal = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L22_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L22_1.on_close = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L22_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = nil
  L3_2 = A0_2.upgrade_data
  if L3_2 then
    L3_2 = A0_2.upgrade_data
    L4_2 = L3_2
    L3_2 = L3_2.update
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
    L3_2 = A0_2.upgrade_data
    L4_2 = L3_2
    L3_2 = L3_2.is_complete
    L3_2 = L3_2(L4_2)
    if L3_2 then
      A0_2.upgrade_data = nil
    end
  end
  L3_2 = A0_2._tap_helper
  L4_2 = L3_2
  L3_2 = L3_2.update
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_progress
    L3_2(L4_2)
  end
  L3_2 = A0_2.enchant_data
  if L3_2 then
    L3_2 = A0_2.enchant_data
    L4_2 = L3_2
    L3_2 = L3_2.update
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.enchant_data
    L4_2 = L3_2
    L3_2 = L3_2.is_complete
    L3_2 = L3_2(L4_2)
    if L3_2 then
      A0_2.enchant_data = nil
    end
  end
end

L22_1.update = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.absoluteRect
  if A3_2 then
    L5_2 = A3_2.absoluteRect
    L6_2 = MyGUI
    L6_2 = L6_2.IntRect
    L7_2 = math
    L7_2 = L7_2.max
    L8_2 = L4_2.left
    L9_2 = L5_2.left
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = L4_2.top
    L10_2 = L5_2.top
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = math
    L9_2 = L9_2.min
    L10_2 = L4_2.right
    L11_2 = L5_2.right
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = math
    L10_2 = L10_2.min
    L11_2 = L4_2.bottom
    L12_2 = L5_2.bottom
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L4_2 = L6_2
  end
  L5_2 = A0_2.error_msg_popup
  L6_2 = L5_2
  L5_2 = L5_2.show
  L7_2 = A0_2.error_msg_popup
  L8_2 = L7_2
  L7_2 = L7_2.get_baloon_pos
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L22_1.show_msg_popup = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L2_1.enchant_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.one_click_unit_price
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A3_2 - A2_2
  L6_2 = L6_2 * L4_2
  L6_2 = L6_2 + 0.5
  L5_2 = L5_2(L6_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 <= L6_2 then
    L7_2 = ""
    if L7_2 then
      goto lbl_23
    end
  end
  L7_2 = L5_1.colors
  L7_2 = L7_2.insufficient
  ::lbl_23::
  L8_2 = L7_2
  L9_2 = L10_1.int_to_string
  L10_2 = L5_2
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L11_2 = TRSTR
  L11_2 = L11_2.icon_gems
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  return L8_2
end

L22_1.counting_max_price = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "enchant_max"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enchant_max_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.selected_position
  if L3_2 == -1 then
    L1_2.enabled = false
    L2_2.visible = false
    return
  end
  L1_2.enabled = true
  L3_2 = L2_1.items
  L3_2 = L3_2.by_id
  L4_2 = A0_2.item_id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.quality
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_equip_exp
  L7_2 = A0_2.selected_position
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_equip_max_exp
  L8_2 = A0_2.selected_position
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.vip_level
  L8_2 = L3_1.vip_level_to_enchant_max
  if L7_2 < L8_2 then
    L9_2 = L1_2
    L8_2 = L1_2.changeWidgetSkin
    L10_2 = "nx_common_gray_button"
    L8_2(L9_2, L10_2)
    if L5_2 < L6_2 then
      L9_2 = A0_2
      L8_2 = A0_2.counting_max_price
      L10_2 = L3_2
      L11_2 = L5_2
      L12_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L1_2.caption = L8_2
      L2_2.visible = true
    else
      L8_2 = TRSTR
      L8_2 = L8_2.ENCHANT_MAX
      L1_2.caption = L8_2
      L2_2.visible = false
    end
    return
  end
  if L5_2 < L6_2 then
    L9_2 = L1_2
    L8_2 = L1_2.changeWidgetSkin
    L10_2 = "nx_common_green_button"
    L8_2(L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.counting_max_price
    L10_2 = L3_2
    L11_2 = L5_2
    L12_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L1_2.caption = L8_2
    L2_2.visible = true
  else
    L9_2 = L1_2
    L8_2 = L1_2.changeWidgetSkin
    L10_2 = "nx_common_gray_button"
    L8_2(L9_2, L10_2)
    L8_2 = TRSTR
    L8_2 = L8_2.ENCHANT_MAX
    L1_2.caption = L8_2
    L2_2.visible = false
  end
end

L22_1.setup_full_enchantment = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_to_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.start_fly_to_progress = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_item_from_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.start_fly_item_from_progress = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.show_added_points
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.show_added_points = L24_1
L24_1 = {}

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.item_max_exp
  L3_2 = A0_2.item_exp
  L3_2 = L3_2 + A1_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.item_exp
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.item_max_exp
  L3_2 = L3_2 >= L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L24_1.is_max = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.target_exp
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_max
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.item_max_exp
  L3_2 = A0_2.target_exp
  L3_2 = L3_2 + A1_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.target_exp
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.item_max_exp
  L3_2 = L3_2 >= L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L24_1.is_target_max = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = A0_2.target_level
  if not L1_2 then
    L1_2 = A0_2.item_level
  end
  return L1_2
end

L24_1.get_target_level = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.stars_info
  L3_2 = A0_2.item_exp
  L4_2 = L3_2 + A1_2
  L5_2 = 0
  L6_2 = 1
  L7_2 = #L2_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L9_2 - 1
    L10_2 = L2_2[L10_2]
    L11_2 = math
    L11_2 = L11_2.max
    L12_2 = 0
    L13_2 = L3_2 - L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L3_2 = L11_2
    L4_2 = L4_2 - L10_2
    L11_2 = L2_2[L9_2]
    if L3_2 >= L11_2 then
      L5_2 = L9_2
    end
    L11_2 = L2_2[L9_2]
    L11_2 = L4_2 - L11_2
    if L11_2 < 0 then
      L12_2 = {}
      L13_2 = L9_2 - 1
      L12_2.level = L13_2
      L12_2.item_level = L5_2
      L12_2.item_exp = L3_2
      L13_2 = L4_2 - L3_2
      L12_2.add_exp = L13_2
      L13_2 = L2_2[L9_2]
      L12_2.max_exp = L13_2
      return L12_2
    end
  end
  L6_2 = {}
  L7_2 = #L2_2
  L6_2.level = L7_2
  L6_2.item_level = L5_2
  L6_2.item_exp = L3_2
  L7_2 = L4_2 - L3_2
  L6_2.add_exp = L7_2
  L7_2 = #L2_2
  L7_2 = L2_2[L7_2]
  L6_2.max_exp = L7_2
  return L6_2
end

L24_1.get_item_exp_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L21_1.attrib_names
  L2_2 = L2_1.items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2[L8_2]
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = "INC_"
    L11_2 = L8_2
    L10_2 = L10_2 .. L11_2
    L10_2 = L2_2[L10_2]
    if not L10_2 then
      L10_2 = 0
    end
    if L9_2 ~= 0 or L10_2 ~= 0 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = {}
      L13_2.base = L9_2
      L13_2.add = L10_2
      L14_2 = TRSTR
      L15_2 = "ATTR_"
      L16_2 = L8_2
      L15_2 = L15_2 .. L16_2
      L14_2 = L14_2[L15_2]
      L13_2.name = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L14_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.hero
  L2_2(L3_2, L4_2)
  L2_2 = L5_1.get_hero_name
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["enchanting.caption_format"]
  L5_2.hero = L2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = assert
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L3_2
    L8_2 = L3_2.get_equip_id
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "container_"
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 ~= 0 then
      L10_2 = {}
      L10_2.id = L8_2
      L10_2.position = L7_2
      L12_2 = L3_2
      L11_2 = L3_2.get_equip_level
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.item_level = L11_2
      L12_2 = L3_2
      L11_2 = L3_2.get_equip_max_level
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.item_max_level = L11_2
      L12_2 = L3_2
      L11_2 = L3_2.get_equip_exp
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.item_exp = L11_2
      L12_2 = L3_2
      L11_2 = L3_2.get_equip_max_exp
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.item_max_exp = L11_2
      L11_2 = L7_1.getEquipLevelExp
      L12_2 = L8_2
      L11_2 = L11_2(L12_2)
      L10_2.stars_info = L11_2
      L11_2 = L25_1
      L12_2 = L8_2
      L11_2 = L11_2(L12_2)
      L10_2.attribs = L11_2
      L11_2 = L10_2.item_level
      L12_2 = L10_2.item_max_level
      if L11_2 == L12_2 then
        L11_2 = L10_2.item_exp
        if L11_2 == 0 then
          L11_2 = L10_2.item_max_exp
          L10_2.item_exp = L11_2
        end
      end
      L11_2 = L10_2.stars_info
      L11_2[0] = 0
      L11_2 = A0_2.equipment
      L12_2 = setmetatable
      L13_2 = L10_2
      L14_2 = {}
      L15_2 = L24_1
      L14_2.__index = L15_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2[L7_2] = L12_2
      L11_2 = L13_1.fill_layout
      L12_2 = L9_2
      L13_2 = {}
      L13_2.id = L8_2
      L14_2 = L10_2.item_level
      L13_2.level = L14_2
      L14_2 = L10_2.item_max_level
      L13_2.max_level = L14_2
      L11_2(L12_2, L13_2)
      L12_2 = L9_2
      L11_2 = L9_2.eventMouseButtonPressed
      
      function L13_2()
        local L0_3, L1_3, L2_3
        L0_3 = L11_1.check_play_press_sound
        L1_3 = L9_2
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.item_icon_pressed
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
      end
      
      L11_2(L12_2, L13_2)
      L12_2 = L9_2
      L11_2 = L9_2.eventMouseButtonClick
      
      function L13_2()
        local L0_3, L1_3, L2_3
        L0_3 = L11_1.check_play_click_sound
        L1_3 = L9_2
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.item_icon_clicked
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
      end
      
      L11_2(L12_2, L13_2)
      L12_2 = L9_2
      L11_2 = L9_2.eventMouseButtonReleased
      
      function L13_2()
        local L0_3, L1_3
        L0_3 = A0_2.selection_helper
        L1_3 = L0_3
        L0_3 = L0_3.on_mouse_released
        L0_3(L1_3)
      end
      
      L11_2(L12_2, L13_2)
    else
      L10_2 = L13_1.empty_slot
      L11_2 = L9_2
      L10_2(L11_2)
    end
  end
end

L22_1.setup_window = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L16_1
  L2_2 = A0_2.root
  L3_2 = "select_bg_"
  L4_2 = 6
  return L1_2(L2_2, L3_2, L4_2)
end

L22_1.get_selection_helper = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_target_level
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.enchant_data
  if L4_2 then
    L4_2 = A0_2.enchant_data
    L5_2 = L4_2
    L4_2 = L4_2.get_icon_item_level
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2 or L3_2
    if not L4_2 then
    end
  end
  L4_2 = L13_1.fill_layout
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "container_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L2_2.id
  L6_2.id = L7_2
  L6_2.level = L3_2
  L7_2 = L2_2.item_max_level
  L6_2.max_level = L7_2
  L4_2(L5_2, L6_2)
end

L22_1.update_item_icon = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "new_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.progressRange = A1_2
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A3_2 + A2_2
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.progressPosition = L7_2
  if 0 < A3_2 then
    L7_2 = "#ffb733"
    if L7_2 then
      goto lbl_18
    end
  end
  L7_2 = "#ee8022"
  ::lbl_18::
  L6_2.colour = L7_2
  if A2_2 ~= A1_2 then
    L7_2 = A3_2 + A2_2
    if not (A1_2 <= L7_2) then
      goto lbl_32
    end
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2["inventory.MAXIMUM"]
  L7_2.caption = L8_2
  goto lbl_45
  ::lbl_32::
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L10_1.int_to_string
  L9_2 = A2_2 + A3_2
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = L10_1.int_to_string
  L11_2 = A1_2
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  ::lbl_45::
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "enchanting_stars"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = tostring
  L9_2 = A5_2
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = tostring
  L11_2 = A4_2
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "star_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = A4_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L7_2
    L12_2 = L7_2.findWidget
    L14_2 = "star_"
    L15_2 = L11_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = A5_2 >= L11_2
    L12_2.enabled = L13_2
  end
end

L22_1.edit_progress = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.items
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  L2_2 = L1_2.quality
  L2_2 = 1 < L2_2
  return L2_2
end

L22_1.can_item_enchantment = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L3_2 = L22_1.can_item_enchantment
  L4_2 = L2_2.id
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "container_"
    L6_2 = A1_2
    L5_2 = L5_2 .. L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.show_msg_popup
    L6_2 = L3_2
    L7_2 = TRSTR
    L7_2 = L7_2["ENCHANTING.WHITE_ITEMS_CANNOT_BE_ENCHANTED"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = A0_2.selection_helper
  L4_2 = L3_2
  L3_2 = L3_2.on_mouse_pressed
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L22_1.item_icon_pressed = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L3_2 = L22_1.can_item_enchantment
  L4_2 = L2_2.id
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.item_fly_data
  L4_2 = L3_2
  L3_2 = L3_2.cancel
  L3_2(L4_2)
  L3_2 = A0_2.upgrade_data
  if L3_2 then
    L3_2 = A0_2.upgrade_data
    L4_2 = L3_2
    L3_2 = L3_2.cancel
    L3_2(L4_2)
    A0_2.upgrade_data = nil
  end
  L3_2 = A0_2.enchant_data
  if L3_2 then
    L3_2 = A0_2.enchant_data
    L4_2 = L3_2
    L3_2 = L3_2.cancel
    L3_2(L4_2)
    A0_2.enchant_data = nil
  end
  L3_2 = A0_2._tap_helper
  if L3_2 then
    L3_2 = A0_2._tap_helper
    L4_2 = L3_2
    L3_2 = L3_2.clear_selections
    L3_2(L4_2)
  end
  L3_2 = L2_2.position
  A0_2.selected_position = L3_2
  L3_2 = L2_2.id
  A0_2.item_id = L3_2
  L3_2 = A0_2.selection_helper
  L4_2 = L3_2
  L3_2 = L3_2.on_selection_change
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_item_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_progress
  L3_2(L4_2)
end

L22_1.item_icon_clicked = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._tap_helper
  if L1_2 then
    L1_2 = A0_2._tap_helper
    L2_2 = L1_2
    L1_2 = L1_2.get_current_exp
    return L1_2(L2_2)
  end
  L1_2 = 0
  return L1_2
end

L22_1.get_current_exp = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.equipment
  L2_2 = A0_2.selected_position
  L1_2 = L1_2[L2_2]
  L3_2 = A0_2
  L2_2 = A0_2.get_current_exp
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.item_max_exp
  L4_2 = L1_2.item_exp
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L2_2
  L7_2 = L3_2 - L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2 = L5_2
  L5_2 = L7_1.getEnchantCost
  L6_2 = L1_2.id
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 * L2_2
  return L6_2
end

L22_1.get_cost = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_exp
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  L3_2 = nil
  L4_2 = A0_2.selected_position
  if L4_2 ~= -1 then
    L4_2 = A0_2.equipment
    L5_2 = A0_2.selected_position
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.item_max_level
    L7_2 = L4_2
    L6_2 = L4_2.get_item_exp_data
    L8_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L6_2.add_exp
    L9_2 = L6_2.max_exp
    L10_2 = L6_2.item_exp
    L9_2 = L9_2 - L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.edit_progress
    L10_2 = L6_2.max_exp
    L11_2 = L6_2.item_exp
    L12_2 = L7_2
    L13_2 = L5_2
    L14_2 = L6_2.level
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = A0_2
    L8_2 = A0_2.fill_item_attribs
    L10_2 = L4_2
    L11_2 = L6_2
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L4_2
    L8_2 = L4_2.is_target_max
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L3_2 = true
    else
      L9_2 = A0_2
      L8_2 = A0_2.get_cost
      L8_2 = L8_2(L9_2)
      L9_2 = L4_1.instance
      L9_2 = L9_2.model
      L9_2 = L9_2.user
      L9_2 = L9_2.resources
      L9_2 = L9_2.gold
      if L8_2 > L9_2 then
        L9_2 = L5_1.colors
        L9_2 = L9_2.insufficient
        L10_2 = L10_1.int_to_string
        L11_2 = L8_2
        L10_2 = L10_2(L11_2)
        L11_2 = "#FFFFFF"
        L12_2 = TRSTR
        L12_2 = L12_2.icon_gold
        L2_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      else
        L9_2 = "#FFFFFF"
        L10_2 = L10_1.int_to_string
        L11_2 = L8_2
        L10_2 = L10_2(L11_2)
        L11_2 = TRSTR
        L11_2 = L11_2.icon_gold
        L2_2 = L9_2 .. L10_2 .. L11_2
      end
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2.edit_progress
    L6_2 = 0
    L7_2 = 0
    L8_2 = 0
    L9_2 = 0
    L10_2 = 0
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "enchant"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "enchant_label"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.changeWidgetSkin
  if L3_2 then
    L8_2 = "nx_common_gray_button"
    if L8_2 then
      goto lbl_87
    end
  end
  L8_2 = "nx_common_green_button"
  ::lbl_87::
  L6_2(L7_2, L8_2)
  if L2_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["ENCHANTING.button_for_cost"]
    L7_2.cost = L2_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L4_2.caption = L6_2
    L5_2.visible = true
  else
    L6_2 = TRSTR
    L6_2 = L6_2.ENCHANT
    L4_2.caption = L6_2
    L5_2.visible = false
  end
end

L22_1.update_progress = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_exp
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.item_exp = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_level
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.item_level = L3_2
end

L22_1.upgrade_without_animation = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = {}
  A0_2.items = L2_2
  L2_2 = pairs
  L3_2 = L1_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.items
    L7_2 = L7_2.by_id
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2[L8_2]
    L8_2 = L7_2.category
    L9_2 = L3_1.item_category_types
    L9_2 = L9_2.enchanting
    if L8_2 ~= L9_2 then
      L8_2 = L7_2.category
      L9_2 = L3_1.item_category_types
      L9_2 = L9_2.parts
      if L8_2 ~= L9_2 then
        L8_2 = L7_2.category
        L9_2 = L3_1.item_category_types
        L9_2 = L9_2.synthetics
        if L8_2 ~= L9_2 then
          L8_2 = L7_2.category
          L9_2 = L3_1.item_category_types
          L9_2 = L9_2.reel
          if L8_2 ~= L9_2 then
            L8_2 = L7_2.category
            L9_2 = L3_1.item_category_types
            L9_2 = L9_2.fragment
            if L8_2 ~= L9_2 then
              goto lbl_57
            end
          end
        end
      end
    end
    L8_2 = L17_1
    L9_2 = tonumber
    L10_2 = L5_2
    L9_2 = L9_2(L10_2)
    L10_2 = L7_2
    L12_2 = L1_2
    L11_2 = L1_2.get_items_count
    L13_2 = tonumber
    L14_2 = L5_2
    L13_2, L14_2 = L13_2(L14_2)
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    ::lbl_57::
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.items
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.def
    L2_3 = L2_3.category
    L3_3 = L3_1.item_category_types
    L3_3 = L3_3.enchanting
    L2_3 = L2_3 == L3_3
    L3_3 = A1_3.def
    L3_3 = L3_3.category
    L4_3 = L3_1.item_category_types
    L4_3 = L4_3.enchanting
    L3_3 = L3_3 == L4_3
    if L2_3 == L3_3 then
      L4_3 = A0_3.def
      L4_3 = L4_3.enhance_value
      L5_3 = A1_3.def
      L5_3 = L5_3.enhance_value
      if L4_3 == L5_3 then
        L4_3 = A0_3.id
        L5_3 = A1_3.id
        L4_3 = L4_3 < L5_3
        return L4_3
      else
        L4_3 = A0_3.def
        L4_3 = L4_3.enhance_value
        L5_3 = A1_3.def
        L5_3 = L5_3.enhance_value
        L4_3 = L4_3 < L5_3
        return L4_3
      end
    end
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2
    L7_2.idx = L5_2
  end
  L2_2 = A0_2._tap_helper
  if L2_2 then
    L2_2 = A0_2._tap_helper
    L3_2 = L2_2
    L2_2 = L2_2.update_data
    L4_2 = A0_2.items
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "loot_list"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.create_tap_helper
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._tap_helper = L3_2
  L3_2 = A0_2._tap_helper
  L2_2.delegate = L3_2
  A0_2.items_list_w = L2_2
end

L22_1.fill_items = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1
  L3_2 = A1_2
  L4_2 = A0_2.items
  L5_2 = A0_2
  return L2_2(L3_2, L4_2, L5_2)
end

L22_1.create_tap_helper = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.is_target_max
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "items_label"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["ENCHANTING.ENCHANTED_TO_MAXIMUM"]
    L2_2.caption = L3_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "shade"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "items_label"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["ENCHANTING.INVEST_STUFF_FOR_ENCHANTING"]
    L2_2.caption = L3_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "shade"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "loot_list"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_target_max
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  L2_2.enabled = L3_2
  L2_2 = L2_1.items
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L5_1.get_item_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_name"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.textSize
  L6_2 = L6_2.width
  L7_2 = L4_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = L13_1.fill_layout
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.id
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "star_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L4_2.right
  L8_2 = L5_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = A1_2.item_max_level
  L8_2 = A1_2
  L7_2 = A1_2.get_target_level
  L7_2 = L7_2(L8_2)
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.findWidget
    L14_2 = "star_"
    L15_2 = L11_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = true
    L13_2 = L11_2 <= L7_2
    L12_2.enabled = L13_2
  end
  L8_2 = L6_2 + 1
  L9_2 = 5
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.findWidget
    L14_2 = "star_"
    L15_2 = L11_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = false
  end
  L9_2 = A0_2
  L8_2 = A0_2.setup_full_enchantment
  L8_2(L9_2)
end

L22_1.fill_item_info = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if 0 < A3_2 then
    L5_2 = A4_2
    L6_2 = L10_1.int_to_string_plus
    L7_2 = A3_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 .. L6_2
    A1_2.caption = L5_2
    L5_2 = math
    L5_2 = L5_2.min
    L6_2 = A1_2.textSize
    L6_2 = L6_2.width
    L7_2 = tonumber
    L9_2 = A2_2
    L8_2 = A2_2.getUserString
    L10_2 = "MaxWidth"
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L5_2
    L8_2 = A2_2.height
    L6_2 = L6_2(L7_2, L8_2)
    A2_2.size = L6_2
  else
    A1_2.caption = ""
  end
end

L22_1.set_add_attrib = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = A0_2.improve_list_w
  L4_2 = A2_2.level
  L5_2 = A1_2.item_level
  L6_2 = A0_2.enchant_data
  if L6_2 then
    L6_2 = A0_2.enchant_data
    L7_2 = L6_2
    L6_2 = L6_2.get_attrib_item_added_level
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2 or L4_2
    if not L6_2 then
    end
    L6_2 = A0_2.enchant_data
    L7_2 = L6_2
    L6_2 = L6_2.get_attrib_item_level
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2 or L5_2
    if not L6_2 then
    end
  end
  if L4_2 <= L5_2 then
    L6_2 = L5_1.colors
    L6_2 = L6_2.attrib_base
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = L5_1.colors
  L6_2 = L6_2.attrib_growth
  ::lbl_25::
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L4_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2._last_selected_index
  L9_2 = A1_2.position
  if L8_2 ~= L9_2 then
    if L3_2 then
      L8_2 = MyGUI
      L8_2 = L8_2.Gui
      L8_2 = L8_2.getInstancePtr
      L8_2 = L8_2()
      L9_2 = L8_2
      L8_2 = L8_2.destroyWidget
      L10_2 = L3_2
      L8_2(L9_2, L10_2)
    end
    L8_2 = A1_2.position
    A0_2._last_selected_index = L8_2
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "improve_list_container"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.size
    L11_2 = L8_2
    L10_2 = L8_2.createWidget
    L12_2 = "ScrollArea"
    L13_2 = "ng_enchantment_improve_scroll"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = 0
    L16_2 = 0
    L17_2 = L9_2.width
    L18_2 = L9_2.height
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = "improve_list"
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L3_2 = L10_2
    A0_2.improve_list_w = L3_2
    L11_2 = L3_2
    L10_2 = L3_2.setProperty
    L12_2 = "InheritsAlpha"
    L13_2 = "false"
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L3_2
    L10_2 = L3_2.setProperty
    L12_2 = "Alpha"
    L13_2 = "1"
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L3_2
    L10_2 = L3_2.setProperty
    L12_2 = "ScrollBounds"
    L13_2 = "0"
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = A1_2.attribs
    L11_2 = 2
    L12_2 = ipairs
    L13_2 = L10_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = "item"
      L18_2 = tostring
      L19_2 = L15_2
      L18_2 = L18_2(L19_2)
      L17_2 = L17_2 .. L18_2
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/enchantment/stats_cell.layout"
      L21_2 = L17_2
      L22_2 = L3_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = L18_2[1]
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = 0
      L21_2 = L11_2
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.position = L19_2
      L19_2 = L18_2.height
      L11_2 = L11_2 + L19_2
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = L17_2
      L22_2 = "improvement_label"
      L21_2 = L21_2 .. L22_2
      L19_2 = L19_2(L20_2, L21_2)
      L21_2 = L18_2
      L20_2 = L18_2.findWidget
      L22_2 = L17_2
      L23_2 = "improvement_value_label"
      L22_2 = L22_2 .. L23_2
      L20_2 = L20_2(L21_2, L22_2)
      L22_2 = L18_2
      L21_2 = L18_2.findWidget
      L23_2 = L17_2
      L24_2 = "improvement_add_value_label"
      L23_2 = L23_2 .. L24_2
      L21_2 = L21_2(L22_2, L23_2)
      L23_2 = L18_2
      L22_2 = L18_2.findWidget
      L24_2 = L17_2
      L25_2 = "anim_add"
      L24_2 = L24_2 .. L25_2
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = L16_2.name
      L19_2.caption = L23_2
      L23_2 = L10_1.int_to_string_plus
      L24_2 = L16_2.base
      L23_2 = L23_2(L24_2)
      L20_2.caption = L23_2
      L23_2 = L16_2.add
      if L23_2 ~= 0 then
        L23_2 = L16_2.add
        L23_2 = L23_2 * L7_2
        L25_2 = A0_2
        L24_2 = A0_2.set_add_attrib
        L26_2 = L21_2
        L27_2 = L22_2
        L28_2 = L23_2
        L29_2 = L6_2
        L24_2(L25_2, L26_2, L27_2, L28_2, L29_2)
      end
    end
    L11_2 = L11_2 + 2
    L12_2 = MyGUI
    L12_2 = L12_2.IntSize
    L13_2 = L9_2.width
    L14_2 = math
    L14_2 = L14_2.max
    L15_2 = L11_2
    L16_2 = L9_2.height
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L14_2(L15_2, L16_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    L3_2.canvasSize = L12_2
  else
    L8_2 = A1_2.attribs
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.add
      if L14_2 ~= 0 then
        L14_2 = "item"
        L15_2 = tostring
        L16_2 = L12_2
        L15_2 = L15_2(L16_2)
        L14_2 = L14_2 .. L15_2
        L15_2 = L13_2.add
        L15_2 = L15_2 * L7_2
        L17_2 = L3_2
        L16_2 = L3_2.findWidget
        L18_2 = L14_2
        L19_2 = "improvement_add_value_label"
        L18_2 = L18_2 .. L19_2
        L16_2 = L16_2(L17_2, L18_2)
        L18_2 = L3_2
        L17_2 = L3_2.findWidget
        L19_2 = L14_2
        L20_2 = "anim_add"
        L19_2 = L19_2 .. L20_2
        L17_2 = L17_2(L18_2, L19_2)
        L19_2 = A0_2
        L18_2 = A0_2.set_add_attrib
        L20_2 = L16_2
        L21_2 = L17_2
        L22_2 = L15_2
        L23_2 = L6_2
        L18_2(L19_2, L20_2, L21_2, L22_2, L23_2)
      end
    end
  end
end

L22_1.fill_item_attribs = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_exp
  L5_2 = A0_2.selected_position
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_equip_max_exp
  L6_2 = A0_2.selected_position
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 == L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_msg_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L8_2 = L8_2["ENCHANTING.ENCHANTED_TO_MAXIMUM"]
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = true
    return L5_2
  end
end

L22_1.ecnhantment_check_popup = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.ecnhantment_check_popup
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.chosen_count
    if 0 < L7_2 then
      return
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_msg_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["ENCHANTING.need_to_choose_items"]
  L2_2(L3_2, L4_2, L5_2)
end

L22_1.on_enchant_MouseButtonPressed = L26_1

function L26_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.item_fly_data
  L2_2 = L1_2
  L1_2 = L1_2.cancel
  L1_2(L2_2)
  L1_2 = A0_2.enchant_data
  if L1_2 then
    L1_2 = A0_2.enchant_data
    L2_2 = L1_2
    L1_2 = L1_2.cancel
    L1_2(L2_2)
    A0_2.enchant_data = nil
  end
  L1_2 = A0_2.upgrade_data
  if L1_2 then
    L1_2 = A0_2.upgrade_data
    L2_2 = L1_2
    L1_2 = L1_2.cancel
    L1_2(L2_2)
    A0_2.upgrade_data = nil
  end
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_equip_exp
  L4_2 = A0_2.selected_position
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_equip_max_exp
  L5_2 = A0_2.selected_position
  L3_2 = L3_2(L4_2, L5_2)
  if L2_2 == L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2.items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.chosen_count
    if 0 < L10_2 then
      L10_2 = {}
      L11_2 = L3_1.reward_type
      L11_2 = L11_2.item
      L10_2.type = L11_2
      L11_2 = L9_2.id
      L10_2.id = L11_2
      L11_2 = L9_2.chosen_count
      L10_2.c = L11_2
      L11_2 = L9_2.chosen_count
      L10_2.amount = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L5_2 = L6_1.enchant_equipment
  L6_2 = {}
  L7_2 = A0_2.hero
  L7_2 = L7_2.id
  L6_2.hero_id = L7_2
  L7_2 = A0_2.selected_position
  L6_2.equipment_position_id = L7_2
  L6_2.items_to_use = L4_2
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_cost
  L6_2 = L6_2(L7_2)
  L7_2 = L4_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.resources
  L7_2 = L7_2.gold
  if L6_2 > L7_2 then
    L7_2 = L12_1.need_more_gold
    L8_2 = {}
    L8_2.cost = L6_2
    L7_2(L8_2)
    return
  end
  L7_2 = A0_2.equipment
  L8_2 = A0_2.selected_position
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2.item_level
  L9_2 = L4_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.execute
  L11_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = L5_1.spent_items_stat
    L10_2 = L4_2
    L11_2 = {}
    L12_2 = "impove_item"
    L13_2 = tostring
    L14_2 = A0_2.hero
    L14_2 = L14_2.id
    L13_2, L14_2 = L13_2(L14_2)
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L12_2 = "upgrade"
    L9_2(L10_2, L11_2, L12_2)
    if 0 < L6_2 then
      L9_2 = application
      L9_2 = L9_2.stat
      L10_2 = L9_2
      L9_2 = L9_2.spent
      L11_2 = {}
      L11_2.currency = "gold"
      L11_2.amount = L6_2
      L12_2 = {}
      L13_2 = "improve_item"
      L14_2 = L7_2.id
      L12_2.k3 = L14_2
      L12_2[1] = L13_2
      L11_2.mechanics = L12_2
      L12_2 = L4_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.user
      L12_2 = L12_2.resources
      L12_2 = L12_2.gold
      L11_2.value = L12_2
      L9_2(L10_2, L11_2)
    end
    L10_2 = A0_2
    L9_2 = A0_2.fill_items
    L9_2(L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.upgrade_without_animation
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L10_2 = L7_2
    L9_2 = L7_2.get_target_level
    L9_2 = L9_2(L10_2)
    if L8_2 ~= L9_2 then
      L9_2 = L19_1
      L10_2 = A0_2
      L11_2 = L7_2
      L12_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      A0_2.enchant_data = L9_2
    end
    L10_2 = A0_2
    L9_2 = A0_2.update_progress
    L9_2(L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.fill_item_info
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L10_2 = A0_2
    L9_2 = A0_2.update_item_icon
    L11_2 = A0_2.selected_position
    L9_2(L10_2, L11_2)
  end
end

L22_1.on_enchant_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.ecnhantment_check_popup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L22_1.on_enchant_max_MouseButtonPressed = L26_1

function L26_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.max_enchant
  L1_2(L2_2)
end

L22_1.on_enchant_max_MouseButtonClick = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.cancel
  L2_2(L3_2)
  L2_2 = A0_2.enchant_data
  if L2_2 then
    L2_2 = A0_2.enchant_data
    L3_2 = L2_2
    L2_2 = L2_2.cancel
    L2_2(L3_2)
    A0_2.enchant_data = nil
  end
  L2_2 = A0_2.upgrade_data
  if L2_2 then
    L2_2 = A0_2.upgrade_data
    L3_2 = L2_2
    L2_2 = L2_2.cancel
    L2_2(L3_2)
    A0_2.upgrade_data = nil
  end
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = L2_1.items
  L3_2 = L3_2.by_id
  L4_2 = A0_2.item_id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.quality
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_equip_exp
  L7_2 = A0_2.selected_position
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_equip_max_exp
  L8_2 = A0_2.selected_position
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 == L6_2 then
    return
  end
  L7_2 = L4_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.vip_level
  L8_2 = L3_1.vip_level_to_enchant_max
  if L7_2 < L8_2 then
    L8_2 = L12_1.need_vip_level
    L9_2 = {}
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["ENCHANTING.NOT_ENOUGH_VIP_format"]
    L13_2 = L3_1.vip_level_to_enchant_max
    L11_2.level = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.text = L10_2
    L8_2(L9_2)
    return
  end
  L8_2 = L2_1.enchant_levels
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L3_2]
  L8_2 = L8_2.one_click_unit_price
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L6_2 - L5_2
  L10_2 = L10_2 * L8_2
  L10_2 = L10_2 + 0.5
  L9_2 = L9_2(L10_2)
  if L2_2 < L9_2 then
    L10_2 = L12_1.need_more_gems
    L11_2 = {}
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = TRSTR
    L14_2 = L14_2["ENCHANTING.not_enought_gems_for_max_format"]
    L15_2 = L10_1.int_to_string
    L16_2 = L9_2
    L15_2 = L15_2(L16_2)
    L13_2.cost = L15_2
    L15_2 = TRSTR
    L15_2 = L15_2.icon_gems
    L13_2.resource = L15_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L11_2.text = L12_2
    L10_2(L11_2)
    return
  end
  L10_2 = L8_1.show
  L11_2 = {}
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["ENCHANTING.MAX_COSTS_format"]
  L15_2 = L10_1.int_to_string
  L16_2 = L9_2
  L15_2 = L15_2(L16_2)
  L13_2.cost = L15_2
  L15_2 = TRSTR
  L15_2 = L15_2.icon_gems
  L13_2.resource = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.text = L12_2
  L12_2 = {}
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = A0_2.equipment
    L1_3 = A0_2.selected_position
    L0_3 = L0_3[L1_3]
    L1_3 = L0_3.item_level
    L2_3 = L6_1.enchant_max
    L3_3 = {}
    L4_3 = A0_2.hero
    L4_3 = L4_3.id
    L3_3.hero_id = L4_3
    L4_3 = A0_2.selected_position
    L3_3.equipment_position_id = L4_3
    L2_3 = L2_3(L3_3)
    L3_3 = L4_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.execute
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    if L3_3 then
      L3_3 = application
      L3_3 = L3_3.stat
      L4_3 = L3_3
      L3_3 = L3_3.spent
      L5_3 = {}
      L5_3.currency = "gems"
      L6_3 = L9_2
      L5_3.amount = L6_3
      L5_3.put = "upgrade"
      L6_3 = {}
      L7_3 = "impove_item"
      L8_3 = "max"
      L6_3[1] = L7_3
      L6_3[2] = L8_3
      L5_3.mechanics = L6_3
      L6_3 = L4_1.instance
      L6_3 = L6_3.model
      L6_3 = L6_3.user
      L6_3 = L6_3.resources
      L6_3 = L6_3.gems
      L5_3.value = L6_3
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.fill_items
      L3_3(L4_3)
      L3_3 = L18_1
      L4_3 = L0_3
      L5_3 = A0_2.hero
      L5_3 = L5_3.id
      L6_3 = L23_1
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      A0_2.upgrade_data = L3_3
      L4_3 = L0_3
      L3_3 = L0_3.get_target_level
      L3_3 = L3_3(L4_3)
      if L1_3 ~= L3_3 then
        L3_3 = L19_1
        L4_3 = A0_2
        L5_3 = L0_3
        L6_3 = L1_3
        L7_3 = A0_2.upgrade_data
        L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
        A0_2.enchant_data = L3_3
      end
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_progress
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.fill_item_info
      L5_3 = L0_3
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_item_icon
      L5_3 = A0_2.selected_position
      L3_3(L4_3, L5_3)
    end
  end
  
  L12_2.on = L13_2
  L11_2.ok = L12_2
  L12_2 = {}
  L12_2.red = true
  L11_2.cancel = L12_2
  L10_2(L11_2)
end

L22_1.max_enchant = L26_1
return L22_1
