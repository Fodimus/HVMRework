local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_bullet = "animation_HeroScorpion_attack_bullet"
L2_1.HeroScorpion = L3_1
L3_1 = {}
L3_1.atk_bullet = "animation_HeroScorpion_rare_1_attack_bullet"
L2_1.HeroScorpion_rare_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroScorpion_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.atk_bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
  A1_2.orig_target = L5_2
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
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L6_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L5_2 == 2 then
    L6_2 = A1_2.orig_target
    L7_2 = nil
    if L6_2 then
      L7_2 = L6_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L6_2 = L4_2.orig_position
    L4_2.position = L6_2
    L6_2 = A1_2.init_dir
    if not L6_2 then
      L6_2 = L4_2.direction
    end
    L4_2.direction = L6_2
    A1_2.init_dir = nil
  end
end

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.orig_target
  if L4_2 then
    L4_2 = A1_2.orig_target
    L4_2 = L4_2.knock_up_time
    if L4_2 <= 0 then
      L4_2 = A1_2.need_sound
      if L4_2 then
        L4_2 = A1_2.unit
        L4_2 = L4_2.battle
        L4_2 = L4_2.delegate
        if L4_2 then
          L6_2 = L4_2
          L5_2 = L4_2.add_effect
          L7_2 = {}
          L8_2 = Defs
          L8_2 = L8_2.effects
          L8_2 = L8_2.by_name
          L8_2 = L8_2.HeroScorpion_atk2_explosion
          L7_2.def = L8_2
          L8_2 = A1_2.orig_target
          L8_2 = L8_2.position
          L7_2.origin = L8_2
          L5_2(L6_2, L7_2)
        end
        A1_2.need_sound = nil
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.target
    if L6_2 then
      L6_2 = A1_2.target
      A1_2.orig_target = L6_2
      L6_2 = A1_2.unit
      L6_2 = L6_2.battle
      L6_2 = L6_2.delegate
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.add_effect
        L9_2 = {}
        L10_2 = Defs
        L10_2 = L10_2.effects
        L10_2 = L10_2.by_name
        L10_2 = L10_2.HeroScorpion_teleport_start
        L9_2.def = L10_2
        L10_2 = A1_2.orig_target
        L10_2 = L10_2.position
        L9_2.origin = L10_2
        L7_2(L8_2, L9_2)
      end
      L7_2 = A1_2.orig_target
      L7_2 = L7_2.current_skill
      if L7_2 then
        L7_2 = A1_2.orig_target
        L7_2 = L7_2.current_skill
        L8_2 = L7_2
        L7_2 = L7_2.interrupt
        L7_2(L8_2)
        L7_2 = A1_2.casting
        if not L7_2 then
          return
        end
      end
      L7_2 = 329
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L7_2]
      L9_2 = A1_2.orig_target
      L10_2 = L9_2
      L9_2 = L9_2.add_buff
      L11_2 = L8_2
      L12_2 = L4_2
      L9_2(L10_2, L11_2, L12_2)
    end
  elseif L5_2 == 2 then
    L6_2 = A1_2.orig_target
    if not L6_2 then
      goto lbl_133
    end
    L6_2 = A1_2.orig_target
    L7_2 = L6_2
    L6_2 = L6_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      goto lbl_133
    end
    L6_2 = A1_2.orig_target
    L8_2 = L6_2
    L7_2 = L6_2.is_stable
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = {}
      L8_2 = L4_2.position
      L8_2 = L8_2[1]
      L9_2 = L4_2.direction
      L9_2 = L9_2 * 80
      L8_2 = L8_2 + L9_2
      L9_2 = L4_2.position
      L9_2 = L9_2[2]
      L9_2 = L9_2 + 1
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2.position = L7_2
      L8_2 = L4_2
      L7_2 = L4_2.get_jump_borders
      L7_2 = L7_2(L8_2)
      L8_2 = L6_2.position
      L8_2 = L8_2[1]
      L9_2 = L7_2.maxX
      if not (L8_2 > L9_2) then
        L8_2 = L6_2.position
        L8_2 = L8_2[1]
        L9_2 = L7_2.minX
        if not (L8_2 < L9_2) then
          goto lbl_94
        end
      end
      L8_2 = L6_2.position
      L9_2 = L4_2.position
      L9_2 = L9_2[1]
      L10_2 = L4_2.direction
      L10_2 = L10_2 * 80
      L9_2 = L9_2 - L10_2
      L8_2[1] = L9_2
      ::lbl_94::
      L8_2 = L4_2.direction
      L8_2 = -L8_2
      L6_2.direction = L8_2
    end
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.delegate
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.add_effect
      L10_2 = {}
      L11_2 = Defs
      L11_2 = L11_2.effects
      L11_2 = L11_2.by_name
      L11_2 = L11_2.HeroScorpion_teleport_end
      L10_2.def = L11_2
      L11_2 = L6_2.position
      L10_2.origin = L11_2
      L8_2(L9_2, L10_2)
    end
  elseif L5_2 == 3 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L6_2 = A1_2.orig_target
      L7_2 = L6_2
      L6_2 = L6_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = A1_2.orig_target
        L7_2 = L6_2
        L6_2 = L6_2.remove_buff_by_id
        L8_2 = 329
        L6_2(L7_2, L8_2)
        L6_2 = A0_2
        L7_2 = A1_2
        L8_2 = A2_2
        L9_2 = A3_2
        L6_2(L7_2, L8_2, L9_2)
        A1_2.need_sound = true
      end
    end
  end
  ::lbl_133::
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.orig_target
  if L2_2 then
    L2_2 = A1_2.orig_target
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A1_2.orig_target
      L3_2 = L2_2
      L2_2 = L2_2.remove_buff_by_id
      L4_2 = 329
      L2_2(L3_2, L4_2)
    end
  end
  A1_2.orig_target = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L5_2 = A1_2.target
  if L5_2 then
    L5_2 = A1_2.target
    A1_2.orig_target = L5_2
  end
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
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if not L6_2 then
      goto lbl_93
    end
    L6_2 = A1_2.orig_target
    if not L6_2 then
      goto lbl_93
    end
    L8_2 = L4_2
    L7_2 = L4_2.get_jump_borders
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = L6_2.position
    L9_2 = L9_2[1]
    L10_2 = L4_2.direction
    L10_2 = L10_2 * 65
    L9_2 = L9_2 + L10_2
    L10_2 = L6_2.position
    L10_2 = L10_2[2]
    L10_2 = L10_2 + 1
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L4_2.position = L8_2
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L9_2 = L7_2.maxX
    if not (L8_2 > L9_2) then
      L8_2 = L4_2.position
      L8_2 = L8_2[1]
      L9_2 = L7_2.minX
      if not (L8_2 < L9_2) then
        goto lbl_41
      end
    end
    L8_2 = L4_2.position
    L9_2 = L6_2.position
    L9_2 = L9_2[1]
    L10_2 = L4_2.direction
    L10_2 = L10_2 * 100
    L9_2 = L9_2 - L10_2
    L8_2[1] = L9_2
    ::lbl_41::
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L9_2 = L6_2.position
    L9_2 = L9_2[1]
    L8_2 = L8_2 > L9_2
    if L8_2 then
      L9_2 = L4_2.direction
      if L9_2 == 1 then
        goto lbl_59
      end
    end
    L9_2 = L4_2.direction
    ::lbl_59::
    if L9_2 == -1 and not L8_2 then
      L9_2 = L4_2.direction
      L9_2 = -L9_2
      L4_2.direction = L9_2
    end
  elseif L5_2 == 2 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L6_2 = A1_2.orig_target
      L7_2 = nil
      if L6_2 then
        L7_2 = L6_2.position
      end
      L8_2 = A0_2
      L9_2 = A1_2
      L10_2 = L7_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  elseif L5_2 == 3 then
    L6_2 = {}
    L7_2 = L4_2.orig_position
    L7_2 = L7_2[1]
    L8_2 = L4_2.orig_position
    L8_2 = L8_2[2]
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
    L6_2 = A1_2.init_dir
    if not L6_2 then
      L6_2 = L4_2.direction
    end
    L4_2.direction = L6_2
  end
  ::lbl_93::
