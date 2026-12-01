local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 632
L1_1 = 70
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_rare_1_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_rare_1_sp2_goal"
L4_1.HeroPolice_rare_1 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_1 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_epic_2_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_epic_2_sp2_goal"
L4_1.HeroPolice_epic_2 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_3 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_4 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_5 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_epic_6_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_6 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_7 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_8 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_epic_9_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_epic_9_sp2_goal"
L4_1.HeroPolice_epic_9 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_epic_10_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_epic_10_sp2_goal"
L4_1.HeroPolice_epic_10 = L5_1
L5_1 = {}
L5_1.sp2_rocket = "animation_HeroPolice_sp2_bullet"
L5_1.sp2_explosion = "HeroPolice_sp2_goal"
L4_1.HeroPolice_epic_11 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPolice_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp2_rocket
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp2_explosion
    L7_2 = L7_2[L8_2]
    L6_2.point_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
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
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = L3_1.create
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
  A1_2.affected_targets = L7_2
  A1_2.removed_effects = 0
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = L4_2.skills
    L6_2 = L6_2.HeroPolice_pasv2
    if L6_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L5_2 = L5_2 + L7_2
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L0_1
      L7_2 = L7_2[L8_2]
      L8_2 = Buff
      L8_2 = L8_2.check_add_buff
      L9_2 = L4_2.battle
      L9_2 = L9_2.rand
      L10_2 = L7_2
      L11_2 = L6_2.level
      L12_2 = A2_2
      L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      if L8_2 then
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = L7_2
        L12_2 = A2_2
        L13_2 = L4_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = A2_2
        L11_2 = A2_2.add_buff
        L13_2 = L10_2
        L14_2 = L4_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L8_2 = L4_2
    L7_2 = L4_2.take_heal
    L9_2 = L5_2
    L10_2 = "hp"
    L11_2 = L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = L4_2
    L7_2 = L4_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.heal_plus
    L9_2.def = L10_2
    L7_2(L8_2, L9_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = L4_2.battle
    L5_2 = L5_2.stage_rect
    L5_2 = L5_2.maxX
    L6_2 = L4_2.direction
    if L6_2 == 1 then
      L6_2 = L4_2.position
      L6_2 = L6_2[1]
      L6_2 = L5_2 - L6_2
      if L6_2 then
        goto lbl_18
      end
    end
    L6_2 = L4_2.position
    L6_2 = L6_2[1]
    ::lbl_18::
    L7_2 = L1_1
    L6_2 = L6_2 - L7_2
    L7_2 = 3
    L8_2 = L6_2 / L7_2
    L9_2 = {}
    L10_2 = L4_2.direction
    L10_2 = L10_2 * L8_2
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L4_2.walk_velocity = L9_2
    L10_2 = L4_2
    L9_2 = L4_2.update_velocity
    L9_2(L10_2)
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L4_2
    L5_2 = L4_2.get_affected_camp
    L7_2 = L4_2.opp_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_linear
      L12_2 = L10_2.position
      L13_2 = L4_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L1_1
      if L11_2 <= L12_2 then
        L12_2 = A1_2.affected_targets
        L12_2 = L12_2[L10_2]
        if not L12_2 then
          L13_2 = A1_2
          L12_2 = A1_2.take_effect_on
          L14_2 = L10_2
          L15_2 = L4_2
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = A1_2.affected_targets
          L12_2[L10_2] = true
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroPolice_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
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
  L6_2 = L4_1[L3_2]
  L6_2 = L6_2.sp2_rocket
  L4_2(L5_2, L6_2)
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L5_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroPolice_ult
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L2_1
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.update
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.update = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L12_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroPolice_atk2
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L4_1[L19_1]
  L19_1 = L19_1.sp2_explosion
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.preload_resources
  L18_1 = L13_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.preload_resources = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroPolice_pasv2
if L16_1 then
  L18_1 = L14_1
  L17_1 = L14_1.register_additional_buff
  L19_1 = L0_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L14_1.power
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L14_1.power = L17_1
end
