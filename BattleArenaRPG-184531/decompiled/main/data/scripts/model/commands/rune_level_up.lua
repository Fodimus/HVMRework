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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "int"
L5_1.id = L6_1
L6_1 = {}
L6_1.type = "int"
L5_1.level = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.used = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "rune_level_up"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A0_2.skip_available = L2_2
  L2_2 = L2_1.runes
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.execute_impl_hero_rune
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = L2_1.titans_runes
    L2_2 = L2_2.by_id
    L3_2 = A0_2.args
    L3_2 = L3_2.id
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.execute_impl_titan_rune
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = A0_2.args
  L3_2 = L3_2.id
  L4_2 = A0_2.args
  L4_2 = L4_2.level
  L5_2 = A0_2.args
  L5_2 = L5_2.used
  L6_2 = L2_1.runes
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L3_2]
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "rune_def: not find"
    L7_2(L8_2)
  end
  L8_2 = L2_2
  L7_2 = L2_2.get_rune_count
  L9_2 = L3_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 < 1 then
    L8_2 = A0_2.throw
    L9_2 = "rune: have not"
    L8_2(L9_2)
  end
  L8_2 = L2_1.runes_rank_up
  L8_2 = L8_2.by_id
  L9_2 = L6_2.quality
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.max_level
  if L4_2 >= L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "rune: level max"
    L9_2(L10_2)
  end
  L9_2 = L2_1.runes_levelup
  L9_2 = L9_2.by_id
  L10_2 = L4_2 + 1
  L9_2 = L9_2[L10_2]
  if not L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "rune: levelup not find"
    L10_2(L11_2)
  end
  L10_2 = L9_2.price
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.resources
  L11_2 = L11_2.gold
  if L10_2 > L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "rune: need more gold"
    L11_2(L12_2)
  end
  L11_2 = L9_2.spark
  L12_2 = 0
  L13_2 = 1
  L14_2 = #L5_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = L5_2[L16_2]
    L17_2 = L17_2.id
    L18_2 = L5_2[L16_2]
    L18_2 = L18_2.c
    L19_2 = L2_1.items
    L19_2 = L19_2.by_id
    L19_2 = L19_2[L17_2]
    L21_2 = L2_2
    L20_2 = L2_2.get_items_count
    L22_2 = L17_2
    L20_2 = L20_2(L21_2, L22_2)
    if L18_2 > L20_2 then
      L21_2 = A0_2.throw
      L22_2 = "rune: need more items"
      L21_2(L22_2)
    end
    if L18_2 < 1 then
      L21_2 = A0_2.throw
      L22_2 = "rune: wrong amount"
      L21_2(L22_2)
    end
    L21_2 = L19_2.enhance_value
    L21_2 = L21_2 * L18_2
    L12_2 = L12_2 + L21_2
  end
  if L11_2 > L12_2 then
    L13_2 = A0_2.throw
    L14_2 = "rune: need more spark"
    L13_2(L14_2)
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.user
  L14_2 = L13_2
  L13_2 = L13_2.spend_gold
  L15_2 = L10_2
  L16_2 = A0_2
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L3_1.currency
  L13_2 = L13_2.gold
  A0_2.currency = L13_2
  A0_2.spent_currency = L10_2
  L13_2 = 1
  L14_2 = #L5_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L18_2 = L2_2
    L17_2 = L2_2.subtract_item
    L19_2 = L5_2[L16_2]
    L19_2 = L19_2.id
    L20_2 = L5_2[L16_2]
    L20_2 = L20_2.c
    L17_2(L18_2, L19_2, L20_2)
  end
  L14_2 = L2_2
  L13_2 = L2_2.subtract_rune
  L15_2 = L3_2
  L16_2 = L4_2
  L17_2 = 1
  L13_2(L14_2, L15_2, L16_2, L17_2)
  L13_2 = L2_2.fill_rune_name
  L14_2 = L3_2
  L15_2 = L4_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2.skip_available
  L14_2[L13_2] = true
  L15_2 = L2_2
  L14_2 = L2_2.add_rune
  L16_2 = L3_2
  L17_2 = L4_2 + 1
  L18_2 = 1
  L19_2 = A0_2
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
  L14_2 = L4_2 + 1
  A0_2.new_rune_level = L14_2
end

