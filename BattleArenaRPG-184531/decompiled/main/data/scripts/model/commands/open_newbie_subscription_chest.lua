local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_newbie_subscription_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.newbie_subscriptions
  L4_2 = L2_2
  L3_2 = L2_2.is_chest_available
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    L5_2 = A0_2.throw
    L6_2 = L4_2
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = L2_1.pvp_arena_leagues
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L5_2]
  if L7_2 then
    L8_2 = L7_2.chest_level
    L6_2 = L8_2 or L6_2
    if not L8_2 then
    end
  end
  L8_2 = L2_1.settings
  L8_2 = L8_2.newbie_subscriptions_reward_chest
  L9_2 = {}
  A0_2.rewards = L9_2
  L9_2 = {}
  L9_2.type = L8_2
  L9_2.level = L6_2
  A0_2.chest = L9_2
  L9_2 = {}
  L9_2.type = L8_2
  L9_2.level = L6_2
  L9_2.mechanics = "newbie_subscriptions"
  L10_2 = L3_1.generate
  L11_2 = A1_2
  L12_2 = L9_2
  L13_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.add_item
    L18_2 = A1_2
    L19_2 = L15_2
    L20_2 = {}
    L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.rewards
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
  L11_2 = A1_2.ds
  L11_2 = L11_2.newbie_subscriptions
  L11_2 = L11_2.info
  L12_2 = A1_2.ds
  L12_2 = L12_2.newbie_subscriptions
  L12_2 = L12_2.info
  L12_2 = L12_2.subscr_chest_taken
  L12_2 = L12_2 + 1
  L11_2.subscr_chest_taken = L12_2
  L11_2 = A1_2.ds
  L11_2 = L11_2.newbie_subscriptions
  L12_2 = L11_2
  L11_2 = L11_2.remove_newbie_subscriptions_mail
  L11_2(L12_2)
  A0_2.force_checker = "chest_select"
end

L4_1.execute_impl = L5_1
return L4_1
