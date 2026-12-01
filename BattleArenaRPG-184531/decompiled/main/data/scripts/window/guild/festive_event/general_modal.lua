local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tab_bar"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.festive_event.event_tab"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.guild.festive_event.tab_quests"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.guild.festive_event.tab_top"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.festive_event.tab_donate_shop"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.vip.vip_shop_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.money_get"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.challenge.all_rewards_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.reward_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.modal_base"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L15_1
L16_1 = L16_1(L17_1)
L16_1.name = "festive_modal"
L17_1 = {}
L17_1.halloween = "ui/guild/festive_event/halloween_general_window.layout"
L17_1.cyberd = "ui/guild/festive_event/common_general_window.layout"
L18_1 = {}
L18_1.halloween = "#9323b3"
L18_1.cyberd = "#7bafc7"
L19_1 = {}
L19_1.nyear = "festive_nyear_back"
L19_1.lunar = "festive_lunar_back"
L19_1.easter = "festive_easter_back"

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_action_info
  L2_2(L3_2)
  L2_2 = A0_2.action_info
  L2_2 = L2_2.def
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.reskin
  if not L3_2 then
    L3_2 = "cyberd"
  end
  A0_2._reskin = L3_2
  L3_2 = A0_2._reskin
  L3_2 = L17_1[L3_2]
  if not L3_2 then
    L3_2 = L17_1.cyberd
  end
  A0_2.layout = L3_2
  L3_2 = {}
  L4_2 = L2_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.event = L4_2
  L4_2 = L3_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L3_2.quests = L4_2
  A0_2.tabs = L3_2
  L3_2 = L6_1.instance
  L4_2 = L3_2.guild
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_joined
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A0_2.tabs
      L6_2 = L5_1
      L7_2 = A0_2
      L6_2 = L6_2(L7_2)
      L5_2.shop = L6_2
      L5_2 = A0_2.tabs
      L6_2 = L4_1
      L7_2 = A0_2
      L6_2 = L6_2(L7_2)
      L5_2.top = L6_2
    end
  end
  A0_2._time = 1
  L5_2 = L6_1.instance
  L5_2 = L5_2.festive_controller
  A0_2._controller = L5_2
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = "event"
  end
  A0_2._active_tab = L5_2
end

L16_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.festive_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.action_info = L3_2
end

