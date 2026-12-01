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
  L4_2 = "open_guild_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_chest
  L2_2 = L2_2.chest_stage
  if L2_2 == 0 then
    L3_2 = A0_2.throw
    L4_2 = "wrong chest_stage"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.guild_chest
  L3_2 = L3_2.action_state
  L4_2 = L3_1.guild_chest_action_state
  L4_2 = L4_2.complete
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "invalid state"
    L3_2(L4_2)
  end
  L3_2 = L2_1.guild_chest_stages
  L3_2 = L3_2.by_stage
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong stage_def"
    L4_2(L5_2)
  end
  L4_2 = L3_2.chest_type_name
  L5_2 = A1_2.ds
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_chest
  L5_2 = L5_2.chest_level
  L6_2 = {}
  L6_2.type = L4_2
  L6_2.level = L5_2
  L6_2.mechanics = "guild"
  L7_2 = {}
  L7_2.type = L4_2
  L7_2.level = L5_2
  A0_2.chest = L7_2
  L7_2 = L4_1.generate
  L8_2 = A1_2
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = nil
    L14_2 = L12_2.type
    L15_2 = L3_1.reward_type
    L15_2 = L15_2.item
    if L14_2 == L15_2 then
      L14_2 = L2_1
      L15_2 = L14_2
      L14_2 = L14_2.is_artifact_item
      L16_2 = L12_2.id
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L13_2 = 0
      else
        L13_2 = L3_2.rewards_mod
      end
    else
      L13_2 = L3_2.coins_mod
    end
    L14_2 = L12_2.amount
    if not L14_2 then
      L14_2 = 1
    end
    L15_2 = math
    L15_2 = L15_2.ceil
    L16_2 = L14_2 * L13_2
    L15_2 = L15_2(L16_2)
    L15_2 = L14_2 + L15_2
    L12_2.amount = L15_2
    L16_2 = A0_2
    L15_2 = A0_2.add_item
    L17_2 = A1_2
    L18_2 = L12_2
    L19_2 = {}
    L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A0_2.rewards
    L17_2 = L12_2
    L15_2(L16_2, L17_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.actions
  L8_2 = L8_2.guild_chest
  L9_2 = L3_1.guild_chest_action_state
  L9_2 = L9_2.chest_taken
  L8_2.action_state = L9_2
end

L5_1.execute_impl = L6_1
return L5_1
