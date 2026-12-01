local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L7_2 = L7_2[L8_2]
      L8_2 = A2_2
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = A2_2
      L7_2 = A2_2.add_buff
      L9_2 = L6_2
      L10_2 = L5_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.timer
  if 0 < L2_2 then
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A1_2.caster
      L4_2 = L2_2
      L3_2 = L2_2.is_alive
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = L2_2.skills
        L3_2 = L3_2.TitanMurderbot_ult_support
        L4_2 = Buff
        L4_2 = L4_2.create
        L5_2 = Defs
        L5_2 = L5_2.buffs
        L5_2 = L5_2.by_id
        L6_2 = L3_2.def
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        L5_2 = L5_2[L6_2]
        L6_2 = L2_2
        L7_2 = L2_2
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        L6_2 = L2_2
        L5_2 = L2_2.add_buff
        L7_2 = L4_2
        L8_2 = L2_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.TitanMurderbot_ult_support
  L4_2 = A1_2.buff_def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = A1_2.buff_def
  L8_2 = L8_2.HEALTH_SUPPLY
  L9_2 = L3_2.def
  L9_2 = L9_2.base_value
  L8_2 = L8_2 + L9_2
  L7_2.HEALTH_SUPPLY = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed_damage
  L8_2 = L1_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed_damage = L6_2
  A1_2.buff_def = L4_2
  return L5_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L7_2 = L6_2.skills
    L7_2 = L7_2.TitanMurderbot_atk_support
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L10_2 = L7_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2[L10_2]
    L10_2 = A2_2
    L11_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = A2_2
    L9_2 = A2_2.add_buff
    L11_2 = L8_2
    L12_2 = L6_2
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L7_2
    L9_2 = L7_2.create_buff
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L6_2
    L10_2 = L6_2.add_buff
    L12_2 = L9_2
    L13_2 = L6_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_trigger_pasv
  if L3_2 then
    L3_2 = A1_2.need_trigger_pasv
    if 0 < L3_2 then
      L3_2 = 1
      L4_2 = A1_2.need_trigger_pasv
      L5_2 = 1
      for L6_2 = L3_2, L4_2, L5_2 do
        L7_2 = A1_2.skills
        L7_2 = L7_2.TitanMurderbot_pasv1
        L9_2 = L7_2
        L8_2 = L7_2.take_effect_on
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
      end
      A1_2.need_trigger_pasv = 0
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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

L6_1 = titan
L6_1 = L6_1.skills
L6_1 = L6_1.TitanMurderbot_ult
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L0_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
L7_1 = titan
L7_1 = L7_1.skills
L7_1 = L7_1.TitanMurderbot_pasv1
if L7_1 then
  L8_1 = titan
  L8_1.need_trigger_pasv = 0
  L8_1 = titan
  L9_1 = override_method
  L10_1 = titan
  L10_1 = L10_1.add_buff
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.add_buff = L9_1
  L8_1 = titan
  L9_1 = override_method
  L10_1 = titan
  L10_1 = L10_1.do_delay_damage
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.do_delay_damage = L9_1
end
L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanMurderbot_ult_support
if L8_1 then
  L9_1 = override_method
  L10_1 = L6_1.create_buff
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L6_1.create_buff = L9_1
end
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanMurderbot_atk
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanMurderbot_atk_support
if L10_1 then
  L11_1 = override_method
  L12_1 = L9_1.take_effect_on
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.take_effect_on = L11_1
end
