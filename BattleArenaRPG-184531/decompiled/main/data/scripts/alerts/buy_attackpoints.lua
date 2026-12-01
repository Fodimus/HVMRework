local L0_72632, L10_72642 = require, "utils.common"
L0_72632 = L0_72632(L10_72642)
L10_72642 = require
local L10_72642, L2_72634 = L10_72642("ui.scene_manager"), "ui.scene_manager"
L2_72634 = require
local L2_72634, L3_72635 = L2_72634("ui.utils"), "ui.utils"
L3_72635 = require
local L3_72635, L4_72636 = L3_72635("model.commands"), "model.commands"
L4_72636 = require
local L4_72636, L5_72637 = L4_72636("model.defs"), "model.defs"
L5_72637 = require
local L5_72637, L6_72638 = L5_72637("client.utils"), "client.utils"
L6_72638 = require
local L6_72638, L7_72639 = L6_72638("client.context"), "client.context"
L7_72639 = require
L7_72639 = L7_72639("alerts.buy_points_modal_base")
local L8_72640 = L0_72632.class, L7_72639
local L8_72640, L9_72641 = L8_72640(L7_72639), L7_72639
L8_72640.name = "buy_attackpoints"
L8_72640.parent_visible = true
L9_72641 = "attackpoints"

function L8_72640._init(A0_72643, A1_72644)
  local L3_72645 = L8_72640.baseclass._init, A0_72643, A1_72644
  L3_72645(A0_72643, A1_72644)
  local L4_72646 = A0_72643
  A0_72643.point_name = "attackpoints"
end

function L8_72640.on_show(A0_72647)
  L8_72640.baseclass.on_show(A0_72647)
  local L2_72648 = L8_72640.baseclass.on_show
end

function L8_72640.get_action_info(A0_72649, A1_72650)
  local L2_72651
  L2_72651 = L6_72638.instance
  local L3_72652, L4_72653 = L2_72651.model.user.get_attackpoints_info, L2_72651.model.user, A1_72650
  local L3_72652, L5_72654 = L3_72652(L4_72653, A1_72650), A1_72650
  A0_72649.info = L3_72652
  L3_72652 = L4_72636.islands_settings
  L3_72652 = L3_72652.attackpoints_purchase_count
  A0_72649.amount = L3_72652
end

function L8_72640.get_resets(A0_72655, A1_72656)
  return A1_72656.attackpoints_resets
end

function L8_72640.add_points(A0_72657)
  local L1_72658 = L3_72635.reset_cooldown, {
    type = "buy",
    category = "attackpoints"
  }
  L1_72658 = L1_72658({
    type = "buy",
    category = "attackpoints"
  })
  local L2_72659, L3_72660 = L6_72638.instance.execute_drop, L6_72638.instance, L1_72658
  L2_72659 = L2_72659(L3_72660, L1_72658)
  if L2_72659 then
    A0_72657.accepted = true
    L3_72660 = {
      "purchase_attackpoints"
    }
    L3_72660.k3 = L6_72638.instance.model.islands:get_level()
    application.stat:spent({
      currency = "gems",
      amount = A0_72657.info.cost,
      mechanics = L0_72632.merge(L3_72660, {
        k2 = A0_72657.amount
      }),
      value = L6_72638.instance.model.user.resources.gems
    })
    application.stat:receive({
      currency = "attackpoints",
      amount = A0_72657.amount,
      mechanics = L3_72660,
      value = L6_72638.instance.model.user.resources.attackpoints
    })
    local L4_72661 = A0_72657.root.findWidget, A0_72657.root, "buy_button"
    L4_72661 = L4_72661(A0_72657.root, "buy_button")
    local L5_72662 = L1_72633.current_scene.drop_resource, L1_72633.current_scene, {
      locker = L2_72659:get_locker("attackpoints"),
      start_pos = L2_72634.absolute_center(L4_72661),
      count = A0_72657.amount,
      cmd = L1_72658
    }
    local L10_72667 = L1_72633.current_scene, {
      locker = L2_72659:get_locker("attackpoints"),
      start_pos = L2_72634.absolute_center(L4_72661),
      count = A0_72657.amount,
      cmd = L1_72658
    }, L2_72659:get_locker("attackpoints")
    L5_72662(L10_72667, {
      locker = L2_72659:get_locker("attackpoints"),
      start_pos = L2_72634.absolute_center(L4_72661),
      count = A0_72657.amount,
      cmd = L1_72658
    })
    L5_72662 = ui_event_sound
    L10_72667 = "tap_gui"
    L5_72662(L10_72667)
  end
end

