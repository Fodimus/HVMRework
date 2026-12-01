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
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "titans.hero_choose"
L11_1 = 52

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "titans_pve"
  L4_2 = nil
  L1_2(L2_2, L3_2, L4_2)
  A0_2.layout = "ui/hero_choose/paragon_window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/middle_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  A0_2.is_resurrect_available = true
end

L10_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_pve
  L4_2 = L2_2
  L3_2 = L2_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.titans_settings
  L4_2 = L4_2.unit_min_level
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = L2_1.titans_settings
    L4_2 = L4_2.unit_min_level
    L5_2 = L2_1.titans_settings
    L5_2 = L5_2.unit_min_level
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
  end
  A0_2.unit_min_level = L4_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.on_show
  L5_2 = A0_2
  L6_2 = ...
  L4_2(L5_2, L6_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_cell.layout"
  return L1_2
end

L10_1.get_hero_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_enemy_cell.layout"
  return L1_2
end

L10_1.get_opponent_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L11_1
  return L1_2
end

L10_1.get_delegate_size = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  if not L2_2 then
    L2_2 = A1_2.is_defend
    if not L2_2 then
      L2_2 = A1_2.is_locked
    end
  end
  return L2_2
end

L10_1.is_hero_locked = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2._has_dead = nil
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = L1_2.model
  L3_2 = L3_2.titans_pve
  L5_2 = L3_2
  L4_2 = L3_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  A0_2.heroes = L5_2
  L5_2 = {}
  A0_2.heroes_not_available = L5_2
  L5_2 = pairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = L2_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L2_1
      L13_2 = L12_2
      L12_2 = L12_2.is_hero_disabled
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = L1_2.model
        L12_2 = L12_2.titans_pve_heroes
        L12_2 = L12_2[L8_2]
        L13_2 = L12_2
        L12_2 = L12_2.dump
        L15_2 = L1_2
        L14_2 = L1_2.server_time
        L14_2, L15_2 = L14_2(L15_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L13_2 = L3_1.unit_type
        L13_2 = L13_2.hero
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L13_2 = L6_1
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L13_2 = L13_2.gs
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L12_2.def = L11_2
        L13_2 = L1_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_hero_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L13_2 = L3_2.is_hero_available
        L14_2 = L9_2
        L15_2 = L4_2
        L13_2 = L13_2(L14_2, L15_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
        L13_2 = L12_2.is_locked
        if not L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.heroes
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.heroes_not_available
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
        L13_2 = L12_2.is_dead
        if not L13_2 then
          L13_2 = L12_2.is_defend
          if not L13_2 then
            goto lbl_90
          end
        end
        L13_2 = A0_2.is_resurrect_available
        if L13_2 then
          L13_2 = true
        end
        A0_2._has_dead = L13_2
      end
    end
    ::lbl_90::
  end
end

L10_1.fill_heroes_enemies = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  A0_2.pets = L1_2
  L1_2 = {}
  A0_2.pets_not_available = L1_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.pets
  L3_2 = L1_2.model
  L3_2 = L3_2.titans_pve
  L5_2 = L3_2
  L4_2 = L3_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = L2_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L2_1
      L13_2 = L12_2
      L12_2 = L12_2.is_hero_disabled
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = L1_2.model
        L12_2 = L12_2.titans_pve_heroes
        L12_2 = L12_2[L8_2]
        L13_2 = L12_2
        L12_2 = L12_2.dump
        L15_2 = L1_2
        L14_2 = L1_2.server_time
        L14_2, L15_2 = L14_2(L15_2)
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L13_2 = L3_1.unit_type
        L13_2 = L13_2.pet
        L12_2.type = L13_2
        L12_2.def = L11_2
        L14_2 = A0_2
        L13_2 = A0_2.get_hero_gs
        L15_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L13_2 = L1_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_pet_max_gs
        L15_2 = L12_2.id
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L13_2 = L3_2.is_hero_available
        L14_2 = L9_2
        L15_2 = L4_2
        L13_2 = L13_2(L14_2, L15_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
        L13_2 = L12_2.is_locked
        if not L13_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.pets
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.pets_not_available
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
end

L10_1.fill_pets = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.get_filter_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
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
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L10_1.setup_window_type = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.is_locked
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["spaceport.min_hero_level_format"]
    L9_2 = A0_2.unit_min_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return
  else
    L3_2 = A2_2.is_dead
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["paragon.dead"]
      L3_2(L4_2, L5_2, L6_2)
      return
    else
      L3_2 = A2_2.is_defend
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.show_notification_popup
        L5_2 = A1_2
        L6_2 = TRSTR
        L6_2 = L6_2["paragon.used"]
        L3_2(L4_2, L5_2, L6_2)
        return
      end
    end
  end
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.check_hero_list_popup = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = A1_2.is_defend
      if not L3_2 then
        L3_2 = L10_1.baseclass
        L3_2 = L3_2.on_hero_list_click
        L4_2 = A0_2
        L5_2 = A1_2
        L6_2 = A2_2
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L10_1.on_hero_list_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["paragon.dead"]
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  else
    L3_2 = A1_2.is_defend
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A2_2
      L6_2 = TRSTR
      L6_2 = L6_2["paragon.used"]
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = true
  return L3_2
end

L10_1.try_select_hero = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A2_2.is_dead
  if not L4_2 then
    L4_2 = A2_2.is_defend
    if not L4_2 then
      goto lbl_8
    end
  end
  A3_2 = true
  ::lbl_8::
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
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.is_dead
  if L4_2 then
    L4_2 = L5_1.set_dead_visible
    L5_2 = A1_2
    L6_2 = true
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.findSkinWidget
    L6_2 = "died"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "died"
      L4_2 = L4_2(L5_2, L6_2)
    end
    L5_2 = TRSTR
    L5_2 = L5_2["paragon.dead"]
    L4_2.caption = L5_2
  else
    L4_2 = A2_2.is_defend
    if L4_2 then
      L4_2 = L5_1.set_dead_visible
      L5_2 = A1_2
      L6_2 = true
      L4_2(L5_2, L6_2)
      L5_2 = A1_2
      L4_2 = A1_2.findSkinWidget
      L6_2 = "died"
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.findWidget
        L6_2 = "died"
        L4_2 = L4_2(L5_2, L6_2)
      end
      L5_2 = TRSTR
      L5_2 = L5_2["paragon.used"]
      L4_2.caption = L5_2
    else
      L4_2 = L5_1.set_dead_visible
      L5_2 = A1_2
      L6_2 = false
      L4_2(L5_2, L6_2)
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "arrow"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
    L5_2 = ipairs
    L6_2 = A2_2.def
    L6_2 = L6_2.tags
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2._sp_tags
      if L10_2 then
        L10_2 = A0_2._sp_tags
        L10_2 = L10_2[L9_2]
      end
      if L10_2 then
        L4_2.visible = true
        L11_2 = L10_2.key
        if L11_2 == "negative_tags" then
          L11_2 = images
          L11_2 = L11_2.icons
          L11_2 = L11_2.arrow_down
          if L11_2 then
            goto lbl_94
          end
        end
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.arrow_up_new
        ::lbl_94::
        L4_2.image = L11_2
        L11_2 = L0_1.iif
        L12_2 = A3_2
        L13_2 = "#808080"
        L14_2 = "#ffffff"
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L4_2.colour = L11_2
      end
    end
  end
end

L10_1.fill_hero = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_items.layout"
  return L1_2
end

L10_1.get_delegate_layout = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L10_1.set_next_btn_enabled = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_notification_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["server_is_update.popup"]
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L10_1.show_lock_battle_popup = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "goto_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.eventMouseButtonPressed
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = A2_2
      L2_3 = L1_3
      L1_3 = L1_3.get_current_tab
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3.name
      L2_3 = L7_2
      if L1_3 == L2_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_tabs_popup
        L3_3 = A2_2
        L4_3 = L3_3
        L3_3 = L3_3.get_current_tab
        L3_3 = L3_3(L4_3)
        L3_3 = L3_3.tag
        L4_3 = A0_3
        L5_3 = TRSTR
        L6_3 = "team.hint_category_"
        L7_3 = L7_2
        L6_3 = L6_3 .. L7_3
        L5_3 = L5_3[L6_3]
        L6_3 = A3_2
        L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L10_1.create_tabs_popup = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L10_1.show_tabs_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = A0_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L10_1.get_pet_loked_text = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = A0_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L10_1.get_separator_text = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["paragon.used"]
  return L1_2
end

L10_1.get_pet_defender_text = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["paragon.dead"]
  return L1_2
end

L10_1.get_pet_dead_text = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.is_defend
  if L3_2 then
    L3_2 = L7_1.set_dead_visible
    L4_2 = A1_2
    L5_2 = true
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.findSkinWidget
    L5_2 = "died"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "died"
      L3_2 = L3_2(L4_2, L5_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.get_pet_defender_text
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L3_2 = L7_1.set_dead_visible
    L4_2 = A1_2
    L5_2 = false
    L3_2(L4_2, L5_2)
  end
end

L10_1.set_pet_not_dead = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["units_choose.resurrect"]
  L7_2 = L2_2
  L6_2 = L2_2.get_units_reset_cost
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.cost = L6_2
  L4_2[1] = L5_2
  return L3_2(L4_2)
end

L10_1.get_resurrect_panel_text = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L4_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.titans_pve
  L6_2 = L4_2
  L5_2 = L4_2.get_units_reset_cost
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 > L6_2 then
    L7_2 = L8_1.need_more_gems
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
  else
    L7_2 = L9_1.reset_cooldown
    L8_2 = {}
    L8_2.type = "reset"
    L8_2.category = "titans_pve"
    L7_2 = L7_2(L8_2)
    L9_2 = L2_2
    L8_2 = L2_2.execute
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.spent
      L10_2 = {}
      L11_2 = L3_1.currency
      L11_2 = L11_2._tostring
      L12_2 = L7_2.currency
      L11_2 = L11_2[L12_2]
      L10_2.currency = L11_2
      L11_2 = L7_2.spent_currency
      L10_2.amount = L11_2
      L10_2.mechanics = "titans_pve_revival"
      L11_2 = L2_2.model
      L11_2 = L11_2.user
      L11_2 = L11_2.resources
      L12_2 = L3_1.currency
      L12_2 = L12_2._tostring
      L13_2 = L7_2.currency
      L12_2 = L12_2[L13_2]
      L11_2 = L11_2[L12_2]
      L10_2.value = L11_2
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.update_window_data
      L8_2(L9_2)
    end
  end
end

L10_1.on_resurrect_btn_click = L12_1
return L10_1
