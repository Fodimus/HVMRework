local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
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
L6_1 = "ui.busy_indicator"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.animation"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.tournament.tournament_table_cell"
L13_1 = L13_1(L14_1)
L14_1 = "[tournament-ui]"
L15_1 = L0_1.class
L15_1 = L15_1()

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  A0_2.members = L2_2
  A0_2.parent = A1_2
  A0_2.layout = "ui/tournament/tournament_table_tab.layout"
  A0_2._time = 1
end

L15_1._init = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = L1_1.loadLayout
  L4_2 = {}
  L5_2 = assert
  L6_2 = A0_2.layout
  L5_2 = L5_2(L6_2)
  L4_2.name = L5_2
  L4_2.parent = A1_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.root = L2_2
  L2_2 = A0_2.root
  L3_2 = A1_2.size
  L2_2.size = L3_2
  L2_2 = L1_1.bindEvents
  L3_2 = A0_2.root
  L4_2 = A0_2.__index
  L5_2 = A0_2
  L6_2 = nil
  L7_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = L5_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "busy_indicator"
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.busy_indicator = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "members"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.members_container = L2_2
  L2_2 = A0_2.item_popup
  if not L2_2 then
    L2_2 = L10_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/baloon_title.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.item_popup = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.create_players_layout
  L2_2(L3_2)
end

L15_1.load_layout = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.is_wait_info
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.busy_indicator
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
    L2_2 = A0_2.members_container
    L2_2.visible = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "phase_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "attacks_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "advisor"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  else
    L3_2 = A0_2
    L2_2 = A0_2.update_members
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_status
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_show_absent_message
  L2_2(L3_2)
end

L15_1.fill = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "phase_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.get_phase_info_text
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L4_2
  L1_2.caption = L3_2
  if L2_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.Align
    L3_2 = L3_2.parse
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L1_2.textAlign = L3_2
  end
end

L15_1.update_phase_panel = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.tournament
  L5_2 = L3_2
  L4_2 = L3_2.get_active_phase
  L4_2, L5_2 = L4_2(L5_2)
  L7_2 = L3_2
  L6_2 = L3_2.is_completed
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = L3_2
    L6_2 = L3_2.get_model
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.get_place
    L7_2 = L7_2(L8_2)
    L8_2 = nil
    if not L7_2 then
      L9_2 = "#efd955"
      L10_2 = TRSTR
      L10_2 = L10_2["tournament.finished"]
      L11_2 = "#ffffff\n"
      L8_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = L3_2
      L9_2 = L3_2.update_info
      L9_2(L10_2)
    else
      L9_2 = "#efd955"
      L10_2 = TRSTR
      L10_2 = L10_2["tournament.finished"]
      L11_2 = "#ffffff\n"
      L12_2 = TRSTR
      L12_2 = L12_2["tournament.user_place_lable"]
      L13_2 = " "
      L14_2 = L7_2
      L8_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
    end
    L10_2 = L3_2
    L9_2 = L3_2.is_wait_info
    L9_2 = L9_2(L10_2)
    L9_2 = L8_2 or L9_2
    if L9_2 or not L8_2 then
      L9_2 = ""
    end
    L10_2 = "Center"
    return L9_2, L10_2
  elseif not L4_2 then
    L6_2 = ""
    L7_2 = "Center"
    return L6_2, L7_2
  else
    L7_2 = L2_2
    L6_2 = L2_2.server_time
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 - L5_2
    if L6_2 < 0 then
      L6_2 = 0
    end
    L7_2 = L2_1.tournament_settings
    L7_2 = L7_2.phase_battle_time
    L7_2 = L7_2 - L6_2
    if 0 <= L7_2 then
      L8_2 = {}
      L8_2.phase = L4_2
      L9_2 = L2_1.tournament_settings
      L9_2 = L9_2.phases
      L8_2.total_phases = L9_2
      L9_2 = L11_1.timediff_tostring
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L8_2.time = L9_2
      if A1_2 then
        L9_2 = L0_1.format
        L10_2 = TRSTR
        L10_2 = L10_2["tournament.full_phase_format_descr"]
        L11_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          goto lbl_83
        end
      end
      L9_2 = L0_1.format
      L10_2 = TRSTR
      L10_2 = L10_2["tournament.phase_format"]
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      ::lbl_83::
      L10_2 = L9_2
      L11_2 = "Center"
      return L10_2, L11_2
    else
      L8_2 = {}
      L8_2.phase = L4_2
      L9_2 = L2_1.tournament_settings
      L9_2 = L9_2.phases
      L8_2.total_phases = L9_2
      if A1_2 then
        L9_2 = TRSTR
        L9_2 = L9_2["tournament.phase.wait_info"]
        if L9_2 then
          goto lbl_103
        end
      end
      L9_2 = L0_1.format
      L10_2 = TRSTR
      L10_2 = L10_2["tournament.phase.wait_phase_change"]
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      ::lbl_103::
      L10_2 = "Left"
      return L9_2, L10_2
    end
  end
