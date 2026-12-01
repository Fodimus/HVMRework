local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.chat.chat_controller"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L5_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.closed
  if L1_2 then
    L1_2 = A0_2.state
    L1_2 = L1_2 ~= "closed"
    A0_2.state = "closed"
    return L1_2
  end
  L1_2 = A0_2.transfer_item_data
  L1_2 = L1_2.item_id
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_items_count
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.available
  L3_2 = L3_2 ~= L2_2
  A0_2.available = L2_2
  L4_2 = L1_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.time
  L6_2 = L5_2 - L6_2
  L7_2 = L2_1.request_item_expiration
  if L6_2 >= L7_2 then
    L7_2 = A0_2.state
    L7_2 = L7_2 ~= "expired"
    A0_2.state = "expired"
    return L7_2
  end
  L7_2 = A0_2.my_msg
  if L7_2 then
    if not L3_2 then
      L7_2 = A0_2.state
      L3_2 = L7_2 ~= "ok"
    end
    A0_2.state = "ok"
    return L3_2
  end
  L7_2 = A0_2.transfer_item_data
  L7_2 = L7_2.count
  L8_2 = A0_2.transfer_item_data
  L8_2 = L8_2.received
  if L7_2 <= L8_2 then
    if not L3_2 then
      L7_2 = A0_2.state
      L3_2 = L7_2 ~= "closed"
    end
    A0_2.state = "closed"
    return L3_2
  end
  L7_2 = A0_2.receiver_uid
  L8_2 = A0_2.transfer_item_data
  L8_2 = L8_2.request_id
  L9_2 = L4_2.model
  L9_2 = L9_2.item_sends
  L10_2 = L9_2
  L9_2 = L9_2.can_answer_request
  L11_2 = L7_2
  L12_2 = L8_2
  L13_2 = L1_2
  L14_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L9_2 then
    A0_2.state = "send_limit"
    return L3_2
  end
  L9_2 = L4_2.model
  L9_2 = L9_2.item_sends
  L10_2 = L9_2
  L9_2 = L9_2.can_send_today
  L11_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    if not L3_2 then
      L9_2 = A0_2.state
      L3_2 = L9_2 ~= "day_limit"
    end
    A0_2.state = "day_limit"
    L9_2 = true
    return L9_2
  end
  if L2_2 <= 0 then
    if not L3_2 then
      L9_2 = A0_2.state
      L3_2 = L9_2 ~= "zero_items"
    end
    A0_2.state = "zero_items"
    return L3_2
  end
  if not L3_2 then
    L9_2 = A0_2.state
    L3_2 = L9_2 ~= "ok"
  end
  A0_2.state = "ok"
  return L3_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = nil
  L2_2 = A0_2.closed
  if L2_2 then
    L2_2 = A0_2.state
    L1_2 = L2_2 ~= "closed"
    A0_2.state = "closed"
    return L1_2
  end
  L2_2 = A0_2.reward_item_data
  L2_2 = L2_2.taken
  L3_2 = A0_2.reward_item_data
  L3_2 = L3_2.max_count
  if L2_2 == L3_2 then
    L2_2 = A0_2.state
    L1_2 = L2_2 ~= "closed"
    A0_2.state = "closed"
    return L1_2
  end
  L2_2 = A0_2.reward_item_data
  L2_2 = L2_2.life_time
  if L2_2 <= 0 then
    L2_2 = A0_2.state
    L1_2 = L2_2 ~= "closed"
    A0_2.state = "closed"
    return L1_2
  end
  L2_2 = A0_2.reward_item_data
  L2_2 = L2_2.locked_received
  if L2_2 then
    L2_2 = A0_2.state
    L1_2 = L2_2 ~= "temp_lock"
    A0_2.state = "temp_lock"
    return L1_2
  end
  L2_2 = L1_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.red_envelope
  L3_2 = A0_2.reward_item_data
  L3_2 = L3_2.request_id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L1_1.instance
    L3_2 = L3_2.user_id
    L5_2 = L2_2
    L4_2 = L2_2.check_members
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2.state
      L1_2 = L5_2 ~= "lock"
      A0_2.state = "lock"
      return L1_2
    end
  end
  L3_2 = A0_2.my_msg
  if L3_2 then
    L3_2 = A0_2.state
    L1_2 = L3_2 ~= "ok"
    A0_2.state = "ok"
    return L1_2
  end
  if not L1_2 then
    L3_2 = A0_2.state
    L1_2 = L3_2 ~= "ok"
  end
  A0_2.state = "ok"
  return L1_2
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.red_envelope
  L2_2 = A0_2.reward_item_data
  L2_2 = L2_2.request_id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.reward_item_data
  L4_2 = L1_2
  L3_2 = L1_2.get_taken
  L3_2 = L3_2(L4_2)
  L2_2.taken = L3_2
  L2_2 = L8_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A0_2._item_requests = L2_2
  L2_2 = {}
  A0_2._deleted_users = L2_2
  L2_2 = {}
  A0_2._red_envelope = L2_2
  L2_2 = {}
  A0_2._duels = L2_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.chat_translator
  A0_2._translator = L2_2
end

L6_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._translator
  L3_2 = A1_2.my_msg
  if not L3_2 and L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_enabled
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = true
  do return L3_2 end
  ::lbl_13::
  L4_2 = L2_2
  L3_2 = L2_2.get_entry
  L5_2 = A1_2.text
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = not L3_2
  return L4_2
