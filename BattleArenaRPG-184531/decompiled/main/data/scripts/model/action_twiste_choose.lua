local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.action_take_reward_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = pairs
L7_1 = L2_1
L6_1, L7_1, L8_1 = L6_1(L7_1)
for L9_1, L10_1 in L6_1, L7_1, L8_1 do
  L5_1[L9_1] = L10_1
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.packs
  L3_2.rewards = 0
  L3_2 = A0_2.packs
  L3_2.id = 0
  L3_2 = A0_2.packs
  L3_2.video_count = 0
  L3_2 = A0_2.packs
  L3_2.donate = 0
  L3_2 = A0_2.fortune
  L4_2 = A1_2.exec_time
  L3_2.seed = L4_2
  L3_2 = A0_2.fortune
  L3_2.index = 0
  L3_2 = A0_2.fortune
  L3_2.tickets = 0
  L3_2 = A0_2.fortune
  L3_2.rotation = 0
  L3_2 = A0_2.fortune
  L3_2.full_rotation = 0
  L3_2 = A0_2.fortune
  L4_2 = A2_2.start_at
  L3_2.next_ticket_at = L4_2
  L3_2 = A0_2.fortune
  L4_2 = A2_2.start_at
  L3_2.last_ticket_at = L4_2
end

L5_1.on_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = L3_1.twiste_choose_rewards
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L5_1.get_pack_data = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = A0_2.packs
  L4_2 = L4_2.id
  L6_2 = A0_2
  L5_2 = A0_2.get_pack_data
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[twiste_choose] not found pack data: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_rewards
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[twiste_choose] not found pack rewards: "
    L9_2 = A3_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = A2_2.args
  L7_2 = L7_2.product_id
  L9_2 = A0_2
  L8_2 = A0_2.get_purchased_packs
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2[L7_2]
  if not L9_2 then
    L9_2 = 0
  end
  L11_2 = A0_2
  L10_2 = A0_2.pack_is_available
  L12_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L10_2 = log
    L10_2 = L10_2.error
    L11_2 = "[twiste_choose] cant purchase pack "
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L10_2(L11_2)
    return
  end
  L11_2 = A0_2
  L10_2 = A0_2.set_purchased_pack
  L12_2 = L7_2
  L10_2(L11_2, L12_2)
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A2_2.rewards
  L12_2 = {}
  L13_2 = L4_1.extra_reward_type
  L13_2 = L13_2.twiste_tickets
  L12_2.type = L13_2
  L13_2 = L5_2.tickets
  L12_2.amount = L13_2
  L10_2(L11_2, L12_2)
  L10_2 = L5_2.rewards
  L10_2 = L10_2.by_n_sorted
  L11_2 = ipairs
  L12_2 = L6_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.n
    L16_2 = L10_2[L16_2]
    if L16_2 then
      L17_2 = L16_2.type
      L18_2 = L4_1.extra_reward_type
      L18_2 = L18_2.item
      if L17_2 == L18_2 then
        L17_2 = L16_2.tag
        if L17_2 then
          L17_2 = L16_2.tag
          if L17_2 ~= "" then
            L17_2 = L15_2.item_id
            if L17_2 then
              L17_2 = table
              L17_2 = L17_2.insert
              L18_2 = A2_2.rewards
              L19_2 = {}
              L20_2 = L4_1.reward_type
              L20_2 = L20_2.item
              L19_2.type = L20_2
              L20_2 = L15_2.item_id
              L19_2.id = L20_2
              L20_2 = L16_2.amount
              L19_2.amount = L20_2
              L17_2(L18_2, L19_2)
            end
        end
      end
      else
        L18_2 = A0_2
        L17_2 = A0_2.take_one_reward
        L19_2 = A1_2
        L20_2 = A2_2
        L21_2 = L16_2
        L22_2 = "twiste_choose"
        L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
      end
    end
  end
end

