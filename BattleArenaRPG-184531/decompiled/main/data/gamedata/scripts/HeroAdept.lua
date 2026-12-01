local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_sp3_bullet"
L2_1.HeroAdept = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_rare_1_sp3_bullet"
L2_1.HeroAdept_rare_1 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_epic_1_sp3_bullet"
L2_1.HeroAdept_epic_1 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_heroic_1_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_heroic_1_sp3_bullet"
L2_1.HeroAdept_heroic_1 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_epic_2_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_epic_2_sp3_bullet"
L2_1.HeroAdept_epic_2 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_sp3_bullet"
L2_1.HeroAdept_epic_3 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_sp3_bullet"
L2_1.HeroAdept_epic_4 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_sp3_bullet"
L2_1.HeroAdept_epic_5 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_epic_2_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_heroic_1_sp3_bullet"
L2_1.HeroAdept_heroic_2 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_epic_6_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_epic_6_sp3_bullet"
L2_1.HeroAdept_epic_6 = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroAdept_epic_2_atk_bullet"
L3_1.atk3_bullet = "animation_HeroAdept_epic_1_sp3_bullet"
L2_1.HeroAdept_epic_7 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAdept_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroAdept_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.atk3_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 5
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.ult_casting
  if L3_2 then
    L3_2 = A1_2.target_selected
    if not L3_2 then
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
      A1_2.target_selected = true
    end
    L3_2 = A1_2.target
    if L3_2 then
      L3_2 = A1_2.target
      if L3_2 then
        goto lbl_22
      end
    end
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    ::lbl_22::
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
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
  A1_2.ult_casting = true
  A1_2.target_selected = nil
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.target
  if A2_2 == L3_2 then
    L3_2 = A1_2.unit
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L5_2 = L3_2.skills
    L5_2 = L5_2.HeroAdept_pasv2
    if L5_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L4_2 = L4_2 + L6_2
    end
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L8_2.amount = L4_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "hp"
    L8_2.source = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 and 0 < L6_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        if L5_2 then
          L8_2 = L5_2
          L7_2 = L5_2.take_effect_on
          L9_2 = A2_2
          L7_2(L8_2, L9_2)
        end
        L7_2 = true
        L8_2 = L6_2
        return L7_2, L8_2
    end
    else
      L7_2 = false
      return L7_2
    end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.skills
      L5_2 = L5_2.HeroAdept_pasv2
      if L5_2 then
        L7_2 = L5_2
        L6_2 = L5_2.take_effect_on
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
      end
    end
    L5_2 = L3_2
    L6_2 = L4_2
    return L5_2, L6_2
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.ult_casting = nil
  A1_2.target_selected = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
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
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 5 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  else
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2(L4_2, L5_2)
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAdept_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L18_1(A0_2, A1_2, A2_2)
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
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L19_1(A0_2, A1_2, A2_2)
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
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.atk3_bullet
  L4_2(L5_2, L6_2)
end

L20_1 = hero
L21_1 = override_method
L22_1 = hero
L22_1 = L22_1.reset
L23_1 = L3_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroAdept_atk
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.preload_resources
  L23_1 = L18_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.preload_resources = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroAdept_ult
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L0_1
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L4_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
  L22_1 = override_method
  L23_1 = L21_1.select_target
  L24_1 = L5_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.select_target = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroAdept_atk2
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L0_1
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.start
  L25_1 = L11_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.start = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_events_multiplier
  L25_1 = L10_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_events_multiplier = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
  L23_1 = override_method
  L24_1 = L22_1.select_target
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.select_target = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L12_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroAdept_atk3
if L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.preload_resources
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.preload_resources = L24_1
  L24_1 = override_method
  L25_1 = L23_1.create_projectile
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.create_projectile = L24_1
  L24_1 = override_method
  L25_1 = L23_1.calc_track_multiplier
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_track_multiplier = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroAdept_pasv2
if L24_1 then
  L25_1 = override_method
  L26_1 = L21_1.power
  L27_1 = L17_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.power = L25_1
end
