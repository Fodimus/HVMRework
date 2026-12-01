local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.config"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = L6_1.gui_mechanics_lv_show
L8_1 = L8_1.view_power_level

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell1"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "cell2"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.heroes
  L6_2 = L6_2[1]
  if L6_2 then
    L4_2.visible = true
    L7_2 = A0_2
    L6_2 = A0_2.fill_hero
    L8_2 = L4_2
    L9_2 = A0_2.heroes
    L9_2 = L9_2[1]
    L6_2(L7_2, L8_2, L9_2)
  else
    L4_2.visible = false
  end
  L6_2 = A0_2.heroes
  L6_2 = L6_2[2]
  if L6_2 then
    L5_2.visible = true
    L7_2 = A0_2
    L6_2 = A0_2.fill_hero
    L8_2 = L5_2
    L9_2 = A0_2.heroes
    L9_2 = L9_2[2]
    L6_2(L7_2, L8_2, L9_2)
  else
    L5_2.visible = false
  end
end

L7_1.updateWidget = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "cell1"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell2"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3._on_unit_cell_item_click1
    L3_3 = A0_3.parent
    L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.eventMouseButtonClick
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3._on_unit_cell_item_click2
    L3_3 = A0_3.parent
    L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
end

L7_1.createWidget = L9_1

function L9_1(A0_2, A1_2, A2_2)
end

L7_1.on_hero_cell_click = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_hero_cell_click
  L4_2 = A1_2
  L5_2 = A0_2.heroes
  L5_2 = L5_2[1]
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_cell1_click = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_hero_cell_click
  L4_2 = A1_2
  L5_2 = A0_2.heroes
  L5_2 = L5_2[2]
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_cell2_click = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L4_1.evolve_levels
  L3_2 = L3_2.by_id
  L4_2 = A2_2.stars
  L4_2 = L4_2 + 1
  L3_2 = L3_2[L4_2]
  L5_2 = A1_2
  L4_2 = A1_2.findSkinWidget
  L6_2 = "progress_bar"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findSkinWidget
  L7_2 = "progress_bar_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findSkinWidget
  L8_2 = "progress_bar_lable"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.get_sphere_image
  L8_2 = A2_2.id
  L7_2 = L7_2(L8_2)
  L8_2 = images
  L8_2 = L8_2.icons
  L8_2 = L8_2.loot
  L8_2 = L8_2[L7_2]
  L5_2.image = L8_2
  L4_2.visible = true
  L5_2.visible = true
  if not L3_2 then
    L4_2.progressRange = 1
    L4_2.progressPosition = 1
    L8_2 = TRSTR
    L8_2 = L8_2["inventory.MAXIMUM"]
    L6_2.caption = L8_2
  else
    L8_2 = L1_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_hero_stones
    L10_2 = A2_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A2_2
    L9_2 = A2_2.get_stones_for_evolve
    L9_2 = L9_2(L10_2)
    L4_2.progressRange = L9_2
    L10_2 = math
    L10_2 = L10_2.min
    L11_2 = L8_2
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L4_2.progressPosition = L10_2
    L10_2 = L2_1.int_to_string
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = "/"
    L12_2 = L2_1.int_to_string
    L13_2 = L9_2
    L12_2 = L12_2(L13_2)
    L10_2 = L10_2 .. L11_2 .. L12_2
    L6_2.caption = L10_2
  end
end

L7_1.update_stones = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "cell1"
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L7_1.get_hero1_layout = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "cell2"
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L7_1.get_hero2_layout = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L5_1.get_hero_name
  L4_2 = A2_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.gs
  if L4_2 then
    L4_2 = L1_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.team
    L4_2 = L4_2.level
    if L4_2 then
      L5_2 = L8_1
      if L4_2 >= L5_2 then
        L5_2 = A2_2.max_gs
        if not L5_2 then
          L5_2 = L1_1.instance
          L5_2 = L5_2.available
          L6_2 = L5_2
          L5_2 = L5_2.get_hero_max_gs
          L7_2 = A2_2.id
          L5_2 = L5_2(L6_2, L7_2)
          A2_2.max_gs = L5_2
        end
        L5_2 = L3_2
        L6_2 = " "
        L7_2 = L3_1.get_power_percent_label
        L8_2 = A2_2
        L7_2 = L7_2(L8_2)
        L3_2 = L5_2 .. L6_2 .. L7_2
      end
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.findSkinWidget
  L6_2 = "hero_name"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
end

L7_1.fill_hero = L9_1
return L7_1
