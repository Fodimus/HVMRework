local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.common"
L5_1 = L5_1(L6_1)
L6_1 = {}

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.check_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.have_cd
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_action
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L6_1.can_start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.last_started_at
  L3_2 = A0_2.last_taken_at
  L4_2 = A0_2.def
  L4_2 = L4_2.length
  L5_2 = A1_2 >= L2_2
  return L5_2
end

L6_1.is_active = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.last_started_at
  L3_2 = A0_2.last_taken_at
  L4_2 = A0_2.def
  L4_2 = L4_2.length
  if L2_2 < L3_2 then
    L5_2 = L0_1.settings
    L5_2 = L5_2.short_offer_repeat_cd_positive
    L6_2 = L3_2 + L5_2
    L6_2 = A1_2 <= L6_2
    return L6_2
  else
    L5_2 = L0_1.settings
    L5_2 = L5_2.short_offer_repeat_cd_negative
    L6_2 = L2_2 + L4_2
    L6_2 = L6_2 + L5_2
    L6_2 = A1_2 <= L6_2
    return L6_2
  end
end

L6_1.have_cd = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.exec_time
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.server_time
    L3_2 = L3_2(L4_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_offer_id
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.last_id = L4_2
  A0_2.last_started_at = L3_2
  L4_2 = A2_2.item_id
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.item_id = L4_2
end

L6_1.start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.need_reset
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.short_offers
    L3_2 = L2_2
    L2_2 = L2_2.find_max_donate
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = L2_2.price
      if L3_2 then
        goto lbl_19
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.get_first_id
    L3_2 = L3_2(L4_2)
    do return L3_2 end
    ::lbl_19::
    L3_2 = L2_2.price
    L4_2 = ipairs
    L5_2 = A0_2.def
    L5_2 = L5_2.config
    L5_2 = L5_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.donate
      L9_2 = L9_2.price
      if L3_2 <= L9_2 then
        L11_2 = A0_2
        L10_2 = A0_2.variant_available
        L12_2 = L8_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L10_2 = L8_2.id
          return L10_2
        end
      end
    end
    L4_2 = A0_2.def
    L4_2 = L4_2.config
    L4_2 = L4_2.by_id_sorted
    L5_2 = A0_2.def
    L5_2 = L5_2.config
    L5_2 = L5_2.by_id_sorted
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.id
    return L4_2
  else
    L2_2 = A0_2.last_taken_at
    L3_2 = A0_2.last_started_at
    if L2_2 > L3_2 then
      L2_2 = math
      L2_2 = L2_2.min
      L3_2 = A0_2.last_id
      L3_2 = L3_2 + 1
      L4_2 = A0_2.def
      L4_2 = L4_2.config
      L4_2 = L4_2.by_id_sorted
      L4_2 = #L4_2
      L2_2 = L2_2(L3_2, L4_2)
      return L2_2
    else
      L2_2 = math
      L2_2 = L2_2.max
      L3_2 = A0_2.last_id
      L3_2 = L3_2 - 1
      L4_2 = 1
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L2_2
      L4_2 = A0_2.def
      L4_2 = L4_2.config
      L4_2 = L4_2.by_id_sorted
      L4_2 = #L4_2
      L5_2 = 1
      for L6_2 = L3_2, L4_2, L5_2 do
        L7_2 = A0_2.def
        L7_2 = L7_2.config
        L7_2 = L7_2.by_id_sorted
        L7_2 = L7_2[L6_2]
        L9_2 = A0_2
        L8_2 = A0_2.variant_available
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          return L6_2
        end
      end
      return L2_2
    end
  end
end

L6_1.setup_offer_id = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L0_1.settings
  L2_2 = L2_2.short_offer_reset_period
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L4_2 = A1_2.exec_time
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L5_2 = L4_1.day_of_time_at
  L6_2 = L4_2
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.day_of_time_at
  L7_2 = A0_2.last_started_at
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2 + L2_2
  L7_2 = L5_2 >= L7_2
  return L7_2
end

L6_1.need_reset = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.last_started_at
  L2_2 = A0_2.def
  L2_2 = L2_2.length
  L3_2 = L1_2 + L2_2
  return L3_2
end

L6_1.get_end_time = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.offer_name
  return L1_2
end

L6_1.get_name = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = A0_2.def
  L3_2 = L3_2.level
  L4_2 = L2_2 >= L3_2
  return L4_2
end

L6_1.check_level = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L2_2 = L2_2.related_action
  if not L2_2 or L2_2 == "" then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = L3_2.active
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_22::
  L4_2 = A0_2.def
  L4_2 = L4_2.related_action_time
  if not L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L3_2.end_at
  if L5_2 then
    L5_2 = L3_2.end_at
    L5_2 = L5_2 - A1_2
    L6_2 = L4_2 < L5_2
    return L6_2
  end
  L5_2 = false
  return L5_2
end

L6_1.check_action = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.config
  L1_2 = L1_2.by_id
  L2_2 = A0_2.last_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.product_id
  return L2_2
end

L6_1.get_product_id = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.need_parameter
  return L1_2
end

L6_1.need_parameter = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = ipairs
    L11_2 = L0_1._heroes_by_league
    L11_2 = L11_2[L9_2]
    if not L11_2 then
      L11_2 = {}
    end
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L3_1.can_be_dropped
      L16_2 = L14_2
      L17_2 = A3_2
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L15_2 = L14_2.no_drop
        if not L15_2 then
          L15_2 = A2_2.ds
          L15_2 = L15_2.heroes
          L16_2 = L14_2.id
          L15_2 = L15_2[L16_2]
          L17_2 = L15_2
          L16_2 = L15_2.is_unlocked
          L16_2 = L16_2(L17_2)
          if not L16_2 then
            L16_2 = table
            L16_2 = L16_2.insert
            L17_2 = L4_2
            L18_2 = {}
            L19_2 = L14_2.soul_stone_id
            L18_2.stone_id = L19_2
            L19_2 = L14_2.get_level
            L18_2.get_level = L19_2
            L16_2(L17_2, L18_2)
          else
            L16_2 = table
            L16_2 = L16_2.insert
            L17_2 = L5_2
            L18_2 = {}
            L19_2 = L14_2.soul_stone_id
            L18_2.stone_id = L19_2
            L19_2 = L14_2.get_level
            L18_2.get_level = L19_2
            L16_2(L17_2, L18_2)
          end
        end
      end
    end
  end
  L6_2 = L4_2[1]
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "[short_offer] not found lock heroes for generate^ use all"
    L8_2 = A0_2
    L6_2(L7_2, L8_2)
    L4_2 = L5_2
  end
  return L4_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L0_1.pvp_arena_leagues
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L4_2 = L3_2[L4_2]
  L4_2 = L4_2.id
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2 + 1
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = A1_2
  L10_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = L6_2[1]
  if not L7_2 then
    L7_2 = math
    L7_2 = L7_2.max
    L8_2 = L5_2 - 2
    L9_2 = 1
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = "[short_offer] not found lock heroes for generate^ use down"
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = L7_1
    L9_2 = L7_2
    L10_2 = L5_2 - 1
    L11_2 = A1_2
    L12_2 = A2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L6_2 = L8_2
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.get_level
    L3_3 = A1_3.get_level
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2[L8_2]
  L10_2 = L9_2.get_level
  while L9_2 do
    L11_2 = L9_2.get_level
    if L11_2 ~= L10_2 then
      break
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L7_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L8_2 = L8_2 + 1
    L9_2 = L6_2[L8_2]
  end
  L11_2 = table
  L11_2 = L11_2.sort
  L12_2 = L7_2
  
  function L13_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.stone_id
    L3_3 = A1_3.stone_id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.rand
  L13_2 = L11_2
  L12_2 = L11_2.random_element
  L14_2 = L7_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.stone_id
  return L12_2
end

L6_1.generate_item_id = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.def
  L1_2._def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_name
  L2_2 = L2_2(L3_2)
  L1_2.name = L2_2
  L2_2 = A0_2.last_started_at
  L1_2.start_at = L2_2
  L2_2 = A0_2.last_taken_at
  L1_2.taken_at = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_end_time
  L2_2 = L2_2(L3_2)
  L1_2.end_at = L2_2
  L2_2 = A0_2.last_id
  L1_2.price_id = L2_2
  L2_2 = A0_2.item_id
  L1_2.item_id = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_product_id
  L2_2 = L2_2(L3_2)
  L1_2.product_id = L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.config
  L2_2 = L2_2.by_id
  L3_2 = A0_2.last_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.donate
  L1_2.donate_def = L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.config
  L2_2 = L2_2.by_id
  L3_2 = A0_2.last_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.rewards
  L1_2.rewards = L2_2
  return L1_2
end

L6_1.get_info = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[short_offer] action"
    L6_2 = A0_2.def
    L6_2 = L6_2.offer_name
    L7_2 = "not active at: "
    L8_2 = A3_2
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    L4_2(L5_2)
  end
  A0_2.last_taken_at = A3_2
  L4_2 = A0_2.def
  L4_2 = L4_2.config
  L4_2 = L4_2.by_id
  L5_2 = A0_2.last_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.rewards
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.extra_reward_type
    L11_2 = L11_2.skillpoints
    if L10_2 == L11_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L11_2 = L10_2
      L10_2 = L10_2.add_skillpoints
      L12_2 = L9_2.amount
      L13_2 = A1_2.exec_time
      L10_2(L11_2, L12_2, L13_2)
    else
      L10_2 = L9_2.type
      L11_2 = L1_1.extra_reward_type
      L11_2 = L11_2.item
      if L10_2 == L11_2 then
        L10_2 = {}
        L11_2 = L9_2.type
        L10_2.type = L11_2
        L11_2 = A0_2.item_id
        L10_2.id = L11_2
        L11_2 = L9_2.amount
        L10_2.amount = L11_2
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A2_2.rewards
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      else
        L10_2 = L9_2.type
        L11_2 = L1_1.extra_reward_type
        L11_2 = L11_2.pair_chest
        if L10_2 == L11_2 then
          L10_2 = A1_2.ds
          L10_2 = L10_2.pair_chests
          L11_2 = L9_2.id
          L10_2 = L10_2[L11_2]
          L12_2 = L10_2
          L11_2 = L10_2.is_available_to_get_now
          L13_2 = A1_2.exec_time
          L11_2, L12_2 = L11_2(L12_2, L13_2)
          if not L11_2 then
            L13_2 = A2_2.throw
            L14_2 = "chest is not available: "
            L15_2 = L12_2
            L14_2 = L14_2 .. L15_2
            L13_2(L14_2)
          end
          L14_2 = L10_2
          L13_2 = L10_2.on_chest_got
          L15_2 = A1_2.exec_time
          L17_2 = L10_2
          L16_2 = L10_2.is_play_along
          L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L16_2(L17_2)
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
          A2_2.force_checker = "chest_select"
        else
          L10_2 = L9_2.type
          L11_2 = L1_1.extra_reward_type
          L11_2 = L11_2.none
          if L10_2 == L11_2 then
            L10_2 = L9_2.chest
            if L10_2 ~= "" then
              L10_2 = A1_2.ds
              L10_2 = L10_2.user
              L10_2 = L10_2.pvp_arena
              L11_2 = L10_2
              L10_2 = L10_2.get_current_league
              L12_2 = A1_2.exec_time
              L10_2 = L10_2(L11_2, L12_2)
              L11_2 = 1
              L12_2 = L0_1.pvp_arena_leagues
              L12_2 = L12_2.by_id
              L12_2 = L12_2[L10_2]
              if L12_2 then
                L13_2 = L12_2.chest_level
                L11_2 = L13_2 or L11_2
                if not L13_2 then
                end
              end
              L13_2 = {}
              A2_2.chests = L13_2
              L13_2 = {}
              L14_2 = {}
              L13_2.rewards = L14_2
              A2_2.chest_drop = L13_2
              L13_2 = 1
              L14_2 = L9_2.amount
              L15_2 = 1
              for L16_2 = L13_2, L14_2, L15_2 do
                L17_2 = {}
                L18_2 = L9_2.chest
                L17_2.type = L18_2
                L17_2.level = L11_2
                L17_2.mechanics = "short_offer"
                L18_2 = L2_1.generate
                L19_2 = A1_2
                L20_2 = L17_2
                L21_2 = A2_2
                L18_2 = L18_2(L19_2, L20_2, L21_2)
                L19_2 = ipairs
                L20_2 = L18_2
                L19_2, L20_2, L21_2 = L19_2(L20_2)
                for L22_2, L23_2 in L19_2, L20_2, L21_2 do
                  L24_2 = table
                  L24_2 = L24_2.insert
                  L25_2 = A2_2.chest_drop
                  L25_2 = L25_2.rewards
                  L26_2 = L23_2
                  L24_2(L25_2, L26_2)
                  L24_2 = table
                  L24_2 = L24_2.insert
                  L25_2 = A2_2.rewards
                  L26_2 = L23_2
                  L24_2(L25_2, L26_2)
                end
                L19_2 = {}
                L20_2 = L9_2.chest
                L19_2.type = L20_2
                L19_2.level = L11_2
                L19_2.rewards = L18_2
                L20_2 = table
                L20_2 = L20_2.insert
                L21_2 = A2_2.chests
                L22_2 = L19_2
                L20_2(L21_2, L22_2)
              end
          end
          else
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A2_2.rewards
            L12_2 = L9_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    end
  end
  L5_2 = true
  return L5_2
end

L6_1.do_purchase = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.def
  L2_2 = L2_2.config
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.variant_available
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = L5_2.id
      return L6_2
    end
  end
  L1_2 = 1
  return L1_2
end

L6_1.get_first_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_platform
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.is_element_in_table
  L5_2 = A1_2.skip_platforms
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L4_2
  return L5_2
end

L6_1.variant_available = L8_1
return L6_1
