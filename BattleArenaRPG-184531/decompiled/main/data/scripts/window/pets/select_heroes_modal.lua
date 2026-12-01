local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "assignments_hero_choose"
L9_1 = 52

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = "assignments"
  L3_2(L4_2, L5_2)
  A0_2.layout = "ui/pets/select_heroes_window.layout"
  L3_2 = {}
  L4_2 = {}
  L4_2.layout = "ui/hero_choose/middle_panel.layout"
  L3_2[1] = L4_2
  A0_2.layout_subitems = L3_2
  A0_2._task_def = A1_2
  A0_2.is_resurrect_available = false
  A0_2._task = A2_2
  L3_2 = A0_2._task_def
  L3_2 = L3_2.expires_at
  A0_2._expires_at = L3_2
  A0_2._timer = 0
end

L8_1._init = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mercenary"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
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

L8_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L9_1
  return L1_2
end

L8_1.get_delegate_size = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.assignments
  L4_2 = L2_2
  L3_2 = L2_2.get_used_defenders_map
  L5_2 = A0_2._task_def
  L5_2 = L5_2.task_id
  L3_2 = L3_2(L4_2, L5_2)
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
        L12_2 = L8_2
        L11_2 = L8_2.dump
        L11_2 = L11_2(L12_2)
        L12_2 = L4_1.instance
        L13_2 = L12_2
        L12_2 = L12_2.server_time
        L12_2 = L12_2(L13_2)
        L11_2.selected_at = L12_2
        L11_2.id = L9_2
        L12_2 = L3_1.unit_type
        L12_2 = L12_2.hero
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L11_2.def = L10_2
        L13_2 = A0_2
        L12_2 = A0_2.get_hero_gs
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L12_2 = L4_1.instance
        L12_2 = L12_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_hero_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2[L9_2]
        L11_2.is_defender = L12_2
        L12_2 = L2_2.is_hero_available
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L12_2 = A0_2._task
        L13_2 = L12_2
        L12_2 = L12_2.check_hero_power
        L14_2 = L11_2
        L15_2 = L4_1.instance
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L12_2 = not L12_2 or L12_2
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

L8_1.create_available_heroes = L10_1

function L10_1(A0_2, A1_2)
end

L8_1.create_available_pets = L10_1

function L10_1(A0_2)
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
end

L8_1.setup_window_type = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.assignments
  L3_2 = L1_2
  L2_2 = L1_2.get_task
  L4_2 = A0_2._task_def
  L4_2 = L4_2.task_id
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_defenders
  return L3_2(L4_2)
end

L8_1.get_saved_squad = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.chosen_heroes = L1_2
  L1_2 = A0_2._task_def
  L1_2 = L1_2.defenders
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
      L9_2 = L9_2.hero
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
    elseif L7_2 then
      L8_2 = L7_2.type
      L9_2 = L3_1.unit_type
      L9_2 = L9_2.pet
      if L8_2 == L9_2 then
        A0_2.chosen_pet = L7_2
      end
    end
  end
  L2_2 = L6_1.sort_hero_list
  L3_2 = A0_2.chosen_heroes
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L8_1.load_saved_heroes = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_locked
  if L3_2 then
    L3_2 = A1_2.is_defender
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.on_hero_list_click
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  ::lbl_13::
end

L8_1.on_hero_list_click = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.is_defender
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["assignments.hero_choose.is_defender"]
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
    L8_2 = L8_2["assignments.min_hero_format"]
    L9_2 = A0_2._task_def
    L9_2 = L9_2.power
    L10_2 = "%"
    L9_2 = L9_2 .. L10_2
    L7_2.power = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L8_1.try_select_hero = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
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
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L8_2 = A2_2.is_locked
    if not L8_2 then
      L8_2 = A2_2.is_defender
    end
  end
  L7_2.disabled = L8_2
  L4_2(L5_2, L6_2, L7_2)
end

