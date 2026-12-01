local L0_130268, L5_130273 = require, "utils.common"
L0_130268 = L0_130268(L5_130273)
L5_130273 = require
local L5_130273, L2_130270 = L5_130273("model.commands.base"), "model.commands.base"
L2_130270 = require
L2_130270 = L2_130270("model.defs")
local L3_130271 = L0_130268.class, L5_130273
local L3_130271, L4_130272 = L3_130271(L5_130273), L5_130273
L4_130272 = {}
L4_130272.units = {type = "table"}
L3_130271.arguments_def = L4_130272

function L4_130272(A0_130274, A1_130275)
  local L3_130276 = L3_130271.baseclass._init, A0_130274, "depths_chaos_set_squad"
  local L4_130277 = A0_130274, "depths_chaos_set_squad", A1_130275
  L3_130276(L4_130277, "depths_chaos_set_squad", A1_130275)
  local L5_130278 = "depths_chaos_set_squad"
end

L3_130271._init = L4_130272

function L4_130272(A0_130279, A1_130280)
  local L2_130281
  L2_130281 = A1_130280.ds
  local L2_130281, L6_130285, L7_130286 = L2_130281.actions, nil, nil
  L2_130281 = L2_130281.depths_chaos
  L7_130286 = L2_130281
  L6_130285 = L2_130281.is_active
  L6_130285 = L6_130285(L7_130286, A1_130280.exec_time)
  if not L6_130285 then
    L6_130285 = A0_130279.throw
    L7_130286 = "event not active"
    L6_130285(L7_130286)
  end
  L7_130286 = A0_130279
  L6_130285 = A0_130279.divide_units
  local L6_130285, L7_130286, L5_130284 = L6_130285(L7_130286, A0_130279.args.units)
  if #L6_130285 < 1 then
  end
  if #L6_130285 > L2_130270.depths_chaos_settings.start_units then
  end
  if 1 < #L7_130286 then
    local L8_130287 = #L6_130285, L2_130270.depths_chaos_settings.start_units, A0_130279.throw, "too many pets"
  end
  local L9_130288 = L2_130270.depths_chaos_settings.start_units, A1_130280.ds.depths_chaos_squad, A1_130280.ds.depths_chaos_squad:get_squad()
  if A1_130280.ds.depths_chaos_squad:get_squad()[1] then
    local L10_130289 = A1_130280.ds.depths_chaos_squad, A1_130280.ds.depths_chaos_squad:get_squad(), A0_130279.throw, "squad exist"
  end
  local L11_130290 = A1_130280.ds.depths_chaos_squad:get_squad(), A1_130280.ds.depths_chaos_used_units, A1_130280.ds.depths_chaos_used_units.save_units, A1_130280.ds.depths_chaos_used_units, A0_130279.args
  local L12_130291, L13_130292 = A1_130280.ds.depths_chaos_used_units, A1_130280.ds.depths_chaos_map, A1_130280.ds.depths_chaos_map.prepear_points_rooms, A1_130280.ds.depths_chaos_map, A1_130280
  local L14_130293 = A1_130280.ds.depths_chaos_map.prepear_points_rooms, A1_130280.ds.depths_chaos_map, A1_130280, 1
  L14_130293(A1_130280.ds.depths_chaos_map, A1_130280, 1)
  local L15_130294 = A1_130280.ds.depths_chaos_map
end

L3_130271.execute_impl = L4_130272
return L3_130271
