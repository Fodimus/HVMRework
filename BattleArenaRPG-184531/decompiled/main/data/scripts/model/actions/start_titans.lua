local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.simple"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.name = "start_titans"

function L6_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L5_1.day_reset_time = L6_1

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
    L4_2 = {}
    L5_2 = L3_2.name
    L4_2.name = L5_2
    L4_2.def = L3_2
    L5_2 = L3_2.mul
    L4_2.mul = L5_2
    L4_2.active = true
    L5_2 = A0_2.started_at
    L4_2.start_at = L5_2
    L5_2 = A0_2.started_at
    L6_2 = L3_2.length
    L5_2 = L5_2 + L6_2
    L4_2.end_at = L5_2
    return L4_2
  end
  L4_2 = {}
  L5_2 = A0_2.name
  L4_2.name = L5_2
  L4_2.def = L3_2
  L4_2.active = false
  return L4_2
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_last_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 <= 0 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_data
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L5_2 = L3_2.donate_id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_last_purchased_at
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.started_at
  L6_2 = L5_2 <= L6_2
  return L6_2
end

L5_1.is_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = 0
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.started_at
  L4_2 = L2_2.length
  L3_2 = L3_2 + L4_2
  L4_2 = L3_2 - A1_2
  if L4_2 < 0 then
    L4_2 = 0
  end
  return L4_2
end

