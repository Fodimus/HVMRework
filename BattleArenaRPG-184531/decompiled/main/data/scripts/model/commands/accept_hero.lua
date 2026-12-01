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
L6_1.type = "number"
L5_1.hero_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "accept_hero"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.unit_type
  L5_2 = L3_1.unit_type
  L5_2 = L5_2.hero
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.accept_hero_unit
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.unit_type
    L5_2 = L3_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.accept_pet_unit
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    else
      L4_2 = L3_2.unit_type
      L5_2 = L3_1.unit_type
      L5_2 = L5_2.titan
      if L4_2 == L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.accept_titan_unit
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 1 then
    L4_2 = A0_2.throw
    L5_2 = "hero not in drop"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.heroes
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_unlocked
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_stone_item_def
    L5_2 = L5_2(L6_2)
    L6_2 = L2_1.evolve_levels
    L6_2 = L6_2.by_id
    L7_2 = L4_2.def
    L7_2 = L7_2.initial_stars
    if not L7_2 then
      L7_2 = 1
    end
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.convert_fragments
    L6_2 = L6_2 * L3_2
    L8_2 = A0_2
    L7_2 = A0_2.add_item
    L9_2 = A1_2
    L10_2 = {}
    L11_2 = L3_1.reward_type
    L11_2 = L11_2.item
    L10_2.type = L11_2
    L11_2 = L5_2.id
    L10_2.id = L11_2
    L10_2.amount = L6_2
    L7_2(L8_2, L9_2, L10_2)
    A0_2.stones = L6_2
    L8_2 = A0_2
    L7_2 = A0_2.add_item
    L9_2 = A1_2
    L10_2 = {}
    L11_2 = L3_1.reward_type
    L11_2 = L11_2.hero
    L10_2.type = L11_2
    L10_2.id = L2_2
    L11_2 = -L3_2
    L10_2.amount = L11_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L5_2 = L2_1.units
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L2_2]
    L6_2 = A1_2.ds
    L6_2 = L6_2.heroes
    L6_2 = L6_2[L2_2]
    L6_2.level = 1
    L7_2 = L5_2.initial_rank
    L6_2.rank = L7_2
    L7_2 = L5_2.initial_stars
    L6_2.stars = L7_2
    L7_2 = require
    L8_2 = "utils.unit_utils"
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2.get_team_power
    L8_2 = {}
    L10_2 = L6_2
    L9_2 = L6_2.dump
    L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L8_2[4] = L12_2
    L8_2[5] = L13_2
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L9_2 = L8_2
    L8_2 = L8_2.update_team_power
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L9_2 = A1_2
    L8_2 = A1_2.emmit_event
    L10_2 = {}
    L10_2.name = "hero_accepted"
    L10_2.hero_id = L2_2
    L8_2(L9_2, L10_2)
    A0_2.accepted = true
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.hero
    L11_2.type = L12_2
    L11_2.id = L2_2
    L11_2.amount = -1
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L2_1.units_additional_appearance
    L8_2 = L8_2.by_unit_id
    L8_2 = L8_2[L2_2]
    if L8_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.inventory
      L9_2 = L8_2
      L8_2 = L8_2.add_avatar
      L10_2 = L2_1
      L11_2 = L10_2
      L10_2 = L10_2.get_unit_icon
      L12_2 = L2_2
      L13_2 = A1_2.exec_time
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
    L8_2 = A1_2.ds
    L8_2 = L8_2.upgrade_new_hero
    L9_2 = L8_2
    L8_2 = L8_2.on_hero_accepted
    L10_2 = A1_2
    L11_2 = L2_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L8_2 = L8_2.stats
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L9_2 = L9_2.unlocked_heroes
    L9_2 = L9_2 + 1
    L8_2.unlocked_heroes = L9_2
    L8_2 = L2_1.units
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L2_2]
    L9_2 = require
    L10_2 = "utils.unit_utils"
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2.is_premium
    L11_2 = L8_2.id
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.stats
      L11_2 = A1_2.ds
      L11_2 = L11_2.user
      L11_2 = L11_2.stats
      L11_2 = L11_2.unlocked_legend_heroes
      L11_2 = L11_2 + 1
      L10_2.unlocked_legend_heroes = L11_2
    end
  end
end

