local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_drop_label"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "hero_event_reset"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/reset_window.layout"
  A0_2.time = 0
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "energy_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.energy_label = L1_2
  L1_2 = L3_1.configure_energy_label
  L2_2 = A0_2.energy_label
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_energy_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.next_get_time
  A0_2.next_get_time = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reset_label_descr"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["hero_event.restart_descr"]
  L4_2.caption = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_timer
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_button
  L5_2(L6_2)
end

L10_1.setup_ui = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "next_reset_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L6_2 = L4_2
  L5_2 = L4_2.get_next_reset_time
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 - L3_2
  if L6_2 <= 0 then
    L7_2 = 86400
    L8_2 = L2_1.day_of_time
    L9_2 = -L6_2
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2 + 1
    L9_2 = L8_2 * L7_2
    L6_2 = L6_2 + L9_2
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["hero_event.restart_at"]
  L10_2 = "#0fe7ff"
  L11_2 = L2_1.timediff_tostring
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 .. L11_2
  L8_2.time = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L1_2.caption = L7_2
  L7_2 = A0_2.next_get_time
  if L3_2 > L7_2 then
    A0_2.need_reload = true
  end
end

L10_1.update_timer = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "restart"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_reset_cost
  L7_2 = L2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_energy
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 > L7_2 then
    L8_2 = L8_1.colors
    L8_2 = L8_2.insufficient
    if L8_2 then
      goto lbl_26
    end
  end
  L8_2 = ""
  ::lbl_26::
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["paragon.restart_format"]
  L12_2 = L8_2
  L13_2 = L5_2
  L14_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L10_2.cost = L12_2
  L12_2 = TRSTR
  L12_2 = L12_2.icon_energy
  L10_2.currency = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L4_2.caption = L9_2
end

L10_1.update_button = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
  L2_2 = A0_2.need_reload
  if L2_2 then
    A0_2.need_reload = nil
    L3_2 = A0_2
    L2_2 = A0_2.setup_ui
    L2_2(L3_2)
  end
end

L10_1.update = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L6_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L6_2 = L4_2
  L5_2 = L4_2.get_reset_cost
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = L2_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_energy
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 > L7_2 then
    L8_2 = L3_1.add_energy
    L8_2()
    return
  end
  L8_2 = nil
  L9_2 = L2_2.hero_event
  L10_2 = L9_2
  L9_2 = L9_2.current_map_is_finished
  L9_2 = L9_2(L10_2)
  if not L9_2 then
    L9_2 = L2_2.hero_event
    L10_2 = L9_2
    L9_2 = L9_2.get_all_units_in_squad
    L9_2 = L9_2(L10_2)
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.is_dead
      if not L15_2 then
        L8_2 = true
        break
      end
    end
  end
  if L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["hero_event.restart_alert"]
    L10_2 = L7_1.show
    L11_2 = {}
    L11_2.text = L9_2
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["hero_event.restart"]
    L12_2.text = L13_2
    
    function L13_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.do_restart
      L0_3(L1_3)
    end
    
    L12_2.on = L13_2
    L11_2.ok = L12_2
    L12_2 = {}
    L12_2.red = true
    L11_2.cancel = L12_2
    L10_2(L11_2)
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.do_restart
  L9_2(L10_2)
end

L10_1.on_restart_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L6_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L4_2 = L2_2
  L3_2 = L2_2.get_current_level
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.find_last_win_point
  L4_2 = L4_2(L5_2)
  if 0 < L4_2 then
    L5_2 = L2_2[L4_2]
    L6_2 = L5_2
    L5_2 = L5_2.dump
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = {}
  L6_2 = {}
  L5_2.def = L6_2
  ::lbl_18::
  L6_2 = 0
  L7_2 = L1_2.hero_event
  L8_2 = L7_2
  L7_2 = L7_2.get_all_units_in_squad
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_dead
    if not L13_2 then
      L13_2 = L12_2.unit_type
      L14_2 = L4_1.unit_type
      L14_2 = L14_2.pet
      if L13_2 ~= L14_2 then
        L6_2 = L6_2 + 1
      end
    end
  end
  L9_2 = L1_2
  L8_2 = L1_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L5_1.reset_cooldown
  L10_2 = {}
  L10_2.type = "restart"
  L10_2.category = "he"
  L9_2 = L9_2(L10_2)
  L11_2 = L1_2
  L10_2 = L1_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.spent
    L12_2 = {}
    L13_2 = L4_1.reward_type
    L13_2 = L13_2._tostring
    L14_2 = L9_2.currency
    L13_2 = L13_2[L14_2]
    L12_2.currency = L13_2
    L13_2 = L9_2.spent_currency
    L12_2.amount = L13_2
    L13_2 = {}
    L14_2 = "hero_event"
    L13_2.k1 = "restart_hero_event"
    L13_2[1] = L14_2
    L12_2.mechanics = L13_2
    L13_2 = L1_2.model
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.get_energy
    L15_2 = L8_2
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.value = L13_2
    L10_2(L11_2, L12_2)
    L10_2 = L1_2.hero_event
    L11_2 = L10_2
    L10_2 = L10_2.get_league_info
    L10_2, L11_2 = L10_2(L11_2)
    L12_2 = application
    L12_2 = L12_2.stat
    L13_2 = L12_2
    L12_2 = L12_2.send_event
    L14_2 = "restart_hero_event"
    L15_2 = {}
    L16_2 = "hero_event"
    L15_2.k1 = L3_2
    L17_2 = L5_2.def
    L17_2 = L17_2.line
    L15_2.k3 = L17_2
    L15_2.k4 = L10_2
    L15_2.k5 = L11_2
    L15_2.count = L6_2
    L15_2[1] = L16_2
    L12_2(L13_2, L14_2, L15_2)
    A0_2.accepted = true
    L13_2 = A0_2
    L12_2 = A0_2.close
    L12_2(L13_2)
  end
end

L10_1.do_restart = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.energy_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1
return L10_1