end

L6_1.can_merge_messages = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._translator
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.unsubscribe
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.attach
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  if A1_2 and L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.subscribe
    L5_2 = A0_2
    L6_2 = A0_2.on_translation_changed
    L3_2(L4_2, L5_2, L6_2)
  end
end

L6_1.attach = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._translator
  if L1_2 then
    L1_2 = A0_2._translator
    L2_2 = L1_2
    L1_2 = L1_2.unsubscribe
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_background
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_background = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.chat_view
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2._messages
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.msg_type
    if L7_2 == "simple_message" then
      if A1_2 then
        L7_2 = L6_2.text
        if L7_2 ~= A1_2 then
          goto lbl_21
        end
      end
      L7_2 = A0_2.chat_view
      L8_2 = L7_2
      L7_2 = L7_2.onDataUpdated
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
    ::lbl_21::
  end
  L2_2 = A0_2.chat_view
  L3_2 = L2_2
  L2_2 = L2_2.updateContent
  L2_2(L3_2)
end

L6_1.on_translation_changed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  A0_2._item_requests = L1_2
  L1_2 = {}
  A0_2._deleted_users = L1_2
  L1_2 = {}
  A0_2._red_envelope = L1_2
  L1_2 = {}
  A0_2._duels = L1_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.clear_messages
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.clear_messages = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = nil
  L3_2 = A1_2.msg_type
  if L3_2 then
    L3_2 = A1_2.msg_type
    if L3_2 == "item_transfer" then
      L3_2 = A0_2._item_requests
      L4_2 = A1_2.data
      L4_2 = L4_2.receiver_uid
      L3_2 = L3_2[L4_2]
      if L3_2 then
        L4_2 = L3_2.transfer_item_data
        L4_2 = L4_2.request_id
        L5_2 = A1_2.data
        L5_2 = L5_2.request_id
        if L4_2 == L5_2 then
          L4_2 = A1_2.data
          L4_2 = L4_2.count
          if L4_2 then
            L4_2 = L3_2.transfer_item_data
            L5_2 = L3_2.transfer_item_data
            L5_2 = L5_2.received
            L6_2 = A1_2.data
            L6_2 = L6_2.count
            L5_2 = L5_2 + L6_2
            L4_2.received = L5_2
            L4_2 = L3_2.transfer_item_data
            L4_2 = L4_2.send_history
            L5_2 = A1_2.data
            L5_2 = L5_2.sender_uid
            L6_2 = L3_2.transfer_item_data
            L6_2 = L6_2.send_history
            L7_2 = A1_2.data
            L7_2 = L7_2.sender_uid
            L6_2 = L6_2[L7_2]
            if not L6_2 then
              L6_2 = 0
            end
            L7_2 = A1_2.data
            L7_2 = L7_2.count
            L6_2 = L6_2 + L7_2
            L4_2[L5_2] = L6_2
            L4_2 = A1_2.time
            L3_2.update_time = L4_2
            L4_2 = A0_2.view
            if L4_2 then
              L4_2 = A0_2.view
              L4_2 = L4_2.on_transfer_item_data_changed
              if L4_2 then
                L4_2 = A0_2.view
                L5_2 = L4_2
                L4_2 = L4_2.on_transfer_item_data_changed
                L6_2 = L3_2
                L4_2(L5_2, L6_2)
              end
            end
            L4_2 = L7_1
            L5_2 = L3_2
            L4_2(L5_2)
            L4_2 = L3_2.state
            if L4_2 == "closed" then
              L5_2 = A0_2
              L4_2 = A0_2.remove_message
              L6_2 = L3_2
              L4_2(L5_2, L6_2)
              L4_2 = A0_2._item_requests
              L5_2 = A1_2.data
              L5_2 = L5_2.receiver_uid
              L4_2[L5_2] = nil
              L3_2 = nil
            end
        end
      end
      else
        L3_2 = nil
      end
      return L3_2
  end
  else
    L3_2 = A1_2.msg_type
    if L3_2 then
      L3_2 = A1_2.msg_type
      if L3_2 == "item_request" then
        L3_2 = A0_2._item_requests
        L4_2 = A1_2.receiver_uid
        L3_2 = L3_2[L4_2]
        if L3_2 then
          L4_2 = A0_2
          L3_2 = A0_2.remove_message
          L5_2 = A0_2._item_requests
          L6_2 = A1_2.receiver_uid
          L5_2 = L5_2[L6_2]
          L3_2(L4_2, L5_2)
        end
        L3_2 = A0_2._item_requests
        L4_2 = A1_2.receiver_uid
        L3_2[L4_2] = A1_2
    end
    else
      L3_2 = A1_2.msg_type
      if L3_2 then
        L3_2 = A1_2.msg_type
        if L3_2 == "close_item_request" then
          L3_2 = log
          L3_2 = L3_2.debug
          L4_2 = "close_item_request"
          L5_2 = L0_1.tostringf
          L6_2 = A1_2.data
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          L3_2(L4_2, L5_2, L6_2, L7_2)
          L3_2 = A1_2.data
          L3_2 = L3_2.uid
          if L3_2 then
            L3_2 = A0_2._item_requests
            L4_2 = A1_2.data
            L4_2 = L4_2.uid
            L3_2 = L3_2[L4_2]
          end
          if L3_2 then
            L4_2 = L3_2.transfer_item_data
            L4_2 = L4_2.request_id
            L5_2 = A1_2.data
            L5_2 = L5_2.request_id
            if L4_2 == L5_2 then
              L5_2 = A0_2
              L4_2 = A0_2.remove_message
              L6_2 = L3_2
              L4_2(L5_2, L6_2)
              L4_2 = A0_2._item_requests
              L5_2 = A1_2.data
              L5_2 = L5_2.uid
              L4_2[L5_2] = nil
            end
          end
          L4_2 = nil
          return L4_2
      end
      else
        L3_2 = A1_2.msg_type
        if L3_2 then
          L3_2 = A1_2.msg_type
          if L3_2 == "duel_request" then
            L3_2 = A1_2.duel
            L3_2 = L3_2.battle_id
            if L3_2 then
              L3_2 = A0_2._duels
              L4_2 = A1_2.duel
              L4_2 = L4_2.battle_id
              L3_2[L4_2] = A1_2
            end
        end
        else
          L3_2 = A1_2.msg_type
          if L3_2 then
            L3_2 = A1_2.msg_type
            if L3_2 == "red_envelope" then
              L3_2 = L8_1
              L4_2 = A1_2
              L3_2(L4_2)
              L3_2 = A1_2.closed
              if L3_2 then
                L4_2 = A0_2
                L3_2 = A0_2.remove_message
                L5_2 = A1_2
                L3_2(L4_2, L5_2)
                L3_2 = A0_2._red_envelope
                L4_2 = A1_2.reward_item_data
                L4_2 = L4_2.request_id
                L3_2[L4_2] = nil
                L3_2 = nil
                return L3_2
              else
                L3_2 = A0_2._red_envelope
                L4_2 = A1_2.reward_item_data
                L4_2 = L4_2.request_id
                L3_2[L4_2] = A1_2
              end
            end
          end
        end
      end
    end
  end
  L3_2 = A0_2.display_requests_only
  if L3_2 then
    L3_2 = A1_2.msg_type
    if L3_2 ~= "item_request" then
      goto lbl_193
    end
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.add_message
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = L2_2
  end
  do return L3_2 end
  ::lbl_193::
