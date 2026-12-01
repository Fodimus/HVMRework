local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.titan_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.titans.enchantment.list_helper"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.selection_helper"
L12_1 = L12_1(L13_1)
L13_1 = L11_1.countable_item
L14_1 = require
L15_1 = "window.titans.enchantment.up_stars_animation"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.enchantment.item_fly_animation"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.attribs"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.animation"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = require
L20_1 = "ui.tab_page_base"
L19_1, L20_1, L21_1 = L19_1(L20_1)
L18_1 = L18_1(L19_1, L20_1, L21_1)
L18_1.name = "star_tab"

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/titans/item_stars_enchant_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2.items = L2_2
  L2_2 = {}
  A0_2.equipment = L2_2
  A0_2.up_stars_data = nil
  L2_2 = L15_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.item_fly_data = L2_2
  L2_2 = {}
  A0_2.animations = L2_2
end

L18_1._init = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.container
  if not L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "page"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.container = L1_2
    L1_2 = A0_2.window
    L1_2 = L1_2.thread
    A0_2.thread = L1_2
  end
  L1_2 = A0_2.window
  L1_2 = L1_2.hero
  A0_2.hero = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.selected_position
  A0_2.selected_position = L1_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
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
    L2_2 = 3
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

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.create_ui_elements
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_selection_helper
  L1_2 = L1_2(L2_2)
  A0_2.selection_helper = L1_2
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
end

L18_1.create_ui_elements = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.equipment
  L2_2 = A0_2.selected_position
  L1_2 = L1_2[L2_2]
  L2_2 = L18_1.can_item_enchantment
  L3_2 = L1_2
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

L18_1.on_show_modal = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._tap_helper
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_progress
    L3_2(L4_2)
  end
  L3_2 = A0_2.up_stars_data
  if L3_2 then
    L3_2 = A0_2.up_stars_data
    L4_2 = L3_2
    L3_2 = L3_2.update
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.up_stars_data
    L4_2 = L3_2
    L3_2 = L3_2.is_complete
    L3_2 = L3_2(L4_2)
    if L3_2 then
      A0_2.up_stars_data = nil
    end
  end
end

