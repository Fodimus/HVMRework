local L0_128408, L4_128412 = require, "utils.common"
L0_128408 = L0_128408(L4_128412)
L4_128412 = require
L4_128412 = L4_128412("model.commands.base")
local L2_128410 = L0_128408.class, L4_128412
local L2_128410, L3_128411 = L2_128410(L4_128412), L4_128412
L3_128411 = {}
L3_128411.place = {type = "number"}
L3_128411.bastion_id = {type = "number"}
L3_128411.hack = {type = "string", optional = true}
L2_128410.arguments_def = L3_128411

function L3_128411(A0_128413, A1_128414)
  local L3_128415 = L2_128410.baseclass._init, A0_128413, "bastion_set_result"
  local L4_128416 = A0_128413, "bastion_set_result", A1_128414
  L3_128415(L4_128416, "bastion_set_result", A1_128414)
  local L5_128417 = "bastion_set_result"
end

L2_128410._init = L3_128411

function L3_128411(A0_128418, A1_128419)
  local L2_128420
  L2_128420 = A1_128419.ds
  L2_128420 = L2_128420.bastion
  local L3_128421 = L2_128420:get_type_def()
  if not L3_128421 then
    log.info("[bastion_set_result] bastion not active")
    return
  end
  if not L2_128420:get_id() or L2_128420:get_id() ~= A0_128418.args.bastion_id then
    local L4_128422 = log.info, "[bastion_set_result] invalid bastion id"
    L4_128422("[bastion_set_result] invalid bastion id")
    return
  end
  L4_128422 = nil
  if A0_128418.args.hack then
    L4_128422 = "result_" .. A0_128418.args.bastion_id
    if not A1_128419.ds.bastion:check_hack(L4_128422) then
      A0_128418.throw("bastion wrong id, used")
    end
  end
  L2_128420:set_result(A0_128418.args.place)
  A1_128419:emmit_event({
    name = "bastion_set_result"
  })
  local L5_128423, L6_128424 = A1_128419.ds.bastion.add_hack, A1_128419.ds.bastion, L4_128422
  L5_128423(L6_128424, L4_128422)
  local L7_128425 = L4_128422
end

L2_128410.execute_impl = L3_128411
return L2_128410
