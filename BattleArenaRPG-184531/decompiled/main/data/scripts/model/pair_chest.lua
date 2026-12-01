local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.daily_gift_drop"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = L0_1.at_index_or_last

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.get_hero_variants
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = nil
  L7_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L5_2 = L2_2.rand
  L6_2 = L5_2
  L5_2 = L5_2.random_element
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.soul_stone_id
  return L4_2
end

L7_1.get_play_along_item_id = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.timestamp_to_time
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L3_2 = A1_2 + L3_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.timestamp_to_time
  L4_2 = A0_2.last_taken_at
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L4_2 = L4_2 + L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.year
  L5_2 = L3_2.year
  if L4_2 == L5_2 then
    L4_2 = L2_2.month
    L5_2 = L3_2.month
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_taken
      L4_2 = L4_2(L5_2)
      if L4_2 then
        goto lbl_29
      end
    end
  end
  L4_2 = 0
  ::lbl_29::
  return L4_2
end

L7_1.get_curr_month_taken = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.weekly_hero
  L2_2 = L2_2.last_generated_at
  L3_2 = A0_2.last_taken_at
  if L2_2 <= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_taken
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_13
    end
  end
  L2_2 = 0
  ::lbl_13::
  return L2_2
end

L7_1.get_curr_week_taken = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.must_have_offer
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.has_offer
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = A0_2.def
  L1_2 = L1_2.product_id
  L1_2 = L1_2 == 0
  return L1_2
end

L7_1.is_free = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.play_along
  return L1_2
end

L7_1.is_play_along = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league_level
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_taken
  L8_2 = A0_2
  L7_2 = A0_2.get_curr_taken
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2 + 1
  L5_2(L6_2, L7_2)
  A0_2.arena_level = L4_2
  A0_2.last_taken_at = A1_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.get_context
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.rand
  L7_2 = L6_2
  L6_2 = L6_2.rand32
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.seed = L6_2
  L7_2 = L4_1.pair_chest_state
  L7_2 = L7_2.available
  A0_2.state = L7_2
  if A2_2 then
    L7_2 = A0_2.def
    L7_2 = L7_2.type
    if L7_2 == "weekly_hero" then
      L7_2 = L1_1.units
      L7_2 = L7_2.by_id
      L8_2 = L5_2.model
      L8_2 = L8_2.user
      L8_2 = L8_2.weekly_hero
      L8_2 = L8_2.hero_id
      L7_2 = L7_2[L8_2]
      L8_2 = L7_2.soul_stone_id
      A0_2.play_along_item_id = L8_2
    else
      L7_2 = A0_2.def
      L7_2 = L7_2.type
      if L7_2 == "month_bonus" then
        L7_2 = L5_1.get_month_hero
        L8_2 = L5_2
        L9_2 = A1_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L1_1.units
        L8_2 = L8_2.by_id
        L8_2 = L8_2[L7_2]
        L9_2 = L8_2.soul_stone_id
        A0_2.play_along_item_id = L9_2
      else
        L7_2 = A0_2.def
        L7_2 = L7_2.type
        if L7_2 ~= "challenge" then
          L7_2 = A0_2.def
          L7_2 = L7_2.type
          if L7_2 == "guild_challenge" then
          else
            L8_2 = A0_2
            L7_2 = A0_2.get_play_along_item_id
            L9_2 = A1_2
            L7_2 = L7_2(L8_2, L9_2)
            A0_2.play_along_item_id = L7_2
          end
        end
      end
    end
  end
end

L7_1.on_chest_got = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.on_chest_got
  L5_2 = A1_2
  L6_2 = false
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = 0
  end
  A0_2.play_along_item_id = L3_2
end

L7_1.on_chest_got_by_challenge = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  if L1_2 == "weekly_hero" then
    L1_2 = A0_2.weekly_hero_taken
    return L1_2
  else
    L1_2 = A0_2.month_taken
    return L1_2
  end
end

L7_1.get_taken = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.def
  L2_2 = L2_2.type
  if L2_2 == "weekly_hero" then
    A0_2.weekly_hero_taken = A1_2
  else
    A0_2.month_taken = A1_2
  end
end