end

L6_1.add_message = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.room
  if L1_2 then
    L1_2 = A0_2.room
    L2_2 = L1_2
    L1_2 = L1_2.is_joined
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.get_room
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.room = L1_2
  L1_2 = true
  return L1_2
end

L6_1.join_room = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[chat]"
  L4_2 = "on_duels_changed"
  L2_2(L3_2, L4_2)
  L2_2 = false
  L3_2 = {}
  L4_2 = pairs
  L5_2 = A0_2._duels
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L3_2[L7_2] = L8_2
  end
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.is_active
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = L8_2.battle_id
      L3_2[L9_2] = nil
      L9_2 = A0_2._duels
      L10_2 = L8_2.battle_id
      L9_2 = L9_2[L10_2]
      if L9_2 then
        L10_2 = log
        L10_2 = L10_2.debug
        L11_2 = "[chat]"
        L12_2 = "update duel:"
        L13_2 = L8_2.battle_id
        L15_2 = L8_2
        L14_2 = L8_2.status_string
        L14_2, L15_2 = L14_2(L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L9_2.duel = L8_2
        L10_2 = A0_2.chat_view
        if L10_2 then
          L10_2 = A0_2.chat_view
          L11_2 = L10_2
          L10_2 = L10_2.onDataUpdated
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
      else
        L11_2 = A0_2
        L10_2 = A0_2.create_duel_message
        L12_2 = L8_2
        L10_2 = L10_2(L11_2, L12_2)
        L9_2 = L10_2
        if L9_2 then
          L10_2 = log
          L10_2 = L10_2.debug
          L11_2 = "[chat]"
          L12_2 = "created duel:"
          L13_2 = L8_2.battle_id
          L15_2 = L8_2
          L14_2 = L8_2.status_string
          L14_2, L15_2 = L14_2(L15_2)
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
          L11_2 = A0_2
          L10_2 = A0_2.add_message
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
          L2_2 = true
        else
          L10_2 = log
          L10_2 = L10_2.debug
          L11_2 = "[chat]"
          L12_2 = "skip duel message"
          L13_2 = L8_2.battle_id
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    else
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = "[chat]"
      L11_2 = "inacive duel:"
      L12_2 = L8_2.battle_id
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._duels
    L9_2[L7_2] = nil
    L10_2 = A0_2
    L9_2 = A0_2.remove_message
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  if L2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.on_message_added
    L6_2 = nil
    L4_2(L5_2, L6_2)
  end
  return L2_2
end

L6_1.on_duels_changed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.view
  if L2_2 then
    L2_2 = A0_2.view
    L3_2 = L2_2
    L2_2 = L2_2.on_guild_chest_souls_changed
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L6_1.on_guild_chest_souls_changed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.view
  if L1_2 then
    L1_2 = A0_2.view
    L2_2 = L1_2
    L1_2 = L1_2.close_chat
    L1_2(L2_2)
  end
end

L6_1.on_chat_released = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._item_requests
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = A0_2.chat_view
    if L3_2 then
      L3_2 = A0_2.chat_view
      L4_2 = L3_2
      L3_2 = L3_2.onDataUpdated
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L6_1.on_item_request_updated = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._red_envelope
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = A0_2.chat_view
    if L3_2 then
      L3_2 = A0_2.chat_view
      L4_2 = L3_2
      L3_2 = L3_2.onDataUpdated
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L6_1.on_item_red_envelope_updated = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.parse_message
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A1_2.data
  L3_2 = L3_2.type
  if L3_2 == "item_request" then
    L3_2 = nil
    L5_2 = A0_2
    L4_2 = A0_2.parse_item_request_message
    L6_2 = A1_2
    L7_2 = L2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L5_2
    L2_2 = L4_2
    L4_2 = L2_2
    L5_2 = L3_2
    return L4_2, L5_2
  else
    L3_2 = A1_2.message
    if L3_2 == "red_envelope_share" then
      L4_2 = A0_2
      L3_2 = A0_2.parse_red_envelope_message
      L5_2 = A1_2
      L6_2 = L2_2
      L3_2(L4_2, L5_2, L6_2)
      return L2_2
    end
  end
  L3_2 = nil
  return L3_2
end

L6_1.parse_special_message = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.get_member
  L5_2 = A1_2.sender
  L5_2 = L5_2.uid
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.role
    L5_2 = L2_1.guild_member_role
    L5_2 = L5_2.apprentice
    if L4_2 ~= L5_2 then
      goto lbl_19
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.remove_message
  L6_2 = A2_2.data
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  do return end
  ::lbl_19::
  L4_2 = A1_2.data
  L4_2 = L4_2.item_id
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_with_stone
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = A1_2.data
  L7_2 = L4_1.get_item_name
  L8_2 = tonumber
  L9_2 = L6_2.item_id
  L8_2, L9_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.item_name = L7_2
  L7_2 = L0_1.format
  L8_2 = TRSTR
  L9_2 = A1_2.message
  L8_2 = L8_2[L9_2]
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  A2_2.text = L7_2
  A2_2.msg_type = "item_request"
  L7_2 = A2_2.time
  A2_2.update_time = L7_2
  L7_2 = A1_2.sender
  L7_2 = L7_2.uid
  A2_2.receiver_uid = L7_2
  L7_2 = L0_1.copy
  L8_2 = A1_2.data
  L7_2 = L7_2(L8_2)
  A2_2.transfer_item_data = L7_2
  L7_2 = A2_2.transfer_item_data
  L8_2 = A2_2.transfer_item_data
  L8_2 = L8_2.received
  if not L8_2 then
    L8_2 = 0
  end
  L7_2.received = L8_2
  L7_2 = A2_2.transfer_item_data
  L7_2.unconfirmed_received = 0
  L7_2 = A2_2.transfer_item_data
  L8_2 = {}
  L7_2.send_history = L8_2
  L7_2 = L1_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.heroes
  L8_2 = L5_2.id
  L7_2 = L7_2[L8_2]
  L8_2 = L7_2
  L7_2 = L7_2.get_required_soul_stones
  L7_2 = L7_2(L8_2)
  A2_2.need = L7_2
  L7_2 = L7_1
  L8_2 = A2_2
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.close_previous
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L6_1.parse_item_request_message = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.data
  L3_2 = L3_2.message_params
  L3_2 = L3_2.sender_uid
  L4_2 = A1_2.data
  L5_2 = L4_2.message_params
  L5_2 = L5_2.item_id
  L6_2 = L4_1.construct_red_envelope_reward
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  if L3_2 then
    L8_2 = A0_2
    L7_2 = A0_2.fill_user
    L9_2 = A2_2
    L10_2 = L3_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = TRSTR
  L7_2 = L7_2["chat.red_envelope_message"]
  A2_2.text = L7_2
  A2_2.msg_type = "red_envelope"
  L7_2 = A2_2.time
  A2_2.update_time = L7_2
  L7_2 = L1_1.instance
  L7_2 = L7_2.user_id
  L7_2 = L3_2 == L7_2
  A2_2.my_msg = L7_2
  A2_2.receiver_uid = L3_2
  L7_2 = L0_1.copy
  L8_2 = A1_2.data
  L7_2 = L7_2(L8_2)
  A2_2.reward_item_data = L7_2
  L7_2 = A2_2.reward_item_data
  L7_2.item_id = L5_2
  L7_2 = A2_2.reward_item_data
  L8_2 = L4_2.message_params
  L8_2 = L8_2.request_id
  L7_2.request_id = L8_2
  L7_2 = L1_1.instance
  L7_2 = L7_2.guild
  L7_2 = L7_2.model
  L7_2 = L7_2.red_envelope
  L8_2 = A2_2.reward_item_data
  L8_2 = L8_2.request_id
  L7_2 = L7_2[L8_2]
  L8_2 = A2_2.reward_item_data
  L10_2 = L7_2
  L9_2 = L7_2.get_max_count
  L9_2 = L9_2(L10_2)
  L8_2.max_count = L9_2
  L8_2 = A2_2.reward_item_data
  L10_2 = L7_2
  L9_2 = L7_2.get_taken
  L9_2 = L9_2(L10_2)
  L8_2.taken = L9_2
  L8_2 = A2_2.reward_item_data
  L8_2.reward = L6_2
  L9_2 = L7_2
  L8_2 = L7_2.get_expair_time
  L8_2 = L8_2(L9_2)
  L9_2 = A2_2.reward_item_data
  L9_2.expire_at = L8_2
  if not L8_2 then
    L9_2 = A2_2.reward_item_data
    L9_2 = L9_2.sent_at
    L10_2 = L3_1.settings
    L10_2 = L10_2.red_envelope_chat_lifetime
    L8_2 = L9_2 + L10_2
  end
  L9_2 = A2_2.reward_item_data
  L10_2 = L1_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2 = L10_2(L11_2)
  L10_2 = L8_2 - L10_2
  L9_2.life_time = L10_2
  L9_2 = A2_2.reward_item_data
  L9_2.unconfirmed_received = 0
  L9_2 = L8_1
  L10_2 = A2_2
  L9_2(L10_2)
  L9_2 = A2_2.state
  if L9_2 == "closed" then
    A2_2.closed = true
  end
end

L6_1.parse_red_envelope_message = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.transfer_item_data
  L3_2 = L3_2.unconfirmed_received
  if L3_2 == 0 then
    L3_2 = A1_2.transfer_item_data
    L4_2 = A1_2.transfer_item_data
    L4_2 = L4_2.received
    L3_2.locked_received = L4_2
  end
  L3_2 = A1_2.transfer_item_data
  L4_2 = A1_2.transfer_item_data
  L4_2 = L4_2.unconfirmed_received
  L4_2 = L4_2 + A2_2
  L3_2.unconfirmed_received = L4_2
  L3_2 = L7_1
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.on_item_request_updated
  L5_2 = A1_2.receiver_uid
  L3_2(L4_2, L5_2)
end

L6_1.begin_send_item = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.transfer_item_data
  L4_2 = A1_2.transfer_item_data
  L4_2 = L4_2.unconfirmed_received
  L4_2 = L4_2 - A2_2
  L3_2.unconfirmed_received = L4_2
  L3_2 = A1_2.transfer_item_data
  L3_2 = L3_2.unconfirmed_received
  if L3_2 <= 0 then
    L3_2 = A1_2.transfer_item_data
    L3_2.unconfirmed_received = 0
    L3_2 = A1_2.transfer_item_data
    L3_2.locked_received = nil
  end
  L3_2 = L7_1
  L4_2 = A1_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.on_item_request_updated
  L5_2 = A1_2.receiver_uid
  L3_2(L4_2, L5_2)
end

L6_1.end_send_item = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.reward_item_data
  L2_2 = L2_2.unconfirmed_received
  if L2_2 == 0 then
    L2_2 = A1_2.reward_item_data
    L3_2 = L1_1.instance
    L3_2 = L3_2.user_id
    L2_2.locked_received = L3_2
  end
  L2_2 = L8_1
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_item_red_envelope_updated
  L4_2 = A1_2.reward_item_data
  L4_2 = L4_2.request_id
  L2_2(L3_2, L4_2)
end

L6_1.begin_take_red_envelope = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.reward_item_data
  L3_2 = A1_2.reward_item_data
  L3_2 = L3_2.unconfirmed_received
  L3_2 = L3_2 - 1
  L2_2.unconfirmed_received = L3_2
  L2_2 = A1_2.reward_item_data
  L2_2 = L2_2.unconfirmed_received
  if L2_2 <= 0 then
    L2_2 = A1_2.reward_item_data
    L2_2.unconfirmed_received = 0
    L2_2 = A1_2.reward_item_data
    L2_2.locked_received = nil
  end
  L2_2 = L8_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.state
  if L2_2 == "closed" then
    L3_2 = A0_2
    L2_2 = A0_2.remove_message
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_item_red_envelope_updated
  L4_2 = A1_2.reward_item_data
  L4_2 = L4_2.request_id
  L2_2(L3_2, L4_2)
end

L6_1.end_take_red_envelope = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.transfer_item_data
  L2_2 = L2_2.locked_received
  if L2_2 then
    L2_2 = A1_2.transfer_item_data
    L2_2 = L2_2.locked_received
    L3_2 = A1_2.transfer_item_data
    L3_2 = L3_2.unconfirmed_received
    L2_2 = L2_2 + L3_2
    return L2_2
  else
    L2_2 = A1_2.transfer_item_data
    L2_2 = L2_2.received
    return L2_2
  end
end

L6_1.get_items_received = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = false
  L3_2 = ipairs
  L4_2 = A0_2._messages
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.msg_type
    if L8_2 == "item_request" then
      L8_2 = L7_2.receiver_uid
      if L8_2 then
        L8_2 = L7_2.receiver_uid
        L9_2 = A1_2.receiver_uid
        if L8_2 == L9_2 then
          L7_2.closed = true
          L7_2.state = "closed"
          L2_2 = true
        end
      end
    end
  end
  return L2_2
end

L6_1.close_previous = L10_1
L10_1 = {}
L10_1.server_squad_leave_message_to_all = true
L10_1.server_squad_demotion_with_role_recruit_message_to_all = true
L10_1.server_squad_demotion_with_role_sergeant_message_to_all = true
L10_1.server_squad_kick_message_to_all = true
L10_1.server_squad_reject_invite_message_to_all = true
L10_1.server_squad_leadership_transfer_demotion_message_to_all = true

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = nil
  L4_2 = A1_2.data
  if not L4_2 then
    L4_2 = {}
    A1_2.data = L4_2
  end
  L4_2 = A1_2.sender
  L4_2 = L4_2.uid
  if L4_2 == "-1" then
    L4_2 = A1_2.data
    L4_2 = L4_2.message_params
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = A1_2.message
    L6_2 = L4_2.initiator_uid
    if L6_2 then
      L6_2 = L4_2.initiator_uid
      L7_2 = L1_1.instance
      L7_2 = L7_2.user_id
      if L6_2 == L7_2 then
        L2_2.inited_by_me = true
      end
    end
    if L5_2 == "duel_finished" then
      L6_2 = L4_2.replay_id
      if not L6_2 then
        return
      end
      L2_2.is_bot = true
      L6_2 = L0_1.format
      L7_2 = TRSTR
      L7_2 = L7_2["chat.duel.finished_text"]
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L2_2.text = L6_2
      L6_2 = A1_2.data
      L6_2 = L6_2.sent_at
      L2_2.time = L6_2
      L2_2.msg_type = "duel_result"
      L2_2.replay_type = "pvp_duel"
      L2_2.replay_data = L4_2
    elseif L5_2 == "shared_replay" then
      L6_2 = L4_2.replay_id
      if not L6_2 then
        return
      end
      L2_2.is_bot = true
      L6_2 = L0_1.format
      L7_2 = TRSTR
      L7_2 = L7_2["chat.shared_replay.text"]
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L2_2.text = L6_2
      L6_2 = A1_2.data
      L6_2 = L6_2.sent_at
      L2_2.time = L6_2
      L2_2.msg_type = "shared_replay"
      L2_2.replay_type = "pvp_arena"
      L2_2.replay_data = L4_2
    elseif L5_2 == "item_transfer" then
      L2_2.is_bot = true
      L2_2.msg_type = "item_transfer"
      L6_2 = A1_2.data
      L6_2 = L6_2.message_params
      L2_2.data = L6_2
      L6_2 = A1_2.data
      L6_2 = L6_2.sent_at
      L2_2.time = L6_2
      return L2_2
    elseif L5_2 == "close_item_request" then
      L2_2.is_bot = true
      L2_2.msg_type = "close_item_request"
      L6_2 = A1_2.data
      L6_2 = L6_2.message_params
      L2_2.data = L6_2
      L6_2 = A1_2.data
      L6_2 = L6_2.sent_at
      L2_2.time = L6_2
      return L2_2
    elseif L5_2 == "red_envelope_share" then
      L7_2 = A0_2
      L6_2 = A0_2.parse_special_message
      L8_2 = A1_2
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L3_2 = L7_2
      L2_2 = L6_2
      L6_2 = L2_2
      L7_2 = L3_2
      return L6_2, L7_2
    elseif L5_2 == "start_guild_expedition_message" or L5_2 == "finish_guild_expedition_message" then
      L2_2.is_bot = true
      L6_2 = L0_1.format
      L7_2 = TRSTR
      L8_2 = "guild."
      L9_2 = L5_2
      L10_2 = ".text"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L7_2 = L7_2[L8_2]
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L2_2.text = L6_2
      L2_2.msg_type = "raid_message"
      L6_2 = A1_2.data
      L6_2 = L6_2.sent_at
      L2_2.time = L6_2
    else
      L2_2.is_bot = true
      L6_2 = L0_1.format
      L7_2 = TRSTR
      L8_2 = "guild."
      L9_2 = L5_2
      L10_2 = ".text"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L7_2 = L7_2[L8_2]
      L8_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2)
      L2_2.text = L6_2
      L6_2 = L4_2.uid
      L2_2.user_id = L6_2
      L6_2 = L10_1[L5_2]
      L2_2.is_negative = L6_2
      L2_2.msg_type = "util_message"
      L6_2 = A1_2.data
      L6_2 = L6_2.sent_at
      L2_2.time = L6_2
    end
  else
    L4_2 = A1_2.data
    L4_2 = L4_2.type
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.parse_special_message
      L6_2 = A1_2
      L4_2, L5_2 = L4_2(L5_2, L6_2)
      L3_2 = L5_2
      L2_2 = L4_2
      if not L2_2 then
        L4_2 = L2_2
        L5_2 = L3_2
        return L4_2, L5_2
      end
    else
      L4_2 = L6_1.baseclass
      L4_2 = L4_2.parse_message
      L5_2 = A0_2
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
      L2_2 = L4_2
      if not L2_2 then
        L4_2 = L2_2
        L5_2 = L3_2
        return L4_2, L5_2
      end
      L2_2.is_bot = false
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L6_1.parse_message = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.on_public_message
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.on_public_message = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.on_connection_lost
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.on_connection_lost = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L1_1.instance
  L4_2 = L4_2.guild
  L5_2 = L4_2
  L4_2 = L4_2.get_member
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.uid
    A1_2.user_id = L5_2
    L5_2 = L4_2.name
    A1_2.user_name = L5_2
    L5_2 = L4_2.icon
    A1_2.user_icon = L5_2
    L5_2 = L4_2.level
    A1_2.team_level = L5_2
    L5_2 = L4_2.vip_level
    A1_2.vip_level = L5_2
    L5_2 = L4_2.fame
    A1_2.user_fame = L5_2
    L5_2 = L4_2.role
    A1_2.role = L5_2
  else
    L5_2 = A0_2._deleted_users
    L5_2 = L5_2[A2_2]
    if not L5_2 then
      L6_2 = {}
      L5_2 = L6_2
      L6_2 = A0_2._deleted_users
      L6_2[A2_2] = L5_2
    end
    L6_2 = L6_1.baseclass
    L6_2 = L6_2.fill_user
    L7_2 = A0_2
    L8_2 = L5_2
    L9_2 = A2_2
    L10_2 = A3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2.role = nil
    L5_2.excluded = true
    L6_2 = setmetatable
    L7_2 = A1_2
    L8_2 = {}
    
    function L9_2(A0_3, A1_3)
      local L2_3
      L2_3 = L5_2[A1_3]
      return L2_3
    end
    
    L8_2.__index = L9_2
    L6_2(L7_2, L8_2)
  end
