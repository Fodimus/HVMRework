local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 30
L1_1 = 623
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.add_hide_hp
  L3_2(L4_2)
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 0
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.TitanBones_funnel
    L5_2.def = L6_2
    L6_2 = L2_2.position
    L5_2.origin = L6_2
    L6_2 = L2_2.direction
    L5_2.dir = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.funnel_effect = L3_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.remove_hide_hp
  L3_2(L4_2)
  L3_2 = L2_2.funnel_effect
  if L3_2 then
    L3_2 = L2_2.funnel_effect
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attack_counter
  if 3 <= L2_2 then
    L2_2 = A1_2.unit
    L4_2 = L2_2
    L3_2 = L2_2.get_affected_camp
    L5_2 = L2_2.opp_camp
    L6_2 = nil
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = nil
    L5_2 = {}
    L6_2 = {}
    L7_2 = {}
    L8_2 = ipairs
    L9_2 = L3_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.config
      L13_2 = L13_2.is_summoned
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L6_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      else
        L13_2 = L12_2.def
        L13_2 = L13_2.role
        L14_2 = Constants
        L14_2 = L14_2.unit_role
        L14_2 = L14_2.tank
        if L13_2 == L14_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L7_2
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L5_2
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    L8_2 = L2_2.battle
    L8_2 = L8_2.rand
    L9_2 = L7_2[1]
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.random_element
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      L4_2 = L9_2
    else
      L9_2 = L5_2[1]
      if L9_2 then
        L10_2 = L8_2
        L9_2 = L8_2.random_element
        L11_2 = L5_2
        L9_2 = L9_2(L10_2, L11_2)
        L4_2 = L9_2
      else
        L9_2 = L6_2[1]
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.random_element
          L11_2 = L6_2
          L9_2 = L9_2(L10_2, L11_2)
          L4_2 = L9_2
        end
      end
    end
    if L4_2 then
      L10_2 = L4_2
      L9_2 = L4_2.is_alive
      L9_2 = L9_2(L10_2)
      if L9_2 then
        goto lbl_82
      end
    end
    do return end
    ::lbl_82::
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L10_2 = L0_1
    L9_2 = L9_2[L10_2]
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = L9_2
    L12_2 = {}
    L13_2 = A1_2.def
    L13_2 = L13_2.script_args
    L13_2 = L13_2[1]
    L12_2.time = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = L4_2
    L14_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = override_method
    L13_2 = L11_2.on_added
    L14_2 = L3_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_added = L12_2
    L12_2 = override_method
    L13_2 = L11_2.on_removed
    L14_2 = L4_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_removed = L12_2
    L13_2 = L4_2
    L12_2 = L4_2.add_buff
    L14_2 = L11_2
    L15_2 = L2_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3.5
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A3_2 then
    A3_2 = A1_2.unit
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = L1_1
      L5_2 = L5_2[L6_2]
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L5_2
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.time = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L2_1.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = A3_2
      L11_2 = A2_2.direction
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 100
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = 10 * L4_2
  L5_2 = L5_2 - 1
  L5_2 = L5_2 * 0.04
  L4_2 = 1 + L5_2
  L5_2 = A1_2.level
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A3_2 then
    A3_2 = A1_2.unit
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.get_element_coeff
      L7_2 = A3_2
      L8_2 = A2_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L9_2 = L9_2 * L5_2
      L8_2.amount = L9_2
      L8_2.ult = false
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "hp"
      L8_2.source = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 and 0 < L6_2 then
        L8_2 = A3_2
        L7_2 = A3_2.take_heal
        L9_2 = L6_2
        L10_2 = "hp"
        L11_2 = A3_2
        L7_2(L8_2, L9_2, L10_2, L11_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 30
  L5_2 = L3_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A2_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.add_invulnerable_popup
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  if not A3_2 then
    A3_2 = A1_2.unit
  end
  L5_2 = A1_2
  L4_2 = A1_2.get_element_coeff
  L6_2 = A3_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A2_2
  L5_2 = A2_2.take_damage
  L7_2 = {}
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L8_2 = L8_2 * L4_2
  L7_2.amount = L8_2
  L7_2.ult = false
  L8_2 = A1_2.def
  L8_2 = L8_2.damage_type
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 and 0 < L5_2 then
    L7_2 = A3_2
    L6_2 = A3_2.take_heal
    L8_2 = L5_2
    L9_2 = "hp"
    L10_2 = A3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  L7_2 = A2_2
  L6_2 = A2_2.take_damage
  L8_2 = {}
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L9_2 = L9_2 * L4_2
  L8_2.amount = L9_2
  L8_2.ult = false
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "mp"
  L8_2.source = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 and 0 < L6_2 then
    L8_2 = A3_2
    L7_2 = A3_2.take_heal
    L9_2 = L6_2
    L10_2 = "mp"
    L11_2 = A3_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 30
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = 15
  L7_2 = L3_2 * L4_2
  L7_2 = L2_2 + L7_2
  L8_2 = L6_2 * L6_2
  L2_2 = L7_2 + L8_2
  return L2_2
end

L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanBones_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.do_attack
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_attack = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_events_multiplier
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_events_multiplier = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.TitanBones_funnel
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L0_1
  L14_1(L15_1, L16_1)
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanBones_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L1_1
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.gs_by_buff
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.gs_by_buff = L15_1
end
L15_1 = titan
L15_1 = L15_1.support_skills
L15_1 = L15_1.TitanBones_atk_support
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L16_1 = override_method
  L17_1 = L15_1.gs_by_damage_type
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.gs_by_damage_type = L16_1
end
L16_1 = titan
L16_1 = L16_1.support_skills
L16_1 = L16_1.TitanBones_ult_support
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.gs_by_damage_type
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.gs_by_damage_type = L17_1
end
