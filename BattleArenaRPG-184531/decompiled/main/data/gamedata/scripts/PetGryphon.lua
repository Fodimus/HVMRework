local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 531

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 3
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.battle
  L8_2 = L8_2.rand
  L9_2 = 1
  L10_2 = L7_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L8_2
    L13_2 = L8_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L5_2 = L3_2.support_skills
  L5_2 = L5_2.PetGryphon_atk3
  L6_2 = L3_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = L5_2
  L8_2 = L5_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L4_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = A1_2.aoe
    if L10_2 < L11_2 then
      L11_2 = A1_2.affected_unit
      L11_2 = L11_2[L9_2]
      if not L11_2 then
        L11_2 = L0_1
        L12_2 = A1_2.damage
        L13_2 = common
        L13_2 = L13_2.wraptable
        L14_2 = Defs
        L14_2 = L14_2.buffs
        L14_2 = L14_2.by_id
        L14_2 = L14_2[L11_2]
        L15_2 = {}
        L16_2 = -L12_2
        L15_2.HEALTH_SUPPLY = L16_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = Buff
        L14_2 = L14_2.create
        L15_2 = L13_2
        L16_2 = L9_2
        L17_2 = A1_2.unit
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L16_2 = L9_2
        L15_2 = L9_2.add_buff
        L17_2 = L14_2
        L18_2 = A1_2.unit
        L15_2(L16_2, L17_2, L18_2)
        L15_2 = A1_2.affected_unit
        L15_2[L9_2] = L14_2
      end
    else
      L11_2 = A1_2.affected_unit
      L11_2 = L11_2[L9_2]
      if L11_2 then
        L12_2 = L9_2
        L11_2 = L9_2.remove_buff
        L13_2 = A1_2.affected_unit
        L13_2 = L13_2[L9_2]
        L11_2(L12_2, L13_2)
        L11_2 = A1_2.affected_unit
        L11_2[L9_2] = nil
      end
    end
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.power
  L6_2 = A1_2.unit
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.damage = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.aoe = L4_2
  L4_2 = {}
  L3_2.affected_unit = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L3_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

L5_1 = pet
L5_1 = L5_1.skills
L5_1 = L5_1.PetGryphon_atk
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.take_effect_at
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_at = L6_1
end
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetGryphon_atk3
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L4_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
end
