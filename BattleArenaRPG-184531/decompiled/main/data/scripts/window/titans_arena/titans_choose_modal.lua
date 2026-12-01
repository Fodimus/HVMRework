local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.titan"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.titan_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.titans.pve.titans_choose_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.titans_arena.titans_choose_delegate"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L7_1
L11_1 = L11_1(L12_1)
L11_1.name = "titans_arena_hero_choose"
L12_1 = 52

function L13_1(A0_2)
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

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "titans_arena"
  L4_2 = nil
  L1_2(L2_2, L3_2, L4_2)
  A0_2.layout = "ui/hero_choose/window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/titans_middle_panel.layout"
  L3_2 = {}
  L3_2.layout = "ui/equality_arena/choose_wnd_rules_bnt.layout"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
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
  L2_2 = L6_1.get_filter_tabs
  L3_2 = L1_2
  L4_2 = L13_1
  L5_2 = "element"
  L6_2 = "filter_element_"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tag_tabs = L2_2
  L2_2 = A0_2.tag_tabs
  L2_2 = L2_2.filter_element_all
  A0_2.active_tag_filter = L2_2
  A0_2._time = 0
  A0_2.auto_battle = false
  L2_2 = {}
  A0_2.season_heroes = L2_2
end

L11_1._init = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.season_heroes = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.titans_arena_leagues
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  A0_2.league_def = L2_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_attacks
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "info_title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["titans_arena.hero_choose.info"]
  L6_2 = A0_2.league_def
  L6_2 = L6_2.max_h_level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = ipairs
  L3_2 = L1_1.titans_elements
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "goto_filter_element_"
    L10_2 = L6_2.name
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.findWidget
      L10_2 = "icon"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = application
      L9_2 = L9_2.resources
      L10_2 = L9_2
      L9_2 = L9_2.GetDelayedImage
      L11_2 = "gamedata/art/titans/elements/"
      L12_2 = L6_2.name
      L13_2 = ".nxi"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.image = L9_2
    end
  end
end

L11_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_titans_arena_attack
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_next_btn_enabled
  L5_2 = 0 < L2_2
  L3_2(L4_2, L5_2)
end

L11_1.check_attacks = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.heroes
  L1_2 = L1_2[1]
  if not L1_2 then
    L1_2 = A0_2.heroes_not_available
    L1_2 = L1_2[1]
    if not L1_2 then
      L1_2 = A0_2.season_heroes
      L1_2 = L1_2[1]
      if not L1_2 then
        return
      end
    end
  end
  L1_2 = A0_2.container
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "hero_choose_heroes"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.container = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_filtered_list
  L3_2 = A0_2.heroes
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.heroes_list = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_filtered_list
  L3_2 = A0_2.heroes_not_available
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.heroes_list_not_available = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_filtered_list
  L3_2 = A0_2.season_heroes
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.heroes_list_season = L1_2
  L1_2 = nil
  L2_2 = A0_2.heroes_list
  L2_2 = L2_2[1]
  if not L2_2 then
    L2_2 = A0_2.heroes_list_not_available
    L2_2 = L2_2[1]
    if not L2_2 then
      L1_2 = true
      L2_2 = ipairs
      L3_2 = A0_2.heroes_list_season
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.is_locked
        if not L7_2 then
          L1_2 = nil
          break
        end
      end
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["team.no_titans_in_team"]
  L2_2.caption = L3_2
  L2_2 = A0_2._no_units
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "empty_message"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "empty_message"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["titans_pve.no_titans"]
    L2_2.caption = L3_2
  else
    L2_2 = A0_2.heroes_list
    if L2_2 then
      L2_2 = A0_2.heroes_list_not_available
      if L2_2 then
        L2_2 = A0_2.root
        L3_2 = L2_2
        L2_2 = L2_2.findWidget
        L4_2 = "empty_message"
        L2_2 = L2_2(L3_2, L4_2)
        L2_2.visible = L1_2
      end
    end
  end
  L2_2 = L8_1
  L3_2 = L2_2
  L2_2 = L2_2.fill_heroes
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._items_list = L2_2
  L2_2 = A0_2.hero_delegate
  if L2_2 then
    L2_2 = A0_2.hero_delegate
    L3_2 = A0_2._items_list
    L2_2.items = L3_2
    L2_2 = A0_2.container
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
    return
  end
  L2_2 = {}
  L3_2 = A0_2._items_list
  L2_2.items = L3_2
  L3_2 = next
  L4_2 = A0_2._items_list
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.container
    L3_2.delegate = L2_2
    A0_2.hero_delegate = L2_2
  end
end

L11_1.fill_heroes = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["titans_arena_pack.name"]
  return L1_2
end

L11_1.get_season_separator_text = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["titans_arena.separator_text"]
  return L1_2
end

L11_1.get_separator_text = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["eq_arena.lock_separator_text"]
  return L1_2
end

L11_1.get_lock_separator_text = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["eq_arena.lock_separator_text"]
  return L1_2
end

L11_1.get_pet_loked_text = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/titan_cell_choose.layout"
  return L1_2
end

L11_1.get_hero_layout = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/titan_cell.layout"
  return L1_2
end

L11_1.get_delegate_layout = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L11_1.get_delegate_size = L14_1

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_locked
  return L2_2
end

