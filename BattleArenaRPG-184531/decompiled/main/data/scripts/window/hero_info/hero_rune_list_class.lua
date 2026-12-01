local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.attribs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rune_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.inventory.modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.rune_utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.root = A1_2
  A0_2.window = A2_2
  A0_2.not_opened = A3_2
  A0_2.tree_layout = "ui/hero_info/rune_tree.layout"
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  A0_2.hero_def = A1_2
end

L11_1.set_hero_def = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.hero_data = A1_2
  L2_2 = A0_2.not_opened
  if not L2_2 then
    L2_2 = L3_1
    L3_2 = A0_2.hero_data
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = nil
  ::lbl_11::
  A0_2.hero = L2_2
end

L11_1.set_hero_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.loadLayout
  L3_2 = A0_2.tree_layout
  L4_2 = ""
  L5_2 = A0_2.root
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L1_2[1]
  A0_2.layout = L1_2
  L1_2 = 1
  L2_2 = L6_1.hero_runes_count
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "slot_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2.inheritsPick = false
      L6_2 = L8_1.setup_button_click
      L7_2 = L5_2
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_slot_click
        L2_3 = L5_2
        L3_3 = L4_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L6_2(L7_2, L8_2)
    end
  end
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "block_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.findWidget
      L8_2 = "shader_"
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L8_1.setup_button_click
      L8_2 = L6_2
      
      function L9_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_shader_click
        L2_3 = L6_2
        L3_3 = L4_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L7_2(L8_2, L9_2)
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "go_to_inventory"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L8_1.setup_button_click
    L3_2 = L1_2
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = L9_1
      L1_3 = "rune"
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
    end
    
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rune_descr_info"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L8_1.setup_button_click
    L4_2 = L2_2
    
    function L5_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_rune_info_popup
      L2_3 = L2_2
      L0_3(L1_3, L2_3)
    end
    
    L3_2(L4_2, L5_2)
  end
end

L11_1.load_layout = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = L10_1.parse_hero_rune
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.runes
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.rune_tree_def
  if not L2_2 then
    return
  end
  L3_2 = L2_2.tree
  L3_2 = L3_2.by_slot_id
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "block_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = A0_2.not_opened
      L10_2 = 1
      L11_2 = 3
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L14_2 = L7_2 - 1
        L14_2 = L14_2 * 3
        L14_2 = L14_2 + L13_2
        L15_2 = L3_2[L14_2]
        L17_2 = L8_2
        L16_2 = L8_2.findWidget
        L18_2 = "slot_"
        L19_2 = L14_2
        L18_2 = L18_2 .. L19_2
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = A0_2.hero_data
        L17_2 = L17_2.rank
        L18_2 = L15_2.unit_rank
        L17_2 = L17_2 >= L18_2
        if not L9_2 then
          L9_2 = L17_2
        end
        if L16_2 then
          L18_2 = L1_2[L14_2]
          if L18_2 then
            L19_2 = L7_1.fill_layout
            L20_2 = L16_2
            L21_2 = {}
            L22_2 = L18_2.id
            L21_2.id = L22_2
            L22_2 = L18_2.level
            L21_2.level = L22_2
            L19_2(L20_2, L21_2)
          else
            L19_2 = L7_1.empty_slot
            L20_2 = L16_2
            L21_2 = L15_2.rune_type
            L19_2(L20_2, L21_2)
          end
        end
      end
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "_bg_"
      L13_2 = L7_2
      L12_2 = L12_2 .. L13_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        if L9_2 then
          L11_2 = 2
          if L11_2 then
            goto lbl_80
          end
        end
        L11_2 = 1
        ::lbl_80::
        L10_2.multistate = L11_2
      end
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "shader_"
      L14_2 = L7_2
      L13_2 = L13_2 .. L14_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = not L9_2
      L11_2.visible = L12_2
    end
  end
end

L11_1.fill_data = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.rune_tree_def
  if not L3_2 then
    return
  end
  L4_2 = L3_2.tree
  L4_2 = L4_2.by_slot_id
  L5_2 = L4_2[A2_2]
  L6_2 = A0_2.not_opened
  if not L6_2 then
    if L5_2 then
      L6_2 = L5_2.unit_rank
      L7_2 = A0_2.hero_data
      L7_2 = L7_2.rank
      if not (L6_2 > L7_2) then
        goto lbl_20
      end
    end
    return
  end
  ::lbl_20::
  L6_2 = A0_2.window
  L7_2 = L6_2
  L6_2 = L6_2.on_rune_slot_click
  L8_2 = {}
  L9_2 = A0_2.hero_def
  L8_2.hero_def = L9_2
  L9_2 = A0_2.hero_data
  L8_2.hero_data = L9_2
  L8_2.slot_def = L5_2
  L9_2 = A1_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.on_slot_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.rune_tree_def
  if not L3_2 then
    return
  end
  L4_2 = L3_2.tree
  L4_2 = L4_2.by_slot_id
  L5_2 = nil
  L6_2 = 1
  L7_2 = 3
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = A2_2 - 1
    L10_2 = L10_2 * 3
    L10_2 = L10_2 + L9_2
    L11_2 = L4_2[L10_2]
    if L5_2 then
      L12_2 = L11_2.unit_rank
      if not (L5_2 > L12_2) then
        goto lbl_23
      end
    end
    L5_2 = L11_2.unit_rank
    ::lbl_23::
  end
  L6_2 = L2_1.rank_to_color
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_1.rank_to_name
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.show_popup
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "lock"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["hero_info.skill_requirement_format"]
  L14_2 = L6_2
  L15_2 = "["
  L16_2 = L7_2
  L17_2 = "]"
  L18_2 = "#ffffff"
  L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
  L12_2.quality = L14_2
  L12_2[1] = L13_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
