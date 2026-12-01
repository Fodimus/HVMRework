local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.spaceport_class"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.battle.hero"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "spaceport_hero_choose"
L13_1 = 64

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "spaceport"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/spaceport_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  A0_2.is_resurrect_available = true
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "spaceport_auto"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.auto_battle = L2_2
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_cell.layout"
  return L1_2
end

L12_1.get_hero_layout = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_enemy_cell.layout"
  return L1_2
end

L12_1.get_opponent_layout = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_items.layout"
  return L1_2
end

L12_1.get_delegate_layout = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L13_1
  return L1_2
end

L12_1.get_delegate_size = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.spaceport_settings
  L4_2 = L4_2.spaceport_hero_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L12_1.get_separator_text = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["hero_choose.resurrect"]
  L4_2 = L2_1.spaceport_settings
  L4_2 = L4_2.heroes_reset_cost
  L2_2.cost = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L12_1.get_resurrect_panel_text = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  A0_2._has_dead = false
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
        L10_2 = L10_2.spaceport_heroes
        L10_2 = L10_2[L6_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L10_2 = L10_2(L11_2)
        L11_2 = L3_1.unit_type
        L11_2 = L11_2.hero
        L10_2.type = L11_2
        L11_2 = L9_2.position
        L10_2.position = L11_2
        L11_2 = L9_2.role
        L10_2.role = L11_2
        L11_2 = L11_1
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2.gs
        L10_2.gs = L11_2
        L11_2 = L10_2.gs
        L10_2.power = L11_2
        L10_2.def = L9_2
        L11_2 = L5_1.instance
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
        if L11_2 then
          A0_2._has_dead = true
        end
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

L12_1.fill_heroes_enemies = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L5_1.instance
  L3_2 = pairs
  L4_2 = A1_2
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
        L10_2 = L2_2.model
        L10_2 = L10_2.spaceport_heroes
        L10_2 = L10_2[L6_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L10_2 = L10_2(L11_2)
        L11_2 = L3_1.unit_type
        L11_2 = L11_2.pet
        L10_2.type = L11_2
        L11_2 = L9_2.position
        L10_2.position = L11_2
        L11_2 = L9_2.role
        L10_2.role = L11_2
        L11_2 = L2_2.available
        L12_2 = L11_2
        L11_2 = L11_2.get_pet_gs
        L13_2 = L8_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.gs = L11_2
        L11_2 = L10_2.gs
        L10_2.power = L11_2
        L10_2.def = L9_2
        L11_2 = L2_2.available
        L12_2 = L11_2
        L11_2 = L11_2.get_pet_max_gs
        L13_2 = L8_2
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.max_gs = L11_2
        L11_2 = L10_1.is_hero_available
        L12_2 = L7_2
        L11_2 = L11_2(L12_2)
        L11_2 = not L11_2
        L10_2.is_locked = L11_2
        L11_2 = L10_2.is_dead
        if L11_2 then
          L11_2 = A0_2.is_resurrect_available
          if L11_2 then
            L11_2 = true
          end
          A0_2._has_dead = L11_2
        end
        L11_2 = L10_2.is_locked
        if not L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.pets
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        else
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = A0_2.pets_not_available
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
end

L12_1.create_available_pets = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["spaceport.min_hero_level_format"]
  L5_2 = L2_1.spaceport_settings
  L5_2 = L5_2.spaceport_hero_min_level
  L3_2.level = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.message = L2_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["hire.label_hero_need_level_format"]
  L5_2 = L2_1.spaceport_settings
  L5_2 = L5_2.spaceport_hero_min_level
  L3_2.level = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.locked_hero_label = L2_2
  L2_2 = L10_1.is_hero_available
  L1_2.available_func = L2_2
  return L1_2
end

L12_1.get_filter_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
  L2_2 = L2_2.spaceport_auto
  if not L2_2 then
    L2_2 = L5_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.user
    L2_2 = L2_2.team
    L2_2 = L2_2.level
    L3_2 = L2_1.spaceport_settings
    L3_2 = L3_2.auto_level
    L2_2 = L2_2 >= L3_2
  end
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

L12_1.setup_window_type = L14_1

function L14_1(A0_2, A1_2, A2_2)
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
    L9_2 = L2_1.spaceport_settings
    L9_2 = L9_2.spaceport_hero_min_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return
  end
  L3_2 = L12_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.check_hero_list_popup = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = L12_1.baseclass
      L3_2 = L3_2.on_hero_list_click
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L12_1.on_hero_list_click = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.init_mercenary_field
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A1_2.hp_percent = 100
  A1_2.mp_percent = 0
end

L12_1.init_mercenary_field = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
      L6_2 = L7_1.set_dead
      L7_2 = A1_2
      L6_2(L7_2)
    else
      L6_2 = L7_1.set_alive
      L7_2 = A1_2
      L6_2(L7_2)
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

L12_1.fill_hero = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L5_1.instance
  L3_2 = L2_1.spaceport_settings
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
    L5_2 = L4_1.spaceport_reset_heroes
    L6_2 = {}
    L5_2 = L5_2(L6_2)
    L6_2 = L5_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = require
      L7_2 = "scenes.spaceport_battle_scene"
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
      L12_2 = L12_2.opponent_position
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L12_2.k1 = "hero_revival"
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

L12_1.on_resurrect_btn_click = L14_1

function L14_1(A0_2, A1_2)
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
  L5_2 = "spaceport_auto"
  L6_2 = A0_2.auto_battle
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.on_auto_panel_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_next_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_auto_next_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L12_1.baseclass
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

L12_1.set_next_btn_enabled = L14_1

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

L12_1.show_lock_battle_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.spaceport_settings
  L4_2 = L4_2.spaceport_hero_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L12_1.get_pet_loked_text = L14_1
return L12_1
