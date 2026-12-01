local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 5
L2_1 = 9
L3_1 = 6

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.def
  L2_2 = L2_2.tags
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 == "fly" then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L5_1(A0_2, A1_2)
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.source_relic
  L4_2 = L3_2
  L3_2 = L3_2.do_damage
  L5_2 = A2_2
  L6_2 = A1_2.damage
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = L4_1
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = Buff
      L4_2 = L4_2.create
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = L3_1
      L5_2 = L5_2[L6_2]
      L6_2 = A2_2
      L7_2 = A1_2.caster
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A2_2
      L5_2 = A2_2.add_buff
      L7_2 = L4_2
      L8_2 = A1_2.caster
      L5_2(L6_2, L7_2, L8_2)
    end
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroAlien_sp2_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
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
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.search_all_targets
    L8_2 = L1_2.opp_camp
    L9_2 = {}
    L9_2.enchanted = true
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L6_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    L5_2 = L8_2
    L4_2 = L7_2
  end
  if not L4_2 then
    return
  end
  if L4_2 then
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
    L9_2.effect = "animation_Jupiter_sp3_bullet"
    L9_2.interval = 0
    L9_2.time = 4
    L9_2.z = 5
    L10_2 = 600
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
    L12_2 = L1_2.position
    L12_2 = L12_2[1]
    L13_2 = L4_2.position
    L13_2 = L13_2[1]
    if L12_2 > L13_2 then
      L9_2.reflection = false
      L10_2 = -600
    else
      L9_2.reflection = true
    end
    L12_2 = {}
    L13_2 = {}
    L14_2 = L10_2
    L15_2 = 0
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.velocity = L13_2
    L12_2.start_position = L7_2
    L12_2.end_position = L8_2
    L12_2.aoe = 50
    L12_2.caster = L1_2
    L12_2.damage = L11_2
    L12_2.source_relic = A0_2
    L13_2 = L0_1.create
    L14_2 = L1_2
    L15_2 = L9_2
    L16_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = override_method
    L15_2 = L13_2.take_effect_at
    L16_2 = L5_1
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.take_effect_at = L14_2
    L14_2 = override_method
    L15_2 = L13_2.take_effect_on
    L16_2 = L6_1
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.take_effect_on = L14_2
    L13_2.triggered_unit = L4_2
    L15_2 = L2_2
    L14_2 = L2_2.add_area
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L1_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
      return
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
      L6_2 = L2_1
      if L5_2 >= L6_2 then
        A1_2.update_all_time = false
        return
      end
      L5_2 = L7_1
      L6_2 = A1_2
      L5_2(L6_2)
      L5_2 = A1_2.triggered_counter
      L5_2 = L5_2 + 1
      A1_2.triggered_counter = L5_2
      L5_2 = A1_2.tick_time
      L6_2 = L1_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L9_1(A0_2, A1_2)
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
  L3_2 = L7_1
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A0_2.triggered_counter
  L3_2 = L3_2 + 1
  A0_2.triggered_counter = L3_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_Jupiter_sp3_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAlien_sp2_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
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
