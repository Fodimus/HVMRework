local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = {}
L1_1 = {}
L1_1.sp2_goal = "HeroCyberSpy_sp2_goal"
L1_1.sp3_goal = "HeroCyberSpy_sp2_goal"
L1_1.sp3_bullet = "animation_HeroCyberSpy_sp3_bullet"
L0_1.HeroCyberSpy = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroCyberSpy_sp2_goal"
L1_1.sp3_goal = "HeroCyberSpy_epic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroCyberSpy_epic_1_sp3_bullet"
L0_1.HeroCyberSpy_epic_1 = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroCyberSpy_sp2_goal"
L1_1.sp3_goal = "HeroCyberSpy_epic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroCyberSpy_epic_1_sp3_bullet"
L0_1.HeroCyberSpy_epic_2 = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroCyberSpy_sp2_goal"
L1_1.sp3_goal = "HeroCyberSpy_epic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroCyberSpy_epic_1_sp3_bullet"
L0_1.HeroCyberSpy_epic_3 = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroCyberSpy_epic_4_sp2_goal"
L1_1.sp3_goal = "HeroCyberSpy_epic_4_sp3_goal"
L1_1.sp3_bullet = "animation_HeroCyberSpy_epic_4_sp3_bullet"
L0_1.HeroCyberSpy_epic_4 = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroCyberSpy_sp2_goal"
L1_1.sp3_goal = "HeroCyberSpy_epic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroCyberSpy_epic_1_sp3_bullet"
L0_1.HeroCyberSpy_epic_5 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCyberSpy_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroCyberSpy_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_positive_buff
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.amount = L9_2
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "mp"
      L9_2 = A1_2.unit
      L8_2.source = L9_2
      L6_2(L7_2, L8_2)
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroCyberSpy_pasv2
      if L6_2 then
        L7_2 = L2_1
        L8_2 = A2_2
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.create_buff
          L9_2 = A2_2
          L7_2 = L7_2(L8_2, L9_2)
          L9_2 = A2_2
          L8_2 = A2_2.add_buff
          L10_2 = L7_2
          L11_2 = A1_2.unit
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCyberSpy_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.base_value
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = A1_2.target
  if A3_2 == L7_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[3]
    L4_2 = L4_2 * L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2[L6_2]
  L7_2 = L4_2
  L6_2 = L4_2.add_buff
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 and L6_2 and 0 < L6_2 then
    L7_2 = L4_2.skills
    L7_2 = L7_2.HeroCyberSpy_pasv
    if L7_2 then
      L9_2 = A2_2
      L8_2 = A2_2.take_damage
      L10_2 = {}
      L11_2 = A2_2.mp
      L10_2.amount = L11_2
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.holy
      L10_2.damage_type = L11_2
      L10_2.field = "mp"
      L10_2.source = L4_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 and 0 < L8_2 then
        L10_2 = L4_2
        L9_2 = L4_2.take_heal
        L11_2 = L8_2
        L12_2 = "mp"
        L13_2 = L4_2
        L9_2(L10_2, L11_2, L12_2, L13_2)
      end
    end
    if A2_2 then
      L9_2 = A2_2
      L8_2 = A2_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = A2_2
        L8_2 = A2_2.remove_positive_buffs
        L8_2(L9_2)
      end
    end
  end
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.select_target
  L4_2 = nil
  L2_2 = L2_2(L3_2, L4_2)
  A1_2.target = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCyberSpy_pasv
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.base_value
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp3_bullet
  L4_2(L5_2, L6_2)
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroCyberSpy_ult
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
  L12_1 = override_method
  L13_1 = L11_1.power
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.power = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroCyberSpy_atk2
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = L12_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[1]
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.sp2_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
  L13_1 = override_method
  L14_1 = L12_1.start
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.start = L13_1
  L13_1 = override_method
  L14_1 = L12_1.finish
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.finish = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroCyberSpy_atk3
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
  L17_1 = L17_1.sp3_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.preload_resources
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.preload_resources = L14_1
  L14_1 = override_method
  L15_1 = L13_1.create_projectile
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_projectile = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroCyberSpy_pasv
if L14_1 then
  L15_1 = override_method
  L16_1 = L12_1.power
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L12_1.power = L15_1
end
