local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.passive_skill_list
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCatSpy_ult
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.name
    if L9_2 == "HeroCatSpy_pasv2" then
      L3_2.can_apply_skill5 = true
      L9_2 = L8_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L10_2 = L8_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[2]
      L11_2 = A1_2.level
      L11_2 = L11_2 - 1
      L10_2 = L10_2 * L11_2
      L9_2 = L9_2 + L10_2
      L3_2.extra_power = L9_2
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = A2_2
  L5_2 = A2_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A1_2.can_apply_skill5
    if L5_2 then
      L5_2 = A1_2.count
      if not L5_2 then
        L5_2 = 0
      end
      L5_2 = L5_2 + 1
      A1_2.count = L5_2
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.count
  if L6_2 then
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = A1_2.max_count
    L8_2 = A1_2.count
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroCatSpy_pasv2
    L8_2 = A1_2.extra_power
    L8_2 = L8_2 * L6_2
    L4_2 = L4_2 + L8_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = 413
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.add_buff
  L7_2 = L4_2
  L8_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.remove_buff_by_id
  L5_2 = 413
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L4_2 = L2_2.height
  L5_2 = L2_2.z_speed
  L6_2 = A1_2.def
  L6_2 = L6_2.tile_gravity
  L7_2 = 0.5 * L6_2
  L8_2 = L5_2
  L9_2 = L4_2
  L10_2 = L8_2 ^ 2
  L11_2 = 4 * L7_2
  L11_2 = L11_2 * L9_2
  L10_2 = L10_2 - L11_2
  L11_2 = -L8_2
  L12_2 = L10_2 ^ 0.5
  L11_2 = L11_2 - L12_2
  L12_2 = 2 * L7_2
  L11_2 = L11_2 / L12_2
  L12_2 = L3_2.position
  L13_2 = Engine
  L13_2 = L13_2.vec_sub
  L14_2 = L12_2
  L15_2 = A1_2.unit
  L15_2 = L15_2.position
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = Engine
  L14_2 = L14_2.vec_mult
  L15_2 = L13_2
  L16_2 = 1 / L11_2
  L14_2 = L14_2(L15_2, L16_2)
  L2_2.velocity = L14_2
  L14_2 = A1_2.target
  L14_2 = L14_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_projectile
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L14_2 = nil
  return L14_2
end

L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L0_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroCatSpy_ult
L7_1 = override_method
L8_1 = L6_1.power
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.power = L7_1
L7_1 = override_method
L8_1 = L6_1.take_effect_on
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.take_effect_on = L7_1
L7_1 = L6_1.def
L7_1 = L7_1.script_args
L7_1 = L7_1[1]
if not L7_1 then
  L7_1 = 1
end
L6_1.max_count = L7_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroCatSpy_atk2
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.start
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.start = L8_1
  L8_1 = override_method
  L9_1 = L7_1.finish
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.finish = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroCatSpy_atk3
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_projectile
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_projectile = L9_1
end
