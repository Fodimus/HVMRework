local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = 604

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 ~= A1_2 then
      L11_2 = L10_2.buff_effects
      L11_2 = L11_2.untargetable
      if not L11_2 then
        L12_2 = A1_2
        L11_2 = A1_2.power
        L13_2 = L4_2
        L14_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = Defs
        L12_2 = L12_2.buffs
        L12_2 = L12_2.by_id
        L13_2 = L0_1
        L12_2 = L12_2[L13_2]
        L13_2 = common
        L13_2 = L13_2.wraptable
        L14_2 = L12_2
        L15_2 = {}
        L16_2 = -1 * L11_2
        L17_2 = L12_2.time
        L16_2 = L16_2 / L17_2
        L15_2.HEALTH_SUPPLY = L16_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2 = L13_2
        L13_2 = Buff
        L13_2 = L13_2.create
        L14_2 = L12_2
        L15_2 = L10_2
        L16_2 = L4_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L15_2 = L10_2
        L14_2 = L10_2.add_buff
        L16_2 = L13_2
        L17_2 = L4_2
        L14_2(L15_2, L16_2, L17_2)
        L15_2 = L10_2
        L14_2 = L10_2.add_effect
        L16_2 = {}
        L17_2 = Defs
        L17_2 = L17_2.effects
        L17_2 = L17_2.by_name
        L17_2 = L17_2.HeroInsect_sp1_goal
        L16_2.def = L17_2
        L14_2(L15_2, L16_2)
      end
    end
  end
end

L2_1 = ability
L3_1 = override_method
L4_1 = ability
L4_1 = L4_1.take_effect_at
L5_1 = L1_1
L3_1 = L3_1(L4_1, L5_1)
L2_1.take_effect_at = L3_1
L2_1 = ability
L3_1 = L2_1
L2_1 = L2_1.register_additional_buff
L4_1 = L0_1
L2_1(L3_1, L4_1)
L2_1 = ability
L3_1 = L2_1
L2_1 = L2_1.register_additional_effect
L4_1 = Defs
L4_1 = L4_1.effects
L4_1 = L4_1.by_name
L4_1 = L4_1.HeroInsect_sp1_goal
L2_1(L3_1, L4_1)
