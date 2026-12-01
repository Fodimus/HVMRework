local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroLisa_atk_goal"
L1_1.sp2_goal = "HeroLisa_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_sp3_goal"
L0_1.HeroLisa = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_epic_1_atk_goal"
L1_1.sp2_goal = "HeroLisa_epic_1_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_epic_1_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_epic_1_sp3_goal"
L0_1.HeroLisa_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_atk_goal"
L1_1.sp2_goal = "HeroLisa_epic_2_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_epic_2_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_epic_2_sp3_goal"
L0_1.HeroLisa_epic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_epic_1_atk_goal"
L1_1.sp2_goal = "HeroLisa_epic_3_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_epic_3_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_epic_3_sp3_goal"
L0_1.HeroLisa_epic_3 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_atk_goal"
L1_1.sp2_goal = "HeroLisa_epic_2_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_epic_2_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_epic_2_sp3_goal"
L0_1.HeroLisa_epic_4 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_atk_goal"
L1_1.sp2_goal = "HeroLisa_heroic_1_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_heroic_1_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_sp3_goal"
L0_1.HeroLisa_heroic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_epic_5_atk_goal"
L1_1.sp2_goal = "HeroLisa_epic_5_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_epic_5_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_epic_5_sp3_goal"
L0_1.HeroLisa_epic_5 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_heroic_2_atk_goal"
L1_1.sp2_goal = "HeroLisa_heroic_2_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_heroic_2_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_sp3_goal"
L0_1.HeroLisa_heroic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroLisa_epic_1_atk_goal"
L1_1.sp2_goal = "HeroLisa_epic_6_sp2_goal"
L1_1.sp2_bullet = "animation_HeroLisa_epic_6_sp2_bullet"
L1_1.sp3_goal = "HeroLisa_epic_6_sp3_goal"
L0_1.HeroLisa_epic_6 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroLisa_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroLisa_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroLisa_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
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
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_bullet
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L7_2 = A2_2
  L6_2 = A2_2.is_alive
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A2_2
    L6_2 = A2_2.remove_positive_buffs
    L6_2 = L6_2(L7_2)
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroLisa_pasv2
    if L7_2 and L6_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  L3_2 = nil
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A1_2
    L9_2 = A1_2.select_target
    L11_2 = nil
    L9_2 = L9_2(L10_2, L11_2)
    A1_2.target = L9_2
    L9_2 = A1_2.target
    if L9_2 then
      L10_2 = A1_2
      L9_2 = A1_2.take_effect_on
      L11_2 = A1_2.target
      L12_2 = A1_2.unit
      L9_2(L10_2, L11_2, L12_2)
    end
    A1_2.target = nil
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A1_2
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  if 0 < L2_2 then
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = A1_2[L4_2]
    return L5_2
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  A1_2.doctor_list = L4_2
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.get_affected_camp
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.role
    L11_2 = Constants
    L11_2 = L11_2.unit_role
    L11_2 = L11_2.doctor
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A1_2.doctor_list
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.doctor_list
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = L5_1
    L4_2 = A1_2
    L5_2 = A1_2.doctor_list
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.target = L3_2
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.target = L3_2
  end
  L3_2 = A1_2.target
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroLisa_pasv
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L7_2(L8_2, L9_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLisa_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2, A2_2)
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

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroLisa_ult
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L2_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroLisa_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.atk_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLisa_atk2
if L13_1 then
  L14_1 = {}
  L13_1.doctor_list = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.sp2_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.create_projectile
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_projectile = L14_1
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.select_target
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.select_target = L14_1
  L14_1 = override_method
  L15_1 = L13_1.preload_resources
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.preload_resources = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLisa_atk3
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.sp3_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = {}
  L14_1.doctor_list = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.select_target
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.select_target = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroLisa_pasv
if L15_1 then
  if L13_1 then
    L16_1 = override_method
    L17_1 = L13_1.take_effect_on
    L18_1 = L8_1
    L16_1 = L16_1(L17_1, L18_1)
    L13_1.take_effect_on = L16_1
  end
  if L12_1 then
    L16_1 = override_method
    L17_1 = L12_1.take_effect_on
    L18_1 = L8_1
    L16_1 = L16_1(L17_1, L18_1)
    L12_1.take_effect_on = L16_1
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroLisa_pasv2
if L16_1 then
  L17_1 = override_method
  L18_1 = L11_1.power
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L11_1.power = L17_1
end
