local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = {}
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_atk_bullet"
L1_1.sp1_shield = "HeroGinger_sp1_shield"
L1_1.sp2_heal = "HeroGinger_sp2_heal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_atk_bullet"
L1_1.sp1_shield = "HeroGinger_rare_1_sp1_shield"
L1_1.sp2_heal = "HeroGinger_rare_1_sp2_heal"
L1_1.sp2_goal = "HeroGinger_rare_1_sp2_goal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger_rare_1 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_epic_1_atk_bullet"
L1_1.sp1_shield = "HeroGinger_epic_1_sp1_shield"
L1_1.sp2_heal = "HeroGinger_sp2_heal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_epic_1_sp3_goal"
L0_1.HeroGinger_epic_1 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_epic_2_atk_bullet"
L1_1.sp1_shield = "HeroGinger_sp1_shield"
L1_1.sp2_heal = "HeroGinger_epic_2_sp2_goal"
L1_1.sp2_goal = "HeroGinger_sp2_heal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger_epic_2 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_epic_1_atk_bullet"
L1_1.sp1_shield = "HeroGinger_epic_3_sp1_shield"
L1_1.sp2_heal = "HeroGinger_sp2_heal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_epic_1_sp3_goal"
L0_1.HeroGinger_epic_33 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_atk_bullet"
L1_1.sp1_shield = "HeroGinger_sp1_shield"
L1_1.sp2_heal = "HeroGinger_sp2_heal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger_epic_4 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_heroic_1_atk_bullet"
L1_1.sp1_shield = "HeroGinger_heroic_1_sp1_shield"
L1_1.sp2_heal = "HeroGinger_sp2_heal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_heroic_1_sp3_goal"
L0_1.HeroGinger_heroic_1 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_atk_bullet"
L1_1.sp1_shield = "HeroGinger_sp1_shield"
L1_1.sp2_heal = "HeroGinger_sp2_heal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger_epic_5 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_epic_6_atk_bullet"
L1_1.sp1_shield = "HeroGinger_epic_6_sp1_shield"
L1_1.sp2_heal = "HeroGinger_epic_6_sp2_heal"
L1_1.sp2_goal = "HeroGinger_epic_6_sp2_goal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger_epic_6 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_heroic_2_atk_bullet"
L1_1.sp1_shield = "HeroGinger_heroic_2_sp1_shield"
L1_1.sp2_heal = "HeroGinger_epic_2_sp2_goal"
L1_1.sp2_goal = "HeroGinger_sp2_goal"
L1_1.sp3_goal = "HeroGinger_heroic_2_sp3_goal"
L0_1.HeroGinger_heroic_2 = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGinger_atk_bullet"
L1_1.sp1_shield = "HeroGinger_rare_1_sp1_shield"
L1_1.sp2_heal = "HeroGinger_rare_1_sp2_heal"
L1_1.sp2_goal = "HeroGinger_rare_1_sp2_goal"
L1_1.sp3_goal = "HeroGinger_sp3_goal"
L0_1.HeroGinger_epic_7 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGinger_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGinger_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroGinger_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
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

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L4_2 = 0
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroGinger_pasv2
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.script_args
    L4_2 = L6_2[1]
  end
  L6_2 = A1_2.buff_def
  L7_2 = L6_2.shield_value
  L7_2 = L7_2 + L4_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L6_2
  L10_2 = {}
  L10_2.shield_value = L7_2
  L11_2 = L0_1[L3_2]
  L11_2 = L11_2.sp1_shield
  L10_2.effect_name = L11_2
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L12_2 = L0_1[L3_2]
  L12_2 = L12_2.sp1_shield
  L11_2 = L11_2[L12_2]
  L10_2.effect = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  A1_2.buff_def = L8_2
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  A1_2.buff_def = L6_2
  return L8_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.base_value
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGinger_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L5_2 = L5_2 + L7_2
  end
  L7_2 = L4_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L12_2 = L10_2
    L11_2 = L10_2.take_heal
    L13_2 = L5_2
    L14_2 = "hp"
    L15_2 = L4_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L7_2 = L4_2
  L6_2 = L4_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2 = L8_2(L9_2)
  L8_2 = -L8_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L6_2[1]
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.take_heal
    L10_2 = A1_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L11_2 = "hp"
    L12_2 = L4_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = L7_2
    L8_2 = L7_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L0_1[L5_2]
    L12_2 = L12_2.sp2_heal
    L11_2 = L11_2[L12_2]
    L10_2.def = L11_2
    L8_2(L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.battle
  L8_2 = L8_2.rand
  L9_2 = 1
  L10_2 = L7_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L8_2
    L13_2 = L8_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGinger_pasv
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = A1_2.position
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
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
  L6_2 = L6_2.atk_bullet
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
L8_1 = L8_1.HeroGinger_atk
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.preload_resources
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.preload_resources = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroGinger_ult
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
  L13_1 = L13_1.sp1_shield
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroGinger_atk2
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.sp2_heal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.sp2_goal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.HeroGinger_sp2_heal
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L4_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroGinger_atk3
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.sp3_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroGinger_pasv
if L12_1 then
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_die
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_die = L14_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroGinger_pasv2
if L13_1 then
  L14_1 = override_method
  L15_1 = L9_1.create_buff
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L9_1.create_buff = L14_1
end
