local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.context"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "alerts.buy_points_modal_base"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L13_1
L14_1 = L14_1(L15_1)
L14_1.parent_visible = true
L14_1.name = "buy_hike_tickets"
L15_1 = "hike_event"

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/buy_hike_tickets.layout"
  A0_2.data = A1_2
  A0_2.point_name = "hike_tickets"
  L2_2 = {}
  A0_2._packs = L2_2
  L2_2 = {}
  A0_2._packs_wigets = L2_2
  A0_2._time = 0
end

L14_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L14_1.check_actions = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hike_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.end_at
  A0_2.end_at = L4_2
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A0_2.end_at
    L4_2 = L4_2 - L2_2
    if not (L4_2 < 0) then
      goto lbl_25
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
  ::lbl_25::
  L5_2 = A0_2
  L4_2 = A0_2.fill_layout
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.check_actions
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_view_ad_bnt
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_packs
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.load_packs
  L4_2(L5_2)
end

L14_1.on_show = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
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
    L2_2 = L11_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.end_at
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      L4_2 = A0_2
      L3_2 = A0_2.close
      L3_2(L4_2)
    end
  end
end

L14_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_hike_tickets_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L3_1.hike_event_settings
  L3_2 = L3_2.hike_tickets_purchase_count
  A0_2.amount = L3_2
end

L14_1.get_action_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L11_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.hike_event
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "ad_view_ad"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L5_2 = L11_1.instance
  L5_2 = L5_2.video_ad
  L6_2 = L5_2
  L5_2 = L5_2.is_available
  L7_2 = L15_1
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.check_active
    L6_2 = L6_2(L7_2)
    if L6_2 then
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
        L10_2 = L15_1
        L9_2.k1 = L10_2
        L6_2(L7_2, L8_2, L9_2)
      end
      L3_2.visible = true
      L6_2 = L3_1.video_ad
      L6_2 = L6_2.by_mechanics
      L7_2 = L15_1
      L6_2 = L6_2[L7_2]
      L8_2 = L2_2
      L7_2 = L2_2.get_def_video_views_count
      L7_2 = L7_2(L8_2)
      L9_2 = L2_2
      L8_2 = L2_2.get_video_views_count
      L8_2 = L8_2(L9_2)
      L7_2 = L7_2 - L8_2
      if L7_2 < 1 then
        L7_2 = 1
      end
      L8_2 = L7_2
      L9_2 = TRSTR
      L9_2 = L9_2.icon_camera
      L10_2 = " +"
      L11_2 = L6_2.reward_amount
      L12_2 = " "
      L13_2 = TRSTR
      L14_2 = "icon_"
      L15_2 = A0_2.point_name
      L16_2 = "_"
      L17_2 = L4_2.def
      L17_2 = L17_2.reskin
      L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2
      L13_2 = L13_2[L14_2]
      L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
      L3_2.caption = L8_2
  end
  else
    L3_2.visible = false
  end
end

L14_1.setup_view_ad_bnt = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L11_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "hike_event"
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = true
    return L4_2
  end
  if A1_2 then
    L4_2 = A0_2.popup
    if not L4_2 then
      L4_2 = L10_1
      L5_2 = MyGUI
      L5_2 = L5_2.LayoutManager
      L5_2 = L5_2.getInstancePtr
      L5_2 = L5_2()
      L6_2 = L5_2
      L5_2 = L5_2.loadLayout
      L7_2 = "ui/common/notification_popup.layout"
      L8_2 = ""
      L9_2 = A0_2.gui
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L5_2 = L5_2[1]
      L6_2 = {}
      L6_2.resizable = true
      L4_2 = L4_2(L5_2, L6_2)
      A0_2.popup = L4_2
    end
    L4_2 = A0_2.popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["guild_chest.finished"]
    L4_2(L5_2, L6_2, L7_2)
  end
end

