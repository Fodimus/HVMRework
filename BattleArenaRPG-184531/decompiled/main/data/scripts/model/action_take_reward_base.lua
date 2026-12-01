local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.chest_drop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.relic_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.titan_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.drop"
L8_1 = L8_1(L9_1)
L9_1 = {}

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = {}
  A2_2.rewards = L5_2
  L5_2 = {}
  A2_2.chests_rewards = L5_2
  L5_2 = {}
  A2_2.chests = L5_2
  L5_2 = ipairs
  L6_2 = A3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.take_one_reward
    L12_2 = A1_2
    L13_2 = A2_2
    L14_2 = L9_2
    L15_2 = A4_2
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  end
  L5_2 = ipairs
  L6_2 = A2_2.chests_rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = ipairs
  L6_2 = A2_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A2_2
    L10_2 = A2_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L14_2 = {}
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L9_1.take_reward_from_list = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = {}
  L6_2 = A3_2.reward_type
  if not L6_2 then
    L6_2 = A3_2.type
  end
  L5_2.reward_type = L6_2
  L6_2 = A3_2.reward_id
  if not L6_2 then
    L6_2 = A3_2.id
  end
  L5_2.reward_id = L6_2
  L6_2 = A3_2.reward_amount
  if not L6_2 then
    L6_2 = A3_2.amount
  end
  L5_2.reward_amount = L6_2
  L6_2 = A3_2.reward_tag
  if not L6_2 then
    L6_2 = A3_2.tag
  end
  L5_2.reward_tag = L6_2
  L6_2 = A3_2.reward_variants
  if not L6_2 then
    L6_2 = A3_2.variants
  end
  L5_2.reward_variants = L6_2
  L6_2 = A3_2.num
  L5_2.index = L6_2
  L6_2 = L5_2.reward_type
  L7_2 = L2_1.extra_reward_type
  L7_2 = L7_2.legend_soul_stone_rnd
  if L6_2 == L7_2 then
    L6_2 = L5_2.reward_variants
    if not L6_2 then
      L6_2 = 1
    end
    L7_2 = {}
    L7_2.variants = L6_2
    L8_2 = L5_2.reward_amount
    L8_2 = L8_2 / L6_2
    L7_2.amount = L8_2
    L8_2 = L6_1.drop_legend_soul_stone_rnd
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A2_2.chests_rewards
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.chests
    L12_2 = {}
    L12_2.type = "legend"
    L12_2.level = L9_2
    L12_2.mechanics = A4_2
    L12_2.rewards = L8_2
    L13_2 = L5_2.index
    L12_2.index = L13_2
    L10_2(L11_2, L12_2)
  else
    L6_2 = L5_2.reward_type
    L7_2 = L2_1.extra_reward_type
    L7_2 = L7_2.soul_stone_rnd
    if L6_2 == L7_2 then
      L6_2 = L5_2.reward_variants
      if not L6_2 then
        L6_2 = 1
      end
      L7_2 = {}
      L7_2.variants = L6_2
      L8_2 = L5_2.reward_amount
      L8_2 = L8_2 / L6_2
      L7_2.amount = L8_2
      L8_2 = L6_1.drop_soul_stone_rnd
      L9_2 = A1_2
      L10_2 = L7_2
      L11_2 = A2_2.chests_rewards
      L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.chests
      L12_2 = {}
      L12_2.type = "heroes"
      L12_2.level = L9_2
      L12_2.mechanics = A4_2
      L12_2.rewards = L8_2
      L13_2 = L5_2.index
      L12_2.index = L13_2
      L10_2(L11_2, L12_2)
    else
      L6_2 = L5_2.reward_type
      L7_2 = L2_1.extra_reward_type
      L7_2 = L7_2.pet_soul_stone_rnd
      if L6_2 == L7_2 then
        L6_2 = L5_2.reward_variants
        if not L6_2 then
          L6_2 = 1
        end
        L7_2 = {}
        L7_2.variants = L6_2
        L8_2 = L5_2.reward_amount
        L8_2 = L8_2 / L6_2
        L7_2.amount = L8_2
        L8_2 = L6_1.drop_pet_soul_stone_rnd
        L9_2 = A1_2
        L10_2 = L7_2
        L11_2 = A2_2.chests_rewards
        L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A2_2.chests
        L12_2 = {}
        L12_2.type = "pets"
        L12_2.level = L9_2
        L12_2.mechanics = A4_2
        L12_2.rewards = L8_2
        L13_2 = L5_2.index
        L12_2.index = L13_2
        L10_2(L11_2, L12_2)
      else
        L6_2 = L5_2.reward_type
        L7_2 = L2_1.extra_reward_type
        L7_2 = L7_2.titan_soul_stone_rnd
        if L6_2 == L7_2 then
          L6_2 = L5_2.reward_variants
          if not L6_2 then
            L6_2 = 1
          end
          L7_2 = {}
          L7_2.variants = L6_2
          L8_2 = L5_2.reward_amount
          L8_2 = L8_2 / L6_2
          L7_2.amount = L8_2
          L8_2 = L6_1.drop_titan_soul_stone_rnd
          L9_2 = A1_2
          L10_2 = L7_2
          L11_2 = A2_2.chests_rewards
          L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A2_2.chests
          L12_2 = {}
          L12_2.type = "heroes"
          L12_2.level = L9_2
          L12_2.mechanics = A4_2
          L12_2.rewards = L8_2
          L13_2 = L5_2.index
          L12_2.index = L13_2
          L10_2(L11_2, L12_2)
        else
          L6_2 = L5_2.reward_type
          L7_2 = L2_1.extra_reward_type
          L7_2 = L7_2.legend_titan_soul_stone_rnd
          if L6_2 == L7_2 then
            L6_2 = L5_2.reward_variants
            if not L6_2 then
              L6_2 = 1
            end
            L7_2 = {}
            L7_2.variants = L6_2
            L8_2 = L5_2.reward_amount
            L8_2 = L8_2 / L6_2
            L7_2.amount = L8_2
            L8_2 = L6_1.drop_legend_titan_soul_stone_rnd
            L9_2 = A1_2
            L10_2 = L7_2
            L11_2 = A2_2.chests_rewards
            L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A2_2.chests
            L12_2 = {}
            L12_2.type = "legend"
            L12_2.level = L9_2
            L12_2.mechanics = A4_2
            L12_2.rewards = L8_2
            L13_2 = L5_2.index
            L12_2.index = L13_2
            L10_2(L11_2, L12_2)
          else
            L6_2 = L5_2.reward_type
            L7_2 = L2_1.extra_reward_type
            L7_2 = L7_2.rune_rnd
            if L6_2 == L7_2 then
              L6_2 = L9_1.collect_random_runes
              L7_2 = A1_2
              L8_2 = L5_2
              L9_2 = A2_2
              L6_2(L7_2, L8_2, L9_2)
            else
              L6_2 = L5_2.reward_type
              L7_2 = L2_1.extra_reward_type
              L7_2 = L7_2.titans_rune_rnd
              if L6_2 == L7_2 then
                L6_2 = L9_1.collect_titans_random_runes
                L7_2 = A1_2
                L8_2 = L5_2
                L9_2 = A2_2
                L6_2(L7_2, L8_2, L9_2)
              else
                L6_2 = L5_2.reward_type
                L7_2 = L2_1.extra_reward_type
                L7_2 = L7_2.titan_fragment_rnd
                if L6_2 == L7_2 then
                  L6_2 = L9_1.collect_random_titan_fragment
                  L7_2 = A1_2
                  L8_2 = L5_2
                  L9_2 = A2_2
                  L6_2(L7_2, L8_2, L9_2)
                else
                  L6_2 = L5_2.reward_type
                  L7_2 = L2_1.extra_reward_type
                  L7_2 = L7_2.none
                  if L6_2 == L7_2 then
                    L6_2 = L5_2.reward_tag
                    if L6_2 == "" then
                      goto lbl_385
                    end
                    L6_2 = L5_2.reward_tag
                    if L6_2 ~= "titans_advanced" then
                      L6_2 = string
                      L6_2 = L6_2.find
                      L7_2 = L5_2.reward_tag
                      L8_2 = "titans_mythical"
                      L6_2 = L6_2(L7_2, L8_2)
                      if not L6_2 then
                        goto lbl_242
                      end
                    end
                    L6_2 = L9_1.take_titan_chest
                    L7_2 = A1_2
                    L8_2 = A2_2
                    L9_2 = L5_2
                    L10_2 = A4_2
                    L6_2(L7_2, L8_2, L9_2, L10_2)
                    goto lbl_385
                    ::lbl_242::
                    L6_2 = L9_1.take_chest
                    L7_2 = A1_2
                    L8_2 = A2_2
                    L9_2 = L5_2
                    L10_2 = A4_2
                    L6_2(L7_2, L8_2, L9_2, L10_2)
                  else
                    L6_2 = L5_2.reward_type
                    L7_2 = L2_1.extra_reward_type
                    L7_2 = L7_2.common_soul_stone_rnd
                    if L6_2 == L7_2 then
                      L6_2 = L9_1.take_common_soul_stone
                      L7_2 = A1_2
                      L8_2 = A2_2
                      L9_2 = L5_2
                      L6_2(L7_2, L8_2, L9_2)
                    else
                      L6_2 = L5_2.reward_type
                      L7_2 = L2_1.extra_reward_type
                      L7_2 = L7_2.relic_rnd
                      if L6_2 == L7_2 then
                        L6_2 = L4_1.get_rnd_relic
                        L7_2 = A1_2
                        L8_2 = L5_2.reward_id
                        L6_2 = L6_2(L7_2, L8_2)
                        L7_2 = table
                        L7_2 = L7_2.insert
                        L8_2 = A2_2.rewards
                        L9_2 = {}
                        L10_2 = L2_1.reward_type
                        L10_2 = L10_2.relic
                        L9_2.type = L10_2
                        L10_2 = L6_2.id
                        L9_2.id = L10_2
                        L10_2 = L5_2.reward_amount
                        L9_2.amount = L10_2
                        L10_2 = L6_2.tag
                        L9_2.tag = L10_2
                        L7_2(L8_2, L9_2)
                      else
                        L6_2 = L5_2.reward_type
                        L7_2 = L2_1.extra_reward_type
                        L7_2 = L7_2.pair_chest
                        if L6_2 == L7_2 then
                          L6_2 = A1_2.ds
                          L6_2 = L6_2.pair_chests
                          L7_2 = L5_2.reward_id
                          L6_2 = L6_2[L7_2]
                          L8_2 = L6_2
                          L7_2 = L6_2.is_available_to_get_now
                          L9_2 = A1_2.exec_time
                          L7_2, L8_2 = L7_2(L8_2, L9_2)
                          if not L7_2 then
                            L9_2 = A2_2.throw
                            L10_2 = "chest is not available: "
                            L11_2 = L8_2
                            L10_2 = L10_2 .. L11_2
                            L9_2(L10_2)
                          end
                          L10_2 = L6_2
                          L9_2 = L6_2.on_chest_got
                          L11_2 = A1_2.exec_time
                          L13_2 = L6_2
                          L12_2 = L6_2.is_play_along
                          L12_2, L13_2 = L12_2(L13_2)
                          L9_2(L10_2, L11_2, L12_2, L13_2)
                          A2_2.force_checker = "chest_select"
                        else
                          L6_2 = L5_2.reward_type
                          L7_2 = L2_1.extra_reward_type
                          L7_2 = L7_2.unic_soul_stone_rnd
                          if L6_2 == L7_2 then
                            L6_2 = L5_2.reward_variants
                            if not L6_2 then
                              L6_2 = 1
                            end
                            L7_2 = {}
                            L7_2.variants = L6_2
                            L8_2 = L5_2.reward_amount
                            L8_2 = L8_2 / L6_2
                            L7_2.amount = L8_2
                            L8_2 = L6_1.drop_unic_soul_stone_rnd
                            L9_2 = A1_2
                            L10_2 = L7_2
                            L11_2 = A2_2.chests_rewards
                            L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
                            L10_2 = table
                            L10_2 = L10_2.insert
                            L11_2 = A2_2.chests
                            L12_2 = {}
                            L12_2.type = "unic_heroes_chest"
                            L12_2.level = L9_2
                            L12_2.mechanics = A4_2
                            L12_2.rewards = L8_2
                            L13_2 = L5_2.index
                            L12_2.index = L13_2
                            L10_2(L11_2, L12_2)
                          else
                            L6_2 = L5_2.reward_type
                            L7_2 = L2_1.extra_reward_type
                            L7_2 = L7_2.unic_titan_soul_stone_rnd
                            if L6_2 == L7_2 then
                              L6_2 = L5_2.reward_variants
                              if not L6_2 then
                                L6_2 = 1
                              end
                              L7_2 = {}
                              L7_2.variants = L6_2
                              L8_2 = L5_2.reward_amount
                              L8_2 = L8_2 / L6_2
                              L7_2.amount = L8_2
                              L8_2 = L6_1.drop_unic_titan_soul_stone_rnd
                              L9_2 = A1_2
                              L10_2 = L7_2
                              L11_2 = A2_2.chests_rewards
                              L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
                              L10_2 = table
                              L10_2 = L10_2.insert
                              L11_2 = A2_2.chests
                              L12_2 = {}
                              L12_2.type = "unic_heroes_chest"
                              L12_2.level = L9_2
                              L12_2.mechanics = A4_2
                              L12_2.rewards = L8_2
                              L13_2 = L5_2.index
                              L12_2.index = L13_2
                              L10_2(L11_2, L12_2)
                            else
                              L6_2 = table
                              L6_2 = L6_2.insert
                              L7_2 = A2_2.rewards
                              L8_2 = {}
                              L9_2 = L5_2.reward_type
                              L8_2.type = L9_2
                              L9_2 = L5_2.reward_id
                              L8_2.id = L9_2
                              L9_2 = L5_2.reward_amount
                              L8_2.amount = L9_2
                              L9_2 = L5_2.reward_tag
                              L8_2.tag = L9_2
                              L6_2(L7_2, L8_2)
                            end
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  ::lbl_385::
end

