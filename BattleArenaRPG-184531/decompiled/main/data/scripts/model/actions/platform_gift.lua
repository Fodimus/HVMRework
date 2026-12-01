local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.actions.simple"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "platform_gift"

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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_mail
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.send_reward_chest_mail
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.process_login = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.available_for_platform
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2.exec_time
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.last_send_at
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_local_day
  L7_2 = 0
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.get_begin_of_local_day
  L8_2 = 0
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L5_2 >= L6_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = true
  return L7_2
end

L4_1.need_mail = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_data
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "["
    L5_2 = L4_1.name
    L6_2 = "] not found bonus_id"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2(L4_2)
    return
  end
  L3_2 = L1_1.mail_bonuses
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A1_2.exec_time
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_local_day
  L7_2 = 0
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L7_2 = "mail_bonus."
  L8_2 = L3_2.name
  L9_2 = ".title"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.title = L7_2
  L7_2 = L2_1.mail_type
  L7_2 = L7_2.default
  L6_2.type = L7_2
  L7_2 = "mail_bonus."
  L8_2 = L3_2.name
  L9_2 = ".text"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.text = L7_2
  L6_2.created_at = L5_2
  L7_2 = L1_1.action_settings
  L7_2 = L7_2.platform_gift_mail_time
  L7_2 = L5_2 + L7_2
  L6_2.remove_at = L7_2
  L6_2.accept_action = "accept_bonus"
  L7_2 = {}
  L8_2 = L3_2.id
  L7_2.bonus_id = L8_2
  L7_2.button = "take"
  L6_2.text_params = L7_2
  L7_2 = L3_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L6_2.rewards = L7_2
  L7_2 = L3_2.chest
  if L7_2 then
    L7_2 = L6_2.text_params
    L8_2 = L3_2.chest
    L8_2 = L8_2.type
    L7_2.chest_icon = L8_2
    L7_2 = L6_2.text_params
    L8_2 = L3_2.chest_amount
    L7_2.chest_amount = L8_2
  else
    L7_2 = L3_2.pair_chest
    if L7_2 then
      L7_2 = L6_2.text_params
      L7_2.chest_icon = "pairs"
    else
      L7_2 = ipairs
      L8_2 = L3_2.rewards
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.type
        L13_2 = L2_1.reward_type
        L13_2 = L13_2.item
        if L12_2 == L13_2 then
          L12_2 = L6_2.text_params
          L13_2 = L11_2.id
          L12_2.item_icon = L13_2
          break
        end
      end
    end
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.inbox
  L8_2 = L7_2
  L7_2 = L7_2.add_mail
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  A0_2.last_send_at = L4_2
end

L4_1.send_reward_chest_mail = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = A0_2.get_platform_data
  L4_2 = L4_2(L5_2)
  L5_2 = L0_1.is_element_in_table
  L6_2 = L4_2
  L7_2 = L3_2
  return L5_2(L6_2, L7_2)
end

L4_1.available_for_platform = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_action_extra_data
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2 or L5_2
  if not L2_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = pairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L3_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
    end
  end
  return L3_2
end

L4_1.get_platform_data = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_platform
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_action_extra_data
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2 or L6_2
  if not L4_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = pairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      if L3_2 == L13_2 then
        return L14_2
      end
    end
  end
end

L4_1.get_bonus_data = L5_1
return L4_1
