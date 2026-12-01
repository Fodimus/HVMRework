local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.drop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.drop_with_arena"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.rune_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = {}

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.collection_settings
  L1_2 = L1_2.daily_cards_time
  L1_2 = L1_2 * 60
  L1_2 = L1_2 * 60
  return L1_2
end

L8_1.free_cards_timeout = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.collection_settings
  L1_2 = L1_2.pack_cards_count
  return L1_2
end

L8_1.get_pack_cards_count = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.collection_settings
  L1_2 = L1_2.pass_daily_cards_count
  return L1_2
end

L8_1.get_free_cards_count = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.collection_settings
  L1_2 = L1_2.video_ad_count
  return L1_2
end

L8_1.get_def_video_views_count = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = {}
  L4_2 = L0_1.collection_settings
  L4_2 = L4_2.all_pass_donate_id_mid
  L5_2 = L0_1.collection_settings
  L5_2 = L5_2.all_pass_donate_id_cheap
  L6_2 = L0_1.collection_settings
  L6_2 = L6_2.all_pass_donate_id_full
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.has_certain_donate_pass
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L8_1.has_full_pass = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.has_certain_donate_pass
      L5_2 = L0_1.collection_settings
      L5_2 = L5_2.pass_donate_id
      L6_2 = L2_2.start_at
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.has_certain_donate_pass
      L6_2 = L0_1.collection_settings
      L6_2 = L6_2.advanced_pass_donate_id
      L7_2 = L2_2.start_at
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.has_certain_donate_pass
      L7_2 = L0_1.collection_settings
      L7_2 = L7_2.legend_pass_donate_id
      L8_2 = L2_2.start_at
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A0_2
      L6_2 = A0_2.has_full_pass
      L8_2 = L2_2.start_at
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L3_2 or L7_2
      L7_2 = L4_2 or L7_2
      L7_2 = L5_2 or L7_2
      if not L3_2 and not L4_2 and not L5_2 then
        L7_2 = L6_2
      end
      return L7_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L8_1.has_donate_pass = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.has_certain_donate_pass
      L5_2 = L0_1.collection_settings
      L5_2 = L5_2.pass_donate_id
      L6_2 = L2_2.start_at
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.has_certain_donate_pass
      L6_2 = L0_1.collection_settings
      L6_2 = L6_2.advanced_pass_donate_id
      L7_2 = L2_2.start_at
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.has_certain_donate_pass
      L7_2 = L0_1.collection_settings
      L7_2 = L7_2.legend_pass_donate_id
      L8_2 = L2_2.start_at
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A0_2
      L6_2 = A0_2.has_full_pass
      L8_2 = L2_2.start_at
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L5_2 or L7_2
      if not (L3_2 and L4_2) or not L5_2 then
        L7_2 = L6_2
      end
      return L7_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L8_1.has_all_passes = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.has_full_pass
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      goto lbl_14
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_14::
  L3_2 = true
  return L3_2
end

L8_1.is_single_pass_available = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L0_1.collection_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = L2_2.start_at
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L0_1.collection_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L2_2.start_at
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L0_1.collection_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = L2_2.start_at
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L3_2 and not L4_2 and not L5_2 then
    L6_2 = L0_1.collection_settings
    L6_2 = L6_2.all_pass_donate_id_full
    return L6_2
  elseif not L3_2 and not L4_2 and L5_2 then
    L6_2 = L0_1.collection_settings
    L6_2 = L6_2.all_pass_donate_id_cheap
    return L6_2
  elseif (not (not L3_2 or L4_2) or not L3_2 and L4_2) and not L5_2 then
    L6_2 = L0_1.collection_settings
    L6_2 = L6_2.all_pass_donate_id_mid
    return L6_2
  else
    L6_2 = nil
    return L6_2
  end
end

