local L0_136334, L4_136338 = require, "utils.common"
L0_136334 = L0_136334(L4_136338)
L4_136338 = require
L4_136338 = L4_136338("model.commands.base")
local L2_136336 = L0_136334.class, L4_136338
local L2_136336, L3_136337 = L2_136336(L4_136338), L4_136338
L3_136337 = {}
L3_136337.type = {type = "string"}
L3_136337.heroes = {type = "table"}
L2_136336.arguments_def = L3_136337

function L3_136337(A0_136339, A1_136340)
  local L3_136341 = L2_136336.baseclass._init, A0_136339, "set_squad"
  local L4_136342 = A0_136339, "set_squad", A1_136340
  L3_136341(L4_136342, "set_squad", A1_136340)
  local L5_136343 = "set_squad"
end

L2_136336._init = L3_136337

function L3_136337(A0_136344, A1_136345)
  local L2_136346, L3_136347 = A0_136344.divide_units, A0_136344, A0_136344.args
  L2_136346, L3_136347 = L2_136346(L3_136347, A0_136344.args.heroes)
  if 5 < #L2_136346 then
    A0_136344.throw("too many heroes")
  end
  if 1 < #L3_136347 then
    A0_136344.throw("too many pets")
  end
  local L4_136348, L5_136349 = A1_136345.ds.squad[A0_136344.args.type].set, A1_136345.ds.squad[A0_136344.args.type], A0_136344.args
  local L6_136350 = A0_136344.args.heroes, A0_136344.throw
  L4_136348(L5_136349, L6_136350, A0_136344.throw)
  local L7_136351 = A0_136344.throw
end

L2_136336.execute_impl = L3_136337
return L2_136336
