local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.type
  if L2_2 == 0 then
    L2_2 = L0_1.islands_mining_state
    L2_2 = L2_2.none
    return L2_2
  end
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = L0_1.islands_mining_state
    L2_2 = L2_2.empty
    return L2_2
  end
  L2_2 = A0_2.started_at
  L2_2 = A1_2 - L2_2
  if L2_2 < 0 then
    L3_2 = L0_1.islands_mining_state
    L3_2 = L3_2.active
    return L3_2
  end
  L3_2 = L1_1.islands_settings
  L3_2 = L3_2.mining_time
  if L2_2 < L3_2 then
    L3_2 = L0_1.islands_mining_state
    L3_2 = L3_2.active
    return L3_2
  end
  L3_2 = L0_1.islands_mining_state
  L3_2 = L3_2.finished
  return L3_2
end

L4_1.get_state = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.islands_mining_state
  L3_2 = L3_2.finished
  if L2_2 == L3_2 then
    L3_2 = true
    return L3_2
  else
    L3_2 = L0_1.islands_mining_state
    L3_2 = L3_2.active
    if L2_2 == L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.is_timeout
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A0_2
      L3_2 = A0_2.has_ressources
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.has_keys
        L5_2 = A1_2
        L3_2 = not L3_2 and L3_2
      end
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.can_be_collected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_collected
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.rate_div
  L4_2 = L2_2 / L4_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  L3_2 = A0_2.conquered
  L2_2 = L2_2 - L3_2
  L3_2 = 1 <= L2_2
  return L3_2
end

L4_1.has_ressources = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_real_keys_collected
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 1 <= L2_2
  return L3_2
end

L4_1.has_keys = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.islands_settings
  L2_2 = L2_2.mine_collect_cd
  L3_2 = A0_2.started_at
  L3_2 = L3_2 + L2_2
  L3_2 = A1_2 <= L3_2
  return L3_2
end

L4_1.is_timeout = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.type
  if L2_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.started_at
  L2_2 = A1_2 - L2_2
  if L2_2 < 0 then
    L3_2 = L1_1.islands_settings
    L3_2 = L3_2.mining_time
    return L3_2
  end
  L3_2 = L1_1.islands_settings
  L3_2 = L3_2.mining_time
  if L2_2 > L3_2 then
    L3_2 = L1_1.islands_settings
    L3_2 = L3_2.mining_time
    return L3_2
  end
  return L2_2
end

L4_1.get_mining_time = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.unlock_level
  L2_2 = A0_2.root
  L2_2 = L2_2.islands
  L3_2 = L2_2
  L2_2 = L2_2.get_level
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L4_1.place_unlocked = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = L1_1.islands_mines
  L1_2 = L1_2.by_id
  L2_2 = A0_2.type
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_def = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L2_1.currency_to_reward_type
  L3_2 = L1_2.currency
  return L2_2(L3_2)
end

L4_1.get_reward_type = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.currency
  return L1_2
end

L4_1.get_currency = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.level
  return L1_2
end

L4_1.get_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_2.levels
  L4_2 = A0_2
  L3_2 = A0_2.get_level
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  return L2_2
end

L4_1.get_level_def = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
end

L4_1.destroy = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = L0_1.islands_mine_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = "defenders"
    L8_2 = L6_2
    L7_2 = L7_2 .. L8_2
    L7_2 = A0_2[L7_2]
    L2_2[L6_2] = L7_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.clear
  L3_2(L4_2)
  L3_2 = A1_2.id
  A0_2.type = L3_2
  A0_2.level = 1
  L3_2 = 1
  L4_2 = L0_1.islands_mine_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = "defenders"
    L8_2 = L6_2
    L7_2 = L7_2 .. L8_2
    L8_2 = L2_2[L6_2]
    A0_2[L7_2] = L8_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.recalc_power
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.recalc_rate
  L3_2(L4_2)
end

L4_1.change = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.id
  A0_2.type = L2_2
  A0_2.level = 1
end

