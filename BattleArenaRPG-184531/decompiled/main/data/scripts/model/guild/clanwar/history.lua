local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.create_record
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.attacked_at
  L2_2.at = L3_2
  L3_2 = A1_2.division_id
  L2_2.division_id = L3_2
  L3_2 = A1_2.zone_id
  L2_2.zone_id = L3_2
  L3_2 = A1_2.attacker_uid
  L2_2.attacker_uid = L3_2
  L3_2 = A1_2.defender_uid
  L2_2.defender_uid = L3_2
  L3_2 = A1_2.team_id
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.team_id = L3_2
end

L3_1.on_battle_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.find_record
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L1_1.battle_result_code
    L3_2 = L3_2._tostring
    L4_2 = A1_2.result
    L3_2 = L3_2[L4_2]
    L2_2.result = L3_2
    L3_2 = A1_2.points
    L2_2.points = L3_2
  end
end

L3_1.on_battle_finish = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_free_id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2[L1_2]
  return L2_2
end

L3_1.create_record = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = 1
  while true do
    L2_2 = A0_2[L1_2]
    L2_2 = L2_2.zone_id
    if L2_2 == 0 then
      break
    end
    L1_2 = L1_2 + 1
  end
  return L1_2
end

L3_1.get_free_id = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L6_2.division_id
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.division_id
    if L7_2 == L8_2 then
      L7_2 = tonumber
      L8_2 = L6_2.zone_id
      L7_2 = L7_2(L8_2)
      L8_2 = A1_2.zone_id
      if L7_2 == L8_2 then
        L7_2 = L6_2.attacker_uid
        L8_2 = A1_2.attacker_uid
        if L7_2 == L8_2 then
          L7_2 = L6_2.defender_uid
          L8_2 = A1_2.defender_uid
          if L7_2 == L8_2 then
            L7_2 = L6_2.defender_uid
            if L7_2 ~= "boss" then
              L7_2 = tonumber
              L8_2 = L6_2.team_id
              L7_2 = L7_2(L8_2)
              L8_2 = A1_2.team_id
              if L7_2 ~= L8_2 then
                goto lbl_38
              end
            end
            L7_2 = L6_2.result
            if L7_2 == 0 then
              return L6_2
            end
          end
        end
      end
    end
    ::lbl_38::
  end
end

L3_1.find_record = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L9_2.division_id
    L10_2 = L10_2(L11_2)
    if L10_2 == A1_2 then
      L10_2 = tonumber
      L11_2 = L9_2.zone_id
      L10_2 = L10_2(L11_2)
      if L10_2 == A2_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L13_2 = A0_2
        L12_2 = A0_2.dump_record
        L14_2 = L9_2
        L15_2 = A3_2
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      end
    end
  end
  return L4_2
end

L3_1.get_for_zone = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = tonumber
    L11_2 = L9_2.division_id
    L10_2 = L10_2(L11_2)
    if L10_2 == A1_2 then
      L10_2 = L9_2.attacker_uid
      if L10_2 == A2_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L13_2 = A0_2
        L12_2 = A0_2.dump_record
        L14_2 = L9_2
        L15_2 = A3_2
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      end
    end
  end
  return L4_2
end

L3_1.get_by_user = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = {}
  L4_2 = tonumber
  L5_2 = A1_2.at
  L4_2 = L4_2(L5_2)
  L3_2.at = L4_2
  L4_2 = tonumber
  L5_2 = A1_2.division_id
  L4_2 = L4_2(L5_2)
  L3_2.division_id = L4_2
  L4_2 = tonumber
  L5_2 = A1_2.zone_id
  L4_2 = L4_2(L5_2)
  L3_2.zone_id = L4_2
  L4_2 = A1_2.attacker_uid
  L3_2.attacker_uid = L4_2
  L4_2 = A1_2.defender_uid
  L3_2.defender_uid = L4_2
  L4_2 = tonumber
  L5_2 = A1_2.team_id
  L4_2 = L4_2(L5_2)
  L3_2.team_id = L4_2
  L4_2 = A1_2.result
  L3_2.result = L4_2
  L4_2 = tonumber
  L5_2 = A1_2.points
  L4_2 = L4_2(L5_2)
  L3_2.points = L4_2
  L4_2 = L3_2.result
  if L4_2 == 0 then
    L3_2.result = nil
    L4_2 = L3_2.at
    L4_2 = A2_2 - L4_2
    L5_2 = L3_2.defender_uid
    if L5_2 == "boss" then
      L5_2 = L2_1.clanwar_settings
      L5_2 = L5_2.boss_battle_time
      if L4_2 > L5_2 then
        L5_2 = L1_1.battle_result_code
        L5_2 = L5_2.lose
        L3_2.result = L5_2
      end
    else
      L5_2 = L2_1.clanwar_settings
      L5_2 = L5_2.battle_time
      if L4_2 > L5_2 then
        L5_2 = L1_1.battle_result_code
        L5_2 = L5_2.lose
        L3_2.result = L5_2
      end
    end
  else
    L4_2 = L1_1.battle_result_code
    L5_2 = L3_2.result
    L4_2 = L4_2[L5_2]
    L3_2.result = L4_2
  end
  return L3_2
end

L3_1.dump_record = L4_1
return L3_1
