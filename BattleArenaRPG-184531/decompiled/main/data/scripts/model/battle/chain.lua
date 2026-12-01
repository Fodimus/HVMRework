local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.skill = A1_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  A0_2.battle = L2_2
  L2_2 = A1_2.target
  A0_2.target = L2_2
  L2_2 = A1_2.unit
  A0_2.source = L2_2
  L2_2 = A1_2.unit
  A0_2.caster = L2_2
  L2_2 = A1_2.def
  A0_2.skill_def = L2_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.self_camp
  A0_2.self_camp = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.affected_camp
  L2_2 = L2_2(L3_2)
  A0_2.affect_camp = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.save_launch_point
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.chain_jumps
  A0_2.jumps_remaining = L2_2
  A0_2.jump_timer = 0
  L2_2 = {}
  A0_2.affect_times = L2_2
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
  L2_2 = A0_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.name
  L1_2 = L1_2 .. L2_2
  return L1_2
end

L3_1.name = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.skill
  L2_2 = L1_2
  L1_2 = L1_2.get_launch_point
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.skill
  L3_2 = L3_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_runtime_scale
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2 / L4_2
  L5_2 = L1_2[1]
  L6_2 = A0_2.skill
  L6_2 = L6_2.unit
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
  A0_2.launch_point = L7_2
end

L3_1.save_launch_point = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
  L2_2 = A0_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.chain_gap
  L3_2 = A0_2.skill
  L3_2 = L3_2.unit
  L3_2 = L3_2.speeder
  if not L3_2 then
    L3_2 = 1
  end
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2 + L2_2
  A0_2.jump_timer = L1_2
  A0_2.damage = true
  L1_2 = A0_2.skill
  L1_2 = L1_2.def
  L1_2 = L1_2.chain_effect
  if L1_2 then
    L1_2 = A0_2.skill
    L1_2 = L1_2.unit
    L1_2 = L1_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.add_chain_effect
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end

L3_1.jump = L4_1
L4_1 = 70
L5_1 = math
L5_1 = L5_1.abs

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = math
  L2_2 = L2_2.huge
  L3_2 = math
  L3_2 = L3_2.huge
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = nil
  L3_2 = A0_2.skill
  L3_2 = L3_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.skill
  L6_2 = L5_2
  L5_2 = L5_2.target_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A0_2.source
    if L6_2 == L7_2 then
    else
      L7_2 = L6_2.buff_effects
      L7_2 = L7_2.untargetable
      if L7_2 then
      else
        L7_2 = A0_2.affect_times
        L7_2 = L7_2[L6_2]
        if not L7_2 then
          L7_2 = 0
        end
        L8_2 = L1_2[1]
        if L7_2 > L8_2 then
        else
          L8_2 = L2_1.calc_distance_linear
          L9_2 = L6_2.position
          L10_2 = A0_2.source
          L10_2 = L10_2.position
          L8_2 = L8_2(L9_2, L10_2)
          L9_2 = L4_1
          L8_2 = L8_2 - L9_2
          L9_2 = L1_2[2]
          if L8_2 > L9_2 then
          else
            L9_2 = A0_2.skill
            L9_2 = L9_2.min_range
            if L8_2 > L9_2 then
              L9_2 = A0_2.skill
              L9_2 = L9_2.max_range
              if L8_2 < L9_2 then
                L2_2 = L6_2
                L9_2 = {}
                L10_2 = L7_2
                L11_2 = L8_2
                L9_2[1] = L10_2
                L9_2[2] = L11_2
                L1_2 = L9_2
              end
            end
          end
        end
      end
    end
  end
  return L2_2
end

L3_1.find_next_target = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.terminate
  L2_2 = L1_2
  L3_2 = A0_2
  L2_2(L3_2)
end

L3_1.terminate = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
  L2_2 = A0_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.aoe_origin
  if L2_2 ~= "" then
    L3_2 = A0_2.skill
    L4_2 = L3_2
    L3_2 = L3_2.take_effect_at
    L5_2 = A1_2.position
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = A0_2.skill
    L4_2 = L3_2
    L3_2 = L3_2.take_effect_on
    L5_2 = A1_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2.affect_times
  L4_2 = A0_2.affect_times
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A1_2] = L4_2
end

L3_1.hit = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  A0_2.damage = nil
  L2_2 = A0_2
  L1_2 = A0_2.terminate
  L1_2(L2_2)
end

L3_1.on_skill_interrupted = L6_1
return L3_1
