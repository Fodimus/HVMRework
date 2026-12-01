local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
      L5_2 = A2_2.remove_positive_buffs
      L5_2(L6_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
      L7_2 = L7_2.TitanHeadless_pasv1
      if L7_2 then
        L9_2 = L7_2
        L8_2 = L7_2.take_effect_on
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
      end
    end
    A1_2.need_pasv_buff = 0
  end
end

function L3_1(A0_2, A1_2)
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.TitanHeadless_pasv1
  if L4_2 then
    L5_2 = override_method
    L6_2 = L3_2.on_added
    L7_2 = L3_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_added = L5_2
  end
  return L3_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = false
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L4_2 = L4_2.rand
      L6_2 = L4_2
      L5_2 = L4_2.rand
      L5_2 = L5_2(L6_2)
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      if L5_2 < L6_2 then
        L6_2 = A2_2
        L5_2 = A2_2.add_buff
        L8_2 = A1_2
        L7_2 = A1_2.create_buff
        L9_2 = A2_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A1_2.unit
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A1_2.unit
  L7_2 = A1_2.unit
  L4_2(L5_2, L6_2, L7_2)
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
  L6_2 = L6_2.TitanHeadless_ult_support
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 and A2_2 ~= A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.def
      L4_2 = L4_2.unit_type
      L5_2 = Constants
      L5_2 = L5_2.unit_type
      L5_2 = L5_2.titan
      if L4_2 == L5_2 then
        L5_2 = A1_2
        L4_2 = A1_2.is_alive
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L5_2 = A1_2
          L4_2 = A1_2.take_heal
          L6_2 = A1_2.attribs
          L6_2 = L6_2.MP
          L7_2 = "mp"
          L8_2 = A1_2
          L4_2(L5_2, L6_2, L7_2, L8_2)
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.ult_support_setup
  if not L2_2 then
    L2_2 = A1_2.skills
    L2_2 = L2_2.TitanHeadless_ult
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanHeadless_ult_support
    if L2_2 and L3_2 then
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = L2_2.buff_def
      L6_2 = {}
      L7_2 = L3_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L6_2.time = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L2_2.buff_def = L4_2
    end
  end
end

L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanHeadless_ult
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.create_buff
  L13_1 = L4_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_buff = L11_1
end
L11_1 = titan
L11_1 = L11_1.support_skills
L11_1 = L11_1.TitanHeadless_atk_support
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
  L12_1 = override_method
  L13_1 = L11_1.try_apply_buff
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.try_apply_buff = L12_1
end
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanHeadless_ult_support
if L10_1 and L12_1 then
  L13_1 = titan
  L14_1 = override_method
  L15_1 = titan
  L15_1 = L15_1.reset
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.reset = L14_1
  L13_1 = titan
  L14_1 = override_method
  L15_1 = titan
  L15_1 = L15_1.handle_unit_die_event
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.handle_unit_die_event = L14_1
  L13_1 = override_method
  L14_1 = L10_1.power
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L10_1.power = L13_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanHeadless_pasv1
if L13_1 then
  L14_1 = titan
  L15_1 = override_method
  L16_1 = titan
  L16_1 = L16_1.do_delay_damage
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_delay_damage = L15_1
  L14_1 = titan
  L14_1.need_pasv_buff = 0
end