end

L15_1.get_phase_info_text = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.popup
  if not L2_2 then
    L2_2 = L10_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/baloon_title.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.popup = L2_2
  end
  L2_2 = A0_2.popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.get_phase_info_text
  L7_2 = true
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L15_1.on_phase_panel_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.tournament
  L3_2 = A0_2.members_container
  L3_2 = L3_2.visible
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_wait_info
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.is_active
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        return
      end
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = L14_1
      L5_2 = "show tournament table"
      L3_2(L4_2, L5_2)
      L3_2 = MyGUI
      L3_2 = L3_2.ControllerManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.createItem
      L5_2 = "ControllerFadeAlpha"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = MyGUI
      L4_2 = L4_2.ControllerManager
      L4_2 = L4_2.getInstancePtr
      L4_2 = L4_2()
      L5_2 = L4_2
      L4_2 = L4_2.addItem
      L6_2 = A0_2.members_container
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A0_2.busy_indicator
      L5_2 = L4_2
      L4_2 = L4_2.hide
      L4_2(L5_2)
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "phase_panel"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = true
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "attacks_panel"
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = L2_2
      L5_2 = L2_2.is_completed
      L5_2 = L5_2(L6_2)
      L5_2 = not L5_2
      L4_2.visible = L5_2
      L5_2 = A0_2
      L4_2 = A0_2.update_members
      L4_2(L5_2)
    end
  end
  L3_2 = A0_2._time
  L3_2 = L3_2 + A1_2
  A0_2._time = L3_2
  L3_2 = A0_2._time
  if 1 < L3_2 then
    L3_2 = A0_2._time
    L3_2 = L3_2 - 1
    A0_2._time = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.update_phase_panel
    L3_2(L4_2)
  end
  L3_2 = A0_2._new_phase
  if L3_2 then
    L3_2 = A0_2._new_phase
    L4_2 = L3_2
    L3_2 = L3_2.update
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._time
  L1_2 = L1_2 + 1
  A0_2._time = L1_2
end

L15_1.on_show_modal = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "tournament_table_tab"
  L4_2 = "update_current_state"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  if A1_2 == "completed" then
    L3_2 = A0_2
    L2_2 = A0_2.update_status
    L2_2(L3_2)
  elseif A1_2 == "started" then
    L2_2 = A0_2.members_container
    if L2_2 then
      L2_2 = A0_2.members_container
      L2_2 = L2_2.visible
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.update_members
        L2_2(L3_2)
      end
    end
  end
end

L15_1.update_current_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = false
  L2_2 = L4_1.instance
  L2_2 = L2_2.tournament
  L4_2 = L2_2
  L3_2 = L2_2.get_player
  L5_2 = L4_1.instance
  L5_2 = L5_2.user_id
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = nil
    L5_2 = false
    return L4_2, L5_2
  end
  L4_2 = L3_2.scores
  L5_2 = L4_1.instance
  L5_2 = L5_2.tournament
  L6_2 = L5_2
  L5_2 = L5_2.get_active_type_def
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.type
  if L6_2 ~= "multy_tickets" then
    L6_2 = L5_2.type
    if L6_2 ~= "multy_energy" then
      L6_2 = L5_2.type
      if L6_2 ~= "champion_tickets" then
        L6_2 = L5_2.type
        if L6_2 ~= "champion_energy" then
          goto lbl_44
        end
      end
    end
  end
  L1_2 = true
  L6_2 = L5_2.type
  if L6_2 ~= "champion_tickets" then
    L6_2 = L5_2.type
    if L6_2 ~= "champion_energy" then
      goto lbl_41
    end
  end
  L6_2 = L2_1.tournament_settings
  L6_2 = L6_2.champion_pass_bonus
  ::lbl_41::
  if not L6_2 then
    L6_2 = L2_1.tournament_settings
    L6_2 = L6_2.pass_bonus
  end
  L4_2 = L4_2 * L6_2
  ::lbl_44::
  L6_2 = L4_2
  L7_2 = L1_2
  return L6_2, L7_2
