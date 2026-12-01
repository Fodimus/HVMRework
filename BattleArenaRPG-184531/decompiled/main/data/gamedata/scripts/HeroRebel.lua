local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = {}
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_sp2_bullet"
L0_1.HeroRebel = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_3_sp2_bullet"
L0_1.HeroRebel_rare_1 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_1_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_1_sp2_bullet"
L0_1.HeroRebel_epic_1 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_2_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_2_sp2_bullet"
L0_1.HeroRebel_epic_2 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_3_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_3_sp2_bullet"
L0_1.HeroRebel_epic_3 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_3_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_3_sp2_bullet"
L0_1.HeroRebel_epic_4 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_1_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_1_sp2_bullet"
L0_1.HeroRebel_epic_5 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_6_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_6_sp2_bullet"
L0_1.HeroRebel_epic_6 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_6_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_6_sp2_bullet"
L0_1.HeroRebel_epic_7 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_epic_2_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_epic_2_sp2_bullet"
L0_1.HeroRebel_epic_8 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_sp2_bullet"
L0_1.HeroRebel_epic_9 = L1_1
L1_1 = {}
L1_1.sp2_explosion = "HeroRebel_sp2_explosion"
L1_1.sp2_bullet = "animation_HeroRebel_sp2_bullet"
L0_1.HeroRebel_epic_10 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRebel_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp2_bullet
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_explosion
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp2_explosion
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_2.skills
    L6_2 = L6_2.HeroRebel_pasv2
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[6]
    L9_2 = L6_2
    L8_2 = L6_2.check_level
    L10_2 = A2_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = A2_2
      L8_2 = A2_2.hurt
      L8_2(L9_2)
      L8_2 = L6_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L9_2 = L6_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L10_2 = {}
      L11_2 = 1
      L12_2 = 0
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L11_2 = A2_2.position
      L11_2 = L11_2[1]
      L12_2 = L3_2.position
      L12_2 = L12_2[1]
      if L11_2 == L12_2 then
        L11_2 = Engine
        L11_2 = L11_2.vec_normalize
        L12_2 = {}
        L13_2 = L3_2.direction
        L14_2 = 0
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2 = L11_2(L12_2)
        L10_2 = L11_2
      else
        L11_2 = Engine
        L11_2 = L11_2.vec_normalize
        L12_2 = Engine
        L12_2 = L12_2.vec_comp_mult
        L13_2 = {}
        L14_2 = 1
        L15_2 = 0
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L14_2 = Engine
        L14_2 = L14_2.vec_sub
        L15_2 = A2_2.position
        L16_2 = L3_2.position
        L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
        L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
        L10_2 = L11_2
      end
      L12_2 = A2_2
      L11_2 = A2_2.knock_up
      L13_2 = L8_2
      L14_2 = Engine
      L14_2 = L14_2.vec_mult
      L15_2 = L10_2
      L16_2 = L9_2
      L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRebel_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L4_1(A0_2, A1_2)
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
  L5_2 = 4
  L3_2(L4_2, L5_2)
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  if A2_2 == L3_2 then
  else
    L4_2 = L3_2.opp_camp
    L5_2 = A2_2.self_camp
    if L4_2 ~= L5_2 then
      L4_2 = A2_2.buff_effects
      L4_2 = L4_2.untargetable
      if L4_2 then
      else
        L5_2 = A2_2
        L4_2 = A2_2.remove_negative_buffs
        L4_2(L5_2)
      end
    else
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.reset
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroRebel_atk2
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L12_1 = hero
  L12_1 = L12_1.def
  L12_1 = L12_1.skelet
  L12_1 = L0_1[L12_1]
  L12_1 = L12_1.sp2_explosion
  L11_1 = L11_1[L12_1]
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.preload_resources
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.preload_resources = L9_1
  L9_1 = override_method
  L10_1 = L8_1.create_projectile
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_projectile = L9_1
  L9_1 = override_method
  L10_1 = L8_1.calc_track_multiplier
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.calc_track_multiplier = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroRebel_atk3
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroRebel_pasv2
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroRebel_ult
if L10_1 then
  L12_1 = override_method
  L13_1 = L11_1.power
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.power = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L2_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
