local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1

function L0_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanDemon_atk
  L2_2.improved = true
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanDemon_atk
  L2_2.improved = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invulnerable
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invulnerable = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invincible
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invincible = L4_2
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.improved
  if L6_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanDemon_ult
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_pasv_buff
  L3_2 = L3_2 + 1
  L2_2.need_pasv_buff = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_buff
  if 0 < L3_2 then
    L3_2 = 1
    L4_2 = A1_2.need_pasv_buff
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A1_2.skills
      L7_2 = L7_2.TitanDemon_pasv1
      L9_2 = L7_2
      L8_2 = L7_2.create_buff
      L10_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = override_method
      L10_2 = L8_2.on_removed
      L11_2 = L5_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_removed = L9_2
      L9_2 = override_method
      L10_2 = L8_2.is_conflict_invulnerable
      L11_2 = L0_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.is_conflict_invulnerable = L9_2
      L9_2 = override_method
      L10_2 = L8_2.is_conflict_invincible
      L11_2 = L0_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.is_conflict_invincible = L9_2
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
    end
    A1_2.need_pasv_buff = 0
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.def
    L4_2 = L4_2.unit_type
    L5_2 = Constants
    L5_2 = L5_2.unit_type
    L5_2 = L5_2.titan
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.need_pasv_buff
        L4_2 = L4_2 + 1
        A1_2.need_pasv_buff = L4_2
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.TitanDemon_ult_support
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_at
    L8_2 = L4_2.position
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.TitanDemon_atk_support
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanDemon_ult
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanDemon_atk
if L11_1 then
  L13_1 = override_method
  L14_1 = L11_1.create_buff
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L11_1.create_buff = L13_1
  L13_1 = override_method
  L14_1 = L12_1.power
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.power = L13_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanDemon_pasv1
if L13_1 then
  L14_1 = titan
  L15_1 = override_method
  L16_1 = titan
  L16_1 = L16_1.handle_unit_die_event
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.handle_unit_die_event = L15_1
  L14_1 = titan
  L15_1 = override_method
  L16_1 = titan
  L16_1 = L16_1.do_delay_damage
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_delay_damage = L15_1
  L14_1 = titan
  L14_1.need_pasv_buff = 0
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanDemon_ult_support
if L11_1 and L14_1 then
  L15_1 = override_method
  L16_1 = L11_1.take_effect_on
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L11_1.take_effect_on = L15_1
  L15_1 = override_method
  L16_1 = L11_1.take_effect_at
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L11_1.take_effect_at = L15_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanDemon_atk_support
if L12_1 and L15_1 then
  L17_1 = L12_1
  L16_1 = L12_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.heal_plus
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L12_1.take_effect_on
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.take_effect_on = L16_1
  L16_1 = override_method
  L17_1 = L12_1.take_effect_at
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.take_effect_at = L16_1
end
