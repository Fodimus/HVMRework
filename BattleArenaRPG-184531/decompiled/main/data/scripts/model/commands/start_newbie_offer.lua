local L0_137809 = require, "utils.common"
local L0_137809, L1_137810 = L0_137809("utils.common"), "utils.common"
L1_137810 = require
local L1_137810, L2_137811 = L1_137810("model.commands.base"), "model.commands.base"
L2_137811 = require
L2_137811 = L2_137811("model.defs")
local L3_137812 = L0_137809.class, L1_137810
local L3_137812, L4_137813 = L3_137812(L1_137810), L1_137810
L4_137813 = {}
L3_137812.arguments_def = L4_137813

function L4_137813(A0_137814, A1_137815)
  local L3_137816 = L3_137812.baseclass._init, A0_137814, "start_newbie_offer"
  local L4_137817 = A0_137814, "start_newbie_offer", A1_137815
  L3_137816(L4_137817, "start_newbie_offer", A1_137815)
  local L5_137818 = "start_newbie_offer"
end

L3_137812._init = L4_137813

function L4_137813(A0_137819, A1_137820)
  if A1_137820.ds.user.tutorial.intro < 100 then
    A0_137819.throw("tutorial not completed")
  end
  if A1_137820.ds.actions.newbie_offer.started_at and A1_137820.ds.actions.newbie_offer.started_at > 0 then
    A0_137819.throw("already started")
  end
  if A1_137820.ds.user.team.level > L2_137811.settings.newbie_offer_max_level then
    A0_137819.throw("too high level")
  end
  local L2_137821, L3_137822 = A1_137820.ds.actions.newbie_offer.start, A1_137820.ds.actions.newbie_offer, A1_137820.exec_time
  L2_137821(L3_137822, A1_137820.exec_time)
  local L4_137823 = A1_137820.exec_time
end

L3_137812.execute_impl = L4_137813
return L3_137812
