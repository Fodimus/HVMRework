local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L5_2.is_summoned = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L1_2
    L6_2 = L3_2.attribs
    L6_2 = L6_2.HP
    L8_2 = A0_2
    L7_2 = A0_2.get_arg0
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 * L7_2
    L6_2 = L6_2 * 0.01
    L5_2.amount = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.do_damage
    L8_2 = L3_2
    L9_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 and L7_2 and 0 < L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.do_heal
      L10_2 = L1_2
      L11_2 = L7_2
      L12_2 = "hp"
      L13_2 = L1_2
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L9_2 = L1_2
      L8_2 = L1_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.heal_plus
      L10_2.def = L11_2
      L10_2.external = true
      L8_2(L9_2, L10_2)
    end
    L8_2 = {}
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L8_2.source = L1_2
    L9_2 = L3_2.attribs
    L9_2 = L9_2.MP
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 * 0.01
    L8_2.amount = L9_2
    L5_2 = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.do_damage
    L10_2 = L3_2
    L11_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L7_2 = L9_2
    L6_2 = L8_2
    if L6_2 and L7_2 and 0 < L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.do_heal
      L10_2 = L1_2
      L11_2 = L7_2
      L12_2 = "mp"
      L13_2 = L1_2
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L9_2 = L1_2
      L8_2 = L1_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.heal_plus
      L10_2.def = L11_2
      L10_2.external = true
      L8_2(L9_2, L10_2)
    end
    L9_2 = L3_2
    L8_2 = L3_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.HeroApprentice_epic_9_atk_goal
    L10_2.def = L11_2
    L10_2.external = true
    L8_2(L9_2, L10_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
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
  L4_2 = A1_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.battle_initial_time
  L6_2 = L3_2.time
  L5_2 = L5_2 - L6_2
  if L4_2 < L5_2 then
    L6_2 = A1_2.active_in_battle
    if not L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.activate
      L6_2(L7_2)
    end
  end
  L6_2 = A1_2.tick_time
  if L6_2 then
    L6_2 = A1_2.tick_time
    L6_2 = L6_2 + A2_2
    A1_2.tick_time = L6_2
    L6_2 = A1_2.tick_time
    L7_2 = A1_2.def
    L7_2 = L7_2.skill
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    if L6_2 >= L7_2 then
      L6_2 = A1_2.unit
      L7_2 = L6_2
      L6_2 = L6_2.is_alive
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        A1_2.update_all_time = false
        return
      else
        L6_2 = L0_1
        L7_2 = A1_2
        L6_2(L7_2)
      end
      L6_2 = A1_2.tick_time
      L6_2 = L6_2 - L4_2
      A1_2.tick_time = L6_2
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.tick_time = 0
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroApprentice_epic_9_atk_goal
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
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L4_1.update_all_time = true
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
