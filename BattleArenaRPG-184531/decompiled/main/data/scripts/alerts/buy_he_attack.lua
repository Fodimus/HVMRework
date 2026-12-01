local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "alerts.buy_points_modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L6_1
L12_1 = L12_1(L13_1)
L12_1.name = "buy_he_attack"
L12_1.parent_visible = true
L13_1 = "hero_event"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "he_attack"
  A0_2.layout = "ui/alerts/buy_boss_attackpoints.layout"
  L2_2 = A1_2.drop_target
  A0_2.drop_target = L2_2
  A0_2.timer = 0
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "get_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["he_attack.get_info"]
  L1_2.caption = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_action_icon
  L2_2(L3_2)
end

L12_1.on_show = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_he_attack_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L2_1.hero_event_settings
  L3_2 = L3_2.attacks_purchase_count
  A0_2.amount = L3_2
end

L12_1.get_action_info = L14_1

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 0
  return L2_2
end

L12_1.get_resets = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.instance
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
      L4_2 = L4_1.colors
      L3_2 = L4_2.overfill
  end
  else
    L4_2 = A0_2.info
    L4_2 = L4_2.current
    if L4_2 == 0 then
      L4_2 = L4_1.colors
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
  L9_2 = L3_1.int_to_string
  L10_2 = A0_2.info
  L10_2 = L10_2.current
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.amount = L8_2
  L8_2 = L3_1.int_to_string
  L9_2 = A0_2.info
  L9_2 = L9_2.max
  L8_2 = L8_2(L9_2)
  L6_2.max = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.info
  L4_2 = L4_2.max
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_points_with_time
    L4_2(L5_2)
  end
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  L5_2 = A0_2.info
  L5_2 = L5_2.cost
  if L4_2 >= L5_2 then
    L5_2 = ""
    if L5_2 then
      goto lbl_78
    end
  end
  L5_2 = L4_1.colors
  L5_2 = L5_2.insufficient
  ::lbl_78::
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "buy_button"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = true
  L8_2 = A0_2
  L7_2 = A0_2.check_active
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L6_2.visible = false
  else
    L7_2 = A0_2.info
    L7_2 = L7_2.purchase_cnt
    L8_2 = A0_2.info
    L8_2 = L8_2.purchase_max
    if L7_2 < L8_2 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L10_2 = "alert.buy_"
      L11_2 = A0_2.point_name
      L12_2 = ".button_text"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2 = L9_2[L10_2]
      L10_2 = A0_2.amount
      L8_2.amount = L10_2
      L10_2 = L5_2
      L11_2 = A0_2.info
      L11_2 = L11_2.cost
      L12_2 = "#ffffff"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L8_2.price = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L6_2.caption = L7_2
    else
      L6_2.enabled = false
      L7_2 = TRSTR
      L7_2 = L7_2["pair_chest.bought"]
      L6_2.caption = L7_2
    end
  end
end

L12_1.fill_layout = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "buy"
  L2_2.category = "he_attack"
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = {}
    L4_2 = "hero_event_sale"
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
    L7_2 = L5_1.instance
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
    L6_2.currency = "he_attack"
    L7_2 = A0_2.amount
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_he_attack
    L9_2 = L5_1.instance
    L10_2 = L9_2
    L9_2 = L9_2.server_time
    L9_2, L10_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L6_2.value = L7_2
    L6_2.currency_sub_type = "common"
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "buy_button"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L2_2
    L5_2 = L2_2.get_locker
    L7_2 = "he_attack"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L9_1.current_scene
      L7_2 = L6_2
      L6_2 = L6_2.drop_resource
      L8_2 = {}
      L8_2.locker = L5_2
      L9_2 = L10_1.absolute_center
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L8_2.start_pos = L9_2
      L10_2 = L5_2
      L9_2 = L5_2.get_diff
      L9_2 = L9_2(L10_2)
      L8_2.count = L9_2
      L6_2(L7_2, L8_2)
    else
      L7_2 = L2_2
      L6_2 = L2_2.free
      L6_2(L7_2)
    end
    L6_2 = ui_event_sound
    L7_2 = "tap_gui"
    L6_2(L7_2)
  end
end

L12_1.add_points = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = A0_2.info
  L4_2 = L4_2.purchase_cnt
  L5_2 = A0_2.info
  L5_2 = L5_2.purchase_max
  if L4_2 < L5_2 then
    L4_2 = A0_2.info
    L4_2 = L4_2.cost
    if L3_2 < L4_2 then
      L4_2 = L8_1.need_more_gems
      L5_2 = {}
      L6_2 = "actions.not_enought_resource_for_buy_"
      L7_2 = A0_2.point_name
      L8_2 = "_format"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L5_2.text_format = L6_2
      L6_2 = A0_2.info
      L6_2 = L6_2.cost
      L5_2.cost = L6_2
      
      function L6_2()
        local L0_3, L1_3, L2_3
        L0_3 = L2_2.model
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
      
      L5_2.wait_callback = L6_2
      L6_2 = A0_2.data
      L6_2 = L6_2.fail_callback
      L5_2.fail_callback = L6_2
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.add_points
      L4_2(L5_2)
    end
  else
    L4_2 = L7_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "actions.cannot_purchase_"
    L8_2 = A0_2.point_name
    L9_2 = "_today"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2 = L6_2[L7_2]
    L5_2.text = L6_2
    L4_2(L5_2)
  end
