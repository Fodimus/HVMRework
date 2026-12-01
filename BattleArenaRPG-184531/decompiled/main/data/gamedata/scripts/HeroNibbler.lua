local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = {}
L1_1 = {}
L1_1.bullet = "animation_Nibbler_bullet"
L1_1.splash = "Nibbler_splash"
L1_1.splash_sound = "Nibbler_splash_sound"
L0_1.HeroNibbler = L1_1
L1_1 = {}
L1_1.bullet = "animation_Nibbler_rare_1_bullet"
L1_1.splash = "Nibbler_rare_1_splash"
L1_1.splash_sound = "Nibbler_rare_1_splash_sound"
L0_1.HeroNibbler_rare_1 = L1_1
L1_1 = {}
L1_1[0] = 0
L1_1[1] = 15
L1_1[2] = 10
L1_1[3] = 15
L1_1[4] = 5
L1_1[5] = 15
L1_1[6] = 5
L1_1[7] = 5
L1_1[8] = 5
L1_1[9] = 5

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.def
  L3_2 = A1_2.attack_counter
  L4_2 = L1_1[L3_2]
  if not L4_2 then
    L4_2 = 0
  end
  if L3_2 == 0 then
    L5_2 = A1_2.buff_def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L2_2
    L8_2 = {}
    L9_2 = Constants
    L9_2 = L9_2.skill_track_type
    L9_2 = L9_2.projectile
    L8_2.track_type = L9_2
    L8_2.buff_id = 0
    L6_2 = L6_2(L7_2, L8_2)
    A1_2.def = L6_2
    A1_2.buff_def = nil
    L6_2 = A0_2
    L7_2 = A1_2
    L6_2(L7_2)
    A1_2.def = L2_2
    A1_2.buff_def = L5_2
    return
  elseif L3_2 < 5 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L2_2
    L7_2 = {}
    L7_2.move_forward = L4_2
    L7_2.knock_up = 0.1
    L7_2.knock_back = 10
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.def = L5_2
    L5_2 = A0_2
    L6_2 = A1_2
    L5_2(L6_2)
    A1_2.def = L2_2
    return
  elseif L3_2 == 5 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L2_2
    L7_2 = {}
    L7_2.move_forward = L4_2
    L7_2.knock_up = 0.4
    L7_2.knock_back = 20
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.def = L5_2
    L5_2 = A0_2
    L6_2 = A1_2
    L5_2(L6_2)
    A1_2.def = L2_2
    return
  elseif 5 < L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L2_2
    L7_2 = {}
    L7_2.move_forward = L4_2
    L7_2.knock_up = 0.3
    L7_2.knock_back = 5
    L5_2 = L5_2(L6_2, L7_2)
    A1_2.def = L5_2
    L5_2 = A0_2
    L6_2 = A1_2
    L5_2(L6_2)
    A1_2.def = L2_2
    return
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = nil
  L7_2 = A1_2.unit
  L7_2 = L7_2.def
  L7_2 = L7_2.skelet
  if A3_2 then
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L7_2]
    L9_2 = L9_2.splash_sound
    L6_2 = L8_2[L9_2]
  else
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L7_2]
    L9_2 = L9_2.splash
    L6_2 = L8_2[L9_2]
  end
  L9_2 = A2_2
  L8_2 = A2_2.add_effect
  L10_2 = {}
  L10_2.def = L6_2
  L10_2.external = true
  L8_2(L9_2, L10_2)
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroNibbler_pasv2
  if L4_2 and A2_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.take_effect_on
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.bullet
  L4_2(L5_2, L6_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroNibbler_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.reset
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.reset = L8_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroNibbler_ult
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L11_1 = hero
  L11_1 = L11_1.def
  L11_1 = L11_1.skelet
  L11_1 = L0_1[L11_1]
  L11_1 = L11_1.splash_sound
  L10_1 = L10_1[L11_1]
  L8_1(L9_1, L10_1)
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L11_1 = hero
  L11_1 = L11_1.def
  L11_1 = L11_1.skelet
  L11_1 = L0_1[L11_1]
  L11_1 = L11_1.splash
  L10_1 = L10_1[L11_1]
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.on_attack_frame
  L10_1 = L2_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.on_attack_frame = L8_1
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
  L8_1 = override_method
  L9_1 = L7_1.preload_resources
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.preload_resources = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroNibbler_atk2
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
