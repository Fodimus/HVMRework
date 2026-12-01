local L0_133203, L5_133208 = require, "utils.common"
L0_133203 = L0_133203(L5_133208)
L5_133208 = require
local L5_133208, L2_133205 = L5_133208("model.commands.base"), "model.commands.base"
L2_133205 = require
L2_133205 = L2_133205("model.defs")
local L3_133206 = L0_133203.class, L5_133208
local L3_133206, L4_133207 = L3_133206(L5_133208), L5_133208

function L4_133207(A0_133209, A1_133210)
  local L3_133211 = L3_133206.baseclass._init, A0_133209, "open_guild_expedition_bonus_chest"
  local L4_133212 = A0_133209, "open_guild_expedition_bonus_chest", A1_133210
  L3_133211(L4_133212, "open_guild_expedition_bonus_chest", A1_133210)
  local L5_133213 = "open_guild_expedition_bonus_chest"
end

L3_133206._init = L4_133207
L4_133207 = {}
L4_133207.mail_id = {type = "number", optional = true}
L4_133207.level_id = {
  type = "id",
  table = "expedition_levels"
}
L4_133207.expedition_id = {type = "number"}
L4_133207.line_id = {
  type = "id",
  table = "expedition_stage_lines"
}
L3_133206.arguments_def = L4_133207

function L4_133207(A0_133214, A1_133215)
  local L2_133216
  L2_133216 = A0_133214.args
  L2_133216 = L2_133216.mail_id
  if L2_133216 then
    if A1_133215.ds.inbox[A0_133214.args.mail_id].type == 0 then
    end
  else
    A1_133215:require_guild_context(A0_133214)
    if not A1_133215.guild.ds.expedition:chest_available_for_user(A1_133215.exec_time, A1_133215.user_id) then
      A0_133214.throw("chest is not available in guild")
    end
    local L3_133217 = A1_133215.guild.ds.expedition.take_chest, A1_133215.guild.ds.expedition, A1_133215.user_id
    L3_133217(A1_133215.guild.ds.expedition, A1_133215.user_id)
  end
  L3_133217 = assert
  local L3_133217, L4_133218 = L3_133217(L2_133205.expedition_levels.by_id[A0_133214.args.level_id]), L2_133205.expedition_levels.by_id[A0_133214.args.level_id]
  L4_133218 = assert
  local L4_133218, L5_133219 = L4_133218(L2_133205.expedition_stage_lines.by_id[A0_133214.args.line_id]), L2_133205.expedition_stage_lines.by_id[A0_133214.args.line_id]
  L5_133219 = A1_133215.ds
  L5_133219 = L5_133219.pair_chests
  L5_133219 = L5_133219[L3_133217.bonus_chest_id]
  local L6_133220, L7_133221 = L5_133219.is_available_to_get_now, L5_133219, A1_133215.exec_time
  L6_133220, L7_133221 = L6_133220(L7_133221, A1_133215.exec_time)
  if not L6_133220 then
    local L8_133222 = A0_133214.throw, "chest is not available: "
    local L10_133224 = "chest is not available: " .. L7_133221
    L8_133222(L10_133224)
  end
  L10_133224 = L5_133219
  L8_133222 = L5_133219.on_chest_got
  local L11_133225, L12_133226 = A1_133215.exec_time, L5_133219:is_play_along()
  L8_133222(L10_133224, L11_133225, L12_133226, L5_133219:is_play_along())
  A0_133214.force_checker = "chest_select"
end

L3_133206.execute_impl = L4_133207
return L3_133206
