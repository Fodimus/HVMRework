local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.bullet = "animation_HeroCyberNinja_attack_bullet"
L3_1.explosion_effect = "HeroCyberNinja_sp2_explosion"
L3_1.grenade_tile = "animation_HeroCyberNinja_sp2_grenade"
L2_1.HeroCyberNinja = L3_1
L3_1 = {}
L3_1.bullet = "animation_HeroCyberNinja_attack_bullet"
L3_1.explosion_effect = "HeroCyberNinja_sp2_explosion"
L3_1.grenade_tile = "animation_HeroCyberNinja_sp2_grenade"
L2_1.HeroCyberNinja_rare_1 = L3_1
L3_1 = {}
L3_1.bullet = "animation_HeroCyberNinja_epic_1_attack_bullet"
L3_1.explosion_effect = "HeroCyberNinja_epic_1_sp2_explosion"
L3_1.grenade_tile = "animation_HeroCyberNinja_epic_1_sp2_grenade"
L2_1.HeroCyberNinja_epic_1 = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.bullet
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.grenade_tile
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroCyberNinja_atk
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCyberNinja_atk2
  L4_2 = A1_2.def
  L4_2 = L4_2.skelet
  if L2_2 then
    L5_2 = L2_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L2_1[L4_2]
    L9_2 = L9_2.bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.def = L6_2
  end
  if L3_2 then
    L5_2 = L3_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L2_1[L4_2]
    L9_2 = L9_2.grenade_tile
    L8_2.tile_art = L9_2
    L9_2 = L2_1[L4_2]
    L9_2 = L9_2.explosion_effect
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = L4_2.direction
  A1_2.init_dir = L5_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.orig_target
  if L3_2 then
    L3_2 = A1_2.orig_target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = nil
  L6_2 = A1_2.attack_counter
  L7_2 = A1_2.target
  A1_2.orig_target = L7_2
  if L6_2 == 1 then
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L8_2 = L0_1
    L7_2 = L7_2[L8_2]
    L8_2 = L1_1.create
    L9_2 = L7_2
    L10_2 = L4_2
    L11_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L4_2
    L9_2 = L4_2.add_buff
    L11_2 = L8_2
    L12_2 = L4_2
    L9_2(L10_2, L11_2, L12_2)
  elseif L6_2 == 2 or L6_2 == 4 or L6_2 == 6 then
    L5_2 = A1_2.orig_target
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 3 or L6_2 == 5 or L6_2 == 7 then
    L7_2 = A1_2.orig_target
    A1_2.target = L7_2
    L7_2 = nil
    L8_2 = A1_2.target
    if L8_2 then
      L8_2 = A1_2.target
      L7_2 = L8_2.position
    end
    A1_2.orig_target = nil
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
    if L6_2 < 7 then
      L9_2 = A1_2
      L8_2 = A1_2.select_target
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_66
      end
    end
    L8_2 = A1_2.target
    ::lbl_66::
    A1_2.orig_target = L8_2
  else
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    A1_2.init_dir = nil
    A1_2.orig_target = nil
  end
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroCyberNinja_pasv2
  if L3_2 and L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.orig_target = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L4_2 = L2_2.height
  L5_2 = L2_2.z_speed
  L6_2 = A1_2.def
  L6_2 = L6_2.tile_gravity
  L7_2 = 0.5 * L6_2
  L8_2 = L5_2
  L9_2 = L4_2
  L10_2 = L8_2 ^ 2
  L11_2 = 4 * L7_2
  L11_2 = L11_2 * L9_2
  L10_2 = L10_2 - L11_2
  L11_2 = -L8_2
  L12_2 = L10_2 ^ 0.5
  L11_2 = L11_2 - L12_2
  L12_2 = 2 * L7_2
  L11_2 = L11_2 / L12_2
  L12_2 = L3_2.position
  L13_2 = Engine
  L13_2 = L13_2.vec_sub
  L14_2 = L12_2
  L15_2 = A1_2.unit
  L15_2 = L15_2.position
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = Engine
  L14_2 = L14_2.vec_mult
  L15_2 = L13_2
  L16_2 = 1 / L11_2
  L14_2 = L14_2(L15_2, L16_2)
  L2_2.velocity = L14_2
  L14_2 = A1_2.target
  L14_2 = L14_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_projectile
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L14_2 = nil
  return L14_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L5_2 = A2_2
  L4_2 = A2_2.take_damage
  L6_2 = {}
  L6_2.amount = L3_2
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "mp"
  L7_2 = A1_2.unit
  L6_2.source = L7_2
  L4_2(L5_2, L6_2)
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.self_camp
      L5_2 = A1_2.self_camp
      if L4_2 == L5_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroCyberNinja_pasv
        L6_2 = L4_2
        L5_2 = L4_2.take_effect_on
        L7_2 = A1_2
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if A2_2 then
    L5_2 = A2_2
    L4_2 = A2_2.add_info_popup
    L6_2 = {}
    L6_2.field = "buff"
    L6_2.key = "battle.popup.slow_down"
    L4_2(L5_2, L6_2)
  end
  return L3_2
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L5_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroCyberNinja_ult
L18_1 = L16_1
L17_1 = L16_1.register_additional_buff
L19_1 = L0_1
L17_1(L18_1, L19_1)
L17_1 = override_method
L18_1 = L16_1.start
L19_1 = L6_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.start = L17_1
L17_1 = override_method
L18_1 = L16_1.take_effect_at
L19_1 = L8_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.take_effect_at = L17_1
L17_1 = override_method
L18_1 = L16_1.calc_events_multiplier
L19_1 = L9_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.calc_events_multiplier = L17_1
L17_1 = override_method
L18_1 = L16_1.finish
L19_1 = L11_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.finish = L17_1
L17_1 = override_method
L18_1 = L16_1.select_target
L19_1 = L7_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.select_target = L17_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroCyberNinja_atk
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L3_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroCyberNinja_atk2
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.create_projectile
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_projectile = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L17_1.preload_resources
  L21_1 = L4_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroCyberNinja_pasv
if L19_1 then
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.handle_unit_die_event
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.handle_unit_die_event = L21_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroCyberNinja_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L16_1.take_effect_on
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L16_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.create_buff
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_buff = L21_1
end
