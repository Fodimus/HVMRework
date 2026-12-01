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
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.titan"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "id"
L8_1.table = "units"
L7_1.hero_id = L8_1
L8_1 = {}
L8_1.type = "int"
L8_1.optional = true
L7_1.id = L8_1
L8_1 = {}
L8_1.type = "int"
L8_1.optional = true
L7_1.level = L8_1
L8_1 = {}
L8_1.type = "int"
L7_1.slot = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "use_rune"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  A0_2.skip_available = L2_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.hero_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L5_1.unit_type
  L4_2 = L4_2.hero
  if L3_2 == L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.execute_impl_hero_rune
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = L2_2.unit_type
    L4_2 = L5_1.unit_type
    L4_2 = L4_2.titan
    if L3_2 == L4_2 then
      L4_2 = A0_2
      L3_2 = A0_2.execute_impl_titan_rune
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  A0_2.skip_available = L2_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.slot
  L4_2 = L3_1.check_hero_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.heroes
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_rune_tree_def
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "not find rune conf"
    L6_2(L7_2)
  end
  L6_2 = L5_2.by_slot_id
  L6_2 = L6_2[L3_2]
  L7_2 = L6_2.unit_rank
  L8_2 = L4_2.rank
  if L7_2 > L8_2 then
    L7_2 = A0_2.throw
    L8_2 = "rune: slot is locked"
    L7_2(L8_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_runes
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.args
  L8_2 = L8_2.slot
  L8_2 = L7_2[L8_2]
  L9_2 = A1_2.ds
  L9_2 = L9_2.inventory
  if L8_2 then
    L10_2 = L8_2.def
    L10_2 = L10_2.quality
    L11_2 = L2_1.runes_deuse
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L11_2 = L11_2.price
    L12_2 = A1_2.ds
    L12_2 = L12_2.user
    L12_2 = L12_2.resources
    L12_2 = L12_2.gems
    if L11_2 > L12_2 then
      L13_2 = A0_2.throw
      L14_2 = "rune: need more gems"
      L13_2(L14_2)
    end
    L13_2 = A1_2.ds
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.spend_gems
    L15_2 = L11_2
    L16_2 = A0_2
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L4_2
    L13_2 = L4_2.drop_rune
    L15_2 = L3_2
    L13_2(L14_2, L15_2)
    A0_2.add_used_rune = true
    L14_2 = L9_2
    L13_2 = L9_2.add_rune
    L15_2 = L8_2.id
    L16_2 = L8_2.level
    L17_2 = 1
    L18_2 = A0_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = L8_2.id
    A0_2.drop_rune = L13_2
  end
  L10_2 = A0_2.args
  L10_2 = L10_2.id
  if L10_2 then
    L10_2 = A0_2.args
    L10_2 = L10_2.level
    if L10_2 then
      L10_2 = L2_1.runes
      L10_2 = L10_2.by_id
      L11_2 = A0_2.args
      L11_2 = L11_2.id
      L10_2 = L10_2[L11_2]
      if not L10_2 then
        L11_2 = A0_2.throw
        L12_2 = "rune_def: not find"
        L11_2(L12_2)
      end
      L11_2 = L6_2.rune_type
      L12_2 = L10_2.type
      if L11_2 ~= L12_2 then
        L11_2 = A0_2.throw
        L12_2 = "rune: wrong type"
        L11_2(L12_2)
      end
      L11_2 = A0_2.args
      L11_2 = L11_2.level
      L13_2 = L9_2
      L12_2 = L9_2.get_rune_count
      L14_2 = A0_2.args
      L14_2 = L14_2.id
      L15_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 < 1 then
        L13_2 = A0_2.throw
        L14_2 = "rune: have not"
        L13_2(L14_2)
      end
      L13_2 = L10_2.rune_template_def
      L13_2 = L13_2.levels
      L13_2 = L13_2[L11_2]
      if not L13_2 then
        L14_2 = A0_2.throw
        L15_2 = "rune: wrong level"
        L14_2(L15_2)
      end
      L15_2 = L9_2
      L14_2 = L9_2.subtract_rune
      L16_2 = A0_2.args
      L16_2 = L16_2.id
      L17_2 = L11_2
      L18_2 = 1
      L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = L9_2.fill_rune_name
      L15_2 = A0_2.args
      L15_2 = L15_2.id
      L16_2 = L11_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = A0_2.skip_available
      L15_2[L14_2] = true
      L16_2 = L4_2
      L15_2 = L4_2.apply_rune
      L17_2 = L3_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = A0_2.args
      L15_2 = L15_2.id
      A0_2.equip_rune = L15_2
    end
  end
end

L6_1.execute_impl_hero_rune = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  A0_2.skip_available = L2_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.slot
  L4_2 = L4_1.check_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_rune_tree_def
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "not find titans_rune conf"
    L6_2(L7_2)
  end
  L6_2 = L5_2.by_slot_id
  L6_2 = L6_2[L3_2]
  L7_2 = L6_2.unit_rank
  L8_2 = L4_2.rank
  if L7_2 > L8_2 then
    L7_2 = A0_2.throw
    L8_2 = "titans_rune: slot is locked"
    L7_2(L8_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_runes
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.args
  L8_2 = L8_2.slot
  L8_2 = L7_2[L8_2]
  L9_2 = A1_2.ds
  L9_2 = L9_2.inventory
  if L8_2 then
    L10_2 = L8_2.def
    L10_2 = L10_2.quality
    L11_2 = L2_1.titans_runes_deuse
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L11_2 = L11_2.price
    L12_2 = A1_2.ds
    L12_2 = L12_2.user
    L12_2 = L12_2.resources
    L12_2 = L12_2.gems
    if L11_2 > L12_2 then
      L13_2 = A0_2.throw
      L14_2 = "titans_rune: need more gems"
      L13_2(L14_2)
    end
    L13_2 = A1_2.ds
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.spend_gems
    L15_2 = L11_2
    L16_2 = A0_2
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L4_2
    L13_2 = L4_2.drop_rune
    L15_2 = L3_2
    L13_2(L14_2, L15_2)
    A0_2.add_used_rune = true
    L14_2 = L9_2
    L13_2 = L9_2.add_titans_rune
    L15_2 = L8_2.id
    L16_2 = L8_2.level
    L17_2 = 1
    L18_2 = A0_2
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = L8_2.id
    A0_2.drop_rune = L13_2
  end
  L10_2 = A0_2.args
  L10_2 = L10_2.id
  if L10_2 then
    L10_2 = A0_2.args
    L10_2 = L10_2.level
    if L10_2 then
      L10_2 = L2_1.titans_runes
      L10_2 = L10_2.by_id
      L11_2 = A0_2.args
      L11_2 = L11_2.id
      L10_2 = L10_2[L11_2]
      if not L10_2 then
        L11_2 = A0_2.throw
        L12_2 = "rune_def: not find"
        L11_2(L12_2)
      end
      L11_2 = L6_2.rune_type
      L12_2 = L10_2.type
      if L11_2 ~= L12_2 then
        L11_2 = A0_2.throw
        L12_2 = "titans_rune: wrong type"
        L11_2(L12_2)
      end
      L11_2 = A0_2.args
      L11_2 = L11_2.level
      L13_2 = L9_2
      L12_2 = L9_2.get_titans_rune_count
      L14_2 = A0_2.args
      L14_2 = L14_2.id
      L15_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if L12_2 < 1 then
        L13_2 = A0_2.throw
        L14_2 = "titans_rune: have not"
        L13_2(L14_2)
      end
      L13_2 = L10_2.rune_template_def
      L13_2 = L13_2.levels
      L13_2 = L13_2[L11_2]
      if not L13_2 then
        L14_2 = A0_2.throw
        L15_2 = "titans_rune: wrong level"
        L14_2(L15_2)
      end
      L15_2 = L9_2
      L14_2 = L9_2.subtract_titans_rune
      L16_2 = A0_2.args
      L16_2 = L16_2.id
      L17_2 = L11_2
      L18_2 = 1
      L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = L9_2.fill_rune_name
      L15_2 = A0_2.args
      L15_2 = L15_2.id
      L16_2 = L11_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = A0_2.skip_available
      L15_2[L14_2] = true
      L16_2 = L4_2
      L15_2 = L4_2.apply_rune
      L17_2 = L3_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = A0_2.args
      L15_2 = L15_2.id
      A0_2.equip_rune = L15_2
    end
  end
end

L6_1.execute_impl_titan_rune = L7_1
return L6_1
