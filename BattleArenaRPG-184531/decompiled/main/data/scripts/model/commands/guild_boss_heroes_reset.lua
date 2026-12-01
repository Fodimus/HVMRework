local L0_132098 = require, "utils.common"
local L0_132098, L1_132099 = L0_132098("utils.common"), "utils.common"
L1_132099 = require
local L1_132099, L2_132100 = L1_132099("model.commands.base"), "model.commands.base"
L2_132100 = require
L2_132100 = L2_132100("model.constants")
local L3_132101 = L0_132098.class, L1_132099
local L3_132101, L4_132102 = L3_132101(L1_132099), L1_132099
L4_132102 = {}
L3_132101.arguments_def = L4_132102

function L4_132102(A0_132103, A1_132104)
  local L3_132105 = L3_132101.baseclass._init, A0_132103, "guild_boss_heroes_reset"
  local L4_132106 = A0_132103, "guild_boss_heroes_reset", A1_132104
  L3_132105(L4_132106, "guild_boss_heroes_reset", A1_132104)
  local L5_132107 = "guild_boss_heroes_reset"
end

L3_132101._init = L4_132102

function L4_132102(A0_132108, A1_132109)
  local L2_132110
  L2_132110 = A1_132109.ds
  L2_132110 = L2_132110.guild_boss_heroes
  local L3_132111, L4_132112 = L2_132110.get_units_reset_cost, L2_132110, A1_132109.exec_time
  L3_132111 = L3_132111(L4_132112, A1_132109.exec_time)
  L4_132112 = A1_132109.ds
  L4_132112 = L4_132112.user
  L4_132112 = L4_132112.resources
  L4_132112 = L4_132112.gems
  if L3_132111 > L4_132112 then
    A0_132108.throw("need more gems")
  end
  A1_132109.ds.user:spend_gems(L3_132111, A0_132108)
  local L8_132116 = A1_132109.ds.user.spend_gems
  L8_132116 = L2_132100.currency
  L8_132116 = L8_132116.gems
  A0_132108.currency = L8_132116
  A0_132108.spent_currency = L3_132111
  L8_132116 = L2_132110.add_units_resets
  L8_132116(L2_132110, A1_132109.exec_time)
  L8_132116 = L2_132110.clear_units
  L8_132116(L2_132110)
  local L6_132114 = L2_132110
end

L3_132101.execute_impl = L4_132102
return L3_132101
