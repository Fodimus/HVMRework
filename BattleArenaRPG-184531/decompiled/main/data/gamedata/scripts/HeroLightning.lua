local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = {}
L1_1 = {}
L1_1.atk_bullet = "animation_Lightning_bullet"
L1_1.sp3_laser = "animation_Lightning_laser"
L1_1.sp3_goal = "Lightning_laser_goal"
L1_1.sp1_comet = "Lightning_sp1_effect"
L0_1.HeroLightning = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_Lightning_epic_1_bullet"
L1_1.sp3_laser = "animation_Lightning_epic_1_laser"
L1_1.sp3_goal = "Lightning_epic_1_laser_goal"
L1_1.sp1_comet = "Lightning_epic_1_sp1_effect"
L0_1.HeroLightning_epic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroLightning_atk2
  if L2_2 then
    L2_2.cd_remaining = 0
  end
  L3_2 = A1_2.def
  L3_2 = L3_2.skelet
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroLightning_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroLightning_atk3
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L0_1[L3_2]
    L9_2 = L9_2.atk_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = L0_1[L3_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L3_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L3_2]
    L9_2 = L9_2.sp3_laser
    L8_2.chain_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_init_dir
  L4_2 = L4_2(L5_2)
  L4_2 = 350 * L4_2
  L4_2 = 400 - L4_2
  L5_2 = L3_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.current_phase
  L5_2 = L5_2.duration
  L6_2 = L4_2 / L5_2
  L7_2 = {}
  L8_2 = L6_2
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L3_2.walk_velocity = L7_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.walk_velocity = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroLightning_atk2
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.start
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.start = L5_1
  L5_1 = override_method
  L6_1 = L4_1.finish
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.finish = L5_1
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroLightning_atk4
  if L4_2 then
    L5_2 = L4_2.ult_count
    L6_2 = L4_2.max_count
    if L5_2 < L6_2 then
      L5_2 = L4_2.ult_count
      L5_2 = L5_2 + 1
      L4_2.ult_count = L5_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.impact_counter
  if not L4_2 then
    A1_2.impact_counter = 0
  else
    L4_2 = A1_2.impact_counter
    L4_2 = L4_2 + 1
    L4_2 = L4_2 % 3
    A1_2.impact_counter = L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.def
  L6_2 = L6_2.skelet
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L9_2 = L0_1[L6_2]
  L9_2 = L9_2.sp1_comet
  L8_2 = L8_2[L9_2]
  L7_2.def = L8_2
  L7_2.external = true
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A2_2.delegate
    L1_3 = L0_3
    L0_3 = L0_3.play_effect
    L2_3 = L7_2
    L0_3(L1_3, L2_3)
  end
  
  L9_2 = A2_2.delegate
  if L9_2 then
    L9_2 = A2_2.delegate
    L10_2 = L9_2
    L9_2 = L9_2.start_with_delay
    L11_2 = A1_2.impact_counter
    L11_2 = 0.1 * L11_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = A1_2.unit
  L9_2 = L9_2.skills
  L9_2 = L9_2.HeroLightning_atk4
  if L9_2 then
    L10_2 = L9_2.ult_count
    L11_2 = L9_2.max_count
    if L10_2 < L11_2 and A2_2 then
      L10_2 = A2_2.def
      L10_2 = L10_2.role
      L11_2 = Constants
      L11_2 = L11_2.unit_role
      L11_2 = L11_2.tank
      if L10_2 == L11_2 then
        L11_2 = L9_2
        L10_2 = L9_2.take_effect_on
        L12_2 = A2_2
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  L10_2 = L4_2
  L11_2 = L5_2
  return L10_2, L11_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.5
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.PHYSICAL_DAMAGE
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.MAGIC_STRENGTH
  L5_2 = A1_2.unit
  L5_2 = L5_2.attribs_gs
  L5_2 = L5_2.PHYSICAL_DAMAGE
  L5_2 = L3_2 * L5_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs_gs
  L6_2 = L6_2.MAGIC_STRENGTH
  L6_2 = L4_2 * L6_2
  L5_2 = L5_2 + L6_2
  L5_2 = L2_2 * L5_2
  return L5_2
end

function L8_1(A0_2, A1_2, A2_2)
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

function L9_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp3_laser
  L4_2(L5_2, L6_2)
end

L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.reset
L13_1 = L1_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroLightning_atk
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
  L14_1 = L14_1.atk_goal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.preload_resources
  L13_1 = L8_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.preload_resources = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroLightning_ult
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
  L15_1 = L15_1.sp1_comet
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
  L12_1 = override_method
  L13_1 = L11_1.start
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.start = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroLightning_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.calc_gs
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_gs = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLightning_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.sp3_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L10_1.preload_resources
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.preload_resources = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLightning_atk4
if L14_1 then
  L14_1.ult_count = 0
  L15_1 = L14_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[1]
  L15_1 = L15_1 + 1
  if not L15_1 then
    L15_1 = 3
  end
  L14_1.max_count = L15_1
end
