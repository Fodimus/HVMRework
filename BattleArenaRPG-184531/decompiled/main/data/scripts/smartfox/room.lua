local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._name = A2_2
  A0_2._sf = A1_2
  A0_2._state = "idle"
  A0_2.user_count = 0
  L3_2 = {}
  A0_2._history = L3_2
end

L1_1._init = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2._name
  return L1_2
end

L1_1.get_name = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2._history
  return L1_2
end

L1_1.get_history = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._sf
  L2_2 = L1_2
  L1_2 = L1_2.is_connected
  return L1_2(L2_2)
end

L1_1.is_connected = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_connected
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._state
  L1_2 = L1_2 == "joined"
  return L1_2
end

L1_1.is_joined = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2 ~= "destroyed"
  return L1_2
end

L1_1.is_valid = L2_1

function L2_1(A0_2, A1_2)
  A0_2._delegate = A1_2
end

L1_1.set_delegate = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._state
  if L1_2 ~= "idle" then
    L1_2 = A0_2._state
    if L1_2 ~= "closed" then
      goto lbl_18
    end
  end
  A0_2._state = "join"
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[room]"
  L3_2 = A0_2._name
  L4_2 = "idle->join"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._sf
  L2_2 = L1_2
  L1_2 = L1_2.joinRoom
  L3_2 = A0_2._name
  L1_2(L2_2, L3_2)
  ::lbl_18::
end

L1_1.join = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._state
  if L1_2 == "join" then
    A0_2._state = "idle"
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "[room]"
    L3_2 = A0_2._name
    L4_2 = "join->idle"
    L1_2(L2_2, L3_2, L4_2)
    L2_2 = A0_2
    L1_2 = A0_2.join
    L1_2(L2_2)
  end
end

L1_1.on_login = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._sf
  L3_2 = L2_2
  L2_2 = L2_2.get_room_variable
  L4_2 = A0_2._name
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L1_1.get_variable = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._state
  if L2_2 ~= "leave" then
    A0_2._state = "joined"
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[room]"
    L4_2 = A0_2._name
    L5_2 = "???->joined"
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A1_2.params
    L2_2 = L2_2.room
    L2_2 = L2_2.id
    A0_2.id = L2_2
    L2_2 = A0_2._delegate
    if L2_2 then
      L2_2 = A0_2._delegate
      L2_2 = L2_2.on_current_history
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.get_variable
        L4_2 = "chat"
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          A0_2._history = L2_2
        end
        L3_2 = A0_2._delegate
        L4_2 = L3_2
        L3_2 = L3_2.on_current_history
        L5_2 = A0_2._history
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L1_1.on_roomJoin = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2._state = "closed"
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[room]"
  L3_2 = A0_2._name
  L4_2 = "???->closed"
  L1_2(L2_2, L3_2, L4_2)
end

L1_1.leaved = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2._delegate = nil
  L2_2 = A0_2._state
  if L2_2 == "joined" then
    A0_2._state = "leave"
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[room]"
    L4_2 = A0_2._name
    L5_2 = "joined->leave"
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2._sf
    L3_2 = L2_2
    L2_2 = L2_2.leaveRoom
    L4_2 = A0_2._name
    L2_2(L3_2, L4_2)
  else
    A0_2._state = "closed"
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[room]"
    L4_2 = A0_2._name
    L5_2 = "???->closed"
    L2_2(L3_2, L4_2, L5_2)
  end
  if A1_2 then
    L2_2 = A0_2._sf
    L3_2 = L2_2
    L2_2 = L2_2.delete_room
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end
end

L1_1.close = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._state
  if L3_2 == "joined" then
    L3_2 = A0_2._sf
    L4_2 = L3_2
    L3_2 = L3_2.publicMessage
    L5_2 = A0_2._name
    L6_2 = A1_2
    L7_2 = A2_2
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
end

L1_1.public_message = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2._state
  if L4_2 == "joined" then
    if A3_2 then
      L4_2 = L0_1.extend
      L5_2 = A3_2
      L6_2 = {}
      L7_2 = A0_2._name
      L6_2.room = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        goto lbl_17
      end
    end
    L4_2 = {}
    L5_2 = A0_2._name
    L4_2.room = L5_2
    ::lbl_17::
    L5_2 = A0_2._sf
    L6_2 = L5_2
    L5_2 = L5_2.private_message
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L1_1.private_message = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2._state
  if L5_2 == "joined" or A3_2 then
    L5_2 = A0_2._sf
    L6_2 = L5_2
    L5_2 = L5_2.extensionRequest
    if A3_2 then
      L7_2 = ""
      if L7_2 then
        goto lbl_14
      end
    end
    L7_2 = A0_2._name
    ::lbl_14::
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A4_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  else
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "[room]"
    L7_2 = "skip extension_request"
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L1_1.extension_request = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.params
  L2_2 = L2_2.uCount
  A0_2.user_count = L2_2
