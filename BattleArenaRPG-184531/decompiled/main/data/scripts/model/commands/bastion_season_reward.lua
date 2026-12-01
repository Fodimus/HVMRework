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
L5_1.place = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.season_id = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.league = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "bastion_season_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.args
  L2_2 = L2_2.league
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = L3_1.bastion_seasons
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.season_id
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "not found season"
    L4_2(L5_2)
    return
  end
  L4_2 = L3_2.top_rewards
  L4_2 = L4_2.leagues
  L4_2 = L4_2.by_league
  L4_2 = L4_2[L2_2]
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "not found league in season"
    L5_2(L6_2)
    return
  end
  L5_2 = next
  L6_2 = L4_2.places
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L4_2.places
    L6_2 = A0_2.args
    L6_2 = L6_2.place
    L5_2 = L5_2[L6_2]
    L6_2 = nil
    if not L5_2 then
      L7_2 = log
      L7_2 = L7_2.error
      L8_2 = "not found place"
      L7_2(L8_2)
      return
    end
    if L5_2 then
      L7_2 = {}
      L8_2 = L2_1.mail_type
      L8_2 = L8_2.default
      L7_2.type = L8_2
      L7_2.title = "bastion.season.mail.title"
      L7_2.text = "bastion.season.mail.reward_text"
      L7_2.accept_action = "get_mail_reward"
      L8_2 = A1_2.exec_time
      L7_2.created_at = L8_2
      L8_2 = A1_2.exec_time
      L9_2 = L3_1.bastion_settings
      L9_2 = L9_2.season_rewards_letter_time
      L8_2 = L8_2 + L9_2
      L7_2.remove_at = L8_2
      L8_2 = {}
      L9_2 = A0_2.args
      L9_2 = L9_2.place
      L8_2.place = L9_2
      L9_2 = A0_2.args
      L9_2 = L9_2.season_id
      L8_2.season_id = L9_2
      L8_2.button = "take"
      L8_2.mechanics = "bastion_season"
      L8_2.is_action = "bastion"
      L9_2 = L3_2.reskin
      L8_2.icon_reskin = L9_2
      L7_2.text_params = L8_2
      L6_2 = L7_2
      L7_2 = {}
      L6_2.rewards = L7_2
      L7_2 = A1_2.ds
      L7_2 = L7_2.bastion
      L8_2 = L7_2
      L7_2 = L7_2.get_relic
      L9_2 = A1_2
      L10_2 = L3_2
      L11_2 = L2_2
      L12_2 = A0_2.args
      L12_2 = L12_2.place
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      if L7_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L6_2.rewards
        L10_2 = {}
        L11_2 = L2_1.reward_type
        L11_2 = L11_2.relic
        L10_2.type = L11_2
        L11_2 = L7_2.id
        L10_2.id = L11_2
        L11_2 = L7_2.tag
        L10_2.tag = L11_2
        L11_2 = L7_2.amount
        L10_2.amount = L11_2
        L8_2(L9_2, L10_2)
      end
      L8_2 = ipairs
      L9_2 = L5_2.rewards
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L6_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    else
      L7_2 = {}
      L8_2 = L2_1.mail_type
      L8_2 = L8_2.default
      L7_2.type = L8_2
      L7_2.title = "bastion.season.mail_loose.title"
      L7_2.text = "bastion.season.mail.text"
      L8_2 = A1_2.exec_time
      L7_2.created_at = L8_2
      L8_2 = A1_2.exec_time
      L9_2 = L3_1.bastion_settings
      L9_2 = L9_2.season_rewards_letter_time
      L8_2 = L8_2 + L9_2
      L7_2.remove_at = L8_2
      L8_2 = {}
      L9_2 = A0_2.args
      L9_2 = L9_2.place
      L8_2.place = L9_2
      L8_2.is_action = "bastion"
      L9_2 = A0_2.args
      L9_2 = L9_2.season_id
      L8_2.season_id = L9_2
      L7_2.text_params = L8_2
      L6_2 = L7_2
    end
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  else
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[send_bastion_season_reward]"
    L7_2 = "old season, have no rewards"
    L8_2 = A0_2.args
    L8_2 = L8_2.season_id
    L5_2(L6_2, L7_2, L8_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
