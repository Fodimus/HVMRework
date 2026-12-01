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
L5_1.league = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.place = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titans_pve_season_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_pve
  L4_2 = L2_2
  L3_2 = L2_2.get_season_rewards
  L5_2 = A0_2.args
  L5_2 = L5_2.season_id
  L6_2 = A0_2.args
  L6_2 = L6_2.place
  L7_2 = A0_2.args
  L7_2 = L7_2.league
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = L2_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L5_2 = {}
    L5_2.button = "take"
    L5_2.is_action = "titans_pve"
    L6_2 = A0_2.args
    L6_2 = L6_2.season_id
    L5_2.season_id = L6_2
    L5_2.mechanics = "titans_pve_season"
    L6_2 = A0_2.args
    L6_2 = L6_2.place
    L5_2.mechanics_k1 = L6_2
    L6_2 = A0_2.args
    L6_2 = L6_2.league
    L5_2.mechanics_k4 = L6_2
    L4_2.text_params = L5_2
    L4_2.title = "titans_pve.season_reward_mail_title"
    L4_2.text = "titans_pve.season_reward_mail_text"
    L4_2.accept_action = "get_mail_reward"
    L5_2 = A1_2.exec_time
    L6_2 = L3_1.titans_settings
    L6_2 = L6_2.season_rewards_letter_time
    L5_2 = L5_2 + L6_2
    L4_2.remove_at = L5_2
    L5_2 = {}
    L4_2.rewards = L5_2
    L5_2 = L3_1.titans_seasons
    L5_2 = L5_2.by_id
    L6_2 = A0_2.args
    L6_2 = L6_2.season_id
    L5_2 = L5_2[L6_2]
    L6_2 = A1_2.ds
    L6_2 = L6_2.titans_pve
    L7_2 = L6_2
    L6_2 = L6_2.get_relic
    L8_2 = A1_2
    L9_2 = L5_2
    L10_2 = A0_2.args
    L10_2 = L10_2.league
    L11_2 = A0_2.args
    L11_2 = L11_2.place
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    if L6_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L4_2.rewards
      L9_2 = {}
      L10_2 = L2_1.reward_type
      L10_2 = L10_2.relic
      L9_2.type = L10_2
      L10_2 = L6_2.id
      L9_2.id = L10_2
      L10_2 = L6_2.tag
      L9_2.tag = L10_2
      L10_2 = L6_2.amount
      L9_2.amount = L10_2
      L7_2(L8_2, L9_2)
    end
    L7_2 = ipairs
    L8_2 = L3_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2.rewards
      L14_2 = {}
      L15_2 = L11_2.type
      L14_2.type = L15_2
      L15_2 = L11_2.id
      L14_2.id = L15_2
      L15_2 = L11_2.amount
      L14_2.amount = L15_2
      L15_2 = L11_2.tag
      L14_2.tag = L15_2
      L15_2 = L11_2.variants
      L14_2.variants = L15_2
      L12_2(L13_2, L14_2)
    end
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = L4_2
    L7_2(L8_2, L9_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
