local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 307
L3_1 = {}
L4_1 = {}
L4_1.bullet = "animation_HeroHeartbreaker_bullet"
L4_1.dynamite = "animation_HeroHeartbreaker_bullet_2"
L4_1.heart = "HeroHeartbreaker_heart"
L4_1.sword = "HeroHeartbreaker_sword"
L3_1.HeroHeartbreaker = L4_1
L4_1 = {}
L4_1.bullet = "animation_HeroHeartbreaker_rare_1_bullet"
L4_1.dynamite = "animation_HeroHeartbreaker_rare_1_bullet_2"
L4_1.heart = "HeroHeartbreaker_rare_1_heart"
L4_1.sword = "HeroHeartbreaker_sword"
L3_1.HeroHeartbreaker_rare_1 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroHeartbreaker_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroHeartbreaker_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.dynamite
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_counter
  if 1 < L3_2 then
    L4_2 = A1_2.target
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L7_2 = A1_2.target
    A1_2.orig_target = L7_2
    if L5_2 then
      L7_2 = L4_2.direction
      A1_2.init_dir = L7_2
      L7_2 = {}
      L8_2 = L5_2.position
      L8_2 = L8_2[1]
      L9_2 = L4_2.direction
      L9_2 = L9_2 * 60
      L8_2 = L8_2 - L9_2
      L9_2 = L5_2.position
      L9_2 = L9_2[2]
      L9_2 = L9_2 + 1
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L4_2.position = L7_2
      L7_2 = L4_2.position
      L7_2 = L7_2[1]
      if not (799 < L7_2) then
        L7_2 = L4_2.position
        L7_2 = L7_2[1]
      end
      if L7_2 < 1 then
        L7_2 = L4_2.position
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        L9_2 = L4_2.direction
        L9_2 = L9_2 * 60
        L8_2 = L8_2 + L9_2
        L7_2[1] = L8_2
      end
    end
  elseif L6_2 == 2 then
    L7_2 = A1_2.orig_target
    A1_2.target = L7_2
    L7_2 = nil
    L8_2 = A1_2.orig_target
    if L8_2 then
      L8_2 = A1_2.target
      L7_2 = L8_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L7_2 = {}
    L8_2 = L4_2.orig_position
    L8_2 = L8_2[1]
    L9_2 = L4_2.orig_position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    A1_2.init_dir = nil
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroHeartbreaker_atk5
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A2_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.attack_counter = 0
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroHeartbreaker_atk4
  if L4_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.allies_die
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = L4_2.def
    L6_2 = L6_2.base_value
    L6_2 = L5_2 * L6_2
    L3_2 = L3_2 + L6_2
  end
  return L3_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.attack_counter = 0
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.height
  L4_2 = L2_2.z_speed
  L5_2 = A1_2.def
  L5_2 = L5_2.tile_gravity
  L6_2 = 0.5 * L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  L9_2 = L7_2 ^ 2
  L10_2 = 4 * L6_2
  L10_2 = L10_2 * L8_2
  L9_2 = L9_2 - L10_2
  L10_2 = -L7_2
  L11_2 = L9_2 ^ 0.5
  L10_2 = L10_2 - L11_2
  L11_2 = 2 * L6_2
  L10_2 = L10_2 / L11_2
  L11_2 = A1_2.target
  if L11_2 then
    L11_2 = A1_2.target
    L11_2 = L11_2.position
  end
  L12_2 = {}
  L13_2 = L11_2[1]
  L14_2 = L11_2[2]
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = Engine
  L13_2 = L13_2.vec_sub
  L14_2 = L12_2
  L15_2 = A1_2.unit
  L15_2 = L15_2.position
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = Engine
  L14_2 = L14_2.vec_mult
  L15_2 = L13_2
  L16_2 = 1 / L10_2
  L14_2 = L14_2(L15_2, L16_2)
  L2_2.velocity = L14_2
  L14_2 = A1_2.unit
  L14_2 = L14_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_projectile
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L14_2 = nil
  return L14_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L6_2 = A1_2.unit
  L7_2 = L6_2.def
  L7_2 = L7_2.skelet
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L10_2 = A1_2.def
  L10_2 = L10_2.buff_id
  L9_2 = L9_2[L10_2]
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L12_2 = L3_1[L7_2]
  L12_2 = L12_2.heart
  L11_2 = L11_2[L12_2]
  L10_2.effect = L11_2
  L11_2 = L3_1[L7_2]
  L11_2 = L11_2.heart
  L10_2.effect_name = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 1
  L10_2 = L3_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = #L4_2
    if 0 < L13_2 then
      L14_2 = L5_2
      L13_2 = L5_2.random
      L15_2 = 1
      L16_2 = #L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = Buff
      L14_2 = L14_2.create
      L15_2 = L8_2
      L16_2 = L4_2[L13_2]
      L17_2 = L6_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L4_2[L13_2]
      L16_2 = L15_2
      L15_2 = L15_2.add_buff
      L17_2 = L14_2
      L18_2 = L6_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = L4_2
      L17_2 = L13_2
      L15_2(L16_2, L17_2)
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.allies_die
      if not L4_2 then
        L4_2 = 0
      end
      L4_2 = L4_2 + 1
      A1_2.allies_die = L4_2
      L5_2 = A1_2
      L4_2 = A1_2.add_info_popup
      L6_2 = {}
      L6_2.field = "damage"
      L6_2.key = "battle.popup.attack_enhanced"
      L6_2.pause = 0.2
      L4_2(L5_2, L6_2)
    end
  end
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.bullet
  L4_2(L5_2, L6_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.dynamite
  L4_2(L5_2, L6_2)
end

L18_1 = hero
L19_1 = override_method
L20_1 = hero
L20_1 = L20_1.reset
L21_1 = L4_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.reset = L19_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroHeartbreaker_ult
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L3_1[L22_1]
  L22_1 = L22_1.sword
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L5_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L6_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L18_1.power
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.power = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroHeartbreaker_atk
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L16_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroHeartbreaker_atk2
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.create_projectile
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_projectile = L21_1
  L21_1 = override_method
  L22_1 = L20_1.preload_resources
  L23_1 = L17_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.preload_resources = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroHeartbreaker_atk3
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L3_1[L25_1]
  L25_1 = L25_1.heart
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroHeartbreaker_atk4
if L22_1 then
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.handle_unit_die_event
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.handle_unit_die_event = L24_1
end
