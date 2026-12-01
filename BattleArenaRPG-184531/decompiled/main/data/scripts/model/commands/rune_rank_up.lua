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
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "table"
L6_1.runes = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "rune_rank_up"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A0_2.skip_available = L2_2
  L2_2 = L2_1.runes
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.runes
  L3_2 = L3_2[1]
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
    L3_2 = L3_2.runes
    L3_2 = L3_2[1]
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

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = A0_2.args
  L3_2 = L3_2.runes
  L4_2 = L2_1.settings
  L4_2 = L4_2.rune_update_rank_sacrifice
  L5_2 = 0
  L6_2 = {}
  L7_2 = nil
  L8_2 = nil
  L9_2 = 1
  L10_2 = #L3_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L3_2[L12_2]
    L13_2 = L13_2.id
    L14_2 = L3_2[L12_2]
    L14_2 = L14_2.c
    L15_2 = L3_2[L12_2]
    L15_2 = L15_2.l
    L16_2 = L2_1.runes
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L13_2]
    if not L7_2 then
      L7_2 = L16_2.quality
    end
    if not L8_2 then
      L17_2 = L2_1.runes_rank_up
      L17_2 = L17_2.by_id
      L17_2 = L17_2[L7_2]
      L8_2 = L17_2.max_level
    end
    L18_2 = L2_2
    L17_2 = L2_2.get_rune_count
    L19_2 = L13_2
    L20_2 = L15_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    if L14_2 > L17_2 then
      L18_2 = A0_2.throw
      L19_2 = "rune: need more items"
      L18_2(L19_2)
    end
    L18_2 = L16_2.quality
    if L18_2 ~= L7_2 then
      L18_2 = A0_2.throw
      L19_2 = "rune: wrong quality"
      L18_2(L19_2)
    end
    if L15_2 < L8_2 then
      L18_2 = A0_2.throw
      L19_2 = "rune: wrong level"
      L18_2(L19_2)
    end
    if L14_2 < 1 then
      L18_2 = A0_2.throw
      L19_2 = "rune: wrong amount"
      L18_2(L19_2)
    end
    L5_2 = L5_2 + L14_2
    L18_2 = 1
    L19_2 = L14_2
    L20_2 = 1
    for L21_2 = L18_2, L19_2, L20_2 do
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L6_2
      L24_2 = L16_2.type
      L22_2(L23_2, L24_2)
    end
  end
  if L4_2 > L5_2 then
    L9_2 = A0_2.throw
    L10_2 = "rune: need more runes"
    L9_2(L10_2)
  end
  L9_2 = L2_1.runes_rank_up
  L9_2 = L9_2.by_id
  L10_2 = L7_2 + 1
  L9_2 = L9_2[L10_2]
  if not L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "rune: update_def not find"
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
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.stats
  L11_2 = L11_2.rune_seed
  if not L11_2 or L11_2 == 0 then
    L12_2 = A1_2.rand
    L13_2 = L12_2
    L12_2 = L12_2.rand32
    L12_2 = L12_2(L13_2)
    L11_2 = L12_2
  end
  L12_2 = L3_1
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L14_2 = L12_2
  L13_2 = L12_2.random
  L15_2 = 1
  L16_2 = #L6_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = L6_2[L13_2]
  L15_2 = L2_1._runes_by_type_quality
  L15_2 = L15_2[L14_2]
  L16_2 = L7_2 + 1
  L15_2 = L15_2[L16_2]
  L16_2 = L0_1.filter
  L17_2 = L15_2
  
  function L18_2(A0_3)
    local L1_3
    L1_3 = A0_3.no_drop
    L1_3 = not L1_3
    return L1_3
  end
  
  L16_2(L17_2, L18_2)
  L16_2 = L15_2[1]
  if not L16_2 then
    L16_2 = A0_2.throw
    L17_2 = "rune: cant be update"
    L16_2(L17_2)
  end
  L17_2 = L12_2
  L16_2 = L12_2.random
  L18_2 = 1
  L19_2 = #L15_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = L15_2[L16_2]
  L17_2 = L17_2.id
  L18_2 = A1_2.ds
  L18_2 = L18_2.user
  L18_2 = L18_2.stats
  L19_2 = L12_2.seed
  L18_2.rune_seed = L19_2
  L18_2 = A1_2.ds
  L18_2 = L18_2.user
  L19_2 = L18_2
  L18_2 = L18_2.spend_gold
  L20_2 = L10_2
  L21_2 = A0_2
  L18_2(L19_2, L20_2, L21_2)
  L18_2 = 1
  L19_2 = #L3_2
  L20_2 = 1
  for L21_2 = L18_2, L19_2, L20_2 do
    L23_2 = L2_2
    L22_2 = L2_2.subtract_rune
    L24_2 = L3_2[L21_2]
    L24_2 = L24_2.id
    L25_2 = L3_2[L21_2]
    L25_2 = L25_2.l
    L26_2 = L3_2[L21_2]
    L26_2 = L26_2.c
    L22_2(L23_2, L24_2, L25_2, L26_2)
    L22_2 = L2_2.fill_rune_name
    L23_2 = L3_2[L21_2]
    L23_2 = L23_2.id
    L24_2 = L3_2[L21_2]
    L24_2 = L24_2.l
    L22_2 = L22_2(L23_2, L24_2)
    L23_2 = A0_2.skip_available
    L23_2[L22_2] = true
  end
  L19_2 = L2_2
  L18_2 = L2_2.add_rune
  L20_2 = L17_2
  L21_2 = 1
  L22_2 = 1
  L23_2 = A0_2
  L18_2(L19_2, L20_2, L21_2, L22_2, L23_2)
  A0_2.new_rune_level = 1
  L18_2 = L7_2 + 1
  L20_2 = A0_2
  L19_2 = A0_2.emmit_quest_event
  L21_2 = "event_rune_create_"
  L22_2 = L18_2
  L21_2 = L21_2 .. L22_2
  L22_2 = {}
  L22_2.count = 1
  L19_2(L20_2, L21_2, L22_2)
  A0_2.new_rune_id = L17_2
  L19_2 = L4_1.currency
  L19_2 = L19_2.gold
  A0_2.currency = L19_2
