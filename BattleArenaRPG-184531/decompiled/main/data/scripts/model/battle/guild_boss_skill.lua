local L0_122433 = require, "utils.common"
local L0_122433, L1_122434 = L0_122433("utils.common"), "utils.common"
L1_122434 = require
local L1_122434, L2_122435 = L1_122434("model.battle.skill"), "model.battle.skill"
L2_122435 = require
L2_122435 = L2_122435("model.defs")
local L3_122436 = L0_122433.class, L1_122434
local L3_122436, L4_122437 = L3_122436(L1_122434), L1_122434

function L4_122437(A0_122438, A1_122439, A2_122440, A3_122441, A4_122442)
  local L6_122443 = L3_122436.baseclass._init, A0_122438, A1_122439
  local L7_122444 = A0_122438, A1_122439, A2_122440
  local L8_122445 = A1_122439, A2_122440, A3_122441
  L6_122443(L7_122444, L8_122445, A2_122440, A3_122441)
  local L9_122446 = A2_122440
end

L3_122436._init = L4_122437

function L4_122437(A0_122447, A1_122448, A2_122449)
  local L3_122450, L4_122451, L5_122452
  L3_122450 = A1_122448.level
  L4_122451 = L2_122435.guild_boss_levels
  L4_122451 = L4_122451.by_level
  L4_122451 = L4_122451[L3_122450]
  if not L4_122451 then
    L5_122452 = 0
    return L5_122452
  end
  L5_122452 = L4_122451.damage
  return L5_122452
end

L3_122436.power = L4_122437
return L3_122436
