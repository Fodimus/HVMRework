local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_boss = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L2_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = 0
  L8_2 = 1
  L9_2 = L5_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.get_random_target
    L14_2 = L3_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L15_2 = A0_2
      L14_2 = A0_2.get_random_target
      L16_2 = L4_2
      L14_2, L15_2 = L14_2(L15_2, L16_2)
      L13_2 = L15_2
      L12_2 = L14_2
      if not L12_2 then
        return
      else
        L14_2 = table
        L14_2 = L14_2.remove
        L15_2 = L4_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    else
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L3_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
    L15_2 = A0_2
    L14_2 = A0_2.do_damage
    L16_2 = L12_2
    L17_2 = L6_2
    L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
    if L14_2 and L15_2 then
      L17_2 = L12_2
      L16_2 = L12_2.add_effect
      L18_2 = {}
      L19_2 = Defs
      L19_2 = L19_2.effects
      L19_2 = L19_2.by_name
      L19_2 = L19_2.HeroVampHunter_heroic_2_sp1_bats
      L18_2.def = L19_2
      L18_2.external = true
      L18_2.loop_off = true
      L16_2(L17_2, L18_2)
      L7_2 = L7_2 + L15_2
    end
  end
  if 0 < L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.search_camp_targets
    L10_2 = L2_2.self_camp
    L11_2 = {}
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = A0_2
      L14_2 = A0_2.do_heal
      L16_2 = L13_2
      L17_2 = L7_2
      L18_2 = "hp"
      L14_2(L15_2, L16_2, L17_2, L18_2)
      L15_2 = L13_2
      L14_2 = L13_2.add_effect
      L16_2 = {}
      L17_2 = Defs
      L17_2 = L17_2.effects
      L17_2 = L17_2.by_name
      L17_2 = L17_2.heal_plus
      L16_2.def = L17_2
      L16_2.external = true
      L14_2(L15_2, L16_2)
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
  L5_2 = L5_2.HeroVampHunter_heroic_2_sp1_bats
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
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
L6_1 = L6_1.apply_start_change
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_change = L5_1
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
