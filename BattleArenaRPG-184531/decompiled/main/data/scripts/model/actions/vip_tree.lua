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
L6_1.name = "vip_tree"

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
  L2_2 = L1_1.vip_tree
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.vip_tree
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
  L2_2 = L1_1.vip_tree
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.vip_tree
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
  L3_2 = L1_1.vip_tree
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L1_1.vip_tree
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
    L5_2 = "vip_tree not need start"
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
  L5_2 = A0_2
  L4_2 = A0_2.generate_skin_rnd_variants
  L6_2 = A1_2
  L7_2 = L3_2.def
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.action_id = L4_2
end

L6_1.start = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.points
  L4_2 = L1_1.vip_tree_settings
  L4_2 = L4_2.points_coins_price
  L3_2 = L3_2 * L4_2
  if 0 < L3_2 then
    L4_2 = {}
    L5_2 = L2_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L4_2.title = "action.vip_tree.title"
    L4_2.text = "action.vip_tree_complete.text"
    L4_2.accept_action = "get_mail_reward"
    L5_2 = A1_2.exec_time
    L4_2.created_at = L5_2
    L5_2 = A1_2.exec_time
    L6_2 = L1_1.vip_tree_settings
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
    L5_2.is_action = "vip_tree"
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
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L4_2 = L1_1.vip_tree_settings
  L4_2 = L4_2.points_vip_price
  L3_2 = L3_2 * L4_2
  return L2_2(L3_2)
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
        L6_2 = A2_2.excellence_points
        if not L6_2 then
          L6_2 = 0
        end
        L6_2 = L6_2 + L5_2
        A2_2.excellence_points = L6_2
        L7_2 = A2_2
        L6_2 = A2_2.emmit_stat_event
        L8_2 = "gain"
        L9_2 = {}
        L10_2 = "vip_tree"
        L9_2.k1 = "vip"
        L11_2 = A0_2.points
        L9_2.value = L11_2
        L9_2.count = L5_2
        L9_2.type = "excellence_points"
        L9_2[1] = L10_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
end

L6_1.exchane_vip_points_to_points = L7_1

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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
        L11_2 = L9_2.type
        L12_2 = L2_1.extra_reward_type
        L12_2 = L12_2.skin_rnd
        if L11_2 == L12_2 then
          L11_2 = L9_2.id
          if not L11_2 then
            L12_2 = A0_2
            L11_2 = A0_2.get_skin_rnd_id
            L13_2 = L2_2.def
            L13_2 = L13_2.id
            L14_2 = L9_2.num
            L11_2 = L11_2(L12_2, L13_2, L14_2)
          end
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2[L10_2]
          L14_2 = setmetatable
          L15_2 = {}
          L15_2.id = L11_2
          L16_2 = {}
          L16_2.__index = L9_2
          L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
          L12_2(L13_2, L14_2, L15_2, L16_2)
        else
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L4_2[L10_2]
          L13_2 = L9_2
          L11_2(L12_2, L13_2)
        end
      end
      return L4_2
    end
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_main_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_pass
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.points_pass_coefficient
      if L3_2 then
        goto lbl_17
      end
    end
    L3_2 = 1
    ::lbl_17::
    L4_2 = {}
    L5_2 = L2_1.reward_type
    L5_2 = L5_2.excellence_points
    L4_2.type = L5_2
    L5_2 = L2_2.def
    L5_2 = L5_2.points_by_quest
    L5_2 = L5_2 * L3_2
    L4_2.amount = L5_2
    L5_2 = 1 < L3_2
    L4_2.modified = L5_2
    return L4_2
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
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    if L3_2 then
      L3_2 = A0_2.root
      L3_2 = L3_2.donate
      L4_2 = L1_1.vip_tree_settings
      L4_2 = L4_2.pass_donate_id
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.last_purchased_at
      L4_2 = A0_2.root
      L4_2 = L4_2.donate
      L5_2 = L1_1.vip_tree_settings
      L5_2 = L5_2.advanced_pass_donate_id
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.last_purchased_at
      if 0 < L3_2 then
        L5_2 = L2_2.start_at
      end
      L5_2 = L3_2 > L5_2
      return L5_2
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.has_pass = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = 86400
    L4_2 = L2_2.def
    L4_2 = L4_2.start_at
    L4_2 = A1_2 - L4_2
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = L4_2 / L3_2
    L5_2 = L5_2(L6_2)
    L6_2 = math
    L6_2 = L6_2.max
    L7_2 = L2_2.def
    L7_2 = L7_2.points_pass_coefficient
    L7_2 = L7_2 - 1
    L8_2 = 1
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_2 * L6_2
    L8_2 = L2_2.def
    L8_2 = L8_2.points_by_quest
    L7_2 = L7_2 * L8_2
    L8_2 = L1_1.vip_tree_settings
    L8_2 = L8_2.daily_quest_count
    L7_2 = L7_2 * L8_2
    return L7_2
  end
  L3_2 = 0
  return L3_2
