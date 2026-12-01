local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.glow_star"
L6_1 = L6_1(L7_1)
L7_1 = L2_1.class
L8_1 = L3_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/improve_hero_window.layout"
  L2_2 = A1_2.power
  A0_2.power = L2_2
  L2_2 = A1_2.old_hero_model
  A0_2.old_hero = L2_2
  L2_2 = A1_2.new_hero_model
  A0_2.new_hero = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1.fill_layout
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hero
  L3_2 = L3_2.new
  L1_2(L2_2, L3_2)
  L1_2 = L1_1.get_hero_name
  L2_2 = A0_2.hero
  L2_2 = L2_2.new
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_name"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.caption = L1_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.attributes_fill
  L3_2(L4_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.power
  if L1_2 then
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2.power
    L2_2 = L2_2.old
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_12
    end
  end
  L1_2 = 0
  ::lbl_12::
  L2_2 = A0_2.power
  if L2_2 then
    L2_2 = math
    L2_2 = L2_2.floor
    L3_2 = A0_2.power
    L3_2 = L3_2.new
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_23
    end
  end
  L2_2 = 0
  ::lbl_23::
  if L1_2 ~= L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "power_text"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "power_text"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L2_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2.icon_power
      L7_2 = L4_1.int_to_string
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      L8_2 = "#99EB4C"
      L9_2 = " ("
      if L1_2 < L2_2 then
        L10_2 = "+"
        if L10_2 then
          goto lbl_50
        end
      end
      L10_2 = ""
      ::lbl_50::
      L11_2 = L4_1.int_to_string
      L12_2 = L2_2 - L1_2
      L11_2 = L11_2(L12_2)
      L12_2 = ")#ffffff"
      L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L3_2.caption = L4_2
    else
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "power_label"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L2_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["improve_hero.power_lable"]
      L7_2 = "#0fe7ff"
      L8_2 = L4_1.int_to_string
      L9_2 = L2_2
      L8_2 = L8_2(L9_2)
      L9_2 = " ("
      if L1_2 < L2_2 then
        L10_2 = "+"
        if L10_2 then
          goto lbl_78
        end
      end
      L10_2 = ""
      ::lbl_78::
      L11_2 = L4_1.int_to_string
      L12_2 = L2_2 - L1_2
      L11_2 = L11_2(L12_2)
      L12_2 = ")#ffffff"
      L13_2 = TRSTR
      L13_2 = L13_2.icon_power
      L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
      L5_2.power = L7_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L3_2.caption = L4_2
    end
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "power_label"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
  end
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2.old_hero
  L4_2 = L4_2.attribs
  L4_2 = L4_2.HP
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.new_hero
  L5_2 = L5_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "health_label"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    if L3_2 ~= L4_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "health_label"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L2_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["improve_hero.hp_lable"]
      L9_2 = "#0fe7ff"
      L10_2 = L4_1.int_to_string
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      L11_2 = " ("
      if L3_2 < L4_2 then
        L12_2 = "+"
        if L12_2 then
          goto lbl_134
        end
      end
      L12_2 = ""
      ::lbl_134::
      L13_2 = L4_1.int_to_string
      L14_2 = L4_2 - L3_2
      L13_2 = L13_2(L14_2)
      L14_2 = ")"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
      L7_2.health = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    else
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "health_label"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
    end
  end
  L5_2 = {}
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "frame_caption"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = A0_2.old_hero
    L7_2 = L7_2.attribs
    L7_2 = L7_2.HP
    L7_2 = L7_2 + 0.5
    L6_2 = L6_2(L7_2)
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = A0_2.new_hero
    L8_2 = L8_2.attribs
    L8_2 = L8_2.HP
    L8_2 = L8_2 + 0.5
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L5_2
    L10_2 = {}
    L10_2.name = "HP"
    L10_2.old_value = L6_2
    L10_2.new_value = L7_2
    L8_2(L9_2, L10_2)
  end
  L6_2 = ipairs
  L7_2 = L1_1.attrib_names
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = A0_2.old_hero
    L12_2 = L12_2.attribs
    L12_2 = L12_2[L10_2]
    L12_2 = L12_2 + 0.5
    L11_2 = L11_2(L12_2)
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = A0_2.new_hero
    L13_2 = L13_2.attribs
    L13_2 = L13_2[L10_2]
    L13_2 = L13_2 + 0.5
    L12_2 = L12_2(L13_2)
    if L10_2 ~= "HP" and L11_2 ~= L12_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = {}
      L15_2.name = L10_2
      L15_2.old_value = L11_2
      L15_2.new_value = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "attributes_list"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0
  L8_2 = nil
  L9_2 = ipairs
  L10_2 = L5_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = "item"
    L15_2 = L12_2
    L14_2 = L14_2 .. L15_2
    L15_2 = A0_2.root
    L16_2 = L15_2
    L15_2 = L15_2.findWidget
    L17_2 = "frame_caption"
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L15_2 = MyGUI
      L15_2 = L15_2.LayoutManager
      L15_2 = L15_2.getInstancePtr
      L15_2 = L15_2()
      L16_2 = L15_2
      L15_2 = L15_2.loadLayout
      L17_2 = "ui/alerts/upgrade_cell_mini.layout"
      L18_2 = L14_2
      L19_2 = L6_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L8_2 = L15_2[1]
      L16_2 = L8_2
      L15_2 = L8_2.findWidget
      L17_2 = L14_2
      L18_2 = "attr_value"
      L17_2 = L17_2 .. L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L4_1.int_to_string
      L17_2 = L13_2.new_value
      L16_2 = L16_2(L17_2)
      L17_2 = "#99EB4C"
      L18_2 = " ("
      L19_2 = L13_2.new_value
      L20_2 = L13_2.old_value
      if L19_2 > L20_2 then
        L19_2 = "+"
        if L19_2 then
          goto lbl_257
        end
      end
      L19_2 = ""
      ::lbl_257::
      L20_2 = L4_1.int_to_string
      L21_2 = L13_2.new_value
      L22_2 = L13_2.old_value
      L21_2 = L21_2 - L22_2
      L20_2 = L20_2(L21_2)
      L21_2 = ")"
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
      L15_2.caption = L16_2
      L16_2 = L8_2
      L15_2 = L8_2.findWidget
      L17_2 = L14_2
      L18_2 = "attr_label"
      L17_2 = L17_2 .. L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = TRSTR
      L17_2 = "ATTR_"
      L18_2 = L13_2.name
      L17_2 = L17_2 .. L18_2
      L16_2 = L16_2[L17_2]
      L17_2 = ": "
      L16_2 = L16_2 .. L17_2
      L15_2.caption = L16_2
      L15_2 = math
      L15_2 = L15_2.floor
      L16_2 = L12_2 / 2
      L16_2 = L16_2 - 0.1
      L15_2 = L15_2(L16_2)
      L16_2 = L8_2.size
      L16_2 = L16_2.height
      L16_2 = L16_2 + 1
      L7_2 = L15_2 * L16_2
    else
      L15_2 = MyGUI
      L15_2 = L15_2.LayoutManager
      L15_2 = L15_2.getInstancePtr
      L15_2 = L15_2()
      L16_2 = L15_2
      L15_2 = L15_2.loadLayout
      L17_2 = "ui/alerts/upgrade_cell_main.layout"
      L18_2 = L14_2
      L19_2 = L6_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L8_2 = L15_2[1]
      L15_2 = math
      L15_2 = L15_2.floor
      L16_2 = L12_2 / 2
      L16_2 = L16_2 - 0.1
      L15_2 = L15_2(L16_2)
      L16_2 = L8_2.size
      L16_2 = L16_2.height
      L16_2 = L16_2 + 4
      L7_2 = L15_2 * L16_2
      L16_2 = L8_2
      L15_2 = L8_2.findWidget
      L17_2 = L14_2
      L18_2 = "attr_label"
      L17_2 = L17_2 .. L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = TRSTR
      L17_2 = "ATTR_"
      L18_2 = L13_2.name
      L17_2 = L17_2 .. L18_2
      L16_2 = L16_2[L17_2]
      L17_2 = ": "
      L18_2 = "#0fe7ff"
      L19_2 = L4_1.int_to_string
      L20_2 = L13_2.new_value
      L19_2 = L19_2(L20_2)
      L20_2 = " ("
      L21_2 = L13_2.new_value
      L22_2 = L13_2.old_value
      if L21_2 > L22_2 then
        L21_2 = "+"
        if L21_2 then
          goto lbl_331
        end
      end
      L21_2 = ""
      ::lbl_331::
      L22_2 = L4_1.int_to_string
      L23_2 = L13_2.new_value
      L24_2 = L13_2.old_value
      L23_2 = L23_2 - L24_2
      L22_2 = L22_2(L23_2)
      L23_2 = ")"
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2
      L15_2.caption = L16_2
    end
    L15_2 = MyGUI
    L15_2 = L15_2.IntPoint
    L16_2 = L12_2 - 1
    L16_2 = L16_2 % 2
    L17_2 = L6_2.size
    L17_2 = L17_2.width
    L16_2 = L16_2 * L17_2
    L16_2 = L16_2 / 2
    L17_2 = L7_2
    L15_2 = L15_2(L16_2, L17_2)
    L8_2.position = L15_2
  end
  if L8_2 then
    L9_2 = L8_2.size
    L9_2 = L9_2.height
    if L9_2 then
      goto lbl_359
    end
  end
  L9_2 = 0
  ::lbl_359::
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = L6_2.size
  L11_2 = L11_2.width
  L11_2 = L11_2 - 20
  L12_2 = L7_2 + L9_2
  L12_2 = L12_2 + 10
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.canvasSize = L10_2
end

L7_1.attributes_fill = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.star_data
  if L2_2 then
    L2_2 = A0_2.star_data
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = L6_1
  L4_2 = {}
  L5_2 = A0_2.thread
  L4_2.thread = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_effects_scene
  L5_2 = L5_2(L6_2)
  L4_2.scene = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.star = L3_2
  L3_2 = A1_2.absoluteRect
  L2_2.rect = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = math
    L1_3 = L1_3.random
    L1_3 = L1_3()
    L2_3 = math
    L2_3 = L2_3.random
    L2_3 = L2_3()
    L3_3 = {}
    L4_3 = A0_3.rect
    L4_3 = L4_3.left
    L5_3 = A0_3.rect
    L5_3 = L5_3.width
    L5_3 = L1_3 * L5_3
    L4_3 = L4_3 + L5_3
    L5_3 = A0_3.rect
    L5_3 = L5_3.top
    L6_3 = A0_3.rect
    L6_3 = L6_3.height
    L6_3 = L2_3 * L6_3
    L5_3 = L5_3 + L6_3
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    return L3_3
  end
  
  L2_2.get_new_pos = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = math
    L1_3 = L1_3.random
    L1_3 = L1_3()
    L1_3 = 1.8 * L1_3
    L1_3 = 1.4 + L1_3
    return L1_3
  end
  
  L2_2.get_new_time = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.lost_time
    L2_3 = L2_3 - A1_3
    A0_3.lost_time = L2_3
    L2_3 = A0_3.lost_time
    if 0 < L2_3 then
      return
    end
    L3_3 = A0_3
    L2_3 = A0_3.get_new_time
    L2_3 = L2_3(L3_3)
    A0_3.lost_time = L2_3
    L2_3 = A0_3.star
    L3_3 = L2_3
    L2_3 = L2_3.move
    L5_3 = A0_3
    L4_3 = A0_3.get_new_pos
    L4_3, L5_3 = L4_3(L5_3)
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L2_2.update = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.get_new_time
  L3_2 = L3_2(L4_2)
  L2_2.lost_time = L3_2
  L3_2 = L2_2.star
  L4_2 = L3_2
  L3_2 = L3_2.start
  L6_2 = L2_2
  L5_2 = L2_2.get_new_pos
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  A0_2.star_data = L2_2
end

L7_1.prepare_star = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L7_1.on_ok_MouseButtonClick = L8_1
return L7_1