end

function L14_1(A0_2, A1_2)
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

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroScorpion_pasv2
  L4_2 = L3_2.count
  if L4_2 then
    L4_2 = L3_2.count
    if not L4_2 then
      goto lbl_35
    end
    L4_2 = L3_2.count
    L5_2 = L3_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if not (L4_2 < L5_2) then
      goto lbl_35
    end
  end
  L4_2 = L3_2.timer
  L4_2 = L4_2 - A2_2
  L3_2.timer = L4_2
  L4_2 = L3_2.timer
  if L4_2 < 0 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_on
    L6_2 = A1_2
    L7_2 = A1_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L3_2.count
    if not L4_2 then
      L4_2 = 0
    end
    L4_2 = L4_2 + 1
    L3_2.count = L4_2
    L4_2 = L3_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[2]
    L3_2.timer = L4_2
  end
  ::lbl_35::
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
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
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L18_1 = hero
L19_1 = override_method
L20_1 = hero
L20_1 = L20_1.reset
L21_1 = L3_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.reset = L19_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroScorpion_atk
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.preload_resources
  L21_1 = L17_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroScorpion_ult
L21_1 = L19_1
L20_1 = L19_1.register_additional_buff
L22_1 = L0_1
L20_1(L21_1, L22_1)
L20_1 = override_method
L21_1 = L19_1.start
L22_1 = L4_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.start = L20_1
L20_1 = override_method
L21_1 = L19_1.take_effect_at
L22_1 = L5_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.take_effect_at = L20_1
L20_1 = override_method
L21_1 = L19_1.finish
L22_1 = L6_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.finish = L20_1
L20_1 = override_method
L21_1 = L19_1.calc_events_multiplier
L22_1 = L7_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.calc_events_multiplier = L20_1
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroScorpion_atk2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroScorpion_atk2_explosion
  L21_1(L22_1, L23_1)
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroScorpion_teleport_end
  L21_1(L22_1, L23_1)
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroScorpion_teleport_start
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.update
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.update = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroScorpion_atk3
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroScorpion_pasv2
if L22_1 then
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.update
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.update = L24_1
  L23_1 = L22_1.def
  L23_1 = L23_1.script_args
  L23_1 = L23_1[2]
  L22_1.timer = L23_1
end
