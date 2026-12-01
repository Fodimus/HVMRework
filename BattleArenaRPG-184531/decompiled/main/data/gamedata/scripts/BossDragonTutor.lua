local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = A1_2.target
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.enable_track
      L5_2 = A1_2.target
      L3_2(L4_2, L5_2)
      L3_2 = A1_2.target
      L2_2.my_target = L3_2
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.select_target
  L5_2 = nil
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.direction
  L5_2 = L3_2.position
  L6_2 = L2_2.position
  L6_2 = L6_2[1]
  L7_2 = 93.2715 * L4_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_projectile
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  return L2_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.direction
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.position
  L4_2[2] = -120
  L4_2 = A1_2.target
  if L4_2 then
    L4_2 = A1_2.target
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.enable_track
      L6_2 = A1_2.target
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.target
      L3_2.my_target = L4_2
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.select_target
  L6_2 = nil
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.position
  L6_2 = L3_2.position
  L6_2 = L6_2[1]
  L7_2 = 53 * L2_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L5_2 = L4_2.position
  L5_2[2] = -120
  L5_2 = A1_2.target
  if L5_2 then
    L5_2 = A1_2.target
    L6_2 = L5_2
    L5_2 = L5_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.enable_track
      L7_2 = A1_2.target
      L5_2(L6_2, L7_2)
      L5_2 = A1_2.target
      L4_2.my_target = L5_2
    end
  end
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_projectile
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 134 then
      A1_2.stable = true
    else
      A1_2.stable = false
    end
  end
  L3_2 = A1_2.stable
  if not L3_2 then
    L3_2 = 134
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
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L3_1 = hero
L4_1 = override_method
L5_1 = hero
L5_1 = L5_1.update
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = hero
L3_1 = L3_1.skills
L3_1 = L3_1.BossDragonGuard_atk4
if L3_1 then
  L4_1 = override_method
  L5_1 = L3_1.create_projectile
  L6_1 = L1_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.create_projectile = L4_1
end
L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.BossDragonGuard_ult
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.create_projectile
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.create_projectile = L5_1
end
