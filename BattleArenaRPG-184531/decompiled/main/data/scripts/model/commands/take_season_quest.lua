local L0_138691 = require, "utils.common"
local L0_138691, L1_138692 = L0_138691("utils.common"), "utils.common"
L1_138692 = require
local L1_138692, L2_138693 = L1_138692("model.commands.base"), "model.commands.base"
L2_138693 = require
local L2_138693, L3_138694 = L2_138693("model.defs"), "model.defs"
L3_138694 = require
L3_138694 = L3_138694("model.constants")
local L4_138695 = L0_138691.class, L1_138692
local L4_138695, L5_138696 = L4_138695(L1_138692), L1_138692
L5_138696 = {}
L5_138696.id = "number"
L4_138695.arguments_def = L5_138696

function L5_138696(A0_138697, A1_138698)
  local L3_138699 = L4_138695.baseclass._init, A0_138697, "take_season_quest"
  local L4_138700 = A0_138697, "take_season_quest", A1_138698
  L3_138699(L4_138700, "take_season_quest", A1_138698)
  local L5_138701 = "take_season_quest"
end

L4_138695._init = L5_138696

function L5_138696(A0_138702, A1_138703)
  local L2_138704, L3_138705
  L2_138704 = A1_138703.ds
  L2_138704 = L2_138704.season_static_quests
  L3_138705 = A0_138702.args
  L3_138705 = L3_138705.id
  L2_138704 = L2_138704[L3_138705]
  return L2_138704
end

L4_138695.get_linked_quest = L5_138696

function L5_138696(A0_138706, A1_138707)
  local L2_138708 = A0_138706.get_linked_quest, A0_138706, A1_138707
  L2_138708 = L2_138708(A0_138706, A1_138707)
  if L2_138708.state ~= L3_138694.quest_state.complete then
    local L3_138709 = A0_138706.throw, "quest must be completed"
    L3_138709("quest must be completed")
    local L4_138710 = "quest must be completed"
  end
  L3_138709 = L3_138694.quest_state
  L3_138709 = L3_138709.taken
  L2_138708.state = L3_138709
  L3_138709 = A1_138707.ds
  L3_138709 = L3_138709.season_battle
  L4_138710 = L3_138709
  L3_138709 = L3_138709.add_progress
  local L5_138711, L6_138712 = L2_138708:get_reward_amount()
  L3_138709(L4_138710, L5_138711, L6_138712)
end

L4_138695.execute_impl = L5_138696
return L4_138695
