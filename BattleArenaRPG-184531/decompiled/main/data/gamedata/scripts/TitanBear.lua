local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
  L3_2 = nil
  return L3_2
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanBear_atk_support
    L7_2 = L6_2.affect_times
    L8_2 = L6_2.affect_times
    L8_2 = L8_2[A2_2]
    if not L8_2 then
      L8_2 = 0
    end
    L8_2 = L8_2 + 1
    L7_2[A2_2] = L8_2
    L7_2 = L6_2.affect_times
    L7_2 = L7_2[A2_2]
    L8_2 = L6_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    if L7_2 >= L8_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L7_2(L8_2, L9_2)
      L8_2 = A2_2
      L7_2 = A2_2.take_damage
      L9_2 = {}
      L10_2 = A2_2.mp
      L9_2.amount = L10_2
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.holy
      L9_2.damage_type = L10_2
      L9_2.field = "mp"
      L10_2 = A1_2.unit
      L9_2.source = L10_2
      L7_2(L8_2, L9_2)
      L7_2 = L6_2.affect_times
      L7_2[A2_2] = nil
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
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2.skills
      L6_2 = L6_2.TitanBear_ult_support
      if L6_2 then
        L7_2 = Buff
        L7_2 = L7_2.create
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L9_2 = A1_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[1]
        L8_2 = L8_2[L9_2]
        L9_2 = A2_2
        L10_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L9_2 = A2_2
        L8_2 = A2_2.add_buff
        L10_2 = L7_2
        L11_2 = L5_2
        L8_2(L9_2, L10_2, L11_2)
      else
        L7_2 = Engine
        L7_2 = L7_2.calc_distance_sq
        L8_2 = A2_2.position
        L9_2 = L5_2.position
        L7_2 = L7_2(L8_2, L9_2)
        L7_2 = L7_2 ^ 0.5
        L8_2 = A1_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[2]
        if L7_2 < L8_2 then
          L8_2 = Buff
          L8_2 = L8_2.create
          L9_2 = Defs
          L9_2 = L9_2.buffs
          L9_2 = L9_2.by_id
          L10_2 = A1_2.def
          L10_2 = L10_2.script_args
          L10_2 = L10_2[1]
          L9_2 = L9_2[L10_2]
          L10_2 = A2_2
          L11_2 = L5_2
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L10_2 = A2_2
          L9_2 = A2_2.add_buff
          L11_2 = L8_2
          L12_2 = L5_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanBear_ult_support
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanBear_pasv1
  if L3_2 then
    L4_2 = L3_2.need_trigger_pasv
    if L4_2 then
      L4_2 = L3_2.need_trigger_pasv
      if 0 < L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.is_alive
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = 1
          L5_2 = L3_2.need_trigger_pasv
          L6_2 = 1
          for L7_2 = L4_2, L5_2, L6_2 do
            L9_2 = L3_2
            L8_2 = L3_2.take_effect_on
            L10_2 = A1_2
            L8_2(L9_2, L10_2)
          end
          L3_2.need_trigger_pasv = 0
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.self_camp
  if L3_2 == L4_2 and A2_2 ~= A1_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanBear_pasv1
    if L3_2 then
      L4_2 = L3_2.need_trigger_pasv
      L4_2 = L4_2 + 1
      L3_2.need_trigger_pasv = L4_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanBear_pasv2
  if L2_2 then
    L3_2 = {}
    L4_2 = A1_2.battle
    L4_2 = L4_2.stage_rect
    L4_2 = L4_2.maxX
    L4_2 = L4_2 * 0.5
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L5_2 = L2_2
    L4_2 = L2_2.take_effect_at
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.affected_unit
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L4_2 = L4_2 * 0.01
    L6_2 = A2_2
    L5_2 = A2_2.add_max_hp_change
    L7_2 = -L4_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A1_2.affected_unit
    L5_2[A2_2] = true
  end
end

L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanBear_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanBear_ult_support
if L8_1 and L9_1 then
  L10_1 = override_method
  L11_1 = L8_1.power
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L8_1.power = L10_1
end
L10_1 = titan
L10_1 = L10_1.skills
L10_1 = L10_1.TitanBear_atk
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.create_projectile
  L13_1 = L0_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_projectile = L11_1
end
L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanBear_atk_support
if L11_1 then
  L12_1 = {}
  L11_1.affect_times = L12_1
  L12_1 = override_method
  L13_1 = L10_1.take_effect_on
  L14_1 = L1_1
  L12_1 = L12_1(L13_1, L14_1)
  L10_1.take_effect_on = L12_1
end
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanBear_pasv1
if L12_1 then
  L12_1.need_trigger_pasv = 0
  L13_1 = titan
  L14_1 = override_method
  L15_1 = titan
  L15_1 = L15_1.handle_unit_ult_casting_event
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.handle_unit_ult_casting_event = L14_1
  L13_1 = titan
  L14_1 = override_method
  L15_1 = titan
  L15_1 = L15_1.do_delay_damage
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_delay_damage = L14_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanBear_pasv2
if L13_1 then
  L14_1 = {}
  L13_1.affected_unit = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = titan
  L15_1 = override_method
  L16_1 = titan
  L16_1 = L16_1.reset
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.reset = L15_1
end
