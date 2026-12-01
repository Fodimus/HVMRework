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
  L4_2 = "open_mining_island_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L4_2 = L2_2
  L3_2 = L2_2.is_chest_available
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "island chest is not available"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_chest_taken
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_level
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.islands_mine_chest
  L5_2 = L5_2.by_id
  L6_2 = L3_2 + 1
  L5_2 = L5_2[L6_2]
  if L5_2 then
    L6_2 = L5_2.level
    if not (L4_2 < L6_2) then
      goto lbl_30
    end
  end
  L6_2 = A0_2.throw
  L7_2 = "reward chest dont exist"
  L6_2(L7_2)
  ::lbl_30::
  L6_2 = L5_2.key_cost
  L7_2 = L2_2.mining_chest
  L7_2 = L7_2.keys
  if L6_2 > L7_2 then
    L6_2 = A0_2.throw
    L7_2 = "not enough keys to open the chest"
    L6_2(L7_2)
  end
  L6_2 = L2_1.islands_mine_chest
  L6_2 = L6_2.by_id
  L7_2 = L5_2.id
  L7_2 = L7_2 + 1
  L6_2 = L6_2[L7_2]
  L7_2 = not L6_2
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.pvp_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_current_league_level
  L10_2 = A1_2.exec_time
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  L10_2 = {}
  L11_2 = L5_2.chest_type_name
  L10_2.type = L11_2
  L10_2.level = L9_2
  L10_2.mechanics = "mine_production"
  L11_2 = L3_1.generate
  L12_2 = A1_2
  L13_2 = L10_2
  L14_2 = A0_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = ipairs
  L13_2 = L11_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L18_2 = A0_2
    L17_2 = A0_2.add_item
    L19_2 = A1_2
    L20_2 = L16_2
    L21_2 = {}
    L17_2(L18_2, L19_2, L20_2, L21_2)
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = A0_2.rewards
    L19_2 = L16_2
    L17_2(L18_2, L19_2)
  end
  L13_2 = L2_2
  L12_2 = L2_2.open_reward_chest
  L12_2(L13_2)
end

L4_1.execute_impl = L5_1
return L4_1
