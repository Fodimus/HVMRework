local L0_128202, L4_128206 = require, "utils.common"
L0_128202 = L0_128202(L4_128206)
L4_128206 = require
L4_128206 = L4_128206("model.commands.base")
local L2_128204 = L0_128202.class, L4_128206
local L2_128204, L3_128205 = L2_128204(L4_128206), L4_128206
L3_128205 = {}
L3_128205.bastion_id = {type = "number"}
L3_128205.season_id = {type = "number"}
L3_128205.hack = {type = "string", optional = true}
L2_128204.arguments_def = L3_128205

function L3_128205(A0_128207, A1_128208)
  local L3_128209 = L2_128204.baseclass._init, A0_128207, "bastion_joined"
  local L4_128210 = A0_128207, "bastion_joined", A1_128208
  L3_128209(L4_128210, "bastion_joined", A1_128208)
  local L5_128211 = "bastion_joined"
end

L2_128204._init = L3_128205

function L3_128205(A0_128212, A1_128213)
  if not A1_128213.ds.bastion:is_unlocked() then
    log.info("bastion is locked")
    return
  end
  if not A1_128213.ds.bastion:get_type_def() then
    local L2_128214 = log.info, "bastion join request is not exist"
    L2_128214("bastion join request is not exist")
    return
  end
  L2_128214 = nil
  if A0_128212.args.hack then
    L2_128214 = "join_" .. A0_128212.args.bastion_id
    if not A1_128213.ds.bastion:check_hack(L2_128214) then
      A0_128212.throw("bastion wrong id, used")
    end
  end
  if A1_128213.ds.bastion:get_season_id() == A0_128212.args.season_id then
    A1_128213.ds.bastion.last.id = A0_128212.args.bastion_id
    A1_128213:emmit_event({
      name = "bastion_joined"
    })
    local L3_128215, L4_128216 = A1_128213.ds.bastion.add_hack, A1_128213.ds.bastion, L2_128214
    L3_128215(L4_128216, L2_128214)
    local L5_128217 = L2_128214
  end
end

L2_128204.execute_impl = L3_128205
return L2_128204
