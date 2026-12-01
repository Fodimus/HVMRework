local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L3_1.id = "number"
L2_1.arguments_def = L3_1
L2_1.need_guild_world = true

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_guild_battle_pass_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.guild_battle_pass
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "action not active"
    L2_2(L3_2)
  end
  L2_2 = A1_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_valid
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "failed: not in guild"
    L2_2(L3_2)
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.guild_battle_pass_rewards
  L3_2 = L2_2
  L2_2 = L2_2.get_def
  L4_2 = A0_2.args
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "unknown rewards"
    L3_2(L4_2)
  end
  L3_2 = L2_2.lock_for_take
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "lock for user take"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.get_current_season_id
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.guild_battle_pass
  L5_2 = L4_2
  L4_2 = L4_2.get_progress
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.guild
  L5_2 = L5_2.ds
  L5_2 = L5_2.battle_pass
  L5_2 = L5_2[L3_2]
  L6_2 = L5_2
  L5_2 = L5_2.get_progress
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.guild_battle_pass_rewards
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = A0_2.args
  L8_2 = L8_2.id
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.can_take
  L9_2 = A1_2
  L10_2 = L2_2
  L11_2 = L4_2
  L12_2 = L5_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  if not L7_2 then
    L9_2 = A0_2.throw
    L10_2 = "failed take season rewards: "
    L11_2 = L8_2
    L10_2 = L10_2 .. L11_2
    L9_2(L10_2)
  end
  L9_2 = {}
  A0_2.rewards = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.take
  L11_2 = A1_2
  L12_2 = L2_2
  L13_2 = A0_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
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

L2_1.execute_impl = L3_1
return L2_1
