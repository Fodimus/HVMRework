local L0_165954 = require, "model.hero"
local L0_165954, L1_165955 = L0_165954("model.hero"), "model.hero"
L1_165955 = require
local L1_165955, L2_165956 = L1_165955("utils.common"), "utils.common"
L2_165956 = require
L2_165956 = L2_165956("model.constants")
local L3_165957 = L1_165955.class, L0_165954
local L3_165957, L4_165958 = L3_165957(L0_165954), L0_165954

function L4_165958(A0_165959)
  local L1_165960 = L0_165954.dump, A0_165959
  local L1_165960, L2_165961 = L1_165960(A0_165959), A0_165959
  L2_165961 = A0_165959.hp_percent
  L1_165960.hp_percent = L2_165961
  L2_165961 = A0_165959.mp_percent
  L1_165960.mp_percent = L2_165961
  L2_165961 = A0_165959.is_dead
  if L2_165961 then
    L2_165961 = A0_165959.is_dead
    L2_165961 = L2_165961 == 1
  end
  L1_165960.is_dead = L2_165961
  return L1_165960
end

L3_165957.dump = L4_165958
return L3_165957
