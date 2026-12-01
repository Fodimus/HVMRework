local L0_132117 = require, "utils.common"
local L0_132117, L1_132118 = L0_132117("utils.common"), "utils.common"
L1_132118 = require
local L1_132118, L2_132119 = L1_132118("model.commands.base"), "model.commands.base"
L2_132119 = require
local L2_132119, L3_132120 = L2_132119("model.defs"), "model.defs"
L3_132120 = require
L3_132120 = L3_132120("model.constants")
local L4_132121 = L0_132117.class, L1_132118
local L4_132121, L5_132122 = L4_132121(L1_132118), L1_132118
L5_132122 = {}
L4_132121.arguments_def = L5_132122

function L5_132122(A0_132123, A1_132124)
  local L3_132125 = L4_132121.baseclass._init, A0_132123, "guild_expedition_reset"
  local L4_132126 = A0_132123, "guild_expedition_reset", A1_132124
  L3_132125(L4_132126, "guild_expedition_reset", A1_132124)
  local L5_132127 = "guild_expedition_reset"
end

L4_132121._init = L5_132122

function L5_132122(A0_132128, A1_132129)
  local L4_132132 = A1_132129.ds.user.spend_gems, A1_132129.ds.user, L2_132119.expedition_settings.heroes_reset_cost, A0_132128
  L4_132132(A1_132129.ds.user, L2_132119.expedition_settings.heroes_reset_cost, A0_132128)
  local L5_132133 = A1_132129.ds.user
  L4_132132 = L3_132120.currency
  L4_132132 = L4_132132.gems
  A0_132128.currency = L4_132132
  L4_132132 = L2_132119.expedition_settings
  L4_132132 = L4_132132.heroes_reset_cost
  A0_132128.spent_currency = L4_132132
  L4_132132 = A1_132129.ds
  L4_132132 = L4_132132.guild_expedition_heroes
  L5_132133 = L4_132132
  L4_132132 = L4_132132.clear_units
  L4_132132(L5_132133)
end

L4_132121.execute_impl = L5_132122
return L4_132121
