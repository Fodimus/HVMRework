local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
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
  L4_2 = A0_2.search_all_targets
  L6_2 = L1_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = 1
  L8_2 = 3
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = #L3_2
    if L11_2 == 0 then
      L3_2 = L4_2
    end
    L12_2 = A0_2
    L11_2 = A0_2.get_random_target
    L13_2 = L3_2
    L11_2, L12_2 = L11_2(L12_2, L13_2)
    L6_2 = L12_2
    L5_2 = L11_2
    if not L5_2 then
      return
    end
    L11_2 = {}
    L12_2 = Constants
    L12_2 = L12_2.damage_type
    L12_2 = L12_2.holy
    L11_2.damage_type = L12_2
    L11_2.field = "hp"
    L11_2.source = L1_2
    L13_2 = A0_2
    L12_2 = A0_2.get_arg0
    L12_2 = L12_2(L13_2)
    L11_2.amount = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.do_damage
    L14_2 = L5_2
    L15_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L13_2 = L5_2
      L12_2 = L5_2.add_effect
      L14_2 = {}
      L15_2 = Defs
      L15_2 = L15_2.effects
      L15_2 = L15_2.by_name
      L15_2 = L15_2.HeroArchangel_sp1
      L14_2.def = L15_2
      L14_2.external = true
      L12_2(L13_2, L14_2)
    end
    L13_2 = L5_2
    L12_2 = L5_2.is_alive
    L12_2 = L12_2(L13_2)
    if not L12_2 then
      L2_2 = true
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L3_2
      L14_2 = L6_2
      L12_2(L13_2, L14_2)
    end
  end
  return L2_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.do_it_again
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.timer
      L4_2 = L4_2 - A2_2
      L3_2.timer = L4_2
      L3_2 = relic
      L3_2 = L3_2.timer
      if L3_2 < 0 then
        L3_2 = L0_1
        L4_2 = relic
        L3_2(L4_2)
        L3_2 = relic
        L3_2.do_it_again = nil
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.do_it_again = L2_2
  L2_2 = A0_2.do_it_again
  if L2_2 then
    L2_2 = A0_2.unit
    L3_2 = override_method
    L4_2 = A0_2.unit
    L4_2 = L4_2.do_delay_damage
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroArchangel_sp1
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.on_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_die = L6_1
L5_1 = relic
L5_1.update_all_time = true
L5_1 = relic
L5_1.timer = 0.7
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
