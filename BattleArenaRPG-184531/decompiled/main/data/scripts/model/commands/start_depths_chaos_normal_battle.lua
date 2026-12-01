local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands.depths_chaos_complete_room"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.point_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.room_id = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.log = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_depths_chaos_normal_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L4_2 = A0_2.args
  L4_2 = L4_2.room_id
  L5_2 = L2_2[L3_2]
  L7_2 = L5_2
  L6_2 = L5_2.dump
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.is_available
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "wrong point"
    L7_2(L8_2)
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_complete_rooms
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = L8_2[L4_2]
  if L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "wrong room"
    L9_2(L10_2)
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.depths_chaos_squad
  L11_2 = L9_2
  L10_2 = L9_2.save_units_state
  L12_2 = A1_2
  L13_2 = A0_2.args
  L13_2 = L13_2.log
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L2_1.add_exp_for_monsters
  L11_2 = A0_2
  L12_2 = A1_2
  L13_2 = L5_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2
  L10_2 = L9_2.get_used_squad
  L10_2 = L10_2(L11_2)
  L11_2 = false
  L12_2 = ipairs
  L13_2 = L10_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.is_dead
    if not L17_2 then
      L17_2 = L16_2.unit_type
      L18_2 = L3_1.unit_type
      L18_2 = L18_2.pet
      if L17_2 ~= L18_2 then
        L11_2 = true
        break
      end
    end
  end
  if not L11_2 then
    L12_2 = A0_2.throw
    L13_2 = "no alive unit"
    L12_2(L13_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
