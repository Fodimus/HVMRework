local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "paragon_restart"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1
L7_1 = {}
L8_1 = {}
L8_1.type = "table"
L7_1.data = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.optional = true
L7_1.difficulty = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L3_2 = assert
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.check_area_unlock
  L6_2 = "paragon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "try use locked mechanic"
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_bought_resets
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_lost_resets
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2 + L3_2
  if L5_2 < 1 then
    L5_2 = A0_2.throw
    L6_2 = "cannot restart paragon anymore today"
    L5_2(L6_2)
  end
  if 0 < L3_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.paragon
    L6_2 = L5_2
    L5_2 = L5_2.add_bought_resets
    L7_2 = -1
    L5_2(L6_2, L7_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.free_restart
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.save_opponents
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.exec_time
  L6_2 = L2_2.info
  L6_2 = L6_2.last_restart_at
  if L5_2 > L6_2 then
    L5_2 = L2_2.info
    L6_2 = A1_2.exec_time
    L5_2.last_restart_at = L6_2
  end
  L6_2 = L2_2
  L5_2 = L2_2.set_difficulty
  L7_2 = A0_2.args
  L7_2 = L7_2.difficulty
  L5_2(L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.update_generated_time
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.update_last_action_time
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.reset_road
  L5_2(L6_2)
  L5_2 = L2_2.info
  L5_2.hero_resets = 0
  L5_2 = L2_2.info
  L5_2.hero_resets_reset_at = 0
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_resets
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_bonus_resets
  L4_2 = L4_2(L5_2)
  if 0 < L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.add_bonus_resets
    L7_2 = -1
    L5_2(L6_2, L7_2)
  else
    L3_2 = L3_2 + 1
  end
  L5_2 = L2_2.info
  L5_2.restarts = L3_2
end

L6_1.free_restart = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A2_2]
  L4_2 = A0_2[A1_2]
  A0_2[A2_2] = L4_2
  A0_2[A1_2] = L3_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = #A0_2
  while 0 < L2_2 do
    L4_2 = A1_2
    L3_2 = A1_2.random
    L5_2 = 1
    L6_2 = #A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L7_1
    L5_2 = A0_2
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2(L5_2, L6_2, L7_2)
    L2_2 = L2_2 - 1
  end
  return A0_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L3_2 = A0_2.args
  L3_2 = L3_2.data
  L3_2 = #L3_2
  L4_2 = L3_1.paragon_common_enemy
  L5_2 = L3_1.paragon_rare_enemy
  L4_2 = L4_2 + L5_2
  if L3_2 ~= L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong enemy count"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.paragon_stages
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.opponent_uid
    L12_2 = A1_2.data_storage
    L13_2 = L12_2
    L12_2 = L12_2.remove_key
    L14_2 = "paragon_opponent_"
    L15_2 = tostring
    L16_2 = L11_2
    L15_2 = L15_2(L16_2)
    L14_2 = L14_2 .. L15_2
    L12_2(L13_2, L14_2)
  end
  L6_2 = A1_2.data_storage
  L7_2 = L6_2
  L6_2 = L6_2.remove_key
  L8_2 = "paragon_stages"
  L6_2(L7_2, L8_2)
  L6_2 = A1_2.data_storage
  L7_2 = L6_2
  L6_2 = L6_2.remove_key
  L8_2 = "paragon_heroes"
  L6_2(L7_2, L8_2)
  L6_2 = {}
  L7_2 = 1
  L8_2 = L3_1.paragon_common_enemy
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = {}
    L12_2 = L3_1.paragon_opponent_type
    L12_2 = L12_2.common
    L11_2.type = L12_2
    L6_2[L10_2] = L11_2
  end
  L7_2 = 1
  L8_2 = L3_1.paragon_rare_enemy
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_1.paragon_common_enemy
    L11_2 = L11_2 + L10_2
    L12_2 = {}
    L13_2 = L3_1.paragon_opponent_type
    L13_2 = L13_2.rare
    L12_2.type = L13_2
    L6_2[L11_2] = L12_2
  end
  L7_2 = L6_2[1]
  L7_2.stay_ideal = true
  L7_2 = L6_2[2]
  L7_2.stay_ideal = true
  L7_2 = L3_1.paragon_common_enemy
  L7_2 = L7_2 + 1
  L7_2 = L6_2[L7_2]
  L7_2.stay_ideal = true
  L8_2 = L2_2
  L7_2 = L2_2.get_seed
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_1
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = L8_1
  L10_2 = L6_2
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L6_2 = L9_2
  L9_2 = {}
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L3_1.valid_stone_tags
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L9_2[L14_2] = L15_2
    L10_2[L14_2] = L15_2
  end
  L11_2 = ipairs
  L12_2 = A0_2.args
  L12_2 = L12_2.data
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L0_1.copy
    L17_2 = L9_2
    L16_2 = L16_2(L17_2)
    L17_2 = {}
    L18_2 = L15_2.opponent_uid
    L19_2 = L5_2[L18_2]
    L19_2.opponent_uid = L18_2
    L20_2 = L6_2[L14_2]
    L20_2 = L20_2.type
    L19_2.opponent_type = L20_2
    L20_2 = A1_2.ds
    L20_2 = L20_2.paragon_opponent
    L20_2 = L20_2[L18_2]
    L21_2 = 0
    L22_2 = L6_2[L14_2]
    L22_2 = L22_2.stay_ideal
    if not L22_2 then
      L23_2 = L8_2
      L22_2 = L8_2.random
      L24_2 = 1
      L25_2 = 2
      L22_2 = L22_2(L23_2, L24_2, L25_2)
      L21_2 = L22_2
    end
    L22_2 = A0_2.args
    L22_2 = L22_2.difficulty
    if not L22_2 then
      L22_2 = 1
    end
    L23_2 = L2_1.paragon_road
    L23_2 = L23_2.by_n
    L23_2 = L23_2[L22_2]
    L25_2 = L8_2
    L24_2 = L8_2.random
    L26_2 = L23_2.normal_low
    L27_2 = L23_2.normal_high
    L24_2 = L24_2(L25_2, L26_2, L27_2)
    L24_2 = L21_2 + L24_2
    L26_2 = L8_2
    L25_2 = L8_2.random
    L27_2 = L23_2.legend_low
    L28_2 = L23_2.legend_high
    L25_2 = L25_2(L26_2, L27_2, L28_2)
    L25_2 = L21_2 + L25_2
    L27_2 = L8_2
    L26_2 = L8_2.random
    L28_2 = L23_2.pet_low
    L29_2 = L23_2.pet_high
    L26_2 = L26_2(L27_2, L28_2, L29_2)
    L26_2 = L21_2 + L26_2
    L27_2 = ipairs
    L28_2 = L15_2.units
    L27_2, L28_2, L29_2 = L27_2(L28_2)
    for L30_2, L31_2 in L27_2, L28_2, L29_2 do
      L32_2 = L2_1.units
      L32_2 = L32_2.by_id
      L33_2 = L31_2.id
      L32_2 = L32_2[L33_2]
      L33_2 = L31_2.id
      L33_2 = L20_2[L33_2]
      L34_2 = L31_2.level
      L33_2.level = L34_2
      L34_2 = L31_2.active_skin
      if not L34_2 then
        L34_2 = 0
      end
      L33_2.active_skin = L34_2
      L34_2 = L31_2.paragon
      if not L34_2 then
        L34_2 = 0
      end
      L33_2.paragon = L34_2
      L34_2 = L5_1.copy_all_relics
      L35_2 = L31_2
      L36_2 = L33_2
      L37_2 = 0
      L34_2(L35_2, L36_2, L37_2)
      L34_2 = L5_1.is_premium
      L35_2 = L32_2.id
      L34_2 = L34_2(L35_2)
      if L34_2 then
        L34_2 = L33_2.level
        L34_2 = L25_2 or L34_2
        if not (100 < L34_2) or not L25_2 then
          L34_2 = 0
        end
        L33_2.stars_to_down = L34_2
      else
        L34_2 = L32_2.unit_type
        L35_2 = L3_1.unit_type
        L35_2 = L35_2.pet
        if L34_2 == L35_2 then
          L34_2 = L33_2.level
          L34_2 = L26_2 or L34_2
          if not (100 < L34_2) or not L26_2 then
            L34_2 = 0
          end
          L33_2.stars_to_down = L34_2
        else
          L34_2 = L33_2.level
          L34_2 = L24_2 or L34_2
          if not (100 < L34_2) or not L24_2 then
            L34_2 = 0
          end
          L33_2.stars_to_down = L34_2
        end
      end
      L34_2 = L32_2.unit_type
      L35_2 = L3_1.unit_type
      L35_2 = L35_2.hero
      if L34_2 == L35_2 then
        L34_2 = ipairs
        L35_2 = L32_2.tags
        L34_2, L35_2, L36_2 = L34_2(L35_2)
        for L37_2, L38_2 in L34_2, L35_2, L36_2 do
          L39_2 = L0_1.remove
          L40_2 = L16_2
          L41_2 = L38_2
          L39_2(L40_2, L41_2)
          L39_2 = L0_1.is_element_in_table
          L40_2 = L10_2
          L41_2 = L38_2
          L39_2 = L39_2(L40_2, L41_2)
          if L39_2 then
            L39_2 = L17_2[L38_2]
            if not L39_2 then
              L39_2 = 0
            end
            L39_2 = L39_2 + 1
            L17_2[L38_2] = L39_2
          end
        end
      end
    end
    L27_2 = L16_2[1]
    if L27_2 then
      L28_2 = L8_2
      L27_2 = L8_2.random_element
      L29_2 = L16_2
      L27_2 = L27_2(L28_2, L29_2)
      if L27_2 then
        goto lbl_242
      end
    end
    L28_2 = L8_2
    L27_2 = L8_2.random_element
    L29_2 = L9_2
    L27_2 = L27_2(L28_2, L29_2)
    ::lbl_242::
    L19_2.positive_mod = L27_2
    L27_2 = nil
    L28_2 = 0
    L29_2 = ipairs
    L30_2 = L10_2
    L29_2, L30_2, L31_2 = L29_2(L30_2)
    for L32_2, L33_2 in L29_2, L30_2, L31_2 do
      L34_2 = L17_2[L33_2]
      if L34_2 then
        L34_2 = L17_2[L33_2]
        if L28_2 < L34_2 then
          L28_2 = L17_2[L33_2]
          L27_2 = L33_2
        end
      end
    end
    L29_2 = L27_2 or L29_2
    if not L27_2 then
      L30_2 = L8_2
      L29_2 = L8_2.random_element
      L31_2 = L10_2
      L29_2 = L29_2(L30_2, L31_2)
    end
    L19_2.negative_mod = L29_2
    L19_2.completed = 0
  end
  L11_2 = L2_2.info
  L12_2 = L8_2.seed
  L11_2.seed = L12_2
end

L6_1.save_opponents = L9_1
return L6_1
