local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L0_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = A1_2.source_relic
    if L3_2 then
      L3_2 = {}
      L4_2 = Constants
      L4_2 = L4_2.damage_type
      L4_2 = L4_2.holy
      L3_2.damage_type = L4_2
      L3_2.field = "hp"
      L4_2 = A1_2.caster
      L3_2.source = L4_2
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.get_arg0
      L4_2 = L4_2(L5_2)
      L3_2.amount = L4_2
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_damage
      L6_2 = A1_2.unit
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.HeroApprentice_atk_goal
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.attack_timer
      L5_2 = A1_2.interval
      L4_2 = L4_2 - L5_2
      A1_2.attack_timer = L4_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = nil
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
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.search_camp_targets
    L7_2 = L2_2.opp_camp
    L8_2 = {}
    L8_2.enchanted = true
    L8_2.is_boss = true
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  if L3_2 then
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = A0_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L7_2 = L3_2
    L8_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L5_2.source_relic = A0_2
    L6_2 = override_method
    L7_2 = L5_2.update
    L8_2 = L2_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.update = L6_2
    L5_2.attack_timer = 1
    L5_2.interval = 1
    L7_2 = L3_2
    L6_2 = L3_2.add_buff
    L8_2 = L5_2
    L9_2 = L2_2
    L6_2(L7_2, L8_2, L9_2)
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
  L5_2 = L5_2.HeroApprentice_atk_goal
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
L8_1 = L1_1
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
