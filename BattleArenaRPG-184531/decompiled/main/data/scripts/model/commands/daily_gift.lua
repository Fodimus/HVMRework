local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.daily_gift_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "daily_gift"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  A0_2.loot = L2_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = L3_1.current_gift_day
  L3_2 = A1_2
  L4_2 = A1_2.exec_time
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "daily gift is not ready"
    L4_2(L5_2)
  end
  L4_2 = L3_1.generate_rewards_at
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L5_1.extra_reward_type
    L11_2 = L11_2.pair_chest
    if L10_2 == L11_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.pair_chests
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L12_2 = L10_2
      L11_2 = L10_2.is_available_to_get_now
      L13_2 = A1_2.exec_time
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L13_2 = A0_2.throw
        L14_2 = "chest is not available: "
        L15_2 = L12_2
        L14_2 = L14_2 .. L15_2
        L13_2(L14_2)
      end
      L14_2 = L10_2
      L13_2 = L10_2.on_chest_got
      L15_2 = A1_2.exec_time
      L17_2 = L10_2
      L16_2 = L10_2.is_play_along
      L16_2, L17_2 = L16_2(L17_2)
      L13_2(L14_2, L15_2, L16_2, L17_2)
      A0_2.force_checker = "chest_select"
    else
      L10_2 = L9_2.vip_multiplier
      if L10_2 then
        L10_2 = L9_2.amount
        L11_2 = L9_2.vip_multiplier
        L10_2 = L10_2 * L11_2
        L9_2.amount = L10_2
      end
      L11_2 = A0_2
      L10_2 = A0_2.add_item
      L12_2 = A1_2
      L13_2 = L9_2
      L14_2 = {}
      L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L6_2 = A1_2.exec_time
  L5_2.last_daily_gift_time = L6_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2.daily_gift_num = L2_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.login_reward_collected
  L6_2 = L6_2 + 1
  L5_2.login_reward_collected = L6_2
end

L6_1.execute_impl = L7_1
return L6_1
