local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = L1_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2)
  A0_2.window = A1_2
  A0_2.units = A2_2
  A0_2.widgetType = 1
  A0_2.size = 56
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/pets/three_pets_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L9_2 = "ui/pets/pet_summon_cell.layout"
    L10_2 = ""
    L12_2 = L2_2
    L11_2 = L2_2.findWidget
    L13_2 = "cell"
    L14_2 = L6_2
    L13_2 = L13_2 .. L14_2
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L7_2[1]
    L7_2.inheritsPick = true
  end
  return L2_2
end

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "cell"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.units
    L9_2 = L9_2[L7_2]
    if L9_2 then
      L8_2.visible = true
      L10_2 = L7_1.fill_layout
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "item_container"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L9_2.data
      L13_2 = {}
      L14_2 = A0_2.disabled
      L13_2.disabled = L14_2
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "item_name"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L3_1.get_pet_name
      L12_2 = L9_2.id
      L11_2 = L11_2(L12_2)
      L10_2.caption = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = L9_2.need_stones
        if L11_2 then
          goto lbl_41
        end
      end
      L11_2 = 1
      ::lbl_41::
      L10_2.progressRange = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = math
        L11_2 = L11_2.min
        L12_2 = L9_2.amount
        L13_2 = L9_2.need_stones
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          goto lbl_56
        end
      end
      L11_2 = 1
      ::lbl_56::
      L10_2.progressPosition = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar_label"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = L4_1.int_to_string
        L12_2 = L9_2.amount
        L11_2 = L11_2(L12_2)
        L12_2 = "/"
        L13_2 = L4_1.int_to_string
        L14_2 = L9_2.need_stones
        L13_2 = L13_2(L14_2)
        L11_2 = L11_2 .. L12_2 .. L13_2
        if L11_2 then
          goto lbl_79
        end
      end
      L11_2 = "MAX (+"
      L12_2 = L4_1.int_to_string
      L13_2 = L9_2.amount
      L12_2 = L12_2(L13_2)
      L13_2 = ")"
      L11_2 = L11_2 .. L12_2 .. L13_2
      ::lbl_79::
      L10_2.caption = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.eventMouseButtonClick
      
      function L12_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = L3_1.get_pet_name
        L1_3 = L9_2.id
        L0_3 = L0_3(L1_3)
        L1_3 = A0_2.window
        L2_3 = L1_3
        L1_3 = L1_3.show_popup
        L3_3 = L8_2
        L4_3 = L0_3
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L10_2(L11_2, L12_2)
    else
      L8_2.visible = false
    end
  end
end

L9_1.updateWidget = L10_1
L10_1 = L1_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2)
  A0_2.widgetType = 2
  A0_2.size = 20
  A0_2.caption = A1_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h3_ol"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Center"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  return L2_2
end

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.caption
  L4_2.caption = L5_2
end

L10_1.updateWidget = L11_1
L11_1 = L1_1.class
L12_1 = L6_1
L11_1 = L11_1(L12_1)
L11_1.name = "all_pets_wnd"
L11_1.parent_visible = true

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/pets/all_pets_window.layout"
  L1_2 = {}
  A0_2.all_pets = L1_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = pairs
  L2_2 = L0_1.pvp_arena_leagues
  L2_2 = L2_2.by_id
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = A0_2.all_pets
    L6_2 = {}
    L5_2[L4_2] = L6_2
  end
  L1_2 = {}
  A0_2._delegate = L1_2
  L2_2 = A0_2.container
  L2_2.delegate = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.get_all_pets
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_object_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_layouts
  L1_2(L2_2)
end

L11_1.update_content = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.dump
    return L2_2(L3_2)
  else
    L2_2 = {}
    L3_2 = A1_2.id
    L2_2.id = L3_2
    L2_2.rank = 1
    L2_2.level = 1
    L2_2.stars = 1
    return L2_2
  end
end

L11_1.dump_unit = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.pets
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.inventory
  L5_2 = pairs
  L6_2 = L0_1._pets_with_stone
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2[1]
    if L10_2 then
      L11_2 = L5_1.is_unit_active
      L12_2 = L10_2
      L13_2 = L3_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L11_2 = L10_2.id
        L11_2 = L2_2[L11_2]
        L12_2 = {}
        L13_2 = L10_2.id
        L12_2.id = L13_2
        L12_2.def = L10_2
        L12_2.model = L11_2
        L14_2 = L11_2
        L13_2 = L11_2.get_required_soul_stones
        L13_2 = L13_2(L14_2)
        L12_2.need_stones = L13_2
        L14_2 = L4_2
        L13_2 = L4_2.get_items_count
        L15_2 = L8_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.amount = L13_2
        L14_2 = A0_2
        L13_2 = A0_2.dump_unit
        L15_2 = L11_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.data = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.all_pets
        L15_2 = L10_2.get_level
        L14_2 = L14_2[L15_2]
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

L11_1.get_all_pets = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  A0_2._items_list = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.all_pets
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = next
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2._items_list
      L8_2 = L10_1
      L9_2 = L1_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["pets.all.separator"]
      L10_2.level = L4_2
      L10_2[1] = L11_2
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L6_2 = 1
      L7_2 = #L5_2
      L8_2 = 3
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A0_2._items_list
        L12_2 = L9_1
        L13_2 = A0_2
        L14_2 = {}
        L15_2 = L5_2[L9_2]
        L16_2 = L9_2 + 1
        L16_2 = L5_2[L16_2]
        L17_2 = L9_2 + 2
        L17_2 = L5_2[L17_2]
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L14_2[3] = L17_2
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2, L14_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
end

L11_1.fill_object_list = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delegate
  if L1_2 then
    L1_2 = A0_2._items_list
    if L1_2 then
      L1_2 = A0_2._delegate
      L2_2 = A0_2._items_list
      L1_2.items = L2_2
    end
  end
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.updateData
  L1_2(L2_2)
end

L11_1.update_layouts = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1
return L11_1