L4_1.accept_hero_unit = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_pet_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 1 then
    L4_2 = A0_2.throw
    L5_2 = "pet not in drop"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.pets
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_unlocked
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_stone_item_def
    L5_2 = L5_2(L6_2)
    L6_2 = L2_1.pets_evolve_levels
    L6_2 = L6_2.by_id
    L7_2 = L4_2.def
    L7_2 = L7_2.initial_stars
    if not L7_2 then
      L7_2 = 1
    end
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.convert_fragments
    L6_2 = L6_2 * L3_2
    L8_2 = A0_2
    L7_2 = A0_2.add_item
    L9_2 = A1_2
    L10_2 = {}
    L11_2 = L3_1.reward_type
    L11_2 = L11_2.item
    L10_2.type = L11_2
    L11_2 = L5_2.id
    L10_2.id = L11_2
    L10_2.amount = L6_2
    L7_2(L8_2, L9_2, L10_2)
    A0_2.stones = L6_2
    L8_2 = A0_2
    L7_2 = A0_2.add_item
    L9_2 = A1_2
    L10_2 = {}
    L11_2 = L3_1.reward_type
    L11_2 = L11_2.pet
    L10_2.type = L11_2
    L10_2.id = L2_2
    L11_2 = -L3_2
    L10_2.amount = L11_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L6_2 = L4_2
    L5_2 = L4_2.accept
    L5_2(L6_2)
    L5_2 = require
    L6_2 = "utils.unit_utils"
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.get_team_power
    L6_2 = {}
    L8_2 = L4_2
    L7_2 = L4_2.dump
    L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L6_2[5] = L11_2
    L5_2 = L5_2(L6_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.update_team_power
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.emmit_event
    L8_2 = {}
    L8_2.name = "pet_accepted"
    L8_2.pet_id = L2_2
    L6_2(L7_2, L8_2)
    A0_2.accepted = true
    L7_2 = A0_2
    L6_2 = A0_2.add_item
    L8_2 = A1_2
    L9_2 = {}
    L10_2 = L3_1.reward_type
    L10_2 = L10_2.pet
    L9_2.type = L10_2
    L9_2.id = L2_2
    L9_2.amount = -1
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L6_2 = L6_2.stats
    L7_2 = A1_2.ds
    L7_2 = L7_2.user
    L7_2 = L7_2.stats
    L7_2 = L7_2.unlocked_pets
    L7_2 = L7_2 + 1
    L6_2.unlocked_pets = L7_2
  end
end

L4_1.accept_pet_unit = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_titan_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 1 then
    L4_2 = A0_2.throw
    L5_2 = "unit not in drop"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans
  L4_2 = L4_2[L2_2]
  L6_2 = L4_2
  L5_2 = L4_2.is_unlocked
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_stone_item_def
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_stones_for_open
    L6_2, L7_2 = L6_2(L7_2)
    if L7_2 then
      L6_2 = 0
    end
    L6_2 = L6_2 * L3_2
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.item
    L11_2.type = L12_2
    L12_2 = L5_2.id
    L11_2.id = L12_2
    L11_2.amount = L6_2
    L8_2(L9_2, L10_2, L11_2)
    A0_2.stones = L6_2
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = {}
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.titan
    L11_2.type = L12_2
    L11_2.id = L2_2
    L12_2 = -L3_2
    L11_2.amount = L12_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L5_2 = A1_2.ds
    L5_2 = L5_2.titans
    L5_2 = L5_2[L2_2]
    L7_2 = L5_2
    L6_2 = L5_2.accept
    L6_2(L7_2)
    L6_2 = require
    L7_2 = "utils.unit_utils"
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.get_team_power
    L7_2 = {}
    L9_2 = L5_2
    L8_2 = L5_2.dump
    L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2)
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L7_2[5] = L12_2
    L6_2 = L6_2(L7_2)
    L7_2 = A1_2.ds
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.update_team_power
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L8_2 = A1_2
    L7_2 = A1_2.emmit_event
    L9_2 = {}
    L9_2.name = "titan_accepted"
    L9_2.titan_id = L2_2
    L7_2(L8_2, L9_2)
    A0_2.accepted = true
    L8_2 = A0_2
    L7_2 = A0_2.add_item
    L9_2 = A1_2
    L10_2 = {}
    L11_2 = L3_1.reward_type
    L11_2 = L11_2.titan
    L10_2.type = L11_2
    L10_2.id = L2_2
    L10_2.amount = -1
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A1_2.ds
    L7_2 = L7_2.titans_arena
    L9_2 = L7_2
    L8_2 = L7_2.is_active
    L10_2 = A1_2.exec_time
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.set_team
      L10_2 = A1_2
      L11_2 = A0_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L8_2 = L8_2.stats
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L9_2 = L9_2.unlocked_titans
    L9_2 = L9_2 + 1
    L8_2.unlocked_titans = L9_2
  end
end

L4_1.accept_titan_unit = L5_1
return L4_1
