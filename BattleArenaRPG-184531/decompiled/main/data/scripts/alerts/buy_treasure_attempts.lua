local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "alerts.buy_points_modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.money_get"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L5_1
L11_1 = L11_1(L12_1)
L11_1.name = "buy_treasure_attempts"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "treasure_attempts"
  A0_2.layout = "ui/alerts/buy_treasure_attempts.layout"
  L2_2 = A1_2.drop_target
  A0_2.drop_target = L2_2
  A0_2.data = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_action_icon
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.treasure
  L4_2 = L3_2
  L3_2 = L3_2.get_attempts_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L10_1.treasure_settings
  L3_2 = L3_2.attempts_purchase_count
  A0_2.amount = L3_2
end

L11_1.get_action_info = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 0
  return L2_2
end

L11_1.get_resets = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_action_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  L4_2 = A0_2.info
  L4_2 = L4_2.max
  if L4_2 then
    L4_2 = A0_2.info
    L4_2 = L4_2.current
    L5_2 = A0_2.info
    L5_2 = L5_2.max
    if L4_2 > L5_2 then
      L4_2 = L3_1.colors
      L3_2 = L4_2.overfill
  end
  else
    L4_2 = A0_2.info
    L4_2 = L4_2.current
    if L4_2 == 0 then
      L4_2 = L3_1.colors
      L3_2 = L4_2.insufficient
    else
      L3_2 = "#ffffff"
    end
  end
  L4_2 = A0_2.root
  L4_2.caption = ""
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L8_2 = "alert.buy_"
  L9_2 = A0_2.point_name
  L10_2 = ".caption"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L8_2 = L3_2
  L9_2 = L2_1.int_to_string
  L10_2 = A0_2.info
  L10_2 = L10_2.current
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.amount = L8_2
  L8_2 = L2_1.int_to_string
  L9_2 = A0_2.info
  L9_2 = L9_2.max
  L8_2 = L8_2(L9_2)
  L6_2.max = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "attempts_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.treasure
  L7_2 = L6_2
  L6_2 = L6_2.get_season_def
  L6_2 = L6_2(L7_2)
  L7_2 = L9_1.get_treasure_image
  L8_2 = "attempts"
  if L6_2 then
    L9_2 = L6_2.reskin_icon
    if L9_2 then
      goto lbl_76
    end
  end
  L9_2 = "common"
  ::lbl_76::
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.image = L7_2
  L7_2 = L9_1.center_widgets_in_container_h
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "caption_cont"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = {}
  L10_2 = L4_2
  L11_2 = L5_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.info
  L7_2 = L7_2.max
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.fill_points_with_time
    L7_2(L8_2)
  end
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.resources
  L7_2 = L7_2.gems
  L8_2 = A0_2.info
  L8_2 = L8_2.cost
  if L7_2 >= L8_2 then
    L8_2 = ""
    if L8_2 then
      goto lbl_108
    end
  end
  L8_2 = L3_1.colors
  L8_2 = L8_2.insufficient
  ::lbl_108::
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "buy_button"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = "btn_lb_1"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L9_2
  L11_2 = L9_2.findWidget
  L13_2 = "btn_lb_2"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L9_2
  L12_2 = L9_2.findWidget
  L14_2 = "btn_icon"
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.caption = ""
  L10_2.caption = ""
  L11_2.caption = ""
  L12_2.image = nil
  L13_2 = A0_2.info
  L13_2 = L13_2.purchase_cnt
  L14_2 = A0_2.info
  L14_2 = L14_2.purchase_max
  if L13_2 < L14_2 then
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L16_2 = "alert.buy_"
    L17_2 = A0_2.point_name
    L18_2 = ".button_text_1"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L15_2 = L15_2[L16_2]
    L16_2 = A0_2.amount
    L14_2.amount = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L10_2.caption = L13_2
    L13_2 = L0_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L16_2 = "alert.buy_"
    L17_2 = A0_2.point_name
    L18_2 = ".button_text_2"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L15_2 = L15_2[L16_2]
    L16_2 = L8_2
    L17_2 = A0_2.info
    L17_2 = L17_2.cost
    L18_2 = "#ffffff"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L14_2.price = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L11_2.caption = L13_2
    L13_2 = L9_1.get_treasure_image
    L14_2 = "attempts"
    if L6_2 then
      L15_2 = L6_2.reskin_icon
      if L15_2 then
        goto lbl_169
      end
    end
    L15_2 = "common"
    ::lbl_169::
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.image = L13_2
    L13_2 = L9_1.set_icon_between_text
    L14_2 = L10_2
    L15_2 = L11_2
    L16_2 = L12_2
    L17_2 = L9_2.width
    L13_2(L14_2, L15_2, L16_2, L17_2)
  else
    L9_2.enabled = false
    L13_2 = TRSTR
    L13_2 = L13_2["pair_chest.bought"]
    L9_2.caption = L13_2
  end
end

