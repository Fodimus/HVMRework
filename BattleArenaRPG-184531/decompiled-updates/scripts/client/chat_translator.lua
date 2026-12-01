local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "loader.protocol"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "loader.localization"
L2_1 = L2_1(L3_1)
L3_1 = "[chat_translator]"
L4_1 = "translate_chat_message"
L5_1 = {}
L5_1.bad_request = false
L5_1.rejected = false
L5_1.unavailable = true
L6_1 = {}
L6_1.bad_request = true
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  A0_2._enabled = true
  L2_2 = {}
  A0_2._entries = L2_2
  L2_2 = {}
  A0_2._listeners = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2._enabled
  return L1_2
end

L7_1.is_enabled = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.gsub
  L4_2 = "[\240-\244]"
  L5_2 = ""
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.find
  L6_2 = "%S"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 ~= nil
  return L4_2
end

L7_1.can_translate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._entries
  L2_2 = L2_2[A1_2]
  return L2_2
end

L7_1.get_entry = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._listeners
  L3_2[A1_2] = A2_2
end

L7_1.subscribe = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._listeners
  L2_2[A1_2] = nil
end

L7_1.unsubscribe = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._enabled
  if not L2_2 then
    return
  end
  L2_2 = A0_2._entries
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_2.state
    if L3_2 == "done" then
      L3_2 = L2_2.show_translation
      L3_2 = not L3_2
      L2_2.show_translation = L3_2
      L4_2 = A0_2
      L3_2 = A0_2._notify
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
      return
    end
    L3_2 = L2_2.state
    if L3_2 ~= "loading" then
      L3_2 = L2_2.retryable
      if L3_2 then
        goto lbl_26
      end
    end
    return
  end
  ::lbl_26::
  L3_2 = {}
  L3_2.state = "loading"
  L3_2.same_text = false
  L3_2.retryable = false
  L3_2.show_translation = false
  L2_2 = L3_2
  L3_2 = A0_2._entries
  L3_2[A1_2] = L2_2
  L3_2 = string
  L3_2 = L3_2.find
  L4_2 = A1_2
  L5_2 = "%S"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L2_2.state = "failed"
    L4_2 = A0_2
    L3_2 = A0_2._notify
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2._notify
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L1_1
    L1_3 = L0_3
    L0_3 = L0_3.exec_route
    L2_3 = L4_1
    L3_3 = {}
    L4_3 = A0_2._ctx
    L4_3 = L4_3.user_id
    L3_3.uid = L4_3
    L4_3 = A1_2
    L3_3.text = L4_3
    L4_3 = L2_1.language
    L3_3.lang = L4_3
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3._on_response
    L4_3 = A1_2
    L5_3 = L2_2
    L6_3 = L0_3
    L7_3 = L1_3
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
  end
  
  L3_2(L4_2, L5_2)
end

L7_1.toggle = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2._entries
  L5_2 = L5_2[A1_2]
  if L5_2 ~= A2_2 then
    return
  end
  if not A3_2 then
    L5_2 = type
    L6_2 = A4_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 == "table" and L5_2
    L7_2 = A0_2
    L6_2 = A0_2._send_stat
    L8_2 = A1_2
    if L5_2 then
      L9_2 = "http_"
      L10_2 = L5_2
      L9_2 = L9_2 .. L10_2
      if L9_2 then
        goto lbl_35
      end
    end
    L9_2 = type
    L10_2 = A4_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "table" then
      L9_2 = A4_2.error
      if L9_2 then
        goto lbl_35
      end
    end
    L9_2 = "exec_failed"
    ::lbl_35::
    L6_2(L7_2, L8_2, L9_2)
    if L5_2 == 404 then
      L6_2 = log
      L6_2 = L6_2.warning
      L7_2 = L3_1
      L8_2 = "route not found, disable"
      L6_2(L7_2, L8_2)
      L7_2 = A0_2
      L6_2 = A0_2._disable
      L6_2(L7_2)
      return
    end
    L6_2 = log
    L6_2 = L6_2.warning
    L7_2 = L3_1
    L8_2 = "transport error"
    L9_2 = type
    L10_2 = A4_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "table" then
      L9_2 = A4_2.error
      if L9_2 then
        goto lbl_59
      end
    end
    L9_2 = A4_2
    ::lbl_59::
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    A2_2.state = "failed"
    A2_2.retryable = true
    L7_2 = A0_2
    L6_2 = A0_2._notify
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
    return
  end
  L5_2 = A3_2.result
  if L5_2 == "success" then
    L5_2 = type
    L6_2 = A3_2.translation
    L5_2 = L5_2(L6_2)
    if L5_2 == "string" then
      L6_2 = A0_2
      L5_2 = A0_2._send_stat
      L7_2 = A1_2
      L8_2 = "success"
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = A3_2.translation
      A2_2.state = "done"
      A2_2.translation = L5_2
      L7_2 = A1_2
      L6_2 = A1_2.gsub
      L8_2 = "%s+"
      L9_2 = ""
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = L6_2
      L6_2 = L6_2.lower
      L6_2 = L6_2(L7_2)
      L8_2 = L5_2
      L7_2 = L5_2.gsub
      L9_2 = "%s+"
      L10_2 = ""
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = L7_2
      L7_2 = L7_2.lower
      L7_2 = L7_2(L8_2)
      L6_2 = L6_2 == L7_2
      A2_2.same_text = L6_2
      A2_2.show_translation = true
      L7_2 = A0_2
      L6_2 = A0_2._notify
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
      return
    end
  end
  L5_2 = A3_2.error
  L7_2 = A0_2
  L6_2 = A0_2._send_stat
  L8_2 = A1_2
  L9_2 = L5_2 or L9_2
  if not L5_2 then
    L9_2 = "bad_response"
  end
  L6_2(L7_2, L8_2, L9_2)
  if L5_2 == "disabled" or L5_2 == "unsupported_lang" then
    L6_2 = log
    L6_2 = L6_2.warning
    L7_2 = L3_1
    L8_2 = "disabled by server"
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2._disable
    L6_2(L7_2)
    return
  end
  L6_2 = L6_1[L5_2]
  if L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = L3_1
    L8_2 = "request failed"
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = log
    L6_2 = L6_2.warning
    L7_2 = L3_1
    L8_2 = "request failed"
    L9_2 = L5_2
    L10_2 = A3_2.result
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  A2_2.state = "failed"
  L6_2 = L5_1[L5_2]
  L6_2 = L6_2 ~= false
  A2_2.retryable = L6_2
  L7_2 = A0_2
  L6_2 = A0_2._notify
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
end

L7_1._on_response = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "chat_translate"
  L6_2 = {}
  L6_2.mechanics = "chat"
  L7_2 = L2_1.language
  L6_2.k1 = L7_2
  L6_2.k2 = A2_2
  L7_2 = UTF8
  L7_2 = L7_2.GetLength
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L6_2.count = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1._send_stat = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._enabled = false
  L1_2 = {}
  A0_2._entries = L1_2
  L2_2 = A0_2
  L1_2 = A0_2._notify
  L3_2 = nil
  L1_2(L2_2, L3_2)
end

L7_1._disable = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2._listeners
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = {}
    L11_2 = L6_2
    L12_2 = L7_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    L9_2 = L7_2[2]
    L10_2 = A0_2._listeners
    L10_2 = L10_2[L8_2]
    if L10_2 == L9_2 then
      L10_2 = L9_2
      L11_2 = L8_2
      L12_2 = A1_2
      L10_2(L11_2, L12_2)
    end
  end
end

L7_1._notify = L8_1
return L7_1
