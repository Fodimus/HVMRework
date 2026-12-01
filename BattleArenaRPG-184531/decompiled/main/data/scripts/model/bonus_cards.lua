local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = 86400
L6_1 = 3 * L5_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L4_1.get = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2[A1_2]
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L4_1.add = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = L0_1.bonus_card_items
  L2_2 = L2_2.by_name
  L2_2 = L2_2[A1_2]
  L2_2 = not L2_2
  L2_2 = not L2_2
  return L2_2
end

L4_1.exist = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.exist
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2[A1_2]
    L4_2 = L3_2
    L3_2 = L3_2.is_active
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L4_1.is_active = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.bonus_card_items
    L10_2 = L10_2.by_name
    L10_2 = L10_2[L8_2]
    if L10_2 then
      L11_2 = L10_2.perk_name
      if L11_2 then
        L11_2 = L10_2.perk_name
        if L11_2 == A1_2 then
          L11_2 = math
          L11_2 = L11_2.ceil
          L13_2 = L9_2
          L12_2 = L9_2.apply
          L14_2 = A2_2
          L15_2 = A3_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L12_2 = L12_2 - A2_2
          L11_2 = L11_2(L12_2)
          L4_2 = L4_2 + L11_2
        end
      end
    end
  end
  return L4_2
end

L4_1.apply = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.bonus_card_items
    L9_2 = L9_2.by_name
    L9_2 = L9_2[L7_2]
    if L9_2 then
      L10_2 = L9_2.perk_name
      if L10_2 then
        L10_2 = L9_2.perk_name
        if L10_2 == A1_2 then
          L11_2 = L8_2
          L10_2 = L8_2.is_active
          L12_2 = A2_2
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L10_2 = math
            L10_2 = L10_2.ceil
            L11_2 = L9_2.modifier
            L11_2 = L11_2 - 100
            L10_2 = L10_2(L11_2)
            L3_2 = L3_2 + L10_2
          end
        end
      end
    end
  end
  return L3_2
end

L4_1.get_modifier = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.bonus_card_items
    L8_2 = L8_2.by_name
    L8_2 = L8_2[L6_2]
    if L8_2 then
      L9_2 = L8_2.perk_name
      if L9_2 then
        L9_2 = L8_2.perk_name
        if L9_2 == A1_2 then
          L10_2 = L7_2
          L9_2 = L7_2.is_active
          L11_2 = A2_2
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = true
            return L9_2
          end
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.has_modifier = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = nil
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.bonus_card_items
    L9_2 = L9_2.by_name
    L9_2 = L9_2[L7_2]
    if L9_2 then
      L10_2 = L9_2.perk_name
      if L10_2 then
        L10_2 = L9_2.perk_name
        if L10_2 == A1_2 then
          L11_2 = L8_2
          L10_2 = L8_2.is_active
          L12_2 = A2_2
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            if L3_2 then
              L10_2 = L8_2.expire_at
              if not (L3_2 > L10_2) then
                goto lbl_28
              end
            end
            L3_2 = L8_2.expire_at
          end
        end
      end
    end
    ::lbl_28::
  end
  return L3_2
end