end

L15_1.calc_my_points = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "finish_tournament_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advisor_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "attacks_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "finish_point_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "absent_label"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.visible = false
  L6_2.visible = false
  L8_2 = L1_2
  L7_2 = L1_2.is_completed
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L1_2
    L7_2 = L1_2.get_model
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L7_2 = L7_2.get_place
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L2_2.visible = true
      L3_2.visible = false
      L9_2 = A0_2
      L8_2 = A0_2.calc_my_points
      L8_2, L9_2 = L8_2(L9_2)
      if L9_2 then
        L5_2.visible = true
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["tournament.my_points"]
        L13_2 = "#67ef54"
        L14_2 = L8_2
        L15_2 = "#ffffff"
        L16_2 = " "
        L17_2 = TRSTR
        L17_2 = L17_2.icon_tournament_points
        L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
        L11_2.points = L13_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        L5_2.caption = L10_2
      end
    else
      L2_2.visible = false
      L3_2.visible = true
    end
    L4_2.visible = false
  else
    L2_2.visible = false
    L8_2 = L1_2
    L7_2 = L1_2.has_absent_state
    L7_2 = L7_2(L8_2)
    L6_2.visible = L7_2
  end
end

L15_1.update_status = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_members_layout
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_progress_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_advisor
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_attacks_block
  L1_2(L2_2)
end

L15_1.update_members = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = A0_2.members_container
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.items = 0
  L3_2.max = 1
  L4_2 = L1_2.width
  L5_2 = L13_1.width
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * 0.5
  L3_2.x = L4_2
  L3_2.y = 4
  L4_2 = 1
  while true do
    L5_2 = L2_1.tournament_settings
    L5_2 = L5_2.members
    if not (L4_2 <= L5_2) then
      break
    end
    L5_2 = L3_2.items
    L6_2 = L3_2.max
    if L5_2 == L6_2 then
      L3_2.items = 0
      L5_2 = L3_2.max
      L5_2 = L5_2 + 1
      L3_2.max = L5_2
      L5_2 = L3_2.y
      L6_2 = L13_1.height
      L5_2 = L5_2 + L6_2
      L3_2.y = L5_2
      L5_2 = math
      L5_2 = L5_2.floor
      L6_2 = L1_2.width
      L7_2 = L13_1.width
      L8_2 = L3_2.max
      L7_2 = L7_2 * L8_2
      L6_2 = L6_2 - L7_2
      L6_2 = L6_2 * 0.5
      L5_2 = L5_2(L6_2)
      L3_2.x = L5_2
    end
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L2_2
    L7_2 = {}
    L8_2 = L3_2.x
    L7_2.x = L8_2
    L8_2 = L3_2.y
    L7_2.y = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = L3_2.items
    L5_2 = L5_2 + 1
    L3_2.items = L5_2
    L5_2 = L3_2.x
    L6_2 = L13_1.width
    L5_2 = L5_2 + L6_2
    L3_2.x = L5_2
    L4_2 = L4_2 + 1
  end
  L5_2 = 1
  L6_2 = L2_1.tournament_settings
  L6_2 = L6_2.members
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_2[L8_2]
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.items
    L13_2 = A0_2
    L12_2 = A0_2.create_player_widget
    L14_2 = L1_2
    L15_2 = L9_2
    L16_2 = L8_2
    L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
end

