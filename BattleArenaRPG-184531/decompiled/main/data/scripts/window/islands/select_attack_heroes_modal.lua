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
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.hero_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.battle.hero"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "islands_attack_hero_choose"
L15_1 = 65

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "islands"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/guild_expedition_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  L2_2 = A1_2.locked_to
  A0_2._locked_to = L2_2
  A0_2._time = 0
  L2_2 = A1_2 or L2_2
  if A1_2 then
    L2_2 = A1_2.force_reset_heroes
  end
  A0_2._force_reset_heroes = L2_2
  A0_2.is_resurrect_available = true
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "islands_auto"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.auto_battle = L2_2
  A0_2.hire_disabled = true
end

L14_1._init = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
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

L14_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.squad
  L1_2 = L1_2.islands_attack
  L2_2 = L1_2
  L1_2 = L1_2.dump
  return L1_2(L2_2)
end

L14_1.get_saved_squad = L16_1

function L16_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1.baseclass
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

L14_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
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
  L7_2 = L9_1.format_time
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
end

L14_1.update_timer = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_cell.layout"
  return L1_2
end

L14_1.get_hero_layout = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_enemy_cell.layout"
  return L1_2
end

L14_1.get_opponent_layout = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L15_1
  return L1_2
end

L14_1.get_delegate_size = L16_1

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  if not L2_2 then
    L2_2 = A1_2.is_defender
  end
  return L2_2
end

L14_1.is_hero_locked = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = L1_2.model
  L3_2 = L3_2.islands
  L4_2 = {}
  A0_2.heroes = L4_2
  L4_2 = {}
  A0_2.heroes_not_available = L4_2
  A0_2._has_dead = false
  L4_2 = {}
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
        L12_2 = L12_2.islands_heroes
        L12_2 = L12_2[L8_2]
        L13_2 = L12_2
        L12_2 = L12_2.dump
        L14_2 = A0_2._force_reset_heroes
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L3_1.unit_type
        L13_2 = L13_2.hero
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L13_2 = L13_1
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L13_2 = L13_2.gs
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L12_2.def = L11_2
        L13_2 = L5_1.instance
        L13_2 = L13_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_hero_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L13_2 = L3_2.is_hero_available
        L14_2 = L9_2
        L13_2 = L13_2(L14_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
        L13_2 = L4_2[L10_2]
        L12_2.is_defender = L13_2
        L13_2 = L12_2.is_dead
        if L13_2 then
          A0_2._has_dead = true
        end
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
      end
    end
  end
end

L14_1.fill_heroes_enemies = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.islands
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A1_2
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
        L12_2 = L2_2.model
        L12_2 = L12_2.islands_heroes
        L12_2 = L12_2[L8_2]
        L13_2 = L12_2
        L12_2 = L12_2.dump
        L14_2 = A0_2._force_reset_heroes
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L3_1.unit_type
        L13_2 = L13_2.pet
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L13_2 = L2_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_pet_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L12_2.def = L11_2
        L13_2 = L2_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_pet_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L13_2 = L3_2.is_hero_available
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
        L13_2 = L4_2[L10_2]
        L13_2 = L13_2 ~= nil
        L12_2.is_defender = L13_2
        L13_2 = L12_2.is_dead
        if L13_2 then
          L13_2 = A0_2.is_resurrect_available
          if L13_2 then
            L13_2 = true
          end
          A0_2._has_dead = L13_2
        end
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

L14_1.create_available_pets = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = {}
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["spaceport.min_hero_level_format"]
  L6_2 = L2_1.islands_settings
  L6_2 = L6_2.min_hero_level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.message = L3_2
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["hire.label_hero_need_level_format"]
  L6_2 = L2_1.islands_settings
  L6_2 = L6_2.min_hero_level
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.locked_hero_label = L3_2
  L3_2 = L1_2.is_hero_available
  L2_2.available_func = L3_2
  return L2_2
end

L14_1.get_filter_data = L16_1

function L16_1(A0_2)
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
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.islands_auto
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

L14_1.setup_window_type = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = L14_1.baseclass
      L3_2 = L3_2.on_hero_list_click
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L14_1.on_hero_list_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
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
  L3_2 = A1_2.is_defender
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["islands.hero_choose.is_defender"]
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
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
    L9_2 = L2_1.islands_settings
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

L14_1.try_select_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.init_mercenary_field
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A1_2.hp_percent = 100
  A1_2.mp_percent = 0
end

L14_1.init_mercenary_field = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2.is_defender
  if L4_2 then
    A3_2 = true
  end
  L4_2 = A2_2.is_dead
  if L4_2 then
    A3_2 = true
  end
  L4_2 = L10_1.fill_layout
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
      L6_2 = L10_1.set_dead_visible
      L7_2 = A1_2
      L8_2 = true
      L6_2(L7_2, L8_2)
      L4_2.progressPosition = 0
      L5_2.progressPosition = 0
    else
      L6_2 = L10_1.set_dead_visible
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

L14_1.fill_hero = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.has_mercenary
  if not L1_2 then
    L1_2 = L5_1.instance
    L3_2 = L1_2
    L2_2 = L1_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L1_2.model
    L3_2 = L3_2.islands_heroes
    L4_2 = L3_2
    L3_2 = L3_2.mercenary_blocked
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      A0_2.has_mercenary = true
    end
  end
end

L14_1.fill_data = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_notification_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["guild_expedition.start_quickly"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_timer_panel_MouseButtonPressed = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L5_1.instance
  L3_2 = L2_1.islands_settings
  L3_2 = L3_2.heroes_reset_cost
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  if L3_2 > L4_2 then
    L5_2 = L12_1.need_more_gems
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["pve_boss.recurrect_need_gems"]
    L6_2.text_format = L7_2
    L6_2.cost = L3_2
    L5_2(L6_2)
  else
    L5_2 = L6_1.islands_heroes_reset
    L6_2 = {}
    L5_2 = L5_2(L6_2)
    L6_2 = L5_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = require
      L7_2 = "scenes.islands_battle_scene"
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
      L12_2 = L6_2
      L11_2 = L6_2.get_stat_data
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L12_2.k1 = "hero_revival"
      L13_2 = L5_1.instance
      L13_2 = L13_2.model
      L13_2 = L13_2.islands
      L14_2 = L13_2
      L13_2 = L13_2.get_level
      L13_2 = L13_2(L14_2)
      L12_2.k3 = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.mechanics = L10_2
      L10_2 = L5_1.instance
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

L14_1.on_resurrect_btn_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.islands_settings
  L4_2 = L4_2.min_hero_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L14_1.get_separator_text = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["hero_choose.resurrect"]
  L4_2 = L2_1.islands_settings
  L4_2 = L4_2.heroes_reset_cost
  L2_2.cost = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L14_1.get_resurrect_panel_text = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_items.layout"
  return L1_2
end

L14_1.get_delegate_layout = L16_1

function L16_1(A0_2, A1_2)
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
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.set_user_profile_data
  L5_2 = "islands_auto"
  L6_2 = A0_2.auto_battle
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.on_auto_panel_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_next_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.on_auto_next_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L14_1.baseclass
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

L14_1.set_next_btn_enabled = L16_1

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

L14_1.show_lock_battle_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.islands_settings
  L4_2 = L4_2.min_hero_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L14_1.get_pet_loked_text = L16_1
return L14_1
