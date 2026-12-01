local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.position = L1_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.prev_position = L1_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.velocity = L1_2
  A0_2.direction = 1
  A0_2.radius = 1
  A0_2.frozen_model = false
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = "entity"
  return L1_2
end

L2_1.name = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.position
  L3_2 = A0_2.velocity
  L4_2 = L2_2[1]
  L5_2 = L3_2[1]
  L5_2 = L5_2 * A1_2
  L4_2 = L4_2 + L5_2
  L2_2[1] = L4_2
  L4_2 = L2_2[2]
  L5_2 = L3_2[2]
  L5_2 = L5_2 * A1_2
  L4_2 = L4_2 + L5_2
  L2_2[2] = L4_2
  L4_2 = L3_2[1]
  L5_2 = A0_2.direction
  L4_2 = L4_2 * L5_2
  if L4_2 < 0 then
    L4_2 = A0_2.direction
    L4_2 = L4_2 * -1
    A0_2.direction = L4_2
  end
end

L2_1.update = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.reset = L3_1

function L3_1(A0_2)
  local L1_2
  A0_2.terminated = true
end

L2_1.terminate = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.position
  L3_2 = L2_2[1]
  L4_2 = L2_2[2]
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = L1_1.stage_rect
  end
  L6_2 = A0_2.direction
  if L6_2 < 0 then
    L6_2 = L5_2.minX
  end
  L6_2 = L3_2 < L6_2
  return L6_2
end

L2_1.is_out_of_stage_dir = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.position
  L2_2 = L1_2[1]
  L3_2 = L1_2[2]
  L4_2 = L1_1.stage_rect
  L5_2 = L4_2.minX
  L5_2 = L2_2 < L5_2
  return L5_2
end

L2_1.is_out_of_stage = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.terminated
  if L1_2 then
    return
  end
  A0_2.frozen_model = true
  L1_2 = A0_2.frozen_actor
  if not L1_2 then
    A0_2.frozen_actor = true
    L1_2 = A0_2.delegate
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.freeze
      L1_2(L2_2)
    end
  end
end

L2_1.freeze = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  A0_2.frozen_model = false
  L2_2 = A0_2
  L1_2 = A0_2.unfreeze_ui
  L1_2(L2_2)
end

L2_1.unfreeze = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.frozen_actor
  if L1_2 then
    A0_2.frozen_actor = false
    L1_2 = A0_2.delegate
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.unfreeze
      L1_2(L2_2)
    end
  end
end

L2_1.unfreeze_ui = L3_1
L3_1 = math
L3_1 = L3_1.min
L4_1 = math
L4_1 = L4_1.max

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.stage_rect
  L3_2 = A0_2.position
  L4_2 = L3_1
  L5_2 = L4_1
  L6_2 = A1_2[1]
  L7_2 = L2_2.minX
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.maxX
  L4_2 = L4_2(L5_2, L6_2)
  L3_2[1] = L4_2
  L3_2 = A0_2.position
  L4_2 = L3_1
  L5_2 = L4_1
  L6_2 = A1_2[2]
  L7_2 = L2_2.minY
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.maxY
  L4_2 = L4_2(L5_2, L6_2)
  L3_2[2] = L4_2
end

L2_1.set_position = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.calc_distance_sq
  L3_2 = A0_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.radius
  L4_2 = A1_2.radius
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 ^ 2
  L3_2 = L2_2 < L3_2
  return L3_2
end

L2_1.check_collide = L5_1

function L5_1(A0_2, A1_2)
end

L2_1.handle_summon_unit_event = L5_1
return L2_1
