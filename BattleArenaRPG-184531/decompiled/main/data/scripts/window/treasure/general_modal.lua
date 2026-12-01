local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.treasure.treasure_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.modal_base"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.season_battle.reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.rules_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.actions"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.challenge.all_rewards_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.money_get"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L8_1
L15_1 = L15_1(L16_1)
L15_1.name = "treasure_modal"
L15_1.s_none = "none"
L15_1.s_active = "active"
L15_1.s_ready = "ready"
L15_1.s_black_spot = "black_spot"

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/treasure/general_window.layout"
  A0_2._time = 0
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.get_treasure_season
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.treasure
  A0_2._model = L3_2
  if L2_2 then
    L3_2 = A0_2._model
    L3_2 = L3_2.state
    L3_2 = L3_2.season
    if L2_2 == L3_2 then
      L3_2 = L2_1.treasure_seasons
      L3_2 = L3_2.by_id
      L3_2 = L3_2[L2_2]
      A0_2._season = L3_2
      L3_2 = A0_2._season
      L3_2 = L3_2.reskin
      A0_2._reskin = L3_2
      L3_2 = A0_2._season
      L3_2 = L3_2.reskin_icon
      A0_2._reskin_icon = L3_2
      L3_2 = A0_2._season
      L3_2 = L3_2.reskin_text
      A0_2._reskin_text = L3_2
      L3_2 = L1_1.instance
      L4_2 = L3_2
      L3_2 = L3_2.set_user_profile_data
      L5_2 = "last_treasure_season"
      L6_2 = L2_2
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L10_1
  L4_2 = A0_2.root
  L5_2 = "treasure"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.sb_popup = L3_2
  L3_2 = L4_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/baloon_title.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.popup = L3_2
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2.treasure_tab = L3_2
  L3_2 = A0_2.treasure_tab
  L4_2 = L3_2
  L3_2 = L3_2.on_show
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "treasure_title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "action.treasure_"
  L6_2 = A0_2._reskin_text
  L7_2 = ".title"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L3_2 = L13_1
  L4_2 = A0_2.root
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.all_rewards_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_network_state
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_action
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_state
  L3_2(L4_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._model
  L2_2 = L1_2
  L1_2 = L1_2.battle_is_started
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._model
    L2_2 = L1_2
    L1_2 = L1_2.is_ready
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.change_state
      L3_2 = A0_2.s_ready
      L1_2(L2_2, L3_2)
    else
      L1_2 = A0_2._model
      L2_2 = L1_2
      L1_2 = L1_2.have_black_spot
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.change_state
        L3_2 = A0_2.s_black_spot
        L1_2(L2_2, L3_2)
      else
        L2_2 = A0_2
        L1_2 = A0_2.change_state
        L3_2 = A0_2.s_active
        L1_2(L2_2, L3_2)
      end
    end
  else
    L2_2 = A0_2
    L1_2 = A0_2.change_state
    L3_2 = A0_2.s_none
    L1_2(L2_2, L3_2)
  end
end

L15_1.update_state = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._state
  if L2_2 then
    L2_2 = A0_2._state
    if L2_2 == A1_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_current_state
      L2_2(L3_2)
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = A0_2.name
  L4_2 = "change_state"
  L5_2 = tostring
  L6_2 = A0_2._state
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._state = A1_2
  L2_2 = A0_2.treasure_tab
  if L2_2 then
    L2_2 = A0_2.treasure_tab
    L3_2 = L2_2
    L2_2 = L2_2.update_state
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L15_1.change_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = A0_2.name
  L3_2 = "update_current_state"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.treasure_tab
  if L1_2 then
    L1_2 = A0_2.treasure_tab
    L2_2 = L1_2
    L1_2 = L1_2.update_current_state
    L3_2 = A0_2._state
    L1_2(L2_2, L3_2)
  end
end

L15_1.update_current_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.attempts_time = nil
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.get_treasure_season
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.treasure
  A0_2._model = L3_2
  if L2_2 then
    L3_2 = A0_2._model
    L3_2 = L3_2.state
    L3_2 = L3_2.season
    if L2_2 == L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_data
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.update_network_state
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.update_state
      L3_2(L4_2)
      L3_2 = A0_2.treasure_tab
      if L3_2 then
        L3_2 = A0_2.treasure_tab
        L4_2 = L3_2
        L3_2 = L3_2.on_show_modal
        L3_2(L4_2)
      end
  end
  else
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
  end
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.attempts_time
  if L2_2 then
    L2_2 = A0_2.attempts_time
    if not (L2_2 <= 0) then
      goto lbl_14
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_attempts_panel
  L2_2(L3_2)
  ::lbl_14::
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 < L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.check_action
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_network_state
    L2_2(L3_2)
    L2_2 = A0_2.attempts_time
    L2_2 = L2_2 - 1
    A0_2.attempts_time = L2_2
  end
  L2_2 = A0_2._new_group
  if L2_2 then
    L2_2 = A0_2._new_group
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.treasure_tab
  if L2_2 then
    L2_2 = A0_2.treasure_tab
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_locked
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if L3_2 then
    L3_2 = L2_2.end_at
    L3_2 = L2_2.end_at
    L3_2 = L1_2 < L3_2 and L3_2
  end
  if L3_2 and 0 < L3_2 then
  else
    A0_2._need_close = true
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_attempts_panel
  L4_2(L5_2)
end

L15_1.check_action = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.sb_popup
  if L1_2 then
    L1_2 = A0_2.sb_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2._new_phase
  if L1_2 then
    L1_2 = A0_2._new_phase
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.treasure
  A0_2._model = L1_2
  L1_2 = A0_2._model
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  A0_2._season = L1_2
  L1_2 = A0_2._season
  if L1_2 then
    L1_2 = A0_2._season
    L1_2 = L1_2.reskin
    A0_2._reskin = L1_2
    L1_2 = A0_2._season
    L1_2 = L1_2.reskin_icon
    A0_2._reskin_icon = L1_2
    L1_2 = A0_2._season
    L1_2 = L1_2.reskin_text
    A0_2._reskin_text = L1_2
  end
  L1_2 = A0_2.treasure_tab
  if L1_2 then
    L1_2 = A0_2.treasure_tab
    L2_2 = L1_2
    L1_2 = L1_2.update_data_wnd
    L1_2(L2_2)
  end
end

L15_1.update_data = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_data
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.check_action
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_state
    L2_2(L3_2)
    return
  end
end

L15_1.process_events = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L4_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.error_msg_popup = L2_2
  end
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2.center = true
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_error_msg = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2.is_lock = true
end

L15_1.lock = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2.is_lock = nil
end

L15_1.unlock = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_lock
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L15_1.is_locked = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.treasure_tab
  if L2_2 then
    L2_2 = A0_2.treasure_tab
    L3_2 = L2_2
    L2_2 = L2_2.update_road
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L15_1.update_road = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.treasure_tab
  if L1_2 then
    L1_2 = A0_2.treasure_tab
    L2_2 = L1_2
    L1_2 = L1_2.update_trophy_road
    L1_2(L2_2)
  end
end

L15_1.update_trophy_road = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.lock
  L2_2(L3_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2._model
    L1_3 = L0_3
    L0_3 = L0_3.is_action_active
    L2_3 = L1_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.server_time
    L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    if not L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.unlock
      L1_3(L2_3)
      return
    end
    L1_3 = L7_1.treasure_start
    L2_3 = {}
    L1_3 = L1_3(L2_3)
    L2_3 = L1_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.execute_drop
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L1_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.force_commit
      L5_3 = false
      L3_3(L4_3, L5_3)
      L3_3 = L1_1.instance
      L4_3 = L3_3.model
      L4_3 = L4_3.treasure
      L5_3 = L4_3
      L4_3 = L4_3.get_attempts
      L7_3 = L3_3
      L6_3 = L3_3.server_time
      L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3)
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.spent
      L7_3 = {}
      L7_3.currency = "treasure_attempts"
      L7_3.amount = 1
      L7_3.value = L4_3
      L8_3 = {}
      L9_3 = "treasure"
      L8_3[1] = L9_3
      L7_3.mechanics = L8_3
      L5_3(L6_3, L7_3)
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.send_event
      L7_3 = "battle_start"
      L8_3 = {}
      L9_3 = "treasure"
      L8_3[1] = L9_3
      L5_3(L6_3, L7_3, L8_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_state
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_road
      L7_3 = true
      L5_3(L6_3, L7_3)
      L5_3 = A1_2
      L6_3 = L5_3
      L5_3 = L5_3.on_start
      L5_3(L6_3)
      L5_3 = ui_event_sound
      L6_3 = "ash_poof_01"
      L5_3(L6_3)
    else
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_data
      L3_3(L4_3)
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.unlock
    L3_3(L4_3)
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.try_start = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.lock
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2._model
    L0_3 = L0_3.state
    L0_3 = L0_3.level
    L0_3 = L0_3 - 1
    L1_3 = L7_1.complete_treasure
    L2_3 = {}
    L1_3 = L1_3(L2_3)
    L2_3 = L1_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.execute_drop
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L1_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.force_commit
      L5_3 = false
      L3_3(L4_3, L5_3)
      L3_3 = application
      L3_3 = L3_3.stat
      L4_3 = L3_3
      L3_3 = L3_3.send_event
      L5_3 = "battle_win"
      L6_3 = {}
      L7_3 = "treasure"
      L6_3.count = L0_3
      L6_3[1] = L7_3
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = L6_1.stat_rewards
      L4_3 = L1_3.rewards
      L5_3 = {}
      L6_3 = "treasure"
      L5_3[1] = L6_3
      L6_3 = {}
      L6_3.mechanics = "treasure"
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.show_rewards_window
      L5_3 = L1_3
      L6_3 = L2_3
      L3_3(L4_3, L5_3, L6_3)
    else
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.update_data
      L3_3(L4_3)
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.update_state
    L3_3(L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.unlock
    L3_3(L4_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.try_complete = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.lock
  L3_2(L4_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_load_interface
    L0_3(L1_3)
    L0_3 = L1_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.sync_commit
    L2_3 = nil
    L0_3 = L0_3(L1_3, L2_3)
    if not L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.hide_load_interface
      L1_3(L2_3)
      L1_3 = A1_2
      L2_3 = L1_3
      L1_3 = L1_3.on_failed_click
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_state
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.unlock
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_error_msg
      L3_3 = TRSTR
      L3_3 = L3_3["chat.item_transfer_error.http"]
      L1_3(L2_3, L3_3)
      return
    end
    L1_3 = A0_2._model
    L2_3 = L1_3
    L1_3 = L1_3.is_action_active
    L3_3 = L1_1.instance
    L4_3 = L3_3
    L3_3 = L3_3.server_time
    L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    if not L1_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.hide_load_interface
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.unlock
      L2_3(L3_3)
      return
    end
    L2_3 = L1_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L7_1.treasure_level_play
    L5_3 = {}
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    if L2_3 and L3_3 then
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_trophy_road
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.hide_load_interface
      L4_3(L5_3)
      L4_3 = A0_2._model
      L5_3 = L4_3
      L4_3 = L4_3.have_black_spot
      L4_3 = L4_3(L5_3)
      if L4_3 then
        L4_3 = L5_1.absolute_center
        L5_3 = A2_2
        L4_3 = L4_3(L5_3)
        L5_3 = L14_1.number_effect
        L6_3 = A0_2.thread
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.get_effects_scene
        L7_3 = L7_3(L8_3)
        L8_3 = nil
        L9_3 = TRSTR
        L9_3 = L9_3["treasure.black_spot.find_popup"]
        L10_3 = L4_3
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      end
      L4_3 = A1_2
      L5_3 = L4_3
      L4_3 = L4_3.on_success_click
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.check_update_info
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_state
      L4_3(L5_3)
      L4_3 = A0_2._state
      L5_3 = A0_2.s_black_spot
      if L4_3 == L5_3 then
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.show_black_spot_wnd
        L4_3(L5_3)
      else
        L4_3 = A0_2._state
        L5_3 = A0_2.s_ready
        if L4_3 == L5_3 then
          L4_3 = A0_2
          L5_3 = L4_3
          L4_3 = L4_3.update_road
          L6_3 = true
          L4_3(L5_3, L6_3)
          L4_3 = L0_1.pause
          L5_3 = 0.2
          L4_3(L5_3)
          L4_3 = A1_2._tab
          L5_3 = L4_3
          L4_3 = L4_3.drop_final_reward
          L6_3 = A0_2
          L4_3(L5_3, L6_3)
          L4_3 = L0_1.pause
          L5_3 = 0.5
          L4_3(L5_3)
        else
          L4_3 = A0_2
          L5_3 = L4_3
          L4_3 = L4_3.update_road
          L6_3 = true
          L4_3(L5_3, L6_3)
          L4_3 = L0_1.pause
          L5_3 = 0.4
          L4_3(L5_3)
        end
      end
    else
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.hide_load_interface
      L4_3(L5_3)
      L4_3 = A1_2
      L5_3 = L4_3
      L4_3 = L4_3.on_failed_click
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_data
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_state
      L4_3(L5_3)
      if L3_3 then
        L4_3 = L3_3.error
        if L4_3 then
          L4_3 = L3_3.error
          if L4_3 == "network" then
            L4_3 = A0_2
            L5_3 = L4_3
            L4_3 = L4_3.show_error_msg
            L6_3 = TRSTR
            L6_3 = L6_3["network.error.offline"]
            L4_3(L5_3, L6_3)
        end
      end
      else
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.show_error_msg
        L6_3 = TRSTR
        L6_3 = L6_3["chat.item_transfer_error.http"]
        L4_3(L5_3, L6_3)
      end
    end
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.unlock
    L4_3(L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L15_1.try_card_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.check_online
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.is_online
  if L2_2 then
    L2_2 = A0_2.is_online
    if L2_2 == L1_2 then
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "["
  L4_2 = A0_2.name
  L5_2 = "] change network state: "
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  A0_2.is_online = L1_2
  L2_2 = A0_2.treasure_tab
  if L2_2 then
    L2_2 = A0_2.treasure_tab
    L3_2 = L2_2
    L2_2 = L2_2.on_update_network_state
    L2_2(L3_2)
  end
end

L15_1.update_network_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.is_online
  if L1_2 then
    L1_2 = application
    L2_2 = L1_2
    L1_2 = L1_2.is_online
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = true
  return L1_2
end

L15_1.check_online = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_locked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_network_state
  L2_2(L3_2)
  L2_2 = A0_2.is_online
  if not L2_2 then
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["network.error.offline"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = true
  return L2_2
end

L15_1.check_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.choose_pass.choose_treasure_pass_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = A0_2.treasure_tab
      if L1_3 then
        L1_3 = A0_2.treasure_tab
        L2_3 = L1_3
        L1_3 = L1_3.draw_rewards
        L1_3(L2_3)
      end
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.show_pass_modal = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L7_1.treasure_take_trophy_reward
  L4_2 = {}
  L4_2.reward_id = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L5_2.mechanics = "treasure_road"
    L6_2 = {}
    L6_2.mechanics = "treasure_road"
    L7_2 = L3_2.chests
    L7_2 = L7_2[1]
    if L7_2 then
      L7_2 = L3_2.chests
      L7_2 = L7_2[1]
      L8_2 = L7_2.type
      L6_2.k1 = L8_2
      L8_2 = L7_2.type
      L5_2.chest = L8_2
      L9_2 = A0_2
      L8_2 = A0_2.show_chest_open
      L10_2 = A1_2
      L11_2 = L4_2
      L12_2 = L3_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    else
      L7_2 = L3_2.drop_rune_rnd
      if L7_2 then
        L7_2 = require
        L8_2 = "window.rune.random_rune_modal"
        L7_2 = L7_2(L8_2)
        L8_2 = L7_2
        L9_2 = L3_2.drop_rune_rnd
        L10_2 = L4_2
        L8_2 = L8_2(L9_2, L10_2)
        L10_2 = L8_2
        L9_2 = L8_2.show
        L9_2(L10_2)
      else
        L7_2 = L5_1.drop_rewards_widget
        L8_2 = A1_2
        L9_2 = L4_2
        L7_2(L8_2, L9_2)
      end
    end
    L7_2 = L6_1.stat_rewards
    L8_2 = L3_2.rewards
    L9_2 = L6_2
    L10_2 = L5_2
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2
    L7_2 = L4_2.free
    L7_2(L8_2)
  end
end

L15_1.take_trophy_reward = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L15_1.show_chest_open = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.treasure.black_spot_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if not L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_state
      L1_3(L2_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L15_1.show_black_spot_wnd = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.lock
  L3_2(L4_2)
  L3_2 = require
  L4_2 = "window.treasure.rewards_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.unlock
  L4_2(L5_2)
end

L15_1.show_rewards_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._model
  L1_2 = L1_2.state
  L1_2 = L1_2.level
  L2_2 = L2_1.treasure_levels
  L2_2 = L2_2.by_id
  L3_2 = L1_2 - 1
  L2_2 = L2_2[L3_2]
  L3_2 = L2_1.treasure_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L1_2]
  if L2_2 and L3_2 then
    L4_2 = L2_2.group
    L5_2 = L3_2.group
    if L4_2 ~= L5_2 then
      L4_2 = A0_2._new_group
      if not L4_2 then
        L4_2 = require
        L5_2 = "window.treasure.new_group_alert"
        L4_2 = L4_2(L5_2)
        L5_2 = L4_2
        L6_2 = A0_2.root
        L5_2 = L5_2(L6_2)
        A0_2._new_group = L5_2
      end
      L4_2 = A0_2._new_group
      L5_2 = L4_2
      L4_2 = L4_2.show
      L4_2(L5_2)
    end
  end
end

L15_1.check_update_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1
  L2_2 = TRSTR
  L2_2 = L2_2["islands.rules"]
  L3_2 = TRSTR
  L3_2 = L3_2["treasure.rules_info_1"]
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L15_1.on_rules_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_attempts_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "attempts_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_1.get_treasure_image
  L7_2 = "attempts"
  L8_2 = A0_2._reskin_icon
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L6_2 = L2_2.max
  L7_2 = L2_2.current
  if L6_2 < L7_2 then
    L8_2 = L6_1.colors
    L8_2 = L8_2.overfill
    L9_2 = L7_2
    L10_2 = "#ffffff/"
    L11_2 = L6_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    L4_2.caption = L8_2
  else
    L8_2 = L7_2
    L9_2 = "/"
    L10_2 = L6_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L4_2.caption = L8_2
  end
  L8_2 = L2_2.next_get_time
  A0_2.attempts_time = L8_2
end

L15_1.update_attempts_panel = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "attempts_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L12_1.add_treasure_attempts
  L3_2 = {}
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.drop_target = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_attempts_panel
    L0_3(L1_3)
  end
  
  L3_2.on_end = L4_2
  L2_2(L3_2)
end

L15_1.on_add_attempts_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "show load interface"
  L1_2(L2_2)
  L1_2 = battle
  L1_2 = L1_2.BusyIndicator
  if not L1_2 then
    L1_2 = L9_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["guild_expedition.finishing"]
    L2_2.text = L3_2
    L1_2 = L1_2(L2_2)
    A0_2._popup_indicator = L1_2
    return
  end
  L1_2 = L9_1.show
  L1_2 = L1_2()
  A0_2._popup_indicator = L1_2
  L1_2 = A0_2._popup_indicator
  L1_2 = L1_2.root
  L1_2.visible = false
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = battle
  L3_2 = L3_2.BusyIndicator
  L3_2 = L3_2()
  L4_2 = images
  L4_2 = L4_2.busy
  L4_2 = L4_2.indicator
  L2_2.img = L4_2
  L2_2.r1 = 50
  L2_2.r2 = 70
  L2_2.period = 0.1
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 / 2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 / 2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2.pos = L4_2
  L2_2.scale = 1
  L2_2.clr = "#6DBCE5"
  L2_2.appear_time = 0.5
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._busy_indicator = L1_2
  L1_2 = A0_2._busy_indicator
  L1_2.Order = 1000
  L2_2 = A0_2
  L1_2 = A0_2.get_effects_scene
  L1_2 = L1_2(L2_2)
  L1_2.Color = "#969696"
  L3_2 = L1_2
  L2_2 = L1_2.AddObject
  L4_2 = A0_2._busy_indicator
  L2_2(L3_2, L4_2)
end

L15_1.show_load_interface = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = tag
  L3_2 = "hide load interface"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._popup_indicator
  if L1_2 then
    L1_2 = A0_2._popup_indicator
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2._busy_indicator
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_effects_scene
    L1_2 = L1_2(L2_2)
    L1_2.Color = "#ffffff"
    L1_2 = A0_2._busy_indicator
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
    A0_2._busy_indicator = nil
  end
end

L15_1.hide_load_interface = L16_1
return L15_1
