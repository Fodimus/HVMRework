local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.hero_item.hero_item_info_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.hero"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L10_1 = 4

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  A0_2.is_equip_modal_required = A3_2
  if not A3_2 then
    L4_2 = A0_2.window
    L5_2 = L8_1
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/common/notification_popup.layout"
    L9_2 = ""
    L10_2 = A0_2.root
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L6_2[1]
    L7_2 = {}
    L7_2.resizable = true
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.equip_popup = L5_2
  end
end

L9_1._init = L11_1

function L11_1(A0_2, A1_2)
  A0_2.hero_def = A1_2
end

L9_1.set_hero_def = L11_1

function L11_1(A0_2, A1_2)
  A0_2.hero_data = A1_2
end

L9_1.set_hero_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.equip_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.equip_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L9_1.on_window_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_info_back"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "hero_descr_text"
    L1_2 = L1_2(L2_2, L3_2)
  end
  A0_2.top_w = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_main_attribs
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "potential_container"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_potential_info
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.move_by_potential_widget
    L2_2(L3_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "paragon_container"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.fill_paragon_info
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.move_by_paragon_widget
    L3_2(L4_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pet_container"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_pet_info
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.move_by_pet_widget
    L4_2(L5_2)
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "titan_container"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.fill_titan_info
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.move_by_titan_widget
    L5_2(L6_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_descr_params_caption"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.fill_descr_attribs
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.move_descr_attribs
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_descr_equip
  L6_2(L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "info_back"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.top_w
  L8_2 = L7_2.top
  L9_2 = L7_2.height
  L8_2 = L8_2 + L9_2
  L9_2 = L6_2.size
  L10_2 = L10_1
  L10_2 = L8_2 + L10_2
  L9_2.height = L10_2
  L6_2.size = L9_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "info_scroll_area"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.canvasSize = L9_2
end

L9_1.fill_stats = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_descr_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.get_hero_descr
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L4_2 = true
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L2_2
  L3_2 = L1_2.textSize
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L1_2.width
  L6_2 = L3_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.size = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "common_info_back"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "common_info_back"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.width
  L7_2 = L3_2.height
  L8_2 = L1_2.top
  L7_2 = L7_2 + L8_2
  L8_2 = L10_1
  L8_2 = L8_2 * 2
  L7_2 = L7_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
end

L9_1.fill_main_attribs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pet_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.fill_pet_info
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.fill_pet_info
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.fill_pet_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_w
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pet_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if L3_2 then
    L3_2 = L2_2.position
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L2_2.position = L3_2
    A0_2.top_w = L2_2
  end
end

L9_1.move_by_pet_widget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "potential_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.fill_potential_info
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.fill_potential_info
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.fill_potential_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "paragon_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.fill_paragon_info
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.fill_paragon_info
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.fill_paragon_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_w
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "paragon_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if L3_2 then
    L3_2 = L2_2.position
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L2_2.position = L3_2
    A0_2.top_w = L2_2
  end
end

L9_1.move_by_paragon_widget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_w
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "potential_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if L3_2 then
    L3_2 = L2_2.position
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L2_2.position = L3_2
    A0_2.top_w = L2_2
  end
end

L9_1.move_by_potential_widget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "titan_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.fill_titan_info
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.fill_titan_info
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.fill_titan_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_w
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "titan_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if L3_2 then
    L3_2 = L2_2.position
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L2_2.position = L3_2
    A0_2.top_w = L2_2
  end
end

L9_1.move_by_titan_widget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "params_back"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2.top_w
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "params_back"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2.position
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L2_2.position = L3_2
    A0_2.top_w = L2_2
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "hero_descr_params_caption"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.top_w
    L3_2 = L1_2.position
    L4_2 = L2_2.top
    L5_2 = L2_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L1_2.position = L3_2
    A0_2.top_w = L1_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "hero_desc_attribs"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.top_w
    L3_2 = L1_2.position
    L4_2 = L2_2.top
    L5_2 = L2_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = L10_1
    L4_2 = L4_2 + L5_2
    L3_2.top = L4_2
    L1_2.position = L3_2
    A0_2.top_w = L1_2
  end
end

L9_1.move_descr_attribs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L7_1
  L2_2 = A0_2.hero_data
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L1_2.attribs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L1_2.orig_attribs
    L9_2 = L9_2[L6_2]
    L9_2 = L9_2 + 0.5
    L8_2 = L8_2(L9_2)
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L7_2 + 0.5
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2 - L8_2
    L10_2 = {}
    L10_2.base = L8_2
    L10_2.add = L9_2
    L10_2.all = L7_2
    L2_2[L6_2] = L10_2
  end
  A0_2.attribs_info = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_desc_attribs"
  L3_2 = L3_2(L4_2, L5_2)
  while true do
    L5_2 = L3_2
    L4_2 = L3_2.getChildCount
    L4_2 = L4_2(L5_2)
    if not (0 < L4_2) then
      break
    end
    L4_2 = MyGUI
    L4_2 = L4_2.Gui
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.destroyWidget
    L7_2 = L3_2
    L6_2 = L3_2.getChildAt
    L8_2 = 0
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  end
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L4_1.int_to_string
    L3_3 = A1_3.base
    L2_3 = L2_3(L3_3)
    L3_3 = A1_3.add
    if L3_3 ~= 0 then
      L3_3 = L2_3
      L4_3 = "#29FF4D"
      L5_3 = " +"
      L6_3 = L4_1.int_to_string
      L7_3 = A1_3.add
      L6_3 = L6_3(L7_3)
      L2_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
    end
    L3_3 = TRSTR
    L4_3 = "ATTR_"
    L5_3 = A0_3
    L4_3 = L4_3 .. L5_3
    L3_3 = L3_3[L4_3]
    L4_3 = ":   #0fe7ff"
    L5_3 = L2_3
    L3_3 = L3_3 .. L4_3 .. L5_3
    return L3_3
  end
  
  format_val = L4_2
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L2_1.attrib_names
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_2[L9_2]
    if L10_2 then
      L11_2 = L10_2.all
      if L11_2 ~= 0 then
        L12_2 = L3_2
        L11_2 = L3_2.createWidget
        L13_2 = "TextBox"
        L14_2 = "nx_label_h4"
        L15_2 = MyGUI
        L15_2 = L15_2.IntCoord
        L16_2 = 0
        L17_2 = L4_2
        L18_2 = 150
        L19_2 = 12
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
        L16_2 = MyGUI
        L16_2 = L16_2.Align
        L16_2 = L16_2.parse
        L17_2 = "Left Top"
        L16_2 = L16_2(L17_2)
        L17_2 = ""
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L12_2 = MyGUI
        L12_2 = L12_2.Align
        L12_2 = L12_2.parse
        L13_2 = "Left VCenter"
        L12_2 = L12_2(L13_2)
        L11_2.textAlign = L12_2
        L12_2 = format_val
        L13_2 = L9_2
        L14_2 = L10_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.caption = L12_2
        L4_2 = L4_2 + 12
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L5_2.size
  L6_2.height = L4_2
  L5_2.size = L6_2
end

L9_1.fill_descr_attribs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_descr_equip"
  L1_2 = L1_2(L2_2, L3_2)
  while true do
    L3_2 = L1_2
    L2_2 = L1_2.getChildCount
    L2_2 = L2_2(L3_2)
    if not (0 < L2_2) then
      break
    end
    L2_2 = MyGUI
    L2_2 = L2_2.Gui
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.destroyWidget
    L5_2 = L1_2
    L4_2 = L1_2.getChildAt
    L6_2 = 0
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  end
  L2_2 = 0
  L3_2 = A0_2.hero_data
  L3_2 = L3_2.rank
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L4_2 = L3_1.hero_equipment_slots
  L4_2 = L4_2.by_id
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.ranks
  L5_2 = #L4_2
  if L3_2 <= L5_2 then
    L6_2 = L3_2
    L7_2 = L5_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = L4_2[L9_2]
      L11_2 = MyGUI
      L11_2 = L11_2.LayoutManager
      L11_2 = L11_2.getInstancePtr
      L11_2 = L11_2()
      L12_2 = L11_2
      L11_2 = L11_2.loadLayout
      L13_2 = "ui/hero_info/equip_frame_cell.layout"
      L14_2 = ""
      L15_2 = L1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      L11_2 = L11_2[1]
      L12_2 = L11_2.position
      L12_2.top = L2_2
      L13_2 = L11_2.height
      L2_2 = L2_2 + L13_2
      L11_2.position = L12_2
      L14_2 = L11_2
      L13_2 = L11_2.findWidget
      L15_2 = "frame_label"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L0_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["hero_info.hero_equip_set"]
      L17_2 = L2_1.rank_to_color
      L18_2 = L9_2
      L17_2 = L17_2(L18_2)
      L15_2.color = L17_2
      L17_2 = L2_1.rank_to_name
      L18_2 = L9_2
      L17_2 = L17_2(L18_2)
      L15_2.text = L17_2
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L13_2.caption = L14_2
      L14_2 = 1
      L15_2 = 6
      L16_2 = 1
      for L17_2 = L14_2, L15_2, L16_2 do
        L19_2 = L11_2
        L18_2 = L11_2.findWidget
        L20_2 = "equip_btn_"
        L21_2 = L17_2
        L20_2 = L20_2 .. L21_2
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = "equip"
        L20_2 = L17_2
        L21_2 = "_id"
        L19_2 = L19_2 .. L20_2 .. L21_2
        L20_2 = L10_2[L19_2]
        L21_2 = L1_1.instance
        L21_2 = L21_2.model
        L21_2 = L21_2.inventory
        L22_2 = L21_2
        L21_2 = L21_2.get_items_count
        L23_2 = L20_2
        L21_2 = L21_2(L22_2, L23_2)
        L22_2 = {}
        L22_2.id = L20_2
        L22_2.amount = L21_2
        L22_2.always_show_amount = true
        L23_2 = A0_2.hero_data
        if L23_2 then
          L23_2 = A0_2.hero_data
          L23_2 = L23_2.level
          if L23_2 then
            goto lbl_105
          end
        end
        L23_2 = nil
        ::lbl_105::
        L22_2.hero_level = L23_2
        L23_2 = L5_1.fill_layout
        L25_2 = L18_2
        L24_2 = L18_2.findWidget
        L26_2 = "equip_item"
        L24_2 = L24_2(L25_2, L26_2)
        L25_2 = L22_2
        L23_2(L24_2, L25_2)
        L24_2 = L18_2
        L23_2 = L18_2.eventMouseButtonClick
        
        function L25_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2.is_equip_modal_required
          if L1_3 then
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.show_hero_equip_modal
            L3_3 = L22_2
            L1_3(L2_3, L3_3)
          else
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.show_hero_equip_popup
            L3_3 = L18_2
            L4_3 = L22_2.id
            L1_3(L2_3, L3_3, L4_3)
          end
        end
        
        L23_2(L24_2, L25_2)
      end
    end
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "equip_back"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "equip_back"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
    else
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "hero_descr_equip_caption"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "hero_descr_equip"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
    end
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "equip_back"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "equip_back"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    else
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "hero_descr_equip_caption"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "hero_descr_equip"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "equip_back"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "hero_descr_equip"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2.size
    L7_2.height = L2_2
    L6_2.size = L7_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "equip_back"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2.size
    if 0 < L2_2 then
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "hero_descr_equip"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2.top
      L8_2 = L2_2 + L8_2
      if L8_2 then
        goto lbl_192
      end
    end
    L8_2 = 0
    ::lbl_192::
    L7_2.height = L8_2
    L6_2.size = L7_2
    L8_2 = A0_2.top_w
    L9_2 = L6_2.position
    L10_2 = L8_2.top
    L11_2 = L8_2.height
    L10_2 = L10_2 + L11_2
    L11_2 = L10_1
    L10_2 = L10_2 + L11_2
    L9_2.top = L10_2
    L6_2.position = L9_2
    A0_2.top_w = L6_2
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "hero_descr_equip_caption"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.top_w
    L8_2 = L6_2.position
    L9_2 = L7_2.top
    L10_2 = L7_2.height
    L9_2 = L9_2 + L10_2
    L10_2 = L10_1
    L9_2 = L9_2 + L10_2
    L8_2.top = L9_2
    L6_2.position = L8_2
    A0_2.top_w = L6_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "hero_descr_equip"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.top_w
    L8_2 = L6_2.position
    L9_2 = L7_2.top
    L10_2 = L7_2.height
    L9_2 = L9_2 + L10_2
    L10_2 = L10_1
    L9_2 = L9_2 + L10_2
    L8_2.top = L9_2
    L6_2.position = L8_2
    L9_2 = L6_2.size
    L9_2.height = L2_2
    L6_2.size = L9_2
    A0_2.top_w = L6_2
  end
end

L9_1.fill_descr_equip = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = L6_1
    L1_3 = A1_2
    L2_3 = A0_2.hero_data
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_stats
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.show_hero_equip_modal = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L3_1.items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = L2_1.get_item_name
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.window
  L5_2 = L5_2.equip_popup
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L8_2 = {}
  L9_2 = "#ffffff"
  L10_2 = L4_2
  L11_2 = "\n"
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["equip_popup.required_level"]
  L15_2 = "#0fe7ff"
  L16_2 = L3_2.level
  L17_2 = "#ffffff"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2.level = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  L8_2.descr = L9_2
  L5_2(L6_2, L7_2, L8_2)
end

L9_1.show_hero_equip_popup = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "info_scroll_area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = 190
  L5_2 = 235 + A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
end

L9_1.resize = L11_1
return L9_1
