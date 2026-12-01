local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level
  L2_2 = L0_1.islands_settings
  L2_2 = L2_2.min_hero_level
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L3_1.is_hero_available = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info
  L1_2 = L1_2.level
  if L1_2 == 0 then
    L2_2 = 1
    return L2_2
  end
  return L1_2
end

L3_1.get_level = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.islands_levels
  L1_2 = L1_2.by_level
  L3_2 = A0_2
  L2_2 = A0_2.get_level
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  return L1_2
end

L3_1.get_level_def = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.extra_fields
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.get_def
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L1_2 = L1_2 + 1
      end
    end
  end
  return L1_2
end

L3_1.get_placed_mines = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_level_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.max_attackpoints
  return L1_2
end

L3_1.get_max_attackpoints = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.extra_fields
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.get_def
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L2_2 = L2_2 + 1
        L10_2 = L9_2.type
        if L10_2 == A1_2 then
          L3_2 = L3_2 + 1
        end
      end
    end
  end
  L4_2 = L3_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L3_1.get_mine_count = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.extra_fields
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.get_notification_time
      L7_2 = L7_2(L8_2)
      if A1_2 >= L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.can_be_collected
        L9_2 = A1_2
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = true
          return L7_2
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.need_collect_mines = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = {}
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.extra_fields
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L9_2 = 1
      L10_2 = L1_1.islands_mine_slots
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        if A1_2 then
          L13_2 = tonumber
          L14_2 = L7_2
          L13_2 = L13_2(L14_2)
          if A1_2 == L13_2 and A2_2 == L12_2 then
            goto lbl_41
          end
        end
        L14_2 = L8_2
        L13_2 = L8_2.get_defenders
        L15_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = ipairs
        L15_2 = L13_2
        L14_2, L15_2, L16_2 = L14_2(L15_2)
        for L17_2, L18_2 in L14_2, L15_2, L16_2 do
          L19_2 = L18_2.id
          L20_2 = {}
          L21_2 = tonumber
          L22_2 = L7_2
          L21_2 = L21_2(L22_2)
          L20_2.place_id = L21_2
          L20_2.slot = L12_2
          L3_2[L19_2] = L20_2
        end
        goto lbl_41
        ::lbl_41::
      end
    end
  end
  return L3_2
end

L3_1.get_used_defenders_map = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.extra_fields
    L9_2 = L9_2[L7_2]
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.can_attack
      L11_2 = A1_2
      L9_2, L10_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = L8_2
        L11_2(L12_2, L13_2)
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L3_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = next
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.get_context
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2.rand
    L5_2 = L4_2
    L4_2 = L4_2.random_element
    L6_2 = L2_2
    return L4_2(L5_2, L6_2)
  end
  L4_2 = false
  L5_2 = L3_2
  return L4_2, L5_2
end

L3_1.get_mine_for_attack = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.extra_fields
    L8_2 = L8_2[L6_2]
    if not L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.make_bot
      L10_2 = A1_2
      L11_2 = A2_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L3_1.make_bot_mines = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = math
  L2_2 = L2_2.huge
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.get_state
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1.islands_mining_state
    L9_2 = L9_2.finished
    if L8_2 == L9_2 then
      L9_2 = 0
      return L9_2
    else
      L9_2 = L1_1.islands_mining_state
      L9_2 = L9_2.active
      if L8_2 == L9_2 then
        L10_2 = L7_2
        L9_2 = L7_2.get_notification_time
        L9_2 = L9_2(L10_2)
        if L2_2 > L9_2 then
          L2_2 = L9_2
        end
      end
    end
  end
  L3_2 = math
  L3_2 = L3_2.huge
  L3_2 = L2_2 or L3_2
  if not (L2_2 < L3_2) or not L2_2 then
    L3_2 = nil
  end
  return L3_2
end

L3_1.get_collect_time = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_revenge_current_wins
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_revenge_total_enemies
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2 + 1
  if L2_2 < L3_2 or L3_2 < 0 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.revenge
  L4_2.current_wins = L3_2
  L4_2 = true
  return L4_2
