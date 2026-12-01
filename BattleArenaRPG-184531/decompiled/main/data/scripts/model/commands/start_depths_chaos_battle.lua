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
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.point_id = L5_1
L5_1 = {}
L5_1.type = "number"
L5_1.optional = true
L4_1.use_multy = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_depths_chaos_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "event not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_squad
  L4_2 = L3_2
  L3_2 = L3_2.get_used_squad
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_dead
    if not L10_2 then
      L10_2 = L2_1.units
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = {}
      L14_2 = L9_2.id
      L13_2.id = L14_2
      L14_2 = L10_2.unit_type
      L13_2.type = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.divide_units
  L7_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L8_2 = #L5_2
  if L8_2 < 1 then
    L9_2 = A0_2.throw
    L10_2 = "need more heroes"
    L9_2(L10_2)
  end
  if 5 < L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many heroes"
    L9_2(L10_2)
  end
  L9_2 = #L6_2
  if 1 < L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "too many pets"
    L9_2(L10_2)
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.depths_chaos_map
  L11_2 = L9_2
  L10_2 = L9_2.get_stage_points
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.is_element_in_table
  L12_2 = L10_2
  L13_2 = A0_2.args
  L13_2 = L13_2.point_id
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "wrong point id"
    L11_2(L12_2)
  end
  L11_2 = A0_2.args
  L11_2 = L11_2.point_id
  L11_2 = L9_2[L11_2]
  L13_2 = L11_2
  L12_2 = L11_2.dump
  L12_2 = L12_2(L13_2)
  L13_2 = L12_2.is_available
  if L13_2 then
    L13_2 = L12_2.is_completed
    if not L13_2 then
      goto lbl_87
    end
  end
  L13_2 = A0_2.throw
  L14_2 = "point is locked"
  L13_2(L14_2)
  ::lbl_87::
  L13_2 = A0_2.args
  L13_2 = L13_2.use_multy
  if L13_2 then
    L14_2 = A1_2.ds
    L14_2 = L14_2.depths_chaos
    L15_2 = L14_2
    L14_2 = L14_2.get_max_battle_mod
    L16_2 = A1_2.exec_time
    L14_2 = L14_2(L15_2, L16_2)
    if L13_2 > L14_2 then
      L15_2 = A0_2.throw
      L16_2 = "multy is lock"
      L15_2(L16_2)
    end
  else
    L13_2 = 1
  end
  L14_2 = L12_2.enter_price
  L14_2 = L14_2 * L13_2
  L15_2 = A1_2.ds
  L15_2 = L15_2.user
  L16_2 = L15_2
  L15_2 = L15_2.get_depths_chaos_attack
  L17_2 = A1_2.exec_time
  L15_2 = L15_2(L16_2, L17_2)
  if L14_2 > L15_2 then
    L16_2 = A0_2.throw
    L17_2 = "need more attacks"
    L16_2(L17_2)
  else
    A0_2.spend_currency = "depths_chaos_attack"
    A0_2.spend_price = L14_2
  end
  L16_2 = A1_2.ds
  L16_2 = L16_2.depths_chaos_map
  L17_2 = L16_2
  L16_2 = L16_2.set_battle_mult
  L18_2 = L13_2
  L16_2(L17_2, L18_2)
  L16_2 = A1_2.ds
  L16_2 = L16_2.user
  L17_2 = L16_2
  L16_2 = L16_2.spend_depths_chaos_attack
  L18_2 = L14_2
  L19_2 = A1_2.exec_time
  L20_2 = A0_2
  L16_2(L17_2, L18_2, L19_2, L20_2)
  L16_2 = A1_2.rand
  L17_2 = L16_2
  L16_2 = L16_2.rand32
  L16_2 = L16_2(L17_2)
  L11_2.start_id = L16_2
  L17_2 = A1_2.ds
  L17_2 = L17_2.depths_chaos_battle_shop
  L19_2 = L11_2
  L18_2 = L11_2.have_room_by_type
  L20_2 = "shop"
  L18_2 = L18_2(L19_2, L20_2)
  if L18_2 then
    L19_2 = L17_2
    L18_2 = L17_2.generate_items
    L20_2 = A1_2
    L21_2 = L11_2
    L18_2(L19_2, L20_2, L21_2)
  end
  L18_2 = {}
  L19_2 = A1_2.exec_time
  L18_2.battle_start_at = L19_2
  L18_2.battle_id = L16_2
  L19_2 = A0_2.args
  L19_2 = L19_2.opponent_id
  L18_2.battle_opponent_id = L19_2
  L18_2.hero_count = L8_2
  A0_2.battle_data = L18_2
end

L3_1.execute_impl = L4_1
return L3_1
