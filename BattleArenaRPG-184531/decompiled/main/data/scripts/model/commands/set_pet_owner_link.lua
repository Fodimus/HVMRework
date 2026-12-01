local L0_136162, L6_136168 = require, "utils.common"
L0_136162 = L0_136162(L6_136168)
L6_136168 = require
local L6_136168, L2_136164 = L6_136168("model.commands.base"), "model.commands.base"
L2_136164 = require
local L2_136164, L3_136165 = L2_136164("model.pet"), "model.pet"
L3_136165 = require
L3_136165 = L3_136165("model.hero")
local L4_136166 = L0_136162.class, L6_136168
local L4_136166, L5_136167 = L4_136166(L6_136168), L6_136168
L5_136167 = {}
L5_136167.pet_id = {type = "number"}
L5_136167.hero_id = {type = "number", optional = true}
L4_136166.arguments_def = L5_136167

function L5_136167(A0_136169, A1_136170)
  local L3_136171 = L4_136166.baseclass._init, A0_136169, "set_pet_owner_link"
  local L4_136172 = A0_136169, "set_pet_owner_link", A1_136170
  L3_136171(L4_136172, "set_pet_owner_link", A1_136170)
  local L5_136173 = "set_pet_owner_link"
end

L4_136166._init = L5_136167

function L5_136167(A0_136174, A1_136175)
  local L2_136176
  L2_136176 = A0_136174.args
  local L2_136176, L3_136177 = L2_136176.pet_id, nil
  L3_136177 = L2_136164.check_pet_exist
  L3_136177(A1_136175, L2_136176)
  L3_136177 = A1_136175.ds
  L3_136177 = L3_136177.pets
  L3_136177 = L3_136177[L2_136176]
  if not L3_136177:have_connection_skill() then
    local L4_136178 = A0_136174.throw, "connection skill locked"
    L4_136178("connection skill locked")
  end
  L4_136178 = A0_136174.args
  L4_136178 = L4_136178.hero_id
  if L4_136178 then
    L3_136165.check_hero_exist(A1_136175, L4_136178)
  end
  local L5_136179 = L3_136177:get_owner()
  if L5_136179 then
    L3_136177:remove_owner()
    A0_136174.remove_owner = L5_136179
  end
  local L6_136180, L7_136181 = L3_136177.set_owner, L3_136177, L4_136178
  L6_136180(L7_136181, L4_136178)
  local L8_136182 = L4_136178
  A0_136174.set_owner = L4_136178
  A0_136174.pet_owner = L2_136176
end

L4_136166.execute_impl = L5_136167
return L4_136166
