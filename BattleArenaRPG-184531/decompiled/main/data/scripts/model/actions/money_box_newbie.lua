local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L5_1 = "model.actions.simple"
L4_1, L5_1, L6_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1, L6_1)
L3_1.name = "money_box_newbie"
L4_1 = 604800
L5_1 = 3

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_end_time
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L6_2 = L3_2.name
    L5_2.name = L6_2
    L5_2.def = L3_2
    L6_2 = L3_2.mul
    L5_2.mul = L6_2
    L5_2.active = true
    L6_2 = A0_2.started_at
    L5_2.start_at = L6_2
    L5_2.end_at = L4_2
    return L5_2
  end
  L4_2 = {}
  L5_2 = A0_2.name
  L4_2.name = L5_2
  L4_2.def = L3_2
  L4_2.active = false
  return L4_2
end

L3_1.get_info = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.started_at
  L3_2 = L1_2.length
  L2_2 = L2_2 + L3_2
  return L2_2
end

L3_1.get_end_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_end_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.level
  L4_2 = A0_2
  L3_2 = A0_2.is_completed
  L3_2 = L3_2(L4_2)
  L3_2 = 0 < L3_2 and A1_2 <= L2_2 and L3_2
  return L3_2
end

L3_1.is_active = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.money_box_newbie_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.donate
    L3_2 = L1_2.donate_id
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.last_purchased_at
    L3_2 = A0_2.started_at
    L2_2 = L2_2 > L3_2
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L3_1.is_completed = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.start_offer
  L4_2 = L3_2.started_at
  if L4_2 then
    L4_2 = L3_2.started_at
    if 0 < L4_2 then
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = A0_2.started_at
  if 0 < L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = L4_2.level
  if L5_2 < L6_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L3_1.need_start = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.need_start
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "not need start action"
    L4_2(L5_2)
  end
  A0_2.started_at = L3_2
  A0_2.gems = 0
  A0_2.buy_point = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_action_level
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  A0_2.level = L4_2
  A0_2.buys_count = 0
end

L3_1.start = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.donate
  L4_2 = L3_2
  L3_2 = L3_2.get_period_price
  L5_2 = A1_2.exec_time
  L6_2 = L4_1
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = L1_1.action_settings
    L4_2 = L4_2.money_box_newbie_start_variant
    return L4_2
  else
    L4_2 = pairs
    L5_2 = L1_1.money_box_newbie_levels
    L5_2 = L5_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      if L8_2 then
        L9_2 = L8_2.price_from
        if L9_2 then
          L9_2 = L8_2.price_from
          if not (L3_2 >= L9_2) then
            goto lbl_34
          end
        end
        L9_2 = L8_2.price_to
        if L9_2 then
          L9_2 = L8_2.price_to
          if not (L3_2 < L9_2) then
            goto lbl_34
          end
        end
        L9_2 = L8_2.id
        return L9_2
      end
      ::lbl_34::
    end
  end
  L4_2 = L1_1.money_box_newbie_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[1]
  L4_2 = L4_2.id
  return L4_2
end

L3_1.get_action_level = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_buy_point
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 ~= 0
  return L1_2
end

L3_1.can_take_reward = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.money_box_newbie_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.coeff
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = 0
  ::lbl_11::
  return L2_2
end

L3_1.get_exchange_rate = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = L1_1.money_box_newbie_levels
  L2_2 = L2_2.by_id
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.points
    L4_2 = L4_2.by_num_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.gems
      L9_2 = L7_2.gems
      if L8_2 >= L9_2 then
        L1_2 = L7_2.num
      end
    end
  end
  return L1_2
end

L3_1.get_current_buy_point = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = L1_1.money_box_newbie_levels
  L2_2 = L2_2.by_id
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.points
    L4_2 = L4_2.by_num_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A0_2.gems
      L9_2 = L7_2.gems
      if L8_2 < L9_2 then
        L1_2 = L7_2.num
        break
      end
    end
  end
  return L1_2
end

