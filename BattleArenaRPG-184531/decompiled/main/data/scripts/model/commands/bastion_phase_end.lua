local L0_128218, L4_128222 = require, "utils.common"
L0_128218 = L0_128218(L4_128222)
L4_128222 = require
L4_128222 = L4_128222("model.commands.base")
local L2_128220 = L0_128218.class, L4_128222
local L2_128220, L3_128221 = L2_128220(L4_128222), L4_128222
L3_128221 = {}
L3_128221.phase_num = {type = "number", optional = true}
L2_128220.arguments_def = L3_128221

function L3_128221(A0_128223, A1_128224)
  local L3_128225 = L2_128220.baseclass._init, A0_128223, "bastion_phase_end"
  local L4_128226 = A0_128223, "bastion_phase_end", A1_128224
  L3_128225(L4_128226, "bastion_phase_end", A1_128224)
  local L5_128227 = "bastion_phase_end"
end

L2_128220._init = L3_128221

function L3_128221(A0_128228, A1_128229)
  local L2_128230
  L2_128230 = A1_128229.ds
  L2_128230 = L2_128230.bastion
  if not L2_128230:get_id() then
    log.info("bastion not active now")
    return
  end
  local L3_128231, L4_128232 = A1_128229.emmit_event, A1_128229, {
    name = "bastion_phase_end",
    phase_num = A0_128228.args.phase_num
  }
  local L6_128234 = {
    name = "bastion_phase_end",
    phase_num = A0_128228.args.phase_num
  }
  L3_128231(L4_128232, L6_128234)
end

L2_128220.execute_impl = L3_128221
return L2_128220