L15_1.create_players_layout = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.get_last_state
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_players
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.get_server_phase
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L6_2 = L1_2
    L5_2 = L1_2.is_server_completed
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L2_1.tournament_settings
      L5_2 = L5_2.phases
      L4_2 = L5_2 + 1
    end
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = L14_1
  L7_2 = "update_members_layout"
  L8_2 = A0_2._phase
  L9_2 = L4_2
  L11_2 = L1_2
  L10_2 = L1_2.is_completed
  L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = A0_2._phase
    if L5_2 then
      L5_2 = A0_2._phase
      L5_2 = L5_2 ~= L4_2
    end
  end
  if L2_2 then
    L6_2 = L2_2.phase
    if L6_2 == L4_2 then
      goto lbl_62
    end
  end
  L5_2 = true
  if L2_2 then
    L6_2 = A0_2._phase
    if L6_2 then
      L6_2 = A0_2._phase
      if L6_2 == L4_2 then
        goto lbl_62
      end
    end
    L6_2 = ipairs
    L7_2 = L2_2.members
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A0_2.items
      L11_2 = L11_2[L9_2]
      L12_2 = L11_2
      L11_2 = L11_2.fill
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  ::lbl_62::
  A0_2._phase = L4_2
  if L3_2 then
    L7_2 = L1_2
    L6_2 = L1_2.set_last_state
    L8_2 = {}
    L8_2.phase = L4_2
    L8_2.members = L3_2
    L6_2(L7_2, L8_2)
    if L5_2 then
      L6_2 = ipairs
      L7_2 = L3_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = A0_2.items
        L11_2 = L11_2[L9_2]
        L12_2 = L11_2
        L11_2 = L11_2.start_animate
        L11_2(L12_2)
      end
      L6_2 = 0.1
      L7_2 = L2_1.tournament_settings
      L7_2 = L7_2.phases
      if L4_2 <= L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.show_new_phase
        L9_2 = L4_2
        L7_2(L8_2, L9_2)
        L6_2 = 1
      end
      L7_2 = A0_2._animate_thread
      if L7_2 then
        L7_2 = A0_2._animate_thread
        L8_2 = L7_2
        L7_2 = L7_2.Clear
        L7_2(L8_2)
      end
      L7_2 = Sandbox
      L7_2 = L7_2.LuaThread
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L0_1.pause
        L1_3 = L6_2
        L0_3(L1_3)
        L0_3 = ipairs
        L1_3 = L3_2
        L0_3, L1_3, L2_3 = L0_3(L1_3)
        for L3_3, L4_3 in L0_3, L1_3, L2_3 do
          L5_3 = A0_2.items
          L5_3 = L5_3[L3_3]
          L6_3 = L5_3
          L5_3 = L5_3.animate_change
          L7_3 = L4_3
          L5_3(L6_3, L7_3)
          L5_3 = L0_1.pause
          L6_3 = 0.05
          L5_3(L6_3)
        end
      end
      
      L7_2 = L7_2(L8_2)
      A0_2._animate_thread = L7_2
      L8_2 = A0_2
      L7_2 = A0_2.start_thread
      L9_2 = A0_2._animate_thread
      L7_2(L8_2, L9_2)
    else
      L6_2 = ipairs
      L7_2 = L3_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = A0_2.items
        L11_2 = L11_2[L9_2]
        L12_2 = L11_2
        L11_2 = L11_2.fill
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
end

L15_1.update_members_layout = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/tournament/table_cell.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L6_2 = L13_1.width
  L7_2 = L13_1.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L5_2 = {}
  L6_2 = A2_2.x
  L7_2 = A2_2.y
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L5_2 = L4_1.instance
  L5_2 = L5_2.tournament
  L6_2 = L5_2
  L5_2 = L5_2.get_active_type_def
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.final_rewards
    L6_2 = L6_2[A3_2]
  end
  L7_2 = L13_1
  L8_2 = A0_2
  L9_2 = L4_2
  L10_2 = A3_2
  L11_2 = L6_2
  return L7_2(L8_2, L9_2, L10_2, L11_2)
end