end

L6_1.get_compensation_points = L7_1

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
    L6_2 = "vip_tree action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.has_pass
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "vip_tree action duplicate donate: "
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
    L13_2 = L2_1.extra_reward_type
    L13_2 = L13_2.excellence_points
    if L12_2 == L13_2 then
      L5_2 = L11_2.amount
      L13_2 = A2_2
      L12_2 = A2_2.emmit_stat_event
      L14_2 = "gain"
      L15_2 = {}
      L16_2 = "vip_tree"
      L15_2.k1 = "moment"
      L17_2 = A0_2.points
      L15_2.value = L17_2
      L15_2.count = L5_2
      L15_2.type = "excellence_points"
      L15_2[1] = L16_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_compensation_points
  L9_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2)
  if 0 < L7_2 then
    L9_2 = A2_2
    L8_2 = A2_2.add_item
    L10_2 = A1_2
    L11_2 = {}
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.excellence_points
    L11_2.type = L12_2
    L11_2.amount = L7_2
    L12_2 = {}
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = A2_2
    L8_2 = A2_2.emmit_stat_event
    L10_2 = "gain"
    L11_2 = {}
    L12_2 = "vip_tree"
    L11_2.k1 = "compensation"
    L13_2 = A0_2.points
    L11_2.value = L13_2
    L11_2.count = L7_2
    L11_2.type = "excellence_points"
    L11_2[1] = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = A2_2.excellence_points
  if not L8_2 then
    L8_2 = 0
  end
  L8_2 = L8_2 + L5_2
  L8_2 = L8_2 + L7_2
  A2_2.excellence_points = L8_2
end

L6_1.do_purchase = L7_1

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
    L7_2 = "vip_tree action no def for reward"
    L6_2(L7_2)
  end
  L6_2 = A0_2.points
  L7_2 = L4_2.points
  if L6_2 < L7_2 then
    L6_2 = A2_2.throw
    L7_2 = "vip_tree action not enough points"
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
    L8_2 = "vip_tree action reward not available"
    L7_2(L8_2)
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
      L8_2 = L8_2.skin_rnd
      if L7_2 == L8_2 then
        L8_2 = A0_2
        L7_2 = A0_2.collect_random_skin
        L9_2 = A1_2
        L10_2 = L4_2
        L11_2 = A2_2
        L12_2 = L5_2.def
        L12_2 = L12_2.id
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      else
        L7_2 = L4_2.type
        L8_2 = L2_1.extra_reward_type
        L8_2 = L8_2.rune_rnd
        if L7_2 == L8_2 then
          L8_2 = A0_2
          L7_2 = A0_2.collect_random_runes
          L9_2 = A1_2
          L10_2 = L4_2
          L11_2 = A2_2
          L7_2(L8_2, L9_2, L10_2, L11_2)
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
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.tag
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.get_rnd_runes
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L5_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L6_1.collect_random_runes = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A2_2.id
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_skin_rnd_id
    L7_2 = A4_2
    L8_2 = A2_2.num
    L5_2 = L5_2(L6_2, L7_2, L8_2)
  end
  L6_2 = L4_1.get_rnd_skin
  L7_2 = A1_2
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.skins
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L8_2 = L4_1.is_premium
  L9_2 = L7_2.hero
  L9_2 = L9_2.id
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = L1_1.evolve_levels
    L8_2 = L8_2.by_id
    L9_2 = L7_2.hero
    L9_2 = L9_2.initial_stars
    if not L9_2 then
      L9_2 = 1
    end
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.summon_fragments
    L9_2 = A1_2.ds
    L9_2 = L9_2.heroes
    L10_2 = L7_2.hero
    L10_2 = L10_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.is_unlocked
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A3_2.rewards
      L12_2 = {}
      L13_2 = L2_1.reward_type
      L13_2 = L13_2.item
      L12_2.type = L13_2
      L13_2 = L7_2.hero
      L13_2 = L13_2.soul_stone_id
      L12_2.id = L13_2
      L12_2.amount = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A3_2.rewards
  L10_2 = {}
  L11_2 = L2_1.reward_type
  L11_2 = L11_2.skin
  L10_2.type = L11_2
  L10_2.id = L6_2
  L10_2.amount = 1
  L8_2(L9_2, L10_2)
end

