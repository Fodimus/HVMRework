local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.spaceport_class"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "spaceport:get_opponent for "
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.model
  L2_2 = L2_2.spaceport_stages
  L2_2 = L2_2[A1_2]
  L3_2 = false
  L4_2 = {}
  L5_2 = L2_2.opponent_uid
  if L5_2 ~= nil then
    L5_2 = L2_2.opponent_uid
    if L5_2 ~= 0 then
      L3_2 = true
      L5_2 = L2_1.fill_opponent_info
      L6_2 = A0_2
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2 = L5_2
      L5_2 = log
      L5_2 = L5_2.debug
      L6_2 = "spaceport:found stored: "
      L7_2 = L3_1.tostringf
      L8_2 = L4_2
      L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  else
    L5_2 = L4_1.preload_opponents
    L6_2 = A0_2
    L5_2, L6_2 = L5_2(L6_2)
    if L5_2 == true then
      L7_2 = L6_2.no_opponent_code
      if L7_2 then
        L3_2 = false
        L7_2 = TRSTR
        L8_2 = "server.opponent_scan_"
        L9_2 = L6_2.no_opponent_code
        L8_2 = L8_2 .. L9_2
        L7_2 = L7_2[L8_2]
        L4_2.message = L7_2
      else
        L7_2 = L2_2.opponent_uid
        if L7_2 then
          L7_2 = L2_2.opponent_uid
          if L7_2 ~= 0 then
            goto lbl_58
          end
        end
        L3_2 = false
        L7_2 = TRSTR
        L7_2 = L7_2["server.opponent_scan_error"]
        L4_2.message = L7_2
        goto lbl_76
        ::lbl_58::
        L3_2 = true
        L7_2 = L2_1.fill_opponent_info
        L8_2 = A0_2
        L9_2 = A1_2
        L7_2 = L7_2(L8_2, L9_2)
        L4_2 = L7_2
        L7_2 = log
        L7_2 = L7_2.debug
        L8_2 = "spaceport:received "
        L9_2 = L3_1.tostringf
        L10_2 = L4_2
        L9_2, L10_2 = L9_2(L10_2)
        L7_2(L8_2, L9_2, L10_2)
      end
    else
      L7_2 = TRSTR
      L7_2 = L7_2["server.opponent_scan_error"]
      L4_2.message = L7_2
      L3_2 = false
    end
  end
  ::lbl_76::
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L4_1.get_opponent = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L1_2.cmd = "scan"
  L2_2 = {}
  L3_2 = L1_1.server_scan_type
  L3_2 = L3_2.spaceport
  L2_2.type = L3_2
  L3_2 = A0_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.spaceport
  L3_2 = L3_2.level
  L2_2.level = L3_2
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

L4_1.preload_opponents = L5_1
return L4_1