L15_1.create_player_widget = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L15_1.on_hide = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.parent
  L2_2 = L1_2
  L1_2 = L1_2.start_thread
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L15_1.start_thread = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L14_1
  L4_2 = "on_player_click"
  L5_2 = A1_2.uid
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = require
  L3_2 = "window.tournament.start_battle_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.get_players
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.instance
  L4_2 = L4_2.tournament
  L5_2 = L4_2
  L4_2 = L4_2.get_player
  L6_2 = A1_2.uid
  L4_2 = L4_2(L5_2, L6_2)
  if not L3_2 or not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L2_2
    L1_3 = L4_2
    L2_3 = L3_2
    L3_3 = A0_2.parent
    L3_3 = L3_3.window
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = L4_1.instance
      L2_3 = L1_3.tournament
      L3_3 = L4_1.instance
      L3_3 = L3_3.tournament
      L4_3 = L3_3
      L3_3 = L3_3.get_player
      L5_3 = L0_3.data
      L5_3 = L5_3.uid
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = L7_1
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["guild_expedition.locking"]
      L5_3.text = L6_3
      L4_3 = L4_3(L5_3)
      L6_3 = L2_3
      L5_3 = L2_3.try_start_battle
      L7_3 = L3_3
      L5_3, L6_3 = L5_3(L6_3, L7_3)
      L8_3 = L4_3
      L7_3 = L4_3.close
      L7_3(L8_3)
      if not L5_3 then
        L7_3 = L6_1.show
        L8_3 = {}
        L9_3 = TRSTR
        L9_3 = L9_3["guild_expedition.failed_start"]
        L8_3.caption = L9_3
        L9_3 = tostring
        L10_3 = L6_3
        L9_3 = L9_3(L10_3)
        L8_3.text = L9_3
        L7_3(L8_3)
        return
      end
      L7_3 = assert
      L8_3 = L6_3
      L7_3(L8_3)
      L7_3 = {}
      L7_3.opponent = L3_3
      L7_3.battle = L6_3
      L8_3 = L6_3.started_at
      L7_3.battle_at = L8_3
      L8_3 = application
      L8_3 = L8_3.stat
      L9_3 = L8_3
      L8_3 = L8_3.send_event
      L10_3 = "battle_start"
      L11_3 = {}
      L11_3.mechanics = "tournament"
      L12_3 = L3_3.uid
      L11_3.k1 = L12_3
      L12_3 = L3_3.scores
      L11_3.k2 = L12_3
      L12_3 = L3_3.level
      L11_3.k3 = L12_3
      L13_3 = L2_3
      L12_3 = L2_3.get_active_id
      L12_3 = L12_3(L13_3)
      L11_3.type = L12_3
      L13_3 = L2_3
      L12_3 = L2_3.get_current_season_id
      L12_3 = L12_3(L13_3)
      L11_3.item = L12_3
      L12_3 = L1_3.model
      L12_3 = L12_3.tournament
      L13_3 = L12_3
      L12_3 = L12_3.get_scores
      L12_3 = L12_3(L13_3)
      L11_3.value = L12_3
      L12_3 = L6_3.start_heroes
      L12_3 = #L12_3
      L11_3.count = L12_3
      L8_3(L9_3, L10_3, L11_3)
      L8_3 = L8_1
      L9_3 = L8_3
      L8_3 = L8_3.present
      L10_3 = "TournamentBattleScene"
      L11_3 = L7_3
      L8_3(L9_3, L10_3, L11_3)
    end
  end
  
  L5_2(L6_2, L7_2)
end

