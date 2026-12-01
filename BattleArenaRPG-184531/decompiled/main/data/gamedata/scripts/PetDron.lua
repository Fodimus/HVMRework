local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.effects_list
  if not L2_2 then
    L2_2 = A1_2.unit
    A1_2.projectile_counter = 0
    L4_2 = L2_2
    L3_2 = L2_2.get_affected_camp
    L6_2 = A1_2
    L5_2 = A1_2.affected_camp
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A1_2.effects_list = L3_2
    L3_2 = A1_2.unit
    L3_2 = L3_2.position
    L4_2 = table
    L4_2 = L4_2.sort
    L5_2 = A1_2.effects_list
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = Engine
      L2_3 = L2_3.calc_distance_linear
      L3_3 = A0_3.position
      L4_3 = L3_2
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = Engine
      L3_3 = L3_3.calc_distance_linear
      L4_3 = A1_3.position
      L5_3 = L3_2
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = L2_3 > L3_3
      return L4_3
    end
    
    L4_2(L5_2, L6_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A0_2 then
    L3_2 = A2_2.unit
    L4_2 = A1_2
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    L6_2 = L4_2
    L5_2 = L4_2.enable_track
    L7_2 = A0_2
    L5_2(L6_2, L7_2)
    L5_2 = L3_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.add_projectile
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.projectile_counter
    L3_2 = A1_2.effects_list
    L3_2 = #L3_2
    if L2_2 < L3_2 then
      L2_2 = A1_2.projectile_counter
      L2_2 = L2_2 + 1
      A1_2.projectile_counter = L2_2
      L2_2 = L1_1
      L3_2 = A1_2.effects_list
      L3_2 = L3_2[1]
      L4_2 = A0_2
      L5_2 = A1_2
      L2_2(L3_2, L4_2, L5_2)
    end
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A1_2.projectile_counter
      L3_2 = A1_2.effects_list
      L3_2 = #L3_2
      if L2_2 < L3_2 then
        L2_2 = A1_2.projectile_counter
        L2_2 = L2_2 + 1
        A1_2.projectile_counter = L2_2
        L2_2 = L1_1
        L3_2 = A1_2.effects_list
        L3_2 = L3_2[2]
        L4_2 = A0_2
        L5_2 = A1_2
        L2_2(L3_2, L4_2, L5_2)
      end
      L2_2 = A1_2.projectile_counter
      L3_2 = A1_2.effects_list
      L3_2 = #L3_2
      if L2_2 < L3_2 then
        L2_2 = A1_2.projectile_counter
        L2_2 = L2_2 + 1
        A1_2.projectile_counter = L2_2
        L2_2 = L1_1
        L3_2 = A1_2.effects_list
        L3_2 = L3_2[3]
        L4_2 = A0_2
        L5_2 = A1_2
        L2_2(L3_2, L4_2, L5_2)
      end
    else
      L2_2 = A1_2.projectile_counter
      L2_2 = L2_2 + 1
      L3_2 = A1_2.effects_list
      L3_2 = #L3_2
      L4_2 = 1
      for L5_2 = L2_2, L3_2, L4_2 do
        L6_2 = A1_2.effects_list
        L6_2 = L6_2[L5_2]
        L7_2 = L1_1
        L8_2 = L6_2
        L9_2 = A0_2
        L10_2 = A1_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.effects_list = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetDron_atk
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.do_attack
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.do_attack = L5_1
  L5_1 = override_method
  L6_1 = L4_1.create_projectile
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.create_projectile = L5_1
  L5_1 = override_method
  L6_1 = L4_1.finish
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.finish = L5_1
end