L4_1.execute_impl_hero_rune = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = A0_2.args
  L3_2 = L3_2.id
  L4_2 = A0_2.args
  L4_2 = L4_2.level
  L5_2 = A0_2.args
  L5_2 = L5_2.used
  L6_2 = L2_1.titans_runes
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L3_2]
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "rune_def: not find"
    L7_2(L8_2)
  end
  L8_2 = L2_2
  L7_2 = L2_2.get_titans_rune_count
  L9_2 = L3_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 < 1 then
    L8_2 = A0_2.throw
    L9_2 = "titans_rune: have not"
    L8_2(L9_2)
  end
  L8_2 = L2_1.titans_runes_rank_up
  L8_2 = L8_2.by_id
  L9_2 = L6_2.quality
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.max_level
  if L4_2 >= L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "titans_rune: level max"
    L9_2(L10_2)
  end
  L9_2 = L2_1.titans_runes_levelup
  L9_2 = L9_2.by_id
  L10_2 = L4_2 + 1
  L9_2 = L9_2[L10_2]
  if not L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "titans_rune: levelup not find"
    L10_2(L11_2)
  end
  L10_2 = L9_2.spark
  L11_2 = 0
  L12_2 = 1
  L13_2 = #L5_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L5_2[L15_2]
    L16_2 = L16_2.id
    L17_2 = L5_2[L15_2]
    L17_2 = L17_2.c
    L18_2 = L2_1.items
    L18_2 = L18_2.by_id
    L18_2 = L18_2[L16_2]
    L20_2 = L2_2
    L19_2 = L2_2.get_items_count
    L21_2 = L16_2
    L19_2 = L19_2(L20_2, L21_2)
    if L17_2 > L19_2 then
      L20_2 = A0_2.throw
      L21_2 = "titans_rune: need more items"
      L20_2(L21_2)
    end
    if L17_2 < 1 then
      L20_2 = A0_2.throw
      L21_2 = "titans_rune: wrong amount"
      L20_2(L21_2)
    end
    L20_2 = L18_2.enhance_value
    L20_2 = L20_2 * L17_2
    L11_2 = L11_2 + L20_2
  end
  L12_2 = L9_2.price
  L13_2 = L9_2.price_titans_coins
  L14_2 = 1
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L11_2 / L10_2
  L15_2 = L15_2(L16_2)
  L16_2 = L10_2
  L17_2 = nil
  L18_2 = nil
  if 1 < L15_2 then
    L19_2 = 2
    L20_2 = L15_2
    L21_2 = 1
    for L22_2 = L19_2, L20_2, L21_2 do
      L23_2 = L2_1.titans_runes_levelup
      L23_2 = L23_2.by_id
      L24_2 = L4_2 + L22_2
      L23_2 = L23_2[L24_2]
      L24_2 = L23_2.spark
      L16_2 = L16_2 + L24_2
      if L11_2 >= L16_2 then
        L25_2 = L14_2 + L4_2
        if L8_2 > L25_2 then
          L14_2 = L14_2 + 1
          L25_2 = L23_2.price
          L12_2 = L12_2 + L25_2
          L25_2 = L23_2.price_titans_coins
          L13_2 = L13_2 + L25_2
      end
      elseif not L18_2 then
        L18_2 = L24_2
        break
      end
    end
  end
  if L11_2 > L16_2 and L15_2 == L14_2 then
    L17_2 = L11_2 - L16_2
  elseif L11_2 < L16_2 and L15_2 > L14_2 then
    L19_2 = L16_2 - L18_2
    L17_2 = L11_2 - L19_2
  end
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L19_2 = L19_2.resources
  L19_2 = L19_2.gold
  if L12_2 > L19_2 then
    L19_2 = A0_2.throw
    L20_2 = "titans_rune: need more gold"
    L19_2(L20_2)
  end
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L19_2 = L19_2.resources
  L19_2 = L19_2.titans_coins
  if L13_2 > L19_2 then
    L19_2 = A0_2.throw
    L20_2 = "titans_rune: need more titans_coins"
    L19_2(L20_2)
  end
  if L10_2 > L11_2 then
    L19_2 = A0_2.throw
    L20_2 = "titans_rune: need more spark"
    L19_2(L20_2)
  end
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L20_2 = L19_2
  L19_2 = L19_2.spend_gold
  L21_2 = L12_2
  L22_2 = A0_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = L3_1.currency
  L19_2 = L19_2.gold
  A0_2.currency = L19_2
  A0_2.spent_currency = L12_2
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L20_2 = L19_2
  L19_2 = L19_2.spend_titans_coins
  L21_2 = L13_2
  L22_2 = A0_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = L3_1.currency
  L19_2 = L19_2.titans_coins
  A0_2.titans_coins_currency = L19_2
  A0_2.spent_titans_coins_currency = L13_2
  L19_2 = 1
  L20_2 = #L5_2
  L21_2 = 1
  for L22_2 = L19_2, L20_2, L21_2 do
    L24_2 = L2_2
    L23_2 = L2_2.subtract_item
    L25_2 = L5_2[L22_2]
    L25_2 = L25_2.id
    L26_2 = L5_2[L22_2]
    L26_2 = L26_2.c
    L23_2(L24_2, L25_2, L26_2)
  end
  L20_2 = L2_2
  L19_2 = L2_2.subtract_titans_rune
  L21_2 = L3_2
  L22_2 = L4_2
  L23_2 = 1
  L19_2(L20_2, L21_2, L22_2, L23_2)
  L19_2 = L2_2.fill_rune_name
  L20_2 = L3_2
  L21_2 = L4_2
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = A0_2.skip_available
  L20_2[L19_2] = true
  L20_2 = math
  L20_2 = L20_2.min
  L21_2 = L4_2 + L14_2
  L22_2 = L8_2
  L20_2 = L20_2(L21_2, L22_2)
  L22_2 = L2_2
  L21_2 = L2_2.add_titans_rune
  L23_2 = L3_2
  L24_2 = L20_2
  L25_2 = 1
  L26_2 = A0_2
  L21_2(L22_2, L23_2, L24_2, L25_2, L26_2)
  A0_2.new_rune_level = L20_2
  if L17_2 and 0 < L17_2 then
    L21_2 = {}
    L22_2 = L3_1.reward_type
    L22_2 = L22_2.item
    L21_2.type = L22_2
    L21_2.id = 7001
    L21_2.amount = L17_2
    L23_2 = A0_2
    L22_2 = A0_2.add_item
    L24_2 = A1_2
    L25_2 = L21_2
    L26_2 = A0_2
    L22_2(L23_2, L24_2, L25_2, L26_2)
  end
end

L4_1.execute_impl_titan_rune = L5_1
return L4_1
