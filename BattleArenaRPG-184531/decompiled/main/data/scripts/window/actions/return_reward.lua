local L0_218860 = require, "utils.common"
local L0_218860, L1_218861 = L0_218860("utils.common"), "utils.common"
L1_218861 = require
local L1_218861, L2_218862 = L1_218861("window.actions.hero_packs"), "window.actions.hero_packs"
L2_218862 = require
local L2_218862, L3_218863 = L2_218862("model.defs"), "model.defs"
L3_218863 = require
L3_218863 = L3_218863("client.context")
local L4_218864 = L0_218860.class, L1_218861
local L4_218864, L5_218865 = L4_218864(L1_218861), L1_218861
L4_218864.parent_visible = false
L4_218864.name = "actiob_return_reward_window"
L4_218864.bonus_mechanic_name = "return_reward_bonus"

function L5_218865(A0_218866, A1_218867)
  local L3_218868 = L4_218864.baseclass._init, A0_218866, "return_reward"
  L3_218868(A0_218866, "return_reward")
  local L4_218869 = A0_218866
  A0_218866.layout = "ui/actions/return_reward_window.layout"
end

L4_218864._init = L5_218865

function L5_218865(A0_218870)
  L4_218864.baseclass.on_show(A0_218870)
  local L1_218871 = A0_218870.root.findWidget, A0_218870.root, "x_label"
  L1_218871 = L1_218871(A0_218870.root, "x_label")
  local L2_218872 = "x"
  local L4_218874 = A0_218870:get_benefit()
  L2_218872 = L2_218872 .. L4_218874
  L1_218871.caption = L2_218872
end

L4_218864.on_show = L5_218865

function L5_218865(A0_218875)
  local L1_218876
  L1_218876 = L2_218862.action_settings
  L1_218876 = L1_218876.action_return_reward_x_value
  return L1_218876
end

L4_218864.get_benefit = L5_218865

function L5_218865(A0_218877, A1_218878)
  local L2_218879 = L0_218860.format, TRSTR
  local L3_218880 = TRSTR["artifact_action_hero_packs.bonus_reward_desc"], A1_218878.text_args
  do return L2_218879(L3_218880, A1_218878.text_args) end
  local L4_218881 = A1_218878.text_args
end

L4_218864.format_bonus_rewards_desc = L5_218865

function L5_218865(A0_218882)
  local L1_218883, L2_218884 = L3_218863.instance.model.user:get_vip_level_settings(), L3_218863.instance.model.user
  L2_218884 = {
    "window_show"
  }
  L2_218884.k1 = "gems_purchase"
  L2_218884.k2 = A0_218882.action_name
  L2_218884.type = L1_218883.level
  L2_218884.item = A0_218882.hero_def and A0_218882.hero_def.id
  local L3_218885, L4_218886 = application.stat.send_event, application.stat, "window"
  local L5_218887 = "window", L2_218884
  L3_218885(L4_218886, L5_218887, L2_218884)
  local L6_218888 = L2_218884
end

L4_218864.send_open_stat = L5_218865
return L4_218864
