local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.fear"
L1_1 = L1_1(L2_1)
L2_1 = 629
L3_1 = 0.5
L4_1 = {}
L5_1 = {}
L5_1.sp2_goal = "HeroBear_sp2_goal"
L5_1.sp1_area = "HeroBear#animation_HeroBear_sp1_area"
L5_1.sp1_area_effect = "HeroBear_sp1_area"
L4_1.HeroBear = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_epic_1_sp2_goal"
L5_1.sp1_area = "HeroBear_epic_1#animation_HeroBear_epic_1_sp1_area"
L5_1.sp1_area_effect = "HeroBear_epic_1_sp1_area"
L4_1.HeroBear_epic_1 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_sp2_goal"
L5_1.sp1_area = "HeroBear#animation_HeroBear_sp1_area"
L5_1.sp1_area_effect = "HeroBear_sp1_area"
L4_1.HeroBear_epic_2 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_epic_3_sp2_goal"
L5_1.sp1_area = "HeroBear_epic_3#animation_HeroBear_epic_3_sp1_area"
L5_1.sp1_area_effect = "HeroBear_epic_3_sp1_area"
L4_1.HeroBear_epic_3 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_epic_1_sp2_goal"
L5_1.sp1_area = "HeroBear_epic_4#animation_HeroBear_epic_4_sp1_area"
L5_1.sp1_area_effect = "HeroBear_epic_4_sp1_area"
L4_1.HeroBear_epic_4 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_epic_1_sp2_goal"
L5_1.sp1_area = "HeroBear_epic_1#animation_HeroBear_epic_1_sp1_area"
L5_1.sp1_area_effect = "HeroBear_epic_1_sp1_area"
L4_1.HeroBear_epic_5 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_sp2_goal"
L5_1.sp1_area = "HeroBear#animation_HeroBear_sp1_area"
L5_1.sp1_area_effect = "HeroBear_sp1_area"
L4_1.HeroBear_epic_6 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_sp2_goal"
L5_1.sp1_area = "HeroBear#animation_HeroBear_sp1_area"
L5_1.sp1_area_effect = "HeroBear_sp1_area"
L4_1.HeroBear_epic_7 = L5_1
L5_1 = {}
L5_1.sp2_goal = "HeroBear_epic_1_sp2_goal"
L5_1.sp1_area = "HeroBear_epic_1#animation_HeroBear_epic_1_sp1_area"
L5_1.sp1_area_effect = "HeroBear_epic_1_sp1_area"
L4_1.HeroBear_epic_8 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBear_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp2_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroBear_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroBear_ult
  L4_2 = L2_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = Engine
    L8_2 = L8_2.calc_distance_sq
    L9_2 = L7_2.position
    L10_2 = A1_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L8_2 = L8_2 ^ 0.5
    L9_2 = A1_2.aoe
    if L8_2 < L9_2 then
      L10_2 = L3_2
      L9_2 = L3_2.power
      L11_2 = L2_2
      L12_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L11_2 = L7_2
      L10_2 = L7_2.take_damage
      L12_2 = {}
      L12_2.amount = L9_2
      L13_2 = Constants
      L13_2 = L13_2.damage_type
      L13_2 = L13_2.magic
      L12_2.damage_type = L13_2
      L12_2.field = "hp"
      L12_2.source = L2_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = pairs
  L5_2 = A1_2.affected_unit
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L7_2
    L9_2 = L7_2.remove_buff
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affected_camp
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
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = A1_2.buff
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L8_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L9_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    else
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff
        L10_2 = A1_2.affected_unit
        L10_2 = L10_2[L6_2]
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = A1_2.time
  if L3_2 < 0.4 then
    L3_2 = A1_2.end_loop
    if not L3_2 then
      A1_2.end_loop = true
      L3_2 = A1_2.delegate
      if L3_2 then
        L3_2 = A1_2.delegate
        L4_2 = L3_2
        L3_2 = L3_2.do_action
        L5_2 = "End"
        L6_2 = false
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.select_target
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2.def
    L6_2 = L6_2.skelet
    L7_2 = A1_2.def
    L7_2 = L7_2.aoe_radius
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L9_2 = common
    L9_2 = L9_2.copy
    L10_2 = L5_2.position
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L11_2 = L4_2.opp_camp
    L10_2.affect_camp = L11_2
    L10_2.position = L9_2
    L11_2 = L4_1[L6_2]
    L11_2 = L11_2.sp1_area
    L10_2.effect = L11_2
    L10_2.z = -5
    L11_2 = L8_2 + 1
    L10_2.interval = L11_2
    L10_2.time = L8_2
    L11_2 = Defs
    L11_2 = L11_2.buffs
    L11_2 = L11_2.by_id
    L12_2 = L2_1
    L11_2 = L11_2[L12_2]
    L12_2 = A1_2.unit
    L12_2 = L12_2.skills
    L12_2 = L12_2.HeroBear_pasv2
    if L12_2 then
      L13_2 = common
      L13_2 = L13_2.wraptable
      L14_2 = L11_2
      L15_2 = {}
      L16_2 = L12_2.def
      L16_2 = L16_2.base_value
      L15_2.HEALTH_SUPPLY = L16_2
      L13_2 = L13_2(L14_2, L15_2)
      L11_2 = L13_2
    end
    L13_2 = {}
    L13_2.aoe = L7_2
    L14_2 = L4_2.opp_camp
    L13_2.affected_camp = L14_2
    L13_2.buff = L11_2
    L13_2.caster = L4_2
    L14_2 = L0_1.create
    L15_2 = L4_2
    L16_2 = L10_2
    L17_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = override_method
    L16_2 = L14_2.update
    L17_2 = L10_1
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.update = L15_2
    L15_2 = override_method
    L16_2 = L14_2.terminate
    L17_2 = L7_1
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.terminate = L15_2
    L15_2 = {}
    L14_2.affected_unit = L15_2
    L15_2 = L4_2.battle
    L16_2 = L15_2
    L15_2 = L15_2.add_area
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.need_cast_pasv
    if L3_2 then
      L3_2 = A1_2.dying_timer
      if not L3_2 then
        L3_2 = L3_1
        A1_2.dying_timer = L3_2
      end
      L3_2 = A1_2.dying_timer
      L3_2 = L3_2 - A2_2
      A1_2.dying_timer = L3_2
      L3_2 = A1_2.dying_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroBear_pasv
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L6_2 = A1_2.position
        L4_2(L5_2, L6_2)
        L5_2 = A1_2
        L4_2 = A1_2.show_skill
        L6_2 = L3_2.def
        L6_2 = L6_2.id
        L4_2(L5_2, L6_2)
        A1_2.dying_timer = nil
        A1_2.need_cast_pasv = nil
        L4_2 = A1_2.battle
        L5_2 = {}
        L6_2 = Defs
        L6_2 = L6_2.effects
        L6_2 = L6_2.by_name
        L6_2 = L6_2.HeroFrozenHeart_Sp3_Explosion
        L5_2.def = L6_2
        L6_2 = {}
        L7_2 = L4_2.stage_rect
        L7_2 = L7_2.maxX
        L7_2 = L7_2 * 0.5
        L8_2 = 0
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L5_2.origin = L6_2
        L6_2 = {}
        L7_2 = 1.5
        L8_2 = 1.5
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L5_2.scale = L6_2
        L5_2.z = -1
        L6_2 = L4_2.delegate
        if L6_2 then
          L6_2 = L4_2.delegate
          L7_2 = L6_2
          L6_2 = L6_2.add_effect
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
        end
      end
    end
  else
    A1_2.dying_timer = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L5_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroBear_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L4_1[L19_1]
  L19_1 = L19_1.sp1_area_effect
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroBear_atk3
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L4_1[L20_1]
  L20_1 = L20_1.sp2_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroBear_atk3
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.create_buff
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.create_buff = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroBear_pasv
if L18_1 then
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.set_death_action
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.set_death_action = L20_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.update
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroBear_pasv2
if L19_1 then
  L20_1 = override_method
  L21_1 = L15_1.power
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.power = L20_1
end
