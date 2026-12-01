local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = 3001
L1_1 = require
L2_1 = "model.battle.buffs.retract"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buffs.fear"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal#animation_HeroCoal_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_sp2_bullet"
L5_1.sp3_aoe = "HeroCoal_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal#animation_HeroCoal_sp3_area"
L4_1.HeroCoal = L5_1
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_rare_1_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal_rare_1#animation_HeroCoal_rare_1_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_rare_1_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_rare_1_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_rare_1_sp2_goal"
L5_1.sp3_aoe = "HeroCoal_rare_1_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal_rare_1#animation_HeroCoal_rare_1_sp3_area"
L4_1.HeroCoal_rare_1 = L5_1
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_epic_1_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal_epic_1#animation_HeroCoal_epic_1_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_epic_1_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_epic_1_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_epic_1_sp2_goal"
L5_1.sp3_aoe = "HeroCoal_epic_1_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal_epic_1#animation_HeroCoal_epic_1_sp3_area"
L4_1.HeroCoal_epic_1 = L5_1
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_epic_1_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal_epic_1#animation_HeroCoal_epic_1_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_epic_1_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_epic_1_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_epic_1_sp2_goal"
L5_1.sp3_aoe = "HeroCoal_epic_2_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal_epic_2#animation_HeroCoal_epic_2_sp3_area"
L4_1.HeroCoal_epic_2 = L5_1
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_epic_3_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal_epic_3#animation_HeroCoal_epic_3_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_epic_1_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_epic_1_sp2_goal"
L5_1.sp3_aoe = "HeroCoal_epic_2_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal_epic_2#animation_HeroCoal_epic_2_sp3_area"
L4_1.HeroCoal_epic_3 = L5_1
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_epic_1_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal_epic_1#animation_HeroCoal_epic_1_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_epic_1_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_epic_1_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_epic_1_sp2_goal"
L5_1.sp3_aoe = "HeroCoal_heroic_1_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal_heroic_11#animation_HeroCoal_heroic_1_sp3_area"
L4_1.HeroCoal_heroic_11 = L5_1
L5_1 = {}
L5_1.sp1_aoe = "HeroCoal_sp1_area"
L5_1.sp1_aoe_effect = "HeroCoal#animation_HeroCoal_sp1_area"
L5_1.atk_bullet = "animation_HeroCoal_atk_bullet"
L5_1.sp2_bullet = "animation_HeroCoal_epic_4_sp2_bullet"
L5_1.sp2_goal = "HeroCoal_epic_4_sp2_goal"
L5_1.sp3_aoe = "HeroCoal_sp3_area"
L5_1.sp3_aoe_effect = "HeroCoal#animation_HeroCoal_sp3_area"
L4_1.HeroCoal_epic_4 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCoal_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroCoal_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp2_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L4_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.caster
    L4_2 = L4_2.skills
    L4_2 = L4_2.HeroCoal_ult
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L7_2 = A1_2.caster
      L7_2 = L7_2.skills
      L7_2 = L7_2.HeroCoal_pasv2
      if L7_2 then
        L8_2 = Buff
        L8_2 = L8_2.check_add_buff
        L9_2 = A1_2.caster
        L9_2 = L9_2.battle
        L9_2 = L9_2.rand
        L10_2 = L7_2.buff_def
        L11_2 = L7_2.level
        L12_2 = A2_2
        L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
        if L8_2 then
          L10_2 = Buff
          L10_2 = L10_2.create
          L11_2 = L7_2.buff_def
          L12_2 = A2_2
          L13_2 = A1_2.caster
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L12_2 = A2_2
          L11_2 = A2_2.add_buff
          L13_2 = L10_2
          L14_2 = A1_2.caster
          L11_2(L12_2, L13_2, L14_2)
        end
      end
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.select_target
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = L4_2.opp_camp
  L6_2.affected_camp = L7_2
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L5_2.position
  L7_2 = L7_2(L8_2)
  L6_2.position = L7_2
  L6_2.effect_scale = 0.3
  L7_2 = L4_2.def
  L7_2 = L7_2.skelet
  L7_2 = L4_1[L7_2]
  L7_2 = L7_2.sp1_aoe_effect
  L6_2.effect = L7_2
  L6_2.interval = 1
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.time = L7_2
  L6_2.z = -999
  L7_2 = {}
  L7_2.caster = L4_2
  L8_2 = A1_2.def
  L8_2 = L8_2.aoe_radius
  L7_2.aoe = L8_2
  L7_2.target = L5_2
  L8_2 = L2_1.create
  L9_2 = L4_2
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L6_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.caster
    L4_2 = L4_2.skills
    L4_2 = L4_2.HeroCoal_atk3
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.take_effect_on
      L7_2 = A2_2
      L8_2 = A1_2.caster
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = L2_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = Engine
    L7_2 = L7_2.calc_distance_sq
    L8_2 = L6_2.position
    L9_2 = A1_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 ^ 0.5
    L8_2 = A1_2.aoe
    if L7_2 < L8_2 then
      L8_2 = L1_1.create
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = L0_1
      L9_2 = L9_2[L10_2]
      L10_2 = L6_2
      L11_2 = L2_2
      L12_2 = A1_2.retract_speed
      L13_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L10_2 = L6_2
      L9_2 = L6_2.add_buff
      L11_2 = L8_2
      L12_2 = L2_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.select_target
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = 2.333
    L7_2 = common
    L7_2 = L7_2.copy
    L8_2 = L5_2.position
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2 = L9_2(L10_2)
    L8_2.affected_camp = L9_2
    L8_2.position = L7_2
    L9_2 = L4_2.def
    L9_2 = L9_2.skelet
    L9_2 = L4_1[L9_2]
    L9_2 = L9_2.sp3_aoe_effect
    L8_2.effect = L9_2
    L8_2.effect_scale = 0.7
    L8_2.z = -999
    L8_2.interval = 2
    L8_2.time = L6_2
    L9_2 = {}
    L9_2.caster = L4_2
    L10_2 = A1_2.def
    L10_2 = L10_2.aoe_radius
    L9_2.aoe = L10_2
    L10_2 = A1_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[2]
    L9_2.retract_speed = L10_2
    L10_2 = L2_1.create
    L11_2 = L4_2
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = override_method
    L12_2 = L10_2.take_effect_on
    L13_2 = L10_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.take_effect_on = L11_2
    L11_2 = override_method
    L12_2 = L10_2.on_battle_add
    L13_2 = L11_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.on_battle_add = L11_2
    L11_2 = L4_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_area
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCoal_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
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
  L6_2 = L4_1[L3_2]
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
  L6_2 = L4_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L5_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroCoal_atk
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L15_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroCoal_ult
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L4_1[L22_1]
  L22_1 = L22_1.sp1_aoe
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroCoal_atk2
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L4_1[L23_1]
  L23_1 = L23_1.sp2_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L16_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
  L20_1 = override_method
  L21_1 = L19_1.create_buff
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_buff = L20_1
  L20_1 = override_method
  L21_1 = L19_1.create_projectile
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_projectile = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroCoal_atk3
if L20_1 then
  L22_1 = L18_1
  L21_1 = L18_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L4_1[L24_1]
  L24_1 = L24_1.sp3_aoe
  L23_1 = L23_1[L24_1]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroCoal_pasv2
if L21_1 then
  L22_1 = override_method
  L23_1 = L18_1.power
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L18_1.power = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
end