L8_1.get_full_reward_price_id = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = {}
  L4_2 = {}
  L3_2.rewards = L4_2
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.collection
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.current_season
    if L5_2 then
      L5_2 = L4_2.current_season
      L5_2 = L5_2.pass
      if L5_2 then
        L5_2 = L0_1.collection_settings
        L5_2 = L5_2.all_pass_donate_id_full
        if A2_2 ~= L5_2 then
          L5_2 = L0_1.collection_settings
          L5_2 = L5_2.all_pass_donate_id_cheap
          if A2_2 ~= L5_2 then
            L5_2 = L0_1.collection_settings
            L5_2 = L5_2.all_pass_donate_id_mid
            if A2_2 ~= L5_2 then
              L6_2 = A0_2
              L5_2 = A0_2.is_last_pass_purchase
              L7_2 = A2_2
              L8_2 = L4_2.start_at
              L5_2 = L5_2(L6_2, L7_2, L8_2)
              if not L5_2 then
                goto lbl_98
              end
            end
          end
        end
        L5_2 = ipairs
        L6_2 = {}
        L7_2 = L0_1.collection_settings
        L7_2 = L7_2.pass_donate_id
        L8_2 = L0_1.collection_settings
        L8_2 = L8_2.advanced_pass_donate_id
        L9_2 = L0_1.collection_settings
        L9_2 = L9_2.legend_pass_donate_id
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L6_2[3] = L9_2
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L11_2 = A0_2
          L10_2 = A0_2.has_certain_donate_pass
          L12_2 = L9_2
          L13_2 = L4_2.start_at
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          if not L10_2 then
            L10_2 = L4_2.current_season
            L10_2 = L10_2.pass
            L10_2 = L10_2.list
            L10_2 = L10_2.by_donate_id
            L10_2 = L10_2[L9_2]
            L11_2 = ipairs
            L12_2 = L10_2.rewards
            if not L12_2 then
              L12_2 = {}
            end
            L11_2, L12_2, L13_2 = L11_2(L12_2)
            for L14_2, L15_2 in L11_2, L12_2, L13_2 do
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L3_2.rewards
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
            end
          end
        end
        L5_2 = L4_2.current_season
        L5_2 = L5_2.pass
        L5_2 = L5_2.list
        L5_2 = L5_2.by_donate_id
        L6_2 = L0_1.collection_settings
        L6_2 = L6_2.all_pass_donate_id_full
        L5_2 = L5_2[L6_2]
        L6_2 = ipairs
        L7_2 = L5_2.rewards
        if not L7_2 then
          L7_2 = {}
        end
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2.rewards
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
        goto lbl_117
        ::lbl_98::
        L5_2 = L4_2.current_season
        L5_2 = L5_2.pass
        L5_2 = L5_2.list
        L5_2 = L5_2.by_donate_id
        L5_2 = L5_2[A2_2]
        L6_2 = ipairs
        L7_2 = L5_2.rewards
        if not L7_2 then
          L7_2 = {}
        end
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2.rewards
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  ::lbl_117::
  return L3_2
end

L8_1.get_full_pass_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = A2_2 or L4_2
  L4_2 = 0 < L3_2 and A2_2 and A2_2 < L3_2
  return L4_2
end

L8_1.has_certain_donate_pass = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.has_certain_donate_pass
  L5_2 = L0_1.collection_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_certain_donate_pass
  L6_2 = L0_1.collection_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.has_certain_donate_pass
  L7_2 = L0_1.collection_settings
  L7_2 = L7_2.legend_pass_donate_id
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = false
  L7_2 = L0_1.collection_settings
  L7_2 = L7_2.pass_donate_id
  if A1_2 == L7_2 then
    L6_2 = L4_2 or L6_2
    if L4_2 then
      L6_2 = L5_2
    end
  else
    L7_2 = L0_1.collection_settings
    L7_2 = L7_2.advanced_pass_donate_id
    if A1_2 == L7_2 then
      L6_2 = L3_2 or L6_2
      if L3_2 then
        L6_2 = L5_2
      end
    else
      L7_2 = L0_1.collection_settings
      L7_2 = L7_2.legend_pass_donate_id
      L6_2 = L3_2 or L6_2
      if A1_2 == L7_2 and L3_2 then
        L6_2 = L4_2
      end
    end
  end
  return L6_2
end

