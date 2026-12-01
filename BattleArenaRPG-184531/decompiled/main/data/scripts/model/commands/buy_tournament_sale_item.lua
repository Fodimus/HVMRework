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
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L6_1.slot_id = "number"
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "buy_tournament_sale_item"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.tournament
  L3_2 = A1_2.ds
  L3_2 = L3_2.tournament_sale
  L5_2 = L2_2
  L4_2 = L2_2.has_pass
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "sale not active"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_sale_items
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = next
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "sale not exist"
    L5_2(L6_2)
  end
  L5_2 = A0_2.args
  L5_2 = L5_2.slot_id
  L5_2 = L4_2[L5_2]
  L6_2 = next
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "item not exist"
    L6_2(L7_2)
  end
  L7_2 = L3_2
  L6_2 = L3_2.get_sale_purchases
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.slot_id
  L7_2 = L6_2[L7_2]
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = L5_2.max
  if L7_2 >= L8_2 then
    L8_2 = A0_2.throw
    L9_2 = "item max bought"
    L8_2(L9_2)
  end
  L9_2 = L3_2
  L8_2 = L3_2.get_item_price
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.tournament_coins
  if L8_2 > L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "need more coins"
    L10_2(L11_2)
  end
  L10_2 = {}
  A0_2.rewards = L10_2
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L11_2 = L10_2
  L10_2 = L10_2.spend_tournament_coins
  L12_2 = L8_2
  L13_2 = A0_2
  L10_2(L11_2, L12_2, L13_2)
  A0_2.spend_tournament_coins = L8_2
  L11_2 = L3_2
  L10_2 = L3_2.add_sale_purchases
  L12_2 = A0_2.args
  L12_2 = L12_2.slot_id
  L10_2(L11_2, L12_2)
  L10_2 = L5_2.type
  L11_2 = L3_1.extra_reward_type
  L11_2 = L11_2.none
  if L10_2 == L11_2 then
    L10_2 = L5_2.chest_type
    if L10_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.pvp_arena
      L11_2 = L10_2
      L10_2 = L10_2.get_current_league
      L12_2 = A1_2.exec_time
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = 1
      L12_2 = L2_1.pvp_arena_leagues
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L10_2]
      if L12_2 then
        L13_2 = L12_2.chest_level
        L11_2 = L13_2 or L11_2
        if not L13_2 then
        end
      end
      L13_2 = {}
      L14_2 = L5_2.chest
      L13_2.type = L14_2
      L13_2.level = L11_2
      A0_2.chest = L13_2
      L13_2 = {}
      L14_2 = L5_2.chest
      L13_2.type = L14_2
      L13_2.level = L11_2
      L13_2.mechanics = "tournament_sale"
      L14_2 = L4_1.generate
      L15_2 = A1_2
      L16_2 = L13_2
      L17_2 = A0_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = ipairs
      L16_2 = L14_2
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = A0_2.rewards
        L22_2 = L19_2
        L20_2(L21_2, L22_2)
      end
  end
  else
    L10_2 = L5_2.type
    L11_2 = L3_1.extra_reward_type
    L11_2 = L11_2.skillpoints
    if L10_2 == L11_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L11_2 = L10_2
      L10_2 = L10_2.add_skillpoints
      L12_2 = L5_2.amount
      L13_2 = A1_2.exec_time
      L10_2(L11_2, L12_2, L13_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.rewards
      L12_2 = {}
      L13_2 = L5_2.type
      L12_2.type = L13_2
      L13_2 = L5_2.id
      L12_2.id = L13_2
      L13_2 = L5_2.amount
      L12_2.amount = L13_2
      L13_2 = L5_2.tag
      L12_2.tag = L13_2
      L10_2(L11_2, L12_2)
    end
  end
  L10_2 = ipairs
  L11_2 = A0_2.rewards
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A0_2
    L15_2 = A0_2.add_item
    L17_2 = A1_2
    L18_2 = L14_2
    L15_2(L16_2, L17_2, L18_2)
  end
end

L5_1.execute_impl = L6_1
return L5_1
