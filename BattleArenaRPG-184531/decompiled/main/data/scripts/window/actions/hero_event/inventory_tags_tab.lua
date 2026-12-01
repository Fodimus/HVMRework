local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tab_page_base"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L6_1.subitems = 4
L6_1.widgetType = 1
L6_1.size = 58

function L7_1(A0_2, A1_2, A2_2)
  A0_2.idx = A2_2
  A0_2.delegate = A1_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.delegate
  L4_2 = L4_2.line_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.on_widget_created
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = L6_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L6_1.createWidget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = 1
  L3_2 = A0_2.subitems
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_item
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "subitem_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L8_2 = A0_2.idx
      L6_2.line_idx = L8_2
      L6_2.subitem_idx = L5_2
      L7_2.visible = true
      L8_2 = A0_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.is_selected
      L10_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.active = L8_2
      L9_2 = A0_2.delegate
      L10_2 = L9_2
      L9_2 = L9_2.update_item_layout
      L11_2 = L7_2
      L12_2 = L6_2
      L9_2(L10_2, L11_2, L12_2)
    else
      L7_2.visible = false
    end
  end
end

L6_1.updateWidget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_tag
  L4_2 = A0_2.idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L6_1.get_item = L7_1
L5_1.line_layout = "ui/actions/hero_event/inventory_cell_tags.layout"

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2.battle_tags = L3_2
  L3_2 = {}
  A0_2._selection_items = L3_2
  A0_2.layout = "ui/actions/hero_event/inventory_tag_info_panel.layout"
end

L5_1._init = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle_tags
  L1_2 = L1_2[1]
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L5_1.has_items = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tags_list"
  return L1_2(L2_2, L3_2)
end

