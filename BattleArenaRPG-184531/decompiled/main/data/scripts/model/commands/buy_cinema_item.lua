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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L5_1.item_id = "number"
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "buy_cinema_item"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.cinema
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "action not active"
    L4_2(L5_2)
  end
  L4_2 = L3_2.def
  L4_2 = L4_2.config
  L5_2 = A0_2.args
  L5_2 = L5_2.item_id
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "item not exist"
    L5_2(L6_2)
  end
  L5_2 = {}
  A0_2.rewards = L5_2
  L5_2 = L4_2.price
  L7_2 = L2_2
  L6_2 = L2_2.get_tickets
  L6_2 = L6_2(L7_2)
  if L5_2 > L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "need more tickets"
    L7_2(L8_2)
  end
  L7_2 = L4_2.level
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.team
  L8_2 = L8_2.level
  if L7_2 > L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "team_level is lower"
    L9_2(L10_2)
  end
  L10_2 = L2_2
  L9_2 = L2_2.add_tickets
  L11_2 = -L5_2
  L12_2 = A1_2.exec_time
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L4_2.type
  L10_2 = L3_1.extra_reward_type
  L10_2 = L10_2.pair_chest
  if L9_2 == L10_2 then
    L9_2 = A1_2.ds
    L9_2 = L9_2.pair_chests
    L10_2 = L4_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.is_available_to_get_now
    L12_2 = A1_2.exec_time
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L12_2 = A0_2.throw
      L13_2 = "chest is not available: "
      L14_2 = L11_2
      L13_2 = L13_2 .. L14_2
      L12_2(L13_2)
    end
    L13_2 = L9_2
    L12_2 = L9_2.on_chest_got
    L14_2 = A1_2.exec_time
    L16_2 = L9_2
    L15_2 = L9_2.is_play_along
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    A0_2.force_checker = "chest_select"
  else
    L9_2 = L4_2.type
    L10_2 = L3_1.extra_reward_type
    L10_2 = L10_2.skillpoints
    if L9_2 == L10_2 then
      L9_2 = A1_2.ds
      L9_2 = L9_2.user
      L10_2 = L9_2
      L9_2 = L9_2.add_skillpoints
      L11_2 = L4_2.amount
      L12_2 = A1_2.exec_time
      L9_2(L10_2, L11_2, L12_2)
    else
      L9_2 = L4_2.type
      L10_2 = L3_1.extra_reward_type
      L10_2 = L10_2.perk
      if L9_2 == L10_2 then
        L9_2 = L4_2.tag
        if L9_2 == "spaceport_attempts" then
          L9_2 = A1_2.ds
          L9_2 = L9_2.user
          L9_2 = L9_2.spaceport
          L11_2 = L9_2
          L10_2 = L9_2.add_bonus_resets
          L12_2 = L4_2.amount
          L10_2(L11_2, L12_2)
      end
      else
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A0_2.rewards
        L11_2 = {}
        L12_2 = L4_2.type
        L11_2.type = L12_2
        L12_2 = L4_2.id
        L11_2.id = L12_2
        L12_2 = L4_2.amount
        L11_2.amount = L12_2
        L12_2 = L4_2.tag
        L11_2.tag = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L9_2 = {}
  A0_2.dnt_show_spent = L9_2
  L9_2 = A0_2.dnt_show_spent
  L9_2.cinema_tickets = true
  L9_2 = ipairs
  L10_2 = A0_2.rewards
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.add_item
    L16_2 = A1_2
    L17_2 = L13_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