L8_1.is_last_pass_purchase = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L3_2 = true
      return L3_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L8_1.is_action_active = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = {}
  L6_2 = nil
  L7_2 = A0_2.state
  L7_2 = L7_2.drop_counter
  if 0 < A3_2 then
    if not A4_2 then
      L8_2 = A0_2.state
      L8_2 = L8_2.drop_counter
      L8_2 = L8_2 + A3_2
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = L0_1.collection_settings
      L10_2 = L10_2.special_drop_count
      L10_2 = L8_2 / L10_2
      L9_2 = L9_2(L10_2)
      L6_2 = L9_2
      L9_2 = L0_1.collection_settings
      L9_2 = L9_2.special_drop_count
      L7_2 = L8_2 % L9_2
    else
      L6_2 = A4_2
    end
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = L6_2
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
    if 0 < L6_2 then
      L8_2 = table
      L8_2 = L8_2.sort
      L9_2 = A1_2
      
      function L10_2(A0_3, A1_3)
        local L2_3, L3_3
        L2_3 = A0_3.count
        L3_3 = A1_3.count
        if L2_3 == L3_3 then
          L2_3 = A0_3.rnd
          L3_3 = A1_3.rnd
          L2_3 = L2_3 < L3_3
          return L2_3
        else
          L2_3 = A0_3.count
          L3_3 = A1_3.count
          L2_3 = L2_3 < L3_3
          return L2_3
        end
      end
      
      L8_2(L9_2, L10_2)
      L8_2 = 1
      L9_2 = L6_2
      L10_2 = 1
      for L11_2 = L8_2, L9_2, L10_2 do
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L5_2
        L14_2 = {}
        L15_2 = L5_1.reward_type
        L15_2 = L15_2.collection_item
        L14_2.type = L15_2
        L15_2 = A1_2[1]
        L15_2 = L15_2.id
        L14_2.id = L15_2
        L14_2.amount = 1
        L12_2(L13_2, L14_2)
        L12_2 = table
        L12_2 = L12_2.remove
        L13_2 = A1_2
        L14_2 = 1
        L12_2(L13_2, L14_2)
      end
    end
    L8_2 = A3_2 - L6_2
    L9_2 = 1
    L10_2 = L8_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = A2_2
      L13_2 = A2_2.random
      L15_2 = 1
      L16_2 = #A1_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = {}
      L17_2 = L5_1.reward_type
      L17_2 = L17_2.collection_item
      L16_2.type = L17_2
      L17_2 = A1_2[L13_2]
      L17_2 = L17_2.id
      L16_2.id = L17_2
      L16_2.amount = 1
      L14_2(L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = A1_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = L5_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L8_1.generate_random_cards = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.get_all_active_cards
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.generate_random_cards
  L8_2 = L5_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  return L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L8_1.generate_cards_shop = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = {}
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.get_all_active_cards
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = #L6_2
  if 0 < L7_2 then
    L7_2 = #L6_2
    if A3_2 >= L7_2 then
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = #L6_2
      L8_2 = A3_2 / L8_2
      L7_2 = L7_2(L8_2)
      L8_2 = #L6_2
      L8_2 = A3_2 % L8_2
      L9_2 = ipairs
      L10_2 = L6_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L4_2
        L16_2 = {}
        L17_2 = L5_1.reward_type
        L17_2 = L17_2.collection_item
        L16_2.type = L17_2
        L17_2 = L13_2.id
        L16_2.id = L17_2
        L16_2.amount = L7_2
        L14_2(L15_2, L16_2)
      end
      L10_2 = A0_2
      L9_2 = A0_2.generate_random_cards
      L11_2 = L6_2
      L12_2 = A2_2
      L13_2 = L8_2
      L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L11_2 = ipairs
      L12_2 = L9_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = ipairs
        L17_2 = L4_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = L20_2.id
          L22_2 = L15_2.id
          if L21_2 == L22_2 then
            L21_2 = L20_2.amount
            L22_2 = L15_2.amount
            L21_2 = L21_2 + L22_2
            L20_2.amount = L21_2
            break
          end
        end
      end
    else
      L8_2 = A0_2
      L7_2 = A0_2.generate_random_cards
      L9_2 = L6_2
      L10_2 = A2_2
      L11_2 = A3_2
      L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L5_2 = L8_2
      L4_2 = L7_2
    end
    if L5_2 then
      L7_2 = A0_2.state
      L7_2.drop_counter = L5_2
    end
  end
  return L4_2
end

L8_1.generate_cards_drop = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = {}
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.collection
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.current_season
    if L5_2 then
      L5_2 = ipairs
      L6_2 = L4_2.current_season
      L6_2 = L6_2.collections
      if not L6_2 then
        L6_2 = {}
      end
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L0_1.collection_cards
        L10_2 = L10_2.by_collection_id
        L10_2 = L10_2[L9_2]
        L11_2 = ipairs
        L12_2 = L10_2
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L3_2
          L18_2 = {}
          L19_2 = L15_2.id
          L18_2.id = L19_2
          L19_2 = A0_2.root
          L19_2 = L19_2.inventory
          L19_2 = L19_2.collection
          L20_2 = L15_2.id
          L19_2 = L19_2[L20_2]
          L18_2.count = L19_2
          L20_2 = A2_2
          L19_2 = A2_2.rand
          L19_2 = L19_2(L20_2)
          L18_2.rnd = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  return L3_2
end

L8_1.get_all_active_cards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2.root
  L3_2 = L3_2.inventory
  L3_2 = L3_2.collection
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L1_2 = L1_2 + L6_2
  end
  L2_2 = L0_1.collection_settings
  L2_2 = L2_2.card_coins_price
  L2_2 = L1_2 * L2_2
  return L2_2
end

L8_1.get_cards_compensation = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.collection_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.collection_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.type
    if not L8_2 then
      L8_2 = L7_2.to
      if A1_2 > L8_2 then
        L2_2 = L7_2
        break
      end
    end
  end
  return L2_2
end

L8_1.last_finished_season = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = L0_1.collection_leagues
  L2_2 = L2_2.by_id_sorted
  L2_2 = L2_2[1]
  L3_2 = 1
  L4_2 = L0_1.collection_leagues
  L4_2 = L4_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.collection_leagues
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.level_from
    if L1_2 >= L8_2 then
      L8_2 = L7_2.level_to
      if L8_2 then
        L8_2 = L7_2.level_to
        if not (L1_2 <= L8_2) then
          goto lbl_28
        end
      end
      L2_2 = L7_2.id
      break
    end
    ::lbl_28::
  end
  return L2_2
end

L8_1.calc_league = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.current_season
    if L4_2 then
      L4_2 = ipairs
      L5_2 = L3_2.current_season
      L5_2 = L5_2.collections
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L0_1.collections
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L8_2]
        L9_2(L10_2, L11_2)
      end
    end
  end
  return L2_2
