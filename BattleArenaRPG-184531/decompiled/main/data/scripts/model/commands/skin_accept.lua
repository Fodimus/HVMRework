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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.skin_id = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "unit_type"
L6_1.unit_type = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "skin_accept"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.args
  L2_2 = L2_2.unit_type
  L3_2 = L3_1.unit_type
  L3_2 = L3_2.titan
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.accept_titan_skin
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.args
    L2_2 = L2_2.unit_type
    L3_2 = L3_1.unit_type
    L3_2 = L3_2.hero
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.accept_hero_skin
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.args
  L2_2 = L2_2.skin_id
  L3_2 = L2_1.skins
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "skin def not exist"
    L4_2(L5_2)
  end
  L4_2 = L3_2.is_default
  if L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "can not accept default skin"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.inventory
  L4_2 = L4_2.skins
  L4_2 = L4_2[L2_2]
  if L4_2 < 1 then
    L5_2 = A0_2.throw
    L6_2 = "skin not in drop"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.heroes
  L6_2 = L3_2.hero_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_unlocked
  L6_2 = L6_2(L7_2)
  L7_2 = 0
  if L6_2 then
    L8_2 = L4_1.get_team_power
    L9_2 = {}
    L11_2 = L5_2
    L10_2 = L5_2.dump
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L9_2[6] = L15_2
    L9_2[7] = L16_2
    L9_2[8] = L17_2
    L9_2[9] = L18_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  else
    L8_2 = L2_1.units
    L8_2 = L8_2.by_id
    L9_2 = L3_2.hero_id
    L8_2 = L8_2[L9_2]
    L5_2.level = 1
    L9_2 = L8_2.initial_rank
    L5_2.rank = L9_2
    L9_2 = L8_2.initial_stars
    L5_2.stars = L9_2
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L10_2 = A1_2.ds
    L10_2 = L10_2.user
    L10_2 = L10_2.stats
    L10_2 = L10_2.unlocked_heroes
    L10_2 = L10_2 + 1
    L9_2.unlocked_heroes = L10_2
    L9_2 = L4_1.is_premium
    L10_2 = L8_2.id
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = A1_2.ds
      L9_2 = L9_2.user
      L9_2 = L9_2.stats
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.stats
      L10_2 = L10_2.unlocked_legend_heroes
      L10_2 = L10_2 + 1
      L9_2.unlocked_legend_heroes = L10_2
    end
  end
  L9_2 = L5_2
  L8_2 = L5_2.get_skin_level
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.get_slot_skin_level
  L11_2 = L3_2.slot_id
  L9_2 = L9_2(L10_2, L11_2)
  if L8_2 ~= L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "skin slot duplicated"
    L10_2(L11_2)
  end
  if 0 < L8_2 then
    L10_2 = L2_1.skin_unlocks
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L2_2]
    if not L10_2 then
      L11_2 = A0_2.throw
      L12_2 = "unlock def not exist"
      L11_2(L12_2)
    end
    L11_2 = L10_2.price
    L11_2 = L11_2 * L4_2
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = {}
    L16_2 = L3_1.reward_type
    L17_2 = L3_1.currency
    L18_2 = L10_2.currency
    L17_2 = L17_2[L18_2]
    L16_2 = L16_2[L17_2]
    L15_2.type = L16_2
    L15_2.id = nil
    L15_2.amount = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = {}
    L16_2 = L3_1.reward_type
    L16_2 = L16_2.skin
    L15_2.type = L16_2
    L15_2.id = L2_2
    L16_2 = -L4_2
    L15_2.amount = L16_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L3_1.currency
    L13_2 = L10_2.currency
    L12_2 = L12_2[L13_2]
    A0_2.currency = L12_2
    A0_2.currency_count = L11_2
  else
    L10_2 = A1_2.data_storage
    L11_2 = L10_2
    L10_2 = L10_2.set
    L12_2 = "heroes"
    L13_2 = L3_2.hero_id
    L14_2 = "skin"
    L15_2 = L3_2.slot_id
    L16_2 = "_level"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L15_2 = 1
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.skin
    L13_2.type = L14_2
    L13_2.id = L2_2
    L13_2.amount = -1
    L10_2(L11_2, L12_2, L13_2)
    A0_2.accepted = true
    L11_2 = A1_2
    L10_2 = A1_2.emmit_event
    L12_2 = {}
    L12_2.name = "skin_accepted"
    L12_2.skin_id = L2_2
    L10_2(L11_2, L12_2)
  end
  L10_2 = L4_1.get_team_power
  L11_2 = {}
  L13_2 = L5_2
  L12_2 = L5_2.dump
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2)
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L11_2[5] = L16_2
  L11_2[6] = L17_2
  L11_2[7] = L18_2
  L10_2 = L10_2(L11_2)
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.update_team_power
  L13_2 = L10_2 - L7_2
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.stats
  L11_2.skins_unlocked = 1
