local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.atk_goal = "HeroGoggles_atk_goal"
L2_1.atk_bullet = "animation_HeroGoggles_atk_bullet"
L2_1.atk2_goal = "HeroGoggles_sp2_goal"
L2_1.atk2_bullet = "animation_HeroGoggles_sp2_bullet"
L2_1.atk3_area = "HeroGoggles_sp3_area"
L2_1.atk3_area_effect = "HeroGoggles#animation_HeroGoggles_sp3_area"
L1_1.HeroGoggles = L2_1
L2_1 = {}
L2_1.atk_goal = "HeroGoggles_epic_1_atk_goal"
L2_1.atk_bullet = "animation_HeroGoggles_epic_1_atk_bullet"
L2_1.atk2_goal = "HeroGoggles_epic_1_sp2_goal"
L2_1.atk2_bullet = "animation_HeroGoggles_epic_1_sp2_bullet"
L2_1.atk3_area = "HeroGoggles_sp3_area"
L2_1.atk3_area_effect = "HeroGoggles#animation_HeroGoggles_sp3_area"
L1_1.HeroGoggles_epic_1 = L2_1
L2_1 = {}
L2_1.atk_goal = "HeroGoggles_atk_goal"
L2_1.atk_bullet = "animation_HeroGoggles_atk_bullet"
L2_1.atk2_goal = "HeroGoggles_sp2_goal"
L2_1.atk2_bullet = "animation_HeroGoggles_sp2_bullet"
L2_1.atk3_area = "HeroGoggles_sp3_area"
L2_1.atk3_area_effect = "HeroGoggles#animation_HeroGoggles_sp3_area"
L1_1.HeroGoggles_epic_2 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGoggles_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGoggles_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L1_1[L2_2]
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
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk2_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk2_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk2_goal
    L7_2.point_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2.buff_list
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.is_conflict_with_unctontrolable
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = A1_2.def
        L12_2 = L12_2.script_args
        L12_2 = L12_2[1]
        L13_2 = A1_2.unit
        L13_2 = L13_2.skills
        L13_2 = L13_2.HeroGoggles_pasv2
        if L13_2 then
          L14_2 = L13_2.def
          L14_2 = L14_2.script_args
          L14_2 = L14_2[1]
          L12_2 = L12_2 + L14_2
        end
        L15_2 = A2_2
        L14_2 = A2_2.take_damage
        L16_2 = {}
        L16_2.amount = L12_2
        L17_2 = Constants
        L17_2 = L17_2.damage_type
        L17_2 = L17_2.holy
        L16_2.damage_type = L17_2
        L16_2.field = "hp"
        L17_2 = A1_2.unit
        L16_2.source = L17_2
        L14_2 = L14_2(L15_2, L16_2)
        L12_2 = L14_2 or L12_2
        if not L14_2 then
          L12_2 = 0
        end
        L5_2 = L5_2 + L12_2
        break
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGoggles_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2)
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A1_2.new_origin = nil
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.new_origin
  if L2_2 then
    L2_2 = {}
    L3_2 = A1_2.new_origin
    L3_2 = L3_2.position
    L3_2 = L3_2[1]
    L4_2 = A1_2.def
    L4_2 = L4_2.tile_min_gap
    L3_2 = L3_2 + L4_2
    L4_2 = A1_2.new_origin
    L4_2 = L4_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = nil
    L4_2 = A1_2.new_origin
    L4_2 = L4_2.delegate
    if L4_2 then
      L4_2 = A1_2.new_origin
      L4_2 = L4_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.get_slot_pos
      L6_2 = "effects_centre"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = A1_2.new_origin
      L6_2 = L5_2
      L5_2 = L5_2.get_unit_scale
      L5_2 = L5_2(L6_2)
      L4_2 = L4_2 * L5_2
      L5_2 = L4_2.y
      L3_2 = -L5_2
    else
      L3_2 = 45
    end
    L4_2 = L2_2
    L5_2 = L3_2
    return L4_2, L5_2
  else
    L2_2 = A0_2
    L3_2 = A1_2
    return L2_2(L3_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.new_origin
    if not L6_2 then
      L6_2 = A1_2.unit
      L7_2 = A1_2.target
      A1_2.new_origin = L7_2
      L7_2 = {}
      L8_2 = L6_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.foreach_alive_unit
      L11_2 = A1_2
      L10_2 = A1_2.target_camp
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      for L11_2 in L8_2, L9_2, L10_2 do
        L12_2 = L11_2.buff_effects
        L12_2 = L12_2.untargetable
        if L12_2 then
        else
          L12_2 = Engine
          L12_2 = L12_2.calc_distance_linear
          L13_2 = L11_2.position
          L14_2 = A1_2.new_origin
          L14_2 = L14_2.position
          L12_2 = L12_2(L13_2, L14_2)
          L13_2 = A1_2.def
          L13_2 = L13_2.script_args
          L13_2 = L13_2[1]
          if L12_2 < L13_2 and L11_2 ~= A2_2 then
            L13_2 = table
            L13_2 = L13_2.insert
            L14_2 = L7_2
            L15_2 = L11_2
            L13_2(L14_2, L15_2)
          end
        end
      end
      L8_2 = #L7_2
      if 0 < L8_2 then
        L8_2 = 1
        L9_2 = 2
        L10_2 = 1
        for L11_2 = L8_2, L9_2, L10_2 do
          L12_2 = #L7_2
          if L12_2 == 1 then
            L12_2 = L7_2[1]
            A1_2.target = L12_2
          else
            L12_2 = L6_2.battle
            L12_2 = L12_2.rand
            L14_2 = L12_2
            L13_2 = L12_2.random
            L15_2 = 1
            L16_2 = #L7_2
            L13_2 = L13_2(L14_2, L15_2, L16_2)
            L14_2 = L7_2[L13_2]
            A1_2.target = L14_2
            L14_2 = table
            L14_2 = L14_2.remove
            L15_2 = L7_2
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
          L13_2 = A1_2
          L12_2 = A1_2.create_projectile
          L12_2 = L12_2(L13_2)
          L14_2 = L12_2
          L13_2 = L12_2.enable_track
          L15_2 = A1_2.target
          L13_2(L14_2, L15_2)
          L13_2 = L6_2.battle
          L14_2 = L13_2
          L13_2 = L13_2.add_projectile
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.skill_attack
  L3_2 = L2_2
  L2_2 = L2_2.take_effect_at
  L4_2 = A1_2.position
  L2_2(L3_2, L4_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.select_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2.def
    L4_2 = L4_2.skelet
    L4_2 = L1_1[L4_2]
    L4_2 = L4_2.atk3_area_effect
    L5_2 = common
    L5_2 = L5_2.copy
    L6_2 = L2_2.position
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L6_2.position = L5_2
    L7_2 = L3_2.opp_camp
    L6_2.affected_camp = L7_2
    L6_2.effect = L4_2
    L6_2.time = 1.7
    L6_2.interval = 1.5
    L6_2.effect_scale = 0.1
    L6_2.z = 5
    L7_2 = {}
    L7_2.caster = L3_2
    L7_2.skill_attack = A1_2
    L8_2 = L0_1.create
    L9_2 = L3_2
    L10_2 = L6_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = {}
    L8_2.wave_affected_units = L9_2
    L9_2 = override_method
    L10_2 = L8_2.take_effect_at
    L11_2 = L9_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.take_effect_at = L9_2
    L9_2 = L3_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.add_area
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.need_cast_pasv
    if L3_2 then
      L3_2 = A1_2.pasv_target
      if L3_2 then
        L3_2 = A1_2.pasv_target
        L4_2 = L3_2
        L3_2 = L3_2.is_alive
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          return
        end
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroGoggles_pasv
        if L3_2 then
          L5_2 = L3_2
          L4_2 = L3_2.take_effect_on
          L6_2 = A1_2.pasv_target
          L7_2 = A1_2
          L4_2(L5_2, L6_2, L7_2)
        end
        A1_2.pasv_target = nil
        A1_2.need_cast_pasv = nil
      end
    end
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A1_2.pasv_target = A2_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L14_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.atk2_bullet
  L4_2(L5_2, L6_2)
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L2_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroGoggles_atk
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L1_1[L20_1]
  L20_1 = L20_1.atk_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L14_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGoggles_ult
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L3_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.power
  L20_1 = L4_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.power = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroGoggles_atk2
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L1_1[L22_1]
  L22_1 = L22_1.atk2_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L16_1.preload_resources
  L21_1 = L15_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.preload_resources = L19_1
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L6_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_projectile
  L21_1 = L5_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_projectile = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L18_1.get_launch_point
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.get_launch_point = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroGoggles_atk3
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L22_1 = L22_1.HeroGoggles_sp3_area
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.do_attack
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_attack = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroGoggles_pasv
if L20_1 then
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.do_die
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.do_die = L22_1
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.set_death_action
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.set_death_action = L22_1
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.do_delay_damage
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.do_delay_damage = L22_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroGoggles_pasv2
if L21_1 then
  L22_1 = override_method
  L23_1 = L17_1.power
  L24_1 = L4_1
  L22_1 = L22_1(L23_1, L24_1)
  L17_1.power = L22_1
end
