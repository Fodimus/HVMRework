local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.battle.battle"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2)
  local L1_2
end

L3_1.process_end_conditions = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = 0
  L3_2 = 0
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = L1_1.camp
  L6_2 = L6_2.both
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.position
    L8_2 = L8_2[1]
    L1_2 = L1_2 + L8_2
    L8_2 = L7_2.position
    L8_2 = L8_2[2]
    L2_2 = L2_2 + L8_2
    L3_2 = L3_2 + 1
  end
  L1_2 = L1_2 / L3_2
  L2_2 = L2_2 / L3_2
  L4_2 = L2_1.stage_rect
  L4_2 = L4_2.maxX
  L5_2 = L2_1.stage_rect
  L5_2 = L5_2.minX
  L4_2 = L4_2 - L5_2
  L5_2 = {}
  L6_2 = L4_2 / 2
  L6_2 = L1_2 - L6_2
  L5_2.minX = L6_2
  L6_2 = L4_2 / 2
  L6_2 = L1_2 + L6_2
  L5_2.maxX = L6_2
  L6_2 = L2_1.stage_rect
  L6_2 = L6_2.minY
  L5_2.minY = L6_2
  L6_2 = L2_1.stage_rect
  L6_2 = L6_2.maxY
  L5_2.maxY = L6_2
  A0_2.stage_rect = L5_2
end

L3_1.update_stage_rect = L4_1
return L3_1