end

L12_1.on_buy_button_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L12_1.baseclass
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

L12_1.fill_points_with_time = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L12_1.check_active = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L12_1.on_button_close_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L12_1.on__Main_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.timer
  L2_2 = L2_2 - A1_2
  A0_2.timer = L2_2
  L2_2 = A0_2.timer
  if L2_2 <= 0 then
    L2_2 = A0_2.timer
    L2_2 = L2_2 + 1
    A0_2.timer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.fill_layout
    L2_2(L3_2)
  end
end

L12_1.update = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L11_1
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

L12_1.show_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "packs_collection"
  L3_2 = "offer_shop_he_pack"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L12_1.on_window_action_pressed = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "offer_shop_he_pack"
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
  L5_2 = A0_2.point_name
  L6_2 = L4_1.get_ressources_image
  L7_2 = "he_attack"
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.image = L6_2
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "sale_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Container
  L9_2 = L9_2()
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.offer_sale
  L11_2 = L0_1.new
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.SpriteBox
  L13_2 = L13_2()
  L12_2.Image = L10_2
  L14_2 = {}
  L15_2 = 0
  L16_2 = 0
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L12_2.Pos = L14_2
  L14_2 = {}
  L15_2 = L8_2.width
  L16_2 = L8_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L12_2.Size = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L13_2 = L9_2
  L12_2 = L9_2.AddObject
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  L8_2.object = L9_2
end

L12_1.fill_action_icon = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "ad_view_ad"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L13_1
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.check_active
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A0_2._video_ad_showed
      if not L4_2 then
        A0_2._video_ad_showed = true
        L4_2 = application
        L4_2 = L4_2.stat
        L5_2 = L4_2
        L4_2 = L4_2.send_event
        L6_2 = "open_window"
        L7_2 = {}
        L7_2.mechanics = "video_adv"
        L8_2 = L13_1
        L7_2.k1 = L8_2
        L4_2(L5_2, L6_2, L7_2)
      end
      L2_2.visible = true
      L4_2 = L2_1.video_ad
      L4_2 = L4_2.by_mechanics
      L5_2 = L13_1
      L4_2 = L4_2[L5_2]
      L5_2 = L2_1.hero_event_settings
      L5_2 = L5_2.video_ad_count
      L6_2 = L1_2.model
      L6_2 = L6_2.actions
      L6_2 = L6_2.hero_event
      L7_2 = L6_2
      L6_2 = L6_2.get_video_views_count
      L6_2 = L6_2(L7_2)
      L5_2 = L5_2 - L6_2
      if L5_2 < 1 then
        L5_2 = 1
      end
      L6_2 = L5_2
      L7_2 = TRSTR
      L7_2 = L7_2.icon_camera
      L8_2 = " +"
      L9_2 = L4_2.reward_amount
      L10_2 = " "
      L11_2 = TRSTR
      L12_2 = "icon_"
      L13_2 = A0_2.point_name
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
      L2_2.caption = L6_2
  end
  else
    L2_2.visible = false
  end
end

L12_1.setup_view_ad_bnt = L14_1

function L14_1(A0_2, A1_2)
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
  L6_2 = L13_1
  L5_2.k1 = L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.video_ad
  L3_2 = L2_2
  L2_2 = L2_2.show_ad
  L4_2 = L13_1
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.on_ad_view_ad_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_he_attack_reward
  if L2_2 then
    L2_2 = A1_2.video_ad_he_attack_reward
    L4_2 = A0_2
    L3_2 = A0_2.accept_video_ad_reward
    L5_2 = L2_2.cmd
    L6_2 = L2_2.drop
    L3_2(L4_2, L5_2, L6_2)
  end
end

L12_1.process_events = L14_1

function L14_1(A0_2, A1_2, A2_2)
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
    L7_2 = "he_attack"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L9_1.current_scene
      L7_2 = L6_2
      L6_2 = L6_2.drop_resource
      L8_2 = {}
      L8_2.locker = L5_2
      L9_2 = L10_1.absolute_center
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L8_2.start_pos = L9_2
      L8_2.count = L3_2
      L6_2(L7_2, L8_2)
      L6_2 = {}
      L6_2.mechanics = "video_adv"
      L7_2 = L13_1
      L6_2.k1 = L7_2
      L7_2 = L5_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.user
      L8_2 = L7_2
      L7_2 = L7_2.get_vip_level
      L7_2 = L7_2(L8_2)
      L6_2.k3 = L7_2
      L7_2 = L4_1.stat_rewards
      L8_2 = A1_2.rewards
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L12_1.accept_video_ad_reward = L14_1
return L12_1
