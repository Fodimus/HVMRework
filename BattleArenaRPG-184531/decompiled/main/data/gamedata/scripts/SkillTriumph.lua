local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 3

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Engine
  L2_2 = L2_2.calc_distance_linear
  L3_2 = A1_2.triggered_unit
  L3_2 = L3_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.aoe
  if L2_2 <= L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_effect_on
    L5_2 = A1_2.triggered_unit
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.p_relic
    L5_2 = L4_2
    L4_2 = L4_2.do_damage
    L6_2 = A2_2
    L7_2 = A1_2.damage
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroDeathKnight_epic_2_atk_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.caster
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.p_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_heal
      L6_2 = A1_2.caster
      L7_2 = A1_2.caster
      L7_2 = L7_2.attribs
      L7_2 = L7_2.MP
      L7_2 = L7_2 / 2
      L8_2 = "mp"
      L9_2 = A1_2.caster
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L4_2 = A1_2.caster
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.heal_plus
      L6_2.def = L7_2
      L6_2.external = true
      L4_2(L5_2, L6_2)
    end
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.battle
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
  L4_2 = nil
  L5_2 = #L3_2
  if 0 < L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.search_camp_targets
    L7_2 = L1_2.opp_camp
    L8_2 = {}
    L8_2.enchanted = true
    L8_2.is_boss = true
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
  end
  if L4_2 then
    L5_2 = L1_2.position
    L5_2 = L5_2[2]
    L6_2 = L4_2.position
    L6_2 = L6_2[2]
    L5_2 = L5_2 + L6_2
    L5_2 = L5_2 * 0.5
    L6_2 = {}
    L7_2 = L1_2.position
    L7_2 = L7_2[1]
    L8_2 = L5_2 - 30
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L9_2 = L5_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = {}
    L9_2 = L1_2.opp_camp
    L8_2.affected_camp = L9_2
    L8_2.position = L6_2
    L8_2.effect = "animation_Werewolf_bullet_3"
    L8_2.interval = 0
    L8_2.time = 4
    L8_2.z = 5
    L9_2 = 300
    L10_2 = L1_2.position
    L10_2 = L10_2[1]
    L11_2 = L4_2.position
    L11_2 = L11_2[1]
    if L10_2 > L11_2 then
      L8_2.reflection = false
      L9_2 = -300
    else
      L8_2.reflection = true
    end
    L10_2 = {}
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.holy
    L10_2.damage_type = L11_2
    L10_2.field = "hp"
    L10_2.source = L1_2
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2.amount = L11_2
    L11_2 = {}
    L12_2 = {}
    L13_2 = L9_2
    L14_2 = 0
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.velocity = L12_2
    L11_2.start_position = L6_2
    L11_2.end_position = L7_2
    L11_2.aoe = 50
    L11_2.caster = L1_2
    L11_2.damage = L10_2
    L11_2.p_relic = A0_2
    L12_2 = L0_1.create
    L13_2 = L1_2
    L14_2 = L8_2
    L15_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = override_method
    L14_2 = L12_2.take_effect_at
    L15_2 = L2_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_at = L13_2
    L13_2 = override_method
    L14_2 = L12_2.take_effect_on
    L15_2 = L3_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_on = L13_2
    L12_2.triggered_unit = L4_2
    L14_2 = L2_2
    L13_2 = L2_2.add_area
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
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
      if L4_2 then
        L4_2 = A1_2.triggered_counter
        L5_2 = L1_1
        if L4_2 < L5_2 then
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
          L4_2 = L4_1
          L5_2 = A1_2
          L4_2(L5_2)
        end
      end
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          A1_2.triggered_counter = 1
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_Werewolf_bullet_3"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroDeathKnight_epic_2_atk_explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.on_unit_die
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_unit_die = L9_1
L8_1 = relic
L8_1.update_all_time = true
L8_1 = relic
L8_1.dead_units_count = 0
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
