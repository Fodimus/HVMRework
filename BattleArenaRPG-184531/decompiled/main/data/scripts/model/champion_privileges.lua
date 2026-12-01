local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = 86400

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.champion_privilege_settings
  L1_2 = L1_2.subscribe_length
  L2_2 = L3_1
  L1_2 = L1_2 * L2_2
  return L1_2
end

L2_1.get_subscribe_length = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = L0_1.champion_privilege_settings
  L1_2 = L1_2.free_extend_time
  return L1_2
end

L2_1.get_free_extend_time = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = L0_1.champion_privilege_settings
  L1_2 = L1_2.base_donate_id
  return L1_2
end

L2_1.get_base_donate_id = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_level_count
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = 1
  L6_2 = L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L0_1.champion_privilege_levels
    L9_2 = L9_2.by_level_sorted
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.donate_id
    if L10_2 == A1_2 then
      if 0 < A2_2 then
        L10_2 = L9_2.level
        return L10_2
      else
        L4_2 = L9_2.level
      end
    end
  end
  return L4_2
end

L2_1.get_level_by_donate_id = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A2_2.args
  L4_2 = L4_2.product_id
  L6_2 = A0_2
  L5_2 = A0_2.get_base_donate_id
  L5_2 = L5_2(L6_2)
  if L4_2 == L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.extend_enabled
    L7_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = A2_2.throw
      L6_2 = "[champion_privilege] Unexpected product"
      L5_2(L6_2)
    end
  end
  L5_2 = 1
  L7_2 = A0_2
  L6_2 = A0_2.get_current_level
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_level_by_donate_id
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 then
    L5_2 = L7_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.get_level_count
  L8_2 = L8_2(L9_2)
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = L6_2 + L5_2
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_subscribe_length
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * L5_2
  L11_2 = A0_2.state
  L11_2.level = L9_2
  L11_2 = A0_2.state
  L11_2 = L11_2.end_at
  if A3_2 > L11_2 then
    L11_2 = A0_2.state
    L12_2 = A3_2 + L10_2
    L11_2.end_at = L12_2
  else
    L11_2 = A0_2.state
    L12_2 = A0_2.state
    L12_2 = L12_2.end_at
    L12_2 = L12_2 + L10_2
    L11_2.end_at = L12_2
  end
  L12_2 = A2_2
  L11_2 = A2_2.emmit_quest_event
  L13_2 = "champion_privileges_lv"
  L14_2 = {}
  L15_2 = A0_2.state
  L15_2 = L15_2.level
  L14_2.count = L15_2
  L11_2(L12_2, L13_2, L14_2)
end

L2_1.do_purchase = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.end_at
  return L1_2
end

L2_1.get_end_at = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L1_2 = L1_2.end_at
  L3_2 = A0_2
  L2_2 = A0_2.get_free_extend_time
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 - L2_2
  return L1_2
end

L2_1.get_extend_at = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L2_2 = L2_2.end_at
  L2_2 = L2_2 - A1_2
  L4_2 = A0_2
  L3_2 = A0_2.get_free_extend_time
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 < L3_2
  return L2_2
end

L2_1.extend_enabled = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2 = L2_2.end_at
  if A1_2 < L2_2 then
    L2_2 = A0_2.state
    L2_2 = L2_2.level
    return L2_2
  end
  L2_2 = 0
  return L2_2
end

L2_1.get_current_level = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = L0_1.champion_privilege_levels
  L1_2 = L1_2.by_level_sorted
  L1_2 = #L1_2
  return L1_2
end

L2_1.get_level_count = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_level
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_level_count
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = L2_2 + 1
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_base_donate_id
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.extend_enabled
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = L0_1.champion_privilege_levels
    L6_2 = L6_2.by_level
    L6_2 = L6_2[1]
    L5_2 = L6_2.donate_id
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L6_2 = L6_2[L5_2]
  L7_2 = L4_2
  L9_2 = L6_2
  L8_2 = L6_2.gems_all
  L8_2, L9_2 = L8_2(L9_2)
  return L7_2, L8_2, L9_2
end

L2_1.get_current_upgrade_params = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_level
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 <= 0 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_level_count
  L3_2 = L3_2(L4_2)
  if L2_2 > L3_2 then
    L2_2 = L3_2
  end
  L4_2 = L0_1.champion_privilege_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L2_2]
  return L4_2
end

L2_1.get_current_privileges_params = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.get_current_privileges_params
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A2_2.throw
    L6_2 = "privileges not active"
    L5_2(L6_2)
  end
  L5_2 = L4_2[A3_2]
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.champion_bonuses
  L7_2 = L6_2
  L6_2 = L6_2.get_bonus
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.apply
  L9_2 = A1_2
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L8_2 = A2_2.throw
    L9_2 = "privileges cant be apply"
    L8_2(L9_2)
  end
end

L2_1.use_privileges = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_privileges_params
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    L5_2 = "no_privileges"
    return L4_2, L5_2
  end
  L4_2 = L3_2[A2_2]
  if not L4_2 then
    L4_2 = 0
  end
  if L4_2 == 0 then
    L5_2 = false
    L6_2 = "no_privileges"
    return L5_2, L6_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.champion_bonuses
  L6_2 = L5_2
  L5_2 = L5_2.get_bonus
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = false
    L7_2 = "no_exist"
    return L6_2, L7_2
  end
  L7_2 = L5_2
  L6_2 = L5_2.get_used_count
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if L4_2 <= L6_2 then
    L8_2 = L5_2
    L7_2 = L5_2.get_reset_timer
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = false
    L9_2 = "all_used"
    L10_2 = L7_2
    return L8_2, L9_2, L10_2
  end
  L7_2 = true
  return L7_2
end

L2_1.bonus_is_available = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = L0_1.champion_privilege_levels
  L3_2 = L3_2.by_level_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2[A1_2]
    if 0 < L7_2 then
      L7_2 = L6_2.level
      return L7_2
    end
  end
  L2_2 = 0
  return L2_2
end

L2_1.get_min_bonus_level = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_level
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_level_count
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = L2_2 + 1
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_base_donate_id
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.extend_enabled
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = L0_1.champion_privilege_levels
    L6_2 = L6_2.by_level
    L6_2 = L6_2[1]
    L5_2 = L6_2.donate_id
  end
  L6_2 = {}
  L6_2.donate_id = -1
  L7_2 = {}
  L7_2.donate_id = L5_2
  L7_2.level = L4_2
  L8_2 = L0_1.champion_privilege_settings
  L8_2 = L8_2.subscribe_length
  L7_2.days = L8_2
  L8_2 = L3_2 - L2_2
  if 1 < L8_2 then
    L9_2 = L0_1.champion_privilege_levels
    L9_2 = L9_2.by_level
    L9_2 = L9_2[L8_2]
    L10_2 = {}
    L11_2 = L9_2.donate_id
    L10_2.donate_id = L11_2
    L10_2.level = L3_2
    L11_2 = L0_1.champion_privilege_settings
    L11_2 = L11_2.subscribe_length
    L11_2 = L8_2 * L11_2
    L10_2.days = L11_2
    L6_2 = L10_2
  end
  L9_2 = L7_2
  L10_2 = L6_2
  return L9_2, L10_2
end

L2_1.get_available_buys = L4_1
return L2_1
