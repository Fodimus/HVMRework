local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.heal_plus
  L5_2.def = L6_2
  L5_2.external = true
  L7_2 = A2_2
  L6_2 = A2_2.add_effect
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_2.skills
  L6_2 = L6_2.HeroMedic_atk4
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2
    L7_2 = L4_2.show_skill
    L9_2 = L6_2.def
    L9_2 = L9_2.id
    L7_2(L8_2, L9_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.buff_def
  L2_2 = L2_2.PHYSICAL_ARMOR
  L3_2 = A1_2.unit
  L3_2 = L3_2.attribs_gs
  L3_2 = L3_2.PHYSICAL_ARMOR
  L3_2 = L2_2 * L3_2
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.def
  L5_2 = L4_2.plus_mul
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs
  L7_2 = L4_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = nil
  L8_2 = A1_2.def
  L8_2 = L8_2.damage_type
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.heal
  if L8_2 == L9_2 then
    L8_2 = L5_2 * L6_2
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[2]
    L7_2 = L8_2 + L9_2
  else
    L8_2 = L5_2 * L6_2
    L9_2 = L4_2.base_value
    L7_2 = L8_2 + L9_2
  end
  L8_2 = L7_2
  L9_2 = 1
  return L8_2, L9_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.battle
    L2_2 = L2_2.delegate
    if L2_2 then
      L2_2 = A1_2.unit
      L3_2 = {}
      L4_2 = -100
      L5_2 = A1_2.manual_position
      if L5_2 then
        L5_2 = {}
        L6_2 = A1_2.manual_position
        L6_2 = L6_2[1]
        L7_2 = L4_2
        L5_2[1] = L6_2
        L5_2[2] = L7_2
        L3_2 = L5_2
      else
        L5_2 = A1_2.target
        if L5_2 then
          L5_2 = {}
          L6_2 = A1_2.target
          L6_2 = L6_2.position
          L6_2 = L6_2[1]
          L7_2 = L4_2
          L5_2[1] = L6_2
          L5_2[2] = L7_2
          L3_2 = L5_2
        end
      end
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.HeroMedic_dron_explosion_ult
      L5_2.def = L6_2
      L5_2.origin = L3_2
      L6_2 = L2_2.battle
      L6_2 = L6_2.delegate
      L7_2 = L6_2
      L6_2 = L6_2.add_effect
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      A1_2.dron = L6_2
  end
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A0_2
      L3_2 = A1_2
      L2_2(L3_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.dron
  if L2_2 then
    L2_2 = A1_2.dron
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    A1_2.dron = nil
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.self_camp
  L5_2 = A2_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A1_2.def
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.heal
    L4_2.damage_type = L5_2
    L4_2 = L3_2.skills
    L4_2 = L4_2.HeroMedic_atk4
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.take_effect_on
      L7_2 = A2_2
      L8_2 = A1_2
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = L3_2
      L5_2 = L3_2.show_skill
      L7_2 = L4_2.def
      L7_2 = L7_2.id
      L5_2(L6_2, L7_2)
    end
  else
    L4_2 = A1_2.def
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.magic
    L4_2.damage_type = L5_2
  end
  L4_2 = L3_2.self_camp
  L5_2 = A2_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = {}
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.heal_plus
    L4_2.def = L5_2
    L4_2.external = true
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  else
    L4_2 = {}
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.HeroMedic_damage_ult
    L4_2.def = L5_2
    L4_2.external = true
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.def
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.heal
  L4_2.damage_type = L5_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.def
  L4_2 = Constants
  L4_2 = L4_2.camp_mod
  L4_2 = L4_2.both
  L3_2.target_camp = L4_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L5_2 = Constants
  L5_2 = L5_2.camp_mod
  L5_2 = L5_2.self
  L4_2.target_camp = L5_2
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0
  L3_2 = 40
  L4_2 = 30
  L5_2 = 0.7
  L6_2 = 0.3
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L7_2 = L7_2 * L4_2
  L7_2 = L7_2 * L5_2
  L2_2 = L2_2 + L7_2
  L7_2 = A1_2.def
  L7_2 = L7_2.base_value
  L7_2 = L7_2 * L3_2
  L7_2 = L7_2 * L6_2
  L2_2 = L2_2 + L7_2
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroMedic_atk5
  if L4_2 then
    L5_2 = A1_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L7_2 = A1_2.self_camp
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      if L8_2 ~= A1_2 then
        L10_2 = L4_2
        L9_2 = L4_2.take_effect_on
        L11_2 = L8_2
        L12_2 = A1_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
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

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.do_die
L14_1 = L9_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.do_die = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroMedic_atk2
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L0_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroMedic_atk4
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.calc_gs
  L15_1 = L1_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_gs = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroMedic_ult
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.heal_plus
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.HeroMedic_damage_ult
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.HeroMedic_dron_explosion_ult
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.power
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.power = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L13_1.interrupt
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.interrupt = L14_1
  L14_1 = override_method
  L15_1 = L13_1.select_manual_target
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.select_manual_target = L14_1
  L14_1 = override_method
  L15_1 = L13_1.gs_by_damage_type
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.gs_by_damage_type = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_events_multiplier
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_events_multiplier = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroMedic_atk3
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.create_projectile
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_projectile = L15_1
end
