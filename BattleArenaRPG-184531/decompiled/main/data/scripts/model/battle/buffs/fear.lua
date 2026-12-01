local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buff"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L2_1
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2, L8_2)
end

L2_1.create = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L2_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.direction = A4_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 65
  L3_2 = A0_2.unit
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = L3_2.position
  L5_2 = L5_2[1]
  L6_2 = A1_2[1]
  L5_2 = L5_2 - L6_2
  L4_2 = L4_2(L5_2)
  if L2_2 < L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.do_walk
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  else
    L5_2 = L3_2
    L4_2 = L3_2.do_idle
    L4_2(L5_2)
  end
end

L2_1.walk_by_fear = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.buff_effects
  L2_2 = L2_2.building
  if not L2_2 then
    L2_2 = L1_2.buff_effects
    L2_2 = L2_2.immoblilize
  end
  L3_2 = L1_2._fear_borders
  if not L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.get_battle_borders
    L3_2 = L3_2(L4_2)
  end
  L1_2._fear_borders = L3_2
  if L2_2 then
    L5_2 = L1_2
    L4_2 = L1_2.do_idle
    L4_2(L5_2)
  else
    L4_2 = {}
    L5_2 = L3_2.maxX
    L6_2 = L3_2.minX
    L5_2 = L5_2 + L6_2
    L6_2 = L1_2.self_camp
    L6_2 = 1 - L6_2
    L5_2 = L5_2 * L6_2
    L5_2 = L5_2 / 2
    L6_2 = L1_2.position
    L6_2 = L6_2[2]
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L5_2 = A0_2.direction
    if L5_2 then
      L5_2 = {}
      L6_2 = L3_2.maxX
      L7_2 = L3_2.minX
      L6_2 = L6_2 + L7_2
      L7_2 = A0_2.direction
      L7_2 = 1 - L7_2
      L6_2 = L6_2 * L7_2
      L6_2 = L6_2 / 2
      L7_2 = L1_2.position
      L7_2 = L7_2[2]
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2 = L5_2
    end
    L6_2 = A0_2
    L5_2 = A0_2.walk_by_fear
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = L1_2
  L4_2 = L1_2.is_out_of_view
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_2.maxY
    L5_2 = L3_2.minY
    L7_2 = A0_2
    L6_2 = A0_2.walk_by_fear
    L8_2 = {}
    L9_2 = L3_2.maxX
    L10_2 = L3_2.minX
    L9_2 = L9_2 + L10_2
    L9_2 = L9_2 / 2
    L10_2 = L4_2 or L10_2
    if not L4_2 then
      L10_2 = 0
    end
    L11_2 = L5_2 or L11_2
    if not L5_2 then
      L11_2 = 0
    end
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 / 2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L6_2(L7_2, L8_2)
  end
end

L2_1.process_fear = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.on_added
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L1_2.current_skill
  if L2_2 then
    L2_2 = L1_2.current_skill
    L3_2 = L2_2
    L2_2 = L2_2.interrupt
    L2_2(L3_2)
  end
end

L2_1.on_added = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.unit
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.on_removed
  L3_2 = A0_2
  L2_2(L3_2)
  L1_2._fear_borders = nil
end

L2_1.on_removed = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.timer
  if L2_2 then
    L2_2 = A0_2.timer
    L2_2 = L2_2 - A1_2
    A0_2.timer = L2_2
    L2_2 = A0_2.timer
    if L2_2 < 0 then
      L2_2 = A0_2.unit
      L3_2 = L2_2
      L2_2 = L2_2.remove_buff
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.process_fear
      L2_2(L3_2)
    end
  end
end

L2_1.update = L3_1
return L2_1
