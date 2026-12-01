local L0_127970, L4_127974 = require, "utils.common"
L0_127970 = L0_127970(L4_127974)
L4_127974 = require
L4_127974 = L4_127974("model.commands.base")
local L2_127972 = L0_127970.class, L4_127974
local L2_127972, L3_127973 = L2_127972(L4_127974), L4_127974
L3_127973 = {}
L3_127973.place = {type = "number"}
L2_127972.arguments_def = L3_127973

function L3_127973(A0_127975, A1_127976)
  local L3_127977 = L2_127972.baseclass._init, A0_127975, "arena_place_change"
  local L4_127978 = A0_127975, "arena_place_change", A1_127976
  L3_127977(L4_127978, "arena_place_change", A1_127976)
  local L5_127979 = "arena_place_change"
end

L2_127972._init = L3_127973

function L3_127973(A0_127980, A1_127981)
  local L3_127982 = A1_127981.data_storage.set, A1_127981.data_storage, "user"
  local L4_127983 = A1_127981.data_storage, "user", "arena"
  local L5_127984 = "user", "arena", "place"
  local L6_127985 = "arena", "place", A0_127980.args
  L3_127982(L4_127983, L5_127984, L6_127985, "place", A0_127980.args.place)
  local L7_127986 = "place"
end

L2_127972.execute_impl = L3_127973
return L2_127972
