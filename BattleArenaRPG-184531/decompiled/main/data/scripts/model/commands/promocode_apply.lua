local L0_133809, L4_133813 = require, "utils.common"
L0_133809 = L0_133809(L4_133813)
L4_133813 = require
L4_133813 = L4_133813("model.commands.base")
local L2_133811 = L0_133809.class, L4_133813
local L2_133811, L3_133812 = L2_133811(L4_133813), L4_133813
L3_133812 = {}
L3_133812.code = {type = "string"}
L2_133811.arguments_def = L3_133812

function L3_133812(A0_133814, A1_133815)
  local L3_133816 = L2_133811.baseclass._init, A0_133814, "promocode_apply"
  local L4_133817 = A0_133814, "promocode_apply", A1_133815
  L3_133816(L4_133817, "promocode_apply", A1_133815)
  local L5_133818 = "promocode_apply"
end

L2_133811._init = L3_133812

function L3_133812(A0_133819, A1_133820)
  local L3_133821, L4_133822 = A1_133820.ds.promocodes, A1_133820.ds.promocodes.try_apply_code, A1_133820.ds.promocodes, A1_133820
  local L5_133823 = A1_133820.ds.promocodes, A1_133820, A0_133819
  L4_133822(L5_133823, A1_133820, A0_133819)
  local L6_133824 = A1_133820
end

L2_133811.execute_impl = L3_133812
return L2_133811
