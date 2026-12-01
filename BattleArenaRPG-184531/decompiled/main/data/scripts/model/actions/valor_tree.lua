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
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = require
L8_1 = "model.actions.base"
L7_1, L8_1 = L7_1(L8_1)
L6_1 = L6_1(L7_1, L8_1)
L6_1.name = "valor_tree"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.action_id
  L4_2 = A0_2
  L3_2 = A0_2.get_active_def
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_next_def
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_last_completed_def
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if 0 < L2_2 then
    if L3_2 then
      L6_2 = L3_2.id
      if L2_2 == L6_2 then
        goto lbl_44
      end
    end
    L6_2 = nil
    L8_2 = A0_2
    L7_2 = A0_2.action_avail
    L9_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L6_2 = L3_2.start_at
    else
      L8_2 = A0_2
      L7_2 = A0_2.action_avail
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L6_2 = L4_2.start_at
      end
    end
    L7_2 = {}
    L8_2 = A0_2.name
    L7_2.name = L8_2
    L8_2 = L3_2 or L8_2
    if not L3_2 then
      L8_2 = {}
    end
    L7_2.def = L8_2
    L7_2.last_def = L5_2
    L7_2.active = false
    L7_2.need_complete = true
    L7_2.next_start = L6_2
    return L7_2
  end
  ::lbl_44::
  if L3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.action_avail
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = {}
      L7_2 = A0_2.name
      L6_2.name = L7_2
      L6_2.def = L3_2
      L6_2.last_def = L5_2
      L6_2.active = false
      return L6_2
    end
    L6_2 = L3_2.id
    L6_2 = L2_2 == L6_2
    L7_2 = {}
    L8_2 = A0_2.name
    L7_2.name = L8_2
    L7_2.def = L3_2
    L7_2.last_def = L5_2
    L7_2.active = L6_2
    L8_2 = not L6_2
    L7_2.need_start = L8_2
    L8_2 = L6_2 or L8_2
    if L6_2 then
      L8_2 = L3_2.start_at
    end
    L7_2.start_at = L8_2
    L8_2 = L3_2.start_at
    L9_2 = L3_2.length
    L8_2 = L8_2 + L9_2
    L7_2.end_at = L8_2
    return L7_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.action_avail
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.check_announcement
    L9_2 = L4_2
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
  end
  L8_2 = {}
  L9_2 = A0_2.name
  L8_2.name = L9_2
  L9_2 = L4_2 or L9_2
  if not L4_2 then
    L9_2 = {}
  end
  L8_2.def = L9_2
  L8_2.last_def = L5_2
  L8_2.active = false
  L9_2 = L7_2 or L9_2
  if L7_2 then
    L9_2 = L4_2.start_at
  end
  L8_2.start_at = L9_2
  L9_2 = L6_2 or L9_2
  if L6_2 then
    L9_2 = L4_2.start_at
  end
  L8_2.next_start = L9_2
  return L8_2
end

L6_1.get_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L1_1.valor_tree
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.valor_tree
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.start_at
    if A1_2 >= L7_2 then
      L7_2 = L6_2.start_at
      L8_2 = L6_2.length
      L7_2 = L7_2 + L8_2
      if A1_2 <= L7_2 then
        return L6_2
      end
    end
  end
end

L6_1.get_active_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L1_1.valor_tree
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.valor_tree
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.start_at
    L8_2 = L6_2.length
    L7_2 = L7_2 + L8_2
    if A1_2 > L7_2 then
      return L6_2
    end
  end
end

L6_1.get_last_completed_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L1_1.valor_tree
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L1_1.valor_tree
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 <= L8_2 then
      L2_2 = L7_2
    else
      break
    end
  end
  return L2_2
end