L7_1.set_taken = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.arena_level = 0
  A0_2.seed = 0
  L1_2 = L4_1.pair_chest_state
  L1_2 = L1_2.disabled
  A0_2.state = L1_2
  A0_2.play_along_item_id = 0
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  if L1_2 == "month_bonus" then
    L1_2 = math
    L1_2 = L1_2.min
    L2_2 = A0_2.level
    L2_2 = L2_2 + 1
    L3_2 = A0_2.def
    L3_2 = L3_2.level
    L3_2 = #L3_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.level = L1_2
  end
end

L7_1.on_chest_opened = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  L3_2 = L4_1.pair_chest_state
  L3_2 = L3_2.available
  if L2_2 == L3_2 then
    L2_2 = false
    L3_2 = "previous_not_opened"
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_free
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.type
    if L2_2 ~= "vip" then
      L2_2 = A0_2.def
      L2_2 = L2_2.type
      if L2_2 ~= "weekly_hero" then
        goto lbl_31
      end
    end
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.get_vip_level_settings
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.free_pair_chest
    if not L2_2 then
      L3_2 = false
      L4_2 = "vip"
      return L3_2, L4_2
    end
  end
  ::lbl_31::
  L2_2 = A0_2.def
  L2_2 = L2_2.type
  if L2_2 == "weekly_hero" then
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L2_2 = L2_2.weekly_hero
    L2_2 = L2_2.last_generated_at
    if A1_2 < L2_2 then
      L2_2 = false
      L3_2 = "time"
      return L2_2, L3_2
    end
  end
  L2_2 = A0_2.last_taken_at
  if A1_2 < L2_2 then
    L2_2 = false
    L3_2 = "time"
    return L2_2, L3_2
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.month_count
  L4_2 = A0_2
  L3_2 = A0_2.get_curr_taken
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if 0 < L2_2 and L2_2 <= L3_2 then
    L4_2 = false
    L5_2 = "count"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

L7_1.is_available_to_get_now = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.def
  L2_2 = L2_2.type
  if L2_2 == "weekly_hero" then
    L3_2 = A0_2
    L2_2 = A0_2.get_curr_week_taken
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.get_curr_month_taken
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
end

L7_1.get_curr_taken = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league_level
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L0_1.iif
  L4_2 = A0_2.arena_level
  L4_2 = L4_2 == 0
  L5_2 = L2_2
  L6_2 = A0_2.arena_level
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  return L3_2
end

L7_1.get_chest_arena_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = A0_2.level
    L3_2 = L3_2 + 1
    L4_2 = A0_2.def
    L4_2 = L4_2.level
    L4_2 = #L4_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L8_1
  L4_2 = A0_2.def
  L4_2 = L4_2.level
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.quantums
  L6_2 = A0_2
  L5_2 = A0_2.get_chest_arena_level
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L7_1.get_pair_quantums = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = A0_2.level
    L3_2 = L3_2 + 1
    L4_2 = A0_2.def
    L4_2 = L4_2.level
    L4_2 = #L4_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L8_1
  L4_2 = A0_2.def
  L4_2 = L4_2.level
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.level_pairs
  L6_2 = A0_2
  L5_2 = A0_2.get_chest_arena_level
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L7_1.get_level_pairs = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = A0_2.level
    L3_2 = L3_2 + 1
    L4_2 = A0_2.def
    L4_2 = L4_2.level
    L4_2 = #L4_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L8_1
  L4_2 = A0_2.def
  L4_2 = L4_2.level
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.play_along_pairs
  if not L4_2 then
    L4_2 = {}
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_chest_arena_level
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L7_1.get_play_along_pairs = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_level_pairs
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_pair_quantums
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_play_along_pairs
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L6_2 = L3_2
  L7_2 = L4_2
  return L5_2, L6_2, L7_2
end

