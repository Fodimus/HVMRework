local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_on
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.skill
  L3_2 = L3_2.unit
  L3_2 = L3_2.direction
  L4_2 = A1_2.skill
  L4_2 = L4_2.def
  L4_2 = L4_2.impact_effect
  L5_2 = A1_2.skill
  L5_2 = L5_2.def
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.Thunder_lightning_ult_explosion
  L5_2.impact_effect = L6_2
  L5_2 = A1_2.skill
  L5_2 = L5_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.skill
  L8_2 = L7_2
  L7_2 = L7_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    if L8_2 ~= A2_2 then
      L9_2 = Engine
      L9_2 = L9_2.vec_sub
      L10_2 = L8_2.position
      L11_2 = A2_2.position
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2[1]
      L10_2 = L10_2 * L3_2
      L9_2[1] = L10_2
      L10_2 = A1_2.skill
      L10_2 = L10_2.test_point_in_shape
      L11_2 = L9_2
      L12_2 = A1_2.skill
      L13_2 = L12_2
      L12_2 = L12_2.is_manual_aoe
      L12_2, L13_2 = L12_2(L13_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 then
        L10_2 = A1_2.skill
        L10_2.target = L8_2
        L10_2 = A1_2.skill
        L11_2 = L10_2
        L10_2 = L10_2.create_chain
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = L10_2.jumps_remaining
          L11_2 = L11_2 - 1
          L10_2.jumps_remaining = L11_2
          L10_2.source = A2_2
          L11_2 = A1_2.skill
          L11_2 = L11_2.unit
          L11_2 = L11_2.battle
          L12_2 = L11_2
          L11_2 = L11_2.add_chain
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
          L12_2 = L10_2
          L11_2 = L10_2.start
          L11_2(L12_2)
        end
      end
    end
  end
  L5_2 = A1_2.skill
  L5_2 = L5_2.def
  L5_2.impact_effect = L4_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.track_target
  if L3_2 then
    L3_2 = A1_2.track_target
    if A2_2 ~= L3_2 then
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = A2_2.buff_effects
  L3_2 = L3_2.untargetable
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = A2_2.radius
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = A1_2.velocity
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.skill
  L6_2 = L6_2.unit
  L6_2 = L6_2.battle
  L6_2 = L6_2.tick_interval
  L5_2 = L5_2 * L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 * 0.5
  L4_2 = A2_2.position
  L4_2 = L4_2[1]
  L5_2 = A2_2.prev_position
  L5_2 = L5_2[1]
  L6_2 = A1_2.position
  L6_2 = L6_2[1]
  L6_2 = L6_2 - L4_2
  L7_2 = A1_2.prev_position
  L7_2 = L7_2[1]
  L7_2 = L7_2 - L5_2
  if 0 < L6_2 and 0 < L7_2 then
    L6_2 = L6_2 - L3_2
    L7_2 = L7_2 - L3_2
  elseif L6_2 < 0 and L7_2 < 0 then
    L6_2 = L6_2 + L3_2
    L7_2 = L7_2 + L3_2
  end
  L8_2 = -L7_2
  L9_2 = L6_2 - L7_2
  L8_2 = L8_2 / L9_2
  if L8_2 < 0 or 1 < L8_2 then
    L9_2 = false
    return L9_2
  end
  return L8_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.hit
  L5_2 = L0_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.hit = L3_2
  L3_2 = override_method
  L4_2 = L2_2.collide_check
  L5_2 = L1_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.collide_check = L3_2
  L3_2 = A1_2.manual_target
  if not L3_2 then
    L3_2 = A1_2.target
  end
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = L2_2.position
  L5_2 = L5_2[1]
  L6_2 = L3_2.position
  L6_2 = L6_2[1]
  L5_2 = L5_2 - L6_2
  L6_2 = L2_2.velocity
  L6_2 = L6_2[1]
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L7_2 = L7_2.tick_interval
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 / L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.enable_track
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  if L4_2 < 1 then
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = L4_2
    L7_2 = 0.2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    L5_2 = Engine
    L5_2 = L5_2.vec_mult
    L6_2 = L2_2.velocity
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.velocity = L5_2
    L5_2 = L2_2.z_speed
    L5_2 = L5_2 * L4_2
    L2_2.z_speed = L5_2
  end
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_projectile
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = nil
  return L5_2
end

L3_1 = hero
L3_1 = L3_1.skills
L3_1 = L3_1.HeroThunder_ult
if L3_1 then
  L5_1 = L3_1
  L4_1 = L3_1.register_additional_effect
  L6_1 = Defs
  L6_1 = L6_1.effects
  L6_1 = L6_1.by_name
  L6_1 = L6_1.Thunder_lightning_ult_explosion
  L4_1(L5_1, L6_1)
  L4_1 = override_method
  L5_1 = L3_1.create_projectile
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.create_projectile = L4_1
end
