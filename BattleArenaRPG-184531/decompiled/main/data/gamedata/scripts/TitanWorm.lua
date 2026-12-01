local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanWorm_ult_support
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.take_effect_on
      L5_2 = A1_2.unit
      L3_2(L4_2, L5_2)
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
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
      L7_2 = L7_2.TitanWorm_pasv1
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

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 0 then
    L4_2 = A1_2.dmg_count
    L4_2 = L4_2 - L3_2
    A1_2.dmg_count = L4_2
    L4_2 = A1_2.dmg_count
    L5_2 = A1_2.hp_trigger
    if L4_2 >= L5_2 then
      L4_2 = A1_2.dmg_count
      L5_2 = A1_2.hp_trigger
      L4_2 = L4_2 / L5_2
      L5_2 = math
      L5_2 = L5_2.floor
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      L6_2 = A1_2.dmg_count
      L7_2 = A1_2.hp_trigger
      L7_2 = L5_2 * L7_2
      L6_2 = L6_2 - L7_2
      A1_2.dmg_count = L6_2
      L6_2 = A1_2.need_trigger_pasv
      L6_2 = L6_2 + L5_2
      A1_2.need_trigger_pasv = L6_2
    end
  end
  return L3_2
end

L3_1 = titan
L3_1 = L3_1.skills
L3_1 = L3_1.TitanWorm_pasv1
if L3_1 then
  L4_1 = titan
  L5_1 = L3_1.def
  L5_1 = L5_1.script_args
  L5_1 = L5_1[1]
  L6_1 = titan
  L6_1 = L6_1.attribs
  L6_1 = L6_1.HP
  L5_1 = L5_1 * L6_1
  L4_1.hp_trigger = L5_1
  L4_1 = titan
  L4_1.dmg_count = 0
  L4_1 = titan
  L4_1.need_trigger_pasv = 0
  L4_1 = titan
  L5_1 = override_method
  L6_1 = titan
  L6_1 = L6_1.set_hp
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.set_hp = L5_1
  L4_1 = titan
  L5_1 = override_method
  L6_1 = titan
  L6_1 = L6_1.do_delay_damage
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.do_delay_damage = L5_1
end
L4_1 = titan
L4_1 = L4_1.skills
L4_1 = L4_1.TitanWorm_ult
L5_1 = titan
L5_1 = L5_1.skills
L5_1 = L5_1.TitanWorm_ult_support
if L4_1 and L5_1 then
  L6_1 = override_method
  L7_1 = L4_1.finish
  L8_1 = L0_1
  L6_1 = L6_1(L7_1, L8_1)
  L4_1.finish = L6_1
end
