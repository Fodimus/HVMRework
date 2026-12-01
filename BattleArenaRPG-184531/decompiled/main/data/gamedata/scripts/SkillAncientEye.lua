local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 10

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = #L2_2
    if L3_2 < 1 then
      L4_2 = A0_2
      L3_2 = A0_2.search_all_targets
      L5_2 = L1_2.opp_camp
      L6_2 = {}
      L6_2.enchanted = true
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L2_2 = L3_2
    end
  end
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.mp
    if 0 < L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.take_damage
      L11_2 = {}
      L12_2 = L8_2.mp
      L12_2 = L12_2 * 0.01
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2 = L13_2(L14_2)
      L12_2 = L12_2 * L13_2
      L11_2.amount = L12_2
      L12_2 = Constants
      L12_2 = L12_2.damage_type
      L12_2 = L12_2.holy
      L11_2.damage_type = L12_2
      L11_2.field = "mp"
      L11_2.source = L1_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = 0
      end
      L3_2 = L3_2 + L9_2
      L11_2 = L8_2
      L10_2 = L8_2.add_effect
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L13_2 = L13_2.HeroAvenger_sp2_explosion
      L12_2.def = L13_2
      L12_2.external = true
      L10_2(L11_2, L12_2)
    end
  end
  if 0 < L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L1_2.self_camp
    L7_2 = {}
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L4_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.do_heal
      L9_2 = L5_2
      L10_2 = L3_2 or L10_2
      if not L3_2 or not L3_2 then
        L10_2 = 0
      end
      L11_2 = "mp"
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L8_2 = L5_2
      L7_2 = L5_2.add_effect
      L9_2 = {}
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.HeroAvenger_sp2_explosion
      L9_2.def = L10_2
      L9_2.external = true
      L7_2(L8_2, L9_2)
    end
    L7_2 = true
    return L7_2
  end
  L4_2 = false
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
  L5_2 = A1_2.tick_time
  if L5_2 then
    L5_2 = A1_2.tick_time
    L5_2 = L5_2 + A2_2
    A1_2.tick_time = L5_2
    L5_2 = A1_2.tick_time
    L6_2 = L0_1
    if L5_2 >= L6_2 then
      L5_2 = A1_2.triggered_counter
      if 3 <= L5_2 then
        A1_2.update_all_time = false
        return
      end
      L5_2 = L1_1
      L6_2 = A1_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A1_2.triggered_counter
        L5_2 = L5_2 + 1
        A1_2.triggered_counter = L5_2
      end
      L5_2 = A1_2.tick_time
      L6_2 = L0_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  A0_2.update_all_time = true
  A0_2.tick_time = 0
  A0_2.triggered_counter = 0
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.triggered_counter
    L3_2 = L3_2 + 1
    A0_2.triggered_counter = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAvenger_sp2_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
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
