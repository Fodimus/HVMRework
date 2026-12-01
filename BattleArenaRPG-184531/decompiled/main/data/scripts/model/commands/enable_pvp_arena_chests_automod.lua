local L0_130753, L7_130760 = require, "utils.common"
L0_130753 = L0_130753(L7_130760)
L7_130760 = require
local L7_130760, L2_130755 = L7_130760("model.commands.base"), "model.commands.base"
L2_130755 = require
local L2_130755, L3_130756 = L2_130755("model.constants"), "model.constants"
L3_130756 = require
local L3_130756, L4_130757 = L3_130756("model.defs"), "model.defs"
L4_130757 = require
L4_130757 = L4_130757("utils.time")
local L5_130758 = L0_130753.class, L7_130760
local L5_130758, L6_130759 = L5_130758(L7_130760), L7_130760
L6_130759 = {}
L6_130759.enable = {type = "boolean"}
L5_130758.arguments_def = L6_130759

function L6_130759(A0_130761, A1_130762)
  local L3_130763 = L5_130758.baseclass._init, A0_130761, "enable_pvp_arena_chests_automod"
  local L4_130764 = A0_130761, "enable_pvp_arena_chests_automod", A1_130762
  L3_130763(L4_130764, "enable_pvp_arena_chests_automod", A1_130762)
  local L5_130765 = "enable_pvp_arena_chests_automod"
end

L5_130758._init = L6_130759

function L6_130759(A0_130766, A1_130767)
  if A0_130766.args.enable and not A1_130767.ds.user.pvp_arena:chests_automod_available() then
    A0_130766.throw("pvp_arena chests automod locked")
  end
  if A1_130767.ds.user.pvp_arena:is_automode() == A0_130766.args.enable then
    A0_130766.throw("pvp_arena chests automod the same state")
  end
  A1_130767.ds.pvp_arena_chests:update_states(A1_130767.exec_time)
  A1_130767.ds.user.pvp_arena:enable_automode(A0_130766.args.enable)
  local L3_130768 = A1_130767.ds.pvp_arena_chests.start_if_needed, A1_130767.ds.pvp_arena_chests, A1_130767.exec_time
  local L4_130769 = A1_130767.ds.pvp_arena_chests, A1_130767.exec_time, A0_130766
  L3_130768(L4_130769, A1_130767.exec_time, A0_130766)
  local L5_130770 = A1_130767.exec_time
end

L5_130758.execute_impl = L6_130759
return L5_130758