end

L1_1.on_userCountChange = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.uid
  L1_2.uid = L2_2
  L2_2 = A0_2.name
  if not L2_2 then
    L2_2 = ""
  end
  L1_2.name = L2_2
  L2_2 = A0_2.avatar
  L1_2.avatar = L2_2
  L2_2 = A0_2.isMe
  if not L2_2 then
    L2_2 = false
  end
  L1_2.is_me = L2_2
  L2_2 = A0_2.level
  if not L2_2 then
    L2_2 = 0
  end
  L1_2.level = L2_2
  L2_2 = A0_2.vip_level
  if not L2_2 then
    L2_2 = 0
  end
  L1_2.vip_level = L2_2
  L2_2 = A0_2.squad_name
  if not L2_2 then
    L2_2 = ""
  end
  L1_2.squad_name = L2_2
  L2_2 = A0_2.squad_id
  L1_2.squad_id = L2_2
  return L1_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.params
  L2_2 = L2_2.user
  L2_2 = L2_2.isMe
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.leaved
    L2_2(L3_2)
  else
    L2_2 = A0_2._delegate
    if L2_2 then
      L2_2 = A0_2._delegate
      L2_2 = L2_2.on_user_exit_room
      if L2_2 then
        L2_2 = A0_2._delegate
        L3_2 = L2_2
        L2_2 = L2_2.on_user_exit_room
        L4_2 = {}
        L5_2 = A1_2.params
        L5_2 = L5_2.user
        L5_2 = L5_2.uid
        L4_2.uid = L5_2
        L5_2 = A1_2.params
        L5_2 = L5_2.user
        L5_2 = L5_2.name
        if not L5_2 then
          L5_2 = ""
        end
        L4_2.name = L5_2
        L5_2 = A1_2.params
        L5_2 = L5_2.user
        L5_2 = L5_2.avatar
        L4_2.avatar = L5_2
        L4_2.is_me = false
        L5_2 = A1_2.params
        L5_2 = L5_2.user
        L5_2 = L5_2.level
        if not L5_2 then
          L5_2 = 0
        end
        L4_2.level = L5_2
        L5_2 = A1_2.params
        L5_2 = L5_2.user
        L5_2 = L5_2.vip_level
        if not L5_2 then
          L5_2 = 0
        end
        L4_2.vip_level = L5_2
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L1_1.on_userExitRoom = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.params
  L2_2 = L2_2.sender
  if not L2_2 then
    return
  end
  L2_2 = {}
  L3_2 = A1_2.params
  L3_2 = L3_2.message
  L2_2.message = L3_2
  L3_2 = L2_1
  L4_2 = A1_2.params
  L4_2 = L4_2.sender
  L3_2 = L3_2(L4_2)
  L2_2.sender = L3_2
  L3_2 = {}
  L4_2 = os
  L4_2 = L4_2.time
  L4_2 = L4_2()
  L3_2.sent_at = L4_2
  L2_2.data = L3_2
  L3_2 = type
  L4_2 = A1_2.params
  L4_2 = L4_2.data
  L3_2 = L3_2(L4_2)
  if L3_2 == "table" then
    L3_2 = pairs
    L4_2 = A1_2.params
    L4_2 = L4_2.data
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L2_2.data
      L9_2 = L0_1.copy
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L8_2[L6_2] = L9_2
    end
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2._history
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._delegate
  if L3_2 then
    L3_2 = A0_2._delegate
    L3_2 = L3_2.on_public_message
    if L3_2 then
      L3_2 = A0_2._delegate
      L4_2 = L3_2
      L3_2 = L3_2.on_public_message
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L1_1.on_publicMessage = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._delegate
  if L2_2 then
    L2_2 = A0_2._delegate
    L2_2 = L2_2.on_private_message
    if L2_2 then
      L2_2 = A1_2.params
      L2_2 = L2_2.sender
      if not L2_2 then
        return
      end
      L2_2 = {}
      L3_2 = A1_2.params
      L3_2 = L3_2.message
      L2_2.message = L3_2
      L3_2 = L2_1
      L4_2 = A1_2.params
      L4_2 = L4_2.sender
      L3_2 = L3_2(L4_2)
      L2_2.sender = L3_2
      L3_2 = L0_1.extend
      L4_2 = A1_2.params
      L4_2 = L4_2.data
      L5_2 = {}
      L6_2 = os
      L6_2 = L6_2.time
      L6_2 = L6_2()
      L5_2.sent_at = L6_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.data = L3_2
      L3_2 = A0_2._delegate
      L4_2 = L3_2
      L3_2 = L3_2.on_private_message
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L1_1.on_privateMessage = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_publicMessage
  L4_2 = A1_2.params
  L2_2(L3_2, L4_2)