L14_1.check_active = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "option_click"
  L5_2 = {}
  L5_2.mechanics = "video_adv"
  L6_2 = L15_1
  L5_2.k1 = L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L11_1.instance
  L2_2 = L2_2.video_ad
  L3_2 = L2_2
  L2_2 = L2_2.show_ad
  L4_2 = L15_1
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_ad_view_ad_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_hike_event
  if L2_2 then
    L2_2 = A1_2.video_ad_hike_event
    L4_2 = A0_2
    L3_2 = A0_2.accept_video_ad_reward
    L5_2 = L2_2.cmd
    L6_2 = L2_2.drop
    L3_2(L4_2, L5_2, L6_2)
  end
end

L14_1.process_events = L16_1

function L16_1(A0_2, A1_2, A2_2)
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
    L6_2 = A2_2
    L5_2 = A2_2.get_locker
    L7_2 = "hike_tickets"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L2_1.current_scene
      L7_2 = L6_2
      L6_2 = L6_2.drop_resource
      L8_2 = {}
      L8_2.locker = L5_2
      L9_2 = L9_1.absolute_center
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L8_2.start_pos = L9_2
      L8_2.count = L3_2
      L6_2(L7_2, L8_2)
      L6_2 = {}
      L6_2.mechanics = "video_adv"
      L7_2 = L15_1
      L6_2.k1 = L7_2
      L7_2 = L11_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.user
      L8_2 = L7_2
      L7_2 = L7_2.get_vip_level
      L7_2 = L7_2(L8_2)
      L6_2.k3 = L7_2
      L7_2 = L12_1.stat_rewards
      L8_2 = A1_2.rewards
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L14_1.accept_video_ad_reward = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L11_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "hike_event"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = A0_2.info
  L5_2 = L5_2.max
  if L5_2 then
    L5_2 = A0_2.info
    L5_2 = L5_2.current
    L6_2 = A0_2.info
    L6_2 = L6_2.max
    if L5_2 > L6_2 then
      L5_2 = L12_1.colors
      L4_2 = L5_2.overfill
  end
  else
    L5_2 = A0_2.info
    L5_2 = L5_2.current
    if L5_2 == 0 then
      L5_2 = L12_1.colors
      L4_2 = L5_2.insufficient
    else
      L4_2 = "#ffffff"
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "window_caption"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L9_2 = "alert.buy_"
  L10_2 = A0_2.point_name
  L11_2 = ".caption"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L9_2 = L4_2
  L10_2 = L8_1.int_to_string
  L11_2 = A0_2.info
  L11_2 = L11_2.current
  L10_2 = L10_2(L11_2)
  L11_2 = "#ffffff"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.amount = L9_2
  L9_2 = L8_1.int_to_string
  L10_2 = A0_2.info
  L10_2 = L10_2.max
  L9_2 = L9_2(L10_2)
  L7_2.max = L9_2
  L9_2 = TRSTR
  L10_2 = "icon_"
  L11_2 = A0_2.point_name
  L12_2 = "_"
  L13_2 = L3_2.def
  L13_2 = L13_2.reskin
  L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  L9_2 = L9_2[L10_2]
  L7_2.icon = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2.info
  L6_2 = L6_2.max
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.fill_points_with_time
    L6_2(L7_2)
  end
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gems
  L7_2 = A0_2.info
  L7_2 = L7_2.cost
  if L6_2 >= L7_2 then
    L7_2 = ""
    if L7_2 then
      goto lbl_91
    end
  end
  L7_2 = L12_1.colors
  L7_2 = L7_2.insufficient
  ::lbl_91::
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "buy_button"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.info
  L9_2 = L9_2.purchase_cnt
  L10_2 = A0_2.info
  L10_2 = L10_2.purchase_max
  if L9_2 < L10_2 then
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L12_2 = "alert.buy_"
    L13_2 = A0_2.point_name
    L14_2 = ".button_text"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L12_2 = A0_2.amount
    L10_2.amount = L12_2
    L12_2 = TRSTR
    L13_2 = "icon_"
    L14_2 = A0_2.point_name
    L15_2 = "_"
    L16_2 = L3_2.def
    L16_2 = L16_2.reskin
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
    L12_2 = L12_2[L13_2]
    L10_2.icon = L12_2
    L12_2 = L7_2
    L13_2 = A0_2.info
    L13_2 = L13_2.cost
    L14_2 = "#ffffff"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L10_2.price = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  else
    L9_2 = TRSTR
    L9_2 = L9_2["vip_info.upgrade_vip"]
    L8_2.caption = L9_2
    L9_2 = L11_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_vip_level_settings
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2.is_last
    if L9_2 then
      L8_2.enabled = false
    end
  end
