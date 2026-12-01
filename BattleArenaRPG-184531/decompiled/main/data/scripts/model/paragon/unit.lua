local L0_161286, L3_161289 = require, "utils.common"
L0_161286 = L0_161286(L3_161289)
L3_161289 = require
L3_161289 = L3_161289("utils.unit_utils")
local L2_161288 = L0_161286.class()

function L2_161288.get_hp_percent(A0_161290)
  local L1_161291, L2_161292
  L1_161291 = A0_161290.is_dead
  if L1_161291 == 0 then
    L2_161292 = 100
    return L2_161292
  else
    L2_161292 = 0
    return L2_161292
  end
end

function L2_161288.dump(A0_161293)
  local L1_161294 = L1_161287.get_unit_model, A0_161293.root
  L1_161294 = L1_161294(A0_161293.root, A0_161293.id)
  local L2_161295 = L1_161294:dump()
  L2_161295 = L2_161295 or {}
  L2_161295.is_dead = A0_161293.is_dead == 1
  L2_161295.is_defend = false
  local L3_161296, L4_161297 = A0_161293:get_hp_percent(), A0_161293
  L2_161295.hp_percent = L3_161296
  L2_161295.mp_percent = 0
  return L2_161295
end

return L2_161288
