local L0_139750, L6_139756 = require, "utils.common"
L0_139750 = L0_139750(L6_139756)
L6_139756 = require
local L6_139756, L2_139752 = L6_139756("model.commands.guild_base"), "model.commands.guild_base"
L2_139752 = require
local L2_139752, L3_139753 = L2_139752("model.constants"), "model.constants"
L3_139753 = require
L3_139753 = L3_139753("model.defs")
local L4_139754 = L0_139750.class, L6_139756
local L4_139754, L5_139755 = L4_139754(L6_139756), L6_139756
L5_139755 = {}
L5_139755.guild_role = {
  type = "number",
  is_enum = "guild_member_role"
}
L4_139754.arguments_def = L5_139755

function L5_139755(A0_139757, A1_139758)
  local L3_139759 = L4_139754.baseclass._init, A0_139757, "try_clanwar_withdraw"
  local L4_139760 = A0_139757, "try_clanwar_withdraw", A1_139758
  L3_139759(L4_139760, "try_clanwar_withdraw", A1_139758)
  local L5_139761 = "try_clanwar_withdraw"
end

L4_139754._init = L5_139755

function L5_139755(A0_139762, A1_139763)
  local L2_139764
  L2_139764 = A1_139763.ds
  L2_139764 = L2_139764.actions
  L2_139764 = L2_139764.clanwar
  local L3_139765 = L2_139764.get_info, L2_139764, A1_139763.exec_time
  L3_139765 = L3_139765(L2_139764, A1_139763.exec_time)
  if not L3_139765.active then
    A0_139762.throw("event not active")
  end
  if L3_139765.state ~= L2_139752.clanwar_state.prepare then
    A0_139762.throw("event wrong state")
  end
  if L3_139765.current_season.join_time_to < A1_139763.ds.user.stats.guild_join_time then
    A0_139762.throw("event is locked")
  end
  if L3_139765.next_state - A1_139763.exec_time < L3_139753.clanwar_settings.withdraw_end_timeout then
    local L4_139766 = A0_139762.throw, "withdraw is locked"
    L4_139766("withdraw is locked")
    local L5_139767 = "withdraw is locked"
  end
end

L4_139754.execute_user_world = L5_139755

function L5_139755(A0_139768, A1_139769, A2_139770)
  if A0_139768.args.guild_role ~= L2_139752.guild_member_role.commander and A0_139768.args.guild_role ~= L2_139752.guild_member_role.coleader then
    A0_139768.throw("wrong role")
  end
  local L3_139771 = A2_139770.ds.clanwar:get_lost_withdraw()
  if L3_139771 <= 0 then
    A0_139768.throw("withdraw is locked")
  end
  local L4_139772 = A2_139770.ds.clanwar.get_withdraw_timeout, A2_139770.ds.clanwar, A1_139769.exec_time
  L4_139772 = L4_139772(A2_139770.ds.clanwar, A1_139769.exec_time)
  if 0 < L4_139772 then
    A0_139768.throw("withdraw is locked")
  end
  local L7_139775 = A2_139770.ds.clanwar:clanwar_approved(A1_139769.exec_time)
  if not L7_139775 then
    L7_139775 = A0_139768.throw
    L7_139775("clanwar is not approved")
    local L6_139774 = "clanwar is not approved"
  end
end

L4_139754.execute_guild_world = L5_139755
return L4_139754
