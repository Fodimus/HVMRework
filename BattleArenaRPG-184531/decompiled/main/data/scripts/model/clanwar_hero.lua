local L0_127139, L3_127142 = require, "utils.common"
L0_127139 = L0_127139(L3_127142)
L3_127142 = require
L3_127142 = L3_127142("utils.unit_utils")
local L2_127141 = L0_127139.class()

function L2_127141.dump(A0_127143, A1_127144)
  local L2_127145, L5_127148 = L1_127140.get_unit_model, A0_127143.root
  L2_127145 = L2_127145(L5_127148, A0_127143.id)
  L5_127148 = L2_127145.dump
  local L5_127148, L4_127147 = L5_127148(L2_127145), L2_127145
  L5_127148 = L5_127148 or {}
  L4_127147 = A0_127143.phase_used
  L4_127147 = A1_127144 and false
  if L4_127147 then
    L5_127148.is_dead = false
    L5_127148.is_defend = false
  else
    L5_127148.is_dead = A0_127143.is_dead == 1
    L5_127148.is_defend = A0_127143.is_defend == 1
  end
  return L5_127148
end

return L2_127141
