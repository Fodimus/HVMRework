local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tab_bar"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.tournament.tournament_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.legend_offer_tab"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.tournament.top_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.tournament.shop_tab"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.tournament.sale_tab"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.context"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.modal_base"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L11_1
L12_1 = L12_1(L13_1)
L12_1.name = "tournament_modal"
L12_1.s_none = "none"
L12_1.s_requested = "requested"
L12_1.s_started = "started"
L12_1.s_completed = "completed"
L13_1 = 5
L14_1 = 5
L15_1 = "[tournament_modal]"

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "tournament"
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/tournament/tournament_window.layout"
  L2_2 = {}
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.tournament = L3_2
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.top = L3_2
  L3_2 = L6_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.shop = L3_2
  L3_2 = L7_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.sale = L3_2
  A0_2.tabs = L2_2
  L2_2 = L8_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.tournament
  L6_2 = L4_2
  L5_2 = L4_2.get_current_season_id
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L2_1.tournament_seasons
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.legend_offer_rewards
    if L7_2 then
      L7_2 = L6_2.legend_offer_rewards
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = A0_2.tabs
        L8_2 = L4_1
        L9_2 = A0_2
        L10_2 = "ui/tournament/legend_hero_offer_tab.layout"
        L11_2 = "tournament"
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L7_2.legend_offer = L8_2
      end
    end
  end
  A0_2._time = 0
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = "tournament"
  end
  A0_2.active_tab_name = L6_2
end

