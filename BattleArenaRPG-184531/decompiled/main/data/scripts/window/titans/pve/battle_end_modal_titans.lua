local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.units_controller"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.titans.pve.battle_end_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.titan_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.titans.info.hire_modal"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.name = "titans_battle_end_titans"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2.log
  L5_2 = L4_2.heroes
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L1_1.set_full_fields
    L13_2 = L11_2
    L14_2 = A2_2
    L15_2 = {}
    L15_2.reused = true
    L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L6_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "units_block_1"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_1.setup_units
  L9_2 = L7_2
  L10_2 = L6_2
  L11_2 = A3_2
  L12_2 = A2_2.is_opponent
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L5_1.setup_team_heroes = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = 1
  L5_2 = A0_2.log
  L5_2 = L5_2.waves
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.log
    L8_2 = L8_2.waves
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.enemies
    L10_2 = {}
    L11_2 = nil
    L12_2 = ipairs
    L13_2 = L9_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L1_1.set_full_fields
      L18_2 = L16_2
      L19_2 = A2_2
      L20_2 = {}
      L20_2.reused = true
      L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2)
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L10_2
      L21_2 = L17_2
      L19_2(L20_2, L21_2)
    end
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "units_block_"
    L15_2 = L7_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L5_1.setup_units
    L14_2 = L12_2
    L15_2 = L10_2
    L16_2 = A3_2
    L17_2 = A2_2.is_opponent
    L18_2 = L11_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L4_2 = A0_2.log
  L4_2 = L4_2.waves
  L4_2 = #L4_2
  L4_2 = L4_2 + 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "units_block_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
end

L5_1.setup_team_enemies = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L3_1.setup_units_panel
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = A1_2
  L6_2.layout = "ui/battle_end/titan_cell.layout"
  L7_2 = L5_1.setup_unit
  L6_2.setup_item = L7_2
  L7_2 = {}
  L7_2.mirror = A2_2
  L6_2.flags = L7_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L4_1
    L2_3 = A1_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = {}
    L3_3.mute = true
    L1_3(L2_3, L3_3)
  end
  
  L6_2.on_unit_click = L7_2
  L5_2(L6_2)
end

L5_1.setup_units = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.fill_layout
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L3_1.set_dead
    L5_2 = A0_2
    L4_2 = A0_2.findWidget
    L6_2 = "hero_cell"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L5_1.setup_unit = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_next_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.on_close = L6_1
return L5_1