L8_1.fill_hero = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.heroes_not_available
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    if L6_2 then
      L6_2 = L5_2.type
      L7_2 = L3_1.unit_type
      L7_2 = L7_2.hero
      if L6_2 == L7_2 then
        L6_2 = A0_2.heroes_by_id
        L7_2 = L5_2.id
        L6_2[L7_2] = L5_2
      else
        L6_2 = L5_2.type
        L7_2 = L3_1.unit_type
        L7_2 = L7_2.mercenary
        if L6_2 == L7_2 then
          L6_2 = A0_2.heroes_by_id
          L6_2.mercenary = L5_2
        end
      end
    end
  end
  L1_2 = ipairs
  L2_2 = A0_2.pets_not_available
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.heroes_by_id
    L7_2 = L5_2.id
    L6_2[L7_2] = L5_2
  end
end

L8_1.fill_data = L10_1

function L10_1(A0_2, A1_2)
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
    L2_3 = A0_3.type
    L3_3 = L3_1.unit_type
    L3_3 = L3_3.mercenary
    if L2_3 == L3_3 then
      L2_3 = true
      return L2_3
    else
      L2_3 = A1_3.type
      L3_3 = L3_1.unit_type
      L3_3 = L3_3.mercenary
      if L2_3 == L3_3 then
        L2_3 = false
        return L2_3
      else
        L2_3 = A0_3.gs
        L3_3 = A1_3.gs
        L2_3 = L2_3 > L3_3
        return L2_3
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L8_1.sort_heroes = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["assignments.accepte_task.separator_text"]
  return L1_2
end

L8_1.get_separator_text = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/hero_items.layout"
  return L1_2
end

L8_1.get_delegate_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
end

L8_1.set_next_btn_enabled = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.stateSelected
  if L2_2 then
    L3_2 = {}
    L4_2 = pairs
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
    L3_2 = A0_2.lock_reason
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L7_2 = "assignments.cannt_accepte_task."
      L8_2 = A0_2.lock_reason
      L7_2 = L7_2 .. L8_2
      L6_2 = L6_2[L7_2]
      L3_2(L4_2, L5_2, L6_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["islands.hero_choose.need_hero"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L8_1.on_next_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.chosen_heroes
  if not L3_2 then
    L3_2 = {}
  end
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

L8_1.get_defenders = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.check_requests
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L8_1.baseclass
    L3_2 = L3_2.do_next
    L4_2 = A0_2
    L3_2(L4_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.set_next_btn_enabled
    L5_2 = false
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = w
    L6_2 = TRSTR
    L7_2 = "assignments.cannt_accepte_task."
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L8_1.do_next = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_defenders
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L4_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.heroes
    L9_2 = L9_2[L8_2]
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L13_2 = L9_2
    L12_2 = L9_2.dump
    L12_2, L13_2 = L12_2(L13_2)
    L10_2(L11_2, L12_2, L13_2)
  end
  L4_2 = A0_2._task
  L5_2 = L4_2
  L4_2 = L4_2.check_requests
  L6_2 = L3_2
  L7_2 = L4_1.instance
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  if L4_2 or not L5_2 then
    L6_2 = nil
  end
  A0_2.lock_reason = L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L8_1.check_requests = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update_chosen_list
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_requests
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.set_next_btn_enabled
    L6_2 = false
    L4_2(L5_2, L6_2)
  end
end

L8_1.update_chosen_list = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._timer
  L2_2 = L2_2 - A1_2
  A0_2._timer = L2_2
  L2_2 = A0_2._timer
  if L2_2 <= 0 then
    L2_2 = A0_2._timer
    L2_2 = L2_2 + 1
    A0_2._timer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L8_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._expires_at
  L2_2 = L2_2 - L1_2
  if L2_2 <= 0 then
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
      goto lbl_22
    end
  end
  L4_2 = "#ff0000"
  ::lbl_22::
  if 3600 <= L2_2 then
    L5_2 = A0_2.timer_panel
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "time"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L7_2 = L7_1.timediff_tostring
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  else
    L5_2 = A0_2.timer_panel
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "time"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L7_2 = L7_1.format_time
    L8_2 = L2_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
end

L8_1.update_timer = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.pets_enabled = L10_1
return L8_1