L16_1.load_action_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_action_info
  L1_2(L2_2)
  L1_2 = A0_2.action_info
  L1_2 = L1_2.active
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = L6_1.instance
  L2_2 = A0_2.action_info
  L2_2 = L2_2.def
  A0_2._season = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.set_user_profile_data
  L4_2 = "last_festive_season"
  L5_2 = A0_2._season
  L5_2 = L5_2.id
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.load_info
  L2_2(L3_2)
  L2_2 = L13_1
  L3_2 = A0_2.root
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.all_rewards_popup = L2_2
  L2_2 = L14_1
  L3_2 = A0_2.root
  L4_2 = "festive"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.skin_popup = L2_2
  L2_2 = L1_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = A0_2.tabs
  L6_2 = A0_2._active_tab
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tab_bar = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "goto_event"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "lb_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "festive_event."
  L5_2 = A0_2._reskin
  L6_2 = ".event_tab.name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = A0_2.tabs
  L2_2 = L2_2.shop
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "goto_shop"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L2_2 = A0_2.tabs
  L2_2 = L2_2.top
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "goto_top"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2._controller
    L1_3 = L0_3
    L0_3 = L0_3.is_loaded
    L0_3 = L0_3(L1_3)
    if not L0_3 then
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.reset_data
      L0_3(L1_3)
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.load_guild_info
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.guild
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = L1_2.guild
      L1_3 = L0_3
      L0_3 = L0_3.waiting_guild_info
      L0_3 = L0_3(L1_3)
      if L0_3 then
        while true do
          L0_3 = L1_2.guild
          L1_3 = L0_3
          L0_3 = L0_3.waiting_guild_info
          L0_3 = L0_3(L1_3)
          if not L0_3 then
            break
          end
          L0_3 = coroutine
          L0_3 = L0_3.yield
          L0_3()
        end
      end
      L0_3 = L1_2.guild
      L1_3 = L0_3
      L0_3 = L0_3.is_joined
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = L12_1
        L0_3 = L0_3()
        L1_3 = L0_3
        L0_3 = L0_3.get_guild_info_controller
        L0_3 = L0_3(L1_3)
        A0_2.guild_info_controller = L0_3
        L0_3 = A0_2.guild_info_controller
        L1_3 = L0_3
        L0_3 = L0_3.load_cached
        L0_3(L1_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  end
end

L16_1.on_show = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_dots
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_action_info
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  if L1_2 then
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
end

L16_1.on_show_modal = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  return L1_2
end

L16_1.get_model = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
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
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.get_current_tab
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L2_2.update
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.update
        L5_2 = 1
        L3_2(L4_2, L5_2)
      end
    end
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2.is_lock
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L16_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.action_info
  L3_2 = L2_2.end_at
  if L3_2 then
    L3_2 = L2_2.end_at
    L3_2 = L2_2.end_at
    L3_2 = L1_2 < L3_2 and L3_2
  end
  if L3_2 and 0 < L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "timer"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L8_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    A0_2._need_close = true
  end
end

L16_1.check_action = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.update_notifications
    L1_2(L2_2)
  end
end

L16_1.update_dots = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L1_2 = A0_2.tab_bar
    L2_2 = L1_2
    L1_2 = L1_2.on_close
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
  L1_2 = A0_2.skin_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.on_close = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  end
  L2_2 = A1_2.world_change
  if L2_2 then
    L2_2 = A0_2._controller
    L3_2 = L2_2
    L2_2 = L2_2.is_loaded
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.start_thread
      
      function L4_2()
        local L0_3, L1_3
        L0_3 = A0_2._controller
        L1_3 = L0_3
        L0_3 = L0_3.load_guild_info
        L0_3(L1_3)
      end
      
      L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
end

L16_1.process_events = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.lock
  L3_2(L4_2)
  L3_2 = L10_1.purchas_item_select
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

L16_1.purchase_pack = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "gems_root"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 and A3_2 and 0 < A3_2 then
    L7_2 = L9_1.drop_rewards_widget
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A5_2.festive_items
  if L7_2 then
    L7_2 = require
    L8_2 = "window.guild.festive_event.elements_opening_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L9_2 = A5_2.festive_items
    L10_2 = A2_2
    L11_2 = false
    L12_2 = A0_2._reskin
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L10_2 = L8_2
    L9_2 = L8_2.show
    L9_2(L10_2)
  end
end

L16_1.drop_rewards = L20_1

function L20_1(A0_2)
  local L1_2
  A0_2.is_lock = true
end

L16_1.lock = L20_1

function L20_1(A0_2)
  local L1_2
  A0_2.is_lock = nil
end

L16_1.unlock = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_lock
  L1_2 = not L1_2
  return L1_2
end

L16_1.on_tab_click = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.choose_pass.choose_festive_pass_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.unlock
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L16_1.show_pass_window = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L7_1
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_popup = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.drop_progress
  L7_2 = A2_2
  L6_2 = A2_2.findWidget
  L8_2 = "scores_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L16_1.show_progress_drop = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2
  if not L4_2 or not A3_2 then
    return
  end
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/festive_event/"
  L8_2 = A0_2._reskin
  L9_2 = "/scores.nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.SetSize
  L8_2 = 18
  L9_2 = 18
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = {}
  L7_2 = A3_2.absoluteLeft
  L8_2 = A3_2.width
  L8_2 = L8_2 * 0.5
  L7_2 = L7_2 + L8_2
  L8_2 = A3_2.absoluteTop
  L9_2 = A3_2.height
  L9_2 = L9_2 * 0.5
  L8_2 = L8_2 + L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = L9_1.absolute_center
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L8_2 = L11_1.create_fireworks
  L9_2 = {}
  L10_2 = {}
  L11_2 = L7_2[1]
  L12_2 = L7_2[2]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.start_pos = L10_2
  L9_2.end_pos = L6_2
  L9_2.icon = L5_2
  L9_2.modal = A0_2
  L9_2.count = A2_2
  L9_2.skip_sound = true
  
  function L10_2()
    local L0_3, L1_3
  end
  
  L9_2.on_end = L10_2
  L9_2.popup_colour = "#ca4afa"
  L8_2(L9_2)
end

L16_1.drop_progress = L20_1
L20_1 = L0_1.class
L21_1 = L7_1
L20_1 = L20_1(L21_1)

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2.quest_data
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "rewards_info"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "complete"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = 240
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = 240
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = 240
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L8_2 = 0
  L9_2 = 6
  L10_2 = L3_2.title
  L5_2.caption = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = 0
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L5_2.position = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = L5_2.textSize
  L12_2 = L12_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L5_2.size = L10_2
  L10_2 = L8_2 + L9_2
  L11_2 = L5_2.height
  L8_2 = L10_2 + L11_2
  L10_2 = L3_2.description
  if L10_2 then
    L6_2.visible = true
    L10_2 = {}
    L12_2 = L6_2
    L11_2 = L6_2.findWidget
    L13_2 = "description"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L3_2.description
    L11_2.caption = L12_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L10_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L13_2 = L6_2
    L12_2 = L6_2.findWidget
    L14_2 = "cards_icon"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L6_2
    L13_2 = L6_2.findWidget
    L15_2 = "cards_amount"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L3_2.cards_image
    L12_2.image = L14_2
    L14_2 = L3_2.cards_amount
    L13_2.caption = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L10_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L10_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L15_2 = L6_2
    L14_2 = L6_2.findWidget
    L16_2 = "scores_icon"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L6_2
    L15_2 = L6_2.findWidget
    L17_2 = "scores_amount"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L3_2.scores_image
    L14_2.image = L16_2
    L16_2 = L3_2.scores_amount
    L15_2.caption = L16_2
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L10_2
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L10_2
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = 0
    L18_2 = L8_2
    L16_2 = L16_2(L17_2, L18_2)
    L6_2.position = L16_2
    L16_2 = MyGUI
    L16_2 = L16_2.IntSize
    L17_2 = 180
    L18_2 = 20
    L16_2 = L16_2(L17_2, L18_2)
    L6_2.size = L16_2
    L16_2 = L8_2 + L9_2
    L8_2 = L16_2 + 20
    L16_2 = L9_1.center_widgets_in_container_h
    L17_2 = L6_2
    L18_2 = L10_2
    L19_2 = 2
    L16_2(L17_2, L18_2, L19_2)
  else
    L6_2.visible = false
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 0
    L12_2 = 0
    L10_2 = L10_2(L11_2, L12_2)
    L6_2.size = L10_2
  end
  L10_2 = L3_2.complete
  if L10_2 then
    L7_2.visible = true
    L10_2 = L3_2.complete
    L7_2.caption = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 0
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.position = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 180
    L12_2 = L7_2.textSize
    L12_2 = L12_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.size = L10_2
    L10_2 = L8_2 + L9_2
    L11_2 = L7_2.height
    L8_2 = L10_2 + L11_2
  else
    L7_2.visible = false
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 0
    L12_2 = 0
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.size = L10_2
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = 12
  L12_2 = 12
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.position = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = 180
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.size = L10_2
  L10_2 = A0_2.widget
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L4_2.width
  L12_2 = L12_2 + 18
  L13_2 = L4_2.height
  L13_2 = L13_2 + 21
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.size = L11_2
  L10_2 = L20_1.baseclass
  L10_2 = L10_2._setup
  L11_2 = A0_2
  L12_2 = A1_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
end

L20_1._setup = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.quest_popup
  if not L3_2 then
    L3_2 = L20_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/guild/festive_event/quest_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.quest_popup = L3_2
  end
  L3_2 = A0_2.quest_popup
  L3_2.quest_data = A2_2
  L3_2 = A0_2.quest_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = nil
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.show_quest_popup = L21_1

function L21_1()
  local L0_2, L1_2, L2_2
  L0_2 = require
  L1_2 = "client.actions.special_actions"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.festive_event
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.override_title
  return L2_2
end

L16_1.get_unlock_skin_name = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L7_1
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

L16_1.show_error_msg = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._reskin
  L1_2 = L18_1[L1_2]
  if not L1_2 then
    L1_2 = L18_1.cyberd
  end
  return L1_2
end

L16_1.get_bg_colour = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2._reskin
  L1_2 = L19_1[L1_2]
  return L1_2
end

L16_1.get_bp_panel_skins = L21_1
return L16_1