L9_1.take_one_reward = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A0_2.exec_time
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
  L8_2 = A2_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_1.generate
    L12_2 = A0_2
    L13_2 = {}
    L14_2 = A2_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = A3_2
    L14_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A2_2.reward_tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = A2_2.index
    L12_2.index = L13_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A1_2.chests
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
      L19_2 = A1_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L9_1.take_chest = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A0_2.exec_time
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
  L7_2 = assert
  L8_2 = L0_1.chest_types
  L8_2 = L8_2.by_type
  L9_2 = A2_2.reward_tag
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    return
  end
  L8_2 = nil
  L9_2 = ipairs
  L10_2 = L0_1.titans_dock_chests
  L10_2 = L10_2.by_id_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.chest_type
    L14_2 = L14_2.drop_line
    L15_2 = L7_2.drop_line
    if L14_2 == L15_2 then
      L8_2 = L13_2
      break
    end
  end
  if L8_2 then
    L9_2 = A0_2.ds
    L9_2 = L9_2.titans_dock_chests
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.on_opened
    L12_2 = A0_2
    L13_2 = A2_2.reward_amount
    L14_2 = A1_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_seed
    L12_2 = A0_2
    L13_2 = L8_2.id
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L5_1
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    L12_2 = 1
    L13_2 = A2_2.reward_amount
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = L1_1.generate
      L17_2 = A0_2
      L18_2 = {}
      L19_2 = A2_2.reward_tag
      L18_2.type = L19_2
      L18_2.level = L5_2
      L18_2.mechanics = A3_2
      L19_2 = A1_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A1_2.chests
      L19_2 = {}
      L20_2 = A2_2.reward_tag
      L19_2.type = L20_2
      L19_2.level = L5_2
      L19_2.rewards = L16_2
      L17_2(L18_2, L19_2)
      L17_2 = ipairs
      L18_2 = L16_2 or L18_2
      if not L16_2 then
        L18_2 = {}
      end
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = table
        L22_2 = L22_2.insert
        L23_2 = A1_2.rewards
        L24_2 = L21_2
        L22_2(L23_2, L24_2)
      end
    end
    L13_2 = L9_2
    L12_2 = L9_2.set_seed
    L14_2 = L11_2.seed
    L12_2(L13_2, L14_2)
  end
