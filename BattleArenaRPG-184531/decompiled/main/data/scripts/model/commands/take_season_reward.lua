local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L4_1.reward_id = "number"
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_season_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.season_rewards
  L3_2 = L2_2
  L2_2 = L2_2.get_def
  L4_2 = A0_2.args
  L4_2 = L4_2.reward_id
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "unknown season rewards"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_battle
  L3_2 = L3_2.state
  L3_2 = L3_2.progress
  L4_2 = L2_2.progress_target
  if L3_2 < L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "not enough progress to take season rewards"
    L3_2(L4_2)
  end
  L3_2 = A1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.has_battle_pass
  L5_2 = L2_2.level_name
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "cannot take reward without pass"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_rewards
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = A0_2.args
  L5_2 = L5_2.reward_id
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "reward is already taken"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_rewards
  L4_2 = A0_2.args
  L4_2 = L4_2.reward_id
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2.exec_time
  L3_2.taken_at = L4_2
  L3_2 = {}
  A0_2.rewards = L3_2
  L3_2 = {}
  A0_2.chests = L3_2
  L3_2 = {}
  A0_2.chests_rewards = L3_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_rewards
  L4_2 = L3_2
  L3_2 = L3_2.collect_reward
  L5_2 = A1_2
  L6_2 = L2_2
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = ipairs
  L4_2 = A0_2.chests_rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2.type
    L9_2 = L2_1.reward_type
    L9_2 = L9_2.avatar
    if L8_2 == L9_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.inbox
      L9_2 = L8_2
      L8_2 = L8_2.add_mail
      L10_2 = {}
      L11_2 = A1_2.user_id
      L10_2.sender_id = L11_2
      L10_2.title = "new_avatar.mail.title"
      L11_2 = L2_1.mail_type
      L11_2 = L11_2.default
      L10_2.type = L11_2
      L10_2.text = "new_avatar.mail.text"
      L11_2 = A1_2.exec_time
      L10_2.created_at = L11_2
      L11_2 = A1_2.exec_time
      L11_2 = L11_2 + 604800
      L10_2.remove_at = L11_2
      L10_2.accept_action = "view_settings"
      L11_2 = {}
      L12_2 = L7_2.tag
      L11_2.avatar_icon = L12_2
      L11_2.button = "GO_TO"
      L10_2.text_params = L11_2
      L8_2(L9_2, L10_2)
    end
  end
end

L3_1.execute_impl = L4_1
return L3_1
