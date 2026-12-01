local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L4_2 = L3_2.delegate
    if L4_2 then
      L4_2 = {}
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L5_2 = L5_2.HeroPatriot_sp1_goal
      L4_2.def = L5_2
      L5_2 = {}
      L6_2 = L3_2.stage_rect
      L6_2 = L6_2.maxX
      L6_2 = L6_2 * 0.5
      L6_2 = L6_2 + 150
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.origin = L5_2
      L5_2 = {}
      L6_2 = 1
      L7_2 = 1
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.scale = L5_2
      L4_2.z = -1
      L5_2 = L3_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.add_effect
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
    return
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroPatriot_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L7_2 = L7_2(L8_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A3_2.def
  L7_2 = L7_2.role
  L8_2 = Constants
  L8_2 = L8_2.unit_role
  L8_2 = L8_2.doctor
  if L7_2 == L8_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 * L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A2_2.def
      L6_2 = L6_2.role
      L7_2 = Constants
      L7_2 = L7_2.unit_role
      L7_2 = L7_2.doctor
      if L6_2 == L7_2 then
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
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = A1_2.buff_def
  L5_2 = {}
  L6_2 = A2_2.attribs
  L6_2 = L6_2.INTELLIGENCE
  L6_2 = -L6_2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2 = L6_2 * L7_2
  L5_2.INTELLIGENCE = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A2_2
  L7_2 = A1_2.unit
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroPatriot_pasv
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPatriot_atk
  if L3_2 and L2_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L6_2.aoe_origin = "target"
    L6_2.aoe_form = "circle"
    L7_2 = L2_2.def
    L7_2 = L7_2.aoe_radius
    L6_2.aoe_radius = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
    L5_2 = L3_2
    L4_2 = L3_2.set_aoe_shape_function
    L4_2(L5_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroPatriot_pasv
  if L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.hero_patriot_pasv2_counted
  if L2_2 then
    A1_2.hero_patriot_pasv2_counted = nil
    L2_2 = A1_2.caster
    L2_2 = L2_2.skills
    L2_2 = L2_2.HeroPatriot_pasv2
    L3_2 = L2_2.affected_debuff_list
    L4_2 = A1_2.unit
    L5_2 = L2_2.affected_debuff_list
    L6_2 = A1_2.unit
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2 - 1
    L3_2[L4_2] = L5_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroPatriot_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.affected_debuff_list
  L6_2 = A1_2.unit
  L7_2 = L4_2 + 1
  L5_2[L6_2] = L7_2
  A1_2.hero_patriot_pasv2_counted = true
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroPatriot_pasv2
      if L6_2 then
        L7_2 = L6_2.affected_debuff_list
        L7_2 = L7_2[A2_2]
        if not L7_2 then
          L7_2 = 0
        end
        L8_2 = A2_2.def
        L8_2 = L8_2.role
        L9_2 = Constants
        L9_2 = L9_2.unit_role
        L9_2 = L9_2.doctor
        if L8_2 == L9_2 then
          L8_2 = L6_2.def
          L8_2 = L8_2.script_args
          L8_2 = L8_2[1]
          if L8_2 then
            goto lbl_35
          end
        end
        L8_2 = 1
        ::lbl_35::
        if L7_2 < L8_2 then
          L10_2 = L6_2
          L9_2 = L6_2.create_buff
          L11_2 = A2_2
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = override_method
          L11_2 = L9_2.on_removed
          L12_2 = L6_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_removed = L10_2
          L10_2 = override_method
          L11_2 = L9_2.on_added
          L12_2 = L7_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_added = L10_2
          L11_2 = A2_2
          L10_2 = A2_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2.unit
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroPatriot_ult
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.HeroPatriot_sp1_goal
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.power
  L12_1 = L1_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.power = L10_1
  L10_1 = override_method
  L11_1 = L9_1.on_attack_frame
  L12_1 = L0_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.on_attack_frame = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroPatriot_atk2
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroPatriot_atk3
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroPatriot_atk
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroPatriot_pasv
if L12_1 and L13_1 then
  L14_1 = hero
  L15_1 = override_method
  L16_1 = hero
  L16_1 = L16_1.reset
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.reset = L15_1
  L14_1 = override_method
  L15_1 = L12_1.take_effect_on
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L12_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroPatriot_pasv2
if L14_1 and L9_1 then
  L15_1 = {}
  L14_1.affected_debuff_list = L15_1
  L15_1 = override_method
  L16_1 = L9_1.take_effect_on
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L9_1.take_effect_on = L15_1
end
