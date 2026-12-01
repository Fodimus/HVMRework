local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.trophy_road_base"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._mechanics = "festive_event_road"
  A0_2._popup_mechanics = "festive_event"
  L3_2 = L1_1.instance
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_info
  L8_2 = L3_2
  L7_2 = L3_2.server_time
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2.def
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L6_2.reskin
  if not L7_2 then
    L7_2 = "halloween"
  end
  A0_2._reskin = L7_2
  L7_2 = "festive_event_"
  L8_2 = A0_2._reskin
  L7_2 = L7_2 .. L8_2
  A0_2.text_pref = L7_2
  L7_2 = L5_1.baseclass
  L7_2 = L7_2._init
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
  A0_2.item_size = 40
  A0_2.is_mini = nil
  A0_2.is_small = true
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.event_take_trophy_reward
  L3_2 = {}
  L4_2 = A1_2.item_id
  L3_2.reward_id = L4_2
  L3_2.road = "festive_event"
  L3_2.is_action = true
  return L2_2(L3_2)
end

L5_1.create_take_reward_command = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "reward"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_pass_image
  L3_2 = L3_2(L4_2)
  L2_2.image = L3_2
end

L5_1.load_bg = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = "icon_pass.nxi"
  L5_2 = L2_2
  L4_2 = L2_2.get_pass
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_legend_pass_donate_id
  L5_2 = L5_2(L6_2)
  if L4_2 == L5_2 then
    L3_2 = "icon_pass_legend.nxi"
  else
    L5_2 = L2_2
    L4_2 = L2_2.get_pass
    L7_2 = L1_2
    L6_2 = L1_2.server_time
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L6_2 = L2_2
    L5_2 = L2_2.get_advanced_pass_donate_id
    L5_2 = L5_2(L6_2)
    if L4_2 == L5_2 then
      L3_2 = "icon_pass_advanced.nxi"
    end
  end
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/festive_event/"
  L7_2 = A0_2._reskin
  L8_2 = "/"
  L9_2 = L3_2
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  return L4_2(L5_2, L6_2)
end

L5_1.get_pass_image = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pass_image
  return L1_2(L2_2)
end

L5_1.get_pass_badge_image = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L3_1.festive_event_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L5_1.get_common_pass = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  return L1_2
end

L5_1.get_trophy_road_model = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.festive_event
  return L1_2
end

L5_1.get_model = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_road_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.has_avail_trophy_reward
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L5_1.need_notification = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_trophy_road
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_road_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_progress_for_next_reward
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "scores_icon"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_scores_icon
    L5_2 = L5_2(L6_2)
    L4_2.image = L5_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "title"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = L5_2.textSize
    L7_2 = L7_2.width
    L8_2 = L5_2.width
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = {}
    L8_2 = L6_2
    L9_2 = L4_2.top
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = 0 < L3_2
    L4_2.visible = L7_2
  end
end

L5_1.update_trophy_road = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/festive_event/"
  L4_2 = A0_2._reskin
  L5_2 = "/scores.nxi"
  L3_2 = L3_2 .. L4_2 .. L5_2
  return L1_2(L2_2, L3_2)
end

L5_1.get_scores_icon = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  return L1_2(L2_2, L3_2)
end

L5_1.get_progress_widget = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "pass_bnt"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.festive_event
  L7_2 = L5_2
  L6_2 = L5_2.has_all_passes
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.changeWidgetSkin
    L8_2 = "nx_common_green_button"
    L6_2(L7_2, L8_2)
    L6_2 = TRSTR
    L6_2 = L6_2["collection.rewards"]
    L4_2.caption = L6_2
  else
    L7_2 = L5_2
    L6_2 = L5_2.has_pass
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.changeWidgetSkin
      L8_2 = "nx_common_gold_button"
      L6_2(L7_2, L8_2)
      L6_2 = TRSTR
      L6_2 = L6_2["subscribe.upgrade"]
      L4_2.caption = L6_2
    else
      L7_2 = L4_2
      L6_2 = L4_2.changeWidgetSkin
      L8_2 = "nx_common_gold_button"
      L6_2(L7_2, L8_2)
      L6_2 = TRSTR
      L6_2 = L6_2.ACTIVATE
      L4_2.caption = L6_2
    end
  end
end

L5_1.update_pass_button = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = #A2_2
  L5_2 = A1_2 / L5_2
  return L4_2(L5_2)
end

L5_1.get_rewards_step = L6_1
return L5_1