L6_1.get_next_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L2_2 = L2_2.team
    L2_2 = L2_2.level
    L3_2 = A1_2.level
    if not L3_2 then
      L3_2 = 0
    end
    L2_2 = L2_2 >= L3_2
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L6_1.action_avail = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if A1_2 then
    L3_2 = A1_2.announcement
    if L3_2 then
      L3_2 = A1_2.announcement
      if 0 < L3_2 then
        L3_2 = A1_2.start_at
        L4_2 = A1_2.announcement
        L3_2 = L3_2 - L4_2
        L3_2 = A2_2 >= L3_2
        return L3_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.check_announcement = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.need_start
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "valor_tree not need start"
    L4_2(L5_2)
  end
  L4_2 = L3_2.def
  if L4_2 then
    L4_2 = L3_2.def
    L4_2 = L4_2.rewards
    if L4_2 then
      L4_2 = L3_2.def
      L4_2 = L4_2.rewards
      L4_2 = L4_2.list
      L4_2 = L4_2.by_num_sorted
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.prev_rewards
        if L10_2 then
          L10_2 = L9_2.prev_rewards
          L10_2 = #L10_2
          if L10_2 ~= 0 then
            goto lbl_35
          end
        end
        L10_2 = L9_2.points
        A0_2.points = L10_2
        do break end
        ::lbl_35::
      end
    end
  end
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.action_id = L4_2
end

L6_1.start = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.points
  L4_2 = L1_1.valor_tree_settings
  L4_2 = L4_2.points_coins_price
  L3_2 = L3_2 * L4_2
  if 0 < L3_2 then
    L4_2 = {}
    L5_2 = L2_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L4_2.title = "action.valor_tree.title"
    L4_2.text = "action.valor_tree_complete.text"
    L4_2.accept_action = "get_mail_reward"
    L5_2 = A1_2.exec_time
    L4_2.created_at = L5_2
    L5_2 = A1_2.exec_time
    L6_2 = L1_1.valor_tree_settings
    L6_2 = L6_2.compensation_letter_time
    L5_2 = L5_2 + L6_2
    L4_2.remove_at = L5_2
    L5_2 = {}
    L6_2 = {}
    L7_2 = L2_1.reward_type
    L7_2 = L7_2.money
    L6_2.type = L7_2
    L6_2.id = 0
    L6_2.amount = L3_2
    L5_2[1] = L6_2
    L4_2.rewards = L5_2
    L5_2 = {}
    L5_2.is_action = "valor_tree"
    L6_2 = A0_2.action_id
    L5_2.season_id = L6_2
    L4_2.text_params = L5_2
    L5_2 = A1_2.ds
    L5_2 = L5_2.inbox
    L6_2 = L5_2
    L5_2 = L5_2.add_mail
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  A0_2.points = 0
  A0_2.action_id = 0
  A0_2.rewards = 0
end

L6_1.complete = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.points
  L3_2 = L3_2 + A1_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  A0_2.points = L3_2
end

L6_1.add_points = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.valor_tree_settings
  L2_2 = L2_2.points_vip_price
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 * L2_2
  return L3_2(L4_2)
end

L6_1.get_points_by_vip_points = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A3_2 or L5_2
    if not A3_2 then
      L5_2 = 0
    end
    if 0 < L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_points_by_vip_points
      L7_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2)
      if 0 < L5_2 then
        L7_2 = A0_2
        L6_2 = A0_2.add_points
        L8_2 = L5_2
        L9_2 = A1_2.exec_time
        L6_2(L7_2, L8_2, L9_2)
        L6_2 = A2_2.hide_valor_points
        if L6_2 then
          L6_2 = A2_2.hide_valor_points
          L6_2 = L6_2 + L5_2
          A2_2.hide_valor_points = L6_2
        else
          L6_2 = A2_2.valor_points
          if not L6_2 then
            L6_2 = 0
          end
          L6_2 = L6_2 + L5_2
          A2_2.valor_points = L6_2
        end
        L7_2 = A2_2
        L6_2 = A2_2.emmit_stat_event
        L8_2 = "gain"
        L9_2 = {}
        L10_2 = "vip_tree_valor"
        L9_2.k1 = "vip"
        L11_2 = A0_2.points
        L9_2.value = L11_2
        L9_2.count = L5_2
        L9_2.type = "valor_points"
        L9_2[1] = L10_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
end

