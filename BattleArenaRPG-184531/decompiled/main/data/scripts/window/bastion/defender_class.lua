local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.unit_utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.units_controller"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L10_1.hero_layout = "ui/hero_cell/small.layout"
L10_1.pet_layout = "ui/pets/small.layout"

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.parent = A2_2
  L3_2 = A2_2.tab
  A0_2.tab = L3_2
  A0_2.idx = A1_2
  L3_2 = {}
  A0_2.empty_widgets = L3_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = L1_1.loadLayout
  L4_2 = {}
  L5_2 = assert
  L6_2 = A0_2.layout
  L5_2 = L5_2(L6_2)
  L4_2.name = L5_2
  L4_2.parent = A1_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.root = L2_2
  L2_2 = L1_1.bindEvents
  L3_2 = A0_2.root
  L4_2 = A0_2.__index
  L5_2 = A0_2
  L6_2 = nil
  L7_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "setup"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L5_1.setup_button_click
    L4_2 = L2_2
    
    function L5_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.tab
      L2_3 = L1_3
      L1_3 = L1_3.on_setup_defenders_click
      L3_3 = A0_2.idx
      L4_3 = A0_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_layout
  L3_2(L4_2)
end

L10_1.load_layout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 43
  L4_2 = L1_2
  L3_2 = L1_2.isUserString
  L5_2 = "UnitSize"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = tonumber
    L5_2 = L1_2
    L4_2 = L1_2.getUserString
    L6_2 = "UnitSize"
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L4_2(L5_2, L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L2_2 = L3_2
  end
  L3_2 = L2_2 - 6
  L4_2 = L1_2.width
  L4_2 = L4_2 - L2_2
  L4_2 = L4_2 + 3
  L5_2 = 1
  L6_2 = 6
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L1_2
    L9_2 = L1_2.createWidget
    L11_2 = "Widget"
    L12_2 = "nx_hero_cell_placeholder"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L4_2
    L15_2 = 0
    L16_2 = L3_2
    L17_2 = L3_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = A0_2.empty_widgets
    L10_2[L8_2] = L9_2
    L4_2 = L4_2 - L2_2
  end
end

L10_1.fill_layout = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.get_team_power
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L7_1.calc_my_squad_max_gs
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L10_1.calc_power = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.bastion
  L2_2 = L1_2
  L1_2 = L1_2.get_save_command
  L3_2 = A0_2.idx
  return L1_2(L2_2, L3_2)
end

L10_1.get_defenders = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_defenders
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "units_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power_line"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = A0_2.empty_widgets
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.visible = true
  end
  if L1_2 then
    L4_2 = next
    L5_2 = L1_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L3_2.visible = true
      L4_2 = L4_1.sort_hero_list
      L5_2 = L1_2
      L4_2(L5_2)
      L4_2 = L7_1.setup_units_panel
      L5_2 = {}
      L5_2.container = L2_2
      L5_2.units = L1_2
      L6_2 = A0_2.hero_layout
      L5_2.hero_layout = L6_2
      L6_2 = A0_2.pet_layout
      L5_2.pet_layout = L6_2
      
      function L6_2(...)
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_hero
        L2_3 = ...
        L0_3(L1_3, L2_3)
      end
      
      L5_2.setup_item = L6_2
      L5_2.multy = 5
      L4_2(L5_2)
      L4_2 = 1
      L5_2 = #L1_2
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A0_2.empty_widgets
        L8_2 = L8_2[L7_2]
        if L8_2 then
          L8_2.visible = false
        end
      end
      L5_2 = A0_2
      L4_2 = A0_2.calc_power
      L6_2 = L1_2
      L4_2, L5_2 = L4_2(L5_2, L6_2)
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "power_percent"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "power_progress"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "power"
      L8_2 = L8_2(L9_2, L10_2)
      if L6_2 then
        L10_2 = A0_2
        L9_2 = A0_2.set_power_percent_caption
        L11_2 = L8_2
        L12_2 = L4_2
        L9_2(L10_2, L11_2, L12_2)
      else
        L9_2 = L6_1.int_to_string
        L10_2 = math
        L10_2 = L10_2.floor
        L11_2 = L4_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L8_2.caption = L9_2
      end
      if L6_2 and L7_2 then
        L9_2 = L5_1.setup_power_percent
        L10_2 = {}
        L10_2.gs = L4_2
        L10_2.max_gs = L5_2
        L10_2.label = L6_2
        L10_2.progress_w = L7_2
        L9_2(L10_2)
      end
  end
  else
    L3_2.visible = false
    L5_2 = A0_2
    L4_2 = A0_2.clear
    L4_2(L5_2)
  end
end

L10_1.fill = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = TRSTR
  L3_2 = L3_2["hero_info.power"]
  L4_2 = " "
  L5_2 = L6_1.int_to_string
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = A2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2 = L3_2 .. L4_2 .. L5_2
  A1_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "power_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.textSize
  L4_2 = L4_2.width
  L5_2 = A1_2.left
  L5_2 = L5_2 + L4_2
  L5_2 = L5_2 + 2
  L6_2 = L3_2.left
  if L5_2 < L6_2 then
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = L3_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.position = L6_2
  end
end

L10_1.set_power_percent_caption = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L7_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A1_3.unit_type
    L3_3 = L9_1.unit_type
    L3_3 = L3_3.pet
    if L2_3 == L3_3 then
      L2_3 = L8_1.get_pet_name
      L3_3 = A1_3.id
      L2_3 = L2_3(L3_3)
      hero_name = L2_3
    else
      L2_3 = L8_1.get_hero_name
      L3_3 = A1_3.id
      L2_3 = L2_3(L3_3)
      hero_name = L2_3
    end
    L2_3 = A0_2.parent
    L2_3 = L2_3.popup
    L3_3 = L2_3
    L2_3 = L2_3.show_on_widget
    L4_3 = A0_3
    L5_3 = hero_name
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L10_1.setup_hero = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.clear = L11_1
return L10_1
