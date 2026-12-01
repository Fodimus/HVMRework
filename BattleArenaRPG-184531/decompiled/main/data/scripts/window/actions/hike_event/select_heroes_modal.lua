local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.pets.select_heroes_modal"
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
L8_1.name = "hike_hero_choose"
L8_1.parent_visible = true

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = L8_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  A0_2._action_end_at = A3_2
  A0_2._timer = 0
  A0_2._window = A4_2
end

L8_1._init = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_mod_tags
  L1_2(L2_2)
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_mod_info
  L1_2(L2_2)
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

L8_1.on_show = L9_1

function L9_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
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
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._action_end_at
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._window
  L2_2 = L1_2
  L1_2 = L1_2.on_screen_resize
  L1_2(L2_2)
end

L8_1.on_screen_resize = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  A0_2._sp_tags = L1_2
  L1_2 = A0_2._sp_tags
  L2_2 = L3_1.valid_battle_tags
  L3_2 = A0_2._task_def
  L3_2 = L3_2.tag
  L2_2 = L2_2[L3_2]
  L1_2[L2_2] = true
end

L8_1.fill_mod_tags = L9_1

function L9_1(A0_2)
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
      L9_2 = images
      L9_2 = L9_2.icons
      L9_2 = L9_2.arrow_up_new
      L8_2.image = L9_2
    end
  end
end

L8_1.update_mod_info = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_cell.layout"
  return L1_2
end

L8_1.get_hero_layout = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_items.layout"
  return L1_2
end

L8_1.get_delegate_layout = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "arrow"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
    L5_2 = ipairs
    L6_2 = A2_2.def
    L6_2 = L6_2.tags
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2._sp_tags
      if L10_2 then
        L10_2 = A0_2._sp_tags
        L10_2 = L10_2[L9_2]
      end
      if L10_2 then
        L4_2.visible = true
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.arrow_up_new
        L4_2.image = L11_2
      end
    end
  end
end

L8_1.fill_hero = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.hike_assignments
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

L8_1.create_available_heroes = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hike_event
  L1_2 = L1_2.hike_assignments
  L3_2 = L1_2
  L2_2 = L1_2.get_task
  L4_2 = A0_2._task_def
  L4_2 = L4_2.task_id
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_defenders
  return L3_2(L4_2)
end

L8_1.get_saved_squad = L9_1

function L9_1(A0_2)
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

L8_1.load_saved_heroes = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.on_hero_list_click = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.try_select_hero = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["assignments.accepte_task.separator_text"]
  return L1_2
end

L8_1.get_separator_text = L9_1

function L9_1(A0_2, A1_2)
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
      L7_2 = "hike_assignments.cannt_accepte_task."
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

L8_1.on_next_MouseButtonClick = L9_1

function L9_1(A0_2)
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
    L7_2 = "hike_assignments.cannt_accepte_task."
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L8_1.do_next = L9_1
return L8_1