L5_1.do_purchase = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_purchased_packs
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L3_1.twiste_choose_rewards
  L4_2 = L4_2.by_donate_id
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L4_2[1]
  if not L5_2 then
    L5_2 = {}
  end
  L5_2 = L5_2.available_to_buy
  if not L5_2 then
    L5_2 = 1
  end
  L5_2 = L3_2 < L5_2
  return L5_2
end

L5_1.pack_is_available = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.packs
  L1_2 = L1_2.donate
  if L1_2 == 0 then
    L1_2 = {}
    return L1_2
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.packs
  L4_2 = L4_2.donate
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "(%d+):(%d+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L1_2[L8_2] = L9_2
  end
  return L1_2
end

L5_1.get_purchased_packs = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_purchased_packs
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  if L3_2 then
    L3_2 = L2_2[A1_2]
    L3_2 = L3_2 + 1
    L2_2[A1_2] = L3_2
  else
    L2_2[A1_2] = 1
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = {}
    L11_2.id = L7_2
    L11_2.c = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L11_2 = ":"
    L12_2 = L9_2.c
    L10_2 = L10_2 .. L11_2 .. L12_2
    L4_2[L8_2] = L10_2
  end
  L5_2 = A0_2.packs
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L4_2
  L8_2 = ";"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.donate = L6_2
end

L5_1.set_purchased_pack = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.get_pack_data
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.slots
    L5_2 = #A1_2
    if L4_2 == L5_2 then
      goto lbl_12
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_12::
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_2.rewards
    L9_2 = L9_2.by_n
    L10_2 = L8_2.n
    L9_2 = L9_2[L10_2]
    if not L9_2 then
      L10_2 = false
      return L10_2
    end
    L10_2 = L9_2.type
    L11_2 = L4_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L10_2 = L9_2.tag
      if L10_2 then
        L10_2 = L9_2.tag
        if L10_2 ~= "" then
          L10_2 = L8_2.i
          if not L10_2 then
            L10_2 = false
            return L10_2
          end
        end
      end
    end
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2.n
    L13_2 = ":"
    L14_2 = L9_2.i
    if not L14_2 then
      L14_2 = 0
    end
    L12_2 = L12_2 .. L13_2 .. L14_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2.packs
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L4_2
  L8_2 = ";"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.rewards = L6_2
  L5_2 = A0_2.packs
  L5_2.id = A2_2
  L5_2 = true
  return L5_2
end

L5_1.set_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = type
  L2_2 = A0_2.packs
  L2_2 = L2_2.rewards
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.packs
    L1_2 = L1_2.rewards
    if L1_2 == 0 then
      L1_2 = nil
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.packs
  L4_2 = L4_2.rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "^([%d_]+):([%d_]+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = tonumber
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
    if L7_2 == 0 then
      L7_2 = nil
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = {}
    L11_2 = tonumber
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
    L10_2.n = L11_2
    L10_2.item_id = L7_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

L5_1.get_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.packs
  L1_2 = L1_2.video_count
  L3_2 = A0_2
  L2_2 = A0_2.get_def_video_views_count
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L5_1.video_tickets_ready = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.packs
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = A0_2.packs
  L3_2 = L3_2.video_count
  L5_2 = A0_2
  L4_2 = A0_2.get_def_video_views_count
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.video_count = L2_2
end

L5_1.substrate_video_views_count = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.packs
  L3_2 = A0_2.packs
  L3_2 = L3_2.video_count
  L3_2 = L3_2 + A1_2
  L2_2.video_count = L3_2
  L2_2 = A0_2.packs
  L2_2 = L2_2.video_count
  L4_2 = A0_2
  L3_2 = A0_2.get_def_video_views_count
  L3_2 = L3_2(L4_2)
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.substrate_video_views_count
    L2_2(L3_2)
    L2_2 = true
    return L2_2
  end
end

L5_1.add_video_views_count = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.packs
  L1_2 = L1_2.video_count
  return L1_2
end

L5_1.get_video_views_count = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L3_1.action_settings
  L1_2 = L1_2.twiste_fortune_video_ad_count
  return L1_2