L18_1.update = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_msg_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.show_msg_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.cacl_star_gems_price
  L4_2 = A0_2.selected_position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  if L2_2 <= L3_2 then
    L4_2 = ""
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = L4_1.colors
  L4_2 = L4_2.insufficient
  ::lbl_22::
  L5_2 = L4_2
  L6_2 = L7_1.int_to_string
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L7_2 = "#ffffff"
  L8_2 = TRSTR
  L8_2 = L8_2.icon_gems
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L6_2 = L2_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L18_1.counting_max_price = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.titans
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_equip_star
  L6_2 = A0_2.selected_position
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_equip_max_star
  L7_2 = A0_2.selected_position
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_equip_star_exp
  L8_2 = A0_2.selected_position
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.get_equip_star_exp_info
  L9_2 = A0_2.selected_position
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 0
  L9_2 = L4_2 + 1
  L10_2 = L5_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L7_2[L12_2]
    L14_2 = L13_2.avail
    if L14_2 then
      L14_2 = L13_2.fragments
      L8_2 = L8_2 + L14_2
    end
  end
  L9_2 = L3_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.stats
  L9_2 = L9_2.vip_level
  L10_2 = L2_1.vip_level_to_enchant_max
  if L9_2 < L10_2 then
    L11_2 = L1_2
    L10_2 = L1_2.changeWidgetSkin
    L12_2 = "nx_common_gray_button"
    L10_2(L11_2, L12_2)
    if L6_2 < L8_2 then
      L11_2 = A0_2
      L10_2 = A0_2.counting_max_price
      L10_2, L11_2 = L10_2(L11_2)
      L1_2.caption = L11_2
      L2_2.visible = true
    else
      L10_2 = TRSTR
      L10_2 = L10_2.ENCHANT_MAX
      L1_2.caption = L10_2
      L2_2.visible = false
    end
    return
  end
  if L6_2 < L8_2 then
    L11_2 = L1_2
    L10_2 = L1_2.changeWidgetSkin
    L12_2 = "nx_common_green_button"
    L10_2(L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.counting_max_price
    L10_2, L11_2 = L10_2(L11_2)
    L1_2.caption = L11_2
    L2_2.visible = true
  else
    L11_2 = L1_2
    L10_2 = L1_2.changeWidgetSkin
    L12_2 = "nx_common_gray_button"
    L10_2(L11_2, L12_2)
    L10_2 = TRSTR
    L10_2 = L10_2.ENCHANT_MAX
    L1_2.caption = L10_2
    L2_2.visible = false
  end
end

L18_1.setup_full_enchantment = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_to_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.start_fly_to_progress = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_item_from_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.start_fly_item_from_progress = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.show_added_points
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.show_added_points = L19_1
L19_1 = {}

function L20_1(A0_2, A1_2)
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

L19_1.is_max = L20_1

function L20_1(A0_2, A1_2)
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

L19_1.is_target_max = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.target_level
  if not L1_2 then
    L1_2 = A0_2.item_level
  end
  return L1_2
end

L19_1.get_target_level = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.stars_info
  L3_2 = A0_2.item_exp
  L4_2 = L3_2 + A1_2
  L5_2 = A0_2.item_level
  L6_2 = A0_2.item_level
  L6_2 = L6_2 + 1
  L7_2 = A0_2.item_max_level
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_2[L9_2]
    L10_2 = L10_2.fragments
    if L4_2 >= L10_2 then
      L4_2 = L4_2 - L10_2
      L5_2 = L9_2
    else
      L11_2 = {}
      L12_2 = L9_2 - 1
      L11_2.level = L12_2
      L11_2.item_level = L5_2
      L11_2.item_exp = L3_2
      L12_2 = L4_2 - L3_2
      L11_2.add_exp = L12_2
      L11_2.show_add_exp = L4_2
      L11_2.max_exp = L10_2
      return L11_2
    end
  end
  L6_2 = {}
  L7_2 = A0_2.item_max_level
  L6_2.level = L7_2
  L6_2.item_level = L5_2
  L6_2.item_exp = L3_2
  L7_2 = L4_2 - L3_2
  L6_2.add_exp = L7_2
  L6_2.show_add_exp = L4_2
  L7_2 = A0_2.item_max_level
  L7_2 = L2_2[L7_2]
  L7_2 = L7_2.fragments
  L6_2.max_exp = L7_2
  return L6_2
end

L19_1.get_item_exp_data = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L16_1.attrib_names
  L2_2 = L1_1.titans_items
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
    L10_2 = L8_2
    L11_2 = "_S"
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

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L10_1.fill_layout
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hero
  L1_2(L2_2, L3_2)
  L1_2 = assert
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = 3
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = L1_2
    L6_2 = L1_2.get_curr_equip_id
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "container_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L8_2 = {}
      L8_2.id = L6_2
      L8_2.position = L5_2
      L10_2 = L1_2
      L9_2 = L1_2.get_equip_star
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.item_level = L9_2
      L10_2 = L1_2
      L9_2 = L1_2.get_equip_max_star
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.item_max_level = L9_2
      L10_2 = L1_2
      L9_2 = L1_2.get_equip_star_exp
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.item_exp = L9_2
      L10_2 = L1_2
      L9_2 = L1_2.get_equip_star_exp_info
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.stars_info = L9_2
      L10_2 = L1_2
      L9_2 = L1_2.get_equip_star_max_exp
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.item_max_exp = L9_2
      L9_2 = L20_1
      L10_2 = L6_2
      L9_2 = L9_2(L10_2)
      L8_2.attribs = L9_2
      L10_2 = L1_2
      L9_2 = L1_2.get_equip_level
      L11_2 = L5_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.equip_level = L9_2
      L9_2 = L8_2.item_level
      L10_2 = L8_2.item_max_level
      if L9_2 == L10_2 then
        L9_2 = L8_2.item_max_exp
        L8_2.item_exp = L9_2
      end
      L9_2 = A0_2.equipment
      L10_2 = setmetatable
      L11_2 = L8_2
      L12_2 = {}
      L13_2 = L19_1
      L12_2.__index = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2[L5_2] = L10_2
      L9_2 = L10_1.fill_item_slot
      L10_2 = L7_2
      L11_2 = {}
      L11_2.id = L6_2
      L12_2 = L8_2.item_level
      L11_2.star = L12_2
      L12_2 = L8_2.stars_info
      L12_2 = #L12_2
      L11_2.max_stars = L12_2
      L12_2 = L8_2.equip_level
      L11_2.level = L12_2
      L9_2(L10_2, L11_2)
      L10_2 = L7_2
      L9_2 = L7_2.eventMouseButtonPressed
      
      function L11_2()
        local L0_3, L1_3, L2_3
        L0_3 = L8_1.check_play_press_sound
        L1_3 = L7_2
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.item_icon_pressed
        L2_3 = L5_2
        L0_3(L1_3, L2_3)
      end
      
      L9_2(L10_2, L11_2)
      L10_2 = L7_2
      L9_2 = L7_2.eventMouseButtonClick
      
      function L11_2()
        local L0_3, L1_3, L2_3
        L0_3 = L8_1.check_play_click_sound
        L1_3 = L7_2
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.item_icon_clicked
        L2_3 = L5_2
        L0_3(L1_3, L2_3)
      end
      
      L9_2(L10_2, L11_2)
      L10_2 = L7_2
      L9_2 = L7_2.eventMouseButtonReleased
      
      function L11_2()
        local L0_3, L1_3
        L0_3 = A0_2.selection_helper
        L1_3 = L0_3
        L0_3 = L0_3.on_mouse_released
        L0_3(L1_3)
      end
      
      L9_2(L10_2, L11_2)
    else
      L8_2 = L10_1.empty_slot
      L9_2 = L7_2
      L8_2(L9_2)
    end
  end
  L2_2 = A0_2.update_icon_anim
  if not L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    L3_2 = L17_1.load_skeleton_animation
    L4_2 = {}
    L4_2.skelet = "/images/animations/casting.nxa"
    L4_2.shared = true
    L4_2.scale = 0.1
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.AddObject
    L6_2 = L3_2.container
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    L6_2 = L3_2.controller
    L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L4_2 = L2_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L5_2.root = L2_2
    L5_2.skeleton = L3_2
    L5_2.tr = L4_2
    A0_2.update_icon_anim = L5_2
  end
end

L18_1.setup_window = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1
  L2_2 = A0_2.root
  L3_2 = "select_bg_"
  L4_2 = 3
  return L1_2(L2_2, L3_2, L4_2)
end

L18_1.get_selection_helper = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.equipment
  L3_2 = L3_2[A1_2]
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_target_level
    L4_2 = L4_2(L5_2)
  end
  L5_2 = L10_1.fill_item_slot
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "container_"
  L9_2 = A1_2
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L3_2.id
  L7_2.id = L8_2
  L7_2.star = L4_2
  L8_2 = L3_2.stars_info
  L8_2 = #L8_2
  L7_2.max_stars = L8_2
  L8_2 = L3_2.equip_level
  L7_2.level = L8_2
  L5_2(L6_2, L7_2)
end

L18_1.update_item_icon = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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
  L8_2 = L7_1.int_to_string
  L9_2 = A2_2 + A3_2
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = L7_1.int_to_string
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

L18_1.edit_progress = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L18_1.can_item_enchantment = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L3_2 = L18_1.can_item_enchantment
  L4_2 = L2_2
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
    L7_2 = L7_2["titan_star_tab.cannot_be_enchant"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = A0_2.selection_helper
  L4_2 = L3_2
  L3_2 = L3_2.on_mouse_pressed
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L18_1.item_icon_pressed = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L3_2 = L18_1.can_item_enchantment
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.item_fly_data
  L4_2 = L3_2
  L3_2 = L3_2.cancel
  L3_2(L4_2)
  L3_2 = A0_2.up_stars_data
  if L3_2 then
    L3_2 = A0_2.up_stars_data
    L4_2 = L3_2
    L3_2 = L3_2.cancel
    L3_2(L4_2)
    A0_2.up_stars_data = nil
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
  L3_2 = A0_2.window
  L4_2 = A0_2.selected_position
  L3_2.selected_position = L4_2
  L3_2 = L2_2.id
  A0_2.item_id = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_items
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_items_for_choosen
  L3_2(L4_2)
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

L18_1.item_icon_clicked = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._tap_helper
  if L1_2 then
    L1_2 = A0_2._tap_helper
    L2_2 = L1_2
    L1_2 = L1_2.update_data
    L3_2 = A0_2.items
    L1_2(L2_2, L3_2)
  end
end

L18_1.update_items_for_choosen = L21_1

function L21_1(A0_2)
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

L18_1.get_current_exp = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.titans
  L6_2 = A0_2.hero
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.cacl_star_update_price
  L8_2 = A0_2.selected_position
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  return L6_2
end

L18_1.get_cost = L21_1

function L21_1(A0_2)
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
    L5_2 = L4_2.stars_info
    L5_2 = #L5_2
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
    L8_2 = L6_2.level
    L9_2 = L4_2.item_max_level
    if L8_2 >= L9_2 then
      L8_2 = math
      L8_2 = L8_2.max
      L9_2 = 0
      L10_2 = L6_2.max_exp
      L11_2 = L6_2.item_exp
      L10_2 = L10_2 - L11_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L8_2
      L9_2 = A0_2
      L8_2 = A0_2.edit_progress
      L10_2 = L6_2.max_exp
      L11_2 = L6_2.item_exp
      L12_2 = L7_2
      L13_2 = L5_2
      L14_2 = L6_2.level
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    else
      L9_2 = A0_2
      L8_2 = A0_2.edit_progress
      L10_2 = L6_2.max_exp
      L11_2 = L6_2.item_exp
      L12_2 = L7_2
      L13_2 = L5_2
      L14_2 = L6_2.level
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    end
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
      L9_2 = L3_1.instance
      L9_2 = L9_2.model
      L9_2 = L9_2.user
      L9_2 = L9_2.resources
      L9_2 = L9_2.gold
      if L8_2 > L9_2 then
        L9_2 = L4_1.colors
        L9_2 = L9_2.insufficient
        L10_2 = L7_1.int_to_string
        L11_2 = L8_2
        L10_2 = L10_2(L11_2)
        L11_2 = "#FFFFFF"
        L12_2 = TRSTR
        L12_2 = L12_2.icon_gold
        L2_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      else
        L9_2 = "#FFFFFF"
        L10_2 = L7_1.int_to_string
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
      goto lbl_108
    end
  end
  L8_2 = "nx_common_green_button"
  ::lbl_108::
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

L18_1.update_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_star_exp
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.item_exp = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_star
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.item_level = L3_2
  L3_2 = 0
  L4_2 = A1_2.item_level
  L4_2 = L4_2 + 1
  L5_2 = A1_2.item_max_level
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A1_2.stars_info
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.avail
    if L9_2 then
      L9_2 = L8_2.fragments
      L3_2 = L3_2 + L9_2
    end
  end
  A1_2.item_max_exp = L3_2
end

L18_1.upgrade_without_animation = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = {}
  A0_2.items = L2_2
  L2_2 = A0_2.item_id
  if L2_2 then
    L2_2 = L1_1.titans_items
    L2_2 = L2_2.by_id
    L3_2 = A0_2.item_id
    L2_2 = L2_2[L3_2]
  end
  if L2_2 then
    L3_2 = L2_2.fragment_id
    L5_2 = L1_2
    L4_2 = L1_2.get_titans_items_count
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if 0 < L4_2 then
      L5_2 = L1_1.titans_items
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L3_2]
      L6_2 = L13_1
      L7_2 = L3_2
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.items
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2
    L8_2.idx = L6_2
  end
  L3_2 = A0_2._tap_helper
  if L3_2 then
    L3_2 = A0_2._tap_helper
    L4_2 = L3_2
    L3_2 = L3_2.update_data
    L5_2 = A0_2.items
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "loot_list"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_tap_helper
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._tap_helper = L4_2
  L4_2 = A0_2._tap_helper
  L3_2.delegate = L4_2
  A0_2.items_list_w = L3_2
end

L18_1.fill_items = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L11_1
  L3_2 = A1_2
  L4_2 = A0_2.items
  L5_2 = A0_2
  L6_2 = "titans_item"
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L18_1.create_tap_helper = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
    L2_2 = A0_2.items
    L2_2 = L2_2[1]
    if not L2_2 then
      L2_2 = A0_2.item_id
      if L2_2 then
        L2_2 = L1_1.titans_items
        L2_2 = L2_2.by_id
        L3_2 = A0_2.item_id
        L2_2 = L2_2[L3_2]
        L3_2 = L2_2.fragment_id
        L4_2 = L4_1.get_titan_item_name
        L5_2 = L3_2
        L4_2 = L4_2(L5_2)
        L5_2 = L4_1.quality_to_color
        L6_2 = L2_2.quality
        L5_2 = L5_2(L6_2)
        L6_2 = L4_1.quality_to_name
        L7_2 = L2_2.quality
        L6_2 = L6_2(L7_2)
        L7_2 = "#ffffff"
        L5_2 = L5_2 .. L6_2 .. L7_2
        L6_2 = L0_1.format
        L7_2 = {}
        L8_2 = TRSTR
        L8_2 = L8_2["titan_enchanting.fragment_need_for_choose_item"]
        L7_2.item = L4_2
        L7_2.quality = L5_2
        L7_2[1] = L8_2
        L6_2 = L6_2(L7_2)
        L7_2 = A0_2.root
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = "items_label"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.caption = L6_2
        L7_2 = A0_2.root
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = "shade"
        L7_2 = L7_2(L8_2, L9_2)
        L7_2.visible = false
    end
    else
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "items_label"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = TRSTR
      L3_2 = L3_2["titans.stars_upgrade.title"]
      L2_2.caption = L3_2
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "shade"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.visible = false
    end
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
  L2_2 = L4_1.get_titan_item_name
  L3_2 = A1_2.id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_name"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L3_2.textSize
  L5_2 = L5_2.width
  L6_2 = L3_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L4_2 = L10_1.fill_item_slot
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.id = L7_2
  L7_2 = A1_2.item_level
  L6_2.star = L7_2
  L7_2 = A1_2.stars_info
  L7_2 = #L7_2
  L6_2.max_stars = L7_2
  L7_2 = A1_2.equip_level
  L6_2.level = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "star_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2.right
  L7_2 = L4_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = A1_2.stars_info
  L5_2 = #L5_2
  L7_2 = A1_2
  L6_2 = A1_2.get_target_level
  L6_2 = L6_2(L7_2)
  L7_2 = 1
  L8_2 = L5_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "star_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = true
    L12_2 = L10_2 <= L6_2
    L11_2.enabled = L12_2
  end
  L7_2 = L5_2 + 1
  L8_2 = 10
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "star_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.setup_full_enchantment
  L7_2(L8_2)
end

L18_1.fill_item_info = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if 0 < A3_2 then
    L5_2 = A4_2
    L6_2 = L7_1.int_to_string_plus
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

L18_1.set_add_attrib = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = A0_2.improve_list_w
  L4_2 = A2_2.level
  L5_2 = A1_2.item_level
  L6_2 = A0_2.up_stars_data
  if L6_2 then
    L6_2 = A0_2.up_stars_data
    L7_2 = L6_2
    L6_2 = L6_2.get_attrib_item_added_level
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2 or L4_2
    if not L6_2 then
    end
    L6_2 = A0_2.up_stars_data
    L7_2 = L6_2
    L6_2 = L6_2.get_attrib_item_level
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2 or L5_2
    if not L6_2 then
    end
  end
  if L4_2 <= L5_2 then
    L6_2 = L4_1.colors
    L6_2 = L6_2.attrib_base
    if L6_2 then
      goto lbl_25
    end
  end
  L6_2 = L4_1.colors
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
      L23_2 = L7_1.int_to_string_plus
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

L18_1.fill_item_attribs = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_star
  L5_2 = A0_2.selected_position
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_equip_max_star
  L6_2 = A0_2.selected_position
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 >= L4_2 then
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

L18_1.ecnhantment_check_popup = L21_1

function L21_1(A0_2, A1_2)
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

L18_1.on_enchant_MouseButtonPressed = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.item_fly_data
  L2_2 = L1_2
  L1_2 = L1_2.cancel
  L1_2(L2_2)
  L1_2 = A0_2.up_stars_data
  if L1_2 then
    L1_2 = A0_2.up_stars_data
    L2_2 = L1_2
    L1_2 = L1_2.cancel
    L1_2(L2_2)
    A0_2.up_stars_data = nil
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_equip_star
  L4_2 = A0_2.selected_position
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_equip_max_star
  L5_2 = A0_2.selected_position
  L3_2 = L3_2(L4_2, L5_2)
  if L2_2 >= L3_2 then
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
      L11_2 = L2_1.reward_type
      L11_2 = L11_2.titan_item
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
  L6_2 = A0_2
  L5_2 = A0_2.get_cost
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gold
  if L5_2 > L6_2 then
    L6_2 = L9_1.need_more_gold
    L7_2 = {}
    L7_2.cost = L5_2
    L6_2(L7_2)
    return
  end
  L6_2 = L5_1.titan_update_item
  L7_2 = {}
  L8_2 = A0_2.hero
  L8_2 = L8_2.id
  L7_2.hero_id = L8_2
  L8_2 = A0_2.selected_position
  L7_2.slot_id = L8_2
  L7_2.items_to_use = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.equipment
  L8_2 = A0_2.selected_position
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2.item_level
  L9_2 = L3_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.execute
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = A0_2.window
    L9_2.accepted = true
    L9_2 = L3_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.titans
    L10_2 = A0_2.hero
    L10_2 = L10_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.get_equip_star
    L12_2 = A0_2.selected_position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = {}
    L12_2 = "improve_titan_item"
    L13_2 = A0_2.hero
    L13_2 = L13_2.id
    L11_2.k1 = L13_2
    L11_2.k2 = L10_2
    L13_2 = L7_2.id
    L11_2.k3 = L13_2
    L11_2[1] = L12_2
    L12_2 = L4_1.spent_titan_items_stat
    L13_2 = L4_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    if 0 < L5_2 then
      L12_2 = application
      L12_2 = L12_2.stat
      L13_2 = L12_2
      L12_2 = L12_2.spent
      L14_2 = {}
      L14_2.currency = "gold"
      L14_2.amount = L5_2
      L14_2.mechanics = L11_2
      L15_2 = L3_1.instance
      L15_2 = L15_2.model
      L15_2 = L15_2.user
      L15_2 = L15_2.resources
      L15_2 = L15_2.gold
      L14_2.value = L15_2
      L12_2(L13_2, L14_2)
    end
    L13_2 = A0_2
    L12_2 = A0_2.fill_items
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.update_items_for_choosen
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.upgrade_without_animation
    L14_2 = L7_2
    L12_2(L13_2, L14_2)
    L13_2 = L7_2
    L12_2 = L7_2.get_target_level
    L12_2 = L12_2(L13_2)
    if L8_2 ~= L12_2 then
      L12_2 = L14_1
      L13_2 = A0_2
      L14_2 = L7_2
      L15_2 = L8_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      A0_2.up_stars_data = L12_2
      L12_2 = A0_2.window
      L12_2._upgraded = true
      if L8_2 == 5 then
        L13_2 = A0_2
        L12_2 = A0_2.anim_icon
        L12_2(L13_2)
        L13_2 = A0_2
        L12_2 = A0_2.update_item_icon
        L14_2 = A0_2.selected_position
        L15_2 = L8_2 + 1
        L12_2(L13_2, L14_2, L15_2)
      end
    end
    L13_2 = A0_2
    L12_2 = A0_2.update_progress
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.fill_item_info
    L14_2 = L7_2
    L12_2(L13_2, L14_2)
  end
end

L18_1.on_enchant_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.ecnhantment_check_popup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.on_enchant_max_MouseButtonPressed = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.max_enchant
  L1_2(L2_2)
end

L18_1.on_enchant_max_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.cancel
  L2_2(L3_2)
  L2_2 = A0_2.up_stars_data
  if L2_2 then
    L2_2 = A0_2.up_stars_data
    L3_2 = L2_2
    L2_2 = L2_2.cancel
    L2_2(L3_2)
    A0_2.up_stars_data = nil
  end
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_star
  L5_2 = A0_2.selected_position
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_equip_max_star
  L6_2 = A0_2.selected_position
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 >= L4_2 then
    return
  end
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.gems
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.vip_level
  L7_2 = L2_1.vip_level_to_enchant_max
  if L6_2 < L7_2 then
    L7_2 = L9_1.need_vip_level
    L8_2 = {}
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["ENCHANTING.NOT_ENOUGH_VIP_format"]
    L12_2 = L2_1.vip_level_to_enchant_max
    L10_2.level = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.text = L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.counting_max_price
  L7_2 = L7_2(L8_2)
  if L5_2 < L7_2 then
    L8_2 = L9_1.need_more_gems
    L9_2 = {}
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["ENCHANTING.not_enought_gems_for_max_format"]
    L13_2 = L7_1.int_to_string
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L11_2.cost = L13_2
    L13_2 = TRSTR
    L13_2 = L13_2.icon_gems
    L11_2.resource = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.text = L10_2
    L8_2(L9_2)
    return
  end
  L8_2 = L6_1.show
  L9_2 = {}
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["titan_item.level_max_cost_format"]
  L13_2 = L7_1.int_to_string
  L14_2 = L7_2
  L13_2 = L13_2(L14_2)
  L11_2.cost = L13_2
  L13_2 = TRSTR
  L13_2 = L13_2.icon_gems
  L11_2.resource = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.text = L10_2
  L10_2 = {}
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2.equipment
    L1_3 = A0_2.selected_position
    L0_3 = L0_3[L1_3]
    L1_3 = L0_3.item_level
    L2_3 = L5_1.titan_max_update_item
    L3_3 = {}
    L4_3 = A0_2.hero
    L4_3 = L4_3.id
    L3_3.hero_id = L4_3
    L4_3 = A0_2.selected_position
    L3_3.slot_id = L4_3
    L3_3.stars = true
    L2_3 = L2_3(L3_3)
    L3_3 = L3_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.execute
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    if L3_3 then
      L3_3 = L3_1.instance
      L3_3 = L3_3.model
      L3_3 = L3_3.titans
      L4_3 = A0_2.hero
      L4_3 = L4_3.id
      L3_3 = L3_3[L4_3]
      L5_3 = L3_3
      L4_3 = L3_3.get_equip_star
      L6_3 = A0_2.selected_position
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = {}
      L6_3 = "improve_titan_item"
      L7_3 = A0_2.hero
      L7_3 = L7_3.id
      L5_3.k1 = L7_3
      L5_3.k2 = L4_3
      L7_3 = L0_3.id
      L5_3.k3 = L7_3
      L5_3[1] = L6_3
      L6_3 = application
      L6_3 = L6_3.stat
      L7_3 = L6_3
      L6_3 = L6_3.spent
      L8_3 = {}
      L8_3.currency = "gems"
      L9_3 = L7_2
      L8_3.amount = L9_3
      L8_3.mechanics = L5_3
      L9_3 = L3_1.instance
      L9_3 = L9_3.model
      L9_3 = L9_3.user
      L9_3 = L9_3.resources
      L9_3 = L9_3.gems
      L8_3.value = L9_3
      L6_3(L7_3, L8_3)
      L6_3 = A0_2._tap_helper
      L7_3 = L6_3
      L6_3 = L6_3.reset
      L6_3(L7_3)
      L6_3 = A0_2._tap_helper
      L7_3 = L6_3
      L6_3 = L6_3.clear_selections
      L6_3(L7_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.upgrade_without_animation
      L8_3 = L0_3
      L6_3(L7_3, L8_3)
      L7_3 = L0_3
      L6_3 = L0_3.get_target_level
      L6_3 = L6_3(L7_3)
      if L1_3 ~= L6_3 then
        L6_3 = L14_1
        L7_3 = A0_2
        L8_3 = L0_3
        L9_3 = L1_3
        L6_3 = L6_3(L7_3, L8_3, L9_3)
        A0_2.up_stars_data = L6_3
        L6_3 = A0_2.window
        L6_3._upgraded = true
        if L1_3 <= 5 then
          L7_3 = L0_3
          L6_3 = L0_3.get_target_level
          L6_3 = L6_3(L7_3)
          if 5 < L6_3 then
            L6_3 = A0_2
            L7_3 = L6_3
            L6_3 = L6_3.anim_icon
            L6_3(L7_3)
            L6_3 = A0_2
            L7_3 = L6_3
            L6_3 = L6_3.update_item_icon
            L8_3 = A0_2.selected_position
            L9_3 = L1_3 + 1
            L6_3(L7_3, L8_3, L9_3)
          end
        end
      end
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.update_progress
      L6_3(L7_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.fill_item_info
      L8_3 = L0_3
      L6_3(L7_3, L8_3)
    end
  end
  
  L10_2.on = L11_2
  L9_2.ok = L10_2
  L10_2 = {}
  L10_2.red = true
  L9_2.cancel = L10_2
  L8_2(L9_2)
end

L18_1.max_enchant = L21_1

function L21_1(A0_2, A1_2, A2_2)
end

L18_1.on_stop_using = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_window
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.fill_items
    L2_2(L3_2)
    L2_2 = A0_2.selected_position
    if L2_2 ~= -1 then
      L2_2 = A0_2.equipment
      L3_2 = A0_2.selected_position
      L2_2 = L2_2[L3_2]
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.item_icon_clicked
        L4_2 = A0_2.selected_position
        L2_2(L3_2, L4_2)
    end
    else
      L2_2 = 1
      L3_2 = 3
      L4_2 = 1
      for L5_2 = L2_2, L3_2, L4_2 do
        L6_2 = A0_2.equipment
        L6_2 = L6_2[L5_2]
        if L6_2 then
          L7_2 = A0_2
          L6_2 = A0_2.item_icon_clicked
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
          L6_2 = A0_2.selected_position
          if L6_2 ~= -1 then
            L6_2 = A0_2.equipment
            L6_2 = L6_2[L5_2]
            L6_2 = L6_2.item_level
            L7_2 = A0_2.equipment
            L7_2 = L7_2[L5_2]
            L7_2 = L7_2.item_max_level
            if L6_2 < L7_2 then
              break
            end
          end
        end
      end
    end
  end
end

L18_1.process_events = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_fly_data
  L2_2 = L1_2
  L1_2 = L1_2.cancel
  L1_2(L2_2)
  L1_2 = A0_2.up_stars_data
  if L1_2 then
    L1_2 = A0_2.up_stars_data
    L2_2 = L1_2
    L1_2 = L1_2.cancel
    L1_2(L2_2)
    A0_2.up_stars_data = nil
  end
  L1_2 = A0_2._tap_helper
  if L1_2 then
    L1_2 = A0_2._tap_helper
    L2_2 = L1_2
    L1_2 = L1_2.clear_selections
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_hide = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container_"
  L4_2 = A0_2.selected_position
  L5_2 = "_anim"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.update_icon_anim
    if L2_2 then
      L2_2 = A0_2.update_icon_anim
      L2_2 = L2_2.root
      L1_2.object = L2_2
      L2_2 = A0_2.update_icon_anim
      L2_2 = L2_2.tr
      L3_2 = Sandbox
      L3_2 = L3_2.Vector2f
      L4_2 = L1_2.width
      L4_2 = L4_2 * 0.5
      L5_2 = L1_2.height
      L6_2 = A0_2.selected_position
      if L6_2 == 2 then
        L6_2 = 0.8
        if L6_2 then
          goto lbl_30
        end
      end
      L6_2 = 1.3
      ::lbl_30::
      L5_2 = L5_2 * L6_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.Translate = L3_2
      L2_2 = A0_2.update_icon_anim
      L2_2 = L2_2.skeleton
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.StartAnimation
      L4_2 = "Start"
      L5_2 = 1
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = A0_2.update_icon_anim
      L2_2 = L2_2.skeleton
      L2_2 = L2_2.controller
      
      function L3_2()
        local L0_3, L1_3
        L1_2.object = nil
      end
      
      L2_2.OnEnd = L3_2
    end
  end
end

L18_1.anim_icon = L21_1
return L18_1
