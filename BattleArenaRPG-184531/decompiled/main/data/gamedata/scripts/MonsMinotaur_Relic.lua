local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.shield_effect
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.Shield_physic
    L5_2.def = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.shield_effect = L3_2
  end
  L3_2 = A1_2.heart_effect
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroHeartbreaker_heart
    L5_2.def = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.heart_effect = L3_2
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.shield_effect
  if L4_2 then
    L4_2 = A1_2.shield_effect
    L5_2 = L4_2
    L4_2 = L4_2.destroy
    L4_2(L5_2)
    A1_2.shield_effect = nil
  end
  L4_2 = A1_2.heart_effect
  if L4_2 then
    L4_2 = A1_2.heart_effect
    L5_2 = L4_2
    L4_2 = L4_2.destroy
    L4_2(L5_2)
    A1_2.heart_effect = nil
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A3_2.skillatk2_affected_units
  L4_2[A2_2] = true
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = 320
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_init_dir
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.battle
  L6_2 = L6_2.stage_rect
  L6_2 = L6_2.maxX
  L6_2 = L6_2 * 0.5
  L7_2 = {}
  L4_2.skillatk2_affected_units = L7_2
  L7_2 = {}
  L8_2 = 480 * L5_2
  L8_2 = L6_2 - L8_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.position = L7_2
  L7_2 = {}
  L8_2 = L3_2 * L5_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.walk_velocity = L7_2
  A1_2.skillcast = true
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.skillcast
  if L5_2 then
    L5_2 = L4_2.direction
    L6_2 = L4_2.position
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.def
    L9_2 = L9_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = L4_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L4_2.skillatk2_affected_units
      L13_2 = L12_2[L11_2]
      if not L13_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L11_2.position
        L15_2 = L7_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = A1_2.test_point_in_shape
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L12_2[L11_2] = true
          L15_2 = A1_2
          L14_2 = A1_2.take_effect_on
          L16_2 = L11_2
          L17_2 = L4_2
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A1_2.skillcast = nil
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.update
L12_1 = L0_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.do_die
L12_1 = L1_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.do_die = L10_1
L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.disable_any_manual_casting
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.disable_any_manual_casting = L10_1
L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.handle_unit_die_event
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.handle_unit_die_event = L10_1
L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.on_end_battle
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_end_battle = L10_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.MonsMinotaur_Relic_ult
L10_1 = override_method
L11_1 = L9_1.start
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.start = L10_1
L10_1 = override_method
L11_1 = L9_1.update
L12_1 = L4_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L10_1 = override_method
L11_1 = L9_1.finish
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.finish = L10_1
L10_1 = override_method
L11_1 = L9_1.take_effect_on
L12_1 = L2_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.take_effect_on = L10_1
