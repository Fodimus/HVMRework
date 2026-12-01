local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L12_1 = require
L13_1 = "ui.anim.money_get"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L6_1
L13_1 = L13_1(L14_1)
L13_1.name = "buy_depths_chaos_attack"
L13_1.parent_visible = true
L14_1 = "depths_chaos_attack"

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "depths_chaos_attack"
  A0_2.layout = "ui/alerts/buy_boss_attackpoints.layout"
  L2_2 = A1_2.drop_target
  A0_2.drop_target = L2_2
  L2_2 = A1_2.parent
  A0_2.parent_modal = L2_2
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "get_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "back_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.wordWrap = true
  L3_2 = TRSTR
  L3_2 = L3_2["depths_chaos_attack.get_info"]
  L1_2.caption = L3_2
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L1_2.position
  L4_2 = L4_2.left
  L5_2 = L1_2.position
  L5_2 = L5_2.top
  L5_2 = L5_2 + 6
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.position = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_action_icon
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A0_2.root
  L5_2 = L5_2.width
  L6_2 = A0_2.root
  L6_2 = L6_2.height
  L6_2 = L6_2 + 7
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = L2_2.width
  L5_2 = L2_2.height
  L5_2 = L5_2 + 7
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
end

L13_1.on_show = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_depths_chaos_attack_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L2_1.depths_chaos_settings
  L3_2 = L3_2.attacks_purchase_count
  A0_2.amount = L3_2
end

L13_1.get_action_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 0
  return L2_2
end

L13_1.get_resets = L15_1

function L15_1(A0_2)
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

L13_1.fill_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "buy"
  L2_2.category = "depths_chaos_attack"
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = {}
    L4_2 = "depths_chaos"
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
    L6_2.currency = "depths_chaos_attack"
    L7_2 = A0_2.amount
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.depths_chaos_attack
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "buy_button"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.show_drop_anim
    L7_2 = L2_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = ui_event_sound
    L6_2 = "tap_gui"
    L5_2(L6_2)
  end
end

L13_1.add_points = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.get_locker
  L5_2 = "depths_chaos_attack"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2.drop_target
    if L4_2 then
      L4_2 = A0_2.parent_modal
      if L4_2 then
        L4_2 = A0_2.parent_modal
        L4_2._block_close = true
        L4_2 = L12_1.create_fireworks
        L5_2 = {}
        L6_2 = L10_1.absolute_center
        L7_2 = A2_2
        L6_2 = L6_2(L7_2)
        L5_2.start_pos = L6_2
        L6_2 = A0_2.drop_target
        L7_2 = L6_2
        L6_2 = L6_2.get_icon_image
        L6_2 = L6_2(L7_2)
        L5_2.icon = L6_2
        L5_2.modal = A0_2
        L6_2 = A0_2.drop_target
        L5_2.to_label = L6_2
        L5_2.locker = L3_2
        L7_2 = L3_2
        L6_2 = L3_2.get_diff
        L6_2 = L6_2(L7_2)
        L5_2.count = L6_2
        L6_2 = A0_2.parent_modal
        L6_2 = L6_2.thread
        L5_2.thread = L6_2
        
        function L6_2()
          local L0_3, L1_3
          L0_3 = A0_2.parent_modal
          L0_3._block_close = nil
        end
        
        L5_2.on_end = L6_2
        L4_2(L5_2)
        L5_2 = A1_2
        L4_2 = A1_2.remove_locker
        L6_2 = L3_2
        L4_2(L5_2, L6_2)
    end
    else
      L4_2 = L9_1.current_scene
      L5_2 = L4_2
      L4_2 = L4_2.drop_resource
      L6_2 = {}
      L6_2.locker = L3_2
      L7_2 = L10_1.absolute_center
      L8_2 = A2_2
      L7_2 = L7_2(L8_2)
      L6_2.start_pos = L7_2
      L8_2 = L3_2
      L7_2 = L3_2.get_diff
      L7_2 = L7_2(L8_2)
      L6_2.count = L7_2
      L4_2(L5_2, L6_2)
    end
  else
    L5_2 = A1_2
    L4_2 = A1_2.free
    L4_2(L5_2)
  end
