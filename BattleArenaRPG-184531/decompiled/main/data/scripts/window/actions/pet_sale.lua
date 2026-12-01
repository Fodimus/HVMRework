local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.iap"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.vip.vip_shop_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_fill"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = L1_1.class
L14_1 = L2_1
L13_1 = L13_1(L14_1)
L13_1.name = "pet_sale_wnd"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/pet_sale.layout"
  A0_2._time = 0
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_action
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L12_1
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
    L1_2 = L1_2(L2_2)
    A0_2.item_popup = L1_2
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "glow"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/actions/pet_sale_glow.nxi"
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.image = L2_2
    L2_2 = A0_2
    L1_2 = A0_2.setup_window
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_data
    L1_2(L2_2)
  end
end

L13_1.on_show = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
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
      L2_2 = A0_2.lock_close
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.close
        L2_2(L3_2)
      end
    end
  end
end

L13_1.update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.pet_sale
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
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
    L5_2 = L10_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L4_2 = true
    return L4_2
  else
    L4_2 = false
    return L4_2
  end
end

L13_1.check_action = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.pet_sale
  L3_2 = L2_2
  L2_2 = L2_2.get_reward_data
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = nil
    L4_2 = ipairs
    L5_2 = L2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.type
      L10_2 = L9_1.reward_type
      L10_2 = L10_2.item
      if L9_2 == L10_2 then
        L9_2 = L0_1.items
        L9_2 = L9_2.by_id
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L10_2 = L9_2.category
        L11_2 = L9_1.item_category_types
        L11_2 = L11_2.pet_soul_stone
        if L10_2 == L11_2 then
          L3_2 = L8_2.id
          break
        end
      end
    end
    L4_2 = L0_1
    L5_2 = L4_2
    L4_2 = L4_2.get_pet_with_stone
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L3_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.actions
    L5_2 = L5_2.pet_sale
    L6_2 = L5_2
    L5_2 = L5_2.get_info
    L7_2 = L1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.def
    L6_2 = L6_2.donate
    L7_2 = {}
    L7_2.pet_def = L4_2
    L8_2 = L6_2.sale
    L7_2.benefit = L8_2
    L7_2.stone_id = L3_2
    L7_2.donate_def = L6_2
    L7_2.rewards = L2_2
    L8_2 = L5_2.def
    L8_2 = L8_2.pet_offset
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.offset = L8_2
    A0_2.data = L7_2
  end
end

L13_1.setup_window = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_pet
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_rewards
  L1_2(L2_2)
end

L13_1.update_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L1_2 = A0_2.data
  L1_2 = L1_2.benefit
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "x_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "x"
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "benefit"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["newbie_offer.benefit"]
  L6_2 = L1_2 * 100
  L4_2.count = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "action_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["pet.caption_w_star"]
  L4_2.stars_count = 2
  L6_2 = L5_1.get_pet_name
  L7_2 = A0_2.data
  L7_2 = L7_2.pet_def
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L7_2 = "#ffea70"
  L6_2 = L6_2 .. L7_2
  L4_2.name = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.load_pet_animation
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tap_hero"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_pet_click
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L13_1.update_pet = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2._skeleton
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "anim_scene_w"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L6_1.create_delayed_container
    L3_2 = {}
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.pos = L4_2
    L3_2.scale = 2
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.GetTransformModificator
    L3_2 = L3_2(L4_2)
    L4_2 = Sandbox
    L4_2 = L4_2.Vector2f
    L5_2 = 75
    L6_2 = L1_2.height
    L7_2 = A0_2.data
    L7_2 = L7_2.offset
    L6_2 = L6_2 - L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.Translate = L4_2
    L4_2 = 1.5
    L5_2 = A0_2.data
    L5_2 = L5_2.pet_def
    L5_2 = L5_2.skelet
    L6_2 = L4_1.load_skeleton_animation
    L7_2 = {}
    L7_2.skelet = L5_2
    L8_2 = L0_1
    L9_2 = L8_2
    L8_2 = L8_2.get_animations_info
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2.scale
    L8_2 = L8_2 * L4_2
    L7_2.scale = L8_2
    L7_2.shared = true
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2.controller
    L7_2(L8_2, L9_2)
    A0_2._skeleton = L6_2
    L8_2 = L2_2
    L7_2 = L2_2.AddObject
    L9_2 = L6_2.container
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "anim_scene_w"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.object = L2_2
    L7_2 = A0_2._skeleton
    L7_2 = L7_2.controller
    L8_2 = L7_2
    L7_2 = L7_2.StartAnimation
    L9_2 = "Idle"
    L10_2 = 0
    L7_2(L8_2, L9_2, L10_2)
  end
end

