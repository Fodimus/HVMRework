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
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "he_hero_choose"
L10_1 = 64

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hero_event"
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/hero_choose/spaceport_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  A0_2._time = 0
  if A1_2 then
    L2_2 = A1_2.to_battle
    if L2_2 then
      goto lbl_19
    end
  end
  L2_2 = nil
  ::lbl_19::
  A0_2._to_battle = L2_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mercenary"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._to_battle
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "next_blade"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.changeWidgetSkin
    L4_2 = "nx_common_gear"
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
end

L9_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L9_1.setup_window_type = L11_1

function L11_1(A0_2, ...)
  local L1_2
end

L9_1.fill_enemies = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.heroes = L1_2
  L1_2 = {}
  A0_2.heroes_not_available = L1_2
  L1_2 = {}
  A0_2.pets = L1_2
  L1_2 = {}
  A0_2.pets_not_available = L1_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_mercenary
  L4_2 = L2_2
  L3_2 = L2_2.dump_all
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.units
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L4_1.unit_type
    L10_2 = L10_2.mercenary
    L8_2.type = L10_2
    L10_2 = L9_2.position
    L8_2.position = L10_2
    L10_2 = L9_2.role
    L8_2.role = L10_2
    L8_2.def = L9_2
    L10_2 = L1_2.hero_event
    L11_2 = L10_2
    L10_2 = L10_2.get_mercenary_gs
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.gs = L10_2
    L10_2 = L8_2.gs
    L8_2.power = L10_2
    L10_2 = L1_2.hero_event
    L11_2 = L10_2
    L10_2 = L10_2.get_mercenary_max_gs
    L12_2 = L8_2.id
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.max_gs = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.heroes
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = L1_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_user_squad
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2.unit_type
    L13_2 = L4_1.unit_type
    L13_2 = L13_2.pet
    if L12_2 == L13_2 then
      L12_2 = L4_1.unit_type
      L12_2 = L12_2.pet
      L10_2.type = L12_2
      L12_2 = L1_2.available
      L13_2 = L12_2
      L12_2 = L12_2.get_pet_max_gs
      L14_2 = L10_2.id
      L12_2 = L12_2(L13_2, L14_2)
      L10_2.max_gs = L12_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.pets
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = L4_1.unit_type
      L12_2 = L12_2.hero
      L10_2.type = L12_2
      L12_2 = L1_2.available
      L13_2 = L12_2
      L12_2 = L12_2.get_hero_max_gs
      L14_2 = L10_2.id
      L12_2 = L12_2(L13_2, L14_2)
      L10_2.max_gs = L12_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.heroes
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
    L12_2 = L11_2.position
    L10_2.position = L12_2
    L12_2 = L11_2.role
    L10_2.role = L12_2
    L10_2.def = L11_2
    L13_2 = A0_2
    L12_2 = A0_2.get_hero_gs
    L14_2 = L10_2
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.gs = L12_2
    L12_2 = L10_2.gs
    L10_2.power = L12_2
  end
end

L9_1.create_available_heroes = L11_1

function L11_1(A0_2)
  local L1_2
end

L9_1.create_available_pets = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_used
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2.id
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2.pets
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2.id
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

L9_1.get_saved_squad = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    A0_2.accepted = nil
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.do_next
  L3_2(L4_2)
end

L9_1.on_next_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.chosen_heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = {}
    L10_2 = L6_2.id
    L9_2.id = L10_2
    L10_2 = L6_2.type
    L9_2.type = L10_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = L1_2[1]
  if not L2_2 then
    return
  end
  L2_2 = A0_2.chosen_pet
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = L1_2
    L4_2 = {}
    L5_2 = A0_2.chosen_pet
    L5_2 = L5_2.id
    L4_2.id = L5_2
    L5_2 = A0_2.chosen_pet
    L5_2 = L5_2.type
    L4_2.type = L5_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = L5_1.hero_event_use_units
  L3_2 = {}
  L3_2.units = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2.accepted = true
  L4_2 = A0_2
  L3_2 = A0_2.close
  L5_2 = {}
  L6_2 = A0_2._next_sound
  L5_2.sound = L6_2
  L3_2(L4_2, L5_2)
