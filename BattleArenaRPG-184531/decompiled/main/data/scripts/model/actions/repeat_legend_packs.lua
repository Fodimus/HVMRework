local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.timetable_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.rune_utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.name = "repeat_legend_packs"

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.get_donate_pack
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L5_2 = A2_2.throw
    L6_2 = "pack not found"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.product_is_buy
  L7_2 = A2_2.args
  L7_2 = L7_2.product_id
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "product is bought"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_pack_rewards
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_last_donate
  L5_2 = L5_2(L6_2)
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L5_2
  L8_2 = A2_2.args
  L8_2 = L8_2.product_id
  L6_2(L7_2, L8_2)
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L5_2
  L8_2 = ";"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.last_donate = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_available_products
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = #L6_2
  if L8_2 == 0 then
    L9_2 = A0_2
    L8_2 = A0_2.get_info
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.def
    L9_2 = L9_2.soul_stone_id
    A0_2.item_to_give = L9_2
  end
end

L5_1.do_purchase = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L1_1.repeat_legend_prices
  L2_2 = L2_2.by_id
  L3_2 = A0_2.price_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = pairs
  L4_2 = L2_2.packs
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.product_id
    if A1_2 == L8_2 then
      return L7_2
    end
  end
  L3_2 = nil
  return L3_2
end

L5_1.get_donate_pack = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = ipairs
  L5_2 = A3_2.rewards
  L5_2 = L5_2.variants
  L5_2 = L5_2.by_n_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L3_1.extra_reward_type
    L10_2 = L10_2.rune_rnd
    if L9_2 == L10_2 then
      L9_2 = tonumber
      L10_2 = L8_2.tag
      L9_2 = L9_2(L10_2)
      L10_2 = L4_1.get_rnd_runes
      L11_2 = A1_2
      L12_2 = L9_2
      L13_2 = L8_2.amount
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A2_2.rewards
        L18_2 = {}
        L19_2 = L3_1.reward_type
        L19_2 = L19_2.rune
        L18_2.type = L19_2
        L19_2 = L15_2.id
        L18_2.id = L19_2
        L18_2.level = 1
        L19_2 = L15_2.amount
        L18_2.amount = L19_2
        L16_2(L17_2, L18_2)
      end
      L11_2 = L4_1.register_rnd_runes
      L12_2 = A2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    else
      L9_2 = L8_2.type
      L10_2 = L3_1.reward_type
      L10_2 = L10_2.item
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = L8_2.type
        L10_2 = L3_1.reward_type
        L10_2 = L10_2.energy
        if L9_2 == L10_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.rewards
          L11_2 = {}
          L12_2 = L8_2.type
          L11_2.type = L12_2
          L12_2 = L8_2.amount
          L11_2.amount = L12_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
end

L5_1.get_pack_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2.last_donate
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.last_donate
    if L1_2 == 0 then
      L1_2 = {}
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.last_donate
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2)
  end
  return L1_2
end

L5_1.get_last_donate = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.legend_packs_is_global_time
  if L2_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  ::lbl_12::
  L4_2 = A1_2 + L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L5_1.get_local_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.start_at
    L4_2 = A0_2.started_at
    if L3_2 > L4_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L5_1.need_accept = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = L2_2.start_at
    return L3_2
  end
end

L5_1.find_next_action = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "action not active"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.need_accept
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "do not need start"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.start
  L6_2 = A1_2
  L7_2 = A1_2.exec_time
  L4_2(L5_2, L6_2, L7_2)
end

L5_1.accept = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.have_old_reward
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.send_reward_mail
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.find_max_donate
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = 2
  if L3_2 then
    L6_2 = L3_2.price
    if L6_2 then
      L6_2 = L3_2.price
      L7_2 = ipairs
      L8_2 = L1_1.repeat_legend_prices
      L8_2 = L8_2.by_id_sorted
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.packs
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L5_2]
        L13_2 = L12_2.donate
        L13_2 = L13_2.price
        if L6_2 >= L13_2 then
          L4_2 = L10_2
        else
          break
        end
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_info
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.start_at
  A0_2.started_at = L7_2
  A0_2.last_donate = 0
  L8_2 = A0_2
  L7_2 = A0_2.update_price
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
end

L5_1.start = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.started_at
  return L1_2
end

L5_1.get_accept_time = L6_1

function L6_1(A0_2, A1_2)
  A0_2.price_id = A1_2
end

L5_1.update_price = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.repeat_legend_pack_donate_period
  L3_2 = A1_2.exec_time
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.server_time
    L3_2 = L3_2(L4_2)
  end
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A1_2.ds
  L6_2 = L6_2.donate
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.last_purchased_at
    L11_2 = L3_2 - L2_2
    if L10_2 > L11_2 then
      L10_2 = L1_1.donate
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = {}
      L14_2 = L10_2.price
      L13_2.price = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.price
    L3_3 = A1_3.price
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L4_2[1]
  return L5_2
end

L5_1.find_max_donate = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_to_give
  if L1_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  return L1_2
end

