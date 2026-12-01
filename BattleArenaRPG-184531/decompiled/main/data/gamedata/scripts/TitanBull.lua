local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_trigger_pasv
  if L3_2 then
    L3_2 = 1
    L4_2 = A1_2.need_trigger_pasv
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A1_2.skills
      L7_2 = L7_2.TitanBull_pasv1
      L9_2 = L7_2
      L8_2 = L7_2.select_target
      L8_2(L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_at
      L8_2(L9_2)
    end
    A1_2.need_trigger_pasv = 0
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_23
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_23::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.need_trigger_pasv
      L5_2 = L5_2 + 1
      A1_2.need_trigger_pasv = L5_2
    end
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.opp_camp
  L4_2 = -L4_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A0_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L2_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      break
    end
  end
  L3_2 = #L2_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = #L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L1_2 = L2_2[L4_2]
  end
  return L1_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.TitanBull_atk_support
  L5_2 = L2_1
  L6_2 = A1_2.unit
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = L4_2
    L6_2 = L4_2.take_effect_on
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
  L7_2 = A1_2
  L6_2 = A1_2.base_take_effect_on
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L6_2
  L9_2 = L7_2
  return L8_2, L9_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanBull_ult_support
  if L2_2 then
    L3_2 = A1_2.shield
    if 0 < L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.take_effect_on
      L5_2 = A1_2.unit
      L6_2 = A1_2.caster
      L3_2(L4_2, L5_2, L6_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

L7_1 = titan
L7_1 = L7_1.skills
L7_1 = L7_1.TitanBull_pasv1
if L7_1 then
  L8_1 = titan
  L8_1.need_trigger_pasv = 0
  L8_1 = titan
  L9_1 = override_method
  L10_1 = titan
  L10_1 = L10_1.add_buff
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.add_buff = L9_1
  L8_1 = titan
  L9_1 = override_method
  L10_1 = titan
  L10_1 = L10_1.do_delay_damage
  L11_1 = L0_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.do_delay_damage = L9_1
end
L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanBull_atk
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanBull_atk_support
if L9_1 then
  L10_1 = override_method
  L11_1 = L8_1.take_effect_on
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L8_1.take_effect_on = L10_1
end
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanBull_ult
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanBull_ult_support
if L11_1 then
  L12_1 = override_method
  L13_1 = L10_1.take_effect_on
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L10_1.take_effect_on = L12_1
  L12_1 = override_method
  L13_1 = L10_1.create_buff
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L10_1.create_buff = L12_1
end
