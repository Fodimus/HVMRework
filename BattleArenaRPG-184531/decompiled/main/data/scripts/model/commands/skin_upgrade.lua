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
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.titan"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "skin_upgrade"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.hero_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.skin_id = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.is_enum = "unit_type"
L7_1.unit_type = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.args
  L2_2 = L2_2.unit_type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.titan
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.upgrade_titan_skin
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.args
    L2_2 = L2_2.unit_type
    L3_2 = L4_1.unit_type
    L3_2 = L3_2.hero
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.upgrade_hero_skin
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.skin_id
  L4_2 = L3_1.check_hero_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.skins
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "skin not found for upgrade"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.heroes
  L5_2 = L5_2[L2_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_skin_level
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 == 0 then
    L7_2 = L4_2.is_default
    if not L7_2 then
      L7_2 = A0_2.throw
      L8_2 = "hero not have skin"
      L7_2(L8_2)
    end
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_skin_max_level
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 >= L7_2 then
    L8_2 = A0_2.throw
    L9_2 = "skin cannot be improved higher than max level"
    L8_2(L9_2)
  end
  L8_2 = {}
  L9_2 = L6_2 + 1
  L10_2 = L4_2.skin_price_template_def
  L10_2 = L10_2.levels
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L9_2]
  L11_2 = ipairs
  L12_2 = L4_1.skin_currency
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L10_2[L15_2]
    if not L16_2 then
      L16_2 = 0
    end
    if 0 < L16_2 then
      L17_2 = A1_2.ds
      L17_2 = L17_2.user
      L18_2 = L17_2
      L17_2 = L17_2.spend_currency
      L19_2 = L4_1.currency
      L19_2 = L19_2[L15_2]
      L20_2 = L16_2
      L21_2 = A0_2
      L17_2(L18_2, L19_2, L20_2, L21_2)
      L8_2[L15_2] = L16_2
    end
  end
  A0_2.spent_resources = L8_2
  L11_2 = A1_2.data_storage
  L12_2 = L11_2
  L11_2 = L11_2.set
  L13_2 = "heroes"
  L14_2 = L2_2
  L15_2 = "skin"
  L16_2 = L4_2.slot_id
  L17_2 = "_level"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L16_2 = L9_2
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = A0_2
  L11_2 = A0_2.emmit_quest_event
  L13_2 = "event_upgrade_skin_level"
  L14_2 = {}
  L14_2.count = 1
  L11_2(L12_2, L13_2, L14_2)
end

L6_1.upgrade_hero_skin = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.skin_id
  L4_2 = L5_1.check_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.titans_skins
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "skin not found for upgrade"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.titans
  L5_2 = L5_2[L2_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_skin_level
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 == 0 then
    L7_2 = L4_2.is_default
    if not L7_2 then
      L7_2 = A0_2.throw
      L8_2 = "titan not have skin"
      L7_2(L8_2)
    end
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_skin_max_level
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 >= L7_2 then
    L8_2 = A0_2.throw
    L9_2 = "skin cannot be improved higher than max level"
    L8_2(L9_2)
  end
  L8_2 = {}
  L9_2 = L6_2 + 1
  L10_2 = L4_2.skin_price_template_def
  L10_2 = L10_2.levels
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L9_2]
  L11_2 = ipairs
  L12_2 = L4_1.titans_skin_currency
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L10_2[L15_2]
    if not L16_2 then
      L16_2 = 0
    end
    if 0 < L16_2 then
      L17_2 = A1_2.ds
      L17_2 = L17_2.user
      L18_2 = L17_2
      L17_2 = L17_2.spend_currency
      L19_2 = L4_1.currency
      L19_2 = L19_2[L15_2]
      L20_2 = L16_2
      L21_2 = A0_2
      L17_2(L18_2, L19_2, L20_2, L21_2)
      L8_2[L15_2] = L16_2
    end
  end
  A0_2.spent_resources = L8_2
  L11_2 = A1_2.data_storage
  L12_2 = L11_2
  L11_2 = L11_2.set
  L13_2 = "titans"
  L14_2 = L2_2
  L15_2 = "skin"
  L16_2 = L4_2.slot_id
  L17_2 = "_level"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L16_2 = L9_2
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = A0_2
  L11_2 = A0_2.emmit_quest_event
  L13_2 = "event_upgrade_skin_level"
  L14_2 = {}
  L14_2.count = 1
  L11_2(L12_2, L13_2, L14_2)
end

L6_1.upgrade_titan_skin = L7_1
return L6_1