end

L5_1.accept_hero_skin = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.args
  L2_2 = L2_2.skin_id
  L3_2 = L2_1.titans_skins
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "skin def not exist"
    L4_2(L5_2)
  end
  L4_2 = L3_2.is_default
  if L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "can not accept default skin"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.inventory
  L4_2 = L4_2.titans_skins
  L4_2 = L4_2[L2_2]
  if L4_2 < 1 then
    L5_2 = A0_2.throw
    L6_2 = "skin not in drop"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.titans
  L6_2 = L3_2.hero_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_unlocked
  L6_2 = L6_2(L7_2)
  L7_2 = 0
  if L6_2 then
    L8_2 = L4_1.get_team_power
    L9_2 = {}
    L11_2 = L5_2
    L10_2 = L5_2.dump
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L9_2[6] = L15_2
    L9_2[7] = L16_2
    L9_2[8] = L17_2
    L9_2[9] = L18_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  else
    L8_2 = L2_1.units
    L8_2 = L8_2.by_id
    L9_2 = L3_2.hero_id
    L8_2 = L8_2[L9_2]
    L5_2.level = 1
    L9_2 = L8_2.initial_rank
    L5_2.rank = L9_2
    L9_2 = L8_2.initial_stars
    L5_2.stars = L9_2
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L10_2 = A1_2.ds
    L10_2 = L10_2.user
    L10_2 = L10_2.stats
    L10_2 = L10_2.unlocked_titans
    L10_2 = L10_2 + 1
    L9_2.unlocked_titans = L10_2
  end
  L9_2 = L5_2
  L8_2 = L5_2.get_skin_level
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.get_slot_skin_level
  L11_2 = L3_2.slot_id
  L9_2 = L9_2(L10_2, L11_2)
  if L8_2 ~= L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "skin slot duplicated"
    L10_2(L11_2)
  end
  if 0 < L8_2 then
    L10_2 = L2_1.titans_skin_unlocks
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L2_2]
    if not L10_2 then
      L11_2 = A0_2.throw
      L12_2 = "unlock def not exist"
      L11_2(L12_2)
    end
    L11_2 = L10_2.price
    L11_2 = L11_2 * L4_2
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = {}
    L16_2 = L3_1.reward_type
    L17_2 = L3_1.currency
    L18_2 = L10_2.currency
    L17_2 = L17_2[L18_2]
    L16_2 = L16_2[L17_2]
    L15_2.type = L16_2
    L15_2.id = nil
    L15_2.amount = L11_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = {}
    L16_2 = L3_1.reward_type
    L16_2 = L16_2.titans_skin
    L15_2.type = L16_2
    L15_2.id = L2_2
    L16_2 = -L4_2
    L15_2.amount = L16_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L3_1.currency
    L13_2 = L10_2.currency
    L12_2 = L12_2[L13_2]
    A0_2.currency = L12_2
    A0_2.currency_count = L11_2
  else
    L10_2 = A1_2.data_storage
    L11_2 = L10_2
    L10_2 = L10_2.set
    L12_2 = "titans"
    L13_2 = L3_2.hero_id
    L14_2 = "skin"
    L15_2 = L3_2.slot_id
    L16_2 = "_level"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L15_2 = 1
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.titans_skin
    L13_2.type = L14_2
    L13_2.id = L2_2
    L13_2.amount = -1
    L10_2(L11_2, L12_2, L13_2)
    A0_2.accepted = true
    L11_2 = A1_2
    L10_2 = A1_2.emmit_event
    L12_2 = {}
    L12_2.name = "skin_accepted"
    L12_2.skin_id = L2_2
    L10_2(L11_2, L12_2)
  end
  L10_2 = L4_1.get_team_power
  L11_2 = {}
  L13_2 = L5_2
  L12_2 = L5_2.dump
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2)
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L11_2[5] = L16_2
  L11_2[6] = L17_2
  L11_2[7] = L18_2
  L10_2 = L10_2(L11_2)
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L12_2 = L11_2
  L11_2 = L11_2.update_team_power
  L13_2 = L10_2 - L7_2
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.stats
  L11_2.titans_skins_unlocked = 1
end

L5_1.accept_titan_skin = L6_1
return L5_1
