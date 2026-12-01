local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.created_at
  L1_2.random_seed = L2_2
  L2_2 = {}
  L3_2 = {}
  L2_2[1] = L3_2
  L1_2.waves = L2_2
  return L1_2
end

L3_1.get_battle_def = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A2_2.hp
  if not L4_2 then
    L4_2 = 0
  end
  if 0 < L4_2 then
    L5_2 = A0_2.config
    L5_2.hp = L4_2
  end
  L5_2 = A3_2.args
  L5_2 = L5_2.stage
  if 0 < L5_2 then
    L5_2 = A0_2.config
    L5_2.step = 0
  else
    L5_2 = A2_2.step
    if L5_2 then
      L5_2 = A0_2.config
      L6_2 = A2_2.step
      L5_2.step = L6_2
    end
  end
  L5_2 = A2_2.type
  if L5_2 then
    L5_2 = "process_"
    L6_2 = A2_2.type
    L5_2 = L5_2 .. L6_2
    L5_2 = A0_2[L5_2]
    if L5_2 then
      L5_2 = "process_"
      L6_2 = A2_2.type
      L5_2 = L5_2 .. L6_2
      L5_2 = A0_2[L5_2]
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  L5_2 = A2_2.killed_monsters
  if L5_2 then
    L5_2 = A2_2.killed_monsters
    L5_2 = L5_2[1]
    if L5_2 then
      L5_2 = ipairs
      L6_2 = A2_2.killed_monsters
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.island_id
        L11_2 = ipairs
        L12_2 = L9_2.units
        if not L12_2 then
          L12_2 = {}
        end
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = "island_"
          L17_2 = L10_2
          L18_2 = "_enemy_"
          L19_2 = L15_2
          L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
          L17_2 = A0_2[L16_2]
          L18_2 = L17_2.is_dead
          if L18_2 ~= 1 then
            L17_2.is_dead = 1
          end
        end
      end
    end
  end
  L5_2 = A2_2.killed_battle_monsters
  if L5_2 then
    L5_2 = A2_2.killed_battle_monsters
    L5_2 = L5_2[1]
    if L5_2 then
      L5_2 = ipairs
      L6_2 = A2_2.killed_battle_monsters
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.island_id
        L11_2 = ipairs
        L12_2 = L9_2.units
        if not L12_2 then
          L12_2 = {}
        end
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = "island_"
          L17_2 = L10_2
          L18_2 = "_battle_"
          L19_2 = L15_2
          L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
          L17_2 = A0_2[L16_2]
          L18_2 = L17_2.is_dead
          if L18_2 ~= 1 then
            L17_2.is_dead = 1
          end
        end
      end
    end
  end
  L5_2 = A2_2.chest_collected
  if L5_2 then
    L5_2 = A2_2.chest_collected
    L6_2 = L5_2.island_id
    L7_2 = L5_2.chest_id
    L8_2 = "island_"
    L9_2 = L6_2
    L10_2 = "_chest_"
    L11_2 = L7_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    L9_2 = A0_2[L8_2]
    L10_2 = L9_2.is_dead
    if L10_2 ~= 1 then
      L9_2.is_dead = 1
      L10_2 = L3_1.process_chest_collected
      L11_2 = L6_2
      L12_2 = L7_2
      L13_2 = A1_2
      L14_2 = A3_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
  end
  L5_2 = A2_2.money_collected
  if L5_2 then
    L5_2 = A2_2.money_collected
    L6_2 = L5_2.island_id
    L7_2 = L5_2.money_item_id
    L8_2 = "island_"
    L9_2 = L6_2
    L10_2 = "_money_"
    L11_2 = L7_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    L9_2 = A0_2[L8_2]
    L10_2 = L9_2.is_dead
    if L10_2 ~= 1 then
      L9_2.is_dead = 1
      L10_2 = L3_1.process_money_collected
      L11_2 = L6_2
      L12_2 = L7_2
      L13_2 = A1_2
      L14_2 = A3_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
  end
  L5_2 = A2_2.tutor_pack
  if L5_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.actions
    L5_2 = L5_2.tutor_pack
    L6_2 = L5_2
    L5_2 = L5_2.start
    L7_2 = A1_2.exec_time
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.root
    L5_2 = L5_2.actions
    L5_2 = L5_2.tutor_multy_pack
    L6_2 = L5_2
    L5_2 = L5_2.start
    L7_2 = A1_2.exec_time
    L5_2(L6_2, L7_2)
  end
  L5_2 = A2_2.tutor_quest
  if L5_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.isometric_quests
    L6_2 = L5_2
    L5_2 = L5_2.start
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.ds
    L5_2 = L5_2.isometric_quests
    L6_2 = L5_2
    L5_2 = L5_2.do_start_quest
    L7_2 = A3_2
    L8_2 = A1_2
    L9_2 = 1
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.save_battle_state = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A0_2.battle_id
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.result_code
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = L2_1.battle_result_code
    L5_2 = L5_2.win
    L5_2 = L4_2 == L5_2
  end
  L6_2 = L1_1.isometric_tutorial_battles_rewards
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L3_2]
  L7_2 = A1_2.ds
  L7_2 = L7_2.isometric_tutorial
  L8_2 = L7_2
  L7_2 = L7_2.get_all_accessible_heroes
  L7_2 = L7_2(L8_2)
  if L6_2 and L5_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L10_2 = L8_2
    L9_2 = L8_2.get_energy
    L11_2 = A1_2.exec_time
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = math
    L10_2 = L10_2.min
    L11_2 = L6_2.purchases
    if not L11_2 then
      L11_2 = 1
    end
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L8_2
    L11_2 = L8_2.spend_energy
    L13_2 = L10_2
    L14_2 = A1_2.exec_time
    L15_2 = A2_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = {}
    A2_2.dnt_show_spent = L11_2
    L11_2 = A2_2.dnt_show_spent
    L11_2.energy = true
    L11_2 = {}
    L12_2 = {}
    L11_2.loot = L12_2
    A2_2.battle_result = L11_2
    L11_2 = ipairs
    L12_2 = L6_2.rewards
    L12_2 = L12_2.by_num_sorted
    if not L12_2 then
      L12_2 = {}
    end
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.type
      L17_2 = L2_1.reward_type
      L17_2 = L17_2.exp
      if L16_2 == L17_2 then
        L17_2 = L8_2
        L16_2 = L8_2.add_team_exp
        L18_2 = L15_2.amount
        L19_2 = A2_2
        L16_2(L17_2, L18_2, L19_2)
        L16_2 = A2_2.battle_result
        L17_2 = L15_2.amount
        L16_2.add_exp = L17_2
      else
        L16_2 = L15_2.type
        L17_2 = L2_1.reward_type
        L17_2 = L17_2.none
        if L16_2 == L17_2 then
          L16_2 = L15_2.tag
          if L16_2 == "unit_exp" then
            L16_2 = A0_2.heroes
            if not L16_2 then
              L16_2 = {}
            end
            L17_2 = A2_2.battle_result
            L18_2 = L15_2.amount
            L17_2.unit_exp = L18_2
            L17_2 = ipairs
            L18_2 = L16_2
            L17_2, L18_2, L19_2 = L17_2(L18_2)
            for L20_2, L21_2 in L17_2, L18_2, L19_2 do
              L22_2 = A1_2.ds
              L22_2 = L22_2.heroes
              L22_2 = L22_2[L21_2]
              L24_2 = L22_2
              L23_2 = L22_2.is_unlocked
              L23_2 = L23_2(L24_2)
              if L23_2 then
                L23_2 = L7_2[L21_2]
                if L23_2 then
                  L24_2 = L22_2
                  L23_2 = L22_2.add_exp
                  L25_2 = L15_2.amount
                  L23_2(L24_2, L25_2)
                end
              end
            end
        end
        else
          L16_2 = L15_2.type
          L17_2 = L2_1.reward_type
          L17_2 = L17_2.item
          if L16_2 == L17_2 then
            L17_2 = A2_2
            L16_2 = A2_2.add_item
            L18_2 = A1_2
            L19_2 = L15_2
            L20_2 = {}
            L16_2(L17_2, L18_2, L19_2, L20_2)
            L16_2 = table
            L16_2 = L16_2.insert
            L17_2 = A2_2.battle_result
            L17_2 = L17_2.loot
            L18_2 = L15_2
            L16_2(L17_2, L18_2)
          else
            L16_2 = L15_2.type
            L17_2 = L2_1.reward_type
            L17_2 = L17_2.money
            if L16_2 == L17_2 then
              L17_2 = A2_2
              L16_2 = A2_2.add_item
              L18_2 = A1_2
              L19_2 = L15_2
              L20_2 = {}
              L16_2(L17_2, L18_2, L19_2, L20_2)
              L16_2 = A2_2.battle_result
              L17_2 = L15_2.amount
              L16_2.add_gold = L17_2
            end
          end
        end
      end
    end
  end
