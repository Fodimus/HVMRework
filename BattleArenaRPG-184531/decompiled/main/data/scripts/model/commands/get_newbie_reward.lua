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
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "get_newbie_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.newbie_offer
  L3_2 = L2_2.variant_id
  if L3_2 then
    L3_2 = L2_2.variant_id
    if L3_2 ~= 0 then
      goto lbl_13
    end
  end
  L3_2 = A0_2.throw
  L4_2 = "did not purchase"
  L3_2(L4_2)
  ::lbl_13::
  L4_2 = L2_2
  L3_2 = L2_2.daily_reward_available
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "this day reward taken"
    L3_2(L4_2)
  end
  L3_2 = L2_2.reward_taken
  L4_2 = L2_1.newbie_offer
  L4_2 = L4_2.by_id
  L5_2 = L2_2.variant_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.rewards
  L4_2 = L4_2.by_day_sorted
  L4_2 = #L4_2
  if L3_2 >= L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "all rewards taken"
    L3_2(L4_2)
  end
  L3_2 = L2_1.newbie_offer
  L3_2 = L3_2.by_id
  L4_2 = L2_2.variant_id
  L3_2 = L3_2[L4_2]
  L4_2 = L2_2.reward_taken
  L4_2 = L4_2 + 1
  L5_2 = L3_2.rewards
  L5_2 = L5_2.by_day
  L5_2 = L5_2[L4_2]
  L6_2 = {}
  L7_2 = {}
  A0_2.rewards = L7_2
  L7_2 = L5_2.type
  L8_2 = L3_1.newbie_offer_reward
  L8_2 = L8_2.chest
  if L7_2 == L8_2 then
    L7_2 = A1_2.ds
    L7_2 = L7_2.user
    L7_2 = L7_2.pvp_arena
    L8_2 = L7_2
    L7_2 = L7_2.get_current_league
    L9_2 = A1_2.exec_time
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = 1
    L9_2 = L2_1.pvp_arena_leagues
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L7_2]
    if L9_2 then
      L10_2 = L9_2.chest_level
      L8_2 = L10_2 or L8_2
      if not L10_2 then
      end
    end
    L10_2 = {}
    L11_2 = L5_2.subtype
    L10_2.type = L11_2
    L10_2.level = L8_2
    A0_2.chest = L10_2
    L10_2 = {}
    L11_2 = L5_2.subtype
    L10_2.type = L11_2
    L10_2.level = L8_2
    L10_2.mechanics = "newbie"
    L11_2 = L4_1.generate
    L12_2 = A1_2
    L13_2 = L10_2
    L14_2 = A0_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L6_2 = L11_2
  else
    L7_2 = L5_2.type
    L8_2 = L3_1.newbie_offer_reward
    L8_2 = L8_2.resource
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L6_2
      L9_2 = {}
      L10_2 = L3_1.reward_type
      L11_2 = L5_2.subtype
      L10_2 = L10_2[L11_2]
      L9_2.type = L10_2
      L10_2 = L5_2.count
      L9_2.amount = L10_2
      L7_2(L8_2, L9_2)
    else
      L7_2 = L5_2.type
      L8_2 = L3_1.newbie_offer_reward
      L8_2 = L8_2.action_quantum
      if L7_2 == L8_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L6_2
        L9_2 = {}
        L10_2 = L3_1.reward_type
        L10_2 = L10_2.item
        L9_2.type = L10_2
        L10_2 = L2_1.units
        L10_2 = L10_2.by_id
        L11_2 = L2_2.unit_id
        L10_2 = L10_2[L11_2]
        L10_2 = L10_2.soul_stone_id
        L9_2.id = L10_2
        L10_2 = L5_2.count
        L9_2.amount = L10_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.rewards
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L2_2.reward_taken = L4_2
  L7_2 = A1_2.exec_time
  L2_2.last_reward_taken_at = L7_2
end

L5_1.execute_impl = L6_1
return L5_1
