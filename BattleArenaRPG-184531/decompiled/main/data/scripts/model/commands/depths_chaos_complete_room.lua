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
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.point_id = L8_1
L8_1 = {}
L8_1.type = "string"
L7_1.room_type = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.room_id = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.optional = true
L7_1.variant_id = L8_1
L8_1 = {}
L8_1.type = "table"
L7_1.log = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_complete_room"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.args
  L3_2 = L3_2.point_id
  L4_2 = A0_2.args
  L4_2 = L4_2.room_id
  L5_2 = A0_2.args
  L5_2 = L5_2.room_type
  L6_2 = {}
  A0_2.rewards = L6_2
  L6_2 = {}
  A0_2.chests = L6_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.depths_chaos_map
  L7_2 = L6_2[L3_2]
  L8_2 = A0_2.args
  L8_2 = L8_2.log
  L9_2 = L7_2.start_id
  L11_2 = L7_2
  L10_2 = L7_2.get_complete_rooms
  L10_2, L11_2 = L10_2(L11_2)
  L12_2 = L11_2[L4_2]
  if L12_2 then
    L12_2 = A0_2.throw
    L13_2 = "wrong room"
    L12_2(L13_2)
  end
  L13_2 = L7_2
  L12_2 = L7_2.dump_current_room
  L14_2 = L4_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2.type
  L14_2 = nil
  if L13_2 ~= L5_2 then
    L15_2 = A0_2.throw
    L16_2 = "wrong room type"
    L15_2(L16_2)
  end
  L15_2 = L8_2.seed
  if L15_2 then
    L15_2 = L8_2.seed
    if L15_2 == L9_2 then
      goto lbl_57
    end
  end
  L15_2 = A0_2.throw
  L16_2 = "invalid seed"
  L17_2 = {}
  L17_2.expected = L9_2
  L18_2 = L8_2.seed
  L17_2.actual = L18_2
  L15_2(L16_2, L17_2)
  ::lbl_57::
  L15_2 = L6_1.verify_log
  L16_2 = A0_2
  L17_2 = A1_2
  L18_2 = L3_2
  L19_2 = A1_2.exec_time
  L15_2(L16_2, L17_2, L18_2, L19_2)
  L15_2 = A1_2.ds
  L15_2 = L15_2.depths_chaos_squad
  L16_2 = L15_2
  L15_2 = L15_2.save_units_state
  L17_2 = A1_2
  L18_2 = L8_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = "complete_"
  L16_2 = L5_2
  L17_2 = "_room"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L15_2 = A0_2[L15_2]
  if L15_2 then
    L15_2 = "complete_"
    L16_2 = L5_2
    L17_2 = "_room"
    L15_2 = L15_2 .. L16_2 .. L17_2
    L15_2 = A0_2[L15_2]
    L16_2 = A0_2
    L17_2 = A1_2
    L15_2(L16_2, L17_2)
  end
  L15_2 = L6_1.add_exp_for_monsters
  L16_2 = A0_2
  L17_2 = A1_2
  L18_2 = L7_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = L6_1.add_crystals
  L16_2 = A0_2
  L17_2 = A1_2
  L18_2 = A0_2.args
  L18_2 = L18_2.log
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = L7_2
  L15_2 = L7_2.complete_room
  L17_2 = A1_2
  L18_2 = L4_2
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = A0_2
  L15_2 = A0_2.emmit_quest_event
  L17_2 = "depths_chaos_complete_room"
  L15_2(L16_2, L17_2)
  L16_2 = L7_2
  L15_2 = L7_2.is_completed
  L15_2 = L15_2(L16_2)
  if L15_2 then
    L16_2 = L7_2
    L15_2 = L7_2.get_complete_rating
    L15_2 = L15_2(L16_2)
    if L15_2 and 0 < L15_2 then
      L16_2 = A1_2.ds
      L16_2 = L16_2.depths_chaos
      L18_2 = L6_2
      L17_2 = L6_2.get_battle_mult
      L17_2 = L17_2(L18_2)
      L19_2 = L16_2
      L18_2 = L16_2.get_scores_modifier
      L20_2 = A1_2.exec_time
      L18_2 = L18_2(L19_2, L20_2)
      L18_2 = L18_2 * L17_2
      L15_2 = L15_2 * L18_2
      A0_2.depths_chaos_top_points = L15_2
      L19_2 = A1_2.ds
      L19_2 = L19_2.depths_chaos
      L19_2 = L19_2.state
      L19_2 = L19_2.season_id
      A0_2.season_id = L19_2
      L19_2 = A1_2.ds
      L19_2 = L19_2.depths_chaos
      L19_2 = L19_2.state
      L19_2 = L19_2.group_id
      A0_2.league = L19_2
      L20_2 = L6_2
      L19_2 = L6_2.on_add_top_scores
      L21_2 = L15_2
      L22_2 = A1_2
      L19_2(L20_2, L21_2, L22_2)
    end
    L17_2 = A0_2
    L16_2 = A0_2.emmit_quest_event
    L18_2 = "depths_chaos_complete_stage"
    L16_2(L17_2, L18_2)
    L16_2 = L7_2.quality
    if L16_2 == 2 then
      L17_2 = A0_2
      L16_2 = A0_2.emmit_quest_event
      L18_2 = "depths_chaos_complete_hard_stage"
      L16_2(L17_2, L18_2)
    else
      L16_2 = L7_2.quality
      if L16_2 == 3 then
        L17_2 = A0_2
        L16_2 = A0_2.emmit_quest_event
        L18_2 = "depths_chaos_complete_expert_stage"
        L16_2(L17_2, L18_2)
      end
    end
  end
  L15_2 = ipairs
  L16_2 = A0_2.rewards
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L21_2 = A0_2
    L20_2 = A0_2.add_item
    L22_2 = A1_2
    L23_2 = L19_2
    L24_2 = {}
    L20_2(L21_2, L22_2, L23_2, L24_2)
  end
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L6_1.get_point_battle_data
  L4_2 = A1_2.ds
  L5_2 = tonumber
  L6_2 = A2_2.key
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.killed_monsters
  if not L4_2 then
    L4_2 = 0
  end
  if 0 < L4_2 then
    L5_2 = L3_2.exp_reward
    L5_2 = L4_2 * L5_2
    L6_2 = A1_2.ds
    L6_2 = L6_2.depths_chaos
    L7_2 = L6_2
    L6_2 = L6_2.add_team_exp
    L8_2 = L5_2
    L9_2 = A0_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A1_2
    L6_2 = A1_2.emmit_event
    L8_2 = {}
    L8_2.name = "depths_chaos_killed_monsters"
    L8_2.count = L4_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.emmit_quest_event
    L8_2 = "depths_chaos_killed_monsters"
    L9_2 = {}
    L9_2.count = L4_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L6_1.add_exp_for_monsters = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos_map
  L5_2 = L4_2[A2_2]
  L6_2 = L6_1.get_point_battle_data
  L7_2 = A1_2.ds
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.dump
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.quality
  L9_2 = L7_2.rooms
  L9_2 = #L9_2
  L10_2 = L6_2.params
  L10_2 = L10_2.by_num
  L11_2 = L8_2 or L11_2
  if not L8_2 then
    L11_2 = 0
  end
  L10_2 = L10_2[L11_2]
  L11_2 = L5_1
  L12_2 = L4_2.state
  L12_2 = L12_2.generate_seed
  L13_2 = 1234 * A2_2
  L12_2 = L12_2 + L13_2
  L11_2 = L11_2(L12_2)
  L13_2 = L11_2
  L12_2 = L11_2.random
  L14_2 = 1
  L15_2 = L2_1.depths_chaos_map_islands_config
  L15_2 = L15_2.by_id_sorted
  L15_2 = #L15_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = L2_1.depths_chaos_map_islands_config
  L13_2 = L13_2.by_id
  L13_2 = L13_2[L12_2]
  L14_2 = 0
  L15_2 = 0
  L16_2 = L2_1.depths_chaos_battle_collectables
  L16_2 = L16_2.by_type
  L16_2 = L16_2.crystal
  L17_2 = #L16_2
  L17_2 = L16_2[L17_2]
  L17_2 = L17_2.max_hp
  L18_2 = L2_1.depths_chaos_map_configs
  L18_2 = L18_2.by_type
  L18_2 = L18_2.common
  L19_2 = L2_1.depths_chaos_map_configs
  L19_2 = L19_2.by_type
  L19_2 = L19_2.boss
  L20_2 = L5_2.battle_type
  if L20_2 then
    L20_2 = L5_2.battle_type
    L20_2 = L20_2 ~= 0
  end
  L21_2 = 0
  L23_2 = L4_2
  L22_2 = L4_2.get_battle_mult
  L22_2 = L22_2(L23_2)
  L23_2 = A1_2.ds
  L23_2 = L23_2.depths_chaos
  L24_2 = L23_2
  L23_2 = L23_2.get_coins_modifier
  L25_2 = A1_2.exec_time
  L23_2 = L23_2(L24_2, L25_2)
  L23_2 = L23_2 * L22_2
  L24_2 = 0
  L25_2 = ipairs
  L26_2 = L2_1.depths_chaos_room_enemies_variants
  L26_2 = L26_2.by_id_sorted
  L25_2, L26_2, L27_2 = L25_2(L26_2)
  for L28_2, L29_2 in L25_2, L26_2, L27_2 do
    L30_2 = 0
    L31_2 = ipairs
    L32_2 = L29_2.enemies
    L31_2, L32_2, L33_2 = L31_2(L32_2)
    for L34_2, L35_2 in L31_2, L32_2, L33_2 do
      L36_2 = L35_2.count
      L30_2 = L30_2 + L36_2
    end
    if L24_2 < L30_2 then
      L24_2 = L30_2
    end
  end
  L25_2 = ipairs
  L26_2 = L13_2.islands
  L26_2 = L26_2.by_id_sorted
  L25_2, L26_2, L27_2 = L25_2(L26_2)
  for L28_2, L29_2 in L25_2, L26_2, L27_2 do
    L30_2 = L4_2.state
    L30_2 = L30_2.generate_seed
    L30_2 = L30_2 + A2_2
    L30_2 = L30_2 + L28_2
    L31_2 = L5_1
    L32_2 = L30_2
    L31_2 = L31_2(L32_2)
    L32_2 = L29_2.is_poi
    if L32_2 then
      L21_2 = L21_2 + 1
    end
    L33_2 = L31_2
    L32_2 = L31_2.random
    L34_2 = 1
    L35_2 = #L18_2
    L32_2 = L32_2(L33_2, L34_2, L35_2)
    L32_2 = L18_2[L32_2]
    if L20_2 and L21_2 == 1 then
      L32_2 = L19_2[1]
    end
    L33_2 = L32_2.crystal
    L33_2 = #L33_2
    L34_2 = 1
    L35_2 = L33_2
    L36_2 = 1
    for L37_2 = L34_2, L35_2, L36_2 do
      L38_2 = L17_2 * L23_2
      L14_2 = L14_2 + L38_2
    end
    L34_2 = L10_2.level_from
    L35_2 = L10_2.level_to
    L37_2 = L31_2
    L36_2 = L31_2.random
    L38_2 = L34_2 or L38_2
    if not L34_2 then
      L38_2 = 1
    end
    L39_2 = L35_2 or L39_2
    if not L35_2 then
      L39_2 = 1
    end
    L36_2 = L36_2(L37_2, L38_2, L39_2)
    L37_2 = L32_2.packs
    if L37_2 then
      L37_2 = L29_2.is_poi
      if L20_2 then
        L37_2 = true
      end
      if L37_2 then
        L38_2 = 5
        L15_2 = L15_2 + L38_2
      else
        L38_2 = ipairs
        L39_2 = L32_2.packs
        L39_2 = L39_2.by_id_sorted
        L38_2, L39_2, L40_2 = L38_2(L39_2)
        for L41_2, L42_2 in L38_2, L39_2, L40_2 do
          L15_2 = L15_2 + L24_2
        end
      end
    end
    if L9_2 <= L21_2 then
      break
    end
  end
  L25_2 = ipairs
  L26_2 = L7_2.rooms
  L25_2, L26_2, L27_2 = L25_2(L26_2)
  for L28_2, L29_2 in L25_2, L26_2, L27_2 do
    if L29_2 == "arena" then
      L30_2 = L7_2.quality
      L31_2 = L2_1.depths_chaos_battle_arena
      L31_2 = L31_2.by_id
      L31_2 = L31_2[L30_2]
      if not L31_2 then
        L31_2 = L2_1.depths_chaos_battle_arena
        L31_2 = L31_2.by_id
        L31_2 = L31_2[1]
      end
      L32_2 = L31_2.waves
      L33_2 = L31_2.mobs
      L32_2 = L32_2 * L33_2
      L15_2 = L15_2 + L32_2
    end
  end
  L25_2 = A0_2.args
  L25_2 = L25_2.log
  L25_2 = L25_2.crystals_collected
  if L25_2 then
    L25_2 = A0_2.assert
    L26_2 = A0_2.args
    L26_2 = L26_2.log
    L26_2 = L26_2.crystals_collected
    L26_2 = L14_2 >= L26_2
    L27_2 = "crystals_collected number invalid"
    L28_2 = {}
    L28_2.expected = L14_2
    L29_2 = A0_2.args
    L29_2 = L29_2.log
    L29_2 = L29_2.crystals_collected
    L28_2.log = L29_2
    L25_2(L26_2, L27_2, L28_2)
  end
  L25_2 = A0_2.args
  L25_2 = L25_2.log
  L25_2 = L25_2.killed_monsters
  if L25_2 then
    L25_2 = A0_2.assert
    L26_2 = A0_2.args
    L26_2 = L26_2.log
    L26_2 = L26_2.killed_monsters
    L26_2 = L15_2 >= L26_2
    L27_2 = "killed_monsters number invalid"
    L28_2 = {}
    L28_2.expected = L15_2
    L29_2 = A0_2.args
    L29_2 = L29_2.log
    L29_2 = L29_2.killed_monsters
    L28_2.log = L29_2
    L25_2(L26_2, L27_2, L28_2)
  end
