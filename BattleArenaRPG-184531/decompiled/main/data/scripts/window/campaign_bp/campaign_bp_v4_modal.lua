local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.campaign_bp.campaign_bp_v3_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.vip.vip_shop_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)
L11_1.name = "campaign_bp_modal_v4"
L11_1.skip_checker_present = true

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/campaign_bp/campaign_bp_window_v4.layout"
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.campaign_battle_pass
  A0_2.model = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_rewards
  L2_2(L3_2)
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.update_state
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.update_state = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.dump_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  A0_2.pass_reward = L2_2
  L2_2 = L3_1.settings
  L2_2 = L2_2.campaign_bp_v4_item_id
  A0_2.stone_id = L2_2
end

L11_1.fill_pass_reward_donate = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass_reward_donate
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_reward"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_with_stone
  L4_2 = A0_2.stone_id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.id
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "caption_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.get_hero_name
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "hero_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.create_delayed_container
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = -50
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L3_1
  L8_2 = L7_2
  L7_2 = L7_2.get_unit_skelet
  L9_2 = L3_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L5_2
  L8_2 = L5_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = L4_2.width
  L10_2 = L4_2.height
  L11_2 = L7_1.get_skelet_fly_tr
  L12_2 = L7_2
  L11_2 = L11_2(L12_2)
  L12_2 = Sandbox
  L12_2 = L12_2.Vector2f
  L13_2 = L9_2 * 0.5
  L14_2 = L10_2 * 0.75
  L15_2 = L11_2 * L10_2
  L14_2 = L14_2 + L15_2
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.Translate = L12_2
  L12_2 = L8_2.ScaleX
  L12_2 = -L12_2
  L8_2.ScaleX = L12_2
  L12_2 = L3_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L7_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L10_1.load_skeleton_animation
  L14_2 = {}
  L14_2.skelet = L7_2
  L14_2.shared = true
  L15_2 = L12_2.scale
  L15_2 = L15_2 * 1.25
  L14_2.scale = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Idle"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L5_2
  L14_2 = L5_2.AddObject
  L16_2 = L13_2.container
  L14_2(L15_2, L16_2)
  A0_2.skeleton = L13_2
  L4_2.object = L5_2
  L15_2 = L1_2
  L14_2 = L1_2.findWidget
  L16_2 = "star_c_lb"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L0_1.format
  L16_2 = {}
  L17_2 = TRSTR
  L17_2 = L17_2["campaign_bp_stars_count.caption"]
  L16_2.stars_count = 3
  L16_2[1] = L17_2
  L15_2 = L15_2(L16_2)
  L14_2.caption = L15_2
  L14_2 = A0_2.model
  L15_2 = L14_2
  L14_2 = L14_2.get_donate_id
  L14_2 = L14_2(L15_2)
  L15_2 = L3_1.donate
  L15_2 = L15_2.by_id
  L15_2 = L15_2[L14_2]
  L17_2 = L1_2
  L16_2 = L1_2.findWidget
  L18_2 = "pass_rewards_container"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = A0_2.pass_reward
  L17_2 = L17_2.def
  L18_2 = {}
  L19_2 = {}
  L20_2 = L17_2.reward_type
  L19_2.type = L20_2
  L20_2 = L17_2.reward_amount
  L19_2.amount = L20_2
  L20_2 = A0_2.stone_id
  L19_2.id = L20_2
  L20_2 = {}
  L21_2 = L8_1.reward_type
  L21_2 = L21_2.gems
  L20_2.type = L21_2
  L21_2 = L15_2.gems
  L20_2.amount = L21_2
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L19_2 = L9_1.fill_mixed
  L20_2 = L16_2
  L21_2 = L18_2
  L22_2 = {}
  L22_2.step = 40
  L23_2 = A0_2.info_popup
  L22_2.popup = L23_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = 0
  L21_2 = L16_2
  L20_2 = L16_2.getChildCount
  L20_2 = L20_2(L21_2)
  L20_2 = L20_2 - 1
  L21_2 = 1
  for L22_2 = L19_2, L20_2, L21_2 do
    L24_2 = L16_2
    L23_2 = L16_2.getChildAt
    L25_2 = L22_2
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = L23_2
    L23_2 = L23_2.setUserString
    L25_2 = "dnt_destroy"
    L26_2 = "true"
    L23_2(L24_2, L25_2, L26_2)
  end
  L20_2 = A0_2
  L19_2 = A0_2.update_state
  L19_2(L20_2)
end

L11_1.fill_pass_reward = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.have_pass
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.model
    L3_2 = L2_2
    L2_2 = L2_2.get_donate_id
    L2_2 = L2_2(L3_2)
    L3_2 = L3_1.donate
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      return
    end
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = L4_1.purchas_item_select
      L1_3 = L3_2
      L2_3 = A0_2
      L3_3 = A0_2.root
      L4_3 = L3_3
      L3_3 = L3_3.findWidget
      L5_3 = "pass_reward"
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = true
      L0_3(L1_3, L2_3, L3_3, L4_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_state
      L0_3(L1_3)
    end
    
    L4_2(L5_2, L6_2)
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

L11_1.on_activate_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.on_prev_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.on_nex_button_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.set_pointer = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.mix_rewards = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.set_rewards = L12_1
return L11_1
