local L0_139776, L5_139781 = require, "utils.common"
L0_139776 = L0_139776(L5_139781)
L5_139781 = require
L5_139781 = L5_139781("model.commands.base")
local L2_139778 = L0_139776.class, L5_139781
local L2_139778, L3_139779 = L2_139778(L5_139781), L5_139781
L3_139779 = require
local L3_139779, L4_139780 = L3_139779("model.commands.set_stage_battle_result"), "model.commands.set_stage_battle_result"
L4_139780 = {}
L4_139780.line = {type = "string"}
L4_139780.stage = {type = "number"}
L2_139778.arguments_def = L4_139780

function L4_139780(A0_139782, A1_139783)
  local L3_139784 = L2_139778.baseclass._init, A0_139782, "tutorial_complete"
  local L4_139785 = A0_139782, "tutorial_complete", A1_139783
  L3_139784(L4_139785, "tutorial_complete", A1_139783)
  local L5_139786 = "tutorial_complete"
end

L2_139778._init = L4_139780

function L4_139780(A0_139787, A1_139788)
  A1_139788.ds.user.tutorial[A0_139787.args.line] = A0_139787.args.stage
  if A0_139787.args.line == "intro" and A0_139787.args.stage == 30 then
    A0_139787:emmit_quest_event("event_arsenal_chest_open")
  elseif A0_139787.args.line == "intro" and A0_139787.args.stage == 40 then
    L3_139779.emmit_win_quest_events(A0_139787, A1_139788, 1)
  elseif A0_139787.args.line == "unlock_assignments" and A0_139787.args.stage == 100 then
    A1_139788.ds.assignments:check_tutor_task()
  elseif A0_139787.args.line == "assignments" then
    A1_139788.ds.assignments:add_first_rewards(A1_139788, A0_139787)
  elseif A0_139787.args.line == "titans" then
    A1_139788.ds.titans:add_first_titans(A1_139788, A0_139787)
  end
  local L2_139789, L3_139790 = A1_139788.emmit_event, A1_139788, {
    name = "tutorial_complete",
    line = A0_139787.args.line
  }
  local L5_139792 = {
    name = "tutorial_complete",
    line = A0_139787.args.line
  }
  L2_139789(L3_139790, L5_139792)
end

L2_139778.execute_impl = L4_139780
return L2_139778