end

L8_1.get_collections = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.inventory
  L2_2 = L2_2.collection
  L2_2 = L2_2[A1_2]
  return L2_2
end

L8_1.get_card_count = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2.root
  L3_2 = L3_2.inventory
  L3_2 = L3_2.collection
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L1_2 = L1_2 + L6_2
  end
  return L1_2
end

L8_1.get_all_cards_count = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.rand32
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.state
  L3_2.seed = L2_2
end

L8_1.setup_seed = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = pairs
    L5_2 = L3_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = math
      L9_2 = L9_2.max
      L10_2 = L2_2
      L11_2 = L8_2.progress_target
      L9_2 = L9_2(L10_2, L11_2)
      L2_2 = L9_2
    end
  end
  return L2_2
end

L8_1.get_max_trophy_progress = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = pairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.progress_target
      L9_2 = A0_2.state
      L9_2 = L9_2.progress
      if L8_2 > L9_2 then
        L8_2 = L7_2.progress_target
        L9_2 = A0_2.state
        L9_2 = L9_2.progress
        L8_2 = L8_2 - L9_2
        return L8_2
      end
    end
  end
  L3_2 = 0
  return L3_2
end

L8_1.get_progress_for_next_reward = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L0_1.collection_cards
  L3_2 = L3_2.by_collection_id
  L3_2 = L3_2[A1_2]
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if A2_2 then
      L9_2 = L8_2.id
      if A2_2 == L9_2 then
    end
    else
      L10_2 = A0_2
      L9_2 = A0_2.get_card_count
      L11_2 = L8_2.id
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 == 0 then
        L9_2 = false
        return L9_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L8_1.is_ready = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = L4_1
  L5_2 = A0_2.state
  L5_2 = L5_2.seed
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_chest_rewards
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = pairs
  L7_2 = L5_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.is_unique
    if L11_2 then
      L11_2 = {}
      L12_2 = L10_2.id
      L11_2.id = L12_2
      L12_2 = L10_2.drop_type
      L11_2.drop_type = L12_2
      L12_2 = L10_2.reward_id
      L11_2.reward_id = L12_2
      L12_2 = L10_2.reward_amount
      L11_2.reward_amount = L12_2
      L12_2 = L10_2.reward_tag
      if L12_2 ~= "" then
        L12_2 = L10_2.reward_tag
        if L12_2 then
          goto lbl_33
        end
      end
      L12_2 = nil
      ::lbl_33::
      L11_2.reward_tag = L12_2
      L13_2 = L4_2
      L12_2 = L4_2.random
      L14_2 = L10_2.min_attempts
      L15_2 = L10_2.max_attempts
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.chance = L12_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L2_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = L2_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L8_1.chest_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.state
  L2_2 = L2_2.unique_rewards
  if L2_2 == 0 then
    L2_2 = A0_2.state
    L2_2.unique_rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.state
    L5_2 = L5_2.unique_rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    L3_2 = A0_2.state
    L3_2.unique_rewards = L2_2
  end
