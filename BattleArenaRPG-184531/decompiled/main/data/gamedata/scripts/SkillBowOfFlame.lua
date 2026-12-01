local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 0.75
L1_1 = 2
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.tick_timer
  L3_2 = L3_2 + A2_2
  A1_2.tick_timer = L3_2
  L3_2 = A1_2.tick_timer
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = A1_2.caster
    L4_2 = A1_2.unit
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.holy
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L5_2.source = L3_2
    L6_2 = A1_2.triggered_value
    L5_2.amount = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.take_damage
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.Flame_hit
      L8_2.def = L9_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.tick_timer
    L7_2 = L1_1
    L6_2 = L6_2 - L7_2
    A1_2.tick_timer = L6_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = Engine
    L6_2 = L6_2.calc_distance_linear
    L7_2 = L5_2.position
    L8_2 = A1_2.position
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2.buff_effects
    L7_2 = L7_2.untargetable
    L7_2 = not L7_2
    if L7_2 then
      L9_2 = A1_2
      L8_2 = A1_2.take_effect_on
      L10_2 = L5_2
      L8_2(L9_2, L10_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.targets
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A1_2.targets
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L5_2 = A1_2.source_relic
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L5_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.buff
      L8_2 = A2_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = L5_2
      L7_2 = L5_2.get_arg0
      L7_2 = L7_2(L8_2)
      L6_2.triggered_value = L7_2
      L6_2.tick_timer = 0
      L7_2 = override_method
      L8_2 = L6_2.update
      L9_2 = L5_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.update = L7_2
      L8_2 = A2_2
      L7_2 = A2_2.add_buff
      L9_2 = L6_2
      L10_2 = L4_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_init_dir
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = L3_2 + 50
  L5_2 = L5_2 * L2_2
  L5_2 = L3_2 - L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_init_dir
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = L3_2 + 50
  L5_2 = L5_2 * L2_2
  L5_2 = L3_2 + L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L8_1
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L9_1
  L6_2 = L2_2
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L2_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L4_2
  L6_2.effect = "HeroMonkeyKing#animation_HeroMonkeyKing_bullet_sp2"
  L6_2.interval = 0
  L6_2.time = 4
  L8_2 = L2_2
  L7_2 = L2_2.get_init_dir
  L7_2 = L7_2(L8_2)
  L7_2 = 600 * L7_2
  L9_2 = L2_2
  L8_2 = L2_2.get_init_dir
  L8_2 = L8_2(L9_2)
  if L8_2 == 1 then
    L6_2.reflection = false
  else
    L6_2.reflection = true
  end
  L8_2 = {}
  L9_2 = {}
  L10_2 = L7_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L8_2.start_position = L4_2
  L8_2.end_position = L5_2
  L8_2.aoe = 50
  L8_2.start_damage = 0
  L8_2.damage = nil
  L8_2.source_relic = A0_2
  L9_2 = L2_1.create
  L10_2 = L2_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L6_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_on
  L12_2 = L7_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_on = L10_2
  L10_2 = {}
  L9_2.targets = L10_2
  L11_2 = L3_2
  L10_2 = L3_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Flame_hit
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroMonkeyKing_bullet_sp2"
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
L15_1 = L4_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L12_1.cast_after_death = true
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "apply"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
