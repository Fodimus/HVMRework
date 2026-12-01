local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "dungeon_attack_hero_choose"
L10_1 = 65
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.window = A1_2
  A0_2.widgetType = 3
  A0_2.size = 38
  A0_2.caption = A2_2
  A0_2.descr = A3_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "Widget"
  L5_2 = "nx_common_panel"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 2
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L9_2 = L9_2 - 12
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L10_2 = L10_2 - 2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Left"
  L7_2 = L7_2(L8_2)
  L8_2 = "resurrect_panel"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = MyGUI
  L3_2 = L3_2.Colour
  L4_2 = "#969696"
  L3_2 = L3_2(L4_2)
  L2_2.colour = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.createWidget
  L5_2 = "XButton"
  L6_2 = "nx_common_gold_button"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 200
  L9_2 = 4
  L10_2 = 150
  L11_2 = 30
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2.parse
  L9_2 = "Right"
  L8_2 = L8_2(L9_2)
  L9_2 = MyGUI
  L9_2 = L9_2.WidgetStyle
  L9_2 = L9_2.Overlapped
  L10_2 = "resurrect_btn"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L2_2
  L4_2 = L2_2.createWidget
  L6_2 = "TextWidget"
  L7_2 = "nx_label_h4"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = 6
  L10_2 = 2
  L11_2 = 90
  L12_2 = 30
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L9_2 = L9_2.parse
  L10_2 = "Left"
  L9_2 = L9_2(L10_2)
  L10_2 = ""
  L11_2 = "resurrect_timer"
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L4_2
  L5_2 = L4_2.setProperty
  L7_2 = "TextAlign"
  L8_2 = "Left VCenter"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.caption
  L3_2.caption = L5_2
  L5_2 = A0_2.descr
  L4_2.caption = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_resurrect_btn_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
  return L2_2
end

L11_1.createWidget = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.updateWidget = L12_1
L9_1.resurrect_panel = L11_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "dungeon"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/dungeon_hero_choose_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  A0_2.is_resurrect_available = true
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "dungeon_auto"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.auto_battle = L2_2
  A0_2.hire_disabled = true
end

L9_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L9_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L2_2 = L1_2
  L1_2 = L1_2.get_saved_squad
  return L1_2(L2_2)
end

L9_1.get_saved_squad = L12_1

function L12_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.update = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_cell.layout"
  return L1_2
end

L9_1.get_hero_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_enemy_cell.layout"
  return L1_2
end

L9_1.get_opponent_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L9_1.get_delegate_size = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  return L2_2
end

L9_1.is_hero_locked = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = L1_2.model
  L3_2 = L3_2.dungeon
  L4_2 = {}
  A0_2.heroes = L4_2
  L4_2 = {}
  A0_2.heroes_not_available = L4_2
  A0_2._has_dead = false
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L2_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L11_2 = L1_2.model
        L11_2 = L11_2.dungeon_heroes
        L11_2 = L11_2[L7_2]
        L12_2 = L11_2
        L11_2 = L11_2.dump
        L11_2 = L11_2(L12_2)
        L12_2 = L3_1.unit_type
        L12_2 = L12_2.hero
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L12_2 = L6_1
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L12_2 = L12_2.gs
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L11_2.def = L10_2
        L12_2 = L4_1.instance
        L12_2 = L12_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_hero_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.is_dead
        if L12_2 then
          L12_2 = A0_2.is_resurrect_available
          if L12_2 then
            L12_2 = true
          end
          A0_2._has_dead = L12_2
        end
        L12_2 = L11_2.is_locked
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.heroes
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.heroes_not_available
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
end

L9_1.fill_heroes_enemies = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.dungeon
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L2_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L11_2 = L2_2.model
        L11_2 = L11_2.dungeon_heroes
        L11_2 = L11_2[L7_2]
        L12_2 = L11_2
        L11_2 = L11_2.dump
        L11_2 = L11_2(L12_2)
        L12_2 = L3_1.unit_type
        L12_2 = L12_2.pet
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L12_2 = L2_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_pet_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L11_2.def = L10_2
        L12_2 = L2_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_pet_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.is_dead
        if L12_2 then
          L12_2 = A0_2.is_resurrect_available
          if L12_2 then
            L12_2 = true
          end
          A0_2._has_dead = L12_2
        end
        L12_2 = L11_2.is_locked
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.pets
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.pets_not_available
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
end

