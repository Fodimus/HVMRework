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
L6_1.is_enum = "currency"
L5_1.price = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "fortune_rotation"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "fortune_action"
  L5_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "fortune_action not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.fortune
  L5_2 = L3_2
  L4_2 = L3_2.setup_seed
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.price
  L5_2 = L3_1.currency
  L5_2 = L5_2.gems
  if L4_2 == L5_2 then
    L4_2 = L2_1.fortune_settings
    L4_2 = L4_2.roll_price_gems
    L5_2 = A1_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    if L4_2 > L5_2 then
      L6_2 = A0_2.throw
      L7_2 = "need more gems"
      L6_2(L7_2)
    end
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.spend_gems
    L8_2 = L4_2
    L9_2 = A0_2
    L6_2(L7_2, L8_2, L9_2)
    A0_2.spent_gems = L4_2
  else
    L4_2 = A0_2.args
    L4_2 = L4_2.price
    L5_2 = L3_1.currency
    L5_2 = L5_2.fortune_coins
    if L4_2 == L5_2 then
      L4_2 = L2_1.fortune_settings
      L4_2 = L4_2.roll_price_coins
      L6_2 = L3_2
      L5_2 = L3_2.get_coins
      L5_2 = L5_2(L6_2)
      if L4_2 > L5_2 then
        L6_2 = A0_2.throw
        L7_2 = "need more fortune_coins"
        L6_2(L7_2)
      end
      L7_2 = L3_2
      L6_2 = L3_2.add_coins
      L8_2 = -L4_2
      L9_2 = A1_2.exec_time
      L6_2(L7_2, L8_2, L9_2)
    else
      L4_2 = A0_2.throw
      L5_2 = "unknown currency for fortune"
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.fortune_action
  L5_2 = {}
  A0_2.rewards = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.have_reward
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L3_2
    L5_2 = L3_2.take_reward
    L7_2 = A1_2
    L8_2 = A0_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2.fortune_chest
    if L5_2 then
      L5_2 = A0_2.add_stat_resources
      L6_2 = A0_2.fortune_chest
      L6_2 = #L6_2
      L5_2.fortune_chest = L6_2
      L6_2 = L4_2
      L5_2 = L4_2.get_my_league
      L5_2 = L5_2(L6_2)
      A0_2.league = L5_2
      L5_2 = L4_2.season_id
      A0_2.season_id = L5_2
    end
  end
  L6_2 = L3_2
  L5_2 = L3_2.add_attempts
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.add_progress
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.set_next_reward
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L14_2 = {}
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
