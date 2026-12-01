local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 20
L1_1 = 5

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L3_2 = nil
  L4_2 = #L2_2
  if 0 < L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_random_target
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.search_all_targets
    L6_2 = L1_2.opp_camp
    L7_2 = {}
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  if L3_2 then
    L4_2 = L3_2.mp
    if 0 < L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.take_damage
      L6_2 = {}
      L7_2 = L3_2.attribs
      L7_2 = L7_2.MP
      L7_2 = L7_2 * 0.25
      L6_2.amount = L7_2
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "mp"
      L6_2.source = L1_2
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = L3_2
      L5_2 = L3_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.HeroFire_rare_1_atk_explosion
      L7_2.def = L8_2
      L7_2.external = true
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.do_heal
      L7_2 = L1_2
      L8_2 = L4_2 or L8_2
      if not L4_2 or not L4_2 then
        L8_2 = 0
      end
      L9_2 = "mp"
      L10_2 = L1_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      L6_2 = L1_2
      L5_2 = L1_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.HeroFire_rare_1_atk_explosion
      L7_2.def = L8_2
      L7_2.external = true
      L5_2(L6_2, L7_2)
      L5_2 = true
      return L5_2
    end
  end
  L4_2 = false
  return L4_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
    L6_2 = L1_1
    if L5_2 >= L6_2 then
      L5_2 = A1_2.triggered_counter
      L7_2 = A1_2
      L6_2 = A1_2.get_arg0
      L6_2 = L6_2(L7_2)
      if L5_2 >= L6_2 then
        A1_2.update_all_time = false
        return
      end
      L5_2 = L2_1
      L6_2 = A1_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A1_2.triggered_counter
        L5_2 = L5_2 + 1
        A1_2.triggered_counter = L5_2
      end
      L5_2 = A1_2.tick_time
      L6_2 = L1_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L4_1(A0_2, A1_2)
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
  L3_2 = L2_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.triggered_counter
    L3_2 = L3_2 + 1
    A0_2.triggered_counter = L3_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFire_rare_1_atk_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
