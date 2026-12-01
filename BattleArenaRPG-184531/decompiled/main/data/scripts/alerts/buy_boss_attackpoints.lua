local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L8_1 = "ui.anim.money_get"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L6_1
L10_1 = L10_1(L11_1)
L10_1.name = "buy_boss_attackpoints"
L10_1.parent_visible = true

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.point_name = "boss_attackpoints"
  A0_2.layout = "ui/alerts/buy_boss_attackpoints.layout"
  L2_2 = A1_2.drop_target
  A0_2.drop_target = L2_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_action_icon
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_boss_attackpoints_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
  L3_2 = L2_1.guild_boss_settings
  L3_2 = L3_2.attackpoints_purchase_count
  A0_2.amount = L3_2
end

L10_1.get_action_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 0
  return L2_2
end

L10_1.get_resets = L11_1

function L11_1(A0_2)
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

L10_1.fill_layout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "buy"
  L2_2.category = "boss_attackpoints"
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = {}
    L4_2 = "purchase_boss_attackpoints"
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
    L7_2 = L0_1.merge
    L8_2 = L3_2
    L9_2 = {}
    L10_2 = A0_2.amount
    L9_2.k2 = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.mechanics = L7_2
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
    L6_2.currency = "boss_attackpoints"
    L7_2 = A0_2.amount
    L6_2.amount = L7_2
    L6_2.mechanics = L3_2
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L7_2 = L7_2.resources
    L7_2 = L7_2.boss_attackpoints
    L6_2.value = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "buy_button"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L2_2
    L5_2 = L2_2.get_locker
    L7_2 = "boss_attackpoints"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2.drop_target
      if L6_2 then
        L6_2 = L7_1.create_fireworks
        L7_2 = {}
        L8_2 = {}
        L9_2 = L4_2.absolutePosition
        L9_2 = L9_2.left
        L10_2 = L4_2.width
        L10_2 = L10_2 * 0.5
        L9_2 = L9_2 + L10_2
        L10_2 = L4_2.absolutePosition
        L10_2 = L10_2.top
        L11_2 = L4_2.height
        L11_2 = L11_2 * 0.5
        L10_2 = L10_2 + L11_2
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L7_2.start_pos = L8_2
        L8_2 = A0_2.drop_target
        L9_2 = L8_2
        L8_2 = L8_2.get_icon_image
        L8_2 = L8_2(L9_2)
        L7_2.icon = L8_2
        L7_2.modal = A0_2
        L8_2 = A0_2.drop_target
        L7_2.to_label = L8_2
        L7_2.locker = L5_2
        L9_2 = L5_2
        L8_2 = L5_2.get_diff
        L8_2 = L8_2(L9_2)
        L7_2.count = L8_2
        L8_2 = A0_2._prev_modal
        if L8_2 then
          L8_2 = A0_2._prev_modal
          L8_2 = L8_2.thread
        end
        L7_2.thread = L8_2
        L6_2(L7_2)
        L7_2 = L2_2
        L6_2 = L2_2.remove_locker
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
    end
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

L10_1.add_points = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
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
      L3_2 = L9_1.need_more_gems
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
    L3_2 = L8_1.show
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

L10_1.on_buy_button_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2.left
  L1_2 = L1_2 * 0.5
  L2_2 = L10_1.baseclass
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

L10_1.center_root = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "packs_collection"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L10_1.on_window_action_pressed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "offer_shop_guild_boss_pack"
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
  L5_2 = "boss_attackpoints"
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

L10_1.fill_action_icon = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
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

L10_1.fill_points_with_time = L11_1
return L10_1