end

L5_1.execute_impl_hero_rune = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = A0_2.args
  L3_2 = L3_2.runes
  L4_2 = L2_1.settings
  L4_2 = L4_2.rune_update_rank_sacrifice
  L5_2 = 0
  L6_2 = {}
  L7_2 = nil
  L8_2 = nil
  L9_2 = 1
  L10_2 = #L3_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L3_2[L12_2]
    L13_2 = L13_2.id
    L14_2 = L3_2[L12_2]
    L14_2 = L14_2.c
    L15_2 = L3_2[L12_2]
    L15_2 = L15_2.l
    L16_2 = L2_1.titans_runes
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L13_2]
    if not L7_2 then
      L7_2 = L16_2.quality
    end
    if not L8_2 then
      L17_2 = L2_1.titans_runes_rank_up
      L17_2 = L17_2.by_id
      L17_2 = L17_2[L7_2]
      L8_2 = L17_2.max_level
    end
    L18_2 = L2_2
    L17_2 = L2_2.get_titans_rune_count
    L19_2 = L13_2
    L20_2 = L15_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    if L14_2 > L17_2 then
      L18_2 = A0_2.throw
      L19_2 = "titans_rune: need more items"
      L18_2(L19_2)
    end
    L18_2 = L16_2.quality
    if L18_2 ~= L7_2 then
      L18_2 = A0_2.throw
      L19_2 = "titans_rune: wrong quality"
      L18_2(L19_2)
    end
    if L15_2 < L8_2 then
      L18_2 = A0_2.throw
      L19_2 = "titans_rune: wrong level"
      L18_2(L19_2)
    end
    if L14_2 < 1 then
      L18_2 = A0_2.throw
      L19_2 = "titans_rune: wrong amount"
      L18_2(L19_2)
    end
    L5_2 = L5_2 + L14_2
    L18_2 = 1
    L19_2 = L14_2
    L20_2 = 1
    for L21_2 = L18_2, L19_2, L20_2 do
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L6_2
      L24_2 = L16_2.type
      L22_2(L23_2, L24_2)
    end
  end
  if L4_2 > L5_2 then
    L9_2 = A0_2.throw
    L10_2 = "titans_rune: need more runes"
    L9_2(L10_2)
  end
  L9_2 = L2_1.titans_runes_rank_up
  L9_2 = L9_2.by_id
  L10_2 = L7_2 + 1
  L9_2 = L9_2[L10_2]
  if not L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "titans_rune: update_def not find"
    L10_2(L11_2)
  end
  L10_2 = L9_2.price
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.resources
  L11_2 = L11_2.gold
  if L10_2 > L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "titans_rune: need more gold"
    L11_2(L12_2)
  end
  L11_2 = L9_2.price_titans_coins
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.resources
  L12_2 = L12_2.titans_coins
  if L11_2 > L12_2 then
    L12_2 = A0_2.throw
    L13_2 = "titans_rune: need more titans_coins"
    L12_2(L13_2)
  end
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.stats
  L12_2 = L12_2.rune_seed
  if not L12_2 or L12_2 == 0 then
    L13_2 = A1_2.rand
    L14_2 = L13_2
    L13_2 = L13_2.rand32
    L13_2 = L13_2(L14_2)
    L12_2 = L13_2
  end
  L13_2 = L3_1
  L14_2 = L12_2
  L13_2 = L13_2(L14_2)
  L15_2 = L13_2
  L14_2 = L13_2.random
  L16_2 = 1
  L17_2 = #L6_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = L6_2[L14_2]
  L16_2 = L2_1._titans_runes_by_type_quality
  L16_2 = L16_2[L15_2]
  L17_2 = L7_2 + 1
  L16_2 = L16_2[L17_2]
  L17_2 = L0_1.filter
  L18_2 = L16_2
  
  function L19_2(A0_3)
    local L1_3
    L1_3 = A0_3.no_drop
    L1_3 = not L1_3
    return L1_3
  end
  
  L17_2(L18_2, L19_2)
  L17_2 = L16_2[1]
  if not L17_2 then
    L17_2 = A0_2.throw
    L18_2 = "rune: cant be update"
    L17_2(L18_2)
  end
  L18_2 = L13_2
  L17_2 = L13_2.random
  L19_2 = 1
  L20_2 = #L16_2
  L17_2 = L17_2(L18_2, L19_2, L20_2)
  L18_2 = L16_2[L17_2]
  L18_2 = L18_2.id
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L19_2 = L19_2.stats
  L20_2 = L13_2.seed
  L19_2.rune_seed = L20_2
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L20_2 = L19_2
  L19_2 = L19_2.spend_gold
  L21_2 = L10_2
  L22_2 = A0_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L20_2 = L19_2
  L19_2 = L19_2.spend_titans_coins
  L21_2 = L11_2
  L22_2 = A0_2
  L19_2(L20_2, L21_2, L22_2)
  L19_2 = 1
  L20_2 = #L3_2
  L21_2 = 1
  for L22_2 = L19_2, L20_2, L21_2 do
    L24_2 = L2_2
    L23_2 = L2_2.subtract_titans_rune
    L25_2 = L3_2[L22_2]
    L25_2 = L25_2.id
    L26_2 = L3_2[L22_2]
    L26_2 = L26_2.l
    L27_2 = L3_2[L22_2]
    L27_2 = L27_2.c
    L23_2(L24_2, L25_2, L26_2, L27_2)
    L23_2 = L2_2.fill_rune_name
    L24_2 = L3_2[L22_2]
    L24_2 = L24_2.id
    L25_2 = L3_2[L22_2]
    L25_2 = L25_2.l
    L23_2 = L23_2(L24_2, L25_2)
    L24_2 = A0_2.skip_available
    L24_2[L23_2] = true
  end
  L20_2 = L2_2
  L19_2 = L2_2.add_titans_rune
  L21_2 = L18_2
  L22_2 = 1
  L23_2 = 1
  L24_2 = A0_2
  L19_2(L20_2, L21_2, L22_2, L23_2, L24_2)
  A0_2.new_rune_level = 1
  L19_2 = L7_2 + 1
  L21_2 = A0_2
  L20_2 = A0_2.emmit_quest_event
  L22_2 = "event_titans_rune_create_"
  L23_2 = L19_2
  L22_2 = L22_2 .. L23_2
  L23_2 = {}
  L23_2.count = 1
  L20_2(L21_2, L22_2, L23_2)
  A0_2.new_rune_id = L18_2
  L20_2 = L4_1.currency
  L20_2 = L20_2.gold
  A0_2.currency = L20_2
end

L5_1.execute_impl_titan_rune = L6_1
return L5_1