end

L5_1.get_def_video_views_count = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = 5
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 1
  ::lbl_7::
  return L2_2
end

L5_1.get_spin_price = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_tickets
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 + A1_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  L4_2 = A0_2.fortune
  L4_2.tickets = L3_2
end

L5_1.add_tickets = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.fortune
  L1_2 = L1_2.tickets
  return L1_2
end

L5_1.get_tickets = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.exec_time
  L3_2 = 43200
  L4_2 = A0_2.fortune
  L4_2 = L4_2.next_ticket_at
  L4_2 = L4_2 + L3_2
  while L2_2 > L4_2 do
    L4_2 = L4_2 + L3_2
  end
  L5_2 = A0_2.fortune
  L5_2 = L5_2.last_ticket_at
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L2_2 - L5_2
  L7_2 = L7_2 / L3_2
  L6_2 = L6_2(L7_2)
  if 0 < L6_2 then
    L7_2 = A0_2.fortune
    L8_2 = L6_2 * L3_2
    L8_2 = L5_2 + L8_2
    L7_2.last_ticket_at = L8_2
  end
  L7_2 = A0_2.fortune
  L7_2.next_ticket_at = L4_2
end

L5_1.update_ticket_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 43200
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2.fortune
  L4_2 = L4_2.last_ticket_at
  L4_2 = A1_2 - L4_2
  L4_2 = L4_2 / L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.fortune
  L4_2 = L4_2.last_ticket_at
  L5_2 = A0_2.fortune
  L5_2 = L5_2.next_ticket_at
  if L4_2 == L5_2 then
    L3_2 = L3_2 + 1
  end
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = L3_1.action_settings
  L5_2 = L5_2.twiste_max_free_tickets
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L5_1.get_free_tickets_count = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.fortune
  L2_2 = L2_2.next_ticket_at
  L2_2 = A1_2 >= L2_2
  return L2_2
end

L5_1.free_ticket_ready = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.fortune
  L1_2 = L1_2.next_ticket_at
  return L1_2
end

L5_1.next_free_ticket_at = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.twiste_choose
  L2_2 = L2_2.start_id
  L3_2 = L3_1.twiste_choose
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = setmetatable
    L5_2 = {}
    L6_2 = L3_2.main_skin
    L5_2.id = L6_2
    L6_2 = {}
    L6_2.__index = A1_2
    return L4_2(L5_2, L6_2)
  end
  return A1_2
end

L5_1.fill_main_reward = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = nil
  L3_2 = {}
  L4_2 = L3_1.action_settings
  L4_2 = L4_2.twiste_fortune_count
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L3_1.twiste_fortune_rewards
  L7_2 = L7_2.by_num_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.quality
    if L11_2 == 3 then
      L12_2 = A0_2
      L11_2 = A0_2.fill_main_reward
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L2_2 = L11_2
    elseif L4_2 > L5_2 then
      L5_2 = L5_2 + 1
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L1_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L1_2
  L7_2 = L2_2
  return L6_2, L7_2
end

