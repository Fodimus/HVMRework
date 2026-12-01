local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 200

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L3_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.INTELLIGENCE
    L3_3 = A1_3.attribs
    L3_3 = L3_3.INTELLIGENCE
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L4_2[1]
  L6_2 = common
  L6_2 = L6_2.copy
  L7_2 = L5_2.position
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.HeroOlen_sp1
  L7_2.def = L8_2
  L8_2 = {}
  L9_2 = L6_2[1]
  L9_2 = L9_2 - 100
  L10_2 = L6_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.origin = L8_2
  L8_2 = L2_2.delegate
  if L8_2 then
    L8_2 = L2_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.add_effect
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "hp"
  L8_2.source = L3_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L9_2 = 1
  L10_2 = #L4_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L4_2[L12_2]
    L14_2 = L13_2.buff_effects
    L14_2 = L14_2.untargetable
    if L14_2 then
    else
      L14_2 = Engine
      L14_2 = L14_2.calc_distance_sq
      L15_2 = L13_2.position
      L16_2 = L6_2
      L14_2 = L14_2(L15_2, L16_2)
      L14_2 = L14_2 ^ 0.5
      L15_2 = L0_1
      if L14_2 < L15_2 then
        L16_2 = A0_2
        L15_2 = A0_2.do_damage
        L17_2 = L13_2
        L18_2 = L8_2
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        if L15_2 then
          L17_2 = L13_2
          L16_2 = L13_2.add_buff
          L18_2 = A0_2.def
          L18_2 = L18_2.skill
          L18_2 = L18_2.buff
          L19_2 = L3_2
          L16_2(L17_2, L18_2, L19_2)
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroOlen_sp1
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMoonWitch_ring
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.on_unit_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_die = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
