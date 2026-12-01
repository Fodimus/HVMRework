local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A1_2.cast_after_death = true
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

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
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.caster
    L5_2 = L5_2.opp_camp
    if L4_2 == L5_2 then
      L5_2 = A2_2
      L4_2 = A2_2.take_damage
      L6_2 = A1_2.damage
      L4_2(L5_2, L6_2)
      L5_2 = A2_2
      L4_2 = A2_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.animation_HeroFrost_atk_explosion
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
    else
      L4_2 = A1_2.p_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_heal
      L6_2 = A2_2
      L7_2 = A1_2.damage
      L7_2 = L7_2.amount
      L8_2 = "hp"
      L9_2 = A1_2.damage
      L9_2 = L9_2.source
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L5_2 = A2_2
      L4_2 = A2_2.add_effect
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
  L1_2 = A0_2.caster
  L2_2 = L1_2.battle
  L3_2 = A0_2.p_relic
  L4_2 = L3_2
  L3_2 = L3_2.search_camp_targets
  L5_2 = Constants
  L5_2 = L5_2.camp
  L5_2 = L5_2.both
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
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L6_2 = A0_2.p_relic
    L7_2 = L6_2
    L6_2 = L6_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  end
  if not L4_2 then
    return
  end
  L6_2 = L1_2.position
  L6_2 = L6_2[2]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L6_2 = L6_2 + L7_2
  L6_2 = L6_2 * 0.5
  L7_2 = {}
  L8_2 = L1_2.position
  L8_2 = L8_2[1]
  L9_2 = L6_2 - 30
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L10_2 = L6_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = L1_2.opp_camp
  L9_2.affected_camp = L10_2
  L9_2.position = L7_2
  L9_2.effect = "animation_MonsDefiler_bullet"
  L9_2.interval = 0
  L9_2.time = 4
  L9_2.z = 5
  L10_2 = 300
  L11_2 = L1_2.position
  L11_2 = L11_2[1]
  L12_2 = L4_2.position
  L12_2 = L12_2[1]
  if L11_2 > L12_2 then
    L9_2.reflection = false
    L10_2 = -300
  else
    L9_2.reflection = true
  end
  L11_2 = {}
  L12_2 = {}
  L13_2 = L10_2
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.velocity = L12_2
  L11_2.start_position = L7_2
  L11_2.end_position = L8_2
  L11_2.aoe = 50
  L11_2.caster = L1_2
  L12_2 = A0_2.damage
  L11_2.damage = L12_2
  L12_2 = A0_2.p_relic
  L11_2.p_relic = L12_2
  L12_2 = L0_1.create
  L13_2 = L1_2
  L14_2 = L9_2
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.bombs_count
  if 8 <= L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.terminate
    L2_2(L3_2)
    return
  end
  L2_2 = L4_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.bombs_count
  L2_2 = L2_2 + 1
  A1_2.bombs_count = L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.unit
  L3_2 = 5
  L4_2 = common
  L4_2 = L4_2.copy
  L5_2 = L2_2.position
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L2_2.opp_camp
  L5_2.affect_camp = L6_2
  L5_2.position = L4_2
  L5_2.interval = 0.5
  L5_2.time = L3_2
  L5_2.timer = 0.5
  L5_2.effect = "HeroMummySnow#animation_HeroMummy_Sp3_Snow"
  L5_2.effect_scale = 0.1
  L5_2.z = 5
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L2_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = {}
  L7_2.caster = L2_2
  L7_2.damage = L6_2
  L8_2 = L2_2.opp_camp
  L7_2.affected_camp = L8_2
  L8_2 = {}
  L7_2.skill_affected_units = L8_2
  L8_2 = A0_2.buff_def
  L7_2.buff_def = L8_2
  L7_2.bombs_count = 0
  L7_2.p_relic = A0_2
  L8_2 = L0_1.create
  L9_2 = L2_2
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.terminate
  L11_2 = L5_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.terminate = L9_2
  L9_2 = override_method
  L10_2 = L8_2.take_effect_at
  L11_2 = L6_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_at = L9_2
  L9_2 = L2_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_MonsDefiler_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.animation_HeroFrost_atk_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Tornado
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.on_die
L12_1 = L1_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_die = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
