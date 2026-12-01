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
L6_1 = "model.battle.titan"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.titan_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.titans.pve.hero_choose_modal"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "titans.titan_choose"
L10_1 = L8_1.on_resurrect_btn_click
L9_1.on_resurrect_btn_click = L10_1
L10_1 = 52

function L11_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = pairs
    L3_3 = A1_3.element
    if not L3_3 then
      L3_3 = {}
    end
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = A0_2
      if L6_3 == L7_3 then
        L7_3 = true
        return L7_3
      end
    end
    L2_3 = false
    return L2_3
  end
  
  return L1_2
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "titans_pve_titans"
  L4_2 = nil
  L1_2(L2_2, L3_2, L4_2)
  A0_2.layout = "ui/hero_choose/paragon_window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/titans_middle_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  L1_2 = {}
  L2_2 = "all"
  L3_2 = "time"
  L4_2 = "void"
  L5_2 = "destiny"
  L6_2 = "shadow"
  L7_2 = "sun"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = L7_1.get_filter_tabs
  L3_2 = L1_2
  L4_2 = L11_1
  L5_2 = "element"
  L6_2 = "filter_element_"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tag_tabs = L2_2
  L2_2 = A0_2.tag_tabs
  L2_2 = L2_2.filter_element_all
  A0_2.active_tag_filter = L2_2
  A0_2.is_resurrect_available = true
end

L9_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_pve
  L4_2 = L2_2
  L3_2 = L2_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.titans_settings
  L4_2 = L4_2.titan_min_level
  L5_2 = L4_2[L3_2]
  if not L5_2 then
    L5_2 = #L4_2
    L5_2 = L4_2[L5_2]
  end
  A0_2.unit_min_level = L5_2
  L5_2 = L9_1.baseclass
  L5_2 = L5_2.on_show
  L6_2 = A0_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = ...
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L5_2 = ipairs
  L6_2 = L2_1.titans_elements
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "goto_filter_element_"
    L13_2 = L9_2.name
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "icon"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = application
      L12_2 = L12_2.resources
      L13_2 = L12_2
      L12_2 = L12_2.GetDelayedImage
      L14_2 = "gamedata/art/titans/elements/"
      L15_2 = L9_2.name
      L16_2 = ".nxi"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.image = L12_2
    end
  end
end

L9_1.on_show = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_heroes
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["team.no_titans_in_team"]
  L1_2.caption = L2_2
  L1_2 = A0_2.heroes
  L1_2 = L1_2[1]
  if not L1_2 then
    L1_2 = A0_2.heroes_not_available
    L1_2 = L1_2[1]
    if not L1_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "empty_message"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "empty_message"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = TRSTR
      L2_2 = L2_2["titans_pve.no_titans"]
      L1_2.caption = L2_2
  end
  else
    L1_2 = A0_2.heroes_list
    if L1_2 then
      L1_2 = A0_2.heroes_list_not_available
      if L1_2 then
        L1_2 = A0_2.root
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "empty_message"
        L1_2 = L1_2(L2_2, L3_2)
        L2_2 = A0_2.heroes_list
        L2_2 = L2_2[1]
        L2_2 = A0_2.heroes_list_not_available
        L2_2 = L2_2[1]
        L2_2 = not L2_2 and L2_2
        L1_2.visible = L2_2
      end
    end
  end
end

L9_1.fill_heroes = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/titan_cell_choose.layout"
  return L1_2
end

L9_1.get_hero_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_enemy_cell.layout"
  return L1_2
end

L9_1.get_opponent_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/titan_cell.layout"
  return L1_2
end

L9_1.get_delegate_layout = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L9_1.get_delegate_size = L12_1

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

L9_1.is_hero_locked = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2._has_dead = nil
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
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
        L13_2 = L13_2.titan
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L13_2 = L5_1
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L13_2 = L13_2.gs
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L12_2.def = L11_2
        L13_2 = L1_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_titan_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L13_2 = L3_2.is_titan_available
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

L9_1.fill_heroes_enemies = L12_1

function L12_1(A0_2)
  local L1_2
end

L9_1.create_available_pets = L12_1

function L12_1(A0_2)
  local L1_2
end

L9_1.get_filter_data = L12_1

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

L9_1.setup_window_type = L12_1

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
    L8_2 = L8_2["titans_pve.min_titan_level_format"]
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
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.check_hero_list_popup = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = A1_2.is_defend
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
end

L9_1.on_hero_list_click = L12_1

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

L9_1.try_select_hero = L12_1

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
  L4_2 = L6_1.fill_layout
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
    L4_2 = L6_1.set_dead_visible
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
      L4_2 = L6_1.set_dead_visible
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
      L4_2 = L6_1.set_dead_visible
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

L9_1.fill_hero = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L9_1.set_next_btn_enabled = L12_1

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

L9_1.show_lock_battle_popup = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L9_1.show_tabs_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["titans_pve.min_titan_level_format"]
  L4_2 = A0_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_separator_text = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L9_1.pets_enabled = L12_1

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

L9_1.get_resurrect_panel_text = L12_1
return L9_1