end

L6_1.fill_user = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = {}
    L4_2 = A0_2
    L3_2 = A0_2.fill_user
    L5_2 = L2_2
    L6_2 = A1_2.red_uid
    L7_2 = A1_2.red_user
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = TRSTR
    L3_2 = L3_2["chat.duel.duel_open_message"]
    L2_2.text = L3_2
    L2_2.msg_type = "duel_request"
    L3_2 = A1_2.created_at_s
    if not L3_2 then
      L3_2 = math
      L3_2 = L3_2.floor
      L4_2 = A1_2.created_at
      L4_2 = L4_2 / 1000
      L3_2 = L3_2(L4_2)
    end
    L2_2.time = L3_2
    L2_2.duel = A1_2
    L3_2 = A1_2.red_uid
    L4_2 = L1_1.instance
    L4_2 = L4_2.user_id
    L3_2 = L3_2 == L4_2
    L2_2.my_msg = L3_2
    L3_2 = A1_2.status
    L4_2 = L2_1.server_battle_state
    L4_2 = L4_2.RED_CONNECTED
    if L3_2 ~= L4_2 then
      L3_2 = A1_2.status
      L4_2 = L2_1.server_battle_state
      L4_2 = L4_2.CREATED
      if L3_2 ~= L4_2 then
        goto lbl_51
      end
    end
    L3_2 = A1_2.red_uid
    if L3_2 then
      L3_2 = L1_1.instance
      L3_2 = L3_2.chat_popup
      L4_2 = L3_2
      L3_2 = L3_2.mark_duel
      L5_2 = A1_2.battle_id
      L3_2(L4_2, L5_2)
    end
    ::lbl_51::
    return L2_2
  end