end

L3_1.process_normal_battle_complete = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.battle_id
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.isometric_tutorial
  L4_2 = L4_2.config
  L5_2 = L4_2.tower_collected
  if L5_2 == 1 then
    return
  end
  L5_2 = L1_1.isometric_tutorial_tower_battle_rewards
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L4_2.tower_collected = 1
    L6_2 = {}
    A2_2.rewards = L6_2
    L6_2 = ipairs
    L7_2 = L5_2.rewards
    L7_2 = L7_2.by_num_sorted
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = A2_2
      L11_2 = A2_2.add_item
      L13_2 = A1_2
      L14_2 = L10_2
      L15_2 = {}
      L11_2(L12_2, L13_2, L14_2, L15_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = {}
      L14_2 = L10_2.type
      L13_2.type = L14_2
      L14_2 = L10_2.amount
      if not L14_2 then
        L14_2 = 1
      end
      L13_2.amount = L14_2
      L14_2 = L10_2.id
      L13_2.id = L14_2
      L11_2(L12_2, L13_2)
    end
  end
end

L3_1.process_tower_battle_complete = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = {}
  A3_2.loot_rewards = L4_2
  L4_2 = L1_1.isometric_tutorial_map_config
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  if L4_2 then
    L5_2 = L4_2.chests
    if L5_2 then
      L5_2 = L4_2.chests
      L5_2 = L5_2.by_id
      L5_2 = L5_2[A1_2]
      if L5_2 then
        L6_2 = L5_2.rewards
        if L6_2 then
          L6_2 = L1_1.isometric_tutorial_chest_rewards
          L6_2 = L6_2.by_id
          L7_2 = L5_2.rewards
          L6_2 = L6_2[L7_2]
          if L6_2 then
            L7_2 = L6_2.rewards
            if not L7_2 then
              L7_2 = {}
            end
            L8_2 = ipairs
            L9_2 = L7_2.by_num_sorted
            if not L9_2 then
              L9_2 = {}
            end
            L8_2, L9_2, L10_2 = L8_2(L9_2)
            for L11_2, L12_2 in L8_2, L9_2, L10_2 do
              L14_2 = A3_2
              L13_2 = A3_2.add_item
              L15_2 = A2_2
              L16_2 = L12_2
              L17_2 = {}
              L13_2(L14_2, L15_2, L16_2, L17_2)
              L13_2 = L12_2.type
              L14_2 = L2_1.reward_type
              L14_2 = L14_2.item
              if L13_2 == L14_2 then
                L13_2 = table
                L13_2 = L13_2.insert
                L14_2 = A3_2.loot_rewards
                L15_2 = {}
                L16_2 = L12_2.id
                L15_2.id = L16_2
                L16_2 = L12_2.amount
                L15_2.amount = L16_2
                L13_2(L14_2, L15_2)
              end
            end
          end
        end
      end
    end
  end
end

L3_1.process_chest_collected = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L1_1.isometric_tutorial_map_config
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  if L4_2 then
    L5_2 = L4_2.collectables
    if L5_2 then
      L5_2 = L4_2.collectables
      L5_2 = L5_2.by_id
      L5_2 = L5_2[A1_2]
      if L5_2 then
        L6_2 = L5_2.collectable_id
        if L6_2 then
          L6_2 = L1_1.isometric_tutorial_collectables
          L6_2 = L6_2.by_id
          L7_2 = L5_2.collectable_id
          L6_2 = L6_2[L7_2]
          if L6_2 then
            L7_2 = L6_2.money
            if not L7_2 then
              L7_2 = 0
            end
            if 0 < L7_2 then
              L9_2 = A3_2
              L8_2 = A3_2.add_item
              L10_2 = A2_2
              L11_2 = {}
              L12_2 = L2_1.reward_type
              L12_2 = L12_2.money
              L11_2.type = L12_2
              L11_2.amount = L7_2
              L12_2 = {}
              L8_2(L9_2, L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  end
end

L3_1.process_money_collected = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = A0_2.config
  L2_2 = L2_2.hp
  if 0 < L2_2 then
    L1_2.hp = L2_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  L1_2.progress = L3_2
  L4_2 = A0_2.config
  L4_2 = L4_2.step
  L1_2.step = L4_2
  L4_2 = {}
  L5_2 = {}
  L4_2.enemy = L5_2
  L5_2 = {}
  L4_2.interest = L5_2
  L5_2 = {}
  L4_2.chests = L5_2
  L5_2 = {}
  L4_2.collectable = L5_2
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.extra_fields
    L10_2 = L10_2[L8_2]
    if not L10_2 then
      L10_2 = string
      L10_2 = L10_2.find
      L11_2 = L8_2
      L12_2 = "_enemy_"
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = L8_2
        L10_2 = L8_2.match
        L12_2 = "^island_(%d+)_enemy_(%d+)$"
        L10_2, L11_2 = L10_2(L11_2, L12_2)
        L12_2 = tonumber
        L13_2 = L10_2
        L12_2 = L12_2(L13_2)
        L10_2 = L12_2
        L12_2 = tonumber
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L11_2 = L12_2
        L12_2 = L4_2.enemy
        L12_2 = L12_2[L10_2]
        if not L12_2 then
          L12_2 = L4_2.enemy
          L13_2 = {}
          L12_2[L10_2] = L13_2
        end
        L12_2 = L4_2.enemy
        L12_2 = L12_2[L10_2]
        L12_2[L11_2] = true
      else
        L10_2 = string
        L10_2 = L10_2.find
        L11_2 = L8_2
        L12_2 = "_battle_"
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L11_2 = L8_2
          L10_2 = L8_2.match
          L12_2 = "^island_(%d+)_battle_(%d+)$"
          L10_2, L11_2 = L10_2(L11_2, L12_2)
          L12_2 = tonumber
          L13_2 = L10_2
          L12_2 = L12_2(L13_2)
          L10_2 = L12_2
          L12_2 = tonumber
          L13_2 = L11_2
          L12_2 = L12_2(L13_2)
          L11_2 = L12_2
          L12_2 = L4_2.interest
          L12_2 = L12_2[L10_2]
          if not L12_2 then
            L12_2 = L4_2.interest
            L13_2 = {}
            L12_2[L10_2] = L13_2
          end
          L12_2 = L4_2.interest
          L12_2 = L12_2[L10_2]
          L12_2[L11_2] = true
        else
          L10_2 = string
          L10_2 = L10_2.find
          L11_2 = L8_2
          L12_2 = "_chest_"
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L11_2 = L8_2
            L10_2 = L8_2.match
            L12_2 = "^island_(%d+)_chest_(%d+)$"
            L10_2, L11_2 = L10_2(L11_2, L12_2)
            L12_2 = tonumber
            L13_2 = L10_2
            L12_2 = L12_2(L13_2)
            L10_2 = L12_2
            L12_2 = tonumber
            L13_2 = L11_2
            L12_2 = L12_2(L13_2)
            L11_2 = L12_2
            L12_2 = L4_2.chests
            L12_2 = L12_2[L10_2]
            if not L12_2 then
              L12_2 = L4_2.chests
              L13_2 = {}
              L12_2[L10_2] = L13_2
            end
            L12_2 = L4_2.chests
            L12_2 = L12_2[L10_2]
            L12_2[L11_2] = true
          else
            L10_2 = string
            L10_2 = L10_2.find
            L11_2 = L8_2
            L12_2 = "_money_"
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              L11_2 = L8_2
              L10_2 = L8_2.match
              L12_2 = "^island_(%d+)_money_(%d+)$"
              L10_2, L11_2 = L10_2(L11_2, L12_2)
              L12_2 = tonumber
              L13_2 = L10_2
              L12_2 = L12_2(L13_2)
              L10_2 = L12_2
              L12_2 = tonumber
              L13_2 = L11_2
              L12_2 = L12_2(L13_2)
              L11_2 = L12_2
              L12_2 = L4_2.collectable
              L12_2 = L12_2[L10_2]
              if not L12_2 then
                L12_2 = L4_2.collectable
                L13_2 = {}
                L12_2[L10_2] = L13_2
              end
              L12_2 = L4_2.collectable
              L12_2 = L12_2[L10_2]
              L12_2[L11_2] = true
            end
          end
        end
      end
    end
  end
  L1_2.complete = L4_2
  return L1_2
end

L3_1.get_progress_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.initial_world_heroes
  L3_2 = L3_2.by_no_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L1_2[L7_2] = 1
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.tutor_pack
  L3_2 = L2_2
  L2_2 = L2_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_action_extra_data
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.hero_id
    if L4_2 then
      L4_2 = L3_2.hero_id
      L1_2[L4_2] = 3
    end
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.tutor_multy_pack
  L5_2 = L4_2
  L4_2 = L4_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.get_action_extra_data
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L5_2.heroes
    if L6_2 then
      L6_2 = ipairs
      L7_2 = L5_2.heroes
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L1_2[L10_2] = 2
      end
    end
  end
  return L1_2
end

L3_1.get_all_accessible_heroes = L4_1
return L3_1
