local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.time"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pve_bosses"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L3_2 = false
    L4_2 = L2_2
    return L3_2, L4_2
  end
  L3_2 = true
  return L3_2
end

L2_1.is_available = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "pve_boss"
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_active
    L10_2 = L2_2
    L11_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.is_complete
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = nil
        return L8_2
      end
      return L7_2
    end
  end
  L3_2 = nil
  return L3_2
end

L2_1.get_active = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "pve_boss"
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = false
    L4_2 = L2_2
    return L3_2, L4_2
  end
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_active
    L10_2 = L2_2
    L11_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L8_2 = false
      L9_2 = L2_2
      return L8_2, L9_2
    end
  end
  L3_2 = true
  L4_2 = L2_2
  return L3_2, L4_2
end

L2_1.need_start = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L7_2.chest = 0
  end
  L3_2 = A1_2.id
  L3_2 = A0_2[L3_2]
  L4_2 = L3_2
  L3_2 = L3_2.start
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.emmit_event
  L5_2 = {}
  L5_2.name = "boss_start"
  L6_2 = A1_2.id
  L5_2.boss_id = L6_2
  L3_2(L4_2, L5_2)
end

L2_1.start = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.has_chest
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.get_ready_chest_def
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2.id
      return L6_2, L7_2
    end
  end
end

L2_1.has_chest = L3_1
return L2_1
