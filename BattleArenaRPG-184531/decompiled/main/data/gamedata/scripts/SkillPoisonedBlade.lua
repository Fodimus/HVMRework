local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 0.75
L1_1 = 1
L2_1 = 2000
L3_1 = require
L4_1 = "model.battle.area"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A1_2.caster
    L3_2.source = L4_2
    L4_2 = A1_2.triggered_damage
    L3_2.amount = L4_2
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_damage
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    A1_2.tick_time = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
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

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.small_hit
  L4_2.def = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.unit
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = assert
      L7_2 = A1_2.source_relic
      L7_2 = L7_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.buff
      L6_2 = L6_2(L7_2)
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.shader_green
      L7_2.effect = L8_2
      L7_2.effect_name = "shader_green"
      L8_2 = A1_2.buff_time
      L7_2.time = L8_2
      L7_2.not_need_mod = true
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L5_2
      L8_2 = A2_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = L5_2.time
      L6_2.timer = L7_2
      L6_2.tick_time = 0
      L7_2 = L2_1
      L6_2.triggered_damage = L7_2
      L7_2 = override_method
      L8_2 = L6_2.update
      L9_2 = L6_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.update = L7_2
      L7_2 = override_method
      L8_2 = L6_2.on_added
      L9_2 = L8_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.on_added = L7_2
      L8_2 = A2_2
      L7_2 = A2_2.add_buff
      L9_2 = L6_2
      L10_2 = L4_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = math
  L4_2 = L4_2.huge
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.search_camp_targets
  L8_2 = L2_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = true
  L9_2.is_boss = true
  L10_2 = Constants
  L10_2 = L10_2.unit_type
  L10_2 = L10_2.hero
  L9_2.unit_type = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = Engine
    L12_2 = L12_2.calc_distance_linear
    L13_2 = L11_2.position
    L14_2 = L2_2.position
    L12_2 = L12_2(L13_2, L14_2)
    if L4_2 >= L12_2 then
      L5_2 = L11_2
      L4_2 = L12_2
    end
  end
  if L5_2 then
    L7_2 = L2_2.position
    L7_2 = L7_2[2]
    L8_2 = L5_2.position
    L8_2 = L8_2[2]
    L7_2 = L7_2 + L8_2
    L7_2 = L7_2 * 0.5
    L8_2 = {}
    L9_2 = L2_2.position
    L9_2 = L9_2[1]
    L10_2 = L7_2 - 30
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = {}
    L10_2 = L5_2.position
    L10_2 = L10_2[1]
    L11_2 = L7_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L10_2 = {}
    L11_2 = L2_2.opp_camp
    L10_2.affected_camp = L11_2
    L10_2.position = L8_2
    L10_2.effect = "HeroNinja#animation_HeroNinja_atk3_bullet"
    L10_2.interval = 0
    L10_2.time = 4
    L10_2.z = 5
    L11_2 = 600
    L12_2 = L2_2.position
    L12_2 = L12_2[1]
    L13_2 = L5_2.position
    L13_2 = L13_2[1]
    if L12_2 > L13_2 then
      L10_2.reflection = false
      L11_2 = -600
    else
      L10_2.reflection = true
    end
    L12_2 = {}
    L13_2 = {}
    L14_2 = L11_2
    L15_2 = 0
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.velocity = L13_2
    L12_2.start_position = L8_2
    L12_2.end_position = L9_2
    L12_2.aoe = 50
    L12_2.start_damage = 0
    L12_2.damage = nil
    L14_2 = A0_2
    L13_2 = A0_2.get_arg0
    L13_2 = L13_2(L14_2)
    L12_2.buff_time = L13_2
    L12_2.source_relic = A0_2
    L13_2 = L3_1.create
    L14_2 = L2_2
    L15_2 = L10_2
    L16_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = override_method
    L15_2 = L13_2.take_effect_at
    L16_2 = L7_1
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.take_effect_at = L14_2
    L14_2 = override_method
    L15_2 = L13_2.take_effect_on
    L16_2 = L9_1
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.take_effect_on = L14_2
    L13_2.triggered_unit = L5_2
    L15_2 = L3_2
    L14_2 = L3_2.add_area
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroNinja_atk3_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.small_hit
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L5_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
