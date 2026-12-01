local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.hero_equip_class"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.relic_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.hero_info.hero_base_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.pet_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.titan_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.rune_utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.hero"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L8_1
L16_1 = L16_1(L17_1)
L16_1.name = "hire_hero_modal"

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L16_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/mercenary/hero_window.layout"
  L4_2 = A0_2.layout_subitems
  L4_2 = L4_2[1]
  L4_2.layout = "ui/hero_info/common_window_opened.layout"
  L4_2 = A0_2.layout_subitems
  L4_2 = L4_2[2]
  L4_2.layout = "ui/hero_info/common_opend_hero.layout"
  A0_2.heroes_list = A1_2
  if A3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.select_hero
    L6_2 = A3_2
    L4_2(L5_2, L6_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.select_hero
    L6_2 = assert
    L7_2 = L0_1.ifind
    L8_2 = A0_2.heroes_list
    
    function L9_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.id
      L2_3 = A2_2
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.hero_index = A1_2
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L3_2 = assert
  L4_2 = A0_2.heroes_list
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  A0_2.hero_def = L2_2
end

L16_1.select_hero = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.build_equipment_hexes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  A0_2.equip_slots = L1_2
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "equip_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.setProperty
    L8_2 = "PressedScale"
    L9_2 = "-1"
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A0_2.equip_slots
    L7_2 = {}
    L7_2.widget = L5_2
    
    function L8_2()
      local L0_3, L1_3
    end
    
    L7_2.on_press = L8_2
    L6_2[L4_2] = L7_2
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonPressed
    
    function L8_2()
      local L0_3, L1_3
      L0_3 = A0_2.equip_slots
      L1_3 = L4_2
      L0_3 = L0_3[L1_3]
      L1_3 = L0_3
      L0_3 = L0_3.on_press
      L0_3(L1_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.updateChilds
  L1_2(L2_2)
end

L16_1.build_equipment_hexes = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = assert
  L2_2 = A0_2.heroes_list
  L3_2 = A0_2.hero_index
  L2_2 = L2_2[L3_2]
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.max_gs
  L3_2 = L1_2.level
  L4_2 = L1_2.downgraded
  if not L4_2 then
    L4_2 = L1_2.owner
    if L4_2 then
      L4_2 = L1_2.owner
      L4_2 = L4_2.level
      L3_2 = L4_2 or L3_2
      if not L4_2 then
        L4_2 = L1_2.owner
        L3_2 = L4_2.team_level
      end
      if not L3_2 then
        L3_2 = L1_2.level
      end
    end
  end
  if not L2_2 then
    L4_2 = require
    L5_2 = "model.hero"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2.get_ideal
    L5_2 = L1_2.id
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = require
    L6_2 = "model.battle.hero"
    L5_2 = L5_2(L6_2)
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L2_2 = L5_2.gs
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_hero_bg
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_stars"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = require
  L6_2 = "window.hero_info.hero_modal"
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.fill_stars
  L8_2 = L4_2
  L9_2 = L1_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L16_1.baseclass
  L6_2 = L6_2._fill_data
  L7_2 = A0_2
  L8_2 = L1_2
  L9_2 = L2_2
  L10_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L1_2.owner
  if L6_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "hero_owner"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.mercenary_owner_format"]
    L10_2 = L1_2.owner
    L10_2 = L10_2.name
    L8_2.owner = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "hero_owner"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.caption = ""
  end
  L7_2 = A0_2
  L6_2 = A0_2.hero_check_all_tags
  L6_2 = L6_2(L7_2)
  L7_2 = L14_1.setup_tags_panel
  L8_2 = L6_2
  L9_2 = nil
  L10_2 = true
  L7_2(L8_2, L9_2, L10_2)
end

L16_1.fill_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.equip_slots
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.widget
  L5_2 = nil
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.equip
  L6_2 = L6_2[A1_2]
  if not L6_2 then
    L6_2 = {}
    L6_2.id = 0
    L6_2.level = 0
  end
  L7_2 = L6_2.id
  if L7_2 ~= 0 then
    L5_2 = L6_2.id
  else
    L7_2 = "equip"
    L8_2 = A1_2
    L9_2 = "_id"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = A2_2[L7_2]
  end
  L7_2 = A0_2
  L8_2 = L6_2.id
  L8_2 = L8_2 == L5_2
  if L5_2 and L5_2 ~= 0 then
    L9_2 = L1_1.items
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L5_2]
    L10_2 = {}
    L10_2.id = L5_2
    L10_2.def = L9_2
    if L8_2 then
      L11_2 = L6_2.level
      L10_2.level = L11_2
      L11_2 = L2_1.getEquipMaxLevel
      L12_2 = L5_2
      L11_2 = L11_2(L12_2)
      L10_2.max_level = L11_2
    end
    L11_2 = L5_1.fill_layout
    L12_2 = L4_2
    L13_2 = L10_2
    L14_2 = not L8_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = 26
    L12_2 = 7
    L14_2 = L4_2
    L13_2 = L4_2.findSkinWidget
    L15_2 = "item_stars"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = MyGUI
    L14_2 = L14_2.IntPoint
    L15_2 = L12_2
    L16_2 = L11_2
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.position = L14_2
    
    function L13_2(A0_3, ...)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = L7_2
      L2_3 = L1_3
      L1_3 = L1_3.show_baloon_popup
      L3_3 = L4_2
      L4_3 = L3_1.get_item_full_descr
      L5_3 = L5_2
      L4_3, L5_3 = L4_3(L5_3)
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L3_2.on_press = L13_2
  else
  end
end

L16_1.fill_equip_slot = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.skill_popup
  L5_2 = L4_2
  L4_2 = L4_2.hide
  L4_2(L5_2)
  L4_2 = A0_2.item_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L16_1.show_baloon_popup = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.hide
  L3_2(L4_2)
  L3_2 = L16_1.baseclass
  L3_2 = L3_2.show_skill_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_skill_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_window_prev_pressed
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_window_prev_pressed = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_window_next_pressed
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_window_next_pressed = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = "ui/mercenary/skill_item.layout"
  return L1_2
end

L16_1.get_item_layout = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = "ui/mercenary/skin_item.layout"
  return L1_2
end

L16_1.get_skin_item_layout = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 100
  L2_2 = L1_1.hero_levels
  L2_2 = L2_2.by_level
  L3_2 = A0_2.hero_data
  L3_2 = L3_2.level
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.exp
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.exp
  L5_2 = L3_2 <= L4_2
  L6_2 = L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  return L6_2, L7_2, L8_2
end

L16_1.is_max_exp = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = assert
  L2_2 = A0_2.heroes_list
  L3_2 = A0_2.hero_index
  L2_2 = L2_2[L3_2]
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.relics_chain
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L1_2.relics_slots
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "relic_place"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.visible
  if not L5_2 then
    return
  end
  L5_2 = A0_2.equip_widget
  if not L5_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/hero_info/relic_slot_hero.layout"
    L8_2 = ""
    L9_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    A0_2.equip_widget = L5_2
    L5_2 = A0_2.equip_widget
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "plus"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.equip_widget
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "general_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.equip_widget
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "socket_panel"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L5_2
    L7_2 = L5_2.eventMouseButtonClick
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_relic_click
      L4_3 = A0_3
      L3_3 = A0_3.findWidget
      L5_3 = "item_cell"
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = 0
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L7_2(L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "slot_1"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonClick
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_relic_click
      L4_3 = A0_3
      L3_3 = A0_3.findWidget
      L5_3 = "item_cell"
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = 1
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L7_2(L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "slot_2"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonClick
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_relic_click
      L4_3 = A0_3
      L3_3 = A0_3.findWidget
      L5_3 = "item_cell"
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = 2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L7_2(L8_2, L9_2)
  end
  L5_2 = A0_2.hero_data
  if not L5_2 then
    return
  end
  L5_2 = A0_2.equip_widget
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "general_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.equip_widget
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "socket_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_relic_slot
  L9_2 = A0_2.equip_widget
  L10_2 = L2_2
  L11_2 = L3_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L16_1.fill_unique_equipment = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L7_2 - 1
    L9_2 = L0_1.ifind
    L10_2 = A2_2
    
    function L11_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.slot
      L2_3 = L8_2
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if L10_2 then
      if L8_2 == 0 then
        L12_2 = A1_2
        L11_2 = A1_2.findWidget
        L13_2 = "general_panel"
        L11_2 = L11_2(L12_2, L13_2)
        L13_2 = L11_2
        L12_2 = L11_2.findWidget
        L14_2 = "item_cell"
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L6_1.fill_layout
        L14_2 = L12_2
        L15_2 = {}
        L16_2 = L10_2.id
        L15_2.id = L16_2
        L16_2 = L10_2.tag
        L15_2.tag = L16_2
        L13_2(L14_2, L15_2)
      else
        L12_2 = A1_2
        L11_2 = A1_2.findWidget
        L13_2 = "socket_panel"
        L11_2 = L11_2(L12_2, L13_2)
        L13_2 = L11_2
        L12_2 = L11_2.findWidget
        L14_2 = "slot_"
        L15_2 = L8_2
        L14_2 = L14_2 .. L15_2
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L14_2 = L12_2
          L13_2 = L12_2.findWidget
          L15_2 = "item_cell"
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = A3_2[L8_2]
          if not L14_2 then
            L14_2 = {}
          end
          L15_2 = L6_1.fill_socket_slot_relic
          L16_2 = L13_2
          L17_2 = {}
          L18_2 = L10_2.id
          L17_2.id = L18_2
          L18_2 = L10_2.tag
          L17_2.tag = L18_2
          L18_2 = L14_2.quality
          L17_2.quality = L18_2
          L15_2(L16_2, L17_2)
        end
      end
    elseif L8_2 == 0 then
      L12_2 = A1_2
      L11_2 = A1_2.findWidget
      L13_2 = "general_panel"
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L11_2
      L12_2 = L11_2.findWidget
      L14_2 = "item_cell"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L6_1.empty_slot
      L14_2 = L12_2
      L13_2(L14_2)
    else
      L12_2 = A1_2
      L11_2 = A1_2.findWidget
      L13_2 = "socket_panel"
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L11_2
      L12_2 = L11_2.findWidget
      L14_2 = "slot_"
      L15_2 = L8_2
      L14_2 = L14_2 .. L15_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L14_2 = L12_2
        L13_2 = L12_2.findWidget
        L15_2 = "item_cell"
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = A3_2[L8_2]
        if not L14_2 then
          L14_2 = {}
        end
        L15_2 = L6_1.empty_socket_slot
        L16_2 = L13_2
        L17_2 = {}
        L18_2 = L14_2.quality
        L18_2 = not L18_2
        L18_2 = not L18_2
        L17_2.unlocked = L18_2
        L18_2 = L14_2.quality
        L17_2.quality = L18_2
        L15_2(L16_2, L17_2)
      end
    end
  end
end

L16_1.fill_relic_slot = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = assert
  L4_2 = A0_2.heroes_list
  L5_2 = A0_2.hero_index
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.relics_chain
  if not L4_2 then
    return
  end
  L5_2 = L0_1.ifind
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.slot
    L2_3 = A2_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L6_2 and A1_2 then
    L7_2 = L3_1.get_relic_name
    L8_2 = L6_2.id
    L7_2 = L7_2(L8_2)
    L8_2 = "\n"
    L9_2 = L3_1.get_relic_descr
    L10_2 = L6_2.id
    L11_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L8_2 = A0_2.item_popup
    L9_2 = L8_2
    L8_2 = L8_2.show_on_widget
    L10_2 = A1_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L16_1.on_relic_click = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L16_1.baseclass
  L4_2 = L4_2.skin_list_update_widget
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_active_skin
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "tick"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.id
  L6_2 = A2_2.def
  L6_2 = L4_2 == L6_2 or L4_2 == 0 and L6_2
  L5_2.visible = L6_2
end

L16_1.skin_list_update_widget = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = 0
  L2_2 = A0_2.hero_data
  if L2_2 then
    L2_2 = A0_2.hero_data
    L2_2 = L2_2.active_skin
    if L2_2 then
      L2_2 = A0_2.hero_data
      L1_2 = L2_2.active_skin
    end
  end
  return L1_2
end

L16_1.get_active_skin = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = tonumber
  L4_2 = A1_2
  L3_2 = A1_2.getUserString
  L5_2 = "OriginHeight"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = A1_2.width
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.size = L3_2
  A1_2.visible = true
  L3_2 = A0_2.hero_data
  L3_2 = L3_2.pet_id
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "choose_pet"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "active_pet"
  L5_2 = L5_2(L6_2, L7_2)
  if L3_2 and L3_2 ~= 0 then
    L4_2.visible = false
    L5_2.visible = true
    L7_2 = L5_2
    L6_2 = L5_2.findWidget
    L8_2 = "pet_setup"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L7_2 = L5_2
    L6_2 = L5_2.findWidget
    L8_2 = "pet_cell"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L10_1.fill_reward
    L8_2 = L6_2
    L9_2 = L3_2
    L7_2(L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.findSkinWidget
    L9_2 = "level_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  else
    A1_2.visible = false
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = A1_2.width
    L8_2 = 0
    L6_2 = L6_2(L7_2, L8_2)
    A1_2.size = L6_2
  end
end

L16_1.fill_pet_info = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L2_2 = tonumber
  L4_2 = A1_2
  L3_2 = A1_2.getUserString
  L5_2 = "OriginHeight"
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = A1_2.width
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.size = L3_2
  A1_2.visible = true
  L3_2 = L13_1.parse_titan_connection
  L4_2 = A0_2.hero_data
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "choose_titan"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "active_titan"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "empty_titan"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 3
  L8_2 = 51
  L9_2 = 49
  L10_2 = 0
  L11_2 = 20
  L12_2 = L3_2[1]
  if L12_2 then
    L13_2 = L5_2
    L12_2 = L5_2.destroyAllChilds
    L12_2(L13_2)
    L6_2.visible = false
    L4_2.visible = false
    L5_2.visible = true
    L12_2 = 4
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.createWidget
      L2_3 = "Widget"
      L3_3 = "PanelEmpty"
      L4_3 = MyGUI
      L4_3 = L4_3.IntCoord
      L5_3 = 0
      L6_3 = L10_2
      L7_3 = L5_2.width
      L8_3 = L9_2
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
      L5_3 = MyGUI
      L5_3 = L5_3.Align
      L5_3 = L5_3()
      L6_3 = ""
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      L0_3.inheritsPick = true
      L1_3 = L10_2
      L2_3 = L9_2
      L1_3 = L1_3 + L2_3
      L2_3 = L12_2
      L1_3 = L1_3 + L2_3
      L10_2 = L1_3
      return L0_3
    end
    
    L14_2 = L13_2
    L14_2 = L14_2()
    L15_2 = {}
    L16_2 = ipairs
    L17_2 = L3_2
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      if L19_2 > L7_2 then
        L21_2 = L19_2 - 1
        L21_2 = L21_2 % L7_2
        if L21_2 == 0 then
          L21_2 = L14_1.center_widgets_in_container_h
          L22_2 = L14_2
          L23_2 = L15_2
          L24_2 = L12_2
          L21_2(L22_2, L23_2, L24_2)
          L21_2 = L13_2
          L21_2 = L21_2()
          L14_2 = L21_2
          L21_2 = {}
          L15_2 = L21_2
        end
      end
      L22_2 = L14_2
      L21_2 = L14_2.createWidget
      L23_2 = "Widget"
      L24_2 = "nx_titan_cell_with_level_49"
      L25_2 = MyGUI
      L25_2 = L25_2.IntCoord
      L26_2 = 0
      L27_2 = 0
      L28_2 = L8_2
      L29_2 = L9_2
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
      L26_2 = MyGUI
      L26_2 = L26_2.Align
      L26_2 = L26_2()
      L27_2 = ""
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
      L21_2.inheritsPick = false
      L23_2 = L21_2
      L22_2 = L21_2.eventMouseButtonClick
      
      function L24_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_active_titan_click
        L3_3 = A0_3
        L4_3 = L20_2
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L22_2(L23_2, L24_2)
      L22_2 = L11_1.fill_reward
      L23_2 = L21_2
      L24_2 = L20_2.titan_id
      L22_2(L23_2, L24_2)
      L23_2 = L21_2
      L22_2 = L21_2.findSkinWidget
      L24_2 = "hero_stars"
      L22_2 = L22_2(L23_2, L24_2)
      L22_2.visible = false
      L23_2 = L21_2
      L22_2 = L21_2.findSkinWidget
      L24_2 = "level_icon"
      L22_2 = L22_2(L23_2, L24_2)
      L22_2.visible = false
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L15_2
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
    end
    L16_2 = L14_1.center_widgets_in_container_h
    L17_2 = L14_2
    L18_2 = L15_2
    L19_2 = L12_2
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = {}
    L17_2 = A1_2.width
    L18_2 = L10_2 + L11_2
    L18_2 = L18_2 - L12_2
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    A1_2.size = L16_2
    L16_2 = {}
    L17_2 = L5_2.width
    L18_2 = L10_2 - L12_2
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L5_2.size = L16_2
  else
    L12_2 = {}
    L13_2 = A1_2.width
    L15_2 = A1_2
    L14_2 = A1_2.getUserString
    L16_2 = "OriginHeight"
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L14_2(L15_2, L16_2)
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L12_2[3] = L15_2
    L12_2[4] = L16_2
    L12_2[5] = L17_2
    L12_2[6] = L18_2
    L12_2[7] = L19_2
    L12_2[8] = L20_2
    L12_2[9] = L21_2
    L12_2[10] = L22_2
    L12_2[11] = L23_2
    L12_2[12] = L24_2
    L12_2[13] = L25_2
    L12_2[14] = L26_2
    L12_2[15] = L27_2
    L12_2[16] = L28_2
    L12_2[17] = L29_2
    A1_2.size = L12_2
    L12_2 = {}
    L13_2 = L5_2.width
    L15_2 = L5_2
    L14_2 = L5_2.getUserString
    L16_2 = "OriginHeight"
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L14_2(L15_2, L16_2)
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L12_2[3] = L15_2
    L12_2[4] = L16_2
    L12_2[5] = L17_2
    L12_2[6] = L18_2
    L12_2[7] = L19_2
    L12_2[8] = L20_2
    L12_2[9] = L21_2
    L12_2[10] = L22_2
    L12_2[11] = L23_2
    L12_2[12] = L24_2
    L12_2[13] = L25_2
    L12_2[14] = L26_2
    L12_2[15] = L27_2
    L12_2[16] = L28_2
    L12_2[17] = L29_2
    L5_2.size = L12_2
    L4_2.visible = false
    L5_2.visible = false
    L6_2.visible = true
  end
end

L16_1.fill_titan_info = L17_1

function L17_1(A0_2, A1_2)
end

L16_1.on_choose_titan_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
end

L16_1.on_titan_setup_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = A2_2.titan_id
  L4_2 = L1_1.skill_slots
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    return
  end
  L5_2 = require
  L6_2 = "window.titans.info.skill_class_obj"
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.groups
  L7_2 = ipairs
  L8_2 = L6_2.by_skill_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.skill
    L13_2 = L12_2.active_type
    L14_2 = L9_1.skill_active_type
    L14_2 = L14_2.connection
    if L13_2 == L14_2 then
      L13_2 = A0_2.skill_popup
      if L13_2 then
        L13_2 = {}
        L13_2.def = L12_2
        L13_2.group_def = L11_2
        L14_2 = A2_2.titan_connection_lv
        L13_2.level = L14_2
        L14_2 = L5_2.create_skill_stat
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        L15_2 = TRSTR
        L16_2 = "skill."
        L17_2 = L12_2.id
        L18_2 = ".descr"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L15_2 = L15_2[L16_2]
        if L14_2 ~= "" then
          L16_2 = L15_2
          L17_2 = [[


]]
          L18_2 = L14_2
          L15_2 = L16_2 .. L17_2 .. L18_2
        end
        L16_2 = A0_2.skill_popup
        L17_2 = L16_2
        L16_2 = L16_2.show_on_widget
        L18_2 = A1_2
        L19_2 = {}
        L20_2 = TRSTR
        L21_2 = "skill."
        L22_2 = L12_2.id
        L23_2 = ".name"
        L21_2 = L21_2 .. L22_2 .. L23_2
        L20_2 = L20_2[L21_2]
        L19_2.name = L20_2
        L19_2.description = L15_2
        L16_2(L17_2, L18_2, L19_2)
      end
    end
  end
end

L16_1.on_active_titan_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.fill_potential_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A1_2.visible = false
end

L16_1.fill_potential_info = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.fill_paragon_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "do_paragon"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L16_1.fill_paragon_info = L17_1

function L17_1(A0_2, A1_2)
end

L16_1.on_choose_pet_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
end

L16_1.on_pet_setup_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.pet_id
  L3_2 = L1_1.skill_slots
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = require
  L5_2 = "window.pets.pet_skill_class_obj"
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.groups
  L6_2 = ipairs
  L7_2 = L5_2.by_skill_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.skill
    L12_2 = L11_2.active_type
    L13_2 = L9_1.skill_active_type
    L13_2 = L13_2.connection
    if L12_2 == L13_2 then
      L12_2 = A0_2.skill_popup
      if L12_2 then
        L12_2 = {}
        L12_2.def = L11_2
        L12_2.group_def = L10_2
        L13_2 = tonumber
        L14_2 = A0_2.hero_data
        L14_2 = L14_2.pet_connection_lv
        L13_2 = L13_2(L14_2)
        if not L13_2 then
          L13_2 = 0
        end
        L12_2.level = L13_2
        L13_2 = L4_2.create_skill_stat
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L14_2 = TRSTR
        L15_2 = "skill."
        L16_2 = L11_2.id
        L17_2 = ".descr"
        L15_2 = L15_2 .. L16_2 .. L17_2
        L14_2 = L14_2[L15_2]
        if L13_2 ~= "" then
          L15_2 = L14_2
          L16_2 = [[


]]
          L17_2 = L13_2
          L14_2 = L15_2 .. L16_2 .. L17_2
        end
        L15_2 = A0_2.skill_popup
        L16_2 = L15_2
        L15_2 = L15_2.show_on_widget
        L18_2 = A1_2
        L17_2 = A1_2.findWidget
        L19_2 = "pet_cell"
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = {}
        L19_2 = TRSTR
        L20_2 = "skill."
        L21_2 = L11_2.id
        L22_2 = ".name"
        L20_2 = L20_2 .. L21_2 .. L22_2
        L19_2 = L19_2[L20_2]
        L18_2.name = L19_2
        L18_2.description = L14_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

L16_1.on_active_pet_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L12_1.parse_hero_rune
  L4_2 = A1_2.hero_data
  L4_2 = L4_2.runes
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.slot_def
  L4_2 = L4_2.slot_id
  L4_2 = L3_2[L4_2]
  if L4_2 then
    L5_2 = A0_2.item_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A2_2
    L8_2 = TRSTR
    L9_2 = "rune."
    L10_2 = L4_2.def
    L10_2 = L10_2.group_id
    L11_2 = ".name"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
  end
end

L16_1.on_rune_slot_click = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.open_paragon_wnd = L17_1

function L17_1(A0_2)
  local L1_2
end

L16_1.open_potential_wnd = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    if L6_2 == "doctor" then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = L1_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  return L1_2
end

L16_1.hero_check_all_tags = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_skin
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L2_2 = L1_1
    L3_2 = L2_2
    L2_2 = L2_2.find_default_skin
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.id
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L2_2.bg_name
  if not L3_2 then
    L3_2 = "gothic"
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bg_gradient"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "client_bg_left_top"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.isTypeOf
    L7_2 = "BattleBackgroundWidget"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = "gamedata/art/back_heroes/hero_bg_"
      L6_2 = L3_2
      L7_2 = ".jpg"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L7_2 = L4_2
      L6_2 = L4_2.setBackgroundImage
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = L4_2.width
      L10_2 = L10_2 * 3
      L10_2 = 1280 - L10_2
      L10_2 = L10_2 * 0.5
      L11_2 = L4_2.height
      L11_2 = L11_2 * 3
      L11_2 = 720 - L11_2
      L11_2 = L11_2 * 0.5
      L12_2 = L4_2.width
      L12_2 = L12_2 * 3
      L13_2 = L4_2.height
      L13_2 = L13_2 * 3
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L9_2[3] = L12_2
      L9_2[4] = L13_2
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L4_2.visible = true
    else
      L4_2.visible = false
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_stand"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L15_1.is_premium
    L5_2 = A0_2.hero_def
    L5_2 = L5_2.id
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "hero_stand"
    L5_2 = L5_2(L6_2, L7_2)
    if L4_2 then
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/common/heroes_stands/hero_stand_leg.nxi"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        goto lbl_88
      end
    end
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetDelayedImage
    L8_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L9_2 = L3_2
    L10_2 = ".nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    ::lbl_88::
    L5_2.image = L6_2
  end
end

L16_1.set_hero_bg = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L16_1.baseclass
  L4_2 = L4_2.skill_list_update_widget
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A2_2.is_resonance
  if L4_2 then
    return
  end
  L4_2 = L3_1.rank_to_color
  L5_2 = A2_2.group_def
  L5_2 = L5_2.unlock
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.colour = L4_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "lock"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.unlocked
  if L6_2 then
    L5_2.visible = false
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "item_bg"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.colour = "#ffffff"
  else
    L5_2.visible = true
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "item_bg"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.colour = "#b0aeae"
    return
  end
end

L16_1.skill_list_update_widget = L17_1
return L16_1
