local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.hero_event.hero_choose_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.actions.depths_chaos.hero_choose_delegate"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "depths_chaos.hero_choose"
L8_1.parent_visible = true
L9_1 = 5
L10_1 = L0_1.class
L11_1 = L1_1.resurrect_panel
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  A0_2.widgetType = 4
end

L10_1._init = L11_1
L8_1.resurrect_panel = L10_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "depths_chaos"
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/hero_choose/window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/middle_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  A0_2._time = 0
  L1_2 = L3_1.depths_chaos_settings
  L1_2 = L1_2.start_units
  A0_2._max_heroes = L1_2
  A0_2.is_resurrect_available = true
  L1_2 = {}
  A0_2.season_heroes = L1_2
end

L8_1._init = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_used_units
  return L1_2
end

L8_1.get_event_used_units = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.depths_chaos
  L2_2 = L1_2
  L1_2 = L1_2.get_user_squad
  return L1_2(L2_2)
end

L8_1.get_event_squad = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  A0_2.heroes = L2_2
  L2_2 = {}
  A0_2.season_heroes = L2_2
  L2_2 = {}
  A0_2.heroes_not_available = L2_2
  L2_2 = L5_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_event_used_units
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  A0_2._has_dead = nil
  L6_2 = pairs
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = tonumber
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L12_2 = L3_1.units
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    if L12_2 then
      L13_2 = L3_1
      L14_2 = L13_2
      L13_2 = L13_2.is_hero_disabled
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if not L13_2 then
        L14_2 = L10_2
        L13_2 = L10_2.dump
        L13_2 = L13_2(L14_2)
        L14_2 = L4_1.unit_type
        L14_2 = L14_2.hero
        L13_2.type = L14_2
        L14_2 = L12_2.position
        L13_2.position = L14_2
        L14_2 = L12_2.role
        L13_2.role = L14_2
        L13_2.def = L12_2
        L15_2 = A0_2
        L14_2 = A0_2.get_hero_gs
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.gs = L14_2
        L14_2 = L13_2.gs
        L13_2.power = L14_2
        L14_2 = L2_2.available
        L15_2 = L14_2
        L14_2 = L14_2.get_hero_max_gs
        L16_2 = L11_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.max_gs = L14_2
        L15_2 = L3_2
        L14_2 = L3_2.unit_is_used
        L16_2 = L11_2
        L17_2 = L5_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L13_2.is_defend = L14_2
        L15_2 = L4_2
        L14_2 = L4_2.unit_is_available
        L16_2 = L11_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.is_available = L14_2
        L15_2 = L4_2
        L14_2 = L4_2.unit_is_season
        L16_2 = L11_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.is_season = L14_2
        L14_2 = L13_2.is_season
        if L14_2 then
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = A0_2.season_heroes
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        else
          L14_2 = L13_2.is_available
          if not L14_2 then
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A0_2.heroes_not_available
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          else
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A0_2.heroes
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
        end
        L14_2 = L13_2.is_defend
        if L14_2 then
          L14_2 = A0_2.is_resurrect_available
          if L14_2 then
            L14_2 = true
          end
          A0_2._has_dead = L14_2
        end
      end
    end
  end
  L6_2 = L2_2.depths_chaos
  L7_2 = L6_2
  L6_2 = L6_2.add_season_heroes
  L8_2 = A0_2.season_heroes
  L6_2(L7_2, L8_2)
end

L8_1.create_available_heroes = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  A0_2.pets = L2_2
  L2_2 = {}
  A0_2.pets_not_available = L2_2
  L2_2 = L5_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_event_used_units
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = pairs
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = tonumber
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L12_2 = L3_1.units
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    if L12_2 then
      L13_2 = L3_1
      L14_2 = L13_2
      L13_2 = L13_2.is_hero_disabled
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if not L13_2 then
        L14_2 = L10_2
        L13_2 = L10_2.dump
        L13_2 = L13_2(L14_2)
        L14_2 = L4_1.unit_type
        L14_2 = L14_2.pet
        L13_2.type = L14_2
        L13_2.def = L12_2
        L15_2 = A0_2
        L14_2 = A0_2.get_hero_gs
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.gs = L14_2
        L14_2 = L13_2.gs
        L13_2.power = L14_2
        L14_2 = L2_2.available
        L15_2 = L14_2
        L14_2 = L14_2.get_pet_max_gs
        L16_2 = L11_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.max_gs = L14_2
        L15_2 = L3_2
        L14_2 = L3_2.unit_is_used
        L16_2 = L11_2
        L17_2 = L5_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L13_2.is_defend = L14_2
        L15_2 = L4_2
        L14_2 = L4_2.unit_is_available
        L16_2 = L11_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.is_available = L14_2
        L14_2 = L13_2.is_available
        L14_2 = not L14_2
        L13_2.is_locked = L14_2
        L14_2 = L13_2.is_available
        if not L14_2 then
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = A0_2.pets_not_available
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        else
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = A0_2.pets
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        end
        L14_2 = L13_2.is_defend
        if L14_2 then
          L14_2 = A0_2.is_resurrect_available
          if L14_2 then
            L14_2 = true
          end
          A0_2._has_dead = L14_2
        end
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = A0_2.pets
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.gs
    L3_3 = A1_3.gs
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = A0_2.pets_not_available
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.gs
    L3_3 = A1_3.gs
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
end

