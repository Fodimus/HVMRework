local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.units_controller"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2._parent = A3_2
  A0_2.root = A2_2
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "units_widget"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.units_widget = L4_2
  L5_2 = A2_2
  L4_2 = A2_2.findWidget
  L6_2 = "units_empty_label"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._empty_label = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_data
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = false
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.unit_type
    L9_2 = L3_1.unit_type
    L9_2 = L9_2.hero
    if L8_2 == L9_2 then
      L2_2 = true
      break
    end
  end
  L3_2 = A1_2 or L3_2
  if not L2_2 or not A1_2 then
    L3_2 = {}
  end
  A0_2.units = L3_2
  L3_2 = L4_1.sort_hero_list
  L4_2 = A0_2.units
  L3_2(L4_2)
  L3_2 = A0_2._empty_label
  L3_2.visible = false
  L3_2 = L6_1.instance
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_user_squad
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "setup_team_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2[1]
  L5_2 = not L5_2
  L4_2.visible = L5_2
end

L7_1.set_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.units
  L1_2 = L1_2[1]
  if not L1_2 then
    L1_2 = A0_2._empty_label
    L1_2.visible = true
    L1_2 = A0_2.units_widget
    L1_2.visible = false
    L1_2 = tonumber
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.getUserString
    L4_2 = "OriginWidth"
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L3_2 = A0_2
    L2_2 = A0_2.resize_root
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    return
  end
  L1_2 = A0_2.units_widget
  L1_2.visible = true
  L1_2 = 40
  L2_2 = A0_2.units
  L2_2 = #L2_2
  L3_2 = L2_2 * L1_2
  L4_2 = A0_2.units_widget
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2
  L7_2 = A0_2.units_widget
  L7_2 = L7_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.resize_root
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.units_widget
  L5_2 = L4_2
  L4_2 = L4_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = L5_1.setup_units_panel
  L5_2 = {}
  L6_2 = A0_2.units_widget
  L5_2.container = L6_2
  L6_2 = A0_2.units
  L5_2.units = L6_2
  L5_2.hero_layout = "ui/actions/hero_event/my_hero.layout"
  L5_2.pet_layout = "ui/actions/hero_event/my_pet.layout"
  
  function L6_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_unit
    L2_3 = ...
    L0_3(L1_3, L2_3)
  end
  
  L5_2.setup_item = L6_2
  L6_2 = L2_2 - 1
  L5_2.multy = L6_2
  L5_2.space = 0
  L4_2(L5_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.width
  L4_2 = L4_2 - L3_2
  L4_2 = L4_2 * 0.5
  L5_2 = A0_2.units_widget
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L4_2
  L8_2 = A0_2.units_widget
  L8_2 = L8_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
end

L7_1.fill = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L5_1.fill_layout
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L2_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.unit_type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.pet
  L5_2 = L5_2 == L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "hp_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "mp_progress"
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 then
    L8_2 = A2_2.is_dead
    if L8_2 then
      L6_2.progressPosition = 0
    else
      L8_2 = A2_2.hp_percent
      L6_2.progressPosition = L8_2
    end
    L8_2 = not L5_2
    L6_2.visible = L8_2
  end
  if L7_2 then
    L8_2 = A2_2.is_dead
    if L8_2 then
      L7_2.progressPosition = 0
    else
      L8_2 = A2_2.mp_percent
      L7_2.progressPosition = L8_2
    end
    L8_2 = not L5_2
    L7_2.visible = L8_2
  end
  L8_2 = A2_2.is_dead
  if L8_2 then
    L8_2 = "#555555"
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "hero_cell"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.enabled = false
    L11_2 = L9_2
    L10_2 = L9_2.findSkinWidget
    L12_2 = "hero_icon"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L9_2
    L11_2 = L9_2.findSkinWidget
    L13_2 = "died"
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L12_2 = L9_2
      L11_2 = L9_2.findWidget
      L13_2 = "died"
      L11_2 = L11_2(L12_2, L13_2)
    end
    if L11_2 then
      L11_2.visible = true
    end
    L13_2 = L9_2
    L12_2 = L9_2.findSkinWidget
    L14_2 = "hero_frame"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.colour = L8_2
    L13_2 = shaders
    L13_2 = L13_2.grayscaled
    L10_2.shader = L13_2
    L10_2.colour = L8_2
  end
  L9_2 = A1_2
  L8_2 = A1_2.eventMouseButtonClick
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_popup
    L3_3 = A0_3
    L4_3 = L2_1.get_unit_name
    L5_3 = A2_2.id
    L4_3, L5_3 = L4_3(L5_3)
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L8_2(L9_2, L10_2)
end

L7_1.setup_unit = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._parent
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.show_popup = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = A1_2
  L5_2 = A0_2.root
  L5_2 = L5_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L2_2 = A0_2._parent
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "team_panel_cont"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.width
  L4_2 = A0_2.root
  L4_2 = L4_2.width
  L3_2 = L3_2 - L4_2
  L3_2 = L3_2 * 0.5
  L4_2 = A0_2.root
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2
  L7_2 = A0_2.root
  L7_2 = L7_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
end

L7_1.resize_root = L8_1
return L7_1
