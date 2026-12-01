local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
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
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.item_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.pets.list_helper"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.selection_helper"
L14_1 = L14_1(L15_1)
L15_1 = L13_1.countable_item
L16_1 = require
L17_1 = "window.pets.item_fly_animation"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.attribs"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.message_box"
L18_1 = L18_1(L19_1)
L19_1 = L17_1.pet_attrib_names
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.name = "pet_slot_modal"

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L20_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/pets/pet_slot_item_window.layout"
  A0_2.hero = A1_2
  L3_2 = {}
  A0_2.items = L3_2
  L3_2 = {}
  A0_2.equipment = L3_2
  L3_2 = A2_2.idx
  if not L3_2 then
    L3_2 = -1
  end
  A0_2.selected_position = L3_2
  L3_2 = L16_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2.item_fly_data = L3_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L20_1.baseclass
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
          L5_2 = L5_2.level
          L6_2 = A0_2.equipment
          L6_2 = L6_2[L4_2]
          L6_2 = L6_2.max_level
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

L20_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.equipment
  L2_2 = A0_2.selected_position
  L1_2 = L1_2[L2_2]
  L2_2 = L20_1.slot_exist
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
  L2_2 = A0_2.setup_full_enchantment
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_progress
  L2_2(L3_2)
end

L20_1.on_show_modal = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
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
end

L20_1.update = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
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

L20_1.show_msg_popup = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_to_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L20_1.start_fly_to_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_item_from_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L20_1.start_fly_item_from_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.show_added_points
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L20_1.show_added_points = L21_1
L21_1 = {}

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.max_exp
  L3_2 = A0_2.exp
  L3_2 = L3_2 + A1_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.exp
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.max_exp
  L3_2 = L3_2 >= L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L21_1.is_max = L22_1

function L22_1(A0_2, A1_2)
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
  L2_2 = A0_2.max_exp
  L3_2 = A0_2.target_exp
  L3_2 = L3_2 + A1_2
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.target_exp
  L3_2 = L3_2 + A1_2
  L4_2 = A0_2.max_exp
  L3_2 = L3_2 >= L4_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L21_1.is_target_max = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = A0_2.target_level
  if not L1_2 then
    L1_2 = A0_2.level
  end
  return L1_2
end

L21_1.get_target_level = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = A0_2.exp
  L3_2 = L2_2 + A1_2
  L4_2 = A0_2.level
  L5_2 = {}
  L5_2.max_level = 1
  L5_2.level = L4_2
  L5_2.exp = L2_2
  L6_2 = L3_2 - L2_2
  L5_2.add_exp = L6_2
  L6_2 = A0_2.max_exp
  L5_2.max_exp = L6_2
  return L5_2
end

L21_1.get_item_exp_data = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  L3_2 = "equip"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L4_2 = A1_2[L3_2]
  L5_2 = ipairs
  L6_2 = L19_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2[L9_2]
    if not L10_2 then
      L10_2 = 0
    end
    if 0 < L10_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = {}
      L13_2.base = 0
      L13_2.add = L10_2
      L13_2.attr_name = L9_2
      L14_2 = TRSTR
      L15_2 = "pet_attr."
      L16_2 = L9_2
      L17_2 = ".name"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L14_2 = L14_2[L15_2]
      L13_2.name = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  return L2_2