end

L8_1.set_unique_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.state
  L2_2 = L2_2.unique_rewards
  if L2_2 == 0 then
    L2_2 = true
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.state
  L4_2 = L4_2.unique_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = false
      return L6_2
    end
  end
  L2_2 = true
  return L2_2
end

L8_1.is_unique_reward_available = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L4_2 = A0_2
  L3_2 = A0_2.chest_rewards
  L5_2 = A1_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L0_1.collection_settings
  L6_2 = L6_2.common_reward_count
  L7_2 = #L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = L0_1.pvp_arena_leagues
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L6_2]
  if L8_2 then
    L9_2 = L8_2.chest_level
    L7_2 = L9_2 or L7_2
    if not L9_2 then
    end
  end
  L9_2 = L2_1
  L10_2 = {}
  L11_2 = A1_2.rand
  L10_2.rand = L11_2
  L10_2.level = L7_2
  L11_2 = A1_2.exec_time
  L10_2.at = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = 1
  L11_2 = L5_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = A1_2.rand
    L15_2 = L14_2
    L14_2 = L14_2.random
    L16_2 = 1
    L17_2 = #L4_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L4_2[L14_2]
    L17_2 = L9_2
    L16_2 = L9_2.generate
    L18_2 = A2_2
    L19_2 = {}
    L20_2 = L15_2.drop_type
    L19_2.drop_type = L20_2
    L20_2 = L15_2.reward_amount
    L19_2.count = L20_2
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = table
    L16_2 = L16_2.remove
    L17_2 = L4_2
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
  end
  L10_2 = ipairs
  L11_2 = L3_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A0_2
    L15_2 = A0_2.is_unique_reward_available
    L17_2 = L14_2.id
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L15_2 = A0_2.state
      L15_2 = L15_2.progress
      L16_2 = L14_2.chance
      if L15_2 >= L16_2 then
        L15_2 = L5_1.drop_type
        L15_2 = L15_2._tostring
        L16_2 = L14_2.drop_type
        L15_2 = L15_2[L16_2]
        L16_2 = L5_1.extra_reward_type
        L16_2 = L16_2[L15_2]
        L17_2 = L5_1.extra_reward_type
        L17_2 = L17_2.rune_rnd
        if L16_2 == L17_2 then
          L17_2 = tonumber
          L18_2 = L14_2.reward_tag
          L17_2 = L17_2(L18_2)
          L18_2 = L6_1.get_rnd_runes
          L19_2 = A1_2
          L20_2 = L17_2
          L21_2 = L14_2.reward_amount
          L18_2 = L18_2(L19_2, L20_2, L21_2)
          L19_2 = ipairs
          L20_2 = L18_2
          L19_2, L20_2, L21_2 = L19_2(L20_2)
          for L22_2, L23_2 in L19_2, L20_2, L21_2 do
            L24_2 = table
            L24_2 = L24_2.insert
            L25_2 = A2_2
            L26_2 = {}
            L27_2 = L5_1.reward_type
            L27_2 = L27_2.rune
            L26_2.type = L27_2
            L27_2 = L23_2.id
            L26_2.id = L27_2
            L26_2.level = 1
            L27_2 = L23_2.amount
            L26_2.amount = L27_2
            L24_2(L25_2, L26_2)
          end
        else
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = A2_2
          L19_2 = {}
          L20_2 = L5_1.reward_type
          L20_2 = L20_2[L15_2]
          L19_2.type = L20_2
          L20_2 = L14_2.reward_id
          L19_2.id = L20_2
          L20_2 = L14_2.reward_amount
          L19_2.amount = L20_2
          L20_2 = L14_2.reward_tag
          L19_2.tag = L20_2
          L17_2(L18_2, L19_2)
        end
        L18_2 = A0_2
        L17_2 = A0_2.set_unique_reward
        L19_2 = L14_2.id
        L17_2(L18_2, L19_2)
        break
      end
    end
  end
