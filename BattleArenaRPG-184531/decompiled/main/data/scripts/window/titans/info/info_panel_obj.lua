local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.titan"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.titan_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  L3_2 = A0_2.window
  L4_2 = L6_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.equip_popup = L4_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  A0_2.unit_def = A1_2
end

L7_1.set_unit_def = L8_1

function L8_1(A0_2, A1_2)
  A0_2.unit_data = A1_2
end

L7_1.set_unit_data = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.on_window_close = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_descr_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.get_hero_descr
  L3_2 = A0_2.unit_def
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
  if L4_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L4_2.width
    L7_2 = L1_2.top
    L8_2 = L1_2.height
    L7_2 = L7_2 + L8_2
    L7_2 = L7_2 + 8
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L5_2 = L4_2.top
    L6_2 = L4_2.height
    L5_2 = L5_2 + L6_2
    return L5_2
  end
  L5_2 = L1_2.top
  L6_2 = L1_2.height
  L5_2 = L5_2 + L6_2
  return L5_2
end

L7_1.fill_main_attribs = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 4
  L3_2 = A0_2
  L2_2 = A0_2.fill_main_attribs
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_descr_params_caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "params_back"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    if L4_2 then
      L5_2 = L4_2.visible
      if not L5_2 then
        goto lbl_65
      end
    end
    if L4_2 then
      L5_2 = MyGUI
      L5_2 = L5_2.IntPoint
      L6_2 = L4_2.left
      L7_2 = L2_2 + L1_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.position = L5_2
    else
      L5_2 = MyGUI
      L5_2 = L5_2.IntPoint
      L6_2 = L3_2.left
      L7_2 = L2_2 + L1_2
      L5_2 = L5_2(L6_2, L7_2)
      L3_2.position = L5_2
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "hero_descr_info"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2.left
    L8_2 = L3_2.top
    L8_2 = L8_2 + 3
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
    L6_2 = L3_2.top
    L7_2 = L3_2.height
    L2_2 = L6_2 + L7_2
    L7_2 = A0_2
    L6_2 = A0_2.fill_descr_attribs
    L8_2 = L2_2
    L9_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L2_2 = L6_2
    if L4_2 then
      L6_2 = MyGUI
      L6_2 = L6_2.IntSize
      L7_2 = L4_2.width
      L8_2 = L1_2 * 2
      L8_2 = L2_2 + L8_2
      L6_2 = L6_2(L7_2, L8_2)
      L4_2.size = L6_2
      L6_2 = L4_2.top
      L7_2 = L4_2.height
      L2_2 = L6_2 + L7_2
    end
  end
  ::lbl_65::
  L6_2 = A0_2
  L5_2 = A0_2.fill_descr_equip
  L7_2 = L2_2 + L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2 = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "info_back"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.size
  L6_2.height = L2_2
  L5_2.size = L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "info_scroll_area"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.canvasSize
  L9_2 = L9_2.width
  L10_2 = L6_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.canvasSize = L8_2
end

L7_1.fill_stats = L8_1

function L8_1(A0_2)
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

L7_1.fill_paragon_info = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L4_1
  L4_2 = A0_2.unit_data
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L3_2.attribs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L3_2.orig_attribs
    L11_2 = L11_2[L8_2]
    L11_2 = L11_2 + 0.5
    L10_2 = L10_2(L11_2)
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L9_2 + 0.5
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2 - L10_2
    L12_2 = {}
    L12_2.base = L10_2
    L12_2.add = L11_2
    L12_2.all = L9_2
    L4_2[L8_2] = L12_2
  end
  A0_2.attribs_info = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_desc_attribs"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.left
  L8_2 = A1_2 + A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L1_1.int_to_string
    L3_3 = A1_3.base
    L2_3 = L2_3(L3_3)
    L3_3 = A1_3.add
    if L3_3 ~= 0 then
      L3_3 = L2_3
      L4_3 = "#29FF4D"
      L5_3 = " +"
      L6_3 = L1_1.int_to_string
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
  
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L3_1.attrib_names
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L4_2[L12_2]
    if L13_2 then
      L14_2 = L13_2.all
      if L14_2 ~= 0 then
        L15_2 = L5_2
        L14_2 = L5_2.createWidget
        L16_2 = "TextBox"
        L17_2 = "nx_label_h4"
        L18_2 = MyGUI
        L18_2 = L18_2.IntCoord
        L19_2 = 0
        L20_2 = L7_2
        L21_2 = 150
        L22_2 = 12
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L19_2 = MyGUI
        L19_2 = L19_2.Align
        L19_2 = L19_2.parse
        L20_2 = "Left Top"
        L19_2 = L19_2(L20_2)
        L20_2 = ""
        L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        L15_2 = MyGUI
        L15_2 = L15_2.Align
        L15_2 = L15_2.parse
        L16_2 = "Left VCenter"
        L15_2 = L15_2(L16_2)
        L14_2.textAlign = L15_2
        L15_2 = L6_2
        L16_2 = L12_2
        L17_2 = L13_2
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.caption = L15_2
        L7_2 = L7_2 + 12
      end
    end
  end
  L8_2 = L5_2.size
  L8_2.height = L7_2
  L5_2.size = L8_2
  L9_2 = L5_2.top
  L10_2 = L5_2.height
  L9_2 = L9_2 + L10_2
  return L9_2
