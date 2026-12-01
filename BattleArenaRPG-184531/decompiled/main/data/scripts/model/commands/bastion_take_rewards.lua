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
  L4_2 = "bastion_take_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.bastion
  L4_2 = L2_2
  L3_2 = L2_2.get_type_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "bastion not active"
    L4_2(L5_2)
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.is_completed
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "bastion not completed"
    L4_2(L5_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_place
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L3_2.final_rewards
  L6_2 = L6_2.by_place
  L6_2 = L6_2[L4_2]
  L7_2 = L3_2.multiplicator
  if not L7_2 then
    L7_2 = 1
  end
  if L6_2 then
    L9_2 = L2_2
    L8_2 = L2_2.get_pass
    L10_2 = A1_2.exec_time
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L2_2
    L9_2 = L2_2.has_champion_pass
    L11_2 = A1_2.exec_time
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = ipairs
    L11_2 = L6_2.rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.amount
      L16_2 = L14_2.type
      L17_2 = L2_1.reward_type
      L17_2 = L17_2.essence
      if L16_2 == L17_2 then
        if L9_2 then
          L16_2 = math
          L16_2 = L16_2.ceil
          L17_2 = L3_1.bastion_settings
          L17_2 = L17_2.champion_pass_bonus
          L17_2 = L15_2 * L17_2
          L17_2 = L17_2 / 100
          L16_2 = L16_2(L17_2)
          L15_2 = L15_2 + L16_2
        elseif L8_2 then
          L16_2 = L3_1.bastion_settings
          L16_2 = L16_2.advanced_pass_donate_id
          if L8_2 == L16_2 then
            L16_2 = L3_1.bastion_settings
            L16_2 = L16_2.advanced_pass_bonus
            if L16_2 then
              goto lbl_69
            end
          end
          L16_2 = L3_1.bastion_settings
          L16_2 = L16_2.common_pass_bonus
          ::lbl_69::
          L17_2 = math
          L17_2 = L17_2.ceil
          L18_2 = L15_2 * L16_2
          L18_2 = L18_2 / 100
          L17_2 = L17_2(L18_2)
          L15_2 = L15_2 + L17_2
        end
      end
      L16_2 = {}
      L17_2 = L14_2.type
      L16_2.type = L17_2
      L17_2 = L14_2.id
      L16_2.id = L17_2
      L17_2 = L15_2 * L7_2
      L16_2.amount = L17_2
      L17_2 = L14_2.tag
      L16_2.tag = L17_2
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L5_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
    L10_2 = next
    L11_2 = L5_2
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.inbox
      L11_2 = L10_2
      L10_2 = L10_2.add_mail
      L12_2 = {}
      L12_2.title = "bastion.rewards.title"
      L12_2.text = "bastion.rewards.text"
      L13_2 = L2_1.mail_type
      L13_2 = L13_2.default_reward
      L12_2.type = L13_2
      L13_2 = A1_2.exec_time
      L12_2.created_at = L13_2
      L13_2 = A1_2.exec_time
      L14_2 = L3_1.bastion_settings
      L14_2 = L14_2.rewards_letter_time
      L13_2 = L13_2 + L14_2
      L12_2.remove_at = L13_2
      L13_2 = {}
      L13_2.button = "take"
      L13_2.place = L4_2
      L13_2.mechanics = "bastion"
      L13_2.is_action = "bastion"
      L15_2 = L2_2
      L14_2 = L2_2.get_season_id
      L14_2 = L14_2(L15_2)
      L13_2.season_id = L14_2
      L12_2.text_params = L13_2
      L12_2.rewards = L5_2
      L12_2.accept_action = "get_mail_reward"
      L10_2(L11_2, L12_2)
    end
  else
    L8_2 = A1_2.ds
    L8_2 = L8_2.inbox
    L9_2 = L8_2
    L8_2 = L8_2.add_mail
    L10_2 = {}
    L10_2.title = "bastion.result.caption"
    L10_2.text = "bastion.result.text"
    L11_2 = L2_1.mail_type
    L11_2 = L11_2.default
    L10_2.type = L11_2
    L11_2 = A1_2.exec_time
    L10_2.created_at = L11_2
    L11_2 = A1_2.exec_time
    L12_2 = L3_1.bastion_settings
    L12_2 = L12_2.rewards_letter_time
    L11_2 = L11_2 + L12_2
    L10_2.remove_at = L11_2
    L11_2 = {}
    L11_2.place = L4_2
    L11_2.mechanics = "bastion"
    L10_2.text_params = L11_2
    L10_2.rewards = L5_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.bastion
  L9_2 = L8_2
  L8_2 = L8_2.clear_tournament
  L8_2(L9_2)
end

L4_1.execute_impl = L5_1
return L4_1
