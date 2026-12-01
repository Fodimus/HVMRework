local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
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
      L4_2 = A0_2.do_damage
      L6_2 = A1_2
      L7_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.add_effect
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.HeroBear_sp2_goal
        L6_2.def = L7_2
        L6_2.external = true
        L4_2(L5_2, L6_2)
      end
      L5_2 = A1_2
      L4_2 = A1_2.is_alive
      return L4_2(L5_2)
    end
  end
  return
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.proc_relic_again
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.def
    L3_2 = L3_2.skill
    L3_2 = L3_2.script_args
    L3_2 = L3_2[1]
    L4_2 = 1
    L5_2 = L3_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = relic
      L9_2 = L8_2
      L8_2 = L8_2.get_random_target
      L10_2 = relic
      L10_2 = L10_2.enemy_heroes
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        break
      end
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = relic
      L11_2 = L11_2.enemy_heroes
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L10_2 = L0_1
      L11_2 = relic
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
    L4_2 = relic
    L4_2.proc_relic_again = nil
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  A0_2.enemy_heroes = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = A0_2.enemy_heroes
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  else
    L5_2 = table
    L5_2 = L5_2.remove
    L6_2 = A0_2.enemy_heroes
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = L0_1
    L6_2 = A0_2
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      A0_2.proc_relic_again = true
      L5_2 = override_method
      L6_2 = L2_2.do_delay_damage
      L7_2 = L1_1
      L5_2 = L5_2(L6_2, L7_2)
      L2_2.do_delay_damage = L5_2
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
  L5_2 = L5_2.HeroBear_sp2_goal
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
L7_1 = L7_1.on_unit_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = relic
L5_1.dead_units_count = 0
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
