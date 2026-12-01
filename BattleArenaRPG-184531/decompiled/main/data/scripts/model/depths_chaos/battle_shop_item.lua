local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = tonumber
  L4_2 = A2_2.quality
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.depths_chaos_battle_shop
  L4_2 = L4_2.by_slot_id
  L5_2 = A0_2.key
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.parent
  L5_2 = L5_2.state
  L5_2 = L5_2.generate_seed
  L6_2 = A0_2.price_level
  L6_2 = L6_2 * 1111
  L5_2 = L5_2 + L6_2
  L6_2 = L4_2.type
  L7_2 = nil
  if L6_2 == "buff" then
    L8_2 = A0_2.root
    L8_2 = L8_2.depths_chaos_battle_buffs
    L9_2 = L8_2
    L8_2 = L8_2.get_random_buff
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L8_2.id
  elseif L6_2 == "mercenaries" then
    L8_2 = A0_2.root
    L8_2 = L8_2.depths_chaos_mercenary
    L10_2 = L8_2
    L9_2 = L8_2.generate_mercenary_data
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_1.depths_chaos_mercenary
    L10_2 = L10_2.by_quality
    L10_2 = L10_2[L3_2]
    if not L10_2 then
      L10_2 = L1_1.depths_chaos_mercenary
      L10_2 = L10_2.by_quality
      L10_2 = L10_2[1]
    end
    L11_2 = L10_2.is_legend
    if L11_2 then
      L12_2 = L8_2
      L11_2 = L8_2.do_choose_shop_mercenary
      L13_2 = L9_2.all_legend_heroes
      L14_2 = L9_2.legend_heroes
      L15_2 = L5_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      L7_2 = L11_2
    else
      L12_2 = L8_2
      L11_2 = L8_2.do_choose_shop_mercenary
      L13_2 = L9_2.all_heroes
      L14_2 = L9_2.heroes
      L15_2 = L5_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      L7_2 = L11_2
    end
  elseif L6_2 == "levels" then
    L7_2 = 1
  end
  A0_2.item_id = L7_2
end

L2_1.generate_item = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_buy_count
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.depths_chaos_battle_shop
  L2_2 = L2_2.by_slot_id
  L3_2 = A0_2.key
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.max_buy_time
  L1_2 = L1_2 < L2_2
  return L1_2
end

L2_1.available = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.price_level
  L1_2 = L1_2 + 1
  A0_2.price_level = L1_2
end

L2_1.add_price_level = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.price_level
  return L1_2
end

L2_1.get_buy_count = L3_1
return L2_1