L7_1.get_quantums_configuration = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.state
  L3_2 = L4_1.pair_chest_state
  L3_2 = L3_2.disabled
  if L2_2 == L3_2 then
    return
  end
  L2_2 = L3_1
  L3_2 = A0_2.seed
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = 0
  L5_2 = tonumber
  L6_2 = A0_2.play_along_item_id
  if not L6_2 then
    L6_2 = 0
  end
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.items
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L7_2 = A0_2.def
  L7_2 = L7_2.titan
  if L7_2 then
    if L6_2 then
      L7_2 = L1_1
      L8_2 = L7_2
      L7_2 = L7_2.get_titan_with_stone
      L9_2 = L6_2.id
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        goto lbl_34
      end
    end
    L7_2 = nil
    ::lbl_34::
    L8_2 = A0_2.def
    L8_2 = L8_2.legend
    if L8_2 then
      L8_2 = ipairs
      L9_2 = L1_1._legend_titans
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L6_1.titan_can_be_legend_dropped
        L14_2 = L12_2
        L15_2 = A1_2
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L13_2 = L12_2.no_drop
          if not L13_2 then
            L13_2 = L12_2.get_level
            L14_2 = A0_2.arena_level
            if not (L13_2 <= L14_2) then
              L13_2 = L12_2.soul_stone_id
              L14_2 = A0_2.play_along_item_id
              if L13_2 ~= L14_2 then
                goto lbl_69
              end
            end
            L13_2 = table
            L13_2 = L13_2.insert
            L14_2 = L3_2
            L15_2 = L12_2
            L13_2(L14_2, L15_2)
            L13_2 = L12_2.soul_stone_id
            L14_2 = A0_2.play_along_item_id
            if L13_2 == L14_2 then
              L4_2 = #L3_2
            end
          end
        end
        ::lbl_69::
      end
    else
      L8_2 = math
      L8_2 = L8_2.max
      L9_2 = 6
      L10_2 = A0_2.arena_level
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = 1
      L10_2 = L8_2
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L13_2 = ipairs
        L14_2 = L1_1._titans_by_league
        L14_2 = L14_2[L12_2]
        if not L14_2 then
          L14_2 = {}
        end
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = L6_1.titan_can_be_dropped
          L19_2 = L17_2
          L20_2 = A1_2
          L18_2 = L18_2(L19_2, L20_2)
          if L18_2 then
            L18_2 = L17_2.no_drop
            if not L18_2 then
              L18_2 = L17_2.get_level
              if not (L8_2 >= L18_2) then
                L18_2 = L17_2.soul_stone_id
                L19_2 = A0_2.play_along_item_id
                if L18_2 ~= L19_2 then
                  goto lbl_115
                end
              end
              L18_2 = table
              L18_2 = L18_2.insert
              L19_2 = L3_2
              L20_2 = L17_2
              L18_2(L19_2, L20_2)
              L18_2 = L17_2.soul_stone_id
              L19_2 = A0_2.play_along_item_id
              if L18_2 == L19_2 then
                L4_2 = #L3_2
              end
            end
          end
          ::lbl_115::
        end
      end
      if L7_2 then
        L9_2 = L7_2.get_level
        if L8_2 < L9_2 then
          L9_2 = L6_1.titan_can_be_dropped
          L10_2 = L7_2
          L11_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = L7_2.no_drop
            if not L9_2 then
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L3_2
              L11_2 = L7_2
              L9_2(L10_2, L11_2)
              L4_2 = #L3_2
            end
          end
        end
      end
    end
  else
    L7_2 = A0_2.def
    L7_2 = L7_2.pet
    if L7_2 then
      L7_2 = math
      L7_2 = L7_2.max
      L8_2 = 3
      L9_2 = A0_2.arena_level
      L7_2 = L7_2(L8_2, L9_2)
      if L6_2 then
        L8_2 = L1_1
        L9_2 = L8_2
        L8_2 = L8_2.get_pet_with_stone
        L10_2 = L6_2.id
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          goto lbl_157
        end
      end
      L8_2 = nil
      ::lbl_157::
      L9_2 = 1
      L10_2 = L7_2
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L13_2 = ipairs
        L14_2 = L1_1._pets_by_league
        L14_2 = L14_2[L12_2]
        if not L14_2 then
          L14_2 = {}
        end
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = L6_1.pet_can_be_dropped
          L19_2 = L17_2
          L20_2 = A1_2
          L18_2 = L18_2(L19_2, L20_2)
          if L18_2 then
            L18_2 = L17_2.no_drop
            if not L18_2 then
              L18_2 = L17_2.get_level
              if not (L7_2 >= L18_2) then
                L18_2 = L17_2.soul_stone_id
                L19_2 = A0_2.play_along_item_id
                if L18_2 ~= L19_2 then
                  goto lbl_195
                end
              end
              L18_2 = table
              L18_2 = L18_2.insert
              L19_2 = L3_2
              L20_2 = L17_2
              L18_2(L19_2, L20_2)
              L18_2 = L17_2.soul_stone_id
              L19_2 = A0_2.play_along_item_id
              if L18_2 == L19_2 then
                L4_2 = #L3_2
              end
            end
          end
          ::lbl_195::
        end
      end
      if L8_2 then
        L9_2 = L8_2.get_level
        if L7_2 < L9_2 then
          L9_2 = L6_1.pet_can_be_dropped
          L10_2 = L8_2
          L11_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = L8_2.no_drop
            if not L9_2 then
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L3_2
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
              L4_2 = #L3_2
            end
          end
        end
      end
    else
      if L6_2 then
        L7_2 = L1_1
        L8_2 = L7_2
        L7_2 = L7_2.get_hero_with_stone
        L9_2 = L6_2.id
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          goto lbl_228
        end
      end
      L7_2 = nil
      ::lbl_228::
      L8_2 = A0_2.def
      L8_2 = L8_2.legend
      if L8_2 then
        L8_2 = ipairs
        L9_2 = L1_1._legend_heroes
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = L6_1.can_be_legend_dropped
          L14_2 = L12_2
          L15_2 = A1_2
          L13_2 = L13_2(L14_2, L15_2)
          if L13_2 then
            L13_2 = L12_2.no_drop
            if not L13_2 then
              L13_2 = L12_2.get_level
              L14_2 = A0_2.arena_level
              if not (L13_2 <= L14_2) then
                L13_2 = L12_2.soul_stone_id
                L14_2 = A0_2.play_along_item_id
                if L13_2 ~= L14_2 then
                  goto lbl_263
                end
              end
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = L3_2
              L15_2 = L12_2
              L13_2(L14_2, L15_2)
              L13_2 = L12_2.soul_stone_id
              L14_2 = A0_2.play_along_item_id
              if L13_2 == L14_2 then
                L4_2 = #L3_2
              end
            end
          end
          ::lbl_263::
        end
      else
        L8_2 = {}
        L9_2 = 1
        L10_2 = A0_2.arena_level
        L11_2 = 1
        for L12_2 = L9_2, L10_2, L11_2 do
          L13_2 = ipairs
          L14_2 = L1_1._heroes_by_league
          L14_2 = L14_2[L12_2]
          if not L14_2 then
            L14_2 = {}
          end
          L13_2, L14_2, L15_2 = L13_2(L14_2)
          for L16_2, L17_2 in L13_2, L14_2, L15_2 do
            L18_2 = table
            L18_2 = L18_2.insert
            L19_2 = L8_2
            L20_2 = L17_2
            L18_2(L19_2, L20_2)
          end
        end
        if L7_2 then
          L9_2 = L7_2.get_level
          L10_2 = A0_2.arena_level
          if L9_2 > L10_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L8_2
            L11_2 = L7_2
            L9_2(L10_2, L11_2)
          end
        end
        L9_2 = table
        L9_2 = L9_2.sort
        L10_2 = L8_2
        
        function L11_2(A0_3, A1_3)
          local L2_3, L3_3
          L2_3 = A0_3.id
          L3_3 = A1_3.id
          L2_3 = L2_3 < L3_3
          return L2_3
        end
        
        L9_2(L10_2, L11_2)
        L9_2 = ipairs
        L10_2 = L8_2
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L6_1.can_be_dropped
          L15_2 = L13_2
          L16_2 = A1_2
          L14_2 = L14_2(L15_2, L16_2)
          if L14_2 then
            L14_2 = L13_2.no_drop
            if not L14_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = L3_2
              L16_2 = L13_2
              L14_2(L15_2, L16_2)
              L14_2 = L13_2.soul_stone_id
              L15_2 = A0_2.play_along_item_id
              if L14_2 == L15_2 then
                L4_2 = #L3_2
              end
            end
          end
        end
      end
    end
  end
  L7_2 = {}
  L8_2 = L0_1.copy_list
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.play_along_item_id
  if L9_2 then
    L9_2 = A0_2.play_along_item_id
    if L9_2 ~= 0 then
      L9_2 = A0_2.def
      L9_2 = L9_2.type
      if L9_2 ~= "weekly_hero" then
        L9_2 = A0_2.def
        L9_2 = L9_2.type
        if L9_2 ~= "month_bonus" then
          L9_2 = A0_2.def
          L9_2 = L9_2.type
          if L9_2 ~= "challenge" then
            L9_2 = A0_2.def
            L9_2 = L9_2.type
            if L9_2 ~= "guild_challenge" then
              goto lbl_380
            end
          end
        end
      end
      L10_2 = A0_2
      L9_2 = A0_2.get_play_along_pairs
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L9_2 = 1
      end
      L10_2 = 1
      L11_2 = L9_2
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L7_2
        L16_2 = A0_2.play_along_item_id
        L14_2(L15_2, L16_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L7_2
        L16_2 = A0_2.play_along_item_id
        L14_2(L15_2, L16_2)
      end
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L8_2
      L12_2 = L4_2
      L10_2(L11_2, L12_2)
      goto lbl_390
      ::lbl_380::
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L7_2
      L11_2 = A0_2.play_along_item_id
      L9_2(L10_2, L11_2)
      L9_2 = table
      L9_2 = L9_2.remove
      L10_2 = L8_2
      L11_2 = L4_2
      L9_2(L10_2, L11_2)
    end
  end
  ::lbl_390::
  L10_2 = A0_2
  L9_2 = A0_2.get_level_pairs
  L9_2 = L9_2(L10_2)
  L9_2 = 2 * L9_2
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = #L8_2
  L12_2 = #L7_2
  L12_2 = L9_2 - L12_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = 1
  L12_2 = L10_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L16_2 = L2_2
    L15_2 = L2_2.random
    L17_2 = 1
    L18_2 = #L8_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L7_2
    L18_2 = L8_2[L15_2]
    L18_2 = L18_2.soul_stone_id
    L16_2(L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.remove
    L17_2 = L8_2
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
  L12_2 = A0_2
  L11_2 = A0_2.shuffle_pairs
  L11_2 = L11_2(L12_2)
  if L11_2 then
    L11_2 = 1
    L12_2 = L10_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = L2_2
      L15_2 = L2_2.random
      L17_2 = 1
      L18_2 = L10_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      if L14_2 ~= L15_2 then
        L16_2 = L7_2[L15_2]
        L17_2 = L7_2[L14_2]
        L7_2[L15_2] = L17_2
        L7_2[L14_2] = L16_2
      end
    end
  end
  while true do
    L11_2 = #L7_2
    if not (L9_2 > L11_2) then
      break
    end
    L11_2 = next
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L11_2 = L0_1.copy_list
      L12_2 = L3_2
      L11_2 = L11_2(L12_2)
      L8_2 = L11_2
    end
    L12_2 = L2_2
    L11_2 = L2_2.random
    L13_2 = 1
    L14_2 = #L8_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = #L7_2
    L12_2 = L7_2[L12_2]
    L13_2 = L8_2[L11_2]
    L13_2 = L13_2.soul_stone_id
    if L12_2 ~= L13_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L7_2
      L14_2 = L8_2[L11_2]
      L14_2 = L14_2.soul_stone_id
      L12_2(L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L8_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L11_2 = {}
  L12_2 = 1
  L14_2 = A0_2
  L13_2 = A0_2.get_level_pairs
  L13_2 = L13_2(L14_2)
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = {}
    L17_2 = 2 * L15_2
    L17_2 = L17_2 - 1
    L17_2 = L7_2[L17_2]
    L18_2 = 2 * L15_2
    L18_2 = L7_2[L18_2]
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L11_2
    L19_2 = L16_2
    L17_2(L18_2, L19_2)
  end
  return L11_2
end

L7_1.get_pairs = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  L1_2 = L1_2 ~= "weekly_hero"
  return L1_2
end

L7_1.shuffle_pairs = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L1_2 = L1_2.pair_chests
  L2_2 = L1_2
  L1_2 = L1_2.chest_ids
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.def
    L7_2 = L7_2.id
    if L6_2 == L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L7_1.has_offer = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.type
  L1_2 = L1_2 == "vip"
  return L1_2
end

L7_1.must_have_offer = L9_1
return L7_1
