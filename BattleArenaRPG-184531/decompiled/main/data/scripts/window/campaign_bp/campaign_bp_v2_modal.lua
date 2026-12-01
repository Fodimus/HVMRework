local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.campaign_bp.campaign_bp_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.animation"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.iap"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.vip.vip_shop_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L5_1
L13_1 = L13_1(L14_1)
L13_1.name = "campaign_bp_modal_v2"
L13_1.skip_checker_present = true
L14_1 = 4
L15_1 = {}
L16_1 = 1
L17_1 = 2
L18_1 = 3
L19_1 = 4
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1
L15_1[4] = L19_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/campaign_bp/campaign_bp_window_v2.layout"
end

L13_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L15_1
  return L1_2
end

L13_1.get_order = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L14_1
  return L1_2
end

L13_1.get_r_count = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass_reward
  L1_2(L2_2)
end

L13_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.fill_pass = L16_1

function L16_1(A0_2)
  local L1_2
end

L13_1.show_pass_wnd = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.dump_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  A0_2.pass_reward = L2_2
  L2_2 = A0_2.pass_reward
  L2_2 = L2_2.def
  L2_2 = L2_2.reward_id
  A0_2.stone_id = L2_2
end

L13_1.fill_pass_reward_donate = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass_reward_donate
  L1_2(L2_2)
  L1_2 = A0_2.pass_reward
  L1_2 = L1_2.def
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pass_reward"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_with_stone
  L5_2 = A0_2.stone_id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.id
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "caption_lb"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.get_hero_name
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "hero_scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L8_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = -50
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L1_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L6_1
  L9_2 = L8_2
  L8_2 = L8_2.get_unit_skelet
  L10_2 = L4_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L6_2
  L9_2 = L6_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = L5_2.width
  L11_2 = L5_2.height
  L12_2 = L4_1.get_skelet_fly_tr
  L13_2 = L8_2
  L12_2 = L12_2(L13_2)
  L13_2 = L12_2 * L11_2
  L14_2 = Sandbox
  L14_2 = L14_2.Vector2f
  L15_2 = L10_2 * 0.5
  L16_2 = L11_2 * 0.75
  L16_2 = L16_2 + L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L9_2.Translate = L14_2
  L14_2 = L9_2.ScaleX
  L14_2 = -L14_2
  L9_2.ScaleX = L14_2
  L14_2 = L7_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = L8_2
  L15_2.shared = true
  L16_2 = L6_1
  L17_2 = L16_2
  L16_2 = L16_2.get_animations_info
  L18_2 = L8_2
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.scale
  L16_2 = L16_2 * 1.25
  L15_2.scale = L16_2
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = L14_2.controller
  L16_2 = L15_2
  L15_2 = L15_2.StartAnimation
  L17_2 = "Idle"
  L18_2 = 0
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = L14_2.container
  L15_2(L16_2, L17_2)
  A0_2.skeleton = L14_2
  L5_2.object = L6_2
  L16_2 = L2_2
  L15_2 = L2_2.findWidget
  L17_2 = "star_c_lb"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["campaign_bp_stars_count.caption"]
  L17_2.stars_count = 3
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  L16_2 = A0_2
  L15_2 = A0_2.update_state
  L15_2(L16_2)
  L15_2 = A0_2.model
  L16_2 = L15_2
  L15_2 = L15_2.get_donate_id
  L15_2 = L15_2(L16_2)
  L16_2 = L6_1.donate
  L16_2 = L16_2.by_id
  L16_2 = L16_2[L15_2]
  L18_2 = L2_2
  L17_2 = L2_2.findWidget
  L19_2 = "pass_rewards_container"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = {}
  L19_2 = {}
  L20_2 = L11_1.reward_type
  L20_2 = L20_2.gems
  L19_2.type = L20_2
  L20_2 = L16_2.gems
  L19_2.amount = L20_2
  L18_2[1] = L19_2
  L19_2 = table
  L19_2 = L19_2.insert
  L20_2 = L18_2
  L21_2 = 1
  L22_2 = {}
  L23_2 = L1_2.reward_type
  L22_2.type = L23_2
  L23_2 = L1_2.reward_amount
  L22_2.amount = L23_2
  L23_2 = A0_2.stone_id
  L22_2.id = L23_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = L12_1.fill_mixed
  L20_2 = L17_2
  L21_2 = L18_2
  L22_2 = {}
  L22_2.step = 40
  L23_2 = A0_2.info_popup
  L22_2.popup = L23_2
  L19_2(L20_2, L21_2, L22_2)
  L20_2 = L17_2
  L19_2 = L17_2.getChildCount
  L19_2 = L19_2(L20_2)
  L20_2 = {}
  L21_2 = 1
  L22_2 = L19_2
  L23_2 = 1
  for L24_2 = L21_2, L22_2, L23_2 do
    L25_2 = table
    L25_2 = L25_2.insert
    L26_2 = L20_2
    L28_2 = L17_2
    L27_2 = L17_2.getChildAt
    L29_2 = L24_2 - 1
    L27_2, L28_2, L29_2 = L27_2(L28_2, L29_2)
    L25_2(L26_2, L27_2, L28_2, L29_2)
  end
  L21_2 = ipairs
  L22_2 = L20_2
  L21_2, L22_2, L23_2 = L21_2(L22_2)
  for L24_2, L25_2 in L21_2, L22_2, L23_2 do
    L27_2 = L25_2
    L26_2 = L25_2.setUserString
    L28_2 = "dnt_destroy"
    L29_2 = true
    L26_2(L27_2, L28_2, L29_2)
    L27_2 = L25_2
    L26_2 = L25_2.setUserString
    L28_2 = "dnt_destroy"
    L29_2 = "true"
    L26_2(L27_2, L28_2, L29_2)
  end