L5_1.get_items_list = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.container
  if not L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "bg_2"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.container = L1_2
  end
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["he_inventory.tags.empty_message"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_items_list
  L1_2 = L1_2(L2_2)
  A0_2._list_w = L1_2
  L1_2 = A0_2._list_w
  L1_2.visible = true
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_tags
  L1_2(L2_2)
  L1_2 = A0_2._list_w
  L1_2.delegate = A0_2
  L2_2 = A0_2
  L1_2 = A0_2.update_selection
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L5_1.on_show = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L5_1.fill_tag_layout
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "notification"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
end

L5_1.update_item_layout = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L5_1.get_need_notification = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._list_w
  L1_2.visible = false
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.on_hide = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_inventory_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_tags = L1_2
  L1_2 = A0_2.battle_tags
  L1_2 = #L1_2
  A0_2._tagss_count = L1_2
  L1_2 = math
  L1_2 = L1_2.ceil
  L2_2 = A0_2._tagss_count
  L3_2 = L6_1.subitems
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L6_1
    L9_2 = A0_2
    L10_2 = L5_2 - 1
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L5_1.fill_battle_tags = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.add_hp
  L3_2 = A1_2.add_hp
  L2_2 = L2_2 > L3_2
  return L2_2
end

L5_1.battle_tags_comp = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_battle_tags
  L4_2 = L2_2
  L3_2 = L2_2.get_all
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L11_2 = ipairs
    L12_2 = L9_2.tags
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L4_2[L15_2]
      if not L16_2 then
        L16_2 = {}
        L17_2 = {}
        L16_2.quality = L17_2
        L4_2[L15_2] = L16_2
      end
      L16_2 = L4_2[L15_2]
      L17_2 = L16_2.add_hp
      if not L17_2 then
        L17_2 = 0
      end
      L18_2 = L10_2.add_hp
      L17_2 = L17_2 + L18_2
      L16_2.add_hp = L17_2
      L17_2 = L16_2.add_dmg
      if not L17_2 then
        L17_2 = 0
      end
      L18_2 = L10_2.add_dmg
      L17_2 = L17_2 + L18_2
      L16_2.add_dmg = L17_2
      L17_2 = L16_2.quality
      L18_2 = L9_2.quality
      L19_2 = L16_2.quality
      L20_2 = L9_2.quality
      L19_2 = L19_2[L20_2]
      if not L19_2 then
        L19_2 = 0
      end
      L19_2 = L19_2 + 1
      L17_2[L18_2] = L19_2
    end
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_1.valid_relic_tags
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L4_2[L10_2]
    if L11_2 then
      L12_2 = {}
      L12_2.tag = L10_2
      L13_2 = L11_2.add_hp
      if not L13_2 then
        L13_2 = 0
      end
      L12_2.add_hp = L13_2
      L13_2 = L11_2.add_dmg
      if not L13_2 then
        L13_2 = 0
      end
      L12_2.add_dmg = L13_2
      L13_2 = L11_2.quality
      L12_2.quality = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  L8_2 = L5_1.battle_tags_comp
  L6_2(L7_2, L8_2)
  return L5_2
end

L5_1.get_inventory_buffs = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.battle_tags
  L2_2 = L2_2[A1_2]
  return L2_2
end

L5_1.get_battle_tag = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  A0_2._selected_item = A1_2
  L2_2 = L5_1.fill_tag_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "tag"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "description_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["hero_event.tags_buff.descr"]
  L6_2 = L2_1.colors
  L6_2 = L6_2.attrib
  L7_2 = L2_1.get_tag_name
  L8_2 = A1_2.tag
  L7_2 = L7_2(L8_2)
  L8_2 = "#ffffff"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.tag = L6_2
  L6_2 = L2_1.colors
  L6_2 = L6_2.attrib
  L7_2 = A1_2.add_hp
  L8_2 = "#ffffff"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.hp_proc = L6_2
  L6_2 = L2_1.colors
  L6_2 = L6_2.attrib
  L7_2 = A1_2.add_dmg
  L8_2 = "#ffffff"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.mp_proc = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = L2_2.textSize
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L3_2.width
  L6_2 = L3_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.size = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tags_panel"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L4_2.left
    L7_2 = L2_2.top
    L8_2 = L2_2.height
    L7_2 = L7_2 + L8_2
    L7_2 = L7_2 + 2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = L4_2.width
    L7_2 = L4_2
    L6_2 = L4_2.createWidget
    L8_2 = "TextWidget"
    L9_2 = "nx_label_h2"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = 0
    L12_2 = 0
    L13_2 = L5_2
    L14_2 = 14
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2()
    L12_2 = ""
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.available"]
    L6_2.caption = L7_2
    L7_2 = 0
    L8_2 = L6_2.height
    L9_2 = 6
    L10_2 = 1
    L11_2 = -1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = A1_2.quality
      L13_2 = L13_2[L12_2]
      if L13_2 then
        L15_2 = L4_2
        L14_2 = L4_2.createWidget
        L16_2 = "Widget"
        L17_2 = "he_cell_tag_29"
        L18_2 = MyGUI
        L18_2 = L18_2.IntCoord
        L19_2 = L7_2
        L20_2 = L8_2
        L21_2 = 29
        L22_2 = 29
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L19_2 = MyGUI
        L19_2 = L19_2.Align
        L19_2 = L19_2()
        L20_2 = ""
        L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        L16_2 = L14_2
        L15_2 = L14_2.findSkinWidget
        L17_2 = "normal_icon"
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = images
        L16_2 = L16_2.icons
        L16_2 = L16_2.tags
        L17_2 = A1_2.tag
        L16_2 = L16_2[L17_2]
        L15_2.image = L16_2
        L17_2 = L14_2
        L16_2 = L14_2.findSkinWidget
        L18_2 = "normal_frame"
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = L2_1.quality_to_color
        L18_2 = L12_2
        L17_2 = L17_2(L18_2)
        L16_2.colour = L17_2
        L18_2 = L4_2
        L17_2 = L4_2.createWidget
        L19_2 = "TextWidget"
        L20_2 = "nx_label_h2"
        L21_2 = MyGUI
        L21_2 = L21_2.IntCoord
        L22_2 = L7_2 + 29
        L23_2 = L8_2
        L24_2 = 21
        L25_2 = 29
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        L22_2 = MyGUI
        L22_2 = L22_2.Align
        L22_2 = L22_2()
        L23_2 = ""
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        L19_2 = L17_2
        L18_2 = L17_2.setProperty
        L20_2 = "TextAlign"
        L21_2 = "Left VCenter"
        L18_2(L19_2, L20_2, L21_2)
        L18_2 = "x"
        L19_2 = L13_2
        L18_2 = L18_2 .. L19_2
        L17_2.caption = L18_2
        L7_2 = L7_2 + 50
        if L5_2 <= L7_2 then
          L7_2 = 0
          L8_2 = L8_2 + 31
        end
      end
    end
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = L4_2.width
    L11_2 = L8_2 + 31
    L9_2 = L9_2(L10_2, L11_2)
    L4_2.size = L9_2
  end
end

L5_1.on_item_selected = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A2_2
  L4_2 = A2_2.eventMouseButtonPressed
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_pressed
    L6_3 = A1_2
    L7_3 = A2_2
    L8_3 = A3_2
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.eventMouseButtonReleased
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_released
    L6_3 = A1_2
    L7_3 = A2_2
    L8_3 = A3_2
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.eventMouseButtonClick
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_click
    L6_3 = A1_2
    L7_3 = A2_2
    L8_3 = A3_2
    L4_3(L5_3, L6_3, L7_3, L8_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.selection_hide_all
    L6_3 = true
    L4_3(L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2._set_item_selected
  L6_2 = A2_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
end

L5_1.on_widget_created = L7_1

function L7_1(A0_2, A1_2, A2_2)
  A1_2.active = A2_2
end

L5_1._set_item_selected = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._selection_items
  L3_2[A2_2] = nil
  if not A1_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2._set_item_selected
  L5_2 = A1_2
  L6_2 = false
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.start_hiding = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = pairs
  L3_2 = A0_2._selection_items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if A1_2 then
      L7_2 = A0_2._selected_item
      if L5_2 == L7_2 then
        goto lbl_17
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.get_widget_by_item
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.start_hiding
    L10_2 = L7_2
    L11_2 = L5_2
    L8_2(L9_2, L10_2, L11_2)
    ::lbl_17::
  end
  if A1_2 then
    L2_2 = A0_2._selected_item
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.add_selection_show
      L4_2 = A0_2._selected_item
      L6_2 = A0_2
      L5_2 = A0_2.get_widget_by_item
      L7_2 = A0_2._selected_item
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2, L7_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L5_1.selection_hide_all = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.line_idx
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2._list_w
  L4_2 = L3_2
  L3_2 = L3_2.getWidgetByIndex
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "subitem_"
  L7_2 = A1_2.subitem_idx
  L6_2 = L6_2 .. L7_2
  return L4_2(L5_2, L6_2)
end

L5_1.get_widget_by_item = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = false
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._list_w
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.ITEM_NONE
  if L4_2 ~= L5_2 then
    L5_2 = A0_2.items
    L6_2 = L4_2 + 1
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.get_item
      L8_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = A0_2
      L7_2 = A0_2.add_selection_show
      L9_2 = L6_2
      L10_2 = A2_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L5_1.on_mouse_pressed = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L5_1.on_mouse_released = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2._list_w
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.ITEM_NONE
  if L4_2 ~= L5_2 then
    L5_2 = A0_2.items
    L6_2 = L4_2 + 1
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.get_item
      L8_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L8_2 = A0_2
        L7_2 = A0_2.on_item_selected
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
        L8_2 = A0_2
        L7_2 = A0_2.update_selected_item
        L7_2(L8_2)
      end
    end
  end
end

L5_1.on_mouse_click = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._selection_items
  L3_2[A1_2] = true
  if not A2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2._set_item_selected
  L5_2 = A2_2
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.add_selection_show = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._selected_item
  if A1_2 == L2_2 then
    L2_2 = true
    return L2_2
  else
    L2_2 = A0_2._selection_items
    L2_2 = L2_2[A1_2]
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.is_selected = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.selection_hide_all
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L5_1.onBeginScroll = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._selected_item
  if not L1_2 then
    L1_2 = A0_2.battle_tags
    L1_2 = L1_2[1]
    A0_2._selected_item = L1_2
  else
    L1_2 = nil
    L2_2 = ipairs
    L3_2 = A0_2.battle_tags
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.buff_id
      L8_2 = A0_2._selected_item
      L8_2 = L8_2.buff_id
      if L7_2 == L8_2 then
        L7_2 = L6_2.tag
        L8_2 = A0_2._selected_item
        L8_2 = L8_2.tag
        if L7_2 == L8_2 then
          L1_2 = L6_2
          break
        end
      end
    end
    A0_2._selected_item = L1_2
  end
  L1_2 = A0_2._selected_item
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_item_selected
    L3_2 = A0_2._selected_item
    L1_2(L2_2, L3_2)
  end
end

L5_1.update_selection = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._selected_item
  if not L1_2 then
    return
  end
  L1_2 = A0_2._selected_item
  L1_2 = L1_2.line_idx
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2._list_w
  L3_2 = L2_2
  L2_2 = L2_2.redrawItemAt
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L5_1.update_selected_item = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "normal_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = images
  L3_2 = L3_2.icons
  L3_2 = L3_2.tags
  L4_2 = A1_2.tag
  L3_2 = L3_2[L4_2]
  L2_2.image = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "normal_frame"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "x_value"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A1_2.mult
    if L5_2 then
      L5_2 = A1_2.mult
      if 1 < L5_2 then
        L4_2.visible = true
        L5_2 = A1_2.mult
        L4_2.caption = L5_2
    end
    else
      L4_2.visible = false
    end
  end
end

L5_1.fill_tag_layout = L7_1
return L5_1
