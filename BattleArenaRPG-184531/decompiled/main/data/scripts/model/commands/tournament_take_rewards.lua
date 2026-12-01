local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "tournament_take_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.tournament
  L4_2 = L2_2
  L3_2 = L2_2.get_type_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "tournament not active"
    L4_2(L5_2)
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.is_completed
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "tournament not completed"
    L4_2(L5_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_place
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L3_2.final_rewards
  L6_2 = L6_2.by_place
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = ipairs
    L8_2 = L6_2.rewards
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.type
      L13_2 = L2_1.extra_reward_type
      L13_2 = L13_2.pair_chest
      if L12_2 == L13_2 then
        L12_2 = A1_2.ds
        L12_2 = L12_2.inbox
        L13_2 = L12_2
        L12_2 = L12_2.add_mail
        L14_2 = {}
        L14_2.title = "tournament.rewards.title"
        L14_2.text = "tournament.rewards.text"
        L15_2 = L2_1.mail_type
        L15_2 = L15_2.default
        L14_2.type = L15_2
        L15_2 = A1_2.exec_time
        L14_2.created_at = L15_2
        L15_2 = A1_2.exec_time
        L16_2 = L3_1.tournament_settings
        L16_2 = L16_2.rewards_letter_time
        L15_2 = L15_2 + L16_2
        L14_2.remove_at = L15_2
        L15_2 = {}
        L15_2.button = "take"
        L15_2.place = L4_2
        L15_2.chest_icon = "pairs"
        L16_2 = L2_1.extra_reward_type
        L16_2 = L16_2._tostring
        L17_2 = L2_1.extra_reward_type
        L17_2 = L17_2.pair_chest
        L16_2 = L16_2[L17_2]
        L15_2.chest_type = L16_2
        L16_2 = L11_2.id
        L15_2.chest_id = L16_2
        L15_2.mechanics = "tournament"
        L14_2.text_params = L15_2
        L14_2.accept_action = "get_mail_chest"
        L12_2(L13_2, L14_2)
      else
        L12_2 = {}
        L13_2 = L11_2.type
        L12_2.type = L13_2
        L13_2 = L11_2.id
        L12_2.id = L13_2
        L13_2 = L11_2.amount
        L12_2.amount = L13_2
        L13_2 = L11_2.tag
        L12_2.tag = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L5_2
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
    L7_2 = next
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = L6_2.chest_reward
      if L7_2 then
        L7_2 = A1_2.ds
        L7_2 = L7_2.inbox
        L8_2 = L7_2
        L7_2 = L7_2.add_mail
        L9_2 = {}
        L9_2.title = "tournament.rewards.title"
        L9_2.text = "tournament.rewards.text"
        L10_2 = L2_1.mail_type
        L10_2 = L10_2.default
        L9_2.type = L10_2
        L10_2 = A1_2.exec_time
        L9_2.created_at = L10_2
        L10_2 = A1_2.exec_time
        L11_2 = L3_1.tournament_settings
        L11_2 = L11_2.rewards_letter_time
        L10_2 = L10_2 + L11_2
        L9_2.remove_at = L10_2
        L10_2 = {}
        L10_2.button = "take"
        L10_2.place = L4_2
        L11_2 = L6_2.chest_reward
        L11_2 = L11_2.type
        L10_2.chest_icon = L11_2
        L11_2 = L6_2.chest_reward
        L11_2 = L11_2.type
        L10_2.chest_type = L11_2
        L11_2 = L6_2.reward_chest_amount
        L10_2.chest_amount = L11_2
        L10_2.mechanics = "tournament"
        L9_2.text_params = L10_2
        L9_2.rewards = L5_2
        L9_2.accept_action = "get_mail_chest"
        L7_2(L8_2, L9_2)
      else
        L7_2 = A1_2.ds
        L7_2 = L7_2.inbox
        L8_2 = L7_2
        L7_2 = L7_2.add_mail
        L9_2 = {}
        L9_2.title = "tournament.rewards.title"
        L9_2.text = "tournament.rewards.text"
        L10_2 = L2_1.mail_type
        L10_2 = L10_2.default_reward
        L9_2.type = L10_2
        L10_2 = A1_2.exec_time
        L9_2.created_at = L10_2
        L10_2 = A1_2.exec_time
        L11_2 = L3_1.tournament_settings
        L11_2 = L11_2.rewards_letter_time
        L10_2 = L10_2 + L11_2
        L9_2.remove_at = L10_2
        L10_2 = {}
        L10_2.button = "take"
        L10_2.place = L4_2
        L10_2.mechanics = "tournament"
        L9_2.text_params = L10_2
        L9_2.rewards = L5_2
        L9_2.accept_action = "get_mail_reward"
        L7_2(L8_2, L9_2)
      end
    end
    L7_2 = L6_2.bonus_chest_probe
    if L7_2 then
      L7_2 = L6_2.bonus_chest_probe
      if L7_2 ~= 0 then
        L7_2 = A1_2.rand
        L8_2 = L7_2
        L7_2 = L7_2.random
        L9_2 = 0
        L10_2 = 100
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L8_2 = L6_2.bonus_chest_probe
        if L7_2 < L8_2 then
          L7_2 = {}
          L7_2.title = "tournament.bonus.title"
          L8_2 = L2_1.mail_type
          L8_2 = L8_2.default
          L7_2.type = L8_2
          L7_2.text = "tournament.bonus.text"
          L8_2 = A1_2.exec_time
          L7_2.created_at = L8_2
          L8_2 = A1_2.exec_time
          L9_2 = L3_1.tournament_settings
          L9_2 = L9_2.bonus_letter_time
          L8_2 = L8_2 + L9_2
          L7_2.remove_at = L8_2
          L7_2.accept_action = "get_mail_chest"
          L8_2 = {}
          L8_2.button = "take"
          L8_2.place = L4_2
          L9_2 = L3_1.tournament_settings
          L9_2 = L9_2.bonus_chest
          L8_2.chest_icon = L9_2
          L9_2 = L3_1.tournament_settings
          L9_2 = L9_2.bonus_chest
          L8_2.chest_type = L9_2
          L9_2 = L3_2.bonus_chest_amount
          L8_2.chest_amount = L9_2
          L8_2.mechanics = "tournament"
          L7_2.text_params = L8_2
          L8_2 = {}
          L7_2.rewards = L8_2
          L8_2 = A1_2.ds
          L8_2 = L8_2.inbox
          L9_2 = L8_2
          L8_2 = L8_2.add_mail
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  else
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = {}
    L9_2.title = "tournament.result.caption"
    L9_2.text = "tournament.result.text"
    L10_2 = L2_1.mail_type
    L10_2 = L10_2.default
    L9_2.type = L10_2
    L10_2 = A1_2.exec_time
    L9_2.created_at = L10_2
    L10_2 = A1_2.exec_time
    L11_2 = L3_1.tournament_settings
    L11_2 = L11_2.rewards_letter_time
    L10_2 = L10_2 + L11_2
    L9_2.remove_at = L10_2
    L10_2 = {}
    L10_2.place = L4_2
    L10_2.mechanics = "tournament"
    L9_2.text_params = L10_2
    L9_2.rewards = L5_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.tournament
  L8_2 = L7_2
  L7_2 = L7_2.clear_tournament
  L7_2(L8_2)
end

L4_1.execute_impl = L5_1
return L4_1
