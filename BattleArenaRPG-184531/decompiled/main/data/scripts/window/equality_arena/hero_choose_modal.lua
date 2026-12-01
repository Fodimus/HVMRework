local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.equality_arena.hero_choose_delegate"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "eq_arena_hero_choose"

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "eq_arena"
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/hero_choose/window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/middle_panel.layout"
  L3_2 = {}
  L3_2.layout = "ui/equality_arena/choose_wnd_rules_bnt.layout"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.layout_subitems = L1_2
  A0_2._time = 0
  A0_2.auto_battle = false
  L1_2 = {}
  A0_2.season_heroes = L1_2
  L1_2 = L3_1.pvp_arena_leagues
  L1_2 = L1_2.by_id_sorted
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  L2_2 = L2_2.id
  A0_2.max_league = L2_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  A0_2.season_heroes = L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.equality_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.eq_arena_leagues
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  A0_2.league_def = L2_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2["eq_arena.hero_choose.info"]
  L6_2 = A0_2.league_def
  L6_2 = L6_2.max_h_level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_arena_attack
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_next_btn_enabled
  L5_2 = 0 < L2_2
  L3_2(L4_2, L5_2)
end

L10_1.check_attacks = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L10_1.setup_window_type = L11_1

function L11_1(A0_2, ...)
  local L1_2
end

L10_1.fill_enemies = L11_1

function L11_1(A0_2, A1_2)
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
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "next"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.stateSelected = L2_2
end

L10_1.set_next_btn_enabled = L11_1

function L11_1(A0_2, A1_2)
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

L10_1.show_lock_battle_popup = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  A0_2.heroes = L2_2
  L2_2 = {}
  A0_2.season_heroes = L2_2
  L2_2 = {}
  A0_2.heroes_not_available = L2_2
  L2_2 = L2_1.instance
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = L3_1.units
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L3_1
      L11_2 = L10_2
      L10_2 = L10_2.is_hero_disabled
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L11_2 = L7_2
        L10_2 = L7_2.dump
        L10_2 = L10_2(L11_2)
        L11_2 = L2_2.equality_arena
        L12_2 = L11_2
        L11_2 = L11_2.path_unit_proto
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        L11_2 = L4_1.unit_type
        L11_2 = L11_2.hero
        L10_2.type = L11_2
        L11_2 = L9_2.position
        L10_2.position = L11_2
        L11_2 = L9_2.role
        L10_2.role = L11_2
        L10_2.def = L9_2
        L12_2 = A0_2
        L11_2 = A0_2.get_hero_gs
        L13_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.gs = L11_2
        L11_2 = L10_2.gs
        L10_2.power = L11_2
        L11_2 = L2_2.equality_arena
        L12_2 = L11_2
        L11_2 = L11_2.get_hero_max_gs_lv
        L13_2 = L10_2.id
        L14_2 = A0_2.league_def
        L14_2 = L14_2.max_h_level
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L10_2.max_gs = L11_2
        L11_2 = L10_2.is_season
        if L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.season_heroes
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        else
          L11_2 = L10_2.is_locked
          if L11_2 then
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = A0_2.heroes_not_available
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
          else
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = A0_2.heroes
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
          end
        end
      end
    end
  end
  L3_2 = L2_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.add_season_heroes
  L5_2 = A0_2.season_heroes
  L3_2(L4_2, L5_2)
end

L10_1.create_available_heroes = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  A0_2.pets = L2_2
  L2_2 = {}
  A0_2.pets_not_available = L2_2
  L2_2 = L2_1.instance
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = L3_1.units
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L3_1
      L11_2 = L10_2
      L10_2 = L10_2.is_hero_disabled
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L11_2 = L7_2
        L10_2 = L7_2.dump
        L10_2 = L10_2(L11_2)
        L11_2 = L2_2.equality_arena
        L12_2 = L11_2
        L11_2 = L11_2.path_unit_proto
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        L11_2 = L4_1.unit_type
        L11_2 = L11_2.pet
        L10_2.type = L11_2
        L10_2.def = L9_2
        L12_2 = A0_2
        L11_2 = A0_2.get_hero_gs
        L13_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.gs = L11_2
        L11_2 = L10_2.gs
        L10_2.power = L11_2
        L11_2 = L2_2.equality_arena
        L12_2 = L11_2
        L11_2 = L11_2.get_pet_max_gs_lv
        L13_2 = L10_2.id
        L14_2 = A0_2.league_def
        L14_2 = L14_2.max_h_level
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L10_2.max_gs = L11_2
        L11_2 = L10_2.is_locked
        if L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.pets_not_available
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        else
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.pets
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
end