L6_1.collect_random_skin = L7_1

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
    L13_2.mechanics = "vip_tree"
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
      L12_2 = ipairs
      L13_2 = L10_2.prev_rewards
      if not L13_2 then
        L13_2 = {}
      end
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        if L11_2 then
          L11_2 = L3_2[L16_2]
        end
      end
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_completed_rewards
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_reward
  L5_2 = A1_2.num
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = "completed"
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_reward_available
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = A0_2.points
    L4_2 = A1_2.points
    if L3_2 < L4_2 then
      L3_2 = "not_resource"
      if L3_2 then
        goto lbl_25
      end
    end
    L3_2 = "available"
    ::lbl_25::
    return L3_2
  end
  L3_2 = "common"
  return L3_2
end

L6_1.get_reward_status = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.active
    if L4_2 then
      L4_2 = A0_2.root
      L4_2 = L4_2.donate
      L5_2 = L1_1.vip_tree_settings
      L5_2 = L5_2.pass_donate_id
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.last_purchased_at
      if 0 < L4_2 then
        L5_2 = L3_2.start_at
        if L4_2 > L5_2 then
          L5_2 = false
          return L5_2
        end
      end
      L6_2 = A0_2
      L5_2 = A0_2.get_pass_rewards
      L7_2 = A1_2
      L8_2 = L1_1.vip_tree_settings
      L8_2 = L8_2.advanced_pass_donate_id
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L5_2 = L5_2.rewards
      L6_2 = ipairs
      L7_2 = L5_2 or L7_2
      if not L5_2 then
        L7_2 = {}
      end
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.type
        L12_2 = L2_1.extra_reward_type
        L12_2 = L12_2.skin
        if L11_2 == L12_2 then
          L11_2 = L10_2.id
          if A2_2 == L11_2 then
            L11_2 = true
            L12_2 = L3_2.end_at
            return L11_2, L12_2
          end
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L6_1.is_skin_in_action_available = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A2_2.rewards
  L5_2 = L5_2.list
  L5_2 = L5_2.by_num_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.extra_reward_type
    L10_2 = L10_2.skin_rnd
    if L9_2 == L10_2 then
      L9_2 = L8_2.id
      if not L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = {}
        L12_2 = L8_2.num
        L11_2.num = L12_2
        L12_2 = L8_2.tag
        L11_2.type = L12_2
        L12_2 = L8_2.linked
        L11_2.linked = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.skin_variants
  L5_2 = L4_2
  L4_2 = L4_2.generate
  L6_2 = "vip_tree"
  L7_2 = A2_2.id
  L8_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.generate_skin_rnd_variants = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  L3_2 = L3_2.skin_variants
  L4_2 = L3_2
  L3_2 = L3_2.get_skin_rnd_id
  L5_2 = "vip_tree"
  L6_2 = A1_2
  L7_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2, L7_2)
end

L6_1.get_skin_rnd_id = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.id
  L6_2 = A0_2.root
  L6_2 = L6_2.skin_variants
  L7_2 = L6_2
  L6_2 = L6_2.get_all_variants
  L8_2 = "vip_tree"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0
  L8_2 = A2_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L5_2 - L10_2
    L11_2 = L6_2[L11_2]
    if L11_2 then
      L13_2 = L11_2
      L12_2 = L11_2.get_variants
      L14_2 = true
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = {}
      end
      L13_2 = pairs
      L14_2 = L12_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L3_2
        L20_2 = {}
        L20_2.id = L17_2
        L21_2 = L2_1.extra_reward_type
        L21_2 = L21_2.skin_rnd
        L20_2.type = L21_2
        L18_2(L19_2, L20_2)
      end
    end
    L12_2 = L1_1.vip_tree
    L12_2 = L12_2.by_id
    L13_2 = L5_2 - L10_2
    L12_2 = L12_2[L13_2]
    if L12_2 then
      L13_2 = L12_2.pass
      if L13_2 then
        L13_2 = ipairs
        L14_2 = L12_2.pass
        L14_2 = L14_2.list
        L14_2 = L14_2.by_donate_id_sorted
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = ipairs
          L19_2 = L17_2.rewards
          L18_2, L19_2, L20_2 = L18_2(L19_2)
          for L21_2, L22_2 in L18_2, L19_2, L20_2 do
            L23_2 = L22_2.type
            L24_2 = L2_1.extra_reward_type
            L24_2 = L24_2.skin
            if L23_2 == L24_2 then
              L23_2 = table
              L23_2 = L23_2.insert
              L24_2 = L3_2
              L25_2 = {}
              L26_2 = L22_2.id
              L25_2.id = L26_2
              L26_2 = L2_1.extra_reward_type
              L26_2 = L26_2.skin
              L25_2.type = L26_2
              L23_2(L24_2, L25_2)
            end
          end
        end
      end
    end
  end
  return L3_2
end

L6_1.get_past_skins_exeptions = L7_1
return L6_1
