local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands.depths_chaos_complete_room"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.point_id = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.quality = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.battle_seed = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_take_battle_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  L3_2 = L3_2.point_id
  L4_2 = {}
  A0_2.chests = L4_2
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_map
  L5_2 = L4_2[L3_2]
  L6_2 = L5_1.generate_chests
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_collected_chests
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = L5_2.start_id
  L10_2 = A0_2.args
  L10_2 = L10_2.battle_seed
  if L9_2 ~= L10_2 then
    L9_2 = A0_2.throw
    L10_2 = "[DC] not valid seed"
    L9_2(L10_2)
  end
  L9_2 = L6_2[L3_2]
  L10_2 = L9_2.chests
  if not L10_2 then
    L10_2 = A0_2.throw
    L11_2 = "[DC] chests not generated"
    L10_2(L11_2)
  end
  L10_2 = #L7_2
  if L10_2 == L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "[DC] all chests collected "
    L10_2(L11_2)
  end
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L9_2.chests
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L8_2[L15_2]
    if L16_2 then
      L16_2 = L8_2[L15_2]
      L16_2 = L16_2 - 1
      L8_2[L15_2] = L16_2
      L16_2 = L8_2[L15_2]
      if L16_2 == 0 then
        L8_2[L15_2] = nil
      end
    else
      L16_2 = L10_2[L15_2]
      if not L16_2 then
        L16_2 = 0
      end
      L16_2 = L16_2 + 1
      L10_2[L15_2] = L16_2
    end
  end
  L11_2 = A0_2.args
  L11_2 = L11_2.quality
  L11_2 = L10_2[L11_2]
  if not L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "[DC] chest not available"
    L11_2(L12_2)
  end
  L11_2 = L4_1.complete_chest_room
  L12_2 = A0_2
  L13_2 = A1_2
  L14_2 = A0_2.args
  L14_2 = L14_2.quality
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A0_2
  L11_2 = A0_2.emmit_quest_event
  L13_2 = "depths_chaos_collect_chest"
  L11_2(L12_2, L13_2)
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = L7_2
  L13_2 = A0_2.args
  L13_2 = L13_2.quality
  L11_2(L12_2, L13_2)
  L12_2 = L5_2
  L11_2 = L5_2.set_collected_chests
  L13_2 = L7_2
  L11_2(L12_2, L13_2)
  L11_2 = ipairs
  L12_2 = A0_2.rewards
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.add_item
    L18_2 = A1_2
    L19_2 = L15_2
    L20_2 = {}
    L16_2(L17_2, L18_2, L19_2, L20_2)
  end
end

L5_1.execute_impl = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.state
  L1_2 = L1_2.stage
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_map_variant
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = ipairs
  L6_2 = L4_2.point
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = A0_2[L10_2]
    L12_2 = L10_2
    L11_2 = L10_2.is_exist
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = L10_2.battle_type
      if L11_2 then
        L11_2 = L10_2.battle_type
        if L11_2 ~= 0 then
          goto lbl_28
        end
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L9_2.id
      L11_2(L12_2, L13_2)
    end
    ::lbl_28::
  end
  L5_2 = L2_1.depths_chaos_settings
  L5_2 = L5_2.max_chests_in_point
  L6_2 = A0_2.state
  L6_2 = L6_2.generate_seed
  L7_2 = L3_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1.depths_chaos_battle_collectables
  L8_2 = L8_2.by_type
  L8_2 = L8_2.chest
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L8_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.on_stage_min_amount
    L15_2 = L15_2[L1_2]
    L16_2 = L14_2.on_stage_max_amount
    L16_2 = L16_2[L1_2]
    L18_2 = L7_2
    L17_2 = L7_2.random
    L19_2 = L15_2
    L20_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L18_2 = 1
    L19_2 = L17_2
    L20_2 = 1
    for L21_2 = L18_2, L19_2, L20_2 do
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L9_2
      L24_2 = L13_2
      L22_2(L23_2, L24_2)
    end
  end
  L10_2 = {}
  L11_2 = 1
  L12_2 = #L9_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = #L2_2
    if L15_2 == 0 then
      break
    end
    L16_2 = L7_2
    L15_2 = L7_2.random
    L17_2 = 1
    L18_2 = #L2_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = L2_2[L15_2]
    L17_2 = L10_2[L16_2]
    if not L17_2 then
      L18_2 = {}
      L19_2 = {}
      L18_2.chests = L19_2
      L17_2 = L18_2
      L10_2[L16_2] = L17_2
    end
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L17_2.chests
    L20_2 = L9_2[L14_2]
    L18_2(L19_2, L20_2)
    L18_2 = L17_2.chests
    L18_2 = #L18_2
    if L5_2 <= L18_2 then
      L18_2 = table
      L18_2 = L18_2.remove
      L19_2 = L2_2
      L20_2 = L15_2
      L18_2(L19_2, L20_2)
    end
  end
  return L10_2
end

L5_1.generate_chests = L6_1
return L5_1
