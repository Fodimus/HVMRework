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
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "season_buy_progress"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ds
  L1_2 = L1_2.season_battle
  L1_2 = L1_2.state
  L1_2 = L1_2.progress
  L2_2 = A0_2.model
  L2_2 = L2_2.season_rewards
  L3_2 = L2_2
  L2_2 = L2_2.get_sort_defs_list
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.progress_target
    if L1_2 < L8_2 then
      L8_2 = L7_2.can_buy_progress
      if L8_2 then
        L8_2 = L7_2.progress_target
        return L8_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.state
  L2_2 = L2_2.progress
  L3_2 = L5_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.season_battle_safe
    L6_2 = L4_2
    L5_2 = L4_2.get_progress_target
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.is_visible
    L6_2 = L6_2(L7_2)
    if L6_2 and L2_2 < L5_2 then
      L3_2 = L5_2
    else
      L6_2 = A0_2.throw
      L7_2 = "no next reward available"
      L6_2(L7_2)
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.add_progress
  L6_2 = L3_2 - L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.spend_gems
  L6_2 = A1_2.ds
  L6_2 = L6_2.season_battle
  L7_2 = L6_2
  L6_2 = L6_2.get_progress_price
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.season_battle
  L5_2 = L4_2
  L4_2 = L4_2.add_progress_purchase
  L4_2(L5_2)
end

L4_1.execute_impl = L6_1
return L4_1
