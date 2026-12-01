local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  L4_2 = A2_2.def
  L4_2 = L4_2.unit_type
  L5_2 = Constants
  L5_2 = L5_2.unit_type
  L5_2 = L5_2.hero
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  L4_2 = L4_2 == L5_2 and L4_2
  if L4_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = 0
  L6_2 = 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L3_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      break
    end
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L3_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = L10_2.mp
    if 0 < L12_2 then
      L13_2 = L10_2
      L12_2 = L10_2.take_damage
      L14_2 = {}
      L15_2 = L10_2.mp
      L15_2 = L15_2 * 0.01
      L17_2 = A0_2
      L16_2 = A0_2.get_arg0
      L16_2 = L16_2(L17_2)
      L15_2 = L15_2 * L16_2
      L14_2.amount = L15_2
      L15_2 = Constants
      L15_2 = L15_2.damage_type
      L15_2 = L15_2.holy
      L14_2.damage_type = L15_2
      L14_2.field = "mp"
      L14_2.source = L2_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = 0
      end
      L5_2 = L5_2 + L12_2
      L14_2 = L10_2
      L13_2 = L10_2.add_effect
      L15_2 = {}
      L16_2 = Defs
      L16_2 = L16_2.effects
      L16_2 = L16_2.by_name
      L16_2 = L16_2.atk_HeroVampire_explosion
      L15_2.def = L16_2
      L15_2.external = true
      L13_2(L14_2, L15_2)
    end
  end
  if 0 < L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.do_heal
    L8_2 = L2_2
    L9_2 = L5_2 or L9_2
    if not L5_2 or not L5_2 then
      L9_2 = 0
    end
    L10_2 = "mp"
    L6_2(L7_2, L8_2, L9_2, L10_2)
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
  L5_2 = L5_2.atk_HeroVampire_explosion
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.on_unit_die
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_unit_die = L4_1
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