end

L6_1.create_duel_message = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.get_active_duels
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_duels_changed
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L6_1.add_duels_messages = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.get_pending_invites
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = log
    L8_2 = L8_2.debug
    L9_2 = "candidate"
    L10_2 = L0_1.tostringf
    L11_2 = L6_2
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L6_2.name
    L7_2.user_name = L8_2
    L8_2 = L6_2.level
    L7_2.user_level = L8_2
    L8_2 = L6_2.icon
    L7_2.user_icon = L8_2
    L8_2 = L6_2.vip_level
    L7_2.vip_level = L8_2
    L8_2 = math
    L8_2 = L8_2.floor
    L9_2 = L6_2.role_updated_at
    L8_2 = L8_2(L9_2)
    L7_2.time = L8_2
    L8_2 = TRSTR
    L8_2 = L8_2["guild.join_user_message"]
    L7_2.text = L8_2
    L8_2 = L1_1.instance
    L8_2 = L8_2.guild
    L9_2 = L8_2
    L8_2 = L8_2.get_user_role
    L10_2 = L6_2.uid
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.role = L8_2
    L7_2.msg_type = "join_request"
    L8_2 = L1_1.instance
    L8_2 = L8_2.guild
    L9_2 = L8_2
    L8_2 = L8_2.allow_accept_invite
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L7_2.candidate = L6_2
    end
    L9_2 = A0_2
    L8_2 = A0_2.add_message
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = next
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_message_added
    L4_2 = nil
    L2_2(L3_2, L4_2)
  end
