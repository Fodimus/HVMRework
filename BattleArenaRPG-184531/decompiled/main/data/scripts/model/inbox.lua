local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.next_inbox_mail_id
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L4_2 = L2_2 + 1
  L3_2.next_inbox_mail_id = L4_2
  L3_2 = A0_2[L2_2]
  L5_2 = L3_2
  L4_2 = L3_2.setup
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.type
  L5_2 = L2_1.mail_type
  L5_2 = L5_2.guild
  if L4_2 ~= L5_2 then
    L4_2 = {}
    L4_2.name = "new_mail"
    L4_2.mail_id = L2_2
    L5_2 = A1_2.action
    if L5_2 then
      L5_2 = A1_2.action
      L6_2 = L2_1.use_credits_action
      if L5_2 == L6_2 then
        L5_2 = A1_2.text_params
        L5_2 = L5_2.credits
        L4_2.credits = L5_2
        L5_2 = A1_2.action
        L4_2.action = L5_2
      end
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.emmit_event
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  return L2_2
end

L3_1.add_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = tonumber
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = A0_2[L2_2]
  L3_2 = L2_2
  L2_2 = L2_2.clear
  L2_2(L3_2)
end

L3_1.remove_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = A1_2.exec_time
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.remove_at
    if L9_2 ~= 0 then
      L9_2 = L8_2.remove_at
      if L3_2 >= L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.remove_mail
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L3_1.process_login = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.remove_at
    if L8_2 ~= 0 then
      L8_2 = L7_2.remove_at
      if not (A1_2 < L8_2) then
        goto lbl_24
      end
    end
    L8_2 = L7_2.type
    L9_2 = L2_1.mail_type
    L9_2 = L9_2.guild
    if L8_2 ~= L9_2 then
      L9_2 = L7_2
      L8_2 = L7_2.dump
      L8_2 = L8_2(L9_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    ::lbl_24::
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.created_at
    L3_3 = A1_3.created_at
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L3_1.get_mail_list = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.remove_at
    if L8_2 ~= 0 then
      L8_2 = L7_2.remove_at
      if not (A1_2 < L8_2) then
        goto lbl_24
      end
    end
    L8_2 = L7_2.type
    L9_2 = L2_1.mail_type
    L9_2 = L9_2.guild
    if L8_2 == L9_2 then
      L9_2 = L7_2
      L8_2 = L7_2.dump
      L8_2 = L8_2(L9_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    ::lbl_24::
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.created_at
    L3_3 = A1_3.created_at
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L3_1.get_guild_mail_list = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.remove_at
    if L7_2 ~= 0 then
      L7_2 = L6_2.remove_at
      if not (A1_2 < L7_2) then
        goto lbl_18
      end
    end
    L7_2 = L6_2.type
    L8_2 = L2_1.mail_type
    L8_2 = L8_2.guild
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
    ::lbl_18::
  end
  L2_2 = false
  return L2_2
end

L3_1.has_guild_mail_chest = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.type
    if L6_2 then
      L6_2 = L5_2.type
      L7_2 = L2_1.mail_type
      L7_2 = L7_2.guild
      if L6_2 == L7_2 then
        L7_2 = L5_2
        L6_2 = L5_2.clear
        L6_2(L7_2)
      end
    end
  end
end

L3_1.clear_guild_mails = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2[A1_2]
  L3_2 = L2_2.type
  L4_2 = L2_1.mail_type
  L4_2 = L4_2.guild
  if L3_2 == L4_2 then
    L4_2 = L2_2
    L3_2 = L2_2.dump
    return L3_2(L4_2)
  end
end

L3_1.get_guild_mail = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_bonus_card_end_mail_id
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = true
    if L4_2 then
      goto lbl_11
    end
  end
  L4_2 = false
  ::lbl_11::
  return L4_2
end

L3_1.has_bonus_card_end_mail = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.remove_at
    if L8_2 ~= 0 then
      L8_2 = L7_2.remove_at
      if not (A2_2 < L8_2) then
        goto lbl_20
      end
    end
    L8_2 = L7_2.type
    L9_2 = L2_1.mail_type
    L9_2 = L9_2.bonus_card_end
    if L8_2 == L9_2 then
      L8_2 = L7_2.text_param_card_id
      if L8_2 == A1_2 then
        return L6_2
      end
    end
    ::lbl_20::
  end
  L3_2 = nil
  return L3_2
end

L3_1.get_bonus_card_end_mail_id = L4_1
return L3_1