L15_1.on_player_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress_bar"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_rewards"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.destroyAllChilds
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = L2_1.tournament_settings
  L3_2 = L3_2.phases
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L1_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 / L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.size
  L5_2 = L5_2.width
  L6_2 = L4_1.instance
  L6_2 = L6_2.tournament
  L8_2 = L6_2
  L7_2 = L6_2.get_active_type_def
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    return
  end
  L8_2 = L7_2.battle_rewards
  L10_2 = L6_2
  L9_2 = L6_2.is_completed
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L9_2 = L2_1.tournament_settings
    L9_2 = L9_2.phases
    L9_2 = L9_2 + 1
    if L9_2 then
      goto lbl_45
    end
  end
  L10_2 = L6_2
  L9_2 = L6_2.get_active_phase_num
  L9_2 = L9_2(L10_2)
  if not L9_2 then
    L9_2 = 0
  end
  ::lbl_45::
  L10_2 = 1
  L11_2 = L3_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L3_2 - L13_2
    L14_2 = L4_2 * L14_2
    L16_2 = L1_2
    L15_2 = L1_2.createWidget
    L17_2 = "Widget"
    L18_2 = "nx_common_progress_tile"
    L19_2 = MyGUI
    L19_2 = L19_2.IntCoord
    L20_2 = 0
    L21_2 = L14_2
    L22_2 = L5_2
    L23_2 = L4_2 + 3
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
    L20_2 = MyGUI
    L20_2 = L20_2.Align
    L20_2 = L20_2()
    L21_2 = "taken_"
    L22_2 = L13_2
    L21_2 = L21_2 .. L22_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    L17_2 = A0_2
    L16_2 = A0_2.check_battle_reward_enabled
    L18_2 = L13_2
    L16_2 = L13_2 <= L9_2 and L16_2
    L15_2.enabled = L16_2
  end
  L10_2 = ipairs
  L11_2 = L8_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L3_2 - L13_2
    L15_2 = L4_2 * L15_2
    L17_2 = A0_2
    L16_2 = A0_2.check_battle_reward_enabled
    L18_2 = L13_2
    L16_2 = L13_2 <= L9_2 and L16_2
    L18_2 = A0_2
    L17_2 = A0_2.fill_progress_reward_block
    L19_2 = L2_2
    L20_2 = L14_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntPoint
    L22_2 = 0
    L23_2 = L15_2 + 1
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = L16_2
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
  end
end

L15_1.setup_progress_block = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.format
  L2_2 = TRSTR
  L2_2 = L2_2["tournament.battle_reward.common_popup"]
  return L1_2(L2_2)
end

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L6_2 = A1_2
  L5_2 = A1_2.createWidget
  L7_2 = "Widget"
  L8_2 = "PanelEmpty"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 0
  L11_2 = 0
  L12_2 = 80
  L13_2 = 40
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L10_2 = L10_2()
  L11_2 = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2.position = A3_2
  L5_2.inheritsPick = true
  L6_2 = L4_1.instance
  L6_2 = L6_2.tournament
  L8_2 = L6_2
  L7_2 = L6_2.get_active_type_def
  L7_2 = L7_2(L8_2)
  L9_2 = L6_2
  L8_2 = L6_2.get_model
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2
  L8_2 = L8_2.has_champion_pass
  L10_2 = L4_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
  if L8_2 then
    L8_2 = L2_1.tournament_settings
    L8_2 = L8_2.champion_pass_exp_bonus
  end
  L9_2 = "#ffffff"
  L10_2 = L7_2.type
  if L10_2 ~= "multy_tickets" then
    L10_2 = L7_2.type
    if L10_2 ~= "multy_energy" then
      L10_2 = L7_2.type
      if L10_2 ~= "champion_tickets" then
        L10_2 = L7_2.type
        if L10_2 ~= "champion_energy" then
          goto lbl_47
        end
      end
    end
  end
  L9_2 = "#67ef54"
  ::lbl_47::
  L10_2 = A2_2.rewards
  L10_2 = #L10_2
  L11_2 = 1
  L12_2 = -1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = A2_2.rewards
    L14_2 = L14_2[L13_2]
    L15_2 = L14_2.type
    L16_2 = L3_1.reward_type
    L16_2 = L16_2.exp
    if L15_2 == L16_2 and L8_2 then
      L15_2 = {}
      L16_2 = L14_2.type
      L15_2.type = L16_2
      L16_2 = L14_2.amount
      L17_2 = math
      L17_2 = L17_2.ceil
      L18_2 = L14_2.amount
      L18_2 = L18_2 * L8_2
      L18_2 = L18_2 / 100
      L17_2 = L17_2(L18_2)
      L16_2 = L16_2 + L17_2
      L15_2.amount = L16_2
      L14_2 = L15_2
    end
    L15_2 = {}
    L16_2 = L13_2 - 1
    L16_2 = L16_2 * 14
    L15_2.x = L16_2
    L16_2 = L13_2 - 1
    L16_2 = 7 * L16_2
    L15_2.y = L16_2
    L16_2 = {}
    L16_2.scale = 0.75
    L16_2.disabled = A4_2
    L17_2 = A0_2.item_popup
    L16_2.popup = L17_2
    L17_2 = L16_1
    L16_2.get_popup_text = L17_2
    L17_2 = L9_1.create_mini_reward_item
    L18_2 = L5_2
    L19_2 = L14_2
    L20_2 = L15_2
    L21_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L19_2 = L17_2
    L18_2 = L17_2.findSkinWidget
    L20_2 = "x_value"
    L18_2 = L18_2(L19_2, L20_2)
    L20_2 = L18_2
    L19_2 = L18_2.setProperty
    L21_2 = "TextColour"
    L22_2 = L9_2
    L19_2(L20_2, L21_2, L22_2)
    if A4_2 then
      L20_2 = L17_2
      L19_2 = L17_2.createWidget
      L21_2 = "Widget"
      L22_2 = "nx_common_choose_tick"
      L23_2 = MyGUI
      L23_2 = L23_2.IntCoord
      L24_2 = 8
      L25_2 = 0
      L26_2 = 12
      L27_2 = 8
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L24_2 = MyGUI
      L24_2 = L24_2.Align
      L24_2 = L24_2()
      L25_2 = ""
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
      L19_2.inheritsPick = true
    end
  end
  return L5_2