L6_1.exchange_vip_points_to_points = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.rewards
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.rewards
      L3_2 = L3_2.list
      L4_2 = {}
      L5_2 = ipairs
      L6_2 = L3_2.by_num_sorted
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.level
        if not L10_2 then
          L10_2 = 1
        end
        L11_2 = L4_2[L10_2]
        if not L11_2 then
          L11_2 = {}
          L4_2[L10_2] = L11_2
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L4_2[L10_2]
        L13_2 = L9_2
        L11_2(L12_2, L13_2)
      end
      return L4_2
    end
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_main_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_pass
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L3_2.daily_points_coefficient
      if L4_2 then
        goto lbl_16
      end
    end
    L4_2 = 1
    ::lbl_16::
    L5_2 = {}
    L6_2 = L2_1.reward_type
    L6_2 = L6_2.valor_points
    L5_2.type = L6_2
    L6_2 = L2_2.def
    L6_2 = L6_2.points_by_quest
    L6_2 = L6_2 * L4_2
    L5_2.amount = L6_2
    L6_2 = 1 < L4_2
    L5_2.modified = L6_2
    return L5_2
  end
end

L6_1.get_daily_quest_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L6_1.is_active = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = L2_2.def
    if L4_2 then
      L4_2 = L2_2.def
      L4_2 = L4_2.pass
      if L4_2 then
        L4_2 = ipairs
        L5_2 = L2_2.def
        L5_2 = L5_2.pass
        L5_2 = L5_2.list
        L5_2 = L5_2.by_donate_id_sorted
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L9_2 = A0_2.root
          L9_2 = L9_2.donate
          L10_2 = L8_2.donate_id
          L9_2 = L9_2[L10_2]
          L9_2 = L9_2.last_purchased_at
          if not (0 < L9_2) then
            break
          end
          L10_2 = L2_2.start_at
          if L9_2 > L10_2 then
            L3_2 = L8_2
          else
            break
          end
        end
      end
    end
  end
  return L3_2
end

L6_1.get_pass = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.pass
      if L3_2 then
        L3_2 = ipairs
        L4_2 = L2_2.def
        L4_2 = L4_2.pass
        L4_2 = L4_2.list
        L4_2 = L4_2.by_donate_id_sorted
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L8_2 = A0_2.root
          L8_2 = L8_2.donate
          L9_2 = L7_2.donate_id
          L8_2 = L8_2[L9_2]
          L8_2 = L8_2.last_purchased_at
          if 0 < L8_2 then
            L9_2 = L2_2.start_at
            if L8_2 > L9_2 then
          end
          else
            L9_2 = false
            return L9_2
          end
        end
      end
    end
  end
  L3_2 = true
  return L3_2
end

L6_1.has_all_passes = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.pass
      if L3_2 then
        L3_2 = ipairs
        L4_2 = L2_2.def
        L4_2 = L4_2.pass
        L4_2 = L4_2.list
        L4_2 = L4_2.by_donate_id_sorted
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L8_2 = A0_2.root
          L8_2 = L8_2.donate
          L9_2 = L7_2.donate_id
          L8_2 = L8_2[L9_2]
          L8_2 = L8_2.last_purchased_at
          L9_2 = L2_2.start_at
          if L8_2 < L9_2 then
            return L7_2
          end
        end
      end
    end
  end
end

L6_1.get_pass_to_buy = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "valor_tree action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = 0
  L7_2 = A0_2
  L6_2 = A0_2.get_pass_rewards
  L8_2 = A3_2
  L9_2 = A2_2.args
  L9_2 = L9_2.product_id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2.rewards
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A2_2
    L12_2 = A2_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L11_2.type
    L13_2 = L2_1.reward_type
    L13_2 = L13_2.valor_points
    if L12_2 == L13_2 then
      L5_2 = L11_2.amount
      L13_2 = A2_2
      L12_2 = A2_2.emmit_stat_event
      L14_2 = "gain"
      L15_2 = {}
      L16_2 = "vip_tree_valor"
      L15_2.k1 = "moment"
      L17_2 = A0_2.points
      L15_2.value = L17_2
      L15_2.count = L5_2
      L15_2.type = "valor_points"
      L15_2[1] = L16_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  A2_2.hide_valor_points = L5_2
end

