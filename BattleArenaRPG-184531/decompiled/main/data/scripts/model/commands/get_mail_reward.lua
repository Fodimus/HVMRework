local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop_with_arena"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.relic_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.titan_utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L11_1 = {}
L12_1 = {}
L12_1.type = "number"
L11_1.mail_id = L12_1
L10_1.arguments_def = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_mail_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = {}
  L3_2 = A1_2.ds
  L3_2 = L3_2.inbox
  L4_2 = A0_2.args
  L4_2 = L4_2.mail_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_rewards
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_text_params
  L5_2 = L5_2(L6_2)
  L6_2 = 1
  L7_2 = #L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L4_2[L9_2]
    L11_2 = L10_2.type
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.collection_item
    if L11_2 == L12_2 then
      L11_2 = L3_1
      L12_2 = {}
      L13_2 = A1_2.rand
      L12_2.rand = L13_2
      L13_2 = A1_2.exec_time
      L12_2.at = L13_2
      L11_2 = L11_2(L12_2)
      L12_2 = A1_2.ds
      L11_2._ds = L12_2
      L13_2 = L11_2
      L12_2 = L11_2.generate
      L14_2 = L2_2
      L15_2 = {}
      L16_2 = L2_1.drop_type
      L16_2 = L16_2.collection_item
      L15_2.drop_type = L16_2
      L16_2 = L10_2.amount
      L15_2.count = L16_2
      L12_2(L13_2, L14_2, L15_2)
    else
      L11_2 = L10_2.type
      L12_2 = L2_1.extra_reward_type
      L12_2 = L12_2.cyber_item
      if L11_2 == L12_2 then
        L11_2 = L3_1
        L12_2 = {}
        L13_2 = A1_2.rand
        L12_2.rand = L13_2
        L13_2 = A1_2.exec_time
        L12_2.at = L13_2
        L11_2 = L11_2(L12_2)
        L12_2 = A1_2.ds
        L11_2._ds = L12_2
        L13_2 = L11_2
        L12_2 = L11_2.generate
        L14_2 = L2_2
        L15_2 = {}
        L16_2 = L2_1.drop_type
        L16_2 = L16_2.cyber_item
        L15_2.drop_type = L16_2
        L16_2 = L10_2.amount
        L15_2.count = L16_2
        L12_2(L13_2, L14_2, L15_2)
      else
        L11_2 = L10_2.type
        L12_2 = L2_1.extra_reward_type
        L12_2 = L12_2.rune_rnd
        if L11_2 == L12_2 then
          L12_2 = A0_2
          L11_2 = A0_2.collect_random_runes
          L13_2 = A1_2
          L14_2 = L10_2
          L15_2 = L2_2
          L11_2(L12_2, L13_2, L14_2, L15_2)
        else
          L11_2 = L10_2.type
          L12_2 = L2_1.extra_reward_type
          L12_2 = L12_2.rnd_clanwar_perk
          if L11_2 == L12_2 then
            L12_2 = A0_2
            L11_2 = A0_2.collect_random_clanwar_perk
            L13_2 = A1_2
            L14_2 = L10_2
            L15_2 = L2_2
            L11_2(L12_2, L13_2, L14_2, L15_2)
          else
            L11_2 = L10_2.type
            L12_2 = L2_1.extra_reward_type
            L12_2 = L12_2.legend_soul_stone_rnd
            if L11_2 == L12_2 then
              L11_2 = A0_2.chests
              if not L11_2 then
                L11_2 = {}
                A0_2.chests = L11_2
              end
              L11_2 = {}
              L12_2 = A1_2.ds
              L12_2 = L12_2.user
              L13_2 = L12_2
              L12_2 = L12_2.get_chest_level
              L14_2 = A1_2
              L12_2 = L12_2(L13_2, L14_2)
              L13_2 = L4_1
              L14_2 = {}
              L15_2 = A1_2.rand
              L14_2.rand = L15_2
              L14_2.level = L12_2
              L15_2 = A1_2.exec_time
              L14_2.at = L15_2
              L13_2 = L13_2(L14_2)
              L14_2 = A1_2.ds
              L13_2._ds = L14_2
              L14_2 = L10_2.variants
              if not L14_2 then
                L14_2 = 1
              end
              L15_2 = 1
              L16_2 = L14_2
              L17_2 = 1
              for L18_2 = L15_2, L16_2, L17_2 do
                L20_2 = L13_2
                L19_2 = L13_2.generate
                L21_2 = L11_2
                L22_2 = {}
                L23_2 = L2_1.drop_type
                L23_2 = L23_2.legend_soul_stone
                L22_2.drop_type = L23_2
                L23_2 = L10_2.amount
                L22_2.count = L23_2
                L19_2(L20_2, L21_2, L22_2)
              end
              L15_2 = ipairs
              L16_2 = L11_2
              L15_2, L16_2, L17_2 = L15_2(L16_2)
              for L18_2, L19_2 in L15_2, L16_2, L17_2 do
                L20_2 = table
                L20_2 = L20_2.insert
                L21_2 = L2_2
                L22_2 = L19_2
                L20_2(L21_2, L22_2)
              end
              L15_2 = table
              L15_2 = L15_2.insert
              L16_2 = A0_2.chests
              L17_2 = {}
              L17_2.type = "legend"
              L17_2.level = L12_2
              L18_2 = L5_2.mechanics
              L17_2.mechanics = L18_2
              L17_2.rewards = L11_2
              L15_2(L16_2, L17_2)
            else
              L11_2 = L10_2.type
              L12_2 = L2_1.extra_reward_type
              L12_2 = L12_2.soul_stone_rnd
              if L11_2 == L12_2 then
                L11_2 = A0_2.chests
                if not L11_2 then
                  L11_2 = {}
                  A0_2.chests = L11_2
                end
                L11_2 = L6_1.drop_soul_stone_rnd
                L12_2 = A1_2
                L13_2 = L10_2
                L14_2 = L2_2
                L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
                L13_2 = table
                L13_2 = L13_2.insert
                L14_2 = A0_2.chests
                L15_2 = {}
                L15_2.type = "heroes"
                L15_2.level = L12_2
                L16_2 = L5_2.mechanics
                L15_2.mechanics = L16_2
                L15_2.rewards = L11_2
                L13_2(L14_2, L15_2)
              else
                L11_2 = L10_2.type
                L12_2 = L2_1.extra_reward_type
                L12_2 = L12_2.relic_rnd
                if L11_2 == L12_2 then
                  L11_2 = L7_1.get_rnd_relic
                  L12_2 = A1_2
                  L13_2 = L10_2.id
                  L11_2 = L11_2(L12_2, L13_2)
                  L12_2 = table
                  L12_2 = L12_2.insert
                  L13_2 = L2_2
                  L14_2 = {}
                  L15_2 = L2_1.reward_type
                  L15_2 = L15_2.relic
                  L14_2.type = L15_2
                  L15_2 = L11_2.id
                  L14_2.id = L15_2
                  L15_2 = L10_2.amount
                  L14_2.amount = L15_2
                  L15_2 = L11_2.tag
                  L14_2.tag = L15_2
                  L12_2(L13_2, L14_2)
                  L12_2 = L7_1.register_rnd_relic
                  L13_2 = A0_2
                  L14_2 = {}
                  L15_2 = L11_2.id
                  L14_2.id = L15_2
                  L15_2 = L11_2.tag
                  L14_2.tag = L15_2
                  L12_2(L13_2, L14_2)
                else
                  L11_2 = L10_2.type
                  L12_2 = L2_1.extra_reward_type
                  L12_2 = L12_2.titan_soul_stone_rnd
                  if L11_2 == L12_2 then
                    L11_2 = A0_2.chests
                    if not L11_2 then
                      L11_2 = {}
                      A0_2.chests = L11_2
                    end
                    L11_2 = L6_1.drop_titan_soul_stone_rnd
                    L12_2 = A1_2
                    L13_2 = L10_2
                    L14_2 = L2_2
                    L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
                    L13_2 = table
                    L13_2 = L13_2.insert
                    L14_2 = A0_2.chests
                    L15_2 = {}
                    L15_2.type = "titans_advanced"
                    L15_2.level = L12_2
                    L16_2 = L5_2.mechanics
                    L15_2.mechanics = L16_2
                    L15_2.rewards = L11_2
                    L13_2(L14_2, L15_2)
                  else
                    L11_2 = L10_2.type
                    L12_2 = L2_1.extra_reward_type
                    L12_2 = L12_2.legend_titan_soul_stone_rnd
                    if L11_2 == L12_2 then
                      L11_2 = A0_2.chests
                      if not L11_2 then
                        L11_2 = {}
                        A0_2.chests = L11_2
                      end
                      L11_2 = L6_1.drop_legend_titan_soul_stone_rnd
                      L12_2 = A1_2
                      L13_2 = L10_2
                      L14_2 = L2_2
                      L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
                      L13_2 = table
                      L13_2 = L13_2.insert
                      L14_2 = A0_2.chests
                      L15_2 = {}
                      L15_2.type = "titans_mythical"
                      L15_2.level = L12_2
                      L16_2 = L5_2.mechanics
                      L15_2.mechanics = L16_2
                      L15_2.rewards = L11_2
                      L13_2(L14_2, L15_2)
                    else
                      L11_2 = L10_2.type
                      L12_2 = L2_1.extra_reward_type
                      L12_2 = L12_2.titan_fragment_rnd
                      if L11_2 == L12_2 then
                        L11_2 = A0_2.args
                        L11_2 = L11_2.mail_id
                        L12_2 = L3_2.created_at
                        L11_2 = L11_2 * L12_2
                        L13_2 = A0_2
                        L12_2 = A0_2.collect_random_titan_fragment
                        L14_2 = A1_2
                        L15_2 = L10_2
                        L16_2 = L2_2
                        L17_2 = L11_2
                        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
                      else
                        L11_2 = L10_2.type
                        L12_2 = L2_1.extra_reward_type
                        L12_2 = L12_2.common_soul_stone_rnd
                        if L11_2 == L12_2 then
                          L11_2 = A0_2.chests
                          if not L11_2 then
                            L11_2 = {}
                            A0_2.chests = L11_2
                          end
                          L12_2 = A0_2
                          L11_2 = A0_2.take_common_soul_stone
                          L13_2 = A1_2
                          L14_2 = L10_2
                          L15_2 = L2_2
                          L11_2(L12_2, L13_2, L14_2, L15_2)
                        else
                          L11_2 = table
                          L11_2 = L11_2.insert
                          L12_2 = L2_2
                          L13_2 = {}
                          L14_2 = L10_2.id
                          L13_2.id = L14_2
                          L14_2 = L10_2.type
                          L13_2.type = L14_2
                          L14_2 = L10_2.tag
                          L13_2.tag = L14_2
                          L14_2 = L10_2.amount
                          L13_2.amount = L14_2
                          L11_2(L12_2, L13_2)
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
    L11_2 = L10_2.type
    L12_2 = L2_1.reward_type
    L12_2 = L12_2.money
    if L11_2 == L12_2 then
      L11_2 = L3_2.type
      L12_2 = L2_1.mail_type
      L12_2 = L12_2.hero_donation_reward
      if L11_2 == L12_2 then
        L12_2 = A0_2
        L11_2 = A0_2.emmit_quest_event
        L13_2 = "event_add_gold_mercenary"
        L14_2 = {}
        L15_2 = L10_2.amount
        L14_2.count = L15_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
  L6_2 = {}
  A0_2.collection_rewards = L6_2
  L6_2 = {}
  A0_2.cyber_rewards = L6_2
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = L10_2.type
    L12_2 = L2_1.extra_reward_type
    L12_2 = L12_2.collection_item
    if L11_2 == L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.collection_rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = L10_2.type
      L12_2 = L2_1.extra_reward_type
      L12_2 = L12_2.cyber_item
      if L11_2 == L12_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A0_2.cyber_rewards
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.remove_mail
  L8_2 = A0_2.args
  L8_2 = L8_2.mail_id
  L6_2(L7_2, L8_2)
