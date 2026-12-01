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
L5_1.bot_id = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.is_enum = "battle_result_code"
L5_1.result_code = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.log = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_pvp_battle_traning_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A0_2.args
  L5_2 = L5_2.log
  L5_2 = L5_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = 3
  if 1 < L3_2 then
    L4_2 = 1
  elseif L3_2 == 1 then
    L4_2 = 2
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.pvp_arena_chests
  L6_2 = L5_2
  L5_2 = L5_2.has_empty_slot
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = assert
    L6_2 = L2_1.pvp_arena_chest_types
    L6_2 = L6_2.by_id
    L6_2 = L6_2[0]
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2.id
    A0_2.chest_reward_id = L6_2
    L6_2 = A1_2.ds
    L6_2 = L6_2.pvp_arena_chests
    L7_2 = L6_2
    L6_2 = L6_2.add_chest
    L8_2 = L5_2.id
    L9_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L6_2.level = 1
    L7_2 = 1
    L8_2 = tonumber
    L9_2 = L6_2.key
    L8_2 = L8_2(L9_2)
    A0_2.chest_index = L8_2
    A0_2.chest_level = L7_2
    A0_2.chest_league = 0
  end
end

L4_1.add_rewards = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.assert
    L9_2 = L7_2.unit_id
    L10_2 = "unit id not defined"
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.assert
    L9_2 = L2_1.units
    L9_2 = L9_2.by_id
    L10_2 = L7_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = "unknown hero"
    L11_2 = {}
    L12_2 = L7_2.id
    L11_2.hero_id = L12_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L7_2.type
    L10_2 = L3_1.unit_type
    L10_2 = L10_2.pet
    L9_2 = L9_2 == L10_2
    if L9_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.pets
      L11_2 = L8_2.id
      L10_2 = L10_2[L11_2]
      if L10_2 then
        goto lbl_41
      end
    end
    L10_2 = A1_2.ds
    L10_2 = L10_2.heroes
    L11_2 = L8_2.id
    L10_2 = L10_2[L11_2]
    ::lbl_41::
    L11_2 = A0_2.assert
    L12_2 = L10_2.level
    if L12_2 then
      L12_2 = L10_2.level
      L12_2 = 0 < L12_2
    end
    L13_2 = "locked hero"
    L14_2 = {}
    L15_2 = L7_2.id
    L14_2.hero_id = L15_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = {}
    L12_2 = L8_2.id
    L11_2.id = L12_2
    L11_2.def = L8_2
    L11_2.hero = L10_2
    L12_2 = L7_2.unit_id
    L11_2.unit_id = L12_2
    L11_2.live = true
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L2_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = L7_2.unit_id
    L2_2[L12_2] = L11_2
  end
  L3_2 = A0_2.args
  L3_2 = L3_2.result_code
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.win
  if L3_2 == L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.add_rewards
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = A1_2.ds
    L3_2 = L3_2.user
    L3_2 = L3_2.pvp_arena
    L4_2 = A1_2.ds
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L4_2 = L4_2.training_progress
    L4_2 = L4_2 + 1
    L3_2.training_progress = L4_2
    L3_2 = L2_1.pvp_arena_bots
    L3_2 = L3_2.by_id
    L4_2 = A1_2.ds
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L4_2 = L4_2.training_progress
    L4_2 = L4_2 + 1
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = A1_2.ds
      L3_2 = L3_2.user
      L3_2 = L3_2.pvp_arena
      L4_2 = L3_2
      L3_2 = L3_2.set_league
      L5_2 = 1
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A1_2.ds
      L4_2 = L4_2.trophy_road
      L5_2 = L4_2
      L4_2 = L4_2.need_first_start
      L6_2 = A1_2.exec_time
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L4_2 = A1_2.ds
        L4_2 = L4_2.trophy_road
        L5_2 = L4_2
        L4_2 = L4_2.get_current
        L6_2 = A1_2.exec_time
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = A1_2.ds
        L5_2 = L5_2.trophy_road
        L6_2 = L5_2
        L5_2 = L5_2.start_season
        L7_2 = A1_2.exec_time
        L8_2 = L4_2
        L5_2(L6_2, L7_2, L8_2)
      end
      L5_2 = A1_2
      L4_2 = A1_2.emmit_event
      L6_2 = {}
      L6_2.name = "pvp_arena_league_change"
      L6_2.start_leaguie = 0
      L6_2.first_time = L3_2
      L4_2(L5_2, L6_2)
      if L3_2 then
        L4_2 = ipairs
        L5_2 = L2_1.pvp_arena_leagues
        L5_2 = L5_2.by_id
        L5_2 = L5_2[1]
        L5_2 = L5_2.open_rewards
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L10_2 = A0_2
          L9_2 = A0_2.add_item
          L11_2 = A1_2
          L12_2 = L8_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.emmit_quest_event
    L5_2 = "event_pvp_arena_battle_win"
    L6_2 = {}
    L7_2 = A0_2.args
    L7_2 = L7_2.result_code
    L6_2.id = L7_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.emmit_quest_event
  L5_2 = "event_pvp_arena_battle_end"
  L6_2 = {}
  L7_2 = A0_2.args
  L7_2 = L7_2.result_code
  L6_2.id = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.execute_impl = L5_1
return L4_1