L4_1.get_first_expire = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.create_mail_rewards
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_card_end_mails
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.process_login = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L0_1.bonus_cards
  L2_2 = L2_2.by_id_sorted
  L3_2 = A1_2.exec_time
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.disabled
    if not L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.is_starter_bonus_active
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = A0_2.root
        L9_2 = L9_2.donate
        L10_2 = L8_2.donate_id
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.last_purchased_at
        L10_2 = L8_2.length
        L10_2 = L9_2 + L10_2
        L11_2 = L6_1
        L11_2 = L10_2 + L11_2
        if 0 < L9_2 and L3_2 > L10_2 and L3_2 < L11_2 then
          L12_2 = A1_2.ds
          L12_2 = L12_2.inbox
          L13_2 = L12_2
          L12_2 = L12_2.has_bonus_card_end_mail
          L14_2 = L8_2.id
          L15_2 = L3_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          if not L12_2 then
            L12_2 = {}
            L13_2 = L2_1.mail_type
            L13_2 = L13_2.bonus_card_end
            L12_2.type = L13_2
            L13_2 = {}
            L13_2.button = "subscribe.mail.bnt_text"
            L13_2.mechanics = "bonus_cards"
            L14_2 = L8_2.days
            L13_2.days = L14_2
            L14_2 = L8_2.id
            L13_2.card_id = L14_2
            L12_2.text_params = L13_2
            L12_2.title = "bonus_card.end_mail.title"
            L12_2.text = "bonus_card.end_mail_text"
            L12_2.accept_action = "buy_bonus_card"
            L12_2.created_at = L3_2
            L13_2 = L6_1
            L13_2 = L3_2 + L13_2
            L12_2.remove_at = L13_2
            L13_2 = A1_2.ds
            L13_2 = L13_2.inbox
            L14_2 = L13_2
            L13_2 = L13_2.add_mail
            L15_2 = L12_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
end

L4_1.create_card_end_mails = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L0_1.bonus_cards
  L2_2 = L2_2.by_id_sorted
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.try_create_card_mail_rewards
    L10_2 = A1_2
    L11_2 = nil
    L12_2 = L7_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L4_1.create_mail_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = nil
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.bonus_card_items
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.reward_type
    L11_2 = L2_1.extra_reward_type
    L11_2 = L11_2.skin_silver_shop
    if L10_2 ~= L11_2 then
      L10_2 = L9_2.reward_type
      L11_2 = L2_1.extra_reward_type
      L11_2 = L11_2.skin_gold_shop
      if L10_2 ~= L11_2 then
        L10_2 = L9_2.reward_type
        L11_2 = L2_1.extra_reward_type
        L11_2 = L11_2.skin_royal_shop
        if L10_2 ~= L11_2 then
          goto lbl_30
        end
      end
    end
    L10_2 = L2_1.extra_reward_type
    L10_2 = L10_2._tostring
    L11_2 = L9_2.reward_type
    L2_2 = L10_2[L11_2]
    goto lbl_44
    ::lbl_30::
    L10_2 = L9_2.reward_type
    L11_2 = L2_1.extra_reward_type
    L11_2 = L11_2.perk
    if L10_2 ~= L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = {}
      L13_2 = L9_2.reward_type
      L12_2.type = L13_2
      L13_2 = L9_2.reward_amount
      L12_2.amount = L13_2
      L10_2(L11_2, L12_2)
    end
    ::lbl_44::
  end
  L4_2 = L3_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L4_1.collect_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A0_2
  L4_2 = A0_2.is_starter_bonus_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.collect_rewards
  L6_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = #L4_2
  if L6_2 == 0 and not L5_2 then
    return
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.get_command_exec_time
  L6_2 = L6_2(L7_2)
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = A0_2.root
    L7_2 = L7_2.donate
    L8_2 = A3_2.donate_id
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.last_purchased_at
  end
  L8_2 = A0_2.root
  L8_2 = L8_2.donate
  L9_2 = A3_2.donate_id
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.last_mail_at
  L9_2 = L5_1
  L8_2 = L8_2 + L9_2
  if L6_2 < L8_2 then
    return
  end
  L10_2 = A1_2
  L9_2 = A1_2.get_begin_of_local_day
  L11_2 = 0
  L12_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = A1_2
  L10_2 = A1_2.get_begin_of_local_day
  L12_2 = 0
  L13_2 = A3_2.length
  L13_2 = L7_2 + L13_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L9_2 < L10_2 then
    L11_2 = {}
    L12_2 = L2_1.mail_type
    L12_2 = L12_2.default
    L11_2.type = L12_2
    L12_2 = {}
    L12_2.button = "take"
    L12_2.mechanics = "bonus_cards"
    L13_2 = A3_2.days
    L12_2.days = L13_2
    L11_2.text_params = L12_2
    L12_2 = "bonus_cards."
    L13_2 = A3_2.id
    L14_2 = ".name"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2.title = L12_2
    L11_2.text = "bonus_card.reward_mail_text"
    L11_2.rewards = L4_2
    L11_2.accept_action = "get_mail_chest"
    L11_2.created_at = L6_2
    L12_2 = A3_2.length
    L12_2 = L6_2 + L12_2
    L13_2 = L5_1
    L12_2 = L12_2 + L13_2
    L11_2.remove_at = L12_2
    if L5_2 then
      L12_2 = L11_2.text_params
      L12_2.chest_icon = L5_2
      L12_2 = L11_2.text_params
      L12_2.chest_type = L5_2
    end
    L12_2 = A1_2.ds
    L12_2 = L12_2.inbox
    L13_2 = L12_2
    L12_2 = L12_2.add_mail
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.root
    L12_2 = L12_2.donate
    L13_2 = A3_2.donate_id
    L12_2 = L12_2[L13_2]
    L12_2.last_mail_at = L9_2
  end
