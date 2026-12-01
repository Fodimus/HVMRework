local L0_133119, L4_133123 = require, "utils.common"
L0_133119 = L0_133119(L4_133123)
L4_133123 = require
L4_133123 = L4_133123("model.commands.base")
local L2_133121 = L0_133119.class, L4_133123
local L2_133121, L3_133122 = L2_133121(L4_133123), L4_133123

function L3_133122(A0_133124, A1_133125)
  local L3_133126 = L2_133121.baseclass._init, A0_133124, "open_free_pair_chest"
  local L4_133127 = A0_133124, "open_free_pair_chest", A1_133125
  L3_133126(L4_133127, "open_free_pair_chest", A1_133125)
  local L5_133128 = "open_free_pair_chest"
end

L2_133121._init = L3_133122
L3_133122 = {}
L3_133122.chest_id = {type = "number"}
L2_133121.arguments_def = L3_133122

function L3_133122(A0_133129, A1_133130)
  local L2_133131
  L2_133131 = A1_133130.ds
  L2_133131 = L2_133131.pair_chests
  L2_133131 = L2_133131[A0_133129.args.chest_id]
  if not L2_133131:is_free() then
    A0_133129.throw("chest is not free")
  end
  local L3_133132, L4_133133 = L2_133131.is_available_to_get_now, L2_133131, A1_133130.exec_time
  L3_133132, L4_133133 = L3_133132(L4_133133, A1_133130.exec_time)
  if not L3_133132 then
    A0_133129.throw("chest is not available: " .. L4_133133)
  end
  local L5_133134, L6_133135 = L2_133131.on_chest_got, L2_133131, A1_133130.exec_time
  local L7_133136 = A1_133130.exec_time, true
  L5_133134(L6_133135, L7_133136, true)
  local L8_133137 = true
end

L2_133121.execute_impl = L3_133122
return L2_133121
