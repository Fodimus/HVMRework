local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 666
L3_1 = 668
L4_1 = {}
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder"
L5_1.additional_skelet = "HeroAntithunder_Sp1"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_1"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_1"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_1 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_2"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_2"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_2 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_3"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_3"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_3 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_4"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_4"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_4 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_5"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_5"
L5_1.sp2_smoke = "HeroKerrigan_epic_4_Sp1_Smoke"
L4_1.HeroAntithunder_epic_5 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_6"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_6"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_6 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_7"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_7"
L5_1.sp2_smoke = "HeroAntithunder_epic_7_smoke"
L4_1.HeroAntithunder_epic_7 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_8"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_8"
L5_1.sp2_smoke = "HeroKerrigan_Sp1_Smoke"
L4_1.HeroAntithunder_epic_8 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_9"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_9"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_9 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_10"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_10"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_10 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_11"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_11"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_11 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_12"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_12"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_12 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_13"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_13"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_13 = L5_1
L5_1 = {}
L5_1.base_skelet = "HeroAntithunder_epic_14"
L5_1.additional_skelet = "HeroAntithunder_Sp1_epic_14"
L5_1.sp2_smoke = "HeroKerrigan_epic_2_Sp1_Smoke"
L4_1.HeroAntithunder_epic_14 = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skelet
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroAntithunder_ult
  if L2_2 then
    L3_2 = A0_2._origin_def
    if not L3_2 then
      L3_2 = A0_2.def
      A0_2._origin_def = L3_2
      L3_2 = L4_1[L1_2]
      L3_2 = L3_2.base_skelet
      A0_2._origin_skelet = L3_2
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAntithunder_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp2_smoke
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp2_smoke
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAntithunder_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.skills
  L2_2 = L2_2.HeroAntithunder_atk
  L3_2 = L2_2.originfo
  if not L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.script_args
    L3_2 = L3_2[2]
    L4_2 = L2_2.def
    L4_2 = L4_2.base_value
    L5_2 = A0_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L4_2 = L4_2 + L5_2
    L5_2 = L2_2.def
    L2_2.originfo = L5_2
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L2_2.originfo
    L7_2 = {}
    L7_2.gain_mp = 0
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.magic
    L7_2.damage_type = L8_2
    L7_2.aoe_origin = "target"
    L7_2.aoe_form = "circle"
    L7_2.aoe_radius = L3_2
    L7_2.base_value = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.def = L5_2
    L6_2 = L2_2
    L5_2 = L2_2.set_aoe_shape_function
    L5_2(L6_2)
    L5_2 = L2_2.def
    L5_2 = L5_2.max_range
    L2_2.max_range = L5_2
  end
  L3_2 = L1_2.def
  L3_2 = L3_2.skelet
  L3_2 = L4_1[L3_2]
  L3_2 = L3_2.additional_skelet
  L5_2 = L1_2
  L4_2 = L1_2.change_unit_skeleton
  L6_2 = 1
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L1_2._origin_def
  L6_2 = {}
  L6_2.skelet = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.def = L4_2
  L4_2 = L1_2.delegate
  if L4_2 then
    L4_2 = L1_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.start_animation
    L6_2 = "Appear"
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L1_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_animation
    L6_2 = "Idle"
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroAntithunder_atk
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
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L2_2._origin_def
  L6_2 = {}
  L7_2 = A1_2.orig_skelet
  L6_2.skelet = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.def = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.change_unit_skeleton
  L6_2 = 1
  L7_2 = L2_2.def
  L7_2 = L7_2.skelet
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L2_2.delegate
  if L4_2 then
    L4_2 = L2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_animation
    L6_2 = "Idle"
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.change_state
    L6_2 = Constants
    L6_2 = L6_2.unit_state
    L6_2 = L6_2.idle
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  if 1.4666 < L4_2 then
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
  end
  L4_2 = A1_2.timer
  if L4_2 < 1 then
    L4_2 = A1_2.shutdown
    if not L4_2 then
      L4_2 = L3_2.current_skill
      if L4_2 then
        L4_2 = L3_2.current_skill
        L5_2 = L4_2
        L4_2 = L4_2.finish
        L4_2(L5_2)
      end
      L4_2 = L3_2.delegate
      if L4_2 then
        L4_2 = L3_2.delegate
        L5_2 = L4_2
        L4_2 = L4_2.start_animation
        L6_2 = "Disappear"
        L7_2 = false
        L4_2(L5_2, L6_2, L7_2)
      end
      A1_2.shutdown = true
      L5_2 = L3_2
      L4_2 = L3_2.change_state
      L6_2 = Constants
      L6_2 = L6_2.unit_state
      L6_2 = L6_2.birth
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2.is_ult_buff
  if not L3_2 then
    L3_2 = L2_2._origin_skelet
    if L3_2 then
      goto lbl_12
    end
  end
  do return end
  ::lbl_12::
  L3_2 = L2_2.config
  L3_2 = L3_2.hp_mod
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L2_2.attribs
  L4_2 = L4_2.HP
  L4_2 = L4_2 / L3_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L8_2.HP = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L2_2
  L10_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L2_2.is_ult_buff = true
  L8_2 = L2_2._origin_skelet
  L7_2.orig_skelet = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L9_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L10_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = L7_2.timer
  L7_2.duration = L8_2
  L8_2 = L8_1
  L9_2 = A1_2
  L8_2(L9_2)
  L9_2 = L2_2
  L8_2 = L2_2.add_buff
  L10_2 = L7_2
  L11_2 = L2_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L2_2
  L8_2 = L2_2.set_hp
  L10_2 = L2_2.hp
  L10_2 = L10_2 + L4_2
  L8_2(L9_2, L10_2)
  L8_2 = L2_2.skills
  L8_2 = L8_2.HeroAntithunder_pasv2
  if L8_2 then
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L10_2 = L3_1
    L9_2 = L9_2[L10_2]
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L9_2
    L12_2 = L2_2
    L13_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L2_2
    L11_2 = L2_2.add_buff
    L13_2 = L10_2
    L14_2 = L2_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.take_damage
    L8_2 = {}
    L9_2 = A1_2.def
    L9_2 = L9_2.base_value
    L8_2.amount = L9_2
    L9_2 = Constants
    L9_2 = L9_2.damage_type
    L9_2 = L9_2.holy
    L8_2.damage_type = L9_2
    L8_2.field = "mp"
    L9_2 = A1_2.unit
    L8_2.source = L9_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L13_1(A0_2, A1_2, A2_2)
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

