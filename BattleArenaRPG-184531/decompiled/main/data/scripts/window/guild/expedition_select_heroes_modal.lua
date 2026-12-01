local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.hero"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.guild_expedition"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "guild_expedition_hero_choose"
L12_1 = 65

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "guild_expedition"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/guild_expedition_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  L2_2 = A1_2.expedition_id
  A0_2._expedition_id = L2_2
  L2_2 = A1_2.locked_to
  A0_2._locked_to = L2_2
  A0_2._time = 0
  A0_2.is_resurrect_available = true
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "guild_expedition_auto"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.auto_battle = L2_2
end

L11_1._init = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.timer_panel = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_timer
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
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

L11_1.update = L13_1

function L13_1(A0_2)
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
  L7_2 = L6_1.format_time
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
end

L11_1.update_timer = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_cell.layout"
  return L1_2
end

L11_1.get_hero_layout = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_enemy_cell.layout"
  return L1_2
end

L11_1.get_opponent_layout = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L11_1.get_delegate_size = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  if not L2_2 then
    L2_2 = A1_2.defender_id
  end
  return L2_2
end

L11_1.is_hero_locked = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = {}
  A0_2.heroes = L3_2
  L3_2 = {}
  A0_2.heroes_not_available = L3_2
  A0_2._has_dead = false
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
        L10_2 = L10_2.guild_expedition_heroes
        L10_2 = L10_2[L6_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L12_2 = A0_2._expedition_id
        L14_2 = L1_2
        L13_2 = L1_2.server_time
        L13_2, L14_2 = L13_2(L14_2)
        L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
        L11_2 = L3_1.unit_type
        L11_2 = L11_2.hero
        L10_2.type = L11_2
        L11_2 = L9_2.position
        L10_2.position = L11_2
        L11_2 = L9_2.role
        L10_2.role = L11_2
        L11_2 = L9_1
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2.gs
        L10_2.gs = L11_2
        L11_2 = L10_2.gs
        L10_2.power = L11_2
        L10_2.def = L9_2
        L11_2 = L4_1.instance
        L11_2 = L11_2.available
        L12_2 = L11_2
        L11_2 = L11_2.get_hero_max_gs
        L13_2 = L8_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.max_gs = L11_2
        L11_2 = L10_1.is_hero_available
        L12_2 = L7_2
        L11_2 = L11_2(L12_2)
        L11_2 = not L11_2
        L10_2.is_locked = L11_2
        L11_2 = L10_2.is_dead
        if not L11_2 then
          L11_2 = L10_2.defender_id
          if not L11_2 then
            goto lbl_69
          end
        end
        A0_2._has_dead = true
        ::lbl_69::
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

L11_1.fill_heroes_enemies = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L4_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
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
        L11_2 = L11_2.guild_expedition_heroes
        L11_2 = L11_2[L7_2]
        L12_2 = L11_2
        L11_2 = L11_2.dump
        L13_2 = A0_2._expedition_id
        L14_2 = L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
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
        L12_2 = L10_1.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.defender_id
        L12_2 = not L12_2
        L12_2 = not L12_2
        L11_2.is_defender = L12_2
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

L11_1.create_available_pets = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["spaceport.min_hero_level_format"]
  L5_2 = L2_1.expedition_settings
  L5_2 = L5_2.min_hero_level
  L3_2.level = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.message = L2_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["hire.label_hero_need_level_format"]
  L5_2 = L2_1.expedition_settings
  L5_2 = L5_2.min_hero_level
  L3_2.level = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.locked_hero_label = L2_2
  L2_2 = L10_1.is_hero_available
  L1_2.available_func = L2_2
  return L1_2
end

L11_1.get_filter_data = L13_1

function L13_1(A0_2)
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
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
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
  L2_2 = L2_2.guild_expedition_auto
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
end

L11_1.setup_window_type = L13_1

function L13_1(A0_2, A1_2, A2_2)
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
    L9_2 = L2_1.expedition_settings
    L9_2 = L9_2.min_hero_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.check_hero_list_popup = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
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
end

L11_1.on_hero_list_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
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
  L3_2 = A1_2.defender_id
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["guild_expedition.hero_choose.is_defender"]
    L9_2 = A1_2.defender_id
    L7_2.opponent = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L11_1.try_select_hero = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.init_mercenary_field
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A1_2.hp_percent = 100
  A1_2.mp_percent = 0
end

L11_1.init_mercenary_field = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2.defender_id
  if L4_2 then
    A3_2 = true
  end
  L4_2 = A2_2.is_dead
  if L4_2 then
    A3_2 = true
  end
  L4_2 = L7_1.fill_layout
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
      L6_2 = L7_1.set_dead_visible
      L7_2 = A1_2
      L8_2 = true
      L6_2(L7_2, L8_2)
      L4_2.progressPosition = 0
      L5_2.progressPosition = 0
    else
      L6_2 = L7_1.set_dead_visible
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

L11_1.fill_hero = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.has_mercenary
  if not L1_2 then
    L1_2 = L4_1.instance
    L3_2 = L1_2
    L2_2 = L1_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2.model
    L3_2 = L3_2.guild_expedition_heroes
    L4_2 = L3_2
    L3_2 = L3_2.mercenary_blocked
    L5_2 = A0_2._expedition_id
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      A0_2.has_mercenary = true
    end
  end
end

L11_1.fill_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["guild_expedition.start_quickly"]
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_timer_panel_MouseButtonPressed = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L4_1.instance
  L3_2 = L2_1.expedition_settings
  L3_2 = L3_2.heroes_reset_cost
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  if L3_2 > L4_2 then
    L5_2 = L8_1.need_more_gems
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["pve_boss.recurrect_need_gems"]
    L6_2.text_format = L7_2
    L6_2.cost = L3_2
    L5_2(L6_2)
  else
    L5_2 = L5_1.guild_expedition_reset
    L6_2 = {}
    L5_2 = L5_2(L6_2)
    L6_2 = L4_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = require
      L7_2 = "scenes.guild_expedition_battle_scene"
      L6_2 = L6_2(L7_2)
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.spent
      L9_2 = {}
      L10_2 = L3_1.currency
      L10_2 = L10_2._tostring
      L11_2 = L5_2.currency
      L10_2 = L10_2[L11_2]
      L9_2.currency = L10_2
      L10_2 = L5_2.spent_currency
      L9_2.amount = L10_2
      L10_2 = L0_1.merge
      L11_2 = L6_2.get_stat_data
      L12_2 = A0_2.data
      L12_2 = L12_2.opponent_id
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L12_2.k1 = "hero_revival"
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.mechanics = L10_2
      L10_2 = L4_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.user
      L10_2 = L10_2.resources
      L11_2 = L3_1.currency
      L11_2 = L11_2._tostring
      L12_2 = L5_2.currency
      L11_2 = L11_2[L12_2]
      L10_2 = L10_2[L11_2]
      L9_2.value = L10_2
      L7_2(L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.update_window_data
      L7_2(L8_2)
    end
  end
end

L11_1.on_resurrect_btn_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.expedition_settings
  L4_2 = L4_2.min_hero_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L11_1.get_separator_text = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["hero_choose.resurrect"]
  L4_2 = L2_1.expedition_settings
  L4_2 = L4_2.heroes_reset_cost
  L2_2.cost = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L11_1.get_resurrect_panel_text = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_items.layout"
  return L1_2
end

L11_1.get_delegate_layout = L13_1

function L13_1(A0_2, A1_2)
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
  L5_2 = "guild_expedition_auto"
  L6_2 = A0_2.auto_battle
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.on_auto_panel_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_next_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.on_auto_next_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "auto_next"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.stateSelected = L2_2
end

L11_1.set_next_btn_enabled = L13_1

function L13_1(A0_2, A1_2)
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

L11_1.show_lock_battle_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.expedition_settings
  L4_2 = L4_2.min_hero_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L11_1.get_pet_loked_text = L13_1
return L11_1
