local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.base_skelet = "HeroIceDwarf"
L2_1.additional_skelet = "HeroIceDwarf_Sp1"
L2_1.anim_appear = "HeroIceDwarf_appear_fx"
L2_1.anim_retrieval = "HeroIceDwarf_retrieval"
L2_1.anim_expolsion = "HeroIceDwarf_sp1_explosion"
L1_1.HeroIceDwarf = L2_1
L2_1 = {}
L2_1.base_skelet = "HeroIceDwarf_epic_1"
L2_1.additional_skelet = "HeroIceDwarf_epic_1_Sp1"
L2_1.anim_appear = "HeroIceDwarf_epic_1_appear_fx"
L2_1.anim_retrieval = "HeroIceDwarf_epic_1_retrieval"
L2_1.anim_expolsion = "HeroIceDwarf_epic_1_sp1_explosion"
L1_1.HeroIceDwarf_epic_1 = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skelet
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroIceDwarf_ult
  if L2_2 then
    L3_2 = A0_2._origin_def
    if not L3_2 then
      L3_2 = A0_2.def
      A0_2._origin_def = L3_2
      L3_2 = L1_1[L1_2]
      L3_2 = L3_2.base_skelet
      A0_2._origin_skelet = L3_2
    end
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = L1_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.additional_skelet
    if L6_2 == A0_2 then
      return L5_2
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L7_2 = A1_2.unit
  L7_2 = L7_2.def
  L7_2 = L7_2.skelet
  L7_2 = L1_1[L7_2]
  L7_2 = L7_2.anim_expolsion
  L6_2 = L6_2[L7_2]
  L5_2.def = L6_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.unit
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroIceDwarf_atk5
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.do_attack
    L4_2(L5_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.add_effect
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L8_2 = L2_2.def
  L8_2 = L8_2.skelet
  L8_2 = L1_1[L8_2]
  L8_2 = L8_2.anim_appear
  L7_2 = L7_2[L8_2]
  L6_2.def = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = 448
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = A1_2.buff_def
  A1_2.buff_def = L5_2
  L8_2 = L2_2
  L7_2 = L2_2.add_buff
  L10_2 = A1_2
  L9_2 = A1_2.create_buff
  L11_2 = L2_2
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
  L7_2(L8_2, L9_2, L10_2, L11_2)
  A1_2.buff_def = L6_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroIceDwarf_atk
  L4_2 = L3_2.originfo
  if L4_2 then
    L4_2 = L3_2.originfo
    L3_2.def = L4_2
    L3_2.originfo = nil
    L3_2.cd_remaining = 1
    L5_2 = L3_2
    L4_2 = L3_2.set_aoe_shape_function
    L4_2(L5_2)
  end
  L2_2.is_ult_buff = nil
  L4_2 = L3_1
  L5_2 = L2_2.def
  L5_2 = L5_2.skelet
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.base_skelet
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L2_2._origin_def
  L7_2 = {}
  L8_2 = L2_2._origin_skelet
  L7_2.skelet = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.def = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.change_unit_skeleton
  L7_2 = 1
  L8_2 = L2_2.def
  L8_2 = L8_2.skelet
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.delegate
  if L5_2 then
    L5_2 = L2_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.start_animation
    L7_2 = "Appear"
    L8_2 = false
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L2_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_animation
    L7_2 = "Idle"
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.change_state
  L7_2 = Constants
  L7_2 = L7_2.unit_state
  L7_2 = L7_2.idle
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = A1_2.duration
  L5_2 = A1_2.timer
  L4_2 = L4_2 - L5_2
  if 0.66666 < L4_2 then
    L4_2 = A1_2.ult_finished
    if not L4_2 then
      A1_2.ult_finished = true
      L4_2 = L3_2.current_skill
      if L4_2 then
        L4_2 = L3_2.current_skill
        L5_2 = L4_2
        L4_2 = L4_2.finish
        L4_2(L5_2)
      end
  end
  else
    L4_2 = A1_2.timer
    if L4_2 < 0.2333333 then
      L4_2 = L3_2.is_ult_buff
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.hurt
        L4_2(L5_2)
        L4_2 = L3_2.delegate
        if L4_2 then
          L4_2 = L3_2.delegate
          L5_2 = L4_2
          L4_2 = L4_2.start_animation
          L6_2 = "Disappear"
          L7_2 = false
          L4_2(L5_2, L6_2, L7_2)
          L4_2 = common
          L4_2 = L4_2.copy
          L5_2 = L3_2.position
          L4_2 = L4_2(L5_2)
          L5_2 = L3_2.battle
          L5_2 = L5_2.delegate
          L6_2 = L5_2
          L5_2 = L5_2.add_effect
          L7_2 = {}
          L8_2 = Defs
          L8_2 = L8_2.effects
          L8_2 = L8_2.by_name
          L9_2 = L3_1
          L10_2 = L3_2.def
          L10_2 = L10_2.skelet
          L9_2 = L9_2(L10_2)
          L9_2 = L9_2.anim_retrieval
          L8_2 = L8_2[L9_2]
          L7_2.def = L8_2
          L7_2.origin = L4_2
          L8_2 = L3_2.direction
          L7_2.dir = L8_2
          L5_2(L6_2, L7_2)
        end
        L5_2 = L3_2
        L4_2 = L3_2.change_state
        L6_2 = Constants
        L6_2 = L6_2.unit_state
        L6_2 = L6_2.birth
        L4_2(L5_2, L6_2)
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.unit
  L4_2.is_ult_buff = true
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = L3_2.timer
  L3_2.duration = L4_2
  L4_2 = L3_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroIceDwarf_atk
  L6_2 = L5_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = L5_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L8_2 = L5_2.def
  L8_2 = L8_2.base_value
  L9_2 = L5_2.originfo
  if not L9_2 then
    L9_2 = L5_2.def
    L5_2.originfo = L9_2
    L9_2 = L4_2.skills
    L9_2 = L9_2.HeroIceDwarf_atk5
    if L9_2 then
      L10_2 = L9_2.def
      L10_2 = L10_2.base_value
      L8_2 = L8_2 + L10_2
    end
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = L5_2.originfo
    L12_2 = {}
    L12_2.cd = L6_2
    L12_2.global_cd = L6_2
    L12_2.gain_mp = 0
    L13_2 = Constants
    L13_2 = L13_2.damage_type
    L13_2 = L13_2.magic
    L12_2.damage_type = L13_2
    L12_2.aoe_origin = "target"
    L12_2.aoe_form = "circle"
    L12_2.aoe_radius = L7_2
    L12_2.base_value = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L5_2.def = L10_2
    L11_2 = L5_2
    L10_2 = L5_2.set_aoe_shape_function
    L10_2(L11_2)
    L5_2.cd_remaining = L6_2
    L10_2 = L5_2.def
    L10_2 = L10_2.max_range
    L5_2.max_range = L10_2
    L4_2.global_cd = L6_2
  end
  L10_2 = L4_2
  L9_2 = L4_2.change_unit_skeleton
  L11_2 = 1
  L12_2 = L4_2.def
  L12_2 = L12_2.skelet
  L12_2 = L1_1[L12_2]
  L12_2 = L12_2.additional_skelet
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = common
  L9_2 = L9_2.wraptable
  L10_2 = L4_2._origin_def
  L11_2 = {}
  L12_2 = L4_2.def
  L12_2 = L12_2.skelet
  L12_2 = L1_1[L12_2]
  L12_2 = L12_2.additional_skelet
  L11_2.skelet = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.def = L9_2
  L9_2 = L4_2.delegate
  if L9_2 then
    L9_2 = L4_2.delegate
    L10_2 = L9_2
    L9_2 = L9_2.start_animation
    L11_2 = "Appear"
    L12_2 = false
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = L4_2.delegate
    L10_2 = L9_2
    L9_2 = L9_2.add_animation
    L11_2 = "Idle"
    L12_2 = true
    L9_2(L10_2, L11_2, L12_2)
  end
  return L3_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.skillult_affected_units
  if L3_2 then
    L5_2 = L4_2[A2_2]
    if not L5_2 then
      L4_2[A2_2] = true
      L5_2 = A1_2.skill_need_cast
      L6_2 = L5_2
      L5_2 = L5_2.take_effect_on
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
  return L3_2
end

function L10_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = common
  L2_2 = L2_2.copy
  L3_2 = A1_2.unit
  L3_2 = L3_2.position
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = A1_2.unit
  L4_2 = L4_2.opp_camp
  L3_2.affected_camp = L4_2
  L3_2.effect = "HeroMummySnow#animation_HeroMummy_Sp3_Snow"
  L3_2.interval = 0.1
  L3_2.time = 3
  L4_2 = {}
  L5_2 = L2_2[1]
  L6_2 = A1_2.unit
  L6_2 = L6_2.direction
  L6_2 = L6_2 * 400
  L5_2 = L5_2 - L6_2
  L6_2 = -15
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L3_2.effect_scale = 0.1
  L3_2.z = 5
  L4_2 = A1_2.unit
  L4_2 = L4_2.direction
  if L4_2 == -1 then
    L3_2.reflection = true
  else
    L3_2.reflection = false
  end
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.direction
  L4_2.direction = L5_2
  L5_2 = {}
  L6_2 = A1_2.unit
  L6_2 = L6_2.direction
  L6_2 = L6_2 * 400
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.velocity = L5_2
  L5_2 = {}
  L6_2 = L2_2[1]
  L7_2 = A1_2.unit
  L7_2 = L7_2.direction
  L7_2 = L7_2 * 500
  L6_2 = L6_2 + L7_2
  L7_2 = -15
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.end_position = L5_2
  L4_2.aoe = 80
  L4_2.step = 0
  L4_2.skill_need_cast = A1_2
  L5_2 = L0_1.create
  L6_2 = A1_2.unit
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L5_2.skillult_affected_units = L6_2
  L6_2 = override_method
  L7_2 = L5_2.take_effect_on
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.take_effect_on = L6_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_area
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.alive_camps
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2[L5_2]
  A1_2.affected_list = L4_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.affected_list = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.select_force_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A1_2.target = L2_2
    L3_2 = true
    return L3_2
  end
  L3_2 = A1_2.affected_list
  if L3_2 then
    L3_2 = A1_2.affected_list
    L3_2 = #L3_2
    if L3_2 ~= 0 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L3_2 = A1_2.affected_list
  L4_2 = A1_2.attack_counter
  L3_2 = L3_2[L4_2]
  A1_2.target = L3_2
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = A1_2.target
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.target
      L3_2 = L3_2.buff_effects
      L3_2 = L3_2.untargetable
      if not L3_2 then
        goto lbl_35
      end
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_35::
  L3_2 = true
  return L3_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = A1_2.count
  if not L5_2 then
    L5_2 = 0
  end
  A1_2.count = L5_2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroIceDwarf_atk4
  L6_2 = L5_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A2_2.aoe
  if L7_2 ~= "" then
    L7_2 = A1_2.count
    if L6_2 > L7_2 then
      L8_2 = L5_2
      L7_2 = L5_2.take_effect_on
      L9_2 = A1_2
      L7_2(L8_2, L9_2)
      L7_2 = A1_2.count
      L7_2 = L7_2 + 1
      A1_2.count = L7_2
    end
  end
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.is_ult_buff
  if L3_2 then
    L3_2 = false
    L4_2 = "dwarf-sp1 skeleton"
    return L3_2, L4_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L16_1 = L2_1
L17_1 = hero
L16_1(L17_1)
L16_1 = hero
L17_1 = L16_1
L16_1 = L16_1.register_additional_skelet
L18_1 = hero
L18_1 = L18_1.def
L18_1 = L18_1.skelet
L18_1 = L1_1[L18_1]
L18_1 = L18_1.additional_skelet
L19_1 = {}
L20_1 = "Disappear"
L21_1 = "Appear"
L22_1 = "Move"
L23_1 = "Damaged"
L24_1 = "Idle"
L25_1 = "atk"
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1
L19_1[5] = L24_1
L19_1[6] = L25_1
L16_1(L17_1, L18_1, L19_1)
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroIceDwarf_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.Shield_universal
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroIceDwarf_retrieval
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroIceDwarf_epic_1_retrieval
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroIceDwarf_appear_fx
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroIceDwarf_epic_1_appear_fx
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroIceDwarf_sp1_explosion
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L19_1 = L19_1.HeroIceDwarf_epic_1_sp1_explosion
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
  L17_1 = override_method
  L18_1 = L16_1.do_attack
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_attack = L17_1
  L17_1 = override_method
  L18_1 = L16_1.create_buff
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_buff = L17_1
  L17_1 = override_method
  L18_1 = L16_1.can_cast_with_target
  L19_1 = L15_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.can_cast_with_target = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroIceDwarf_atk2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.Tornado
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.can_cast_with_target
  L20_1 = L15_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.can_cast_with_target = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroIceDwarf_atk3
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.on_attack_frame_select_target
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.on_attack_frame_select_target = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.can_cast_with_target
  L21_1 = L15_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.can_cast_with_target = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroIceDwarf_atk4
if L19_1 then
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.take_damage
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_damage = L21_1
end
