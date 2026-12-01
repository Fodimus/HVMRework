local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 5019
L1_1 = 413
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.area"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_rare_1 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_epic_1 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_epic_2 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_epic_3 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_epic_4 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_epic_5_sp2_goal"
L5_1.sp3_explosion = "HeroDeath_epic_5_sp3_goal"
L4_1.HeroDeath_epic_5 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroDeath_epic_5_sp3_goal"
L4_1.HeroDeath_epic_6 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_epic_7 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_epic_8_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_epic4_Sp1_Explosion"
L4_1.HeroDeath_epic_8 = L5_1
L5_1 = {}
L5_1.sp2_explosion = "HeroDeath_epic_8_sp2_goal"
L5_1.sp3_explosion = "HeroCyberSoldier_Sp1_Explosion"
L4_1.HeroDeath_epic_9 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDeath_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDeath_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L4_1[L2_2]
    L9_2 = L9_2.sp2_explosion
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp2_explosion
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L4_1[L2_2]
    L9_2 = L9_2.sp3_explosion
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp3_explosion
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.damage
    L4_2(L5_2, L6_2)
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.hit
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.is_explosion
    if L4_2 then
      L4_2 = A1_2.psv_improved
      if L4_2 then
        L4_2 = A1_2.caster
        L4_2 = L4_2.skills
        L4_2 = L4_2.HeroDeath_pasv2
        L5_2 = L4_2.def
        L5_2 = L5_2.base_value
        L7_2 = A2_2
        L6_2 = A2_2.take_damage
        L8_2 = {}
        L8_2.amount = L5_2
        L9_2 = Constants
        L9_2 = L9_2.damage_type
        L9_2 = L9_2.holy
        L8_2.damage_type = L9_2
        L8_2.field = "hp"
        L9_2 = A1_2.caster
        L8_2.source = L9_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.step
  L3_2 = L3_2 + 75
  A1_2.step = L3_2
  L3_2 = {}
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = A1_2.step
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 + L5_2
  L5_2 = A1_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = A1_2.time
  if not (L4_2 <= 0) then
    L4_2 = A1_2.reflection
    if not L4_2 then
      L4_2 = L3_2[1]
      L5_2 = A1_2.end_x
      if L4_2 > L5_2 then
        goto lbl_41
      end
    end
    L4_2 = A1_2.reflection
    if L4_2 then
      L4_2 = L3_2[1]
      L5_2 = A1_2.end_x
      if L4_2 < L5_2 then
        goto lbl_41
      end
    end
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_44
    end
  end
  ::lbl_41::
  L5_2 = A1_2
  L4_2 = A1_2.terminate
  L4_2(L5_2)
  do return end
  ::lbl_44::
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.affect_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.skillult_affected_units
    L9_2 = L8_2[L7_2]
    if not L9_2 then
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_sq
      L10_2 = L7_2.position
      L11_2 = L3_2
      L9_2 = L9_2(L10_2, L11_2)
      L9_2 = L9_2 ^ 0.5
      L10_2 = A1_2.aoe
      if L9_2 < L10_2 then
        L8_2[L7_2] = true
        L11_2 = A1_2
        L10_2 = A1_2.take_effect_on
        L12_2 = L7_2
        L10_2(L11_2, L12_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = L4_2.direction
  L7_2 = L7_2 * L5_2
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L7_2 = L7_2 + L8_2
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L9_2 = {}
  L10_2 = L7_2
  L11_2 = L8_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = L4_2.direction
  L10_2 = L10_2 * L6_2
  L11_2 = L4_2.position
  L11_2 = L11_2[1]
  L10_2 = L10_2 + L11_2
  L11_2 = L4_2.skills
  L11_2 = L11_2.HeroDeath_pasv2
  if L11_2 then
    L11_2 = true
    if L11_2 then
      goto lbl_32
    end
  end
  L11_2 = false
  ::lbl_32::
  L12_2 = A1_2.attack_counter
  L12_2 = L12_2 == 2
  L13_2 = {}
  L14_2 = Constants
  L14_2 = L14_2.damage_type
  L14_2 = L14_2.phisical
  L13_2.damage_type = L14_2
  L13_2.field = "hp"
  L14_2 = A1_2.def
  L14_2 = L14_2.base_value
  L13_2.amount = L14_2
  L13_2.source = L4_2
  L14_2 = {}
  L15_2 = L4_2.opp_camp
  L14_2.affected_camp = L15_2
  L14_2.position = L9_2
  L14_2.time = 10
  L14_2.z = 1
  L15_2 = L4_2.direction
  if L15_2 == -1 then
    L14_2.reflection = true
  else
    L14_2.reflection = false
  end
  L15_2 = {}
  L15_2.caster = L4_2
  L16_2 = L4_2.direction
  L15_2.direction = L16_2
  L15_2.end_x = L10_2
  L15_2.psv_improved = L11_2
  L15_2.is_explosion = L12_2
  L15_2.aoe = 75
  L15_2.damage = L13_2
  L15_2.step = 0
  L16_2 = {}
  L15_2.skillult_affected_units = L16_2
  L16_2 = L3_1.create
  L17_2 = L4_2
  L18_2 = L14_2
  L19_2 = L15_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = override_method
  L18_2 = L16_2.update
  L19_2 = L7_1
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.update = L17_2
  L17_2 = override_method
  L18_2 = L16_2.take_effect_on
  L19_2 = L6_1
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.take_effect_on = L17_2
  L17_2 = L4_2.battle
  L18_2 = L17_2
  L17_2 = L17_2.add_area
  L19_2 = L16_2
  L17_2(L18_2, L19_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L1_1
  L5_2 = L7_2[L8_2]
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L5_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if not L5_2 then
      goto lbl_34
    end
    L8_2 = L4_2
    L7_2 = L4_2.get_init_dir
    L7_2 = L7_2(L8_2)
    L9_2 = L4_2
    L8_2 = L4_2.get_jump_borders
    L8_2 = L8_2(L9_2)
    if 0 < L7_2 then
      L9_2 = L8_2.minX
      L9_2 = L9_2 + 75
      if L9_2 then
        goto lbl_20
      end
    end
    L9_2 = L8_2.maxX
    L9_2 = L9_2 - 75
    ::lbl_20::
    L10_2 = {}
    L11_2 = L9_2
    L12_2 = L5_2.position
    L12_2 = L12_2[2]
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L4_2.position = L10_2
    L4_2.direction = L7_2
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    A1_2.target = nil
  end
  ::lbl_34::
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L5_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroDeath_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroDeath_atk2
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L4_1[L18_1]
  L18_1 = L18_1.sp2_explosion
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroDeath_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L0_1
  L16_1(L17_1, L18_1)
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
  L19_1 = L4_1[L19_1]
  L19_1 = L19_1.sp3_explosion
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.select_target
  L18_1 = L12_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.select_target = L16_1
end
