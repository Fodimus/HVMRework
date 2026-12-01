local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = {}
L1_1 = {}
L1_1.ult = "HeroNightKing_ult_explosion"
L1_1.atk_impact_effect = "HeroNightKing_attack_explosion"
L1_1.atk_tile_art = "animation_HeroNightKing_attack_bullet"
L1_1.atk3 = "HeroNightKing_sp3_explosion"
L0_1.HeroNightKing = L1_1
L1_1 = {}
L1_1.ult = "HeroNightKing_epic_1_ult_explosion"
L1_1.atk_impact_effect = "HeroNightKing_epic_1_attack_explosion"
L1_1.atk_tile_art = "animation_HeroNightKing_epic_1_attack_bullet"
L1_1.atk3 = "HeroNightKing_epic_1_sp3_explosion"
L0_1.HeroNightKing_epic_1 = L1_1
L1_1 = {}
L1_1.ult = "HeroNightKing_rare_1_ult_explosion"
L1_1.atk_impact_effect = "HeroNightKing_rare_1_attack_explosion"
L1_1.atk_tile_art = "animation_HeroNightKing_rare_1_attack_bullet"
L1_1.atk3 = "HeroNightKing_rare_1_sp3_explosion"
L0_1.HeroNightKing_rare_1 = L1_1
L1_1 = 325
L2_1 = 326

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L0_1[L5_2]
  L5_2 = L5_2.atk_tile_art
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroNightKing_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroNightKing_atk
  if L4_2 then
    L5_2 = L4_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_impact_effect
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_tile_art
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L3_2 then
    L5_2 = L3_2.buff_def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.ult
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.ult
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.buff_def = L6_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L5_2 = A1_2.config
  L5_2 = L5_2.summoner
  L5_2 = L5_2.dead_skeleton
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 + 1
  L4_2.dead_skeleton = L5_2
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L4_2 = L4_2.dead_skeleton
  if L4_2 == 2 then
    L4_2 = A1_2.config
    L4_2 = L4_2.summoner
    L4_2 = L4_2.skills
    L4_2 = L4_2.HeroNightKing_atk2
    L4_2 = L4_2.def
    L4_2 = L4_2.cd
    L5_2 = A1_2.config
    L5_2 = L5_2.summoner
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroNightKing_atk2
    L5_2.cd_remaining = L4_2
    L5_2 = A1_2.config
    L5_2 = L5_2.summoner
    L5_2.dead_skeleton = 0
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 1013
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = override_method
  L6_2 = L4_2.do_die
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.do_die = L5_2
  L5_2 = override_method
  L6_2 = L4_2.handle_unit_die_event
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.handle_unit_die_event = L5_2
  return L4_2
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 1014
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = override_method
  L6_2 = L4_2.handle_unit_die_event
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.handle_unit_die_event = L5_2
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  return L4_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroNightKing_pasv2
  L5_2 = A1_2.config
  L5_2 = L5_2.is_summoned
  if not L5_2 and L4_2 then
    L6_2 = A1_2
    L5_2 = A1_2.check_alive_ally
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L9_1
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      L7_2 = L5_2
      L6_2 = L5_2.get_position_near_target
      L8_2 = A1_2.position
      L9_2 = A1_2.direction
      L10_2 = 75
      L11_2 = 1
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      L7_2 = A1_2.battle
      L8_2 = L7_2
      L7_2 = L7_2.summon_unit
      L9_2 = L5_2
      L10_2 = L6_2
      L11_2 = A1_2
      L12_2 = "Birth"
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L8_2 = A1_2
      L7_2 = A1_2.show_skill
      L9_2 = L4_2.def
      L9_2 = L9_2.id
      L7_2(L8_2, L9_2)
    end
  end
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.attack_counter
  A1_2.attack_counter2 = nil
  if L4_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L7_2 = A1_2.unit
      L7_2 = L7_2.def
      L7_2 = L7_2.skelet
      L7_2 = L0_1[L7_2]
      L7_2 = L7_2.atk3
      L6_2 = L6_2[L7_2]
      L5_2.def = L6_2
      L6_2 = A1_2.target
      L7_2 = L6_2
      L6_2 = L6_2.add_effect
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  elseif L4_2 == 2 then
    A1_2.attack_counter2 = 1
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.attack_counter2
  if L4_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L2_1
    L4_2 = L4_2[L5_2]
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
    if A2_2 then
      L6_2 = A2_2
      L5_2 = A2_2.add_info_popup
      L7_2 = {}
      L7_2.field = "buff"
      L7_2.key = "battle.popup.slow_down"
      L5_2(L6_2, L7_2)
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.unit
  L4_2 = L8_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L8_1
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = Engine
    L11_2 = L11_2.calc_distance_linear
    L12_2 = L10_2.position
    L13_2 = A1_2.unit
    L13_2 = L13_2.position
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L6_2[1]
    if L11_2 > L12_2 then
      L6_2[1] = L11_2
      L12_2 = L10_2.position
      L12_2 = L12_2[2]
      L6_2[2] = L12_2
    end
  end
  L7_2 = {}
  L8_2 = A1_2.unit
  L8_2 = L8_2.position
  L8_2 = L8_2[1]
  L9_2 = A1_2.unit
  L9_2 = L9_2.direction
  L10_2 = L6_2[1]
  L9_2 = L9_2 * L10_2
  L8_2 = L8_2 + L9_2
  L9_2 = L6_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L9_2 = L4_2
  L8_2 = L4_2.get_position_near_target
  L10_2 = L7_2
  L11_2 = A1_2.unit
  L11_2 = L11_2.direction
  L12_2 = 70
  L13_2 = 20
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L11_2 = L5_2
  L10_2 = L5_2.get_position_near_target
  L12_2 = L7_2
  L13_2 = A1_2.unit
  L13_2 = L13_2.direction
  L14_2 = 75
  L15_2 = -15
  L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L4_2.direction = L9_2
  L5_2.direction = L11_2
  L12_2 = L3_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.summon_unit
  L14_2 = L4_2
  L15_2 = L8_2
  L16_2 = L3_2
  L17_2 = "Birth"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L12_2 = L3_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.summon_unit
  L14_2 = L5_2
  L15_2 = L10_2
  L16_2 = L3_2
  L17_2 = "Birth"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L3_2.summon_skeleton1 = L4_2
  L3_2.summon_skeleton2 = L5_2
  A1_2.cd_remaining = 999
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L1_1
  L4_2 = L4_2[L5_2]
  L6_2 = A2_2
  L5_2 = A2_2.add_buff
  L7_2 = L4_2
  L8_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L4_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.do_die