end

L10_1.execute_impl = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L9_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = {}
  L8_2 = A1_2.rand
  L7_2.rand = L8_2
  L8_2 = A1_2.exec_time
  L7_2.at = L8_2
  L8_2 = L3_1
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L11_2 = L8_2
  L10_2 = L8_2.generate_common_soul_stone_rnd
  L12_2 = L9_2
  L13_2 = {}
  L14_2 = A2_2.amount
  L13_2.reward_amount = L14_2
  L14_2 = A2_2.variants
  L13_2.reward_variants = L14_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A3_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A0_2.chests
  L12_2 = {}
  L12_2.type = "common_soul_chest"
  L12_2.level = L5_2
  L12_2.rewards = L9_2
  L10_2(L11_2, L12_2)
end

L10_1.take_common_soul_stone = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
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
    L12_2 = A3_2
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
  L7_2 = A0_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L10_1.collect_random_runes = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.tag
  L5_2 = L5_2(L6_2)
  L6_2 = L8_1.get_rnd_fragments
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = A2_2.amount
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A3_2
    L14_2 = {}
    L15_2 = L2_1.reward_type
    L15_2 = L15_2.titan_item
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L8_1.register_rnd_fragments
  L8_2 = A0_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

L10_1.collect_random_titan_fragment = L11_1
return L10_1