L8_1.create_available_pets = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_defend
  if not L2_2 then
    L2_2 = A1_2.is_available
    L2_2 = not L2_2
  end
  return L2_2
end

L8_1.is_hero_locked = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_event_squad
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2[1]
  if not L2_2 then
    L2_2 = L5_1.instance
    L2_2 = L2_2.depths_chaos
    L3_2 = L2_2
    L2_2 = L2_2.get_user_old_squad
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
  end
  return L1_2
end

L8_1.get_saved_squad = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.action_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L8_1.event_is_active = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_action_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = L2_2.active
    if L3_2 then
      L3_2 = L2_2.end_at
      A0_2._end_action_time = L3_2
  end
  else
    A0_2._end_action_time = 0
  end
end

L8_1.set_end_time = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L5_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_event_used_units
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.need_reset
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.update_window_data
    L5_2(L6_2)
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_reset_cost
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  if L5_2 > L6_2 then
    L7_2 = L6_1.need_more_gems
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
  else
    L7_2 = L7_1.reset_cooldown
    L8_2 = {}
    L8_2.type = "reset"
    L8_2.category = "depths_chaos_used_units"
    L7_2 = L7_2(L8_2)
    L9_2 = L2_2
    L8_2 = L2_2.execute
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.spent
      L10_2 = {}
      L11_2 = L4_1.currency
      L11_2 = L11_2._tostring
      L12_2 = L7_2.currency
      L11_2 = L11_2[L12_2]
      L10_2.currency = L11_2
      L11_2 = L7_2.spent_currency
      L10_2.amount = L11_2
      L10_2.mechanics = "depths_chaos_used_units_reset"
      L11_2 = L2_2.model
      L11_2 = L11_2.user
      L11_2 = L11_2.resources
      L12_2 = L4_1.currency
      L12_2 = L12_2._tostring
      L13_2 = L7_2.currency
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

L8_1.on_resurrect_btn_click = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2.is_available
  if not L4_2 then
    A3_2 = true
  end
  L4_2 = L8_1.baseclass
  L4_2 = L4_2.fill_hero
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L8_1.fill_hero = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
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
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.heroes_list
  L2_2 = L2_2[1]
  L2_2 = A0_2.heroes_list_not_available
  L2_2 = L2_2[1]
  L2_2 = A0_2.heroes_list_season
  L2_2 = L2_2[1]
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
  L1_2 = L2_1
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

L8_1.fill_heroes = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L8_1.baseclass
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

L8_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["depths_chaos.season_separator_text"]
  return L1_2
end

L8_1.get_season_separator_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["depths_chaos.separator_text"]
  return L1_2
end

L8_1.get_separator_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["depths_chaos.lock_separator_text"]
  return L1_2
end

L8_1.get_lock_separator_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["depths_chaos.pet_lock_separator_text"]
  return L1_2
end

L8_1.get_pet_loked_text = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["depths_chaos.lock_separator_text"]
  return L1_2
end

L8_1.get_pet_separator_loked_text = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.is_available
  if not L3_2 then
    L3_2 = A2_2.is_season
    if L3_2 then
      L3_2 = TRSTR
      L3_2 = L3_2["eq_arena.lock_season_hero.popup"]
      if L3_2 then
        goto lbl_13
      end
    end
    L3_2 = TRSTR
    L3_2 = L3_2["depths_chaos.hero_lock_text"]
    ::lbl_13::
    L5_2 = A0_2
    L4_2 = A0_2.show_notification_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.check_hero_list_popup = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_available
  if not L3_2 then
    return
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.on_hero_list_click
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.on_hero_list_click = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.resurrect_panel_object
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_resurrect_panel_text
    L1_2 = L1_2(L2_2)
    L3_2 = A0_2
    L2_2 = A0_2.get_resurrect_panel_descr
    L2_2 = L2_2(L3_2)
    L3_2 = L8_1.resurrect_panel
    L4_2 = A0_2
    L5_2 = L1_2
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2.resurrect_panel_object = L3_2
  end
  L1_2 = A0_2.resurrect_panel_object
  return L1_2
end

L8_1.create_resurrect_panel = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.load_saved_heroes
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.chosen_heroes
  L1_2 = #L1_2
  L2_2 = L9_1
  if L1_2 > L2_2 then
    L1_2 = A0_2.chosen_heroes
    L1_2 = #L1_2
    L2_2 = L9_1
    L2_2 = L2_2 + 1
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = A0_2.chosen_heroes
      L5_2[L4_2] = nil
    end
  end
end

L8_1.load_saved_heroes = L11_1
return L8_1
