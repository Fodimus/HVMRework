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
L6_1 = "model.battle.hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "pve_boss_hero_choose"
L10_1 = 64

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "pve_boss"
  L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  A0_2.layout = "ui/hero_choose/spaceport_window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/middle_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "create pve_boss select heroes window for "
  L3_2 = A0_2.data
  L3_2 = L3_2.stage_id
  L2_2 = L2_2 .. L3_2
  L1_2(L2_2)
  A0_2.is_resurrect_available = true
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_cell.layout"
  return L1_2
end

L9_1.get_hero_layout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = {}
  L3_2 = L1_2.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.pve_boss_squad
  L4_2 = A0_2.data
  L4_2 = L4_2.boss_id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = L1_2.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.pve_boss_squad
    L4_2 = A0_2.data
    L4_2 = L4_2.boss_id
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2
    L3_2 = L3_2.dump
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L1_2.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.squad
    L4_2 = A0_2.type
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = L1_2.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.squad
      L4_2 = A0_2.type
      L3_2 = L3_2[L4_2]
      L4_2 = L3_2
      L3_2 = L3_2.dump
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    end
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L1_2.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.squad
    L3_2 = L3_2.campaign
    L4_2 = L3_2
    L3_2 = L3_2.dump
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  return L2_2
end

L9_1.get_saved_squad = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.heroes
  L3_2 = assert
  L4_2 = L3_1.boss_battles
  L4_2 = L4_2.by_id
  L5_2 = A0_2.data
  L5_2 = L5_2.stage_id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.bosses
  L5_2 = L3_2.boss_id
  L4_2 = L4_2[L5_2]
  A0_2._has_dead = false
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
    L11_2 = L3_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L3_1
      L13_2 = L12_2
      L12_2 = L12_2.is_hero_disabled
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = L1_2.model
        L12_2 = L12_2.boss_heroes
        L12_2 = L12_2[L8_2]
        L13_2 = L12_2
        L12_2 = L12_2.dump
        L12_2 = L12_2(L13_2)
        L13_2 = L4_1.unit_type
        L13_2 = L13_2.hero
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L12_2.def = L11_2
        L13_2 = L5_1
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L13_2 = L13_2.gs
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L13_2 = L2_1.instance
        L13_2 = L13_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_hero_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L14_2 = L4_2
        L13_2 = L4_2.is_hero_available
        L15_2 = L9_2
        L13_2 = L13_2(L14_2, L15_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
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

L9_1.fill_heroes_enemies = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L2_1.instance
  L3_2 = assert
  L4_2 = L3_1.boss_battles
  L4_2 = L4_2.by_id
  L5_2 = A0_2.data
  L5_2 = L5_2.stage_id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.bosses
  L5_2 = L3_2.boss_id
  L4_2 = L4_2[L5_2]
  L5_2 = pairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = L3_1.units
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L3_1
      L13_2 = L12_2
      L12_2 = L12_2.is_hero_disabled
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = L2_2.model
        L12_2 = L12_2.boss_heroes
        L12_2 = L12_2[L8_2]
        L13_2 = L12_2
        L12_2 = L12_2.dump
        L12_2 = L12_2(L13_2)
        L13_2 = L4_1.unit_type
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
        L14_2 = L4_2
        L13_2 = L4_2.is_hero_available
        L15_2 = L9_2
        L13_2 = L13_2(L14_2, L15_2)
        L13_2 = not L13_2
        L12_2.is_locked = L13_2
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

L9_1.create_available_pets = L11_1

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
    L9_2 = L3_1.boss_settings
    L9_2 = L9_2.hero_min_level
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

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 86
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
end

L9_1.setup_window_type = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L3_1.boss_settings
  L4_2 = L4_2.hero_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_separator_text = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["hero_choose.resurrect"]
  L4_2 = L3_1.boss_settings
  L4_2 = L4_2.heroes_reset_cost
  L2_2.cost = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_resurrect_panel_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_items.layout"
  return L1_2
end

L9_1.get_delegate_layout = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L9_1.get_delegate_size = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = L3_1.boss_settings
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
    L5_2 = L6_1.reset_boss
    L6_2 = {}
    L7_2 = A0_2.data
    L7_2 = L7_2.boss_id
    L6_2.boss_id = L7_2
    L5_2 = L5_2(L6_2)
    L6_2 = L2_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = require
      L7_2 = "scenes.boss_battle_scene"
      L6_2 = L6_2(L7_2)
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.spent
      L9_2 = {}
      L10_2 = L4_1.currency
      L10_2 = L10_2._tostring
      L11_2 = L5_2.currency
      L10_2 = L10_2[L11_2]
      L9_2.currency = L10_2
      L10_2 = L5_2.spent_currency
      L9_2.amount = L10_2
      L10_2 = L0_1.merge
      L11_2 = L6_2.get_stat_data
      L12_2 = A0_2.data
      L12_2 = L12_2.stage_id
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L12_2.k1 = "hero_revival"
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.mechanics = L10_2
      L10_2 = L2_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.user
      L10_2 = L10_2.resources
      L11_2 = L4_1.currency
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

L9_1.on_resurrect_btn_click = L11_1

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
  L9_2 = L4_1.unit_type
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

L9_1.fill_hero = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L3_1.boss_settings
  L4_2 = L4_2.hero_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L9_1.get_pet_loked_text = L11_1
return L9_1
