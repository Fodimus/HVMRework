local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroCaptain_atk_goal"
L1_1.atk_bullet = "animation_HeroCaptain_atk_bullet"
L1_1.ult_goal = "HeroCaptain_sp1_goal"
L1_1.atk2_goal = "HeroCaptain_sp2_goal"
L1_1.atk2_bullet = "animation_HeroCaptain_sp2_bullet"
L1_1.atk3_goal = "HeroCaptain_sp3_goal"
L0_1.HeroCaptain = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroCaptain_epic_1_atk_goal"
L1_1.atk_bullet = "animation_HeroCaptain_epic_1_atk_bullet"
L1_1.ult_goal = "HeroCaptain_epic_1_sp1_goal"
L1_1.atk2_goal = "HeroCaptain_epic_1_sp2_goal"
L1_1.atk2_bullet = "animation_HeroCaptain_epic_1_sp2_bullet"
L1_1.atk3_goal = "HeroCaptain_epic_1_sp3_goal"
L0_1.HeroCaptain_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroCaptain_epic_2_atk_goal"
L1_1.atk_bullet = "animation_HeroCaptain_epic_2_atk_bullet"
L1_1.ult_goal = "HeroCaptain_sp1_goal"
L1_1.atk2_goal = "HeroCaptain_sp2_goal"
L1_1.atk2_bullet = "animation_HeroCaptain_sp2_bullet"
L1_1.atk3_goal = "HeroCaptain_sp3_goal"
L0_1.HeroCaptain_epic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroCaptain_epic_3_atk_goal"
L1_1.atk_bullet = "animation_HeroCaptain_epic_3_atk_bullet"
L1_1.ult_goal = "HeroCaptain_sp1_goal"
L1_1.atk2_goal = "HeroCaptain_sp2_goal"
L1_1.atk2_bullet = "animation_HeroCaptain_sp2_bullet"
L1_1.atk3_goal = "HeroCaptain_sp3_goal"
L0_1.HeroCaptain_epic_3 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCaptain_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroCaptain_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroCaptain_atk2
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroCaptain_atk3
  if L4_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L4_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2.impact_effect_name = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_bullet
    L9_2.tile_art = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
  if L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk2_goal
    L10_2 = L10_2[L11_2]
    L9_2.point_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk2_goal
    L9_2.point_effect_name = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk2_bullet
    L9_2.tile_art = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
  end
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk3_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk3_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
  if L3_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L3_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.ult_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.ult_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.def = L7_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.hurt
      L5_2(L6_2)
      L5_2 = A2_2.def
      L5_2 = L5_2.role
      L6_2 = Constants
      L6_2 = L6_2.unit_role
      L6_2 = L6_2.tank
      if L5_2 == L6_2 then
        L5_2 = A1_2.unit
        L6_2 = L5_2.direction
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
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.take_damage
      L7_2 = {}
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L7_2.amount = L8_2
      L8_2 = Constants
      L8_2 = L8_2.damage_type
      L8_2 = L8_2.holy
      L7_2.damage_type = L8_2
      L7_2.field = "mp"
      L8_2 = A1_2.unit
      L7_2.source = L8_2
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  if 0 < L3_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A1_2.reflection_damage
    L7_2 = {}
    L8_2 = A2_2.source
    L7_2.target = L8_2
    L7_2.dmg = L3_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.target
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 ~= A1_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = A1_2.skills
              L8_2 = L8_2.HeroCaptain_pasv
              L9_2 = L8_2.def
              L9_2 = L9_2.script_args
              L9_2 = L9_2[2]
              L11_2 = L8_2
              L10_2 = L8_2.check_level
              L12_2 = L7_2.target
              L13_2 = L9_2
              L10_2 = L10_2(L11_2, L12_2, L13_2)
              if L10_2 then
                L11_2 = L7_2.target
                L12_2 = L11_2
                L11_2 = L11_2.take_damage
                L13_2 = {}
                L14_2 = L7_2.dmg
                L15_2 = L8_2.def
                L15_2 = L15_2.script_args
                L15_2 = L15_2[1]
                L14_2 = L14_2 * L15_2
                L13_2.amount = L14_2
                L14_2 = Constants
                L14_2 = L14_2.damage_type
                L14_2 = L14_2.holy
                L13_2.damage_type = L14_2
                L13_2.field = "hp"
                L13_2.source = A1_2
                L11_2(L12_2, L13_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.def
  L5_2 = L4_2.aoe_origin
  L6_2 = A1_2.unit
  L6_2 = L6_2.direction
  L8_2 = A1_2
  L7_2 = A1_2.is_manual_aoe
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A1_2.manual_position
    A2_2 = L7_2 or A2_2
    if not L7_2 then
    end
  elseif L5_2 == "self" then
    L7_2 = A1_2.unit
    A2_2 = L7_2.position
  end
  if not A2_2 then
    L7_2 = A1_2.target
    if L7_2 then
      L7_2 = A1_2.target
      A2_2 = L7_2.position
    end
  end
  if not A2_2 then
    return
  end
  L7_2 = {}
  L8_2 = A2_2[1]
  L9_2 = L4_2.x_shift
  L9_2 = L9_2 * L6_2
  L8_2 = L8_2 + L9_2
  L9_2 = A2_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = A1_2.unit
  L9_2 = L9_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.foreach_alive_unit
  L12_2 = A1_2
  L11_2 = A1_2.affected_camp
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2)
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  for L12_2 in L9_2, L10_2, L11_2 do
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L8_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = A1_2.unit
    if L13_2 == L14_2 then
    else
      L14_2 = Engine
      L14_2 = L14_2.vec_sub
      L15_2 = L13_2.position
      L16_2 = L7_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L14_2[1]
      L15_2 = L15_2 * L6_2
      L14_2[1] = L15_2
      L15_2 = A1_2.test_point_in_shape
      L16_2 = L14_2
      L18_2 = A1_2
      L17_2 = A1_2.is_manual_aoe
      L17_2, L18_2 = L17_2(L18_2)
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      if L15_2 then
        L16_2 = A1_2
        L15_2 = A1_2.take_effect_on
        L17_2 = L13_2
        L18_2 = A3_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCaptain_pasv2
  if L4_2 and L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_at
    L9_2 = A2_2.position
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L9_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk2_bullet
  L4_2(L5_2, L6_2)
end

L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.reset
L13_1 = L1_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroCaptain_ult
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.ult_goal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroCaptain_atk
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.preload_resources
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.preload_resources = L12_1
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.atk_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroCaptain_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L11_1.preload_resources
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L11_1.preload_resources = L13_1
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.atk2_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroCaptain_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L0_1[L17_1]
  L17_1 = L17_1.atk3_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroCaptain_pasv
if L14_1 then
  L15_1 = hero
  L16_1 = {}
  L15_1.reflection_damage = L16_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.take_damage
  L18_1 = L4_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_damage = L16_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.do_delay_damage
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_delay_damage = L16_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroCaptain_pasv2
if L10_1 and L15_1 then
  L16_1 = override_method
  L17_1 = L10_1.take_effect_at
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L10_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L10_1.take_effect_on
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L10_1.take_effect_on = L16_1
end
