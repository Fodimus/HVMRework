local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.units_controller"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.hero_layout = "ui/hero_cell/small.layout"
L9_1.pet_layout = "ui/pets/small.layout"

function L10_1(A0_2, A1_2, A2_2)
  A0_2.window = A1_2
  A0_2.idx = A2_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.load_layout = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["islands.heroes_slot"]
  L5_2 = A0_2.idx
  L3_2.idx = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L9_1.fill_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.get_team_power
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L8_1.calc_my_squad_max_gs
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L9_1.calc_power = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
      L3_2.visible = true
      if L4_2 then
        L4_2.visible = false
      end
      L5_2 = L4_1.sort_hero_list
      L6_2 = A1_2
      L5_2(L6_2)
      L5_2 = L8_1.setup_units_panel
      L6_2 = {}
      L6_2.container = L2_2
      L6_2.units = A1_2
      L7_2 = {}
      L7_2.mirror = true
      L6_2.flags = L7_2
      L7_2 = A0_2.hero_layout
      L6_2.hero_layout = L7_2
      L7_2 = A0_2.pet_layout
      L6_2.pet_layout = L7_2
      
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
      L5_2 = A0_2.calc_power
      L7_2 = A1_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "power"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_1.int_to_string
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = L5_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L7_2.caption = L8_2
      L7_2 = L6_1.setup_power_percent
      L8_2 = {}
      L8_2.gs = L5_2
      L8_2.max_gs = L6_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_percent"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.label = L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_progress"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.progress_w = L9_2
      L7_2(L8_2)
      L8_2 = A0_2
      L7_2 = A0_2.set_not_empty
      L7_2(L8_2)
  end
  else
    L3_2.visible = false
    if L4_2 then
      L4_2.visible = true
    end
    L6_2 = A0_2
    L5_2 = A0_2.clear
    L5_2(L6_2)
  end
end

L9_1.fill = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L8_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L9_1.setup_hero = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.set_not_empty = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.clear = L10_1
return L9_1