end

L9_1.take_titan_chest = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = A0_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L0_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L6_2 = L5_2.chest_level
    L4_2 = L6_2 or L4_2
    if not L6_2 then
    end
  end
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L7_2 = L8_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L10_2 = L7_2
  L9_2 = L7_2.generate_common_soul_stone_rnd
  L11_2 = L8_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A1_2.chests_rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = {}
  L9_2.type = "common_soul_stone"
  L9_2.level = L4_2
  L9_2.rewards = L8_2
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A1_2.chests
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L9_1.take_common_soul_stone = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = tonumber
  L4_2 = A1_2.reward_tag
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.get_rnd_runes
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A1_2.reward_amount
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = {}
    L13_2 = L2_1.reward_type
    L13_2 = L13_2.rune
    L12_2.type = L13_2
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L12_2.level = 1
    L13_2 = L9_2.amount
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L3_1.register_rnd_runes
  L6_2 = A2_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L9_1.collect_random_runes = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = tonumber
  L4_2 = A1_2.reward_tag
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.get_titans_rnd_runes
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A1_2.reward_amount
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = {}
    L13_2 = L2_1.reward_type
    L13_2 = L13_2.titans_rune
    L12_2.type = L13_2
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L12_2.level = 1
    L13_2 = L9_2.amount
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L3_1.register_rnd_runes
  L6_2 = A2_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L9_1.collect_titans_random_runes = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = tonumber
  L4_2 = A1_2.reward_tag
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.rand
  L4_2 = L4_2.seed
  L5_2 = L7_1.get_rnd_fragments
  L6_2 = A0_2
  L7_2 = L3_2
  L8_2 = A1_2.reward_amount
  L9_2 = L4_2
  L10_2 = A1_2.reward_variants
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = {}
    L14_2 = L2_1.reward_type
    L14_2 = L14_2.titan_item
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L7_1.register_rnd_fragments
  L7_2 = A2_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L9_1.collect_random_titan_fragment = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_last_active_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.start_at
  if not L4_2 then
    L4_2 = L3_2.from
  end
  L4_2 = L4_2 + 1
  L6_2 = A0_2
  L5_2 = A0_2.get_trophy_rewards
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_trophy_road_mechanic
    L6_2 = L6_2(L7_2)
    L7_2 = ipairs
    L8_2 = L5_2.by_id_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = A0_2
      L12_2 = A0_2.is_trophy_reward_available
      L14_2 = L11_2.id
      L15_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.is_trophy_available_after_end
        L14_2 = L11_2.id
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L13_2 = A0_2
          L12_2 = A0_2.take_one_trophy_reward
          L14_2 = A1_2
          L15_2 = A2_2
          L16_2 = L11_2
          L17_2 = L6_2
          L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A2_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A2_2
    L11_2 = A2_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L9_1.collect_road_rewards = L10_1
return L9_1