end

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L7_1.fill_layout
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "hero_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hero
  L1_2(L2_2, L3_2)
  L1_2 = L5_1.get_pet_name
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["pet_slots_upgrade.caption_format"]
  L4_2.pet = L1_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = assert
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.pets
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = L2_2
    L8_2 = L2_2.get_equip_id
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "container_"
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L2_1.pets_slots
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L8_2]
    if L10_2 then
      L11_2 = L10_2.level
      L12_2 = L2_2.level
    end
    L11_2 = L11_2 <= L12_2 or L11_2
    if L11_2 and L8_2 ~= 0 then
      L12_2 = {}
      L12_2.id = L8_2
      L12_2.position = L7_2
      L14_2 = L2_2
      L13_2 = L2_2.get_equip_level
      L15_2 = L7_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.level = L13_2
      L14_2 = L2_2
      L13_2 = L2_2.get_equip_max_level
      L15_2 = L7_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.max_level = L13_2
      L14_2 = L2_2
      L13_2 = L2_2.get_equip_exp
      L15_2 = L7_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.exp = L13_2
      L14_2 = L2_2
      L13_2 = L2_2.get_equip_max_exp
      L15_2 = L7_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.max_exp = L13_2
      L13_2 = L22_1
      L14_2 = L7_2
      L15_2 = L3_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.attribs = L13_2
      L13_2 = L7_1.fill_pet_slot
      L14_2 = L9_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = A0_2.equipment
      L14_2 = setmetatable
      L15_2 = L12_2
      L16_2 = {}
      L17_2 = L21_1
      L16_2.__index = L17_2
      L14_2 = L14_2(L15_2, L16_2)
      L13_2[L7_2] = L14_2
      L14_2 = L9_2
      L13_2 = L9_2.eventMouseButtonPressed
      
      function L15_2()
        local L0_3, L1_3, L2_3
        L0_3 = L10_1.check_play_press_sound
        L1_3 = L9_2
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.item_icon_pressed
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
      end
      
      L13_2(L14_2, L15_2)
      L14_2 = L9_2
      L13_2 = L9_2.eventMouseButtonClick
      
      function L15_2()
        local L0_3, L1_3, L2_3
        L0_3 = L10_1.check_play_click_sound
        L1_3 = L9_2
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.item_icon_clicked
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
      end
      
      L13_2(L14_2, L15_2)
      L14_2 = L9_2
      L13_2 = L9_2.eventMouseButtonReleased
      
      function L15_2()
        local L0_3, L1_3
        L0_3 = A0_2.selection_helper
        L1_3 = L0_3
        L0_3 = L0_3.on_mouse_released
        L0_3(L1_3)
      end
      
      L13_2(L14_2, L15_2)
    else
      L12_2 = L12_1.empty_slot
      L13_2 = L9_2
      L12_2(L13_2)
    end
  end
end

L20_1.setup_window = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1
  L2_2 = A0_2.root
  L3_2 = "select_bg_"
  L4_2 = 6
  return L1_2(L2_2, L3_2, L4_2)
end

L20_1.get_selection_helper = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_target_level
  L3_2 = L3_2(L4_2)
  L4_2 = L7_1.fill_pet_slot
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
  L4_2(L5_2, L6_2)
end

L20_1.update_item_icon = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L8_2 = L9_1.int_to_string
  L9_2 = A2_2 + A3_2
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = L9_1.int_to_string
  L11_2 = A1_2
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  ::lbl_45::
end

L20_1.edit_progress = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.pets_slots
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  L2_2 = not L1_2
  L2_2 = not L2_2
  return L2_2
end