L11_1.is_hero_locked = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = 0
  L4_2 = {}
  A0_2.heroes = L4_2
  L4_2 = {}
  A0_2.season_heroes = L4_2
  L4_2 = {}
  A0_2.heroes_not_available = L4_2
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L1_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L1_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L3_2 = L3_2 + 1
        L12_2 = L8_2
        L11_2 = L8_2.dump
        L11_2 = L11_2(L12_2)
        L12_2 = L1_2.titans_arena
        L13_2 = L12_2
        L12_2 = L12_2.path_unit_proto
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
        L12_2 = L2_1.unit_type
        L12_2 = L12_2.titan
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L12_2 = L4_1
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L12_2 = L12_2.gs
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L11_2.def = L10_2
        L12_2 = L1_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_titan_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L11_2.is_season
        if L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.season_heroes
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = L11_2.is_locked
          if L12_2 then
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = A0_2.heroes_not_available
            L14_2 = L11_2
            L12_2(L13_2, L14_2)
          else
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = A0_2.heroes
            L14_2 = L11_2
            L12_2(L13_2, L14_2)
          end
        end
      end
    end
  end
  L4_2 = L1_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.add_season_units
  L6_2 = A0_2.season_heroes
  L4_2(L5_2, L6_2)
  L4_2 = L3_2 == 0
  A0_2._no_units = L4_2
end

L11_1.fill_heroes_enemies = L14_1

function L14_1(A0_2)
  local L1_2
end

L11_1.create_available_pets = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L11_1.setup_window_type = L14_1

function L14_1(A0_2, ...)
  local L1_2
end

L11_1.fill_enemies = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.is_locked
  if L3_2 then
    L3_2 = ""
    L4_2 = A2_2.is_season
    if L4_2 then
      L4_2 = TRSTR
      L3_2 = L4_2["titans_arena.lock_season_hero.popup"]
    end
    L5_2 = A0_2
    L4_2 = A0_2.show_notification_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.check_hero_list_popup = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_locked
  if not L3_2 then
    L3_2 = L11_1.baseclass
    L3_2 = L3_2.on_hero_list_click
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L11_1.on_hero_list_click = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.is_locked
  if L3_2 then
    L3_2 = ""
    L4_2 = A1_2.is_season
    if L4_2 then
      L4_2 = TRSTR
      L3_2 = L4_2["titans_arena.lock_season_hero.popup"]
    else
      L4_2 = TRSTR
      L3_2 = L4_2["eq_arena.lock_separator_text"]
    end
    L5_2 = A0_2
    L4_2 = A0_2.show_notification_popup
    L6_2 = A2_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = true
  return L3_2
end

L11_1.try_select_hero = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.is_locked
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
  L7_2.disabled = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L11_1.fill_hero = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "next"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.stateSelected = L2_2
end

L11_1.set_next_btn_enabled = L14_1

function L14_1(A0_2, A1_2)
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

L11_1.show_lock_battle_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.is_hero_locked
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L1_2 = L1_2 + 1
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2.season_heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.is_hero_locked
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L1_2 = L1_2 + 1
    end
  end
  return L1_2
end

L11_1.count_alive = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L11_1.pets_enabled = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_attacks
  L1_2(L2_2)
end

L11_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.season_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    if L6_2 then
      L6_2 = L5_2.type
      L7_2 = L2_1.unit_type
      L7_2 = L7_2.titan
      if L6_2 == L7_2 then
        L6_2 = A0_2.heroes_by_id
        L7_2 = L5_2.id
        L6_2[L7_2] = L5_2
      end
    end
  end
end

L11_1.fill_data = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "window.titans_arena.rules_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L11_1.on_info_btn_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L3_2 = L2_2.titans_arena
    L4_2 = L3_2
    L3_2 = L3_2.action_is_active
    L6_2 = L2_2
    L5_2 = L2_2.server_time
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if not L3_2 then
      A0_2.accepted = nil
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L11_1.update = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.check_attacks
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    A0_2.accepted = nil
    return
  end
  L3_2 = A1_2.stateSelected
  if L3_2 then
    L3_2 = math
    L3_2 = L3_2.min
    L5_2 = A0_2
    L4_2 = A0_2.get_available_units
    L4_2 = L4_2(L5_2)
    L5_2 = 5
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.chosen_heroes
    L4_2 = #L4_2
    if L3_2 > L4_2 then
      L4_2 = L10_1.show
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["team.you_can_add_more_titans"]
      L5_2.text = L6_2
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2.TO_BATTLE
      L6_2.text = L7_2
      
      function L7_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.do_next
        L0_3(L1_3)
      end
      
      L6_2.on = L7_2
      L5_2.ok = L6_2
      L6_2 = {}
      L6_2.red = true
      L5_2.cancel = L6_2
      L4_2 = L4_2(L5_2)
      A0_2._mb = L4_2
      return
    end
    L5_2 = A0_2
    L4_2 = A0_2.do_next
    L4_2(L5_2)
  else
    L3_2 = L2_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_titans_arena_attack
    L6_2 = L2_2
    L5_2 = L2_2.server_time
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    if L3_2 < 1 then
      L4_2 = L9_1.add_titans_arena_attack
      L4_2()
    else
      L4_2 = A0_2.chosen_heroes
      L4_2 = #L4_2
      if L4_2 < 5 then
        L5_2 = A0_2
        L4_2 = A0_2.show_notification_popup
        L6_2 = A1_2
        L7_2 = TRSTR
        L7_2 = L7_2["hero_choose.need_one_titan"]
        L4_2(L5_2, L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.show_lock_battle_popup
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L11_1.on_next_MouseButtonClick = L14_1
return L11_1
