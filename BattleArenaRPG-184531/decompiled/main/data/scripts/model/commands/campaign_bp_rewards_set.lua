local L0_128660, L4_128664 = require, "utils.common"
L0_128660 = L0_128660(L4_128664)
L4_128664 = require
L4_128664 = L4_128664("model.commands.base")
local L2_128662 = L0_128660.class, L4_128664
local L2_128662, L3_128663 = L2_128662(L4_128664), L4_128664

function L3_128663(A0_128665, A1_128666)
  local L3_128667 = L2_128662.baseclass._init, A0_128665, "campaign_bp_rewards_set"
  local L4_128668 = A0_128665, "campaign_bp_rewards_set", A1_128666
  L3_128667(L4_128668, "campaign_bp_rewards_set", A1_128666)
  local L5_128669 = "campaign_bp_rewards_set"
end

L2_128662._init = L3_128663
L3_128663 = {}
L3_128663.saved_stone_id = {type = "number"}
L2_128662.arguments_def = L3_128663

function L3_128663(A0_128670, A1_128671)
  local L2_128672, L3_128673, L4_128674
  L2_128672 = A0_128670.args
  L2_128672 = L2_128672.saved_stone_id
  L3_128673 = A1_128671.ds
  L3_128673 = L3_128673.campaign_battle_pass
  L4_128674 = A1_128671.ds
  L4_128674 = L4_128674.actions
  L4_128674 = L4_128674.campaign_bp
  if not L4_128674:is_active(A1_128671.exec_time) then
    A0_128670.throw("action not active")
  end
  local L5_128675, L6_128676 = L3_128673.set_hero_stone, L3_128673, L2_128672
  L5_128675(L6_128676, L2_128672)
  local L7_128677 = L2_128672
end

L2_128662.execute_impl = L3_128663
return L2_128662