L20_1.slot_exist = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L3_2 = L20_1.slot_exist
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
    L7_2 = L7_2["pet_slots_upgrade.cannnot_used"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = A0_2.selection_helper
  L4_2 = L3_2
  L3_2 = L3_2.on_mouse_pressed
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L20_1.item_icon_pressed = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.equipment
  L2_2 = L2_2[A1_2]
  L3_2 = L20_1.slot_exist
  L4_2 = L2_2.id
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.item_fly_data
  L4_2 = L3_2
  L3_2 = L3_2.cancel
  L3_2(L4_2)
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

L20_1.item_icon_clicked = L23_1

function L23_1(A0_2)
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

L20_1.get_current_exp = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.equipment
  L2_2 = A0_2.selected_position
  L1_2 = L1_2[L2_2]
  L3_2 = A0_2
  L2_2 = A0_2.get_current_exp
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.max_exp
  L4_2 = L1_2.exp
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L2_2
  L7_2 = L3_2 - L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2 = L5_2
  L5_2 = L2_1.pets_slots
  L5_2 = L5_2.by_id
  L6_2 = L1_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.price
  L7_2 = L6_2 * L2_2
  return L7_2
end

L20_1.get_cost = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L3_2 = A0_2.equipment
  L4_2 = A0_2.selected_position
  L3_2 = L3_2[L4_2]
  L4_2 = L2_1.pets_slots
  L4_2 = L4_2.by_id
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L3_2
  L5_2 = L3_2.is_target_max
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L1_2
    L5_2 = L1_2.changeWidgetSkin
    L7_2 = "nx_common_gray_button"
    L5_2(L6_2, L7_2)
    L5_2 = TRSTR
    L5_2 = L5_2["pet.equip.maximum"]
    L1_2.caption = L5_2
    L2_2.visible = false
  else
    L6_2 = L1_2
    L5_2 = L1_2.changeWidgetSkin
    L7_2 = "nx_common_green_button"
    L5_2(L6_2, L7_2)
    L5_2 = L4_2.gem_price
    L6_2 = L3_2.max_exp
    L7_2 = L3_2.exp
    L6_2 = L6_2 - L7_2
    L5_2 = L5_2 * L6_2
    L6_2 = L4_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.gems
    if L5_2 <= L6_2 then
      L7_2 = ""
      if L7_2 then
        goto lbl_55
      end
    end
    L7_2 = L5_1.colors
    L7_2 = L7_2.insufficient
    ::lbl_55::
    L8_2 = L7_2
    L9_2 = L9_1.int_to_string
    L10_2 = L5_2
    L9_2 = L9_2(L10_2)
    L10_2 = "#ffffff"
    L11_2 = TRSTR
    L11_2 = L11_2.icon_gems
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    L1_2.caption = L8_2
    L2_2.visible = true
  end
end

L20_1.setup_full_enchantment = L23_1

function L23_1(A0_2)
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
    L5_2 = L4_2.max_level
    L7_2 = L4_2
    L6_2 = L4_2.get_item_exp_data
    L8_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L6_2.add_exp
    L9_2 = L6_2.max_exp
    L10_2 = L6_2.exp
    L9_2 = L9_2 - L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.edit_progress
    L10_2 = L6_2.max_exp
    L11_2 = L6_2.exp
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
        L10_2 = L9_1.int_to_string
        L11_2 = L8_2
        L10_2 = L10_2(L11_2)
        L11_2 = "#FFFFFF"
        L12_2 = TRSTR
        L12_2 = L12_2.icon_gold
        L2_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
      else
        L9_2 = "#FFFFFF"
        L10_2 = L9_1.int_to_string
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
    L6_2 = L6_2["pet.equip.create"]
    L4_2.caption = L6_2
    L5_2.visible = false
  end
end

L20_1.update_progress = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_exp
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.exp = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_equip_level
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.level = L3_2
end

L20_1.upgrade_without_animation = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.get_all_pets_stones
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.soul_stone_id
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.stone_id
    if L10_2 ~= L3_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = {}
  A0_2.items = L5_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.stone_id
    if not L10_2 then
      L10_2 = L9_2.item_id
    end
    L11_2 = L2_1.items
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L12_2 = L15_1
    L13_2 = L10_2
    L14_2 = L11_2
    L15_2 = L9_2.amount
    L16_2 = nil
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.items
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.pet_fragments
  if 0 < L5_2 then
    L6_2 = L15_1
    L7_2 = nil
    L8_2 = nil
    L9_2 = L5_2
    L10_2 = L3_1.reward_type
    L10_2 = L10_2.pet_fragments
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.items
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = A0_2.items
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.count
    L3_3 = A1_3.count
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = A0_2.items
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2
    L11_2.idx = L9_2
  end
  L6_2 = A0_2._tap_helper
  if L6_2 then
    L6_2 = A0_2._tap_helper
    L7_2 = L6_2
    L6_2 = L6_2.update_data
    L8_2 = A0_2.items
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "loot_list"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.create_tap_helper
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2._tap_helper = L7_2
  L7_2 = A0_2._tap_helper
  L6_2.delegate = L7_2
  A0_2.items_list_w = L6_2
end

L20_1.fill_items = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1
  L3_2 = A1_2
  L4_2 = A0_2.items
  L5_2 = A0_2
  return L2_2(L3_2, L4_2, L5_2)
end

L20_1.create_tap_helper = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
    L3_2 = L3_2["pet_slots_upgrade.items_not_need"]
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
    L3_2 = L3_2["pet_slots_upgrade.invest_items"]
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
  L2_2 = L7_1.fill_pet_slot
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_cell"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L4_2.level = 1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "pet_slot."
  L5_2 = A1_2.id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_full_enchantment
  L2_2(L3_2)
end

L20_1.fill_item_info = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if 0 < A3_2 then
    L5_2 = A4_2
    L6_2 = L9_1.int_to_string_plus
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

L20_1.set_add_attrib = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = A0_2.improve_list_w
  L4_2 = A2_2.max_level
  L5_2 = A1_2.level
  if L4_2 <= L5_2 then
    L6_2 = L5_1.colors
    L6_2 = L6_2.attrib_base
    if L6_2 then
      goto lbl_12
    end
  end
  L6_2 = L5_1.colors
  L6_2 = L6_2.attrib_growth
  ::lbl_12::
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
      L20_2 = "ui/pets/enchantment_stats_cell.layout"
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
      L23_2 = "improvement_add_value_label"
      L22_2 = L22_2 .. L23_2
      L20_2 = L20_2(L21_2, L22_2)
      L22_2 = L18_2
      L21_2 = L18_2.findWidget
      L23_2 = L17_2
      L24_2 = "anim_add"
      L23_2 = L23_2 .. L24_2
      L21_2 = L21_2(L22_2, L23_2)
      L22_2 = L16_2.name
      L19_2.caption = L22_2
      L22_2 = L16_2.add
      if L22_2 ~= 0 then
        L22_2 = L16_2.add
        L22_2 = L22_2 * L7_2
        L24_2 = A0_2
        L23_2 = A0_2.set_add_attrib
        L25_2 = L20_2
        L26_2 = L21_2
        L27_2 = L22_2
        L28_2 = L6_2
        L23_2(L24_2, L25_2, L26_2, L27_2, L28_2)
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
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L14_2(L15_2, L16_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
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

L20_1.fill_item_attribs = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.pets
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
    L8_2 = L8_2["pet_slots_upgrade.completed"]
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = true
    return L5_2
  end
end

L20_1.ecnhantment_check_popup = L23_1

function L23_1(A0_2, A1_2)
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
  L5_2 = L5_2["pet_slots_upgrade.need_to_choose_items"]
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.on_enchant_MouseButtonPressed = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.item_fly_data
  L2_2 = L1_2
  L1_2 = L1_2.cancel
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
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
  L5_2 = 0
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A0_2.items
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.chosen_count
    if 0 < L12_2 then
      L12_2 = {}
      L13_2 = L11_2.type
      if not L13_2 then
        L13_2 = L3_1.reward_type
        L13_2 = L13_2.item
      end
      L12_2.type = L13_2
      L13_2 = L11_2.id
      L12_2.id = L13_2
      L13_2 = L11_2.chosen_count
      L12_2.c = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = L11_2.type
      if not L13_2 then
        L13_2 = L0_1.copy
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L14_2 = L12_2.c
        L13_2.amount = L14_2
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L6_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      else
        L13_2 = L11_2.type
        L14_2 = L3_1.reward_type
        L14_2 = L14_2.pet_fragments
        if L13_2 == L14_2 then
          L13_2 = L11_2.chosen_count
          L5_2 = L5_2 + L13_2
        end
      end
    end
  end
  L7_2 = #L4_2
  if L7_2 == 0 then
    return
  end
  L7_2 = L6_1.use_pet_item
  L8_2 = {}
  L9_2 = A0_2.hero
  L9_2 = L9_2.id
  L8_2.pet_id = L9_2
  L9_2 = A0_2.selected_position
  L8_2.slot_id = L9_2
  L8_2.items_to_use = L4_2
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_cost
  L8_2 = L8_2(L9_2)
  L9_2 = L4_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gold
  if L8_2 > L9_2 then
    L9_2 = L11_1.need_more_gold
    L10_2 = {}
    L10_2.cost = L8_2
    L9_2(L10_2)
    return
  end
  L9_2 = A0_2.equipment
  L10_2 = A0_2.selected_position
  L9_2 = L9_2[L10_2]
  L10_2 = L4_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.execute
  L12_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2 = L9_2.level
    L11_2 = {}
    L12_2 = "equip_pet"
    L13_2 = tostring
    L14_2 = A0_2.hero
    L14_2 = L14_2.id
    L13_2 = L13_2(L14_2)
    L11_2.k1 = L13_2
    L11_2[1] = L12_2
    L12_2 = L5_1.spent_items_stat
    L13_2 = L6_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    if 0 < L5_2 then
      L12_2 = application
      L12_2 = L12_2.stat
      L13_2 = L12_2
      L12_2 = L12_2.spent
      L14_2 = {}
      L14_2.currency = "pet_fragments"
      L14_2.amount = L5_2
      L14_2.mechanics = L11_2
      L15_2 = L4_1.instance
      L15_2 = L15_2.model
      L15_2 = L15_2.user
      L15_2 = L15_2.resources
      L15_2 = L15_2.pet_fragments
      L14_2.value = L15_2
      L12_2(L13_2, L14_2)
    end
    if 0 < L8_2 then
      L12_2 = application
      L12_2 = L12_2.stat
      L13_2 = L12_2
      L12_2 = L12_2.spent
      L14_2 = {}
      L14_2.currency = "gold"
      L14_2.amount = L8_2
      L14_2.mechanics = L11_2
      L15_2 = L4_1.instance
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
    L12_2 = A0_2.upgrade_without_animation
    L14_2 = L9_2
    L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.update_progress
    L12_2(L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.fill_item_info
    L14_2 = L9_2
    L12_2(L13_2, L14_2)
    L13_2 = A0_2
    L12_2 = A0_2.update_item_icon
    L14_2 = A0_2.selected_position
    L12_2(L13_2, L14_2)
    L12_2 = L9_2.level
    if L10_2 < L12_2 then
      L12_2 = A0_2._upgraded
      if not L12_2 then
        L12_2 = {}
        A0_2._upgraded = L12_2
      end
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2._upgraded
      L14_2 = {}
      L15_2 = L9_2.position
      L14_2.idx = L15_2
      L15_2 = L9_2.attribs
      L14_2.attribs = L15_2
      L12_2(L13_2, L14_2)
    end
  end
end

L20_1.on_enchant_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.ecnhantment_check_popup
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L20_1.on_enchant_max_MouseButtonPressed = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.item_fly_data
  L2_2 = L1_2
  L1_2 = L1_2.cancel
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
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
  L4_2 = A0_2.equipment
  L5_2 = A0_2.selected_position
  L4_2 = L4_2[L5_2]
  L5_2 = L2_1.pets_slots
  L5_2 = L5_2.by_id
  L6_2 = L4_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.gem_price
  L7_2 = L4_2.max_exp
  L8_2 = L4_2.exp
  L7_2 = L7_2 - L8_2
  L6_2 = L6_2 * L7_2
  L7_2 = L4_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.resources
  L7_2 = L7_2.gems
  if L6_2 > L7_2 then
    L8_2 = L11_1.need_more_gems
    L9_2 = {}
    L9_2.cost = L6_2
    L8_2(L9_2)
    return
  end
  L8_2 = L18_1.show
  L9_2 = {}
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["pet.equip.max_cost_format"]
  L13_2 = L9_1.int_to_string
  L14_2 = L6_2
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
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L6_1.use_pet_item_max
    L1_3 = {}
    L2_3 = A0_2.hero
    L2_3 = L2_3.id
    L1_3.pet_id = L2_3
    L2_3 = A0_2.selected_position
    L1_3.slot_id = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L4_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L1_3 = L4_2.level
      L2_3 = {}
      L3_3 = "equip_pet"
      L4_3 = tostring
      L5_3 = A0_2.hero
      L5_3 = L5_3.id
      L4_3 = L4_3(L5_3)
      L2_3.k1 = L4_3
      L2_3[1] = L3_3
      L3_3 = application
      L3_3 = L3_3.stat
      L4_3 = L3_3
      L3_3 = L3_3.spent
      L5_3 = {}
      L5_3.currency = "gems"
      L6_3 = L6_2
      L5_3.amount = L6_3
      L5_3.mechanics = L2_3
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
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.upgrade_without_animation
      L5_3 = L4_2
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_progress
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.fill_item_info
      L5_3 = L4_2
      L3_3(L4_3, L5_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_item_icon
      L5_3 = A0_2.selected_position
      L3_3(L4_3, L5_3)
      L3_3 = L4_2.level
      if L1_3 < L3_3 then
        L3_3 = A0_2._upgraded
        if not L3_3 then
          L3_3 = {}
          A0_2._upgraded = L3_3
        end
        L3_3 = table
        L3_3 = L3_3.insert
        L4_3 = A0_2._upgraded
        L5_3 = {}
        L6_3 = L4_2.position
        L5_3.idx = L6_3
        L6_3 = L4_2.attribs
        L5_3.attribs = L6_3
        L3_3(L4_3, L5_3)
      end
    end
  end
  
  L10_2.on = L11_2
  L9_2.ok = L10_2
  L10_2 = {}
  L10_2.red = true
  L9_2.cancel = L10_2
  L8_2(L9_2)
end

L20_1.on_enchant_max_MouseButtonClick = L23_1
return L20_1