end

L6_1.verify_log = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = L2_2.crystals_collected
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.rewards
    L5_2 = {}
    L6_2 = L4_1.reward_type
    L6_2 = L6_2.depths_chaos_coins
    L5_2.type = L6_2
    L6_2 = L2_2.crystals_collected
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.emmit_event
    L5_2 = {}
    L5_2.name = "depths_chaos_add_crystals"
    L6_2 = L2_2.crystals_collected
    L5_2.count = L6_2
    L3_2(L4_2, L5_2)
  end
end

L6_1.add_crystals = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2.depths_chaos_map
  L4_2 = A0_2.depths_chaos
  L5_2 = L3_2[A1_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_def
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.line
  L8_2 = L2_1.depths_chaos_battle_generate
  L8_2 = L8_2.by_type_sorted
  L8_2 = L8_2.room_battle
  L9_2 = L8_2[1]
  L10_2 = L3_2.state
  L10_2 = L10_2.stage
  L11_2 = L9_2.level
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L10_2]
  if not L11_2 then
    L12_2 = L9_2.level
    L12_2 = L12_2.by_id_sorted
    L10_2 = #L12_2
    L12_2 = L9_2.level
    L12_2 = L12_2.by_id
    L11_2 = L12_2[L10_2]
  end
  L12_2 = L11_2.generate_config
  L13_2 = L12_2[L7_2]
  L14_2 = assert
  L15_2 = L2_1.depths_chaos_room_enemy_generate
  L15_2 = L15_2.by_id
  L15_2 = L15_2[L13_2]
  L14_2 = L14_2(L15_2)
  L16_2 = L4_2
  L15_2 = L4_2.get_exp_modifier
  L17_2 = A2_2
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = setmetatable
  L17_2 = {}
  L18_2 = L14_2.exp_reward
  L18_2 = L18_2 * L15_2
  L17_2.exp_reward = L18_2
  L18_2 = {}
  L18_2.__index = L14_2
  return L16_2(L17_2, L18_2)
