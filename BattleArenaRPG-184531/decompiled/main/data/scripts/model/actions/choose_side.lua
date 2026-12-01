local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.time"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.simple"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L3_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.name = "choose_side"

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.mul = 1
    L3_2.active = true
    L4_2 = A0_2.started_at
    L3_2.start_at = L4_2
    L4_2 = A0_2.started_at
    L5_2 = L2_2.length
    L4_2 = L4_2 + L5_2
    L3_2.end_at = L4_2
    return L3_2
  else
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.mul = 1
    L3_2.active = false
    return L3_2
  end
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L1_1.settings
  L3_2 = L3_2.choose_side_max_level
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.rewarded_at
  if L2_2 then
    L2_2 = A0_2.rewarded_at
    if 0 < L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = L1_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.choose_side
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.started_at
  L3_2 = 0 < L3_2
  return L3_2
end

L5_1.is_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.started_at
  if L2_2 then
    L2_2 = A0_2.started_at
    if 0 < L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L1_1.settings
  L3_2 = L3_2.choose_side_max_level
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.isometric_tutorial
  if L2_2 == 1 then
    L2_2 = A0_2.root
    L2_2 = L2_2.stages
    L2_2 = L2_2[1]
    L3_2 = L2_2.stars
    if 0 < L3_2 then
      L3_2 = true
      return L3_2
    end
  else
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L2_2 = L2_2.tutorial
    L2_2 = L2_2.intro
    if 50 <= L2_2 then
      L2_2 = A0_2.root
      L2_2 = L2_2.user
      L2_2 = L2_2.tutorial
      L2_2 = L2_2.intro
      if L2_2 < 100 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.need_start = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.choose_side
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "no need start choose_side"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_action_extra_data
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.hero_pair
    if L5_2 then
      L5_2 = A1_2.exec_time
      A0_2.started_at = L5_2
      L5_2 = L4_2.hero_pair
      L5_2 = L5_2.l
      A0_2.left_hero = L5_2
      L5_2 = L4_2.hero_pair
      L5_2 = L5_2.r
      A0_2.right_hero = L5_2
  end
  else
    L5_2 = A2_2.throw
    L6_2 = "no extra data for choose_side"
    L5_2(L6_2)
  end
end

L5_1.accept = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L1_1.actions
  L4_2 = L4_2.by_name
  L4_2 = L4_2.choose_side
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.get_action_extra_data
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = L5_2.all_donate_id
  if L6_2 == L7_2 then
    L6_2 = A0_2.left_hero
    if not L6_2 then
      L6_2 = 0
    end
    if L6_2 ~= 0 then
      L6_2 = A0_2.right_hero
      if not L6_2 then
        L6_2 = 0
      end
      if L6_2 ~= 0 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A2_2.rewards
        L8_2 = {}
        L9_2 = L4_1.reward_type
        L9_2 = L9_2.item
        L8_2.type = L9_2
        L9_2 = A0_2.left_hero
        L8_2.id = L9_2
        L9_2 = L5_2.amount
        if not L9_2 then
          L9_2 = 1
        end
        L8_2.amount = L9_2
        L6_2(L7_2, L8_2)
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A2_2.rewards
        L8_2 = {}
        L9_2 = L4_1.reward_type
        L9_2 = L9_2.item
        L8_2.type = L9_2
        L9_2 = A0_2.right_hero
        L8_2.id = L9_2
        L9_2 = L5_2.amount
        if not L9_2 then
          L9_2 = 1
        end
        L8_2.amount = L9_2
        L6_2(L7_2, L8_2)
        A0_2.rewarded_at = A3_2
      end
    end
  else
    L6_2 = A0_2.soul_stone_id
    if L6_2 then
      L6_2 = A0_2.soul_stone_id
      if 0 < L6_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = A2_2.rewards
        L8_2 = {}
        L9_2 = L4_1.reward_type
        L9_2 = L9_2.item
        L8_2.type = L9_2
        L9_2 = A0_2.soul_stone_id
        L8_2.id = L9_2
        L9_2 = L5_2.amount
        if not L9_2 then
          L9_2 = 1
        end
        L8_2.amount = L9_2
        L6_2(L7_2, L8_2)
        A0_2.rewarded_at = A3_2
    end
    else
      L6_2 = A2_2.throw
      L7_2 = "Buy choose_side is not available for product "
      L8_2 = A2_2.args
      L8_2 = L8_2.product_id
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
    end
  end
end

L5_1.do_purchase = L6_1
return L5_1
