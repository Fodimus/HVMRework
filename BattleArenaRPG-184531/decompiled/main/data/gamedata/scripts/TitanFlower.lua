local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv1_cast
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanFlower_pasv1
    if L3_2 then
      L4_2 = 1
      L5_2 = A1_2.need_pasv1_cast
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L9_2 = L3_2
        L8_2 = L3_2.do_attack
        L8_2(L9_2)
      end
    end
    A1_2.need_pasv1_cast = nil
  end
  L3_2 = A1_2.need_ult_support_cast
  if L3_2 then
    L3_2 = A1_2.need_ult_support_cast
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = A1_2.support_skills
        L3_2 = L3_2.TitanFlower_ult_support
        if L3_2 then
          L4_2 = ipairs
          L5_2 = A1_2.need_ult_support_cast
          if not L5_2 then
            L5_2 = {}
          end
          L4_2, L5_2, L6_2 = L4_2(L5_2)
          for L7_2, L8_2 in L4_2, L5_2, L6_2 do
            L9_2 = A1_2.battle
            L10_2 = L9_2
            L9_2 = L9_2.foreach_alive_unit
            L12_2 = L3_2
            L11_2 = L3_2.affected_camp
            L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2)
            L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
            for L12_2 in L9_2, L10_2, L11_2 do
              L13_2 = Engine
              L13_2 = L13_2.calc_distance_sq
              L14_2 = L12_2.position
              L15_2 = L8_2.position
              L13_2 = L13_2(L14_2, L15_2)
              L13_2 = L13_2 ^ 0.5
              L14_2 = L3_2.def
              L14_2 = L14_2.script_args
              L14_2 = L14_2[2]
              if L13_2 < L14_2 then
                L14_2 = Buff
                L14_2 = L14_2.create
                L15_2 = Defs
                L15_2 = L15_2.buffs
                L15_2 = L15_2.by_id
                L16_2 = L3_2.def
                L16_2 = L16_2.script_args
                L16_2 = L16_2[1]
                L15_2 = L15_2[L16_2]
                L16_2 = L12_2
                L17_2 = A1_2
                L14_2 = L14_2(L15_2, L16_2, L17_2)
                L16_2 = L12_2
                L15_2 = L12_2.add_buff
                L17_2 = L14_2
                L18_2 = A1_2
                L15_2(L16_2, L17_2, L18_2)
              end
            end
          end
        end
        L4_2 = {}
        A1_2.need_ult_support_cast = L4_2
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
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
          L4_2 = A1_2.need_pasv1_cast
          if not L4_2 then
            L4_2 = 0
          end
          L4_2 = L4_2 + 1
          A1_2.need_pasv1_cast = L4_2
        end
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.support_skills
  L6_2 = L6_2.TitanFlower_atk_support
  L8_2 = L6_2
  L7_2 = L6_2.power
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2 + L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.support_skills
  L2_2 = L2_2.TitanFlower_ult_support
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A1_2.caster
      L4_2 = L4_2.need_ult_support_cast
      L5_2 = A1_2.unit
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

L5_1 = titan
L5_1 = L5_1.skills
L5_1 = L5_1.TitanFlower_pasv1
if L5_1 then
  L6_1 = titan
  L7_1 = override_method
  L8_1 = titan
  L8_1 = L8_1.handle_unit_die_event
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.handle_unit_die_event = L7_1
end
L6_1 = titan
L6_1 = L6_1.skills
L6_1 = L6_1.TitanFlower_atk
L7_1 = titan
L7_1 = L7_1.support_skills
L7_1 = L7_1.TitanFlower_atk_support
if L6_1 and L7_1 then
  L8_1 = override_method
  L9_1 = L6_1.power
  L10_1 = L2_1
  L8_1 = L8_1(L9_1, L10_1)
  L6_1.power = L8_1
end
L8_1 = titan
L8_1 = L8_1.support_skills
L8_1 = L8_1.TitanFlower_ult_support
if L8_1 then
  L9_1 = titan
  L10_1 = {}
  L9_1.need_ult_support_cast = L10_1
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
if L8_1 or L5_1 then
  L9_1 = titan
  L10_1 = override_method
  L11_1 = titan
  L11_1 = L11_1.do_delay_damage
  L12_1 = L0_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_delay_damage = L10_1
end
