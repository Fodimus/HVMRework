local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 2

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = relic
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.active_in_battle
    if not L3_2 then
      L3_2 = A1_2.self_camp
      L4_2 = A2_2.self_camp
      if L3_2 ~= L4_2 then
        L3_2 = relic
        L3_2 = L3_2.trigger_counter
        if not L3_2 then
          L3_2 = relic
          L3_2.trigger_counter = 0
        end
        L3_2 = relic
        L4_2 = relic
        L4_2 = L4_2.trigger_counter
        L4_2 = L4_2 + 1
        L3_2.trigger_counter = L4_2
        L3_2 = relic
        L3_2 = L3_2.trigger_counter
        L4_2 = L0_1
        if L3_2 == L4_2 then
          L3_2 = relic
          L3_2 = L3_2.active_in_battle
          if not L3_2 then
            L3_2 = relic
            L4_2 = L3_2
            L3_2 = L3_2.activate
            L3_2(L4_2)
          end
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.do_heal
  L5_2 = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L7_2 = "hp"
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.heal_plus
  L5_2.def = L6_2
  L5_2.external = true
  L3_2(L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.is_element_in_table
  L4_2 = L2_2.def
  L4_2 = L4_2.tags
  L5_2 = "hunter"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L3_2.source = L2_2
    L5_2 = A0_2
    L4_2 = A0_2.get_arg0
    L4_2 = L4_2(L5_2)
    L3_2.amount = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L2_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_summoned = true
    L7_2.is_boss = true
    L8_2 = Constants
    L8_2 = L8_2.unit_type
    L8_2 = L8_2.hero
    L7_2.unit_type = L8_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = #L4_2
    if 0 < L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_random_target
      L7_2 = L4_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      L8_2 = A0_2
      L7_2 = A0_2.do_damage
      L9_2 = L5_2
      L10_2 = L3_2
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = L5_2
      L7_2 = L5_2.add_effect
      L9_2 = {}
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.HeroSuperman_sp2_fx
      L9_2.def = L10_2
      L9_2.external = true
      L7_2(L8_2, L9_2)
    end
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
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSuperman_sp2_fx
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
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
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
