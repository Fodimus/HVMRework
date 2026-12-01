local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 304

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L11_2 = {}
  L12_2 = A1_2.target
  L12_2 = L12_2.position
  L12_2 = L12_2[1]
  L13_2 = A1_2.target
  L13_2 = L13_2.position
  L13_2 = L13_2[2]
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = Engine
  L12_2 = L12_2.vec_sub
  L13_2 = L11_2
  L14_2 = A1_2.unit
  L14_2 = L14_2.position
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = Engine
  L13_2 = L13_2.vec_mult
  L14_2 = L12_2
  L15_2 = 1 / L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L2_2.velocity = L13_2
  L13_2 = A1_2.unit
  L13_2 = L13_2.battle
  L14_2 = L13_2
  L13_2 = L13_2.add_projectile
  L15_2 = L2_2
  L13_2(L14_2, L15_2)
  L13_2 = nil
  return L13_2
end

L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.HeroDawn_atk2
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.create_projectile
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.create_projectile = L3_1
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.direction
  L5_2 = 380 * L4_2
  L5_2 = 400 + L5_2
  L6_2 = 0
  L7_2 = A1_2.manual_position
  if L7_2 then
    L7_2 = A1_2.manual_target
    if L7_2 then
      L7_2 = A1_2.manual_target
      L7_2 = L7_2.position
      L7_2 = L7_2[1]
      if L7_2 then
        goto lbl_27
        L6_2 = L7_2 or L6_2
      end
    end
    L7_2 = A1_2.unit
    L7_2 = L7_2.position
    L7_2 = L7_2[1]
    L8_2 = L4_2 * 150
    L6_2 = L7_2 + L8_2
    ::lbl_27::
  else
    L7_2 = A1_2.target
    if L7_2 then
      L7_2 = A1_2.target
      L7_2 = L7_2.position
      L6_2 = L7_2[1]
    end
  end
  L7_2 = L5_2 - L6_2
  L7_2 = L7_2 / 5
  L8_2 = {}
  L9_2 = {}
  L10_2 = L6_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = L6_2 + L7_2
  L12_2 = -20
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = 2 * L7_2
  L12_2 = L6_2 + L12_2
  L13_2 = 10
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = {}
  L13_2 = 3 * L7_2
  L13_2 = L6_2 + L13_2
  L14_2 = -40
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = {}
  L14_2 = 4 * L7_2
  L14_2 = L6_2 + L14_2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L14_2 = {}
  L15_2 = 5 * L7_2
  L15_2 = L6_2 + L15_2
  L16_2 = -30
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  A1_2.rocket_position = L8_2
  L8_2 = {}
  L9_2 = {}
  L10_2 = 1
  L11_2 = 5
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = 4
  L12_2 = 3
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = 2
  L13_2 = 6
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  A1_2.rocket_for_event = L8_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.attack_counter
  if L2_2 < 4 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.battle
    L2_2 = L2_2.delegate
    if L2_2 then
      L3_2 = ipairs
      L4_2 = A1_2.rocket_for_event
      L5_2 = A1_2.attack_counter
      L4_2 = L4_2[L5_2]
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L2_2
        L8_2 = L2_2.add_effect
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L12_2 = "Dawn_ult_explosion_"
        L13_2 = L6_2
        L12_2 = L12_2 .. L13_2
        L11_2 = L11_2[L12_2]
        L10_2.def = L11_2
        L11_2 = A1_2.rocket_position
        L11_2 = L11_2[L7_2]
        L10_2.origin = L11_2
        L11_2 = A1_2.unit
        L11_2 = L11_2.direction
        L10_2.dir = L11_2
        L8_2(L9_2, L10_2)
      end
    end
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
    A1_2.rocket_position = nil
    A1_2.rocket_for_event = nil
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroDawn_atk5
  if L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L0_1
    L5_2 = L5_2[L6_2]
    L6_2 = A1_2.unit
    L7_2 = L6_2
    L6_2 = L6_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = L4_2
    L6_2 = L4_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.remove_buff_by_id
  L6_2 = L0_1
  L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroDawn_ult
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.Dawn_ult_explosion_1
  L10_1(L11_1, L12_1)
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.Dawn_ult_explosion_2
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.start
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.start = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
  L10_1 = override_method
  L11_1 = L9_1.calc_events_multiplier
  L12_1 = L8_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.calc_events_multiplier = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroDawn_atk5
if L9_1 and L10_1 then
  L12_1 = L9_1
  L11_1 = L9_1.register_additional_buff
  L13_1 = L0_1
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L9_1.take_effect_on
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L9_1.interrupt
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.interrupt = L11_1
end