L4_1.place = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.get_state
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.islands_mining_state
  L5_2 = L5_2.finished
  if L4_2 == L5_2 then
    A0_2.keys = 0
    A0_2.collected = 0
    A0_2.started_at = 0
    L5_2 = true
    return L5_2
  end
  if 0 < A1_2 or 0 < A2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_def
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.rate_div
    L7_2 = A0_2
    L6_2 = A0_2.get_collected
    L8_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.conquered
    L7_2 = L7_2 * L5_2
    L6_2 = L6_2 - L7_2
    L7_2 = A1_2 * L5_2
    L7_2 = L6_2 - L7_2
    if L7_2 < 0 then
      L7_2 = 0
    end
    L9_2 = A0_2
    L8_2 = A0_2.get_keys
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1.islands_settings
    L9_2 = L9_2.mining_keys_rate_div
    L9_2 = A2_2 * L9_2
    L8_2 = L8_2 - L9_2
    if L8_2 < 0 then
      L8_2 = 0
    end
    A0_2.collected = L7_2
    A0_2.keys = L8_2
    A0_2.started_at = 0
    L9_2 = true
    return L9_2
  else
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[mine] can not do update after collect - drop is nil "
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = false
    return L5_2
  end
end

L4_1.update_after_collect = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.parent
  L2_2 = L2_2.info
  L2_2 = L2_2.last_action_at
  if A1_2 < L2_2 then
    L2_2 = A0_2.parent
    L2_2 = L2_2.info
    A1_2 = L2_2.last_action_at
  end
  A0_2.started_at = A1_2
  A0_2.updated_at = A1_2
  L2_2 = A0_2.parent
  L2_2 = L2_2.info
  L2_2.last_action_at = A1_2
  A0_2.conquered = 0
  A0_2.locked_conquere_to = 0
  L2_2 = {}
  L3_2 = A0_2.id
  L2_2.place_id = L3_2
  L3_2 = A0_2.started_at
  L2_2.revenge_from = L3_2
  L3_2 = A0_2.started_at
  L4_2 = L1_1.islands_settings
  L4_2 = L4_2.attack_time_from_start
  L3_2 = L3_2 + L4_2
  L2_2.active_from = L3_2
  L3_2 = A0_2.started_at
  L4_2 = L1_1.islands_settings
  L4_2 = L4_2.mining_time
  L3_2 = L3_2 + L4_2
  L4_2 = L1_1.islands_settings
  L4_2 = L4_2.attack_time_from_end
  L3_2 = L3_2 - L4_2
  L2_2.active_to = L3_2
  L2_2.reset_conquered = true
  L3_2 = A0_2.type
  L2_2.type = L3_2
  return L2_2
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.started_at
  L3_2 = L1_1.islands_settings
  L3_2 = L3_2.mining_time
  L2_2 = L2_2 + L3_2
  if A1_2 > L2_2 then
    A1_2 = L2_2
  end
  L3_2 = A0_2.started_at
  if A1_2 < L3_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A0_2.updated_at
  L4_2 = A0_2.started_at
  if L3_2 < L4_2 then
    L3_2 = A0_2.started_at
  end
  L4_2 = A1_2 - L3_2
  if L4_2 < 0 then
    L5_2 = A0_2.collected
    return L5_2
  end
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2.rate
  L6_2 = L4_2 * L6_2
  L6_2 = L6_2 / 3600
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.collected
  L6_2 = L6_2 + L5_2
  return L6_2
end

L4_1.calc_collected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.calc_collected
  L4_2 = A0_2
  L3_2 = A0_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_collected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.started_at
  L3_2 = L1_1.islands_settings
  L3_2 = L3_2.mining_time
  L2_2 = L2_2 + L3_2
  if A1_2 > L2_2 then
    A1_2 = L2_2
  end
  L3_2 = A0_2.started_at
  if A1_2 < L3_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A0_2.keys
  if L3_2 == 0 then
    L3_2 = A0_2.started_at
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = A0_2.updated_at
  ::lbl_20::
  L4_2 = A0_2.started_at
  if L3_2 < L4_2 then
    L3_2 = A0_2.started_at
  end
  L4_2 = A1_2 - L3_2
  if L4_2 < 0 then
    L5_2 = A0_2.keys
    return L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_key_rate
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L4_2 * L5_2
  L7_2 = L7_2 / 3600
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.keys
  L7_2 = L7_2 + L6_2
  return L7_2
