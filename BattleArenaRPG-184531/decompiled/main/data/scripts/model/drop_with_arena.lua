local L0_147202 = require, "utils.common"
local L0_147202, L1_147203 = L0_147202("utils.common"), "utils.common"
L1_147203 = require
local L1_147203, L2_147204 = L1_147203("model.defs"), "model.defs"
L2_147204 = require
local L2_147204, L3_147205 = L2_147204("model.constants"), "model.constants"
L3_147205 = require
local L3_147205, L4_147206 = L3_147205("model.drop"), "model.drop"
L4_147206 = require
L4_147206 = L4_147206("utils.unit_utils")
local L5_147207 = L0_147202.class, L3_147205
local L5_147207, L6_147208 = L5_147207(L3_147205), L3_147205

function L6_147208(A0_147209, A1_147210)
  local L3_147211 = L5_147207.baseclass._init, A0_147209, A1_147210
  L3_147211(A0_147209, A1_147210)
  local L4_147212 = A0_147209
  L3_147211 = A1_147210.level
  A0_147209._level = L3_147211
end

L5_147207._init = L6_147208

function L6_147208(A0_147213, A1_147214, A2_147215)
  local L3_147216
  if not A1_147214 then
    L3_147216 = false
    return L3_147216
  end
  L3_147216 = A1_147214.no_drop
  if L3_147216 then
    L3_147216 = false
    return L3_147216
  end
  L3_147216 = A1_147214.get_level
  if L3_147216 > A0_147213._level then
    return false
  end
  if not L4_147206.is_time_unlocked(A1_147214.id, A0_147213._generate_at) then
    return false
  end
  if not L4_147206.is_drop_unlocked(A1_147214.id, A0_147213._generate_at) then
    return false
  end
  if not A2_147215 and L4_147206.is_unic(A1_147214.id) then
    local L4_147217 = log.error, "[drop with arena]"
    local L5_147218 = "[drop with arena]", "try drop unic unit"
    L4_147217(L5_147218, "try drop unic unit")
    local L6_147219 = "try drop unic unit"
    L4_147217 = false
    return L4_147217
  end
  L4_147217 = true
  return L4_147217
end

L5_147207.unit_filter = L6_147208

function L6_147208(A0_147220, A1_147221, A2_147222)
  if A2_147222.drop_type == L2_147204.drop_type.soul_stone or A2_147222.drop_type == L2_147204.drop_type.legend_soul_stone then
    if not A0_147220:unit_filter((L1_147203:get_hero_with_stone(A1_147221.id))) then
      return false
    end
  elseif A2_147222.drop_type == L2_147204.drop_type.pet_soul_stone then
    if not A0_147220:unit_filter((L1_147203:get_pet_with_stone(A1_147221.id))) then
      return false
    end
  elseif A2_147222.drop_type == L2_147204.drop_type.titan_soul_stone or A2_147222.drop_type == L2_147204.drop_type.legend_titan_soul_stone then
    if not A0_147220:unit_filter((L1_147203:get_titan_with_stone(A1_147221.id))) then
      return false
    end
  elseif A2_147222.drop_type == L2_147204.drop_type.unic_soul_stone then
    if not A0_147220:unit_filter(L1_147203:get_hero_with_stone(A1_147221.id), true) then
      return false
    end
  elseif A2_147222.drop_type == L2_147204.drop_type.unic_titan_soul_stone then
    local L7_147227 = L1_147203:get_titan_with_stone(A1_147221.id), A0_147220:unit_filter(L1_147203:get_titan_with_stone(A1_147221.id), true)
    if not A0_147220:unit_filter(L1_147203:get_titan_with_stone(A1_147221.id), true) then
      return false
    end
  end
  L7_147227 = L5_147207.baseclass
  L7_147227 = L7_147227.filter_item
  local L4_147224 = A0_147220, A1_147221
  local L5_147225 = A1_147221, A2_147222
  do return L7_147227(L4_147224, L5_147225, A2_147222) end
  local L6_147226 = A2_147222
end

L5_147207.filter_item = L6_147208
return L5_147207
