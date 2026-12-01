local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "festive_set_hack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.season = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.level = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.args
  L2_2 = L2_2.season
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.festive_event
  L5_2 = L3_2
  L4_2 = L3_2.hack_rewarded
  L4_2 = L4_2(L5_2)
  if L4_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.set_hack_rewarded
  L4_2(L5_2)
  L4_2 = L2_1.festive_event_settings
  L4_2 = L4_2.hack_season_id
  if L2_2 ~= L4_2 then
    return
  end
  L4_2 = L2_1.festive_event
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = L2_1.festive_event_progress
  L5_2 = L5_2.by_level
  L6_2 = A0_2.args
  L6_2 = L6_2.level
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2.rewards
  L8_2 = L8_2.by_num_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = {}
    L15_2 = L11_2.type
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L15_2 = L11_2.variants
    L14_2.variants = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L6_2[1]
  if not L7_2 then
    return
  end
  L7_2 = {}
  L8_2 = L3_1.mail_type
  L8_2 = L8_2.default
  L7_2.type = L8_2
  L8_2 = "action.festive_event_"
  L9_2 = L4_2.reskin
  L10_2 = ".title"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.title = L8_2
  L8_2 = "action.festive_event."
  L9_2 = L4_2.reskin
  L10_2 = ".send_rewards.text"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.text = L8_2
  L7_2.accept_action = "get_mail_reward"
  L8_2 = A1_2.exec_time
  L7_2.created_at = L8_2
  L8_2 = A1_2.exec_time
  L9_2 = L2_1.settings
  L9_2 = L9_2.campaign_bp_letter_time
  L8_2 = L8_2 + L9_2
  L7_2.remove_at = L8_2
  L7_2.rewards = L6_2
  L8_2 = {}
  L8_2.is_action = "festive_event"
  L8_2.season_id = L2_2
  L7_2.text_params = L8_2
  L8_2 = A1_2.ds
  L8_2 = L8_2.inbox
  L9_2 = L8_2
  L8_2 = L8_2.add_mail
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L4_1.execute_impl = L5_1
return L4_1
