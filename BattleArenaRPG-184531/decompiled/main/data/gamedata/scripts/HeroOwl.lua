local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 304

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.on_attack_frame_select_target
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2.manual_position
  if not L2_2 then
    L2_2 = A1_2.target
    L2_2 = L2_2.position
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.enchanted
  L6_2 = A1_2
  L5_2 = A1_2.select_force_target
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.buff_effects
    L10_2 = L10_2.untargetable
    if L10_2 then
    elseif L4_2 and L9_2 == L3_2 then
    else
      L10_2 = Engine
      L10_2 = L10_2.vec_sub
      L11_2 = L9_2.position
      L12_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2[1]
      L12_2 = A1_2.unit
      L12_2 = L12_2.direction
      L11_2 = L11_2 * L12_2
      L10_2[1] = L11_2
      L11_2 = A1_2.test_point_in_shape
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = L5_2 or L11_2
        if not L5_2 then
          L11_2 = L9_2
        end
        A1_2.target = L11_2
        L12_2 = A1_2
        L11_2 = A1_2.do_attack
        L11_2(L12_2)
      end
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.reset_unit_manually_casting
  L6_2(L7_2)
  L6_2 = A1_2.unit
  L7_2 = L6_2
  L6_2 = L6_2.set_mp
  L8_2 = A1_2.unit
  L8_2 = L8_2.mp
  L9_2 = A1_2.def
  L9_2 = L9_2.gain_mp
  L10_2 = A1_2.unit
  L10_2 = L10_2.battle
  L10_2 = L10_2.mp_bonus
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 + L9_2
  L6_2(L7_2, L8_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A2_2 then
    L4_2 = A2_2
    L3_2 = A2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_on
  L5_2 = A2_2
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.find_next_target
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.hit = L3_2
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroOwl_atk5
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

function L5_1(A0_2, A1_2)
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

L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroOwl_ult
L8_1 = L6_1
L7_1 = L6_1.register_additional_buff
L9_1 = L0_1
L7_1(L8_1, L9_1)
L7_1 = override_method
L8_1 = L6_1.on_attack_frame
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_attack_frame = L7_1
L7_1 = override_method
L8_1 = L6_1.create_chain
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.create_chain = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.delegate
  if L4_2 then
    L4_2 = A2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.make_visible
    L6_2 = {}
    L6_2.alpha = 0
    L6_2.time = 0.5
    L4_2(L5_2, L6_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.add_hide_hp
  L4_2(L5_2)
  L4_2 = A2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A2_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.Owl_funnel
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L7_2 = A2_2.direction
    L6_2.dir = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A2_2.funnel_effect = L4_2
  end
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L8_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.check_enough_enemies
  L5_2 = 1
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "not_enough_enemies"
    return L3_2, L4_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroOwl_atk3
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.Owl_funnel
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.can_cast_with_target
  L14_1 = L10_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.can_cast_with_target = L12_1
  L12_1 = override_method
  L13_1 = L11_1.create_projectile
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_projectile = L12_1
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L9_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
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

L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroOwl_atk5
if L6_1 and L13_1 then
  L14_1 = override_method
  L15_1 = L6_1.take_effect_on
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L6_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L12_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L6_1.interrupt
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L6_1.interrupt = L14_1
end