end

L13_1.fill_pass_reward = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_reward"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_donate_id
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L9_1
  L5_2 = L4_2
  L4_2 = L4_2.get_localized_price
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "vip_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L9_2 = L2_1.int_to_string
  L10_2 = L3_2.vip_points
  L9_2 = L9_2(L10_2)
  L7_2.points = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "activate"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "activate_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.model
  L8_2 = L7_2
  L7_2 = L7_2.have_pass
  L7_2 = L7_2(L8_2)
  A0_2._have_pass = L7_2
  L7_2 = A0_2._have_pass
  L7_2 = not L7_2
  L5_2.visible = L7_2
  L7_2 = A0_2._have_pass
  L6_2.visible = L7_2
  L7_2 = TRSTR
  L7_2 = L7_2["actions.purchase"]
  L8_2 = " "
  L9_2 = L4_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2.caption = L7_2
end

L13_1.update_state = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
  L2_2 = A0_2._have_pass
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2.model
      L1_3 = L0_3
      L0_3 = L0_3.get_donate_id
      L0_3 = L0_3(L1_3)
      L1_3 = L6_1.donate
      L1_3 = L1_3.by_id
      L1_3 = L1_3[L0_3]
      L2_3 = L10_1.purchas_item_select
      if L2_3 then
        L2_3 = L10_1.purchas_item_select
        L3_3 = L1_3
        L4_3 = A0_2
        L5_3 = A0_2.root
        L6_3 = L5_3
        L5_3 = L5_3.findWidget
        L7_3 = "pass_reward"
        L5_3 = L5_3(L6_3, L7_3)
        L6_3 = true
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
        if L2_3 then
          goto lbl_30
        end
      end
      L2_3 = L10_1.purchas_item
      L3_3 = L1_3
      L4_3 = A0_2
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "pass_reward"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = true
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
      ::lbl_30::
      if L2_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_state
        L3_3(L4_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.info_popup
    if L2_2 then
      L2_2 = A0_2.info_popup
      L3_2 = L2_2
      L2_2 = L2_2.show_on_widget
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["action.event_sale.bought.popup"]
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L13_1.on_activate_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pass_rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L8_1.drop_rewards
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L13_1.drop_rewards = L16_1
return L13_1