end

L8_1.generate_chest_drop = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1.collection_cards
  L2_2 = L2_2.by_collection_id
  L2_2 = L2_2[A1_2]
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.subtract_collection_item
    L10_2 = L7_2.id
    L11_2 = 1
    L8_2(L9_2, L10_2, L11_2)
  end
  L3_2 = A0_2.state
  L4_2 = A0_2.state
  L4_2 = L4_2.progress
  L4_2 = L4_2 + 1
  L3_2.progress = L4_2
  L3_2 = A0_2.root
  L3_2 = L3_2.collection_rewards
  L3_2 = L3_2[A1_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.collection_rewards
  L4_2 = L4_2[A1_2]
  L4_2 = L4_2.complete_count
  L4_2 = L4_2 + 1
  L3_2.complete_count = L4_2
end

L8_1.complete = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.collection_rewards
  L2_2 = L2_2[A1_2]
  L2_2.reward_taken = 1
end

L8_1.take_donate_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.collection_rewards
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.complete_count
  L2_2 = 0 < L2_2
  return L2_2
end

L8_1.is_completed = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.collection_rewards
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.reward_taken
  L2_2 = 0 < L2_2
  return L2_2
end

L8_1.is_donate_taken = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.has_donate_pass
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.is_completed
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.is_donate_taken
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L3_2 = not L3_2
    end
  end
  return L3_2
end

L8_1.is_donate_reward_avail = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_completed
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_donate_taken
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = not L2_2
  end
  return L2_2
end

L8_1.is_donate_reward_ready = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.has_donate_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.state
    L2_2 = L2_2.next_free_cards_at
    L2_2 = A1_2 > L2_2
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L8_1.free_cards_ready = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.next_free_cards_at
  return L1_2
end

L8_1.next_free_cards_at = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L4_2 = A0_2
  L3_2 = A0_2.free_cards_timeout
  L3_2 = L3_2(L4_2)
  L3_2 = A1_2 + L3_2
  L2_2.next_free_cards_at = L3_2
end

L8_1.set_next_free_cards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L1_2 = L1_2.video_count
  L3_2 = A0_2
  L2_2 = A0_2.get_def_video_views_count
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L8_1.video_cards_ready = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.state
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = A0_2.state
  L3_2 = L3_2.video_count
  L5_2 = A0_2
  L4_2 = A0_2.get_def_video_views_count
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.video_count = L2_2
end

L8_1.substrate_video_views_count = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.video_count
  L3_2 = L3_2 + A1_2
  L2_2.video_count = L3_2
end

L8_1.add_video_views_count = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.video_count
  return L1_2
end

L8_1.get_video_views_count = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2 = L2_2.collection_trophy_rewards
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.taken_at
  L2_2 = 0 < L2_2
  return L2_2
end

L8_1.is_trophy_taken = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_reward
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.is_donate
  if not L4_2 then
    L4_2 = true
    if L4_2 then
      goto lbl_18
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_donate_pass
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  ::lbl_18::
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = A0_2.state
    L5_2 = L5_2.progress
    L6_2 = L3_2.progress_target
    L6_2 = A0_2
    L5_2 = A0_2.is_trophy_taken
    L7_2 = A1_2
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L5_2 = L5_2 >= L6_2 and L5_2
  end
  return L5_2
end

L8_1.is_trophy_reward_avail = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.collection_trophy_rewards
  L3_2 = L3_2[A1_2]
  L3_2.taken_at = A2_2
end

L8_1.take_trophy_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = pairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_avail
      L10_2 = L7_2.id
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L8_1.has_avail_trophy_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.has_avail_trophy_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_collections
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.is_donate_reward_avail
    L10_2 = L7_2.id
    L11_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if not L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.is_ready
      L10_2 = L7_2.id
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        goto lbl_28
      end
    end
    L8_2 = true
    do return L8_2 end
    ::lbl_28::
  end
  L3_2 = false
  return L3_2
end

L8_1.has_collection_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.free_cards_ready
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.has_collection_rewards
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L8_1.has_any_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1.collection_cards
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L5_2 = A0_2
  L4_2 = A0_2.is_completed
  L6_2 = L3_2.collection_id
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_card_count
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 == A2_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L8_1.is_new_collection_card = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.is_new_collection_card
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L4_2 = "red"
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_card_count
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 == A3_2 then
    L6_2 = L0_1.collection_cards
    L6_2 = L6_2.by_id
    L6_2 = L6_2[A2_2]
    L8_2 = A0_2
    L7_2 = A0_2.is_ready
    L9_2 = L6_2.collection_id
    L10_2 = A2_2 or L10_2
    if A3_2 ~= 0 or not A2_2 then
      L10_2 = nil
    end
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L4_2 = "green"
    elseif not L4_2 then
      L4_2 = "blue"
    end
  end
  return L4_2
end

L8_1.get_card_state = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.vip_points
  L2_2 = A0_2.state
  L2_2 = L2_2.vip_points
  L1_2 = L1_2 - L2_2
  return L1_2
end

L8_1.get_vip_points_progress = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.vip_points
  L2_2 = A0_2.state
  L2_2 = L2_2.vip_points
  L1_2 = L1_2 - L2_2
  L2_2 = L0_1.collection_settings
  L2_2 = L2_2.vip_points_to_card
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L8_1.vip_points_change_avail = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.vip_points
  L4_2 = L0_1.collection_settings
  L4_2 = L4_2.vip_points_to_card
  L4_2 = A1_2 * L4_2
  L3_2 = L3_2 + L4_2
  L2_2.vip_points = L3_2
end

L8_1.update_vip_points = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L5_2 = A0_2
  L4_2 = A0_2.is_action_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[collection] action not active at: "
    L6_2 = A3_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
  L4_2 = A2_2.args
  L4_2 = L4_2.product_id
  L6_2 = A0_2
  L5_2 = A0_2.get_full_pass_rewards
  L7_2 = A3_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_1
  L7_2 = {}
  L8_2 = A1_2.rand
  L7_2.rand = L8_2
  L8_2 = A1_2.exec_time
  L7_2.at = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.ds
  L6_2._ds = L7_2
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L5_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L5_1.extra_reward_type
    L14_2 = L14_2.collection_item
    if L13_2 == L14_2 then
      L14_2 = L6_2
      L13_2 = L6_2.generate
      L15_2 = L7_2
      L16_2 = {}
      L17_2 = L5_1.drop_type
      L17_2 = L17_2.collection_item
      L16_2.drop_type = L17_2
      L17_2 = L12_2.amount
      L16_2.count = L17_2
      L13_2(L14_2, L15_2, L16_2)
    else
      L13_2 = L12_2.type
      L14_2 = L5_1.extra_reward_type
      L14_2 = L14_2.gems
      if L13_2 == L14_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L5_1.extra_reward_type
        L16_2 = L16_2.gems
        L15_2.type = L16_2
        L17_2 = A0_2
        L16_2 = A0_2.get_vip_bonus_gems
        L18_2 = L12_2.amount
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
      else
        L13_2 = L12_2.type
        L14_2 = L5_1.extra_reward_type
        L14_2 = L14_2.none
        if L13_2 == L14_2 then
          L13_2 = L12_2.chest
          if L13_2 then
            L13_2 = L12_2.chest
            if L13_2 ~= "" then
              L13_2 = A1_2.ds
              L13_2 = L13_2.user
              L13_2 = L13_2.pvp_arena
              L14_2 = L13_2
              L13_2 = L13_2.get_current_league
              L15_2 = A1_2.exec_time
              L13_2 = L13_2(L14_2, L15_2)
              L14_2 = 1
              L15_2 = L0_1.pvp_arena_leagues
              L15_2 = L15_2.by_id
              L15_2 = L15_2[L13_2]
              if L15_2 then
                L16_2 = L15_2.chest_level
                L14_2 = L16_2 or L14_2
                if not L16_2 then
                end
              end
              L16_2 = A2_2.chests
              if not L16_2 then
                L16_2 = {}
              end
              A2_2.chests = L16_2
              L16_2 = 1
              L17_2 = L12_2.amount
              L18_2 = 1
              for L19_2 = L16_2, L17_2, L18_2 do
                L20_2 = L3_1.generate
                L21_2 = A1_2
                L22_2 = {}
                L23_2 = L12_2.chest
                L22_2.type = L23_2
                L22_2.level = L14_2
                L22_2.mechanics = "collection"
                L23_2 = A2_2
                L20_2 = L20_2(L21_2, L22_2, L23_2)
                L21_2 = ipairs
                L22_2 = L20_2
                L21_2, L22_2, L23_2 = L21_2(L22_2)
                for L24_2, L25_2 in L21_2, L22_2, L23_2 do
                  L26_2 = table
                  L26_2 = L26_2.insert
                  L27_2 = A2_2.rewards
                  L28_2 = L25_2
                  L26_2(L27_2, L28_2)
                end
                L21_2 = table
                L21_2 = L21_2.insert
                L22_2 = A2_2.chests
                L23_2 = {}
                L24_2 = L12_2.chest
                L23_2.type = L24_2
                L23_2.level = L14_2
                L23_2.rewards = L20_2
                L21_2(L22_2, L23_2)
              end
          end
        end
        else
          L13_2 = L12_2.type
          L14_2 = L5_1.extra_reward_type
          L14_2 = L14_2.titans_rune_rnd
          if L13_2 ~= L14_2 then
            L13_2 = L12_2.type
            L14_2 = L5_1.extra_reward_type
            L14_2 = L14_2.rune_rnd
            if L13_2 ~= L14_2 then
              goto lbl_157
            end
          end
          L14_2 = A0_2
          L13_2 = A0_2.collect_random_runes
          L15_2 = A1_2
          L16_2 = L12_2
          L17_2 = A2_2
          L18_2 = L12_2.type
          L19_2 = L5_1.extra_reward_type
          L19_2 = L19_2.titans_rune_rnd
          L18_2 = L18_2 == L19_2
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
          goto lbl_162
          ::lbl_157::
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A2_2.rewards
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    ::lbl_162::
  end
  L8_2 = #L7_2
  if 0 < L8_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
    A2_2.cards = L7_2
  end
end

L8_1.do_purchase = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.vip_level
  L3_2 = L0_1.vip_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = L3_2.level_bonus
    L5_2 = 10 * L5_2
    L5_2 = L5_2 + 0.5
    L4_2 = L4_2(L5_2)
    L4_2 = 1000 + L4_2
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = A1_2 * L4_2
    L6_2 = L6_2 / 1000
    L5_2 = L5_2(L6_2)
    A1_2 = L5_2
  end
  return A1_2
end

L8_1.get_vip_bonus_gems = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.current_season
  if L4_2 then
    L4_2 = L3_2.current_season
    L4_2 = L4_2.pass
    if L4_2 then
      L4_2 = L3_2.current_season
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
  L4_2 = {}
  return L4_2
end

L8_1.get_pass_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.current_season
  if L3_2 then
    L3_2 = L2_2.current_season
    L3_2 = L3_2.road
    if L3_2 then
      L3_2 = L2_2.current_season
      L3_2 = L3_2.road
      L3_2 = L3_2.list
      return L3_2
    end
  end
  L3_2 = nil
  return L3_2
end

L8_1.get_trophy_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A2_2]
    return L4_2
  end
  L4_2 = nil
  return L4_2