end

L3_1.add_current_wins = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.revenge
  L1_2 = L1_2.current_wins
  return L1_2
end

L3_1.get_revenge_current_wins = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.revenge
  L1_2 = L1_2.total_enemies
  return L1_2
end

L3_1.get_revenge_total_enemies = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.revenge
  L1_2 = L1_2.chest_taken
  return L1_2
end

L3_1.get_revenge_chest_taken = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_chest_available
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.mining_chest
    L2_2 = L2_2.keys
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = 0
  ::lbl_11::
  return L2_2
end

L3_1.get_keys = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_chest_available
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.mining_chest
    L2_2 = L2_2.chest_taken
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = 0
  ::lbl_11::
  return L2_2
end

L3_1.get_chest_taken = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_begin_of_local_day
  L7_2 = A0_2
  L6_2 = A0_2.get_chest_reset_time
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_chest_available
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A0_2.mining_chest
    L6_2 = A0_2.mining_chest
    L6_2 = L6_2.keys
    L6_2 = L6_2 + A2_2
    L5_2.keys = L6_2
  else
    L5_2 = A0_2.mining_chest
    L5_2.keys = A2_2
    L5_2 = A0_2.mining_chest
    L5_2.chest_taken = 0
  end
  L5_2 = A0_2.mining_chest
  L5_2 = L5_2.chest_generate_at
  if L4_2 > L5_2 then
    L5_2 = A0_2.mining_chest
    L5_2.chest_generate_at = L4_2
  end
end

L3_1.add_keys = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.mining_chest
  L2_2 = L2_2.chest_generate_at
  if L2_2 then
    L2_2 = A0_2.mining_chest
    L2_2 = L2_2.chest_generate_at
    if L2_2 ~= 0 then
      goto lbl_11
    end
  end
  L2_2 = true
  do return L2_2 end
  ::lbl_11::
  L2_2 = L2_1.is_some_day
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L3_2 = A1_2 + L3_2
  L4_2 = A0_2.mining_chest
  L4_2 = L4_2.chest_generate_at
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L4_2 = L4_2 + L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L3_1.is_chest_available = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.mining_chest
  L2_2 = A0_2.mining_chest
  L2_2 = L2_2.chest_taken
  L2_2 = L2_2 + 1
  L1_2.chest_taken = L2_2
end

L3_1.open_reward_chest = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_chest_available
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L0_1.islands_mine_chest
  L2_2 = L2_2.by_id
  L3_2 = A0_2.mining_chest
  L3_2 = L3_2.chest_taken
  L3_2 = L3_2 + 1
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.level
    L5_2 = A0_2
    L4_2 = A0_2.get_level
    L4_2 = L4_2(L5_2)
    if L3_2 <= L4_2 then
      L3_2 = L2_2.key_cost
      L4_2 = A0_2.mining_chest
      L4_2 = L4_2.keys
      if L3_2 <= L4_2 then
        L3_2 = true
        return L3_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.has_available_chest = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L3_1.get_chest_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = L1_1.currency
  L2_2 = L2_2.gold
  if A1_2 == L2_2 then
    L2_2 = L0_1.islands_settings
    L2_2 = L2_2.gold_loot_limit
    return L2_2
  else
    L2_2 = L1_1.currency
    L2_2 = L2_2.relic_coins
    if A1_2 == L2_2 then
      L2_2 = L0_1.islands_settings
      L2_2 = L2_2.relic_coins_loot_limit
      return L2_2
    else
      L2_2 = L1_1.currency
      L2_2 = L2_2.elixir
      if A1_2 == L2_2 then
        L2_2 = L0_1.islands_settings
        L2_2 = L2_2.elixir_loot_limit
        return L2_2
      end
    end
  end
  L2_2 = 0
  return L2_2
end

L3_1.get_loot_limit = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_level
  L1_2 = L1_2(L2_2)
  L2_2 = 10 <= L1_2
  return L2_2
end

L3_1.is_shop_available = L4_1
return L3_1
