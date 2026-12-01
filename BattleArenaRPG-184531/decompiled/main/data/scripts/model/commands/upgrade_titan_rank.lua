local L0_140131, L6_140137 = require, "utils.common"
L0_140131 = L0_140131(L6_140137)
L6_140137 = require
local L6_140137, L2_140133 = L6_140137("model.commands.base"), "model.commands.base"
L2_140133 = require
local L2_140133, L3_140134 = L2_140133("model.titan"), "model.titan"
L3_140134 = require
L3_140134 = L3_140134("model.constants")
local L4_140135 = L0_140131.class, L6_140137
local L4_140135, L5_140136 = L4_140135(L6_140137), L6_140137
L5_140136 = {}
L5_140136.unit_id = {type = "number"}
L4_140135.arguments_def = L5_140136

function L5_140136(A0_140138, A1_140139)
  local L3_140140 = L4_140135.baseclass._init, A0_140138, "upgrade_titan_rank"
  local L4_140141 = A0_140138, "upgrade_titan_rank", A1_140139
  L3_140140(L4_140141, "upgrade_titan_rank", A1_140139)
  local L5_140142 = "upgrade_titan_rank"
end

L4_140135._init = L5_140136

function L5_140136(A0_140143, A1_140144)
  local L2_140145
  L2_140145 = A0_140143.args
  local L2_140145, L3_140146 = L2_140145.unit_id, nil
  L3_140146 = L2_140133.check_exist
  L3_140146(A1_140144, L2_140145)
  L3_140146 = A1_140144.ds
  L3_140146 = L3_140146.titans
  L3_140146 = L3_140146[L2_140145]
  if L3_140146.rank >= L3_140134.max_titan_rank then
    A0_140143.throw("titan has max rank")
  end
  local L4_140147 = L3_140146:all_slots_upgraded()
  if not L4_140147 then
    A0_140143.throw("titan has not ready equipment slot")
  end
  local L5_140148 = require("utils.unit_utils").get_team_power, {
    L3_140146:dump()
  }
  L5_140148 = L5_140148({
    L3_140146:dump()
  })
  L3_140146:update_rank(A1_140144)
  local L6_140149 = require("utils.unit_utils").get_team_power, {
    L3_140146:dump()
  }
  L6_140149 = L6_140149({
    L3_140146:dump()
  })
  local L7_140150, L8_140151 = A1_140144.ds.user.update_team_power, A1_140144.ds.user, L6_140149 - L5_140148
  L7_140150(L8_140151, L6_140149 - L5_140148)
  local L9_140152 = L6_140149 - L5_140148
end

L4_140135.execute_impl = L5_140136
return L4_140135