end

L8_1.get_trophy_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.collection
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.current_season
  if L3_2 then
    L3_2 = L2_2.current_season
    L3_2 = L3_2.chest
    if L3_2 then
      L3_2 = L2_2.current_season
      L3_2 = L3_2.chest
      L3_2 = L3_2.list
      return L3_2
    end
  end
  L3_2 = {}
  return L3_2
end

L8_1.get_chest_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.current_season
  if L4_2 then
    L4_2 = L3_2.current_season
    L4_2 = L4_2.complete_rewards
    if L4_2 then
      L4_2 = L3_2.current_season
      L4_2 = L4_2.complete_rewards
      L4_2 = L4_2.list
      L4_2 = L4_2.by_id
      L4_2 = L4_2[A2_2]
      return L4_2
    end
  end
  L4_2 = nil
  return L4_2
end

L8_1.get_collection_donate_reward = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.tag
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L6_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.amount
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L6_1.get_rnd_runes
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = A2_2.amount
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  ::lbl_18::
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A3_2.rewards
    L14_2 = {}
    if A4_2 then
      L15_2 = L5_1.reward_type
      L15_2 = L15_2.titans_rune
      if L15_2 then
        goto lbl_34
      end
    end
    L15_2 = L5_1.reward_type
    L15_2 = L15_2.rune
    ::lbl_34::
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L14_2.level = 1
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L6_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L8_1.collect_random_runes = L9_1
return L8_1