end

L9_1.do_next = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.hero_event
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

L9_1.set_end_time = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._end_action_time
    if L2_2 then
      L2_2 = A0_2._time
      L2_2 = L2_2 + 1
      A0_2._time = L2_2
      L2_2 = L2_1.instance
      L3_2 = A0_2._end_action_time
      L5_2 = L2_2
      L4_2 = L2_2.server_time
      L4_2 = L4_2(L5_2)
      if L3_2 <= L4_2 then
        A0_2.accepted = nil
        L4_2 = A0_2
        L3_2 = A0_2.close
        L3_2(L4_2)
      end
    end
  end
end

L9_1.update = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["hero_event.hero_choose.is_dead"]
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.on_hero_list_click
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.on_hero_list_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._pet_container
  if L2_2 then
    L2_2 = A0_2._pet_container
    L2_2 = L2_2.unit
    if L2_2 then
      L2_2 = A0_2._pet_container
      L2_2 = L2_2.unit
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.show_notification_popup
        L4_2 = A1_2
        L5_2 = TRSTR
        L5_2 = L5_2["hero_event.hero_choose.is_dead"]
        L2_2(L3_2, L4_2, L5_2)
      end
      L3_2 = A0_2
      L2_2 = A0_2.show_notification_popup
      L4_2 = A1_2
      L5_2 = L8_1.get_unit_name
      L6_2 = A0_2._pet_container
      L6_2 = L6_2.unit
      L6_2 = L6_2.id
      L5_2, L6_2 = L5_2(L6_2)
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
end

L9_1.on_pet_click = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2.is_dead
  if L4_2 then
    A3_2 = true
  end
  L4_2 = L9_1.baseclass
  L4_2 = L4_2.fill_hero
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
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
end

L9_1.fill_hero = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_heroes
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["he_team.no_mercenary_in_team"]
  L1_2.caption = L2_2
end

L9_1.fill_heroes = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.create_available_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.sort_heroes
  L1_2(L2_2)
  L1_2 = {}
  A0_2.heroes_by_id = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.heroes_by_id
    L7_2 = L5_2.id
    L6_2[L7_2] = L5_2
  end
  L1_2 = ipairs
  L2_2 = A0_2.pets
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.heroes_by_id
    L7_2 = L5_2.id
    L6_2[L7_2] = L5_2
  end
end

L9_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_hero_cell.layout"
  return L1_2
end

L9_1.get_hero_layout = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/spaceport_enemy_cell.layout"
  return L1_2
end

L9_1.get_opponent_layout = L11_1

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

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.heroes
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.type
    L3_3 = A1_3.type
    if L2_3 == L3_3 then
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      L2_3 = L2_3 > L3_3
      return L2_3
    else
      L2_3 = A0_3.type
      L3_3 = L4_1.unit_type
      L3_3 = L3_3.mercenary
      if L2_3 == L3_3 then
        L2_3 = true
        return L2_3
      else
        L2_3 = A1_3.type
        L3_3 = L4_1.unit_type
        L3_3 = L3_3.mercenary
        if L2_3 == L3_3 then
          L2_3 = false
          return L2_3
        else
          L2_3 = A0_3.level
          L3_3 = A1_3.level
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      end
    end
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.sort_heroes = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit_type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = false
    return L2_2
  else
    L2_2 = A1_2.is_dead
    return L2_2
  end
end

L9_1.is_hero_locked = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L7_1.fill_layout
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_cell"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A1_2
  end
  L5_2 = A2_2
  L6_2 = {}
  L7_2 = A2_2.is_dead
  L6_2.disabled = L7_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2.is_dead
  if L3_2 then
    L3_2 = L7_1.set_dead_visible
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "hero_cell"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = A1_2
    end
    L5_2 = true
    L3_2(L4_2, L5_2)
  else
    L3_2 = L7_1.set_dead_visible
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "hero_cell"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = A1_2
    end
    L5_2 = false
    L3_2(L4_2, L5_2)
  end
  L4_2 = A1_2
  L3_2 = A1_2.updateChilds
  L3_2(L4_2)
end

L9_1.fill_pet = L11_1
return L9_1