end

L1_1.on_moderator_message = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.params
  L2_2 = L2_2.cmd
  L3_2 = "on_"
  L4_2 = L2_2
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2[L3_2]
  if L4_2 then
    L4_2 = A0_2[L3_2]
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2._delegate
    if L4_2 then
      L4_2 = A0_2._delegate
      L4_2 = L4_2[L3_2]
      if L4_2 then
        L4_2 = A0_2._delegate
        L4_2 = L4_2[L3_2]
        L5_2 = A0_2._delegate
        L6_2 = A1_2.params
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L1_1.on_extensionResponse = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.params
  L2_2 = L2_2.cmd
  L3_2 = A0_2._delegate
  if L3_2 then
    L3_2 = "on_global_"
    L4_2 = L2_2
    L3_2 = L3_2 .. L4_2
    L4_2 = A0_2._delegate
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L4_2 = A0_2._delegate
      L4_2 = L4_2[L3_2]
      L5_2 = A0_2._delegate
      L6_2 = A1_2.params
      L4_2(L5_2, L6_2)
    end
  end
end

L1_1.on_globalExtensionResponse = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._state
  if L2_2 == "joined" then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[room]"
    L4_2 = A0_2._name
    L5_2 = "joined->join"
    L2_2(L3_2, L4_2, L5_2)
    A0_2._state = "join"
  end
  L2_2 = A0_2._delegate
  if L2_2 then
    L2_2 = A0_2._delegate
    L2_2 = L2_2.on_connection_lost
    if L2_2 then
      L2_2 = A0_2._delegate
      L3_2 = L2_2
      L2_2 = L2_2.on_connection_lost
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L1_1.on_connectionLost = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._delegate
  if L2_2 then
    L2_2 = A0_2._delegate
    L2_2 = L2_2.on_connection_retry
    if L2_2 then
      L2_2 = A0_2._delegate
      L3_2 = L2_2
      L2_2 = L2_2.on_connection_retry
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L1_1.on_connectionRetry = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._delegate
  if L2_2 then
    L2_2 = A0_2._delegate
    L2_2 = L2_2.on_connection_restore
    if L2_2 then
      L2_2 = A0_2._delegate
      L3_2 = L2_2
      L2_2 = L2_2.on_connection_restore
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L1_1.on_connectionResume = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._sf
  L3_2 = L2_2
  L2_2 = L2_2.user_in_room
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L1_1.user_in_room = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._sf
  L3_2 = L2_2
  L2_2 = L2_2.room_exist
  L4_2 = A0_2._name
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    A0_2._state = "destroyed"
  end
  L2_2 = A0_2._delegate
  if L2_2 then
    L2_2 = A0_2._delegate
    L2_2 = L2_2.on_room_join_error
    if L2_2 then
      L2_2 = A0_2._delegate
      L3_2 = L2_2
      L2_2 = L2_2.on_room_join_error
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L1_1.on_roomJoinError = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2._delegate
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A1_2.params
    L3_2 = L3_2.changedVars
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = "on_room_variable_"
      L8_2 = L6_2
      L9_2 = "_changed"
      L7_2 = L7_2 .. L8_2 .. L9_2
      L8_2 = A0_2._delegate
      L8_2 = L8_2[L7_2]
      if L8_2 then
        L8_2 = A0_2._delegate
        L8_2 = L8_2[L7_2]
        L9_2 = A0_2._delegate
        L10_2 = A0_2._sf
        L11_2 = L10_2
        L10_2 = L10_2.get_room_variable
        L12_2 = A0_2._name
        L13_2 = L6_2
        L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      end
    end
  end
end

L1_1.on_roomVariablesUpdate = L3_1
return L1_1