end

L14_1.fill_layout = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.fill_points_with_time
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.info
  L1_2 = L1_2.current
  L2_2 = A0_2.info
  L2_2 = L2_2.max
  L1_2 = L1_2 >= L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "get_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not L1_2
  L2_2.visible = L3_2
end

L14_1.fill_points_with_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = L3_1.hike_packs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L3_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.type
    L8_2 = L4_1.donate_type
    L8_2 = L8_2.hike_event_offer
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._packs
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
end

L14_1.fill_packs = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L11_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = 2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "offer_panel_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.findWidget
      L10_2 = "icon"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L1_2.model
      L9_2 = L9_2.actions
      L10_2 = L9_2
      L9_2 = L9_2.get
      L11_2 = "hike_event"
      L12_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = L9_2.def
      L10_2 = L10_2.reskin
      L11_2 = application
      L11_2 = L11_2.resources
      L12_2 = L11_2
      L11_2 = L11_2.GetDelayedImage
      L13_2 = "gamedata/art/hike_event/"
      L14_2 = L10_2
      L15_2 = "/hike_tickets_gems_"
      L16_2 = L6_2
      L17_2 = ".nxi"
      L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
      L11_2 = L11_2(L12_2, L13_2)
      L8_2.image = L11_2
      L11_2 = A0_2._packs
      L11_2 = L11_2[L6_2]
      L12_2 = L9_1.setup_button_click
      L13_2 = L8_2
      
      function L14_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_popup
        L3_3 = A0_3
        L4_3 = TRSTR
        L4_3 = L4_3.hike_tickets
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L12_2(L13_2, L14_2)
      L12_2 = L11_2.rewards
      L12_2 = L12_2[1]
      L12_2 = L12_2.amount
      L14_2 = L8_2
      L13_2 = L8_2.setUserString
      L15_2 = "create_fireworks"
      L16_2 = "hike_tickets"
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = L8_2
      L13_2 = L8_2.setUserString
      L15_2 = "item_amount"
      L16_2 = L12_2 or L16_2
      if not L12_2 then
        L16_2 = 0
      end
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = L8_2
      L13_2 = L8_2.setUserString
      L15_2 = "dnt_destroy"
      L16_2 = "true"
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = L7_2
      L13_2 = L7_2.findWidget
      L15_2 = "x_value"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = "x"
      L15_2 = L12_2
      L14_2 = L14_2 .. L15_2
      L13_2.caption = L14_2
      L13_2 = L3_1.donate
      L13_2 = L13_2.by_id
      L14_2 = L11_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = L1_2.model
      L14_2 = L14_2.user
      L15_2 = L14_2
      L14_2 = L14_2.get_vip_bonus_gems
      L16_2 = L13_2.gems
      L14_2 = L14_2(L15_2, L16_2)
      if 0 < L14_2 then
        L16_2 = L7_2
        L15_2 = L7_2.findWidget
        L17_2 = "gems_lb"
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = L1_2.model
        L16_2 = L16_2.donate
        L17_2 = L13_2.id
        L16_2 = L16_2[L17_2]
        L17_2 = L16_2
        L16_2 = L16_2.gems_all
        L18_2 = L2_2
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = TRSTR
        L17_2 = L17_2.icon_gems
        L18_2 = L17_2
        L19_2 = "x"
        L20_2 = L8_1.int_to_string
        L21_2 = L16_2
        L20_2 = L20_2(L21_2)
        L18_2 = L18_2 .. L19_2 .. L20_2
        L15_2.caption = L18_2
        L19_2 = L15_2
        L18_2 = L15_2.setUserString
        L20_2 = "create_fireworks"
        L21_2 = "gems"
        L18_2(L19_2, L20_2, L21_2)
        L19_2 = L15_2
        L18_2 = L15_2.setUserString
        L20_2 = "item_amount"
        L21_2 = L16_2
        L18_2(L19_2, L20_2, L21_2)
        L19_2 = L7_2
        L18_2 = L7_2.findWidget
        L20_2 = "vip_text"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = L0_1.format
        L20_2 = {}
        L21_2 = TRSTR
        L21_2 = L21_2["vip_shop.base_gems_format"]
        L22_2 = L8_1.int_to_string
        L23_2 = L13_2.vip_points
        L22_2 = L22_2(L23_2)
        L20_2.points = L22_2
        L20_2[1] = L21_2
        L19_2 = L19_2(L20_2)
        L18_2.caption = L19_2
      end
      L15_2 = L5_1
      L16_2 = L15_2
      L15_2 = L15_2.get_localized_price
      L17_2 = L13_2
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = L7_2
      L16_2 = L7_2.findWidget
      L18_2 = "buy_btn"
      L16_2 = L16_2(L17_2, L18_2)
      L16_2.caption = L15_2
      L17_2 = L9_1.setup_button_click
      L18_2 = L16_2
      
      function L19_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_3.stateSelected
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.check_active
          L1_3 = L1_3(L2_3)
          if L1_3 then
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.buy_pack
            L3_3 = L11_2
            L4_3 = L7_2
            L1_3(L2_3, L3_3, L4_3)
        end
        else
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_popup
          L3_3 = A0_3
          L4_3 = TRSTR
          L4_3 = L4_3["pair_chest.bought"]
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L17_2(L18_2, L19_2)
      L17_2 = L11_1.instance
      L17_2 = L17_2.model
      L17_2 = L17_2.hike_offers
      L18_2 = L11_2.id
      L17_2 = L17_2[L18_2]
      L19_2 = L17_2
      L18_2 = L17_2.get_available_count
      L18_2 = L18_2(L19_2)
      L19_2 = 0 < L18_2
      L16_2.stateSelected = L19_2
      L19_2 = A0_2._packs_wigets
      L20_2 = L11_2.id
      L19_2[L20_2] = L7_2
    end
  end
