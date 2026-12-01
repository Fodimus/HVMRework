local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = 5
L1_1 = {}
L2_1 = {}
L2_1.sp3_bullet = "animation_HeroShaoPan_bullet"
L2_1.sp3_goal = "HeroShaoPan_explosion"
L1_1.HeroShaoPan = L2_1
L2_1 = {}
L2_1.sp3_bullet = "animation_HeroShaoPan_rare_1_bullet"
L2_1.sp3_goal = "HeroShaoPan_rare_1_explosion"
L1_1.HeroShaoPan_rare_1 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroShaoPan_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.sp3_bullet
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.sp3_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.mirror21
  if L4_2 then
    L4_2 = A1_2.mirror21
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.mirror21
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.mirror22
  if L4_2 then
    L4_2 = A1_2.mirror22
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.mirror22
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.mirror3
  if L4_2 then
    L4_2 = A1_2.mirror3
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.mirror3
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.mirrorult
  if L4_2 then
    L4_2 = A1_2.mirrorult
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.mirrorult
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.is_death_with_effect
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.set_action
    L4_2 = "CloneDeath"
    L5_2 = false
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L3_2 = A1_2
    L2_2 = A1_2.reset_action
    L2_2(L3_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L3_2 = A1_2.mDuration
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.attack_counter
  if L6_2 == 2 then
    L7_2 = 0
    L8_2 = L5_2
    return L7_2, L8_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.on_attack_frame_select_target
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2.def
  L3_2 = A1_2.attack_counter
  if 2 <= L3_2 and L3_2 <= 6 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2
    L6_2 = {}
    L6_2.aoe_radius = 241
    L4_2 = L4_2(L5_2, L6_2)
    A1_2.def = L4_2
    L4_2 = A0_2
    L5_2 = A1_2
    L4_2(L5_2)
  else
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2
    L6_2 = {}
    L6_2.aoe_radius = 300
    L4_2 = L4_2(L5_2, L6_2)
    A1_2.def = L4_2
    L4_2 = A0_2
    L5_2 = A1_2
    L4_2(L5_2)
  end
  A1_2.def = L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0.4
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 * L2_2
  return L4_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.5
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 * L2_2
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.25
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 * L2_2
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.enable_track
  L6_2 = A1_2.target
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.add_projectile
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = nil
  return L4_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.config
  L4_2 = L4_2.summoner
  if L4_2 then
    L5_2 = L4_2.skills
    L5_2 = L5_2.HeroShaoPan_atk5
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.check_level
      L8_2 = A2_2
      L9_2 = L5_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[2]
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.take_effect_on
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
      end
    end
  end
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 147
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = L1_2.active_skin
  L2_2.active_skin = L3_2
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
  L5_2 = L0_1
  L4_2.mDuration = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.set_death_action
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.set_death_action = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroShaoPanMirror_atk4
  if L5_2 then
    L6_2 = L1_2.skills
    L6_2 = L6_2.HeroShaoPan_atk5
    if L6_2 then
      L6_2 = override_method
      L7_2 = L5_2.take_effect_on
      L8_2 = L14_1
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.take_effect_on = L6_2
    end
  end
  return L4_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster_target
  if L2_2 then
    L2_2 = A1_2.caster_target
    A1_2.target = L2_2
  end
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L15_1
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L9_2 = L6_2.direction
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.position
    L9_2 = L9_2[2]
    L9_2 = L9_2 - 1
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = L4_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.summon_unit
    L10_2 = L6_2
    L11_2 = L7_2
    L12_2 = L4_2
    L13_2 = "Clone"
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L4_2.mirrorult = L6_2
  end
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L15_1
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L15_1
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L10_2 = L5_2.direction
  L10_2 = L10_2 * 30
  L9_2 = L9_2 + L10_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L10_2 = L4_2.position
  L10_2 = L10_2[2]
  L11_2 = L6_2.direction
  L11_2 = L11_2 * 30
  L10_2 = L10_2 - L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L4_2.position
  L10_2 = L4_2.position
  L10_2 = L10_2[1]
  L11_2 = L5_2.direction
  L11_2 = L11_2 * 40
  L10_2 = L10_2 - L11_2
  L9_2[1] = L10_2
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L5_2
  L12_2 = L7_2
  L13_2 = L4_2
  L14_2 = "Clone"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L4_2.mirror21 = L5_2
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L6_2
  L12_2 = L8_2
  L13_2 = L4_2
  L14_2 = "Clone"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L4_2.mirror22 = L6_2
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L15_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroShaoPanMirror_atk4
  if L5_2 then
    L6_2 = A1_2.target
    L5_2.caster_target = L6_2
    L6_2 = override_method
    L7_2 = L5_2.select_target
    L8_2 = L16_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.select_target = L6_2
  end
  L6_2 = {}
  L7_2 = A2_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2.direction
  L8_2 = 70 * L8_2
  L7_2 = L7_2 - L8_2
  L8_2 = A2_2.position
  L8_2 = L8_2[2]
  L8_2 = L8_2 + 1
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = A1_2.target
  L8_2 = L7_2
  L7_2 = L7_2.is_stable
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = L6_2[1]
    if not (799 < L7_2) then
      L7_2 = L6_2[1]
      if not (L7_2 < 1) then
        goto lbl_47
      end
    end
  end
  L7_2 = A2_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2.direction
  L8_2 = 70 * L8_2
  L7_2 = L7_2 + L8_2
  L6_2[1] = L7_2
  ::lbl_47::
  L8_2 = L3_2
  L7_2 = L3_2.is_alive
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = L3_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.summon_unit
    L9_2 = L4_2
    L10_2 = L6_2
    L11_2 = L3_2
    L12_2 = "Clone"
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L3_2.mirror3 = L4_2
  end
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.finish
  L2_2(L3_2)
end

function L21_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.sp3_bullet
  L4_2(L5_2, L6_2)
end

L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.do_die
L25_1 = L3_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.do_die = L23_1
L22_1 = hero
L23_1 = override_method
L24_1 = hero
L24_1 = L24_1.reset
L25_1 = L2_1
L23_1 = L23_1(L24_1, L25_1)
L22_1.reset = L23_1
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroShaoPan_ult
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
  L23_1 = override_method
  L24_1 = L22_1.power
  L25_1 = L7_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.power = L23_1
  L23_1 = override_method
  L24_1 = L22_1.on_attack_frame
  L25_1 = L8_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.on_attack_frame = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_gs
  L25_1 = L9_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_gs = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroShaoPan_atk2
if L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.take_effect_at
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_at = L24_1
  L24_1 = override_method
  L25_1 = L23_1.calc_gs
  L26_1 = L10_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_gs = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroShaoPan_atk3
if L24_1 then
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L28_1 = hero
  L28_1 = L28_1.def
  L28_1 = L28_1.skelet
  L28_1 = L1_1[L28_1]
  L28_1 = L28_1.sp3_goal
  L27_1 = L27_1[L28_1]
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.preload_resources
  L27_1 = L21_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.preload_resources = L25_1
  L25_1 = override_method
  L26_1 = L24_1.create_projectile
  L27_1 = L12_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.create_projectile = L25_1
  L25_1 = override_method
  L26_1 = L24_1.take_effect_on
  L27_1 = L19_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.take_effect_on = L25_1
  L25_1 = override_method
  L26_1 = L24_1.calc_gs
  L27_1 = L11_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.calc_gs = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroShaoPan_atk
if L25_1 then
  L26_1 = override_method
  L27_1 = L25_1.on_phase_finished
  L28_1 = L20_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.on_phase_finished = L26_1
end
