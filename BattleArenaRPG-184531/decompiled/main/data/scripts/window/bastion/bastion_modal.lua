local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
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
L4_1 = "window.bastion.bastion_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.bastion.top_tab"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.bastion.shop_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.bastion.donate_shop_tab"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.legend_offer_tab"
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
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.commands"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.utils"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.message_box"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.modal_base"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.vip.vip_shop_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.utils"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.challenge.all_rewards_popup"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L16_1
L20_1 = L20_1(L21_1)
L20_1.name = "bastion_modal"
L20_1.s_none = "none"
L20_1.s_requested = "requested"
L20_1.s_started = "started"
L20_1.s_completed = "completed"
L21_1 = "[bastion_modal]"

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "bastion"
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/bastion/bastion_window.layout"
  L2_2 = {}
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.bastion = L3_2
  L3_2 = L4_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.top = L3_2
  L3_2 = L6_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.donate_shop = L3_2
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.shop = L3_2
  A0_2.tabs = L2_2
  L2_2 = L8_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.bastion
  L6_2 = L4_2
  L5_2 = L4_2.get_current_season_id
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L2_1.bastion_seasons
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.legend_offer_rewards
    if L7_2 then
      L7_2 = L6_2.legend_offer_rewards
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = A0_2.tabs
        L8_2 = L7_1
        L9_2 = A0_2
        L10_2 = "ui/bastion/legend_hero_offer_tab.layout"
        L11_2 = "bastion"
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L7_2.legend_offer = L8_2
      end
    end
  end
  A0_2._time = 0
  A0_2.active_tab_name = A1_2
end

