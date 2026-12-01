local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.type = "number"
L3_1.point_id = L4_1
L4_1 = {}
L4_1.type = "number"
L3_1.room_id = L4_1
L4_1 = {}
L4_1.type = "table"
L3_1.buffs = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_battle_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L4_2 = A0_2.args
  L4_2 = L4_2.room_id
  L5_2 = L2_2[L3_2]
  L6_2 = L5_2.battle_result
  if L6_2 ~= "win" then
    L6_2 = A0_2.throw
    L7_2 = "wrong result"
    L6_2(L7_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.get_complete_rooms
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = L7_2[L4_2]
  if not L8_2 then
    L8_2 = A0_2.throw
    L9_2 = "wrong room"
    L8_2(L9_2)
  end
  L8_2 = ipairs
  L9_2 = A0_2.args
  L9_2 = L9_2.buffs
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = A1_2.ds
    L13_2 = L13_2.depths_chaos_battle_buffs
    L14_2 = L13_2
    L13_2 = L13_2.choose_buff
    L15_2 = L12_2.id
    L16_2 = L12_2.quality
    L13_2(L14_2, L15_2, L16_2)
  end
  L9_2 = L5_2
  L8_2 = L5_2.reset_battle_result
  L8_2(L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.is_completed
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L5_2
    L8_2 = L5_2.get_complete_rating
    L8_2 = L8_2(L9_2)
    if L8_2 and 0 < L8_2 then
      L9_2 = A1_2.ds
      L9_2 = L9_2.depths_chaos_map
      L10_2 = A1_2.ds
      L10_2 = L10_2.depths_chaos
      L12_2 = L9_2
      L11_2 = L9_2.get_battle_mult
      L11_2 = L11_2(L12_2)
      L13_2 = L10_2
      L12_2 = L10_2.get_scores_modifier
      L14_2 = A1_2.exec_time
      L12_2 = L12_2(L13_2, L14_2)
      L12_2 = L12_2 * L11_2
      L8_2 = L8_2 * L12_2
      A0_2.depths_chaos_top_points = L8_2
      L13_2 = A1_2.ds
      L13_2 = L13_2.depths_chaos
      L13_2 = L13_2.state
      L13_2 = L13_2.season_id
      A0_2.season_id = L13_2
      L13_2 = A1_2.ds
      L13_2 = L13_2.depths_chaos
      L13_2 = L13_2.state
      L13_2 = L13_2.group_id
      A0_2.league = L13_2
      L14_2 = L9_2
      L13_2 = L9_2.on_add_top_scores
      L15_2 = L8_2
      L16_2 = A1_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

L2_1.execute_impl = L3_1
return L2_1
