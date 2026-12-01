local L0_155091, L4_155095 = require, "utils.common"
L0_155091 = L0_155091(L4_155095)
L4_155095 = require
local L4_155095, L2_155093 = L4_155095("model.constants"), "model.constants"
L2_155093 = require
L2_155093 = L2_155093("utils.unit_utils")
local L3_155094 = L0_155091.class()

function L3_155094.get_hp_percent(A0_155096)
  local L1_155097, L2_155098
  L1_155097 = A0_155096.is_dead
  L1_155097 = L1_155097 or 0
  if L1_155097 == 0 then
    L2_155098 = A0_155096.hp_percent
    if L2_155098 ~= 0 then
      L2_155098 = A0_155096.hp_percent
      return L2_155098
    else
      L2_155098 = 100
      return L2_155098
    end
  else
    L2_155098 = 0
    return L2_155098
  end
end

function L3_155094.dump(A0_155099, A1_155100)
  local L2_155101
  L2_155101 = A0_155099.def
  local L3_155102 = L2_155093.get_unit_model
  L3_155102 = L3_155102(A0_155099.root, A0_155099.id)
  local L4_155103 = L3_155102:dump()
  L4_155103 = L4_155103 or {}
  if A1_155100 then
    L4_155103.mp_percent = 0
    L4_155103.hp_percent = 100
    L4_155103.is_dead = false
  else
    local L5_155104, L6_155105 = A0_155099:get_hp_percent(), A0_155099
    L4_155103.hp_percent = L5_155104
    L5_155104 = A0_155099.mp_percent
    L4_155103.mp_percent = L5_155104
    L5_155104 = A0_155099.is_dead
    L5_155104 = L5_155104 == 1
    L4_155103.is_dead = L5_155104
  end
  return L4_155103
end

return L3_155094
