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
L4_1.room_id = L5_1
L5_1 = {}
L5_1.type = "number"
L5_1.optional = true
L4_1.slot_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_buy_shop_item"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2.args
  L2_2 = L2_2.room_id
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L4_2 = A0_2.args
  L4_2 = L4_2.slot_id
  L5_2 = A1_2.ds
  L5_2 = L5_2.depths_chaos_battle_shop
  L6_2 = A1_2.ds
  L6_2 = L6_2.depths_chaos_map
  L7_2 = L5_2[L4_2]
  L8_2 = L6_2[L3_2]
  L10_2 = L8_2
  L9_2 = L8_2.dump
  L9_2 = L9_2(L10_2)
  L11_2 = L8_2
  L10_2 = L8_2.have_room_by_type
  L12_2 = "shop"
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L10_2 = A0_2.throw
    L11_2 = "[depths_chaos_battle_shop] wrong point"
    L10_2(L11_2)
  end
  L11_2 = L8_2
  L10_2 = L8_2.get_complete_rooms
  L10_2, L11_2 = L10_2(L11_2)
  L12_2 = L11_2[L2_2]
  if L12_2 then
    L12_2 = A0_2.throw
    L13_2 = "[depths_chaos_battle_shop] wrong room"
    L12_2(L13_2)
  end
  L13_2 = L7_2
  L12_2 = L7_2.available
  L12_2 = L12_2(L13_2)
  if not L12_2 then
    L12_2 = A0_2.throw
    L13_2 = "[depths_chaos_battle_shop] no items in shop"
    L12_2(L13_2)
  end
  L12_2 = tonumber
  L13_2 = L9_2.quality
  L12_2 = L12_2(L13_2)
  L14_2 = L5_2
  L13_2 = L5_2.get_price
  L15_2 = L4_2
  L16_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L14_2 = L14_2.resources
  L14_2 = L14_2.depths_chaos_coins
  if L13_2 > L14_2 then
    L15_2 = A0_2.throw
    L16_2 = "[depths_chaos_battle_shop] need more coins"
    L15_2(L16_2)
  end
  L16_2 = L7_2
  L15_2 = L7_2.add_price_level
  L15_2(L16_2)
  L15_2 = A1_2.ds
  L15_2 = L15_2.user
  L16_2 = L15_2
  L15_2 = L15_2.spend_depths_chaos_coins
  L17_2 = L13_2
  L18_2 = A0_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = L2_1.depths_chaos_battle_shop
  L15_2 = L15_2.by_slot_id
  L15_2 = L15_2[L4_2]
  L16_2 = L15_2.type
  if L16_2 == "buff" then
    L17_2 = L8_2
    L16_2 = L8_2.get_room_buff_quality
    L18_2 = L2_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = A1_2.ds
    L17_2 = L17_2.depths_chaos_battle_buffs
    L18_2 = L17_2
    L17_2 = L17_2.choose_buff
    L19_2 = L7_2.item_id
    L20_2 = L16_2
    L17_2(L18_2, L19_2, L20_2)
  else
    L16_2 = L15_2.type
    if L16_2 == "mercenaries" then
      L16_2 = A1_2.ds
      L16_2 = L16_2.depths_chaos_squad
      L17_2 = L16_2
      L16_2 = L16_2.get_squad
      L16_2 = L16_2(L17_2)
      L17_2 = L7_2.item_id
      L18_2 = A1_2.ds
      L18_2 = L18_2.depths_chaos_mercenary
      L20_2 = L18_2
      L19_2 = L18_2.get_all
      L19_2 = L19_2(L20_2)
      L20_2 = L0_1.is_element_in_table
      L21_2 = L16_2
      L22_2 = L17_2
      L20_2 = L20_2(L21_2, L22_2)
      if L20_2 then
        L20_2 = A0_2.throw
        L21_2 = "[depths_chaos_battle_shop] unit already in squad"
        L20_2(L21_2)
      end
      L20_2 = L0_1.is_element_in_table
      L21_2 = L19_2
      L22_2 = L17_2
      L20_2 = L20_2(L21_2, L22_2)
      if L20_2 then
        L20_2 = A0_2.throw
        L21_2 = "[depths_chaos_battle_shop] unit already in mercenary"
        L20_2(L21_2)
      end
      L20_2 = L18_2[L17_2]
      L21_2 = L20_2
      L20_2 = L20_2.set_data
      L20_2(L21_2)
      L21_2 = A0_2
      L20_2 = A0_2.emmit_quest_event
      L22_2 = "depths_chaos_hire_mercenary"
      L20_2(L21_2, L22_2)
    else
      L16_2 = L15_2.type
      if L16_2 == "levels" then
        L16_2 = L2_1.depths_chaos_battle_shop_levels
        L16_2 = L16_2.by_quality
        L16_2 = L16_2[L12_2]
        L17_2 = A1_2.ds
        L17_2 = L17_2.depths_chaos
        L18_2 = L17_2
        L17_2 = L17_2.add_team_levels
        L19_2 = L16_2.plus_level
        L20_2 = A0_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
  end
  L17_2 = A0_2
  L16_2 = A0_2.emmit_quest_event
  L18_2 = "depths_chaos_buy_shop_item"
  L16_2(L17_2, L18_2)
  L17_2 = L7_2
  L16_2 = L7_2.available
  L16_2 = L16_2(L17_2)
  if L16_2 then
    L17_2 = L7_2
    L16_2 = L7_2.generate_item
    L18_2 = A1_2
    L19_2 = L8_2
    L16_2(L17_2, L18_2, L19_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