end

L4_1.try_create_card_mail_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = L0_1.bonus_cards
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.donate_id
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = L3_2.length
  L6_2 = L5_2 + L6_2
  L7_2 = ipairs
  L8_2 = L0_1.bonus_cards_update
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.card_id
    if L12_2 == A1_2 then
      L12_2 = L11_2.donate_id
      L13_2 = A0_2.root
      L13_2 = L13_2.donate
      L13_2 = L13_2[L12_2]
      L13_2 = L13_2.last_purchased_at
      if A2_2 < L6_2 and L5_2 > L13_2 then
        L14_2 = L3_1.day_of_time
        L15_2 = A2_2 - L5_2
        L14_2 = L14_2(L15_2)
        L15_2 = {}
        L16_2 = ipairs
        L17_2 = L11_2.bonus_items
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L0_1.bonus_card_items
          L21_2 = L21_2.by_id
          L21_2 = L21_2[L20_2]
          L22_2 = table
          L22_2 = L22_2.insert
          L23_2 = L15_2
          L24_2 = {}
          L25_2 = L21_2.perk_name
          L24_2.name = L25_2
          L25_2 = L21_2.modifier
          L25_2 = L25_2 * L14_2
          L24_2.value = L25_2
          L25_2 = L11_2.bonuses
          L25_2 = L25_2[L19_2]
          L24_2.bonus = L25_2
          L22_2(L23_2, L24_2)
        end
        L16_2 = {}
        L16_2.def = L11_2
        L16_2.days = L14_2
        L16_2.bonus = L15_2
        return L16_2
      end
    end
  end
end

L4_1.get_update = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = L0_1.bonus_cards
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.donate_id
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = ipairs
  L7_2 = L0_1.bonus_cards_update
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.card_id
    if L11_2 == A1_2 then
      L11_2 = L10_2.donate_id
      L12_2 = A0_2.root
      L12_2 = L12_2.donate
      L12_2 = L12_2[L11_2]
      L12_2 = L12_2.last_purchased_at
      if L5_2 < L12_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L2_2
        L15_2 = L10_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  return L2_2
end

L4_1.get_used_update = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2[A1_2]
  L5_2 = L4_2
  L4_2 = L4_2.add
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2[A1_2]
  L4_2.starter_bonus = 1
  L4_2 = A0_2[A1_2]
  L4_2.start_vip_points = A3_2
end

L4_1.activate_starter_bonus = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  L2_2.starter_bonus = 2
end

L4_1.finish_starter_bonus = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = A1_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.bonus_card_items
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L8_2 = L7_2.perk_name
      if L8_2 then
        L8_2 = L7_2.perk_name
        L8_2 = A0_2[L8_2]
        if L8_2 then
          L9_2 = L8_2.starter_bonus
          if L9_2 == 1 then
            L9_2 = true
            return L9_2
          end
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.is_starter_bonus_active = L7_1
return L4_1