L10_1.create_available_pets = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_locked
  return L2_2
end

L10_1.is_hero_locked = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.is_locked
  if L3_2 then
    L3_2 = ""
    L4_2 = A2_2.is_season
    if L4_2 then
      L4_2 = TRSTR
      L3_2 = L4_2["eq_arena.lock_season_hero.popup"]
    else
      L4_2 = A2_2.is_legend_locked
      if L4_2 then
        L4_2 = L0_1.format
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["eq_arena.lock_legend_text"]
        L7_2 = TRSTR
        L7_2 = L7_2["eq_arena.legend_league"]
        L5_2.league_name = L7_2
        L5_2[1] = L6_2
        L4_2 = L4_2(L5_2)
        L3_2 = L4_2
      else
        L4_2 = L0_1.format
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["eq_arena.lock_hero_text"]
        L7_2 = A0_2.league_def
        L7_2 = L7_2.max_h_arena
        if not L7_2 then
          L7_2 = A0_2.max_league
        end
        L5_2.level = L7_2
        L5_2[1] = L6_2
        L4_2 = L4_2(L5_2)
        L3_2 = L4_2
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.show_notification_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.check_hero_list_popup = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_locked
  if not L3_2 then
    L3_2 = L10_1.baseclass
    L3_2 = L3_2.on_hero_list_click
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L10_1.on_hero_list_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.is_locked
  if L3_2 then
    L3_2 = ""
    L4_2 = data
    L4_2 = L4_2.is_season
    if L4_2 then
      L4_2 = TRSTR
      L3_2 = L4_2["eq_arena.lock_season_hero.popup"]
    else
      L4_2 = L0_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["eq_arena.lock_separator_text"]
      L7_2 = A0_2.league_def
      L7_2 = L7_2.max_h_arena
      if not L7_2 then
        L7_2 = A0_2.max_league
      end
      L5_2.level = L7_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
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

L10_1.try_select_hero = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L8_2 = A2_2.type
  L9_2 = L4_1.unit_type
  L9_2 = L9_2.mercenary
  L8_2 = L8_2 == L9_2
  L7_2.is_mercenary = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.fill_hero = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = next
  L2_2 = A0_2.heroes
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = next
    L2_2 = A0_2.heroes_not_available
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = next
      L2_2 = A0_2.season_heroes
      L1_2 = L1_2(L2_2)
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
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = next
  L3_2 = A0_2.heroes_list
  L2_2 = L2_2(L3_2)
  L2_2 = next
  L3_2 = A0_2.heroes_list_not_available
  L2_2 = L2_2(L3_2)
  L2_2 = next
  L3_2 = A0_2.heroes_list_season
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2 and L2_2
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["team.no_hero_in_team"]
  L1_2.caption = L2_2
  L1_2 = L6_1
  L2_2 = L1_2
  L1_2 = L1_2.fill_heroes
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2._items_list = L1_2
  L1_2 = A0_2.hero_delegate
  if L1_2 then
    L1_2 = A0_2.hero_delegate
    L2_2 = A0_2._items_list
    L1_2.items = L2_2
    L1_2 = A0_2.container
    L2_2 = L1_2
    L1_2 = L1_2.updateData
    L1_2(L2_2)
    return
  end
  L1_2 = {}
  L2_2 = A0_2._items_list
  L1_2.items = L2_2
  L2_2 = next
  L3_2 = A0_2._items_list
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.container
    L2_2.delegate = L1_2
    A0_2.hero_delegate = L1_2
  end
