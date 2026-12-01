local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.dungeon_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "scenes.dungeon_battle_scene"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "battle.headless_battle"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)
L6_1 = L4_1.get_stat_data
L5_1.get_stat_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.mechanics = "dungeon"
  A0_2.data = A1_2
  A0_2.battle = A0_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_units_data
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.dungeon
  L5_2 = L3_1.create
  L6_2 = L1_1.instance
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.setup_battle
  L9_2 = L4_2
  L8_2 = L4_2.get_level_def
  L8_2, L9_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.init_left_camp
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.init_right_camp
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  A0_2.model = L5_2
end

L5_1.init_battle = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.dungeon_heroes
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  return L2_2(L3_2)
end

L5_1.dump_unit = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_end
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.on_end = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.data
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = nil
    L9_2 = L7_2.type
    L10_2 = L2_1.unit_type
    L10_2 = L10_2.hero
    if L9_2 ~= L10_2 then
      L9_2 = L7_2.type
      L10_2 = L2_1.unit_type
      L10_2 = L10_2.pet
      if L9_2 ~= L10_2 then
        goto lbl_22
      end
    end
    L10_2 = A0_2
    L9_2 = A0_2.dump_unit
    L11_2 = L7_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
    ::lbl_22::
    if L8_2 then
      L9_2 = L7_2.type
      L8_2.type = L9_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.dungeon
  L5_2 = L3_2
  L4_2 = L3_2.get_opponent_def
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = pairs
  L7_2 = L4_2.mobs
  L7_2 = L7_2.by_id
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = {}
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L14_2 = L10_2.is_boss
    L13_2.is_boss = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L3_1
  L7_2 = L6_2
  L6_2 = L6_2.get_bot_list
  L8_2 = L5_2
  L9_2 = L1_1.instance
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.is_dead
    if not L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L2_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L5_1.get_units_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.get_log
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.heroes
  L2_2 = #L2_2
  L3_2 = ipairs
  L4_2 = L1_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if L8_2 then
      L2_2 = L2_2 - 1
    end
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = A0_2.model
  L6_2 = L5_2
  L5_2 = L5_2.get_result_status_for_stats
  L7_2 = true
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.merge
  L7_2 = L5_1.get_stat_data
  L7_2 = L7_2()
  L8_2 = {}
  L8_2.count = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L5_1.stat_end = L6_1
return L5_1
