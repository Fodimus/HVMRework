local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.smoke = "HeroKerrigan_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_Sp3_Explosion"
L2_1.HeroKerrigan = L3_1
L3_1 = {}
L3_1.smoke = "HeroKerrigan_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_Sp3_Explosion"
L2_1.HeroKerrigan_rare_1 = L3_1
L3_1 = {}
L3_1.smoke = "HeroKerrigan_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_Sp3_Explosion"
L2_1.HeroKerrigan_epic_1 = L3_1
L3_1 = {}
L3_1.smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_epic_2_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_epic_2_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_epic_2_Sp3_Explosion"
L2_1.HeroKerrigan_epic_2 = L3_1
L3_1 = {}
L3_1.smoke = "HeroKerrigan_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_Sp3_Explosion"
L2_1.HeroKerrigan_epic_3 = L3_1
L3_1 = {}
L3_1.smoke = "HeroKerrigan_epic_4_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_epic_4_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_epic_4_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_epic_4_Sp3_Explosion"
L2_1.HeroKerrigan_epic_4 = L3_1
L3_1 = {}
L3_1.smoke = "HeroKerrigan_epic_4_Sp1_Smoke"
L3_1.atk2 = "HeroKerrigan_epic_4_Sp2_Explosion"
L3_1.laser = "animation_HeroKerrigan_epic_4_Sp3_Laser"
L3_1.laser_impact = "HeroKerrigan_epic_4_Sp3_Explosion"
L2_1.HeroKerrigan_epic_5 = L3_1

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
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.laser
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroKerrigan_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroKerrigan_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.atk2
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.laser
    L7_2.chain_effect = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.laser_impact
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = L4_2.direction
  A1_2.init_dir = L5_2
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
  A1_2.orig_target = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L6_2
      L10_2 = -60
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L5_2 == 2 then
    L6_2 = A1_2.orig_target
    L7_2 = nil
    if L6_2 then
      L7_2 = L6_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L6_2 = L4_2.orig_position
    L4_2.position = L6_2
    L6_2 = A1_2.init_dir
    if not L6_2 then
      L6_2 = L4_2.direction
    end
    L4_2.direction = L6_2
    A1_2.init_dir = nil
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.noHEALTH_SUPPLY
  if not L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.HEALTH_SUPPLY
    L2_2 = A1_2 * L2_2
    if 0 < A1_2 then
      L3_2 = A0_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.add_info_popup
      L5_2 = {}
      L5_2.field = "hp"
      L5_2.str = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = L7_1
    L4_2 = A1_2
    L5_2 = A1_2.interval
    L3_2(L4_2, L5_2)
    A1_2.attack_timer = 0
  end
  L3_2 = A1_2.caster
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L7_1
    L4_2 = A1_2
    L5_2 = math
    L5_2 = L5_2.floor
    L6_2 = A1_2.attack_timer
    L5_2, L6_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2)
    A1_2.timer = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2.buffs
    if L6_2 then
      L6_2 = A2_2.buffs
      if not (L6_2 < 3) then
        goto lbl_79
      end
    end
    L6_2 = 377
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L6_2]
    L10_2 = {}
    L10_2.HEALTH_SUPPLY = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = Defs
    L10_2 = L10_2.buffs
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L6_2]
    L11_2 = {}
    L11_2.HEALTH_SUPPLY = L7_2
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L13_2 = A1_2.unit
    L13_2 = L13_2.def
    L13_2 = L13_2.skelet
    L13_2 = L2_1[L13_2]
    L13_2 = L13_2.smoke
    L12_2 = L12_2[L13_2]
    L11_2.effect = L12_2
    L12_2 = A1_2.unit
    L12_2 = L12_2.def
    L12_2 = L12_2.skelet
    L12_2 = L2_1[L12_2]
    L12_2 = L12_2.smoke
    L11_2.effect_name = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A2_2
    L12_2 = A1_2.unit
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L9_2.attack_timer = 0
    L10_2 = A1_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[2]
    L9_2.interval = L10_2
    L10_2 = override_method
    L11_2 = L9_2.update
    L12_2 = L8_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.update = L10_2
    L11_2 = A2_2
    L10_2 = A2_2.add_buff
    L12_2 = L9_2
    L13_2 = A1_2.unit
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = A2_2.buffs
    if not L10_2 then
      L10_2 = 0
    end
    L10_2 = L10_2 + 1
    A2_2.buffs = L10_2
  end
  ::lbl_79::
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroKerrigan_atk5
  if L4_2 and L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L9_2 = A1_2
    L8_2 = A1_2.check_level
    L10_2 = A2_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = L6_2
      L8_2 = L6_2.take_effect_on
      L10_2 = A2_2
      L11_2 = A1_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.orig_target = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroKerrigan_atk4
  if L4_2 then
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L4_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroKerrigan_ult
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L2_1[L17_1]
  L17_1 = L17_1.smoke
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L0_1
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = 377
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_events_multiplier
  L16_1 = L11_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_events_multiplier = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroKerrigan_atk2
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L2_1[L18_1]
  L18_1 = L18_1.atk2
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroKerrigan_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L2_1[L19_1]
  L19_1 = L19_1.laser_impact
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.preload_resources
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.preload_resources = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroKerrigan_atk4
if L16_1 then
  L17_1 = hero
  L17_1 = L17_1.skills
  L17_1 = L17_1.HeroKerrigan_atk2
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
