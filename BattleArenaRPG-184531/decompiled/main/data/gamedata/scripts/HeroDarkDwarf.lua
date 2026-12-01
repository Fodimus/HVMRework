local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = 700
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.atk_goal = "HeroDarkDwarf_atk_goal"
L4_1.atk_bullet = "animation_HeroDarkDwarf_atk_bullet"
L4_1.sp1_goal = "HeroEagle_epic_11_sp1_goal"
L3_1.HeroDarkDwarf = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDarkDwarf_epic_1_atk_goal"
L4_1.atk_bullet = "animation_HeroDarkDwarf_epic_1_atk_bullet"
L4_1.sp1_goal = "HeroEagle_rare_1_sp1_goal"
L3_1.HeroDarkDwarf_epic_1 = L4_1
L4_1 = {}
L4_1.atk_goal = "HeroDarkDwarf_epic_1_atk_goal"
L4_1.atk_bullet = "animation_HeroDarkDwarf_epic_1_atk_bullet"
L4_1.sp1_goal = "HeroEagle_rare_1_sp1_goal"
L3_1.HeroDarkDwarf_epic_2 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDarkDwarf_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDarkDwarf_ult
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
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
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroDarkDwarf_pasv2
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  else
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L0_1
    L5_2 = L5_2[L6_2]
    L6_2 = A2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.def
  L4_2 = L3_2.aoe_origin
  L5_2 = A0_2.unit
  L5_2 = L5_2.direction
  if not A1_2 then
    L6_2 = A0_2.target
    if L6_2 then
      L6_2 = A0_2.target
      A1_2 = L6_2.position
    end
  end
  if not A1_2 then
    return
  end
  L6_2 = {}
  L7_2 = A1_2[1]
  L8_2 = L3_2.x_shift
  L8_2 = L8_2 * L5_2
  L7_2 = L7_2 + L8_2
  L8_2 = A1_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = A0_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A0_2
  L9_2 = A0_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = Engine
    L11_2 = L11_2.vec_sub
    L12_2 = L10_2.position
    L13_2 = L6_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2[1]
    L12_2 = L12_2 * L5_2
    L11_2[1] = L12_2
    L12_2 = A0_2.test_point_in_shape
    L13_2 = L11_2
    L15_2 = A0_2
    L14_2 = A0_2.is_manual_aoe
    L14_2, L15_2 = L14_2(L15_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.take_effect_on
      L14_2 = L10_2
      L15_2 = A2_2
      L12_2(L13_2, L14_2, L15_2)
    else
    end
  end
  L7_2 = L3_2.point_effect
  if L7_2 then
    L7_2 = A0_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.delegate
    if L7_2 then
      L7_2 = A0_2.unit
      L7_2 = L7_2.battle
      L7_2 = L7_2.delegate
      L8_2 = L7_2
      L7_2 = L7_2.add_effect
      L9_2 = {}
      L10_2 = L3_2.point_effect
      L9_2.def = L10_2
      L9_2.origin = L6_2
      L10_2 = A0_2.unit
      L10_2 = L10_2.direction
      L9_2.dir = L10_2
      L7_2(L8_2, L9_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroDarkDwarf_pasv2
  if L7_2 then
    L8_2 = L7_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    if L8_2 then
      goto lbl_20
    end
  end
  L8_2 = 1
  ::lbl_20::
  L9_2 = L4_2.battle
  L9_2 = L9_2.rand
  L10_2 = 1
  L11_2 = L8_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    if L13_2 > L6_2 then
      L15_2 = A1_2
      L14_2 = A1_2.select_target
      L14_2 = L14_2(L15_2)
      A1_2.target = L14_2
      L14_2 = L7_1
      L15_2 = A1_2
      L16_2 = A2_2
      L17_2 = A3_2
      L14_2(L15_2, L16_2, L17_2)
    else
      L15_2 = L9_2
      L14_2 = L9_2.random
      L16_2 = 1
      L17_2 = #L5_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L5_2[L14_2]
      A1_2.target = L15_2
      L15_2 = L7_1
      L16_2 = A1_2
      L17_2 = A2_2
      L18_2 = A3_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = table
      L15_2 = L15_2.remove
      L16_2 = L5_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L1_1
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
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.hurt
    L5_2(L6_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L6_2 = A2_2.def
    L6_2 = L6_2.role
    L7_2 = Constants
    L7_2 = L7_2.unit_role
    L7_2 = L7_2.tank
    if L6_2 == L7_2 then
      L6_2 = L5_2.direction
      if L6_2 then
        goto lbl_20
      end
    end
    L6_2 = L5_2.direction
    L6_2 = -L6_2
    ::lbl_20::
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L9_2 = A2_2
    L8_2 = A2_2.knock_up
    L10_2 = 0.1
    L11_2 = {}
    L12_2 = L6_2 * L7_2
    L13_2 = 0.5
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 / 2
  return L3_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroDarkDwarf_pasv
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroDarkDwarf_pasv
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDarkDwarf_pasv
  L4_2 = L4_2.affected_unit
  L5_2 = pairs
  L6_2 = L4_2 or L6_2
  if not L4_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L8_2
    L10_2 = L8_2.remove_buff
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDarkDwarf_pasv
  L4_2 = A1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    if L7_2 == A1_2 then
    else
      L8_2 = Engine
      L8_2 = L8_2.calc_distance_sq
      L9_2 = L7_2.position
      L10_2 = A1_2.position
      L8_2 = L8_2(L9_2, L10_2)
      L8_2 = L8_2 ^ 0.5
      L9_2 = L3_2.def
      L9_2 = L9_2.aoe_radius
      if L8_2 < L9_2 then
        L9_2 = L3_2.affected_unit
        L9_2 = L9_2[L7_2]
        if not L9_2 then
          L10_2 = L3_2
          L9_2 = L3_2.create_buff
          L11_2 = L7_2
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = override_method
          L11_2 = L9_2.on_removed
          L12_2 = L16_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_removed = L10_2
          L10_2 = override_method
          L11_2 = L9_2.on_added
          L12_2 = L17_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_added = L10_2
          L11_2 = L7_2
          L10_2 = L7_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2
          L10_2(L11_2, L12_2, L13_2)
        end
      else
        L9_2 = L3_2.affected_unit
        L9_2 = L9_2[L7_2]
        if L9_2 then
          L10_2 = L7_2
          L9_2 = L7_2.remove_buff
          L11_2 = L3_2.affected_unit
          L11_2 = L11_2[L7_2]
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = A1_2.buff_def
  if L3_2 then
    L3_2 = -10
    L4_2 = 15
    L5_2 = A1_2.buff_def
    L5_2 = L5_2.HEALTH_SUPPLY
    L5_2 = L5_2 * L3_2
    L5_2 = L5_2 * L4_2
    L2_2 = L2_2 + L5_2
  end
  return L2_2
end

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
  return L2_2
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroDarkDwarf_ult
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 - 1
  L6_2 = L3_2
  L5_2 = L3_2.calc_gs
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L23_1(A0_2, A1_2, A2_2)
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
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L24_1 = hero
L25_1 = override_method
L26_1 = hero
L26_1 = L26_1.reset
L27_1 = L4_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.reset = L25_1
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroDarkDwarf_atk
if L24_1 then
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L28_1 = hero
  L28_1 = L28_1.def
  L28_1 = L28_1.skelet
  L28_1 = L3_1[L28_1]
  L28_1 = L28_1.atk_goal
  L27_1 = L27_1[L28_1]
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.preload_resources
  L27_1 = L23_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.preload_resources = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroDarkDwarf_ult
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L0_1
  L26_1(L27_1, L28_1)
  L27_1 = L24_1
  L26_1 = L24_1.register_additional_effect
  L28_1 = Defs
  L28_1 = L28_1.effects
  L28_1 = L28_1.by_name
  L29_1 = hero
  L29_1 = L29_1.def
  L29_1 = L29_1.skelet
  L29_1 = L3_1[L29_1]
  L29_1 = L29_1.sp1_goal
  L28_1 = L28_1[L29_1]
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.take_effect_at
  L28_1 = L8_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_at = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L6_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroDarkDwarf_atk2
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_buff
  L29_1 = L1_1
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L26_1.start
  L29_1 = L10_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.start = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_at
  L29_1 = L11_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_at = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_on
  L29_1 = L12_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_on = L27_1
  L27_1 = override_method
  L28_1 = L26_1.select_target
  L29_1 = L9_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.select_target = L27_1
  L27_1 = override_method
  L28_1 = L26_1.finish
  L29_1 = L13_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.finish = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroDarkDwarf_atk3
if L27_1 then
  L28_1 = override_method
  L29_1 = L27_1.take_effect_on
  L30_1 = L14_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_on = L28_1
  L28_1 = override_method
  L29_1 = L27_1.calc_aoe_multiplier
  L30_1 = L15_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.calc_aoe_multiplier = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroDarkDwarf_pasv
if L28_1 then
  L29_1 = {}
  L28_1.affected_unit = L29_1
  L29_1 = override_method
  L30_1 = L28_1.gs_by_buff
  L31_1 = L20_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.gs_by_buff = L29_1
  L29_1 = override_method
  L30_1 = L28_1.calc_events_multiplier
  L31_1 = L21_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.calc_events_multiplier = L29_1
  L29_1 = hero
  L30_1 = override_method
  L31_1 = hero
  L31_1 = L31_1.do_die
  L32_1 = L18_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.do_die = L30_1
  L29_1 = hero
  L30_1 = override_method
  L31_1 = hero
  L31_1 = L31_1.do_delay_damage
  L32_1 = L19_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.do_delay_damage = L30_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroDarkDwarf_pasv2
if L29_1 then
  L30_1 = override_method
  L31_1 = L25_1.power
  L32_1 = L5_1
  L30_1 = L30_1(L31_1, L32_1)
  L25_1.power = L30_1
  L30_1 = override_method
  L31_1 = L29_1.calc_gs
  L32_1 = L22_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.calc_gs = L30_1
end
