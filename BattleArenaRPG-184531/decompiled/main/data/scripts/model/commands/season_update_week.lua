local L0_134573 = require, "utils.common"
local L0_134573, L1_134574 = L0_134573("utils.common"), "utils.common"
L1_134574 = require
local L1_134574, L2_134575 = L1_134574("model.commands.base"), "model.commands.base"
L2_134575 = require
local L2_134575, L3_134576 = L2_134575("model.constants"), "model.constants"
L3_134576 = require
local L3_134576, L4_134577 = L3_134576("model.defs"), "model.defs"
L4_134577 = require
L4_134577 = L4_134577("model.season_battle.season_battle")
local L5_134578 = L0_134573.class, L1_134574
local L5_134578, L6_134579 = L5_134578(L1_134574), L1_134574
L6_134579 = {}
L5_134578.arguments_def = L6_134579

function L6_134579(A0_134580, A1_134581)
  local L3_134582 = L5_134578.baseclass._init, A0_134580, "season_update_week"
  local L4_134583 = A0_134580, "season_update_week", A1_134581
  L3_134582(L4_134583, "season_update_week", A1_134581)
  local L5_134584 = "season_update_week"
end

L5_134578._init = L6_134579

function L6_134579(A0_134585, A1_134586)
  local L2_134587, L3_134588 = A1_134586.ds.season_battle.update_week, A1_134586.ds.season_battle, A1_134586.exec_time
  L2_134587, L3_134588 = L2_134587(L3_134588, A1_134586.exec_time)
  if not L2_134587 then
    local L4_134589 = A0_134585.throw, "failed update week"
    local L5_134590 = "failed update week", {reason = L3_134588}
    L4_134589(L5_134590, {reason = L3_134588})
    local L6_134591 = {reason = L3_134588}
  end
end

L5_134578.execute_impl = L6_134579
return L5_134578
