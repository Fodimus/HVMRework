local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.actions.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L2_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.global
  if L3_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_8
    end
  end
  L3_2 = A2_2
  ::lbl_8::
  L4_2 = A0_2.start_at
  L5_2 = L4_2
  L6_2 = nil
  L7_2 = A0_2.sale_id
  if L7_2 then
    L7_2 = A0_2.sale_id
    if 0 < L7_2 then
      L7_2 = L3_1.sales
      L7_2 = L7_2.by_id
      L8_2 = A0_2.sale_id
      L6_2 = L7_2[L8_2]
    end
  end
  L7_2 = A0_2.days
  if L7_2 then
    L7_2 = next
    L8_2 = A0_2.days
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = A1_2 + L3_2
      L8_2 = L1_1.timestamp_to_time
      L9_2 = A0_2.day_reset_time
      L9_2 = L7_2 - L9_2
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2.day_of_week
      L10_2 = nil
      L11_2 = L9_2 - 1
      L12_2 = 5 + L9_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = A0_2.days
        L16_2 = L14_2 % 7
        L16_2 = L16_2 + 1
        L15_2 = L15_2[L16_2]
        if L15_2 then
          L10_2 = L14_2 + 1
          break
        end
      end
      L11_2 = L1_1.day_start_time
      L12_2 = A0_2.day_reset_time
      L12_2 = L7_2 - L12_2
      L13_2 = L10_2 - L9_2
      L13_2 = L13_2 * 24
      L13_2 = L13_2 * 60
      L13_2 = L13_2 * 60
      L12_2 = L12_2 + L13_2
      L11_2 = L11_2(L12_2)
      L12_2 = A0_2.day_reset_time
      L4_2 = L11_2 + L12_2
    end
  end
  L7_2 = A1_2 + L3_2
  L7_2 = L7_2 - L4_2
  if L7_2 < 0 then
    L8_2 = {}
    L9_2 = A0_2.name
    L8_2.name = L9_2
    L8_2.def = A0_2
    L8_2.sale_def = L6_2
    L8_2.mul = 1
    L8_2.active = false
    L9_2 = L4_2 - L3_2
    L8_2.start_at = L9_2
    L9_2 = L5_2 - L3_2
    L8_2.prev_start = L9_2
    return L8_2
  end
  L8_2 = A0_2["repeat"]
  L9_2 = nil
  if L8_2 and L8_2 ~= 0 then
    L7_2 = L7_2 % L8_2
    L10_2 = A1_2 + L8_2
    L9_2 = L10_2 - L7_2
    L5_2 = A1_2 - L7_2
  end
  L10_2 = A0_2.length
  if L7_2 < L10_2 then
    L10_2 = {}
    L11_2 = A0_2.name
    L10_2.name = L11_2
    L10_2.def = A0_2
    L10_2.sale_def = L6_2
    L11_2 = A0_2.mul
    if not L11_2 then
      L11_2 = 1
    end
    L10_2.mul = L11_2
    L10_2.active = true
    L11_2 = A1_2 - L7_2
    L10_2.start_at = L11_2
    L11_2 = A1_2 - L7_2
    L12_2 = A0_2.length
    L11_2 = L11_2 + L12_2
    L10_2.end_at = L11_2
    return L10_2
  end
  L10_2 = {}
  L11_2 = A0_2.name
  L10_2.name = L11_2
  L10_2.def = A0_2
  L10_2.sale_def = L6_2
  L10_2.mul = 1
  L10_2.active = false
  L10_2.start_at = L9_2
  L10_2.prev_start = L5_2
  return L10_2
end

L4_1.get_action_info = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.level
  if L4_2 then
    L4_2 = L3_2.level
    if L4_2 ~= 0 then
      L4_2 = A0_2.root
      L4_2 = L4_2.user
      L4_2 = L4_2.team
      L4_2 = L4_2.level
      L5_2 = L3_2.level
      if L4_2 < L5_2 then
        if A2_2 then
          L4_2 = A2_2.without_level_limit
          if L4_2 then
            goto lbl_27
          end
        end
        L4_2 = {}
        L5_2 = A0_2.name
        L4_2.name = L5_2
        L4_2.def = L3_2
        L4_2.active = false
        return L4_2
      end
    end
  end
  ::lbl_27::
  L4_2 = L4_1.get_action_info
  L5_2 = L3_2
  L6_2 = A1_2
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.tz
  return L4_2(L5_2, L6_2, L7_2)
end

L4_1.get_info = L5_1
return L4_1
