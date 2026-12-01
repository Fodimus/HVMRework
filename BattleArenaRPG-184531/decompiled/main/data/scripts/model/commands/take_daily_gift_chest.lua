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
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_daily_gift_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.daily_gift_progress
  L3_2 = L2_1.settings
  L3_2 = L3_2.daily_gift_progress
  if L2_2 < L3_2 then
    L2_2 = A0_2.throw
    L3_2 = "daily_gift_progress reward not ready"
    L2_2(L3_2)
    return
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.daily_gift_is_taken
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "daily_gift_progress reward is taken"
    L2_2(L3_2)
    return
  end
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_dayly_gift_bonus
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.settings
  L3_2 = L3_2.daily_gift_bonus
  L3_2 = L3_2[L2_2]
  A0_2.bonus_counter = L3_2
  L4_2 = L2_1.settings
  L4_2 = L4_2.daily_gift_chest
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
  L8_2 = 1
  L9_2 = L3_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L3_1.generate
    L13_2 = A1_2
    L14_2 = {}
    L14_2.type = L4_2
    L14_2.level = L6_2
    L14_2.mechanics = "daily_gift"
    L15_2 = A0_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L12_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L19_2 = A0_2
      L18_2 = A0_2.add_item
      L20_2 = A1_2
      L21_2 = L17_2
      L22_2 = {}
      L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A0_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.update_dayly_gift_bonus
  L8_2(L9_2)
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.stats
  L8_2.daily_gift_progress = 0
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.stats
  L9_2 = A1_2.exec_time
  L8_2.last_gift_taken = L9_2
end

L4_1.execute_impl = L5_1
return L4_1