end

L15_1.fill_progress_reward_block = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.tournament
  L3_2 = L2_2.battle
  L3_2 = L3_2.num
  if A1_2 < L3_2 then
    L4_2 = true
    return L4_2
  elseif A1_2 == L3_2 then
    L4_2 = L2_2[L3_2]
    if L4_2 then
      L5_2 = L4_2.state
      L6_2 = L3_1.tournament_battle_state
      L6_2 = L6_2.finished
      L5_2 = L5_2 == L6_2
      return L5_2
    end
  end
  L4_2 = false
  return L4_2
end

L15_1.check_battle_reward_enabled = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.tournament.tournament_replays_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L15_1.on_results_btn_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L2_2 = L1_2
  L1_2 = L1_2.finish
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.parent
    L2_2 = L1_2
    L1_2 = L1_2.close_window
    L1_2(L2_2)
  end
end

L15_1.on_finish_tournament_btn_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.get_active_type_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.type
    if L3_2 ~= "multy_tickets" then
      L3_2 = L2_2.type
      if L3_2 ~= "champion_tickets" then
        goto lbl_16
      end
    end
    L3_2 = "tickets"
    do return L3_2 end
    goto lbl_27
    ::lbl_16::
    L3_2 = L2_2.type
    if L3_2 ~= "multy_energy" then
      L3_2 = L2_2.type
      if L3_2 ~= "champion_energy" then
        goto lbl_25
      end
    end
    L3_2 = "energy"
    do return L3_2 end
    goto lbl_27
    ::lbl_25::
    L3_2 = L2_2.type
    return L3_2
  end
  ::lbl_27::
  L3_2 = nil
  return L3_2
end

L15_1.get_tournament_type = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_tournament_type
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advisor"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "tournament_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "advisor_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/tournament/"
  L8_2 = "tournament_"
  L9_2 = L1_2
  L10_2 = ".nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.image = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_advisor_text
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L2_2.visible = true
end

L15_1.setup_advisor = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.can_attack
  L2_2, L3_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.advisor.atack"]
    L5_2 = TRSTR
    L5_2 = L5_2["tournament.advisor.atack_descr"]
    return L4_2, L5_2
  elseif L3_2 == "finished" then
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.advisor.finish"]
    L5_2 = TRSTR
    L5_2 = L5_2["tournament.advisor.finish_descr"]
    return L4_2, L5_2
  elseif L3_2 == "already_attacked" or L3_2 == "timeout" then
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.advisor.opponent_wait"]
    L5_2 = TRSTR
    L5_2 = L5_2["tournament.advisor.opponent_wait_descr"]
    return L4_2, L5_2
  end
  L4_2 = TRSTR
  L4_2 = L4_2["tournament.advisor.phase_wait"]
  L5_2 = TRSTR
  L5_2 = L5_2["tournament.advisor.phase_wait_descr"]
  return L4_2, L5_2
