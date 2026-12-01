local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L5_1.hero_layout = "ui/hero_cell/small.layout"

function L6_1(A0_2, A1_2)
  local L2_2
  A0_2.window = A1_2
  A0_2.layout = "ui/pets/defenders_slot.layout"
  L2_2 = A1_2._task_def
  A0_2._task_def = L2_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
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
  L3_2 = A0_2
  L2_2 = A0_2.fill_layout
  L2_2(L3_2)
end

L5_1.load_layout = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = "#5cc6ff"
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["assignment.requests.descr"]
  L6_2 = L1_2
  L7_2 = L4_1.pets_settings
  L7_2 = L7_2.task_heroes_count
  L8_2 = "#ffffff"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.heroes = L6_2
  L6_2 = L1_2
  L7_2 = A0_2._task_def
  L7_2 = L7_2.power
  L8_2 = "%"
  L9_2 = "#ffffff"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L4_2.power = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L5_1.fill_layout = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_empty"
  L4_2 = L4_2(L5_2, L6_2)
  if A1_2 then
    L5_2 = next
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = TRSTR
      L5_2 = L5_2["assignment.requests.descr_2"]
      L3_2.caption = L5_2
      if L4_2 then
        L4_2.visible = false
      end
      L5_2 = L2_1.sort_hero_list
      L6_2 = A1_2
      L5_2(L6_2)
      L5_2 = L3_1.setup_units_panel
      L6_2 = {}
      L6_2.container = L2_2
      L6_2.units = A1_2
      L7_2 = {}
      L7_2.mirror = true
      L6_2.flags = L7_2
      L7_2 = A0_2.hero_layout
      L6_2.layout = L7_2
      
      function L7_2(...)
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_hero
        L2_3 = ...
        L0_3(L1_3, L2_3)
      end
      
      L6_2.setup_item = L7_2
      L5_2(L6_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_not_empty
      L5_2(L6_2)
  end
  else
    if L4_2 then
      L4_2.visible = true
    end
    L6_2 = A0_2
    L5_2 = A0_2.clear
    L5_2(L6_2)
  end
end

L5_1.fill = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L3_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L5_1.setup_hero = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.set_not_empty = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.clear = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_setup_defenders_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.on_setup_MouseButtonClick = L6_1
return L5_1
