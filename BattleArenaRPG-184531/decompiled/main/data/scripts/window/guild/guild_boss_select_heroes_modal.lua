local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.hero"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "guild_boss_hero_choose"
L10_1 = 65

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "guild_boss"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/guild_boss_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  A0_2._time = 0
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "guild_boss_auto"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.auto_battle = L2_2
end

L9_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.guild_boss
  L5_2 = L3_2
  L4_2 = L3_2.get_boss_config
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._boss_config = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_boss_tags
  L4_2(L5_2)
  L4_2 = L2_1.action_settings
  L4_2 = L4_2.guild_boss_min_level
  A0_2.unit_min_level = L4_2
  L4_2 = L9_1.baseclass
  L4_2 = L4_2.on_show
  L5_2 = A0_2
  L6_2 = ...
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_boss_info
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_info_panel
  L4_2(L5_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_hero_cell.layout"
  return L1_2
end

L9_1.get_hero_layout = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_enemy_cell.layout"
  return L1_2
end

L9_1.get_opponent_layout = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L9_1.get_delegate_size = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  if not L2_2 then
    L2_2 = A1_2.is_locked
  end
  return L2_2
end

L9_1.is_hero_locked = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = {}
  A0_2.heroes = L3_2
  L3_2 = {}
  A0_2.heroes_not_available = L3_2
  A0_2._have_dead = false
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
        L10_2 = L10_2.guild_boss_heroes
        L10_2 = L10_2[L6_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L13_2 = L1_2
        L12_2 = L1_2.server_time
        L12_2, L13_2 = L12_2(L13_2)
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = L3_1.unit_type
        L11_2 = L11_2.hero
        L10_2.type = L11_2
        L11_2 = L9_2.position
        L10_2.position = L11_2
        L11_2 = L9_2.role
        L10_2.role = L11_2
        L11_2 = L8_1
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
        L11_2 = L10_2.is_dead
        if L11_2 then
          A0_2._have_dead = true
        end
        L11_2 = L10_2.level
        L12_2 = A0_2.unit_min_level
        L11_2 = L11_2 < L12_2
        L10_2.is_locked = L11_2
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

L9_1.fill_heroes_enemies = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.pets = L1_2
  L1_2 = {}
  A0_2.pets_not_available = L1_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.pets
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L8_2 = L2_1.units
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L9_2 = L2_1
      L10_2 = L9_2
      L9_2 = L9_2.is_hero_disabled
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = L4_1.instance
        L9_2 = L9_2.model
        L9_2 = L9_2.guild_boss_heroes
        L9_2 = L9_2[L5_2]
        L10_2 = L9_2
        L9_2 = L9_2.dump
        L11_2 = L4_1.instance
        L12_2 = L11_2
        L11_2 = L11_2.server_time
        L11_2, L12_2 = L11_2(L12_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = L3_1.unit_type
        L10_2 = L10_2.pet
        L9_2.type = L10_2
        L9_2.def = L8_2
        L11_2 = A0_2
        L10_2 = A0_2.get_hero_gs
        L12_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.gs = L10_2
        L10_2 = L9_2.gs
        L9_2.power = L10_2
        L10_2 = L4_1.instance
        L10_2 = L10_2.available
        L11_2 = L10_2
        L10_2 = L10_2.get_pet_max_gs
        L12_2 = L9_2.id
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.max_gs = L10_2
        L10_2 = L9_2.level
        L11_2 = A0_2.unit_min_level
        L10_2 = L10_2 < L11_2
        L9_2.is_locked = L10_2
        L10_2 = L9_2.is_locked
        if not L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A0_2.pets
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        else
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A0_2.pets_not_available
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
end

L9_1.fill_pets = L11_1

function L11_1(A0_2)
  local L1_2
end

L9_1.get_filter_data = L11_1

function L11_1(A0_2)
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
  L2_2 = L2_2.guild_boss_auto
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

L9_1.setup_window_type = L11_1

function L11_1(A0_2, A1_2, A2_2)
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
  end
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.check_hero_list_popup = L11_1

function L11_1(A0_2, A1_2, A2_2)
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

L9_1.on_hero_list_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L3_2 = true
  return L3_2
end

L9_1.try_select_hero = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.init_mercenary_field
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A1_2.hp_percent = 100
  A1_2.mp_percent = 0
end

L9_1.init_mercenary_field = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A2_2.is_dead
  if L4_2 then
    A3_2 = true
  end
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
      L6_2 = L6_1.set_dead_visible
      L7_2 = A1_2
      L8_2 = true
      L6_2(L7_2, L8_2)
      L4_2.progressPosition = 0
      L5_2.progressPosition = 0
      L7_2 = A1_2
      L6_2 = A1_2.findSkinWidget
      L8_2 = "died"
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "died"
        L6_2 = L6_2(L7_2, L8_2)
      end
      L7_2 = TRSTR
      L7_2 = L7_2["guild_boss.participated"]
      L6_2.caption = L7_2
    else
      L6_2 = L6_1.set_dead_visible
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
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "arrow"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
    L7_2 = ipairs
    L8_2 = A2_2.def
    L8_2 = L8_2.tags
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = A0_2._sp_tags
      if L12_2 then
        L12_2 = A0_2._sp_tags
        L12_2 = L12_2[L11_2]
      end
      if L12_2 then
        L6_2.visible = true
        L13_2 = L12_2.key
        if L13_2 == "negative_tags" then
          L13_2 = images
          L13_2 = L13_2.icons
          L13_2 = L13_2.arrow_up_new
          if L13_2 then
            goto lbl_108
          end
        end
        L13_2 = images
        L13_2 = L13_2.icons
        L13_2 = L13_2.arrow_down
        ::lbl_108::
        L6_2.image = L13_2
        L13_2 = L0_1.iif
        L14_2 = A3_2
        L15_2 = "#808080"
        L16_2 = "#ffffff"
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L6_2.colour = L13_2
      end
    end
  end
end

L9_1.fill_hero = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_boss_heroes
  return L1_2
end

L9_1.get_heroes_model = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L4_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_heroes_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_units_reset_cost
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.gems
  if L4_2 > L5_2 then
    L6_2 = L7_1.need_more_gems
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["pve_boss.recurrect_need_gems"]
    L7_2.text_format = L8_2
    L7_2.cost = L4_2
    L6_2(L7_2)
  else
    L6_2 = L5_1.guild_boss_heroes_reset
    L7_2 = {}
    L6_2 = L6_2(L7_2)
    L7_2 = L4_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.execute
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = require
      L8_2 = "scenes.guild_boss_battle_scene"
      L7_2 = L7_2(L8_2)
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.spent
      L10_2 = {}
      L11_2 = L3_1.currency
      L11_2 = L11_2._tostring
      L12_2 = L6_2.currency
      L11_2 = L11_2[L12_2]
      L10_2.currency = L11_2
      L11_2 = L6_2.spent_currency
      L10_2.amount = L11_2
      L11_2 = L0_1.merge
      L12_2 = L7_2.get_stat_data
      L12_2 = L12_2()
      L13_2 = {}
      L13_2.k1 = "hero_revival"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.mechanics = L11_2
      L11_2 = L4_1.instance
      L11_2 = L11_2.model
      L11_2 = L11_2.user
      L11_2 = L11_2.resources
      L12_2 = L3_1.currency
      L12_2 = L12_2._tostring
      L13_2 = L6_2.currency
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

L9_1.on_resurrect_btn_click = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_heroes_model
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["hero_choose.resurrect"]
  L7_2 = L2_2
  L6_2 = L2_2.get_units_reset_cost
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.cost = L6_2
  L4_2[1] = L5_2
  return L3_2(L4_2)
end

L9_1.get_resurrect_panel_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_hero_items.layout"
  return L1_2
end

L9_1.get_delegate_layout = L11_1

function L11_1(A0_2, A1_2)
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
  L5_2 = "guild_boss_auto"
  L6_2 = A0_2.auto_battle
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.on_auto_panel_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_next_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_auto_next_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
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
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "auto_next"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.stateSelected = L2_2
end

L9_1.set_next_btn_enabled = L11_1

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

L9_1.show_lock_battle_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  A0_2._sp_tags = L1_2
  L1_2 = A0_2._boss_config
  L1_2 = L1_2.negative_tag
  if L1_2 then
    L1_2 = A0_2._sp_tags
    L2_2 = A0_2._boss_config
    L2_2 = L2_2.negative_tag
    L3_2 = {}
    L3_2.key = "negative_tags"
    L4_2 = L2_1.guild_boss_settings
    L4_2 = L4_2.positive_tags_value
    L3_2.val = L4_2
    L1_2[L2_2] = L3_2
  end
  L1_2 = A0_2._boss_config
  L1_2 = L1_2.positive_tag
  if L1_2 then
    L1_2 = A0_2._sp_tags
    L2_2 = A0_2._boss_config
    L2_2 = L2_2.positive_tag
    L3_2 = {}
    L3_2.key = "positive_tags"
    L4_2 = L2_1.guild_boss_settings
    L4_2 = L4_2.negative_tags_value
    L3_2.val = L4_2
    L1_2[L2_2] = L3_2
  end
end

L9_1.fill_boss_tags = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = pairs
  L2_2 = A0_2._sp_tags
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = "goto_filter_tag_"
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.createWidget
      L10_2 = "ImageWidget"
      L11_2 = "ng_common_image_keep_aspect"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = 20
      L14_2 = 0
      L15_2 = 15
      L16_2 = 16
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = ""
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L8_2.inheritsPick = true
      L9_2 = L5_2.key
      if L9_2 == "negative_tags" then
        L9_2 = images
        L9_2 = L9_2.icons
        L9_2 = L9_2.arrow_up_new
        if L9_2 then
          goto lbl_42
        end
      end
      L9_2 = images
      L9_2 = L9_2.icons
      L9_2 = L9_2.arrow_down
      ::lbl_42::
      L8_2.image = L9_2
    end
  end
end

L9_1.update_boss_info = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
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

L9_1.create_tabs_popup = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2._sp_tags
  L5_2 = L5_2[A1_2]
  if L5_2 then
    L5_2 = A3_2
    L6_2 = [[

#0fe7ff]]
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "guild_boss."
    L11_2 = A0_2._sp_tags
    L11_2 = L11_2[A1_2]
    L11_2 = L11_2.key
    L12_2 = ".info"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L10_2 = A0_2._sp_tags
    L10_2 = L10_2[A1_2]
    L10_2 = L10_2.val
    L8_2.proc = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    A3_2 = L5_2 .. L6_2 .. L7_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L9_1.show_tabs_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_choose_heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L4_2 = L1_2.top
  L4_2 = L4_2 + 36
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = L1_2.width
  L4_2 = L1_2.height
  L4_2 = L4_2 - 36
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "select_bg_w"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/guild/guild_boss_resurrect_panel.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "resurrect_btn"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "tags_info_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.eventMouseButtonClick
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_resurrect_btn_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "tag_positive"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "tag_negative"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2._boss_config
  L9_2 = L9_2.positive_tag
  L10_2 = A0_2._boss_config
  L10_2 = L10_2.negative_tag
  L11_2 = images
  L11_2 = L11_2.icons
  L11_2 = L11_2.tags
  L11_2 = L11_2[L9_2]
  L7_2.image = L11_2
  L11_2 = images
  L11_2 = L11_2.icons
  L11_2 = L11_2.tags
  L11_2 = L11_2[L10_2]
  L8_2.image = L11_2
  L12_2 = L7_2
  L11_2 = L7_2.eventMouseButtonClick
  
  function L13_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L9_2
    L5_3 = "guild_boss.down_tags.descr"
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = L8_2
  L11_2 = L8_2.eventMouseButtonClick
  
  function L13_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L10_2
    L5_3 = "guild_boss.up_tags.descr"
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = L6_2
  L11_2 = L6_2.findWidget
  L13_2 = "tag_negative_descr"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L6_2
  L12_2 = L6_2.findWidget
  L14_2 = "tag_positive_descr"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["guild_boss.up_tags.short_descr"]
  L16_2 = L2_1.guild_boss_settings
  L16_2 = L16_2.negative_tags_value
  L14_2.value = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L11_2.caption = L13_2
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["guild_boss.down_tags.short_descr"]
  L16_2 = L2_1.guild_boss_settings
  L16_2 = L16_2.positive_tags_value
  L14_2.value = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L14_2 = A0_2
  L13_2 = A0_2.update_info_panel
  L13_2(L14_2)
end

L9_1.create_info_panel = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "select_bg_w"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "info_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "resurrect_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "tags_info_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "tag_negative_descr"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "tag_positive_descr"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_resurrect_panel_text
  L7_2 = L7_2(L8_2)
  L3_2.caption = L7_2
  L7_2 = A0_2._have_dead
  L3_2.visible = L7_2
  L7_2 = L3_2.visible
  if L7_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = 50
    L9_2 = L5_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.size = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = 50
    L9_2 = L6_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.size = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.tags_alignment
    L9_2 = L3_2.width
    L9_2 = L9_2 + 10
    L7_2(L8_2, L9_2)
  else
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = 90
    L9_2 = L5_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.size = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = 90
    L9_2 = L6_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.size = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.tags_alignment
    L9_2 = 0
    L7_2(L8_2, L9_2)
  end
end

L9_1.update_info_panel = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "select_bg_w"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "tags_info_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.size
  L6_2 = L6_2.width
  L6_2 = L6_2 - A1_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L6_2
  L9_2 = L5_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.size = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "tag_positive"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "tag_negative"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "tag_negative_descr"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "tag_positive_descr"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2.size
  L11_2 = L11_2.width
  L12_2 = L8_2.size
  L12_2 = L12_2.width
  L11_2 = L11_2 + L12_2
  L11_2 = L11_2 + 10
  L12_2 = L9_2.textSize
  L12_2 = L12_2.width
  L11_2 = L11_2 + L12_2
  L12_2 = L10_2.textSize
  L12_2 = L12_2.width
  L11_2 = L11_2 + L12_2
  L12_2 = math
  L12_2 = L12_2.floor
  L13_2 = L6_2 - L11_2
  L13_2 = L13_2 / 3
  L12_2 = L12_2(L13_2)
  if L12_2 < 0 then
    L12_2 = 0
  end
  L13_2 = L12_2
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  L15_2 = L13_2
  L16_2 = L8_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L8_2.position = L14_2
  L14_2 = L13_2 + 5
  L15_2 = L8_2.size
  L15_2 = L15_2.width
  L13_2 = L14_2 + L15_2
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  L15_2 = L13_2
  L16_2 = L9_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L9_2.position = L14_2
  L14_2 = L9_2.textSize
  L14_2 = L14_2.width
  L14_2 = L13_2 + L14_2
  L13_2 = L14_2 + L12_2
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  L15_2 = L13_2
  L16_2 = L7_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L7_2.position = L14_2
  L14_2 = L13_2 + 5
  L15_2 = L7_2.size
  L15_2 = L15_2.width
  L13_2 = L14_2 + L15_2
  L14_2 = MyGUI
  L14_2 = L14_2.IntPoint
  L15_2 = L13_2
  L16_2 = L10_2.top
  L14_2 = L14_2(L15_2, L16_2)
  L10_2.position = L14_2
  L15_2 = L4_2
  L14_2 = L4_2.findWidget
  L16_2 = "negative_arrow"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L4_2
  L15_2 = L4_2.findWidget
  L17_2 = "positive_arrow"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = L8_2.left
  L17_2 = L17_2 + 16
  L18_2 = L14_2.top
  L16_2 = L16_2(L17_2, L18_2)
  L14_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = L7_2.left
  L17_2 = L17_2 + 16
  L18_2 = L15_2.top
  L16_2 = L16_2(L17_2, L18_2)
  L15_2.position = L16_2
end

L9_1.tags_alignment = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = TRSTR
  L5_2 = "hero.abilities."
  L6_2 = A2_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2._sp_tags
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2[A3_2]
    L8_2 = TRSTR
    L9_2 = "hero.abilities."
    L10_2 = A2_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L6_2.tag_name = L8_2
    L8_2 = TRSTR
    L9_2 = "icon_"
    L10_2 = A2_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L6_2.tag_icon = L8_2
    L8_2 = A0_2._sp_tags
    L8_2 = L8_2[A2_2]
    L8_2 = L8_2.val
    L6_2.value = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L9_1.show_info_tags_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.update_window_data
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_info_panel
  L1_2(L2_2)
end

L9_1.update_window_data = L11_1

function L11_1(A0_2)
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

L9_1.get_pet_loked_text = L11_1

function L11_1(A0_2)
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

L9_1.get_separator_text = L11_1
return L9_1
