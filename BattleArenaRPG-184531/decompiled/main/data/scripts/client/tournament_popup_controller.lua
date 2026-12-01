local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L7_1 = "[tournament popup]"

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2._ctx
  A0_2._ctx = L2_2
  A0_2._tournament = A1_2
  A0_2._last_phase_num = 0
  A0_2._last_show = nil
  A0_2._unshown_messages = nil
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2._has_new_msg = true
end

L6_1.mark_new_msg = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    return
  end
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[tournament popup controller]"
  L4_2 = "on_changed"
  L5_2 = "tournament_changed, show popup"
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.prepare_show
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.on_changed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L2_2.mechanics = "tournament"
  L2_2.data = A1_2
  L3_2 = A1_2.status
  if not L3_2 then
    return
  end
  L4_2 = A1_2.phase_num
  if L4_2 then
    L4_2 = A1_2.phase_num
    L5_2 = A0_2._last_phase_num
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.is_dublicate
      L4_2 = L4_2(L5_2)
      if L4_2 then
        return
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.save_message
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  if L3_2 == "active" then
    L4_2 = A1_2.phase_started_at
    if L4_2 then
      L4_2 = A0_2._tournament
      L5_2 = L4_2
      L4_2 = L4_2.need_show_attack_popup
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        return
      end
      L4_2 = A1_2.phase_started_at
      L5_2 = A0_2._ctx
      L6_2 = L5_2
      L5_2 = L5_2.server_time
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2 - L4_2
      L6_2 = L2_1.tournament_settings
      L6_2 = L6_2.phase_battle_time
      L6_2 = L6_2 - L5_2
      if L6_2 < 0 then
        L6_2 = 0
      end
      L7_2 = A1_2.phase_num
      if L7_2 == 1 then
        L7_2 = application
        L7_2 = L7_2.stat
        L8_2 = L7_2
        L7_2 = L7_2.send_event
        L9_2 = "window"
        L10_2 = {}
        L10_2.mechanics = "window_show"
        L10_2.k1 = "tournament"
        L10_2.k2 = "group_found"
        L7_2(L8_2, L9_2, L10_2)
      end
      L7_2 = A1_2.phase_num
      L2_2.phase = L7_2
      L7_2 = TRSTR
      L7_2 = L7_2["tournament.tournament_popup.name"]
      L2_2.name = L7_2
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["tournament.tournament_popup.start_text"]
      L10_2 = A1_2.phase_num
      L8_2.phase = L10_2
      L10_2 = L2_1.tournament_settings
      L10_2 = L10_2.phases
      L8_2.total_phases = L10_2
      L10_2 = L3_1.timediff_tostring
      L11_2 = L6_2
      L10_2 = L10_2(L11_2)
      L8_2.time = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L2_2.description_text = L7_2
      L8_2 = A0_2
      L7_2 = A0_2.show
      L9_2 = L2_2
      L7_2(L8_2, L9_2)
  end
  else
    if L3_2 ~= "completed" then
      if L3_2 ~= "active" then
        goto lbl_99
      end
      L4_2 = A1_2.phase_started_at
      if L4_2 then
        goto lbl_99
      end
    end
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.tournament_popup.name"]
    L2_2.name = L4_2
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.tournament_popup.finish_text"]
    L2_2.description_text = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.show
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
    goto lbl_119
    ::lbl_99::
    if L3_2 == "requested" then
      L4_2 = L2_1.tournament_settings
      L4_2 = L4_2.members
      L5_2 = A1_2.count
      L6_2 = TRSTR
      L6_2 = L6_2["tournament.tournament_popup.name"]
      L2_2.name = L6_2
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["tournament.tournament_popup.find_text"]
      L7_2.count = L5_2
      L7_2.max = L4_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L2_2.description_text = L6_2
      L7_2 = A0_2
      L6_2 = A0_2.show
      L8_2 = L2_2
      L6_2(L7_2, L8_2)
    end
  end
  ::lbl_119::
end

L6_1.prepare_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._last_show
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  L2_2 = A0_2._last_show
  L1_2 = L1_2 - L2_2
  L2_2 = L2_1.tournament_settings
  L2_2 = L2_2.tournament_popup_timer
  if L1_2 < L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L6_1.is_dublicate = L8_1
