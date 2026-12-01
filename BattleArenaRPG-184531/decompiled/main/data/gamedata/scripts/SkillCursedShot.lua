local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.caster
  L3_2 = A0_2.source_relic
  L4_2 = L2_2.battle
  L5_2 = L0_1.get_ideal_bot
  L6_2 = A1_2.proto
  L6_2 = L6_2.id
  L7_2 = A1_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A1_2.proto
  L7_2 = L7_2.id
  L6_2.id = L7_2
  L7_2 = A1_2.level
  L6_2.level = L7_2
  L7_2 = A1_2.stars
  L6_2.stars = L7_2
  L7_2 = A1_2.rank
  L6_2.rank = L7_2
  L7_2 = A1_2.active_skin
  L6_2.active_skin = L7_2
  L7_2 = L5_2.equip
  L6_2.equip = L7_2
  L7_2 = L5_2.skills
  L6_2.skills = L7_2
  L7_2 = A1_2.proto
  L7_2 = L7_2.selected_at
  L6_2.selected_at = L7_2
  L7_2 = {}
  L7_2.is_monster = true
  L8_2 = A1_2.config
  L8_2 = L8_2.hp_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.hp_mod = L8_2
  L8_2 = A1_2.config
  L8_2 = L8_2.dps_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.dps_mod = L8_2
  L8_2 = Unit
  L9_2 = L8_2
  L8_2 = L8_2.get_position_near_target
  L10_2 = A1_2.position
  L11_2 = A1_2.direction
  L12_2 = 70
  L13_2 = 0
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L8_2 then
    L9_2 = nil
    return L9_2
  end
  L9_2 = Unit
  L9_2 = L9_2.create
  L10_2 = L6_2
  L11_2 = L2_2.self_camp
  L12_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.on_end_battle
  L12_2 = L3_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.on_end_battle = L10_2
  L10_2 = L2_2.self_camp
  L9_2.direction = L10_2
  L10_2 = override_method
  L11_2 = L9_2.handle_unit_die_event
  L12_2 = L2_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.handle_unit_die_event = L10_2
  L9_2.manual_skill = nil
  L11_2 = L4_2
  L10_2 = L4_2.summon_unit
  L12_2 = L9_2
  L13_2 = L8_2
  L14_2 = L2_2
  L15_2 = "Idle"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L9_2
  L10_2 = L9_2.add_effect
  L12_2 = {}
  L13_2 = Defs
  L13_2 = L13_2.effects
  L13_2 = L13_2.by_name
  L13_2 = L13_2.HeroBard_heroic_4_sp1_goal
  L12_2.def = L13_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.add_must_die
  L12_2 = {}
  L12_2.caster = L3_2
  L10_2(L11_2, L12_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.cast_after_death = true
  L3_2 = A1_2
  L2_2 = A1_2.activate
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = {}
      L5_2 = Constants
      L5_2 = L5_2.damage_type
      L5_2 = L5_2.holy
      L4_2.damage_type = L5_2
      L4_2.field = "hp"
      L5_2 = A1_2.source_relic
      L5_2 = L5_2.unit
      L4_2.source = L5_2
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.get_arg0
      L5_2 = L5_2(L6_2)
      L4_2.amount = L5_2
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.do_damage
      L7_2 = A2_2
      L8_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 then
        L6_2 = A2_2
        L5_2 = A2_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.hit
        L7_2.def = L8_2
        L7_2.external = true
        L5_2(L6_2, L7_2)
        L6_2 = A2_2
        L5_2 = A2_2.is_alive
        L5_2 = L5_2(L6_2)
        if not L5_2 then
          L5_2 = L4_1
          L6_2 = A1_2
          L7_2 = A2_2
          L5_2(L6_2, L7_2)
        end
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L2_2.position
  L4_2 = L4_2[2]
  L5_2 = A1_2.position
  L5_2 = L5_2[2]
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L5_2 = {}
  L6_2 = L2_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2 - 30
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A1_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L2_2.opp_camp
  L7_2.affected_camp = L8_2
  L7_2.position = L5_2
  L7_2.effect = "animation_MonsBug_bullet"
  L7_2.effect_scale = 0.1
  L7_2.interval = 0
  L7_2.time = 4
  L7_2.z = 5
  L8_2 = 300
  L9_2 = L2_2.position
  L9_2 = L9_2[1]
  L10_2 = A1_2.position
  L10_2 = L10_2[1]
  if L9_2 > L10_2 then
    L7_2.reflection = false
    L8_2 = -300
  else
    L7_2.reflection = true
  end
  L9_2 = {}
  L10_2 = {}
  L11_2 = L8_2
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.velocity = L10_2
  L9_2.start_position = L5_2
  L9_2.end_position = L6_2
  L9_2.aoe = 50
  L9_2.caster = L2_2
  L9_2.source_relic = A0_2
  L10_2 = L1_1.create
  L11_2 = L2_2
  L12_2 = L7_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.take_effect_at
  L13_2 = L6_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_at = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L7_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L10_2.triggered_unit = A1_2
  L12_2 = L3_2
  L11_2 = L3_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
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
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L8_1
    L6_2 = A0_2
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_MonsBug_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBard_heroic_4_sp1_goal
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.on_die
L14_1 = L5_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.on_die = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
