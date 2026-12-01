local L0_169456, L3_169459 = require, "utils.common"
L0_169456 = L0_169456(L3_169459)
L3_169459 = require
L3_169459 = L3_169459("utils.unit_utils")
local L2_169458 = L0_169456.class()

function L2_169458.dump(A0_169460, A1_169461)
  local L2_169462 = L1_169457.get_unit_model, A0_169460.root
  L2_169462 = L2_169462(A0_169460.root, A0_169460.id)
  local L3_169463 = L2_169462:dump()
  L3_169463 = L3_169463 or {}
  local L4_169464, L5_169465 = A0_169460.root.titans_pve.need_reset, A0_169460.root.titans_pve, A1_169461
  local L4_169464, L6_169466 = L4_169464(L5_169465, A1_169461), A1_169461
  if L4_169464 then
    L3_169463.is_dead = nil
    L3_169463.is_defend = nil
  else
    L4_169464 = A0_169460.is_dead
    L4_169464 = L4_169464 == 1
    L3_169463.is_dead = L4_169464
    L4_169464 = A0_169460.is_defend
    L4_169464 = L4_169464 == 1
    L3_169463.is_defend = L4_169464
  end
  return L3_169463
end

function L2_169458.save_state(A0_169467, A1_169468)
  if A1_169468.is_dead then
    A0_169467.is_dead = 1
    A0_169467.is_defend = 0
  else
    A0_169467.is_dead = 0
    A0_169467.is_defend = 1
  end
end

return L2_169458