L13_1.load_pet_animation = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.data
  if L1_2 then
    L1_2 = A0_2._skeleton
    if L1_2 then
      L1_2 = A0_2._skeleton
      L1_2 = L1_2.controller
      if L1_2 then
        L1_2 = A0_2.data
        L1_2 = L1_2.pet_def
        L2_2 = L1_2.tap_preview_anim
        if L2_2 == "" then
          L2_2 = "atk"
          if L2_2 then
            goto lbl_20
          end
        end
        L2_2 = L1_2.tap_preview_anim
        ::lbl_20::
        L3_2 = A0_2._skeleton
        L3_2 = L3_2.controller
        L4_2 = L3_2
        L3_2 = L3_2.StartAnimation
        L5_2 = L2_2
        L6_2 = 1
        L3_2(L4_2, L5_2, L6_2)
        L3_2 = A0_2._skeleton
        L3_2 = L3_2.controller
        L4_2 = L3_2
        L3_2 = L3_2.AddAnimation
        L5_2 = "Idle"
        L6_2 = 0
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L13_1.on_pet_click = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "vip_points"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["vip_shop.base_gems_format"]
  L5_2 = A0_2.data
  L5_2 = L5_2.donate_def
  L5_2 = L5_2.vip_points
  if not L5_2 then
    L5_2 = A0_2.data
    L5_2 = L5_2.donate_def
    L5_2 = L5_2.gems
  end
  L3_2.points = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = L7_1
  L3_2 = L2_2
  L2_2 = L2_2.get_localized_price
  L4_2 = A0_2.data
  L4_2 = L4_2.donate_def
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.caption = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = {}
  L3_2.w = 51
  L3_2.h = 46
  L4_2 = {}
  L4_2.x = 0
  L4_2.y = 0
  L5_2 = ipairs
  L6_2 = A0_2.data
  L6_2 = L6_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = A0_2.item_popup
    L10_2.popup = L11_2
    if L8_2 == 3 then
      L4_2.x = 0
      L11_2 = L4_2.y
      L11_2 = L11_2 + 70
      L4_2.y = L11_2
    end
    L12_2 = L2_2
    L11_2 = L2_2.createWidget
    L13_2 = "ItemWidget"
    L14_2 = "nx_item_51x46"
    L15_2 = MyGUI
    L15_2 = L15_2.IntCoord
    L16_2 = L4_2.x
    L17_2 = L4_2.y
    L18_2 = L3_2.w
    L19_2 = L3_2.h
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L16_2 = MyGUI
    L16_2 = L16_2.Align
    L17_2 = "Center"
    L16_2 = L16_2(L17_2)
    L17_2 = ""
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L12_2 = L9_2.id
    if L12_2 then
      L12_2 = L9_2.id
      L13_2 = A0_2.data
      L13_2 = L13_2.stone_id
      if L12_2 == L13_2 then
        L10_2.item_icon = "pet_soul"
      end
    end
    L11_2.inheritsPick = false
    L12_2 = L11_1.fill_pet_reward
    L13_2 = L11_2
    L14_2 = L9_2
    L15_2 = L10_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L4_2.x
    L12_2 = L12_2 + 70
    L4_2.x = L12_2
  end
end

L13_1.update_rewards = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.data
  if not L1_2 then
    return
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.pet_sale
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    A0_2.lock_close = true
    L0_3 = L8_1.purchas_item_select
    L1_3 = L1_2.donate_def
    L2_3 = A0_2
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "buy"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    else
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_data
      L0_3(L1_3)
    end
    A0_2.lock_close = nil
  end
  
  L5_2(L6_2, L7_2)
end

L13_1.on_buy_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A3_2 and 0 < A3_2 then
    L4_2 = {}
    L5_2 = A1_2.absolutePosition
    L5_2 = L5_2.left
    L6_2 = A1_2.size
    L6_2 = L6_2.width
    L6_2 = L6_2 / 2
    L5_2 = L5_2 + L6_2
    L6_2 = A1_2.absolutePosition
    L6_2 = L6_2.top
    L7_2 = A1_2.size
    L7_2 = L7_2.height
    L7_2 = L7_2 / 2
    L6_2 = L6_2 + L7_2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L5_2 = A0_2.scene
    L6_2 = L5_2
    L5_2 = L5_2.drop_resource
    L7_2 = {}
    L9_2 = A2_2
    L8_2 = A2_2.get_locker
    L10_2 = "gems"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.locker = L8_2
    L7_2.count = A3_2
    L7_2.start_pos = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = ui_event_sound
    L6_2 = "purchase_crystall"
    L5_2(L6_2)
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rewards_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.drop_rewards
  L6_2 = L4_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L13_1.drop_rewards = L14_1
return L13_1
