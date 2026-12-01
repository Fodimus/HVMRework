local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.spear = "animation_HeroMonkeyKing_bullet"
L3_1.spear_sp2 = "animation_HeroMonkeyKing_bullet_sp2"
L2_1.HeroMonkeyKing = L3_1
L3_1 = {}
L3_1.spear = "animation_HeroMonkeyKing_rare_1_bullet"
L3_1.spear_sp2 = "animation_HeroMonkeyKing_bullet_sp2"
L2_1.HeroMonkeyKing_rare_1 = L3_1
L3_1 = {}
L3_1.spear = "animation_HeroPunisher_bullet"
L3_1.spear_sp2 = "animation_HeroMonkeyKingSnow_bullet_sp2"
L2_1.HeroMonkeyKingSnow = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = hero
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroMonkeyKing_atk
  L3_2 = hero
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroMonkeyKing_atk2
  L4_2 = A1_2.def
  L4_2 = L4_2.skelet
  if L3_2 then
    L5_2 = L3_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L2_1[L4_2]
    L9_2 = L9_2.spear_sp2
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L2_2 then
    L5_2 = L2_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L2_1[L4_2]
    L9_2 = L9_2.spear
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.def = L6_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A3_2 == A1_2 then
    L4_2 = A3_2.action_name
    if L4_2 == "ult" then
      L4_2 = A1_2.skills
      L4_2 = L4_2.HeroMonkeyKing_ult
      if L4_2 then
        L6_2 = A1_2
        L5_2 = A1_2.take_heal
        L7_2 = L4_2.def
        L7_2 = L7_2.script_args
        L7_2 = L7_2[1]
        L8_2 = "mp"
        L9_2 = A1_2
        L5_2(L6_2, L7_2, L8_2, L9_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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

function L6_1(A0_2, A1_2, A2_2)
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

function L7_1(A0_2, A1_2)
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
  elseif 1 < L6_2 and L6_2 < 8 then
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

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = {}
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.HeroSeaWolf_shield
  L3_2.def = L4_2
  if L2_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.add_effect
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      L2_2.HeroMonkeyKing_atk2_effect = L4_2
    end
  end
  return
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2.HeroMonkeyKing_atk2_effect
  if L3_2 then
    L3_2 = L2_2.HeroMonkeyKing_atk2_effect
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
    L2_2.HeroMonkeyKing_atk2_effect = nil
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L10_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 - 2
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.spear_sp2
  L4_2(L5_2, L6_2)
end

function L14_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.spear
  L4_2(L5_2, L6_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.handle_unit_die_event
L18_1 = L4_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.handle_unit_die_event = L16_1
L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L3_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroMonkeyKing_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L0_1
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.select_target
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.select_target = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L12_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroMonkeyKing_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroSeaWolf_shield
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.create_buff
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_buff = L17_1
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroMonkeyKing_atk
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L14_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
end
