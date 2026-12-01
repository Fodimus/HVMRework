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
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.actions.timetable_base"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.name = "choice_pet"

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2.stone_id
  if L4_2 == 0 then
    L5_2 = A2_2.throw
    L6_2 = "not found stone_id for purchase"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[choice_pet]: action not active"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_reward_by_stone
  L8_2 = L4_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = L6_2.stone_amount
    if L7_2 then
      L7_2 = L6_2.stone_amount
      if 0 < L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A2_2.rewards
        L9_2 = {}
        L10_2 = L2_1.reward_type
        L10_2 = L10_2.item
        L9_2.type = L10_2
        L9_2.id = L4_2
        L10_2 = L6_2.stone_amount
        L9_2.amount = L10_2
        L7_2(L8_2, L9_2)
      end
    end
    L7_2 = L6_2.fragment_amount
    if L7_2 then
      L7_2 = L6_2.fragment_amount
      if 0 < L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A2_2.rewards
        L9_2 = {}
        L10_2 = L2_1.reward_type
        L10_2 = L10_2.pet_fragments
        L9_2.type = L10_2
        L10_2 = L6_2.fragment_amount
        L9_2.amount = L10_2
        L7_2(L8_2, L9_2)
      end
    end
    L7_2 = L6_2.gems_amount
    if L7_2 then
      L7_2 = L6_2.gems_amount
      if 0 < L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A2_2.rewards
        L9_2 = {}
        L10_2 = L2_1.reward_type
        L10_2 = L10_2.gems
        L9_2.type = L10_2
        L10_2 = A1_2.ds
        L10_2 = L10_2.user
        L11_2 = L10_2
        L10_2 = L10_2.get_vip_bonus_gems
        L12_2 = L6_2.gems_amount
        L10_2 = L10_2(L11_2, L12_2)
        L9_2.amount = L10_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  A0_2.stone_id = 0
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.choice_pet_global_time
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

L3_1.get_local_time = L4_1

function L4_1(A0_2, A1_2)
  A0_2.stone_id = A1_2
end

L3_1.set_stone_id = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.def
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.pets
      if L3_2 then
        L3_2 = L2_2.def
        L3_2 = L3_2.pets
        L3_2 = L3_2.by_num_sorted
        return L3_2
      end
    end
  end
  L3_2 = {}
  return L3_2
end

L3_1.get_reward_data = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_reward_data
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.stone_id
    if L9_2 == A1_2 then
      return L8_2
    end
  end
  L4_2 = nil
  return L4_2
end

L3_1.get_reward_by_stone = L4_1
return L3_1
