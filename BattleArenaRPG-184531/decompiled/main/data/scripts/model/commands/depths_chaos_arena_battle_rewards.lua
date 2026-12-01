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
L5_1 = "model.commands.depths_chaos_complete_room"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.action_take_reward_base"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.point_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.room_id = L8_1
L8_1 = {}
L8_1.type = "table"
L7_1.log = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_arena_battle_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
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
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_map
  L5_2 = A0_2.args
  L5_2 = L5_2.point_id
  L5_2 = L4_2[L5_2]
  L6_2 = tonumber
  L7_2 = L5_2.quality
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_rooms
  L7_2 = L7_2(L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_complete_rooms
  L8_2, L9_2 = L8_2(L9_2)
  L10_2 = A0_2.args
  L10_2 = L10_2.room_id
  L10_2 = L7_2[L10_2]
  if L10_2 == "arena" then
    L10_2 = A0_2.args
    L10_2 = L10_2.room_id
    L10_2 = L9_2[L10_2]
    if L10_2 then
      goto lbl_37
    end
  end
  L10_2 = A0_2.throw
  L11_2 = "arena not completed"
  L10_2(L11_2)
  ::lbl_37::
  L10_2 = L4_1.verify_log
  L11_2 = A0_2
  L12_2 = A1_2
  L13_2 = A0_2.args
  L13_2 = L13_2.point_id
  L14_2 = A1_2.exec_time
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.depths_chaos_squad
  L11_2 = L10_2
  L10_2 = L10_2.save_units_state
  L12_2 = A1_2
  L13_2 = L3_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L4_1.add_exp_for_monsters
  L11_2 = A0_2
  L12_2 = A1_2
  L13_2 = L5_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = {}
  A0_2.chests = L10_2
  L10_2 = {}
  A0_2.rewards = L10_2
  L10_2 = L2_1.depths_chaos_battle_arena
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L6_2]
  L12_2 = L4_2
  L11_2 = L4_2.get_battle_mult
  L11_2 = L11_2(L12_2)
  L12_2 = A1_2.ds
  L12_2 = L12_2.depths_chaos
  L13_2 = L12_2
  L12_2 = L12_2.get_coins_modifier
  L14_2 = A1_2.exec_time
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2 * L11_2
  A0_2.depths_chaos_coins_mult = L12_2
  L13_2 = L10_2.chest
  if L13_2 then
    L13_2 = L5_1.take_chest
    L14_2 = A1_2
    L15_2 = A0_2
    L16_2 = {}
    L16_2.reward_amount = 1
    L17_2 = L10_2.chest
    L16_2.reward_tag = L17_2
    L17_2 = "depths_chaos_arena_chest"
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L14_2 = A0_2
  L13_2 = A0_2.emmit_quest_event
  L15_2 = "depths_chaos_win_arena"
  L13_2(L14_2, L15_2)
  L13_2 = ipairs
  L14_2 = A0_2.rewards
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.type
    L19_2 = L3_1.reward_type
    L19_2 = L19_2.depths_chaos_coins
    if L18_2 == L19_2 then
      L18_2 = L17_2.amount
      L18_2 = L18_2 * L12_2
      L17_2.amount = L18_2
    end
    L19_2 = A0_2
    L18_2 = A0_2.add_item
    L20_2 = A1_2
    L21_2 = L17_2
    L22_2 = {}
    L18_2(L19_2, L20_2, L21_2, L22_2)
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.depths_chaos_battle_buffs
  L14_2 = L13_2
  L13_2 = L13_2.get_random_buffs_list
  L15_2 = A1_2.exec_time
  L16_2 = 1
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = {}
  L15_2 = L13_2[1]
  L14_2.id = L15_2
  L15_2 = L10_2.buff_quality
  L14_2.quality = L15_2
  A0_2.battle_buff = L14_2
  L14_2 = A1_2.ds
  L14_2 = L14_2.depths_chaos_battle_buffs
  L15_2 = L14_2
  L14_2 = L14_2.choose_buff
  L16_2 = L13_2[1]
  L17_2 = L10_2.buff_quality
  L14_2(L15_2, L16_2, L17_2)
end

L6_1.execute_impl = L7_1
return L6_1