function L8_72640.setup_view_ad_bnt(A0_72668)
  local L1_72669 = A0_72668.root.findWidget, A0_72668.root, "ad_view_ad"
  L1_72669 = L1_72669(A0_72668.root, "ad_view_ad")
  local L2_72670 = L6_72638.instance.video_ad.is_available, L6_72638.instance.video_ad, L9_72641
  L2_72670 = L2_72670(L6_72638.instance.video_ad, L9_72641)
  if L2_72670 then
    if not A0_72668._video_ad_showed then
      A0_72668._video_ad_showed = true
      local L3_72671 = application.stat.send_event, application.stat, "open_window"
      L3_72671(application.stat, "open_window", {mechanics = "video_adv", k1 = L9_72641})
    end
    L1_72669.visible = true
    L3_72671 = L4_72636.video_ad
    L3_72671 = L3_72671.by_mechanics
    L3_72671 = L3_72671[L9_72641]
    local L4_72672 = TRSTR.icon_camera, " +"
    local L5_72673 = " +", L3_72671.reward_amount
    local L6_72674 = L3_72671.reward_amount, " "
    local L7_72675 = " ", TRSTR
    local L4_72672, L8_72676 = L4_72672 .. L5_72673 .. L6_72674 .. L7_72675 .. TRSTR.icon_attackpoints, TRSTR.icon_attackpoints
    repeat
      L1_72669.caption = L4_72672
      do break end -- pseudo-goto
      L1_72669.visible = false
    until true
  end
end

function L8_72640.on_ad_view_ad_MouseButtonClick(A0_72677, A1_72678)
  local L6_72683 = application.stat.send_event
  L6_72683(application.stat, "option_click", {mechanics = "video_adv", k1 = L9_72641})
  L6_72683 = L6_72638.instance
  L6_72683 = L6_72683.video_ad
  L6_72683 = L6_72683.show_ad
  local L3_72680 = L6_72683, L9_72641
  local L4_72681 = L9_72641, {}
  L6_72683(L3_72680, L4_72681, {})
  local L5_72682 = {}
end

function L8_72640.process_events(A0_72684, A1_72685)
  local L2_72686 = L8_72640.baseclass.process_events, A0_72684
  L2_72686(A0_72684, A1_72685)
  L2_72686 = A1_72685.video_ad_attackpoints_reward
  if L2_72686 then
    L2_72686 = A1_72685.video_ad_attackpoints_reward
    local L3_72687, L4_72688 = A0_72684.accept_video_ad_reward, A0_72684, L2_72686.cmd
    local L5_72689 = L2_72686.cmd, L2_72686.drop
    L3_72687(L4_72688, L5_72689, L2_72686.drop)
    local L6_72690 = L2_72686.drop
  end
end

function L8_72640.accept_video_ad_reward(A0_72691, A1_72692, A2_72693)
  local L3_72694
  if A2_72693 then
    L3_72694 = 0
    if A1_72692.rewards and A1_72692.rewards[1] then
      L3_72694 = A1_72692.rewards[1].amount or 0
    end
    local L4_72695 = A0_72691.root.findWidget, A0_72691.root, "ad_view_ad"
    L4_72695 = L4_72695(A0_72691.root, "ad_view_ad")
    local L5_72696 = L1_72633.current_scene.drop_resource, L1_72633.current_scene, {
      locker = A2_72693:get_locker("attackpoints"),
      start_pos = L2_72634.absolute_center(L4_72695),
      count = L3_72694,
      cmd = A1_72692
    }
    local L10_72701 = L1_72633.current_scene, {
      locker = A2_72693:get_locker("attackpoints"),
      start_pos = L2_72634.absolute_center(L4_72695),
      count = L3_72694,
      cmd = A1_72692
    }, A2_72693:get_locker("attackpoints")
    L5_72696(L10_72701, {
      locker = A2_72693:get_locker("attackpoints"),
      start_pos = L2_72634.absolute_center(L4_72695),
      count = L3_72694,
      cmd = A1_72692
    })
    L5_72696 = {}
    L5_72696.mechanics = "video_adv"
    L10_72701 = L9_72641
    L5_72696.k1 = L10_72701
    L10_72701 = L6_72638.instance
    L10_72701 = L10_72701.model
    L10_72701 = L10_72701.user
    L10_72701 = L10_72701.get_vip_level
    L10_72701 = L10_72701(L10_72701)
    L5_72696.k3 = L10_72701
    L10_72701 = L5_72637.stat_rewards
    local L7_72698 = A1_72692.rewards, L5_72696
    L10_72701(L7_72698, L5_72696)
    local L8_72699 = L5_72696
  end
end

return L8_72640
