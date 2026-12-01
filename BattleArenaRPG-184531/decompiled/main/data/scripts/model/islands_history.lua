local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.structured_data_storage"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = 15
L6_1 = 5

function L7_1(A0_2)
  local L1_2
  L1_2 = L1_1.islands_record
  L1_2 = L1_2.save
  L1_2 = A0_2 == L1_2
  return L1_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "string" then
    L1_2 = {}
    return L1_2
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2
  L4_2 = "(%d+):(%d+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = {}
    L10_2 = tonumber
    L11_2 = L5_2
    L10_2 = L10_2(L11_2)
    L9_2.type = L10_2
    L10_2 = tonumber
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L9_2.amount = L10_2
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "string" then
    L1_2 = nil
    return L1_2
  end
  return A0_2
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2.type
    L10_2 = ":"
    L11_2 = L6_2.amount
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = L1_2
  L4_2 = ";"
  return L2_2(L3_2, L4_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L7_2.type
    L9_2 = L2_2[L9_2]
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = L7_2.amount
    L9_2 = L9_2 + L10_2
    L2_2[L8_2] = L9_2
  end
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L7_2.type
    L9_2 = L2_2[L9_2]
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = L7_2.amount
    L9_2 = L9_2 + L10_2
    L2_2[L8_2] = L9_2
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
    L11_2.type = L7_2
    L11_2.amount = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.type
    L3_3 = A1_3.type
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  return L3_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.at
  L3_2 = A1_2.at
  L2_2 = L2_2 > L3_2
  return L2_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = A0_2.user_level
  L1_2.level = L2_2
  L2_2 = A0_2.user_vip_level
  L1_2.vip_level = L2_2
  L2_2 = A0_2.user_avatar
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "string" then
    L3_2 = L3_1.decode_string
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L1_2.avatar = L3_2
  end
  L3_2 = A0_2.user_name
  L4_2 = type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "string" then
    L4_2 = L3_1.decode_string
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L1_2.name = L4_2
  end
  return L1_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.name
  if L2_2 then
    L2_2 = L3_1.encode_string
    L3_2 = A1_2.name
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = 0
  ::lbl_10::
  A0_2.user_name = L2_2
  L2_2 = A1_2.level
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.user_level = L2_2
  L2_2 = A1_2.vip_level
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.user_vip_level = L2_2
  L2_2 = A1_2.avatar
  if L2_2 then
    L2_2 = L3_1.encode_string
    L3_2 = A1_2.avatar
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_30
    end
  end
  L2_2 = 0
  ::lbl_30::
  A0_2.user_avatar = L2_2
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L7_1
    L8_2 = L6_2.type
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = {}
      L10_2 = tonumber
      L11_2 = L5_2
      L10_2 = L10_2(L11_2)
      L9_2.id = L10_2
      L10_2 = L6_2.at
      L9_2.at = L10_2
      L10_2 = L6_2.type
      L9_2.type = L10_2
      L10_2 = L9_1
      L11_2 = L6_2.user_uid
      L10_2 = L10_2(L11_2)
      L9_2.uid = L10_2
      L10_2 = L13_1
      L11_2 = L6_2
      L10_2 = L10_2(L11_2)
      L9_2.user = L10_2
      L10_2 = L8_1
      L11_2 = L6_2.loot
      L10_2 = L10_2(L11_2)
      L9_2.rewards = L10_2
      L10_2 = L6_2.answered
      L10_2 = L10_2 ~= 0
      L9_2.answered = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L4_2 = L12_1
  L2_2(L3_2, L4_2)
  return L1_2
end

L4_1.get_defend_events = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L7_1
    L8_2 = L6_2.type
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = {}
      L10_2 = tonumber
      L11_2 = L5_2
      L10_2 = L10_2(L11_2)
      L9_2.id = L10_2
      L10_2 = L6_2.at
      L9_2.at = L10_2
      L10_2 = L6_2.type
      L9_2.type = L10_2
      L10_2 = L9_1
      L11_2 = L6_2.user_uid
      L10_2 = L10_2(L11_2)
      L9_2.uid = L10_2
      L10_2 = L13_1
      L11_2 = L6_2
      L10_2 = L10_2(L11_2)
      L9_2.user = L10_2
      L10_2 = L8_1
      L11_2 = L6_2.loot
      L10_2 = L10_2(L11_2)
      L9_2.rewards = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L4_2 = L12_1
  L2_2(L3_2, L4_2)
  return L1_2
end

L4_1.get_loot_events = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_resource_record
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.create_record
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  L4_2 = L11_1
  L5_2 = A2_2
  L6_2 = L8_1
  L7_2 = L3_2.loot
  L6_2, L7_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.at = A1_2
  L5_2 = L1_1.islands_record
  L5_2 = L5_2.resource
  L3_2.type = L5_2
  L5_2 = L10_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L3_2.loot = L5_2
end

L4_1.on_mine_collected = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.attacked_at
  L3_2 = A1_2.revenge
  if not L3_2 then
    L3_2 = A1_2.win
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_attack_record
      L5_2 = A1_2.attacked_at
      L6_2 = A1_2.attacker_uid
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if not L3_2 then
        L5_2 = A0_2
        L4_2 = A0_2.create_record
        L4_2 = L4_2(L5_2)
        L3_2 = L4_2
        L4_2 = A1_2.attacked_at
        L3_2.at = L4_2
        L4_2 = A1_2.attacker_uid
        L3_2.user_uid = L4_2
        L4_2 = L14_1
        L5_2 = L3_2
        L6_2 = A1_2.attacker
        L4_2(L5_2, L6_2)
      end
      L4_2 = {}
      L5_2 = A0_2.root
      L5_2 = L5_2.islands
      L6_2 = A1_2.place_id
      L5_2 = L5_2[L6_2]
      L6_2 = L5_2
      L5_2 = L5_2.get_reward_type
      L5_2 = L5_2(L6_2)
      L4_2.type = L5_2
      L5_2 = A1_2.conquered
      L4_2.amount = L5_2
      L5_2 = L4_2.type
      if L5_2 then
        L5_2 = L1_1.islands_record
        L5_2 = L5_2.looted
        L3_2.type = L5_2
        L5_2 = L11_1
        L6_2 = {}
        L7_2 = L4_2
        L6_2[1] = L7_2
        L7_2 = L8_1
        L8_2 = L3_2.loot
        L7_2, L8_2 = L7_2(L8_2)
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = L10_1
        L7_2 = L5_2
        L6_2 = L6_2(L7_2)
        L3_2.loot = L6_2
      end
    else
      L4_2 = A0_2
      L3_2 = A0_2.get_attack_record
      L5_2 = A1_2.attacked_at
      L6_2 = A1_2.attacker_uid
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if not L3_2 then
        L5_2 = A0_2
        L4_2 = A0_2.create_record
        L4_2 = L4_2(L5_2)
        L5_2 = L1_1.islands_record
        L5_2 = L5_2.save
        L4_2.type = L5_2
        L5_2 = A1_2.attacked_at
        L4_2.at = L5_2
        L5_2 = A1_2.attacker_uid
        L4_2.user_uid = L5_2
        L5_2 = L14_1
        L6_2 = L4_2
        L7_2 = A1_2.attacker
        L5_2(L6_2, L7_2)
      end
    end
  else
    L3_2 = A1_2.win
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_revenge_record
      L5_2 = A1_2.attacked_at
      L6_2 = A1_2.attacker_uid
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if not L3_2 then
        L5_2 = A0_2
        L4_2 = A0_2.create_record
        L4_2 = L4_2(L5_2)
        L3_2 = L4_2
        L4_2 = A1_2.attacked_at
        L3_2.at = L4_2
        L4_2 = L1_1.islands_record
        L4_2 = L4_2.revenge_looted
        L3_2.type = L4_2
        L4_2 = A1_2.attacker_uid
        L3_2.user_uid = L4_2
        L4_2 = L14_1
        L5_2 = L3_2
        L6_2 = A1_2.attacker
        L4_2(L5_2, L6_2)
      end
      L4_2 = {}
      L5_2 = A0_2.root
      L5_2 = L5_2.islands
      L6_2 = A1_2.place_id
      L5_2 = L5_2[L6_2]
      L6_2 = L5_2
      L5_2 = L5_2.get_reward_type
      L5_2 = L5_2(L6_2)
      L4_2.type = L5_2
      L5_2 = A1_2.conquered
      L4_2.amount = L5_2
      L5_2 = L4_2.type
      if L5_2 then
        L5_2 = L11_1
        L6_2 = {}
        L7_2 = L4_2
        L6_2[1] = L7_2
        L7_2 = L8_1
        L8_2 = L3_2.loot
        L7_2, L8_2 = L7_2(L8_2)
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = L10_1
        L7_2 = L5_2
        L6_2 = L6_2(L7_2)
        L3_2.loot = L6_2
      end
    end
  end
end

L4_1.on_mine_attacked = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L6_2 = A0_2
  L5_2 = A0_2.create_record
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.islands_record
  L6_2 = L6_2.attack
  L5_2.type = L6_2
  L5_2.at = A1_2
  L5_2.user_uid = A2_2
  L6_2 = L14_1
  L7_2 = L5_2
  L8_2 = A4_2
  L6_2(L7_2, L8_2)
  L6_2 = L10_1
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  L5_2.loot = L6_2
end

L4_1.on_enemy_looted = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_revenge_answer_record
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.answered
    if L4_2 ~= 0 then
      L4_2 = false
      return L4_2
    end
    L3_2.answered = 1
    L4_2 = true
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L4_1.on_revenge_to_user = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L5_2 = A0_2.get_revenge_attack_record
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.create_record
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
    L5_2.at = A1_2
    if A4_2 then
      L6_2 = L14_1
      L7_2 = L5_2
      L8_2 = A4_2
      L6_2(L7_2, L8_2)
    end
    L5_2.user_uid = A2_2
  end
  L6_2 = L1_1.islands_record
  L6_2 = L6_2.revenge
  L5_2.type = L6_2
  L6_2 = L10_1
  L7_2 = L11_1
  L8_2 = A3_2
  L9_2 = L8_1
  L10_2 = L5_2.loot
  L9_2, L10_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L5_2.loot = L6_2
end

L4_1.on_revenge_looted = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_1
    L9_2 = L7_2.type
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = {}
      L10_2.key = L6_2
      L11_2 = L7_2.at
      L10_2.at = L11_2
      L8_2(L9_2, L10_2)
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = {}
      L10_2.key = L6_2
      L11_2 = L7_2.at
      L10_2.at = L11_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.clean_old_keys
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.clean_old_keys
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L4_1.clean_old = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.at
  L3_2 = A1_2.at
  if L2_2 == L3_2 then
    L2_2 = tonumber
    L3_2 = A0_2.key
    L2_2 = L2_2(L3_2)
    L3_2 = tonumber
    L4_2 = A1_2.key
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 < L3_2
    return L2_2
  end
  L2_2 = A0_2.at
  L3_2 = A1_2.at
  L2_2 = L2_2 < L3_2
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "clean_old"
  L4_2 = #A1_2
  L2_2(L3_2, L4_2)
  L2_2 = #A1_2
  L3_2 = L5_1
  if L2_2 >= L3_2 then
    L2_2 = table
    L2_2 = L2_2.sort
    L3_2 = A1_2
    L4_2 = L15_1
    L2_2(L3_2, L4_2)
    L2_2 = #A1_2
    L3_2 = L5_1
    L2_2 = L2_2 - L3_2
    L2_2 = L2_2 + 1
    L3_2 = L6_1
    if L2_2 > L3_2 then
      L2_2 = L6_1
    end
    L3_2 = 1
    L4_2 = L2_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A1_2[L6_2]
      L7_2 = L7_2.key
      L7_2 = A0_2[L7_2]
      L9_2 = A0_2
      L8_2 = A0_2.is_active_attack
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.clear
        L8_2(L9_2)
      end
    end
  end
end

L4_1.clean_old_keys = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.user_uid
  L3_2 = A0_2.root
  L3_2 = L3_2.islands
  L4_2 = L3_2.attack
  L4_2 = L4_2.uid
  L4_2 = L4_2 == L2_2
  return L4_2
end

L4_1.is_active_attack = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "create_record"
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.clean_old
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_free_id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2[L1_2]
  return L2_2
end

L4_1.create_record = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 1
  while true do
    L2_2 = A0_2[L1_2]
    L2_2 = L2_2.type
    L3_2 = L1_1.islands_record
    L3_2 = L3_2.none
    if L2_2 == L3_2 then
      break
    end
    L1_2 = L1_2 + 1
  end
  return L1_2
end

L4_1.get_free_id = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.type
    L8_2 = L1_1.islands_record
    L8_2 = L8_2.resource
    if L7_2 == L8_2 then
      L7_2 = L6_2.at
      if L7_2 == A1_2 then
        return L6_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_resource_record = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = nil
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = log
    L10_2 = L10_2.debug
    L11_2 = "process record for uid"
    L12_2 = A2_2
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L9_2.type
    L11_2 = L1_1.islands_record
    L11_2 = L11_2.save
    if L10_2 ~= L11_2 then
      L10_2 = L9_2.type
      L11_2 = L1_1.islands_record
      L11_2 = L11_2.looted
      if L10_2 ~= L11_2 then
        goto lbl_45
      end
    end
    L10_2 = L9_2.user_uid
    if L10_2 == A2_2 then
      L10_2 = log
      L10_2 = L10_2.debug
      L11_2 = "found record for uid"
      L12_2 = A2_2
      L13_2 = L8_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = L9_2.at
      L10_2 = A1_2 - L10_2
      if 0 <= L10_2 then
        L11_2 = L2_1.islands_settings
        L11_2 = L11_2.attack_time
        if L10_2 < L11_2 and L3_2 > L10_2 then
          L3_2 = L10_2
          L4_2 = L9_2
        end
      end
    end
    ::lbl_45::
  end
  return L4_2
end

L4_1.get_attack_record = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = nil
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.islands_record
    L11_2 = L11_2.revenge_looted
    if L10_2 == L11_2 then
      L10_2 = L9_2.user_uid
      if L10_2 == A2_2 then
        L10_2 = L9_2.at
        L10_2 = A1_2 - L10_2
        if 0 <= L10_2 then
          L11_2 = L2_1.islands_settings
          L11_2 = L11_2.attack_time
          if L10_2 < L11_2 and L3_2 > L10_2 then
            L3_2 = L10_2
            L4_2 = L9_2
          end
        end
      end
    end
  end
  return L4_2
end

L4_1.get_revenge_record = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = nil
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.islands_record
    L11_2 = L11_2.revenge
    if L10_2 == L11_2 then
      L10_2 = L9_2.user_uid
      if L10_2 == A2_2 then
        L10_2 = L9_2.at
        L10_2 = A1_2 - L10_2
        if 0 <= L10_2 then
          L11_2 = L2_1.islands_settings
          L11_2 = L11_2.attack_time
          if L10_2 < L11_2 and L3_2 > L10_2 then
            L3_2 = L10_2
            L4_2 = L9_2
          end
        end
      end
    end
  end
  return L4_2
end

L4_1.get_revenge_attack_record = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.type
    L8_2 = L1_1.islands_record
    L8_2 = L8_2.looted
    if L7_2 ~= L8_2 then
      L7_2 = L6_2.type
      L8_2 = L1_1.islands_record
      L8_2 = L8_2.save
      if L7_2 ~= L8_2 then
        goto lbl_19
      end
    end
    L7_2 = L6_2.user_uid
    if L7_2 == A1_2 then
      return L6_2
    end
    ::lbl_19::
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_revenge_answer_record = L16_1
return L4_1
