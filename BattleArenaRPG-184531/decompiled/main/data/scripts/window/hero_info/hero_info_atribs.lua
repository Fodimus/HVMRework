local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "client.utils"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.parent_visible = true
L5_1.name = "hero_info_atribs"
L6_1 = {}
L7_1 = "HASTEV"
L8_1 = "PHYSICAL_DAMAGE_MODE"
L9_1 = "MP"
L10_1 = "PHYSICAL_IMMUNE"
L11_1 = "MAGICAL_IMMUNE"
L12_1 = "MAGIC_SPEEDER"
L13_1 = "HEAL_MOD"
L14_1 = "CRIT_SPEED_DIVIDER"
L6_1[1] = L7_1
L6_1[2] = L8_1
L6_1[3] = L9_1
L6_1[4] = L10_1
L6_1[5] = L11_1
L6_1[6] = L12_1
L6_1[7] = L13_1
L6_1[8] = L14_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L3_1.int_to_string
  L3_2 = A1_2.base
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.add
  if L3_2 ~= 0 then
    L3_2 = L2_2
    L4_2 = "#29FF4D"
    L5_2 = " +"
    L6_2 = L3_1.int_to_string
    L7_2 = A1_2.add
    L6_2 = L6_2(L7_2)
    L2_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  end
  L3_2 = TRSTR
  L4_2 = "ATTR_"
  L5_2 = A0_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L4_2 = ":   #0fe7ff"
  L5_2 = L2_2
  L3_2 = L3_2 .. L4_2 .. L5_2
  return L3_2
end

L8_1 = L1_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2)
  A0_2.widgetType = 2
  A0_2.size = 20
  A0_2.caption = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.destroyAllChilds
  L2_2(L3_2)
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
  L3_2 = A0_2.caption
  L2_2.caption = L3_2
  return L2_2
end

L8_1.createWidget = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.caption
  L4_2.caption = L5_2
end

L8_1.updateWidget = L9_1
L9_1 = L1_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2)
  A0_2.window = A1_2
  A0_2.attribs = A2_2
  A0_2.widgetType = 1
  A0_2.size = 14
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = 1
  L5_2 = 2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.attribs
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L10_2 = A1_2
      L9_2 = A1_2.findWidget
      L11_2 = "cell"
      L12_2 = L7_2
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L7_1
      L11_2 = L8_2.name
      L12_2 = L8_2.value
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.caption = L10_2
    else
      L10_2 = A1_2
      L9_2 = A1_2.findWidget
      L11_2 = "cell"
      L12_2 = L7_2
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.caption = ""
    end
  end
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.destroyAllChilds
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.setUserString
  L4_2 = "Cursor"
  L5_2 = "HAND"
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "Widget"
  L5_2 = "PanelEmpty"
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
  L8_2 = "Stretch"
  L7_2 = L7_2(L8_2)
  L8_2 = ""
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = 1
  L4_2 = 2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L2_2
    L7_2 = L2_2.createWidget
    L9_2 = "TextWidget"
    L10_2 = "nx_label_h4"
    L11_2 = MyGUI
    L11_2 = L11_2.IntCoord
    L12_2 = 0
    L13_2 = 0
    L14_2 = L2_2.size
    L14_2 = L14_2.width
    L14_2 = L14_2 - 20
    L14_2 = L14_2 / 2
    L15_2 = L2_2.size
    L15_2 = L15_2.height
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L12_2 = L12_2.parse
    L13_2 = "Stretch"
    L12_2 = L12_2(L13_2)
    L13_2 = "cell"
    L14_2 = L6_2
    L13_2 = L13_2 .. L14_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L9_2 = L7_2
    L8_2 = L7_2.setProperty
    L10_2 = "TextAlign"
    L11_2 = "Left VCenter"
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L6_2 - 1
    L10_2 = L2_2.size
    L10_2 = L10_2.width
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 / 2
    L9_2 = L9_2 + 10
    L10_2 = L7_2.position
    L10_2 = L10_2.top
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L8_2 = A0_2.attribs
    L8_2 = L8_2[L6_2]
    if L8_2 then
      L9_2 = L7_1
      L10_2 = L8_2.name
      L11_2 = L8_2.value
      L9_2 = L9_2(L10_2, L11_2)
      L7_2.caption = L9_2
    else
      L7_2.caption = ""
    end
  end
