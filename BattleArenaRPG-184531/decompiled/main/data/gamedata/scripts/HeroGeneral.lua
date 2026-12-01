local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_atk_bullet"
L1_1.atk_goal = "HeroGeneral_atk_goal"
L1_1.slow_effect = "shader_buff10"
L0_1.HeroGeneral = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_epic8_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_rare_1_atk_bullet"
L1_1.atk_goal = "HeroGeneral_rare_1_atk_goal"
L1_1.slow_effect = "shader_buff10"
L0_1.HeroGeneral_rare_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_epic8_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_1_atk_bullet"
L1_1.atk_goal = "HeroGeneral_atk_goal"
L1_1.slow_effect = "shader_buff10"
L0_1.HeroGeneral_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_epic7_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_2_atk_bullet"
L1_1.atk_goal = "HeroGeneral_epic_2_atk_goal"
L1_1.slow_effect = "shader_buff10"
L0_1.HeroGeneral_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_3_atk_bullet"
L1_1.atk_goal = "HeroGeneral_epic_3_atk_goal"
L1_1.slow_effect = "HeroGeneral_slow_5312"
L0_1.HeroGeneral_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_epic8_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_1_atk_bullet"
L1_1.atk_goal = "HeroGeneral_atk_goal"
L1_1.slow_effect = "HeroGeneral_slow_5313"
L0_1.HeroGeneral_epic_4 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_epic2_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_5_atk_bullet"
L1_1.atk_goal = "HeroGeneral_atk_goal"
L1_1.slow_effect = "HeroGeneral_epic_5_sp2_area"
L0_1.HeroGeneral_epic_5 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_6_atk_bullet"
L1_1.atk_goal = "HeroGeneral_epic_3_atk_goal"
L1_1.slow_effect = "HeroGeneral_slow_5312"
L0_1.HeroGeneral_epic_6 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroCyberSoldier_epic7_Sp3_Charge"
L1_1.atk_bullet = "animation_HeroGeneral_epic_7_atk_bullet"
L1_1.atk_goal = "HeroGeneral_epic_2_atk_goal"
L1_1.slow_effect = "HeroGeneral_epic_7_sp2_area"
L0_1.HeroGeneral_epic_7 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGeneral_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGeneral_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroGeneral_atk2
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_bullet
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  L6_2 = L0_1[L2_2]
  L6_2 = L6_2.slow_effect
  if L5_2 and L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.buff_def
    L9_2 = {}
    L9_2.skill_atk2 = L6_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2[L6_2]
    L9_2.effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.buff_def = L7_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.skills
    L4_2 = L4_2.HeroGeneral_pasv2
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A2_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 2 then
    L4_2 = A1_2.unit
    L6_2 = L4_2
    L5_2 = L4_2.get_affected_camp
    L8_2 = A1_2
    L7_2 = A1_2.affected_camp
    L7_2 = L7_2(L8_2)
    L7_2 = -L7_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_sq
      L12_2 = L10_2.position
      L13_2 = L4_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L11_2 = L11_2 ^ 0.5
      L12_2 = A1_2.def
      L12_2 = L12_2.aoe_radius
      if L11_2 < L12_2 then
        L12_2 = A1_2.def
        L12_2 = L12_2.script_args
        L12_2 = L12_2[1]
        L13_2 = Defs
        L13_2 = L13_2.effects
        L13_2 = L13_2.by_name
        L13_2 = L13_2.heal_plus
        L15_2 = L10_2
        L14_2 = L10_2.take_heal
        L16_2 = L12_2
        L17_2 = "hp"
        L18_2 = L4_2
        L14_2(L15_2, L16_2, L17_2, L18_2)
        L15_2 = L10_2
        L14_2 = L10_2.add_effect
        L16_2 = {}
        L16_2.def = L13_2
        L14_2(L15_2, L16_2)
      end
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A1_2.target
    L6_2 = L6_2.position
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L5_1 = hero
L6_1 = override_method
L7_1 = hero
L7_1 = L7_1.reset
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.reset = L6_1
L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroGeneral_ult
if L5_1 then
  L7_1 = L5_1
  L6_1 = L5_1.register_additional_effect
  L8_1 = Defs
  L8_1 = L8_1.effects
  L8_1 = L8_1.by_name
  L9_1 = hero
  L9_1 = L9_1.def
  L9_1 = L9_1.skelet
  L9_1 = L0_1[L9_1]
  L9_1 = L9_1.sp1_goal
  L8_1 = L8_1[L9_1]
  L6_1(L7_1, L8_1)
end
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroGeneral_atk
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L10_1 = hero
  L10_1 = L10_1.def
  L10_1 = L10_1.skelet
  L10_1 = L0_1[L10_1]
  L10_1 = L10_1.atk_goal
  L9_1 = L9_1[L10_1]
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.preload_resources
  L9_1 = L4_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.preload_resources = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroGeneral_atk2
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
  L11_1 = L11_1.slow_effect
  L10_1 = L10_1[L11_1]
  L8_1(L9_1, L10_1)
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroGeneral_atk3
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_at
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroGeneral_pasv2
if L5_1 and L9_1 then
  L10_1 = override_method
  L11_1 = L5_1.take_effect_on
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L5_1.take_effect_on = L10_1
end