L5_1.get_last_time = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L8_2 = L2_2[L8_2]
    if not L8_2 then
      L8_2 = L0_1.copy
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = L7_2.id
      if L9_2 then
        L9_2 = L7_2.type
        L10_2 = {}
        L2_2[L9_2] = L10_2
        L9_2 = L7_2.type
        L9_2 = L2_2[L9_2]
        L10_2 = L7_2.id
        L9_2[L10_2] = L8_2
      else
        L9_2 = L7_2.type
        L2_2[L9_2] = L8_2
      end
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L8_2 = L7_2.type
      L8_2 = L2_2[L8_2]
      L9_2 = L7_2.id
      if L9_2 then
        L9_2 = L7_2.id
        L9_2 = L8_2[L9_2]
        if L9_2 then
          L9_2 = L7_2.id
          L9_2 = L8_2[L9_2]
          L10_2 = L7_2.id
          L10_2 = L8_2[L10_2]
          L10_2 = L10_2.amount
          L11_2 = L7_2.amount
          L10_2 = L10_2 + L11_2
          L9_2.amount = L10_2
      end
      else
        L9_2 = L7_2.id
        if L9_2 then
          L9_2 = L0_1.copy
          L10_2 = L7_2
          L9_2 = L9_2(L10_2)
          L10_2 = L7_2.id
          L8_2[L10_2] = L9_2
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        else
          L9_2 = L8_2.amount
          L10_2 = L7_2.amount
          L9_2 = L9_2 + L10_2
          L8_2.amount = L9_2
        end
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.type
    L3_3 = A1_3.type
    if L2_3 == L3_3 then
      L2_3 = A0_3.id
      if L2_3 then
        L2_3 = A1_3.id
        if L2_3 then
          L2_3 = A0_3.id
          L3_3 = A1_3.id
          L2_3 = L2_3 > L3_3
          return L2_3
      end
      else
        L2_3 = A0_3.id
        L2_3 = not L2_3
        L2_3 = not L2_3
        return L2_3
      end
    else
      L2_3 = A0_3.type
      L3_3 = A1_3.type
      L2_3 = L2_3 < L3_3
      return L2_3
    end
  end
  
  L3_2(L4_2, L5_2)
  return L1_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = L1_1.titans_settings
  L5_2 = L5_2.start_titans_level
  L6_2 = ipairs
  L7_2 = A2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1
    L12_2 = L11_2
    L11_2 = L11_2.get_titan_with_stone
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = A1_2.ds
    L12_2 = L12_2.titans
    L13_2 = L11_2.id
    L12_2 = L12_2[L13_2]
    L14_2 = L12_2
    L13_2 = L12_2.get_stones_for_open
    L13_2 = L13_2(L14_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2
    L16_2 = {}
    L17_2 = L3_1.reward_type
    L17_2 = L17_2.item
    L16_2.type = L17_2
    L17_2 = L11_2.soul_stone_id
    L16_2.id = L17_2
    L16_2.amount = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = L11_2.initial_stars
    L15_2 = L12_2.get_max_level
    L16_2 = L14_2
    L17_2 = L5_2
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L12_2.get_max_rank
    L17_2 = L11_2.id
    L18_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L1_1.titans_levels
    L17_2 = L17_2.by_level
    L17_2 = L17_2[L15_2]
    L18_2 = L17_2.skill_max_lv
    L19_2 = A1_2.ds
    L19_2 = L19_2.titans
    L19_2 = L19_2.calc_exp_items
    L20_2 = 1
    L21_2 = L15_2
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = ipairs
    L21_2 = L19_2
    L20_2, L21_2, L22_2 = L20_2(L21_2)
    for L23_2, L24_2 in L20_2, L21_2, L22_2 do
      L25_2 = table
      L25_2 = L25_2.insert
      L26_2 = L4_2
      L27_2 = L24_2
      L25_2(L26_2, L27_2)
    end
    L20_2 = 1
    L21_2 = L16_2 - 1
    L22_2 = 1
    for L23_2 = L20_2, L21_2, L22_2 do
      L24_2 = A1_2.ds
      L24_2 = L24_2.titans
      L24_2 = L24_2.calc_eq_items
      L25_2 = L11_2.id
      L26_2 = L15_2
      L27_2 = L23_2
      L24_2 = L24_2(L25_2, L26_2, L27_2)
      L25_2 = ipairs
      L26_2 = L24_2
      L25_2, L26_2, L27_2 = L25_2(L26_2)
      for L28_2, L29_2 in L25_2, L26_2, L27_2 do
        L30_2 = table
        L30_2 = L30_2.insert
        L31_2 = L4_2
        L32_2 = L29_2
        L30_2(L31_2, L32_2)
      end
    end
    L20_2 = L1_1.skill_slots
    L20_2 = L20_2.by_id
    L21_2 = L11_2.id
    L20_2 = L20_2[L21_2]
    L22_2 = L12_2
    L21_2 = L12_2.get_elemental_stone
    L21_2 = L21_2(L22_2)
    L22_2 = ipairs
    L23_2 = L20_2.groups
    L22_2, L23_2, L24_2 = L22_2(L23_2)
    for L25_2, L26_2 in L22_2, L23_2, L24_2 do
      L27_2 = L26_2.unlock
      if L16_2 >= L27_2 then
        L27_2 = L26_2.skill_id
        L28_2 = L11_2.basic_skill_id
        if L27_2 ~= L28_2 then
          L27_2 = 1
          L28_2 = L18_2 - 1
          L29_2 = 1
          for L30_2 = L27_2, L28_2, L29_2 do
            L31_2 = L1_1.titans_skills_levelups
            L31_2 = L31_2.by_level
            L31_2 = L31_2[L30_2]
            L32_2 = table
            L32_2 = L32_2.insert
            L33_2 = L4_2
            L34_2 = {}
            L35_2 = L3_1.reward_type
            L35_2 = L35_2[L21_2]
            L34_2.type = L35_2
            L35_2 = L31_2.price
            L34_2.amount = L35_2
            L32_2(L33_2, L34_2)
          end
        end
      end
    end
  end
  L6_2 = L3_2
  L7_2 = L6_1
  L8_2 = L4_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2 = L7_2(L8_2)
  return L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2
end

L5_1.fill_titans_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[start_titans] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.parse_data
  L8_2 = A0_2.rewards
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_2[1]
    if L7_2 then
      goto lbl_30
    end
  end
  L7_2 = log
  L7_2 = L7_2.error
  L8_2 = "[start_titans] not found pack def for product "
  L9_2 = L5_2
  L8_2 = L8_2 .. L9_2
  L7_2(L8_2)
  do return end
  ::lbl_30::
  L8_2 = A0_2
  L7_2 = A0_2.fill_titans_rewards
  L9_2 = A1_2
  L10_2 = L6_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  A2_2.titans_rewards = L8_2
  L9_2 = ipairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A2_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = ipairs
  L10_2 = A2_2.titans_rewards
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A2_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
end

L5_1.do_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.started_at
  if 0 < L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = L3_2.level
  if L4_2 < L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.tutorial
  L4_2 = L4_2.intro
  if L4_2 < 100 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L5_1.need_start = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.need_start
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "not need start action"
    L3_2(L4_2)
  end
  L3_2 = A1_2.exec_time
  A0_2.started_at = L3_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans
  L4_2 = L3_2
  L3_2 = L3_2.add_first_titans
  L3_2(L4_2)
end

L5_1.accept = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_action_extra_data
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L5_1.get_data = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = nil
    return L2_2
  end
  L2_2 = {}
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L2_2
end

L5_1.parse_data = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L7_2 = A0_2
  L6_2 = A0_2.is_active
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "action not active"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.parse_data
  L8_2 = A5_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_data
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L6_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L8_2[L15_2]
    if L16_2 then
      L16_2 = A2_2.throw
      L17_2 = "wrong pack"
      L16_2(L17_2)
    end
    L8_2[L15_2] = true
    L16_2 = L1_1
    L17_2 = L16_2
    L16_2 = L16_2.get_titan_with_stone
    L18_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L4_1.is_legend
    L18_2 = L16_2.id
    L17_2 = L17_2(L18_2)
    if L17_2 then
      L10_2 = L10_2 + 1
    else
      L17_2 = L4_1.is_unic
      L18_2 = L16_2.id
      L17_2 = L17_2(L18_2)
      if not L17_2 then
        L9_2 = L9_2 + 1
      end
    end
  end
  L11_2 = L7_2.common
  if L11_2 == L9_2 then
    L11_2 = L7_2.legend
    if L11_2 == L10_2 then
      goto lbl_56
    end
  end
  L11_2 = A2_2.throw
  L12_2 = "wrong pack"
  L11_2(L12_2)
  ::lbl_56::
  A0_2.rewards = A5_2
  L11_2 = true
  return L11_2
end

L5_1.set_pack = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.started_at = 0
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A0_2.started_at = A1_2
    A0_2.rewards = 0
  end
end

L5_1.restart = L7_1
return L5_1