end

L6_1.add_invite_messages = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[chat]"
  L3_2 = "add_extra_messages"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_invite_messages
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_duels_messages
  L1_2(L2_2)
end

L6_1.add_extra_messages = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2 or nil
  if A0_2 then
    L1_2 = A0_2.msg_type
    if L1_2 ~= "item_request" then
      L1_2 = A0_2.msg_type
    end
    L1_2 = A0_2.state
    L1_2 = A0_2.my_msg
    L1_2 = A0_2.readed
    L1_2 = L1_2 == "red_envelope" and L1_2
  end
  return L1_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2 + 1
  L3_2 = nil
  L4_2 = 0
  L5_2 = L2_2 - 1
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2._messages
    L9_2 = L9_2[L8_2]
    L10_2 = L11_1
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L3_2 = L8_2 - 1
      L4_2 = L4_2 + 1
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L6_1.get_prev_special_message = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2 + 1
  L3_2 = nil
  L4_2 = 0
  L5_2 = L2_2 + 1
  L6_2 = A0_2._messages
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2._messages
    L9_2 = L9_2[L8_2]
    L10_2 = L11_1
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    if L10_2 then
      if not L3_2 then
        L3_2 = L8_2 - 1
      end
      L4_2 = L4_2 + 1
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L6_1.get_next_special_message = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[chat]"
  L3_2 = "update_messages_data"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.chat_view
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2._messages
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.msg_type
    if L6_2 == "item_request" then
      L6_2 = L5_2.state
      if L6_2 ~= "closed" then
        L6_2 = L7_1
        L7_2 = L5_2
        L6_2(L7_2)
        L6_2 = A0_2.chat_view
        L7_2 = L6_2
        L6_2 = L6_2.onDataUpdated
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
    else
      L6_2 = L5_2.msg_type
      if L6_2 == "red_envelope" then
        L6_2 = L5_2.state
        if L6_2 ~= "closed" then
          L6_2 = L9_1
          L7_2 = L5_2
          L6_2(L7_2)
          L6_2 = L5_2.state
          if L6_2 == "closed" then
            L7_2 = A0_2
            L6_2 = A0_2.remove_message
            L8_2 = L5_2
            L6_2(L7_2, L8_2)
          end
          L6_2 = A0_2.chat_view
          L7_2 = L6_2
          L6_2 = L6_2.onDataUpdated
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
        end
      end
    end
  end
