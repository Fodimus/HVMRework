local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "loader.protocol"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  A0_2._ctx = A1_2
  A0_2._frames_info = nil
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._frames_info
  if not L1_2 then
    L1_2 = {}
    L2_2 = {}
    L1_2.squads = L2_2
    L2_2 = {}
    L1_2.uids = L2_2
    A0_2._frames_info = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.get_challenge_winners
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._frames_info
    if not L2_2 then
      return
    end
    if L1_2 then
      L2_2 = type
      L3_2 = L1_2
      L2_2 = L2_2(L3_2)
      if L2_2 == "table" then
        L2_2 = ipairs
        L3_2 = L1_1.avatar_frame_type
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          L7_2 = L1_1.avatar_frame_type
          L7_2 = L7_2[L6_2]
          L8_2 = tostring
          L9_2 = L7_2
          L8_2 = L8_2(L9_2)
          L8_2 = L1_2[L8_2]
          if L8_2 then
            L9_2 = pairs
            L10_2 = L8_2.squads
            if not L10_2 then
              L10_2 = {}
            end
            L9_2, L10_2, L11_2 = L9_2(L10_2)
            for L12_2, L13_2 in L9_2, L10_2, L11_2 do
              L14_2 = A0_2._frames_info
              L14_2 = L14_2.squads
              L15_2 = tostring
              L16_2 = L13_2
              L15_2 = L15_2(L16_2)
              L14_2[L15_2] = L7_2
            end
            L9_2 = pairs
            L10_2 = L8_2.uids
            if not L10_2 then
              L10_2 = {}
            end
            L9_2, L10_2, L11_2 = L9_2(L10_2)
            for L12_2, L13_2 in L9_2, L10_2, L11_2 do
              L14_2 = A0_2._frames_info
              L14_2 = L14_2.uids
              L15_2 = tostring
              L16_2 = L13_2
              L15_2 = L15_2(L16_2)
              L14_2[L15_2] = L7_2
            end
          end
        end
      end
    end
  end
end

L3_1.process = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.exec_route
  L3_2 = "get_challenge_winners"
  L4_2 = {}
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    return L1_2
  else
    L3_2 = nil
    return L3_2
  end
end

L3_1.get_challenge_winners = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._frames_info
  if L2_2 and A1_2 then
    L2_2 = A0_2._frames_info
    L2_2 = L2_2.squads
    L3_2 = tostring
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2[L3_2]
    return L2_2
  end
  L2_2 = nil
  return L2_2
end

L3_1.get_squad_frame = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._frames_info
  if L2_2 and A1_2 then
    L2_2 = A0_2._frames_info
    L2_2 = L2_2.uids
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = nil
  return L2_2
end

L3_1.get_user_frame = L4_1

function L4_1(A0_2)
  local L1_2
  A0_2._frames_info = nil
end

L3_1.reset = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._frames_info
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L3_1.loaded = L4_1
return L3_1
