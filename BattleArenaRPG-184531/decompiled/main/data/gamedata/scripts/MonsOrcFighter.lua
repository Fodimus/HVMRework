local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 15
L1_1 = 50

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1
  L2_2 = L2_2 < L3_2
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.config
  L3_2 = L3_2.is_summoned
  if L3_2 then
    L3_2 = A1_2.ready_to_start
    if not L3_2 then
      L3_2 = A1_2.birth_position
      if L3_2 then
        L3_2 = math
        L3_2 = L3_2.abs
        L4_2 = A1_2.position
        L4_2 = L4_2[1]
        L5_2 = A1_2.birth_position
        L5_2 = L5_2[1]
        L4_2 = L4_2 - L5_2
        L3_2 = L3_2(L4_2)
        L4_2 = L1_1
        if L3_2 > L4_2 then
          A1_2.ready_to_start = true
        end
      else
        L3_2 = {}
        L4_2 = A1_2.position
        L4_2 = L4_2[1]
        L5_2 = A1_2.position
        L5_2 = L5_2[2]
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        A1_2.birth_position = L3_2
        L3_2 = 1071
        L4_2 = Defs
        L4_2 = L4_2.buffs
        L4_2 = L4_2.by_id
        L4_2 = L4_2[L3_2]
        L6_2 = A1_2
        L5_2 = A1_2.add_buff
        L7_2 = L4_2
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
      L3_2 = A1_2.ready_to_start
      if not L3_2 then
        L3_2 = false
        L5_2 = A1_2
        L4_2 = A1_2.get_affected_camp
        L6_2 = A1_2.opp_camp
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = ipairs
        L6_2 = L4_2
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L10_2 = L2_1
          L11_2 = A1_2.position
          L12_2 = L9_2.position
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L3_2 = true
            break
          end
        end
        if L3_2 then
          L6_2 = A1_2
          L5_2 = A1_2.do_walk
          L7_2 = {}
          L8_2 = A1_2.direction
          L8_2 = L8_2 * 400
          L8_2 = 400 + L8_2
          L9_2 = A1_2.position
          L9_2 = L9_2[2]
          L7_2[1] = L8_2
          L7_2[2] = L9_2
          L5_2(L6_2, L7_2)
        else
          A1_2.ready_to_start = true
        end
        return
      end
      L3_2 = A1_2.ready_to_start
      if L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.remove_buff_by_id
        L5_2 = 1071
        L3_2(L4_2, L5_2)
      else
        return
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L4_1 = hero
L5_1 = override_method
L6_1 = hero
L6_1 = L6_1.process_ai
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.process_ai = L5_1