L5_1.get_fortune_show_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L5_2 = A0_2
  L4_2 = A0_2.add_tickets
  L6_2 = -1 * A2_2
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = A0_2.fortune
  L6_2 = L6_2.index
  L7_2 = A0_2.fortune
  L7_2 = L7_2.seed
  L8_2 = 100500 * L6_2
  L7_2 = L7_2 + L8_2
  L9_2 = A0_2
  L8_2 = A0_2.build_drop_list
  L10_2 = L7_2
  L11_2 = L6_2 == 0
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2.fortune
  L9_2 = L9_2.rotation
  L10_2 = A0_2.fortune
  L10_2 = L10_2.full_rotation
  L11_2 = L3_1.action_settings
  L11_2 = L11_2.twiste_fortune_unic
  L12_2 = 1
  L13_2 = A2_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L10_2 = L10_2 + 1
    if L10_2 == L11_2 then
      L16_2 = nil
      L17_2 = L3_1.twiste_fortune_rewards
      L17_2 = L17_2.by_num_sorted
      L17_2 = #L17_2
      L18_2 = L17_2
      L19_2 = 1
      L20_2 = -1
      for L21_2 = L18_2, L19_2, L20_2 do
        L22_2 = L3_1.twiste_fortune_rewards
        L22_2 = L22_2.by_num_sorted
        L22_2 = L22_2[L21_2]
        L23_2 = L22_2.quality
        if L23_2 == 3 then
          L24_2 = A0_2
          L23_2 = A0_2.fill_main_reward
          L25_2 = L22_2
          L23_2 = L23_2(L24_2, L25_2)
          L16_2 = L23_2
          break
        end
      end
      if not L16_2 then
        L18_2 = A3_2.throw
        L19_2 = "no unic reward"
        L18_2(L19_2)
      end
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L4_2
      L20_2 = L16_2
      L18_2(L19_2, L20_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L5_2
      L20_2 = L16_2.num
      L18_2(L19_2, L20_2)
    else
      L9_2 = L9_2 + 1
      L16_2 = L8_2[L9_2]
      if not L16_2 then
        L6_2 = L6_2 + 1
        L16_2 = A0_2.fortune
        L16_2.index = L6_2
        L16_2 = A0_2.fortune
        L17_2 = A1_2.exec_time
        L16_2.seed = L17_2
        L16_2 = A0_2.fortune
        L16_2 = L16_2.seed
        L17_2 = 100500 * L6_2
        L7_2 = L16_2 + L17_2
        L17_2 = A0_2
        L16_2 = A0_2.build_drop_list
        L18_2 = L7_2
        L19_2 = L6_2 == 0
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L8_2 = L16_2
        L9_2 = 1
      end
      L16_2 = L8_2[L9_2]
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L4_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L5_2
      L19_2 = L16_2.num
      L17_2(L18_2, L19_2)
    end
  end
  L12_2 = A0_2.fortune
  L12_2.rotation = L9_2
  L12_2 = A0_2.fortune
  L12_2.full_rotation = L10_2
  A3_2.fortune_rewards = L5_2
  L13_2 = A0_2
  L12_2 = A0_2.take_reward_from_list
  L14_2 = A1_2
  L15_2 = A3_2
  L16_2 = L4_2
  L17_2 = "twiste_fortune"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
end

L5_1.collect_fortune_roll = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = {}
  A2_2.stat_rewards = L5_2
  L5_2 = L2_1.take_reward_from_list
  L6_2 = L5_1
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L5_1.take_reward_from_list = L7_1
L7_1 = {}
L8_1 = "common"
L9_1 = "improved"
L10_1 = "super"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A2_2.rewards
  if not L5_2 then
    L5_2 = {}
  end
  L5_2 = #L5_2
  L6_2 = A2_2.chests_rewards
  if not L6_2 then
    L6_2 = {}
  end
  L6_2 = #L6_2
  L7_2 = L2_1.take_one_reward
  L8_2 = L5_1
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A2_2.stat_rewards
  if L7_2 then
    L7_2 = A3_2.quality
    L7_2 = L7_1[L7_2]
    L8_2 = A2_2.stat_rewards
    L8_2 = L8_2[L7_2]
    if not L8_2 then
      L8_2 = A2_2.stat_rewards
      L9_2 = {}
      L8_2[L7_2] = L9_2
    end
    L8_2 = L5_2 + 1
    L9_2 = A2_2.rewards
    L9_2 = #L9_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.stat_rewards
      L13_2 = L13_2[L7_2]
      L14_2 = A2_2.rewards
      L14_2 = L14_2[L11_2]
      L12_2(L13_2, L14_2)
    end
    L8_2 = L6_2 + 1
    L9_2 = A2_2.chests_rewards
    L9_2 = #L9_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.stat_rewards
      L13_2 = L13_2[L7_2]
      L14_2 = A2_2.chests_rewards
      L14_2 = L14_2[L11_2]
      L12_2(L13_2, L14_2)
    end
  end
end

L5_1.take_one_reward = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L3_1.twiste_fortune_rewards
  L3_2 = L3_2.by_num_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.quality
    L7_2 = L1_2[L7_2]
    if not L7_2 then
      L7_2 = L6_2.quality
      L8_2 = {}
      L1_2[L7_2] = L8_2
    end
    L7_2 = 1
    L8_2 = L6_2.used
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L6_2.quality
      L12_2 = L1_2[L12_2]
      L13_2 = L6_2
      L11_2(L12_2, L13_2)
    end
  end
  return L1_2
end

L5_1.get_fortune_reward_variants = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A0_2
  L3_2 = A0_2.get_fortune_reward_variants
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.action_settings
  L4_2 = L4_2.twiste_fortune_count
  L5_2 = L3_1.action_settings
  L5_2 = L5_2.twiste_fortune_count_common
  L6_2 = L4_2 - L5_2
  L7_2 = L1_1
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = {}
  L10_2 = 1
  L11_2 = L4_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L9_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L10_2 = L0_1.copy_list
  L11_2 = L3_2[1]
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.copy_list
  L12_2 = L3_2[2]
  L11_2 = L11_2(L12_2)
  L12_2 = 1
  L13_2 = L5_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L17_2 = L7_2
    L16_2 = L7_2.random
    L18_2 = 1
    L19_2 = #L9_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L18_2 = L7_2
    L17_2 = L7_2.random
    L19_2 = 1
    L20_2 = #L10_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L18_2 = L9_2[L16_2]
    L19_2 = L10_2[L17_2]
    L8_2[L18_2] = L19_2
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L9_2
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L10_2
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
  end
  L12_2 = {}
  L13_2 = 1
  L14_2 = L6_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L18_2 = L7_2
    L17_2 = L7_2.random
    L19_2 = 1
    L20_2 = #L9_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L19_2 = L7_2
    L18_2 = L7_2.random
    L20_2 = 1
    L21_2 = #L11_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L9_2[L17_2]
    L20_2 = L11_2[L18_2]
    L8_2[L19_2] = L20_2
    L19_2 = table
    L19_2 = L19_2.insert
    L20_2 = L12_2
    L21_2 = L9_2[L17_2]
    L19_2(L20_2, L21_2)
    L19_2 = table
    L19_2 = L19_2.remove
    L20_2 = L9_2
    L21_2 = L17_2
    L19_2(L20_2, L21_2)
    L19_2 = table
    L19_2 = L19_2.remove
    L20_2 = L11_2
    L21_2 = L18_2
    L19_2(L20_2, L21_2)
  end
  L13_2 = 1
  L14_2 = L4_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = assert
    L18_2 = L8_2[L16_2]
    L17_2(L18_2)
  end
  if A2_2 then
    L13_2 = L3_1.action_settings
    L13_2 = L13_2.twiste_fortune_best_place
    L14_2 = false
    L15_2 = ipairs
    L16_2 = L12_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      if L19_2 <= L13_2 then
        L14_2 = true
        break
      end
    end
    if not L14_2 then
      L15_2 = L6_1
      L16_2 = L8_2
      L17_2 = L12_2[1]
      L19_2 = L7_2
      L18_2 = L7_2.random
      L20_2 = 1
      L21_2 = L13_2
      L18_2, L19_2, L20_2, L21_2 = L18_2(L19_2, L20_2, L21_2)
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    end
  end
  L13_2 = L8_2
  L14_2 = L3_2
  return L13_2, L14_2
end

L5_1.build_drop_list = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.fortune
  L1_2 = L1_2.full_rotation
  L2_2 = L3_1.action_settings
  L2_2 = L2_2.twiste_fortune_unic
  L3_2 = L1_2 >= L2_2
  return L3_2
end

L5_1.main_fortune_reward_is_taken = L8_1
return L5_1