end

L6_1.get_point_battle_data = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.args
  L2_2 = L2_2.variant_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_map
  L4_2 = A0_2.args
  L4_2 = L4_2.point_id
  L5_2 = A0_2.args
  L5_2 = L5_2.room_id
  L6_2 = L3_2[L4_2]
  L8_2 = L6_2
  L7_2 = L6_2.get_room_buffs
  L9_2 = L5_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L0_1.is_element_in_table
  L10_2 = L7_2
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "wrong buff"
    L9_2(L10_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.emmit_quest_event
  L11_2 = "depths_chaos_complete_buff"
  L9_2(L10_2, L11_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.depths_chaos_battle_buffs
  L10_2 = L9_2
  L9_2 = L9_2.choose_buff
  L11_2 = L2_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
end

L6_1.complete_buff_room = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.args
  L2_2 = L2_2.variant_id
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "depths_chaos choose mercenary - skip use"
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_map
  L4_2 = A0_2.args
  L4_2 = L4_2.point_id
  L5_2 = A0_2.args
  L5_2 = L5_2.room_id
  L6_2 = L3_2[L4_2]
  L8_2 = L6_2
  L7_2 = L6_2.get_room_mercenary
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.is_element_in_table
  L9_2 = L7_2
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L8_2 = A0_2.throw
    L9_2 = "wrong mercenary"
    L8_2(L9_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.depths_chaos_squad
  L9_2 = L8_2
  L8_2 = L8_2.get_squad
  L8_2 = L8_2(L9_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.depths_chaos_mercenary
  L11_2 = L9_2
  L10_2 = L9_2.get_all
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.is_element_in_table
  L12_2 = L8_2
  L13_2 = L2_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "unit already in squad"
    L11_2(L12_2)
  end
  L11_2 = L0_1.is_element_in_table
  L12_2 = L10_2
  L13_2 = L2_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "unit already in mercenary"
    L11_2(L12_2)
  end
  L12_2 = A0_2
  L11_2 = A0_2.emmit_quest_event
  L13_2 = "depths_chaos_hire_mercenary"
  L11_2(L12_2, L13_2)
  L11_2 = L9_2[L2_2]
  L12_2 = L11_2
  L11_2 = L11_2.set_data
  L11_2(L12_2)
end

L6_1.complete_hire_room = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_map
  L5_2 = L3_2
  L4_2 = L3_2.get_battle_mult
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.get_coins_modifier
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 * L4_2
  A0_2.depths_chaos_coins_mult = L5_2
  L6_2 = A0_2.args
  L6_2 = L6_2.point_id
  L7_2 = L3_2[L6_2]
  L9_2 = L7_2
  L8_2 = L7_2.get_chest
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.pvp_arena
  L10_2 = L9_2
  L9_2 = L9_2.get_current_league
  L11_2 = A1_2.exec_time
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  L11_2 = L2_1.pvp_arena_leagues
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L9_2]
  if L11_2 then
    L12_2 = L11_2.chest_level
    L10_2 = L12_2 or L10_2
    if not L12_2 then
    end
  end
  L12_2 = 1
  L13_2 = L8_2.count
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L3_1.generate
    L17_2 = A1_2
    L18_2 = {}
    L19_2 = L8_2.tag
    L18_2.type = L19_2
    L18_2.level = L10_2
    L18_2.mechanics = "depths_chaos"
    L19_2 = A0_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = {}
    L18_2 = L8_2.tag
    L17_2.type = L18_2
    L17_2.level = L10_2
    L17_2.rewards = L16_2
    L18_2 = ipairs
    L19_2 = L16_2
    L18_2, L19_2, L20_2 = L18_2(L19_2)
    for L21_2, L22_2 in L18_2, L19_2, L20_2 do
      L23_2 = L22_2.type
      L24_2 = L4_1.reward_type
      L24_2 = L24_2.depths_chaos_coins
      if L23_2 == L24_2 then
        L23_2 = L22_2.amount
        L23_2 = L23_2 * L5_2
        L22_2.amount = L23_2
      end
    end
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = A0_2.chests
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = ipairs
    L19_2 = L16_2 or L19_2
    if not L16_2 then
      L19_2 = {}
    end
    L18_2, L19_2, L20_2 = L18_2(L19_2)
    for L21_2, L22_2 in L18_2, L19_2, L20_2 do
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = A0_2.rewards
      L25_2 = L22_2
      L23_2(L24_2, L25_2)
    end
  end
end

L6_1.complete_chest_room = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_squad
  L4_2 = A0_2.args
  L4_2 = L4_2.point_id
  L5_2 = {}
  L6_2 = A0_2.args
  L6_2 = L6_2.log
  L7_2 = ipairs
  L8_2 = L6_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.unit_type
    L13_2 = L4_1.unit_type
    L13_2 = L13_2.pet
    if L12_2 ~= L13_2 then
      L12_2 = L11_2.is_dead
      if L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L5_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L5_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L2_2[L4_2]
  L9_2 = L7_2
  L8_2 = L7_2.get_room_bonfire
  L8_2, L9_2 = L8_2(L9_2)
  L10_2 = L0_1.ifind
  L11_2 = L9_2
  
  function L12_2(A0_3)
    local L1_3
    L1_3 = A0_3.type
    L1_3 = L1_3 == "reborn"
    return L1_3
  end
  
  L10_2, L11_2 = L10_2(L11_2, L12_2)
  L12_2 = L11_2 or L12_2
  if not L11_2 then
    L12_2 = {}
  end
  L12_2 = L12_2.value
  if not L12_2 then
    L12_2 = 0
  end
  L13_2 = {}
  A0_2.reborn_units = L13_2
  L13_2 = 1
  L14_2 = L12_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = L5_2[L16_2]
    if L17_2 then
      L18_2 = L3_2
      L17_2 = L3_2.apply_bonfire_used_reborn
      L19_2 = A1_2
      L20_2 = L5_2[L16_2]
      L21_2 = A0_2
      L17_2(L18_2, L19_2, L20_2, L21_2)
    else
      break
    end
  end
  L13_2 = #L5_2
  L13_2 = L12_2 - L13_2
  if L13_2 < 0 then
    L13_2 = 0
  end
  if 0 < L13_2 then
    L15_2 = L3_2
    L14_2 = L3_2.apply_bonfire_reborn
    L16_2 = L13_2
    L17_2 = A0_2
    L14_2(L15_2, L16_2, L17_2)
  end
  L14_2 = L0_1.ifind
  L15_2 = L9_2
  
  function L16_2(A0_3)
    local L1_3
    L1_3 = A0_3.type
    L1_3 = L1_3 == "hp"
    return L1_3
  end
  
  L14_2, L15_2 = L14_2(L15_2, L16_2)
  L16_2 = L0_1.ifind
  L17_2 = L9_2
  
  function L18_2(A0_3)
    local L1_3
    L1_3 = A0_3.type
    L1_3 = L1_3 == "energy"
    return L1_3
  end
  
  L16_2, L17_2 = L16_2(L17_2, L18_2)
  L19_2 = L3_2
  L18_2 = L3_2.apply_bonfire_health
  L20_2 = A1_2
  L21_2 = L15_2 or L21_2
  if not L15_2 then
    L21_2 = {}
  end
  L21_2 = L21_2.value
  if not L21_2 then
    L21_2 = 0
  end
  L18_2(L19_2, L20_2, L21_2)
  L19_2 = L3_2
  L18_2 = L3_2.apply_bonfire_energy
  L20_2 = A1_2
  L21_2 = L17_2 or L21_2
  if not L17_2 then
    L21_2 = {}
  end
  L21_2 = L21_2.value
  if not L21_2 then
    L21_2 = 0
  end
  L18_2(L19_2, L20_2, L21_2)
  L19_2 = A0_2
  L18_2 = A0_2.emmit_quest_event
  L20_2 = "depths_chaos_complete_bonfire"
  L18_2(L19_2, L20_2)
  L18_2 = L0_1.ifind
  L19_2 = L9_2
  
  function L20_2(A0_3)
    local L1_3
    L1_3 = A0_3.type
    L1_3 = L1_3 == "coins"
    return L1_3
  end
  
  L18_2, L19_2 = L18_2(L19_2, L20_2)
  if L19_2 then
    L21_2 = L2_2
    L20_2 = L2_2.get_battle_mult
    L20_2 = L20_2(L21_2)
    L21_2 = A1_2.ds
    L21_2 = L21_2.depths_chaos
    L22_2 = L21_2
    L21_2 = L21_2.get_coins_modifier
    L23_2 = A1_2.exec_time
    L21_2 = L21_2(L22_2, L23_2)
    L21_2 = L21_2 * L20_2
    L22_2 = table
    L22_2 = L22_2.insert
    L23_2 = A0_2.rewards
    L24_2 = {}
    L25_2 = L4_1.reward_type
    L25_2 = L25_2.depths_chaos_coins
    L24_2.type = L25_2
    L25_2 = L19_2.value
    if not L25_2 then
      L25_2 = 0
    end
    L25_2 = L25_2 * L21_2
    L24_2.amount = L25_2
    L22_2(L23_2, L24_2)
  end
end

L6_1.complete_bonfire_room = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_battle_shop
  L5_2 = L3_2
  L4_2 = L3_2.forget_last_point
  L4_2(L5_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.point_id
  L4_2 = L2_2[L4_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_rooms_by_type
  L7_2 = "shop"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.args
    L11_2 = L11_2.room_id
    if L10_2 > L11_2 then
      L12_2 = L3_2
      L11_2 = L3_2.generate_items
      L13_2 = A1_2
      L14_2 = L4_2
      L11_2(L12_2, L13_2, L14_2)
      break
    end
  end
end

L6_1.complete_shop_room = L7_1
return L6_1
