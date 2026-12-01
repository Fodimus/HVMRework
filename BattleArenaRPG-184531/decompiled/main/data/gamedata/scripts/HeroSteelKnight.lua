local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.atk_bullet = "animation_HeroRagnaros_Attack_Fireball"
L2_1.sp3_area_name = "HeroSteelKnight_area"
L2_1.sp3_area = "HeroSteelKnight#animation_HeroSteelKnight_sp3_area"
L1_1.HeroSteelKnight = L2_1
L2_1 = {}
L2_1.atk_bullet = "animation_HeroRagnaros_epic_1_Attack_Fireball"
L2_1.sp3_area_name = "HeroSteelKnight_epic_1_area"
L2_1.sp3_area = "HeroSteelKnight_epic_1#animation_HeroSteelKnight_epic_1_sp3_area"
L1_1.HeroSteelKnight_epic_1 = L2_1
L2_1 = {}
L2_1.atk_bullet = "animation_HeroSteelKnight_epic_2_atk_bullet"
L2_1.sp3_area_name = "HeroSteelKnight_epic_2_area"
L2_1.sp3_area = "HeroSteelKnight_epic_2#animation_HeroSteelKnight_epic_2_sp3_area"
L1_1.HeroSteelKnight_epic_2 = L2_1
L2_1 = {}
L2_1.atk_bullet = "animation_HeroSteelKnight_epic_2_atk_bullet"
L2_1.sp3_area_name = "HeroSteelKnight_epic_2_area"
L2_1.sp3_area = "HeroSteelKnight_epic_2#animation_HeroSteelKnight_epic_2_sp3_area"
L1_1.HeroSteelKnight_epic_3 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSteelKnight_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.atk_bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.all_targets
  if L2_2 then
    L2_2 = A0_2.all_targets_list
    if L2_2 and A1_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = A0_2.all_targets
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = A0_2.all_targets
    L2_2[A1_2] = true
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.all_targets_list
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = 0
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L5_2 = 100
  else
    L6_2 = A1_2.attack_counter
    if L6_2 == 2 then
      L5_2 = 200
    else
      L5_2 = 300
    end
  end
  L6_2 = {}
  L7_2 = L4_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2.direction
  L8_2 = L8_2 * L5_2
  L7_2 = L7_2 + L8_2
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.add_hide_hp
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSteelKnight_ult
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = 1
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.target
  if L4_2 then
    L4_2 = pairs
    L5_2 = A1_2.target
    L5_2 = L5_2.buff_list
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L8_2
      L9_2 = L8_2.has_negative_controll_effect
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L2_2 = 2
        break
      end
    end
  end
  L4_2 = L3_2 * L2_2
  return L4_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.skill_attack
    L5_2 = L4_2
    L4_2 = L4_2.take_effect_on
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A1_2.skill_atk3_affected_units
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  return L3_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.buff_effects
    L6_2 = L6_2.untargetable
    if L6_2 then
    else
      L6_2 = common
      L6_2 = L6_2.is_element_in_table
      L7_2 = A1_2.skill_atk3_affected_units
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
      else
        L6_2 = Engine
        L6_2 = L6_2.calc_distance_sq
        L7_2 = L5_2.position
        L8_2 = A1_2.position
        L6_2 = L6_2(L7_2, L8_2)
        L6_2 = L6_2 ^ 0.5
        L7_2 = A1_2.aoe
        if L6_2 < L7_2 then
          L8_2 = A1_2
          L7_2 = A1_2.take_effect_on
          L9_2 = L5_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.def
  L5_2 = L5_2.skelet
  L6_2 = {}
  L7_2 = L4_2.opp_camp
  L6_2.affected_camp = L7_2
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L4_2.position
  L7_2 = L7_2(L8_2)
  L6_2.position = L7_2
  L7_2 = L1_1[L5_2]
  L7_2 = L7_2.sp3_area
  L6_2.effect = L7_2
  L6_2.interval = 0.15
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.time = L7_2
  L6_2.z = -1
  L7_2 = L4_2.direction
  L7_2 = L7_2 == -1
  L6_2.reflection = L7_2
  L7_2 = {}
  L7_2.caster = L4_2
  L7_2.skill_attack = A1_2
  L8_2 = {}
  L7_2.skill_atk3_affected_units = L8_2
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L7_2.aoe = L8_2
  L8_2 = L0_1.create
  L9_2 = L4_2
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.take_effect_at
  L11_2 = L11_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_at = L9_2
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L10_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L9_2 = override_method
  L10_2 = L8_2.terminate
  L11_2 = L9_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.terminate = L9_2
  L9_2 = L4_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = L3_1
    L5_2 = A1_2.unit
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.parting_salvo
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      A1_2.parting_salvo = nil
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroSteelKnight_pasv
      L4_2 = ipairs
      L5_2 = A1_2.all_targets_list
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L8_2
        L9_2 = L8_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L3_2
          L9_2 = L3_2.take_effect_on
          L11_2 = L8_2
          L12_2 = A1_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
      L4_2 = {}
      A1_2.all_targets_list = L4_2
    end
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    A1_2.parting_salvo = true
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroSteelKnight_ult
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSteelKnight_pasv2
  if L2_2 and L3_2 then
    L4_2 = L3_2.buff_def
    L2_2.buff_def = L4_2
  end
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroSteelKnight_pasv2
  L5_2 = L3_2
  L4_2 = L3_2.power
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L2_2 + L4_2
  return L5_2
