local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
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
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_mail_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L8_1._init = L9_1
L9_1 = {}
L10_1 = {}
L10_1.type = "number"
L9_1.mail_id = L10_1
L8_1.arguments_def = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = A0_2.args
  L3_2 = L3_2.mail_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.type
  if L3_2 == 0 then
    L3_2 = A0_2.throw
    L4_2 = "open chest without mail"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_text_params
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.chest_type
  L5_2 = L3_1.extra_reward_type
  L5_2 = L5_2._tostring
  L6_2 = L3_1.extra_reward_type
  L6_2 = L6_2.pair_chest
  L5_2 = L5_2[L6_2]
  if L4_2 == L5_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.pair_chests
    L5_2 = L3_2.chest_id
    L4_2 = L4_2[L5_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_available_to_get_now
    L7_2 = A1_2.exec_time
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L7_2 = A0_2.throw
      L8_2 = "chest is not available: "
      L9_2 = L6_2
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
    L8_2 = L4_2
    L7_2 = L4_2.on_chest_got
    L9_2 = A1_2.exec_time
    L11_2 = L4_2
    L10_2 = L4_2.is_play_along
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L10_2(L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    A0_2.force_checker = "chest_select"
    L7_2 = {}
    L8_2 = L3_2.chest_type
    L7_2.type = L8_2
    L8_2 = L3_2.chest_id
    L7_2.id = L8_2
    A0_2.chest = L7_2
  else
    L4_2 = L3_2.chest_amount
    if not L4_2 then
      L4_2 = 1
    end
    L5_2 = 1
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L6_2 = L6_2.pvp_arena
    L7_2 = L6_2
    L6_2 = L6_2.get_current_league
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L2_1.pvp_arena_leagues
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L5_2 = L7_2.chest_level
    end
    L8_2 = {}
    A0_2.chests = L8_2
    L8_2 = {}
    A0_2.chests_rewards = L8_2
    L8_2 = 1
    L9_2 = L4_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = {}
      L13_2 = L3_2.chest_type
      L12_2.type = L13_2
      L12_2.level = L5_2
      L13_2 = {}
      L14_2 = L12_2.type
      L13_2.type = L14_2
      L14_2 = L12_2.level
      L13_2.level = L14_2
      L14_2 = L3_2.mechanics
      L13_2.mechanics = L14_2
      L14_2 = L4_1.generate
      L15_2 = A1_2
      L16_2 = L13_2
      L17_2 = A0_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L12_2.rewards = L14_2
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = A0_2.chests
      L17_2 = L12_2
      L15_2(L16_2, L17_2)
      L15_2 = ipairs
      L16_2 = L14_2 or L16_2
      if not L14_2 then
        L16_2 = {}
      end
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L21_2 = A0_2
        L20_2 = A0_2.add_item
        L22_2 = A1_2
        L23_2 = L19_2
        L24_2 = {}
        L20_2(L21_2, L22_2, L23_2, L24_2)
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = A0_2.chests_rewards
        L22_2 = L19_2
        L20_2(L21_2, L22_2)
      end
    end
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  L6_2 = L2_2
  L5_2 = L2_2.get_rewards
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L3_1.extra_reward_type
    L12_2 = L12_2.rune_rnd
    if L11_2 == L12_2 then
      L12_2 = A0_2
      L11_2 = A0_2.collect_random_runes
      L13_2 = A1_2
      L14_2 = L10_2
      L15_2 = L4_2
      L11_2(L12_2, L13_2, L14_2, L15_2)
    else
      L11_2 = L10_2.type
      L12_2 = L3_1.extra_reward_type
      L12_2 = L12_2.legend_soul_stone_rnd
      if L11_2 == L12_2 then
        L11_2 = A0_2.chests
        if not L11_2 then
          L11_2 = {}
          A0_2.chests = L11_2
        end
        L11_2 = L6_1.drop_legend_soul_stone_rnd
        L12_2 = A1_2
        L13_2 = L10_2
        L14_2 = L4_2
        L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.chests
        L15_2 = {}
        L15_2.type = "legend"
        L15_2.level = L12_2
        L16_2 = L3_2.mechanics
        L15_2.mechanics = L16_2
        L15_2.rewards = L11_2
        L13_2(L14_2, L15_2)
      else
        L11_2 = L10_2.type
        L12_2 = L3_1.extra_reward_type
        L12_2 = L12_2.relic_rnd
        if L11_2 == L12_2 then
          L11_2 = L7_1.get_rnd_relic
          L12_2 = A1_2
          L13_2 = L10_2.id
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2
          L14_2 = {}
          L15_2 = L3_1.reward_type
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
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L4_2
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
  L6_2 = ipairs
  L7_2 = L4_2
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
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.inbox
  L7_2 = L6_2
  L6_2 = L6_2.remove_mail
  L8_2 = A0_2.args
  L8_2 = L8_2.mail_id
  L6_2(L7_2, L8_2)
end

L8_1.execute_impl = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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
    L14_2 = L3_1.reward_type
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

L8_1.collect_random_runes = L9_1
return L8_1