L8_1 = {}
L9_1 = "tournament_modal"
L10_1 = "tournament_cancel_alert"
L11_1 = "tournament.battle_start"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.current_scene
  L1_2 = L1_2.top_modal
  if L1_2 then
    L1_2 = L1_1.current_scene
    L1_2 = L1_2.top_modal
    L2_2 = L1_2
    L1_2 = L1_2.is_fullscreen
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = "[tournament popup]"
      L3_2 = "skip show, top modal is_fullscreen"
      L1_2(L2_2, L3_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L1_1.current_scene
  L1_2 = L1_2.top_modal
  if L1_2 then
    L1_2 = L0_1.is_element_in_table
    L2_2 = L8_1
    L3_2 = L1_1.current_scene
    L3_2 = L3_2.top_modal
    L3_2 = L3_2.name
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = "[tournament popup]"
      L3_2 = "skip show, top modal is tournament_modal"
      L1_2(L2_2, L3_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = false
  return L1_2
end

L6_1.check_need_hide = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.check_need_hide
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return
  end
  L3_2 = L1_1.current_scene
  if L3_2 then
    L3_2 = L1_1.current_scene
    L3_2 = L3_2.scene_popup
    if L3_2 then
      L3_2 = L1_1.current_scene
      L3_2 = L3_2.scene_popup
      L4_2 = L3_2
      L3_2 = L3_2.show
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
  end
  if not L2_2 then
    return
  end
  A0_2._need_info_popup = nil
  L4_2 = A0_2
  L3_2 = A0_2.delete_message
  L5_2 = A1_2.data
  L3_2(L4_2, L5_2)
end

L6_1.show = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  A0_2._unshown_messages = nil
  L2_2 = os
  L2_2 = L2_2.time
  L2_2 = L2_2()
  A0_2._last_show = L2_2
  L2_2 = A1_2.phase_num
  if L2_2 then
    L2_2 = A1_2.phase_num
    A0_2._last_phase_num = L2_2
  end
end

L6_1.delete_message = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._has_new_msg
  if L2_2 then
    A0_2._unshown_messages = A1_2
    A0_2._has_new_msg = nil
  end
end

L6_1.save_message = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._unshown_messages
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "[tournament popup]"
    L3_2 = "clear message, top modal is tournament_modal"
    L1_2(L2_2, L3_2)
    A0_2._unshown_messages = nil
    A0_2._need_info_popup = nil
  end
end

L6_1.clear_message = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.season_is_active
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.current_scene
    L3_2 = L3_2.name
    if L3_2 ~= "MainScene" then
      L3_2 = L4_1
      L4_2 = L3_2
      L3_2 = L3_2.present
      L5_2 = "MainScene"
      L3_2(L4_2, L5_2)
    end
    L3_2 = require
    L4_2 = "window.tournament.tournament_modal"
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  else
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "[tournament popup controller]"
    L5_2 = "on_click_action"
    L6_2 = "tournament action is not active"
    L3_2(L4_2, L5_2, L6_2)
  end
end

L6_1.on_click_action = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[tournament popup controller]"
  L3_2 = "recheck"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_changed
  L4_2 = A0_2
  L3_2 = A0_2.get_unshown_message
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L6_1.recheck = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._unshown_messages
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "[tournament]"
    L3_2 = "unshown_messages is nil"
    L1_2(L2_2, L3_2)
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2._unshown_messages
  return L1_2
end

L6_1.get_unshown_message = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._need_info_popup
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.show_info_popup
    L1_2(L2_2)
  end
end

L6_1.process = L9_1

function L9_1(A0_2, A1_2)
  A0_2._need_info_popup = A1_2
end

L6_1.set_info_popup = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.scene_popup
  L2_2 = nil
  L3_2 = A0_2._need_info_popup
  if L3_2 == "requested" then
    L3_2 = A0_2._tournament
    L3_2 = L3_2._request_players_count
    if L3_2 and 0 < L3_2 then
      L4_2 = {}
      L4_2.status = "requested"
      L4_2.count = L3_2
      L2_2 = L4_2
    end
  else
    L3_2 = A0_2._need_info_popup
    if L3_2 == "active" then
      L3_2 = A0_2._tournament
      L4_2 = L3_2
      L3_2 = L3_2.get_active_phase
      L3_2, L4_2 = L3_2(L4_2)
      L5_2 = {}
      L5_2.status = "active"
      L5_2.phase_num = L3_2
      L5_2.phase_started_at = L4_2
      L2_2 = L5_2
    else
      L3_2 = A0_2._need_info_popup
      if L3_2 == "completed" then
        L3_2 = A0_2._tournament
        L4_2 = L3_2
        L3_2 = L3_2.get_active_phase_num
        L3_2 = L3_2(L4_2)
        L4_2 = {}
        L4_2.status = "completed"
        L4_2.phase_num = L3_2
        L2_2 = L4_2
      end
    end
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.mark_new_msg
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.on_changed
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  A0_2._need_info_popup = nil
end

L6_1.show_info_popup = L9_1
return L6_1
