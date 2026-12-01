local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.simple"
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
L5_1.name = "vip_cache"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L1_2.level = 1
  L2_2 = A0_2.name
  L1_2.name = L2_2
  L1_2.window = "actions"
  return L1_2
end

L5_1.get_def = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_finish_time
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = A0_2.name
    L6_2.name = L7_2
    L6_2.def = L5_2
    L6_2.mul = 1
    L6_2.active = true
    L7_2 = A0_2.start_at
    L6_2.start_at = L7_2
    L6_2.end_at = L4_2
    return L6_2
  else
    L4_2 = {}
    L5_2 = A0_2.name
    L4_2.name = L5_2
    L5_2 = {}
    L4_2.def = L5_2
    L4_2.mul = 1
    L4_2.active = false
    return L4_2
  end
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.start_at = A1_2
  A0_2.variant = A3_2
  A0_2.rewards = 0
end

L5_1.start = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    return
  end
  L4_2 = L1_1.donate
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A2_2]
  L5_2 = L4_2.type
  L6_2 = L3_1.donate_type
  L6_2 = L6_2.vip_cache
  if L5_2 == L6_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_associated_action
  L7_2 = A1_2
  L8_2 = A3_2
  L9_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_2.price
  if not L5_2 then
    return
  end
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L1_1.action_settings
  L7_2 = L7_2.vip_cache_variant
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1.vip_cache
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L4_2.price
      L13_2 = L11_2.price_from
      if L12_2 >= L13_2 then
        L12_2 = L11_2.price_to
        if L12_2 then
          L12_2 = L4_2.price
          L13_2 = L11_2.price_to
          if not (L12_2 < L13_2) then
            goto lbl_53
          end
        end
        L5_2 = L10_2
        break
      end
    end
    ::lbl_53::
  end
  if not L5_2 then
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_data
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2.root
    L7_2 = L7_2.donate
    L8_2 = L6_2.donate_id
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.last_purchased_at
    L8_2 = A0_2.start_at
    if L7_2 > L8_2 then
      L8_2 = L1_1.action_settings
      L5_2 = L8_2.vip_cache_donater_variant
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.start
  L9_2 = A3_2
  L10_2 = A1_2
  L11_2 = L5_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L5_1.try_start = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.event_cache
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.event_cache_win
  L7_2 = A1_2
  L6_2 = A1_2.get_platform
  L6_2 = L6_2(L7_2)
  if L6_2 == "winrt" then
    L6_2 = L5_2.baseclass
    L6_2 = L6_2.baseclass
    L6_2 = L6_2.get_info
    L7_2 = L5_2
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2 = L6_2.active
    if L6_2 then
      L6_2 = false
      return L6_2
    end
  end
  L6_2 = true
  return L6_2
end

L5_1.check_associated_action = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.action_settings
  L1_2 = L1_2.vip_cache_time
  L2_2 = A0_2.start_at
  L2_2 = L2_2 + L1_2
  return L2_2
end

L5_1.get_finish_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.start_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.start_at
  if A1_2 < L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_data
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L4_2 = L2_2.donate_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.last_purchased_at
  L5_2 = A0_2.start_at
  if L4_2 > L5_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_finish_time
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2 <= L4_2
  return L5_2
end

L5_1.is_active = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.vip_cache
  L1_2 = L1_2.by_id
  L2_2 = A0_2.variant
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_data = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L5_2 = A0_2
  L4_2 = A0_2.get_data
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[vip_cache] not found action data: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_rewards
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[vip_cache] not found action rewards: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    return
  end
  L6_2 = L4_2.rewards
  L6_2 = L6_2.rewards
  L6_2 = L6_2.by_n
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.n
    L12_2 = L6_2[L12_2]
    if L12_2 then
      L13_2 = L12_2.type
      L14_2 = L3_1.extra_reward_type
      L14_2 = L14_2.rune_rnd
      if L13_2 == L14_2 then
        L13_2 = tonumber
        L14_2 = L12_2.tag
        L13_2 = L13_2(L14_2)
        L14_2 = L4_1.get_rnd_runes
        L15_2 = A1_2
        L16_2 = L13_2
        L17_2 = L12_2.amount
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L15_2 = ipairs
        L16_2 = L14_2
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = A2_2.rewards
          L22_2 = {}
          L23_2 = L3_1.reward_type
          L23_2 = L23_2.rune
          L22_2.type = L23_2
          L23_2 = L19_2.id
          L22_2.id = L23_2
          L22_2.level = 1
          L23_2 = L19_2.amount
          L22_2.amount = L23_2
          L20_2(L21_2, L22_2)
        end
        L15_2 = L4_1.register_rnd_runes
        L16_2 = A2_2
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      else
        L13_2 = L12_2.type
        L14_2 = L3_1.extra_reward_type
        L14_2 = L14_2.item
        if L13_2 == L14_2 then
          L13_2 = L12_2.tag
          if L13_2 then
            L13_2 = L12_2.tag
            if L13_2 ~= "" then
              L13_2 = L11_2.item_id
              if L13_2 then
                L13_2 = table
                L13_2 = L13_2.insert
                L14_2 = A2_2.rewards
                L15_2 = {}
                L16_2 = L3_1.reward_type
                L16_2 = L16_2.item
                L15_2.type = L16_2
                L16_2 = L11_2.item_id
                L15_2.id = L16_2
                L16_2 = L12_2.amount
                L15_2.amount = L16_2
                L13_2(L14_2, L15_2)
              end
          end
        end
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A2_2.rewards
          L15_2 = {}
          L16_2 = L12_2.type
          L15_2.type = L16_2
          L16_2 = L12_2.id
          L15_2.id = L16_2
          L16_2 = L12_2.amount
          L15_2.amount = L16_2
          L16_2 = L12_2.tag
          L15_2.tag = L16_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
end

L5_1.do_purchase = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_data
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.slots
    L4_2 = #A1_2
    if L3_2 == L4_2 then
      goto lbl_11
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_11::
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_2.rewards
    L8_2 = L8_2.rewards
    L8_2 = L8_2.by_n
    L9_2 = L7_2.n
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L9_2 = false
      return L9_2
    end
    L9_2 = L8_2.type
    L10_2 = L3_1.reward_type
    L10_2 = L10_2.item
    if L9_2 == L10_2 then
      L9_2 = L8_2.tag
      if L9_2 then
        L9_2 = L8_2.tag
        if L9_2 ~= "" then
          L9_2 = L7_2.i
          if not L9_2 then
            L9_2 = false
            return L9_2
          end
        end
      end
    end
  end
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = L8_2.n
    L12_2 = ":"
    L13_2 = L8_2.i
    if not L13_2 then
      L13_2 = 0
    end
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.concat
  L5_2 = L3_2
  L6_2 = ";"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.rewards = L4_2
  L4_2 = true
  return L4_2
end

L5_1.set_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = type
  L2_2 = A0_2.rewards
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.rewards
    if L1_2 == 0 then
      L1_2 = nil
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.rewards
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
return L5_1
