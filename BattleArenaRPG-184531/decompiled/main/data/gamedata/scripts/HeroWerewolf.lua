local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  return L2_2
end

function L1_1(A0_2, A1_2)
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
  return L2_2
end

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

L3_1 = {}
L4_1 = 0.65
L5_1 = 0.75
L6_1 = 0.85
L7_1 = 1
L3_1[1] = L4_1
L3_1[2] = L5_1
L3_1[3] = L6_1
L3_1[4] = L7_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.jumps
  L4_2 = L3_1[L4_2]
  L3_2 = L3_2 * L4_2
  return L3_2
end

L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroWerewolf_atk2
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.create_projectile
  L8_1 = L0_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_projectile = L6_1
end
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroWerewolf_atk3
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.create_projectile
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_projectile = L7_1
  L7_1 = override_method
  L8_1 = L6_1.calc_track_multiplier
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.calc_track_multiplier = L7_1
  L7_1 = override_method
  L8_1 = L6_1.power
  L9_1 = L4_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.power = L7_1
end
