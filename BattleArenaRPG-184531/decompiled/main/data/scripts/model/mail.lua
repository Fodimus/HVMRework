local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L4_1 = "model.structured_data_storage"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = L3_1.encode_string
L6_1 = L3_1.decode_string

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = type
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "string" then
      L10_2 = L5_1
      L11_2 = L8_2
      L10_2 = L10_2(L11_2)
      L3_2[L7_2] = L10_2
    elseif L9_2 == "number" or L9_2 == "boolean" then
      L3_2[L7_2] = L8_2
    end
  end
  L4_2 = A1_2.text_params
  if L4_2 ~= nil then
    L4_2 = pairs
    L5_2 = A1_2.text_params
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = type
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 == "string" then
        L9_2 = "text_param_"
        L10_2 = L7_2
        L9_2 = L9_2 .. L10_2
        L10_2 = L5_1
        L11_2 = L8_2
        L10_2 = L10_2(L11_2)
        L3_2[L9_2] = L10_2
      else
        L9_2 = "text_param_"
        L10_2 = L7_2
        L9_2 = L9_2 .. L10_2
        L3_2[L9_2] = L8_2
      end
    end
  end
  L4_2 = A1_2.rewards
  if L4_2 ~= nil then
    L4_2 = ipairs
    L5_2 = A1_2.rewards
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = "reward_"
      L10_2 = L7_2
      L11_2 = "_type"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = L8_2.type
      L3_2[L9_2] = L10_2
      L9_2 = "reward_"
      L10_2 = L7_2
      L11_2 = "_id"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = L8_2.id
      if not L10_2 then
        L10_2 = 0
      end
      L3_2[L9_2] = L10_2
      L9_2 = "reward_"
      L10_2 = L7_2
      L11_2 = "_amount"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = L8_2.amount
      if not L10_2 then
        L10_2 = 1
      end
      L3_2[L9_2] = L10_2
      L9_2 = "reward_"
      L10_2 = L7_2
      L11_2 = "_tag"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = L8_2.tag
      if not L10_2 then
        L10_2 = 0
      end
      L3_2[L9_2] = L10_2
      L9_2 = L8_2.variants
      if L9_2 then
        L9_2 = L8_2.variants
        if 1 < L9_2 then
          L9_2 = "reward_"
          L10_2 = L7_2
          L11_2 = "_variants"
          L9_2 = L9_2 .. L10_2 .. L11_2
          L10_2 = L8_2.variants
          L3_2[L9_2] = L10_2
        end
      end
    end
  end
  L4_2 = L3_2.created_at
  if L4_2 == 0 then
    L4_2 = L2_2.exec_time
    L3_2.created_at = L4_2
  end
  L4_2 = L3_2.remove_at
  if L4_2 == 0 then
    L4_2 = A1_2.rewards
    L4_2 = L4_2 ~= nil
    L5_2 = L1_1.settings
    L5_2 = L5_2.mail_lifetime_long
    if not L5_2 then
      L5_2 = 2592000
    end
    L6_2 = L1_1.settings
    L6_2 = L6_2.mail_lifetime
    if not L6_2 then
      L6_2 = 604800
    end
    L7_2 = L5_2 or L7_2
    if not L4_2 or not L5_2 then
      L7_2 = L6_2
    end
    L8_2 = L3_2.created_at
    L8_2 = L8_2 + L7_2
    L3_2.remove_at = L8_2
  end
end

L4_1.setup = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.get_key
  L5_2 = "inbox"
  L6_2 = A0_2.key
  L7_2 = -1
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = L0_1.filter
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = string
    L1_3 = L1_3.match
    L2_3 = A0_3
    L3_3 = "^reward_%d+_type$"
    return L1_3(L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = string
    L9_2 = L9_2.match
    L10_2 = L8_2
    L11_2 = "%d+"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = "reward_"
    L11_2 = L9_2
    L12_2 = "_type"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L10_2 = A0_2[L10_2]
    if L10_2 ~= 0 then
      L10_2 = tostring
      L11_2 = "reward_"
      L12_2 = L9_2
      L13_2 = "_tag"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L11_2 = A0_2[L11_2]
      L10_2 = L10_2(L11_2)
      if L10_2 == "0" then
        L10_2 = nil
      end
      L11_2 = tonumber
      L12_2 = "reward_"
      L13_2 = L9_2
      L14_2 = "_variants"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L12_2 = A0_2[L12_2]
      L11_2 = L11_2(L12_2)
      if L11_2 == 0 or L11_2 == 1 then
        L11_2 = nil
      end
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L1_2
      L14_2 = {}
      L15_2 = "reward_"
      L16_2 = L9_2
      L17_2 = "_id"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L15_2 = A0_2[L15_2]
      L14_2.id = L15_2
      L15_2 = "reward_"
      L16_2 = L9_2
      L17_2 = "_type"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L15_2 = A0_2[L15_2]
      L14_2.type = L15_2
      L14_2.tag = L10_2
      L15_2 = "reward_"
      L16_2 = L9_2
      L17_2 = "_amount"
      L15_2 = L15_2 .. L16_2 .. L17_2
      L15_2 = A0_2[L15_2]
      L14_2.amount = L15_2
      L14_2.variants = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  return L1_2
end

L4_1.get_rewards = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" and A0_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = L6_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = string
    L7_2 = L7_2.match
    L8_2 = L5_2
    L9_2 = "^text_param_(.*)"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = type
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      if L8_2 == "string" then
        L8_2 = L6_1
        L9_2 = L6_2
        L8_2 = L8_2(L9_2)
        L1_2[L7_2] = L8_2
      else
        L1_2[L7_2] = L6_2
      end
    end
  end
  return L1_2
end

L4_1.get_text_params = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.created_at
  L1_2.created_at = L2_2
  L2_2 = L7_1
  L3_2 = A0_2.sender
  L2_2 = L2_2(L3_2)
  L1_2.sender = L2_2
  L2_2 = L7_1
  L3_2 = A0_2.title
  L2_2 = L2_2(L3_2)
  L1_2.title = L2_2
  L2_2 = A0_2.type
  L1_2.type = L2_2
  L2_2 = L7_1
  L3_2 = A0_2.text
  L2_2 = L2_2(L3_2)
  L1_2.text = L2_2
  L2_2 = A0_2.accept_action
  L1_2.accept_action = L2_2
  L2_2 = A0_2.remove_at
  L1_2.remove_at = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_text_params
  L2_2 = L2_2(L3_2)
  L1_2.text_params = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L2_2 = L2_2(L3_2)
  L1_2.rewards = L2_2
  L2_2 = tonumber
  L3_2 = A0_2.key
  L2_2 = L2_2(L3_2)
  L1_2.id = L2_2
  return L1_2
end

L4_1.dump = L8_1
return L4_1
