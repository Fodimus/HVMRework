local L0_189, L2_191 = require, "utils.common"
L0_189 = L0_189(L2_191)
L2_191 = L0_189.class
local L3_192 = require("client.actions.action_base")
L2_191 = L2_191(L3_192, require("client.actions.action_base"))

function L3_192(A0_193)
  local L2_194 = L1_190.baseclass._init, A0_193, "soulstone_sale"
  L2_194(A0_193, "soulstone_sale")
  local L3_195 = A0_193
end

L2_191._init = L3_192

function L3_192(A0_196)
  local L1_197 = L1_190.baseclass.get, A0_196
  local L1_197, L2_198 = L1_197(A0_196), A0_196
  L2_198 = L1_197.current_season
  if L2_198 then
    L2_198 = L1_197.current_season
    L2_198 = L2_198.reskin
    if L2_198 then
      goto lbl_13
    end
  end
  L2_198 = "common"
  ::lbl_13::
  local L4_199 = TRSTR, "action.soulstone_sale.title_", L2_198
  local L5_200 = "action.soulstone_sale.title_" .. L2_198
  L4_199 = L4_199[L5_200]
  L1_197.override_title = L4_199
  L1_197.icon = "actions/icon_soulstone_sale.nxi"
  return L1_197
end

L2_191.get = L3_192
return L2_191
