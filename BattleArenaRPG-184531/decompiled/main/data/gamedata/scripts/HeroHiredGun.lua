local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun_rare_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_epic_1_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic8_Atk_Explosion"
L0_1.HeroHiredGun_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_10_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_epic_1_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic8_Atk_Explosion"
L0_1.HeroHiredGun_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_2_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_epic_3_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic2_Atk_Explosion"
L0_1.HeroHiredGun_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_10_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun_epic_4 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_10_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_epic_1_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic8_Atk_Explosion"
L0_1.HeroHiredGun_heroic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_10_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun_epic_5 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_3_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun_epic_6 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_3_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun_epic_7 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_epic_3_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic4_Atk_Explosion"
L0_1.HeroHiredGun_epic_8 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroWilder_sp2_goal"
L1_1.sp3_arrow = "animation_HeroHiredGun_epic_3_sp3_bullet"
L1_1.sp3_goal = "HeroCyberSoldier_epic2_Atk_Explosion"
L0_1.HeroHiredGun_epic_9 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroHiredGun_atk3
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroHiredGun_ult
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_arrow
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.attack_counter
  if 1 < L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L6_2 = L4_2 * L6_2
    L7_2 = A1_2.attack_counter
    L7_2 = L7_2 - 1
    L6_2 = L6_2 * L7_2
    L4_2 = L4_2 + L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.hurt
    L5_2(L6_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.select_target
  L2_2 = L2_2(L3_2)
  A1_2.target = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroHiredGun_pasv
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroHiredGun_pasv2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = A1_2.target
    L7_2 = L7_2.position
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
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
  L6_2 = L6_2.sp3_arrow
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
L8_1 = L8_1.HeroHiredGun_ult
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
  L12_1 = L12_1.sp1_goal
  L11_1 = L11_1[L12_1]
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.power
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.power = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroHiredGun_atk3
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L13_1 = hero
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L0_1[L13_1]
  L13_1 = L13_1.sp3_goal
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.preload_resources
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.preload_resources = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L10_1 = override_method
  L11_1 = L9_1.create_projectile
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_projectile = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroHiredGun_atk
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroHiredGun_pasv
if L11_1 and L10_1 then
  L12_1 = override_method
  L13_1 = L10_1.take_effect_on
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L10_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroHiredGun_pasv2
if L8_1 and L12_1 then
  L13_1 = override_method
  L14_1 = L8_1.take_effect_at
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L8_1.take_effect_at = L13_1
end