L6_1.do_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.def
    if L4_2 then
      L4_2 = L3_2.def
      L4_2 = L4_2.pass
      if L4_2 then
        L4_2 = L3_2.def
        L4_2 = L4_2.pass
        L4_2 = L4_2.list
        L4_2 = L4_2.by_donate_id
        L4_2 = L4_2[A2_2]
        if not L4_2 then
          L4_2 = {}
        end
        return L4_2
      end
    end
  end
  L4_2 = {}
  return L4_2
end

L6_1.get_pass_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.def
  if L6_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.rewards
    if L6_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.rewards
      L6_2 = L6_2.list
      L6_2 = L6_2.by_num
      L4_2 = L6_2[A3_2]
    end
  end
  if not L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "valor_tree action no def for reward"
    L6_2(L7_2)
  end
  L6_2 = A0_2.points
  L7_2 = L4_2.points
  if L6_2 < L7_2 then
    L6_2 = A2_2.throw
    L7_2 = "valor_tree action not enough points"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_completed_rewards
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.is_reward_available
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L7_2 = A2_2.throw
    L8_2 = "valor_tree action reward not available"
    L7_2(L8_2)
  end
  L7_2 = L4_2.pass_lock
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_pass
    L9_2 = A1_2.exec_time
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L4_2.level
      L9_2 = L7_2.unlocks_level
      if L8_2 <= L9_2 then
    end
    else
      L8_2 = A2_2.throw
      L9_2 = "valor_tree action reward not pass unlocked"
      L8_2(L9_2)
    end
  end
  L7_2 = {}
  A2_2.chests = L7_2
  L7_2 = {}
  A2_2.rewards = L7_2
  L7_2 = L4_2.type
  L8_2 = L2_1.extra_reward_type
  L8_2 = L8_2.pair_chest
  if L7_2 == L8_2 then
    L7_2 = A1_2.ds
    L7_2 = L7_2.pair_chests
    L8_2 = L4_2.id
    L7_2 = L7_2[L8_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_available_to_get_now
    L10_2 = A1_2.exec_time
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L10_2 = A2_2.throw
      L11_2 = "chest is not available: "
      L12_2 = L9_2
      L11_2 = L11_2 .. L12_2
      L10_2(L11_2)
    end
    L11_2 = L7_2
    L10_2 = L7_2.on_chest_got
    L12_2 = A1_2.exec_time
    L14_2 = L7_2
    L13_2 = L7_2.is_play_along
    L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    A2_2.force_checker = "chest_select"
  else
    L7_2 = L4_2.type
    L8_2 = L2_1.extra_reward_type
    L8_2 = L8_2.none
    if L7_2 == L8_2 then
      L7_2 = L4_2.tag
      if L7_2 ~= "" then
        L8_2 = A0_2
        L7_2 = A0_2.take_chest
        L9_2 = A1_2
        L10_2 = A2_2
        L11_2 = L4_2
        L7_2(L8_2, L9_2, L10_2, L11_2)
    end
    else
      L7_2 = L4_2.type
      L8_2 = L2_1.extra_reward_type
      L8_2 = L8_2.rune
      if L7_2 == L8_2 then
        L7_2 = L4_2.choose
        if L7_2 then
          L7_2 = 1
          L8_2 = L4_2.amount
          if not L8_2 then
            L8_2 = 1
          end
          L9_2 = 1
          for L10_2 = L7_2, L8_2, L9_2 do
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = A2_2.rewards
            L13_2 = {}
            L14_2 = L4_2.type
            L13_2.type = L14_2
            L14_2 = A2_2.args
            L14_2 = L14_2.runes_id
            L14_2 = L14_2[L10_2]
            L13_2.id = L14_2
            L11_2(L12_2, L13_2)
          end
      end
      else
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = A2_2.rewards
        L9_2 = {}
        L10_2 = L4_2.type
        L9_2.type = L10_2
        L10_2 = L4_2.id
        L9_2.id = L10_2
        L10_2 = L4_2.amount
        L9_2.amount = L10_2
        L10_2 = L4_2.tag
        L9_2.tag = L10_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L7_2 = ipairs
  L8_2 = A2_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A2_2
    L12_2 = A2_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.add_points
  L9_2 = L4_2.points
  L9_2 = -L9_2
  L7_2(L8_2, L9_2)
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L6_2
  L9_2 = A3_2
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.save_completed_rewards
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

L6_1.buy_reward = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L1_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = 1
  L8_2 = A3_2.amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "valor_tree"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2 or L14_2
    if not L11_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L6_1.take_chest = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_completed_rewards
    L3_2 = L3_2(L4_2)
  end
  if L3_2 then
    L4_2 = #L3_2
    if 0 < L4_2 then
      L4_2 = ipairs
      L5_2 = L3_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        if L8_2 == A1_2 then
          L9_2 = true
          return L9_2
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L6_1.has_reward = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = A0_2.rewards
  if L2_2 == 0 then
    return L1_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.rewards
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

L6_1.get_completed_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = #A1_2
    if 0 < L2_2 then
      L2_2 = table
      L2_2 = L2_2.concat
      L3_2 = A1_2
      L4_2 = ";"
      L2_2 = L2_2(L3_2, L4_2)
      A0_2.rewards = L2_2
  end
  else
    A0_2.rewards = 0
  end
end

L6_1.save_completed_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_completed_rewards
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L3_2[L8_2] = true
  end
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.def
  if L6_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.rewards
    if L6_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.rewards
      L6_2 = L6_2.list
      L4_2 = L6_2.by_num_sorted
    end
  end
  if not L4_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.num
    L11_2 = L3_2[L11_2]
    if not L11_2 then
      L11_2 = true
      L12_2 = L10_2.prev_rewards
      if L12_2 then
        L12_2 = L10_2.prev_rewards
        L12_2 = #L12_2
        if 0 < L12_2 then
          L11_2 = false
          L12_2 = ipairs
          L13_2 = L10_2.prev_rewards
          if not L13_2 then
            L13_2 = {}
          end
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = L3_2[L16_2]
            if L17_2 then
              L11_2 = true
            end
          end
        end
      end
      L12_2 = L10_2.pass_lock
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.get_pass
        L14_2 = A1_2
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L13_2 = L10_2.level
          L14_2 = L12_2.unlocks_level
          if not (L13_2 > L14_2) then
            goto lbl_73
          end
        end
        L11_2 = false
      end
      ::lbl_73::
      if L11_2 then
        L12_2 = A0_2.points
        L13_2 = L10_2.points
        if L12_2 >= L13_2 then
          L12_2 = true
          return L12_2
        end
      end
    end
  end
  L6_2 = false
  return L6_2
end

L6_1.has_available_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_completed_rewards
    L3_2 = L3_2(L4_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_reward
  L6_2 = A1_2.num
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  L5_2 = A1_2.prev_rewards
  if L5_2 then
    L5_2 = A1_2.prev_rewards
    L5_2 = #L5_2
    if 0 < L5_2 then
      L4_2 = false
      L5_2 = ipairs
      L6_2 = A1_2.prev_rewards
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L11_2 = A0_2
        L10_2 = A0_2.has_reward
        L12_2 = L9_2
        L13_2 = L3_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        if L10_2 then
          L4_2 = true
        end
      end
    end
  end
  return L4_2
end

L6_1.is_reward_available = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_completed_rewards
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_reward
  L6_2 = A1_2.num
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = "completed"
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_reward_available
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_pass
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A1_2.pass_lock
    if L5_2 then
      if L4_2 then
        L5_2 = A1_2.level
        L6_2 = L4_2.unlocks_level
        if not (L5_2 > L6_2) then
          goto lbl_31
        end
      end
      L5_2 = "not_resource"
      return L5_2
    end
    ::lbl_31::
    L5_2 = A0_2.points
    L6_2 = A1_2.points
    if L5_2 < L6_2 then
      L5_2 = "not_resource"
      if L5_2 then
        goto lbl_39
      end
    end
    L5_2 = "available"
    ::lbl_39::
    return L5_2
  end
  L4_2 = "common"
  return L4_2
end

L6_1.get_reward_status = L7_1
return L6_1
