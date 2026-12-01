local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.search_camp_targets
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L5_2 = {}
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.remove
  L4_2 = L2_2
  L5_2 = A1_2.unit
  L3_2(L4_2, L5_2)
  if L2_2 then
    L3_2 = #L2_2
    if 0 < L3_2 then
      A1_2.cast_after_death = true
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.rand
  L5_2 = L3_2
  L4_2 = L3_2.random
  L6_2 = 1
  L7_2 = 5
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.opp_camp
  L8_2 = {}
  L8_2.is_summoned = false
  L8_2.is_boss = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.def
    L2_3 = L2_3.unit_type
    L3_3 = A1_3.def
    L3_3 = L3_3.unit_type
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = #L6_2
    if L12_2 == L4_2 then
      break
    end
    L13_2 = L11_2
    L12_2 = L11_2.is_invulnerable
    L12_2 = L12_2(L13_2)
    if not L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L2_2
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L12_2
    L13_2 = L12_2.take_damage
    L15_2 = L7_2
    L13_2(L14_2, L15_2)
    L14_2 = L12_2
    L13_2 = L12_2.add_effect
    L15_2 = {}
    L16_2 = Defs
    L16_2 = L16_2.effects
    L16_2 = L16_2.by_name
    L16_2 = L16_2.HeroSeaWolf_sp1
    L15_2.def = L16_2
    L15_2.external = true
    L13_2(L14_2, L15_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroSeaWolf_sp1
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.on_die
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_die = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L3_1.dead_units_count = 0
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
