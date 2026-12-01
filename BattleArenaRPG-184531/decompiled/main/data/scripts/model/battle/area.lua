local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.entity"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L3_2[L7_2] = L8_2
  end
  return L3_2
end

L3_1.create = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.unit = A1_2
  A0_2.timer = 0
  L3_2 = A1_2.self_camp
  A0_2.self_camp = L3_2
  L3_2 = A2_2.affected_camp
  A0_2.affect_camp = L3_2
  L3_2 = A2_2.position
  A0_2.position = L3_2
  L3_2 = A2_2.effect
  A0_2.effect = L3_2
  L3_2 = A2_2.effect_scale
  A0_2.effect_scale = L3_2
  L3_2 = A2_2.interval
  A0_2.interval = L3_2
  L3_2 = A2_2.time
  A0_2.time = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.select_target
  L3_2 = L3_2(L4_2)
  A0_2.target = L3_2
  L3_2 = A2_2.z
  A0_2.z = L3_2
  L3_2 = A2_2.reflection
  A0_2.reflection = L3_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.select_target = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = "Area"
  return L1_2
end

L3_1.name = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.terminate
  L2_2 = L1_2
  L3_2 = A0_2
  L2_2(L3_2)
end

L3_1.terminate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_9::
  L3_2 = A1_2
  L2_2 = A1_2.is_invulnerable
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.add_invulnerable_popup
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L3_1.take_effect_on = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.aoe
  if L1_2 then
    L1_2 = A0_2.aoe
    if 0 < L1_2 then
      L1_2 = A0_2.unit
      L1_2 = L1_2.battle
      L2_2 = L1_2
      L1_2 = L1_2.foreach_alive_unit
      L3_2 = A0_2.affect_camp
      L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
      for L4_2 in L1_2, L2_2, L3_2 do
        L5_2 = L4_2.buff_effects
        L5_2 = L5_2.untargetable
        if L5_2 then
        else
          L5_2 = L2_1.calc_distance_sq
          L6_2 = L4_2.position
          L7_2 = A0_2.position
          L5_2 = L5_2(L6_2, L7_2)
          L5_2 = L5_2 ^ 0.5
          L6_2 = A0_2.aoe
          if L5_2 < L6_2 then
            L7_2 = A0_2
            L6_2 = A0_2.take_effect_on
            L8_2 = L4_2
            L6_2(L7_2, L8_2)
          end
        end
      end
  end
  else
    L2_2 = A0_2
    L1_2 = A0_2.take_effect_on
    L3_2 = A0_2.target
    L1_2(L2_2, L3_2)
  end
end

L3_1.take_effect_at = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.terminate
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.timer
  L3_2 = A0_2.interval
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.take_effect_at
    L2_2(L3_2)
    A0_2.timer = 0
  end
  L2_2 = A0_2.timer
  L2_2 = L2_2 + A1_2
  A0_2.timer = L2_2
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.terminate
    L2_2(L3_2)
  end
end

L3_1.update = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.unit
  L1_2 = L1_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = A0_2.self_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.check_alive_ally = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.need_freeze
  if L1_2 then
    L1_2 = A0_2.unit
    L1_2 = L1_2.battle
    L1_2 = L1_2.freeze_level
    if 0 < L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.freeze
      L1_2(L2_2)
    end
  end
end

L3_1.on_battle_add = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_skill_interrupted = L4_1
return L3_1
