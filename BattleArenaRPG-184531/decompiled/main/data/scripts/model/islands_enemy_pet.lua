local L0_155080 = require, "utils.common"
local L0_155080, L1_155081 = L0_155080("utils.common"), "utils.common"
L1_155081 = require
L1_155081 = L1_155081("model.pet")
local L2_155082 = L0_155080.class, L1_155081
local L2_155082, L3_155083 = L2_155082(L1_155081), L1_155081

function L3_155083(A0_155084)
  local L1_155085, L2_155086
  L1_155085 = A0_155084.is_dead
  L1_155085 = L1_155085 or 0
  if L1_155085 == 0 then
    L2_155086 = A0_155084.hp_percent
    if L2_155086 ~= 0 then
      L2_155086 = A0_155084.hp_percent
      return L2_155086
    else
      L2_155086 = 100
      return L2_155086
    end
  else
    L2_155086 = 0
    return L2_155086
  end
end

L2_155082.get_hp_percent = L3_155083

function L3_155083(A0_155087)
  local L1_155088 = L1_155081.dump, A0_155087
  L1_155088 = L1_155088(A0_155087)
  local L2_155089, L3_155090 = A0_155087:get_hp_percent(), A0_155087
  L1_155088.hp_percent = L2_155089
  L2_155089 = A0_155087.mp_percent
  L1_155088.mp_percent = L2_155089
  L2_155089 = A0_155087.is_dead
  L2_155089 = L2_155089 == 1
  L1_155088.is_dead = L2_155089
  return L1_155088
end

L2_155082.dump = L3_155083
return L2_155082
