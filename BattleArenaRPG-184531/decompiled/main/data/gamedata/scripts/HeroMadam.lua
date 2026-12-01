local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 643
L3_1 = {}
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_sp1_goal"
L4_1.sp3_shield = "HeroMadam_sp3_shield"
L3_1.HeroMadam = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_epic_1_sp1_goal"
L4_1.sp3_shield = "HeroMadam_epic_1_sp3_shield"
L3_1.HeroMadam_rare_1 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_epic_1_sp1_goal"
L4_1.sp3_shield = "HeroMadam_epic_1_sp3_shield"
L3_1.HeroMadam_epic_1 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_epic_2_sp1_goal"
L4_1.sp3_shield = "HeroMadam_epic_2_sp3_shield"
L3_1.HeroMadam_epic_2 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_epic_3_sp1_goal"
L4_1.sp3_shield = "HeroMadam_epic_3_sp3_shield"
L3_1.HeroMadam_epic_3 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_epic_1_sp1_goal"
L4_1.sp3_shield = "HeroMadam_epic_1_sp3_shield"
L3_1.HeroMadam_epic_4 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_sp1_goal"
L4_1.sp3_shield = "HeroMadam_sp3_shield"
L3_1.HeroMadam_epic_5 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_sp1_goal"
L4_1.sp3_shield = "HeroMadam_sp3_shield"
L3_1.HeroMadam_epic_6 = L4_1
L4_1 = {}
L4_1.sp1_sircle = "HeroMadam_epic_7_sp1_goal"
L4_1.sp3_shield = "HeroMadam_epic_7_sp3_shield"
L3_1.HeroMadam_epic_7 = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = L4_2.def
    L6_2 = L6_2.skelet
    L7_2 = L4_2.battle
    L7_2 = L7_2.rand
    L8_2 = nil
    L9_2 = L4_2.battle
    L9_2 = L9_2.stage_rect
    L9_2 = L9_2.maxX
    L10_2 = 1
    L11_2 = 3
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      if L4_2 then
        L14_2 = {}
        L16_2 = L7_2
        L15_2 = L7_2.random
        L17_2 = 100
        L18_2 = L9_2 - 100
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        L16_2 = L4_2.position
        L16_2 = L16_2[2]
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L8_2 = L14_2
        L14_2 = L4_2.battle
        L14_2 = L14_2.delegate
        if L14_2 then
          L14_2 = L4_2.battle
          L14_2 = L14_2.delegate
          L15_2 = L14_2
          L14_2 = L14_2.add_effect
          L16_2 = {}
          L17_2 = Defs
          L17_2 = L17_2.effects
          L17_2 = L17_2.by_name
          L18_2 = L3_1[L6_2]
          L18_2 = L18_2.sp1_sircle
          L17_2 = L17_2[L18_2]
          L16_2.def = L17_2
          L16_2.origin = L8_2
          L17_2 = L4_2.direction
          L16_2.dir = L17_2
          L14_2(L15_2, L16_2)
        end
      end
    end
    A1_2.teleport_position = L8_2
  elseif L5_2 == 2 then
    L6_2 = A1_2.teleport_position
    if not L6_2 then
      L6_2 = L4_2.position
    end
    L4_2.position = L6_2
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroMadam_pasv2
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2.caster
    L7_2(L8_2, L9_2, L10_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2)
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroMadam_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.remove_positive_buffs
    L5_2(L6_2)
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroMadam_atk3
  L4_2 = L2_2
  L3_2 = L2_2.take_effect_at
  L5_2 = A1_2.caster
  L5_2 = L5_2.position
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.def
  L3_2 = L3_2.skelet
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L7_2 = A1_2.def
  L7_2 = L7_2.base_value
  L6_2.shield_value = L7_2
  L7_2 = L3_1[L3_2]
  L7_2 = L7_2.sp3_shield
  L6_2.effect_name = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L8_2 = L3_1[L3_2]
  L8_2 = L8_2.sp3_shield
  L7_2 = L7_2[L8_2]
  L6_2.effect = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L10_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
end

L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroMadam_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = L0_1
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L3_1[L16_1]
  L16_1 = L16_1.sp1_sircle
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.start
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.start = L13_1
  L13_1 = override_method
  L14_1 = L12_1.finish
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.finish = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroMadam_atk2
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroMadam_atk3
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L2_1
  L15_1(L16_1, L17_1)
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L3_1[L18_1]
  L18_1 = L18_1.sp3_shield
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.do_attack
  L17_1 = L11_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_attack = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroMadam_pasv2
if L15_1 then
  L16_1 = override_method
  L17_1 = L12_1.power
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.power = L16_1
  L16_1 = override_method
  L17_1 = L12_1.take_effect_on
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.take_effect_on = L16_1
end
