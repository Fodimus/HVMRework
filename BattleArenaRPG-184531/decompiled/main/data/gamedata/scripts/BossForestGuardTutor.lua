local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2.def
  L4_2 = L4_2.tags
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == "fly" then
      L1_2 = true
    end
  end
  return L1_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A2_2.buff_effects
  L4_2 = L4_2.frozen
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.skills
    L4_2 = L4_2.BossForestGuard_ice
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = A2_2.position
    L5_2(L6_2, L7_2)
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  else
    L4_2 = L0_1
    L5_2 = A2_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.remove_all_buffs
      L4_2(L5_2)
      L4_2 = 66
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L5_2
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L3_2 = L6_2
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    else
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      L3_2 = L4_2
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.uncontroll
  if not L3_2 then
    A1_2.uncontroll = true
    L3_2 = 152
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.position
  L2_2[1] = 680
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.BossForestGuard_atk
if L4_1 then
  L6_1 = L4_1
  L5_1 = L4_1.register_additional_buff
  L7_1 = 66
  L5_1(L6_1, L7_1)
  L5_1 = override_method
  L6_1 = L4_1.create_buff
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.create_buff = L5_1
end
L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.BossForestGuard_atk2
if L5_1 then
  L6_1 = override_method
  L7_1 = L5_1.create_buff
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end
L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.update
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
