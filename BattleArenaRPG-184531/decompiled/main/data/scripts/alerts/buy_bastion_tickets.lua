local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "alerts.buy_points_modal_base"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L8_1
L9_1 = L9_1(L10_1)
L9_1.name = "buy_bastion_tickets"
L9_1.parent_visible = true
L10_1 = "bastion_tickets"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "bastion_tickets"
  A0_2.layout = "ui/alerts/buy_points_with_text.layout"
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["bastion_tickets.descr"]
  L1_2.caption = L2_2
end

L9_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_bastion_tickets_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = A0_2.info
  L3_2 = L3_2.amount
  A0_2.amount = L3_2
end

L9_1.get_action_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.buy_bastion_tickets_max
  return L2_2
end

L9_1.get_resets = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "point"
  L2_2.category = "bastion_tickets"
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.spent
    L5_2 = {}
    L5_2.currency = "gems"
    L6_2 = A0_2.info
    L6_2 = L6_2.cost
    L5_2.amount = L6_2
    L5_2.mechanics = "purchase_bastion_tickets"
    L6_2 = L6_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.gems
    L5_2.value = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.receive
    L5_2 = {}
    L5_2.currency = "bastion_tickets"
    L6_2 = A0_2.amount
    L5_2.amount = L6_2
    L5_2.mechanics = "purchase_bastion_tickets"
    L6_2 = L6_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.bastion_tickets
    L5_2.value = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "buy_button"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_1.current_scene
    L5_2 = L4_2
    L4_2 = L4_2.drop_resource
    L6_2 = {}
    L8_2 = L2_2
    L7_2 = L2_2.get_locker
    L9_2 = "bastion_tickets"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.locker = L7_2
    L7_2 = L2_1.absolute_center
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L6_2.start_pos = L7_2
    L7_2 = A0_2.amount
    L6_2.count = L7_2
    L6_2.cmd = L1_2
    L4_2(L5_2, L6_2)
    L4_2 = ui_event_sound
    L5_2 = "tap_gui"
    L4_2(L5_2)
  end
end

L9_1.add_points = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ad_view_ad"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_enabled
  L5_2 = L10_1
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.video_ad
  L5_2 = L4_2
  L4_2 = L4_2.is_available
  L6_2 = L10_1
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L3_2 or not L4_2 then
    L1_2.visible = false
    return
  end
  L1_2.visible = true
  L1_2.stateSelected = L4_2
  L6_2 = A0_2._video_ad_showed
  if not L6_2 then
    A0_2._video_ad_showed = true
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.send_event
    L8_2 = "open_window"
    L9_2 = {}
    L9_2.mechanics = "video_adv"
    L10_2 = L10_1
    L9_2.k1 = L10_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L5_1.video_ad
  L6_2 = L6_2.by_mechanics
  L7_2 = L10_1
  L6_2 = L6_2[L7_2]
  L7_2 = L2_2.model
  L7_2 = L7_2.bastion
  L8_2 = L7_2
  L7_2 = L7_2.get_video_count
  L7_2 = L7_2(L8_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["bastion.video_ad.caption"]
  L11_2 = L6_2.reward_amount
  L9_2.tickets = L11_2
  L11_2 = L5_1.bastion_settings
  L11_2 = L11_2.ticket_video_price
  L11_2 = L11_2 - L7_2
  L9_2.video = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L1_2.caption = L8_2
end

L9_1.setup_view_ad_bnt = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L6_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L10_1
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    if L4_2 then
      L5_2 = A0_2.popup
      if not L5_2 then
        L5_2 = L7_1
        L6_2 = MyGUI
        L6_2 = L6_2.LayoutManager
        L6_2 = L6_2.getInstancePtr
        L6_2 = L6_2()
        L7_2 = L6_2
        L6_2 = L6_2.loadLayout
        L8_2 = "ui/common/baloon_title.layout"
        L9_2 = ""
        L10_2 = A0_2.root
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
        L6_2 = L6_2[1]
        L5_2 = L5_2(L6_2)
        A0_2.popup = L5_2
      end
      L5_2 = A0_2.popup
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A1_2
      L8_2 = TRSTR
      L9_2 = "video.error."
      L10_2 = L4_2
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L5_2(L6_2, L7_2, L8_2)
    end
    return
  end
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "option_click"
  L8_2 = {}
  L8_2.mechanics = "video_adv"
  L9_2 = L10_1
  L8_2.k1 = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L6_1.instance
  L5_2 = L5_2.video_ad
  L6_2 = L5_2
  L5_2 = L5_2.show_ad
  L7_2 = L10_1
  L8_2 = {}
  L5_2(L6_2, L7_2, L8_2)
end

L9_1.on_ad_view_ad_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_bastion_tickets_reward
  if L2_2 then
    L2_2 = A1_2.video_ad_bastion_tickets_reward
    L4_2 = A0_2
    L3_2 = A0_2.accept_video_ad_reward
    L5_2 = L2_2.cmd
    L6_2 = L2_2.drop
    L3_2(L4_2, L5_2, L6_2)
  end
end

L9_1.process_events = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A2_2 then
    L3_2 = 0
    L4_2 = A1_2.rewards
    if L4_2 then
      L4_2 = A1_2.rewards
      L4_2 = L4_2[1]
      if L4_2 then
        L4_2 = A1_2.rewards
        L4_2 = L4_2[1]
        L4_2 = L4_2.amount
        L3_2 = L4_2 or L3_2
        if not L4_2 then
          L3_2 = 0
        end
      end
    end
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "ad_view_ad"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L1_1.current_scene
    L6_2 = L5_2
    L5_2 = L5_2.drop_resource
    L7_2 = {}
    L9_2 = A2_2
    L8_2 = A2_2.get_locker
    L10_2 = "bastion_tickets"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.locker = L8_2
    L8_2 = L2_1.absolute_center
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L7_2.start_pos = L8_2
    L7_2.count = L3_2
    L7_2.cmd = A1_2
    L5_2(L6_2, L7_2)
    L5_2 = {}
    L5_2.mechanics = "video_adv"
    L6_2 = L10_1
    L5_2.k1 = L6_2
    L6_2 = L6_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.get_vip_level
    L6_2 = L6_2(L7_2)
    L5_2.k3 = L6_2
    L6_2 = L3_1.stat_rewards
    L7_2 = A1_2.rewards
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L9_1.accept_video_ad_reward = L11_1
return L9_1
