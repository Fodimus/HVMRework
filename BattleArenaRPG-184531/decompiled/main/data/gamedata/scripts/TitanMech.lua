local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L3_2 = A1_2.pasv_timer
    L3_2 = L3_2 - A2_2
    A1_2.pasv_timer = L3_2
    L3_2 = A1_2.pasv_timer
    if L3_2 <= 0 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.TitanMech_pasv1
      if L3_2 then
        L4_2 = A1_2.pasv_timer
        L5_2 = L3_2.def
        L5_2 = L5_2.script_args
        L5_2 = L5_2[1]
        L4_2 = L4_2 + L5_2
        A1_2.pasv_timer = L4_2
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_on
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.support_skills
    L6_2 = L6_2.TitanMech_atk_support
    if L6_2 then
      L7_2 = A1_2.unit
      L7_2 = L7_2.battle
      L7_2 = L7_2.rand
      L9_2 = L7_2
      L8_2 = L7_2.rand
      L8_2 = L8_2(L9_2)
      L9_2 = L6_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      if L8_2 < L9_2 then
        L10_2 = L6_2
        L9_2 = L6_2.take_effect_on
        L11_2 = A2_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_buff
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.need_buff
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
              L8_2 = L7_2.skill
              L9_2 = L8_2
              L8_2 = L8_2.create_buff
              L10_2 = L7_2.target
              L8_2 = L8_2(L9_2, L10_2)
              L9_2 = L7_2.target
              L10_2 = L9_2
              L9_2 = L9_2.add_buff
              L11_2 = L8_2
              L12_2 = A1_2
              L9_2(L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.need_buff = L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanMech_ult_support
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A1_2.caster
      L4_2 = L4_2.need_buff
      L5_2 = {}
      L6_2 = A1_2.unit
      L5_2.target = L6_2
      L5_2.skill = L2_2
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L3_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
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
  L6_2 = L6_2.TitanMech_ult_support
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L6_1 = titan
L6_1 = L6_1.skills
L6_1 = L6_1.TitanMech_pasv1
if L6_1 then
  L7_1 = titan
  L8_1 = L6_1.def
  L8_1 = L8_1.script_args
  L8_1 = L8_1[1]
  L7_1.pasv_timer = L8_1
  L7_1 = titan
  L8_1 = override_method
  L9_1 = titan
  L9_1 = L9_1.update
  L10_1 = L0_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.update = L8_1
end
L7_1 = titan
L7_1 = L7_1.skills
L7_1 = L7_1.TitanMech_atk
L8_1 = titan
L8_1 = L8_1.support_skills
L8_1 = L8_1.TitanMech_atk_support
if L8_1 then
  L9_1 = override_method
  L10_1 = L7_1.take_effect_on
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L7_1.take_effect_on = L9_1
end
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanMech_ult
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanMech_ult_support
if L9_1 and L10_1 then
  L11_1 = titan
  L12_1 = {}
  L11_1.need_buff = L12_1
  L11_1 = titan
  L12_1 = override_method
  L13_1 = titan
  L13_1 = L13_1.do_delay_damage
  L14_1 = L2_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.do_delay_damage = L12_1
  L11_1 = override_method
  L12_1 = L9_1.power
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.power = L11_1
  L11_1 = override_method
  L12_1 = L9_1.create_buff
  L13_1 = L4_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.create_buff = L11_1
end
