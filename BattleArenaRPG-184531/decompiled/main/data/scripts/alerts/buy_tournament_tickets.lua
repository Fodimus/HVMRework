local L0_74001, L10_74011 = require, "utils.common"
L0_74001 = L0_74001(L10_74011)
L10_74011 = require
local L10_74011, L2_74003 = L10_74011("ui.scene_manager"), "ui.scene_manager"
L2_74003 = require
local L2_74003, L3_74004 = L2_74003("ui.utils"), "ui.utils"
L3_74004 = require
local L3_74004, L4_74005 = L3_74004("client.utils"), "client.utils"
L4_74005 = require
local L4_74005, L5_74006 = L4_74005("model.commands"), "model.commands"
L5_74006 = require
local L5_74006, L6_74007 = L5_74006("model.defs"), "model.defs"
L6_74007 = require
local L6_74007, L7_74008 = L6_74007("client.context"), "client.context"
L7_74008 = require
L7_74008 = L7_74008("alerts.buy_points_modal_base")
local L8_74009 = L0_74001.class, L7_74008
local L8_74009, L9_74010 = L8_74009(L7_74008), L7_74008
L8_74009.name = "buy_tournament_tickets"
L8_74009.parent_visible = true
L9_74010 = "tournament_tickets"

function L8_74009._init(A0_74012, A1_74013)
  local L3_74014 = L8_74009.baseclass._init, A0_74012, A1_74013
  L3_74014(A0_74012, A1_74013)
  local L4_74015 = A0_74012
  A0_74012.point_name = "tournament_tickets"
  A0_74012.layout = "ui/alerts/buy_points_with_text.layout"
end

function L8_74009.on_show(A0_74016)
  L8_74009.baseclass.on_show(A0_74016)
  local L1_74017, L2_74018 = A0_74016.root.findWidget, A0_74016.root, "text"
  local L1_74017, L3_74019 = L1_74017(L2_74018, "text"), "text"
  L2_74018 = TRSTR
  L2_74018 = L2_74018["tournament_tickets.descr"]
  L1_74017.caption = L2_74018
end

function L8_74009.get_action_info(A0_74020, A1_74021)
  local L3_74022, L4_74023 = L6_74007.instance, L6_74007.instance.model.user.get_tournament_tickets_info, L6_74007.instance.model.user, A1_74021
  local L4_74023, L5_74024 = L4_74023(L6_74007.instance.model.user, A1_74021), L6_74007.instance.model.user
  A0_74020.info = L4_74023
  L4_74023 = A0_74020.info
  L4_74023 = L4_74023.amount
  A0_74020.amount = L4_74023
end

function L8_74009.get_resets(A0_74025, A1_74026)
  return A1_74026.buy_tournament_tickets_max
end

function L8_74009.add_points(A0_74027)
  local L1_74028 = L4_74005.reset_cooldown, {
    type = "point",
    category = "tournament_tickets"
  }
  L1_74028 = L1_74028({
    type = "point",
    category = "tournament_tickets"
  })
  local L2_74029 = L6_74007.instance.execute_drop, L6_74007.instance, L1_74028
  L2_74029 = L2_74029(L6_74007.instance, L1_74028)
  if L2_74029 then
    A0_74027.accepted = true
    application.stat:spent({
      currency = "gems",
      amount = A0_74027.info.cost,
      mechanics = "purchase_tournament_tickets",
      value = L6_74007.instance.model.user.resources.gems
    })
    application.stat:receive({
      currency = "tournament_tickets",
      amount = A0_74027.amount,
      mechanics = "purchase_tournament_tickets",
      value = L6_74007.instance.model.user.resources.tournament_tickets
    })
    local L3_74030 = A0_74027.root.findWidget, A0_74027.root, "buy_button"
    L3_74030 = L3_74030(A0_74027.root, "buy_button")
    local L4_74031 = L1_74002.current_scene.drop_resource, L1_74002.current_scene, {
      locker = L2_74029:get_locker("tournament_tickets"),
      start_pos = L2_74003.absolute_center(L3_74030),
      count = A0_74027.amount,
      cmd = L1_74028
    }
    local L9_74036 = L1_74002.current_scene, {
      locker = L2_74029:get_locker("tournament_tickets"),
      start_pos = L2_74003.absolute_center(L3_74030),
      count = A0_74027.amount,
      cmd = L1_74028
    }, L2_74029:get_locker("tournament_tickets")
    L4_74031(L9_74036, {
      locker = L2_74029:get_locker("tournament_tickets"),
      start_pos = L2_74003.absolute_center(L3_74030),
      count = A0_74027.amount,
      cmd = L1_74028
    })
    L4_74031 = ui_event_sound
    L9_74036 = "tap_gui"
    L4_74031(L9_74036)
  end
