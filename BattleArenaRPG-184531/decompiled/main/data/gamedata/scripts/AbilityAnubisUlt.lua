local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = {}
L1_1 = 0.1
L2_1 = 1.73
L3_1 = 3.4
L0_1[1] = L1_1
L0_1[2] = L2_1
L0_1[3] = L3_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.caster
  L1_2 = L1_2.abilities
  L1_2 = L1_2.HeroAnubis_ult
  L2_2 = A0_2.unit
  L2_2 = L2_2.position
  L3_2 = A0_2.caster
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = L1_2
  L5_2 = L1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    if not L7_2 then
      L7_2 = 100
    end
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_linear
    L9_2 = L6_2.position
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_2.min_range
    if L8_2 >= L9_2 and L7_2 >= L8_2 then
      L10_2 = L6_2
      L9_2 = L6_2.take_damage
      L11_2 = {}
      L12_2 = A0_2.power
      L11_2.amount = L12_2
      L12_2 = Constants
      L12_2 = L12_2.damage_type
      L12_2 = L12_2.phisical
      L11_2.damage_type = L12_2
      L11_2.field = "hp"
      L12_2 = A0_2.caster
      L11_2.source = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L11_2 = L6_2
        L10_2 = L6_2.add_effect
        L12_2 = {}
        L13_2 = Defs
        L13_2 = L13_2.effects
        L13_2 = L13_2.by_name
        L13_2 = L13_2.hit
        L12_2.def = L13_2
        L10_2(L11_2, L12_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroAnubis_Sp1_MagicSphere
      L6_2.def = L7_2
      L8_2 = A2_2
      L7_2 = A2_2.add_effect
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.time
  if L3_2 >= L4_2 then
    L3_2 = A1_2.attack_count
    L3_2 = L3_2 + 1
    A1_2.attack_count = L3_2
    L3_2 = A1_2.attack_count
    L3_2 = L0_1[L3_2]
    if not L3_2 then
      L3_2 = math
      L3_2 = L3_2.huge
    end
    A1_2.time = L3_2
    L3_2 = L1_1
    L4_2 = A1_2
    L3_2(L4_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.attack_timer = 0
  L3_2.attack_count = 1
  L4_2 = L0_1[1]
  L3_2.time = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.power
  L6_2 = A1_2.unit
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.power = L4_2
  L5_2 = override_method
  L6_2 = L3_2.update
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.update = L5_2
  return L3_2
end

L5_1 = ability
L6_1 = L5_1
L5_1 = L5_1.register_additional_effect
L7_1 = Defs
L7_1 = L7_1.effects
L7_1 = L7_1.by_name
L7_1 = L7_1.hit
L5_1(L6_1, L7_1)
L5_1 = ability
L6_1 = L5_1
L5_1 = L5_1.register_additional_effect
L7_1 = Defs
L7_1 = L7_1.effects
L7_1 = L7_1.by_name
L7_1 = L7_1.HeroAnubis_Sp1_MagicSphere
L5_1(L6_1, L7_1)
L5_1 = ability
L6_1 = override_method
L7_1 = ability
L7_1 = L7_1.create_buff
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.create_buff = L6_1
L5_1 = ability
L6_1 = override_method
L7_1 = ability
L7_1 = L7_1.take_effect_on
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.take_effect_on = L6_1
