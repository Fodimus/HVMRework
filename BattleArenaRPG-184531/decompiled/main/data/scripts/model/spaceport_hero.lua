local L0_165925, L4_165929 = require, "utils.common"
L0_165925 = L0_165925(L4_165929)
L4_165929 = require
local L4_165929, L2_165927 = L4_165929("model.constants"), "model.constants"
L2_165927 = require
L2_165927 = L2_165927("utils.unit_utils")
local L3_165928 = L0_165925.class()

function L3_165928.get_hp_percent(A0_165930)
  local L1_165931, L2_165932
  L1_165931 = A0_165930.is_dead
  L1_165931 = L1_165931 or 0
  if L1_165931 == 0 then
    L2_165932 = A0_165930.hp_percent
    if L2_165932 ~= 0 then
      L2_165932 = A0_165930.hp_percent
      return L2_165932
    else
      L2_165932 = 100
      return L2_165932
    end
  else
    L2_165932 = 0
    return L2_165932
  end
end

function L3_165928.dump(A0_165933)
  local L1_165934
  L1_165934 = A0_165933.def
  local L2_165935 = L2_165927.get_unit_model
  L2_165935 = L2_165935(A0_165933.root, A0_165933.id)
  local L3_165936 = L2_165935:dump()
  L3_165936 = L3_165936 or {}
  local L4_165937, L5_165938 = A0_165933:get_hp_percent(), A0_165933
  L3_165936.hp_percent = L4_165937
  L4_165937 = A0_165933.mp_percent
  L3_165936.mp_percent = L4_165937
  L4_165937 = A0_165933.is_dead
  L4_165937 = L4_165937 == 1
  L3_165936.is_dead = L4_165937
  return L3_165936
end

return L3_165928