end

L14_1.load_packs = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L10_1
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

L14_1.show_popup = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.hike_offers
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = L3_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A1_2.id
      L0_3 = L0_3[L1_3]
      L1_3 = L7_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = A2_2
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
      end
    end
    
    L4_2(L5_2, L6_2)
  end
end

L14_1.buy_pack = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L9_1.drop_rewards_widget
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.free
  L7_2(L8_2)
end

L14_1.drop_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "point"
  L2_2.category = "hike_tickets"
  L1_2 = L1_2(L2_2)
  L2_2 = L11_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = {}
    L4_2 = "purchase_hike_tickets"
    L3_2.k1 = "hike_tickets"
    L5_2 = L11_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.get_vip_level
    L5_2 = L5_2(L6_2)
    L3_2.k3 = L5_2
    L3_2[1] = L4_2
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.spent
    L6_2 = {}
    L6_2.currency = "gems"
    L7_2 = A0_2.info
    L7_2 = L7_2.cost
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L11_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.receive
    L6_2 = {}
    L6_2.currency = "hike_tickets"
    L7_2 = A0_2.amount
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L11_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.hike_tickets
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "buy_button"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_1.current_scene
    L6_2 = L5_2
    L5_2 = L5_2.drop_resource
    L7_2 = {}
    L9_2 = L2_2
    L8_2 = L2_2.get_locker
    L10_2 = "hike_tickets"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.locker = L8_2
    L8_2 = L9_1.absolute_center
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L7_2.start_pos = L8_2
    L8_2 = A0_2.amount
    L7_2.count = L8_2
    L7_2.cmd = L1_2
    L5_2(L6_2, L7_2)
    L5_2 = ui_event_sound
    L6_2 = "tap_gui"
    L5_2(L6_2)
  end
end

L14_1.add_points = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L14_1.on_button_close_MouseButtonClick = L16_1
return L14_1
