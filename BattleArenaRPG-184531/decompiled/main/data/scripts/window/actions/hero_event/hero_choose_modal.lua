local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "he_hero_choose"
L12_1 = L0_1.class
L12_1 = L12_1()

function L13_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.window = A1_2
  A0_2.widgetType = 3
  A0_2.size = 38
  A0_2.caption = A2_2
  A0_2.descr = A3_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "Widget"
  L5_2 = "nx_common_panel"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 2
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L9_2 = L9_2 - 12
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L10_2 = L10_2 - 2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Left"
  L7_2 = L7_2(L8_2)
  L8_2 = "resurrect_panel"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = MyGUI
  L3_2 = L3_2.Colour
  L4_2 = "#969696"
  L3_2 = L3_2(L4_2)
  L2_2.colour = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.createWidget
  L5_2 = "XButton"
  L6_2 = "nx_common_gold_button"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 200
  L9_2 = 4
  L10_2 = 150
  L11_2 = 30
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2.parse
  L9_2 = "Right"
  L8_2 = L8_2(L9_2)
  L9_2 = MyGUI
  L9_2 = L9_2.WidgetStyle
  L9_2 = L9_2.Overlapped
  L10_2 = "resurrect_btn"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L2_2
  L4_2 = L2_2.createWidget
  L6_2 = "TextWidget"
  L7_2 = "nx_label_h4"
  L8_2 = MyGUI
  L8_2 = L8_2.IntCoord
  L9_2 = 6
  L10_2 = 2
  L11_2 = 90
  L12_2 = 30
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = MyGUI
  L9_2 = L9_2.Align
  L9_2 = L9_2.parse
  L10_2 = "Left"
  L9_2 = L9_2(L10_2)
  L10_2 = ""
  L11_2 = "resurrect_timer"
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L4_2
  L5_2 = L4_2.setProperty
  L7_2 = "TextAlign"
  L8_2 = "Left VCenter"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.caption
  L3_2.caption = L5_2
  L5_2 = A0_2.descr
  L4_2.caption = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.window
    L2_3 = L1_3
    L1_3 = L1_3.on_resurrect_btn_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
  return L2_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.updateWidget = L13_1
L11_1.resurrect_panel = L12_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "hero_event"
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/hero_choose/window.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/middle_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  A0_2._time = 0
  L1_2 = L3_1.hero_event_settings
  L1_2 = L1_2.start_units
  A0_2._max_heroes = L1_2
  A0_2.is_resurrect_available = true
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.set_end_time
  L1_2(L2_2)
end

L11_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L11_1.setup_window_type = L13_1

function L13_1(A0_2, ...)
  local L1_2
end

L11_1.fill_enemies = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.hero_event_used_units
  return L1_2
end

L11_1.get_event_used_units = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  A0_2.heroes = L2_2
  L2_2 = {}
  A0_2.season_heroes = L2_2
  L2_2 = {}
  A0_2.heroes_not_available = L2_2
  L2_2 = L2_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_event_used_units
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  A0_2._has_dead = nil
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
        L13_2 = L9_2
        L12_2 = L9_2.dump
        L12_2 = L12_2(L13_2)
        L13_2 = L2_2.hero_event
        L14_2 = L13_2
        L13_2 = L13_2.path_unit_proto
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L13_2 = L4_1.unit_type
        L13_2 = L13_2.hero
        L12_2.type = L13_2
        L13_2 = L11_2.position
        L12_2.position = L13_2
        L13_2 = L11_2.role
        L12_2.role = L13_2
        L12_2.def = L11_2
        L14_2 = A0_2
        L13_2 = A0_2.get_hero_gs
        L15_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L13_2 = L2_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_hero_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L14_2 = L3_2
        L13_2 = L3_2.unit_is_used
        L15_2 = L10_2
        L16_2 = L4_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L12_2.is_defend = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.heroes
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L13_2 = L12_2.is_defend
        if L13_2 then
          L13_2 = A0_2.is_resurrect_available
          if L13_2 then
            L13_2 = true
          end
          A0_2._has_dead = L13_2
        end
      end
    end
  end
end

L11_1.create_available_heroes = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  A0_2.pets = L2_2
  L2_2 = {}
  A0_2.pets_not_available = L2_2
  L2_2 = L2_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_event_used_units
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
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
        L13_2 = L9_2
        L12_2 = L9_2.dump
        L12_2 = L12_2(L13_2)
        L13_2 = L4_1.unit_type
        L13_2 = L13_2.pet
        L12_2.type = L13_2
        L12_2.def = L11_2
        L14_2 = A0_2
        L13_2 = A0_2.get_hero_gs
        L15_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.gs = L13_2
        L13_2 = L12_2.gs
        L12_2.power = L13_2
        L13_2 = L2_2.available
        L14_2 = L13_2
        L13_2 = L13_2.get_pet_max_gs
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.max_gs = L13_2
        L14_2 = L3_2
        L13_2 = L3_2.unit_is_used
        L15_2 = L10_2
        L16_2 = L4_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L12_2.is_defend = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.pets
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L13_2 = L12_2.is_defend
        if L13_2 then
          L13_2 = A0_2.is_resurrect_available
          if L13_2 then
            L13_2 = true
          end
          A0_2._has_dead = L13_2
        end
      end
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = A0_2.pets
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.gs
    L3_3 = A1_3.gs
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
end

L11_1.create_available_pets = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.hero_event
  L2_2 = L1_2
  L1_2 = L1_2.get_user_squad
  return L1_2(L2_2)
end