end

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/hero_info/hero_info_atribs_window.layout"
  L2_2 = A1_2.hero
  A0_2.hero = L2_2
  L2_2 = A1_2.attribs
  A0_2.attribs = L2_2
end

L5_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1.fill_layout
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hero
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.get_hero_name
  L3_2 = A0_2.hero
  L3_2 = L3_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_main_params
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.attributes_fill
  L1_2(L2_2)
end

L5_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2.hero
  L2_2 = L2_2.gs
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.hero
  L3_2 = L3_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["improve_hero.power_lable"]
  L7_2 = "#0fe7ff"
  L8_2 = L3_1.int_to_string
  L9_2 = L1_2
  L8_2 = L8_2(L9_2)
  L9_2 = "#ffffff"
  L10_2 = TRSTR
  L10_2 = L10_2.icon_power
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2.power = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "health_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["improve_hero.hp_lable"]
  L7_2 = "#0fe7ff"
  L8_2 = L3_1.int_to_string
  L9_2 = L2_2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L5_2.health = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L5_1.set_main_params = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.is_element_in_table
  L2_2 = L0_1.attrib_names
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_1.is_element_in_table
  L2_2 = L6_1
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = not L1_2 and L1_2
  return L1_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L0_1.attrib_names
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.attribs
    L10_2 = L10_2[L9_2]
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = {}
    L13_2.name = L9_2
    L13_2.value = L10_2
    L11_2(L12_2, L13_2)
  end
  L5_2 = pairs
  L6_2 = A0_2.attribs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L10_1
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = {}
      L12_2.name = L8_2
      L12_2.value = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L2_2
  L7_2 = L8_1
  L8_2 = TRSTR
  L8_2 = L8_2["hero.info_atribs.base_parameters"]
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = #L3_2
  L6_2 = L6_2 + 1
  L6_2 = L6_2 / 2
  L5_2 = L5_2(L6_2)
  L6_2 = 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = {}
    L11_2 = 1
    L12_2 = 2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L10_2
      L17_2 = L9_2 - 1
      L17_2 = L17_2 * 2
      L17_2 = L17_2 + L14_2
      L17_2 = L3_2[L17_2]
      L15_2(L16_2, L17_2)
    end
    L11_2 = L9_1
    L12_2 = A1_2
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L2_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L2_2
  L8_2 = L8_1
  L9_2 = TRSTR
  L9_2 = L9_2["hero.info_atribs.extra_parameters"]
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = #L4_2
  L7_2 = L7_2 + 1
  L7_2 = L7_2 / 2
  L6_2 = L6_2(L7_2)
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = {}
    L12_2 = 1
    L13_2 = 2
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L11_2
      L18_2 = L10_2 - 1
      L18_2 = L18_2 * 2
      L18_2 = L18_2 + L15_2
      L18_2 = L4_2[L18_2]
      L16_2(L17_2, L18_2)
    end
    L12_2 = L9_1
    L13_2 = A1_2
    L14_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L2_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  return L2_2
end

L5_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.container
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "attributes_list"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.container = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._items_list = L1_2
  L1_2 = A0_2.hero_delegate
  if L1_2 then
    L1_2 = A0_2.hero_delegate
    L2_2 = A0_2._items_list
    L1_2.items = L2_2
    L1_2 = A0_2.container
    L2_2 = L1_2
    L1_2 = L1_2.updateData
    L1_2(L2_2)
    return
  end
  L1_2 = {}
  L2_2 = A0_2._items_list
  L1_2.items = L2_2
  L2_2 = next
  L3_2 = A0_2._items_list
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.container
    L2_2.delegate = L1_2
    A0_2.hero_delegate = L1_2
  end
end

L5_1.attributes_fill = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_ok_MouseButtonClick = L11_1
return L5_1
