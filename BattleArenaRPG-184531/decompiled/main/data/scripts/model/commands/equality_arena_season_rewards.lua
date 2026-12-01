local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.season_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.place = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "equality_arena_season_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.equality_arena
  L4_2 = L2_2
  L3_2 = L2_2.get_season_rewards
  L5_2 = A0_2.args
  L5_2 = L5_2.season_id
  L6_2 = A0_2.args
  L6_2 = L6_2.place
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = L2_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L5_2 = {}
    L5_2.button = "take"
    L5_2.is_action = "equality_arena"
    L6_2 = A0_2.args
    L6_2 = L6_2.season_id
    L5_2.season_id = L6_2
    L5_2.mechanics = "eq_arena_season"
    L4_2.text_params = L5_2
    L4_2.title = "eq_arena.season_reward_mail_title"
    L4_2.text = "eq_arena.season_reward_mail_text"
    L4_2.accept_action = "get_mail_reward"
    L5_2 = A1_2.exec_time
    L6_2 = L3_1.eq_arena_settings
    L6_2 = L6_2.season_rewards_letter_time
    L5_2 = L5_2 + L6_2
    L4_2.remove_at = L5_2
    L5_2 = {}
    L4_2.rewards = L5_2
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.type
      L11_2 = L2_1.extra_reward_type
      L11_2 = L11_2.pair_chest
      if L10_2 == L11_2 then
        L4_2.accept_action = "get_mail_chest"
        L10_2 = L4_2.text_params
        L10_2.chest_icon = "pairs"
        L10_2 = L4_2.text_params
        L11_2 = L2_1.extra_reward_type
        L11_2 = L11_2._tostring
        L12_2 = L2_1.extra_reward_type
        L12_2 = L12_2.pair_chest
        L11_2 = L11_2[L12_2]
        L10_2.chest_type = L11_2
        L10_2 = L4_2.text_params
        L11_2 = L9_2.id
        L10_2.chest_id = L11_2
      else
        L10_2 = L9_2.type
        L11_2 = L2_1.extra_reward_type
        L11_2 = L11_2.none
        if L10_2 == L11_2 then
          L10_2 = L3_1.chest_types
          L10_2 = L10_2.by_type
          L11_2 = L9_2.tag
          L10_2 = L10_2[L11_2]
          if L10_2 then
            L4_2.accept_action = "get_mail_chest"
            L11_2 = L4_2.text_params
            L12_2 = L10_2.type
            L11_2.chest_icon = L12_2
            L11_2 = L4_2.text_params
            L12_2 = L10_2.type
            L11_2.chest_type = L12_2
            L11_2 = L4_2.text_params
            L12_2 = L9_2.amount
            L11_2.chest_amount = L12_2
          end
        else
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L4_2.rewards
          L12_2 = {}
          L13_2 = L9_2.type
          L12_2.type = L13_2
          L13_2 = L9_2.id
          L12_2.id = L13_2
          L13_2 = L9_2.amount
          L12_2.amount = L13_2
          L13_2 = L9_2.tag
          L12_2.tag = L13_2
          L13_2 = L9_2.variants
          L12_2.variants = L13_2
          L10_2(L11_2, L12_2)
        end
      end
    end
    L5_2 = A1_2.ds
    L5_2 = L5_2.inbox
    L6_2 = L5_2
    L5_2 = L5_2.add_mail
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