end

function L8_74009.setup_view_ad_bnt(A0_74037)
  local L1_74038 = A0_74037.root.findWidget, A0_74037.root, "ad_view_ad"
  L1_74038 = L1_74038(A0_74037.root, "ad_view_ad")
  local L2_74039 = L6_74007.instance.video_ad.is_available, L6_74007.instance.video_ad, L9_74010
  L2_74039 = L2_74039(L6_74007.instance.video_ad, L9_74010)
  if L2_74039 then
    if not A0_74037._video_ad_showed then
      A0_74037._video_ad_showed = true
      local L3_74040 = application.stat.send_event, application.stat, "open_window"
      L3_74040(application.stat, "open_window", {mechanics = "video_adv", k1 = L9_74010})
    end
    L1_74038.visible = true
    L3_74040 = L5_74006.video_ad
    L3_74040 = L3_74040.by_mechanics
    L3_74040 = L3_74040[L9_74010]
    local L4_74041 = TRSTR.icon_camera, " +"
    local L5_74042 = " +", L3_74040.reward_amount
    local L6_74043 = L3_74040.reward_amount, " "
    local L7_74044 = " ", TRSTR
    local L4_74041, L8_74045 = L4_74041 .. L5_74042 .. L6_74043 .. L7_74044 .. TRSTR.icon_tournament_tickets, TRSTR.icon_tournament_tickets
    repeat
      L1_74038.caption = L4_74041
      do break end -- pseudo-goto
      L1_74038.visible = false
    until true
  end
end

function L8_74009.on_ad_view_ad_MouseButtonClick(A0_74046, A1_74047)
  local L6_74052 = application.stat.send_event
  L6_74052(application.stat, "option_click", {mechanics = "video_adv", k1 = L9_74010})
  L6_74052 = L6_74007.instance
  L6_74052 = L6_74052.video_ad
  L6_74052 = L6_74052.show_ad
  local L3_74049 = L6_74052, L9_74010
  local L4_74050 = L9_74010, {}
  L6_74052(L3_74049, L4_74050, {})
  local L5_74051 = {}
end

function L8_74009.process_events(A0_74053, A1_74054)
  local L2_74055 = L8_74009.baseclass.process_events, A0_74053
  L2_74055(A0_74053, A1_74054)
  L2_74055 = A1_74054.video_ad_tournament_tickets_reward
  if L2_74055 then
    L2_74055 = A1_74054.video_ad_tournament_tickets_reward
    local L3_74056, L4_74057 = A0_74053.accept_video_ad_reward, A0_74053, L2_74055.cmd
    local L5_74058 = L2_74055.cmd, L2_74055.drop
    L3_74056(L4_74057, L5_74058, L2_74055.drop)
    local L6_74059 = L2_74055.drop
  end
end

function L8_74009.accept_video_ad_reward(A0_74060, A1_74061, A2_74062)
  local L3_74063
  if A2_74062 then
    L3_74063 = 0
    if A1_74061.rewards and A1_74061.rewards[1] then
      L3_74063 = A1_74061.rewards[1].amount or 0
    end
    local L4_74064 = A0_74060.root.findWidget, A0_74060.root, "ad_view_ad"
    L4_74064 = L4_74064(A0_74060.root, "ad_view_ad")
    local L5_74065 = L1_74002.current_scene.drop_resource, L1_74002.current_scene, {
      locker = A2_74062:get_locker("tournament_tickets"),
      start_pos = L2_74003.absolute_center(L4_74064),
      count = L3_74063,
      cmd = A1_74061
    }
    local L10_74070 = L1_74002.current_scene, {
      locker = A2_74062:get_locker("tournament_tickets"),
      start_pos = L2_74003.absolute_center(L4_74064),
      count = L3_74063,
      cmd = A1_74061
    }, A2_74062:get_locker("tournament_tickets")
    L5_74065(L10_74070, {
      locker = A2_74062:get_locker("tournament_tickets"),
      start_pos = L2_74003.absolute_center(L4_74064),
      count = L3_74063,
      cmd = A1_74061
    })
    L5_74065 = {}
    L5_74065.mechanics = "video_adv"
    L10_74070 = L9_74010
    L5_74065.k1 = L10_74070
    L10_74070 = L6_74007.instance
    L10_74070 = L10_74070.model
    L10_74070 = L10_74070.user
    L10_74070 = L10_74070.get_vip_level
    L10_74070 = L10_74070(L10_74070)
    L5_74065.k3 = L10_74070
    L10_74070 = L3_74004.stat_rewards
    local L7_74067 = A1_74061.rewards, L5_74065
    L10_74070(L7_74067, L5_74065)
    local L8_74068 = L5_74065
  end
end

return L8_74009
