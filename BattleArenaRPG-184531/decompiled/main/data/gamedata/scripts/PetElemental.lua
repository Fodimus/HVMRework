local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 450
L1_1 = 0.007
L2_1 = 410
L3_1 = -15
L4_1 = -100
L5_1 = 900
L6_1 = 800
L7_1 = require
L8_1 = "model.battle.area"
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1
  L3_2 = L1_1
  L2_2 = L2_2 / L3_2
  L3_2 = A1_2.start_x
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = L0_1
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.start_x
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.affect_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 < 50 then
        L10_2 = A1_2.affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = A1_2.caster
          L10_2 = L10_2.skills
          L10_2 = L10_2.PetElemental_atk
          L12_2 = L10_2
          L11_2 = L10_2.take_effect_on
          L13_2 = L8_2
          L14_2 = A1_2.caster
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = A1_2.affected_units
          L11_2[L8_2] = true
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.self_camp
  L6_2 = L3_1
  if L5_2 == 1 then
    L7_2 = L4_1
    if L7_2 then
      goto lbl_10
    end
  end
  L7_2 = L5_1
  ::lbl_10::
  L8_2 = {}
  L9_2 = L0_1
  L9_2 = L9_2 * L5_2
  L9_2 = L7_2 + L9_2
  L10_2 = L6_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = L4_2.opp_camp
  L9_2.affected_camp = L10_2
  L9_2.effect = "PetElemental#animation_PetElemental_starfall"
  L9_2.interval = 0.1
  L9_2.time = 3
  L9_2.position = L8_2
  L9_2.effect_scale = 0.1
  L9_2.z = 5
  L10_2 = L5_2 == -1
  L9_2.reflection = L10_2
  L10_2 = {}
  L10_2.direction = L5_2
  L11_2 = {}
  L12_2 = L1_1
  L12_2 = L5_2 * L12_2
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L11_2 = {}
  L12_2 = L6_1
  L12_2 = L12_2 * L5_2
  L12_2 = L7_2 + L12_2
  L13_2 = L6_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.end_position = L11_2
  L10_2.start_x = L7_2
  L10_2.caster = L4_2
  L11_2 = L7_1.create
  L12_2 = L4_2
  L13_2 = L9_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = {}
  L11_2.affected_units = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_at
  L14_2 = L8_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_at = L12_2
  L12_2 = L4_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

L10_1 = pet
L10_1 = L10_1.skills
L10_1 = L10_1.PetElemental_atk
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.PetElemental_starfall
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L9_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
end
