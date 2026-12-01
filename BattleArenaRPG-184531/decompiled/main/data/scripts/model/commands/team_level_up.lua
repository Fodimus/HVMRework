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
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "team_level_up"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.team_level_up
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.extra_reward_type
    L9_2 = L9_2.pair_chest
    if L8_2 == L9_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.pair_chests
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L10_2 = L8_2
      L9_2 = L8_2.is_available_to_get_now
      L11_2 = A1_2.exec_time
      L9_2, L10_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L11_2 = A0_2.throw
        L12_2 = "chest is not available: "
        L13_2 = L10_2
        L12_2 = L12_2 .. L13_2
        L11_2(L12_2)
      end
      L12_2 = L8_2
      L11_2 = L8_2.on_chest_got
      L13_2 = A1_2.exec_time
      L15_2 = L8_2
      L14_2 = L8_2.is_play_along
      L14_2, L15_2 = L14_2(L15_2)
      L11_2(L12_2, L13_2, L14_2, L15_2)
      A0_2.force_checker = "chest_select"
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.rewards
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.add_item
      L10_2 = A1_2
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.video_ad
  L3_2 = L3_2.level_up
  L4_2 = L3_2.count
  if 0 < L4_2 then
    L4_2 = L2_1.team_levels
    L4_2 = L4_2.by_level
    L5_2 = A1_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.video_energy
      if L5_2 then
        L5_2 = L4_2.video_energy
        if 0 < L5_2 then
          L5_2 = A1_2.ds
          L5_2 = L5_2.user
          L6_2 = L5_2
          L5_2 = L5_2.add_energy
          L7_2 = L4_2.video_energy
          L8_2 = A1_2.exec_time
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    end
  end
  L3_2.count = 0
  L4_2 = A1_2.ds
  L4_2 = L4_2.waterfall_offer
  L5_2 = L4_2
  L4_2 = L4_2.try_start
  L6_2 = "level"
  L7_2 = A1_2
  L8_2 = A0_2
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.team
  L9_2 = L9_2.level
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  if 30 <= L4_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.reset_guild_recruitment
    L4_2(L5_2)
  end
end

L4_1.execute_level_up = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.need_level_up
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "not enought exp"
    L2_2(L3_2)
  end
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = L4_1.execute_level_up
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.execute_impl = L5_1
return L4_1
