local L0_131954, L6_131960 = require, "utils.common"
L0_131954 = L0_131954(L6_131960)
L6_131960 = require
local L6_131960, L2_131956 = L6_131960("model.commands.base"), "model.commands.base"
L2_131956 = require
local L2_131956, L3_131957 = L2_131956("model.defs"), "model.defs"
L3_131957 = require
L3_131957 = L3_131957("model.constants")
local L4_131958 = L0_131954.class, L6_131960
local L4_131958, L5_131959 = L4_131958(L6_131960), L6_131960
L5_131959 = {}
L5_131959.level = {
  type = "id",
  table = "relic_cube_levels",
  key = "level"
}
L4_131958.arguments_def = L5_131959

function L5_131959(A0_131961, A1_131962)
  local L3_131963 = L4_131958.baseclass._init, A0_131961, "get_relic_craft"
  local L4_131964 = A0_131961, "get_relic_craft", A1_131962
  L3_131963(L4_131964, "get_relic_craft", A1_131962)
  local L5_131965 = "get_relic_craft"
end

L4_131958._init = L5_131959

function L5_131959(A0_131966, A1_131967)
  local L2_131968, L3_131969 = A1_131967.ds.relic_cube.get_active, A1_131967.ds.relic_cube, A1_131967.exec_time
  L2_131968, L3_131969 = L2_131968(L3_131969, A1_131967.exec_time)
  if L2_131968 ~= A0_131966.args.level then
    A0_131966.throw("invalid level")
  end
  if L3_131969 ~= L3_131957.relic_cube_state.complete then
    A0_131966.throw("invalid state")
  end
  local L4_131970 = A1_131967.ds.relic_cube.dump, A1_131967.ds.relic_cube, L2_131968
  L4_131970 = L4_131970(A1_131967.ds.relic_cube, L2_131968)
  A0_131966.rewards = {L4_131970}
  A0_131966:add_item(A1_131967, L4_131970)
  local L8_131974 = A0_131966.add_item
  L8_131974 = A1_131967.ds
  L8_131974 = L8_131974.relic_cube
  L8_131974 = L8_131974.reset
  local L6_131972 = L8_131974, L2_131968
  L8_131974(L6_131972, L2_131968)
  local L7_131973 = L2_131968
end

L4_131958.execute_impl = L5_131959
return L4_131958
