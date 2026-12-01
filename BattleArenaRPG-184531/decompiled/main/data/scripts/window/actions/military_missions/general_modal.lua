local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.tab_bar"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.money_get"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "military_missions_modal"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/military_missions/general_modal.layout"
  L2_2 = {}
  L3_2 = require
  L4_2 = "window.actions.military_missions.tab_quests"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.quests = L3_2
  L3_2 = require
  L4_2 = "window.actions.military_missions.tab_rewards"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.rewards = L3_2
  A0_2.tabs = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "quests"
  end
  A0_2.page_to_activate = L2_2
  L2_2 = A0_2.tabs
  L3_2 = A0_2.page_to_activate
  L2_2 = L2_2[L3_2]
  A0_2.active_tab = L2_2
  A0_2.time = 0
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.page_container = L1_2
  L1_2 = L2_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.page_to_activate
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_action
  L1_2(L2_2)
  L1_2 = A0_2._action
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "military_missions"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._action = nil
  L3_2 = L2_2.active
  if L3_2 then
    A0_2._action = L2_2
  end
end

L10_1.fill_action = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_current_progress
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "progress_counter"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L6_1.int_to_string
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = " "
  L6_2 = TRSTR
  L6_2 = L6_2.icon_glory
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L3_2 = A0_2.tab_bar
  L4_2 = L3_2
  L3_2 = L3_2.update_notifications
  L3_2(L4_2)
end

L10_1.update_content = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_action
  L1_2(L2_2)
  L1_2 = A0_2._action
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.on_show_modal
    if L1_2 then
      L1_2 = A0_2.active_tab
      L2_2 = L1_2
      L1_2 = L1_2.on_show_modal
      L1_2(L2_2)
    end
  end
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.page_container
  A1_2.container = L3_2
  A0_2.active_tab = A1_2
  L3_2 = true
  return L3_2
end

L10_1.on_tab_change = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._action
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2.button
    L5_2 = TRSTR
    L5_2 = L5_2["guild_chest.finished"]
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._lock_close
  L2_2 = not L2_2
  return L2_2
end

L10_1.on_tab_click = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.update_notifications
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
  L2_2 = A0_2.need_close
  if L2_2 then
    L2_2 = A0_2._lock_close
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L10_1.update = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.military_missions
  return L1_2
end

L10_1.get_model = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = A0_2._action
  if L2_2 then
    L2_2 = A0_2._action
    L2_2 = L2_2.end_at
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = 0
  ::lbl_10::
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L3_2 = L2_2 - L3_2
  L4_2 = L3_2 <= 0
  A0_2.need_close = L4_2
end

L10_1.update_time = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.drop_progress
  L6_2 = A2_2
  L5_2 = A2_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L7_2 = "glory"
  L8_2 = "#ca4afa"
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L10_1.show_progress_drop = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  if not L5_2 then
    return
  end
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.currency
  L6_2 = L6_2[A3_2]
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "drop_target_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.absoluteLeft
  L10_2 = L7_2.width
  L10_2 = L10_2 * 0.5
  L9_2 = L9_2 + L10_2
  L10_2 = L7_2.absoluteTop
  L11_2 = L7_2.height
  L11_2 = L11_2 * 0.5
  L10_2 = L10_2 + L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L9_1.absolute_center
  L10_2 = L5_2
  L9_2 = L9_2(L10_2)
  L10_2 = L4_1.create_fireworks
  L11_2 = {}
  L12_2 = {}
  L13_2 = L9_2[1]
  L14_2 = L9_2[2]
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.start_pos = L12_2
  L11_2.end_pos = L8_2
  L11_2.icon = L6_2
  L11_2.modal = A0_2
  L11_2.count = A2_2
  L11_2.skip_sound = true
  
  function L12_2()
    local L0_3, L1_3
  end
  
  L11_2.on_end = L12_2
  L12_2 = A4_2 or L12_2
  if not A4_2 then
    L12_2 = "#ca4afa"
  end
  L11_2.popup_colour = L12_2
  L10_2(L11_2)
end

L10_1.drop_progress = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
  L2_2 = A0_2.active_tab
  if L2_2 then
    L2_2 = A0_2.active_tab
    L2_2 = L2_2.process_events
    if L2_2 then
      L2_2 = A0_2.active_tab
      L3_2 = L2_2
      L2_2 = L2_2.process_events
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L10_1.process_events = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["military_missions.progress_info"]
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.on_progress_panel_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.alpha
    if 1 <= L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.on_window_close_pressed
      L1_2(L2_2)
    end
  end
end

L10_1.on__Main_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_close_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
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

L10_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2._lock_close = true
end

L10_1.lock = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2._lock_close = nil
end

L10_1.unlock = L11_1

function L11_1(A0_2)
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
    L1_3 = "window.choose_pass.choose_military_pass_modal"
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
      L1_3 = A0_2.active_tab
      if L1_3 then
        L1_3 = A0_2.active_tab
        L1_3 = L1_3.on_buy_pass
        if L1_3 then
          L1_3 = A0_2.active_tab
          L2_3 = L1_3
          L1_3 = L1_3.on_buy_pass
          L1_3(L2_3)
        end
      end
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.show_pass_window = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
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

L10_1.show_chest_open = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = L7_1.donate
    L0_3 = L0_3.by_id
    L1_3 = A2_2
    L0_3 = L0_3[L1_3]
    L1_3 = L8_1.purchas_item_select
    L2_3 = L0_3
    L3_3 = A0_2
    L4_3 = A1_2
    L5_3 = true
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = A0_2.active_tab
    if L1_3 then
      L1_3 = A0_2.active_tab
      L1_3 = L1_3.on_buy_pass
      if L1_3 then
        L1_3 = A0_2.active_tab
        L2_3 = L1_3
        L1_3 = L1_3.on_buy_pass
        L1_3(L2_3)
      end
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.unlock
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L10_1.buy_pass = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L9_1.drop_rewards
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
end

L10_1.drop_rewards = L11_1
return L10_1
