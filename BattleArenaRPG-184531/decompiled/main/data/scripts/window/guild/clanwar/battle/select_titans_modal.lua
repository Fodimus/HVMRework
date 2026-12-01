local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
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
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.clanwar.battle.perks_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.battle.battle"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "clanwar_titan_choose"
L14_1 = 52

function L15_1(A0_2)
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

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "clanwar_titans"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/clanwar_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/titans_middle_panel.layout"
  L4_2 = {}
  L4_2.name = "perks_btn"
  L4_2.layout = "ui/guild/clanwar/perks_btn.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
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
  L3_2 = L7_1.get_filter_tabs
  L4_2 = L2_2
  L5_2 = L15_1
  L6_2 = "element"
  L7_2 = "filter_element_"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.tag_tabs = L3_2
  L3_2 = A0_2.tag_tabs
  L3_2 = L3_2.filter_element_all
  A0_2.active_tag_filter = L3_2
  L3_2 = A1_2.locked_to
  A0_2._locked_to = L3_2
  L3_2 = A1_2.phase
  A0_2._phase = L3_2
  A0_2._time = 0
  A0_2.is_resurrect_available = false
  A0_2.auto_battle = false
  L3_2 = {}
  A0_2.perks = L3_2
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar
  L3_2 = L3_2.min_titans_count
  L3_2 = L3_2()
  A0_2._min_heroes = L3_2
end

L13_1._init = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L2_2 = L2_1.clanwar_settings
  L2_2 = L2_2.titan_min_level
  A0_2.unit_min_level = L2_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L2_2 = ipairs
  L3_2 = L2_1.titans_elements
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
  L3_2 = A0_2
  L2_2 = A0_2.fill_perks_popup
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "timer_panel"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.timer_panel = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
end

L13_1.on_show = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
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

L13_1.fill_heroes = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/titan_cell_choose.layout"
  return L1_2
end

L13_1.get_hero_layout = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_enemy_cell.layout"
  return L1_2
end

L13_1.get_opponent_layout = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/titan_cell.layout"
  return L1_2
end

L13_1.get_delegate_layout = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L14_1
  return L1_2
end

L13_1.get_delegate_size = L16_1

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  if not L2_2 then
    L2_2 = A1_2.is_defender
  end
  return L2_2
end