L9_1.create_available_pets = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L2_2 = {}
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["spaceport.min_hero_level_format"]
  L6_2 = L2_1.dungeon_settings
  L6_2 = L6_2.min_hero_level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.message = L3_2
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["hire.label_hero_need_level_format"]
  L6_2 = L2_1.dungeon_settings
  L6_2 = L6_2.min_hero_level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.locked_hero_label = L3_2
  L3_2 = L1_2.is_hero_available
  L2_2.available_func = L3_2
  return L2_2
end

L9_1.get_filter_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 80
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "auto_status"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.dungeon_auto
  if L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "auto_block"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "next"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L4_2 = L1_2
    L3_2 = L1_2.findSkinWidget
    L5_2 = "selector"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.auto_battle
    L3_2.visible = L4_2
  else
    A0_2.auto_battle = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "auto_block"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "next"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
  end
  L4_2 = A0_2
  L3_2 = A0_2.resize_tabs
  L3_2(L4_2)
end

L9_1.setup_window_type = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = L9_1.baseclass
      L3_2 = L3_2.on_hero_list_click
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L9_1.on_hero_list_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.is_dead
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.hero_choose.is_dead"]
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.is_locked
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["spaceport.min_hero_level_format"]
    L9_2 = L2_1.dungeon_settings
    L9_2 = L9_2.min_hero_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L9_1.try_select_hero = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2.is_dead
  if L4_2 then
    A3_2 = true
  end
  L4_2 = L5_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A1_2
  end
  L6_2 = A2_2
  L7_2 = {}
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L8_2 = A2_2.is_locked
  end
  L7_2.disabled = L8_2
  L8_2 = A2_2.type
  L9_2 = L3_1.unit_type
  L9_2 = L9_2.mercenary
  L8_2 = L8_2 == L9_2
  L7_2.is_mercenary = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2.is_dead
    if L6_2 then
      L6_2 = L5_1.set_dead_visible
      L7_2 = A1_2
      L8_2 = true
      L6_2(L7_2, L8_2)
      L4_2.progressPosition = 0
      L5_2.progressPosition = 0
    else
      L6_2 = L5_1.set_dead_visible
      L7_2 = A1_2
      L8_2 = false
      L6_2(L7_2, L8_2)
      L6_2 = A2_2.hp_percent
      L4_2.progressPosition = L6_2
      L6_2 = L0_1.iif
      L7_2 = A3_2
      L8_2 = "#808080"
      L9_2 = "#ffffff"
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L4_2.colour = L6_2
      if L5_2 then
        L6_2 = A2_2.mp_percent
        L5_2.progressPosition = L6_2
        L6_2 = L0_1.iif
        L7_2 = A3_2
        L8_2 = "#808080"
        L9_2 = "#ffffff"
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L5_2.colour = L6_2
      end
    end
  end
end

L9_1.fill_hero = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = require
  L3_2 = "window.dungeon.reset_window"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = Sandbox
  L6_2 = L6_2.LuaThread
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L3_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_window_data
      L0_3(L1_3)
      L0_3 = L7_1.current_scene
      if L0_3 then
        L0_3 = L7_1.current_scene
        L0_3 = L0_3.name
        if L0_3 == "DungeonScene" then
          L0_3 = L7_1.current_scene
          L0_3 = L0_3.map
          L1_3 = L0_3
          L0_3 = L0_3.update_command
          L0_3(L1_3)
        end
      end
    end
  end
  
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
end

L9_1.on_resurrect_btn_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.dungeon_settings
  L4_2 = L4_2.min_hero_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_separator_text = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["dungeon.reset_bnt.caption"]
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_resurrect_panel_text = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_items.layout"
  return L1_2
end

L9_1.get_delegate_layout = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "auto_status"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.auto_battle
  L3_2 = not L3_2
  A0_2.auto_battle = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "selector"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.auto_battle
  L3_2.visible = L4_2
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.set_user_profile_data
  L5_2 = "dungeon_auto"
  L6_2 = A0_2.auto_battle
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.on_auto_panel_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_next_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_auto_next_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.set_next_btn_enabled
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "auto_next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
end

L9_1.set_next_btn_enabled = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L8_1.day_start_time
  L4_2 = L2_2 + 86400
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2 - L2_2
  L5_2 = L5_2 - L4_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = TRSTR
  L6_2 = L6_2["dungeon.update_timer"]
  L7_2 = "\n"
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["#{clock_battle_icon}"]
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = "#0FE7FF "
  L10_2 = L8_1.timediff_tostring
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L11_2 = "#FFFFFF"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  return L6_2
end

L9_1.get_resurrect_panel_descr = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.dungeon_settings
  L4_2 = L4_2.min_hero_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_pet_loked_text = L12_1
return L9_1
