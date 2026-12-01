local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L2_2 = A1_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_active_season
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L0_1.titans_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L0_1.titan_season_packs
  L4_2 = L4_2.by_season_id
  L4_2 = L4_2[L2_2]
  if L3_2 and L4_2 then
    L5_2 = L3_2.from
    L6_2 = {}
    L7_2 = ipairs
    L8_2 = L4_2.packs
    L8_2 = L8_2.by_id_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.length
      L12_2 = L5_2 + L12_2
      L13_2 = true
      L14_2 = {}
      L15_2 = {}
      L15_2.pack_idx = L10_2
      L15_2.start_at = L5_2
      L16_2 = L12_2 - 10
      L15_2.end_at = L16_2
      L15_2.sale_def = L14_2
      L16_2 = ipairs
      L17_2 = L11_2.items
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = L0_1.items
        L21_2 = L21_2.by_id
        L21_2 = L21_2[L20_2]
        L22_2 = L11_2.sales
        L22_2 = L22_2[L19_2]
        if not L22_2 then
          L22_2 = 0
        end
        L23_2 = L0_1.titan_packs_sales
        L23_2 = L23_2.by_id
        L23_2 = L23_2[L22_2]
        if not L21_2 or not L23_2 then
          L13_2 = false
        end
        L24_2 = {}
        L25_2 = ipairs
        L26_2 = L23_2.variants
        L26_2 = L26_2.by_n_sorted
        L25_2, L26_2, L27_2 = L25_2(L26_2)
        for L28_2, L29_2 in L25_2, L26_2, L27_2 do
          L30_2 = L29_2.type
          L31_2 = L1_1.reward_type
          L31_2 = L31_2.item
          if L30_2 == L31_2 then
            L30_2 = L29_2.id
            if not L30_2 then
              L30_2 = table
              L30_2 = L30_2.insert
              L31_2 = L24_2
              L32_2 = {}
              L32_2.id = L20_2
              L33_2 = L29_2.type
              L32_2.type = L33_2
              L33_2 = L29_2.amount
              L32_2.amount = L33_2
              L30_2(L31_2, L32_2)
          end
          else
            L30_2 = table
            L30_2 = L30_2.insert
            L31_2 = L24_2
            L32_2 = L29_2
            L30_2(L31_2, L32_2)
          end
        end
        L25_2 = table
        L25_2 = L25_2.insert
        L26_2 = L14_2
        L27_2 = {}
        L27_2.item_id = L20_2
        L27_2.item_def = L21_2
        L28_2 = {}
        L29_2 = L23_2.donate
        L28_2.donate = L29_2
        L29_2 = L23_2.donate_id
        L28_2.donate_id = L29_2
        L28_2.variants = L24_2
        L27_2.sale = L28_2
        L25_2(L26_2, L27_2)
      end
      if L13_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L6_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
      L5_2 = L12_2
    end
    return L6_2
  end
end

L3_1.fill_packs = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_packs
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2 or L5_2
  if not L3_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.start_at
    if A2_2 >= L9_2 then
      L9_2 = L8_2.end_at
      if A2_2 < L9_2 then
        return L8_2
      end
    end
  end
end

L3_1.get_active_pack = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = ipairs
  L6_2 = A4_2.sale
  L6_2 = L6_2.variants
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L10_2 = L9_2.amount
      L11_2 = L0_1
      L12_2 = L11_2
      L11_2 = L11_2.get_titan_with_stone
      L13_2 = L9_2.id
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L12_2 = A1_2.ds
        L12_2 = L12_2.titans
        L13_2 = L11_2.id
        L12_2 = L12_2[L13_2]
        L13_2 = A1_2.ds
        L13_2 = L13_2.inventory
        L14_2 = L13_2
        L13_2 = L13_2.get_titan_drop
        L15_2 = L11_2.id
        L13_2 = L13_2(L14_2, L15_2)
        L15_2 = L12_2
        L14_2 = L12_2.get_stones_for_open
        L14_2 = L14_2(L15_2)
        L16_2 = L12_2
        L15_2 = L12_2.is_unlocked
        L15_2 = L15_2(L16_2)
        if not L15_2 and L13_2 == 0 and L10_2 >= L14_2 then
          L15_2 = A2_2.add_stat_resources
          L16_2 = A2_2.add_stat_resources
          L16_2 = L16_2.soul_stone
          if not L16_2 then
            L16_2 = 0
          end
          L16_2 = L16_2 + L14_2
          L15_2.soul_stone = L16_2
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = A2_2.rewards
          L17_2 = {}
          L18_2 = L1_1.reward_type
          L18_2 = L18_2.titan
          L17_2.type = L18_2
          L18_2 = L11_2.id
          L17_2.id = L18_2
          L17_2.amount = 1
          L15_2(L16_2, L17_2)
          L10_2 = L10_2 - L14_2
        end
      end
      if 0 < L10_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A2_2.rewards
        L14_2 = {}
        L15_2 = L9_2.type
        L14_2.type = L15_2
        L15_2 = L9_2.id
        L14_2.id = L15_2
        L14_2.amount = L10_2
        L12_2(L13_2, L14_2)
      end
    else
      L10_2 = L9_2.type
      L11_2 = L1_1.reward_type
      L11_2 = L11_2.none
      if L10_2 == L11_2 then
        L10_2 = L9_2.tag
        if L10_2 then
          L10_2 = L9_2.tag
          if L10_2 ~= "" then
            L11_2 = A0_2
            L10_2 = A0_2.take_chest
            L12_2 = A1_2
            L13_2 = A2_2
            L14_2 = L9_2
            L10_2(L11_2, L12_2, L13_2, L14_2)
            L10_2 = ipairs
            L11_2 = L0_1.titans_dock_chests
            L11_2 = L11_2.by_id_sorted
            L10_2, L11_2, L12_2 = L10_2(L11_2)
            for L13_2, L14_2 in L10_2, L11_2, L12_2 do
              L15_2 = L14_2.chest_type_name
              L16_2 = L9_2.tag
              if L15_2 == L16_2 then
                L15_2 = A1_2.ds
                L15_2 = L15_2.titans_dock_chests
                L16_2 = L14_2.id
                L15_2 = L15_2[L16_2]
                L17_2 = L15_2
                L16_2 = L15_2.add_chest_open
                L18_2 = L9_2.amount
                L19_2 = A2_2
                L16_2(L17_2, L18_2, L19_2)
                break
              end
            end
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

L3_1.collect_rewards = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A2_2.chests
  if not L4_2 then
    L4_2 = {}
    A2_2.chests = L4_2
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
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
    L11_2 = L2_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "titan_packs"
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

L3_1.take_chest = L4_1
return L3_1
