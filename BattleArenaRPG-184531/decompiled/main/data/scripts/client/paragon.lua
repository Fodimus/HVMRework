local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.message_box"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.unit_utils"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.sync_commit_if_not_empty
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = L1_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["network.error.offline"]
    L3_2.text = L4_2
    L2_2(L3_2)
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "fail sync commits"
    L2_2(L3_2)
  end
  return L1_2
end

L3_1.prepear_for_load = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L1_2.cmd = "scan"
  L2_2 = {}
  L3_2 = L0_1.server_scan_type
  L3_2 = L3_2.paragon
  L2_2.type = L3_2
  L3_2 = A0_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L2_2.level = L3_2
  L3_2 = L0_1.paragon_common_enemy
  L4_2 = L0_1.paragon_rare_enemy
  L3_2 = L3_2 + L4_2
  L2_2.count = L3_2
  L1_2.params = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L4_2 = A0_2
  L3_2 = A0_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.at = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.exec_server_command
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L3_1.preload_opponents = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = L0_1.paragon_common_enemy
  L3_2 = L0_1.paragon_rare_enemy
  L2_2 = L2_2 + L3_2
  L3_2 = A0_2.paragon_enemies
  if L3_2 then
    L3_2 = A0_2.paragon_enemies
    L3_2 = #L3_2
    if L3_2 == L2_2 then
      goto lbl_14
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_14::
  L3_2 = ipairs
  L4_2 = A0_2.paragon_enemies
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L9_2 = {}
    L9_2.opponent_uid = L6_2
    L9_2.units = L8_2
    L1_2[L6_2] = L9_2
    L9_2 = pairs
    L10_2 = L7_2.heroes
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = {}
      L15_2 = L13_2.level
      L14_2.level = L15_2
      L15_2 = tonumber
      L16_2 = L12_2
      L15_2 = L15_2(L16_2)
      L14_2.id = L15_2
      L15_2 = L13_2.active_skin
      L14_2.active_skin = L15_2
      L15_2 = L13_2.paragon
      L14_2.paragon = L15_2
      L15_2 = L2_1.copy_all_relics
      L16_2 = L13_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L8_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  return L1_2
end

L3_1.parse_oppponent_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.model
  L2_2 = L2_2.paragon_stages
  L2_2 = L2_2[A1_2]
  L3_2 = false
  L4_2 = {}
  L5_2 = L2_2.opponent_uid
  if L5_2 ~= nil then
    L5_2 = L2_2.opponent_uid
    if L5_2 ~= 0 then
      L3_2 = true
      L5_2 = {}
      L6_2 = {}
      L6_2.is_string = true
      L7_2 = {}
      L7_2.opponent_uid = L5_2
      L7_2.opponent_type = L5_2
      L7_2.positive_mod = L6_2
      L7_2.negative_mod = L6_2
      L7_2.completed = L5_2
      L7_2.start_id = L5_2
      L8_2 = pairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L2_2[L11_2]
        L14_2 = L12_2.is_string
        if L14_2 and L13_2 == 0 then
          L13_2 = ""
        end
        L4_2[L11_2] = L13_2
      end
      L8_2 = {}
      L4_2.enemies = L8_2
      L8_2 = pairs
      L9_2 = A0_2.model
      L9_2 = L9_2.paragon_opponent
      L10_2 = L2_2.opponent_uid
      L9_2 = L9_2[L10_2]
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L4_2.enemies
        L16_2 = L12_2
        L15_2 = L12_2.dump
        L15_2, L16_2 = L15_2(L16_2)
        L13_2(L14_2, L15_2, L16_2)
      end
  end
  else
    L5_2 = TRSTR
    L5_2 = L5_2["server.opponent_scan_error"]
    L4_2.message = L5_2
    L3_2 = false
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L3_1.get_opponent = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.paragon
  L3_2 = L1_2
  L2_2 = L1_2.is_started
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = L1_2
  L2_2 = L1_2.have_free_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["paragon.have_free_reward"]
    L3_2.text = L4_2
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  end
  L3_2 = L1_2
  L2_2 = L1_2.have_road_reward
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["paragon.have_road_reward"]
    L3_2.text = L4_2
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L3_1.check_rewards_taken = L4_1
return L3_1