end

L10_1.fill_heroes = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["eq_arena.season_separator_text"]
  return L1_2
end

L10_1.get_season_separator_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["eq_arena.separator_text"]
  return L1_2
end

L10_1.get_separator_text = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["eq_arena.lock_separator_text"]
  L4_2 = A0_2.league_def
  L4_2 = L4_2.max_h_arena
  if not L4_2 then
    L4_2 = A0_2.max_league
  end
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L10_1.get_lock_separator_text = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["eq_arena.pet_lock_separator_text"]
  L4_2 = A0_2.league_def
  L4_2 = L4_2.max_h_arena
  if not L4_2 then
    L4_2 = A0_2.max_league
  end
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L10_1.get_pet_loked_text = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.get_saved_squad
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_season_heroes
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.units
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.get_level
    L10_2 = A0_2.league_def
    L10_2 = L10_2.max_h_arena
    if not L10_2 then
      L10_2 = A0_2.max_league
    end
    if not (L9_2 > L10_2) then
      L9_2 = L7_1.is_premium
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        goto lbl_42
      end
      L9_2 = A0_2.league_def
      L9_2 = L9_2.legend_avail
      if L9_2 then
        goto lbl_42
      end
    end
    L9_2 = L0_1.is_element_in_table
    L10_2 = L2_2
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L9_2 = {}
      return L9_2
    end
    ::lbl_42::
  end
  return L1_2
end

L10_1.get_saved_squad = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.def
  L2_2 = L2_2.unit_type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L2_1.instance
    L2_2 = L2_2.equality_arena
    L3_2 = L2_2
    L2_2 = L2_2.get_pet_gs
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  else
    L2_2 = L2_1.instance
    L2_2 = L2_2.equality_arena
    L3_2 = L2_2
    L2_2 = L2_2.get_hero_gs
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
end

L10_1.get_hero_gs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L10_1.baseclass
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
      L7_2 = L4_1.unit_type
      L7_2 = L7_2.hero
      if L6_2 == L7_2 then
        L6_2 = A0_2.heroes_by_id
        L7_2 = L5_2.id
        L6_2[L7_2] = L5_2
      end
    end
  end
end

L10_1.fill_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.check_attacks
  L2_2(L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2.equality_arena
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
    L3_2 = A0_2.chosen_heroes
    L3_2 = #L3_2
    if L3_2 < 5 then
      L3_2 = L9_1.show
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2["team.you_can_add_more_heroes"]
      L4_2.text = L5_2
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2.TO_BATTLE
      L5_2.text = L6_2
      
      function L6_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.do_next
        L0_3(L1_3)
      end
      
      L5_2.on = L6_2
      L4_2.ok = L5_2
      L5_2 = {}
      L5_2.red = true
      L4_2.cancel = L5_2
      L3_2 = L3_2(L4_2)
      A0_2._mb = L3_2
      return
    end
    L4_2 = A0_2
    L3_2 = A0_2.do_next
    L3_2(L4_2)
  else
    L3_2 = L2_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_arena_attack
    L6_2 = L2_2
    L5_2 = L2_2.server_time
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    if L3_2 < 1 then
      L4_2 = L8_1.add_arena_attack
      L4_2()
    else
      L4_2 = A0_2.chosen_heroes
      L4_2 = #L4_2
      if L4_2 < 5 then
        L5_2 = A0_2
        L4_2 = A0_2.show_notification_popup
        L6_2 = A1_2
        L7_2 = TRSTR
        L7_2 = L7_2["hero_choose.need_one_hero"]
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

L10_1.on_next_MouseButtonClick = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_attacks
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "window.equality_arena.league_info_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = {}
  L5_2.league = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.show
  L4_2(L5_2)
end

L10_1.on_info_btn_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1.baseclass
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
    L2_2 = L2_1.instance
    L3_2 = L2_2.equality_arena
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

L10_1.update = L11_1
return L10_1