L20_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.instance
  L2_2 = L1_2.bastion
  L3_2 = L2_2._lock_state
  if L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_completed
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.change_state
      L5_2 = A0_2.s_completed
      L3_2(L4_2, L5_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.change_state
      L5_2 = A0_2.s_started
      L3_2(L4_2, L5_2)
    end
  else
    L4_2 = L2_2
    L3_2 = L2_2.is_requested
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.change_state
      L5_2 = A0_2.s_requested
      L3_2(L4_2, L5_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.change_state
      L5_2 = A0_2.s_none
      L3_2(L4_2, L5_2)
    end
  end
end

L20_1.check_bastion_state = L22_1

function L22_1(A0_2, A1_2)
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
  L3_2 = L21_1
  L4_2 = "change_state"
  L5_2 = tostring
  L6_2 = A0_2._state
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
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
    L3_2 = L3_2.bastion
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
      L3_2 = L3_2.bastion
      L4_2 = L3_2
      L3_2 = L3_2.update_info_if_empty
      L3_2(L4_2)
      L3_2 = application
      L3_2 = L3_2.app
      L3_2.ScreenKeepOn = false
    else
      L3_2 = A0_2.s_requested
      if A1_2 == L3_2 then
        L3_2 = application
        L3_2 = L3_2.app
        L3_2.ScreenKeepOn = true
      end
    end
  end
end

L20_1.change_state = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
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

L20_1.update_current_state = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  if not L1_2 then
    L1_2 = A0_2.s_none
  end
  return L1_2
end

L20_1.get_state = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.active_tab_name
  if not L1_2 then
    L1_2 = "bastion"
  end
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_bastion_state
  L2_2(L3_2)
  L2_2 = L19_1
  L3_2 = A0_2.root
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.all_rewards_popup = L2_2
  L2_2 = L1_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = A0_2.tabs
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tab_bar = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2(L3_2)
  L2_2 = L8_1.instance
  L2_2 = L2_2.bastion
  L3_2 = L8_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_current_season_id
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L8_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.set_user_profile_data
  L7_2 = "last_bastion_season"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L8_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.shop_bastion
  L6_2 = L5_2.config
  L6_2 = L6_2.season_id
  if L4_2 ~= L6_2 then
    L6_2 = L13_1.start_action
    L7_2 = {}
    L7_2.action = "bastion"
    L6_2 = L6_2(L7_2)
    L7_2 = L8_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.execute
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.close
      L7_2(L8_2)
      return
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.send_open_stat
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.align_tabs
  L6_2(L7_2)
end

L20_1.on_show = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L8_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.bastion
  L5_2 = L3_2
  L4_2 = L3_2.get_current_season_id
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L2_1.bastion_seasons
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
  L9_2 = "goto_shop"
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

L20_1.align_tabs = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L20_1.update_dots = L22_1

function L22_1(A0_2)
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
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L1_2.ScreenKeepOn = false
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.on_close = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_bastion_state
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

L20_1.on_show_modal = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.tab_bar
  if L2_2 then
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.get_current_tab
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L2_2.process_events
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.process_events
        L5_2 = A1_2
        L3_2(L4_2, L5_2)
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.check_bastion_state
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_dots
    L3_2(L4_2)
  end
end

L20_1.process_events = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.bastion_settings
  L1_2 = L1_2.season_end_timeout
  L2_2 = L8_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L8_1.instance
  L3_2 = L3_2.bastion
  L4_2 = L3_2
  L3_2 = L3_2.get_lost_season_time
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 and 0 < L3_2 then
    if L1_2 >= L3_2 then
      L4_2 = L14_1.colors
      L4_2 = L4_2.insufficient
      if L4_2 then
        goto lbl_22
      end
    end
    L4_2 = ""
    ::lbl_22::
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L7_2 = L10_1.timediff_tostring
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["tournament.finished"]
    L4_2.caption = L5_2
    L4_2 = A0_2._event_finished
    if not L4_2 then
      A0_2._event_finished = 1
    end
  end
end

L20_1.update_timer = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.get_current_tab
  L2_2 = L2_2(L3_2)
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
  end
  L3_2 = A0_2._event_finished
  if L3_2 then
    L3_2 = A0_2._event_finished
    if 0 < L3_2 and L2_2 then
      L3_2 = A0_2.is_lock
      if not L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.show_complete_mb
        L3_2(L4_2)
      end
    end
  end
end

L20_1.update = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._event_finished = -1
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L15_1.show_and_wait
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["bastion.cancel_mail.title"]
    L1_3.caption = L2_3
    L2_3 = TRSTR
    L2_3 = L2_3["bastion.cancel_mail.text"]
    L1_3.text = L2_3
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3.yes
    L2_3.caption = L3_3
    L1_3.ok = L2_3
    L0_3(L1_3)
    L0_3 = L13_1.bastion_rotten_cancel
    L1_3 = {}
    L0_3 = L0_3(L1_3)
    L1_3 = L8_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L20_1.show_complete_mb = L22_1

function L22_1(A0_2, A1_2)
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

L20_1.show_error_msg = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_bastion_pass_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L1_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_dots
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_current_state
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L20_1.show_pass_window = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L9_1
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
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L20_1.show_popup = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L8_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.check_server_update
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["server_is_update.popup"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = L3_2.bastion
  L6_2 = L4_2
  L5_2 = L4_2.is_requested
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_active
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      goto lbl_22
    end
  end
  do return end
  ::lbl_22::
  L5_2 = L2_1.bastion_types
  L5_2 = L5_2.by_type
  L5_2 = L5_2[A2_2]
  L6_2 = L8_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.bastion_tickets
  L7_2 = L5_2.join_cost
  if L6_2 < L7_2 then
    L7_2 = L11_1.add_bastion_tickets
    L7_2()
    return
  else
    L8_2 = L4_2
    L7_2 = L4_2.before_try_join
    L9_2 = L5_2
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L10_2 = application
      L10_2 = L10_2.stat
      L11_2 = L10_2
      L10_2 = L10_2.send_event
      L12_2 = "window"
      L13_2 = {}
      L13_2.mechanics = "button_click"
      L13_2.k1 = "bastion"
      L13_2.k2 = "group_search"
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = A0_2
      L10_2 = A0_2.start_thread
      
      function L12_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
        L0_3 = L12_1
        L1_3 = {}
        L2_3 = TRSTR
        L2_3 = L2_3["tournament_canceled.applying_command"]
        L1_3.text = L2_3
        L0_3 = L0_3(L1_3)
        L1_3 = L4_2
        L2_3 = L1_3
        L1_3 = L1_3.request_join
        L3_3 = L5_2.id
        L1_3, L2_3 = L1_3(L2_3, L3_3)
        L4_3 = L0_3
        L3_3 = L0_3.close
        L3_3(L4_3)
        if not L1_3 then
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.show_error_msg
          L5_3 = TRSTR
          L6_3 = "bastion."
          L7_3 = L2_3
          L6_3 = L6_3 .. L7_3
          L5_3 = L5_3[L6_3]
          L3_3(L4_3, L5_3)
        end
      end
      
      L10_2(L11_2, L12_2)
    else
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L13_2 = "bastion."
      L14_2 = L8_2
      L13_2 = L13_2 .. L14_2
      L12_2 = L12_2[L13_2]
      L11_2.time = L9_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L12_2 = A0_2
      L11_2 = A0_2.show_error_msg
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L20_1.do_join = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.do_join
  L4_2 = A1_2
  L5_2 = "tickets"
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.on_join_btn_click = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L8_1.instance
  L2_2 = L2_2.bastion
  L4_2 = L2_2
  L3_2 = L2_2.get_multy_type_def
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.before_try_join
  L6_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  if not L4_2 and L5_2 == "need_pass" then
    L8_2 = A0_2
    L7_2 = A0_2.show_pass_window
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.do_join
  L9_2 = A1_2
  L10_2 = L3_2.type
  L7_2(L8_2, L9_2, L10_2)
end

L20_1.on_multy_join_btn_click = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L8_1.instance
  L2_2 = L2_2.bastion
  L4_2 = L2_2
  L3_2 = L2_2.get_active_type_def
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "window.bastion.cancel_alert"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.start_thread
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
  end
  
  L6_2(L7_2, L8_2)
end

L20_1.on_off_bnt_click = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.bastion_settings
  L2_2 = L2_2.season_end_timeout
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["bastion.season.alert_timer"]
  L6_2 = "#0fe7ff"
  L7_2 = L10_1.timediff_to_hms_string
  L8_2 = L2_2
  L9_2 = true
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "#ffffff"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.time = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_popup
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L20_1.on_timer_panel_MouseButtonClick = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.lock
  L3_2(L4_2)
  L3_2 = L17_1.purchas_item_select
  L4_2 = A1_2
  L5_2 = A0_2
  L6_2 = A2_2
  L7_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.unlock
  L4_2(L5_2)
  return L3_2
end

L20_1.purchase_pack = L22_1

function L22_1(A0_2)
  local L1_2
  A0_2.is_lock = true
end

L20_1.lock = L22_1

function L22_1(A0_2)
  local L1_2
  A0_2.is_lock = nil
end

L20_1.unlock = L22_1

function L22_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_lock
  L1_2 = not L1_2
  return L1_2
end

L20_1.on_tab_click = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = A1_2
  end
  if L6_2 then
    L7_2 = L18_1.drop_rewards
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "big_reward_container"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L18_1.drop_rewards
    L9_2 = L7_2
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
end

L20_1.drop_rewards = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = "mechanics_enter"
  L1_2.k1 = "bastion"
  L1_2[1] = L2_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "window"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.send_open_stat = L22_1
return L20_1
