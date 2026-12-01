local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = {}
L1_1 = {}
L2_1 = 0
L3_1 = 0
L1_1[1] = L2_1
L1_1[2] = L3_1
L2_1 = {}
L3_1 = -19
L4_1 = 5
L2_1[1] = L3_1
L2_1[2] = L4_1
L3_1 = {}
L4_1 = 5
L5_1 = -14
L3_1[1] = L4_1
L3_1[2] = L5_1
L0_1[1] = L1_1
L0_1[2] = L2_1
L0_1[3] = L3_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A1_2.attack_counter
  L2_2 = 9.1 - L2_2
  L2_2 = L2_2 / 5
  L2_2 = L2_2 + 1
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2
    L8_2 = A1_2
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.height
    L9_2 = L7_2.z_speed
    L10_2 = A1_2.def
    L10_2 = L10_2.tile_gravity
    L11_2 = 0.5 * L10_2
    L12_2 = L9_2
    L13_2 = L8_2
    L14_2 = L12_2 ^ 2
    L15_2 = 4 * L11_2
    L15_2 = L15_2 * L13_2
    L14_2 = L14_2 - L15_2
    L15_2 = -L12_2
    L16_2 = L14_2 ^ 0.5
    L15_2 = L15_2 - L16_2
    L16_2 = 2 * L11_2
    L15_2 = L15_2 / L16_2
    if 1 < L6_2 then
      L17_2 = A1_2
      L16_2 = A1_2.select_target
      L16_2(L17_2)
    end
    L16_2 = A1_2.target
    if L16_2 then
      L16_2 = A1_2.target
      L16_2 = L16_2.position
      if L16_2 then
        goto lbl_40
      end
    end
    L16_2 = A1_2.manual_position
    ::lbl_40::
    if L16_2 then
      L17_2 = {}
      L18_2 = L16_2[1]
      L19_2 = L0_1[L6_2]
      L19_2 = L19_2[1]
      L20_2 = A1_2.unit
      L21_2 = L20_2
      L20_2 = L20_2.get_init_dir
      L20_2 = L20_2(L21_2)
      L19_2 = L19_2 * L20_2
      L18_2 = L18_2 + L19_2
      L19_2 = L16_2[2]
      L20_2 = L0_1[L6_2]
      L20_2 = L20_2[2]
      L19_2 = L19_2 + L20_2
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L18_2 = Engine
      L18_2 = L18_2.vec_sub
      L19_2 = L17_2
      L20_2 = A1_2.unit
      L20_2 = L20_2.position
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = Engine
      L19_2 = L19_2.vec_mult
      L20_2 = L18_2
      L21_2 = 1 / L15_2
      L19_2 = L19_2(L20_2, L21_2)
      L7_2.velocity = L19_2
      L19_2 = A1_2.unit
      L19_2 = L19_2.battle
      L20_2 = L19_2
      L19_2 = L19_2.add_projectile
      L21_2 = L7_2
      L19_2(L20_2, L21_2)
    end
  end
  L3_2 = nil
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = 9
  return L2_2
end

L3_1 = hero
L3_1 = L3_1.skills
L3_1 = L3_1.HeroArrow_ult
if L3_1 then
  L4_1 = override_method
  L5_1 = L3_1.create_projectile
  L6_1 = L1_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.create_projectile = L4_1
  L4_1 = override_method
  L5_1 = L3_1.calc_events_multiplier
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.calc_events_multiplier = L4_1
end