end

L13_1.show_drop_anim = L15_1

function L15_1(A0_2, A1_2)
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

L13_1.on_buy_button_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2.left
  L1_2 = L1_2 * 0.5
  L2_2 = L13_1.baseclass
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

L13_1.center_root = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "packs_collection"
  L3_2 = "offer_shop_dc_pack"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L13_1.on_window_action_pressed = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "offer_shop_dc_pack"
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
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/coins_heaps/"
  L9_2 = L5_2
  L10_2 = ".jpg"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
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

L13_1.fill_action_icon = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L13_1.baseclass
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

L13_1.fill_points_with_time = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ad_view_ad"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.video_ad
  L3_2 = L2_2
  L2_2 = L2_2.is_available
  L4_2 = L14_1
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.check_active
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_2._video_ad_showed
      if not L3_2 then
        A0_2._video_ad_showed = true
        L3_2 = application
        L3_2 = L3_2.stat
        L4_2 = L3_2
        L3_2 = L3_2.send_event
        L5_2 = "open_window"
        L6_2 = {}
        L6_2.mechanics = "video_adv"
        L7_2 = L14_1
        L6_2.k1 = L7_2
        L3_2(L4_2, L5_2, L6_2)
      end
      L1_2.visible = true
      L3_2 = L2_1.video_ad
      L3_2 = L3_2.by_mechanics
      L4_2 = L14_1
      L3_2 = L3_2[L4_2]
      L4_2 = TRSTR
      L4_2 = L4_2.icon_camera
      L5_2 = " +"
      L6_2 = L3_2.reward_amount
      L7_2 = " "
      L8_2 = TRSTR
      L9_2 = "icon_"
      L10_2 = A0_2.point_name
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
      L1_2.caption = L4_2
  end
  else
    L1_2.visible = false
  end
end

L13_1.setup_view_ad_bnt = L15_1

function L15_1(A0_2, A1_2)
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
  L6_2 = L14_1
  L5_2.k1 = L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.video_ad
  L3_2 = L2_2
  L2_2 = L2_2.show_ad
  L4_2 = L14_1
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.on_ad_view_ad_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_depths_chaos_attack_reward
  if L2_2 then
    L2_2 = A1_2.video_ad_depths_chaos_attack_reward
    L4_2 = A0_2
    L3_2 = A0_2.accept_video_ad_reward
    L5_2 = L2_2.cmd
    L6_2 = L2_2.drop
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.process_events = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "ad_view_ad"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.show_drop_anim
    L6_2 = A2_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = {}
    L4_2.mechanics = "video_adv"
    L5_2 = L14_1
    L4_2.k1 = L5_2
    L5_2 = L5_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.get_vip_level
    L5_2 = L5_2(L6_2)
    L4_2.k3 = L5_2
    L5_2 = L4_1.stat_rewards
    L6_2 = A1_2.rewards
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L13_1.accept_video_ad_reward = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L3_2 = A0_2.popup
    if not L3_2 then
      L3_2 = L11_1
      L4_2 = MyGUI
      L4_2 = L4_2.LayoutManager
      L4_2 = L4_2.getInstancePtr
      L4_2 = L4_2()
      L5_2 = L4_2
      L4_2 = L4_2.loadLayout
      L6_2 = "ui/common/notification_popup.layout"
      L7_2 = ""
      L8_2 = A0_2.gui
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = L4_2[1]
      L5_2 = {}
      L5_2.resizable = true
      L3_2 = L3_2(L4_2, L5_2)
      A0_2.popup = L3_2
    end
    L3_2 = A0_2.popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.check_active = L15_1
return L13_1