L5_1.get_stone_id = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.have_old_reward
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.send_reward_mail
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L5_1.process_login = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.start_at
    L4_2 = A0_2.started_at
    if L3_2 > L4_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_stone_id
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = true
        return L3_2
      end
    end
  else
    L4_2 = A0_2
    L3_2 = A0_2.get_stone_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L5_1.have_old_reward = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stone_id
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.repeat_legend_prices
  L3_2 = L3_2.by_id
  L4_2 = A0_2.price_id
  L3_2 = L3_2[L4_2]
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L4_2 = L1_1.items
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L2_2]
  end
  if L3_2 and L4_2 then
    L5_2 = L3_2.soul_stone
    L6_2 = {}
    L7_2 = L3_1.mail_type
    L7_2 = L7_2.default
    L6_2.type = L7_2
    L7_2 = {}
    L7_2.button = "take"
    L7_2.item_icon = L2_2
    L6_2.text_params = L7_2
    L6_2.title = "action.repeat_legend_packs.mail.title"
    L6_2.text = "action.repeat_legend_packs.mail.text"
    L6_2.accept_action = "get_mail_reward"
    L7_2 = A1_2.exec_time
    L8_2 = L1_1.action_settings
    L8_2 = L8_2.repeat_legend_pack_letter_time
    L7_2 = L7_2 + L8_2
    L6_2.remove_at = L7_2
    L7_2 = {}
    L6_2.rewards = L7_2
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L6_2.rewards
    L9_2 = {}
    L10_2 = L3_1.reward_type
    L10_2 = L10_2.item
    L9_2.type = L10_2
    L9_2.id = L2_2
    L9_2.amount = L5_2
    L7_2(L8_2, L9_2)
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    A0_2.item_to_give = 0
  end
end

L5_1.send_reward_mail = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stone_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "not reward in action"
    return L3_2, L4_2
  end
  L3_2 = true
  return L3_2
end

L5_1.is_bulk_reward_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

L5_1.get_next_reward_index = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.get_stone_id
    L3_2 = L3_2(L4_2)
    A2_2.item_id = L3_2
    L3_2 = {}
    A2_2.bulks = L3_2
  end
  return A2_2
end

L5_1.patch_sale_def = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_stone_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.repeat_legend_prices
  L2_2 = L2_2.by_id
  L3_2 = A0_2.price_id
  L2_2 = L2_2[L3_2]
  L3_2 = L1_2 or L3_2
  if L1_2 then
    L3_2 = L1_1.items
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L1_2]
  end
  if not L2_2 or not L3_2 then
    L4_2 = {}
    return L4_2
  end
  L4_2 = {}
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = L3_1.reward_type
  L8_2 = L8_2.item
  L7_2.type = L8_2
  L7_2.id = L1_2
  L8_2 = L2_2.soul_stone
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L5_1.get_bulk_reward = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.item_to_give = 0
  A0_2.last_donate = 0
  L1_2 = A0_2.price_id
  L2_2 = L1_2 + 1
  L3_2 = L1_1.repeat_legend_prices
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.update_price
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
  end
end

L5_1.bulk_reward_taken = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.price_id
  L2_2 = L1_1.repeat_legend_prices
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    return
  end
  L3_2 = {}
  L4_2 = L2_2.soul_stone
  L3_2.soul_stone_rew = L4_2
  L4_2 = {}
  L3_2.packs = L4_2
  L4_2 = ipairs
  L5_2 = L2_2.packs
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L10_2 = L8_2.product_id
    L9_2.product_id = L10_2
    L10_2 = L8_2.donate
    L9_2.donate = L10_2
    L10_2 = {}
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.gems
    L11_2.type = L12_2
    L12_2 = L8_2.donate
    L12_2 = L12_2.gems
    L11_2.amount = L12_2
    L10_2[1] = L11_2
    L9_2.rewards = L10_2
    L10_2 = ipairs
    L11_2 = L8_2.rewards
    L11_2 = L11_2.variants
    L11_2 = L11_2.by_n_sorted
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = {}
      L16_2 = L14_2.type
      L15_2.type = L16_2
      L16_2 = L14_2.amount
      L15_2.amount = L16_2
      L16_2 = L14_2.type
      L17_2 = L3_1.extra_reward_type
      L17_2 = L17_2.rune_rnd
      if L16_2 == L17_2 then
        L16_2 = tonumber
        L17_2 = L14_2.tag
        L16_2 = L16_2(L17_2)
        L15_2.quality = L16_2
      else
        L16_2 = L14_2.type
        L17_2 = L3_1.extra_reward_type
        L17_2 = L17_2.item
        if L16_2 == L17_2 then
          L16_2 = L14_2.id
          L15_2.id = L16_2
        end
      end
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L9_2.rewards
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2.packs
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  return L3_2
end

L5_1.get_packs_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_donate
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.is_element_in_table
  L4_2 = L2_2
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L5_1.product_is_buy = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_donate
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.price_id
  L3_2 = L1_1.repeat_legend_prices
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = {}
    return L4_2
  end
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_2.packs
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L10_2.product_id
    L11_2(L12_2, L13_2)
    L11_2 = L0_1.is_element_in_table
    L12_2 = L1_2
    L13_2 = L10_2.product_id
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2.product_id
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L5_1.get_available_products = L6_1
return L5_1
