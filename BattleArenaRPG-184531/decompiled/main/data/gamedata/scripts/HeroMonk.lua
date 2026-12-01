local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.hp
  L4_2 = A1_2.target_hp
  if L4_2 then
    L4_2 = A1_2.target_hp
    if L3_2 < L4_2 then
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.remove_buff
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
  end
  else
    L4_2 = A1_2.target_hp
    if L4_2 then
      L4_2 = A1_2.target_hp
      if L3_2 > L4_2 then
        A1_2.target_hp = L3_2
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.hp
  L3_2.target_hp = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.buff_damag
  if not L2_2 then
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
    A1_2.buff_damag = false
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.buff_damag
  if not L3_2 then
    L3_2 = A1_2.def
    L3_2 = L3_2.script_args
    L3_2 = L3_2[2]
    L4_2 = A2_2.mp
    L6_2 = A2_2
    L5_2 = A2_2.set_mp
    L7_2 = A2_2.mp
    L7_2 = L7_2 + L3_2
    L5_2(L6_2, L7_2)
    L5_2 = A2_2.mp
    L5_2 = L5_2 - L4_2
    if 1 <= L5_2 then
      L7_2 = A2_2
      L6_2 = A2_2.add_info_popup
      L8_2 = {}
      L8_2.field = "mp"
      L9_2 = math
      L9_2 = L9_2.modf
      L10_2 = L5_2
      L9_2 = L9_2(L10_2)
      L8_2.str = L9_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
  else
    L3_2 = A1_2.unit
    L4_2 = nil
    L5_2 = A2_2.mp
    L6_2 = L3_2.self_camp
    L7_2 = A2_2.self_camp
    if L6_2 == L7_2 then
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L4_2 = L6_2[1]
    else
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L4_2 = -L6_2
    end
    L7_2 = A2_2
    L6_2 = A2_2.set_mp
    L8_2 = A2_2.mp
    L8_2 = L8_2 + L4_2
    L6_2(L7_2, L8_2)
    L6_2 = A2_2.mp
    L6_2 = L6_2 - L5_2
    L7_2 = A2_2.delegate
    if L7_2 then
      L7_2 = math
      L7_2 = L7_2.abs
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if 1 < L7_2 then
        L8_2 = A2_2
        L7_2 = A2_2.add_info_popup
        L9_2 = {}
        L9_2.field = "mp"
        L10_2 = math
        L10_2 = L10_2.modf
        L11_2 = L6_2
        L10_2 = L10_2(L11_2)
        L9_2.str = L10_2
        L7_2(L8_2, L9_2)
      end
    end
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.def
  L4_2 = A1_2
  L3_2 = A1_2.reset_unit_manually_casting
  L3_2(L4_2)
  L3_2 = A1_2.buff_damag
  if not L3_2 then
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.unknown
    L5_2.damage_type = L6_2
    L5_2.aoe_origin = ""
    L5_2.aoe_radius = 0
    L5_2.base_value = 0
    L5_2.plus_mul = 0
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.def = L3_2
    L4_2 = A1_2
    L3_2 = A1_2.do_attack
    L3_2(L4_2)
    A1_2.def = L2_2
  else
    L3_2 = A1_2.buff_def
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.hit
    L6_2.impact_effect = L7_2
    L6_2.aoe_origin = "target"
    L7_2 = Constants
    L7_2 = L7_2.camp_mod
    L7_2 = L7_2.enemy
    L6_2.affected_camp = L7_2
    L7_2 = Constants
    L7_2 = L7_2.camp_mod
    L7_2 = L7_2.enemy
    L6_2.target_camp = L7_2
    L6_2.buff_id = 261
    L4_2 = L4_2(L5_2, L6_2)
    A1_2.def = L4_2
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[261]
    A1_2.buff_def = L4_2
    L5_2 = A1_2
    L4_2 = A1_2.do_attack
    L4_2(L5_2)
    A1_2.def = L2_2
    A1_2.buff_def = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L4_2 = L2_2.skills
  L4_2 = L4_2.HeroMonk_ult
  if L4_2 then
    L5_2 = L3_2.buff_effects
    L5_2.invulnerable = false
    L4_2.buff_damag = true
    L4_2.target = L3_2
    L6_2 = L4_2
    L5_2 = L4_2.on_attack_frame
    L5_2(L6_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  if L4_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.buff_id
    if L4_2 == 260 then
      L4_2 = override_method
      L5_2 = L3_2.on_removed
      L6_2 = L5_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.on_removed = L4_2
    end
  end
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.get_manual_skill_select_type
  L2_2 = L2_2(L3_2)
  L3_2 = Constants
  L3_2 = L3_2.skill_target_select_type
  L3_2 = L3_2.unit
  if L2_2 == L3_2 then
    L2_2 = A1_2.manual_target
    if L2_2 then
      L2_2 = A1_2.manual_target
      A1_2.target = L2_2
      L2_2 = A1_2.target
      return L2_2
    end
  end
  L3_2 = A1_2
  L2_2 = A1_2.select_force_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return L2_2
  end
  L3_2 = A1_2.def
  L3_2 = L3_2.target_type
  L5_2 = A1_2
  L4_2 = A1_2.target_selector
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = math
    L5_2 = L5_2.huge
    L5_2 = -L5_2
    L6_2 = nil
    L7_2 = A1_2.unit
    L8_2 = L7_2.position
    L9_2 = L7_2.buff_effects
    L9_2 = L9_2.enchanted
    L10_2 = L7_2.battle
    L11_2 = L10_2
    L10_2 = L10_2.foreach_alive_unit
    L13_2 = A1_2
    L12_2 = A1_2.target_camp
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L12_2(L13_2)
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    for L13_2 in L10_2, L11_2, L12_2 do
      if not L9_2 then
        L14_2 = Engine
        L14_2 = L14_2.calc_distance_linear
        L15_2 = L13_2.position
        L16_2 = L8_2
        L14_2 = L14_2(L15_2, L16_2)
        L15_2 = true
        L16_2 = A1_2.manual_position
        if L16_2 then
          L16_2 = Engine
          L16_2 = L16_2.vec_sub
          L17_2 = L13_2.position
          L18_2 = A1_2.manual_position
          L16_2 = L16_2(L17_2, L18_2)
          L18_2 = A1_2
          L17_2 = A1_2.test_point_in_target_circle
          L19_2 = L16_2
          L17_2 = L17_2(L18_2, L19_2)
          L15_2 = L17_2
        end
        L16_2 = A1_2.min_range
        if L14_2 >= L16_2 then
          L16_2 = A1_2.max_range
          if L14_2 <= L16_2 and L15_2 then
            L16_2 = L4_2
            L17_2 = L13_2
            L16_2 = L16_2(L17_2)
            L17_2 = L13_2.config
            L17_2 = L17_2.is_summoned
            if not L17_2 then
              L17_2 = L13_2.action_name
              if L17_2 then
                L17_2 = L13_2.action_name
              end
            end
            L17_2 = L17_2 ~= "ult" or L13_2 == L7_2
            if L5_2 < L16_2 and L17_2 then
              L5_2 = L16_2
              L6_2 = L13_2
            end
          end
        end
      end
    end
    A1_2.target = L6_2
  else
    L5_2 = error
    L6_2 = "skill: "
    L7_2 = A1_2.name
    L8_2 = " unkonwn target type: "
    L9_2 = L3_2
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L5_2(L6_2)
  end
  L5_2 = A1_2.target
  return L5_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroMonk_atk4
  if L4_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroMonk_atk2
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroMonk_atk4
    L6_2 = L6_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.rand
    L8_2 = {}
    L9_2 = A1_2.unit
    L9_2 = L9_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L12_2 = A1_2
    L11_2 = A1_2.affected_camp
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L8_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    L9_2 = #L8_2
    if L6_2 > L9_2 then
      L6_2 = #L8_2
    end
    L9_2 = 1
    L10_2 = L6_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L7_2
      L13_2 = L7_2.random
      L15_2 = 1
      L16_2 = #L8_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L15_2 = L5_2
      L14_2 = L5_2.take_effect_on
      L16_2 = L8_2[L13_2]
      L17_2 = A1_2
      L14_2(L15_2, L16_2, L17_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L8_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroMonk_ult
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.on_attack_frame
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.on_attack_frame = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
  L10_1 = override_method
  L11_1 = L9_1.create_buff
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_buff = L10_1
  L10_1 = override_method
  L11_1 = L9_1.select_target
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.select_target = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroMonk_atk2
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L8_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
  L11_1 = override_method
  L12_1 = L10_1.create_buff
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_buff = L11_1
end
