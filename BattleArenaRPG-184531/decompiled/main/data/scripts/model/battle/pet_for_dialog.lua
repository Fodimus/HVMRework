local L0_123073 = require, "utils.common"
local L0_123073, L1_123074 = L0_123073("utils.common"), "utils.common"
L1_123074 = require
L1_123074 = L1_123074("model.battle.pet_unit")
local L2_123075 = L0_123073.class, L1_123074
local L2_123075, L3_123076 = L2_123075(L1_123074), L1_123074

function L3_123076(A0_123077, A1_123078, A2_123079)
  local L3_123080, L4_123081, L5_123082
  L3_123080 = L2_123075.baseclass
  local L3_123080, L6_123083 = L3_123080._init, nil
  L4_123081 = A0_123077
  L5_123082 = A1_123078
  L6_123083 = L0_123073.merge
  local L7_123084 = A2_123079 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_123083, L7_123084, L8_123085 = L6_123083(L7_123084, {estimate_rank = false, estimate_skill = false})
  L3_123080(L4_123081, L5_123082, L6_123083, L7_123084, L8_123085)
end

L2_123075._init = L3_123076

function L3_123076(A0_123086, A1_123087, A2_123088)
  if A0_123086.battle:attack_is_blocked() then
    return
  end
  local L3_123089 = L2_123075.baseclass.update_skills, A0_123086
  local L4_123090 = A0_123086, A1_123087
  local L5_123091 = A1_123087, A2_123088
  L3_123089(L4_123090, L5_123091, A2_123088)
  local L6_123092 = A2_123088
end

L2_123075.update_skills = L3_123076

function L3_123076(A0_123093, A1_123094)
  if A0_123093.battle:attack_is_blocked() then
    return nil
  end
  local L2_123095 = L2_123075.baseclass.ai_find_skill_to_cast, A0_123093
  local L3_123096 = A0_123093, A1_123094
  do return L2_123095(L3_123096, A1_123094) end
  local L4_123097 = A1_123094
end

L2_123075.ai_find_skill_to_cast = L3_123076
return L2_123075