end

function L18_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L2_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroSteelKnight_atk
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.preload_resources
  L22_1 = L18_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.preload_resources = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroSteelKnight_ult
if L20_1 then
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.on_end_battle
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.on_end_battle = L22_1
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroSteelKnight_atk2
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.power
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.power = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroSteelKnight_atk3
if L22_1 then
  L23_1 = override_method
  L24_1 = L22_1.take_effect_on
  L25_1 = L12_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L26_1 = hero
  L26_1 = L26_1.def
  L26_1 = L26_1.skelet
  L26_1 = L1_1[L26_1]
  L26_1 = L26_1.sp3_area_name
  L25_1 = L25_1[L26_1]
  L23_1(L24_1, L25_1)
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroSteelKnight_pasv
if L23_1 then
  L24_1 = hero
  L25_1 = {}
  L24_1.all_targets = L25_1
  L24_1 = hero
  L25_1 = {}
  L24_1.all_targets_list = L25_1
  if L20_1 then
    L24_1 = override_method
    L25_1 = L20_1.take_effect_on
    L26_1 = L13_1
    L24_1 = L24_1(L25_1, L26_1)
    L20_1.take_effect_on = L24_1
  end
  if L21_1 then
    L24_1 = override_method
    L25_1 = L21_1.take_effect_on
    L26_1 = L13_1
    L24_1 = L24_1(L25_1, L26_1)
    L21_1.take_effect_on = L24_1
  end
  if L22_1 then
    L24_1 = override_method
    L25_1 = L22_1.take_effect_on
    L26_1 = L13_1
    L24_1 = L24_1(L25_1, L26_1)
    L22_1.take_effect_on = L24_1
  end
  L24_1 = hero
  L24_1 = L24_1.skills
  L24_1 = L24_1.HeroSteelKnight_atk
  if L24_1 then
    L25_1 = override_method
    L26_1 = L24_1.take_effect_on
    L27_1 = L13_1
    L25_1 = L25_1(L26_1, L27_1)
    L24_1.take_effect_on = L25_1
  end
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.do_delay_damage
  L28_1 = L14_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.do_delay_damage = L26_1
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.do_die
  L28_1 = L15_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.do_die = L26_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroSteelKnight_pasv2
if L24_1 then
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.reset
  L28_1 = L16_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.reset = L26_1
  if L20_1 then
    L25_1 = override_method
    L26_1 = L20_1.power
    L27_1 = L17_1
    L25_1 = L25_1(L26_1, L27_1)
    L20_1.power = L25_1
  end
end
