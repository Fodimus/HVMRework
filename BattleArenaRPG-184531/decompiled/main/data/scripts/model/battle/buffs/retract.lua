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

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = L2_1
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = A5_2
  L14_2 = A6_2
  return L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
end

L2_1.create = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2
  L8_2 = L2_1.baseclass
  L8_2 = L8_2._init
  L9_2 = A0_2
  L10_2 = A1_2
  L11_2 = A2_2
  L12_2 = A3_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  A0_2.offset = A4_2
  A0_2.target = A5_2
  A0_2.target_position = A7_2
  L8_2 = A6_2 or L8_2
  if not A6_2 then
    L8_2 = 1
  end
  A0_2.speed_mod = L8_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.def
  L3_2 = L3_2.walk_speed
  L4_2 = A1_2[1]
  L5_2 = L2_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2[2]
  L6_2 = L2_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 - L6_2
  L6_2 = A0_2.speed_mod
  L7_2 = math
  L7_2 = L7_2.sqrt
  L8_2 = L4_2 * L4_2
  L9_2 = L5_2 * L5_2
  L8_2 = L8_2 + L9_2
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 / L7_2
  L7_2 = L2_2.walk_velocity
  L8_2 = L4_2 * L6_2
  L8_2 = L8_2 * L3_2
  L7_2[1] = L8_2
  L7_2 = L2_2.walk_velocity
  L8_2 = L5_2 * L6_2
  L8_2 = L8_2 * L3_2
  L7_2[2] = L8_2
  L8_2 = L2_2
  L7_2 = L2_2.update_velocity
  L7_2(L8_2)
end

L2_1.do_retraction = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A0_2.unit
  L3_2 = L3_2.position
  L3_2 = L3_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.offset
  if L2_2 > L3_2 then
    A0_2._dist = 1
    L3_2 = A0_2
    L2_2 = A0_2.do_retraction
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._dist
    if L2_2 ~= 1 then
      L2_2 = math
      L2_2 = L2_2.abs
      L3_2 = A0_2.unit
      L3_2 = L3_2.position
      L3_2 = L3_2[2]
      L4_2 = A1_2[2]
      L3_2 = L3_2 - L4_2
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2.offset
      if L2_2 > L3_2 then
        A0_2._dist = 0
        L3_2 = A0_2
        L2_2 = A0_2.do_retraction
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
    end
    else
      L2_2 = A0_2.unit
      L3_2 = L2_2
      L2_2 = L2_2.remove_buff
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
      L2_2 = A0_2.unit
      L3_2 = L2_2
      L2_2 = L2_2.do_idle
      L2_2(L3_2)
    end
  end
end

L2_1.walk_by_retraction = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2
  L1_2 = L1_2.is_invulnerable
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.remove_buff
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.do_idle
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.building
  if not L2_2 then
    L2_2 = A0_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.is_stable
    L2_2 = L2_2(L3_2)
  end
  if L2_2 then
    L3_2 = A0_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.do_idle
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.unit
  L3_2 = L3_2.current_skill
  if L3_2 then
    L3_2 = A0_2.unit
    L3_2 = L3_2.current_skill
    L4_2 = L3_2
    L3_2 = L3_2.interrupt
    L3_2(L4_2)
  end
  L3_2 = A0_2.target_position
  if not L3_2 then
    L4_2 = A0_2.target
    if not L4_2 then
      return
    end
    L4_2 = A0_2.target
    L3_2 = L4_2.position
  end
  L5_2 = A0_2
  L4_2 = A0_2.walk_by_retraction
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L2_1.process_retraction = L3_1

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
      L2_2 = A0_2.process_retraction
      L2_2(L3_2)
    end
  end
end

L2_1.update = L3_1
return L2_1
