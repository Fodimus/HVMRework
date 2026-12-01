local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.simple"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "vk_tickets"

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = A0_2
  L4_2 = A0_2.available_for_platform
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = {}
    L5_2 = A0_2.name
    L4_2.name = L5_2
    L4_2.def = L3_2
    L4_2.active = false
    return L4_2
  end
  L4_2 = L3_1.get_action_info
  L5_2 = L3_2
  L6_2 = A1_2
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.tz
  return L4_2(L5_2, L6_2, L7_2)
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_tickets
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 + A1_2
  A0_2.tickets = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.start_at
  A0_2.last_start = L5_2
end

L3_1.add_tikets = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.last_start
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.start_at
    if L2_2 < L4_2 then
      L4_2 = 0
      return L4_2
  end
  else
    L4_2 = A0_2.tickets
    return L4_2
  end
end

L3_1.get_tickets = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.last_start
  if L2_2 ~= 0 then
    L2_2 = A0_2.tickets
    if L2_2 ~= 0 then
      goto lbl_9
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_9::
  L3_2 = A0_2
  L2_2 = A0_2.available_for_platform
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.start_at
  L4_2 = L2_2.length
  L3_2 = L3_2 + L4_2
  L4_2 = A1_2.exec_time
  if L3_2 > L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_1.action_settings
  L4_2 = L4_2.vk_tickets_mail_time
  L4_2 = L3_2 + L4_2
  L5_2 = A1_2.exec_time
  L4_2 = L4_2 - L5_2
  if L4_2 <= 0 then
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L3_1.need_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.get_context
    L2_2 = L2_2(L3_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_platform
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.get_action_extra_data
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = pairs
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L3_2 == L10_2 then
      L11_2 = true
      return L11_2
    end
  end
  L6_2 = false
  return L6_2
end

L3_1.available_for_platform = L4_1
return L3_1
