local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.drop"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.add_resource
  L5_2 = "gold"
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L3_1.add_gold = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.add_resource
  L5_2 = "elixir"
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L3_1.add_elixir = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.add_resource
  L5_2 = "relic_coins"
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L3_1.add_relic_coins = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2[A1_2]
  L3_2 = L0_1.season_bank_settings
  L3_2 = L3_2.by_resource_type
  L3_2 = L3_2[A1_2]
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L3_2.percent
  L5_2 = L2_2 * L5_2
  L5_2 = L5_2 / 100
  return L4_2(L5_2)
end

L3_1.get_resource = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.parent
  L5_2 = L4_2
  L4_2 = L4_2.is_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = L0_1.season_bank_settings
  L4_2 = L4_2.by_resource_type
  L4_2 = L4_2[A1_2]
  L5_2 = math
  L5_2 = L5_2.floor
  L7_2 = A0_2
  L6_2 = A0_2.get_capacity
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.percent
  L7_2 = 100 / L7_2
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L5_2
  L8_2 = A0_2[A1_2]
  L8_2 = L8_2 + A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2[A1_2] = L6_2
end

L3_1.add_resource = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.perks
    L4_2 = L3_2
    L3_2 = L3_2.get
    L5_2 = "bank_capacity"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2.level
  end
  L4_2 = L0_1.season_bank_settings
  L4_2 = L4_2.by_resource_type
  L4_2 = L4_2[A1_2]
  if 0 < L3_2 then
    L5_2 = L4_2.levels
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = L4_2.levels
    L7_2 = #L7_2
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.capacity
    if L5_2 then
      goto lbl_26
    end
  end
  L5_2 = L4_2.capacity
  ::lbl_26::
  return L5_2
end

L3_1.get_capacity = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = ipairs
  L3_2 = L0_1.season_bank_settings
  L3_2 = L3_2.by_resource_type_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = assert
    L8_2 = L1_1.currency
    L9_2 = L6_2.resource_type
    L8_2 = L8_2[L9_2]
    L7_2 = L7_2(L8_2)
    L9_2 = A0_2
    L8_2 = A0_2.get_resource
    L10_2 = L6_2.resource_type
    L8_2 = L8_2(L9_2, L10_2)
    if 0 < L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2
      L11_2 = {}
      L12_2 = assert
      L13_2 = L2_1.currency_to_reward_type
      L14_2 = L7_2
      L13_2, L14_2 = L13_2(L14_2)
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.type = L12_2
      L11_2.amount = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L3_1.collect_rewards = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = L0_1.season_bank_settings
  L2_2 = L2_2.by_resource_type_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = assert
    L7_2 = L1_1.currency
    L8_2 = L5_2.resource_type
    L7_2 = L7_2[L8_2]
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_resource
    L9_2 = L5_2.resource_type
    L7_2 = L7_2(L8_2, L9_2)
    if 0 < L7_2 then
      L8_2 = true
      return L8_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.has_resources = L4_1
return L3_1