end

L6_1.update_messages_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = A0_2._messages
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.msg_type
    if L7_2 == "red_envelope" then
      L7_2 = L6_2.state
      if L7_2 ~= "closed" then
        L7_2 = L3_1.settings
        L7_2 = L7_2.red_envelope_chat_lifetime
        L8_2 = L6_2.time
        L8_2 = L1_2 - L8_2
        L7_2 = L7_2 - L8_2
        if L7_2 <= 0 then
          L8_2 = L8_1
          L9_2 = L6_2
          L8_2(L9_2)
          L9_2 = A0_2
          L8_2 = A0_2.remove_message
          L10_2 = L6_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
end

L6_1.update_red_envelope = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if not A0_2 then
    L2_2 = {}
    A0_2 = L2_2
  end
  if not A1_2 then
    A1_2 = #A0_2
  end
  L2_2 = A0_2[A1_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.sender
  if L3_2 then
    L3_2 = L2_2.data
    if L3_2 then
      L3_2 = L2_2.data
      L3_2 = L3_2.type
      if L3_2 == "item_request" then
        L3_2 = L2_2.sender
        L3_2 = L3_2.uid
        L4_2 = L2_2.data
        L4_2 = L4_2.request_id
        L5_2 = L2_2.data
        L5_2 = L5_2.count
        L6_2 = 0
        L7_2 = L1_1.instance
        L7_2 = L7_2.guild
        L9_2 = L7_2
        L8_2 = L7_2.get_member
        L10_2 = L3_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L9_2 = L8_2.role
          L10_2 = L2_1.guild_member_role
          L10_2 = L10_2.apprentice
          if L9_2 ~= L10_2 then
            goto lbl_44
          end
        end
        L9_2 = false
        do return L9_2 end
        ::lbl_44::
        L9_2 = A1_2 + 1
        L10_2 = #A0_2
        L11_2 = 1
        for L12_2 = L9_2, L10_2, L11_2 do
          L13_2 = A0_2[L12_2]
          L14_2 = L13_2.sender
          if L14_2 then
            L14_2 = L13_2.sender
            L14_2 = L14_2.uid
            if L14_2 == "-1" then
              L14_2 = L13_2.message
              if L14_2 == "item_transfer" then
                L14_2 = L13_2.data
                if L14_2 then
                  L14_2 = L13_2.data
                  L14_2 = L14_2.message_params
                  if L14_2 then
                    L14_2 = L13_2.data
                    L14_2 = L14_2.message_params
                    L14_2 = L14_2.receiver_uid
                    if L14_2 == L3_2 then
                      L14_2 = L13_2.data
                      L14_2 = L14_2.message_params
                      L14_2 = L14_2.request_id
                      if L14_2 == L4_2 then
                        L14_2 = L13_2.data
                        L14_2 = L14_2.message_params
                        L14_2 = L14_2.count
                        L6_2 = L6_2 + L14_2
                        if L5_2 <= L6_2 then
                          L14_2 = false
                          return L14_2
                        end
                    end
                  end
                end
              end
            end
          end
          else
            L14_2 = L13_2.sender
            if L14_2 then
              L14_2 = L13_2.sender
              L14_2 = L14_2.uid
              if L14_2 == L3_2 then
                L14_2 = L13_2.data
                if L14_2 then
                  L14_2 = L13_2.data
                  L14_2 = L14_2.type
                  if L14_2 == "item_request" then
                    L14_2 = false
                    return L14_2
                  end
                end
              end
            end
          end
        end
        L9_2 = true
        return L9_2
      end
    end
  end
  L3_2 = L2_2.sender
  L3_2 = not L3_2
  return L3_2
end

L6_1.is_message_visible = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.data
    if L7_2 then
      L7_2 = L6_2.data
      L7_2 = L7_2.sent_at
      if L7_2 then
        L7_2 = L6_1.is_message_visible
        L8_2 = A0_2
        L9_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = math
          L7_2 = L7_2.max
          L8_2 = L1_2
          L9_2 = L6_2.data
          L9_2 = L9_2.sent_at
          L7_2 = L7_2(L8_2, L9_2)
          L1_2 = L7_2
        end
      end
    end
  end
  return L1_2
end

L6_1.get_last_visible_message = L12_1
return L6_1