end

L15_1.get_advisor_text = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_tournament_type
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2.item_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L7_2 = "tournament.play."
    L8_2 = L2_2
    L9_2 = "_type_descr"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2 = L6_2[L7_2]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L15_1.on_tournament_icon_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_advisor_text
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = A0_2.item_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.on_advisor_panel_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2._new_phase
  if not L2_2 then
    L2_2 = require
    L3_2 = "window.tournament.new_phase_alert"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L4_2 = A0_2.root
    L3_2 = L3_2(L4_2)
    A0_2._new_phase = L3_2
  end
  L2_2 = A0_2._new_phase
  L3_2 = L2_2
  L2_2 = L2_2.show
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L15_1.show_new_phase = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "blades_animation"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L12_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/tournament_request.nxa"
  L4_2.scale = 0.04
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_thread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  A0_2.blades_skeleton = L3_2
  L4_2 = L4_1.instance
  L4_2 = L4_2.tournament
  L5_2 = L4_2
  L4_2 = L4_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.get_phase_battle
  L6_2 = A0_2._phase
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2.blades_skeleton
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = "IdleIcon"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2.blades_skeleton
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = "StopIcon"
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
  end
  A0_2.is_attacked = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "attacks_widget"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "attacks_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = fonts
  L8_2 = L6_2.fontName
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2
  L7_2 = L7_2.GetTextWidth
  L9_2 = L6_2.caption
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 20
  L9_2 = L5_2.size
  L9_2 = L9_2.width
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L7_2
  L12_2 = L9_2 - L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2 + L8_2
  L11_2 = L9_2 - L11_2
  L11_2 = L11_2 / 2
  L12_2 = {}
  L13_2 = L11_2
  L14_2 = L6_2.position
  L14_2 = L14_2.top
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L6_2.position = L12_2
  L12_2 = {}
  L13_2 = L10_2
  L14_2 = L6_2.size
  L14_2 = L14_2.height
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L6_2.size = L12_2
  L12_2 = L3_2.transform
  L13_2 = {}
  L14_2 = L11_2 + L10_2
  L14_2 = L14_2 - 2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.Translate = L13_2
  L13_2 = L1_2
  L12_2 = L1_2.AddObject
  L14_2 = L3_2.container
  L12_2(L13_2, L14_2)
  L2_2.object = L1_2
end

L15_1.create_blade_animation = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L2_2 = L1_2
  L1_2 = L1_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_phase_battle
  L3_2 = A0_2._phase
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "attacks_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["window.tournament.attackpoints_anim"]
  if L1_2 then
    L6_2 = 0
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = 1
  ::lbl_22::
  L4_2.count = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2.blades_skeleton
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.create_blade_animation
    L3_2(L4_2)
  end
  L3_2 = A0_2.blades_skeleton
  if L3_2 and L1_2 then
    L3_2 = A0_2.is_attacked
    if L3_2 ~= L1_2 then
      L3_2 = A0_2.blades_skeleton
      L3_2 = L3_2.controller
      L4_2 = L3_2
      L3_2 = L3_2.StartAnimation
      L5_2 = "StopIcon"
      L6_2 = 0
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L3_2 = A0_2.blades_skeleton
    L3_2 = L3_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    L5_2 = "IdleIcon"
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
  end
end

L15_1.setup_attacks_block = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_phase_battle
  L4_2 = A0_2._phase
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  if L2_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["window.tournament.attackpoints.popup_no_attack"]
    if L6_2 then
      goto lbl_19
    end
  end
  L6_2 = TRSTR
  L6_2 = L6_2["window.tournament.attackpoints.popup_attack"]
  ::lbl_19::
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.on_attacks_widget_MouseButtonClick = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.parent
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L15_1.add_thread = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.need_show_absent_message
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L6_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.timer_loose.caption"]
    L3_2.caption = L4_2
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.timer_loose.text"]
    L3_2.text = L4_2
    L2_2(L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.set_absent_showed
    L2_2(L3_2)
  end
end

L15_1.check_show_absent_message = L17_1
return L15_1