end

L7_1.fill_descr_attribs = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_descr_equip"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "equip_back"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L3_2.left
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    A1_2 = 0
  end
  L4_2 = 0
  L5_2 = A0_2.unit_data
  L5_2 = L5_2.rank
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 + 1
  L6_2 = L2_1.titan_evolution
  L6_2 = L6_2.by_id
  L7_2 = A0_2.unit_def
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.equipment_slots
  L7_2 = L7_2.ranks
  L8_2 = #L7_2
  if L5_2 <= L8_2 then
    L9_2 = L5_2
    L10_2 = L8_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L7_2[L12_2]
      L14_2 = MyGUI
      L14_2 = L14_2.LayoutManager
      L14_2 = L14_2.getInstancePtr
      L14_2 = L14_2()
      L15_2 = L14_2
      L14_2 = L14_2.loadLayout
      L16_2 = "ui/titans/equip_frame_cell.layout"
      L17_2 = ""
      L18_2 = L2_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = L14_2[1]
      L15_2 = {}
      L16_2 = L14_2.position
      L16_2 = L16_2.left
      L17_2 = L4_2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L14_2.position = L15_2
      L15_2 = L14_2.height
      L4_2 = L4_2 + L15_2
      L16_2 = L14_2
      L15_2 = L14_2.findWidget
      L17_2 = "frame_label"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L0_1.format
      L17_2 = {}
      L18_2 = TRSTR
      L18_2 = L18_2["hero_info.hero_equip_set"]
      L19_2 = L3_1.titan_rank_to_color
      L20_2 = L12_2
      L19_2 = L19_2(L20_2)
      L17_2.color = L19_2
      L19_2 = L3_1.titan_rank_to_name
      L20_2 = L12_2
      L19_2 = L19_2(L20_2)
      L17_2.text = L19_2
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L15_2.caption = L16_2
      L16_2 = 1
      L17_2 = 3
      L18_2 = 1
      for L19_2 = L16_2, L17_2, L18_2 do
        L21_2 = L14_2
        L20_2 = L14_2.findWidget
        L22_2 = "equip_btn_"
        L23_2 = L19_2
        L22_2 = L22_2 .. L23_2
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = "equip"
        L22_2 = L19_2
        L23_2 = "_id"
        L21_2 = L21_2 .. L22_2 .. L23_2
        L21_2 = L13_2[L21_2]
        L22_2 = L5_1.fill_item_slot
        L24_2 = L20_2
        L23_2 = L20_2.findWidget
        L25_2 = "equip_item"
        L23_2 = L23_2(L24_2, L25_2)
        L24_2 = {}
        L24_2.id = L21_2
        L24_2.level = 1
        L22_2(L23_2, L24_2)
        L23_2 = L20_2
        L22_2 = L20_2.eventMouseButtonClick
        
        function L24_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_hero_equip_popup
          L3_3 = L20_2
          L4_3 = L21_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L22_2(L23_2, L24_2)
      end
    end
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "hero_descr_equip_caption"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = true
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "hero_descr_equip"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = true
  else
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "hero_descr_equip_caption"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "hero_descr_equip"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "hero_descr_equip_caption"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = L9_2.position
  L11_2 = L11_2.left
  L12_2 = A1_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.position = L10_2
  L10_2 = L9_2.height
  L10_2 = A1_2 + L10_2
  A1_2 = L10_2 + 4
  L10_2 = {}
  L11_2 = L2_2.size
  L11_2 = L11_2.width
  L12_2 = L4_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L2_2.size = L10_2
  L10_2 = {}
  L11_2 = L2_2.position
  L11_2 = L11_2.left
  L12_2 = A1_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L2_2.position = L10_2
  if L3_2 then
    L10_2 = L5_2 <= L8_2
    L3_2.visible = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L3_2.width
    L12_2 = L3_2.visible
    if L12_2 then
      L12_2 = A1_2 + L4_2
      L12_2 = L12_2 + 4
      if L12_2 then
        goto lbl_170
      end
    end
    L12_2 = 0
    ::lbl_170::
    L10_2 = L10_2(L11_2, L12_2)
    L3_2.size = L10_2
    L10_2 = L3_2.top
    L11_2 = L3_2.height
    L10_2 = L10_2 + L11_2
    return L10_2
  end
  L10_2 = A1_2 + L4_2
  return L10_2
end

L7_1.fill_descr_equip = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L2_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = TRSTR
  L5_2 = "titan_item."
  L6_2 = A2_2
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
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

L7_1.show_hero_equip_popup = L8_1
return L7_1
