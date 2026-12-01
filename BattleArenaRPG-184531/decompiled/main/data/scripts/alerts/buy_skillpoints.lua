local L0_73615, L8_73623 = require, "utils.common"
L0_73615 = L0_73615(L8_73623)
L8_73623 = require
local L8_73623, L2_73617 = L8_73623("client.context"), "client.context"
L2_73617 = require
local L2_73617, L3_73618 = L2_73617("model.defs"), "model.defs"
L3_73618 = require
local L3_73618, L4_73619 = L3_73618("model.commands"), "model.commands"
L4_73619 = require
local L4_73619, L5_73620 = L4_73619("model.constants"), "model.constants"
L5_73620 = require
L5_73620 = L5_73620("alerts.buy_points_modal_base")
local L6_73621 = L0_73615.class, L5_73620
local L6_73621, L7_73622 = L6_73621(L5_73620), L5_73620
L6_73621.name = "buy_skillpoints"
L6_73621.parent_visible = true
L7_73622 = "skillpoints"

function L6_73621._init(A0_73624, A1_73625)
  local L3_73626 = L6_73621.baseclass._init, A0_73624, A1_73625
  L3_73626(A0_73624, A1_73625)
  local L4_73627 = A0_73624
  A0_73624.point_name = "skillpoints"
end

function L6_73621.on_show(A0_73628)
  L6_73621.baseclass.on_show(A0_73628)
  local L2_73629 = L6_73621.baseclass.on_show
end

function L6_73621.get_action_info(A0_73630, A1_73631)
  local L2_73632
  L2_73632 = L1_73616.instance
  local L3_73633, L4_73634 = L2_73632.model.user.get_skillpoints_info, L2_73632.model.user, A1_73631
  local L3_73633, L5_73635 = L3_73633(L4_73634, A1_73631), A1_73631
  A0_73630.info = L3_73633
  L3_73633 = L4_73619.skill_points_purchase_count
  A0_73630.amount = L3_73633
end

function L6_73621.get_resets(A0_73636, A1_73637)
  return A1_73637.buy_skillpoints_cd_reset
end

function L6_73621.add_points(A0_73638)
  local L1_73639 = L3_73618.reset_cooldown, {category = "improve", type = "skill"}
  L1_73639 = L1_73639({category = "improve", type = "skill"})
  if L1_73616.instance:execute(L1_73639) then
    A0_73638.accepted = true
    local L2_73640 = application.stat.spent, application.stat, {
      currency = "gems",
      amount = A0_73638.info.cost,
      mechanics = "purchase_skillpoints",
      value = L1_73616.instance.model.user.resources.gems
    }
    local L5_73643 = application.stat
    L2_73640(L5_73643, {
      currency = "gems",
      amount = A0_73638.info.cost,
      mechanics = "purchase_skillpoints",
      value = L1_73616.instance.model.user.resources.gems
    })
    L2_73640 = ui_event_sound
    L5_73643 = "tap_gui"
    L2_73640(L5_73643)
  end
end

function L6_73621.setup_view_ad_bnt(A0_73644)
  local L1_73645 = A0_73644.root.findWidget, A0_73644.root, "ad_view_ad"
  L1_73645 = L1_73645(A0_73644.root, "ad_view_ad")
  local L2_73646 = L1_73616.instance.video_ad.is_available, L1_73616.instance.video_ad, L7_73622
  L2_73646 = L2_73646(L1_73616.instance.video_ad, L7_73622)
  if L2_73646 then
    if not A0_73644._video_ad_showed then
      A0_73644._video_ad_showed = true
      local L3_73647 = application.stat.send_event, application.stat, "open_window"
      L3_73647(application.stat, "open_window", {mechanics = "video_adv", k1 = L7_73622})
    end
    L1_73645.visible = true
    L3_73647 = L2_73617.video_ad
    L3_73647 = L3_73647.by_mechanics
    L3_73647 = L3_73647[L7_73622]
    local L4_73648 = TRSTR.icon_camera, " +"
    local L5_73649 = " +", L3_73647.reward_amount
    local L6_73650 = L3_73647.reward_amount, " "
    local L7_73651 = " ", TRSTR
    local L4_73648, L8_73652 = L4_73648 .. L5_73649 .. L6_73650 .. L7_73651 .. TRSTR.icon_arrow_up_orange, TRSTR.icon_arrow_up_orange
    repeat
      L1_73645.caption = L4_73648
      do break end -- pseudo-goto
      L1_73645.visible = false
    until true
  end
end

function L6_73621.on_ad_view_ad_MouseButtonClick(A0_73653, A1_73654)
  local L6_73659 = application.stat.send_event
  L6_73659(application.stat, "option_click", {mechanics = "video_adv", k1 = L7_73622})
  L6_73659 = L1_73616.instance
  L6_73659 = L6_73659.video_ad
  L6_73659 = L6_73659.show_ad
  local L3_73656 = L6_73659, L7_73622
  local L4_73657 = L7_73622, {}
  L6_73659(L3_73656, L4_73657, {})
  local L5_73658 = {}
end

return L6_73621
