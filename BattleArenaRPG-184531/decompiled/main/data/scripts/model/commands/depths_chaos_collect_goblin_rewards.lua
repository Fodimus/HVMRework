local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.drop_with_arena"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.point_id = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_collect_goblin_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_map
  L4_2 = A0_2.args
  L4_2 = L4_2.point_id
  L4_2 = L3_2[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.dump
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.goblin
  if not L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "no goblin in battle"
    L6_2(L7_2)
  end
  L6_2 = L5_2.goblin_state
  if L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "goblin in completed"
    L6_2(L7_2)
  end
  L6_2 = {}
  A0_2.rewards = L6_2
  L6_2 = nil
  L7_2 = nil
  L8_2 = 0
  L9_2 = ipairs
  L10_2 = L2_1.depths_chaos_goblin_rewards
  L10_2 = L10_2.by_type_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.pass_level
    L15_2 = L5_2.goblin
    if L14_2 == L15_2 then
      L6_2 = L13_2.variants
      L14_2 = L2_1.depths_chaos_settings
      L14_2 = L14_2.goblin_general_rewards
      L15_2 = L13_2.type
      L14_2 = L14_2[L15_2]
      L8_2 = L14_2 or L8_2
      if not L14_2 then
        L8_2 = 0
      end
    else
      L14_2 = L13_2.pass_level
      if L14_2 == "general" then
        L7_2 = L13_2.variants
      end
    end
  end
  if not L6_2 then
    L9_2 = A0_2.throw
    L10_2 = "goblin in completed"
    L9_2(L10_2)
  end
  L10_2 = L3_2
  L9_2 = L3_2.get_battle_mult
  L9_2 = L9_2(L10_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.depths_chaos
  L11_2 = L10_2
  L10_2 = L10_2.get_coins_modifier
  L12_2 = A1_2.exec_time
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2 * L9_2
  A0_2.depths_chaos_coins_mult = L10_2
  L11_2 = L3_2.state
  L11_2 = L11_2.generate_seed
  L12_2 = L5_2.id
  L12_2 = 100500 * L12_2
  L11_2 = L11_2 + L12_2
  L12_2 = L4_1
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L14_2 = L12_2
  L13_2 = L12_2.random_element
  L15_2 = L6_2.by_id_sorted
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L14_2 = L14_2.pvp_arena
  L15_2 = L14_2
  L14_2 = L14_2.get_current_league
  L16_2 = A1_2.exec_time
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = 1
  L16_2 = L2_1.pvp_arena_leagues
  L16_2 = L16_2.by_id
  L16_2 = L16_2[L14_2]
  if L16_2 then
    L17_2 = L16_2.chest_level
    L15_2 = L17_2 or L15_2
    if not L17_2 then
    end
  end
  L17_2 = {}
  L17_2.rand = L12_2
  L18_2 = A1_2.exec_time
  L17_2.at = L18_2
  L17_2.level = L15_2
  L18_2 = L5_1
  L19_2 = L17_2
  L18_2 = L18_2(L19_2)
  L19_2 = A1_2.ds
  L18_2._ds = L19_2
  L20_2 = L18_2
  L19_2 = L18_2.generate
  L21_2 = A0_2.rewards
  L22_2 = L13_2
  L19_2(L20_2, L21_2, L22_2)
  if 0 < L8_2 and L7_2 then
    L19_2 = {}
    L20_2 = ipairs
    L21_2 = L7_2.by_id_sorted
    L20_2, L21_2, L22_2 = L20_2(L21_2)
    for L23_2, L24_2 in L20_2, L21_2, L22_2 do
      L19_2[L23_2] = L24_2
    end
    L20_2 = 1
    L21_2 = L8_2
    L22_2 = 1
    for L23_2 = L20_2, L21_2, L22_2 do
      L24_2 = L19_2[1]
      if not L24_2 then
        break
      end
      L25_2 = L12_2
      L24_2 = L12_2.random
      L26_2 = 1
      L27_2 = #L19_2
      L24_2 = L24_2(L25_2, L26_2, L27_2)
      L25_2 = L19_2[L24_2]
      L26_2 = table
      L26_2 = L26_2.remove
      L27_2 = L19_2
      L28_2 = L24_2
      L26_2(L27_2, L28_2)
      L27_2 = L18_2
      L26_2 = L18_2.generate
      L28_2 = A0_2.rewards
      L29_2 = L25_2
      L26_2(L27_2, L28_2, L29_2)
    end
  end
  L19_2 = ipairs
  L20_2 = A0_2.rewards
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = L23_2.type
    L25_2 = L3_1.reward_type
    L25_2 = L25_2.depths_chaos_coins
    if L24_2 == L25_2 then
      L24_2 = L23_2.amount
      L24_2 = L24_2 * L10_2
      L23_2.amount = L24_2
    end
    L25_2 = A0_2
    L24_2 = A0_2.add_item
    L26_2 = A1_2
    L27_2 = L23_2
    L28_2 = {}
    L24_2(L25_2, L26_2, L27_2, L28_2)
  end
  L20_2 = A0_2
  L19_2 = A0_2.emmit_quest_event
  L21_2 = "depths_chaos_collect_goblin"
  L19_2(L20_2, L21_2)
  L4_2.goblin_state = "win"
end

L6_1.execute_impl = L7_1
return L6_1