L11_1.get_event_squad = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_event_squad
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2[1]
  if not L2_2 then
    L2_2 = L2_1.instance
    L2_2 = L2_2.hero_event
    L3_2 = L2_2
    L2_2 = L2_2.get_user_old_squad
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
  end
  return L1_2
end

L11_1.get_saved_squad = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_event_squad
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2[1]
    A1_2 = not L3_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = A1_2
end

L11_1.set_next_btn_enabled = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.action_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L11_1.event_is_active = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.event_is_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    A0_2.accepted = nil
    return
  end
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.chosen_heroes
    L2_2 = #L2_2
    L3_2 = A0_2._max_heroes
    if L2_2 < L3_2 then
      L2_2 = L5_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["team.you_can_add_more_heroes"]
      L3_2.text = L4_2
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2.TO_BATTLE
      L4_2.text = L5_2
      
      function L5_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_alert
        L0_3(L1_3)
      end
      
      L4_2.on = L5_2
      L3_2.ok = L4_2
      L4_2 = {}
      L4_2.red = true
      L3_2.cancel = L4_2
      L2_2 = L2_2(L3_2)
      A0_2._mb = L2_2
      return
    end
    L3_2 = A0_2
    L2_2 = A0_2.show_alert
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.get_event_squad
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2[1]
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["hero_event.have_team"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L11_1.on_next_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["hero_event.set_team.alert_text"]
  L2_2.text = L3_2
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.TO_BATTLE
  L3_2.text = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.do_next
    L0_3(L1_3)
  end
  
  L3_2.on = L4_2
  L2_2.ok = L3_2
  L3_2 = {}
  L3_2.red = true
  L2_2.cancel = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._mb = L1_2
end

L11_1.show_alert = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L3_2 = {}
  L4_2 = A0_2._next_sound
  L3_2.sound = L4_2
  L1_2(L2_2, L3_2)
end

L11_1.do_next = L13_1

function L13_1(A0_2)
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

L11_1.set_end_time = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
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

L11_1.update = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_defend
  if L3_2 then
    return
  end
  L3_2 = A0_2.chosen_heroes
  L3_2 = #L3_2
  L4_2 = A0_2._max_heroes
  if L3_2 >= L4_2 then
    L3_2 = A1_2.is_chosen
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A2_2
      L6_2 = TRSTR
      L6_2 = L6_2["hire.alert.squad_is_full"]
      L3_2(L4_2, L5_2, L6_2)
      return
    end
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.on_hero_list_click
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.on_hero_list_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.create_chosen_items
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._max_heroes
  L1_2 = L1_2 + 1
  L2_2 = 5
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.chosen_heroes_items
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L6_2 = L5_2.placeholder
      L7_2 = L6_2
      L6_2 = L6_2.createWidget
      L8_2 = "Widget"
      L9_2 = "ng_hero_info_lock"
      L10_2 = MyGUI
      L10_2 = L10_2.IntCoord
      L11_2 = 6
      L12_2 = 6
      L13_2 = 32
      L14_2 = 32
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L11_2 = MyGUI
      L11_2 = L11_2.Align
      L11_2 = L11_2()
      L12_2 = ""
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L6_2 = L5_2.placeholder
      L7_2 = L6_2
      L6_2 = L6_2.eventMouseButtonClick
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.show_notification_popup
        L2_3 = L5_2.placeholder
        L3_3 = L0_1.format
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3["hero_event.set_team.max_units"]
        L6_3 = A0_2._max_heroes
        L4_3.count = L6_3
        L4_3[1] = L5_3
        L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      end
      
      L6_2(L7_2, L8_2)
    end
  end
end

L11_1.create_chosen_items = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_defend
  return L2_2
end

L11_1.is_hero_locked = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.is_defend
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["paragon.used"]
    L3_2(L4_2, L5_2, L6_2)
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
  L3_2 = A1_2.is_defend
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["paragon.used"]
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L11_1.try_select_hero = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A2_2.is_defend
  if L4_2 then
    A3_2 = true
  end
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.fill_hero
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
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

L11_1.fill_hero = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.is_defend
  if L3_2 then
    L3_2 = L7_1.set_dead_visible
    L4_2 = A1_2
    L5_2 = true
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.findSkinWidget
    L5_2 = "died"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "died"
      L3_2 = L3_2(L4_2, L5_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.get_pet_defender_text
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L3_2 = L7_1.set_dead_visible
    L4_2 = A1_2
    L5_2 = false
    L3_2(L4_2, L5_2)
  end
end

L11_1.set_pet_not_dead = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L2_1.instance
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
    L7_2 = L9_1.need_more_gems
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
  else
    L7_2 = L10_1.reset_cooldown
    L8_2 = {}
    L8_2.type = "reset"
    L8_2.category = "he_used_units"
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
      L10_2.mechanics = "he_used_units_reset"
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

L11_1.on_resurrect_btn_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_event_used_units
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["units_choose.resurrect"]
  L8_2 = L2_2
  L7_2 = L2_2.get_reset_cost
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.cost = L7_2
  L5_2[1] = L6_2
  return L4_2(L5_2)
end

L11_1.get_resurrect_panel_text = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_event_used_units
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.state
  L4_2 = L4_2.next_reset
  L5_2 = L4_2 - L3_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = TRSTR
  L6_2 = L6_2["dungeon.update_timer"]
  L7_2 = "\n"
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["#{clock_battle_icon}"]
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = "#0FE7FF "
  L10_2 = L8_1.timediff_tostring
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L11_2 = "#FFFFFF"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  return L6_2
end

L11_1.get_resurrect_panel_descr = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["paragon.used"]
  return L1_2
end

L11_1.get_pet_defender_text = L13_1
return L11_1
