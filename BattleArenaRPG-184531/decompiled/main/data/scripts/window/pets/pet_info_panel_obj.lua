local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.pet"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.pet_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  L3_2 = A0_2.window
  L4_2 = L7_1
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

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  A0_2.hero_def = A1_2
end

L8_1.set_pet_def = L9_1

function L9_1(A0_2, A1_2)
  A0_2.hero_data = A1_2
end

L8_1.set_pet_data = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.on_window_close = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_descr_attribs
  L1_2(L2_2)
  A0_2.delta_y = 0
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "paragon_container"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_paragon_info
    L2_2(L3_2)
    L2_2 = L1_2.visible
    if L2_2 then
      L2_2 = A0_2.delta_y
      L3_2 = L1_2.height
      L2_2 = L2_2 + L3_2
      A0_2.delta_y = L2_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_descr_equip
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "info_back"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_descr_main_attribs"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "equip_back"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = L3_2.position
    L4_2 = L4_2.top
    L5_2 = L3_2.size
    L5_2 = L5_2.height
    L4_2 = L4_2 + L5_2
    L5_2 = A0_2.delta_y
    L4_2 = L4_2 + L5_2
    L5_2 = {}
    L6_2 = L2_2.size
    L6_2 = L6_2.width
    L7_2 = L4_2 + 30
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L2_2.size = L5_2
  else
    L4_2 = {}
    L5_2 = L2_2.size
    L5_2 = L5_2.width
    L6_2 = A0_2.delta_y
    L6_2 = L6_2 + 2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2.size = L4_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "info_scroll_area"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.canvasSize
  L6_2 = L6_2.width
  L7_2 = L2_2.size
  L7_2 = L7_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.canvasSize = L5_2
end

L8_1.fill_stats = L9_1

function L9_1(A0_2)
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

L8_1.fill_paragon_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1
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
  L3_2 = {}
  L4_2 = {}
  L4_2.widget = "hero_descr_spirit"
  L3_2.SPIRIT = L4_2
  L4_2 = {}
  L4_2.widget = "hero_descr_ingenuity"
  L3_2.INGENUITY = L4_2
  L4_2 = {}
  L4_2.widget = "hero_descr_quickness"
  L3_2.QUICKNESS = L4_2
  
  function L4_2(A0_3, A1_3)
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
  
  format_val = L4_2
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2[L7_2]
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L8_2.widget
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = format_val
    L12_2 = L7_2
    L13_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.caption = L11_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_descr_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.get_hero_descr
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L7_2 = true
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.caption = L5_2
end

L8_1.fill_descr_attribs = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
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
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  end
  L2_2 = 0
  L3_2 = A0_2.hero_data
  L3_2 = L3_2.rank
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L4_2 = L2_1.pet_equipment_slots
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
      L12_2 = {}
      L13_2 = L11_2.position
      L13_2 = L13_2.left
      L14_2 = L2_2
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.position = L12_2
      L12_2 = L11_2.height
      L2_2 = L2_2 + L12_2
      L13_2 = L11_2
      L12_2 = L11_2.findWidget
      L14_2 = "frame_label"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L0_1.format
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2["hero_info.hero_equip_set"]
      L16_2 = L3_1.rank_to_color
      L17_2 = L9_2
      L16_2 = L16_2(L17_2)
      L14_2.color = L16_2
      L16_2 = L3_1.rank_to_name
      L17_2 = L9_2
      L16_2 = L16_2(L17_2)
      L14_2.text = L16_2
      L14_2[1] = L15_2
      L13_2 = L13_2(L14_2)
      L12_2.caption = L13_2
      L13_2 = 1
      L14_2 = 6
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L18_2 = L11_2
        L17_2 = L11_2.findWidget
        L19_2 = "equip_btn_"
        L20_2 = L16_2
        L19_2 = L19_2 .. L20_2
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = "equip"
        L19_2 = L16_2
        L20_2 = "_id"
        L18_2 = L18_2 .. L19_2 .. L20_2
        L18_2 = L10_2[L18_2]
        L19_2 = L6_1.fill_pet_slot
        L21_2 = L17_2
        L20_2 = L17_2.findWidget
        L22_2 = "equip_item"
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = {}
        L21_2.id = L18_2
        L21_2.level = 1
        L19_2(L20_2, L21_2)
        L20_2 = L17_2
        L19_2 = L17_2.eventMouseButtonPressed
        
        function L21_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_hero_equip_popup
          L3_3 = L17_2
          L4_3 = L18_2
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L19_2(L20_2, L21_2)
      end
    end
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
    L8_2 = "equip_back"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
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
  L6_2 = {}
  L7_2 = L1_2.size
  L7_2 = L7_2.width
  L8_2 = L2_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L1_2.size = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_descr_main_attribs"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "hero_descr_equip_caption"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 4
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "equip_back"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = L6_2.position
    L10_2 = L10_2.top
    L11_2 = L6_2.size
    L11_2 = L11_2.height
    L10_2 = L10_2 + L11_2
    L11_2 = A0_2.delta_y
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 + L8_2
    L11_2 = {}
    L12_2 = L1_2.position
    L12_2 = L12_2.left
    L13_2 = L7_2.size
    L13_2 = L13_2.height
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L1_2.position = L11_2
    L11_2 = {}
    L12_2 = L9_2.size
    L12_2 = L12_2.width
    L13_2 = L7_2.size
    L13_2 = L13_2.height
    L14_2 = L1_2.size
    L14_2 = L14_2.height
    L13_2 = L13_2 + L14_2
    L13_2 = L13_2 + L8_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L9_2.size = L11_2
    L11_2 = {}
    L12_2 = L9_2.position
    L12_2 = L12_2.left
    L13_2 = L10_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L9_2.position = L11_2
    L11_2 = A0_2.delta_y
    L12_2 = L9_2.size
    L12_2 = L12_2.height
    L11_2 = L11_2 + L12_2
    L12_2 = L9_2.top
    L11_2 = L11_2 + L12_2
    L11_2 = L11_2 + L8_2
    A0_2.delta_y = L11_2
  else
    L10_2 = L6_2.position
    L10_2 = L10_2.top
    L11_2 = L6_2.size
    L11_2 = L11_2.height
    L10_2 = L10_2 + L11_2
    L11_2 = A0_2.delta_y
    L10_2 = L10_2 + L11_2
    L11_2 = {}
    L12_2 = L7_2.position
    L12_2 = L12_2.left
    L13_2 = L10_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L7_2.position = L11_2
    L11_2 = {}
    L12_2 = L1_2.position
    L12_2 = L12_2.left
    L13_2 = L7_2.size
    L13_2 = L13_2.height
    L13_2 = L10_2 + L13_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L1_2.position = L11_2
    L11_2 = A0_2.delta_y
    L12_2 = L7_2.size
    L12_2 = L12_2.height
    L11_2 = L11_2 + L12_2
    L11_2 = L11_2 + L2_2
    A0_2.delta_y = L11_2
  end
end

L8_1.fill_descr_equip = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L2_1.pets_slots
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = TRSTR
  L5_2 = "pet_slot."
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

L8_1.show_hero_equip_popup = L9_1
return L8_1