L3_1.get_next_buy_point = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_buy_point
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L3_2 = A1_2.throw
    L4_2 = "buy point not found"
    L3_2(L4_2)
  end
  A0_2.buy_point = L2_2
end

L3_1.set_buy_point = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.money_box_newbie_levels
    L3_2 = L3_2.by_id
    L4_2 = A0_2.level
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.points
      L4_2 = L4_2.by_num_sorted
      L5_2 = L3_2.points
      L5_2 = L5_2.by_num_sorted
      L5_2 = #L5_2
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L5_2 = L3_2.coeff
        if not L5_2 then
          L5_2 = 0
        end
        L6_2 = math
        L6_2 = L6_2.min
        L7_2 = A0_2.gems
        L8_2 = A1_2 * L5_2
        L7_2 = L7_2 + L8_2
        L8_2 = L4_2.gems
        L6_2 = L6_2(L7_2, L8_2)
        A0_2.gems = L6_2
      end
    end
  end
end

L3_1.exchange_energy = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.money_box_newbie_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.points
    L2_2 = L2_2.by_num
    L3_2 = A0_2.buy_point
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = A0_2.buys_count
      if L3_2 == 1 then
        L3_2 = {}
        L4_2 = L2_2.bonus_gems_1
        L5_2 = L2_2.bonus_points_1
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        return L3_2
      else
        L3_2 = A0_2.buys_count
        if L3_2 == 2 then
          L3_2 = {}
          L4_2 = L2_2.bonus_gems_2
          L5_2 = L2_2.bonus_points_2
          L3_2[1] = L4_2
          L3_2[2] = L5_2
          return L3_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L3_1.get_bonuses = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.buys_count
  L2_2 = L5_1
  if L1_2 < L2_2 then
    L1_2 = A0_2.buys_count
    L1_2 = L1_2 + 1
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = L5_1
  ::lbl_10::
  return L1_2
end

L3_1.get_level = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = 1
  L2_2 = L5_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L1_1.money_box_newbie_levels
    L5_2 = L5_2.by_id
    L6_2 = A0_2.level
    L6_2 = L6_2 + 1
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      return L4_2
    end
  end
  L1_2 = L5_1
  return L1_2
end

L3_1.get_max_level = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2.buy_point
  if L4_2 == 0 then
    L4_2 = A2_2.throw
    L5_2 = "not buy point for purchase"
    L4_2(L5_2)
  end
  L4_2 = L1_1.money_box_newbie_levels
  L4_2 = L4_2.by_id
  L5_2 = A0_2.level
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = L4_2.points
    L5_2 = L5_2.by_num
    L6_2 = A0_2.buy_point
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L6_2 = L5_2.gems
      L7_2 = L5_2.points
      L9_2 = A0_2
      L8_2 = A0_2.get_bonuses
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L8_2[1]
        L6_2 = L6_2 + L9_2
        L9_2 = L8_2[2]
        L7_2 = L7_2 + L9_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.rewards
      L11_2 = {}
      L12_2 = L2_1.extra_reward_type
      L12_2 = L12_2.gems
      L11_2.type = L12_2
      L11_2.amount = L6_2
      L9_2(L10_2, L11_2)
      L9_2 = A1_2.ds
      L9_2 = L9_2.user
      L10_2 = L9_2
      L9_2 = L9_2.add_skillpoints
      L11_2 = L7_2
      L12_2 = A1_2.exec_time
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = A0_2.buys_count
      L10_2 = L5_1
      if L9_2 < L10_2 then
        L9_2 = A0_2.buys_count
        L9_2 = L9_2 + 1
        A0_2.buys_count = L9_2
        A0_2.gems = 0
        A0_2.buy_point = 0
        L9_2 = pairs
        L10_2 = L1_1.money_box_newbie_levels
        L10_2 = L10_2.by_id_sorted
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.id
          L15_2 = A0_2.level
          L15_2 = L15_2 + 1
          if L14_2 == L15_2 then
            L14_2 = A0_2.level
            L14_2 = L14_2 + 1
            A0_2.level = L14_2
            break
          end
        end
      end
    end
  end
end

L3_1.do_purchase = L6_1
return L3_1
