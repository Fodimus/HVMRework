local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dead_units_count
  L1_2 = L1_2 + 1
  A0_2.dead_units_count = L1_2
  L1_2 = A0_2.dead_units_count
  if L1_2 == 2 then
    L2_2 = A0_2
    L1_2 = A0_2.activate
    L1_2(L2_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.atk_HeroVampire_explosion
  L3_2.def = L4_2
  L3_2.external = true
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L4_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      return
    end
    L12_2 = L9_2
    L11_2 = L9_2.add_effect
    L13_2 = L3_2
    L11_2(L12_2, L13_2)
    L11_2 = {}
    L12_2 = Constants
    L12_2 = L12_2.damage_type
    L12_2 = L12_2.holy
    L11_2.damage_type = L12_2
    L11_2.field = "mp"
    L11_2.source = L2_2
    L13_2 = A0_2
    L12_2 = A0_2.get_arg0
    L12_2 = L12_2(L13_2)
    L11_2.amount = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.do_damage
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L4_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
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
  L5_2 = L5_2.atk_HeroVampire_explosion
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
L4_1.dead_units_count = 0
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