L18_1 = L10_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.do_die = L16_1
L15_1 = hero
L16_1 = L15_1
L15_1 = L15_1.register_additional_unit
L17_1 = 1013
L18_1 = {}
L19_1 = "Death"
L20_1 = "Damaged"
L21_1 = "Birth"
L22_1 = "atk"
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L15_1(L16_1, L17_1, L18_1)
L15_1 = hero
L16_1 = L15_1
L15_1 = L15_1.register_additional_unit
L17_1 = 1014
L18_1 = {}
L19_1 = "Death"
L20_1 = "Damaged"
L21_1 = "Idle"
L22_1 = "Move"
L23_1 = "Birth"
L24_1 = "atk"
L25_1 = "atk2"
L26_1 = "atk3"
L27_1 = "atk4"
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L18_1[5] = L23_1
L18_1[6] = L24_1
L18_1[7] = L25_1
L18_1[8] = L26_1
L18_1[9] = L27_1
L15_1(L16_1, L17_1, L18_1)
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroNightKing_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L1_1
  L16_1(L17_1, L18_1)
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.ult
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L14_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroNightKing_atk
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.atk_impact_effect
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroNightKing_atk2
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.hit
  L18_1(L19_1, L20_1)
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroNightKing_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L2_1
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L0_1[L22_1]
  L22_1 = L22_1.atk3
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