L13_1.is_hero_locked = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = {}
  A0_2.heroes = L3_2
  L3_2 = {}
  A0_2.heroes_not_available = L3_2
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = L2_1.units
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = L2_1
      L11_2 = L10_2
      L10_2 = L10_2.is_hero_disabled
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L10_2 = L1_2.model
        L10_2 = L10_2.clanwar_heroes
        L10_2 = L10_2[L6_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L12_2 = A0_2._phase
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L3_1.unit_type
        L11_2 = L11_2.titan
        L10_2.type = L11_2
        L11_2 = L9_2.position
        L10_2.position = L11_2
        L11_2 = L9_2.role
        L10_2.role = L11_2
        L11_2 = L5_1
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2.gs
        L10_2.gs = L11_2
        L11_2 = L10_2.gs
        L10_2.power = L11_2
        L10_2.def = L9_2
        L11_2 = L1_2.available
        L12_2 = L11_2
        L11_2 = L11_2.get_titan_max_gs
        L13_2 = L8_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.max_gs = L11_2
        L11_2 = L10_2.level
        L12_2 = A0_2.unit_min_level
        L11_2 = L11_2 < L12_2
        L10_2.is_locked = L11_2
        L11_2 = L10_2.is_defend
        L11_2 = not L11_2
        L11_2 = not L11_2
        L10_2.is_defender = L11_2
        L11_2 = L10_2.is_locked
        if not L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.heroes
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        else
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.heroes_not_available
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
end

L13_1.fill_heroes_enemies = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.create_available_pets = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.get_filter_data = L16_1

function L16_1(A0_2)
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
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "next"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L13_1.setup_window_type = L16_1

function L16_1(A0_2, A1_2, A2_2)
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
      L6_2 = L6_2["clanwar.hero_choose.is_dead"]
      L3_2(L4_2, L5_2, L6_2)
      return
    else
      L3_2 = A2_2.is_defend
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.show_notification_popup
        L5_2 = A1_2
        L6_2 = TRSTR
        L6_2 = L6_2["clanwar.hero_choose.is_defender"]
        L3_2(L4_2, L5_2, L6_2)
        return
      end
    end
  end
  L3_2 = L13_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.check_hero_list_popup = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = A1_2.is_defend
      if not L3_2 then
        L3_2 = L13_1.baseclass
        L3_2 = L3_2.on_hero_list_click
        L4_2 = A0_2
        L5_2 = A1_2
        L6_2 = A2_2
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L13_1.on_hero_list_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.is_dead
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["clanwar.hero_choose.is_dead"]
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
    L9_2 = A0_2.unit_min_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return
  end
  L3_2 = A1_2.is_defender
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["clanwar.hero_choose.is_defender"]
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L13_1.try_select_hero = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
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
  end
end

L13_1.fill_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = A0_2.chosen_heroes
    L2_2 = #L2_2
    L3_2 = A0_2._min_heroes
    if L2_2 < L3_2 then
      A1_2 = false
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L13_1.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L13_1.set_next_btn_enabled = L16_1

function L16_1(A0_2, A1_2)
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

L13_1.show_lock_battle_popup = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L13_1.show_tabs_popup = L16_1

function L16_1(A0_2)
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

L13_1.get_separator_text = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L13_1.pets_enabled = L16_1

function L16_1(A0_2, A1_2)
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

L13_1.on_next_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_perks"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.perks_popup
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "perks_root"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/guild/clanwar/perks_popup.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L1_2.left
    L5_2 = L5_2 - 4
    L6_2 = L1_2.top
    L7_2 = L3_2.height
    L6_2 = L6_2 - L7_2
    L6_2 = L6_2 + 2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    A0_2.perks_popup = L3_2
  end
  L2_2 = 0
  L3_2 = L3_1.clanwar_max_perks
  L4_2 = ipairs
  L5_2 = A0_2.perks
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.l
    L2_2 = L2_2 + L9_2
  end
  L4_2 = TRSTR
  L4_2 = L4_2["inventory.category.clanwar_perks"]
  L5_2 = " ("
  L6_2 = L2_2
  L7_2 = "/"
  L8_2 = L3_2
  L9_2 = ")"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L1_2.caption = L4_2
  L4_2 = A0_2.perks
  L4_2 = L4_2[1]
  if not L4_2 then
    L4_2 = A0_2.perks_popup
    L4_2.visible = false
  else
    L4_2 = A0_2.perks_popup
    L4_2.visible = true
    L4_2 = A0_2.perks_popup
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "content_base"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = A0_2.perks
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = L4_2
      L11_2 = L4_2.createWidget
      L13_2 = "Widget"
      L14_2 = "nx_clanwar_perk_20"
      L15_2 = MyGUI
      L15_2 = L15_2.IntCoord
      L16_2 = 0
      L17_2 = 0
      L18_2 = 22
      L19_2 = 22
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L16_2 = MyGUI
      L16_2 = L16_2.Align
      L16_2 = L16_2()
      L17_2 = ""
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L12_2 = L10_1.fill_clanwar_perk
      L13_2 = L11_2
      L14_2 = {}
      L15_2 = L10_2.id
      L14_2.id = L15_2
      L15_2 = L10_2.l
      L14_2.amount = L15_2
      L15_2 = {}
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L11_2
      L12_2 = L11_2.findSkinWidget
      L14_2 = "x_value"
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L12_2
      L13_2 = L12_2.setProperty
      L15_2 = "FontName"
      L16_2 = "ng_main_8_ol"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = 14
      L15_2 = 6
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = 8
      L15_2 = 16
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.size = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
    L6_2 = L11_1.center_widgets_in_container_h
    L7_2 = L4_2
    L8_2 = L5_2
    L9_2 = -2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L13_1.fill_perks_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._locked_to
  L2_2 = L2_2 - L1_2
  if L2_2 < 0 then
    A0_2.timeout = true
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = 5
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L3_2 < L4_2 then
    L4_2 = "#ffffff"
    if L4_2 then
      goto lbl_23
    end
  end
  L4_2 = "#ff0000"
  ::lbl_23::
  L5_2 = A0_2.timer_panel
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "time"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L7_2 = L8_1.format_time
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
end

L13_1.update_timer = L16_1

function L16_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
  end
end

L13_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["guild_expedition.start_quickly"]
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.on_timer_panel_MouseButtonPressed = L16_1

function L16_1(A0_2, A1_2)
end

L13_1.on_auto_panel_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
end

L13_1.on_auto_next_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.get_saved_squad
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_heroes
  L3_2 = #L1_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L1_2[L6_2]
    L8_2 = L2_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.dump
    L10_2 = A0_2._phase
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.is_dead
    if not L9_2 then
      L9_2 = L8_2.is_defend
      if not L9_2 then
        goto lbl_24
      end
    end
    L1_2[L6_2] = nil
    ::lbl_24::
  end
  return L1_2
end

L13_1.get_saved_squad = L16_1

function L16_1(A0_2)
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
    L7_2 = L7_2[L6_2]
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
  L2_2 = L12_1.sort_hero_list
  L3_2 = A0_2.chosen_heroes
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L13_1.load_saved_heroes = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.perks
  return L1_2
end

L13_1.get_selected_perks = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = L9_1
    L1_3 = A0_2._locked_to
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.approve_perks
    if L1_3 then
      L1_3 = L0_3.approve_perks
      A0_2.perks = L1_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.fill_perks_popup
      L1_3(L2_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L13_1.on_add_perks_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_perks"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.perks_popup
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "perks_root"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/guild/clanwar/perks_popup.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L1_2.left
    L5_2 = L5_2 - 4
    L6_2 = L1_2.top
    L7_2 = L3_2.height
    L6_2 = L6_2 - L7_2
    L6_2 = L6_2 + 2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    A0_2.perks_popup = L3_2
  end
  L2_2 = 0
  L3_2 = L3_1.clanwar_max_perks
  L4_2 = ipairs
  L5_2 = A0_2.perks
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.l
    L2_2 = L2_2 + L9_2
  end
  L4_2 = TRSTR
  L4_2 = L4_2["inventory.category.clanwar_perks"]
  L5_2 = " ("
  L6_2 = L2_2
  L7_2 = "/"
  L8_2 = L3_2
  L9_2 = ")"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L1_2.caption = L4_2
  L4_2 = A0_2.perks
  L4_2 = L4_2[1]
  if not L4_2 then
    L4_2 = A0_2.perks_popup
    L4_2.visible = false
  else
    L4_2 = A0_2.perks_popup
    L4_2.visible = true
    L4_2 = A0_2.perks_popup
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "content_base"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.destroyAllChilds
    L5_2(L6_2)
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = A0_2.perks
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = L4_2
      L11_2 = L4_2.createWidget
      L13_2 = "Widget"
      L14_2 = "nx_clanwar_perk_20"
      L15_2 = MyGUI
      L15_2 = L15_2.IntCoord
      L16_2 = 0
      L17_2 = 0
      L18_2 = 22
      L19_2 = 22
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L16_2 = MyGUI
      L16_2 = L16_2.Align
      L16_2 = L16_2()
      L17_2 = ""
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L12_2 = L10_1.fill_clanwar_perk
      L13_2 = L11_2
      L14_2 = {}
      L15_2 = L10_2.id
      L14_2.id = L15_2
      L15_2 = L10_2.l
      L14_2.amount = L15_2
      L15_2 = {}
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L11_2
      L12_2 = L11_2.findSkinWidget
      L14_2 = "x_value"
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L12_2
      L13_2 = L12_2.setProperty
      L15_2 = "FontName"
      L16_2 = "ng_main_8_ol"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = 14
      L15_2 = 6
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = 8
      L15_2 = 16
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.size = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
    L6_2 = L11_1.center_widgets_in_container_h
    L7_2 = L4_2
    L8_2 = L5_2
    L9_2 = -2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L13_1.fill_perks_popup = L16_1
return L13_1
