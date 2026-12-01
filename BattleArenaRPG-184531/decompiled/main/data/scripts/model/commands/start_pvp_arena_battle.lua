local L0_137853, L7_137860 = require, "utils.common"
L0_137853 = L0_137853(L7_137860)
L7_137860 = require
local L7_137860, L2_137855 = L7_137860("model.commands.base"), "model.commands.base"
L2_137855 = require
local L2_137855, L3_137856 = L2_137855("model.defs"), "model.defs"
L3_137856 = require
local L3_137856, L4_137857 = L3_137856("model.constants"), "model.constants"
L4_137857 = require
L4_137857 = L4_137857("model.pvp_arena")
local L5_137858 = L0_137853.class, L7_137860
local L5_137858, L6_137859 = L5_137858(L7_137860), L7_137860
L6_137859 = {}
L6_137859.opponent = {type = "table"}
L6_137859.battle_id = {type = "number"}
L5_137858.arguments_def = L6_137859

function L6_137859(A0_137861, A1_137862)
  local L3_137863 = L5_137858.baseclass._init, A0_137861, "start_pvp_arena_battle"
  local L4_137864 = A0_137861, "start_pvp_arena_battle", A1_137862
  L3_137863(L4_137864, "start_pvp_arena_battle", A1_137862)
  local L5_137865 = "start_pvp_arena_battle"
end

L5_137858._init = L6_137859

function L6_137859(A0_137866, A1_137867)
  local L2_137868 = A0_137866.assert, A0_137866.args
  local L3_137869 = A0_137866.args.opponent.rating, "undefined enemy rating"
  local L2_137868, L4_137870 = L2_137868(L3_137869, "undefined enemy rating"), "undefined enemy rating"
  L3_137869 = A1_137867.ds
  L3_137869 = L3_137869.user
  L3_137869 = L3_137869.pvp_arena
  L3_137869 = L3_137869.rating
  L4_137870 = L4_137857.calc_rating_changes
  local L6_137872 = {
    r = L3_137869,
    b = L2_137868,
    league = A1_137867.ds.user.pvp_arena.league,
    weak_bot = A0_137866.args.opponent.weak_bot
  }
  L4_137870 = L4_137870(L6_137872)
  L6_137872 = A1_137867.ds
  L6_137872 = L6_137872.user
  L6_137872 = L6_137872.pvp_arena
  L6_137872.lose_rating = L4_137870.r.lose
  L6_137872 = A1_137867.ds
  L6_137872 = L6_137872.user
  L6_137872 = L6_137872.pvp_arena
  L6_137872.win_rating = L4_137870.r.win
  L6_137872 = A1_137867.ds
  L6_137872 = L6_137872.user
  L6_137872 = L6_137872.pvp_arena
  L6_137872.battle_id = A0_137866.args.battle_id
  L6_137872 = A1_137867.ds
  L6_137872 = L6_137872.user
  L6_137872 = L6_137872.pvp_arena
  L6_137872.clone_bot = A0_137866.args.opponent.clone_bot
end

L5_137858.execute_impl = L6_137859
return L5_137858
