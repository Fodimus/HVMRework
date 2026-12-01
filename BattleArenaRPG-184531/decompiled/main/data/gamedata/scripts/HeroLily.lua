local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = 4
  L3_2(L4_2, L5_2)
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = math
    L1_3 = L1_3.huge
    L2_3 = nil
    L3_3 = A0_3.skill
    L3_3 = L3_3.unit
    L3_3 = L3_3.battle
    L4_3 = L3_3
    L3_3 = L3_3.foreach_alive_unit
    L5_3 = A0_3.skill
    L6_3 = L5_3
    L5_3 = L5_3.target_camp
    L5_3, L6_3, L7_3, L8_3, L9_3 = L5_3(L6_3)
    L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    for L6_3 in L3_3, L4_3, L5_3 do
      L7_3 = A0_3.source
      if L6_3 == L7_3 then
      else
        L7_3 = L6_3.buff_effects
        L7_3 = L7_3.untargetable
        if L7_3 then
        else
          L7_3 = Engine
          L7_3 = L7_3.calc_distance_linear
          L8_3 = L6_3.position
          L9_3 = A0_3.source
          L9_3 = L9_3.position
          L7_3 = L7_3(L8_3, L9_3)
          if L1_3 < L7_3 then
          else
            L8_3 = A0_3.skill
            L8_3 = L8_3.min_range
            if L7_3 > L8_3 then
              L8_3 = A0_3.skill
              L8_3 = L8_3.max_range
              if L7_3 < L8_3 then
                L2_3 = L6_3
                L1_3 = L7_3
              end
            end
          end
        end
      end
    end
    return L2_3
  end
  
  L2_2.find_next_target = L3_2
  return L2_2
end

function L1_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.HeroLily_ult
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.create_projectile
  L5_1 = L0_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.create_projectile = L3_1
  L3_1 = override_method
  L4_1 = L2_1.calc_track_multiplier
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.calc_track_multiplier = L3_1
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.target
      L3_2 = L3_2.position
      L4_2 = {}
      L5_2 = L3_2[1]
      L6_2 = A1_2.target
      L6_2 = L6_2.direction
      L6_2 = 100 * L6_2
      L5_2 = L5_2 + L6_2
      L6_2 = L3_2[2]
      L4_2[1] = L5_2
      L4_2[2] = L6_2
      L5_2 = A1_2.unit
      L5_2 = L5_2.battle
      L5_2 = L5_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.Lily_lily
      L7_2.def = L8_2
      L7_2.origin = L4_2
      L8_2 = A1_2.unit
      L8_2 = L8_2.direction
      L7_2.dir = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      A1_2.lily = L5_2
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.lily
  if L2_2 then
    L2_2 = A1_2.lily
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.lily = nil
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.buff_def
  L2_2 = L2_2.PHYSICAL_ARMOR
  L3_2 = A1_2.unit
  L3_2 = L3_2.attribs_gs
  L3_2 = L3_2.PHYSICAL_ARMOR
  L3_2 = L2_2 * L3_2
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.time
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 * 0.1
  return L3_2
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroLily_atk2
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L10_1 = L10_1.Lily_lily
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.start
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.start = L8_1
  L8_1 = override_method
  L9_1 = L7_1.interrupt
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.interrupt = L8_1
  L8_1 = override_method
  L9_1 = L7_1.do_attack
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.do_attack = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroLily_atk3
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.calc_gs
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.calc_gs = L9_1
end
