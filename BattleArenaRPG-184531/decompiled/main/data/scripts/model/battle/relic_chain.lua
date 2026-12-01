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

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L5_2 = L3_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L5_2(L6_2)
  A0_2.relic = A1_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  A0_2.battle = L5_2
  L5_2 = A1_2.unit
  A0_2.caster = L5_2
  L5_2 = A1_2.unit
  A0_2.source = L5_2
  A0_2.target = A2_2
  A0_2.skill_def = A4_2
  L5_2 = A4_2.jump_gap
  if not L5_2 then
    L5_2 = 50
  end
  A0_2.jump_gap = L5_2
  L5_2 = A0_2.skill_def
  L5_2 = L5_2.chain_jumps
  A0_2.jumps_remaining = L5_2
  L5_2 = A0_2.skill_def
  L5_2 = L5_2.time
  A0_2.time = L5_2
  A0_2.jump_timer = 0
  A0_2.targets = A3_2
  L5_2 = A4_2.start_position
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.save_launch_point
    L5_2 = L5_2(L6_2)
  end
  A0_2.launch_point = L5_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.jump
  L1_2(L2_2)
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = "chain "
  L2_2 = A0_2.relic
  L2_2 = L2_2.def
  L2_2 = L2_2.name
  L1_2 = L1_2 .. L2_2
  return L1_2
end

L3_1.name = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_launch_point
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.caster
  L4_2 = L3_2
  L3_2 = L3_2.get_runtime_scale
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2 / L4_2
  L5_2 = L1_2[1]
  L6_2 = A0_2.caster
  L6_2 = L6_2.position
  L6_2 = L6_2[1]
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 / L3_2
  L6_2 = {}
  L7_2 = L5_2
  L8_2 = L1_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L6_2
  L9_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  return L7_2
end

L3_1.save_launch_point = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0.09
  L2_2 = {}
  L3_2 = 0
  L4_2 = 75 * L1_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.caster
  L4_2 = L3_2
  L3_2 = L3_2.get_runtime_scale
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = A0_2.caster
  L6_2 = L5_2
  L5_2 = L5_2.get_unit_scale
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.caster
  L7_2 = L7_2.position
  L7_2 = L7_2[1]
  L8_2 = L2_2[1]
  L8_2 = L8_2 * L3_2
  L8_2 = L8_2 * L5_2
  L7_2 = L7_2 + L8_2
  L8_2 = A0_2.caster
  L8_2 = L8_2.position
  L8_2 = L8_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = L2_2[2]
  L7_2 = L7_2 * L4_2
  L7_2 = L7_2 * L5_2
  L8_2 = L6_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L3_1.get_launch_point = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.terminate
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.jump_timer
  L2_2 = L2_2 - A1_2
  A0_2.jump_timer = L2_2
  L2_2 = A0_2.damage
  if L2_2 then
    A0_2.damage = nil
    L3_2 = A0_2
    L2_2 = A0_2.hit
    L4_2 = A0_2.target
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.jump_timer
  if L2_2 <= 0 then
    L2_2 = A0_2.jumps_remaining
    if 0 < L2_2 then
      L2_2 = A0_2.target
      A0_2.source = L2_2
      L3_2 = A0_2
      L2_2 = A0_2.find_next_target
      L2_2 = L2_2(L3_2)
      A0_2.target = L2_2
      L2_2 = A0_2.target
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.jump
        L2_2(L3_2)
        return
      end
    end
    L3_2 = A0_2
    L2_2 = A0_2.terminate
    L2_2(L3_2)
  end
end

L3_1.update = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.jumps_remaining
  L1_2 = L1_2 - 1
  A0_2.jumps_remaining = L1_2
  L1_2 = A0_2.jump_timer
  L2_2 = A0_2.skill_def
  L2_2 = L2_2.chain_gap
  L3_2 = A0_2.caster
  L3_2 = L3_2.speeder
  if not L3_2 then
    L3_2 = 1
  end
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2 + L2_2
  A0_2.jump_timer = L1_2
  A0_2.damage = true
  L1_2 = A0_2.skill_def
  L1_2 = L1_2.chain_effect
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.add_chain_effect
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end

L3_1.jump = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.targets
  if L1_2 then
    L1_2 = A0_2.targets
    L1_2 = #L1_2
    if L1_2 ~= 0 then
      goto lbl_10
    end
  end
  L1_2 = nil
  do return L1_2 end
  ::lbl_10::
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.targets
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.source
    if L6_2 ~= L7_2 then
      L7_2 = L6_2.buff_effects
      L7_2 = L7_2.untargetable
      if not L7_2 then
        L7_2 = L6_2.chain_affect_time
        if not L7_2 then
          L7_2 = 0
        end
        L6_2.chain_affect_time = L7_2
        L7_2 = L2_1.calc_distance_linear
        L8_2 = L6_2.position
        L9_2 = A0_2.source
        L9_2 = L9_2.position
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.chain_distance = L7_2
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.chain_affect_time
    L3_3 = A1_3.chain_affect_time
    if L2_3 == L3_3 then
      L2_3 = A0_3.chain_distance
      L3_3 = A1_3.chain_distance
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.chain_affect_time
    L3_3 = A1_3.chain_affect_time
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = L1_2[1]
  if L2_2 then
    L3_2 = L2_2.chain_affect_time
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 + 1
    L2_2.chain_affect_time = L3_2
  end
  return L2_2
end

L3_1.find_next_target = L4_1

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
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = A0_2.skill_def
  L2_2 = L2_2.impact_effect
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.add_effect
    L4_2 = {}
    L5_2 = A0_2.skill_def
    L5_2 = L5_2.impact_effect
    L4_2.def = L5_2
    L2_2(L3_2, L4_2)
  end
end

L3_1.hit = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  A0_2.damage = nil
  L2_2 = A0_2
  L1_2 = A0_2.terminate
  L1_2(L2_2)
end

L3_1.on_skill_interrupted = L4_1
return L3_1