end

L11_1.on_shader_click = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = 0
  L5_2 = 0
  if A1_2 then
    L6_2 = A2_2
    L7_2 = "_INC"
    L6_2 = L6_2 .. L7_2
    L6_2 = A1_2[L6_2]
    L4_2 = L6_2 or L4_2
    if not L6_2 then
      L4_2 = 0
    end
    L6_2 = A2_2
    L7_2 = "_MIN"
    L6_2 = L6_2 .. L7_2
    L6_2 = A1_2[L6_2]
    if not L6_2 then
      L6_2 = 0
    end
    if 0 < L4_2 then
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = A3_2 * L4_2
      L8_2 = L8_2 / 100
      L8_2 = L8_2 + 0.5
      L7_2 = L7_2(L8_2)
      L5_2 = L7_2 or L5_2
      if not (L6_2 < L7_2) or not L7_2 then
        L5_2 = L6_2
      end
    end
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L11_1.rune_attrib_value = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.rune_info_popup
  if L1_2 then
    L1_2 = A0_2.rune_info_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L11_1.on_window_close = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L4_1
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.rune_info_popup
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_desc_attribs"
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
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  end
  L2_2 = 0
  L3_2 = 0
  L4_2 = 13
  L5_2 = 4
  L6_2 = L5_1.attrib_names
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.hero
    if L12_2 then
      L12_2 = A0_2.hero
      L12_2 = L12_2.runes_attribs
      L12_2 = L12_2[L11_2]
    end
    if L12_2 then
      if L3_2 == 0 then
        L13_2 = 0
        if L13_2 then
          goto lbl_42
        end
      end
      L13_2 = 120
      ::lbl_42::
      L14_2 = L4_2 + 2
      L14_2 = L2_2 * L14_2
      L16_2 = L1_2
      L15_2 = L1_2.createWidget
      L17_2 = "TextBox"
      L18_2 = "nx_label_h4"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L13_2
      L21_2 = L14_2
      L22_2 = 120
      L23_2 = L4_2
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2.parse
      L21_2 = "Left Top"
      L20_2 = L20_2(L21_2)
      L21_2 = ""
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L16_2 = MyGUI
      L16_2 = L16_2.Align
      L16_2 = L16_2.parse
      L17_2 = "Left VCenter"
      L16_2 = L16_2(L17_2)
      L15_2.textAlign = L16_2
      L16_2 = TRSTR
      L17_2 = "ATTR_"
      L18_2 = L11_2
      L17_2 = L17_2 .. L18_2
      L16_2 = L16_2[L17_2]
      L17_2 = ": #29FF4D+"
      L18_2 = L1_1.float_to_string
      L19_2 = L12_2.percent
      L18_2 = L18_2(L19_2)
      L19_2 = "% #0fe7ff(+"
      L20_2 = L1_1.int_to_string
      L21_2 = L12_2.value
      L20_2 = L20_2(L21_2)
      L21_2 = ")"
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
      L15_2.caption = L16_2
      L2_2 = L2_2 + 1
      if L5_2 <= L2_2 then
        L2_2 = 0
        L3_2 = L3_2 + 1
      end
    end
  end
  L7_2 = L1_2.size
  L8_2 = L5_2 or L8_2
  if not (1 <= L3_2) or not L5_2 then
    L8_2 = L2_2
  end
  L8_2 = L8_2 * L4_2
  L7_2.height = L8_2
  L1_2.size = L7_2
  L8_2 = 30
  L9_2 = A0_2.rune_info_popup
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "title"
  L9_2 = L9_2(L10_2, L11_2)
  if L3_2 == 0 and L2_2 == 0 then
    L10_2 = TRSTR
    L10_2 = L10_2["rune_tab.no_runes"]
    L9_2.caption = L10_2
  else
    L10_2 = TRSTR
    L10_2 = L10_2["rune_tab.runes_bonus"]
    L9_2.caption = L10_2
    L8_2 = 40
  end
  L10_2 = A0_2.rune_info_popup
  L10_2 = L10_2.widget
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = 260
  L13_2 = L7_2.height
  L13_2 = L8_2 + L13_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.size = L11_2
end

L11_1.update_runes_popup = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.rune_info_popup
  if not L2_2 then
    L2_2 = L4_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup_runes.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.rune_info_popup = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_runes_popup
  L2_2(L3_2)
  L2_2 = A0_2.rune_info_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget_vert
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.show_rune_info_popup = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rune_descr_info"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = false
  end
end

L11_1.hide_info = L12_1
return L11_1
