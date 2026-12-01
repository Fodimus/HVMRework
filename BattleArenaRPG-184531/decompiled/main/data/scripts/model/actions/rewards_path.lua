local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "model.drop_with_arena"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.titan_utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "model.actions.simple"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.name = "rewards_path"

function L8_1(A0_2, A1_2)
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
    L3_2.active = false
    L4_2 = A0_2.started_at
    L3_2.start_at = L4_2
    return L3_2
  end
end

L7_1.get_info = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.last_reward_id
  L4_2 = A0_2
  L3_2 = A0_2.get_road
  L3_2 = L3_2(L4_2)
  L3_2 = #L3_2
  if L2_2 == L3_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.started_at
  L3_2 = 0 < L3_2
  return L3_2
end

L7_1.is_active = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.started_at
  if 0 < L1_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L1_1.action_settings
  L3_2 = L3_2.rewards_path_max_level
  if not (L2_2 > L3_2) then
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L2_2 = L2_2.team
    L2_2 = L2_2.level
    L3_2 = L1_2.level
    if not (L2_2 < L3_2) then
      goto lbl_25
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_25::
  L2_2 = true
  return L2_2
end

L7_1.need_start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.exec_time
  A0_2.started_at = L2_2
end

L7_1.start = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = {}
  A2_2.chests = L3_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_reward
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.rewards
    if L4_2 then
      goto lbl_15
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no reward available"
  L4_2(L5_2)
  ::lbl_15::
  L5_2 = A0_2
  L4_2 = A0_2.check_reward_donate
  L6_2 = L3_2
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "no purchase for reward"
    L4_2(L5_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.reward_type
    L10_2 = L10_2.item
    if L9_2 == L10_2 then
      L9_2 = L1_1.items
      L9_2 = L9_2.by_id
      L10_2 = L8_2.id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2.category
      L11_2 = L2_1.item_category_types
      L11_2 = L11_2.soul_stone
      if L10_2 == L11_2 then
        L10_2 = L1_1
        L11_2 = L10_2
        L10_2 = L10_2.get_hero_with_stone
        L12_2 = L8_2.id
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L1_1.evolve_levels
        L11_2 = L11_2.by_id
        L12_2 = L10_2.initial_stars
        if not L12_2 then
          L12_2 = 1
        end
        L11_2 = L11_2[L12_2]
        L11_2 = L11_2.summon_fragments
        L12_2 = A1_2.ds
        L12_2 = L12_2.heroes
        L13_2 = L10_2.id
        L12_2 = L12_2[L13_2]
        L13_2 = A1_2.ds
        L13_2 = L13_2.inventory
        L14_2 = L13_2
        L13_2 = L13_2.get_hero_drop
        L15_2 = L10_2.id
        L13_2 = L13_2(L14_2, L15_2)
        L15_2 = L12_2
        L14_2 = L12_2.is_unlocked
        L14_2 = L14_2(L15_2)
        if not L14_2 and L13_2 == 0 then
          L14_2 = L8_2.amount
          if L11_2 <= L14_2 then
            L14_2 = A2_2.add_stat_resources
            L15_2 = A2_2.add_stat_resources
            L15_2 = L15_2.soul_stone
            if not L15_2 then
              L15_2 = 0
            end
            L15_2 = L15_2 + L11_2
            L14_2.soul_stone = L15_2
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A2_2.rewards
            L16_2 = {}
            L17_2 = L2_1.reward_type
            L17_2 = L17_2.hero
            L16_2.type = L17_2
            L17_2 = L10_2.id
            L16_2.id = L17_2
            L16_2.amount = 1
            L14_2(L15_2, L16_2)
            L14_2 = L8_2.amount
            L14_2 = L14_2 - L11_2
            if 0 < L14_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = A2_2.rewards
              L16_2 = {}
              L17_2 = L8_2.type
              L16_2.type = L17_2
              L17_2 = L8_2.id
              L16_2.id = L17_2
              L17_2 = L8_2.amount
              L17_2 = L17_2 - L11_2
              L16_2.amount = L17_2
              L14_2(L15_2, L16_2)
            end
        end
        else
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = A2_2.rewards
          L16_2 = {}
          L17_2 = L8_2.type
          L16_2.type = L17_2
          L17_2 = L8_2.id
          L16_2.id = L17_2
          L17_2 = L8_2.amount
          L16_2.amount = L17_2
          L17_2 = L8_2.tag
          L16_2.tag = L17_2
          L14_2(L15_2, L16_2)
        end
      else
        L10_2 = L9_2.category
        L11_2 = L2_1.item_category_types
        L11_2 = L11_2.pet_soul_stone
        if L10_2 == L11_2 then
          L10_2 = L1_1
          L11_2 = L10_2
          L10_2 = L10_2.get_pet_with_stone
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = L1_1.pets_evolve_levels
          L11_2 = L11_2.by_id
          L12_2 = L10_2.initial_stars
          if not L12_2 then
            L12_2 = 1
          end
          L11_2 = L11_2[L12_2]
          L11_2 = L11_2.summon_fragments
          L12_2 = A1_2.ds
          L12_2 = L12_2.pets
          L13_2 = L10_2.id
          L12_2 = L12_2[L13_2]
          L13_2 = A1_2.ds
          L13_2 = L13_2.inventory
          L14_2 = L13_2
          L13_2 = L13_2.get_pet_drop
          L15_2 = L10_2.id
          L13_2 = L13_2(L14_2, L15_2)
          L15_2 = L12_2
          L14_2 = L12_2.is_unlocked
          L14_2 = L14_2(L15_2)
          if not L14_2 and L13_2 == 0 then
            L14_2 = L8_2.amount
            if L11_2 <= L14_2 then
              L14_2 = A2_2.add_stat_resources
              L15_2 = A2_2.add_stat_resources
              L15_2 = L15_2.soul_stone
              if not L15_2 then
                L15_2 = 0
              end
              L15_2 = L15_2 + L11_2
              L14_2.soul_stone = L15_2
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = A2_2.rewards
              L16_2 = {}
              L17_2 = L2_1.reward_type
              L17_2 = L17_2.pet
              L16_2.type = L17_2
              L17_2 = L10_2.id
              L16_2.id = L17_2
              L16_2.amount = 1
              L14_2(L15_2, L16_2)
              L14_2 = L8_2.amount
              L14_2 = L14_2 - L11_2
              if 0 < L14_2 then
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = A2_2.rewards
                L16_2 = {}
                L17_2 = L8_2.type
                L16_2.type = L17_2
                L17_2 = L8_2.id
                L16_2.id = L17_2
                L17_2 = L8_2.amount
                L17_2 = L17_2 - L11_2
                L16_2.amount = L17_2
                L14_2(L15_2, L16_2)
              end
          end
          else
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = A2_2.rewards
            L16_2 = {}
            L17_2 = L8_2.type
            L16_2.type = L17_2
            L17_2 = L8_2.id
            L16_2.id = L17_2
            L17_2 = L8_2.amount
            L16_2.amount = L17_2
            L17_2 = L8_2.tag
            L16_2.tag = L17_2
            L14_2(L15_2, L16_2)
          end
        else
          L10_2 = L9_2.category
          L11_2 = L2_1.item_category_types
          L11_2 = L11_2.titan_soul_stone
          if L10_2 == L11_2 then
            L10_2 = L1_1
            L11_2 = L10_2
            L10_2 = L10_2.get_titan_with_stone
            L12_2 = L8_2.id
            L10_2 = L10_2(L11_2, L12_2)
            L11_2 = L1_1.titans_evolve_levels
            L11_2 = L11_2.by_id
            L12_2 = L10_2.initial_stars
            if not L12_2 then
              L12_2 = 1
            end
            L11_2 = L11_2[L12_2]
            L11_2 = L11_2.summon_fragments
            L12_2 = A1_2.ds
            L12_2 = L12_2.titans
            L13_2 = L10_2.id
            L12_2 = L12_2[L13_2]
            L13_2 = A1_2.ds
            L13_2 = L13_2.inventory
            L14_2 = L13_2
            L13_2 = L13_2.get_titan_drop
            L15_2 = L10_2.id
            L13_2 = L13_2(L14_2, L15_2)
            L15_2 = L12_2
            L14_2 = L12_2.is_unlocked
            L14_2 = L14_2(L15_2)
            if not L14_2 and L13_2 == 0 then
              L14_2 = L8_2.amount
              if L11_2 <= L14_2 then
                L14_2 = A2_2.add_stat_resources
                L15_2 = A2_2.add_stat_resources
                L15_2 = L15_2.soul_stone
                if not L15_2 then
                  L15_2 = 0
                end
                L15_2 = L15_2 + L11_2
                L14_2.soul_stone = L15_2
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = A2_2.rewards
                L16_2 = {}
                L17_2 = L2_1.reward_type
                L17_2 = L17_2.titan
                L16_2.type = L17_2
                L17_2 = L10_2.id
                L16_2.id = L17_2
                L16_2.amount = 1
                L14_2(L15_2, L16_2)
                L14_2 = L8_2.amount
                L14_2 = L14_2 - L11_2
                if 0 < L14_2 then
                  L14_2 = table
                  L14_2 = L14_2.insert
                  L15_2 = A2_2.rewards
                  L16_2 = {}
                  L17_2 = L8_2.type
                  L16_2.type = L17_2
                  L17_2 = L8_2.id
                  L16_2.id = L17_2
                  L17_2 = L8_2.amount
                  L17_2 = L17_2 - L11_2
                  L16_2.amount = L17_2
                  L14_2(L15_2, L16_2)
                end
            end
            else
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = A2_2.rewards
              L16_2 = {}
              L17_2 = L8_2.type
              L16_2.type = L17_2
              L17_2 = L8_2.id
              L16_2.id = L17_2
              L17_2 = L8_2.amount
              L16_2.amount = L17_2
              L17_2 = L8_2.tag
              L16_2.tag = L17_2
              L14_2(L15_2, L16_2)
            end
          else
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A2_2.rewards
            L12_2 = {}
            L13_2 = L8_2.type
            L12_2.type = L13_2
            L13_2 = L8_2.id
            L12_2.id = L13_2
            L13_2 = L8_2.amount
            L12_2.amount = L13_2
            L13_2 = L8_2.tag
            L12_2.tag = L13_2
            L10_2(L11_2, L12_2)
          end
        end
      end
    else
      L9_2 = L8_2.type
      L10_2 = L2_1.extra_reward_type
      L10_2 = L10_2.none
      if L9_2 == L10_2 then
        L9_2 = L8_2.tag
        if L9_2 ~= "" then
          L10_2 = A0_2
          L9_2 = A0_2.take_chest
          L11_2 = A1_2
          L12_2 = A2_2
          L13_2 = L8_2
          L9_2(L10_2, L11_2, L12_2, L13_2)
      end
      else
        L9_2 = L8_2.type
        L10_2 = L2_1.extra_reward_type
        L10_2 = L10_2.legend_soul_stone_rnd
        if L9_2 == L10_2 then
          L9_2 = A1_2.ds
          L9_2 = L9_2.user
          L10_2 = L9_2
          L9_2 = L9_2.get_chest_level
          L11_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = L3_1
          L11_2 = {}
          L12_2 = A1_2.rand
          L11_2.rand = L12_2
          L11_2.level = L9_2
          L12_2 = A1_2.exec_time
          L11_2.at = L12_2
          L10_2 = L10_2(L11_2)
          L11_2 = L8_2.variants
          if not L11_2 then
            L11_2 = 1
          end
          L12_2 = 1
          L13_2 = L11_2
          L14_2 = 1
          for L15_2 = L12_2, L13_2, L14_2 do
            L17_2 = L10_2
            L16_2 = L10_2.generate
            L18_2 = A2_2.rewards
            L19_2 = {}
            L20_2 = L2_1.drop_type
            L20_2 = L20_2.legend_soul_stone
            L19_2.drop_type = L20_2
            L20_2 = L8_2.amount
            L19_2.count = L20_2
            L16_2(L17_2, L18_2, L19_2)
          end
        else
          L9_2 = L8_2.type
          L10_2 = L2_1.extra_reward_type
          L10_2 = L10_2.titans_rune_rnd
          if L9_2 ~= L10_2 then
            L9_2 = L8_2.type
            L10_2 = L2_1.extra_reward_type
            L10_2 = L10_2.rune_rnd
            if L9_2 ~= L10_2 then
              goto lbl_380
            end
          end
          L10_2 = A0_2
          L9_2 = A0_2.collect_random_runes
          L11_2 = A1_2
          L12_2 = L8_2
          L13_2 = A2_2
          L14_2 = L8_2.type
          L15_2 = L2_1.extra_reward_type
          L15_2 = L15_2.titans_rune_rnd
          L14_2 = L14_2 == L15_2
          L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
          goto lbl_431
          ::lbl_380::
          L9_2 = L8_2.type
          L10_2 = L2_1.extra_reward_type
          L10_2 = L10_2.titan_fragment_rnd
          if L9_2 == L10_2 then
            L9_2 = tonumber
            L10_2 = L8_2.tag
            L9_2 = L9_2(L10_2)
            L10_2 = L8_2.amount
            L11_2 = L6_1.get_rnd_fragments
            L12_2 = A1_2
            L13_2 = L9_2
            L14_2 = L10_2
            L15_2 = L8_2.variants
            L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
            L12_2 = ipairs
            L13_2 = L11_2
            L12_2, L13_2, L14_2 = L12_2(L13_2)
            for L15_2, L16_2 in L12_2, L13_2, L14_2 do
              L17_2 = table
              L17_2 = L17_2.insert
              L18_2 = A2_2.rewards
              L19_2 = {}
              L20_2 = L2_1.reward_type
              L20_2 = L20_2.titan_item
              L19_2.type = L20_2
              L20_2 = L16_2.id
              L19_2.id = L20_2
              L20_2 = L16_2.amount
              L19_2.amount = L20_2
              L17_2(L18_2, L19_2)
            end
            L12_2 = L6_1.register_rnd_fragments
            L13_2 = A2_2
            L14_2 = L11_2
            L12_2(L13_2, L14_2)
          else
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = A2_2.rewards
            L11_2 = {}
            L12_2 = L8_2.type
            L11_2.type = L12_2
            L12_2 = L8_2.id
            L11_2.id = L12_2
            L12_2 = L8_2.amount
            L11_2.amount = L12_2
            L12_2 = L8_2.tag
            L11_2.tag = L12_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
    ::lbl_431::
  end
  L4_2 = ipairs
  L5_2 = A2_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A2_2
    L9_2 = A2_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = {}
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L4_2 = L3_2.id
  A0_2.last_reward_id = L4_2
end

L7_1.collect_reward = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
    L11_2 = L4_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "rewards_path"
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

L7_1.take_chest = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L1_1.rewards_path_rewards
  L1_2 = L1_2.by_id_sorted
  return L1_2
end

L7_1.get_road = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.last_reward_id
  if not L1_2 then
    L1_2 = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_road
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = #L2_2
    if L1_2 < L3_2 then
      L3_2 = L1_2 + 1
      L3_2 = L2_2[L3_2]
      return L3_2
    end
  end
  L3_2 = nil
  return L3_2
end

L7_1.get_current_reward = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.donate_id
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_info
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L4_2 = L4_2.donate
    L5_2 = A1_2.donate_id
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.last_purchased_at
    L5_2 = L3_2.start_at
    if L4_2 < L5_2 then
      L5_2 = false
      return L5_2
    end
  end
  L3_2 = true
  return L3_2
end

L7_1.check_reward_donate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.check_reward_donate
    L5_2 = L2_2
    L6_2 = A1_2
    return L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = false
  return L3_2
end

L7_1.has_rewards = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_reward
  L1_2 = L1_2(L2_2)
  L2_2 = not L1_2
  return L2_2
end

L7_1.is_completed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2.id
    L4_2 = L2_2.id
    if L3_2 < L4_2 then
      L3_2 = "completed"
      return L3_2
    end
    L3_2 = A1_2.id
    L4_2 = L2_2.id
    if L3_2 == L4_2 then
      L3_2 = "active"
      return L3_2
    end
    L3_2 = A1_2.id
    L4_2 = L2_2.id
    if L3_2 > L4_2 then
      L3_2 = "locked"
      return L3_2
    end
  end
  L3_2 = "completed"
  return L3_2
end

L7_1.get_reward_state = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.tag
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L5_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.amount
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L5_1.get_rnd_runes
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
      L15_2 = L2_1.reward_type
      L15_2 = L15_2.titans_rune
      if L15_2 then
        goto lbl_34
      end
    end
    L15_2 = L2_1.reward_type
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
  L7_2 = L5_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L7_1.collect_random_runes = L8_1
return L7_1
