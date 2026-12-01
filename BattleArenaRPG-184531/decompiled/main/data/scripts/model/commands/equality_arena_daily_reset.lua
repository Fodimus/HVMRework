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
  L4_2 = "equality_arena_daily_reset"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.equality_arena
  L4_2 = L2_2
  L3_2 = L2_2.get_active_season
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2.args
    L4_2 = L4_2.season_id
    if L3_2 == L4_2 then
      L4_2 = A0_2.args
      L4_2 = L4_2.delayed_apply_at
      if not L4_2 then
        L4_2 = A1_2.exec_time
      end
      L6_2 = L2_2
      L5_2 = L2_2.on_daily_reset
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_daily_rewards
  L6_2 = A0_2.args
  L6_2 = L6_2.season_id
  L7_2 = A0_2.args
  L7_2 = L7_2.place
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = L3_1.mail_type
    L6_2 = L6_2.default
    L5_2.type = L6_2
    L6_2 = {}
    L6_2.button = "take"
    L6_2.is_action = "equality_arena"
    L7_2 = A0_2.args
    L7_2 = L7_2.season_id
    L6_2.season_id = L7_2
    L6_2.mechanics = "eq_arena_daily"
    L5_2.text_params = L6_2
    L5_2.title = "eq_arena.daily_reset.reward_mail_title"
    L5_2.text = "eq_arena.daily_reset.reward_mail_text"
    L5_2.accept_action = "get_mail_reward"
    L6_2 = A1_2.exec_time
    L7_2 = L2_1.eq_arena_settings
    L7_2 = L7_2.daily_rewards_letter_time
    L6_2 = L6_2 + L7_2
    L5_2.remove_at = L6_2
    L6_2 = {}
    L5_2.rewards = L6_2
    L6_2 = ipairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2.rewards
      L13_2 = {}
      L14_2 = L10_2.type
      L13_2.type = L14_2
      L14_2 = L10_2.id
      L13_2.id = L14_2
      L14_2 = L10_2.amount
      L13_2.amount = L14_2
      L14_2 = L10_2.tag
      L13_2.tag = L14_2
      L14_2 = L10_2.variants
      L13_2.variants = L14_2
      L11_2(L12_2, L13_2)
    end
    L6_2 = A1_2.ds
    L6_2 = L6_2.inbox
    L7_2 = L6_2
    L6_2 = L6_2.add_mail
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
