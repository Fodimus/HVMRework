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
L6_1 = "model.battle.battle"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.titan"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.titan_cell"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "clanwar_titans_defenders_choose"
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

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "clanwar_titans"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/islands/islands_select_heroes_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/titans_middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  L2_2 = {}
  L3_2 = "all"
  L4_2 = "time"
  L5_2 = "void"
  L6_2 = "destiny"
  L7_2 = "shadow"
  L8_2 = "sun"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L3_2 = L6_1.get_filter_tabs
  L4_2 = L2_2
  L5_2 = L11_1
  L6_2 = "element"
  L7_2 = "filter_element_"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.tag_tabs = L3_2
  L3_2 = A0_2.tag_tabs
  L3_2 = L3_2.filter_element_all
  A0_2.active_tag_filter = L3_2
  L3_2 = A1_2.slot
  A0_2._slot = L3_2
  A0_2.is_resurrect_available = nil
  A0_2._has_dead = nil
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar
  L3_2 = L3_2.min_titans_count
  L3_2 = L3_2()
  A0_2._min_heroes = L3_2
end

L9_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.clanwar_settings
  L1_2 = L1_2.titan_min_level
  A0_2.unit_min_level = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mercenary"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = ipairs
  L2_2 = L2_1.titans_elements
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "goto_filter_element_"
    L9_2 = L5_2.name
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.findWidget
      L9_2 = "icon"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = application
      L8_2 = L8_2.resources
      L9_2 = L8_2
      L8_2 = L8_2.GetDelayedImage
      L10_2 = "gamedata/art/titans/elements/"
      L11_2 = L5_2.name
      L12_2 = ".nxi"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.image = L8_2
    end
  end
end

L9_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L9_1.get_delegate_size = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = L4_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.get_used_defenders
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._slot
    if L6_2 ~= L8_2 then
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L12_2.id
        L1_2[L13_2] = true
      end
    end
  end
  return L1_2
end

L9_1.get_used_defenders_map = L12_1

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
  L2_2 = A0_2.heroes
  L2_2 = L2_2[1]
  if not L2_2 then
    L2_2 = A0_2.heroes_not_available
    L2_2 = L2_2[1]
    if not L2_2 then
      L1_2.visible = true
      L2_2 = TRSTR
      L2_2 = L2_2["titans_pve.no_titans"]
      L1_2.caption = L2_2
  end
  else
    L2_2 = A0_2.heroes_list
    if L2_2 then
      L2_2 = A0_2.heroes_list_not_available
      if L2_2 then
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = {}
  A0_2.heroes = L3_2
  L3_2 = {}
  A0_2.heroes_not_available = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_used_defenders_map
  L3_2 = L3_2(L4_2)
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
        L12_2 = L8_2
        L11_2 = L8_2.dump
        L11_2 = L11_2(L12_2)
        L12_2 = L3_1.unit_type
        L12_2 = L12_2.titan
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L12_2 = L7_1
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
        L12_2 = L3_2[L9_2]
        L11_2.is_defender = L12_2
        L12_2 = L11_2.level
        L13_2 = A0_2.unit_min_level
        L12_2 = L12_2 < L13_2
        L11_2.is_locked = L12_2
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
end

L9_1.create_available_pets = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L9_1.setup_window_type = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_save_command
  L3_2 = A0_2._slot
  return L1_2(L2_2, L3_2)
end

L9_1.get_saved_squad = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.chosen_heroes = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_saved_squad
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.heroes_by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L8_2 = L7_2.type
      L9_2 = L3_1.unit_type
      L9_2 = L9_2.titan
      if L8_2 == L9_2 then
        L9_2 = A0_2
        L8_2 = A0_2.is_hero_locked
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if not L8_2 then
          L7_2.is_chosen = true
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = A0_2.chosen_heroes
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L2_2 = L5_1.sort_hero_list
  L3_2 = A0_2.chosen_heroes
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L9_1.load_saved_heroes = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_locked
  if L3_2 then
    L3_2 = A1_2.is_defender
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.on_hero_list_click
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  ::lbl_13::
end

L9_1.on_hero_list_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.is_defender
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["bastion.hero_choose.is_defender"]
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
    L8_2 = L8_2["titans_pve.min_titan_level_format"]
    L9_2 = A0_2.unit_min_level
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
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2.is_locked
  if not L4_2 then
    L4_2 = A2_2.is_defender
    if not L4_2 then
      goto lbl_8
    end
  end
  A3_2 = true
  ::lbl_8::
  L4_2 = L8_1.fill_layout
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
  L4_2 = A2_2.is_defend
  if L4_2 then
    L4_2 = L8_1.set_dead_visible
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
    L4_2 = L8_1.set_dead_visible
    L5_2 = A1_2
    L6_2 = false
    L4_2(L5_2, L6_2)
  end
end

L9_1.fill_hero = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    if L6_2 then
      L6_2 = A0_2.heroes_by_id
      L7_2 = L5_2.id
      L6_2[L7_2] = L5_2
    end
  end
  L1_2 = ipairs
  L2_2 = A0_2.heroes_not_available
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    if L6_2 then
      L6_2 = A0_2.heroes_by_id
      L7_2 = L5_2.id
      L6_2[L7_2] = L5_2
    end
  end
end

L9_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2[1]
    if L2_2 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.gs
    L3_3 = A1_3.gs
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.sort_heroes = L12_1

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

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2.chosen_heroes
    L2_2 = #L2_2
    L3_2 = A0_2._min_heroes
    if L2_2 < L3_2 then
      A1_2 = false
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
end

L9_1.set_next_btn_enabled = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.stateSelected
  if L2_2 then
    L3_2 = {}
    L4_2 = ipairs
    L5_2 = A0_2.chosen_heroes
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2.id
      L9_2(L10_2, L11_2)
    end
    A0_2._selected_heroes = L3_2
    L5_2 = A0_2
    L4_2 = A0_2.do_next
    L4_2(L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.lock_battle
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["server_is_update.popup"]
      L7_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["clanwar.titans_choose.need_titan"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L9_1.on_next_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.copy
  L2_2 = A0_2._selected_heroes
  return L1_2(L2_2)
end

L9_1.get_choosed_defenders = L12_1
return L9_1
