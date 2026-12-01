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
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "rune_level_up_max"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = 0
  L4_2 = L2_1.runes_enchant
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.price
  L5_2 = L2_1.runes_rank_up
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A0_2]
  L5_2 = L5_2.max_level
  L6_2 = A1_2 + 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_1.runes_levelup
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if A2_2 and not L10_2 then
      L11_2 = A2_2.throw
      L12_2 = "rune: levelup not find"
      L11_2(L12_2)
    end
    L11_2 = L10_2.spark
    L11_2 = L4_2 * L11_2
    L3_2 = L3_2 + L11_2
  end
  return L3_2
end

L4_1.calc_price = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = 0
  L4_2 = L2_1.titans_runes_enchant
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.price
  L5_2 = L2_1.titans_runes_enchant
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A0_2]
  L5_2 = L5_2.price_titans_coins
  L6_2 = L2_1.titans_runes_rank_up
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A0_2]
  L6_2 = L6_2.max_level
  L7_2 = A1_2 + 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L2_1.titans_runes_levelup
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if A2_2 and not L11_2 then
      L12_2 = A2_2.throw
      L13_2 = "titans_rune: levelup not find"
      L12_2(L13_2)
    end
    L12_2 = L11_2.spark
    L12_2 = L4_2 * L12_2
    L3_2 = L3_2 + L12_2
  end
  return L3_2
end

L4_1.calc_price_titans = L5_1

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = A0_2.args
  L3_2 = L3_2.id
  L4_2 = A0_2.args
  L4_2 = L4_2.level
  L5_2 = L2_1.runes
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "rune_def: not find"
    L6_2(L7_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.get_rune_count
  L8_2 = L3_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 < 1 then
    L7_2 = A0_2.throw
    L8_2 = "rune: have not"
    L7_2(L8_2)
  end
  L7_2 = L2_1.runes_rank_up
  L7_2 = L7_2.by_id
  L8_2 = L5_2.quality
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.max_level
  if L4_2 >= L7_2 then
    L8_2 = A0_2.throw
    L9_2 = "rune: level max"
    L8_2(L9_2)
  end
  L8_2 = L4_1.calc_price
  L9_2 = L5_2.quality
  L10_2 = L4_2
  L11_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gems
  if L8_2 > L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "rune: need more gems"
    L9_2(L10_2)
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.spend_gems
  L11_2 = L8_2
  L12_2 = A0_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L3_1.currency
  L9_2 = L9_2.gems
  A0_2.currency = L9_2
  A0_2.spent_currency = L8_2
  L10_2 = L2_2
  L9_2 = L2_2.subtract_rune
  L11_2 = L3_2
  L12_2 = L4_2
  L13_2 = 1
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = L2_2.fill_rune_name
  L10_2 = L3_2
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.skip_available
  L10_2[L9_2] = true
  L11_2 = L2_2
  L10_2 = L2_2.add_rune
  L12_2 = L3_2
  L13_2 = L7_2
  L14_2 = 1
  L15_2 = A0_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  A0_2.new_rune_level = L7_2
end

L4_1.execute_impl_hero_rune = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  A0_2.skip_available = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = A0_2.args
  L3_2 = L3_2.id
  L4_2 = A0_2.args
  L4_2 = L4_2.level
  L5_2 = L2_1.titans_runes
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "rune_def: not find"
    L6_2(L7_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.get_titans_rune_count
  L8_2 = L3_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 < 1 then
    L7_2 = A0_2.throw
    L8_2 = "titans_rune: have not"
    L7_2(L8_2)
  end
  L7_2 = L2_1.titans_runes_rank_up
  L7_2 = L7_2.by_id
  L8_2 = L5_2.quality
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.max_level
  if L4_2 >= L7_2 then
    L8_2 = A0_2.throw
    L9_2 = "titans_rune: level max"
    L8_2(L9_2)
  end
  L8_2 = L4_1.calc_price_titans
  L9_2 = L5_2.quality
  L10_2 = L4_2
  L11_2 = A0_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.gems
  if L8_2 > L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "titans_rune: need more gems"
    L9_2(L10_2)
  end
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.spend_gems
  L11_2 = L8_2
  L12_2 = A0_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L3_1.currency
  L9_2 = L9_2.gems
  A0_2.currency = L9_2
  A0_2.spent_currency = L8_2
  L10_2 = L2_2
  L9_2 = L2_2.subtract_titans_rune
  L11_2 = L3_2
  L12_2 = L4_2
  L13_2 = 1
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = L2_2.fill_rune_name
  L10_2 = L3_2
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.skip_available
  L10_2[L9_2] = true
  L11_2 = L2_2
  L10_2 = L2_2.add_titans_rune
  L12_2 = L3_2
  L13_2 = L7_2
  L14_2 = 1
  L15_2 = A0_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  A0_2.new_rune_level = L7_2
end

L4_1.execute_impl_titan_rune = L5_1
return L4_1
