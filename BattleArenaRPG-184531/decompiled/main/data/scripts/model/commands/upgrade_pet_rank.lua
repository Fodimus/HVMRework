local L0_140083, L6_140089 = require, "utils.common"
L0_140083 = L0_140083(L6_140089)
L6_140089 = require
local L6_140089, L2_140085 = L6_140089("model.commands.base"), "model.commands.base"
L2_140085 = require
local L2_140085, L3_140086 = L2_140085("model.pet"), "model.pet"
L3_140086 = require
L3_140086 = L3_140086("model.constants")
local L4_140087 = L0_140083.class, L6_140089
local L4_140087, L5_140088 = L4_140087(L6_140089), L6_140089
L5_140088 = {}
L5_140088.pet_id = {type = "number"}
L4_140087.arguments_def = L5_140088

function L5_140088(A0_140090, A1_140091)
  local L3_140092 = L4_140087.baseclass._init, A0_140090, "upgrade_pet_rank"
  local L4_140093 = A0_140090, "upgrade_pet_rank", A1_140091
  L3_140092(L4_140093, "upgrade_pet_rank", A1_140091)
  local L5_140094 = "upgrade_pet_rank"
end

L4_140087._init = L5_140088

function L5_140088(A0_140095, A1_140096)
  local L2_140097
  L2_140097 = A0_140095.args
  local L2_140097, L3_140098 = L2_140097.pet_id, nil
  L3_140098 = L2_140085.check_pet_exist
  L3_140098(A1_140096, L2_140097)
  L3_140098 = A1_140096.ds
  L3_140098 = L3_140098.pets
  L3_140098 = L3_140098[L2_140097]
  if L3_140098.rank >= L3_140086.max_pet_rank then
    A0_140095.throw("pet has max rank")
  end
  local L4_140099 = L3_140098:all_slots_upgraded()
  if not L4_140099 then
    A0_140095.throw("pet has empty equipment slot")
  end
  local L5_140100 = require("utils.unit_utils").get_team_power, {
    L3_140098:dump()
  }
  L5_140100 = L5_140100({
    L3_140098:dump()
  })
  L3_140098:update_rank(A1_140096)
  local L6_140101 = require("utils.unit_utils").get_team_power, {
    L3_140098:dump()
  }
  L6_140101 = L6_140101({
    L3_140098:dump()
  })
  local L7_140102, L8_140103 = A1_140096.ds.user.update_team_power, A1_140096.ds.user, L6_140101 - L5_140100
  L7_140102(L8_140103, L6_140101 - L5_140100)
  local L9_140104 = L6_140101 - L5_140100
end

L4_140087.execute_impl = L5_140088
return L4_140087
