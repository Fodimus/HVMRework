local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_shop_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.scene_manager"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.animation"
L13_1 = L13_1(L14_1)
L14_1 = L1_1.class
L15_1 = L2_1
L14_1 = L14_1(L15_1)
L14_1.name = "money_box_newbie_modal"
L15_1 = 604800

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/money_box_newbie_window.layout"
  A0_2._time = 0
end

L14_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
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
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.check_action
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L3_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.actions
    L1_2 = L1_2.money_box_newbie
    L2_2 = L0_1.money_box_newbie_levels
    L2_2 = L2_2.by_id
    L3_2 = L1_2.level
    L2_2 = L2_2[L3_2]
    A0_2._action_def = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_data
    L2_2(L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.get_info
    L4_2 = L3_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L3_2 = L3_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.get_user_profile_data
    L5_2 = "money_box_newbie_view"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L2_2.start_at
    if L3_2 < L4_2 then
      L4_2 = L3_1.instance
      L5_2 = L4_2
      L4_2 = L4_2.set_user_profile_data
      L6_2 = "money_box_newbie_view"
      L7_2 = L2_2.start_at
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "window"
      L7_2 = {}
      L7_2.mechanics = "window_show"
      L7_2.k1 = "gems_purchase"
      L7_2.k2 = "money_box_newbie"
      L8_2 = L3_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.donate
      L9_2 = L8_2
      L8_2 = L8_2.get_period_price
      L10_2 = L3_1.instance
      L10_2 = L10_2.exec_time
      L11_2 = L15_1
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = "check"
        if L8_2 then
          goto lbl_77
        end
      end
      L8_2 = L1_2.level
      ::lbl_77::
      L7_2.k3 = L8_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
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
    L3_2 = A0_2
    L2_2 = A0_2.check_action
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2._lock_to_close
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
  end
end

L14_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.money_box_newbie
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_end_time
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2 - L1_2
    if L3_2 and 0 < L3_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "timer"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L9_1.timediff_tostring
      L6_2 = L3_2
      L5_2 = L5_2(L6_2)
      L4_2.caption = L5_2
    end
    L4_2 = true
    return L4_2
  else
    L3_2 = false
    return L3_2
  end
end

L14_1.check_action = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.money_box_newbie
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header_txt"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["money_box_newbie.window.header"]
  L4_2.energy = 1
  L7_2 = L1_2
  L6_2 = L1_2.get_exchange_rate
  L6_2 = L6_2(L7_2)
  L4_2.gems = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = L1_2
  L2_2 = L1_2.get_level
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "action_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["action.money_box_newbie.title_level"]
  L7_2 = L10_1.int_to_string
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L5_2.level = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = L1_2
  L3_2 = L1_2.can_take_reward
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "descr"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "descr2"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "benefit_pnl"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "anim_scene_w"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Container
  L9_2 = L9_2()
  L11_2 = L9_2
  L10_2 = L9_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Vector2f
  L12_2 = L8_2.width
  L12_2 = L12_2 * 0.43
  L13_2 = L8_2.height
  L13_2 = L13_2 * 0.48
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.Translate = L11_2
  L11_2 = L13_1.load_skeleton_animation
  L12_2 = {}
  L12_2.scale = 0.5
  L12_2.skelet = "/images/scenes/main/map/money_box_newbie.nxa"
  L11_2 = L11_2(L12_2)
  L8_2.object = L9_2
  L13_2 = L9_2
  L12_2 = L9_2.AddObject
  L14_2 = L11_2.container
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  L12_2 = L11_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "Idle"
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = L1_2.buys_count
  if not L12_2 then
    L12_2 = 0
  end
  if L3_2 then
    L13_2 = L11_2.controller
    L14_2 = L13_2
    L13_2 = L13_2.StartAnimation
    L15_2 = "Loop"
    L16_2 = 0
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L4_2
    L13_2 = L4_2.changeWidgetSkin
    L15_2 = "nx_common_gold_button"
    L13_2(L14_2, L15_2)
    L13_2 = L0_1.donate
    L13_2 = L13_2.by_id
    L14_2 = A0_2._action_def
    L14_2 = L14_2.donate_id
    L13_2 = L13_2[L14_2]
    L14_2 = L1_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["money_box.window.button"]
    L17_2 = L5_1
    L18_2 = L17_2
    L17_2 = L17_2.get_localized_price
    L19_2 = L13_2
    L17_2 = L17_2(L18_2, L19_2)
    L15_2.price = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L4_2.caption = L14_2
    L6_2.visible = true
    L15_2 = L1_2
    L14_2 = L1_2.get_current_buy_point
    L14_2 = L14_2(L15_2)
    L15_2 = A0_2._action_def
    L15_2 = L15_2.points
    L15_2 = L15_2.by_num
    L15_2 = L15_2[L14_2]
    L16_2 = L1_1.format
    L17_2 = {}
    L18_2 = TRSTR
    L18_2 = L18_2["vip_shop.base_gems_format"]
    L19_2 = L13_2.vip_points
    if not L19_2 then
      L19_2 = L13_2.gems
    end
    L17_2.points = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L17_2 = 0
    L18_2 = 0
    if L12_2 == 1 then
      L17_2 = L15_2.bonus_gems_1
      L18_2 = L15_2.bonus_points_1
    elseif L12_2 == 2 then
      L17_2 = L15_2.bonus_gems_2
      L18_2 = L15_2.bonus_points_2
    end
    if L17_2 then
      L19_2 = L15_2.gems
      L19_2 = L19_2 + L17_2
      if L19_2 then
        goto lbl_157
      end
    end
    L19_2 = L15_2.gems
    ::lbl_157::
    if L18_2 then
      L20_2 = L15_2.points
      L20_2 = L20_2 + L18_2
      if L20_2 then
        goto lbl_164
      end
    end
    L20_2 = L15_2.points
    ::lbl_164::
    L21_2 = "#fbcc0f"
    L22_2 = L10_1.int_to_string
    L23_2 = L19_2
    L22_2 = L22_2(L23_2)
    L23_2 = "#ffffff"
    L24_2 = TRSTR
    L24_2 = L24_2.icon_gems
    L25_2 = " #fbcc0f+"
    L26_2 = L10_1.int_to_string
    L27_2 = L20_2
    L26_2 = L26_2(L27_2)
    L27_2 = "#ffffff"
    L28_2 = TRSTR
    L28_2 = L28_2.icon_skillpoints
    L29_2 = " #fbcc0f"
    L30_2 = L16_2
    L21_2 = L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2 .. L26_2 .. L27_2 .. L28_2 .. L29_2 .. L30_2
    L6_2.caption = L21_2
    L21_2 = TRSTR
    L21_2 = L21_2["money_box_newbie.window.open"]
    L5_2.caption = L21_2
    L21_2 = {}
    L22_2 = L5_2.position
    L22_2 = L22_2.left
    L23_2 = 175
    L21_2[1] = L22_2
    L21_2[2] = L23_2
    L5_2.position = L21_2
    L7_2.visible = true
    L21_2 = A0_2.root
    L22_2 = L21_2
    L21_2 = L21_2.findWidget
    L23_2 = "x_label"
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = "x"
    L23_2 = L15_2.bonus
    L22_2 = L22_2 .. L23_2
    L21_2.caption = L22_2
    L21_2 = A0_2.root
    L22_2 = L21_2
    L21_2 = L21_2.findWidget
    L23_2 = "benefit"
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = L1_1.format
    L23_2 = {}
    L24_2 = TRSTR
    L24_2 = L24_2["newbie_offer.benefit"]
    L25_2 = L10_1.int_to_string
    L26_2 = L15_2.bonus
    L26_2 = L26_2 * 100
    L25_2 = L25_2(L26_2)
    L23_2.count = L25_2
    L23_2[1] = L24_2
    L22_2 = L22_2(L23_2)
    L21_2.caption = L22_2
    L21_2 = A0_2.root
    L22_2 = L21_2
    L21_2 = L21_2.findWidget
    L23_2 = "gems_popup"
    L21_2 = L21_2(L22_2, L23_2)
    L21_2.visible = true
    L21_2 = A0_2.root
    L22_2 = L21_2
    L21_2 = L21_2.findWidget
    L23_2 = "gems_popup_label"
    L21_2 = L21_2(L22_2, L23_2)
    L22_2 = L10_1.int_to_string
    L23_2 = L19_2
    L22_2 = L22_2(L23_2)
    L23_2 = TRSTR
    L23_2 = L23_2.icon_gems
    L24_2 = " +"
    L25_2 = L10_1.int_to_string
    L26_2 = L20_2
    L25_2 = L25_2(L26_2)
    L26_2 = TRSTR
    L26_2 = L26_2.icon_skillpoints
    L22_2 = L22_2 .. L23_2 .. L24_2 .. L25_2 .. L26_2
    L21_2.caption = L22_2
  else
    L13_2 = L11_2.controller
    L14_2 = L13_2
    L13_2 = L13_2.StartAnimation
    L15_2 = "Idle"
    L16_2 = 0
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "gems_popup"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = L4_2
    L13_2 = L4_2.changeWidgetSkin
    L15_2 = "nx_common_green_button"
    L13_2(L14_2, L15_2)
    L13_2 = TRSTR
    L13_2 = L13_2["money_box.window.button_campain"]
    L4_2.caption = L13_2
    L13_2 = {}
    L14_2 = L5_2.position
    L14_2 = L14_2.left
    L15_2 = 180
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L5_2.position = L13_2
    L6_2.visible = false
    L7_2.visible = false
    L13_2 = A0_2._action_def
    L13_2 = L13_2.points
    L13_2 = L13_2.by_num_sorted
    L13_2 = L13_2[1]
    if L13_2 then
      L14_2 = L1_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["money_box_newbie.window.descr"]
      L17_2 = L10_1.int_to_string
      L18_2 = L13_2.gems
      L17_2 = L17_2(L18_2)
      L15_2.gems = L17_2
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L5_2.caption = L14_2
    end
  end
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "progress"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2._action_def
  L14_2 = L14_2.points
  L14_2 = L14_2.by_num_sorted
  L15_2 = A0_2._action_def
  L15_2 = L15_2.points
  L15_2 = L15_2.by_num_sorted
  L15_2 = #L15_2
  L14_2 = L14_2[L15_2]
  L14_2 = L14_2.gems
  L13_2.progressRange = L14_2
  L15_2 = L1_2.gems
  L13_2.progressPosition = L15_2
  L15_2 = 220 / L14_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "points"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = {}
  A0_2._points = L17_2
  L17_2 = ipairs
  L18_2 = A0_2._action_def
  L18_2 = L18_2.points
  L18_2 = L18_2.by_num_sorted
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = MyGUI
    L22_2 = L22_2.LayoutManager
    L22_2 = L22_2.getInstancePtr
    L22_2 = L22_2()
    L23_2 = L22_2
    L22_2 = L22_2.loadLayout
    L24_2 = "ui/actions/money_box_cell.layout"
    L25_2 = ""
    L26_2 = L16_2
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
    L22_2 = L22_2[1]
    L23_2 = {}
    L24_2 = L21_2.gems
    L24_2 = L24_2 * L15_2
    L25_2 = 0
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L22_2.position = L23_2
    L24_2 = L22_2
    L23_2 = L22_2.findWidget
    L25_2 = "descr"
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = L10_1.int_to_string
    L25_2 = L21_2.gems
    L24_2 = L24_2(L25_2)
    L23_2.caption = L24_2
    L23_2 = L21_2.gems
    if L23_2 == L14_2 then
      L24_2 = L22_2
      L23_2 = L22_2.findWidget
      L25_2 = "glow"
      L23_2 = L23_2(L24_2, L25_2)
      L23_2.visible = true
      L24_2 = L22_2
      L23_2 = L22_2.findWidget
      L25_2 = "glow"
      L23_2 = L23_2(L24_2, L25_2)
      L24_2 = application
      L24_2 = L24_2.resources
      L25_2 = L24_2
      L24_2 = L24_2.GetDelayedImage
      L26_2 = "gamedata/art/actions/money_box_glow.nxi"
      L24_2 = L24_2(L25_2, L26_2)
      L23_2.image = L24_2
      L24_2 = L22_2
      L23_2 = L22_2.findWidget
      L25_2 = "icon"
      L23_2 = L23_2(L24_2, L25_2)
      L24_2 = application
      L24_2 = L24_2.resources
      L25_2 = L24_2
      L24_2 = L24_2.GetDelayedImage
      L26_2 = "gamedata/art/actions/action_gems.nxi"
      L24_2 = L24_2(L25_2, L26_2)
      L23_2.image = L24_2
    else
      L24_2 = L22_2
      L23_2 = L22_2.findWidget
      L25_2 = "glow"
      L23_2 = L23_2(L24_2, L25_2)
      L23_2.visible = false
      L24_2 = L22_2
      L23_2 = L22_2.findWidget
      L25_2 = "icon"
      L23_2 = L23_2(L24_2, L25_2)
      L24_2 = images
      L24_2 = L24_2.icons
      L24_2 = L24_2.currency
      L24_2 = L24_2.gems
      L23_2.image = L24_2
    end
    L23_2 = table
    L23_2 = L23_2.insert
    L24_2 = A0_2._points
    L25_2 = {}
    L25_2.widget = L22_2
    L26_2 = L21_2.num
    L25_2.num = L26_2
    L23_2(L24_2, L25_2)
  end
  L18_2 = L1_2
  L17_2 = L1_2.get_max_level
  L17_2 = L17_2(L18_2)
  if L2_2 < L17_2 then
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "arrow"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = application
    L18_2 = L18_2.resources
    L19_2 = L18_2
    L18_2 = L18_2.GetDelayedImage
    L20_2 = "gamedata/art/actions/moneybox_newbie_arrow.nxi"
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.image = L18_2
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "next_box"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = application
    L18_2 = L18_2.resources
    L19_2 = L18_2
    L18_2 = L18_2.GetDelayedImage
    L20_2 = "gamedata/art/actions/moneybox_newbie_next_box_icon.nxi"
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.image = L18_2
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "next_box_level"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = L1_1.format
    L19_2 = {}
    L20_2 = TRSTR
    L20_2 = L20_2["dungeon.sp_reward.portal_level"]
    L21_2 = L10_1.int_to_string
    L22_2 = L2_2 + 1
    L21_2 = L21_2(L22_2)
    L19_2.level = L21_2
    L19_2[1] = L20_2
    L18_2 = L18_2(L19_2)
    L17_2.caption = L18_2
    L17_2 = L1_2.level
    L18_2 = pairs
    L19_2 = L0_1.money_box_newbie_levels
    L19_2 = L19_2.by_id_sorted
    L18_2, L19_2, L20_2 = L18_2(L19_2)
    for L21_2, L22_2 in L18_2, L19_2, L20_2 do
      L23_2 = L22_2.id
      L24_2 = L1_2.level
      L24_2 = L24_2 + 1
      if L23_2 == L24_2 then
        L23_2 = L1_2.level
        L17_2 = L23_2 + 1
        break
      end
    end
    L18_2 = L0_1.money_box_newbie_levels
    L18_2 = L18_2.by_id
    L18_2 = L18_2[L17_2]
    L19_2 = L18_2.points
    L19_2 = L19_2.by_num
    L19_2 = L19_2[2]
    L19_2 = L19_2.gems
    L20_2 = L18_2.points
    L20_2 = L20_2.by_num
    L20_2 = L20_2[2]
    L20_2 = L20_2.bonus_gems_1
    if 1 <= L12_2 then
      L21_2 = L18_2.points
      L21_2 = L21_2.by_num
      L21_2 = L21_2[2]
      L20_2 = L21_2.bonus_gems_2
    end
    if L20_2 then
      L21_2 = L19_2 + L20_2
      if L21_2 then
        goto lbl_458
      end
    end
    L21_2 = L19_2
    ::lbl_458::
    L22_2 = A0_2.root
    L23_2 = L22_2
    L22_2 = L22_2.findWidget
    L24_2 = "next_box_gems"
    L22_2 = L22_2(L23_2, L24_2)
    L23_2 = L10_1.int_to_string
    L24_2 = L21_2
    L23_2 = L23_2(L24_2)
    L24_2 = TRSTR
    L24_2 = L24_2.icon_gems
    L23_2 = L23_2 .. L24_2
    L22_2.caption = L23_2
  else
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "next_box_level"
    L17_2 = L17_2(L18_2, L19_2)
    L17_2.visible = false
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "progress"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = {}
    L19_2 = 45
    L20_2 = 155
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.position = L18_2
    L17_2 = A0_2.root
    L18_2 = L17_2
    L17_2 = L17_2.findWidget
    L19_2 = "points"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = {}
    L19_2 = 25
    L20_2 = 137
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.position = L18_2
  end
  L17_2 = L4_1.setup_button_click
  L18_2 = L13_2
  
  function L19_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.progress_click
    L2_3 = L13_2
    L0_3(L1_3, L2_3)
  end
  
  L17_2(L18_2, L19_2)
end

L14_1.update_data = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.money_box_newbie
  L4_2 = L2_2
  L3_2 = L2_2.get_next_buy_point
  L3_2 = L3_2(L4_2)
  if 0 < L3_2 then
    L4_2 = A0_2._action_def
    L4_2 = L4_2.points
    L4_2 = L4_2.by_num
    L4_2 = L4_2[L3_2]
    L4_2 = L4_2.gems
    L5_2 = L2_2.gems
    L4_2 = L4_2 - L5_2
    L5_2 = A1_2
    L6_2 = ipairs
    L7_2 = A0_2._points
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.num
      if L11_2 == L3_2 then
        L5_2 = L10_2.widget
        break
      end
    end
    L6_2 = A0_2.popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = L5_2
    L9_2 = L1_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["money_box.window.hint"]
    L12_2 = L10_1.int_to_string
    L13_2 = L4_2
    L12_2 = L12_2(L13_2)
    L10_2.gems = L12_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L14_1.progress_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.money_box_newbie
  L3_2 = L1_2
  L2_2 = L1_2.can_take_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L4_2 = L1_2
    L3_2 = L1_2.is_active
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.start_thread
      
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L0_3 = L7_1.show
        L1_3 = {}
        L2_3 = TRSTR
        L2_3 = L2_3["guild.applying_command"]
        L1_3.text = L2_3
        L0_3 = L0_3(L1_3)
        L1_3 = L3_1.instance
        L2_3 = L1_3
        L1_3 = L1_3.exec_sync_command
        L3_3 = L8_1.money_box_newbie_set_buy_point
        L4_3 = {}
        L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L3_3(L4_3)
        L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
        L4_3 = L0_3
        L3_3 = L0_3.close
        L3_3(L4_3)
        if L1_3 and L2_3 then
          L3_3 = L0_1.donate
          L3_3 = L3_3.by_id
          L4_3 = A0_2._action_def
          L4_3 = L4_3.donate_id
          L3_3 = L3_3[L4_3]
          A0_2._lock_to_close = true
          L4_3 = L6_1.purchas_item_select
          L5_3 = L3_3
          L6_3 = A0_2
          L7_3 = A0_2.root
          L8_3 = L7_3
          L7_3 = L7_3.findWidget
          L9_3 = "buy"
          L7_3 = L7_3(L8_3, L9_3)
          L8_3 = true
          L4_3(L5_3, L6_3, L7_3, L8_3)
          A0_2._lock_to_close = nil
        end
      end
      
      L3_2(L4_2, L5_2)
    end
  else
    L2_2 = L12_1.current_scene
    if L2_2 then
      L2_2 = L12_1.current_scene
      L3_2 = L2_2
      L2_2 = L2_2.drop_modals
      L2_2(L3_2)
    end
    L2_2 = L12_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "CampaignScene"
    L2_2(L3_2, L4_2)
  end
end

L14_1.on_buy_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A2_2
  L4_2 = A2_2.get_locker
  L6_2 = "gems"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L5_2.locker = L4_2
    L6_2 = L4_1.absolute_center
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L5_2.start_pos = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.get_diff
    L6_2 = L6_2(L7_2)
    L5_2.count = L6_2
    L6_2 = A0_2.scene
    L7_2 = L6_2
    L6_2 = L6_2.drop_resource
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.remove_locker
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.close
  L5_2(L6_2)
end

L14_1.drop_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L16_1
return L14_1
