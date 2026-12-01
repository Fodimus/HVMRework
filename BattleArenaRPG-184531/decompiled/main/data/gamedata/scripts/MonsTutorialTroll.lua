local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attribs
  L2_2.MAGICAL_IMMUNE = 0
  L2_2 = A1_2.attribs
  L2_2.PHYSICAL_IMMUNE = 0
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.target
  if not L2_2 then
    return
  end
  L2_2 = A1_2.unit
  L3_2 = {}
  L4_2 = A1_2.def
  L4_2 = L4_2.max_range
  L5_2 = L2_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L2_2.buff_effects
    L9_2 = L9_2.enchanted
    if L9_2 and L8_2 == L2_2 then
    else
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_linear
        L10_2 = L2_2.position
        L11_2 = L8_2.position
        L9_2 = L9_2(L10_2, L11_2)
        if L4_2 >= L9_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L3_2
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = #L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.battle
  L6_2 = L6_2.rand
  L7_2 = 1
  L8_2 = L5_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L11_2 = L6_2.random
    L13_2 = 1
    L14_2 = #L3_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L3_2[L11_2]
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L12_2
    L16_2 = L2_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L3_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
  end
end

L2_1 = hero
L3_1 = override_method
L4_1 = hero
L4_1 = L4_1.init_attribs
L5_1 = L0_1
L3_1 = L3_1(L4_1, L5_1)
L2_1.init_attribs = L3_1
L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.MonsTroll_atk2
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.take_effect_at
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_at = L3_1
end
