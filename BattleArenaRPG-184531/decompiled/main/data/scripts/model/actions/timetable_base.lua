local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.actions.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L0_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  return A2_2
end

L3_1.patch_sale_def = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.name
  L3_2 = L2_1[L3_2]
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2.start_at
    if A2_2 >= L9_2 then
      L9_2 = L8_2.start_at
      L10_2 = L8_2.length
      L9_2 = L9_2 + L10_2
      if A2_2 <= L9_2 then
        return L8_2
      end
    end
  end
end

L3_1.get_active_def_at = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L3_1.get_local_time = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.level
  if L3_2 then
    L3_2 = A1_2.level
    L3_2 = A0_2.root
    L3_2 = L3_2.user
    L3_2 = L3_2.team
    L3_2 = L3_2.level
    L4_2 = A1_2.level
    L3_2 = A2_2.without_level_limit
    L3_2 = L3_2 ~= 0 and L3_2
  end
  L4_2 = not L3_2
  return L4_2
end

L3_1.check_level = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info_without_level_limit
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.check_level
  L6_2 = L3_2.def
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    return L3_2
  else
    L4_2 = {}
    L5_2 = L3_2.name
    L4_2.name = L5_2
    L5_2 = L3_2.def
    L4_2.def = L5_2
    L4_2.start_at = nil
    L4_2.end_at = nil
    L5_2 = L3_2.sale_def
    L4_2.sale_def = L5_2
    L4_2.active = false
    L5_2 = L3_2.prev_action
    L4_2.prev_start = L5_2
    return L4_2
  end
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.name
  L4_2 = A0_2
  L3_2 = A0_2.get_local_time
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_active_def_at
  L7_2 = A1_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = L2_1.sales
    L6_2 = L6_2.by_id
    L7_2 = L5_2.sale_id
    L6_2 = L6_2[L7_2]
    L8_2 = A0_2
    L7_2 = A0_2.patch_sale_def
    L9_2 = L5_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L6_2 = L7_2
    L7_2 = {}
    L8_2 = A0_2.name
    L7_2.name = L8_2
    L7_2.def = L5_2
    L8_2 = L5_2.start_at
    L8_2 = L8_2 - L4_2
    L7_2.start_at = L8_2
    L8_2 = L5_2.start_at
    L9_2 = L5_2.length
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - L4_2
    L7_2.end_at = L8_2
    L7_2.sale_def = L6_2
    L7_2.active = true
    return L7_2
  end
  L6_2 = A0_2.name
  L6_2 = L2_1[L6_2]
  L6_2 = L6_2.by_id_sorted
  L7_2 = nil
  L8_2 = nil
  L9_2 = #L6_2
  L10_2 = 1
  L11_2 = -1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L6_2[L12_2]
    L14_2 = L13_2.start_at
    if L3_2 < L14_2 then
      L7_2 = L13_2
      L14_2 = L12_2 - 1
      L14_2 = L12_2 - 1
      L8_2 = 0 < L14_2 and L8_2
    else
      L8_2 = L13_2
      break
    end
  end
  if L7_2 then
    L9_2 = L7_2
    L10_2 = L2_1.sales
    L10_2 = L10_2.by_id
    L11_2 = L9_2.sale_id
    L10_2 = L10_2[L11_2]
    L12_2 = A0_2
    L11_2 = A0_2.patch_sale_def
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2 = L11_2
    L11_2 = L9_2.announcement
    if L11_2 then
      L11_2 = L9_2.announcement
      if 0 < L11_2 then
        L11_2 = L9_2.start_at
        L12_2 = L9_2.announcement
        L11_2 = L11_2 - L12_2
        if L3_2 >= L11_2 then
          L12_2 = {}
          L13_2 = L9_2.name
          L12_2.name = L13_2
          L12_2.def = L9_2
          L13_2 = L9_2.start_at
          L13_2 = L13_2 - L4_2
          L12_2.start_at = L13_2
          L13_2 = L9_2.start_at
          L14_2 = L9_2.length
          L13_2 = L13_2 + L14_2
          L13_2 = L13_2 - L4_2
          L12_2.end_at = L13_2
          L12_2.sale_def = L10_2
          L12_2.active = false
          L13_2 = L9_2.start_at
          L13_2 = L13_2 - L4_2
          L12_2.next_start = L13_2
          L13_2 = L8_2 or L13_2
          if L8_2 then
            L13_2 = L8_2.start_at
            L13_2 = L13_2 - L4_2
          end
          L12_2.prev_start = L13_2
          return L12_2
        end
      end
    end
    L11_2 = {}
    L12_2 = L9_2.name
    L11_2.name = L12_2
    L11_2.def = L9_2
    L11_2.start_at = nil
    L11_2.end_at = nil
    L11_2.sale_def = L10_2
    L11_2.active = false
    L12_2 = L9_2.start_at
    L12_2 = L12_2 - L4_2
    L11_2.next_start = L12_2
    L12_2 = L8_2 or L12_2
    if L8_2 then
      L12_2 = L8_2.start_at
      L12_2 = L12_2 - L4_2
    end
    L11_2.prev_start = L12_2
    return L11_2
  end
  L9_2 = #L6_2
  L9_2 = L6_2[L9_2]
  L10_2 = L9_2
  L11_2 = L2_1.sales
  L11_2 = L11_2.by_id
  L12_2 = L10_2.sale_id
  L11_2 = L11_2[L12_2]
  L13_2 = A0_2
  L12_2 = A0_2.patch_sale_def
  L14_2 = L10_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L11_2 = L12_2
  L12_2 = {}
  L13_2 = L10_2.name
  L12_2.name = L13_2
  L12_2.def = L10_2
  L12_2.start_at = nil
  L12_2.end_at = nil
  L12_2.sale_def = L11_2
  L12_2.active = false
  L13_2 = L8_2 or L13_2
  if L8_2 then
    L13_2 = L8_2.start_at
    L13_2 = L13_2 - L4_2
  end
  L12_2.prev_start = L13_2
  return L12_2
end

L3_1.get_info_without_level_limit = L4_1
return L3_1
