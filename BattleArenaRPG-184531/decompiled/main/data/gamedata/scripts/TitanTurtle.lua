local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 3001
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.attack_counter
  if 1 <= L4_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L7_2 = L4_2.opp_camp
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      if L8_2 == L4_2 then
      else
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_sq
        L10_2 = L8_2.position
        L11_2 = L4_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L9_2 = L9_2 ^ 0.5
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        if L9_2 < L10_2 then
          L10_2 = A1_2.affected_unit
          L10_2 = L10_2[L8_2]
          if not L10_2 then
            L10_2 = A1_2.unit
            L10_2 = L10_2.skills
            L10_2 = L10_2.TitanTurtle_ult
            L12_2 = L10_2
            L11_2 = L10_2.take_effect_on
            L13_2 = L8_2
            L14_2 = L4_2
            L11_2(L12_2, L13_2, L14_2)
            L11_2 = Buff
            L11_2 = L11_2.create
            L12_2 = Defs
            L12_2 = L12_2.buffs
            L12_2 = L12_2.by_id
            L13_2 = L10_2.def
            L13_2 = L13_2.script_args
            L13_2 = L13_2[2]
            L12_2 = L12_2[L13_2]
            L13_2 = L8_2
            L14_2 = L4_2
            L11_2 = L11_2(L12_2, L13_2, L14_2)
            L13_2 = L8_2
            L12_2 = L8_2.add_buff
            L14_2 = L11_2
            L15_2 = L4_2
            L12_2(L13_2, L14_2, L15_2)
            L12_2 = A1_2.affected_unit
            L12_2[L8_2] = L11_2
          end
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A2_2.def
  L3_2 = L3_2.no_retraction
  L3_2 = L3_2 == true
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if not L3_2 and not L4_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L2_1
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.check_add_buff
    L7_2 = A1_2.battle
    L7_2 = L7_2.rand
    L8_2 = L5_2
    L9_2 = A0_2.level
    L10_2 = A2_2
    L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    if L6_2 then
      L8_2 = L3_1.create
      L9_2 = L5_2
      L10_2 = A2_2
      L11_2 = A1_2
      L12_2 = 70
      L13_2 = A1_2
      L14_2 = A0_2.def
      L14_2 = L14_2.script_args
      L14_2 = L14_2[3]
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L9_2 = A0_2.target_list
      L9_2[A2_2] = L8_2
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_1
    L8_2 = A1_2
    L9_2 = L2_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.target_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = {}
  A1_2.target_list = L2_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = {}
  A1_2.affected_unit = L2_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.TitanTurtle_ult_support
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.take_effect_on
    L5_2 = A1_2.unit
    L6_2 = A1_2.unit
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.remove_buff_by_id
  L5_2 = L0_1
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = A2_2.field
  if L5_2 == "hp" then
    L6_2 = A1_2.skills
    L6_2 = L6_2.TitanTurtle_pasv1
    if L6_2 then
      L7_2 = L6_2.need_cast
      L7_2 = L7_2 + 1
      L6_2.need_cast = L7_2
    end
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanTurtle_pasv1
  if L3_2 then
    L4_2 = L3_2.need_cast
    if 0 < L4_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.is_finished
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.select_target
        L4_2(L5_2)
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L4_2(L5_2)
        L4_2 = L3_2.need_cast
        L4_2 = L4_2 - 1
        L3_2.need_cast = L4_2
      end
    end
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.enchanced
  L3_2 = L3_2 + 1
  A1_2.enchanced = L3_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.enchanced
    if L6_2 == 3 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.TitanTurtle_atk_support
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
      A1_2.enchanced = 1
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanTurtle_ult
if L13_1 then
  L14_1 = {}
  L13_1.target_list = L14_1
  L14_1 = {}
  L13_1.affected_unit = L14_1
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.update
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.update = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanTurtle_pasv1
if L14_1 then
  L14_1.triggers = 0
  L14_1.need_cast = 0
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.do_delay_damage
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_delay_damage = L16_1
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.take_damage
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_damage = L16_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanTurtle_atk
L16_1 = titan
L16_1 = L16_1.skills
L16_1 = L16_1.TitanTurtle_atk_support
if L16_1 and L15_1 then
  L15_1.enchanced = 1
  L17_1 = override_method
  L18_1 = L15_1.finish
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L15_1.take_effect_on
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_on = L17_1
end
