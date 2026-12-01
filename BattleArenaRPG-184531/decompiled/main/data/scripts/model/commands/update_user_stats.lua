local L0_140020, L4_140024 = require, "utils.common"
L0_140020 = L0_140020(L4_140024)
L4_140024 = require
L4_140024 = L4_140024("model.commands.base")
local L2_140022 = L0_140020.class, L4_140024
local L2_140022, L3_140023 = L2_140022(L4_140024), L4_140024
L3_140023 = {}
L3_140023.field = {type = "string"}
L3_140023.value = {type = "number"}
L2_140022.arguments_def = L3_140023

function L3_140023(A0_140025, A1_140026)
  local L3_140027 = L2_140022.baseclass._init, A0_140025, "update_user_stats"
  local L4_140028 = A0_140025, "update_user_stats", A1_140026
  L3_140027(L4_140028, "update_user_stats", A1_140026)
  local L5_140029 = "update_user_stats"
end

L2_140022._init = L3_140023

function L3_140023(A0_140030, A1_140031)
  local L2_140032, L3_140033, L4_140034
  L2_140032 = A1_140031.ds
  L2_140032 = L2_140032.user
  L2_140032 = L2_140032.stats
  L3_140033 = A0_140030.args
  L3_140033 = L3_140033.field
  L4_140034 = A0_140030.args
  L4_140034 = L4_140034.value
  L2_140032[L3_140033] = L4_140034
end

L2_140022.execute_impl = L3_140023
return L2_140022
