local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.units_controller"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L8_1.hero_layout = "ui/hero_cell/small.layout"
L8_1.pet_layout = "ui/pets/small.layout"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.parent = A2_2
  L3_2 = A2_2.window
  A0_2.window = L3_2
  A0_2.idx = A1_2
  L3_2 = {}
  A0_2.empty_widgets = L3_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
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
    L3_2 = L4_1.setup_button_click
    L4_2 = L2_2
    
    function L5_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.window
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

L8_1.load_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L2_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 43
  L5_2 = L2_2
  L4_2 = L2_2.isUserString
  L6_2 = "UnitSize"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = tonumber
    L6_2 = L2_2
    L5_2 = L2_2.getUserString
    L7_2 = "UnitSize"
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L5_2(L6_2, L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L3_2 = L4_2
  end
  L4_2 = L3_2 - 6
  L5_2 = L1_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.is_titans_command
  L7_2 = A0_2.idx
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.width
  L6_2 = L6_2 - L3_2
  L6_2 = L6_2 + 3
  if L5_2 then
    L6_2 = L6_2 - L3_2
  end
  L7_2 = 1
  if L5_2 then
    L8_2 = 5
    if L8_2 then
      goto lbl_36
    end
  end
  L8_2 = 6
  ::lbl_36::
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L2_2
    L11_2 = L2_2.createWidget
    L13_2 = "Widget"
    L14_2 = "nx_hero_cell_placeholder"
    L15_2 = MyGUI
    L15_2 = L15_2.IntCoord
    L16_2 = L6_2
    L17_2 = 0
    L18_2 = L4_2
    L19_2 = L4_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L16_2 = MyGUI
    L16_2 = L16_2.Align
    L16_2 = L16_2()
    L17_2 = ""
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L12_2 = A0_2.empty_widgets
    L12_2[L10_2] = L11_2
    L6_2 = L6_2 - L3_2
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "index"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.idx
    L7_2.caption = L8_2
  end
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "active_frame"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L1_2.clanwar
    L10_2 = L9_2
    L9_2 = L9_2.is_legend_command
    L11_2 = A0_2.idx
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.visible = L9_2
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "titans_frame"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2.visible = L5_2
  end
end

L8_1.fill_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_save_command
  L3_2 = A0_2.idx
  return L1_2(L2_2, L3_2)
end

L8_1.get_defenders = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L3_2 = ipairs
  L4_2 = A0_2.empty_widgets
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L7_2.visible = true
  end
  if L1_2 then
    L3_2 = next
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = L3_1.sort_hero_list
      L4_2 = L1_2
      L3_2(L4_2)
      L3_2 = L5_1.setup_units_panel
      L4_2 = {}
      L4_2.container = L2_2
      L4_2.units = L1_2
      L5_2 = A0_2.hero_layout
      L4_2.hero_layout = L5_2
      L5_2 = A0_2.pet_layout
      L4_2.pet_layout = L5_2
      L5_2 = A0_2.titan_layout
      L4_2.titan_layout = L5_2
      L5_2 = {}
      L5_2.mirror = true
      L4_2.flags = L5_2
      
      function L5_2(...)
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_hero
        L2_3 = ...
        L0_3(L1_3, L2_3)
      end
      
      L4_2.setup_item = L5_2
      L4_2.multy = 5
      L3_2(L4_2)
      L3_2 = A0_2.empty_widgets
      L3_2 = #L3_2
      L4_2 = #L1_2
      L4_2 = L3_2 - L4_2
      L4_2 = L4_2 + 1
      L5_2 = L3_2
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A0_2.empty_widgets
        L8_2 = L8_2[L7_2]
        if L8_2 then
          L8_2.visible = false
        end
      end
  end
  else
    L4_2 = A0_2
    L3_2 = A0_2.clear
    L3_2(L4_2)
  end
  L3_2 = L2_1.instance
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "setup"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.stateSelected = false
  L5_2 = L3_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.action_update
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.state
  if L6_2 then
    L6_2 = L5_2.state
    L7_2 = L7_1.clanwar_state
    L7_2 = L7_2.prepare
    if L6_2 == L7_2 then
      L6_2 = L3_2.clanwar
      L7_2 = L6_2
      L6_2 = L6_2.is_defender
      L8_2 = L3_2.user_id
      L9_2 = nil
      L10_2 = nil
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = not L6_2
      L4_2.stateSelected = L6_2
    end
  end
end

L8_1.fill = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = nil
    L3_3 = A1_3.unit_type
    L4_3 = L7_1.unit_type
    L4_3 = L4_3.pet
    if L3_3 == L4_3 then
      L3_3 = L6_1.get_pet_name
      L4_3 = A1_3.id
      L3_3 = L3_3(L4_3)
      L2_3 = L3_3
    else
      L3_3 = A1_3.unit_type
      L4_3 = L7_1.unit_type
      L4_3 = L4_3.titan
      if L3_3 == L4_3 then
        L3_3 = L6_1.get_titan_name
        L4_3 = A1_3.id
        L3_3 = L3_3(L4_3)
        L2_3 = L3_3
      else
        L3_3 = L6_1.get_hero_name
        L4_3 = A1_3.id
        L3_3 = L3_3(L4_3)
        L2_3 = L3_3
      end
    end
    L3_3 = A0_2.parent
    L3_3 = L3_3.popup
    L4_3 = L3_3
    L3_3 = L3_3.show_on_widget
    L5_3 = A0_3
    L6_3 = L2_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L8_1.setup_hero = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.clear = L9_1
return L8_1