L11_1.fill_layout = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L1_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "buy"
  L2_2.category = "treasure_attempts"
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = {}
    L4_2 = "purchase_treasure_attempts"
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
    L7_2 = L4_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.gems
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = L4_1.instance
    L5_2 = L4_2.model
    L5_2 = L5_2.treasure
    L6_2 = L5_2
    L5_2 = L5_2.get_attempts
    L8_2 = L4_2
    L7_2 = L4_2.server_time
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L7_2(L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.receive
    L8_2 = {}
    L8_2.currency = "treasure_attempts"
    L9_2 = A0_2.amount
    L8_2.amount = L9_2
    L8_2.mechanics = L3_2
    L8_2.value = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buy_button"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.drop_target
    if L7_2 then
      L7_2 = L4_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.treasure
      L8_2 = L7_2
      L7_2 = L7_2.get_season_def
      L7_2 = L7_2(L8_2)
      L8_2 = L9_1.get_treasure_image
      L9_2 = "attempts"
      if L7_2 then
        L10_2 = L7_2.reskin_icon
        if L10_2 then
          goto lbl_69
        end
      end
      L10_2 = "common"
      ::lbl_69::
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_1.play
      L10_2 = {}
      L10_2.modal = A0_2
      L10_2.icon = L8_2
      L11_2 = {}
      L12_2 = L6_2.absolutePosition
      L12_2 = L12_2.left
      L13_2 = L6_2.width
      L13_2 = L13_2 * 0.5
      L12_2 = L12_2 + L13_2
      L13_2 = L6_2.absolutePosition
      L13_2 = L13_2.top
      L14_2 = L6_2.height
      L14_2 = L14_2 * 0.5
      L13_2 = L13_2 + L14_2
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L10_2.start_pos = L11_2
      L11_2 = {}
      L12_2 = A0_2.drop_target
      L12_2 = L12_2.absolutePosition
      L12_2 = L12_2.left
      L13_2 = A0_2.drop_target
      L13_2 = L13_2.width
      L13_2 = L13_2 * 0.5
      L12_2 = L12_2 + L13_2
      L13_2 = A0_2.drop_target
      L13_2 = L13_2.absolutePosition
      L13_2 = L13_2.top
      L14_2 = A0_2.drop_target
      L14_2 = L14_2.height
      L14_2 = L14_2 * 0.1
      L13_2 = L13_2 + L14_2
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L10_2.end_pos = L11_2
      L10_2.time = 0.5
      L10_2.start_scale = 0.4
      L10_2.end_scale = 0.3
      L11_2 = {}
      L12_2 = 0
      L13_2 = 0
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L10_2.delta = L11_2
      
      function L11_2()
        local L0_3, L1_3
        L0_3 = A0_2.data
        L0_3 = L0_3.on_end
        L0_3()
      end
      
      L10_2.on_end = L11_2
      L9_2(L10_2)
    end
    L8_2 = L2_2
    L7_2 = L2_2.free
    L7_2(L8_2)
    L7_2 = ui_event_sound
    L8_2 = "tap_gui"
    L7_2(L8_2)
  end
end

L11_1.add_points = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = A0_2.info
  L3_2 = L3_2.purchase_cnt
  L4_2 = A0_2.info
  L4_2 = L4_2.purchase_max
  if L3_2 < L4_2 then
    L3_2 = A0_2.info
    L3_2 = L3_2.cost
    if L2_2 < L3_2 then
      L3_2 = L7_1.need_more_gems
      L4_2 = {}
      L5_2 = "actions.not_enought_resource_for_buy_"
      L6_2 = A0_2.point_name
      L7_2 = "_format"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L4_2.text_format = L5_2
      L5_2 = A0_2.info
      L5_2 = L5_2.cost
      L4_2.cost = L5_2
      
      function L5_2()
        local L0_3, L1_3, L2_3
        L0_3 = L1_2.model
        L0_3 = L0_3.user
        L0_3 = L0_3.resources
        L0_3 = L0_3.gems
        L1_3 = A0_2.info
        L1_3 = L1_3.cost
        if L0_3 >= L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.add_points
          L1_3(L2_3)
        else
          L1_3 = A0_2.data
          L1_3 = L1_3.fail_callback
          if L1_3 then
            L1_3 = A0_2.data
            L1_3 = L1_3.fail_callback
            L1_3()
          end
        end
      end
      
      L4_2.wait_callback = L5_2
      L5_2 = A0_2.data
      L5_2 = L5_2.fail_callback
      L4_2.fail_callback = L5_2
      L3_2(L4_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.add_points
      L3_2(L4_2)
    end
  else
    L3_2 = L6_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L6_2 = "actions.cannot_purchase_"
    L7_2 = A0_2.point_name
    L8_2 = "_today"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2 = L5_2[L6_2]
    L4_2.text = L5_2
    L3_2(L4_2)
  end
end

L11_1.on_buy_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2.left
  L1_2 = L1_2 * 0.5
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.center_root
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.position
  L2_2 = L2_2.left
  L3_2 = A0_2.root
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L2_2 + L1_2
  L6_2 = A0_2.root
  L6_2 = L6_2.position
  L6_2 = L6_2.top
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
end

L11_1.center_root = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "packs_collection"
  L3_2 = "offer_shop_treasure_pack"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L11_1.on_window_action_pressed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "offer_shop_treasure_pack"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "action_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.active
  if not L5_2 then
    L4_2.visible = false
    return
  end
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/"
  L8_2 = L3_2.def
  L8_2 = L8_2.icon
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.image = L5_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "sale_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Container
  L8_2 = L8_2()
  L9_2 = images
  L9_2 = L9_2.icons
  L9_2 = L9_2.offer_sale
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.SpriteBox
  L12_2 = L12_2()
  L11_2.Image = L9_2
  L13_2 = {}
  L14_2 = 0
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Pos = L13_2
  L13_2 = {}
  L14_2 = L7_2.width
  L15_2 = L7_2.height
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Size = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L12_2 = L8_2
  L11_2 = L8_2.AddObject
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L7_2.object = L8_2
end

L11_1.fill_action_icon = L12_1
return L11_1
