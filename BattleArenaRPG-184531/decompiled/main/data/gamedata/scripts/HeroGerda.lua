local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = {}
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGerda_bullet"
L1_1.atk_goal = "HeroGerda_explosion"
L1_1.sp2_meteor = "animation_HeroGerda_meteor"
L1_1.sp2_goal = "HeroGerda_meteor_explosion"
L1_1.sp1_tornado = "HeroGerda_tornado"
L0_1.HeroGerda = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroGerda_rare_1_bullet"
L1_1.atk_goal = "HeroGerda_rare_1_explosion"
L1_1.sp2_meteor = "animation_HeroGerda_rare_1_meteor"
L1_1.sp2_goal = "HeroGerda_rare_1_meteor_explosion"
L1_1.sp1_tornado = "HeroGerda_tornado"
L0_1.HeroGerda_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGerda_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGerda_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_meteor
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.mob_num
  if L4_2 then
    L4_2 = A2_2.proto
    L4_2 = L4_2.id
    if L4_2 == 1010 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if L4_2 then
        L4_2 = A2_2.self_camp
        L5_2 = A1_2.self_camp
        if L4_2 == L5_2 then
          A1_2.mob_num = 0
        end
      end
    end
  end
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  if not L4_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 ~= L5_2 then
      L4_2 = A1_2.skills
      L4_2 = L4_2.HeroGerda_atk3
      if L4_2 then
        L5_2 = A1_2.mob_num
        if L5_2 == 0 then
          A1_2.dead_list = A2_2
          L4_2.cd_remaining = 0
          A1_2.mob_num = 1
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGerda_atk3
  L5_2 = A1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.self_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.proto
    L9_2 = L9_2.id
    if L9_2 == 1010 then
      L9_2 = L8_2.config
      L9_2 = L9_2.is_summoned
      if L9_2 then
        L10_2 = L8_2
        L9_2 = L8_2.do_die
        L9_2(L10_2)
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.caster
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGerda_pasv
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A1_2.target = nil
  L3_2 = A1_2.unit
  L3_2 = L3_2.dead_list
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.dead_list
    L3_2 = L3_2.state
    L4_2 = Constants
    L4_2 = L4_2.unit_state
    L4_2 = L4_2.dead
    if L3_2 == L4_2 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.dead_list
      A1_2.target = L3_2
    end
  end
  L3_2 = A1_2.target
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.target
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.take_effect_at
    L4_2 = A1_2.target
    L4_2 = L4_2.position
    L2_2(L3_2, L4_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.unit
  L5_2.dead_list = nil
  L5_2 = {}
  L5_2.id = 1010
  L6_2 = A1_2.level
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.level = L6_2
  L6_2 = L4_2.stars
  L5_2.stars = L6_2
  L6_2 = L4_2.rank
  L5_2.rank = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.estimate_rank = true
  L6_2.estimate_skill = true
  L7_2 = L4_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.hp_mod = L7_2
  L7_2 = L4_2.config
  L7_2 = L7_2.dps_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.dps_mod = L7_2
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L5_2
  L9_2 = L4_2.self_camp
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2.direction
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L7_2.caster = L4_2
  L8_2 = L7_2.skills
  L8_2 = L8_2.GerdaMonsSkeletIce_atk
  if L8_2 then
    L9_2 = override_method
    L10_2 = L8_2.power
    L11_2 = L5_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.power = L9_2
  end
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L7_2
  L12_2 = A2_2.position
  L13_2 = L4_2
  L14_2 = "Birth"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  A1_2.cd_remaining = 999
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[6]
  L3_2 = A1_2.def
  L3_2 = L3_2.base_value
  L4_2 = A1_2.level
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 + L4_2
  L6_2 = L2_2 * L6_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.5
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 * L2_2
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    if L4_2 then
      L4_2 = A1_2.unit
      L5_2 = L4_2.def
      L5_2 = L5_2.skelet
      L6_2 = {}
      L7_2 = A1_2.manual_position
      if L7_2 then
        L7_2 = {}
        L8_2 = A1_2.manual_position
        L8_2 = L8_2[1]
        L9_2 = A1_2.manual_position
        L9_2 = L9_2[2]
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L6_2 = L7_2
      else
        L7_2 = A1_2.target
        if L7_2 then
          L7_2 = {}
          L8_2 = A1_2.target
          L8_2 = L8_2.position
          L8_2 = L8_2[1]
          L9_2 = A1_2.target
          L9_2 = L9_2.position
          L9_2 = L9_2[2]
          L7_2[1] = L8_2
          L7_2[2] = L9_2
          L6_2 = L7_2
        end
      end
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L9_2 = L0_1[L5_2]
      L9_2 = L9_2.sp1_tornado
      L8_2 = L8_2[L9_2]
      L7_2.def = L8_2
      L7_2.origin = L6_2
      L8_2 = L4_2.battle
      L8_2 = L8_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.add_effect
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
  end
  else
    L4_2 = A1_2.attack_counter
    if L4_2 == 2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L4_2(L5_2)
    end
  end
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.6
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 * L2_2
  return L3_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGerda_atk3
  if L3_2 then
    L3_2.cd_remaining = 999
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L15_1(A0_2, A1_2, A2_2)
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

function L16_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp2_meteor
  L4_2(L5_2, L6_2)
end

L17_1 = hero
L18_1 = L17_1
L17_1 = L17_1.register_additional_unit
L19_1 = 1010
L20_1 = {}
L21_1 = "Death"
L22_1 = "Damaged"
L23_1 = "Birth"
L24_1 = "atk"
L20_1[1] = L21_1
L20_1[2] = L22_1
L20_1[3] = L23_1
L20_1[4] = L24_1
L17_1(L18_1, L19_1, L20_1)
L17_1 = hero
L17_1.mob_num = 0
L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.on_end_battle
L20_1 = L14_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.on_end_battle = L18_1
L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L1_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGerda_atk3
if L17_1 then
  function L18_1()
    local L0_2, L1_2
    
    L0_2 = true
    return L0_2
  end
  
  L17_1.target_selector = L18_1
  L18_1 = override_method
  L19_1 = L17_1.select_target
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.select_target = L18_1
  L18_1 = override_method
  L19_1 = L17_1.on_attack_frame
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.on_attack_frame = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_gs
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_gs = L18_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.handle_unit_die_event
  L21_1 = L2_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.handle_unit_die_event = L19_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_die
  L21_1 = L3_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_die = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroGerda_atk2
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L0_1[L22_1]
  L22_1 = L22_1.sp2_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.preload_resources
  L21_1 = L16_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_gs
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_gs = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroGerda_atk
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L0_1[L23_1]
  L23_1 = L23_1.atk_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroGerda_ult
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.HeroGerda_tornado
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_gs
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_gs = L21_1
end