L12_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.instance
  L2_2 = L1_2.tournament
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_active
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_completed
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.change_state
      L6_2 = A0_2.s_completed
      L4_2(L5_2, L6_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.change_state
      L6_2 = A0_2.s_started
      L4_2(L5_2, L6_2)
    end
  else
    L5_2 = L2_2
    L4_2 = L2_2.is_requested
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.change_state
      L6_2 = A0_2.s_requested
      L4_2(L5_2, L6_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.change_state
      L6_2 = A0_2.s_none
      L4_2(L5_2, L6_2)
    end
  end
end

L12_1.check_tournament_state = L16_1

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
  L3_2 = L15_1
  L4_2 = "change_state"
  L5_2 = tostring
  L6_2 = A0_2._state
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._force_update_phase_timer = nil
  L2_2 = A0_2.s_started
  L2_2 = A1_2 == L2_2
  A0_2._state = A1_2
  L3_2 = A0_2.tab_bar
  if L3_2 then
    L3_2 = A0_2.tab_bar
    L4_2 = L3_2
    L3_2 = L3_2.get_current_tab
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.update_state
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.update_state
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
    end
  end
  L3_2 = A0_2.s_started
  if A1_2 == L3_2 then
    L3_2 = L8_1.instance
    L3_2 = L3_2.tournament
    L4_2 = L3_2
    L3_2 = L3_2.update_info
    L3_2(L4_2)
    L3_2 = application
    L3_2 = L3_2.app
    L3_2.ScreenKeepOn = false
  else
    L3_2 = A0_2.s_completed
    if A1_2 == L3_2 then
      L3_2 = L8_1.instance
      L3_2 = L3_2.tournament
      L4_2 = L3_2
      L3_2 = L3_2.update_info_if_empty
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.check_force_update
      L3_2(L4_2)
      L3_2 = application
      L3_2 = L3_2.app
      L3_2.ScreenKeepOn = false
    else
      L3_2 = A0_2.s_requested
      if A1_2 == L3_2 then
        L3_2 = L8_1.instance
        L3_2 = L3_2.tournament
        L4_2 = L3_2
        L3_2 = L3_2.check_status
        L3_2(L4_2)
        L3_2 = L13_1
        A0_2._check_status_time = L3_2
        L3_2 = application
        L3_2 = L3_2.app
        L3_2.ScreenKeepOn = true
      end
    end
  end
end

L12_1.change_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L15_1
  L3_2 = "update_current_state"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.get_current_tab
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = L1_2.update_current_state
      if L2_2 then
        L3_2 = L1_2
        L2_2 = L1_2.update_current_state
        L4_2 = A0_2._state
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L12_1.update_current_state = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  if not L1_2 then
    L1_2 = A0_2.s_none
  end
  return L1_2
end

L12_1.get_state = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scene
  L1_2 = L1_2.scene_popup
  if L1_2 then
    L1_2 = A0_2.scene
    L1_2 = L1_2.scene_popup
    L1_2 = L1_2._popup
    L1_2 = L1_2.is_showed
    if L1_2 then
      L1_2 = A0_2.scene
      L1_2 = L1_2.scene_popup
      L1_2 = L1_2.mechanics
      if L1_2 == "tournament" then
        L1_2 = A0_2.scene
        L1_2 = L1_2.scene_popup
        L1_2 = L1_2._popup
        L2_2 = L1_2
        L1_2 = L1_2.hide
        L1_2(L2_2)
      end
    end
  end
end

L12_1.hide_tournament_popup = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_tournament_popup
  L1_2(L2_2)
  L1_2 = A0_2.tabs
  L2_2 = A0_2.active_tab_name
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    A0_2.active_tab_name = "tournament"
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_tournament_state
  L1_2(L2_2)
  L1_2 = L1_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.active_tab_name
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_dots
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_timer
  L1_2(L2_2)
  L1_2 = A0_2.popup
  if not L1_2 then
    L1_2 = L9_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/baloon_title.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.popup = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
  L1_2 = L8_1.instance
  L1_2 = L1_2.tournament
  L2_2 = L8_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_current_season_id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L8_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.set_user_profile_data
  L6_2 = "last_tournament_season"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.align_tabs
  L4_2(L5_2)
end

L12_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L8_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.tournament
  L5_2 = L3_2
  L4_2 = L3_2.get_current_season_id
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L2_1.tournament_seasons
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = L5_2.legend_offer_rewards
    if L6_2 then
      L6_2 = L5_2.legend_offer_rewards
      L6_2 = L6_2[1]
      if L6_2 then
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "timer_panel"
        L6_2 = L6_2(L7_2, L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.findWidget
        L9_2 = "timer"
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A0_2.root
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = "tabs_panel"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = A0_2.root
        L10_2 = L9_2
        L9_2 = L9_2.findWidget
        L11_2 = "goto_legend_offer"
        L9_2 = L9_2(L10_2, L11_2)
        L9_2.visible = true
        L10_2 = MyGUI
        L10_2 = L10_2.IntSize
        L11_2 = L6_2.size
        L11_2 = L11_2.width
        L11_2 = L11_2 - 20
        L12_2 = L6_2.size
        L12_2 = L12_2.height
        L10_2 = L10_2(L11_2, L12_2)
        L6_2.size = L10_2
        L10_2 = MyGUI
        L10_2 = L10_2.IntSize
        L11_2 = L7_2.size
        L11_2 = L11_2.width
        L11_2 = L11_2 - 20
        L12_2 = L7_2.size
        L12_2 = L12_2.height
        L10_2 = L10_2(L11_2, L12_2)
        L7_2.size = L10_2
        L10_2 = L8_2.size
        L10_2 = L10_2.width
        L10_2 = L10_2 + 6
        L11_2 = MyGUI
        L11_2 = L11_2.IntSize
        L12_2 = L10_2
        L13_2 = L6_2.size
        L13_2 = L13_2.height
        L11_2 = L11_2(L12_2, L13_2)
        L8_2.size = L11_2
        L11_2 = MyGUI
        L11_2 = L11_2.IntPoint
        L12_2 = L8_2.position
        L12_2 = L12_2.left
        L12_2 = L12_2 - 20
        L13_2 = L8_2.position
        L13_2 = L13_2.top
        L11_2 = L11_2(L12_2, L13_2)
        L8_2.position = L11_2
        L12_2 = L8_2
        L11_2 = L8_2.getChildCount
        L11_2 = L11_2(L12_2)
        L12_2 = L9_2.size
        L12_2 = L12_2.width
        L12_2 = L10_2 - L12_2
        L13_2 = L11_2 - 1
        L12_2 = L12_2 / L13_2
        L13_2 = L9_2.size
        L13_2 = L13_2.width
        L14_2 = 2
        L15_2 = L11_2
        L16_2 = 1
        for L17_2 = L14_2, L15_2, L16_2 do
          L19_2 = L8_2
          L18_2 = L8_2.getChildAt
          L20_2 = L17_2 - 1
          L18_2 = L18_2(L19_2, L20_2)
          L19_2 = MyGUI
          L19_2 = L19_2.IntPoint
          L20_2 = L13_2
          L21_2 = L18_2.position
          L21_2 = L21_2.top
          L19_2 = L19_2(L20_2, L21_2)
          L18_2.position = L19_2
          L19_2 = MyGUI
          L19_2 = L19_2.IntSize
          L20_2 = L12_2
          L21_2 = L18_2.size
          L21_2 = L21_2.height
          L19_2 = L19_2(L20_2, L21_2)
          L18_2.size = L19_2
          L13_2 = L13_2 + L12_2
        end
      end
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "tab_sale_title"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "tab_sale_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "goto_sale"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.size
  L8_2 = L8_2.width
  L8_2 = L8_2 * 0.5
  L9_2 = L5_2.position
  L9_2 = L9_2.left
  L10_2 = L6_2.position
  L10_2 = L10_2.left
  L9_2 = L9_2 - L10_2
  L10_2 = L5_2.textSize
  L10_2 = L10_2.width
  L11_2 = L6_2.size
  L11_2 = L11_2.width
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 + L9_2
  L10_2 = L10_2 * 0.5
  L10_2 = L8_2 - L10_2
  L11_2 = {}
  L12_2 = L5_2.position
  L12_2 = L12_2.left
  L12_2 = L12_2 + L10_2
  L13_2 = L5_2.position
  L13_2 = L13_2.top
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L5_2.position = L11_2
  L11_2 = {}
  L12_2 = L6_2.position
  L12_2 = L12_2.left
  L12_2 = L12_2 + L10_2
  L13_2 = L6_2.position
  L13_2 = L13_2.top
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L6_2.position = L11_2
end

L12_1.align_tabs = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L12_1.update_dots = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.instance
  L2_2 = L1_2.tournament
  L3_2 = L2_2.tournament_popup
  L4_2 = L3_2
  L3_2 = L3_2.clear_message
  L3_2(L4_2)
end

L12_1.clear_message = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.clear_message
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L1_2.ScreenKeepOn = false
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_tournament_state
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.on_show_modal
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.on_show_modal
      L2_2(L3_2)
    end
  end
end

L12_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = "mechanics_enter"
  L1_2.k1 = "tournament"
  L1_2[1] = L2_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "window"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.send_open_stat = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L15_1
  L3_2 = "process_events"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_tournament_state
  L1_2(L2_2)
end

L12_1.process_events = L16_1

function L16_1(A0_2, A1_2)
end

L12_1.on_tab_change = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L8_1.instance
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.get_lost_season_time
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 and 0 < L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "timer"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L10_1.timediff_tostring
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "timer"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.finished"]
    L3_2.caption = L4_2
  end
end

L12_1.update_timer = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_season_complete
  L2_2(L3_2)
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.get_current_tab
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.update
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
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
    L3_2 = A0_2.update_timer
    L3_2(L4_2)
    L3_2 = A0_2._state
    L4_2 = A0_2.s_started
    if L3_2 == L4_2 then
      L3_2 = A0_2._force_update_phase_timer
      if L3_2 then
        L3_2 = A0_2._force_update_phase_timer
        L3_2 = L3_2 - 1
        A0_2._force_update_phase_timer = L3_2
        L3_2 = A0_2._force_update_phase_timer
        if L3_2 < 0 then
          A0_2._force_update_phase_timer = nil
          L3_2 = log
          L3_2 = L3_2.info
          L4_2 = L15_1
          L5_2 = "force update timer over"
          L3_2(L4_2, L5_2)
          L3_2 = L8_1.instance
          L3_2 = L3_2.tournament
          L4_2 = L3_2
          L3_2 = L3_2.update_info
          L5_2 = true
          L3_2(L4_2, L5_2)
        end
      end
      L4_2 = A0_2
      L3_2 = A0_2.check_force_update
      L3_2(L4_2)
    else
      L3_2 = A0_2._state
      L4_2 = A0_2.s_completed
      if L3_2 == L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.check_force_update
        L3_2(L4_2)
      else
        L3_2 = A0_2._state
        L4_2 = A0_2.s_requested
        if L3_2 == L4_2 then
          L3_2 = A0_2._check_status_time
          L3_2 = L3_2 - 1
          A0_2._check_status_time = L3_2
          L3_2 = A0_2._check_status_time
          if L3_2 < 0 then
            L3_2 = L8_1.instance
            L3_2 = L3_2.tournament
            L4_2 = L3_2
            L3_2 = L3_2.check_status
            L3_2(L4_2)
            L3_2 = L13_1
            A0_2._check_status_time = L3_2
          end
        end
      end
    end
  end
end

L12_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L8_1.instance
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.get_lost_season_time
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 or L2_2 <= 0 then
    L3_2 = require
    L4_2 = "window.tournament.tournament_building_controller"
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.on_season_complete
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
  end
end

L12_1.check_season_complete = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L8_1.instance
  L2_2 = L1_2.tournament
  L4_2 = L2_2
  L3_2 = L2_2.get_active_phase
  L3_2, L4_2 = L3_2(L4_2)
  L6_2 = L2_2
  L5_2 = L2_2.is_completed
  L5_2 = L5_2(L6_2)
  if L5_2 then
    return
  elseif not L3_2 then
    return
  else
    L6_2 = L1_2
    L5_2 = L1_2.server_time
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 - L4_2
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = L2_1.tournament_settings
    L6_2 = L6_2.phase_battle_time
    L6_2 = L6_2 - L5_2
    if L6_2 < 0 then
      L7_2 = A0_2._state
      L8_2 = A0_2.s_started
      if L7_2 == L8_2 then
        L7_2 = A0_2._force_update_phase_timer
        if not L7_2 then
          L7_2 = L14_1
          A0_2._force_update_phase_timer = L7_2
          L7_2 = log
          L7_2 = L7_2.info
          L8_2 = L15_1
          L9_2 = "schedule update phase"
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

L12_1.check_force_update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L9_1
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

L12_1.show_error_msg = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["tournament.remaining_time"]
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_timer_panel_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.show_baloon_popup = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L6_2 = "tournament.pass.reward_"
  L7_2 = A2_2.type
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L6_2 = A2_2.amount
  L4_2.amount = L6_2
  L6_2 = A2_2.name
  L4_2.hero_name = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L12_1.show_pass_reward_popup = L16_1
return L12_1
