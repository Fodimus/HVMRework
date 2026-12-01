local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = Unit
  L5_2 = L4_2
  L4_2 = L4_2.get_position_near_target
  L6_2 = A2_2.position
  L7_2 = A2_2.direction
  L8_2 = 90
  L9_2 = 0
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.TitanTiger_sp1_holo
    L5_2.def = L6_2
    L5_2.origin = L4_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.battle
    L6_2 = L6_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = A1_2
  L5_2 = A1_2.base_take_effect_on
  L7_2 = A2_2
  L8_2 = A3_2
  return L5_2(L6_2, L7_2, L8_2)
end

function L1_1(A0_2, A1_2)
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

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invulnerable
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invulnerable = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invincible
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invincible = L4_2
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.TitanTiger_atk_support
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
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
  L6_2 = L6_2.TitanTiger_ult_support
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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A1_2.ult_support_triggered
    if not L4_2 then
      A1_2.need_pasv_cast = true
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.TitanTiger_ult
      if L3_2 then
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L6_2 = A1_2.position
        L7_2 = A1_2
        L4_2(L5_2, L6_2, L7_2)
      end
      A1_2.need_pasv_cast = nil
      A1_2.ult_support_triggered = true
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.pasv_timer
      L3_2 = L3_2 - A2_2
      A1_2.pasv_timer = L3_2
      L3_2 = A1_2.pasv_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.TitanTiger_pasv1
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
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanTiger_ult
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L12_1 = L12_1.TitanTiger_sp1_holo
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L0_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanTiger_ult_support
if L10_1 then
  L11_1 = titan
  L12_1 = override_method
  L13_1 = titan
  L13_1 = L13_1.do_die
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.do_die = L12_1
  L11_1 = titan
  L12_1 = override_method
  L13_1 = titan
  L13_1 = L13_1.do_delay_damage
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.do_delay_damage = L12_1
  L11_1 = override_method
  L12_1 = L9_1.power
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.power = L11_1
end
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanTiger_atk
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanTiger_atk_support
if L11_1 and L12_1 then
  L13_1 = override_method
  L14_1 = L11_1.take_effect_at
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L11_1.take_effect_at = L13_1
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
  L13_1 = override_method
  L14_1 = L12_1.gs_by_buff
  L15_1 = L1_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.gs_by_buff = L13_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanTiger_pasv1
if L13_1 then
  L14_1 = titan
  L15_1 = L13_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[1]
  L14_1.pasv_timer = L15_1
  L14_1 = titan
  L15_1 = override_method
  L16_1 = titan
  L16_1 = L16_1.update
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.update = L15_1
end
