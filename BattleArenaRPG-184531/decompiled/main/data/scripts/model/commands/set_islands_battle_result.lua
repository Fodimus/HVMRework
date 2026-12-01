local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.chest_drop"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.islands_mine"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.pet"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = {}
L10_1 = {}
L10_1.type = "number"
L9_1.start_id = L10_1
L10_1 = {}
L10_1.type = "number"
L10_1.is_enum = "battle_result_code"
L9_1.result_code = L10_1
L10_1 = {}
L10_1.type = "table"
L9_1.log = L10_1
L10_1 = {}
L10_1.type = "table"
L10_1.optional = true
L9_1.looted_mine = L10_1
L8_1.arguments_def = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_islands_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_heroes
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_enemies
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = 0
  L3_2 = A0_2.args
  L3_2 = L3_2.result_code
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.draw
  if L3_2 ~= L4_2 then
    L3_2 = ipairs
    L4_2 = A0_2.args
    L4_2 = L4_2.log
    L4_2 = L4_2.heroes
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.get_hero_model
      L10_2 = A1_2
      L11_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = L7_2.is_dead
      if L9_2 == true then
        L8_2.is_dead = 1
        L8_2.hp_percent = 0
        L2_2 = L2_2 + 1
      else
        L9_2 = L7_2.hp_percent
        L8_2.hp_percent = L9_2
        L9_2 = L7_2.mp_percent
        L8_2.mp_percent = L9_2
      end
    end
  end
  L3_2 = {}
  A0_2.rewards = L3_2
  L3_2 = A0_2.args
  L3_2 = L3_2.looted_mine
  if L3_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.islands
    L4_2 = A0_2.args
    L4_2 = L4_2.looted_mine
    L5_2 = L3_2.attack
    L5_2 = L5_2.uid
    L6_2 = L4_2.uid
    if L5_2 ~= L6_2 then
      L5_2 = A0_2.throw
      L6_2 = "different user"
      L5_2(L6_2)
    end
    L5_2 = L3_2.attack
    L5_2 = L5_2.place_id
    L6_2 = L4_2.place_id
    if L5_2 ~= L6_2 then
      L5_2 = A0_2.throw
      L6_2 = "deifferent place"
      L5_2(L6_2)
    end
    L5_2 = L4_2.attacked_at
    if not L5_2 then
      L5_2 = A1_2.exec_time
    end
    L7_2 = A0_2
    L6_2 = A0_2.verify_mine
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = 0
    L7_2 = L4_2.conquered
    if L7_2 then
      L6_2 = L4_2.conquered
    else
      L7_2 = L4_2.mine
      if L7_2 then
        L7_2 = L6_1.calc_attackable_loot
        L8_2 = L4_2.mine
        L9_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        L6_2 = L7_2
      end
    end
    L7_2 = 0
    L8_2 = L4_2.robbery_bonus
    if L8_2 then
      L7_2 = L4_2.robbery_bonus
    else
      L8_2 = L4_2.mine
      if L8_2 then
        L8_2 = L6_1.calc_bonus_loot
        L9_2 = L4_2.mine
        L8_2 = L8_2(L9_2)
        L7_2 = L8_2
      end
    end
    L9_2 = L3_2
    L8_2 = L3_2.get_loot_limit
    L10_2 = L4_2.currency
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.assert
    L10_2 = L6_2 + L7_2
    L10_2 = L8_2 > L10_2
    L11_2 = "island loot is so much"
    L12_2 = {}
    L12_2.loot_limit = L8_2
    L12_2.loot = L6_2
    L12_2.bonus_loot = L7_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = {}
    L10_2 = L4_1.currency_to_reward_type
    L11_2 = L4_2.currency
    L10_2 = L10_2(L11_2)
    L9_2.type = L10_2
    L10_2 = L6_2 + L7_2
    L9_2.amount = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.emmit_quest_event
    L12_2 = "event_islands_conquered_"
    L13_2 = L3_1.reward_type
    L14_2 = L9_2.type
    L13_2 = L13_2[L14_2]
    L12_2 = L12_2 .. L13_2
    L13_2 = {}
    L14_2 = L9_2.amount
    L13_2.count = L14_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L6_2 + L7_2
    if 0 < L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.add_item
      L12_2 = A1_2
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = L6_2 + L7_2
      A0_2.loot = L10_2
    end
    L10_2 = A0_2.args
    L10_2 = L10_2.reward_chest
    if L10_2 ~= 0 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.pvp_arena
      L11_2 = L10_2
      L10_2 = L10_2.get_current_league_level
      L12_2 = A1_2.exec_time
      L10_2, L11_2 = L10_2(L11_2, L12_2)
      L12_2 = A0_2.args
      L12_2 = L12_2.reward_chest
      L13_2 = {}
      L13_2.type = L12_2
      L13_2.level = L11_2
      A0_2.chest = L13_2
      L14_2 = L5_1.generate
      L15_2 = A1_2
      L16_2 = L0_1.merge
      L17_2 = L13_2
      L18_2 = {}
      L18_2.mechanics = "islands"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = A0_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      A0_2.chest_drop = L14_2
      L14_2 = ipairs
      L15_2 = A0_2.chest_drop
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L20_2 = A0_2
        L19_2 = A0_2.add_item
        L21_2 = A1_2
        L22_2 = L18_2
        L23_2 = {}
        L19_2(L20_2, L21_2, L22_2, L23_2)
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = A0_2.rewards
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
      end
      L15_2 = A0_2
      L14_2 = A0_2.emmit_quest_event
      L16_2 = "event_island_chest_open"
      L14_2(L15_2, L16_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.on_looted
    L12_2 = A1_2
    L13_2 = L4_2
    L14_2 = L9_2
    L15_2 = L6_2
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  end
end

L8_1.execute_impl = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A2_2.attacked_at
  if not L5_2 then
    L5_2 = A1_2.exec_time
  end
  L6_2 = A1_2.is_bot
  L7_2 = A2_2.uid
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A2_2.locked_conquere_to
    if L6_2 then
      L6_2 = A2_2.locked_conquere_to
      if L6_2 then
        goto lbl_17
      end
    end
    L6_2 = nil
    ::lbl_17::
    L8_2 = A0_2
    L7_2 = A0_2.add_delayed_action
    L9_2 = "islands_mine_attacked"
    L10_2 = A2_2.uid
    L11_2 = {}
    L12_2 = A2_2.place_id
    L11_2.place_id = L12_2
    L11_2.revenge = false
    L11_2.win = true
    L11_2.conquered = A4_2
    L11_2.attacked_at = L5_2
    L12_2 = A1_2.user_id
    L11_2.attacker_uid = L12_2
    L12_2 = A2_2.attacker
    L11_2.attacker = L12_2
    L11_2.locked_conquere_to = L6_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L7_2 = {}
    L8_2 = A2_2.uid
    L7_2.uid = L8_2
    L8_2 = A2_2.place_id
    L7_2.place_id = L8_2
    L7_2.conquered = A4_2
    L7_2.locked_conquere_to = L6_2
    L7_2.attacked_at = L5_2
    A0_2.update_mine = L7_2
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.islands_history
  L7_2 = L6_2
  L6_2 = L6_2.on_enemy_looted
  L8_2 = L5_2
  L9_2 = A2_2.uid
  L10_2 = {}
  L11_2 = A3_2
  L10_2[1] = L11_2
  L11_2 = A2_2.user
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L8_1.on_looted = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.args
  L2_2 = L2_2.looted_mine
  if L2_2 then
    L3_2 = L2_2.mine
    if L3_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L3_2 = L2_2.mine
  L3_2 = L3_2.started_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_1.islands_settings
  L4_2 = L4_2.mining_time
  L5_2 = L2_1.islands_settings
  L5_2 = L5_2.battle_time
  L4_2 = L4_2 + L5_2
  if L3_2 > L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong mine time"
    L7_2 = {}
    L7_2.mined_time = L3_2
    L7_2.max = L4_2
    L5_2(L6_2, L7_2)
  end
end

L8_1.verify_mine = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = nil
  L5_2 = A2_2.type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.hero
  if L5_2 == L6_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.heroes
    L6_2 = L3_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = A0_2.assert
    L8_2 = L5_2
    L7_2 = L5_2.is_unlocked
    L7_2 = L7_2(L8_2)
    L8_2 = "locked hero"
    L9_2 = {}
    L10_2 = A2_2.id
    L9_2.hero_id = L10_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.islands_heroes
    L7_2 = L3_2.id
    L4_2 = L6_2[L7_2]
  else
    L5_2 = A2_2.type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.mercenary
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.mercenaries
      L4_2 = L5_2.islands_attack
    else
      L5_2 = A2_2.type
      L6_2 = L3_1.unit_type
      L6_2 = L6_2.pet
      if L5_2 == L6_2 then
        L5_2 = A1_2.ds
        L5_2 = L5_2.pets
        L6_2 = L3_2.id
        L5_2 = L5_2[L6_2]
        L6_2 = A0_2.assert
        L8_2 = L5_2
        L7_2 = L5_2.is_unlocked
        L7_2 = L7_2(L8_2)
        L8_2 = "locked pet"
        L9_2 = {}
        L10_2 = A2_2.id
        L9_2.pet_id = L10_2
        L6_2(L7_2, L8_2, L9_2)
        L6_2 = A1_2.ds
        L6_2 = L6_2.islands_heroes
        L7_2 = L3_2.id
        L4_2 = L6_2[L7_2]
      end
    end
  end
  return L4_2
end

L8_1.get_hero_model = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L8_1.verify_sp_fields = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L7_1
    L4_2 = A1_2
    return L3_2(L4_2)
  end
  L3_2 = require
  L4_2 = "model.battle.pvp_hero"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

L8_1.get_battle_hero = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L7_1
    L4_2 = A1_2
    return L3_2(L4_2)
  end
  L3_2 = require
  L4_2 = "model.battle.local_bot_hero"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

L8_1.get_battle_enemy = L9_1
return L8_1
