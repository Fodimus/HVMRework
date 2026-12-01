local L0_165143 = require, "utils.common"
local L0_165143, L1_165144 = L0_165143("utils.common"), "utils.common"
L1_165144 = require
local L1_165144, L2_165145 = L1_165144("model.defs"), "model.defs"
L2_165145 = require
local L2_165145, L3_165146 = L2_165145("model.constants"), "model.constants"
L3_165146 = require
L3_165146 = L3_165146("model.shop")
local L4_165147 = L0_165143.class, L3_165146
local L4_165147, L5_165148 = L4_165147(L3_165146), L3_165146
L4_165147.category = "pirate_ship"

function L5_165148(A0_165149, A1_165150)
  local L3_165151 = L4_165147.baseclass._special_shop_available_for_roll, A0_165149, A1_165150
  do return L3_165151(A0_165149, A1_165150) end
  local L4_165152 = A0_165149
end

L4_165147.check_roll = L5_165148

function L5_165148(A0_165153, A1_165154, A2_165155)
  local L4_165156 = L4_165147.baseclass._roll_special_shop, A0_165153, A1_165154
  local L5_165157 = A0_165153, A1_165154, A2_165155
  do return L4_165156(L5_165157, A1_165154, A2_165155) end
  local L6_165158 = A1_165154
end

L4_165147.roll = L5_165148

function L5_165148(A0_165159, A1_165160)
  local L3_165161 = L4_165147.baseclass._is_special_summoned, A0_165159, A1_165160
  do return L3_165161(A0_165159, A1_165160) end
  local L4_165162 = A0_165159
end

L4_165147.is_summoned = L5_165148

function L5_165148(A0_165163, A1_165164)
  local L3_165165 = L4_165147.baseclass._lost_time, A0_165163, A1_165164
  do return L3_165165(A0_165163, A1_165164) end
  local L4_165166 = A0_165163
end

L4_165147.lost_time = L5_165148

function L5_165148(A0_165167)
  do return L4_165147.baseclass._can_summon_special_shop(A0_165167) end
  local L2_165168 = L4_165147.baseclass._can_summon_special_shop
end

L4_165147.can_summoned_permanently = L5_165148

function L5_165148(A0_165169, A1_165170)
  local L3_165171 = L4_165147.baseclass._summon_permanently_special_shop, A0_165169, A1_165170
  do return L3_165171(A0_165169, A1_165170) end
  local L4_165172 = A0_165169
end

L4_165147.summon_permanently = L5_165148
return L4_165147
