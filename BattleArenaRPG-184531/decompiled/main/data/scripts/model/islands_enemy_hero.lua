local L0_155069 = require, "utils.common"
local L0_155069, L1_155070 = L0_155069("utils.common"), "utils.common"
L1_155070 = require
L1_155070 = L1_155070("model.hero")
local L2_155071 = L0_155069.class, L1_155070
local L2_155071, L3_155072 = L2_155071(L1_155070), L1_155070

function L3_155072(A0_155073)
  local L1_155074, L2_155075
  L1_155074 = A0_155073.is_dead
  L1_155074 = L1_155074 or 0
  if L1_155074 == 0 then
    L2_155075 = A0_155073.hp_percent
    if L2_155075 ~= 0 then
      L2_155075 = A0_155073.hp_percent
      return L2_155075
    else
      L2_155075 = 100
      return L2_155075
    end
  else
    L2_155075 = 0
    return L2_155075
  end
end

L2_155071.get_hp_percent = L3_155072

function L3_155072(A0_155076)
  local L1_155077 = L1_155070.dump, A0_155076
  L1_155077 = L1_155077(A0_155076)
  local L2_155078, L3_155079 = A0_155076:get_hp_percent(), A0_155076
  L1_155077.hp_percent = L2_155078
  L2_155078 = A0_155076.mp_percent
  L1_155077.mp_percent = L2_155078
  L2_155078 = A0_155076.is_dead
  L2_155078 = L2_155078 == 1
  L1_155077.is_dead = L2_155078
  return L1_155077
end

L2_155071.dump = L3_155072
return L2_155071
