local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_at
  L5_2 = A1_2.aim_position
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.affect_times
  L4_2 = A1_2.affect_times
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A2_2] = L4_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.skill
  L3_2 = L2_2
  L2_2 = L2_2.take_effect_at
  L4_2 = A1_2.aim_position
  L2_2(L3_2, L4_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.height
  L4_2 = L2_2.z_speed
  L5_2 = A1_2.def
  L5_2 = L5_2.tile_gravity
  L6_2 = 0.5 * L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  L9_2 = L7_2 ^ 2
  L10_2 = 4 * L6_2
  L10_2 = L10_2 * L8_2
  L9_2 = L9_2 - L10_2
  L10_2 = -L7_2
  L11_2 = L9_2 ^ 0.5
  L10_2 = L10_2 - L11_2
  L11_2 = 2 * L6_2
  L10_2 = L10_2 / L11_2
  L11_2 = A1_2.manual_position
  if not L11_2 then
    L11_2 = A1_2.target
    L11_2 = L11_2.position
  end
  L2_2.aim_position = L11_2
  L11_2 = Engine
  L11_2 = L11_2.vec_sub
  L12_2 = L2_2.aim_position
  L13_2 = A1_2.unit
  L13_2 = L13_2.position
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = Engine
  L12_2 = L12_2.vec_mult
  L13_2 = L11_2
  L14_2 = 1 / L10_2
  L12_2 = L12_2(L13_2, L14_2)
  L2_2.velocity = L12_2
  L12_2 = override_method
  L13_2 = L2_2.hit
  L14_2 = L0_1
  L12_2 = L12_2(L13_2, L14_2)
  L2_2.hit = L12_2
  L12_2 = override_method
  L13_2 = L2_2.take_effect_at_position
  L14_2 = L1_1
  L12_2 = L12_2(L13_2, L14_2)
  L2_2.take_effect_at_position = L12_2
  return L2_2
end

L3_1 = hero
L3_1 = L3_1.skills
L3_1 = L3_1.HeroDestroyer_ult
if L3_1 then
  L4_1 = override_method
  L5_1 = L3_1.create_projectile
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.create_projectile = L4_1
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.1
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.PHYSICAL_ARMOR
  L3_2 = -L3_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs_gs
  L4_2 = L4_2.PHYSICAL_ARMOR
  L3_2 = L3_2 * L4_2
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.time
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 * L2_2
  return L3_2
end

L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroDestroyer_atk3
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.calc_gs
  L8_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.calc_gs = L6_1
end
