local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "loader.localization"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "loader.protocol"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = false
L7_1 = 15

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._ctx = A1_2
  A0_2.msg_delegate = nil
  L2_2 = A1_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.subscribe_global_events
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = application
  L2_2 = L2_2.is_china_build
  if L2_2 then
    A0_2.language = "zh"
  else
    L3_2 = A1_2
    L2_2 = A1_2.get_user_profile_data
    L4_2 = "chat_language"
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = L2_1.language
    end
    A0_2.language = L2_2
  end
  A0_2._load_msg_time = 0
end

L5_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = "global_chat_"
  L3_2 = A0_2.language
  L2_2 = L2_2 .. L3_2
  L3_2 = L6_1
  if L3_2 then
    L3_2 = A0_2._ctx
    L3_2 = L3_2.smartfox
    L4_2 = L3_2
    L3_2 = L3_2.open_room
    L5_2 = L2_2
    L7_2 = A0_2
    L6_2 = A0_2.create_delegate
    L6_2, L7_2 = L6_2(L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    A0_2.room = L3_2
  end
  L3_2 = json
  L3_2 = L3_2.encode
  L4_2 = {}
  L4_2.room_name = L2_2
  L3_2 = L3_2(L4_2)
  A0_2._get_msg_data = L3_2
  if A1_2 then
    L3_2 = A1_2.sf_gr_host
    if L3_2 then
      L3_2 = A1_2.sf_gr_host
      if L3_2 ~= "" then
        L3_2 = "https://"
        L4_2 = A1_2.sf_gr_host
        L5_2 = "/smartfox-rooms-proxy/api/sf/getMessage"
        L3_2 = L3_2 .. L4_2 .. L5_2
        A0_2._get_msg_url = L3_2
        L3_2 = log
        L3_2 = L3_2.info
        L4_2 = "[get_msg]"
        L5_2 = "url"
        L6_2 = A0_2._get_msg_url
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L5_1.chat_init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "chat_language"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.language = A1_2
  L2_2 = A0_2.room
  if L2_2 then
    L2_2 = A0_2.room
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.chat_init
  L2_2(L3_2)
end

L5_1.change_language = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2
  L2_2 = {}
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3._room_on_public_message
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_public_message = L3_2
  
  function L3_2(A0_3, A1_3)
  end
  
  L2_2.on_connection_lost = L3_2
  
  function L3_2(A0_3, A1_3)
  end
  
  L2_2.on_connection_retry = L3_2
  
  function L3_2(A0_3, A1_3)
  end
  
  L2_2.on_connectionResume = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3._room_on_current_history
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_current_history = L3_2
  return L2_2
end

L5_1.create_delegate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L3_2 = A0_2.room
  L2_2._room = L3_2
  L2_2.chat = A0_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._room
    L3_3 = L2_3
    L2_3 = L2_3.public_message
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.public_message = L3_2
  
  function L3_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3._room
    L2_3 = L1_3
    L1_3 = L1_3.private_message
    L3_3 = ...
    L1_3(L2_3, L3_3)
  end
  
  L2_2.private_message = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3._room
    L2_3 = L1_3
    L1_3 = L1_3.is_joined
    return L1_3(L2_3)
  end
  
  L2_2.is_joined = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.chat
    L1_3 = L1_3.chat_history
    return L1_3
  end
  
  L2_2.get_history = L3_2
  
  function L3_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.chat
    L1_3.msg_delegate = nil
    L1_3 = log
    L1_3 = L1_3.debug
    L2_3 = "[global]"
    L3_3 = "close room wrapper"
    L1_3(L2_3, L3_3)
  end
  
  L2_2.close = L3_2
  return L2_2
end

L5_1.wrap_room_permanent = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L2_2._super = A1_2
  L2_2.chat = A0_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.chat
    L3_3 = L2_3
    L2_3 = L2_3._room_on_public_message
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3._super
    L3_3 = L2_3
    L2_3 = L2_3.on_public_message
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_public_message = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.chat
    L3_3 = L2_3
    L2_3 = L2_3._room_on_current_history
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3._super
    L3_3 = L2_3
    L2_3 = L2_3.on_current_history
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.on_current_history = L3_2
  L3_2 = L0_1.wraptable
  L4_2 = A1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L5_1.wrap_msg_delegate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1
  if L2_2 then
    L2_2 = A0_2.room
    if L2_2 then
      A0_2.msg_delegate = A1_2
      L3_2 = A0_2
      L2_2 = A0_2.wrap_room_permanent
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  else
    L2_2 = "global_chat_"
    L3_2 = A0_2.language
    L2_2 = L2_2 .. L3_2
    L4_2 = A0_2
    L3_2 = A0_2.wrap_msg_delegate
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2._ctx
    L4_2 = L4_2.smartfox
    L5_2 = L4_2
    L4_2 = L4_2.open_room
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    return L4_2
  end
  L2_2 = nil
  return L2_2
end

L5_1.get_room = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = L0_1.copy
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    A0_2.chat_history = L2_2
  end
end

L5_1.update_history = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.update_history
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.msg_delegate
  if L2_2 then
    L2_2 = A0_2.msg_delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_current_history
    L4_2 = A0_2.chat_history
    L2_2(L3_2, L4_2)
  end
end

L5_1._room_on_current_history = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.chat_history
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.msg_delegate
  if L2_2 then
    L2_2 = A0_2.msg_delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_public_message
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L5_1._room_on_public_message = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = nil
  L2_2 = A0_2.chat_history
  if L2_2 then
    L2_2 = A0_2.chat_history
    L2_2 = #L2_2
    if 0 < L2_2 then
      L2_2 = A0_2.chat_history
      L3_2 = A0_2.chat_history
      L3_2 = #L3_2
      L2_2 = L2_2[L3_2]
      L1_2 = L2_2.message
    end
  end
  L2_2 = L1_2 or L2_2
  if not L1_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["chat.last_message_empty"]
  end
  return L2_2
end

L5_1.get_last_message = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.current_scene
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L4_1.current_scene
  L1_2 = L1_2.name
  if L1_2 ~= "MainScene" then
    L1_2 = false
    return L1_2
  end
  L1_2 = L4_1.current_scene
  L2_2 = L1_2
  L1_2 = L1_2.need_global_chat_message
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "global_chat"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = true
  return L1_2
end

L5_1.need_global_chat_message = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.need_global_chat_message
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2._get_msg_url
  if L1_2 then
    L1_2 = A0_2._get_msg_data
    if L1_2 then
      L1_2 = L3_1
      L2_2 = L1_2
      L1_2 = L1_2.start_post
      L3_2 = A0_2._get_msg_url
      L4_2 = A0_2._get_msg_data
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      A0_2._request = L1_2
    end
  end
end

L5_1.start_load_last_message = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._request
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_request
    L1_2 = L1_2(L2_2)
    if L1_2 then
      A0_2._request = nil
      L1_2 = os
      L1_2 = L1_2.time
      L1_2 = L1_2()
      A0_2._load_msg_time = L1_2
    end
  else
    L1_2 = L6_1
    if not L1_2 then
      L1_2 = os
      L1_2 = L1_2.time
      L1_2 = L1_2()
      L2_2 = A0_2._load_msg_time
      L1_2 = L1_2 - L2_2
      L2_2 = L7_1
      if L1_2 > L2_2 then
        L1_2 = os
        L1_2 = L1_2.time
        L1_2 = L1_2()
        A0_2._load_msg_time = L1_2
        L2_2 = A0_2
        L1_2 = A0_2.start_load_last_message
        L1_2(L2_2)
      end
    end
  end
end

L5_1.process = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._request
  L1_2 = L1_2.Completed
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._request
  L1_2 = L1_2.Error
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "[get_msg] network error"
    L3_2 = A0_2._request
    L3_2 = L3_2.ErrorText
    L1_2(L2_2, L3_2)
    L1_2 = true
    return L1_2
  else
    L1_2 = A0_2._request
    L1_2 = L1_2.StatusCode
    if L1_2 ~= 200 then
      L1_2 = log
      L1_2 = L1_2.info
      L2_2 = "[get_msg] error"
      L3_2 = A0_2._request
      L3_2 = L3_2.StatusCode
      L4_2 = A0_2._request
      L4_2 = L4_2.Data
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = true
      return L1_2
    end
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = "[get_msg] success"
    L3_2 = A0_2._request
    L3_2 = L3_2.Data
    L1_2(L2_2, L3_2)
    L1_2 = json
    L1_2 = L1_2.decode
    L2_2 = A0_2._request
    L2_2 = L2_2.Data
    L1_2, L2_2 = L1_2(L2_2)
    if not L1_2 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[get_msg] decode error"
      L5_2 = L2_2
      L6_2 = A0_2._request
      L6_2 = L6_2.Data
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = true
      return L3_2
    end
    if L1_2 then
      L3_2 = L1_2.message
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.need_global_chat_message
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = {}
          L4_2 = L1_2
          L3_2[1] = L4_2
          A0_2.chat_history = L3_2
        end
      end
    end
    L3_2 = true
    return L3_2
  end
end

L5_1.process_request = L8_1
return L5_1
