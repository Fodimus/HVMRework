local L0_137557 = require, "utils.common"
local L0_137557, L1_137558 = L0_137557("utils.common"), "utils.common"
L1_137558 = require
local L1_137558, L2_137559 = L1_137558("model.commands.base"), "model.commands.base"
L2_137559 = require
L2_137559 = L2_137559("model.defs")
local L3_137560 = L0_137557.class, L1_137558
local L3_137560, L4_137561 = L3_137560(L1_137558), L1_137558
L4_137561 = {}
L3_137560.arguments_def = L4_137561

function L4_137561(A0_137562, A1_137563)
  local L3_137564 = L3_137560.baseclass._init, A0_137562, "start_first_donate_bonus_action"
  local L4_137565 = A0_137562, "start_first_donate_bonus_action", A1_137563
  L3_137564(L4_137565, "start_first_donate_bonus_action", A1_137563)
  local L5_137566 = "start_first_donate_bonus_action"
end

L3_137560._init = L4_137561

function L4_137561(A0_137567, A1_137568)
  if L2_137559.action_settings.beginner_booster_available then
    A0_137567.throw("not started by ab")
  end
  if A1_137568.ds.user.tutorial.intro < 100 then
    local L2_137569 = A0_137567.throw, "tutorial not completed"
    L2_137569("tutorial not completed")
  end
  L2_137569 = A1_137568.ds
  L2_137569 = L2_137569.actions
  L2_137569 = L2_137569.first_donate_bonus
  if L2_137569.started_at > 0 then
    A0_137567.throw("already started")
  end
  local L3_137570 = L2_137569:get_def()
  if A1_137568.ds.user.team.level < L3_137570.level then
    A0_137567.throw("too low level")
  end
  if A1_137568.ds.user.team.level > L2_137559.action_settings.first_donate_bonus_max_level then
    A0_137567.throw("too high level")
  end
  local L7_137574 = L2_137569:check_associated_action(A1_137568, A1_137568.exec_time)
  if not L7_137574 then
    L7_137574 = A0_137567.throw
    L7_137574("associated_action active")
  end
  L7_137574 = L2_137569.has_last_donate
  L7_137574 = L7_137574(L2_137569, A1_137568)
  if L7_137574 then
    L7_137574 = A0_137567.throw
    L7_137574("already donated")
  end
  L7_137574 = L2_137569.start
  local L5_137572 = L2_137569, A1_137568.exec_time
  L7_137574(L5_137572, A1_137568.exec_time)
  local L6_137573 = A1_137568.exec_time
end

L3_137560.execute_impl = L4_137561
return L3_137560
