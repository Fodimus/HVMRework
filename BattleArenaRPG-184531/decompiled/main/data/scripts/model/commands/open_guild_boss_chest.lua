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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_guild_boss_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L3_2 = {}
  A0_2.rewards = L3_2
  L3_2 = L2_2.chest_stage
  if L3_2 == 0 then
    L4_2 = A0_2.throw
    L5_2 = "wrong chest_stage"
    L4_2(L5_2)
  end
  L4_2 = L2_2.action_state
  L5_2 = L3_1.guild_chest_action_state
  L5_2 = L5_2.complete
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid state"
    L4_2(L5_2)
  end
  L4_2 = L2_1.guild_boss_chest_stages
  L4_2 = L4_2.by_stage
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong stage_def"
    L5_2(L6_2)
  end
  L5_2 = L4_2.chest_type_name
  L6_2 = L2_2.chest_level
  L7_2 = {}
  L7_2.type = L5_2
  L7_2.level = L6_2
  L7_2.mechanics = "guild_boss"
  L8_2 = {}
  L8_2.type = L5_2
  L8_2.level = L6_2
  A0_2.chest = L8_2
  L8_2 = L4_1.generate
  L9_2 = A1_2
  L10_2 = L7_2
  L11_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = nil
    L15_2 = L13_2.type
    L16_2 = L3_1.reward_type
    L16_2 = L16_2.item
    if L15_2 == L16_2 then
      L15_2 = L2_1
      L16_2 = L15_2
      L15_2 = L15_2.is_artifact_item
      L17_2 = L13_2.id
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L14_2 = 0
      else
        L14_2 = L4_2.rewards_mod
      end
    else
      L14_2 = L4_2.coins_mod
    end
    L15_2 = L13_2.amount
    if not L15_2 then
      L15_2 = 1
    end
    L16_2 = math
    L16_2 = L16_2.ceil
    L17_2 = L15_2 * L14_2
    L16_2 = L16_2(L17_2)
    L16_2 = L15_2 + L16_2
    L13_2.amount = L16_2
    L17_2 = A0_2
    L16_2 = A0_2.add_item
    L18_2 = A1_2
    L19_2 = L13_2
    L20_2 = {}
    L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.rewards
    L18_2 = L13_2
    L16_2(L17_2, L18_2)
  end
  L9_2 = L3_1.guild_chest_action_state
  L9_2 = L9_2.chest_taken
  L2_2.action_state = L9_2
end

L5_1.execute_impl = L6_1
return L5_1
