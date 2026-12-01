local L0_138262, L3_138265 = require, "model.defs"
L0_138262 = L0_138262(L3_138265)
L3_138265 = require
local L3_138265, L2_138264 = L3_138265("utils.common"), "utils.common"
L2_138264 = L3_138265.class
local L4_138266 = require("model.commands.base")
L2_138264 = L2_138264(L4_138266, require("model.commands.base"))
L4_138266 = {}
L4_138266.action = {type = "string", optional = true}
L4_138266.model = {type = "string", optional = true}
L2_138264.arguments_def = L4_138266

function L4_138266(A0_138267, A1_138268)
  local L3_138269 = L2_138264.baseclass._init, A0_138267, "take_action_endless_bank"
  local L4_138270 = A0_138267, "take_action_endless_bank", A1_138268
  L3_138269(L4_138270, "take_action_endless_bank", A1_138268)
  local L5_138271 = "take_action_endless_bank"
end

L2_138264._init = L4_138266
L4_138266 = {}
L4_138266.titans_pve_road = "titan_road"
L4_138266.titans_arena = "titan_arena"

function L2_138264.execute_impl(A0_138272, A1_138273)
  local L4_138276 = A0_138272.args.model
  if not L4_138276 then
    L4_138276 = A0_138272.args
    L4_138276 = L4_138276.action
    if not L4_138276 then
      L4_138276 = A0_138272.throw
      L4_138276("wrong arguments")
      local L3_138275 = "wrong arguments"
    end
  end
  L4_138276 = nil
  L3_138275 = nil
  if A0_138272.args.model then
    L4_138276 = A1_138273.ds[A0_138272.args.model]
    L3_138275 = L3_138265[A0_138272.args.model] or A0_138272.args.model
  elseif A0_138272.args.action then
    L4_138276 = A1_138273.ds.actions[A0_138272.args.action]
    L3_138275 = A0_138272.args.action
  end
  if L3_138275 and L4_138276 and L0_138262.endless_bank_rewards.by_action_name[L3_138275] then
    local L5_138277, L6_138278 = L0_138262.endless_bank_rewards.by_action_name[L3_138275], L4_138276.take_endless_bank_reward, L4_138276, A1_138273
    local L7_138279 = L4_138276, A1_138273, A0_138272
    local L8_138280 = A1_138273, A0_138272, L5_138277
    L6_138278(L7_138279, L8_138280, A0_138272, L5_138277)
    local L9_138281 = A0_138272
  end
end

return L2_138264
