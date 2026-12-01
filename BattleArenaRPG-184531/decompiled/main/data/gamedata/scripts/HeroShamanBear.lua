local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.caster
  L5_2 = A1_2.unit
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A2_2 - L6_2
  if 0 < L7_2 then
    L9_2 = L5_2
    L8_2 = L5_2.take_heal
    L10_2 = L7_2
    L11_2 = "hp"
    L12_2 = L4_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = L5_2
    L8_2 = L5_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.heal_plus
    L10_2.def = L11_2
    L8_2(L9_2, L10_2)
  end
  return L6_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  return L3_2
end

L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.HeroShamanBear_ult
if L2_1 then
  L4_1 = L2_1
  L3_1 = L2_1.register_additional_effect
  L5_1 = Defs
  L5_1 = L5_1.effects
  L5_1 = L5_1.by_name
  L5_1 = L5_1.heal_plus
  L3_1(L4_1, L5_1)
  L3_1 = override_method
  L4_1 = L2_1.create_buff
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.create_buff = L3_1
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.def
  L5_2 = A2_2.self_camp
  L6_2 = A1_2.unit
  L6_2 = L6_2.opp_camp
  if L5_2 == L6_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.magic
    L7_2.damage_type = L8_2
    L8_2 = L4_2.base_value
    L8_2 = L8_2 * 3
    L7_2.base_value = L8_2
    L8_2 = L4_2.plus_mul
    L8_2 = L8_2 * 3
    L7_2.plus_mul = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.def = L5_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  A1_2.def = L4_2
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroShamanBear_atk2
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.timer
  if 0 <= L2_2 then
    L2_2 = A1_2.shield
    if 0 < L2_2 then
      L2_2 = A0_2
      L3_2 = A1_2
      return L2_2(L3_2)
    end
  end
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroShamanBear_atk3
  L3_2 = L2_2.def
  L4_2 = L2_2.buff_def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L3_2
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.camp_mod
  L8_2 = L8_2.enemy
  L7_2.affected_camp = L8_2
  L7_2.aoe_origin = "target"
  L7_2.aoe_form = "circle"
  L7_2.aoe_radius = 150
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.magic
  L7_2.damage_type = L8_2
  L7_2.buff_id = 0
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.ShamanBear_explosion
  L7_2.point_effect = L8_2
  L7_2.impact_effect = nil
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.def = L5_2
  L2_2.buff_def = nil
  L6_2 = L2_2
  L5_2 = L2_2.set_aoe_shape_function
  L5_2(L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.take_effect_at
  L7_2 = A1_2.unit
  L7_2 = L7_2.position
  L5_2(L6_2, L7_2)
  L2_2.def = L3_2
  L2_2.buff_def = L4_2
  L6_2 = L2_2
  L5_2 = L2_2.set_aoe_shape_function
  L5_2(L6_2)
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroShamanBear_atk4
  if L4_2 then
    L5_2 = A1_2.skills
    L5_2 = L5_2.HeroShamanBear_ult
    L6_2 = A1_2.skills
    L6_2 = L6_2.HeroShamanBear_atk4
    L6_2 = L6_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L7_2 = A1_2.battle
    L7_2 = L7_2.rand
    L8_2 = {}
    L9_2 = L5_2.buff_def
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = L9_2
    L12_2 = {}
    L13_2 = L9_2.shield_value
    L14_2 = L4_2.def
    L14_2 = L14_2.base_value
    L13_2 = L13_2 + L14_2
    L12_2.shield_value = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L5_2.buff_def = L10_2
    L10_2 = A1_2.battle
    L11_2 = L10_2
    L10_2 = L10_2.foreach_alive_unit
    L12_2 = A1_2.self_camp
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    for L13_2 in L10_2, L11_2, L12_2 do
      if L13_2 ~= A1_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L8_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
    L10_2 = #L8_2
    if L6_2 > L10_2 then
      L6_2 = #L8_2
    end
    L10_2 = 1
    L11_2 = L6_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L15_2 = L7_2
      L14_2 = L7_2.random
      L16_2 = 1
      L17_2 = #L8_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L16_2 = L5_2
      L15_2 = L5_2.take_effect_on
      L17_2 = L8_2[L14_2]
      L18_2 = A1_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = L8_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
    L5_2.buff_def = L9_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroShamanBear_atk3
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L11_1 = L11_1.ShamanBear_explosion
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroShamanBear_atk3
L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.do_die
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.do_die = L11_1
