local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = 86400

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = nil
  L5_2 = A1_2.donate_bonus_stages_def
  if L5_2 then
    L5_2 = A1_2.donate_bonus_stages_def
    L4_2 = L5_2.stages
  end
  L5_2 = 0
  if L4_2 then
    L6_2 = A1_2.type
    L7_2 = L0_1.donate_type
    L7_2 = L7_2.onetime
    if L6_2 ~= L7_2 then
      L6_2 = L4_2.by_stage
      L8_2 = A0_2
      L7_2 = A0_2.get_actual_stage
      L9_2 = A1_2
      L10_2 = A2_2
      L11_2 = A3_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      if not L7_2 then
        L7_2 = 1
      end
      L6_2 = L6_2[L7_2]
      L5_2 = L6_2.bonus
    end
  end
  return L5_2
end

L2_1.get_bonus = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.donate_bonus_stages_def
  if not L4_2 then
    return
  end
  L4_2 = A1_2.donate_bonus_stages_def
  L5_2 = L4_2.period
  L6_2 = L3_1
  L6_2 = L5_2 * L6_2
  L7_2 = A0_2.last_purchased_at
  if L7_2 == 0 then
    L8_2 = A0_2
    L7_2 = A0_2.get_last_purchased
    L9_2 = A1_2
    L10_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      goto lbl_19
    end
  end
  L7_2 = A0_2.last_purchased_at
  ::lbl_19::
  L8_2 = A0_2.stage
  L9_2 = L1_1.settings
  L9_2 = L9_2.donate_bonuses_default_stages
  L8_2 = L9_2 or L8_2
  if L8_2 ~= 0 or not L9_2 then
  end
  L10_2 = A3_2 or L10_2
  if not A3_2 then
    L10_2 = A2_2.exec_time
  end
  L11_2 = L4_2.stages
  L11_2 = #L11_2
  L12_2 = 1
  L13_2 = L11_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L7_2 + L6_2
    if L10_2 <= L16_2 then
      break
    end
    L7_2 = L7_2 + L6_2
    if L8_2 == L9_2 then
      L16_2 = 2
      if L16_2 then
        goto lbl_45
      end
    end
    L16_2 = 1
    ::lbl_45::
    L17_2 = math
    L17_2 = L17_2.min
    L18_2 = L11_2
    L19_2 = L8_2 + L16_2
    L17_2 = L17_2(L18_2, L19_2)
    L8_2 = L17_2
  end
  return L8_2
end

L2_1.get_actual_stage = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.settings
  L1_2 = L1_2.donate_bonuses_default_stages
  L2_2 = A0_2.stage
  if L2_2 ~= 0 then
    L2_2 = A0_2.stage
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = L1_2
  ::lbl_10::
  return L2_2
end

L2_1.get_stage = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.last_purchased_at
  if L3_2 == 0 then
    L4_2 = A1_2.type
    L5_2 = L0_1.donate_type
    L5_2 = L5_2.onetime
    L4_2 = L4_2 == L5_2
    if not L4_2 then
      L5_2 = A2_2.model
      L5_2 = L5_2.donate
      L6_2 = A1_2.id
      L5_2 = L5_2[L6_2]
      L3_2 = L5_2.last_purchased_at
      if L3_2 == 0 then
        L5_2 = A1_2.req_to_open
        if L5_2 then
          L5_2 = A2_2.model
          L5_2 = L5_2.donate
          L6_2 = A1_2.req_to_open
          L5_2 = L5_2[L6_2]
          L3_2 = L5_2.last_purchased_at
        end
      end
    end
  end
  return L3_2
end

L2_1.get_last_purchased = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.get_actual_stage
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2.donate_bonus_stages_def
  L5_2 = L5_2.stages
  L5_2 = #L5_2
  if L4_2 == L5_2 then
    L6_2 = 2
    if L6_2 then
      goto lbl_15
    end
  end
  L6_2 = 1
  ::lbl_15::
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = 1
  L9_2 = L4_2 - L6_2
  L7_2 = L7_2(L8_2, L9_2)
  return L7_2
end

L2_1.down_stage = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.donate_bonus_stages_def
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.down_stage
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    A0_2.stage = L5_2
    A0_2.last_purchased_at = A3_2
  end
end

L2_1.set_bonus = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.donate_bonus_stages_def
  L5_2 = 0
  L6_2 = 0
  L7_2 = nil
  if L4_2 then
    L8_2 = L4_2.stages
    L8_2 = #L8_2
    L10_2 = A0_2
    L9_2 = A0_2.get_stage
    L9_2 = L9_2(L10_2)
    L5_2 = L9_2
    L6_2 = L5_2 or L6_2
    if L5_2 == 0 or not L5_2 then
      L6_2 = L8_2
    end
    L10_2 = A0_2
    L9_2 = A0_2.get_actual_stage
    L11_2 = A1_2
    L12_2 = A2_2
    L13_2 = A3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L7_2 = L9_2
  end
  if L7_2 and L6_2 < L7_2 then
    L8_2 = true
    return L8_2
  end
  L8_2 = false
  return L8_2
end

L2_1.check_is_updated = L4_1
return L2_1
