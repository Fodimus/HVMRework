local L0_129620, L4_129624 = require, "utils.common"
L0_129620 = L0_129620(L4_129624)
L4_129624 = require
L4_129624 = L4_129624("model.commands.base")
local L2_129622 = L0_129620.class, L4_129624
local L2_129622, L3_129623 = L2_129622(L4_129624), L4_129624
L3_129623 = {}
L3_129623.level = {type = "number"}
L3_129623.line_id = {type = "number"}
L3_129623.guild_id = {type = "number", optional = true}
L2_129622.arguments_def = L3_129623

function L3_129623(A0_129625, A1_129626)
  local L3_129627 = L2_129622.baseclass._init, A0_129625, "create_guild_expedition_shop"
  local L4_129628 = A0_129625, "create_guild_expedition_shop", A1_129626
  L3_129627(L4_129628, "create_guild_expedition_shop", A1_129626)
  local L5_129629 = "create_guild_expedition_shop"
end

L2_129622._init = L3_129623

function L3_129623(A0_129630, A1_129631)
  local L2_129632, L3_129633, L4_129634
  L2_129632 = A0_129630.args
  L2_129632 = L2_129632.guild_id
  if L2_129632 then
    L2_129632 = A1_129631.guild
    L2_129632 = L2_129632.id
    L3_129633 = A0_129630.args
    L3_129633 = L3_129633.guild_id
    if L2_129632 ~= L3_129633 then
      return
    end
  end
  L2_129632 = A1_129631.ds
  L2_129632 = L2_129632.shop_guild_expedition
  L3_129633 = L2_129632.config
  L4_129634 = A0_129630.args
  L4_129634 = L4_129634.level
  L3_129633.new_level = L4_129634
  L3_129633 = L2_129632.config
  L4_129634 = A0_129630.args
  L4_129634 = L4_129634.line_id
  L3_129633.line = L4_129634
end

L2_129622.execute_impl = L3_129623
return L2_129622
