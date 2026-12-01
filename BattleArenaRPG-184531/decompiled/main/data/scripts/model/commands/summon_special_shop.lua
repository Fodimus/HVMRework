local L0_138240, L6_138246 = require, "utils.common"
L0_138240 = L0_138240(L6_138246)
L6_138246 = require
local L6_138246, L2_138242 = L6_138246("model.commands.base"), "model.commands.base"
L2_138242 = require
local L2_138242, L3_138243 = L2_138242("model.defs"), "model.defs"
L3_138243 = require
L3_138243 = L3_138243("model.constants")
local L4_138244 = L0_138240.class, L6_138246
local L4_138244, L5_138245 = L4_138244(L6_138246), L6_138246
L5_138245 = {}
L5_138245.category = {type = "string"}
L4_138244.arguments_def = L5_138245

function L5_138245(A0_138247, A1_138248)
  local L3_138249 = L4_138244.baseclass._init, A0_138247, "summon_special_shop"
  local L4_138250 = A0_138247, "summon_special_shop", A1_138248
  L3_138249(L4_138250, "summon_special_shop", A1_138248)
  local L5_138251 = "summon_special_shop"
end

L4_138244._init = L5_138245

function L5_138245(A0_138252, A1_138253)
  local L2_138254
  L2_138254 = A0_138252.args
  local L2_138254, L5_138257, L6_138258 = L2_138254.category, nil, nil
  L5_138257 = "shop_"
  L6_138258 = L2_138254
  L5_138257 = L5_138257 .. L6_138258
  L6_138258 = L2_138242.markets
  L6_138258 = L6_138258.by_name
  L6_138258 = L6_138258[L2_138254]
  if A1_138253.ds[L5_138257].config.summon_permanently ~= 0 then
  end
  local L7_138259, L8_138260 = A1_138253.ds[L5_138257], A1_138253.ds.user, A1_138253.ds[L5_138257].summon_permanently, A1_138253.ds[L5_138257], A0_138252
  A1_138253.ds[L5_138257]:summon_permanently(A0_138252)
  local L9_138261 = A1_138253.ds[L5_138257].summon_permanently
end

L4_138244.execute_impl = L5_138245
return L4_138244