function L14_1(A0_2, A1_2, A2_2, A3_2)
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

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.target
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    if L4_2 then
      L6_2 = A1_2.unit
      L7_2 = L6_2
      L6_2 = L6_2.set_position_near_target
      L8_2 = L4_2
      L9_2 = -65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A1_2.position
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L6_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = L5_1
L18_1 = hero
L17_1(L18_1)
L17_1 = hero
L18_1 = L17_1
L17_1 = L17_1.register_additional_skelet
L19_1 = hero
L19_1 = L19_1.def
L19_1 = L19_1.skelet
L19_1 = L4_1[L19_1]
L19_1 = L19_1.additional_skelet
L20_1 = {}
L21_1 = "Disappear"
L22_1 = "Appear"
L23_1 = "Move"
L24_1 = "Damaged"
L25_1 = "Idle"
L26_1 = "atk"
L20_1[1] = L21_1
L20_1[2] = L22_1
L20_1[3] = L23_1
L20_1[4] = L24_1
L20_1[5] = L25_1
L20_1[6] = L26_1
L17_1(L18_1, L19_1, L20_1)
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroAntithunder_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L2_1
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.do_attack
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_attack = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroAntithunder_atk2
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
  L22_1 = L22_1.sp2_smoke
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroAntithunder_atk3
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L0_1
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
  L20_1 = override_method
  L21_1 = L19_1.finish
  L22_1 = L16_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.finish = L20_1
  L20_1 = override_method
  L21_1 = L19_1.select_target
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.select_target = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroAntithunder_pasv2
if L20_1 then
  L22_1 = L17_1
  L21_1 = L17_1.register_additional_buff
  L23_1 = L3_1
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L17_1.power
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.power = L21_1
end