end

L4_1.get_keys = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.conquered
  return L2_2
end

L4_1.get_conquered = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.islands_mining_key
  L1_2 = L1_2.by_level
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L1_2.rate
  L4_2 = A0_2.power
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 / 1000
  L2_2 = L2_2(L3_2)
  return L2_2
end

L4_1.get_key_rate = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_keys
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L1_1.islands_settings
  L4_2 = L4_2.mining_keys_rate_div
  L4_2 = L2_2 / L4_2
  return L3_2(L4_2)
end

L4_1.get_real_keys_collected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_real_keys_collected
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.add_keys
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  return L2_2
end

L4_1.collect_key = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_currency
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_collected
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L6_2 = A0_2
  L5_2 = A0_2.get_def
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.rate_div
  L5_2 = L3_2 / L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L4_2
  L4_2 = A0_2.conquered
  L3_2 = L3_2 - L4_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  L5_2 = A0_2
  L4_2 = A0_2.collect_key
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 == 0 then
    L5_2 = {}
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = {}
  L6_2 = L2_1.currency_to_reward_type
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L5_2.type = L6_2
  L5_2.amount = L3_2
  L6_2 = {}
  L7_2 = L5_2
  L6_2[1] = L7_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L4_1.collect = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = A0_2.level
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2.levels
    L7_2 = L7_2[L6_2]
    L8_2 = ipairs
    L9_2 = L7_2.cost
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.currency
      L14_2 = L12_2.currency
      L14_2 = L1_2[L14_2]
      if not L14_2 then
        L14_2 = 0
      end
      L15_2 = L12_2.amount
      L14_2 = L14_2 + L15_2
      L1_2[L13_2] = L14_2
    end
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = math
    L9_2 = L9_2.ceil
    L10_2 = L1_1.islands_settings
    L10_2 = L10_2.mine_return_cost
    L10_2 = L8_2 * L10_2
    L10_2 = L10_2 / 100
    L9_2 = L9_2(L10_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = {}
    L13_2 = L2_1.currency_to_reward_type
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L12_2.type = L13_2
    L12_2.amount = L9_2
    L10_2(L11_2, L12_2)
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

L4_1.get_returned_cost = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.started_at
  if A1_2 < L2_2 then
    A1_2 = A0_2.started_at
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.islands_mining_state
  L3_2 = L3_2.active
  if L3_2 ~= L2_2 then
    L3_2 = L0_1.islands_mining_state
    L3_2 = L3_2.finished
    if L3_2 ~= L2_2 then
      goto lbl_25
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_collected
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.collected = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_keys
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.keys = L3_2
  A0_2.updated_at = A1_2
  ::lbl_25::
end

L4_1.update_collected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.started_at
  L2_2 = A1_2 > L2_2
  return L2_2
end

L4_1.is_the_same_work = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.conquered
  L3_2 = L3_2 + A1_2
  A0_2.conquered = L3_2
  if A2_2 then
    A0_2.locked_conquere_to = A2_2
  end
end

L4_1.on_conquered = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.update_collected
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A0_2.level = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.recalc_rate
  L3_2(L4_2)
end

L4_1.upgrade = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.power
  if L1_2 == 0 then
    A0_2.rate = 0
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_level_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2.rate
  L5_2 = L5_2 * L1_2
  L5_2 = L5_2 / 1000
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.min_rate
  if L4_2 < L5_2 then
    L4_2 = L3_2.min_rate
  else
    L5_2 = L3_2.max_rate
    if L4_2 > L5_2 then
      L4_2 = L3_2.max_rate
    end
  end
  A0_2.rate = L4_2
end

L4_1.recalc_rate = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = "defenders"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L2_2 = A0_2[L2_2]
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "number" then
    if L2_2 == 0 then
      L3_2 = {}
      return L3_2
    else
      L3_2 = {}
      L4_2 = L2_2
      L3_2[1] = L4_2
      return L3_2
    end
  end
  L3_2 = {}
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = L2_2
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L10_2 = tonumber
    L11_2 = L7_2
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  return L3_2
end

L4_1.get_slot = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_slot
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.get_unit_model
    L10_2 = A0_2.root
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L13_2 = L9_2
    L12_2 = L9_2.dump
    L12_2, L13_2 = L12_2(L13_2)
    L10_2(L11_2, L12_2, L13_2)
  end
  return L3_2
end

L4_1.get_units = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = {}
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_units
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_defenders = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = L0_1.islands_mine_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    if not A1_2 or A1_2 ~= L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_slot
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = next
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.has_defenders = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2.update_collected
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L4_2 = next
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = #A2_2
    if L4_2 == 1 then
      L4_2 = "defenders"
      L5_2 = A1_2
      L4_2 = L4_2 .. L5_2
      L5_2 = A2_2[1]
      A0_2[L4_2] = L5_2
    else
      L4_2 = "defenders"
      L5_2 = A1_2
      L4_2 = L4_2 .. L5_2
      L5_2 = table
      L5_2 = L5_2.concat
      L6_2 = A2_2
      L7_2 = ";"
      L5_2 = L5_2(L6_2, L7_2)
      A0_2[L4_2] = L5_2
    end
  else
    L4_2 = "defenders"
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    A0_2[L4_2] = 0
  end
  L5_2 = A0_2
  L4_2 = A0_2.recalc_power
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.recalc_rate
  L4_2(L5_2)
end

L4_1.set_slot = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = 1
  L2_2 = L0_1.islands_mine_slots
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = "defenders"
    L6_2 = L4_2
    L5_2 = L5_2 .. L6_2
    A0_2[L5_2] = 0
  end
end

L4_1.clear_slots = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L0_1.islands_mine_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_slot
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L3_1.get_unit_model
      L13_2 = A0_2.root
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L1_2
      L16_2 = L12_2
      L15_2 = L12_2.dump
      L15_2, L16_2 = L15_2(L16_2)
      L13_2(L14_2, L15_2, L16_2)
    end
  end
  L2_2 = require
  L3_2 = "utils.unit_utils"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.get_team_power
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.power = L3_2
end

L4_1.recalc_power = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.rate
  L3_2 = L1_2.rate_div
  L2_2 = L2_2 / L3_2
  return L2_2
end

L4_1.get_rate = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.floor
  L4_2 = A0_2
  L3_2 = A0_2.get_collected
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.rate_div
  L3_2 = L3_2 / L4_2
  return L2_2(L3_2)
end

L4_1.get_real_collected = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.locked_conquere_to
  L2_2 = A1_2 <= L2_2
  return L2_2
end

L4_1.is_robbery = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_robbery
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = L1_1.islands_settings
    L2_2 = L2_2.conquere_lock_time
    L2_2 = A1_2 + L2_2
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = A0_2.locked_conquere_to
  ::lbl_12::
  return L2_2
end

L4_1.get_locked_conquere_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_robbery
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = 0
    if L2_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_attackable_loot
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  ::lbl_12::
  L4_2 = A0_2
  L3_2 = A0_2.get_bonus_loot
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 + L3_2
  return L4_2
end

L4_1.get_robbery_loot = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.calc_collected
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.rate_div
  L2_2 = L2_2 / L3_2
  L3_2 = A0_2.conquered
  L2_2 = L2_2 - L3_2
  if L2_2 < 0 then
    L2_2 = 0
  end
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L1_1.islands_settings
  L4_2 = L4_2.attackable_loot_percent
  L4_2 = L2_2 * L4_2
  L4_2 = L4_2 / 100
  return L3_2(L4_2)
end

L4_1.calc_attackable_loot = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.calc_attackable_loot
  L4_2 = L2_2
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L4_1.get_attackable_loot = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.islands_settings
  L1_2 = L1_2.mine_bonus_res_time
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.rate
  L3_2 = L1_2 * L3_2
  L3_2 = L3_2 / 3600
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2.rate_div
  L4_2 = L2_2 / L4_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  if L2_2 < 0 then
    L2_2 = 0
  end
  return L2_2
end

L4_1.calc_bonus_loot = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.dump
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.calc_bonus_loot
  L3_2 = L1_2
  return L2_2(L3_2)
end

L4_1.get_bonus_loot = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.attack_count
  L1_2 = L1_2 + 1
  A0_2.attack_count = L1_2
end

L4_1.attack = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.attack_count
  L1_2 = L1_2 ~= 0
  return L1_2
end

L4_1.is_attacked = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = false
  L2_2 = 1
  L3_2 = L0_1.islands_mine_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_units
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = next
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L6_2
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.is_dead
          if not L12_2 then
            L12_2 = false
            return L12_2
          end
          L1_2 = true
        end
      end
    end
  end
  return L1_2
end

L4_1.is_looted = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.islands_mining_state
  L3_2 = L3_2.active
  if L2_2 ~= L3_2 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "mine"
    L5_2 = A0_2.def
    L5_2 = L5_2.id
    L6_2 = "not active"
    L7_2 = A1_2
    L8_2 = L2_2
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L3_2 = false
    L4_2 = "not_active"
    return L3_2, L4_2
  end
  L3_2 = A0_2.started_at
  L4_2 = A1_2 - L3_2
  L5_2 = L1_1.islands_settings
  L5_2 = L5_2.attack_time_from_start
  if L4_2 < L5_2 then
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "mine"
    L7_2 = A0_2.def
    L7_2 = L7_2.id
    L8_2 = "too early for attack"
    L9_2 = A1_2
    L10_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = false
    L6_2 = "too_early"
    return L5_2, L6_2
  end
  L5_2 = L1_1.islands_settings
  L5_2 = L5_2.mining_time
  L5_2 = L3_2 + L5_2
  L6_2 = L5_2 - A1_2
  L7_2 = L1_1.islands_settings
  L7_2 = L7_2.attack_time_from_end
  if L6_2 < L7_2 then
    L7_2 = false
    L8_2 = "too_later"
    return L7_2, L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_robbery_loot
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 == 0 then
    L8_2 = false
    L9_2 = "zero_loot"
    return L8_2, L9_2
  end
  L8_2 = true
  return L8_2
end

L4_1.can_attack = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "mine:make_bot"
  L5_2 = A0_2.id
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.rate
  if L3_2 == 0 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "rate == 0"
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.type
  if L3_2 == 0 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "type == 0"
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.level
  if L3_2 == 0 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "level == 0"
    L3_2(L4_2)
    return
  end
  L3_2 = false
  L4_2 = 1
  L5_2 = L0_1.islands_mine_slots
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_slot
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = next
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L3_2 = true
    end
  end
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = "has_defenders == false"
    L4_2(L5_2)
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.random
  L6_2 = L1_1.islands_settings
  L6_2 = L6_2.bot_min_time
  L7_2 = L1_1.islands_settings
  L7_2 = L7_2.bot_max_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A2_2 - L4_2
  A0_2.conquered = 0
  A0_2.started_at = L5_2
  A0_2.updated_at = L5_2
  A0_2.collected = 0
  L7_2 = A0_2
  L6_2 = A0_2.get_robbery_loot
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 == 0 then
    L7_2 = math
    L7_2 = L7_2.floor
    L9_2 = A0_2
    L8_2 = A0_2.get_def
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2.rate_div
    L8_2 = 100 * L8_2
    L9_2 = L1_1.islands_settings
    L9_2 = L9_2.attackable_loot_percent
    L8_2 = L8_2 / L9_2
    L8_2 = L8_2 + 0.5
    L7_2 = L7_2(L8_2)
    A0_2.collected = L7_2
    A0_2.updated_at = A2_2
  end
end

L4_1.make_bot = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.revenge_from
  L3_2 = A0_2.active_till
  if L2_2 == 0 and L3_2 == 0 then
    L4_2 = true
    return L4_2
  end
  L4_2 = A1_2 > L2_2 and A1_2 < L3_2
  return L4_2
end

L4_1.get_revenge_alow = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_units
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  return L3_2
end

L4_1.get_alive_enemies = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.locked_for_revenge
  if L2_2 == 1 then
    L3_2 = A0_2
    L2_2 = A0_2.is_looted
    return L2_2(L3_2)
  end
  L2_2 = A0_2.active_from
  L3_2 = A0_2.revenge_from
  L4_2 = A0_2.started_at
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "is_revenge_looted:"
  L7_2 = "---------"
  L5_2(L6_2, L7_2)
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "is_revenge_looted:"
  L7_2 = A0_2.type
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "is_revenge_looted:"
  L7_2 = A0_2.type
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "is_revenge_looted:"
  L7_2 = A0_2.type
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  if L2_2 ~= 0 and L3_2 ~= 0 then
    if L2_2 == L3_2 then
      L5_2 = L1_1.islands_settings
      L5_2 = L5_2.attack_time_from_start
      L5_2 = L4_2 + L5_2
      if L3_2 == L5_2 then
        L5_2 = false
        return L5_2
      end
    end
    if A1_2 < L3_2 then
      L5_2 = L1_1.islands_settings
      L5_2 = L5_2.revenge_looted_lock_time
      L5_2 = L3_2 - L5_2
      if L4_2 < L5_2 then
        L6_2 = L1_1.islands_settings
        L6_2 = L6_2.attack_time
        L6_2 = L5_2 + L6_2
        if A1_2 > L6_2 then
          L6_2 = true
          return L6_2
        end
      end
    end
  end
  L5_2 = false
  return L5_2
end

L4_1.is_revenge_looted = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L1_1.islands_chest
  L3_2 = L3_2.by_id
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A0_2.power
  L5_2 = 100 * L5_2
  L5_2 = L5_2 / A1_2
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_islands_chest_lvl_id
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = pairs
  L7_2 = L3_2[L5_2]
  L7_2 = L7_2.variants
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.min_n
    if L4_2 >= L11_2 then
      L11_2 = L10_2.max_n
      if L11_2 then
        L11_2 = L10_2.max_n
        if not (L4_2 <= L11_2) then
          goto lbl_30
        end
      end
      L11_2 = L10_2.reward_chest
      A0_2.reward_chest = L11_2
      L11_2 = true
      return L11_2
    end
    ::lbl_30::
  end
  L6_2 = false
  return L6_2
end

L4_1.calc_reward_chest = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L1_1.islands_chest
  L2_2 = L2_2.by_id
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.level_from
    if A1_2 >= L8_2 then
      L8_2 = L7_2.level_to
      if L8_2 then
        L8_2 = L7_2.level_to
        if not (A1_2 <= L8_2) then
          goto lbl_18
        end
      end
      L8_2 = L7_2.id
      return L8_2
    end
    ::lbl_18::
  end
end

L4_1.get_islands_chest_lvl_id = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 3
  L2_2 = 0
  L3_2 = 1
  L4_2 = L0_1.islands_mine_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_units
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = next
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = true
        L9_2 = pairs
        L10_2 = L7_2
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.is_dead
          if not L14_2 then
            L8_2 = false
          end
        end
        if L8_2 and L1_2 > L2_2 then
          L2_2 = L2_2 + 1
        end
    end
    elseif 0 < L1_2 then
      L1_2 = L1_2 - 1
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_wins_progress = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.started_at
  L2_2 = L1_1.islands_settings
  L2_2 = L2_2.res_red_dot_time
  L1_2 = L1_2 + L2_2
  return L1_2
end

L4_1.get_notification_time = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.started_at
  L2_2 = L1_1.islands_settings
  L2_2 = L2_2.mining_time
  L1_2 = L1_2 + L2_2
  return L1_2
end

L4_1.get_finish_time = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2.rate_div
  L2_2.rate_div = L3_2
  L3_2 = A0_2.type
  L2_2.type = L3_2
  L3_2 = A0_2.rate
  L2_2.rate = L3_2
  L3_2 = A0_2.conquered
  L2_2.conquered = L3_2
  L3_2 = A0_2.started_at
  L2_2.started_at = L3_2
  L3_2 = A0_2.updated_at
  L2_2.updated_at = L3_2
  L3_2 = A0_2.collected
  L2_2.collected = L3_2
  return L2_2
end

L4_1.dump = L5_1
return L4_1
